# Forked Android tools

This repository contains a small Android SDK installer, a curated set of **working command-line utilities** from Google's official Android Open Source Project (AOSP), and one small official test APK.

The goal is to keep useful tools in the repo without filling it with source trees that cannot be run on their own.

## Quick start

From the repository root, the existing SDK setup is:

```sh
bash "android tools/setup.sh"
```

The additional CLI utilities are in `aosp/`. Each folder has its own README and launcher:

```sh
bash "aosp/cpplint/run.sh" --help
bash "aosp/checkpatch/run.sh" --help
bash "aosp/system-image-diff/run.sh" --help
```

On Termux, install the interpreters first if they are missing:

```sh
pkg install python perl
```

Python 3 and Perl are the only runtime requirements for the three included CLI utilities. They do not require an Android device or a full AOSP build.

## Included additions

| Folder | What it provides | Status |
| --- | --- | --- |
| `android tools/` | Existing official Android SDK command-line tools installer | Existing setup script |
| `aosp/cpplint/` | Google/AOSP C and C++ style checker | Included; CLI tested |
| `aosp/checkpatch/` | AOSP patch/style checker with its spelling and structure data | Included; CLI tested |
| `aosp/system-image-diff/` | Compares two AOSP build outputs and reports added files by package | Included; synthetic comparison tested |
| `aosp/aardwolf/` | Official 75 KB AOSP test APK with an `adb` installer | Included; device installation not tested here |
| `aosp/emulator/` | Installer for Google's prebuilt Android Emulator and a system image | Installer only; large download, not run here |

See [aosp/README.md](aosp/README.md) for the collection index and [aosp/SOURCES.md](aosp/SOURCES.md) for source provenance.

## Why most app source folders are not included

The earlier app candidates do not meet the “working app, not unusable source” requirement:

- **DeskClock** and **DevCamera** have upstream READMEs saying their source is reference-only and not actively supported.
- **Launcher3** is large and integrated with the Android platform rather than a standalone phone app.
- **SpareParts** depends on hidden platform APIs and is not a standalone modern app build.

The other official prebuilt APKs found during the search were platform-signed Android Automotive apps, not normal phone apps, so they were not presented as phone applications. No unofficial or random APK was added.

The one app exception is `aosp/aardwolf/`: it is a real, small APK from Launcher3's official test resources, with no declared permissions and one empty launcher activity. Its README clearly labels it as a test toy and its installer verifies the hash before using `adb`.

The emulator folder is the large-tool exception: its script downloads Google's prebuilt emulator and system image instead of committing those large, OS-specific files.

## Source and license notes

The CLI files and test APK are copied from official AOSP projects; see each addition's README and [aosp/SOURCES.md](aosp/SOURCES.md) for links and upstream blob IDs. Upstream copyright and license notices are retained in the files. The emulator installer uses Google's official SDK package manager and does not redistribute the emulator binaries in Git.
