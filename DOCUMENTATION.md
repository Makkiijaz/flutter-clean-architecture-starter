# Project Documentation

## Sitemap

The following Dart files are part of the `lib` folder:

- `core/initialization/app_initalization.dart`
- `core/extensions/dartz_extension.dart`
- `core/service/di_container.dart`
- `app/constants/app_constants.dart`
- `app/constants/app_enums.dart`
- `app/constants/fa_keys.dart`
- `app/constants/links.dart`
- `app/constants/media_query_constants.dart`
- `app/theme/text_styles.dart`
- `app/theme/app_colors.dart`
- `app/theme/app_assets.dart`
- `app/app.dart`
- `main.dart`
- `pages/dashboard/data/datasource/dashboard_datasource.dart`
- `pages/dashboard/data/repository/dashboard_reposoitory_imp.dart`
- `pages/dashboard/data/model/dashboard_model.g.dart`
- `pages/dashboard/data/model/dashboard_model.freezed.dart`
- `pages/dashboard/data/model/dashboard_model.dart`
- `pages/dashboard/domain/repository/dashboard_repository.dart`
- `pages/dashboard/domain/usecase/dashboard_usecase.dart`
- `pages/dashboard/presentation/page/dashboard_page.dart`
- `pages/dashboard/presentation/bloc/cubit/dashboard_cubit.dart`
- `pages/dashboard/presentation/bloc/state/dashboard_state.dart`
- `routes/routes.dart`
- `routes/routes_imports.gr.dart`
- `routes/routes_imports.dart`
- `widgets/custom_elevated_button.dart`
- `widgets/custom_sized_box.dart`
- `widgets/custom_text.dart`
- `widgets/custom_text_field.dart`

## Architecture Overview

The project follows **Clean Architecture** principles, separating concerns into distinct layers:

- **Presentation Layer** (`pages/.../presentation`): UI widgets and state management using **Cubit** from the `flutter_bloc` package. Cubits encapsulate UI logic and expose state streams to the UI.
- **Domain Layer** (`pages/.../domain`): Contains business logic, **use‑cases**, and abstract repository interfaces. This layer is framework‑agnostic.
- **Data Layer** (`pages/.../data`): Implements repository interfaces, provides data sources (e.g., remote APIs, local storage) and model classes. Uses **Freezed** for immutable data classes and **JsonSerializable** for JSON parsing.

### Dependency Injection (Service Locator)

The project uses **GetIt** as a service locator (`core/service/di_container.dart`). All dependencies (Cubits, UseCases, Repositories, DataSources) are registered in the `setupLocator` function, allowing easy injection throughout the app without tightly coupling components.

### Routing

Routing is handled by **auto_route** (`routes/routes.dart`). Routes are defined declaratively, and the generated `routes_imports.gr.dart` provides type‑safe navigation. This simplifies navigation and enables deep linking.

## Pubspec Overview

Key dependencies include:

- `flutter_bloc` – state management with Cubit/BLoC.
- `get_it` – service locator for DI.
- `auto_route` – declarative routing.
- `freezed` & `json_serializable` – immutable data models and JSON handling.
- `dartz` – functional programming utilities.

---

*This documentation was generated automatically to help developers understand the project structure, architectural decisions, and key dependencies.*
