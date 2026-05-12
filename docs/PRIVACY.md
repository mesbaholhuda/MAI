# Privacy

## Decision Record

**Sentry + OneSignal** were chosen over Firebase at launch to keep the privacy story clean. Firebase Crashlytics and FCM require disclosing data collection tied to Google's infrastructure. Sentry and OneSignal have a smaller, more transparent data footprint.

Firebase Firestore will be added later for the database. Privacy disclosures must be updated at that point.

## What Each SDK Collects

### Sentry (crash reporting)
- Crash data, stack traces, device OS/version, app version
- No PII collected by default
- Data processed by Sentry, Inc. (US) — covered by SCCs for GDPR

### OneSignal (push notifications)
- Push token, device type, app version
- No message content stored server-side beyond delivery
- Data processed by OneSignal, Inc. (US)

## Required Privacy Disclosures

### App Store (Apple)
In App Store Connect → App Privacy:
- **Crash Data** → Crash Data → Used for App Functionality → Not linked to user
- **Device ID** → Device ID → Used for App Functionality → Not linked to user (OneSignal push token)

### Google Play (Android)
In Play Console → Data Safety:
- **App info and performance** → Crash logs → Collected, not shared, not linked to user
- **Device or other IDs** → Device or other IDs → Collected, not shared, not linked to user

## Updating This Document

When Firebase is added:
1. Add Firebase's data collection to both store disclosures above
2. Update this document with what Firestore collects
3. Review whether "no data collection" claim needs to be revised in marketing copy
