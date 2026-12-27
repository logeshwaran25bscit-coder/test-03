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
  Pigment(
    id: 'tyrian_purple',
    name: 'Tyrian Purple',
    historicalName: 'Porphyra / Imperial Purple',
    color: Color(0xFF6B2D5C),
    family: 'Marine Organic Dye',
    origin: 'Tyre, Phoenicia (Lebanon)',
    era: '15th c. BCE - 4th c. CE',
    lightfastness: 'Moderate (light-sensitive)',
    opacity: 'Transparent',
    description:
        'Extracted in minute quantities from the mucus glands of murex sea snails, this royal dye emerges pale yellow-green and deepens to plum-purple only after prolonged sunlight.',
    handlingNote:
        'Historic textile dye rather than a paint pigment; recreate its hue with stable quinacridone or dioxazine violet mixtures.',
    pairingIds: ['gold_ochre', 'lead_white', 'titanium_white'],
    meaning:
        'Signifies royalty, authority, and sacred ceremony.',
    culturalSignificance:
        'Reserved for emperors, senators, and high clergy, Tyrian purple gave rise to the phrase "born to the purple"; the fall of Tyre\'s dye workshops helped end its monopoly.',
    artisticUses: [
      'Imperial robes and senatorial togas',
      'Byzantine and royal manuscript borders',
      'Ceremonial textiles and icon drapery',
    ],
  ),
  Pigment(
    id: 'azurite',
    name: 'Azurite',
    historicalName: 'Mountain Blue / Azur',
    color: Color(0xFF2C5F8A),
    family: 'Basic Copper Carbonate',
    origin: 'France, China & Arizona',
    era: 'Antiquity - 17th c.',
    lightfastness: 'Good (may shift green in oil)',
    opacity: 'Semi-opaque',
    description:
        'A crystalline blue copper ore ground into paint; coarse particles sparkle like sapphires, while extended levigation yields a softer, paler sky blue.',
    handlingNote:
        'Stable in fresco and tempera; in oil binders fine azurite can slowly react toward green, so it was often replaced by ultramarine or smalt.',
    pairingIds: ['vermilion', 'yellow_ochre', 'lead_white'],
    meaning:
        'Evokes open skies, distance, and contemplative calm.',
    culturalSignificance:
        'A principal blue of medieval European and Chinese painting before Afghan ultramarine dominated prestige work, azurite bridged mineral wealth and devotional art.',
    artisticUses: [
      'Medieval manuscript blues and sky fields',
      'Chinese mural and cave temple painting',
      'Textured glazes where crystalline sparkle is desired',
    ],
  ),
  Pigment(
    id: 'verdigris',
    name: 'Verdigris',
    historicalName: 'Vert de Gris / Copper Green',
    color: Color(0xFF4A9B8E),
    family: 'Copper Acetate',
    origin: 'Greece, Rome & Montpellier',
    era: 'Antiquity - 19th c.',
    lightfastness: 'Fair (corrosive when damp)',
    opacity: 'Transparent',
    description:
        'Made by suspending copper sheets over fermenting grape vinegar so acidic fumes crust the metal with vivid blue-green crystals, later scraped and ground.',
    handlingNote:
        'Can darken and corrode paper or lime plaster; historic practice often isolated it with a varnish or hulled it in glazes.',
    pairingIds: ['burnt_sienna', 'gold_ochre', 'titanium_white'],
    meaning:
        'Conveys patina, age, and the quiet beauty of weathered metal.',
    culturalSignificance:
        'From Roman villas to Renaissance limners, verdigris gave painters an brilliant translucent green long before modern stable greens existed.',
    artisticUses: [
      'Translucent foliage and drapery glazes',
      'Manuscript illumination and heraldic greens',
      'Imitating aged bronze and copper patinas',
    ],
  ),
  Pigment(
    id: 'cobalt_blue',
    name: 'Cobalt Blue',
    historicalName: "Thénard's Blue",
    color: Color(0xFF2E5894),
    family: 'Cobalt Aluminate Spinel',
    origin: 'France',
    era: '1802 - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Semi-transparent',
    description:
        'The first newly invented inorganic blue since antiquity, discovered by Louis Jacques Thénard and prized for its clean, calm hue and total permanence.',
    handlingNote:
        'Chemically inert and compatible with fresco, oil, watercolor, and ceramics; safe modern substitute for historic smalt and azurite.',
    pairingIds: ['cadmium_yellow', 'viridian', 'titanium_white'],
    meaning:
        'Suggests clarity, modernity, and open horizons.',
    culturalSignificance:
        'Industrial chemistry gave artists a reliable luminous blue that helped define Impressionist skies, Japanese-inspired prints, and modernist palettes.',
    artisticUses: [
      'Impressionist skies, water, and shadow passages',
      'Ceramic underglaze and porcelain painting',
      'Clean luminous washes in watercolor',
    ],
  ),
  Pigment(
    id: 'prussian_blue',
    name: 'Prussian Blue',
    historicalName: 'Berlin Blue / Berlinisch Blau',
    color: Color(0xFF173F6B),
    family: 'Synthetic Iron Ferrocyanide',
    origin: 'Berlin, Germany',
    era: '1706 - Present',
    lightfastness: 'Excellent (in neutral conditions)',
    opacity: 'Transparent',
    description:
        'Discovered accidentally when a Berlin color-maker mixed Prussian alkali with iron salts, producing an unprecedentedly deep, intense blue from cheap materials.',
    handlingNote:
        'Very high tinting strength; use sparingly and avoid strongly alkaline fresco plaster, which can bleach it.',
    pairingIds: ['cadmium_yellow', 'raw_ochre', 'bone_black'],
    meaning:
        'Conveys night, depth, and the dawn of industrial color.',
    culturalSignificance:
        'The first modern synthetic pigment, it broke the ancient monopoly of rare mineral blues and later captivated Monet, whose Water Lilies explore its shifting depths.',
    artisticUses: [
      'Deep glazes for night skies and dark waters',
      'Cyanotype photographic printing',
      'Woodblock and ukiyo-e inspired blue gradations',
    ],
  ),
  Pigment(
    id: 'viridian',
    name: 'Viridian',
    historicalName: 'Emerald Green (Hydrated)',
    color: Color(0xFF267A5E),
    family: 'Hydrated Chromium(III) Oxide',
    origin: 'France',
    era: '1859 - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Transparent',
    description:
        'A cool, glassy green developed as a non-toxic replacement for arsenic-laden emerald green, offering unmatched transparency for layered glazing.',
    handlingNote:
        'Stable in all traditional binders and completely lightfast; its low covering power makes it ideal for delicate translucent passages.',
    pairingIds: ['cadmium_yellow', 'cobalt_blue', 'titanium_white'],
    meaning:
        'Represents fresh growth, balance, and transparent clarity.',
    culturalSignificance:
        'A favorite of Impressionists and Post-Impressionists, viridian let painters build luminous foliage and refuted the toxicity of nineteenth-century greens.',
    artisticUses: [
      'Luminous landscape glazes over warm underlayers',
      'Mixing cool greens with yellows and blues',
      'Botanical and plein-air watercolor studies',
    ],
  ),
  Pigment(
    id: 'cadmium_yellow',
    name: 'Cadmium Yellow',
    historicalName: 'Cadmium Sulfide / Jaune de Cadmium',
    color: Color(0xFFF0B429),
    family: 'Synthetic Inorganic Sulfide',
    origin: 'Germany',
    era: '1817 - Present',
    lightfastness: 'Excellent (modern encapsulated grades)',
    opacity: 'Opaque',
    description:
        'An intensely vivid, opaque sunshine yellow that gave painters a brilliant alternative to fugitive plant yellows and toxic orpiment.',
    handlingNote:
        'Modern resin-encapsulated grades resist oxidation; avoid sanding dry paint or spraying without proper respiratory protection.',
    pairingIds: ['cobalt_blue', 'prussian_blue', 'vermilion'],
    meaning:
        'Radiates energy, warmth, and optimistic light.',
    culturalSignificance:
        'Embraced by Van Gogh, the Impressionists, and modernists, cadmium yellow made high-key sunlight and floral brilliance possible on canvas.',
    artisticUses: [
      'Sunlit highlights and floral impasto',
      'Mixing clean, vibrant oranges and greens',
      'Opaque passages in modernist color fields',
    ],
  ),
  Pigment(
    id: 'kermes_crimson',
    name: 'Kermes Crimson',
    historicalName: 'Vermeil / Crimson of Kermes',
    color: Color(0xFF9E2A3B),
    family: 'Insect Scale Dye Lake',
    origin: 'Mediterranean & Middle East',
    era: 'Antiquity - 16th c.',
    lightfastness: 'Fair-Moderate',
    opacity: 'Transparent',
    description:
        'Harvested from dried scale insects living on kermes oak branches, this deep blood-red dye was precipitated onto alum to make a rich transparent crimson.',
    handlingNote:
        'Organic crimson lakes are light-sensitive; display historic textiles and paintings under low, filtered museum lighting.',
    pairingIds: ['gold_ochre', 'ultramarine', 'lead_white'],
    meaning:
        'Denotes dignity, martyrdom, and regal ceremony.',
    culturalSignificance:
        'Before New World cochineal arrived, kermes crimson colored cardinal robes, royal tapestries, and illuminated initials across medieval Europe and the Islamic world.',
    artisticUses: [
      'Cardinal and noble drapery',
      'Illuminated initials and heraldic reds',
      'Deep red glazes over vermilion underpaint',
    ],
  ),
  Pigment(
    id: 'saffron',
    name: 'Saffron Gold',
    historicalName: 'Zafran / Crocin Dye',
    color: Color(0xFFE5A41A),
    family: 'Botanical Carotenoid Dye',
    origin: 'Kashmir, Iran & La Mancha',
    era: 'Antiquity - Present',
    lightfastness: 'Poor (fugitive)',
    opacity: 'Transparent',
    description:
        'Drawn from the crimson stigmas of Crocus sativus, saffron yields a glowing golden-orange wash; roughly 150,000 hand-picked flowers produce a single kilogram.',
    handlingNote:
        'Highly fugitive in light; use saffron-inspired stable azo or iron-oxide yellows for permanent work.',
    pairingIds: ['indigo', 'tyrian_purple', 'lead_white'],
    meaning:
        'Symbolizes light, devotion, and precious hospitality.',
    culturalSignificance:
        'Sacred in Hindu, Buddhist, and Sikh traditions and prized in Persian and Kashmiri manuscripts, saffron carried both spiritual and culinary value along silk roads.',
    artisticUses: [
      'Sacred robes and manuscript halos',
      'Silk dyeing and ceremonial textiles',
      'Warm golden washes in album paintings',
    ],
  ),
  Pigment(
    id: 'sepia',
    name: 'Sepia',
    historicalName: 'Cuttlefish Ink / Bistre',
    color: Color(0xFF5A3E2B),
    family: 'Natural Organic Ink',
    origin: 'Mediterranean Coast',
    era: 'Renaissance - 19th c.',
    lightfastness: 'Good (fades in strong UV)',
    opacity: 'Transparent',
    description:
        'Prepared from the ink sacs of Sepia officinalis cuttlefish, producing a warm, velvety brown wash prized for monochrome drawings and photographic toning.',
    handlingNote:
        'Protect works from prolonged direct sunlight; its warm transparency layers beautifully in ink and watercolor.',
    pairingIds: ['raw_ochre', 'lead_white', 'terre_verte'],
    meaning:
        'Evokes memory, scholarship, and the patina of time.',
    culturalSignificance:
        'A staple of Renaissance and Grand Tour sketchbooks, sepia later gave its name to the warm brown monochrome tone of early photographic prints.',
    artisticUses: [
      'Pen-and-wash drawings and travel sketches',
      'Sepia-toned photographic prints',
      'Warm unifying glazes over earth palettes',
    ],
  ),
  Pigment(
    id: 'bone_black',
    name: 'Bone Black',
    historicalName: 'Ivory Black / Carbon Nigrum',
    color: Color(0xFF2B2926),
    family: 'Calcined Bone Carbon',
    origin: 'Global',
    era: 'Prehistoric - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Opaque',
    description:
        'Made by charring bones in a sealed kiln until their organic matter carbonizes, then grinding the residue into a warm, velvety black with subtle blue undertones when thinned.',
    handlingNote:
        'Permanently lightfast and non-toxic; slow-drying in oil, so pair it judiciously with faster earths in underlayers.',
    pairingIds: ['lead_white', 'burnt_sienna', 'yellow_ochre'],
    meaning:
        'Suggests depth, solemnity, and the structure beneath light.',
    culturalSignificance:
        'From prehistoric cave outlines to Baroque chiaroscuro, bone black has been the enduring studio black of choice for drawing, underpainting, and engraving.',
    artisticUses: [
      'Underdrawing and charcoal-like studies',
      'Chiaroscuro shadows and deep drapery',
      'Neutralizing mixtures to create subtle grays',
    ],
  ),
  Pigment(
    id: 'titanium_white',
    name: 'Titanium White',
    historicalName: 'Blanc de Titane',
    color: Color(0xFFF6F4EE),
    family: 'Titanium Dioxide',
    origin: 'Norway & Global Deposits',
    era: '1920s - Present',
    lightfastness: 'Excellent (ASTM I)',
    opacity: 'Very Opaque',
    description:
        'The brightest, most opaque white ever made, refined from ilmenite ore and prized for its clean, cool brilliance and complete chemical stability.',
    handlingNote:
        'Extremely high covering power and tinting strength; add gradually when mixing, and allow adequate drying time in thick oil passages.',
    pairingIds: ['prussian_blue', 'cadmium_yellow', 'tyrian_purple'],
    meaning:
        'Stands for illumination, clarity, and a fresh beginning.',
    culturalSignificance:
        'Its arrival freed modern painters from the darkening and toxicity of lead white, enabling brighter grounds and the crisp highlights of twentieth-century art.',
    artisticUses: [
      'Bright opaque grounds and highlights',
      'Mixing clean, high-value pastels',
      'Modern acrylic, oil, and gouache practice',
    ],
  ),
];

Pigment? findPigmentById(String id) {
  for (final p in curatedPigments) {
    if (p.id == id) return p;
  }
  return null;
}
