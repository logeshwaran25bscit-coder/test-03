import 'package:material_ui/material_ui.dart';

import 'screens/auth_gate.dart';
import 'screens/home_shell.dart';
import 'services/auth_controller.dart';
import 'services/collection_controller.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  final controller = CollectionController(storage);
  final authController = AuthController(storage);
  await Future.wait([controller.load(), authController.load()]);
  runApp(ColoraApp(controller: controller, authController: authController));
}

class ColoraApp extends StatelessWidget {
  const ColoraApp({
    super.key,
    required this.controller,
    required this.authController,
  });

  final CollectionController controller;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, authController]),
      builder: (context, _) {
        return MaterialApp(
          title: 'Colora',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: controller.themeMode,
          home: authController.isSignedIn
              ? HomeShell(
                  controller: controller,
                  authController: authController,
                )
              : AuthGate(
                  authController: authController,
                  collectionController: controller,
                ),
        );
      },
    );
  }
}
