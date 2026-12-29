import 'package:colora/main.dart';
import 'package:colora/data/pigments_data.dart';
import 'package:colora/models/saved_item.dart';
import 'package:colora/screens/pigment_encyclopedia_screen.dart';
import 'package:colora/services/auth_controller.dart';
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

  testWidgets('navigates across Colora tabs and saves a guide', (tester) async {
    final controller = CollectionController(StorageService());
    await controller.load();
    final authController = AuthController(StorageService());
    await authController.load();
    await authController.continueAsGuest();

    await tester.pumpWidget(
      ColoraApp(controller: controller, authController: authController),
    );
    await tester.pumpAndSettle();

    expect(find.text('World Color Encyclopedia'), findsOneWidget);
    expect(find.text('Scan a Color'), findsOneWidget);
    expect(find.text('Color of the Day'), findsOneWidget);

    await tester.tap(find.text('Color of the Day'));
    await tester.pumpAndSettle();
    expect(find.text('Full Encyclopedia Entry'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Encyclopedia'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Guides'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Art Coloring Guide'), findsOneWidget);
    expect(find.text('Lapis Lazuli & Ultramarine'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Fresco');
    await tester.pumpAndSettle();
    expect(find.text('Buon Fresco True Plaster'), findsOneWidget);
    expect(find.text('Lapis Lazuli & Ultramarine'), findsNothing);

    await controller.toggleSaved(SavedItemType.guide, 'buon-fresco');
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Collection'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Saved Collection'), findsOneWidget);
    expect(find.text('Buon Fresco True Plaster'), findsOneWidget);
  });

  testWidgets('opens encyclopedia entry from the main feature', (tester) async {
    final controller = CollectionController(StorageService());
    await controller.load();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: PigmentEncyclopediaScreen(
          pigment: curatedPigments.first,
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Color Encyclopedia'), findsOneWidget);
    expect(find.text(curatedPigments.first.name), findsWidgets);
  });

  test('collection controller persists saved notes and theme mode', () async {
    final controller = CollectionController(StorageService());
    await controller.load();

    await controller.updateNote(
      SavedItemType.pigment,
      'ultramarine',
      'Pairs warmly with raw ochre.',
    );
    await controller.setThemeMode(ThemeMode.dark);

    final reloaded = CollectionController(StorageService());
    await reloaded.load();

    expect(reloaded.isSaved(SavedItemType.pigment, 'ultramarine'), isTrue);
    expect(
      reloaded.getSavedItem(SavedItemType.pigment, 'ultramarine')?.note,
      'Pairs warmly with raw ochre.',
    );
    expect(reloaded.themeMode, ThemeMode.dark);
  });
}
