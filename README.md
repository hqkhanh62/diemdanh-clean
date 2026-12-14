# Meeting Attendance Dashboard

A privacy-conscious, offline-first Progressive Web App (PWA) for recording attendance at meetings and member gatherings. The dashboard is designed for desktop and mobile browsers.

## Android APK

GitHub Actions builds a debug Android APK by wrapping the web app with Capacitor. The build is triggered on pushes to `feature/attendance-dashboard-pro-mvp` and can also be started manually from the Actions tab.

The APK is published as the workflow artifact `diemdanh-android-debug-apk`; download it from the completed workflow run.

## Privacy requirements

- Never commit real member names, phone numbers, or national identification numbers.
- The public roster must use aliases such as `TV-001`, `TV-002`.
- `scripts/check-public-privacy.py` runs before Android packaging and fails the build when it finds a non-anonymized default roster or likely phone/ID values in checked source/document files.
- Do not put production member records or exported attendance backups into the public repository.
- The privacy scan is a safeguard, not a guarantee: review files and Git history before publishing. If sensitive data was ever committed, remove it from all Git history and rotate/revoke any exposed credentials.

The app currently stores attendance and roster data in browser/device-local storage. Do not assume that a GitHub build provides secure cloud synchronization.

## Build status

See [GitHub Actions](https://github.com/hqkhanh62/diemdanh-clean/actions) for Android APK build runs.
