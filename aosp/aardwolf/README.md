# Aardwolf test app

A small, real APK copied from Google's official AOSP Launcher3 test resources. It is a **test toy**, not Launcher3 itself and not a production app.

## What is included

- `aardwolf_dummy_app.apk` — 75,762 bytes (about 74 KB).
- `install.sh` — verifies the APK hash and installs it with `adb` after confirmation.

The APK was inspected with Androguard:

- Package: `com.example.android.aardwolf`
- Label: `Aardwolf`
- Minimum Android version: API 29 (Android 10)
- Target SDK: 28
- Permissions: none declared
- Activities: one empty launcher activity, `com.example.android.aardwolf.Activity1`

It is signed with an Android test certificate. The APK zip structure and manifest were checked here, but installation on a physical device or emulator was **not** tested in this sandbox. The install script checks for Android 10+ from the inspected APK metadata; the actual device installation still needs to be verified on your device.

## Install

Connect one Android device or start an emulator, then run from the repository root:

```sh
bash "aosp/aardwolf/install.sh"
```

The script asks for confirmation and checks the SHA-256 before running `adb install`. To skip the prompt in an automated environment, use `bash "aosp/aardwolf/install.sh" --yes`.

If `adb` is not on `PATH`, set `ANDROID_HOME` to the SDK directory or set `ADB` to the executable path. If several devices are connected, set `ADB_SERIAL` to the desired device serial.

To uninstall later:

```sh
adb uninstall com.example.android.aardwolf
```

## Source and integrity

- Official project: <https://android.googlesource.com/platform/packages/apps/Launcher3/>
- Official APK: <https://android.googlesource.com/platform/packages/apps/Launcher3/+/refs/heads/main/tests/res/raw/aardwolf_dummy_app.apk>
- Verified upstream blob: `c10732d81b6cce78440a53174a96605858cfe75c`
- Included APK SHA-256: `e3abcea70e1005da8591377963feaf49d4de2e2ce7948cd61a3f65f8809d07c7`

The APK remains subject to the upstream AOSP license notices.
