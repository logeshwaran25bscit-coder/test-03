enum SavedItemType {
  guide('Guide'),
  pigment('Pigment'),
  example('Example');

  const SavedItemType(this.label);
  final String label;
}

class SavedItem {
  const SavedItem({
    required this.key,
    required this.id,
    required this.type,
    required this.savedAtIso,
    this.note = '',
  });

  final String key;
  final String id;
  final SavedItemType type;
  final String savedAtIso;
  final String note;

  static String buildKey(SavedItemType type, String id) => '${type.name}:$id';

  SavedItem copyWith({String? note}) {
    return SavedItem(
      key: key,
      id: id,
      type: type,
      savedAtIso: savedAtIso,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => {
        'key': key,
        'id': id,
        'type': type.name,
        'savedAtIso': savedAtIso,
        'note': note,
      };

  factory SavedItem.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? 'guide';
    final type = SavedItemType.values.firstWhere(
      (e) => e.name == typeName,
      orElse: () => SavedItemType.guide,
    );
    final id = json['id'] as String? ?? '';
    return SavedItem(
      key: json['key'] as String? ?? buildKey(type, id),
      id: id,
      type: type,
      savedAtIso: json['savedAtIso'] as String? ?? '',
      note: json['note'] as String? ?? '',
    );
  }
}
