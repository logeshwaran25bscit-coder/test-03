import 'package:material_ui/material_ui.dart';

import '../services/auth_controller.dart';
import '../services/collection_controller.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({
    super.key,
    required this.authController,
    this.collectionController,
  });

  final AuthController authController;
  final CollectionController? collectionController;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _showRegister = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      child: _showRegister
          ? RegisterScreen(
              key: const ValueKey('register_page'),
              authController: widget.authController,
              collectionController: widget.collectionController,
              onSignInTap: () => setState(() => _showRegister = false),
            )
          : LoginScreen(
              key: const ValueKey('login_page'),
              authController: widget.authController,
              collectionController: widget.collectionController,
              onRegisterTap: () => setState(() => _showRegister = true),
            ),
    );
  }
}
