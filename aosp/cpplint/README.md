# cpplint

A working command-line C/C++ style checker copied from Google's official AOSP `platform/tools/repohooks` project.

## Files

- `cpplint.py` — the official Python 3 CLI, about 260 KB.
- `run.sh` — launcher that finds Python 3 and passes all arguments through.

No third-party Python packages are needed.

## Run

From the repository root:

```sh
bash "aosp/cpplint/run.sh" --help
bash "aosp/cpplint/run.sh" path/to/file.cc
bash "aosp/cpplint/run.sh" --recursive path/to/src/
```

On Termux, install Python first if needed:

```sh
pkg install python
```

A non-zero exit status can mean that lint findings were reported; it is not necessarily a launcher failure.

## Source and license

- Official project: <https://android.googlesource.com/platform/tools/repohooks/>
- Official file: <https://android.googlesource.com/platform/tools/repohooks/+/refs/heads/main/tools/cpplint.py>
- Verified upstream blob: `4605300671daa793246869f440dfc0de477ca532`
- The Google copyright and BSD license notice is retained at the top of `cpplint.py`.

Tested in this workspace with `--version` and a sample C++ file.
