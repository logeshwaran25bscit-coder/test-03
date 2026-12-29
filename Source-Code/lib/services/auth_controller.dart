import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';

import '../models/user_account.dart';
import 'storage_service.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._storage);

  static const String guestSessionId = 'guest';
  static const int minPasswordLength = 6;

  final StorageService _storage;

  final List<UserAccount> _accounts = [];
  UserAccount? _currentUser;
  bool _isGuest = false;
  bool _isLoaded = false;

  List<UserAccount> get accounts => List.unmodifiable(_accounts);
  UserAccount? get currentUser => _currentUser;
  bool get isGuest => _isGuest;
  bool get isLoaded => _isLoaded;
  bool get isSignedIn => _currentUser != null || _isGuest;

  String get displayName => _currentUser?.name ?? 'Guest Explorer';
  String get emailLabel => _currentUser?.email ?? 'Browsing as guest';
  String get avatarInitials => _currentUser?.initials ?? 'G';

  static String normalizeEmail(String email) => email.trim().toLowerCase();

  static String generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static String hashPassword(String password, String salt) {
    var digest = sha256.convert(utf8.encode('$salt::$password'));
    for (var i = 0; i < 1000; i++) {
      digest = sha256.convert(digest.bytes);
    }
    return digest.toString();
  }

  static bool hashesMatch(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  String? validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Please enter your full name.';
    if (name.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  String? validateEmail(String? value) {
    final email = normalizeEmail(value ?? '');
    if (email.isEmpty) return 'Please enter your email address.';
    final regex = RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
    if (!regex.hasMatch(email)) return 'Enter a valid email address.';
    return null;
  }

  String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return 'Please enter your password.';
    if (password.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters.';
    }
    return null;
  }

  String? validateConfirmPassword(String? value, String password) {
    final confirm = value ?? '';
    if (confirm.isEmpty) return 'Please confirm your password.';
    if (confirm != password) return 'Passwords do not match.';
    return null;
  }

  Future<void> load() async {
    final accounts = await _storage.loadAccounts();
    final sessionUserId = await _storage.loadSessionUserId();

    _accounts
      ..clear()
      ..addAll(accounts);
    _currentUser = null;
    _isGuest = false;

    if (sessionUserId == guestSessionId) {
      _isGuest = true;
    } else if (sessionUserId != null) {
      for (final account in _accounts) {
        if (account.id == sessionUserId) {
          _currentUser = account;
          break;
        }
      }
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<String?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final nameError = validateName(name);
    if (nameError != null) return nameError;
    final emailError = validateEmail(email);
    if (emailError != null) return emailError;
    final passwordError = validatePassword(password);
    if (passwordError != null) return passwordError;

    final normalizedEmail = normalizeEmail(email);
    final exists = _accounts.any((a) => a.email == normalizedEmail);
    if (exists) {
      return 'An account with this email already exists. Try signing in instead.';
    }

    final salt = generateSalt();
    final account = UserAccount(
      id: 'user_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      email: normalizedEmail,
      passwordHash: hashPassword(password, salt),
      salt: salt,
      createdAtIso: DateTime.now().toIso8601String(),
    );

    _accounts.add(account);
    _currentUser = account;
    _isGuest = false;

    await _storage.saveAccounts(_accounts);
    await _storage.saveSessionUserId(account.id);
    notifyListeners();
    return null;
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final emailError = validateEmail(email);
    if (emailError != null) return emailError;
    if ((password).isEmpty) return 'Please enter your password.';

    final normalizedEmail = normalizeEmail(email);
    UserAccount? match;
    for (final account in _accounts) {
      if (account.email == normalizedEmail) {
        match = account;
        break;
      }
    }
    if (match == null) {
      return 'No account found for this email. Create an account first.';
    }

    final attempted = hashPassword(password, match.salt);
    if (!hashesMatch(attempted, match.passwordHash)) {
      return 'Incorrect password. Please try again.';
    }

    _currentUser = match;
    _isGuest = false;

    await _storage.saveSessionUserId(match.id);
    notifyListeners();
    return null;
  }

  Future<void> continueAsGuest() async {
    _currentUser = null;
    _isGuest = true;
    await _storage.saveSessionUserId(guestSessionId);
    notifyListeners();
  }

  Future<void> signOut() async {
    _currentUser = null;
    _isGuest = false;
    await _storage.saveSessionUserId(null);
    notifyListeners();
  }

  Future<String?> updateLoginDetails({
    String? name,
    String? currentPassword,
    String? newPassword,
  }) async {
    final user = _currentUser;
    if (user == null) {
      return 'Sign in with an account to update your login details.';
    }

    final wantsPasswordChange = (newPassword ?? '').isNotEmpty ||
        (currentPassword ?? '').isNotEmpty;

    String? nextHash;
    String? nextSalt;
    if (wantsPasswordChange) {
      final existingHash = hashPassword(currentPassword ?? '', user.salt);
      if (!hashesMatch(existingHash, user.passwordHash)) {
        return 'Current password is incorrect.';
      }
      final passwordError = validatePassword(newPassword);
      if (passwordError != null) return passwordError;
      nextSalt = generateSalt();
      nextHash = hashPassword(newPassword!, nextSalt);
    }

    String? nextName;
    if (name != null) {
      final nameError = validateName(name);
      if (nameError != null) return nameError;
      nextName = name.trim();
    }

    final updated = user.copyWith(
      name: nextName,
      passwordHash: nextHash,
      salt: nextSalt,
    );
    final idx = _accounts.indexWhere((a) => a.id == user.id);
    if (idx >= 0) {
      _accounts[idx] = updated;
    }
    _currentUser = updated;
    notifyListeners();

    await _storage.saveAccounts(_accounts);
    return null;
  }
}
