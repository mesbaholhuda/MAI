# Setup

## Prerequisites

| Tool | Minimum version |
|------|----------------|
| Flutter | 3.22.0 |
| Dart | 3.4.0 |
| Xcode | 15+ (iOS builds) |
| Android Studio | Hedgehog+ (Android builds) |
| Node.js | 18+ (Marionette MCP) |

Verify Flutter is ready: `flutter doctor`

## Clone & Install

```bash
git clone <repo-url>
cd MAI
flutter pub get
```

## Environment Variables

Secrets are passed at build time via `--dart-define`. Never hardcode them.

Create a local `.env.sh` (gitignored):
```bash
export SENTRY_DSN="https://xxx@oyyy.ingest.sentry.io/zzz"
export ONESIGNAL_APP_ID="xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

Then run with:
```bash
source .env.sh
flutter run --dart-define=SENTRY_DSN=$SENTRY_DSN --dart-define=ONESIGNAL_APP_ID=$ONESIGNAL_APP_ID
```

Or use the VSCode launch config (reads from shell env automatically).

## Run

```bash
# iOS simulator
flutter run -d iPhone

# Android emulator
flutter run -d emulator-5554

# Both (if both are running)
flutter run -d all
```

## Tests

```bash
flutter test
```

## Code Generation

Run after adding/modifying any `@freezed` model or `@injectable` class:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## VSCode MCP Setup

1. Install Dart SDK 3.9+ (required for `dart mcp-server`)
2. In VSCode settings, add: `"dart.mcpServer": true`
3. Install DCM: `dart pub global activate dcm`
4. Ensure Node.js is installed (for Marionette)
5. MCP servers are configured in `.vscode/mcp.json`

## Third-Party Service Setup

### Sentry
1. Create account at sentry.io
2. Create a new Flutter project
3. Copy the DSN and set as `SENTRY_DSN` env var

### OneSignal
1. Create account at onesignal.com
2. Create a new app, configure iOS (APNs) and Android (FCM) credentials
3. Copy the App ID and set as `ONESIGNAL_APP_ID` env var
