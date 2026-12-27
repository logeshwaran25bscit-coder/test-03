import 'package:material_ui/material_ui.dart';

import '../models/pigment.dart';

const List<Pigment> curatedPigments = [
  Pigment(
    id: 'ultramarine',
    name: 'Ultramarine',
    historicalName: 'Lapis Lazuli (Natural)',
    color: Color(0xFF234E8C),
    family: 'Mineral Silicate',
    origin: 'Badakhshan, Afghanistan',
    era: '6th c. CE - Renaissance',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Semi-transparent',
    description:
        'Ground from semi-precious lapis lazuli stone and purified by kneading in wax and lye. Reserved for the most revered passages in medieval manuscripts and Renaissance panels.',
    handlingNote:
        'Stable in lime fresco and oil; sensitive to strong acids that can cause dulling ("ultramarine sickness").',
    pairingIds: ['raw_ochre', 'vermilion', 'lead_white'],
    meaning:
        'Symbolizes divinity, truth, and the heavens; its rarity made it a sign of devotion and status.',
    culturalSignificance:
        'More precious than gold in the Renaissance, it was often reserved for the Virgin Mary\'s robes and sacred figures. Its journey from Afghan mines along trade routes made it a global symbol of luxury and faith.',
    artisticUses: [
      'Sacred robes and skies in Renaissance panel painting',
      'Illuminated manuscripts and gilded borders',
      'Glazes over underpainting for deep luminous blues',
    ],
  ),
  Pigment(
    id: 'burnt_sienna',
    name: 'Burnt Sienna',
    historicalName: 'Terra di Siena Bruciata',
    color: Color(0xFFA64B2A),
    family: 'Calcined Iron Oxide',
    origin: 'Tuscany, Italy',
    era: 'Ancient - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Transparent',
    description:
        'Created by roasting raw sienna earth until its hydrated iron oxide transforms into a glowing reddish-brown ideal for underpaintings and warm shadows.',
    handlingNote:
        'Exceptionally permanent and non-toxic; compatible with fresco, egg tempera, watercolor, and oil.',
    pairingIds: ['ultramarine', 'yellow_ochre', 'malachite'],
    meaning:
        'Evokes earth, warmth, and human presence; a grounding color of lived landscapes.',
    culturalSignificance:
        'Named for Siena, Italy, it became a studio staple from the Renaissance onward, valued for its natural warmth and reliability across European painting traditions.',
    artisticUses: [
      'Underpainting and warm shadow glazes',
      'Flesh tones when mixed with ochres and whites',
      'Landscape soils, brickwork, and architectural warmth',
    ],
  ),
  Pigment(
    id: 'yellow_ochre',
    name: 'Yellow Ochre',
    historicalName: 'Terra Gialla',
    color: Color(0xFFC89135),
    family: 'Iron Oxide Hydroxide',
    origin: 'France, Italy & Global Deposits',
    era: 'Prehistoric (40,000+ BCE)',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Semi-opaque',
    description:
        'One of humanity\'s oldest enduring pigments, found from Lascaux cave paintings to classical Greek murals and Renaissance flesh-tone mixes.',
    handlingNote:
        'Completely lightfast, alkaline-stable, and safe to use in every traditional binding medium.',
    pairingIds: ['indigo', 'burnt_sienna', 'terre_verte'],
    meaning:
        'Represents life, sunlight, and continuity; a timeless color of earth and ritual.',
    culturalSignificance:
        'Used in prehistoric cave art and burial rituals worldwide, yellow ochre connects ancient human expression to classical and Renaissance painting practices.',
    artisticUses: [
      'Base tones for flesh, gold, and sunlit stone',
      'Cave art, fresco grounds, and tempera highlights',
      'Mixing greens and warm neutrals with blues and earths',
    ],
  ),
  Pigment(
    id: 'vermilion',
    name: 'Vermilion',
    historicalName: 'Cinnabar / Minium',
    color: Color(0xFFC53B29),
    family: 'Mercury Sulfide',
    origin: 'China, Spain & Venice',
    era: 'Neolithic - 19th c.',
    lightfastness: 'Moderate (may darken in UV)',
    opacity: 'Opaque',
    description:
        'Prized for its crisp, glowing scarlet intensity in Roman wall paintings, lacquerware, Indian miniatures, and illuminated initials.',
    handlingNote:
        'Historical mineral cinnabar contains mercury; modern museum practice substitutes cadmium or pyrrole red and stores originals away from strong UV.',
    pairingIds: ['ultramarine', 'malachite', 'gold_ochre'],
    meaning:
        'Conveys power, vitality, celebration, and sacred protection.',
    culturalSignificance:
        'From Chinese lacquer and imperial seals to Roman villas and medieval manuscripts, vermilion signaled wealth and auspicious energy across cultures.',
    artisticUses: [
      'Illuminated initials and decorative borders',
      'Lacquerware, murals, and miniature painting accents',
      'Bold drapery, seals, and ceremonial details',
    ],
  ),
  Pigment(
    id: 'malachite',
    name: 'Malachite',
    historicalName: 'Mountain Green',
    color: Color(0xFF2F7D63),
    family: 'Copper Carbonate',
    origin: 'Egypt, Urals & Central Asia',
    era: 'Ancient Egypt - 18th c.',
    lightfastness: 'Very Good',
    opacity: 'Semi-opaque',
    description:
        'Crushed from banded green copper ore; coarser grinds yield a deep emerald shimmer, while finer milling turns it paler and chalkier.',
    handlingNote:
        'Keep away from acidic glazes and damp lime plaster where it can shift toward muted blue-green.',
    pairingIds: ['vermilion', 'yellow_ochre', 'raw_umber'],
    meaning:
        'Associated with rebirth, nature, and protection.',
    culturalSignificance:
        'Used in Egyptian tomb paintings and Russian iconography, malachite carried spiritual and decorative value as both pigment and ornamental stone.',
    artisticUses: [
      'Landscape foliage and patterned grounds',
      'Icon painting and manuscript ornament',
      'Architectural and decorative mineral color fields',
    ],
  ),
  Pigment(
    id: 'indigo',
    name: 'Natural Indigo',
    historicalName: 'Nil / Ai',
    color: Color(0xFF213C5E),
    family: 'Organic Vat Dye',
    origin: 'India, West Africa & Japan',
    era: '2nd millennium BCE - Present',
    lightfastness: 'Moderate',
    opacity: 'Transparent',
    description:
        'Extracted by fermenting Indigofera or Persicaria leaves in an alkaline vat. Color develops magically through oxidation as soaked fibers or washes meet air.',
    handlingNote:
        'More durable when dyed deeply into cellulose fibers or layered lightly in low-UV albums such as Edo woodblock prints.',
    pairingIds: ['yellow_ochre', 'camellia_coral', 'lead_white'],
    meaning:
        'Suggests depth, craft, and the mystery of transformation.',
    culturalSignificance:
        'A global trade commodity linking India, Africa, and Japan, indigo shaped textile traditions, colonial economies, and artisanal dye knowledge.',
    artisticUses: [
      'Textile dyeing and resist patterns',
      'Ukiyo-e prints and ink-wash shadows',
      'Deep glazing for night skies and drapery',
    ],
  ),
  Pigment(
    id: 'terre_verte',
    name: 'Terre Verte',
    historicalName: 'Green Earth',
    color: Color(0xFF6B7F62),
    family: 'Iron Silicate Clay',
    origin: 'Verona, Italy & Cyprus',
    era: 'Roman - Renaissance',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Transparent',
    description:
        'The classic cool sage underpainting ("verdaccio") used beneath warm egg-tempera portraits so translucent flesh glazes glow with natural depth.',
    handlingNote:
        'Low tinting strength makes it ideal for delicate glazes and fresco washes without overpowering adjacent hues.',
    pairingIds: ['burnt_sienna', 'yellow_ochre', 'lead_white'],
    meaning:
        'Represents balance, calm, and the subtle life beneath the surface.',
    culturalSignificance:
        'Central to Italian fresco and tempera workshops, terre verte\'s verdaccio technique defined the naturalism of Renaissance portraiture.',
    artisticUses: [
      'Verdaccio underpainting for flesh tones',
      'Fresco shadows and cool landscape passages',
      'Subtle glazing in tempera and oil',
    ],
  ),
  Pigment(
    id: 'raw_umber',
    name: 'Raw Umber',
    historicalName: "Terra d'Ombra",
    color: Color(0xFF5E4936),
    family: 'Iron & Manganese Oxide',
    origin: 'Umbria, Italy & Cyprus',
    era: '16th c. - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Semi-transparent',
    description:
        'A cool, earthy olive-brown rich in manganese dioxide, prized for rapid drying in oil underdrawings and atmospheric shadows.',
    handlingNote:
        'Use sparingly in high-gloss oil layers to keep drying tension even with slower pigments below.',
    pairingIds: ['yellow_ochre', 'ultramarine', 'terre_verte'],
    meaning:
        'Conveys stability, humility, and the quiet structure of the natural world.',
    culturalSignificance:
        'Favored by Baroque and later studio painters for reliable shadows, raw umber became a foundational earth in European oil painting.',
    artisticUses: [
      'Underdrawing and fast-drying oil shadows',
      'Architectural tones and wood textures',
      'Neutralizing bright mixtures for natural palettes',
    ],
  ),
  Pigment(
    id: 'gold_ochre',
    name: 'Marigold Ochre',
    historicalName: 'Indian Yellow / Orpiment Alt.',
    color: Color(0xFFD89B34),
    family: 'Warm Earth & Lake Blend',
    origin: 'Rajasthan & Northern India',
    era: '15th c. - Present',
    lightfastness: 'Very Good (Modern Earth)',
    opacity: 'Semi-opaque',
    description:
        'Echoes the sunlit saffron radiance of historic miniature borders and manuscript halos using stable, modern lightfast earth tones.',
    handlingNote:
        'Historical substitutes like orpiment were toxic; archival conservation favors synthetic iron-oxide golds and diarylide-free lakes.',
    pairingIds: ['ultramarine', 'vermilion', 'indigo'],
    meaning:
        'Radiates light, prosperity, and sacred auspiciousness.',
    culturalSignificance:
        'Golden yellows in South Asian miniatures and manuscripts evoked divine radiance, royal splendor, and the warmth of marigold rituals.',
    artisticUses: [
      'Halos, borders, and illuminated ornament',
      'Miniature painting highlights and textiles',
      'Warm glazes for sunlight and gilded effects',
    ],
  ),
  Pigment(
    id: 'camellia_coral',
    name: 'Madder Rose',
    historicalName: 'Rose Madder / Beni Lake',
    color: Color(0xFFC96E60),
    family: 'Botanical Lake',
    origin: 'Persia, Europe & Japan',
    era: 'Antiquity - Present',
    lightfastness: 'Fair-Moderate (Historic)',
    opacity: 'Transparent',
    description:
        'Precipitated from madder root or safflower dye onto an inert alum base to produce luminous, petal-soft coral and rose glazes.',
    handlingNote:
        'Protect historic works containing organic lakes under filtered museum lighting below 50 lux.',
    pairingIds: ['indigo', 'terre_verte', 'lead_white'],
    meaning:
        'Suggests tenderness, beauty, and fleeting natural bloom.',
    culturalSignificance:
        'Madder and safflower lakes colored Persian textiles, European portraits, and Japanese prints, prized for their delicate, human warmth.',
    artisticUses: [
      'Floral glazes and blush tones in portraits',
      'Kimono patterns and botanical illustration',
      'Transparent layering over light grounds',
    ],
  ),
  Pigment(
    id: 'raw_ochre',
    name: 'Roman Ochre',
    historicalName: 'Ocra Romana',
    color: Color(0xFFB9884B),
    family: 'Hydrated Iron Oxide',
    origin: 'Central Italy',
    era: 'Classical Rome - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Semi-opaque',
    description:
        'A warm, golden-amber earth tone bridging pale yellow ochre and deeper sienna, central to plaster architectural framing.',
    handlingNote:
        'Exceptionally durable in fresco carbonation and ideal for toning parchment grounds.',
    pairingIds: ['ultramarine', 'raw_umber', 'terre_verte'],
    meaning:
        'Embodies endurance, craft, and the warmth of built heritage.',
    culturalSignificance:
        'A cornerstone of Roman fresco palettes, it colored walls and architecture that still survive in Pompeii and classical sites.',
    artisticUses: [
      'Fresco backgrounds and architectural panels',
      'Parchment toning and warm underlayers',
      'Earthy harmonies in classical palettes',
    ],
  ),
  Pigment(
    id: 'lead_white',
    name: 'Chalk & Shell White',
    historicalName: 'Bianco San Giovanni / Gofun',
    color: Color(0xFFEBE4D8),
    family: 'Calcium Carbonate',
    origin: 'Venice & Kyoto',
    era: 'Ancient - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Opaque (in dry/matte binders)',
    description:
        'Prepared from slaked lime or aged crushed oyster shell (gofun). Provides velvety matte highlights and bright, luminous paper grounds.',
    handlingNote:
        'Preferred in lime fresco and water-based heritage arts where toxic lead white darkens upon exposure to airborne sulfur.',
    pairingIds: ['ultramarine', 'indigo', 'vermilion'],
    meaning:
        'Stands for purity, light, and the space where color begins.',
    culturalSignificance:
        'From Venetian fresco grounds to Japanese Nihonga gofun, white mineral grounds shaped how light and color were perceived in art.',
    artisticUses: [
      'Fresco and panel grounds for luminosity',
      'Highlights and opaque matte details in Nihonga',
      'Toning and softening strong mineral colors',
    ],
  ),
];

Pigment? findPigmentById(String id) {
  for (final p in curatedPigments) {
    if (p.id == id) return p;
  }
  return null;
}
