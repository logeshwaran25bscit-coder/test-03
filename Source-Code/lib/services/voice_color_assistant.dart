import 'package:material_ui/material_ui.dart';

import '../data/pigments_data.dart';
import '../models/pigment.dart';
import 'color_identification.dart';

class VoiceColorAnswer {
  const VoiceColorAnswer({
    required this.spokenText,
    required this.displayText,
    this.pigment,
    this.color,
  });

  final String spokenText;
  final String displayText;
  final Pigment? pigment;
  final Color? color;
}

class VoiceColorAssistant {
  static VoiceColorAnswer answer(String question, {Color? currentColor}) {
    final q = question.trim().toLowerCase();
    if (q.isEmpty) {
      return const VoiceColorAnswer(
        spokenText:
            'Ask me about any color, like tell me about ultramarine or what is this color.',
        displayText:
            'Ask about any color, e.g. "Tell me about ultramarine", "What pigment is blue?", or "What is this color?"',
      );
    }

    final hex = _extractHex(q);
    if (hex != null) {
      final color = Color(0xFF000000 | hex);
      final match = identifyColor(color);
      final text =
          '${match.name}, ${match.hexCode}. Closest heritage pigment: ${match.pigment.name}, ${match.pigment.historicalName}. ${match.pigment.description}';
      return VoiceColorAnswer(
        spokenText: text,
        displayText: text,
        pigment: match.pigment,
        color: color,
      );
    }

    if (_asksAboutCurrent(q)) {
      if (currentColor == null) {
        return const VoiceColorAnswer(
          spokenText:
              'I do not see a live color yet. Open the live color camera and point it at something.',
          displayText:
              'No live color detected yet. Open Live Color Camera and point it at a surface, then ask again.',
        );
      }
      final match = identifyColor(currentColor);
      final text =
          'This looks like ${match.name}, ${match.hexCode}. Closest heritage pigment: ${match.pigment.name} (${match.pigment.historicalName}). ${match.pigment.description}';
      return VoiceColorAnswer(
        spokenText: text,
        displayText: text,
        pigment: match.pigment,
        color: currentColor,
      );
    }

    final pigment = _findPigment(q);
    if (pigment != null) {
      if (_asksAboutHandling(q)) {
        final text =
            '${pigment.name} handling: ${pigment.handlingNote} Lightfastness is ${pigment.lightfastness}.';
        return VoiceColorAnswer(
          spokenText: text,
          displayText: text,
          pigment: pigment,
          color: pigment.color,
        );
      }
      if (_asksAboutOrigin(q)) {
        final text =
            '${pigment.name}, historically ${pigment.historicalName}, comes from ${pigment.origin}. Era: ${pigment.era}.';
        return VoiceColorAnswer(
          spokenText: text,
          displayText: text,
          pigment: pigment,
          color: pigment.color,
        );
      }
      final text =
          '${pigment.name} (${pigment.historicalName}) is ${pigment.hexCode}. ${pigment.description} Origin: ${pigment.origin}. Era: ${pigment.era}. Lightfastness: ${pigment.lightfastness}.';
      return VoiceColorAnswer(
        spokenText: text,
        displayText: text,
        pigment: pigment,
        color: pigment.color,
      );
    }

    final byColor = _findByColorName(q);
    if (byColor != null) {
      final text =
          'For ${byColor.query}, a close heritage pigment is ${byColor.pigment.name} (${byColor.pigment.hexCode}). ${byColor.pigment.description}';
      return VoiceColorAnswer(
        spokenText: text,
        displayText: text,
        pigment: byColor.pigment,
        color: byColor.pigment.color,
      );
    }

    return const VoiceColorAnswer(
      spokenText:
          'I could not find that color. Try a pigment name like ultramarine, a color name like blue, or a hex code.',
      displayText:
          'No match found. Try a pigment name (e.g. "ultramarine"), a color name ("blue pigment"), or a hex code ("#234E8C").',
    );
  }

  static bool _asksAboutCurrent(String q) {
    return q.contains('this color') ||
        q.contains('current color') ||
        q.contains('what am i looking at') ||
        q.contains('what color is this') ||
        q.contains('identify this');
  }

  static bool _asksAboutHandling(String q) {
    return q.contains('care') ||
        q.contains('handle') ||
        q.contains('handling') ||
        q.contains('preserve') ||
        q.contains('preservation') ||
        q.contains('safe') ||
        q.contains('toxic');
  }

  static bool _asksAboutOrigin(String q) {
    return q.contains('where') ||
        q.contains('origin') ||
        q.contains('from') && q.contains('come') ||
        q.contains('history');
  }

  static int? _extractHex(String q) {
    final match = RegExp(r'#?([0-9a-f]{6})\b').firstMatch(q);
    if (match == null) return null;
    return int.tryParse(match.group(1)!, radix: 16);
  }

  static Pigment? _findPigment(String q) {
    Pigment? best;
    var bestScore = 0;
    for (final pigment in curatedPigments) {
      var score = 0;
      final name = pigment.name.toLowerCase();
      final historical = pigment.historicalName.toLowerCase();
      final id = pigment.id.replaceAll('_', ' ');
      if (q.contains(name)) score += 100;
      if (q.contains(historical)) score += 90;
      if (q.contains(id)) score += 100;
      for (final token in name.split(RegExp(r'\s+'))) {
        if (token.length > 3 && q.contains(token)) score += 20;
      }
      for (final token in historical.split(RegExp(r'[^a-z]+'))) {
        if (token.length > 3 && q.contains(token)) score += 10;
      }
      if (score > bestScore) {
        bestScore = score;
        best = pigment;
      }
    }
    return bestScore >= 20 ? best : null;
  }

  static ({Pigment pigment, String query})? _findByColorName(String q) {
    const named = <String, Color>{
      'red': Color(0xFFD32F2F),
      'crimson': Color(0xFFB71C1C),
      'orange': Color(0xFFF57C00),
      'yellow': Color(0xFFFBC02D),
      'gold': Color(0xFFD89B34),
      'green': Color(0xFF388E3C),
      'teal': Color(0xFF00897B),
      'blue': Color(0xFF1E88E5),
      'indigo': Color(0xFF3949AB),
      'purple': Color(0xFF8E24AA),
      'violet': Color(0xFF7E57C2),
      'pink': Color(0xFFEC407A),
      'rose': Color(0xFFC96E60),
      'brown': Color(0xFF6D4C41),
      'sienna': Color(0xFFA64B2A),
      'ochre': Color(0xFFC89135),
      'white': Color(0xFFF5F5F5),
      'black': Color(0xFF212121),
      'gray': Color(0xFF757575),
      'grey': Color(0xFF757575),
    };
    for (final entry in named.entries) {
      if (q.contains(entry.key)) {
        final match = identifyColor(entry.value);
        return (pigment: match.pigment, query: entry.key);
      }
    }
    return null;
  }
}
