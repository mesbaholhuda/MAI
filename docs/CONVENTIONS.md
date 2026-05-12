# Conventions

## Naming

| Thing | Convention | Example |
|-------|-----------|---------|
| Files | `snake_case` | `home_page.dart` |
| Classes | `PascalCase` | `HomePage` |
| Variables / functions | `camelCase` | `fetchContent()` |
| Constants | `camelCase` | `AppConstants.appName` |

### Class suffix rules

| Suffix | Used for |
|--------|---------|
| `Page` | Full-screen routable widget |
| `Widget` | Reusable sub-widget |
| `Cubit` / `Bloc` | State management class |
| `Repository` | Interface or implementation |
| `DataSource` | Remote or local data source |
| `Model` | Data-layer DTO (has `fromJson`/`toJson`) |
| `Entity` | Domain-layer plain object |
| `UseCase` | Single-responsibility domain action |

## Rules

- **One class per file.** Always.
- **No `print()`.** Use `debugPrint()` in dev or `CrashReportingService.addBreadcrumb()` in prod.
- **No hardcoded UI strings.** Put them in `lib/core/constants/app_constants.dart` (l10n will replace this later).
- **Generated files are committed.** `*.g.dart` and `*.freezed.dart` go into git — no CI runs `build_runner` yet.
- **After changing a model**, run: `dart run build_runner build --delete-conflicting-outputs`
- **PRs must pass** `flutter analyze` with zero errors before merge.
- **Domain layer = pure Dart.** No Flutter imports in `domain/`.

## Code Style

- Prefer `const` constructors everywhere possible.
- Use `sealed class` for exhaustive pattern matching (errors, states).
- Return `Either<Failure, T>` from use cases — never throw across layer boundaries.
- Prefer `final` fields in widgets and entities.
