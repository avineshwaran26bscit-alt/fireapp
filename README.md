# FireWise — Fire Safety & Emergency Preparedness App

**FireWise** is an offline-first Flutter mobile application designed to educate users about **fire extinguisher safety, fire prevention, hazard awareness, emergency preparedness, and calm safety response** — styled in a high-contrast **Red, White, and Dark Navy Blue** theme with **English (`EN`) and Tamil (`தமிழ்`)** language support.

---

## Features & Screens

| Area | Screen | Description |
|------|--------|-------------|
| **Launch & Auth** | `WelcomeScreen` | FireWise logo, app description, feature chips, and **Get Started** button. |
| | `LoginScreen` / `RegisterScreen` | Email/password forms with validation, show/hide password toggle, inline errors, and local authentication. |
| **Dashboard** | `HomeScreen` | Dark-navy hero header, emergency banner, `EN / தமிழ்` toggle, profile button, live readiness stats, **Fire Triangle** awareness card, and quick links to all modules. |
| **Extinguishers** | `ExtinguishersScreen` | Illustrated cards for **Water, Foam, CO₂, Dry Powder (ABC), and Wet Chemical** extinguishers with color bands, uses, limitations, and interactive **P.A.S.S.** walkthrough. |
| | `FireClassesScreen` | Class **A–K** compatibility matrix (`DataTable`) and detailed class breakdowns. |
| | `ExtinguisherPartsScreen` | Labeled vector diagram (`CustomPainter`) identifying all 7 main parts of an extinguisher. |
| | `PassMethodScreen` | Illustrated **Pull, Aim, Squeeze, Sweep** guide with a prominent training & manufacturer instructions warning. |
| | `InspectionGuideScreen` | How to check labels, pressure indicators, expiry/hydro-test dates, and maintenance records. |
| **Prevention & Hazards** | `PreventionScreen` | Prevention tips by location (**Homes, Colleges, Offices, Public Places**) + persisted home safety checklist. |
| | `FireHazardsScreen` | Filterable (`All / Homes / Public Places`) hazard cards with risk badges, warning signs, and prevention tips. |
| | `ElectricalSafetyScreen` | Class C warning signs, outlet safety precautions, and electrical fire response steps. |
| | `KitchenSafetyScreen` | Common kitchen hazards, Class K warning, 5-step pan fire response, and prevention tips. |
| | `SafetyInspectionScreen` | Persisted checklist for fire alarms, emergency exits, extinguisher accessibility, and evacuation routes. |
| **Emergency & Preparedness** | `EmergencyScreen` | 3-step fire action plan (**Raise the Alarm, Evacuate Safely, Contact Emergency Services**), R.A.C.E., Stop Drop & Roll, and evacuation rules. |
| | `EvacuationGuideScreen` | When to evacuate immediately instead of fighting a fire + key safety precautions. |
| | `PreparednessGuideScreen` | 5-part guide on what to prepare before a fire emergency. |
| | `EmergencyKitScreen` | Persisted checklist for flashlight, water, first-aid, essential documents, whistle, masks, charger, contacts, and shoes. |
| | `EmergencyContactsScreen` | India helplines (**101 Fire**, **112 National Emergency**, **108 Ambulance**, **100 Police**, **1070 Disaster Management**) with one-tap copy. |
| **Learning & Tracking** | `LearningModulesScreen` | **Beginner, Intermediate, and Advanced** tracks with per-level progress bars. |
| | `VideoLearningScreen` | Filterable video lesson cards with interactive key-takeaway preview sheets. |
| | `QuizScreen` | **10-question** multiple-choice fire safety awareness quiz with automatic scoring and explanations. |
| | `RemindersScreen` | Toggleable, customizable reminders for inspections, alarms, and drills. |
| | `CampaignScreen` | **Be FireWise** pledge, horizontal awareness posters, copyable slogans, and community ideas. |
| | `ProgressDashboardScreen` | Aggregated overall readiness across lessons, quiz results, and all 3 checklists. |
| | `ProfileScreen` | User name, email, avatar initials, quiz score, learning progress, and **Sign Out**. |
| | `GuideScreen` | Offline-first hub with essential Do's & Don'ts and quick links to every section. |

---

## Application Workflow

```mermaid
flowchart LR
    W["Welcome Screen"] --> L["Login / Register"]
    L --> H["FireWise Dashboard"]
    H --> E["Extinguishers & P.A.S.S."]
    H --> P["Prevention & Checklists"]
    H --> EM["Emergency & 101/112"]
    H --> Q["10-Question Quiz"]
    H --> G["Complete Guide & Campaign"]
    H --> PR["Profile & Progress Dashboard"]
```

---

## Technical Process & Architecture

- **Framework**: Flutter (Material 3) with `package:material_ui/material_ui.dart`
- **State & Localization**:
  - `AppLocale` (`lib/core/app_locale.dart`) — reactive `ChangeNotifier` providing persistent **English (`en`)** and **Tamil (`ta`)** switching.
- **Persistence & Database**:
  - `FireWiseDatabase` (`lib/services/firewise_database.dart`) — centralized per-user JSON document repository backed by `shared_preferences`, storing account credentials (`passwordHash`), quiz scores/history, completed lessons, and checklists.
  - `AuthService` (`lib/services/auth_service.dart`) — local registration, login, session restoration, and logout.
- **Custom Vector Illustrations**:
  - Built with Flutter `CustomPainter` for crisp, asset-free rendering at every screen density (extinguisher cylinders, labeled parts diagram, and all 4 P.A.S.S. step illustrations).
- **Offline-First Design**:
  - All educational content, diagrams, helplines, and checklists are bundled locally and persisted on-device with zero internet dependency.

---

## Build & Run on Android

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\firewise-1.0.0.apk
```

Install on a connected Android device:

```powershell
adb install -r ..\apk\firewise-1.0.0.apk
```

> **Note:** For production store releases, configure a release signing keystore and migrate local authentication/storage to a dedicated backend (e.g. Firebase Auth / Supabase).
