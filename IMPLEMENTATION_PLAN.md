# IMPLEMENTATION_PLAN.md — Colora

## 1. Goal

**App name:** Colora (Art Coloring Heritage Guide)  
**Package ID:** `com.example.colora`  
**Statement:** Learning about art coloring can be difficult when reliable details are not easy to find. The app offers a dedicated guide to art coloring, helping users discover, understand, and preserve this heritage.  
**Outcome:** Learners can explore curated material about art coloring, view illustrative examples, and build a saved collection of their discoveries — 100% offline-first.

## 2. Screens & Bottom Navigation

Bottom navigation (`NavigationBar`, Material 3, 4 destinations):

1. **Discover** — Featured heritage story, curated learning paths, era/medium quick chips, daily pigment spotlight, and reading progress snapshot.
2. **Guide** — Searchable, category-filterable library of 12 curated art coloring guides (pigments, mediums, global traditions, preservation).
3. **Examples** — Illustrative visual studies gallery with interactive step-by-step layer breakdown (`Underpainting -> Midtone -> Glaze -> Highlight`) plus an authentic Historical Pigment Swatch Explorer.
4. **Collection** — Saved guides, pigments, and examples with category filters, personal study notes, heritage exploration progress, and theme mode switcher (Light / Dark / System).

Secondary screens:
- **Guide Detail Screen** — Full editorial guide with hero artwork, origin/era/lightfastness metadata, step-by-step technique breakdown, interactive visual study widget, preservation notes, glossary chips, and Save + personal note controls.
- **Example Studio Screen** — Enlarged interactive illustration study with layer-by-layer opacity/step toggle, palette swatch details, and Save button.
- **Pigment Detail Sheet** — Modal bottom sheet showing historical origin, chemical family, hex/RGB values, lightfastness rating, recommended pairings, and Save button.

## 3. Data Model & Offline-First Persistence

- **Static curated catalog** (`lib/data/`):
  - `guides_data.dart` — 12 curated art coloring guides with metadata, steps, composition notes, preservation guidance, palette swatches, and glossary terms.
  - `pigments_data.dart` — 12 authentic historical pigments with origin, era, chemical family, hex color, lightfastness, permanence, toxicity/handling notes, and pairings.
  - `examples_data.dart` — 6 illustrative coloring studies describing layer stages, color harmonies, and technique notes.
- **Models** (`lib/models/`):
  - `ColoringGuide`, `Pigment`, `ColoringExample`, `SavedItem`, `AppStateSnapshot`
- **Local persistence** (`lib/services/storage_service.dart`):
  - Backed by `shared_preferences` storing JSON for:
    - Saved guide/pigment/example IDs + timestamps
    - User study notes keyed by item ID
    - Explored/read guide IDs (progress tracking)
    - Preferred theme mode (`system` / `light` / `dark`)

## 4. Theme & File Structure

**Theme (Material 3, light + dark):**
- Warm museum/atelier editorial palette:
  - Light: Parchment surface `#FAF6F0`, crisp card `#FFFFFF`, burnt sienna primary `#B5482A`, lapis ultramarine secondary `#234E8C`, raw ochre tertiary `#C2882A`, deep ink `#1E1A17`.
  - Dark: Obsidian gallery `#141210`, warm charcoal card `#1F1B18`, soft sienna `#E88B6D`, lapis mist `#8EB4F0`, warm ochre `#E6B85C`.
- Zero runtime network dependencies (all assets & artwork bundled locally).

**Folder structure (`Common-Template/Source-Code/lib/`):**
```text
lib/
  main.dart
  theme/
    app_theme.dart
  models/
    coloring_guide.dart
    pigment.dart
    coloring_example.dart
    saved_item.dart
  data/
    guides_data.dart
    pigments_data.dart
    examples_data.dart
  services/
    storage_service.dart
    collection_controller.dart
  widgets/
    illustrative_art_painter.dart
    swatch_strip.dart
    guide_card.dart
    pigment_detail_sheet.dart
    save_note_dialog.dart
    theme_mode_button.dart
  screens/
    home_shell.dart
    discover_screen.dart
    guide_screen.dart
    guide_detail_screen.dart
    examples_screen.dart
    example_studio_screen.dart
    collection_screen.dart
```

## 5. Milestones

| Milestone | Deliverable | Verification |
| :--- | :--- | :--- |
| M1 | Toolchain setup (JDK 17, Flutter, Android SDK) & `flutter create` in `Source-Code/` | `flutter --version`, `flutter doctor` |
| M2 | Theme, models, curated data (12 guides, 12 pigments, 6 examples), persistence controller | `flutter analyze` |
| M3 | Home shell + Discover & Guide screens + Guide Detail screen | `flutter analyze` |
| M4 | Examples gallery + Interactive Layer Studio + Pigment Swatch Explorer | `flutter analyze` |
| M5 | Saved Collection screen with notes, filters, progress, and theme toggle | `flutter analyze`, `flutter test` |
| M6 | Widget/unit tests, `flutter build apk --release`, copy to `apk/colora-1.0.0.apk` | Real analyze/test/build output + APK size |

## 6. Risks & Notes

- **Toolchain install:** JDK 17, Flutter SDK, and Android command-line tools are being installed cleanly before scaffolding.
- **Asset bundling:** All illustrative examples use resolution-independent `CustomPainter` artworks (and optional bundled illustrations) so the APK stays lean and works completely offline.
- **Signing:** Release APK uses Flutter's default debug signing config for local installation/testing; configure a production keystore before store publishing.
