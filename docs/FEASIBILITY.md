# SM-R910 Independent OS Feasibility

Last reviewed: 2026-12-27

## Executive assessment

A fully independent ASTRA OS on the Samsung Galaxy Watch5 SM-R910 is a
long-term reverse-engineering and device-porting project. There is no verified,
ready-to-install ASTRA image in this repository.

The device reports hardware property `s5e5515`, and its running kernel is
Samsung's 5.15.180 build. Recent upstream Linux mailing-list work adds initial
Exynos5515 SoC-level support and initial Galaxy Watch FE device support. This
is encouraging platform groundwork, but it does not establish a complete
SM-R910 board port.

## Critical distinction: SoC support vs exact-device support

A SoC device-tree file describes shared silicon blocks. A usable watch port
also needs the exact board description and drivers/firmware for:
- display panel and display controller
- touch controller
- regulators, clocks, pin control and reset lines
- battery gauge, charging and thermal management
- Bluetooth and Wi-Fi controllers and firmware
- audio codec, microphone and speaker routing
- sensors, haptics and always-on display
- secure boot, boot image format and recovery/download mode

A patch for Galaxy Watch FE or another Exynos5515 watch is not an SM-R910
device port. Never flash an image made for another model.

## Relevant research

- Exynos5515 SoC and initial Galaxy Watch FE upstream patch series:
  https://lore-kernel.gnuweeb.org/linux-samsung-soc/20261222-visionary-poised-sparrow-efdb38%40quoll/T/
- Linux kernel archive copy of the Exynos5515 SoC patch:
  https://lkml.iu.edu/2612.2/15187.html
- Exynos Linux device porting guide:
  https://github.com/exynos-linux/device-template/blob/main/docs/PORTING.md
- AsteroidOS Samsung watch-family unlock and flashing notes:
  https://wiki.asteroidos.org/index.php/Fresh/wise
- Samsung official Galaxy Watch ADB debugging guide:
  https://developer.samsung.com/health/sensor/guide/connect-watch.html

## Practical strategy

1. Keep collecting read-only facts from the exact SM-R910.
2. Obtain and inspect the matching Samsung Open Source kernel release.
3. Compare the shipped kernel configuration and device tree with public
   upstream Exynos5515 work.
4. Identify the exact SM-R910 board codename, panel and peripheral devices.
5. Build and test kernels in an emulator or other non-destructive environment.
6. Only consider a physical boot experiment after obtaining exact stock
   firmware, a verified restore route and a tested recovery procedure.

## Current blockers

- Bootloader currently reports locked.
- OEM unlocking toggle is not proof of an unlocked bootloader.
- No exact-device mainline device tree has been verified.
- No known-good SM-R910 independent-OS image or full driver set has been
  verified.
- Wireless ADB works, but that is an Android debugging channel, not a
  bootloader flashing channel.
