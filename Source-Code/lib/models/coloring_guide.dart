import 'package:material_ui/material_ui.dart';

enum GuideCategory {
  pigments('Pigments'),
  mediums('Mediums'),
  traditions('Traditions'),
  preservation('Preservation');

  const GuideCategory(this.label);
  final String label;
}

class GuideStep {
  const GuideStep({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class ColoringGuide {
  const ColoringGuide({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.era,
    required this.origin,
    required this.readMinutes,
    required this.lightfastness,
    required this.artMotif,
    required this.palette,
    required this.overview,
    required this.heritageNote,
    required this.composition,
    required this.steps,
    required this.preservationTips,
    required this.glossary,
    this.imageAsset,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final GuideCategory category;
  final String era;
  final String origin;
  final int readMinutes;
  final String lightfastness;
  final String artMotif;
  final List<Color> palette;
  final String overview;
  final String heritageNote;
  final String composition;
  final List<GuideStep> steps;
  final List<String> preservationTips;
  final List<String> glossary;
  final String? imageAsset;
  final bool isFeatured;
}
