# Source provenance

The files in this folder come from Google's official Android Open Source Project (AOSP), not from a random APK or app repository.

This workspace can reach GitHub but cannot reach `android.googlesource.com` directly for every file. The files were retrieved through public `aosp-mirror`/`aosp-mirror-neo` GitHub mirrors. Upstream blob IDs and metadata were checked against official Google Git pages where reachable; those official pages remain the primary source.

The mirror revisions used for retrieval were:

- `platform/tools/repohooks`: `ee593394dd36395f0f9433b738abf1859e92193d`
- `platform/development`: `88f7870b2c652922dc2afb01c076737e8bc50130`
- `platform/packages/apps/Launcher3`: `2663cf0a414bd603d6a833cb691cea76eb1897b7`

## Included files

| Addition | Official AOSP project | Upstream blob | SHA-256 of included file |
| --- | --- | --- | --- |
| cpplint | <https://android.googlesource.com/platform/tools/repohooks/> | `4605300671daa793246869f440dfc0de477ca532` | `9dd794bbebf4e865ca14dd0875485938925545af5109e5810542a38caddabb97` |
| checkpatch | <https://android.googlesource.com/platform/tools/repohooks/> | `b01c36a15d9dd057a04bef280f68650bf4ea6183` | `d381fa86189b5ddc9e04e7e7298accb0c41d44b02be3d9846787cef98f8029ba` |
| System-image differ | <https://android.googlesource.com/platform/development/> | `e374bccbd69e5cf33004006bb8230290df0b98ca` | `1d940acc4e6f016e30e848e0c572bf61fa15d3521b38776430010d49bd2a5a60` (patched) |
| Aardwolf test APK | <https://android.googlesource.com/platform/packages/apps/Launcher3/> | `c10732d81b6cce78440a53174a96605858cfe75c` | `e3abcea70e1005da8591377963feaf49d4de2e2ce7948cd61a3f65f8809d07c7` |

The checkpatch companion files are `tools/spelling.txt` and `tools/const_structs.checkpatch` from the same project. Their official page blob IDs are `0c8b79cfb1bb2dc61f9e29f33f9cd5ad727f6fba` and `1eeb7b42c5b9fa1a2e903b5a270419c72447d8db`.

The system-image differ's upstream script is `vndk/tools/system_image_diff.py` at the revision above. Its included copy changes `packages.iteritems()` to `packages.items()` for Python 3; the upstream file otherwise remains unchanged. This compatibility patch was verified with synthetic AOSP-style output directories.

## Licenses and notices

- `cpplint.py` retains Google's copyright and BSD license notice.
- `checkpatch.pl` retains its GPL-2.0 SPDX and copyright notices. Its companion data comes from the same AOSP project; `spelling.txt` also carries a GPLv2 notice.
- The system-image differ comes from AOSP but its source header has no explicit copyright or license notice; review the AOSP project license before redistribution.
- The Aardwolf APK retains its upstream AOSP test-app provenance and test signature. It is documented as a minimal test toy, not a production app; device installation was not tested in this workspace.

The emulator installer does not copy emulator binaries into Git. It uses Google's official `sdkmanager` packages at runtime.
