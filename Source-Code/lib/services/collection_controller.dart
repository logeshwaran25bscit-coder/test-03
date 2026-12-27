import 'package:material_ui/material_ui.dart';

import '../models/custom_gradient.dart';
import '../models/saved_item.dart';
import 'storage_service.dart';

class CollectionController extends ChangeNotifier {
  CollectionController(this._storage);

  final StorageService _storage;

  final List<SavedItem> _savedItems = [];
  final List<CustomGradient> _customGradients = [];
  final Set<String> _exploredGuideIds = {};
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoaded = false;

  List<SavedItem> get savedItems => List.unmodifiable(_savedItems);
  List<CustomGradient> get customGradients =>
      List.unmodifiable(_customGradients);
  Set<String> get exploredGuideIds => Set.unmodifiable(_exploredGuideIds);
  ThemeMode get themeMode => _themeMode;
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    final items = await _storage.loadSavedItems();
    final gradients = await _storage.loadCustomGradients();
    final explored = await _storage.loadExploredGuides();
    final theme = await _storage.loadThemeMode();

    _savedItems
      ..clear()
      ..addAll(items);
    _customGradients
      ..clear()
      ..addAll(gradients);
    _exploredGuideIds
      ..clear()
      ..addAll(explored);
    _themeMode = theme;
    _isLoaded = true;
    notifyListeners();
  }

  bool isSaved(SavedItemType type, String id) {
    final key = SavedItem.buildKey(type, id);
    return _savedItems.any((e) => e.key == key);
  }

  SavedItem? getSavedItem(SavedItemType type, String id) {
    final key = SavedItem.buildKey(type, id);
    for (final item in _savedItems) {
      if (item.key == key) return item;
    }
    return null;
  }

  Future<bool> toggleSaved(SavedItemType type, String id) async {
    final key = SavedItem.buildKey(type, id);
    final idx = _savedItems.indexWhere((e) => e.key == key);
    final bool nowSaved;
    if (idx >= 0) {
      _savedItems.removeAt(idx);
      nowSaved = false;
    } else {
      _savedItems.insert(
        0,
        SavedItem(
          key: key,
          id: id,
          type: type,
          savedAtIso: DateTime.now().toIso8601String(),
        ),
      );
      nowSaved = true;
    }
    notifyListeners();
    await _storage.saveItems(_savedItems);
    return nowSaved;
  }

  Future<void> updateNote(SavedItemType type, String id, String note) async {
    final key = SavedItem.buildKey(type, id);
    final idx = _savedItems.indexWhere((e) => e.key == key);
    if (idx >= 0) {
      _savedItems[idx] = _savedItems[idx].copyWith(note: note.trim());
    } else {
      _savedItems.insert(
        0,
        SavedItem(
          key: key,
          id: id,
          type: type,
          savedAtIso: DateTime.now().toIso8601String(),
          note: note.trim(),
        ),
      );
    }
    notifyListeners();
    await _storage.saveItems(_savedItems);
  }

  Future<void> removeSaved(String key) async {
    _savedItems.removeWhere((e) => e.key == key);
    notifyListeners();
    await _storage.saveItems(_savedItems);
  }

  Future<void> markGuideExplored(String guideId) async {
    if (_exploredGuideIds.add(guideId)) {
      notifyListeners();
      await _storage.saveExploredGuides(_exploredGuideIds);
    }
  }

  int countByType(SavedItemType type) =>
      _savedItems.where((e) => e.type == type).length;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  Future<void> cycleThemeMode() async {
    final next = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    await setThemeMode(next);
  }

  Future<CustomGradient> saveGradient(CustomGradient gradient) async {
    final id = gradient.id.isEmpty
        ? 'gradient_${DateTime.now().microsecondsSinceEpoch}'
        : gradient.id;
    final entry = gradient.copyWith(
      name: gradient.name.trim().isEmpty ? 'Custom Gradient' : gradient.name.trim(),
    );
    final stored = CustomGradient(
      id: id,
      name: entry.name,
      colors: entry.colors,
      angle: entry.angle,
      kind: entry.kind,
      createdAtIso: entry.createdAtIso.isEmpty
          ? DateTime.now().toIso8601String()
          : entry.createdAtIso,
    );
    final idx = _customGradients.indexWhere((e) => e.id == id);
    if (idx >= 0) {
      _customGradients[idx] = stored;
    } else {
      _customGradients.insert(0, stored);
    }
    notifyListeners();
    await _storage.saveCustomGradients(_customGradients);
    return stored;
  }

  Future<void> deleteGradient(String id) async {
    _customGradients.removeWhere((e) => e.id == id);
    notifyListeners();
    await _storage.saveCustomGradients(_customGradients);
  }
}
