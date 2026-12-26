# SM-R910 Linux Port Research — 2026-12-27

## Target device

- Model: Samsung Galaxy Watch5 44mm Bluetooth
- Model number: SM-R910
- Codename: heartbl
- SoC platform property: s5e5515 (Exynos5515 family)
- Firmware build: R910XXS2DZG3
- CSC: TUR
- Kernel reported by the device: 5.15.180-33003255-abR910XXS2DZG3
- Bootloader state: locked (`ro.boot.flash.locked=1`, `ro.boot.vbmeta.device_state=locked`)

## Confirmed upstream research

### Exynos5515 initial device-tree work

A Linux kernel mailing-list patch series dated 2026-12-21 describes initial Exynos5515 SoC support and a separate Samsung Galaxy Watch FE board description.

The SoC-level patch identifies the Exynos5515 as used in Galaxy Watch 4, Watch FE, Watch 5 (including SM-R910), Watch 5 Pro, and Watch 6 families. The described SoC support includes both Cortex-A55 cores, ChipID, generic timer, and CMU_TOP / CMU_PERI / CMU_FSYS clock management units.

Sources:
- https://lkml.iu.edu/2612.2/15187.html
- https://lkml.iu.edu/2612.2/15185.html
- Patch series overview: https://lore-kernel.gnuweeb.org/linux-samsung-soc/20261222-visionary-poised-sparrow-efdb38%40quoll/T/

Important limitation: the board-specific patch in this series is for Galaxy Watch FE (codename lucky7), not SM-R910 (heartbl). The series describes initial support and booting to initramfs, not a complete production-ready smartwatch OS. It also notes reserved-memory regions and an unavailable VGIC maintenance interrupt. Do not treat FE DTS, memory map, boot image, or binaries as interchangeable with SM-R910.

### Cross-model warning

A community guide for adapting a Galaxy Watch6 Classic project to other watches explicitly warns that model firmware, boot images, partition sizes, kernel source, defconfig, rollback index, and AVB metadata differ by model:
- https://github.com/Zaffox/SM-L300-ReSukiSU/blob/main/guide.md

This is a cautionary reference only, not an approved build or flashing procedure for ASTRA. Do not reuse SM-R960 artifacts on SM-R910.

## Samsung vendor kernel source status

As of this research pass, an exact Samsung Open Source Release Center archive matching SM-R910 firmware R910XXS2DZG3 has NOT been verified. The official portal is:
- https://opensource.samsung.com/

Do not claim a source package is a match until its model, release/version metadata, and archive contents are checked. The stock kernel version alone is not sufficient proof of an exact source match.

## Safety gates

- Keep the SM-R910 bootloader locked during research.
- Do not unlock, flash, write partitions, modify boot/vbmeta, or use another model's firmware.
- Do not assume the Watch FE device tree or memory map applies to heartbl.
- Before any device-side test, require exact SM-R910 stock firmware, verified partition/boot chain information, a device-specific recovery route, and explicit user approval.
- Prefer source inspection and emulator/QEMU or other non-device validation first.

## Next research tasks

1. Verify whether Samsung publishes a kernel source archive for SM-R910 and identify its exact release metadata.
2. Compare that archive's kernel base/configuration with the device-reported 5.15.180 kernel.
3. Search for SM-R910 / heartbl board-specific DTS, reserved-memory definitions, clock/reset, pinctrl, display/touch, sensor, wireless, audio, charging, and power-management drivers.
4. Audit licensing, build dependencies, source size, and whether the source can be built reproducibly before downloading large archives.
5. Keep vendor source outside the Git repository if it is large; document the exact upstream URL and checksum instead.


## Additional repository search — 2026-12-27

A GitHub search for the exact build string found a device-specific proprietary vendor-files manifest:
- https://github.com/majaahh/proprietary_vendor_samsung_exynos/blob/61dc6c92c40c6c8fe6afceab93ba8f198197dc8b/proprietary-files/SM-R910/R910XXS2DZG3
- https://github.com/majaahh/proprietary_vendor_samsung_exynos/blob/61dc6c92c40c6c8fe6afceab93ba8f198197dc8b/current/SM-R910_AUT_OXM

This is useful evidence that firmware-specific proprietary blobs are being catalogued for SM-R910 / R910XXS2DZG3. It is NOT the Samsung GPL kernel source archive and does not prove that the kernel source is present. Treat it as a potential future reference for identifying firmware blob provenance only; do not download or flash its contents as a kernel.

A search of the WildKernels Samsung_Kernels mirror did not find an R910 branch. That mirror's README says its branches represent individual Samsung kernel sources, but absence of a matching branch in this search is not proof that Samsung has not published a package elsewhere:
- https://github.com/WildKernels/Samsung_Kernels

## Firmware identity cross-check

Samsung's update notice confirms SM-R910 build R910XXS2DZG3, Wear OS 6 / Android 16, release date 2026-08-24, and security patch 2026-08-05:
- https://doc.samsungmobile.com/SM-R910/024784220907/eng.html

A third-party firmware catalogue lists the TUR package as R910XXS2DZG3 / R910OXM2DZG3, approximately 3.5 GB, with MD5 cc92c5e26d4ffd17e06496a25a18d05b. This is not an official Samsung download source and is recorded only as cross-check metadata, not a recommendation to download:
- https://www.sammobile.com/samsung/galaxy-watch5-44mm/firmware/SM-R910/TUR/download/R910XXS2DZG3/2087838/
