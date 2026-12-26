# Mauzo360 Android

A native Android shell (splash screen, status bar theming, back-button
handling, file-upload support for receipt/photo uploads, offline screen) that
loads the same Mauzo360 POS web app used on desktop, at
https://www.flxmauzo360.co.tz. There is no separate POS UI to maintain here -
every screen (sales, inventory, reports, customers, all business modules)
comes straight from the web app, so the Android app always matches it.

## Building

CI (`.github/workflows/build.yml`) builds on every push to `main` using
`android-actions/setup-android` + `gradle/actions/setup-gradle`, no local
Android SDK or checked-in Gradle wrapper required. It produces:
- a debug APK (installable directly on any device for testing)
- a release `.aab` bundle (for Play Store - unsigned/debug-signed until the
  real upload keystore is wired up as GitHub secrets, see below)

To build locally with Android Studio: open this folder, let it sync (it'll
generate its own local Gradle wrapper), then Run.

## Publishing to Google Play

See `PLAY_STORE_SUBMISSION.md` for the full walkthrough: creating the Play
Console account, generating the upload keystore, wiring it into GitHub
Actions secrets, and submitting the listing.
