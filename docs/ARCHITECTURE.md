# Architecture

## Structure

Feature-first clean architecture. Each feature is self-contained:

```
lib/
├── app.dart                  # MaterialApp root
├── main.dart                 # Entry point, Sentry init
├── config/
│   ├── app_config.dart       # Build-time env vars (DSN, App IDs)
│   ├── injection.dart        # get_it DI registrations
│   ├── routes/               # GoRouter setup + route constants
│   └── theme/                # Colors, text styles, ThemeData
├── core/                     # Shared, feature-agnostic code only
│   ├── constants/
│   ├── errors/               # Exceptions + Failures (sealed classes)
│   ├── extensions/           # BuildContext, String extensions
│   ├── services/             # Thin wrappers: Sentry, OneSignal
│   ├── usecases/             # Abstract UseCase<Type, Params>
│   └── widgets/              # AppScaffold, AppButton, AppLoadingIndicator
└── features/
    └── {feature}/
        ├── data/             # DTOs, remote/local datasources, repo impls
        ├── domain/           # Entities, repo interfaces, use cases (pure Dart)
        └── presentation/     # Cubit/BLoC, pages, widgets
```

## Dependency Rule

```
presentation → domain ← data
```

The domain layer has **no Flutter imports** — pure Dart only. This makes it independently testable.

## Key Decisions

| Concern | Choice | Reason |
|---------|--------|--------|
| State management | flutter_bloc (Cubit / BLoC) | Cubit for simple state, BLoC for complex event-driven flows |
| Navigation | GoRouter | Declarative, deep-link ready |
| DI | get_it + injectable | Code-gen reduces boilerplate |
| Error handling | `Either<Failure, T>` (dartz) | Explicit error paths, no uncaught exceptions |
| Crash reporting | Sentry | Privacy-friendly, no Google data footprint |
| Push notifications | OneSignal | Minimal privacy disclosure required |
| Database | Deferred (Firestore planned) | Not needed at launch |

## Adding a Feature

1. Create `lib/features/{name}/data|domain|presentation/` directories
2. Define entity in `domain/entities/`
3. Define repository interface in `domain/repositories/`
4. Implement use cases in `domain/usecases/` extending `UseCase<T, Params>`
5. Implement data layer: model (extends entity), datasource, repository impl
6. Add Cubit/BLoC in `presentation/cubit/` or `presentation/bloc/`
7. Build page in `presentation/pages/`, add route to `config/routes/app_router.dart`
