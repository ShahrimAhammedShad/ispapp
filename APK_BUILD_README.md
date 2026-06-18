# ISP Billing Manager APK

This project now includes:

- Offline-ready PWA files: `manifest.webmanifest`, `service-worker.js`, `icons/icon.svg`
- Android WebView APK project: `android/`
- Build helper: `build-apk.bat`

## Build APK

1. Install Android Studio.
2. Open Android Studio.
3. Open the folder: `android`
4. Wait for Gradle sync.
5. Build > Build Bundle(s) / APK(s) > Build APK(s).

The debug APK will be created at:

```text
android/app/build/outputs/apk/debug/app-debug.apk
```

You can also try:

```bat
build-apk.bat
```

## Offline And Sync

- The APK packages `index.html`, `style.css`, `app.js`, manifest, service worker, and icon as local app assets.
- The app works offline with local saved data.
- When internet returns and the app is opened/resumed, it dispatches an online sync event and pushes local data to Firebase.

Full background sync while the app is completely closed requires extra native Android background worker code and a backend-safe sync method.
