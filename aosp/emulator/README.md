# Android Emulator installer

This folder contains an installer for Google's **prebuilt** Android Emulator and an Android system image. It does not contain the emulator source tree or the multi-gigabyte binaries.

## Important limitations

- Use this on a desktop Linux or macOS machine, not Termux on a phone.
- The default system image is `system-images;android-35;google_apis;x86_64`.
- The download can be several GB and requires enough free disk space.
- Java 17 or newer and the existing `android tools` command-line-tools setup are required.
- This installer was syntax-checked here but **not run**, because this sandbox cannot reach Google's download servers and has no Java runtime.

## Install

From the repository root, first run the existing SDK setup if necessary:

```sh
bash "android tools/setup.sh"
```

Then run:

```sh
bash "aosp/emulator/setup.sh"
```

The script asks for confirmation before downloading. To skip the prompt in an automated environment, use:

```sh
bash "aosp/emulator/setup.sh" --yes
```

It installs `emulator`, `platform-tools`, and the selected system image through `sdkmanager`, then creates an AVD named `android-tools` unless one already exists.

Start it with:

```sh
"android tools/emulator/emulator" -avd android-tools
```

## Customize

Set environment variables before running the script:

```sh
ANDROID_API=35 AVD_NAME=my-phone bash "aosp/emulator/setup.sh"
```

Or choose an exact package:

```sh
SYSTEM_IMAGE='system-images;android-35;google_apis;x86_64' \
  bash "aosp/emulator/setup.sh"
```

List available packages with:

```sh
"android tools/cmdline-tools/latest/bin/sdkmanager" --list | grep 'system-images;'
```

On Apple Silicon, choose an ARM64 system image supported by your emulator/API level instead of the default x86_64 image.

## Source

- Emulator source project: <https://android.googlesource.com/platform/tools/emulator/>
- Official SDK packages are downloaded by Google's `sdkmanager`; no third-party emulator binary is redistributed here.
