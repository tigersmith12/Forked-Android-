# Official AOSP additions

This folder contains small, runnable utilities and one small test APK copied from Google's official Android Open Source Project (AOSP). It does not contain Android app source dumps.

| Addition | Folder | Requirements |
| --- | --- | --- |
| C/C++ style checker | `cpplint/` | Python 3 |
| Patch/style checker | `checkpatch/` | Perl 5.10+ |
| System-image file differ | `system-image-diff/` | Python 3 and two AOSP build-output directories |
| Aardwolf test APK | `aardwolf/` | Android 10+ and `adb` for installation |
| Android Emulator installer | `emulator/` | Desktop Linux/macOS, Java 17+, several GB of downloads |

Run a tool from the repository root, for example:

```sh
bash "aosp/cpplint/run.sh" --help
bash "aosp/checkpatch/run.sh" --help
bash "aosp/system-image-diff/run.sh" --help
```

On Termux, install missing interpreters with `pkg install python perl`.

To install the small Aardwolf test app on a connected device, see `aardwolf/README.md` or run:

```sh
bash "aosp/aardwolf/install.sh"
```

## Other apps deliberately not included

DeskClock and DevCamera are marked reference-only upstream. Launcher3 itself is platform-sized and system-integrated, and SpareParts relies on hidden platform APIs. None was added as a supposedly working app. The other official prebuilt APKs found were Android Automotive/platform-signed packages, not normal phone apps, so they were not included as phone applications either.

The `aardwolf/` folder is the exception: it contains a real 75 KB APK from Launcher3's test resources, clearly marked as a minimal test toy rather than a production app.

The emulator installer is provided instead of committing a large emulator and system image. It asks for confirmation before downloading and refuses to run on Termux.

See [SOURCES.md](SOURCES.md) for official source links and provenance.
