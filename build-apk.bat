@echo off
setlocal
cd /d "%~dp0android"

where java >nul 2>nul
if errorlevel 1 (
  echo Java JDK is required. Install Android Studio first, then run this file again.
  exit /b 1
)

if exist gradlew.bat (
  call gradlew.bat assembleDebug
) else (
  gradle assembleDebug
)

if errorlevel 1 (
  echo APK build failed.
  exit /b 1
)

echo Done. APK: android\app\build\outputs\apk\debug\app-debug.apk
