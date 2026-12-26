# Initial Platform Research

## What is known

The device reports hardware property `s5e5515`. Public Linux kernel
development discussions identify Exynos5515 as the wearable SoC used across
several Galaxy Watch generations, including Galaxy Watch5 variants.

Recent upstream discussion contains early Exynos5515 SoC/device-tree work and
initial device support for Galaxy Watch FE. This is useful platform research,
but it is not evidence of a complete, bootable mainline Linux port for
Galaxy Watch5 SM-R910.

## Important distinction

A shared SoC does not make device images interchangeable. Board wiring,
partition layout, firmware, boot images, device trees, display/touch panels,
power management and rollback metadata can differ by model and firmware.

Never flash a build for SM-R960, SM-R861, or another model onto SM-R910.

## Current feasibility assessment

A full independent OS is a substantial reverse-engineering and driver project.
The current evidence supports continued source-level research, not a claim
that a ready-to-install ASTRA OS image exists.

## Research links

- Linux kernel mailing-list discussion, initial Exynos5515 support:
  https://lore-kernel.gnuweeb.org/linux-samsung-soc/20261222-visionary-poised-sparrow-efdb38%40quoll/T/
- AsteroidOS device-family notes and bootloader/flashing cautions:
  https://wiki.asteroidos.org/index.php/Fresh/wise
- AlphaKernel-R960 guide (reference only; explicitly not an SM-R910 image):
  https://github.com/ItsJustJoshDev/AlphaKernel-R960/blob/main/guide.md
