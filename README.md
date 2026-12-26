# Privora — Digital Privacy & Cybersecurity App

**Privora** is a cross-platform Flutter application designed to teach everyday users how to protect their personal data, recognize online threats, and build strong cybersecurity habits.

---

## Application Features

- **Welcome & Main Dashboard**: Clean entry screen and central hub providing quick access to all privacy modules, daily tips, and progress tracking.
- **Privacy & Cybersecurity Learning Modules**:
  - Personal Information Protection
  - Password Safety & Hygiene
  - Two-Factor Authentication (2FA) Guide
  - Social Media Privacy
  - Phishing Awareness & Email Security
  - Cybercrime Awareness & Scam Detection Tools
  - Public Wi-Fi Safety & Safe Browsing
  - Smartphone Security & App Permissions Guide
  - Digital Footprint Management
  - Encryption Explainer
- **Interactive Privacy Quiz**: Test your knowledge with topic-based quizzes and track quiz scores.
- **Progress Tracking & Achievements**: Mark lessons as complete using `CompleteLessonButton` and monitor completed lessons, scores, and unlocked achievements via `ProgressStore`.
- **Daily Tips, FAQ & Privacy Policy**: Bite-sized daily security tips, frequently asked questions, and privacy guidelines.
- **Admin Dashboard**: Manage learning modules, quizzes, and content visibility via `AdminStore`.

---

## End Users

- **Everyday Smartphone & Internet Users**: Individuals looking for simple, actionable guidance to stay safe online.
- **Students & Young Professionals**: Learners building foundational digital privacy and cybersecurity awareness.
- **Parents & Seniors**: Non-technical users who want clear tips on avoiding scams, phishing, and privacy risks.
- **Educators & Administrators**: Instructors using the Admin Dashboard to organize and oversee privacy education modules and quizzes.

---

## Technical Flow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["State Initialization\n(ProgressScope & AdminScope)"]
    B --> C["WelcomeScreen"]
    C --> D["DashboardScreen"]
    D --> E["Education & Topic Screens\n(20+ Privacy & Security Modules)"]
    D --> F["PrivacyQuizScreen"]
    D --> G["DailyTipsScreen / FAQScreen"]
    D --> H["AdminDashboardScreen"]
    E --> I["CompleteLessonButton"]
    I --> J["ProgressStore (ChangeNotifier)\nCompleted Lessons & Achievements"]
    F --> J
    H --> K["AdminStore (ChangeNotifier)\nModules & Quizzes"]
```

1. **Startup (`lib/main.dart`)**: Initializes Flutter and wraps the widget tree in `ProgressScope` and `AdminScope` (`InheritedNotifier`).
2. **State Management (`lib/state/`)**:
   - `ProgressStore` tracks completed lessons, quiz scores, and achievements in memory and notifies listeners on update.
   - `AdminStore` manages the catalog of learning modules and quizzes.
3. **Navigation & UI (`lib/screens/`)**: Users move from `WelcomeScreen` to `DashboardScreen`, then branch into learning modules, quizzes, daily tips, FAQ, privacy policy, or the admin dashboard.
4. **Completion & Feedback (`lib/widgets/`)**: `CompleteLessonButton` updates `ProgressStore` when a user finishes a lesson.

---

## Project Structure

```text
Common-Template/
├── Source-Code/
│   ├── android/          # Android platform configuration
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/      # All app screens & learning modules
│   │   ├── state/        # ProgressStore & AdminStore
│   │   └── widgets/      # Reusable UI components
│   └── pubspec.yaml
├── apk/
│   └── README.md         # Release APK build instructions
└── README.md
```

---

## Getting Started

```powershell
cd Source-Code
flutter pub get
flutter run                # Run on connected device / emulator
flutter build apk --release
```

The release APK is generated at `Source-Code/build/app/outputs/flutter-apk/app-release.apk`.

---

## Repository

- GitHub: https://github.com/ramesh26bscit-cloud/Privora
