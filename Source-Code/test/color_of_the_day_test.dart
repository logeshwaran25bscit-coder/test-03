import 'package:colora/data/color_of_the_day.dart';
import 'package:colora/data/pigments_data.dart';
import 'package:colora/screens/color_of_the_day_screen.dart';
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

  test('selects a deterministic pigment with facts for every day', () {
    final day = DateTime(2026, 12, 27);
    final first = colorOfTheDayFor(day);
    final again = colorOfTheDayFor(day);
    final next = colorOfTheDayFor(day.add(const Duration(days: 1)));

    expect(first.date, day);
    expect(first.pigment.id, again.pigment.id);
    expect(next.pigment.id, isNot(first.pigment.id));
    expect(first.facts, isNotEmpty);
    expect(curatedPigments.length, 24);

    for (var offset = 1; offset < curatedPigments.length; offset++) {
      expect(
        colorOfTheDayFor(day.add(Duration(days: offset))).pigment.id,
        isNot(first.pigment.id),
      );
    }
    expect(
      colorOfTheDayFor(day.add(Duration(days: curatedPigments.length))).pigment.id,
      first.pigment.id,
    );

    for (final pigment in curatedPigments) {
      expect(pigmentInterestingFacts[pigment.id], isNotNull);
      expect(pigmentInterestingFacts[pigment.id]!.length, greaterThanOrEqualTo(2));
    }

    expect(colorOfTheDayWindow(day).length, 10);
  });

  testWidgets('displays daily color meaning, history and facts', (tester) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = CollectionController(StorageService());
    await controller.load();
    final entry = colorOfTheDayFor(DateTime(2026, 12, 27));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ColorOfTheDayScreen(
          controller: controller,
          initialDate: entry.date,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Color of the Day'), findsOneWidget);
    expect(find.text(entry.pigment.name), findsWidgets);
    expect(find.text(entry.pigment.hexCode), findsOneWidget);
    expect(find.text('Full Encyclopedia Entry'), findsOneWidget);
    expect(find.text('Meaning'), findsOneWidget);
    expect(find.text('History & Origin'), findsOneWidget);
    expect(find.text('Interesting Facts'), findsOneWidget);
    expect(find.text(entry.facts.first), findsOneWidget);
  });
}
