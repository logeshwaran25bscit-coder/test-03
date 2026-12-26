import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';

class CameraColorSampler {
  static Color? sample(
    CameraImage image, {
    double nx = 0.5,
    double ny = 0.5,
    int radius = 2,
  }) {
    if (image.width <= 0 || image.height <= 0 || image.planes.isEmpty) {
      return null;
    }

    final cx = (_clamp(nx, 0, 1) * (image.width - 1)).round();
    final cy = (_clamp(ny, 0, 1) * (image.height - 1)).round();

    var totalR = 0;
    var totalG = 0;
    var totalB = 0;
    var count = 0;

    for (var dy = -radius; dy <= radius; dy++) {
      final y = cy + dy;
      if (y < 0 || y >= image.height) continue;
      for (var dx = -radius; dx <= radius; dx++) {
        final x = cx + dx;
        if (x < 0 || x >= image.width) continue;
        final pixel = _pixelAt(image, x, y);
        if (pixel == null) continue;
        totalR += pixel.$1;
        totalG += pixel.$2;
        totalB += pixel.$3;
        count++;
      }
    }

    if (count == 0) return null;
    return Color.fromRGBO(
      (totalR / count).round(),
      (totalG / count).round(),
      (totalB / count).round(),
      1,
    );
  }

  static (int, int, int)? _pixelAt(CameraImage image, int x, int y) {
    switch (image.format.group) {
      case ImageFormatGroup.bgra8888:
        return _bgraAt(image.planes.first, x, y);
      case ImageFormatGroup.yuv420:
        return _yuv420At(image, x, y);
      case ImageFormatGroup.nv21:
        return _nv21At(image, x, y);
      case ImageFormatGroup.jpeg:
      case ImageFormatGroup.unknown:
        return null;
    }
  }

  static (int, int, int) _bgraAt(Plane plane, int x, int y) {
    final bytesPerPixel = plane.bytesPerPixel ?? 4;
    final stride = math.max(plane.bytesPerRow, bytesPerPixel * 4);
    final bytes = plane.bytes;
    final i = y * stride + x * bytesPerPixel;
    if (i + 2 >= bytes.length) return (0, 0, 0);
    return (bytes[i + 2], bytes[i + 1], bytes[i]);
  }

  static (int, int, int)? _yuv420At(CameraImage image, int x, int y) {
    final planes = image.planes;
    final yPlane = planes[0];
    final yIndex = y * yPlane.bytesPerRow + x * (yPlane.bytesPerPixel ?? 1);
    if (yIndex >= yPlane.bytes.length) return null;
    final yValue = yPlane.bytes[yIndex];

    final chromaX = x ~/ 2;
    final chromaY = y ~/ 2;
    int uValue;
    int vValue;

    if (planes.length >= 3) {
      final uPlane = planes[1];
      final vPlane = planes[2];
      final uIndex = chromaY * uPlane.bytesPerRow +
          chromaX * (uPlane.bytesPerPixel ?? 1);
      final vIndex = chromaY * vPlane.bytesPerRow +
          chromaX * (vPlane.bytesPerPixel ?? 1);
      if (uIndex >= uPlane.bytes.length || vIndex >= vPlane.bytes.length) {
        return null;
      }
      uValue = uPlane.bytes[uIndex];
      vValue = vPlane.bytes[vIndex];
    } else if (planes.length == 2) {
      final uvPlane = planes[1];
      final uvIndex = chromaY * uvPlane.bytesPerRow + chromaX * 2;
      if (uvIndex + 1 >= uvPlane.bytes.length) return null;
      uValue = uvPlane.bytes[uvIndex];
      vValue = uvPlane.bytes[uvIndex + 1];
    } else {
      return null;
    }

    return _yuvToRgb(yValue, uValue, vValue);
  }

  static (int, int, int)? _nv21At(CameraImage image, int x, int y) {
    final bytes = image.planes.first.bytes;
    final yIndex = y * image.width + x;
    if (yIndex >= bytes.length) return null;
    final yValue = bytes[yIndex];
    final chromaBase = image.width * image.height;
    final chromaIndex =
        chromaBase + (y ~/ 2) * image.width + (x ~/ 2) * 2;
    if (chromaIndex + 1 >= bytes.length) return null;
    return _yuvToRgb(yValue, bytes[chromaIndex + 1], bytes[chromaIndex]);
  }

  static (int, int, int) _yuvToRgb(int y, int u, int v) {
    final c = y - 16;
    final d = u - 128;
    final e = v - 128;
    return (
      _clampByte((298 * c + 409 * e + 128) >> 8),
      _clampByte((298 * c - 100 * d - 208 * e + 128) >> 8),
      _clampByte((298 * c + 516 * d + 128) >> 8),
    );
  }

  static double _clamp(double value, double min, double max) =>
      math.min(math.max(value, min), max);

  static int _clampByte(int value) => value.clamp(0, 255);
}
