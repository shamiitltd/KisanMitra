# KisanMitra Frontend

Welcome to the KisanMitra Frontend repository! This project is built using Flutter and follows a strict **Feature-Driven Architecture** to ensure that our code is highly scalable, testable, and prevents merge conflicts as our team grows.

## 🏗️ Architecture Conventions

We do **not** group files by their type (e.g., all screens in one folder, all models in another). Instead, we group files by **Feature**.

### Folder Structure
All application code lives in the `lib/` directory, structured as follows:

```text
lib/
 ├── core/              # Code shared across the entire app
 │   ├── network/       # API Services, dummy data
 │   ├── theme/         # App colors, fonts, styles
 │   ├── widgets/       # Shared UI components (Buttons, NavBars, Cards)
 │   └── models/        # Shared Models (User, Weather)
 │
 ├── features/          # Isolated modules for each domain
 │   ├── farms/         # Everything related to Farms
 │   │   ├── screens/   # UI Pages (e.g., farm_detail_screen.dart)
 │   │   ├── widgets/   # Local UI components only used in Farms
 │   │   ├── providers/ # Riverpod state management for Farms
 │   │   └── models/    # Data models strictly for Farms
 │   │
 │   ├── marketplace/   # Everything related to Buy/Sell
 │   ├── community/     # Social feed, posts, comments
 │   ├── scans/         # AI Disease Scanning
 │   └── ... (other features)
```

### 📏 Rules for Developers

To keep our codebase clean and conflict-free, every developer must follow these rules:

1. **Feature Isolation**: 
   - If you are building a new feature (e.g., "Weather"), create a new folder `lib/features/weather/`.
   - Put all the screens, logic, state, and UI components for Weather inside that folder.
   - **Do not** put feature-specific code in the `core/` folder. Only put code in `core/` if it is used by at least two different features.

2. **State Management (Riverpod)**:
   - We use `flutter_riverpod` for state management.
   - Every feature should have its own `providers/` folder containing its StateNotifiers or Providers.

3. **Routing (GoRouter)**:
   - We use `go_router` for all navigation.
   - Routing logic is centrally managed in `lib/core/router/app_router.dart`. 
   - Never use `Navigator.push()`. Always use `context.push('/path')` or `context.go('/path')`.

4. **Linting (Zero Warnings)**:
   - We strictly follow Flutter Linting rules.
   - **Never** use `print()` statements in production code. Use `debugPrint()` instead.
   - **Always** check `if (context.mounted)` before using the `BuildContext` after an asynchronous operation (`await`).
   - Run `flutter analyze` before committing. Your code must show **0 issues**.

## 🚀 Continuous Integration (CI)

We have a GitHub Actions workflow setup in `.github/workflows/flutter_ci.yml`.

Whenever you submit a Pull Request to the `main` branch, the CI bot will automatically run `flutter analyze`. If you have any linting warnings, your PR will fail and you will be blocked from merging until you fix them!

## Getting Started

1. Clone the repository.
2. Run `flutter pub get` to install dependencies.
3. Run `flutter analyze` to ensure you are starting clean.
4. Run `flutter run` to launch the app!
