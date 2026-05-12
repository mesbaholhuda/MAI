# Privacy

## Decision Record

**Firebase** (Crashlytics + FCM + Firestore) is used for crash reporting, push notifications, and database. Firebase is a Google service and requires disclosing data collection on both the App Store and Google Play. The app **cannot claim "no data collection"**.

## What Firebase Collects

### Firebase Crashlytics (crash reporting)
- Crash data, stack traces, device OS/version, app version, app instance ID
- No PII collected by default, but stack traces may inadvertently capture it if sensitive data is logged

### Firebase Cloud Messaging (push notifications)
- FCM registration token, device type, app version
- Notification delivery metadata

### Firebase Firestore (database — when added)
- Any data your app writes to the database
- Update this section when Firestore is integrated

## Required Privacy Disclosures

### App Store (Apple)
In App Store Connect → App Privacy:
- **Crash Data** → Used for App Functionality → Not linked to user
- **Device ID** → Used for App Functionality → Not linked to user (FCM token)
- Update when Firestore is added based on what data is stored

### Google Play (Android)
In Play Console → Data Safety:
- **App info and performance** → Crash logs → Collected, not shared, not linked to user
- **Device or other IDs** → Collected, not shared, not linked to user
- Update when Firestore is added based on what data is stored

## Firebase Setup

Each developer needs the Firebase config files (gitignored — never commit these):
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

Generate via FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<your-firebase-project-id>
```
This generates `lib/firebase_options.dart` automatically.
