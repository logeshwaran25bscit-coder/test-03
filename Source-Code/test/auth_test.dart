import 'package:colora/main.dart';
import 'package:colora/services/auth_controller.dart';
import 'package:colora/services/collection_controller.dart';
import 'package:colora/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AuthController', () {
    test('hashes passwords with unique salts and never stores plain text',
        () async {
      final hashA1 = AuthController.hashPassword('colora123', 'salt_a');
      final hashA2 = AuthController.hashPassword('colora123', 'salt_a');
      final hashB = AuthController.hashPassword('colora123', 'salt_b');

      expect(hashA1, hashA2);
      expect(hashA1, isNot(hashB));
      expect(hashA1, isNot(contains('colora123')));

      final auth = AuthController(StorageService());
      await auth.load();
      final error = await auth.signUp(
        name: 'Asha Rao',
        email: 'Asha@Example.com',
        password: 'colora123',
      );
      expect(error, isNull);
      expect(auth.isSignedIn, isTrue);
      expect(auth.currentUser?.email, 'asha@example.com');

      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('colora_user_accounts_v1') ?? '';
      expect(raw.contains('colora123'), isFalse);
    });

    test('validates name, email, password and confirm password', () async {
      final auth = AuthController(StorageService());
      expect(auth.validateName(''), isNotNull);
      expect(auth.validateName('A'), isNotNull);
      expect(auth.validateName('Asha'), isNull);

      expect(auth.validateEmail('not-an-email'), isNotNull);
      expect(auth.validateEmail('asha@domain'), isNotNull);
      expect(auth.validateEmail('asha@example.com'), isNull);

      expect(auth.validatePassword('123'), isNotNull);
      expect(auth.validatePassword('123456'), isNull);

      expect(auth.validateConfirmPassword('abc123', 'abc124'), isNotNull);
      expect(auth.validateConfirmPassword('abc123', 'abc123'), isNull);
    });

    test('persists session, rejects duplicates and verifies sign in',
        () async {
      final auth = AuthController(StorageService());
      await auth.load();

      expect(await auth.signUp(
        name: 'Asha Rao',
        email: 'asha@example.com',
        password: 'secret123',
      ), isNull);

      final duplicate = await auth.signUp(
        name: 'Other Asha',
        email: 'ASHA@example.com',
        password: 'another123',
      );
      expect(duplicate, isNotNull);
      expect(auth.accounts.length, 1);

      final restored = AuthController(StorageService());
      await restored.load();
      expect(restored.isSignedIn, isTrue);
      expect(restored.displayName, 'Asha Rao');

      await restored.signOut();
      expect(restored.isSignedIn, isFalse);

      final reloadedSignedOut = AuthController(StorageService());
      await reloadedSignedOut.load();
      expect(reloadedSignedOut.isSignedIn, isFalse);

      final wrongPass = await reloadedSignedOut.signIn(
        email: 'asha@example.com',
        password: 'wrong-pass',
      );
      expect(wrongPass, contains('Incorrect password'));

      final unknownEmail = await reloadedSignedOut.signIn(
        email: 'nobody@example.com',
        password: 'secret123',
      );
      expect(unknownEmail, isNotNull);

      final okSignIn = await reloadedSignedOut.signIn(
        email: '  ASHA@EXAMPLE.COM ',
        password: 'secret123',
      );
      expect(okSignIn, isNull);
      expect(reloadedSignedOut.isSignedIn, isTrue);

      final updateError = await reloadedSignedOut.updateLoginDetails(
        name: 'Asha R.',
        currentPassword: 'wrong-pass',
        newPassword: 'newpass456',
      );
      expect(updateError, isNotNull);

      final okUpdate = await reloadedSignedOut.updateLoginDetails(
        name: 'Asha R.',
        currentPassword: 'secret123',
        newPassword: 'newpass456',
      );
      expect(okUpdate, isNull);
      expect(reloadedSignedOut.displayName, 'Asha R.');

      await reloadedSignedOut.signOut();
      expect(await reloadedSignedOut.signIn(
        email: 'asha@example.com',
        password: 'secret123',
      ), isNotNull);
      expect(await reloadedSignedOut.signIn(
        email: 'asha@example.com',
        password: 'newpass456',
      ), isNull);
    });

    test('guest session persists across reloads without creating an account',
        () async {
      final auth = AuthController(StorageService());
      await auth.load();
      await auth.continueAsGuest();

      expect(auth.isSignedIn, isTrue);
      expect(auth.isGuest, isTrue);
      expect(auth.accounts, isEmpty);

      final reloaded = AuthController(StorageService());
      await reloaded.load();
      expect(reloaded.isSignedIn, isTrue);
      expect(reloaded.isGuest, isTrue);
      expect(reloaded.currentUser, isNull);
    });
  });

  group('Login and Registration pages', () {
    testWidgets('shows login page first and switches between login and registration',
        (tester) async {
      final storage = StorageService();
      final collection = CollectionController(storage);
      final auth = AuthController(storage);
      await Future.wait([collection.load(), auth.load()]);

      await tester.pumpWidget(
        ColoraApp(controller: collection, authController: auth),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sign in to Colora'), findsOneWidget);
      expect(find.text('World Color Encyclopedia'), findsNothing);

      final registerLink = find.byKey(const ValueKey('login_go_to_register'));
      await tester.ensureVisible(registerLink);
      await tester.pumpAndSettle();
      await tester.tap(registerLink);
      await tester.pumpAndSettle();

      expect(find.text('Create your account'), findsOneWidget);
      expect(find.text('Sign in to Colora'), findsNothing);

      final backToLogin = find.byKey(const ValueKey('register_go_to_login'));
      await tester.ensureVisible(backToLogin);
      await tester.pumpAndSettle();
      await tester.tap(backToLogin);
      await tester.pumpAndSettle();

      expect(find.text('Sign in to Colora'), findsOneWidget);
    });

    testWidgets('registers, views login details, signs out and signs back in',
        (tester) async {
      final storage = StorageService();
      final collection = CollectionController(storage);
      final auth = AuthController(storage);
      await Future.wait([collection.load(), auth.load()]);

      await tester.pumpWidget(
        ColoraApp(controller: collection, authController: auth),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(
          find.byKey(const ValueKey('login_go_to_register')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('login_go_to_register')));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.byKey(const ValueKey('register_name')), 'Meera Nair');
      await tester.enterText(
          find.byKey(const ValueKey('register_email')), 'meera@example.com');
      await tester.enterText(
          find.byKey(const ValueKey('register_password')), 'pigment42');
      await tester.enterText(
          find.byKey(const ValueKey('register_confirm_password')),
          'pigment42');

      final submit = find.byKey(const ValueKey('register_submit'));
      await tester.ensureVisible(submit);
      await tester.pumpAndSettle();
      await tester.tap(submit);
      await tester.pumpAndSettle();

      expect(find.text('World Color Encyclopedia'), findsOneWidget);
      expect(auth.isSignedIn, isTrue);
      expect(auth.currentUser?.email, 'meera@example.com');

      await tester.tap(find.byTooltip('Account & login details'));
      await tester.pumpAndSettle();

      expect(find.text('Account & Login Details'), findsOneWidget);
      expect(find.text('meera@example.com'), findsWidgets);

      final verticalScrollable = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      );
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('account_sign_out')),
        200,
        scrollable: verticalScrollable.last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('account_sign_out')));
      await tester.pumpAndSettle();

      expect(find.text('Sign in to Colora'), findsOneWidget);

      await tester.enterText(
          find.byKey(const ValueKey('login_email')), 'meera@example.com');
      await tester.enterText(
          find.byKey(const ValueKey('login_password')), 'wrongpass');
      final signInBtn = find.byKey(const ValueKey('login_submit'));
      await tester.ensureVisible(signInBtn);
      await tester.pumpAndSettle();
      await tester.tap(signInBtn);
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('auth_error')), findsOneWidget);
      expect(find.textContaining('Incorrect password'), findsOneWidget);

      await tester.enterText(
          find.byKey(const ValueKey('login_password')), 'pigment42');
      await tester.ensureVisible(signInBtn);
      await tester.pumpAndSettle();
      await tester.tap(signInBtn);
      await tester.pumpAndSettle();

      expect(find.text('World Color Encyclopedia'), findsOneWidget);
    });

    testWidgets('guest button enters the app from login page', (tester) async {
      final storage = StorageService();
      final collection = CollectionController(storage);
      final auth = AuthController(storage);
      await Future.wait([collection.load(), auth.load()]);

      await tester.pumpWidget(
        ColoraApp(controller: collection, authController: auth),
      );
      await tester.pumpAndSettle();

      final guestBtn = find.byKey(const ValueKey('login_guest_button'));
      await tester.ensureVisible(guestBtn);
      await tester.pumpAndSettle();
      await tester.tap(guestBtn);
      await tester.pumpAndSettle();

      expect(find.text('World Color Encyclopedia'), findsOneWidget);
      expect(auth.isGuest, isTrue);
    });
  });
}
