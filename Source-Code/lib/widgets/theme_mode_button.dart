import 'package:material_ui/material_ui.dart';

import '../services/collection_controller.dart';

class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key, required this.controller});

  final CollectionController controller;

  @override
  Widget build(BuildContext context) {
    final (icon, tooltip) = switch (controller.themeMode) {
      ThemeMode.light => (Icons.light_mode_outlined, 'Theme: Light (tap to switch)'),
      ThemeMode.dark => (Icons.dark_mode_outlined, 'Theme: Dark (tap to switch)'),
      ThemeMode.system => (
          Icons.brightness_auto_outlined,
          'Theme: System (tap to switch)',
        ),
    };

    return IconButton(
      onPressed: controller.cycleThemeMode,
      tooltip: tooltip,
      icon: Icon(icon),
    );
  }
}
