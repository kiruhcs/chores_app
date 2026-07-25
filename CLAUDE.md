# CLAUDE.md — chores_app

Flutter app (Dart). Riverpod state management, SharedPreferences persistence. Target: Android (Play Store) & iOS.

## Project Context

- **What this app does:** Chore & savings app for children. Parents define tasks (with points), children complete tasks to earn points, points can be allocated to savings goals (amusement park, pool, toys). Negative behavior rules deduct points. Target audience: parents and their children (German-speaking).
- **Min SDK / Target SDK:** Flutter 3.x, Dart SDK >=2.19.0 <4.0.0. Android minSdk 21, targetSdk 34. iOS 12+.
- **Architecture:** Single-module Flutter app. Riverpod (StateNotifier) for state. Immutable models with copyWith. Repository-like persistence in TaskNotifier using SharedPreferences (JSON serialization). No backend.
- **Key libraries:** flutter_riverpod ^2.3.6, shared_preferences ^2.0.15, flutter_lints ^2.0.0.
- **Current priorities:** Make Play Store ready (icons, signing, build config, tests, privacy policy, crash reporting).
- **Known problem areas:**
  - dashboard_screen.dart is 600+ lines with many private widget classes — should be split
  - No automated tests beyond boilerplate widget test
  - No app icons / splash screens configured
  - No Android signing config / iOS build config for release
  - No localization (German hardcoded)
  - No error boundary / crash reporting
  - Version hardcoded in pubspec.yaml

## Commands

```bash
# Fast compile check (analyze + compile)
flutter analyze && flutter build apk --debug --no-pub 2>&1 | tail -20

# Unit tests
flutter test

# Lint
flutter analyze

# Full debug build (verifies Android toolchain)
flutter build apk --debug

# Full release build (requires signing config)
flutter build appbundle --release
```

## Do Not

- Do not modify pubspec.yaml version or dependencies without asking.
- Do not touch Android/iOS signing configs (android/key.properties, ios/Runner.xcodeproj) unless explicitly asked.
- Do not reformat/rename files unrelated to the task.
- Do not add new dependencies without confirmation.
- Do not extract widgets from dashboard_screen.dart unless the task is specifically about that.
- Do not modify the German UI strings unless asked (localization not yet set up).

## Project-Specific Notes

- **State persistence:** All data in SharedPreferences as JSON strings. Keys: tasks_list, categories_list, goals_list, rules_list, activities_list.
- **Daily reset logic:** `_normalizeTaskForToday()` in TaskNotifier resets `completedToday` when date changes (based on YYYY-MM-DD key).
- **Points system:** `availablePoints` = sum of all activity entries (rewards + penalties + allocations). `totalSavedPoints` = sum of goal.savedPoints.
- **Goal progress:** `progressForGoal()` returns 0.0-1.0 ratio. `nextGoal` picks goal with smallest remaining points.
- **Default data:** AppState.initial() seeds 3 tasks, 3 categories, 3 goals, 3 behavior rules — used on first launch.
- **Animation:** _AnimatedGoalGlassCard uses AnimationController with 6s repeat for shimmer effect — dispose() implemented.
- **Dialogs:** 5 dialog files in lib/dialogs/ for CRUD on tasks, categories, goals, behavior rules.