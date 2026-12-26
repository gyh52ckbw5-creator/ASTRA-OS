# Kernel and Device-Tree Research

This directory is reserved for source-level kernel work for the exact target:
Samsung Galaxy Watch5 SM-R910.

Do not place prebuilt images here unless their origin, source commit, target
model, build configuration and checksums are documented.

First tasks:
1. Locate the exact Samsung Open Source kernel release matching the device
   build recorded in docs/DEVICE_INFO.md.
2. Compare Samsung's kernel source with the running kernel version.
3. Review upstream Exynos5515 SoC support and determine what is missing for
   the SM-R910 board.
4. Keep experimental changes on a separate branch.

No flashing instructions are provided at this stage.
