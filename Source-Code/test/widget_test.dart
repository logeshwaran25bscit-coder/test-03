import 'package:colora/main.dart';
import 'package:colora/models/saved_item.dart';
import 'package:colora/services/collection_controller.dart';
import 'package:colora/services/storage_service.dart';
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

    await tester.pumpWidget(ColoraApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Colora'), findsOneWidget);
    expect(find.text('Heritage Progress'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Guide'),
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

  testWidgets('opens Examples gallery and interactive studio', (tester) async {
    final controller = CollectionController(StorageService());
    await controller.load();

    await tester.pumpWidget(ColoraApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Examples'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Examples & Pigments'), findsOneWidget);
    expect(find.text('Buon Fresco Archway Study'), findsOneWidget);

    await tester.tap(find.text('Buon Fresco Archway Study'));
    await tester.pumpAndSettle();

    expect(find.text('Interactive Layer Breakdown'), findsOneWidget);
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
