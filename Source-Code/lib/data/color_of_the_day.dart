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
