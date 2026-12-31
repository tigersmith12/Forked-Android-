# AOSP system-image differ

This folder contains Google's official AOSP `vndk/tools/system_image_diff.py`, updated with a one-line Python 3 compatibility fix. It compares two Android build-output directories and reports files present in the first directory but absent from the second, grouped by Android package.

This is a developer tool, not an app. It needs two directories that came from AOSP builds, including each output directory's `module-info.json`. It does not download or modify an Android system image.

## Local test

From the repository root:

```sh
bash "aosp/system-image-diff/run.sh" --help
```

## Use with AOSP build outputs

The two arguments are the first and second output directories. Their paths must contain a directory named `out`; this is what the original script expects when matching installation records.

```sh
bash "aosp/system-image-diff/run.sh" "/path/to/first/out" "/path/to/second/out"
```

The CSV output contains, for a file found only in the first image:

1. file path relative to `/system`
2. Android module/package name, or `--unknown--`
3. module source path from `module-info.json`
4. file size in bytes
5. vendor owner, when recognized by the original script

It reports file **existence**, not changed file contents. A changed file with the same path is not a difference.

## Example using temporary files

These commands create two tiny synthetic build outputs in `/tmp`, then compare them. They do not touch Android or require `adb`:

```sh
rm -rf /tmp/aosp-diff-example
mkdir -p /tmp/aosp-diff-example/out/one/system/app \
         /tmp/aosp-diff-example/out/one/system/lib \
         /tmp/aosp-diff-example/out/two/system/app
printf foo > /tmp/aosp-diff-example/out/one/system/app/Foo.apk
printf library > /tmp/aosp-diff-example/out/one/system/lib/libfoo.so
printf foo > /tmp/aosp-diff-example/out/two/system/app/Foo.apk
cat > /tmp/aosp-diff-example/out/one/module-info.json <<'EOF'
{
  "Foo": {"installed": ["out/one/system/app/Foo.apk"], "path": ["packages/apps/Foo"]},
  "Lib": {"installed": ["out/one/system/lib/libfoo.so"], "path": ["vendor/google/lib"]}
}
EOF
printf '{}\n' > /tmp/aosp-diff-example/out/two/module-info.json
bash "aosp/system-image-diff/run.sh" \
  /tmp/aosp-diff-example/out/one /tmp/aosp-diff-example/out/two
```

The example prints the added `lib/libfoo.so` and its package/vendor information. `Foo.apk` is in both inputs, so it is not reported.

## Python 3 patch

The upstream script starts with a Python 3 shebang but still calls `packages.iteritems()`. In Python 3 this fails only after a difference is found. The included copy changes only that line to `packages.items()`. This patch is local and should be kept separate from future upstream replacements.

## Source and license

- Official project: <https://android.googlesource.com/platform/development/tree/refs/heads/main/vndk/tools>
- Upstream file: `vndk/tools/system_image_diff.py` at mirror revision `88f7870b2c652922dc2afb01c076737e8bc50130`
- Upstream blob: `e374bccbd69e5cf33004006bb8230290df0b98ca`
- Included patched file SHA-256: `1d940acc4e6f016e30e848e0c572bf61fa15d3521b38776430010d49bd2a5a60`

The source file is from AOSP. Its header contains copyright/license text only as upstream provides; no additional license grant is inferred here. AOSP project licensing and notices should be reviewed before redistribution.
