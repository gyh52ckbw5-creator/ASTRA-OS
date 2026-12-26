# SM-R910 Build Verification — 2026-12-27

## Device properties read through ADB

The following values were returned by read-only `getprop` calls against the connected device:

| Property | Observed value |
|---|---|
| `ro.product.device` | `heartbl` |
| `ro.product.model` | `SM-R910` |
| `ro.bootloader` | `R910XXS2DZG3` |
| `ro.build.version.release` | `16` |
| `ro.build.version.security_patch` | `2026-08-05` |
| `ro.boot.sales_code` | Empty / no value returned |

ADB showed two authorized device transports at the time of inspection:
- `192.168.43.114:36825`
- `adb-RFAT81KWG9J-xK4pzo._adb-tls-connect._tcp`

Use an explicit `adb -s` serial for future commands. The IP-based transport may change; do not hard-code it in project scripts.

## Interpretation and caveats

- Model and bootloader values confirm the target as Galaxy Watch5 SM-R910 on bootloader build `R910XXS2DZG3`.
- `ro.build.version.release=16` is the Android platform release property. Samsung's model-specific update page labels this software generation as AndroidWear 6.0 / Wear OS 6. Do not call it Wear OS 16.
- The security patch property matches Samsung's official update listing for build `R910XXS2DZG3` (2026-08-05).
- An empty `ro.boot.sales_code` does not identify the active CSC/region. Query other CSC properties and inspect the device's software information before selecting regional stock firmware.
- This verification is read-only. No bootloader unlock, partition write, flashing or firmware downgrade was performed.

## Next safe read-only checks

Run these individually with an explicit ADB serial after confirming which transport is stable:

```bat
adb shell getprop ro.csc.sales_code
adb shell getprop persist.sys.omc
adb shell getprop ro.boot.carrierid
adb shell getprop ro.boot.hwc
adb shell getprop ro.build.fingerprint
adb shell getprop ro.build.version.incremental
```

Also record the current bootloader lock and verified-boot state only through read-only properties. Do not attempt unlock or flashing as part of inventory.

## Official software reference

Samsung's model-specific update page lists Galaxy Watch5 (SM-R910), build `R910XXS2DZG3`, AndroidWear 6.0, release date 2026-08-24 and security patch 2026-08-05:
https://doc.samsungmobile.com/SM-R910/024784220907/eng.html

## Kernel research note

A December 2026 upstream Linux patch series proposes initial Exynos5515 SoC device-tree support. It identifies SM-R910 as one of the devices using Exynos5515, but the patch only describes initial SoC-level enablement (including CPU, chip ID, timer and selected clock-controller support). It is not a complete SM-R910 board port and does not establish working display, touch, sensors, audio, wireless, charging or power management:
https://lkml.iu.edu/2612.2/15187.html

Treat upstream patch status as work-in-progress until merged and tested. Exact Samsung kernel source, board DTS and peripheral dependencies still need to be obtained and audited.


## Additional CSC and build identity — 2026-12-27

Additional read-only ADB results:

| Property | Observed value |
|---|---|
| `ro.csc.sales_code` | `TUR` |
| `persist.sys.omc` | Empty / no value returned |
| `ro.boot.carrierid` | Empty / no value returned |
| `ro.build.fingerprint` | `samsung/heartblue/heartbl:16/BP2A.250325.020/R910XXS2DZG3:user/release-keys` |
| `ro.build.version.incremental` | `R910XXS2DZG3` |

Interpretation:
- `TUR` is the reported sales/CSC code and indicates the Turkey software sales region for this build.
- Empty OMC and carrier properties are not evidence of a fault; they simply did not return values.
- The build fingerprint independently corroborates the product family, Android platform version, build ID and release-key build type.
- These values improve firmware research matching but do not alone prove that a downloaded firmware package is safe to flash. Verify exact model, bootloader revision, CSC, package integrity and a tested restore procedure before any write operation.

All commands in this update were read-only. No device state was changed.


## Bootloader and verified-boot state — 2026-12-27

Read-only ADB results:

| Property | Observed value |
|---|---|
| `ro.boot.flash.locked` | `1` |
| `ro.boot.vbmeta.device_state` | `locked` |

Interpretation:
- The bootloader reports a locked state and Android Verified Boot reports the vbmeta device state as locked.
- Enabling the OEM unlocking developer option, if previously enabled, did not unlock the bootloader.
- Do not attempt unlock or flashing during this phase. Unlocking may wipe user data and may permanently affect Samsung Knox-dependent features. A device-specific, tested recovery path is still required.
- All checks were read-only; no device state was changed.
