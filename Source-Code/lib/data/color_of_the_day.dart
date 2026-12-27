import '../models/pigment.dart';
import 'pigments_data.dart';

class ColorOfTheDayEntry {
  const ColorOfTheDayEntry({
    required this.date,
    required this.pigment,
    required this.facts,
  });

  final DateTime date;
  final Pigment pigment;
  final List<String> facts;
}

const Map<String, List<String>> pigmentInterestingFacts = {
  'ultramarine': [
    'Medieval contracts sometimes specified the exact weight of lapis lazuli and the number of washings required to extract the finest blue.',
    'The word "ultramarine" means "beyond the sea," referring to the Afghan mines reached across the Mediterranean trade routes.',
    'Artists once kneaded powdered lapis with wax, resin, and lye to pull out the purest blue grains by hand.',
  ],
  'burnt_sienna': [
    'Roasting raw sienna changes its hydrated iron oxides into warmer, redder ones — the same earth, transformed by fire.',
    'Renaissance painters used it as a ready-made warm glaze because it dries quickly and stays permanent in oil.',
    'Its name is tied to the hills around Siena, whose clay soils supplied studios for centuries.',
  ],
  'yellow_ochre': [
    'Ochre appears in prehistoric cave paintings more than 40,000 years old and in burial rituals across every inhabited continent.',
    'Some of the earliest known pigment workshops were built specifically to grind and heat ochre into vivid reds and yellows.',
    'Because it is chemically stable in sunlight and lime plaster, ochre survives where many brighter organic yellows have faded.',
  ],
  'vermilion': [
    'Ancient vermilion came from cinnabar, a mercury-bearing mineral whose brilliant scarlet was prized by emperors and popes.',
    'In China, vermilion ink seals carried imperial authority and were believed to ward off evil spirits.',
    'Exposure to strong light can turn historic cinnabar darker, which is why museums carefully filter UV from these works.',
  ],
  'malachite': [
    'The same green copper mineral was ground into paint and polished into ornate tiles and jewelry.',
    'Grinding malachite coarsely gives a sparkling emerald texture; grinding it finely produces a softer, paler green.',
    'Egyptian tomb painters paired malachite green with ochre yellow to evoke the regenerative Nile landscape.',
  ],
  'indigo': [
    'Indigo dye appears from a greenish vat and turns blue only when oxygen touches the fabric — a transformation that amazed early dyers.',
    'Its cultivation shaped economies and colonial trade routes across India, West Africa, the Caribbean, and Japan.',
    'Edo-period woodblock prints used indigo so skillfully that gradients of the blue became a hallmark of ukiyo-e skies.',
  ],
  'terre_verte': [
    'The cool green underpainting called verdaccio let Renaissance flesh glazes glow with lifelike warmth.',
    'Its low tinting strength makes it forgiving: artists could layer delicate shadows without overpowering the palette.',
    'Verona and Cyprus were celebrated sources of the mineral clay, prized since Roman wall painting.',
  ],
  'raw_umber': [
    'Manganese in raw umber helps oil paint dry unusually fast, making it a favorite for underdrawings and shadow passages.',
    'Baroque painters relied on it for deep, atmospheric shadows that could be warmed or cooled with a touch of glaze.',
    'It is one of the most reliable earths for toning down overly bright mixtures without dulling the whole painting.',
  ],
  'gold_ochre': [
    'Historic golden yellows such as orpiment and Indian yellow were often toxic or scarce, so modern studios use stable iron-oxide golds.',
    'Marigold-colored halos and borders in South Asian miniatures were designed to read as radiant sunlight on paper.',
    'Warm golden earths sit naturally beside deep blues, a pairing that has anchored painters for over a thousand years.',
  ],
  'camellia_coral': [
    'Rose madder was precipitated from plant roots onto alum, producing a transparent glaze that could be layered like petal tissue.',
    'Because organic lakes fade in bright light, conservators keep historic rose glazes under gentle, filtered museum lighting.',
    'Japanese safflower dyes created soft pinks and corals that became signatures of kimono textiles and woodblock prints.',
  ],
  'raw_ochre': [
    'Walls colored with Roman ochre still glow in Pompeii nearly two thousand years after they were painted.',
    'Its golden-amber tone sits between pale yellow ochre and sienna, making it a natural bridge in earth palettes.',
    'Fresco chemists prized it because iron-oxide earths bond permanently with carbonating lime plaster.',
  ],
  'lead_white': [
    'Japanese gofun white is traditionally made from aged, crushed oyster shells and gives Nihonga painting its velvety glow.',
    'Historic lead white could darken when exposed to airborne sulfur, so modern heritage studios favor chalk and shell whites.',
    'White mineral grounds shaped how artists judged every hue layered above them, from Venetian fresco to paper albums.',
  ],
  'tyrian_purple': [
    'It took roughly 250,000 murex sea snails to yield a single gram of pure Tyrian dye, making it worth more than silver.',
    'The dye starts as a pale yellow-green slime and turns deep imperial purple only after hours in direct sunlight.',
    'Roman law restricted its use to the highest ranks, and the phrase "born to the purple" still denotes royal privilege.',
  ],
  'azurite': [
    'Coarsely ground azurite crystals glitter like tiny sapphires, while finely levigated powder turns into a soft, pale sky blue.',
    'Medieval painters often chose azurite for large blue areas and reserved costlier ultramarine for the most sacred details.',
    'In oil paint, very fine azurite can slowly react with acids and drift toward green, so conservators watch it closely.',
  ],
  'verdigris': [
    'Artists made verdigris by hanging copper plates above barrels of fermenting grape vinegar and scraping off the blue-green crust.',
    'Its vivid transparency dazzled Renaissance illuminators, yet the same copper salts could corrode paper and plaster over time.',
    'The green patina on ancient bronze statues is nature\'s own verdigris, formed over centuries of exposure to air and moisture.',
  ],
  'cobalt_blue': [
    'Discovered in 1802 by French chemist Louis Jacques Thénard, it was the first genuinely new blue invented in centuries.',
    'Cobalt blue is chemically inert and completely lightfast, which is why it survived the Industrial Revolution unchanged.',
    'Impressionists and ceramicists alike embraced its clean, steady hue as a dependable substitute for older mineral blues.',
  ],
  'prussian_blue': [
    'Prussian blue was discovered by accident in Berlin around 1706 when iron salts met an alkali contaminated with cyanide compounds.',
    'It was the first modern synthetic pigment and was cheap enough to bring deep blue to prints, wallpapers, and everyday objects.',
    'Claude Monet returned to Prussian blue again and again in his Water Lilies to paint reflections that seem to shift with the light.',
  ],
  'viridian': [
    'Viridian was developed in 1859 as a safe, permanent alternative to emerald green, which contained dangerous arsenic.',
    'Its extraordinary transparency lets painters glaze luminous foliage over warm underlayers without turning muddy.',
    'The name comes from the Latin viridis, meaning green and flourishing, a fitting tribute to its fresh, glassy hue.',
  ],
  'cadmium_yellow': [
    'Cadmium yellow gave Van Gogh the blazing sunflower yellows that had been impossible with fugitive organic yellows.',
    'Modern encapsulated cadmium pigments lock the sulfide inside an inert shell so the color resists fading and oxidation.',
    'Because it is opaque and powerful, a tiny touch can brighten an entire mixture of blues or earths.',
  ],
  'kermes_crimson': [
    'Kermes crimson came from tiny scale insects harvested from oak branches, with hundreds of insects needed for a single gram of dye.',
    'Before cochineal arrived from the Americas, kermes was the premier crimson of cardinals, kings, and illuminated manuscripts.',
    'The English word "crimson" and the Italian "cremisi" both trace back through Arabic to the name of this insect dye.',
  ],
  'saffron': [
    'Each saffron crocus yields only three crimson stigmas, and roughly 150,000 flowers must be picked by hand for one kilogram.',
    'Saffron colored sacred robes and Persian manuscript halos, but it fades so readily that conservators rarely find it intact.',
    'Its golden hue travels from Kashmir and Iran to La Mancha, linking cuisine, ritual, and manuscript art along trade routes.',
  ],
  'sepia': [
    'Sepia ink came from the ink sacs of cuttlefish, giving Renaissance draftsmen a warm brown wash that felt softer than black ink.',
    'Early photographers toned prints in sepia to improve permanence and give portraits a gentle, nostalgic warmth.',
    'The word sepia is still used today as both a pigment name and a color description for aged brown monochrome images.',
  ],
  'bone_black': [
    'Bone black is made by heating bones in a sealed kiln until they carbonize, then grinding the charred residue into a velvety pigment.',
    'Thinned in oil or water, its carbon particles carry a subtle cool blue undertone distinct from warm lamp black.',
    'It has anchored underdrawings from prehistoric cave outlines to Baroque chiaroscuro because it is permanent and never fades.',
  ],
  'titanium_white': [
    'Titanium dioxide has the highest opacity of any white pigment, hiding what lies beneath it in a single confident stroke.',
    'Introduced commercially in the 1920s, it replaced toxic lead white and let modern painters work with brighter, cleaner grounds.',
    'Its brilliance is so strong that even a small amount can lift a dark mixture, which is why artists add it drop by drop.',
  ],
};

int dayIndexForDate(DateTime date) {
  final utcDay = DateTime.utc(date.year, date.month, date.day);
  final days = utcDay.difference(DateTime.utc(1970, 1, 1)).inDays;
  return days % curatedPigments.length;
}

ColorOfTheDayEntry colorOfTheDayFor(DateTime date) {
  final pigment = curatedPigments[dayIndexForDate(date)];
  return ColorOfTheDayEntry(
    date: DateTime(date.year, date.month, date.day),
    pigment: pigment,
    facts: pigmentInterestingFacts[pigment.id] ?? const [],
  );
}

List<ColorOfTheDayEntry> colorOfTheDayWindow(
  DateTime date, {
  int past = 6,
  int future = 3,
}) {
  final base = DateTime(date.year, date.month, date.day);
  return [
    for (var offset = -past; offset <= future; offset++)
      colorOfTheDayFor(base.add(Duration(days: offset))),
  ];
}
