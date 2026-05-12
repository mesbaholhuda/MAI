# MAI — Mesbaholhuda Association Incorporated

Mobile app for MAI, a non-profit religious organisation. Free, no ads, iOS + Android.

## Quick Start

**Prerequisites:** Flutter 3.22+, Dart 3.4+, Xcode (iOS), Android Studio (Android)

```bash
flutter pub get
flutter run
```

See [docs/SETUP.md](docs/SETUP.md) for full setup including Sentry DSN and OneSignal App ID.

## Architecture

Feature-first clean architecture. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Conventions

See [docs/CONVENTIONS.md](docs/CONVENTIONS.md) — read before contributing.

## Branch Strategy

| Branch | Purpose |
|--------|---------|
| `main` | Production only — protected, requires PR + 1 approval |
| `develop` | Integration — all features merge here first |
| `feature/*` | Feature work |
| `fix/*` | Bug fixes |
| `release/x.y.z` | Release prep |

## Maintainers

Mesbaholhuda Association Incorporated
