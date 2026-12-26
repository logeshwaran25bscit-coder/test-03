import 'package:material_ui/material_ui.dart';

import 'screens/home_shell.dart';
import 'services/collection_controller.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = CollectionController(StorageService());
  controller.load();
  runApp(ColoraApp(controller: controller));
}

class ColoraApp extends StatelessWidget {
  const ColoraApp({super.key, required this.controller});

  final CollectionController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'Colora',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: controller.themeMode,
          home: HomeShell(controller: controller),
        );
      },
    );
  }
}
