import 'package:material_ui/material_ui.dart';

class Pigment {
  const Pigment({
    required this.id,
    required this.name,
    required this.historicalName,
    required this.color,
    required this.family,
    required this.origin,
    required this.era,
    required this.lightfastness,
    required this.opacity,
    required this.description,
    required this.handlingNote,
    required this.pairingIds,
    required this.meaning,
    required this.culturalSignificance,
    required this.artisticUses,
  });

  final String id;
  final String name;
  final String historicalName;
  final Color color;
  final String family;
  final String origin;
  final String era;
  final String lightfastness;
  final String opacity;
  final String description;
  final String handlingNote;
  final List<String> pairingIds;
  final String meaning;
  final String culturalSignificance;
  final List<String> artisticUses;

  String get hexCode {
    final argb = color.toARGB32();
    final rgb = argb & 0x00FFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }
}
