import 'package:colora/models/custom_gradient.dart';
import 'package:colora/screens/gradient_studio_screen.dart';
import 'package:colora/services/collection_controller.dart';
import 'package:colora/services/storage_service.dart';
import 'package:colora/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('custom gradient serializes to CSS, Dart, SVG and JSON', () {
    final gradient = CustomGradient(
      id: 'g1',
      name: 'Sunset',
      colors: [AppTheme.purple, AppTheme.teal],
      angle: 90,
    );

    expect(gradient.toCss(), 'linear-gradient(90deg, #6E4BE8, #14A6A0)');
    expect(gradient.toDart(), contains('LinearGradient('));
    expect(gradient.toDart(), contains('Color(0xFF6E4BE8)'));
    expect(gradient.toSvg(), contains('<linearGradient'));
    expect(gradient.toSvg(), contains('stop-color="#14A6A0"'));

    final restored = CustomGradient.fromJson(gradient.toJson());
    expect(restored.name, 'Sunset');
    expect(restored.angle, 90);
    expect(restored.colors.length, 2);
    expect(CustomGradient.hexOf(restored.colors.first), '#6E4BE8');
  });

  test('collection controller persists custom gradients', () async {
    final controller = CollectionController(StorageService());
    await controller.load();

    final saved = await controller.saveGradient(
      const CustomGradient(
        id: '',
        name: 'Studio Blend',
        colors: [Color(0xFF2E4FA3), Color(0xFFE6A93A)],
        angle: 45,
      ),
    );
    expect(saved.id, isNotEmpty);

    final reloaded = CollectionController(StorageService());
    await reloaded.load();
    expect(reloaded.customGradients.length, 1);
    expect(reloaded.customGradients.first.name, 'Studio Blend');
    expect(reloaded.customGradients.first.angle, 45);

    await reloaded.deleteGradient(saved.id);
    final cleared = CollectionController(StorageService());
    await cleared.load();
    expect(cleared.customGradients, isEmpty);
  });

  testWidgets('gradient studio creates, saves and exports a gradient',
      (tester) async {
    final controller = CollectionController(StorageService());
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: GradientStudioScreen(controller: controller),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Gradient Studio'), findsOneWidget);
    expect(find.text('Color Stops'), findsOneWidget);
    expect(find.text('Save Gradient'), findsOneWidget);
    expect(find.text('Export'), findsOneWidget);

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Use color'), findsOneWidget);
    await tester.tap(find.text('Use color'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Gradient'));
    await tester.pumpAndSettle();
    expect(controller.customGradients.length, 1);
    expect(find.text('Update Saved'), findsOneWidget);

    await tester.tap(find.text('Export').first);
    await tester.pumpAndSettle();
    expect(find.text('Export gradient'), findsOneWidget);
    expect(find.text('linear-gradient(135deg, #6E4BE8, #14A6A0, #14A6A0)'), findsOneWidget);
  });
}
