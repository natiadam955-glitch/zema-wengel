# Android APK build and installation

Zema Wengel is a Flutter app. The repository includes Android platform files, and the GitHub Actions workflow verifies or recreates them before every APK build.

## Download a build

1. Open the repository's **Actions** page.
2. Select **Build Android APK**.
3. Open a successful workflow run.
4. Download **zema-wengel-debug-apk** from **Artifacts**.
5. Extract the downloaded ZIP. It contains `app-debug.apk`.

You can also start a build manually with **Actions** > **Build Android APK** > **Run workflow**.

## Install on an Android phone

1. Copy `app-debug.apk` to the phone or download it in the phone's browser.
2. Open the APK with a file manager.
3. Allow installation from that file manager or browser when Android asks.
4. Review the app permissions and select **Install**.
5. Open Zema Wengel from the launcher or **Open** button.

Do not download or install APKs from sources you do not trust. This debug build is intended for development and testing, not Play Store distribution.

## Install with ADB

On a phone, enable **Developer options** and **USB debugging**. On the computer:

```bash
adb devices
adb install app-debug.apk
```

To replace an existing development build:

```bash
adb install -r app-debug.apk
```

If `adb` reports multiple devices, find the device ID and use:

```bash
adb -s DEVICE_ID install -r app-debug.apk
```

## Build locally

Install the stable Flutter SDK and Android SDK, then run:

```bash
flutter create --platforms=android --project-name zema_wengel .
flutter pub get
flutter analyze
flutter build apk --debug
```

The installable APK is written to:

```text
build/app/outputs/flutter-apk/app-debug.apk
```
