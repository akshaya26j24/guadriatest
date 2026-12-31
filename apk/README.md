# GUARDIA Android Build (`apk/`)

- **App Name:** GUARDIA
- **Application ID:** `com.guardia.onlinesafety`
- **Package Name:** `guardia`
- **Version:** `1.0.0+1`
- **Repository:** `https://github.com/akshaya26j24/guadriatest.git` (`guardia-main`)

## Build Status

The Flutter CLI timed out in the sandboxed environment, so `app-release.apk` was **not** generated here. No APK binary has been fabricated or committed.

## Generate the APK Locally

Run from `Source-Code/`:

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

The release APK will be created at:

```text
Source-Code/build/app/outputs/flutter-apk/app-release.apk
```

Copy it into this `apk/` folder if you want to archive it locally (keep large binaries out of Git unless using Git LFS).
