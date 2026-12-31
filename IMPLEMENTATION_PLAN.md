# GUARDIA — Implementation Plan

## 1. Goal

**App Name:** GUARDIA (Online Safety Checklist)

- **Problem Statement:** Many people are unsure about their rights or the correct steps related to online safety. GUARDIA explains the topic in plain language and organizes key points, examples, and practical guidance.
- **Target Outcome:** Users can complete a structured online safety checklist assessment, identify missing actions, and save a prioritized follow-up checklist — all offline-first on their device.

---

## 2. Screens & Bottom Navigation

| Tab | Bottom Nav Label | Icon | Screen | One-Line Purpose |
| :--- | :--- | :--- | :--- | :--- |
| 0 | **Home** | `shield_outlined` / `shield` | `DashboardScreen` | Shows readiness score, category progress, top priority gaps, and CTA to start/resume the assessment. |
| 1 | **Checklist** | `checklist_outlined` / `checklist` | `ChecklistScreen` | Structured online safety assessment across 5 categories with plain-language explanations, examples, and status toggles. |
| 2 | **Follow-Up** | `flag_outlined` / `flag` | `FollowUpScreen` | Lists missing/needs-work actions with editable priority (High/Medium/Low), completion toggles, and saved checklist snapshots. |
| 3 | **Guide** | `menu_book_outlined` / `menu_book` | `GuideScreen` | Plain-language reference covering online rights, key safety concepts, real-world examples, and step-by-step response guidance. |

---

## 3. Data Model & Offline-First Persistence

All data is local to the device using `shared_preferences` (JSON-serialized). No backend, accounts, or network calls are required.

### Core Models (`lib/models/safety_models.dart`)

- **`ChecklistStatus`** (enum): `unanswered`, `done`, `needsWork`, `missing`
- **`PriorityLevel`** (enum): `high`, `medium`, `low`
- **`SafetyCategory`** (model): `id`, `title`, `description`, `iconName`
- **`SafetyItem`** (model): `id`, `categoryId`, `title`, `plainLanguageWhy`, `example`, `recommendedStep`, `defaultPriority`
- **`AssessmentResponse`** (model): `itemId`, `status`, `note` (optional), `updatedAt`
- **`FollowUpItem`** (model): `itemId`, `title`, `categoryId`, `priority`, `completed`, `actionStep`
- **`SavedSnapshot`** (model): `id`, `label`, `createdAt`, `scorePercent`, `doneCount`, `missingCount`, `needsWorkCount`, `followUpItems`

### Storage Keys (`lib/services/storage_service.dart`)

- `guardia_responses_v1` — JSON map of `itemId -> AssessmentResponse`
- `guardia_followup_v1` — JSON list of active `FollowUpItem`
- `guardia_snapshots_v1` — JSON list of `SavedSnapshot` history records
- `guardia_theme_mode_v1` — `system` | `light` | `dark`

### Scoring Logic (`lib/utils/scoring.dart`)

- `done` = 1.0 credit, `needsWork` = 0.5 credit, `missing` / `unanswered` = 0.0 credit
- Overall readiness percentage = `(totalCredit / totalItems) * 100` (rounded)
- Missing and `needsWork` items automatically populate the **Follow-Up** action list sorted by priority (`high` → `medium` → `low`).

---

## 4. Theme & File Structure

### Material 3 Theme (`lib/theme/app_theme.dart`)

- **Seed Color:** Deep Trust Teal / Indigo-Blue (`#0F5E63` primary seed with crisp amber/coral status accents for `needsWork` and `missing`).
- **Light Mode:** Soft cool neutral surface (`#F4F7F8`), rounded cards (`borderRadius: 20`), subtle borders, zero harsh shadows.
- **Dark Mode:** Deep slate surface (`#0E1416`), accessible high-contrast foreground tokens, matching rounded card geometry.
- Supports `ThemeMode.system` with optional user toggle in the app bar.

### `lib/` Folder Structure

```text
Source-Code/lib/
├── main.dart                     # App entry point (initializes Flutter bindings & runs GuardiaApp)
├── app.dart                      # Root MaterialApp, ThemeMode, 4-tab NavigationBar & state wiring
├── core/
│   └── checklist_data.dart       # Curated categories, checklist items, and plain-language guide topics
├── models/
│   └── safety_models.dart        # Data classes, enums, and JSON serialization
├── services/
│   └── storage_service.dart      # Offline-first SharedPreferences read/write wrapper
├── utils/
│   └── scoring.dart              # Readiness score, category breakdown, and follow-up generation helpers
├── theme/
│   └── app_theme.dart            # Material 3 light & dark ThemeData
├── widgets/
│   ├── readiness_card.dart       # Hero gradient card showing score and quick CTA
│   ├── category_progress_tile.dart # Compact progress bar tile per safety category
│   └── status_chip_selector.dart # Segmented/chip picker for Done / Needs Work / Missing
└── screens/
    ├── dashboard_screen.dart     # Tab 0: Home overview & quick links
    ├── checklist_screen.dart     # Tab 1: Interactive categorized online safety assessment
    ├── followup_screen.dart      # Tab 2: Prioritized follow-up list & saved snapshots
    └── guide_screen.dart         # Tab 3: Plain-language rights, examples & practical guidance
```

