import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/pigments_data.dart';
import '../models/pigment.dart';

class ColorMatch {
  const ColorMatch({
    required this.color,
    required this.name,
    required this.pigment,
    required this.deltaE,
    required this.matchLabel,
  });

  final Color color;
  final String name;
  final Pigment pigment;
  final double deltaE;
  final String matchLabel;

  String get hexCode {
    final rgb = color.toARGB32() & 0x00FFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  String get rgbLabel {
    final r = (color.r * 255).round();
    final g = (color.g * 255).round();
    final b = (color.b * 255).round();
    return 'RGB($r, $g, $b)';
  }
}

ColorMatch identifyColor(Color color) {
  final closest = _closestPigment(color);
  final deltaE = closest.deltaE;
  final label = deltaE < 10
      ? 'Close pigment match'
      : deltaE < 22
          ? 'Similar heritage tone'
          : deltaE < 38
              ? 'Nearest heritage pigment'
              : 'Closest curated pigment';

  return ColorMatch(
    color: color,
    name: describeColor(color),
    pigment: closest.pigment,
    deltaE: deltaE,
    matchLabel: label,
  );
}

({Pigment pigment, double deltaE}) _closestPigment(Color color) {
  final target = _toLab(color);
  var best = curatedPigments.first;
  var bestDistance = double.infinity;

  for (final pigment in curatedPigments) {
    final distance = _deltaE(target, _toLab(pigment.color));
    if (distance < bestDistance) {
      bestDistance = distance;
      best = pigment;
    }
  }

  return (pigment: best, deltaE: bestDistance);
}

String describeColor(Color color) {
  final hsv = HSVColor.fromColor(color);
  final s = hsv.saturation;
  final v = hsv.value;

  if (s < 0.12) {
    if (v >= 0.94) return 'White';
    if (v >= 0.78) return 'Off-white';
    if (v >= 0.58) return 'Light gray';
    if (v >= 0.36) return 'Gray';
    if (v >= 0.16) return 'Charcoal';
    return 'Black';
  }

  final hue = hsv.hue;
  final hueName = hue < 12 || hue >= 345
      ? 'Red'
      : hue < 28
          ? 'Vermilion'
          : hue < 45
              ? 'Orange'
              : hue < 65
                  ? 'Amber'
                  : hue < 80
                      ? 'Yellow'
                      : hue < 105
                          ? 'Chartreuse'
                          : hue < 150
                              ? 'Green'
                              : hue < 175
                                  ? 'Emerald'
                                  : hue < 195
                                      ? 'Teal'
                                      : hue < 215
                                          ? 'Cyan'
                                          : hue < 250
                                              ? 'Blue'
                                              : hue < 275
                                                  ? 'Indigo'
                                                  : hue < 305
                                                      ? 'Violet'
                                                      : hue < 330
                                                          ? 'Magenta'
                                                          : 'Rose';

  final tone = v < 0.30
      ? 'Deep'
      : v < 0.48
          ? 'Dark'
          : s < 0.30
              ? 'Muted'
              : v > 0.88 && s < 0.65
                  ? 'Pale'
                  : v > 0.80 && s > 0.65
                      ? 'Vivid'
                      : '';

  return tone.isEmpty ? hueName : '$tone $hueName';
}

({double l, double a, double b}) _toLab(Color color) {
  final r = _linearize(color.r);
  final g = _linearize(color.g);
  final b = _linearize(color.b);

  final x = (0.4124564 * r + 0.3575761 * g + 0.1804375 * b) / 0.95047;
  final y = 0.2126729 * r + 0.7151522 * g + 0.0721750 * b;
  final z = (0.0193339 * r + 0.1191920 * g + 0.9503041 * b) / 1.08883;

  final fx = _labF(x);
  final fy = _labF(y);
  final fz = _labF(z);

  return (
    l: 116 * fy - 16,
    a: 500 * (fx - fy),
    b: 200 * (fy - fz),
  );
}

double _linearize(double channel) =>
    channel <= 0.04045 ? channel / 12.92 : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

double _labF(double t) =>
    t > 0.008856 ? math.pow(t, 1 / 3).toDouble() : 7.787 * t + 16 / 116;

double _deltaE(
  ({double l, double a, double b}) x,
  ({double l, double a, double b}) y,
) {
  final dl = x.l - y.l;
  final da = x.a - y.a;
  final db = x.b - y.b;
  return math.sqrt(dl * dl + da * da + db * db);
}
