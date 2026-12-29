import 'package:camera/camera.dart';
import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:colora/main.dart';
import 'package:colora/services/auth_controller.dart';
import 'package:colora/services/camera_color_sampler.dart';
import 'package:colora/services/collection_controller.dart';
import 'package:colora/services/color_identification.dart';
import 'package:colora/services/storage_service.dart';
import 'package:colora/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

CameraImage _bgraImage(int width, int height, Color color) {
  final r = (color.r * 255).round();
  final g = (color.g * 255).round();
  final b = (color.b * 255).round();
  final bytes = Uint8List(width * height * 4);
  for (var i = 0; i < width * height; i++) {
    bytes[i * 4] = b;
    bytes[i * 4 + 1] = g;
    bytes[i * 4 + 2] = r;
    bytes[i * 4 + 3] = 255;
  }
  return CameraImage.fromPlatformInterface(
    CameraImageData(
      width: width,
      height: height,
      format: const CameraImageFormat(ImageFormatGroup.bgra8888, raw: 35),
      planes: [
        CameraImagePlane(
          bytes: bytes,
          bytesPerRow: width * 4,
          bytesPerPixel: 4,
          height: height,
          width: width,
        ),
      ],
    ),
  );
}

CameraImage _yuv420Image(int width, int height, int y, int u, int v) {
  return CameraImage.fromPlatformInterface(
    CameraImageData(
      width: width,
      height: height,
      format: const CameraImageFormat(ImageFormatGroup.yuv420, raw: 35),
      planes: [
        CameraImagePlane(
          bytes: Uint8List(width * height)..fillRange(0, width * height, y),
          bytesPerRow: width,
          bytesPerPixel: 1,
          height: height,
          width: width,
        ),
        CameraImagePlane(
          bytes: Uint8List((width ~/ 2) * (height ~/ 2))
            ..fillRange(0, (width ~/ 2) * (height ~/ 2), u),
          bytesPerRow: width ~/ 2,
          bytesPerPixel: 1,
          height: height ~/ 2,
          width: width ~/ 2,
        ),
        CameraImagePlane(
          bytes: Uint8List((width ~/ 2) * (height ~/ 2))
            ..fillRange(0, (width ~/ 2) * (height ~/ 2), v),
          bytesPerRow: width ~/ 2,
          bytesPerPixel: 1,
          height: height ~/ 2,
          width: width ~/ 2,
        ),
      ],
    ),
  );
}

void main() {
  test('identifies a sampled pigment color accurately', () {
    const ultramarine = Color(0xFF234E8C);
    final match = identifyColor(ultramarine);

    expect(match.pigment.id, 'ultramarine');
    expect(match.deltaE, lessThan(1));
    expect(match.hexCode, '#234E8C');
    expect(match.matchLabel, 'Close pigment match');
    expect(match.name, contains('Blue'));
  });

  test('describes neutral and vivid colors', () {
    expect(describeColor(const Color(0xFFFFFFFF)), 'White');
    expect(describeColor(const Color(0xFF121212)), 'Black');
    expect(describeColor(const Color(0xFFC53B29)), contains('Red'));
  });

  test('samples a BGRA camera frame', () {
    const target = Color(0xFF234E8C);
    final image = _bgraImage(8, 8, target);

    final sampled = CameraColorSampler.sample(image, radius: 1);
    expect(sampled, isNotNull);
    expect(sampled!.r, closeTo(target.r, 0.01));
    expect(sampled.g, closeTo(target.g, 0.01));
    expect(sampled.b, closeTo(target.b, 0.01));
  });

  test('samples a YUV420 camera frame', () {
    final image = _yuv420Image(8, 8, 81, 90, 240);
    final sampled = CameraColorSampler.sample(image, radius: 1);

    expect(sampled, isNotNull);
    expect(sampled!.r * 255, greaterThan(240));
    expect(sampled.g * 255, lessThan(20));
    expect(sampled.b * 255, lessThan(20));
  });

  test('theme uses lavender, purple, teal, rounded cards and gradients', () {
    final light = AppTheme.light();
    expect(light.colorScheme.primary, AppTheme.purple);
    expect(light.colorScheme.secondary, AppTheme.teal);
    expect(light.scaffoldBackgroundColor, AppTheme.lavender);
    expect(light.cardTheme.shape, isA<RoundedRectangleBorder>());
    expect(
      ((light.cardTheme.shape! as RoundedRectangleBorder).borderRadius
              as BorderRadius)
          .topLeft
          .x,
      greaterThanOrEqualTo(20),
    );
    expect(AppTheme.primaryGradient.colors, [AppTheme.purple, AppTheme.teal]);

    final dark = AppTheme.dark();
    expect(dark.scaffoldBackgroundColor, AppTheme.plumDark);
    expect(dark.colorScheme.primary, isNot(AppTheme.purple));
  });

  testWidgets('Encyclopedia and Discover expose the AI color scanner', (tester) async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/camera'),
          (call) async => call.method == 'availableCameras' ? <Map<String, dynamic>>[] : null,
        );
    SharedPreferences.setMockInitialValues({});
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

    await tester.tap(find.text('Scan a Color').first);
    await tester.pumpAndSettle();

    expect(find.text('AI Color Scanner'), findsOneWidget);
    expect(find.text('Camera unavailable'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
