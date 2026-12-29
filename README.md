# Colora

**Art Coloring Heritage Guide** (`com.example.colora`)

Learning about art coloring can be difficult when reliable details are not easy to find. **Colora** offers a dedicated, offline-first guide to art coloring—helping users discover, understand, and preserve this heritage through curated guides, illustrative examples, historical pigment profiles, and a personal saved collection.

---

## App Features

- **Local Login & Registration**
  - Dedicated **Login** and **Registration** pages shown on app start, with a "Continue as guest" option.
  - Accounts and sessions persist offline via `shared_preferences`; passwords are salted and hashed with SHA-256 (never stored as plain text).
  - **Account & Login Details** page accessible from the sidebar avatar lets users view their login email, update name or password, and sign out.
- **Discover Home**
  - Editorial heritage hero banner with quick entry points to guides and examples.
  - Live **Heritage Progress** bar tracking explored guides and total saved items offline.
  - **Curated Pathways** (*Mineral Pigments*, *Painterly Mediums*, *Global Traditions*, *Care & Preservation*) with dynamic entry counts.
  - **Pigment Spotlight** card opening a detailed swatch profile directly.
  - **Live Color Camera** entry point (also in the Discover app bar) for instant color identification.
- **Live Camera Color Picker**
  - Point the camera at any surface to identify its color instantly in real time; tap the preview to sample a specific spot or freeze a reading.
  - Averages a small patch around the reticle from live YUV420 / BGRA camera frames and reports color name, hex, RGB, and closest curated heritage pigment by perceptual CIELAB ΔE.
  - Copy HEX, view the matched pigment's full profile, or save it to the Collection; supports camera switching and graceful fallback when no camera is available.
- **Voice Color Assistant**
  - Mic button (Discover & Live Camera) lets users ask about any color by voice or text.
  - Answers spoken aloud + on-screen with color name/hex and closest heritage pigment; understands pigment names, color names, hex codes, and “what is this color?” for the live camera reading.
- **Art Coloring Guide (12 Curated Entries)**
  - Real-time search across titles, subtitles, origins, and glossary terms, plus category filter chips.
  - Rich reader view covering provenance metadata (origin, era, lightfastness), overview, *"Why It Matters"* heritage note, material composition, numbered technique steps, preservation checklist, and key glossary terms.
  - Automatic read-progress tracking and one-tap bookmarking with personal study notes.
- **Examples & Historical Pigment Explorer**
  - **6 Illustrative Color Studies** with an **Interactive Layer Studio** slider and stage cards to inspect how traditional color builds layer by layer.
  - **12 Authentic Historical Pigments** (Ultramarine, Burnt Sienna, Yellow Ochre, Vermilion, Malachite, Natural Indigo, Terre Verte, Raw Umber, Marigold Ochre, Madder Rose, Roman Ochre, Chalk & Shell White) with hex/RGB codes, origin, chemical family, handling/conservation notes, and tappable historic pairings.
- **Saved Collection (Offline-First)**
  - Filter saved discoveries by *All*, *Guides*, *Pigments*, or *Examples* with live archive counters.
  - Add, edit, or delete personal study notes for any saved guide, pigment, or example.
  - Persistent local storage across app restarts.
- **Material 3 Theme & Bundled Heritage Art**
  - Soft lavender / deep plum themes with purple primary, teal secondary, rounded 24px cards, smooth purple-to-teal gradient buttons, a clean navigation sidebar, smooth page transitions, modern readable typography, and minimal line icons (System / Light / Dark switcher).
  - 4 bundled high-resolution heritage illustrations (`assets/images/`) plus resolution-independent `CustomPainter` vector studies—zero runtime internet required.

---

## End Users

- **Art Learners & Students** seeking accurate, structured explanations of traditional pigments, mediums, and coloring methods.
- **Painters, Illustrators & Craftspeople** looking for historical palettes, layering progressions, and pigment pairings.
- **Art Educators & Instructors** using curated guides, glossary terms, and visual layer breakdowns as teaching references.
- **Museum Visitors, Historians & Heritage Enthusiasts** documenting discoveries and keeping a personal offline study collection.
- **Conservation-Minded Collectors** checking lightfastness ratings, UV sensitivity, and care guidelines for color-sensitive works.

---

## Tech Stack

| Layer | Technology / Version |
| :--- | :--- |
| **Framework** | Flutter `3.50.4` (stable) |
| **Language** | Dart `3.14.4` |
| **UI & Design System** | Material 3 (`material_ui: ^1.1.0`), custom warm parchment/obsidian themes |
| **Local Persistence** | `shared_preferences: ^2.5.6` (JSON-encoded saved items, notes, explored guides, theme preference) |
| **Live Camera** | `camera: ^0.12.2` (Android CameraX YUV420 + Web/iOS BGRA live frame sampling) |
| **Visuals & Graphics** | Bundled JPEG heritage artwork (`assets/images/`) + custom `CustomPainter` studies |
| **Testing & Quality** | `flutter_test`, `flutter_lints: ^6.0.0`, `flutter analyze` |
| **Android Build** | Temurin OpenJDK `17.0.21.1+2`, Gradle `9.5`, Android SDK (`platforms/android-35`, `platforms/android-36`, `build-tools/36.0.0`), NDK `28.2.13676358`, CMake `3.22.1` |
| **Web Build** | Flutter Web release build (`flutter build web --release`, Wasm dry-run clean) |
| **Targets** | Android (minSdk `24`, targetSdk `36`, compileSdk `36`) & Web |

---

## Repository Structure

```text
Common-Template/
├── IMPLEMENTATION_PLAN.md   # Architecture, milestones, and theme plan
├── CHANGELOG.md             # Commit-by-commit progression and keylogger log summaries
├── Source-Code/             # Flutter application (lib/, test/, assets/, android/, web/)
├── apk/                     # Generated release APK output (local, untracked)
├── assets/screenshots/      # Documentation screenshots
└── setup/                   # Commit progression skill, AGENTS.md, and Windows keylogger
```

---

## Running & Building

All Flutter commands run from `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test

# Run locally in browser
flutter run -d chrome --web-port=8090

# Build release Android APK
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
# Copy to: ../apk/colora-1.0.0.apk

# Build release Web bundle
flutter build web --release
```

### Verification Snapshot
- `flutter analyze`: `No issues found!`
- `flutter test`: `3/3` passed (tab navigation, guide search & save, Examples & interactive layer studio, offline note/theme persistence)
- Release APK: `apk/colora-1.0.0.apk` (`51.69 MB`, debug-signed for direct testing; configure a production keystore before store publishing)
