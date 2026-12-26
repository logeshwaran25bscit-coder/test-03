import 'package:material_ui/material_ui.dart';

import '../models/coloring_example.dart';

const List<ColoringExample> curatedExamples = [
  ColoringExample(
    id: 'ex-fresco-arches',
    title: 'Buon Fresco Archway Study',
    tradition: 'Italian Renaissance Fresco',
    period: '15th c.',
    motif: 'fresco',
    imageAsset: 'assets/images/fresco_study.jpg',
    summary:
        'Demonstrates how cool muted sky washes, raw ochre plaster arches, and transparent olive foliage sit calmly inside carbonated lime plaster.',
    techniqueHighlight:
        'Notice how every color sits a step softer and chalkier after drying—harmony relies on warm-vs-cool contrast rather than loud saturation.',
    palette: [
      Color(0xFFE7DFD0),
      Color(0xFF7D9CB8),
      Color(0xFFB9884B),
      Color(0xFF6B7F62),
    ],
    stages: [
      LayerStage(
        label: '1. Lime Ground',
        note: 'Fresh damp intonaco plaster tones the background warm ivory.',
        color: Color(0xFFE7DFD0),
      ),
      LayerStage(
        label: '2. Ochre Sketch',
        note: 'Architectural columns and arches mapped in dilute Roman ochre.',
        color: Color(0xFFB9884B),
      ),
      LayerStage(
        label: '3. Sky Wash',
        note: 'Airy ultramarine diluted with water creates receding depth.',
        color: Color(0xFF7D9CB8),
      ),
      LayerStage(
        label: '4. Olive Foliage',
        note: 'Crisp terre verte leaf clusters unify the arch framing.',
        color: Color(0xFF6B7F62),
      ),
    ],
  ),
  ColoringExample(
    id: 'ex-miniature-lotus',
    title: 'Burnished Lotus Folio',
    tradition: 'Indian Miniature Heritage',
    period: '17th c.',
    motif: 'miniature',
    imageAsset: 'assets/images/miniature_study.jpg',
    summary:
        'Opaque mineral lotus petals framed inside a scalloped lapis and marigold border on multi-layer burnished cotton wasli paper.',
    techniqueHighlight:
        'Flat, matte planes gain jewel-like vibrancy from dark fine-line contouring and crisp contrast between cool malachite leaves and warm coral blossoms.',
    palette: [
      Color(0xFFEDE2CC),
      Color(0xFF234E8C),
      Color(0xFFC96E60),
      Color(0xFF2F7D63),
      Color(0xFFD89B34),
    ],
    stages: [
      LayerStage(
        label: '1. Wasli Paper',
        note: 'Burnished cotton rag surface establishes a smooth warm ivory base.',
        color: Color(0xFFEDE2CC),
      ),
      LayerStage(
        label: '2. Border Field',
        note: 'Rich mineral lapis anchors the scalloped outer margin.',
        color: Color(0xFF234E8C),
      ),
      LayerStage(
        label: '3. Flat Botanicals',
        note: 'Malachite leaves and madder rose petals laid cleanly without ridges.',
        color: Color(0xFFC96E60),
      ),
      LayerStage(
        label: '4. Gold & Linework',
        note: 'Marigold ochre highlights and fine ink contours bring instant rhythm.',
        color: Color(0xFFD89B34),
      ),
    ],
  ),
  ColoringExample(
    id: 'ex-ukiyoe-camellia',
    title: 'Indigo Wave & Camellia',
    tradition: 'Edo Woodblock (Nishiki-e)',
    period: '18th c.',
    motif: 'woodblock',
    imageAsset: 'assets/images/ukiyoe_study.jpg',
    summary:
        'Separate carved cherrywood plates align crisp sumi key lines, soft coral camellia blossoms, and graduated indigo wave washes.',
    techniqueHighlight:
        'Limited color plates create surprising richness by letting natural unprinted kozo paper double as sunlit cloud highlights.',
    palette: [
      Color(0xFFF0E8D7),
      Color(0xFF213C5E),
      Color(0xFF6B8FB3),
      Color(0xFFC96E60),
      Color(0xFF6B7F62),
    ],
    stages: [
      LayerStage(
        label: '1. Washi Sheet',
        note: 'Warm cream kozo paper acts as negative space and cloud highlight.',
        color: Color(0xFFF0E8D7),
      ),
      LayerStage(
        label: '2. Key-Block Line',
        note: 'Crisp wave and blossom contours anchor every color registration.',
        color: Color(0xFF213C5E),
      ),
      LayerStage(
        label: '3. Bokashi Blue',
        note: 'Graduated indigo wash gives flowing horizontal movement to water.',
        color: Color(0xFF6B8FB3),
      ),
      LayerStage(
        label: '4. Coral Accent',
        note: 'Muted madder blossoms balance cool blue with gentle warmth.',
        color: Color(0xFFC96E60),
      ),
    ],
  ),
  ColoringExample(
    id: 'ex-mineral-palette',
    title: 'Atelier Mineral Grinding',
    tradition: 'Natural Pigment Workshop',
    period: 'Timeless',
    motif: 'mineral',
    imageAsset: 'assets/images/hero_pigments.jpg',
    summary:
        'Six foundational heritage colors—ultramarine, burnt sienna, yellow ochre, cinnabar, malachite, and chalk white—ready for mulling.',
    techniqueHighlight:
        'Coarse mineral grinds sparkle with crystalline texture, while finer milling lifts value and shifts opaque warmth.',
    palette: [
      Color(0xFF234E8C),
      Color(0xFFA64B2A),
      Color(0xFFC89135),
      Color(0xFFC53B29),
      Color(0xFF2F7D63),
      Color(0xFFEBE4D8),
    ],
    stages: [
      LayerStage(
        label: '1. Earth Base',
        note: 'Yellow ochre and burnt sienna supply effortless structural harmony.',
        color: Color(0xFFC89135),
      ),
      LayerStage(
        label: '2. Cool Mineral',
        note: 'Lapis ultramarine establishes serene depth and cool shadow balance.',
        color: Color(0xFF234E8C),
      ),
      LayerStage(
        label: '3. Focal Red',
        note: 'Measured touches of vermilion guide the eye instantaneously.',
        color: Color(0xFFC53B29),
      ),
      LayerStage(
        label: '4. Chalk Highlight',
        note: 'Clean calcium white mixes luminous tints without toxicity.',
        color: Color(0xFFEBE4D8),
      ),
    ],
  ),
  ColoringExample(
    id: 'ex-tempera-glaze',
    title: 'Verdaccio Glaze Progression',
    tradition: 'Egg Tempera Layering',
    period: '14th c.',
    motif: 'layers',
    summary:
        'Visualizes how cool sage-green underpainting neutralizes warm ochre and rose hatchings to create calm, sculptural volume.',
    techniqueHighlight:
        'Optical mixing between semi-transparent strokes produces nuanced greys that flat palette mixing rarely achieves.',
    palette: [
      Color(0xFFEBE4D8),
      Color(0xFF6B7F62),
      Color(0xFFC89135),
      Color(0xFFB5482A),
    ],
    stages: [
      LayerStage(
        label: '1. Chalk Gesso',
        note: 'Luminous bright panel ground bounces light upward through layers.',
        color: Color(0xFFEBE4D8),
      ),
      LayerStage(
        label: '2. Verdaccio',
        note: 'Cool green-earth modeling builds calm shadow architecture.',
        color: Color(0xFF6B7F62),
      ),
      LayerStage(
        label: '3. Warm Hatch',
        note: 'Fine yellow ochre lines gradually shape midtone warmth.',
        color: Color(0xFFC89135),
      ),
      LayerStage(
        label: '4. Sienna Accent',
        note: 'Subtle burnt sienna warms living contours and deep creases.',
        color: Color(0xFFB5482A),
      ),
    ],
  ),
  ColoringExample(
    id: 'ex-wash-harmony',
    title: 'Granulating Wet-on-Wet Sky',
    tradition: 'Transparent Watercolor',
    period: '19th c.',
    motif: 'wash',
    summary:
        'Studies how mineral blue settles naturally into damp cotton-paper texture while warm ochre glides above to imply horizon glow.',
    techniqueHighlight:
        'Two single-pigment washes—one cool and granulating, one warm and soft—produce dozens of delicate atmospheric neutrals.',
    palette: [
      Color(0xFFF3ECE3),
      Color(0xFFC89135),
      Color(0xFF5D8AA8),
      Color(0xFF234E8C),
    ],
    stages: [
      LayerStage(
        label: '1. Damp Paper',
        note: 'Satin-wet cotton rag provides soft feathered pigment edges.',
        color: Color(0xFFF3ECE3),
      ),
      LayerStage(
        label: '2. Horizon Glow',
        note: 'Light yellow ochre brushed low holds warm luminous transparency.',
        color: Color(0xFFC89135),
      ),
      LayerStage(
        label: '3. Upper Wash',
        note: 'Dilute blue drifts downward and merges cleanly into warm air.',
        color: Color(0xFF5D8AA8),
      ),
      LayerStage(
        label: '4. Granulation',
        note: 'Ultramarine settles deeply into paper tooth for subtle texture.',
        color: Color(0xFF234E8C),
      ),
    ],
  ),
];

ColoringExample? findExampleById(String id) {
  for (final e in curatedExamples) {
    if (e.id == id) return e;
  }
  return null;
}
