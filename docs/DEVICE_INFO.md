# ASTRA OS — Device Report

Target device: Samsung Galaxy Watch5 44 mm Bluetooth

## Confirmed from the user's device over ADB

| Property | Value |
|---|---|
| Model | SM-R910 |
| Hardware property | s5e5515 |
| Android release property | 16 |
| Build display ID | BP2A.250325.020.R910XXS2DZG3 |
| Bootloader property | R910XXS2DZG3 |
| Kernel | 5.15.180-33003255-abR910XXS2DZG3 |
| Architecture reported by uname | armv8l |
| ro.boot.flash.locked | 1 |
| ro.boot.vbmeta.device_state | locked |
| ADB | Wireless ADB connection verified |

## Partition names observed

blcmd, boot, bota, cache, cp_debug, cpefs, dtbo, ebl, efs, fmp_selftest,
keydata, keyrefuge, keystorage, ldfw, metadata, misc, nad_refer, omr,
optics, param, persistent, prism, radio, recovery, reserved2, sec_efs,
steady, super, tzar, tzsw, uh, uhcfg, up_param, userdata, vbmeta,
vbmeta_system.

## Safety notes

- No partitions have been modified.
- No bootloader unlock or flashing command has been run.
- OEM unlocking being enabled in Developer options is not the same as the
  bootloader actually being unlocked.
- Preserve exact stock firmware and a verified recovery path before any
  boot-chain experiment.
- Do not flash images for another watch model, even if it shares the SoC.
