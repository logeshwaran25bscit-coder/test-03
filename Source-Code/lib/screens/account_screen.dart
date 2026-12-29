import 'package:material_ui/material_ui.dart';

import '../services/auth_controller.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_button.dart';
import '../widgets/theme_mode_button.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({
    super.key,
    required this.authController,
    this.collectionController,
  });

  final AuthController authController;
  final CollectionController? collectionController;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSaving = false;
  String? _errorMessage;
  String? _loadedUserId;

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.authController.currentUser?.name ?? '',
    );
    _loadedUserId = widget.authController.currentUser?.id;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _formatDate(String iso) {
    final dt = DateTime.tryParse(iso);
    if (dt == null) return '—';
    return '${dt.day} ${_months[dt.month - 1]} ${dt.year}';
  }

  Future<void> _saveDetails() async {
    if (_isSaving) return;
    FocusScope.of(context).unfocus();
    setState(() => _errorMessage = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final changingPassword = _newPasswordController.text.isNotEmpty ||
        _currentPasswordController.text.isNotEmpty;

    setState(() => _isSaving = true);
    final error = await widget.authController.updateLoginDetails(
      name: _nameController.text,
      currentPassword:
          changingPassword ? _currentPasswordController.text : null,
      newPassword: changingPassword ? _newPasswordController.text : null,
    );
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      _errorMessage = error;
      if (error == null) {
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
      }
    });

    if (error == null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login details updated successfully.')),
      );
    }
  }

  Future<void> _signOut({bool toLogin = true}) async {
    Navigator.of(context).popUntil((route) => route.isFirst);
    if (toLogin) {
      await widget.authController.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account & Login Details'),
        actions: [
          if (widget.collectionController != null)
            ThemeModeButton(controller: widget.collectionController!),
          const SizedBox(width: 8),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.authController,
        builder: (context, _) {
          final user = widget.authController.currentUser;
          if (user != null && user.id != _loadedUserId) {
            _loadedUserId = user.id;
            _nameController.text = user.name;
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              user?.initials ?? 'G',
                              style: textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user?.name ?? 'Guest Explorer',
                                  style: textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  user?.email ?? 'Browsing as guest',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: user != null
                                        ? scheme.primary
                                            .withValues(alpha: 0.12)
                                        : scheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    user != null
                                        ? 'Local account · Signed in'
                                        : 'Guest session',
                                    style: textTheme.labelSmall?.copyWith(
                                      color: user != null
                                          ? scheme.primary
                                          : scheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (user == null) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'No login details saved yet',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'You are exploring as a guest. Create an account with your name, email, and password to keep personal login details on this device.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
                                onPressed: () => _signOut(toLogin: true),
                                icon: const Icon(Icons.login, size: 18),
                                label: const Text('Sign In or Create Account'),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Keep exploring as guest'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Your login details',
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Stored locally on this device. Passwords are salted and hashed, never saved as plain text.',
                                style: textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Icon(Icons.alternate_email,
                                      size: 18, color: scheme.primary),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Email address',
                                            style: textTheme.bodySmall
                                                ?.copyWith(
                                              color: scheme.onSurfaceVariant,
                                            )),
                                        Text(user.email,
                                            style: textTheme.bodyLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 24),
                              Row(
                                children: [
                                  Icon(Icons.lock_outline,
                                      size: 18, color: scheme.primary),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Password',
                                            style: textTheme.bodySmall
                                                ?.copyWith(
                                              color: scheme.onSurfaceVariant,
                                            )),
                                        Text('••••••••  (encrypted)',
                                            style: textTheme.bodyLarge
                                                ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today_outlined,
                                      size: 16, color: scheme.onSurfaceVariant),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Account created ${_formatDate(user.createdAtIso)}',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 32),
                              Text(
                                'Update name or password',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                key: const ValueKey('account_name'),
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                decoration: const InputDecoration(
                                  labelText: 'Full name',
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                                validator:
                                    widget.authController.validateName,
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                key: const ValueKey(
                                    'account_current_password'),
                                controller: _currentPasswordController,
                                obscureText: _obscureCurrent,
                                decoration: InputDecoration(
                                  labelText: 'Current password',
                                  hintText: 'Required to change password',
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: IconButton(
                                    tooltip: _obscureCurrent
                                        ? 'Show password'
                                        : 'Hide password',
                                    onPressed: () => setState(() =>
                                        _obscureCurrent = !_obscureCurrent),
                                    icon: Icon(_obscureCurrent
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                key: const ValueKey('account_new_password'),
                                controller: _newPasswordController,
                                obscureText: _obscureNew,
                                decoration: InputDecoration(
                                  labelText: 'New password (optional)',
                                  hintText: 'At least 6 characters',
                                  prefixIcon:
                                      const Icon(Icons.lock_reset_outlined),
                                  suffixIcon: IconButton(
                                    tooltip: _obscureNew
                                        ? 'Show password'
                                        : 'Hide password',
                                    onPressed: () => setState(
                                        () => _obscureNew = !_obscureNew),
                                    icon: Icon(_obscureNew
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined),
                                  ),
                                ),
                                validator: (value) {
                                  final needsValidation =
                                      (value ?? '').isNotEmpty ||
                                          _currentPasswordController
                                              .text.isNotEmpty;
                                  if (!needsValidation) return null;
                                  return widget.authController
                                      .validatePassword(value);
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                key: const ValueKey(
                                    'account_confirm_password'),
                                controller: _confirmPasswordController,
                                obscureText: _obscureConfirm,
                                decoration: InputDecoration(
                                  labelText: 'Confirm new password',
                                  prefixIcon: const Icon(
                                      Icons.lock_reset_outlined),
                                  suffixIcon: IconButton(
                                    tooltip: _obscureConfirm
                                        ? 'Show password'
                                        : 'Hide password',
                                    onPressed: () => setState(() =>
                                        _obscureConfirm = !_obscureConfirm),
                                    icon: Icon(_obscureConfirm
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined),
                                  ),
                                ),
                                validator: (value) {
                                  if ((value ?? '').isEmpty &&
                                      _newPasswordController.text.isEmpty) {
                                    return null;
                                  }
                                  return widget.authController
                                      .validateConfirmPassword(
                                    value,
                                    _newPasswordController.text,
                                  );
                                },
                              ),
                              if (_errorMessage != null) ...[
                                const SizedBox(height: 12),
                                Text(
                                  _errorMessage!,
                                  key: const ValueKey('account_error'),
                                  style: textTheme.bodySmall?.copyWith(
                                    color: scheme.error,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 18),
                              Center(
                                child: GradientButton.icon(
                                  onPressed:
                                      _isSaving ? null : _saveDetails,
                                  icon: Icons.save_outlined,
                                  label: _isSaving
                                      ? 'Saving…'
                                      : 'Save Login Details',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        key: const ValueKey('account_sign_out'),
                        onPressed: () => _signOut(toLogin: true),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: scheme.error,
                          side: BorderSide(
                            color: scheme.error.withValues(alpha: 0.4),
                          ),
                        ),
                        icon: const Icon(Icons.logout, size: 18),
                        label: const Text('Sign Out'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
