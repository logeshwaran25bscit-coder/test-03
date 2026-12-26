import 'package:material_ui/material_ui.dart';

class LayerStage {
  const LayerStage({
    required this.label,
    required this.note,
    required this.color,
  });

  final String label;
  final String note;
  final Color color;
}

class ColoringExample {
  const ColoringExample({
    required this.id,
    required this.title,
    required this.tradition,
    required this.period,
    required this.motif,
    required this.summary,
    required this.techniqueHighlight,
    required this.palette,
    required this.stages,
    this.imageAsset,
  });

  final String id;
  final String title;
  final String tradition;
  final String period;
  final String motif;
  final String summary;
  final String techniqueHighlight;
  final List<Color> palette;
  final List<LayerStage> stages;
  final String? imageAsset;
}
