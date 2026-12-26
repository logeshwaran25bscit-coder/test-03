import 'package:material_ui/material_ui.dart';

import '../models/coloring_guide.dart';

const List<ColoringGuide> curatedGuides = [
  ColoringGuide(
    id: 'lapis-ultramarine',
    title: 'Lapis Lazuli & Ultramarine',
    subtitle: 'How blue stone became rarer than gold across workshops',
    category: GuideCategory.pigments,
    era: '6th – 16th Century',
    origin: 'Badakhshan & Venice',
    readMinutes: 5,
    lightfastness: 'Excellent (ASTM I)',
    artMotif: 'mineral',
    imageAsset: 'assets/images/hero_pigments.jpg',
    isFeatured: true,
    palette: [
      Color(0xFF1F3E73),
      Color(0xFF2E5EA4),
      Color(0xFF5D87C4),
      Color(0xFFC2882A),
    ],
    overview:
        'Extracted from metamorphic limestone veins high in the mountains of Badakhshan, natural ultramarine traveled overland and by sea to workshops across Central Asia, Persia, and Europe. Because raw lapis contains grey calcite and glittering pyrite, painters developed painstaking flotation methods to isolate only the deepest sapphire crystals.',
    heritageNote:
        'Medieval guilds priced true ultramarine by weight above gold leaf. Contracts explicitly specified how much ultramarine could be applied to a robe or night sky, making pigment chemistry a direct mirror of patronage and devotion.',
    composition:
        'Complex sodium aluminum silicate containing polysulfide radicals (Na₈₋₁₀Al₆Si₆O₂₄S₂₋₄). Coarse particle sizes retain the deepest violet-blue shimmer.',
    steps: [
      GuideStep(
        title: 'Grind gently without crushing brilliance',
        detail:
            'Over-grinding natural lapis turns it pale greyish-blue; workshops stopped at a fine sandy grain to keep optical depth.',
      ),
      GuideStep(
        title: 'Knead in a wax-resin pastille',
        detail:
            'The ground powder is folded into beeswax, pine resin, and linseed oil, forming a dough that traps impurities.',
      ),
      GuideStep(
        title: 'Wash repeatedly in mild lye water',
        detail:
            'Pure blue crystals slip out first during the opening washes, creating the prized first-grade ultramarine.',
      ),
      GuideStep(
        title: 'Apply over a cool neutral ground',
        detail:
            'Thin glazes over chalk white or azurite underpainting maximize light bounce and protect costly pigment.',
      ),
    ],
    preservationTips: [
      'Avoid acidic varnishes or polluted damp air, which can trigger chalky grey "ultramarine sickness".',
      'In manuscript collections, turn leaves gently to prevent flaking of thick gum-arabic blue layers.',
      'Document paint grain under raking light before any cleaning treatment.',
    ],
    glossary: ['Pastille', 'Azurite', 'Lye wash', 'Refractive index'],
  ),
  ColoringGuide(
    id: 'buon-fresco',
    title: 'Buon Fresco True Plaster',
    subtitle: 'Locking earth pigments inside drying lime architecture',
    category: GuideCategory.traditions,
    era: '14th – 16th Century',
    origin: 'Tuscany & Rome, Italy',
    readMinutes: 6,
    lightfastness: 'Excellent (Carbonated)',
    artMotif: 'fresco',
    imageAsset: 'assets/images/fresco_study.jpg',
    palette: [
      Color(0xFF7D9CB8),
      Color(0xFFB9884B),
      Color(0xFF6B7F62),
      Color(0xFFE7DFD0),
    ],
    overview:
        'In buon fresco ("true fresh"), finely ground mineral pigments suspended only in pure water are brushed directly onto freshly laid, damp lime plaster. As calcium hydroxide absorbs carbon dioxide from the air, it crystallizes into limestone—permanently fusing pigment within the wall itself.',
    heritageNote:
        'Unlike surface paint that can peel away, a true fresco breathes with the building. Each section of plaster applied in a single day’s session—called a giornata—leaves faint, readable seams that conservators trace like a diary of the artist’s speed.',
    composition:
        'Slaked lime putty (Ca(OH)₂) mixed with sharp washed river sand, finished with lime-resistant earth and oxide pigments in plain water.',
    steps: [
      GuideStep(
        title: 'Lay the rough arriccio coat',
        detail:
            'Score the coarse base mortar so the master can sketch the full composition in red earth sinopia.',
      ),
      GuideStep(
        title: 'Spread one giornata of fine intonaco',
        detail:
            'Apply only the smooth lime-plaster patch that can be painted comfortably in 6 to 8 hours.',
      ),
      GuideStep(
        title: 'Paint swiftly with water-dispersed pigments',
        detail:
            'Lay translucent ochre, terre verte, and sienna washes while keeping edges feathered toward tomorrow’s seam.',
      ),
      GuideStep(
        title: 'Let carbonation cure naturally',
        detail:
            'Colors dry noticeably lighter and softer as moisture escapes and a durable calcium carbonate veil locks them in.',
      ),
    ],
    preservationTips: [
      'Control rising damp and soluble salts inside masonry walls before touching the painted surface.',
      'Never seal historic lime plaster beneath non-breathable synthetic coatings.',
      'Limit dry brush dusting to soft natural bristles performed by trained conservators.',
    ],
    glossary: ['Giornata', 'Intonaco', 'Arriccio', 'Sinopia', 'Carbonation'],
  ),
  ColoringGuide(
    id: 'indian-miniature',
    title: 'Indian Miniature Pigments',
    subtitle: 'Burnished opaque color on layered cotton wasli paper',
    category: GuideCategory.traditions,
    era: '16th – 19th Century',
    origin: 'Rajasthan, Pahari & Mughal Courts',
    readMinutes: 6,
    lightfastness: 'Very Good (Protected)',
    artMotif: 'miniature',
    imageAsset: 'assets/images/miniature_study.jpg',
    palette: [
      Color(0xFF234E8C),
      Color(0xFFC53B29),
      Color(0xFFD89B34),
      Color(0xFF2F7D63),
    ],
    overview:
        'Indian miniature artists crafted jewel-like narrative paintings on hand-laminated cotton rag paper called wasli. Pigments drawn from mineral stone, river earth, conch shell, and botanical extracts were bound with acacia gum (babul) and laid in crisp, flat opaque planes.',
    heritageNote:
        'Between color coats, the painter flipped the sheet onto smooth marble and burnished the back with an agate stone (ghota). This compresses the paper fibers and pigment into an enamel-smooth sheen without adding glossy varnish.',
    composition:
        'Mineral pigments (lapis, malachite, cinnabar, earth ochres) bound in purified gum arabic or babul gum on starch-sized layered wasli sheets.',
    steps: [
      GuideStep(
        title: 'Prepare and size layered wasli',
        detail:
            'Bond three to five sheets of handmade cotton paper with wheat paste, then burnish flat with agate.',
      ),
      GuideStep(
        title: 'Draw fine outline with geru red earth',
        detail:
            'Block balanced floral and narrative rhythms using whisper-thin squirrel-hair brushes.',
      ),
      GuideStep(
        title: 'Apply flat, opaque mineral washes',
        detail:
            'Build each color plane cleanly in 2–3 thin coats so no brush ridges disturb the matte luminosity.',
      ),
      GuideStep(
        title: 'Burnish and refine fine detail',
        detail:
            'Polish gently from the reverse, then add delicate stippling (pardaz), leaf veins, and restrained gold borders.',
      ),
    ],
    preservationTips: [
      'Store flat in acid-free cotton rag folders away from direct sunlight and high humidity.',
      'Handle margins with clean, dry hands; moisture softens gum binders rapidly.',
      'Monitor organic rose and yellow lake passages under dim exhibition illumination.',
    ],
    glossary: ['Wasli', 'Ghota burnish', 'Pardaz', 'Babul gum', 'Geru'],
  ),
  ColoringGuide(
    id: 'ukiyoe-woodblock',
    title: 'Ukiyo-e Woodblock Coloring',
    subtitle: 'Exact color registration carved across cherrywood plates',
    category: GuideCategory.traditions,
    era: '17th – 19th Century',
    origin: 'Edo (Tokyo), Japan',
    readMinutes: 5,
    lightfastness: 'Fair–Good (Album Safe)',
    artMotif: 'woodblock',
    imageAsset: 'assets/images/ukiyoe_study.jpg',
    palette: [
      Color(0xFF213C5E),
      Color(0xFF5D8AA8),
      Color(0xFFC96E60),
      Color(0xFFEDE4D2),
    ],
    overview:
        'Color woodblock printing (nishiki-e) united painter, carver, and printer to produce multi-layered prints on resilient mulberry kozo paper. Each hue required its own carved cherrywood block aligned to a tiny carved corner notch (kento).',
    heritageNote:
        'Unlike oil-based European printmaking inks, Japanese water-based colors mingle with rice paste directly on the wood surface, allowing printers to pull luminous horizontal sky and water gradients (bokashi) with a single sweep of a wide flat brush.',
    composition:
        'Water-soluble botanical dyes (indigo, safflower, dayflower) and mineral tones mixed with cooked rice starch paste on dampened kozo washi paper.',
    steps: [
      GuideStep(
        title: 'Print the ink key-block first',
        detail:
            'Sumi black outlines anchor the entire composition and provide proof impressions for carving color plates.',
      ),
      GuideStep(
        title: 'Register every block via the kento',
        detail:
            'Seat each dampened kozo sheet snugly against the corner L-mark and straight stop mark on every block.',
      ),
      GuideStep(
        title: 'Brush pigment with rice paste',
        detail:
            'Blend color straight on the cherrywood; use a dampened edge for seamless bokashi horizon fading.',
      ),
      GuideStep(
        title: 'Burnish with the bamboo baren',
        detail:
            'Apply controlled circular pressure to press pigment deep into the long kozo fibers.',
      ),
    ],
    preservationTips: [
      'Rotate prints out of light regularly—dayflower blue and safflower pink fade rapidly in daylight.',
      'Mount with reversible Japanese wheat-starch hinges onto acid-free museum board.',
      'Maintain steady 45–55% relative humidity to prevent cockling or embrittlement.',
    ],
    glossary: ['Nishiki-e', 'Kento', 'Bokashi', 'Baren', 'Kozo washi'],
  ),
  ColoringGuide(
    id: 'egg-tempera',
    title: 'Egg Tempera Layering',
    subtitle: 'Luminous hatched strokes suspended in egg-yolk emulsion',
    category: GuideCategory.mediums,
    era: '13th – 15th Century',
    origin: 'Byzantium & Early Renaissance Italy',
    readMinutes: 5,
    lightfastness: 'Excellent',
    artMotif: 'layers',
    palette: [
      Color(0xFF6B7F62),
      Color(0xFFC89135),
      Color(0xFFB5482A),
      Color(0xFFEBE4D8),
    ],
    overview:
        'Egg tempera binds dry mineral pigment with fresh egg yolk thinned slightly with water. Because each lean stroke dries in seconds to a silky satin film, painters built volume through fine cross-hatched glazes rather than heavy blending.',
    heritageNote:
        'Unvarnished egg tempera yellows far less than aged drying oil over centuries. Many 500-year-old altarpieces retain crisp porcelain whites and vibrant cool greens thanks to the stability of the dried yolk protein.',
    composition:
        'Egg yolk natural lecithin-and-protein emulsion mixed 1:1 with dispersed pigment paste, applied on smooth gypsum gesso panels.',
    steps: [
      GuideStep(
        title: 'Build a smooth chalk-gesso panel',
        detail:
            'Apply multiple thin warm coats of rabbit-skin glue and whiting on rigid wood, then scrape velvety flat.',
      ),
      GuideStep(
        title: 'Establish cool verdaccio shadows',
        detail:
            'Block portraits and drapery in terre verte so later warm overlays achieve subtle living contrast.',
      ),
      GuideStep(
        title: 'Layer translucent hatching strokes',
        detail:
            'Work dark-to-light with slender pointed brushes, allowing every quick-drying veil to breathe underneath.',
      ),
      GuideStep(
        title: 'Cure undisturbed for months',
        detail:
            'Though dry to touch within moments, yolk films toughen slowly into a remarkably durable stone-like skin.',
      ),
    ],
    preservationTips: [
      'Stabilize panel humidity; wood expands and contracts faster than brittle gesso grounds.',
      'Avoid thick modern resin varnishes that deepen tempera’s intentionally bright, airy matte reflectance.',
    ],
    glossary: ['Verdaccio', 'Gesso', 'Emulsion', 'Cross-hatching'],
  ),
  ColoringGuide(
    id: 'watercolor-wash',
    title: 'Watercolor Wet-on-Wet',
    subtitle: 'Guiding suspended pigment through water and cotton paper',
    category: GuideCategory.mediums,
    era: '18th Century – Present',
    origin: 'East Asia & Europe',
    readMinutes: 4,
    lightfastness: 'Depends on Pigment Selection',
    artMotif: 'wash',
    palette: [
      Color(0xFF4F7EA8),
      Color(0xFF9EBCD4),
      Color(0xFFC2882A),
      Color(0xFFF3ECE3),
    ],
    overview:
        'Transparent watercolor harnesses light reflected straight back from white cotton paper beneath delicate washes. Wetting the paper surface beforehand lets pigments drift, granulate, and mingle naturally into atmospheric gradients.',
    heritageNote:
        'Because watercolor leaves no thick opaque barrier, every stroke reveals the tooth and fiber of the paper sheet—a quiet collaboration between mineral granulation, moisture tension, and hand timing.',
    composition:
        'Finely milled pigment bound with gum arabic and humectant (honey or glycerin), floated over internally sized 300 gsm cotton rag paper.',
    steps: [
      GuideStep(
        title: 'Pre-wet the sheet evenly',
        detail:
            'Brush clean water across the surface until it shows a satin sheen with no pooling puddles.',
      ),
      GuideStep(
        title: 'Drop concentrated pigment on the edge',
        detail:
            'Touch loaded brush tips to the damp sheet and let capillary flow soften transitions naturally.',
      ),
      GuideStep(
        title: 'Tilt to balance granulation',
        detail:
            'Heavier earth and ultramarine particles settle into paper valleys while lighter hues glide onward.',
      ),
      GuideStep(
        title: 'Reserve whites before painting darks',
        detail:
            'Unpainted paper provides the brightest highlight possible in transparent washes.',
      ),
    ],
    preservationTips: [
      'Frame behind UV-filtering glazing with a thick spacer so the sheet never contacts the glass.',
      'Prefer single-pigment ASTM I paints for archival studies intended to endure generations.',
    ],
    glossary: ['Granulation', 'Capillary flow', 'Sizing', 'Reserve white'],
  ),
  ColoringGuide(
    id: 'oil-glazing',
    title: 'Oil Glazing & Chiaroscuro',
    subtitle: 'Trapping inner light across transparent resin-oil films',
    category: GuideCategory.mediums,
    era: '15th – 17th Century',
    origin: 'Flanders & Venice',
    readMinutes: 5,
    lightfastness: 'Very Good',
    artMotif: 'layers',
    palette: [
      Color(0xFF3E2E22),
      Color(0xFF8C4A2B),
      Color(0xFFC89135),
      Color(0xFFE6D5B8),
    ],
    overview:
        'Oil glazing separates value modeling from final hue. Artists first sculpt light and shadow using opaque earth tones, then sweep wafer-thin transparent color layers across dried passages so incoming light bounces deep through the film.',
    heritageNote:
        'This optical layering creates a luminous depth impossible to match with a single flat mixture—the secret behind crimson velvet drapery, glowing brass highlights, and atmospheric shadows.',
    composition:
        'Transparent pigments (lakes, burnt sienna, ultramarine, umber) suspended in cold-pressed linseed or walnut oil with optional stand-oil medium.',
    steps: [
      GuideStep(
        title: 'Tone the ground in warm grey or umber',
        detail:
            'A mid-value ground helps judge both bright highlights and velvet shadows immediately.',
      ),
      GuideStep(
        title: 'Model crisp light-to-dark form',
        detail:
            'Paint a tight opaque grisaille or earth underpainting before introducing saturated glazes.',
      ),
      GuideStep(
        title: 'Follow the fat-over-lean rule',
        detail:
            'Each succeeding glaze should contain slightly more oil flexibility than the drier layer below.',
      ),
      GuideStep(
        title: 'Add selective impasto highlights',
        detail:
            'Thicker bright strokes on light-facing ridges catch real gallery light while shadows stay glassy.',
      ),
    ],
    preservationTips: [
      'Ensure thorough drying between coats to prevent cracking or wrinkling.',
      'Avoid storing oil paintings in total darkness for years; diffused ambient light helps prevent surface yellowing.',
    ],
    glossary: ['Glaze', 'Grisaille', 'Impasto', 'Fat-over-lean'],
  ),
  ColoringGuide(
    id: 'indigo-vat',
    title: 'Indigo Vat Dyeing & Wash',
    subtitle: 'Living fermentation vats turning green leaf liquor blue',
    category: GuideCategory.pigments,
    era: '2nd Millennium BCE – Present',
    origin: 'India, Japan & West Africa',
    readMinutes: 5,
    lightfastness: 'Moderate–Good',
    artMotif: 'wash',
    palette: [
      Color(0xFF172C47),
      Color(0xFF284F7A),
      Color(0xFF6B8FB3),
      Color(0xFFE7DFD0),
    ],
    overview:
        'Unlike soluble dyes that dissolve immediately in water, indigo must be reduced in an oxygen-free alkaline vat. Cloth or paper emerges pale chartreuse green—then blossoms into rich midnight blue within seconds as air oxidizes the dye.',
    heritageNote:
        'Living fermentation vats are tended daily like sourdough starters, fed natural sugars and wood-ash lye, and passed down intact across generations of master dyers.',
    composition:
        'Indigotin (C₁₆H₁₀N₂O₂) extracted from Indigofera tinctoria, Persicaria tinctoria, or woad leaves via bacterial reduction.',
    steps: [
      GuideStep(
        title: 'Balance an alkaline reduced vat',
        detail:
            'Dissolve natural indigo cake with slaked lime or wood ash and a gentle organic reducing sugar.',
      ),
      GuideStep(
        title: 'Immerse slowly without splashing',
        detail:
            'Keep oxygen out of the bath so dissolved indigo penetrates fibers evenly without streaking.',
      ),
      GuideStep(
        title: 'Lift and oxidize in open air',
        detail:
            'Watch pale yellow-green turn vibrant blue within 30 to 60 seconds as oxygen locks the molecule.',
      ),
      GuideStep(
        title: 'Build depth through multiple dips',
        detail:
            'Ten gentle dips create richer, far more durable midnight blue than one overloaded soak.',
      ),
    ],
    preservationTips: [
      'Wash dyed heritage textiles gently with pH-neutral soaps away from bleach.',
      'Store rolled on acid-free tubes rather than sharply folded along repeated creases.',
    ],
    glossary: ['Indigotin', 'Reduction vat', 'Oxidation', 'Wood-ash lye'],
  ),
  ColoringGuide(
    id: 'gouache-bodycolor',
    title: 'Gouache & Bodycolor',
    subtitle: 'Velvety matte opacity bridging drawing and painting',
    category: GuideCategory.mediums,
    era: 'Medieval Manuscripts – Present',
    origin: 'Europe, Persia & South Asia',
    readMinutes: 4,
    lightfastness: 'Very Good (Archival Lines)',
    artMotif: 'miniature',
    palette: [
      Color(0xFF2E6F5E),
      Color(0xFFC53B29),
      Color(0xFFD89B34),
      Color(0xFF2A2622),
    ],
    overview:
        'Gouache pairs watercolor’s water-soluble binder with higher pigment density and inert white mineral fillers (such as chalk or barytes). The result dries to an extraordinarily flat, light-absorbing velvet matte ideal for crisp pattern studies.',
    heritageNote:
        'Before digital photography, naturalists, textile designers, and illustrators depended on gouache because matte color plates photographed and printed without distracting glare.',
    composition:
        'High-load pigment + gum arabic + chalk/calcium carbonate extender for uniform velvety opacity.',
    steps: [
      GuideStep(
        title: 'Mix to a smooth cream consistency',
        detail:
            'Too watery causes chalky streaks; too thick risks cracking once flexed on paper.',
      ),
      GuideStep(
        title: 'Plan value shifts for dry-down',
        detail:
            'Dark gouache dries slightly lighter, while pale tints dry subtly deeper—test swatches first.',
      ),
      GuideStep(
        title: 'Layer light accents over deep grounds',
        detail:
            'Unlike pure watercolor, opaque bodycolor lets crisp ivory highlights rest cleanly over rich darks.',
      ),
    ],
    preservationTips: [
      'Keep finished gouache sheets strictly flat to prevent micro-cracking of thick matte layers.',
      'Never brush wet varnish directly over water-soluble bodycolor.',
    ],
    glossary: ['Bodycolor', 'Value shift', 'Extender', 'Dry-down'],
  ),
  ColoringGuide(
    id: 'earth-ochres',
    title: 'Earth Ochres & Umbers',
    subtitle: 'Iron-oxide soils grounding every civilization’s palette',
    category: GuideCategory.pigments,
    era: '40,000 BCE – Present',
    origin: 'Global Geological Deposits',
    readMinutes: 4,
    lightfastness: 'Excellent (ASTM I)',
    artMotif: 'mineral',
    palette: [
      Color(0xFFC89135),
      Color(0xFFB5482A),
      Color(0xFF5E4936),
      Color(0xFF6B7F62),
    ],
    overview:
        'Gathered directly from riverbeds, clay banks, and iron-rich hills, natural earth pigments—yellow ochre, red oxide, raw sienna, burnt umber, and green earth—form the quiet backbone of virtually every historic painting tradition.',
    heritageNote:
        'Because earth pigments originate in weathered rock, they resist sunlight, alkalinity, and atmospheric change effortlessly. Roasting yellow ochre gently in a kiln drives off bound water, shifting it from sunny gold to warm terracotta.',
    composition:
        'Iron(III) oxide-hydroxide (FeO(OH)) and manganese dioxide blended naturally with clay and silica minerals.',
    steps: [
      GuideStep(
        title: 'Levigate clay earth in tall water jars',
        detail:
            'Coarse grit drops swiftly while velvety fine pigment floats into the second decanted vessel.',
      ),
      GuideStep(
        title: 'Sun-dry into workable pigment cakes',
        detail:
            'Spread drained silt thinly on unglazed terracotta tiles so moisture evaporates evenly.',
      ),
      GuideStep(
        title: 'Test roasting temperature curves',
        detail:
            'Gentle heat deepens amber tone; higher kiln temperatures turn gold ochre into rich Venetian red.',
      ),
    ],
    preservationTips: [
      'Earth tones are the safest, most chemically stable layer inside multi-pigment heritage studies.',
      'Record exact regional quarry provenance to connect restored swatches with historical originals.',
    ],
    glossary: ['Levigation', 'Calcination', 'Hematite', 'Goethite'],
  ),
  ColoringGuide(
    id: 'vermilion-cinnabar',
    title: 'Vermilion & Cinnabar',
    subtitle: 'Understanding scarlet brilliance and safe preservation',
    category: GuideCategory.pigments,
    era: 'Neolithic – 19th Century',
    origin: 'China, Almadén & Venice',
    readMinutes: 4,
    lightfastness: 'Moderate (UV Sensitive)',
    artMotif: 'mineral',
    palette: [
      Color(0xFFC53B29),
      Color(0xFF8C281C),
      Color(0xFFD89B34),
      Color(0xFF213C5E),
    ],
    overview:
        'Known in East Asia as cinnabar and in Europe as vermilion, this dense crystalline red powered royal seals, carved lacquer, Roman murals, and medieval rubrication—where the word "rubric" literally comes from red pigment.',
    heritageNote:
        'Under bright UV exposure and trace chloride ions, natural mercury sulfide can gradually transform into a darker metallic grey crust. Studying this change helps modern conservators protect vivid scarlet heritage works.',
    composition:
        'Alpha-mercury(II) sulfide (HgS). Today replaced in working studios by non-toxic lightfast pyrrole, naphthol, or cadmium-free reds.',
    steps: [
      GuideStep(
        title: 'Identify safe modern equivalents',
        detail:
            'When recreating historical studies, choose non-toxic archival scarlet substitutes rather than raw mineral cinnabar.',
      ),
      GuideStep(
        title: 'Observe light exposure history',
        detail:
            'Check edges once sheltered by frames—unfaded vermilion margins reveal original saturation.',
      ),
      GuideStep(
        title: 'Maintain protective glaze coatings',
        detail:
            'Historically, oil or lacquer binders buffered cinnabar far better than bare exposed tempera.',
      ),
    ],
    preservationTips: [
      'Filter UV completely and keep gallery light strictly low on historic cinnabar murals.',
      'Never dry-sand or scrape unknown historical scarlet paint flakes without laboratory testing.',
    ],
    glossary: ['Rubrication', 'Metacinnabar', 'UV filtration', 'Lacquer'],
  ),
  ColoringGuide(
    id: 'conservation-lightfastness',
    title: 'Conservation & Lightfastness',
    subtitle: 'Practical standards for preserving color heritage today',
    category: GuideCategory.preservation,
    era: 'Modern Museum Practice',
    origin: 'International Conservation',
    readMinutes: 5,
    lightfastness: 'Reference Guide',
    artMotif: 'layers',
    palette: [
      Color(0xFF234E8C),
      Color(0xFF2E6F5E),
      Color(0xFFC2882A),
      Color(0xFF63584E),
    ],
    overview:
        'Light delivers invisible energy that slowly breaks fragile dye bonds—especially in organic botanical lakes and paper-based works. Effective preservation balances visibility today with faithful color survival centuries from now.',
    heritageNote:
        'Preventive conservation operates on a simple principle: slowing damage is far kinder than trying to reverse faded pigment. Keeping heat, light, humidity swings, and acidic papers away protects authenticity untouched.',
    composition:
        'Measured via ASTM lightfastness grades (I Excellent to V Very Poor) and museum Blue Wool fade-scale dosimeters.',
    steps: [
      GuideStep(
        title: 'Keep light budgets disciplined',
        detail:
            'Sensitive works on paper, textiles, and prints typically stay near 50 lux with zero UV radiation.',
      ),
      GuideStep(
        title: 'Stabilize temperature and humidity',
        detail:
            'Steady conditions around 20°C and 45–55% RH prevent paper cockling, panel warping, and binder fatigue.',
      ),
      GuideStep(
        title: 'Choose archival, acid-free enclosures',
        detail:
            'Buffered cotton rag mats and inert polyester sleeves shield pigments from acidic off-gassing.',
      ),
      GuideStep(
        title: 'Log color reference charts',
        detail:
            'Photographing works beside a calibrated color card helps future researchers track subtle shifts accurately.',
      ),
    ],
    preservationTips: [
      'Rotate fragile albums and framed watercolors between dark storage and seasonal display.',
      'Document provenance, materials, and restoration dates with every piece in your personal archive.',
    ],
    glossary: ['ASTM I–V', 'Lux budget', 'Blue Wool Scale', 'Acid-free rag'],
  ),
];

ColoringGuide? findGuideById(String id) {
  for (final g in curatedGuides) {
    if (g.id == id) return g;
  }
  return null;
}
