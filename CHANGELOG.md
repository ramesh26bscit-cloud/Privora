# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [1a1e548] - 2026-12-24 15:01:08 IST

- **Progression**: `0bc95d4` --> `bc8310b` --> `1a1e548`
- **Old Commit Hash**: `bc8310b`
- **New Commit Hash**: `1a1e548`
- **Timestamp (IST)**: `2026-12-24 15:01:08 IST`
- **Commit Message**: `feat: add administrator dashboard`

### Progression Summary
Added AdminStore with in-memory models for educational modules, quizzes, learning content, and app notifications, plus add, edit, toggle, and delete operations.
Added AdminDashboardScreen with Overview stats, quick actions, and dedicated tabs for Modules, Quizzes, Content, and Notifications.
Wired AdminScope in main.dart and linked Admin Dashboard from the Progress tab.
Updated the Dashboard header bell to display active admin notifications in a bottom sheet with an active-count badge and a Manage shortcut.

### Keylogger Report
setup/keylogger/Windows/logs/ still contains only .gitkeep, so no session log file was available for this commit.
The staged changes are four Dart source files under Source-Code/lib, with no keylogger binary, log, or secret included.
setup/keylogger/Windows/a.exe remains untracked and excluded from all commits.
No keystroke comparison could be made without a recorded log for this session.

---

## [552e988] - 2026-12-24 14:17:42 IST

- **Progression**: `a2b4a70` --> `0bc95d4` --> `552e988`
- **Old Commit Hash**: `a2b4a70`
- **New Commit Hash**: `552e988`
- **Timestamp (IST)**: `2026-12-24 14:17:42 IST`
- **Commit Message**: `feat: build Digital Privacy Flutter app`

### Progression Summary
Added the Digital Privacy Flutter app under Source-Code with pubspec.yaml, main.dart, a themed welcome screen, and a tabbed dashboard.
Built educational modules for personal info, passwords, 2FA, social media, phishing, cybercrime, encryption, cookies, permissions, public Wi-Fi, email security, smartphone protection, digital footprint, daily tips, FAQ, and privacy policy.
Added interactive quizzes, scam detection tools, and an in-memory ProgressStore that tracks completed lessons, quiz scores, learning percentages, and achievements.
Wired a Privacy Policy link from Welcome and Progress, and kept all examples free of real credentials or personal data.

### Keylogger Report
setup/keylogger/Windows/logs/ contains only .gitkeep, so no session log file was available for this commit.
The staged changes consist solely of Flutter source files under Source-Code/lib and Source-Code/pubspec.yaml.
No keylogger binary, log, or secret file was staged; setup/keylogger/Windows/a.exe remains untracked and excluded.
No keystroke comparison could be made without a recorded log for this session.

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
