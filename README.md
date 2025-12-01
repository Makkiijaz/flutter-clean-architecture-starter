# KickStarter

*A Flutter 3.32.0 starter ­kit focused on clean-architecture, automated code-gen, and a ready-to-use design system.*

![Flutter](https://img.shields.io/badge/Flutter-3.32.0-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

---

## Table of Contents
1. [Why this kit?](#why-this-kit)
2. [Features](#features)
3. [Quick Start](#quick-start)
4. [Project Structure](#project-structure)
5. [Important Files](#important-files)
6. [Dependencies](#dependencies)
7. [Code-Gen Cheatsheet](#code-gen-cheatsheet)
8. [Assets](#assets)
9. [CI/CD Hints](#cicd-hints)
10. [Contributing](#contributing)
11. [License](#license)

---

## Why this kit?
Setting up DI, routing, code-generation, and a design system for every new project is *boring*. **kickstarter** lets you skip the boiler-plate and jump straight to building features.

---

## Features
| Area | Included tooling / approach |
|------|-----------------------------|
| **Architecture** | Layered `app / core / pages` separation |
| **Routing** | `auto_route` with generated strongly-typed routes |
| **Dependency Injection** | `get_it` via a single [`di_container.dart`](lib/core/di_container.dart) |
| **State Management** | `flutter_bloc + equatable` |
| **Code-Generation** | `freezed`, `json_serializable`, `auto_route_generator`, `build_runner` |
| **Functional Utils** | `dartz` extensions |
| **Responsive UI** | `flutter_screenutil` + custom `CustomSizedBox` |
| **Theming & Assets** | Centralised colour, text-style, and asset helpers |
| **Linting** | `flutter_lints` (strict profile) |

---

## Quick Start
```bash
# 1  Clone & install
git clone https://github.com/Zainclouds/Flutter-Base-Structure-Helper.git
cd kickstarter
flutter --version       # should print 3.32.0
flutter pub get

# 2  Generate code (routes/freezed/json)
flutter pub run build_runner watch --delete-conflicting-outputs
#   or one-off:
# flutter pub run build_runner build --delete-conflicting-outputs

# 3  Run
flutter run
Tip → Keep the watch command running; it re-generates .g.dart / .freezed.dart / *.gr.dart every save.

Project Structure
ruby 
lib/
├─ app/
│  ├─ constants/          # App-wide constants & helpers
│  ├─ theme/              # Colours, TextStyles, Asset paths
│  └─ app.dart            # Root widget (MaterialApp)
│
├─ core/
│  ├─ extensions/
│  │  └─ dartz/           # Functional extensions (e.g. OptionX → bool)
│  ├─ initialization/
│  │  └─ app_initialization.dart  # Boots services, DB, analytics…
│  └─ di_container.dart    # Registers everything into GetIt
│
├─ pages/                  # Features & screens (with Blocs)
│
├─ routes/
│  ├─ routes.dart          # @MaterialAutoRouter spec
│  ├─ routes_imports.dart  # Exports of pages for the spec
│  └─ routes_imports.gr.dart    # ← generated
│
├─ widgets/
│  ├─ custom_button.dart
│  ├─ custom_sized_box.dart
│  ├─ custom_text_field.dart
│  └─ custom_text.dart
│
└─ main.dart               # Entry → AppInitialization → runApp()
Important Files
File	What it does
app_initialization.dart	Runs before runApp: sets up Firebase/DB, loads remote config, etc.
di_container.dart	The single source of truth for all registrations using get_it.
routes.dart	Declarative navigation map. Nested routes, guards, custom transitions.
custom_* widgets	Your design-system atoms/molecules—import these, not raw Containers.

Dependencies
yaml 
environment:
  sdk: ^3.8.0    # Dart

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_screenutil: ^5.9.0
  google_fonts: ^6.2.0
  hexcolor: ^3.0.1
  get_it: ^8.1.0
  auto_route: ^8.2.0
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  dartz: ^0.10.1
  flutter_svg: ^2.3.0
  flutter_bloc: ^9.2.3
  equatable: ^2.0.5

dev_dependencies:
  flutter_lints: ^4.0.0
  build_runner: ^2.5.1
  auto_route_generator: ^8.2.0
  json_serializable: ^6.9.2
  freezed: ^2.4.5

Code-Gen Cheatsheet
Action	Command
One-off build	flutter pub run build_runner build --delete-conflicting-outputs
Continuous watch	flutter pub run build_runner watch --delete-conflicting-outputs
Clean generated	flutter clean && flutter pub get

Assets
Add graphic assets under assets/images/ and SVGs under assets/svg/, then ensure the paths remain registered in pubspec.yaml:

yaml 
flutter:
  assets:
    - assets/images/
    - assets/svg/
flutter_svg renders the SVGs at runtime.

CI/CD Hints
Stage	Suggested command
Lint & format	dart format . & flutter analyze
Run tests (add soon)	flutter test --coverage
Generate code (release)	flutter pub run build_runner build --release --delete-conflicting-outputs
Build release APK	flutter build apk --release
Build release IPA	flutter build ipa --release

Contributing
Fork the repo & create your branch: feat/amazing-thing.

Run flutter analyze && flutter pub run build_runner build.

Commit with clear messages.

Open a PR—GitHub Actions will lint & run tests.

License
Distributed under the MIT License. See LICENSE for details.

Made with ❤️ and ☕ by MakkiIjaz contributors.