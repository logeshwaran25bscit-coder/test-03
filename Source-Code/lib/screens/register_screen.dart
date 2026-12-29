import 'package:material_ui/material_ui.dart';

import '../services/auth_controller.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_button.dart';
import '../widgets/theme_mode_button.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.authController,
    this.collectionController,
    this.onSignInTap,
  });

  final AuthController authController;
  final CollectionController? collectionController;
  final VoidCallback? onSignInTap;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _goToLogin() {
    if (widget.onSignInTap != null) {
      widget.onSignInTap!();
      return;
    }
    Navigator.of(context).maybePop();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() => _errorMessage = null);

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    final error = await widget.authController.signUp(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _errorMessage = error;
    });
  }

  Future<void> _continueAsGuest() async {
    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);
    await widget.authController.continueAsGuest();
    if (!mounted) return;
    setState(() => _isSubmitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 12, 0),
              child: Row(
                children: [
                  if (widget.onSignInTap != null || Navigator.canPop(context))
                    IconButton(
                      tooltip: 'Back to Sign In',
                      onPressed: _goToLogin,
                      icon: const Icon(Icons.arrow_back),
                    ),
                  Text(
                    'Registration',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (widget.collectionController != null)
                    ThemeModeButton(controller: widget.collectionController!),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight > 32
                            ? constraints.maxHeight - 32
                            : 0,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 460),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(26),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Center(
                                      child: Container(
                                        width: 58,
                                        height: 58,
                                        decoration: BoxDecoration(
                                          gradient: AppTheme.primaryGradient,
                                          borderRadius:
                                              BorderRadius.circular(18),
                                        ),
                                        child: const Icon(
                                          Icons.person_add_alt_1_outlined,
                                          color: Colors.white,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Create your account',
                                      key: const ValueKey('register_title'),
                                      textAlign: TextAlign.center,
                                      style: textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Register your login details to personalize Colora on this device.',
                                      textAlign: TextAlign.center,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 22),
                                    TextFormField(
                                      key: const ValueKey('register_name'),
                                      controller: _nameController,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [AutofillHints.name],
                                      decoration: const InputDecoration(
                                        labelText: 'Full name',
                                        hintText: 'Your name',
                                        prefixIcon:
                                            Icon(Icons.person_outline),
                                      ),
                                      validator:
                                          widget.authController.validateName,
                                    ),
                                    const SizedBox(height: 12),
                                    TextFormField(
                                      key: const ValueKey('register_email'),
                                      controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.next,
                                      autocorrect: false,
                                      autofillHints: const [
                                        AutofillHints.email
                                      ],
                                      decoration: const InputDecoration(
                                        labelText: 'Email address',
                                        hintText: 'you@example.com',
                                        prefixIcon:
                                            Icon(Icons.alternate_email),
                                      ),
                                      validator:
                                          widget.authController.validateEmail,
                                    ),
                                    const SizedBox(height: 12),
                                    TextFormField(
                                      key: const ValueKey(
                                          'register_password'),
                                      controller: _passwordController,
                                      obscureText: _obscurePassword,
                                      textInputAction: TextInputAction.next,
                                      autofillHints: const [
                                        AutofillHints.newPassword
                                      ],
                                      decoration: InputDecoration(
                                        labelText: 'Password',
                                        hintText: 'At least 6 characters',
                                        prefixIcon:
                                            const Icon(Icons.lock_outline),
                                        suffixIcon: IconButton(
                                          tooltip: _obscurePassword
                                              ? 'Show password'
                                              : 'Hide password',
                                          onPressed: () => setState(() =>
                                              _obscurePassword =
                                                  !_obscurePassword),
                                          icon: Icon(
                                            _obscurePassword
                                                ? Icons.visibility_outlined
                                                : Icons
                                                    .visibility_off_outlined,
                                          ),
                                        ),
                                      ),
                                      validator: widget
                                          .authController.validatePassword,
                                    ),
                                    const SizedBox(height: 12),
                                    TextFormField(
                                      key: const ValueKey(
                                          'register_confirm_password'),
                                      controller: _confirmController,
                                      obscureText: _obscureConfirm,
                                      textInputAction: TextInputAction.done,
                                      onFieldSubmitted: (_) => _submit(),
                                      decoration: InputDecoration(
                                        labelText: 'Confirm password',
                                        prefixIcon: const Icon(
                                            Icons.lock_reset_outlined),
                                        suffixIcon: IconButton(
                                          tooltip: _obscureConfirm
                                              ? 'Show password'
                                              : 'Hide password',
                                          onPressed: () => setState(() =>
                                              _obscureConfirm =
                                                  !_obscureConfirm),
                                          icon: Icon(
                                            _obscureConfirm
                                                ? Icons.visibility_outlined
                                                : Icons
                                                    .visibility_off_outlined,
                                          ),
                                        ),
                                      ),
                                      validator: (value) => widget
                                          .authController
                                          .validateConfirmPassword(
                                        value,
                                        _passwordController.text,
                                      ),
                                    ),
                                    if (_errorMessage != null) ...[
                                      const SizedBox(height: 14),
                                      AuthErrorBanner(message: _errorMessage!),
                                    ],
                                    const SizedBox(height: 20),
                                    Center(
                                      child: GradientButton(
                                        key: const ValueKey('register_submit'),
                                        onPressed:
                                            _isSubmitting ? null : _submit,
                                        label: _isSubmitting
                                            ? 'Creating account…'
                                            : 'Register',
                                        icon: Icons.person_add_alt_1_outlined,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 40,
                                          vertical: 15,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          'Already have an account?',
                                          style: textTheme.bodyMedium?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                          ),
                                        ),
                                        TextButton(
                                          key: const ValueKey(
                                              'register_go_to_login'),
                                          onPressed: _goToLogin,
                                          child: const Text('Sign In'),
                                        ),
                                      ],
                                    ),
                                    TextButton.icon(
                                      key: const ValueKey(
                                          'register_guest_button'),
                                      onPressed: _isSubmitting
                                          ? null
                                          : _continueAsGuest,
                                      icon: const Icon(
                                          Icons.explore_outlined,
                                          size: 16),
                                      label: const Text('Continue as guest'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
