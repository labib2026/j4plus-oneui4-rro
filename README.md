# j4plus-oneui4-rro

Lightweight, API-29-safe **One UI 4 static Runtime Resource Overlays (RRO)** for the **Samsung Galaxy J4+ (`j4primelte`)** running **One UI 2 / Android 10 (API 29)** — flashable via **TWRP / `adb sideload`**, no Magisk required.

## Active Overlays (`v1.0`)

| Overlay | Target Package | Scope | Status |
| --- | --- | --- | --- |
| `com.labib.rro.oneui4framework` | `android` | 200–220 ms One UI 4 window transitions (`0.22, 0.90, 0.30, 1.0`), 26dp dialog/chooser/popup radii | `STATE_ENABLED_STATIC` |
| `com.labib.rro.oneui4launcher` | `com.sec.android.app.launcher` | 177 verified API-29-safe One UI 4 dimens, colors, popup anims & cubic interpolator | `STATE_ENABLED_STATIC` |

> **Note on `com.android.systemui`:** Samsung One UI 2's `OverlayManagerService` ignores all RROs targeting `com.android.systemui` (including the ROM's own built-in vendor overlays), so the SystemUI RRO is excluded from release assets. Its resource diff report is included under `reports/sysui_diff_report.md`.

## Release `v1.0` Files & SHA-256

| File | Size | SHA-256 |
| --- | --- | --- |
| `OneUI4_Framework_RRO_TWRP_Install_v1.0.zip` | 15,150 B | `1b2e558b71b10c66e3128c6d3f65cb9d59b2403ad136180ac2fed4e870db9018` |
| `OneUI4_Framework_RRO_TWRP_Uninstall_v1.0.zip` | 1,528 B | `5f44697966dc5a4797a6fa2f6c574a2731536da851dc7f8fed4e8b7dbcf5f0a` |
| `OneUI4_Launcher_RRO_TWRP_Install_v1.0.zip` | 27,744 B | `d9de3e2fb99033d8142a7ed7749e28b791964e0034370297b17fc6a650fb83b8` |
| `OneUI4_Launcher_RRO_TWRP_Uninstall_v1.0.zip` | 1,526 B | `a3722be3d0c46be54bccdb9ffda44f36d61fc2e5f51567032e80423fab7626b6` |

## Install / Uninstall (TWRP or `adb sideload`)

1. Boot into TWRP recovery (or enable **Advanced → ADB Sideload**).
2. Flash or sideload:
   ```sh
   adb sideload OneUI4_Framework_RRO_TWRP_Install_v1.0.zip
   adb sideload OneUI4_Launcher_RRO_TWRP_Install_v1.0.zip
   ```
3. Reboot to System. Each zip installs cleanly to `/system/product/overlay/` (`0:0`, `0644`, `u:object_r:system_file:s0`).
4. To revert, flash the matching `*_Uninstall_v1.0.zip`.

## OTA Checker (`ota/`)

Copy `ota/check_update.sh` to the device and run in a terminal (`sh check_update.sh`):
- Fetches `https://github.com/labib2026/j4plus-oneui4-rro/releases/latest/download/update.json`
- Compares remote `version` against `installed_version.txt`
- Downloads the update zip to `/sdcard/Download/` and verifies `sha256sum` before declaring it ready for TWRP

## Copyright & Contents

This repository contains **only** clean overlay XML sources, diff reports, and OTA scripts. No proprietary Samsung APKs or ROM backups are included.
