# GUARDIA — Online Safety Checklist

- **App Name:** GUARDIA
- **App ID:** `com.guardia.onlinesafety`
- **Repository:** https://github.com/akshaya26j24/guadriatest.git
- **Branch:** `guardia-main`

---

## Domain & Problem Description

Many people are unsure about their online rights or the correct steps to stay safe online. Technical jargon makes basic practices—like strong passwords, spotting phishing, adjusting privacy settings, and reporting incidents—hard to follow.

## Solution

**GUARDIA** is an offline-first Flutter mobile application that explains online safety in plain English, lets users complete a structured safety checklist and assessment, identifies missing safety actions, and builds a prioritized follow-up plan saved directly on their device.

---

## Key Features

- **Modern Blue-and-White Material 3 UI:** Responsive layouts for phone and wide screens, light & dark theme support, smooth entrance animations, and crisp icons/cards.
- **Authentication Flow:** Login, Registration (with password confirmation), show/hide password toggles, forgot-password dialog, input validation, and logout via local `AuthService`.
- **Home Dashboard:** Welcome message, live readiness percentage bar, safety overview counts (`Done`, `Needs Work`, `Missing`), and quick navigation.
- **5-Tab Bottom Navigation:** `Home`, `Learn`, `Assessment`, `Checklist`, and `Profile`.
- **Learning Modules (Plain English):**
  - Online Safety Awareness
  - Password Security (with local strength checker & examples)
  - Phishing Awareness (suspicious links, fake messages & prevention)
  - Privacy Protection
  - Safety Tips, Common Threats & Trusted Resources
  - Search Feature across topics, threats, and resources
- **Interactive Safety Checklist:** 12 items across Passwords, Privacy, Accounts, and Device Security with category filters and offline persistence.
- **Multiple-Choice Safety Assessment:** Answer validation, score calculation, safety levels (`Strong`, `Moderate`, `Needs Attention`), and recommendations.
- **Risk Identification & Prioritized Follow-Up:** Automatically detects missing actions and sorts them into **High**, **Medium**, and **Low** priority tasks.
- **User Profile & Reminders:** Live progress summary, saved assessment history, and customizable reminder frequency (`Daily`, `Weekly`, `Monthly`).

---

## End Users

- Students, families, and everyday smartphone users looking to improve their digital safety.
- First-time internet users seeking simple, jargon-free guidance.
- Educators or community workshops running basic online safety awareness checkups.

---

## Technologies Used

- **Framework:** Flutter (Dart `^3.9.2`)
- **UI:** Material 3 (`package:flutter/material.dart`)
- **Local Persistence:** `shared_preferences: ^2.5.3`
- **Testing:** `flutter_test`
- **Version Control:** Git & GitHub

---

## Project Structure

```text
greatest/
├── README.md
├── CHANGELOG.md
├── IMPLEMENTATION_PLAN.md
├── assets/
│   └── screenshots/
└── Source-Code/
    ├── android/                         # Android app config (com.guardia.onlinesafety)
    ├── web/                             # Web config (Guardia)
    ├── test/
    │   └── widget_test.dart             # Unit & widget tests
    └── lib/
        ├── main.dart                    # App entry point
        ├── app.dart                     # GuardiaApp root & 5-tab NavigationBar
        ├── theme/
        │   └── app_theme.dart           # Blue-and-white Material 3 light & dark themes
        ├── services/
        │   ├── auth_service.dart        # Local authentication & validation
        │   └── storage_service.dart     # Offline persistence helper
        ├── utils/
        │   └── risk_analyzer.dart       # Identifies missing actions by severity
        └── screens/
            ├── auth_gate.dart           # Session restore & login/register gate
            ├── login_screen.dart        # Login form with show/hide & reset dialog
            ├── register_screen.dart     # Registration form with confirmation
            ├── dashboard_screen.dart    # Home overview & quick navigation
            ├── guide_screen.dart        # Online safety awareness (plain English)
            ├── password_security_screen.dart
            ├── phishing_awareness_screen.dart
            ├── privacy_protection_screen.dart
            ├── safety_tips_screen.dart
            ├── search_screen.dart       # Search topics, threats & resources
            ├── checklist_screen.dart    # Interactive categorized checklist
            ├── assessment_screen.dart   # Multiple-choice assessment
            ├── assessment_results_screen.dart
            ├── followup_screen.dart     # Prioritized High/Medium/Low action list
            ├── reminders_screen.dart    # Reminder toggles & pending counts
            └── profile_screen.dart      # User details, progress & history
```

---

## Technical Flow

1. **Auth / Launch:** `GuardiaApp` loads (optionally gated by `AuthGate` backed by `AuthService`).
2. **Learn:** Users browse plain-language safety guides or search topics, threats, and resources.
3. **Assess & Check:** Users complete the interactive `ChecklistScreen` and `AssessmentScreen`.
4. **Analyze Risks:** `RiskAnalyzer` detects unchecked items and low assessment scores.
5. **Follow Up & Save:** `FollowUpScreen` displays prioritized **High**, **Medium**, and **Low** actions; `StorageService` saves all progress locally on-device.
6. **Track & Remind:** `ProfileScreen` and `RemindersScreen` reflect real-time saved progress.

---

## Installation & Setup

```bash
git clone https://github.com/akshaya26j24/guadriatest.git
cd guadriatest/Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
```

To build for Android:

```bash
flutter build apk --release
```

---

## Screenshots

- `assets/screenshots/01-app-shell.png` *(template baseline)*
- Additional milestone screenshots will be added in `assets/screenshots/` after local Chrome capture.

---

## GitHub Details

- **Owner:** `akshaya26j24`
- **Repository URL:** `https://github.com/akshaya26j24/guadriatest.git`
- **Active Branch:** `guardia-main`
- **Commit History:** Tracked via two-commit progression workflow (feature commit + `docs(changelog): record progression for <hash>`) in [CHANGELOG.md](CHANGELOG.md).
