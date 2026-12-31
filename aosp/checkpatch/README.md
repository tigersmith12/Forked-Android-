# checkpatch

A working AOSP patch and source style checker copied from Google's official `platform/tools/repohooks` project.

## Files

- `checkpatch.pl` — the official Perl CLI, about 225 KB.
- `spelling.txt` and `const_structs.checkpatch` — companion data used by the checker.
- `run.sh` — launcher that finds Perl and passes all arguments through.

## Requirements

Perl 5.10 or newer. On Termux:

```sh
pkg install perl
```

## Run

From the repository root:

```sh
bash "aosp/checkpatch/run.sh" --help
bash "aosp/checkpatch/run.sh" --no-tree --no-signoff path/to/change.patch
bash "aosp/checkpatch/run.sh" -f path/to/file.c
```

The companion files are included so spelling and structure checks do not depend on a full kernel/AOSP checkout. Optional external codespell data is not required for basic use.

## Source and license

- Official project: <https://android.googlesource.com/platform/tools/repohooks/>
- Official file: <https://android.googlesource.com/platform/tools/repohooks/+/refs/heads/main/tools/checkpatch.pl>
- Verified upstream blob: `b01c36a15d9dd057a04bef280f68650bf4ea6183`
- The file identifies itself as GPL-2.0; its SPDX and copyright notices are retained.

Tested in this workspace with `--help` and `--list-types`.
