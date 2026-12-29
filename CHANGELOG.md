# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [8c04327] - 2026-12-29 13:05:10 IST

- **Progression**: `a5b61d9` --> `83d2e80` --> `8c04327`
- **Old Commit Hash**: `a5b61d9`
- **New Commit Hash**: `8c04327`
- **Timestamp (IST)**: `2026-12-29 13:05:10 IST`
- **Commit Message**: `chore(release): update colora v1.0.0 apk with login and registration`

### Progression Summary
Rebuilt the release Android APK with the new Login, Registration, and Account & Login Details pages included.
Built `flutter build apk --release` outside OneDrive with 3 GB heap settings, and committed/pushed from a clean clone outside OneDrive because OneDrive cloud-only placeholders in `.git` caused mmap failures during local pushes.
Updated `apk/colora-1.0.0.apk` (55.13 MB / 57,812,159 bytes, SHA-256 `ED6BAF5EC6F5F8B064DBB4D305E87482F7C8A7F0B3039D4099A72BA462BF3B39`).

### Keylogger Report
Newest available log in `setup/keylogger/Windows/logs/` at build time remained `2026-12-29__11-13-38.log` (681 bytes, last modified 2026-12-29 11:55:52), recording the earlier `add_login_details` and `add_registration_and_login_page` prompts.
That log predates this release APK build and commit, and no newer `.log` entries were written during the build session.
No keylogger input is claimed beyond what is present in that log file.

---

## [a5b61d9] - 2026-12-29 12:12:36 IST

- **Progression**: `35c385a` --> `a5b61d9`
- **Old Commit Hash**: `35c385a`
- **New Commit Hash**: `a5b61d9`
- **Timestamp (IST)**: `2026-12-29 12:12:36 IST`
- **Commit Message**: `feat(auth): add login and registration pages with local accounts`

### Progression Summary
Added dedicated Login and Registration pages (`LoginScreen`, `RegisterScreen`, `AuthGate`) shown on app start, with a guest browsing option.
Implemented local offline authentication in `AuthController` using salted SHA-256 password hashing (`crypto`) and `shared_preferences` account/session persistence.
Added an Account & Login Details screen and sidebar avatar entry so users can view login details, update name/password, and sign out.
Verified with `flutter analyze` (0 issues), `flutter test` (21/21 passed), and a release web build; updated README and tests.

### Keylogger Report
Newest log `setup/keylogger/Windows/logs/2026-12-29__11-13-38.log` (681 bytes) records VS Code sessions where `opencode` was launched and the prompts `add_login_details` and `add_registration_and_login_page` were typed (with inline backspace corrections).
It also captures Windows lock/unlock transitions and a copy shortcut at the end of the session; no manual Dart source edits were typed.
These recorded prompts align directly with this authentication and login/registration feature commit.

---

## [7dbbb8d] - 2026-12-26 12:18:19 IST

- **Progression**: `d7132fe` --> `d158ecc` --> `7dbbb8d`
- **Old Commit Hash**: `d7132fe`
- **New Commit Hash**: `7dbbb8d`
- **Timestamp (IST)**: `2026-12-26 12:18:19 IST`
- **Commit Message**: `docs(readme): add Colora overview, features, end users, and tech stack`

### Progression Summary
Replaced the one-line placeholder README.md with complete project documentation for Colora (`com.example.colora`).
Documented the app name, problem statement, core features across all four tabs, and target end-user groups.
Added a verified tech-stack table covering Flutter 3.50.4, Dart 3.14.4, dependencies, Android toolchain versions, and web target details.
Included the repository layout, run/build commands, and current analyze/test/APK verification snapshot.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-26__12-04-11.log (301 bytes) covers this session in VS Code on PROMPT.md.
It records the prompt requesting a localhost link, followed by the request to create and commit the README with app name, features, end users, and tech stack.
It also logs brief lock-screen transitions and copying the generated APK file from File Explorer; no unrelated source edits occurred.
The entries match this documentation commit accurately.

---

## [d7132fe] - 2026-12-26 11:47:53 IST

- **Progression**: `ba0a0c9` --> `d7132fe`
- **Old Commit Hash**: `ba0a0c9`
- **New Commit Hash**: `d7132fe`
- **Timestamp (IST)**: `2026-12-26 11:47:53 IST`
- **Commit Message**: `feat(app): build Colora art coloring heritage guide`

### Progression Summary
Added IMPLEMENTATION_PLAN.md and scaffolded the Colora Flutter app (`com.example.colora`) in Source-Code/ for Android and web.
Implemented a warm Material 3 light/dark theme, 4-tab navigation (Discover, Guide, Examples, Collection), and offline-first persistence via shared_preferences.
Curated 12 art coloring guides, 12 historical pigment profiles, 6 interactive layer studies, 4 bundled heritage illustrations, and CustomPainter studies.
Verified with `flutter analyze` (0 issues), `flutter test` (3/3 passed), and built apk/colora-1.0.0.apk (51.69 MB, left untracked).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-26__11-13-36.log (74 bytes) captures the follow-up prompt requesting the repository commit and APK output alongside Windows lock/unlock events.
The preceding log, 2026-12-26__10-00-35.log (1.5 KB), covers VS Code activity pasting the art-coloring problem statement and asking to build the app and APK.
Both logs align directly with the Colora implementation committed here; no manual Dart edits were typed outside the agent workflow.
Sensitive browser window content was reviewed only at a high level and omitted from this entry.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