---

## 5. Milestones (M1 – M6)

| Milestone | Scope & Deliverable | Verification | Screenshot |
| :--- | :--- | :--- | :--- |
| **M1 — Foundation & Theme Shell** | Update `pubspec.yaml` (rename to `guardia`, `sdk: ^3.9.2`, standard `flutter/material.dart`), add Material 3 light/dark `AppTheme`, 4-tab `GuardiaApp` shell, and initial `DashboardScreen`. Update `widget_test.dart`. | `flutter analyze`, `flutter test` | `assets/screenshots/01-dashboard-shell.png` |
| **M2 — Models, Data & Offline Storage** | Implement `safety_models.dart`, `checklist_data.dart` (5 categories, ~15–20 practical items + guide content), `scoring.dart`, and `storage_service.dart` backed by `shared_preferences`. Add unit tests for scoring & JSON round-tripping. | `flutter analyze`, `flutter test` | *(no new screen; core layer)* |
| **M3 — Checklist Assessment Screen** | Build `ChecklistScreen` with category filters, expandable plain-language explanations & examples, `Done / Needs Work / Missing` selectors, and instant auto-save to local storage. | `flutter analyze`, `flutter test` | `assets/screenshots/02-checklist.png` |
| **M4 — Prioritized Follow-Up & Snapshots** | Build `FollowUpScreen` displaying missing/needs-work items, priority selector (`High / Medium / Low`), completion checkboxes, "Save Snapshot" flow, and saved assessment history list. | `flutter analyze`, `flutter test` | `assets/screenshots/03-followup.png` |
| **M5 — Dashboard Integration & Guide** | Wire live score, category progress bars, and top priority gaps into `DashboardScreen`. Build `GuideScreen` with plain-language rights, examples, and step-by-step response cards (with search/category filter). | `flutter analyze`, `flutter test` | `assets/screenshots/04-guide.png` & `assets/screenshots/05-dashboard-live.png` |
| **M6 — Polish, Tests & Verification** | Add light/dark theme toggle, empty states, accessibility checks, comprehensive widget/unit tests, verify Chrome web run & clean build. | `flutter analyze`, `flutter test`, `flutter build web` (and APK if SDK/tooling present) | `assets/screenshots/06-final-dark.png` |

---

## 6. Verification Approach (Every Milestone)

1. Run `flutter analyze` from `Source-Code/` — must pass with **0 errors**.
2. Run `flutter test` from `Source-Code/` — all unit & widget tests must pass.
3. For UI milestones (M1, M3, M4, M5, M6): run `flutter run -d chrome --web-port=8080`, capture screenshot to `assets/screenshots/NN-short-name.png`, or explicitly log `"screenshot not captured"` if capture fails.
4. Commit checkpoint: propose changed files and commit message, wait for approval, run the two-commit `commit-progression-changelog-builder` workflow (primary commit + `docs(changelog): record progression for <hash>`), and push to `origin`.

---

## 7. Risks & Open Questions

1. **Template SDK / Dependency Mismatch:** `Source-Code/pubspec.yaml` currently specifies `sdk: ^3.14.3` and `material_ui: ^1.14.0`, while the installed Flutter `3.35.4` bundles Dart `3.9.2`. Resolution in M1: switch to `sdk: ^3.9.2` and standard `package:flutter/material.dart`.
2. **Legacy Template Files:** `calculator_screen.dart` and `history_screen.dart` exist from the RainWater template. Should we delete them in M1/M6 or keep them unused? (Default: leave them untouched until confirmed.)
3. **Unresolved Merge Conflicts in Setup Docs:** `setup/AGENTS.md` and `setup/COMMIT_COMMAND.md` currently contain merge conflict markers (`<<<<<<< HEAD` … `>>>>>>> c3486bc`). Should those be resolved separately?
4. **Missing Local Tools:** `python` (only Windows Store alias) and `adb` are not currently available on `PATH`.
   - `update_changelog.py` cannot run without Python, so `CHANGELOG.md` entries will be prepended carefully by hand following the exact template format.
   - Chrome web (`flutter run -d chrome --web-port=8080`) will be used for UI verification and screenshots; Android device deployment via `adb` is skipped until `adb` is configured.
5. **Screenshot Capture in Headless/Sandboxed Shell:** PowerShell `CopyFromScreen` requires an active interactive desktop session and focused Chrome window; if unavailable, the milestone will record `"screenshot not captured"`.
