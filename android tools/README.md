# Android Tools

This folder is for Google's **official Android SDK command-line tools** — the ready-to-run
programs you use to build and test Android apps (`sdkmanager`, `avdmanager`, `lint`, and
`adb`/`fastboot` from the Platform Tools package).

These are downloaded from Google (`dl.google.com`), not git-cloned, so they aren't checked into
this repository. Install them once and reuse them in all of your Android projects.

## Quick install (Linux / macOS)

From this folder, run:

```sh
./setup.sh
```

The script downloads the current official command-line tools ZIP from Google, extracts it to
`cmdline-tools/latest/`, installs `platform-tools` (which contains `adb` and `fastboot`) via
`sdkmanager`, and prints the lines to add to your shell profile.

Requires `curl`, `unzip`, and Java 17+ (`java -version` to check).

## Manual install (any OS, including Windows)

1. Go to <https://developer.android.com/studio> and scroll to **Command line tools only**.
2. Download the ZIP for your OS (e.g. `commandlinetools-linux_latest.zip`).
3. Extract it into this folder so the layout is:

   ```
   android tools/
   └── cmdline-tools/
       └── latest/
           ├── bin/       <- sdkmanager, avdmanager, lint, apkanalyzer
           ├── lib/
           └── source.properties
   ```

   The `latest/` subfolder is required by `sdkmanager` — don't skip it.
4. Install `platform-tools` (gives you `adb` and `fastboot`):

   ```sh
   "android tools/cmdline-tools/latest/bin/sdkmanager" "platform-tools"
   "android tools/cmdline-tools/latest/bin/sdkmanager" --licenses
   ```

5. Set your environment (Linux/macOS, in `~/.bashrc` or `~/.zshrc`):

   ```sh
   export ANDROID_HOME="/absolute/path/to/Forked-Android-/android tools"
   export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
   ```

   On Windows, add both `...\android tools\cmdline-tools\latest\bin` and
   `...\android tools\platform-tools` to your `Path`, and set `ANDROID_HOME`.

6. Verify: `adb version` and `sdkmanager --list` should both work.

## Using the tools in other projects

Once `ANDROID_HOME` and `PATH` are set, every Android project on your machine can use the same
installation — no need to copy these tools into each repo. Android Studio and Gradle will find
them automatically.

## Notes

- The installed binaries are large and OS-specific, so add `android tools/cmdline-tools/` and
  `android tools/platform-tools/` to `.gitignore` rather than committing them.
- Source code for these tools (for building Android itself) lives in AOSP's
  `platform/tools` at <https://android.googlesource.com/platform/tools/> — that's only needed
  if you're working on Android/ROM development, not normal app development.

## Additional AOSP utilities

Small, runnable CLI utilities and the optional emulator installer are in
[../aosp/README.md](../aosp/README.md). Each addition has its own folder and README.
