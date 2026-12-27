import 'dart:convert';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum GradientKind { linear, radial }

class CustomGradient {
  const CustomGradient({
    required this.id,
    required this.name,
    required this.colors,
    this.angle = 135,
    this.kind = GradientKind.linear,
    this.createdAtIso = '',
  });

  final String id;
  final String name;
  final List<Color> colors;
  final double angle;
  final GradientKind kind;
  final String createdAtIso;

  static String hexOf(Color color) =>
      '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  static Color? tryParseHex(String raw) {
    var value = raw.trim().replaceFirst('#', '');
    if (value.length == 3) {
      value = value.split('').map((c) => '$c$c').join();
    }
    if (value.length != 6) return null;
    final parsed = int.tryParse(value, radix: 16);
    if (parsed == null) return null;
    return Color(0xFF000000 | parsed);
  }

  String get cssStops => colors.map(hexOf).join(', ');

  Gradient toFlutterGradient() {
    final stops = colors.length == 1
        ? <double>[0]
        : List<double>.generate(
            colors.length,
            (i) => i / (colors.length - 1),
          );
    if (kind == GradientKind.radial) {
      return RadialGradient(
        colors: colors,
        stops: stops,
        center: Alignment.center,
        radius: 0.85,
      );
    }
    final radians = (angle - 90) * math.pi / 180;
    final dx = math.cos(radians);
    final dy = math.sin(radians);
    return LinearGradient(
      colors: colors,
      stops: stops,
      begin: Alignment(-dx, -dy),
      end: Alignment(dx, dy),
    );
  }

  String toCss() {
    if (kind == GradientKind.radial) {
      return 'radial-gradient(circle, $cssStops)';
    }
    return 'linear-gradient(${angle.round()}deg, $cssStops)';
  }

  String toDart() {
    final stops = colors.length == 1
        ? 'const <double>[0]'
        : 'List<double>.generate(${colors.length}, (i) => i / ${colors.length - 1})';
    final hexColors = colors.map((c) => 'Color(0xFF${hexOf(c).substring(1)})').join(',\n      ');
    if (kind == GradientKind.radial) {
      return 'RadialGradient(\n'
          '  colors: [\n      $hexColors,\n  ],\n'
          '  stops: $stops,\n'
          '  center: Alignment.center,\n'
          '  radius: 0.85,\n'
          ')';
    }
    final radians = (angle - 90) * math.pi / 180;
    final dx = math.cos(radians).toStringAsFixed(3);
    final dy = math.sin(radians).toStringAsFixed(3);
    return 'LinearGradient(\n'
        '  colors: [\n      $hexColors,\n  ],\n'
        '  stops: $stops,\n'
        '  begin: Alignment(${(-math.cos(radians)).toStringAsFixed(3)}, ${(-math.sin(radians)).toStringAsFixed(3)}),\n'
        '  end: Alignment($dx, $dy),\n'
        ')';
  }

  String toSvg() {
    final stops = colors.length == 1
        ? 'offset="0%" stop-color="${hexOf(colors.first)}"'
        : colors.asMap().entries.map((entry) {
            final pct = (entry.key / (colors.length - 1) * 100).round();
            return 'offset="$pct%" stop-color="${hexOf(entry.value)}"';
          }).join('\n      ');
    final gradientDef = kind == GradientKind.radial
        ? '<radialGradient id="colora" cx="50%" cy="50%" r="70%">'
        : () {
            final radians = angle * math.pi / 180;
            final dx = math.sin(radians) * 50;
            final dy = -math.cos(radians) * 50;
            final x1 = (50 - dx).toStringAsFixed(1);
            final y1 = (50 - dy).toStringAsFixed(1);
            final x2 = (50 + dx).toStringAsFixed(1);
            final y2 = (50 + dy).toStringAsFixed(1);
            return '<linearGradient id="colora" x1="$x1%" y1="$y1%" x2="$x2%" y2="$y2%">';
          }();
    return '<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="800" viewBox="0 0 1200 800">\n'
        '  <defs>\n'
        '    $gradientDef\n'
        '      $stops\n'
        '    </${kind == GradientKind.radial ? 'radialGradient' : 'linearGradient'}>\n'
        '  </defs>\n'
        '  <rect width="1200" height="800" fill="url(#colora)"/>\n'
        '</svg>\n';
  }

  String toJsonString() => jsonEncode(toJson());

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'colors': colors.map(hexOf).toList(),
        'angle': angle,
        'kind': kind.name,
        'createdAtIso': createdAtIso,
      };

  factory CustomGradient.fromJson(Map<String, dynamic> json) {
    final rawColors = json['colors'];
    final parsed = rawColors is List
        ? rawColors
            .map((e) => e is String ? tryParseHex(e) : null)
            .whereType<Color>()
            .toList()
        : <Color>[];
    final colors = parsed.length >= 2 ? parsed : [AppTheme.purple, AppTheme.teal];
    final kindName = json['kind'] as String?;
    final kind = GradientKind.values.firstWhere(
      (e) => e.name == kindName,
      orElse: () => GradientKind.linear,
    );
    final angle = (json['angle'] as num?)?.toDouble() ?? 135;
    return CustomGradient(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Custom Gradient',
      colors: colors,
      angle: angle,
      kind: kind,
      createdAtIso: json['createdAtIso'] as String? ?? '',
    );
  }

  CustomGradient copyWith({
    String? id,
    String? name,
    List<Color>? colors,
    double? angle,
    GradientKind? kind,
  }) {
    return CustomGradient(
      id: id ?? this.id,
      name: name ?? this.name,
      colors: colors ?? this.colors,
      angle: angle ?? this.angle,
      kind: kind ?? this.kind,
      createdAtIso: createdAtIso,
    );
  }
}
