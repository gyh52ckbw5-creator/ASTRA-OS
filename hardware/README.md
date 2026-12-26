# Hardware Bring-up Inventory

Track each subsystem for SM-R910. Do not assume a driver works merely because
another Exynos5515 watch uses it.

| Subsystem | Status | Evidence / next step |
|---|---|---|
| SoC identification | Identified | ADB property s5e5515 |
| CPU / memory | Research needed | Confirm from device tree and trusted source |
| Display | Unknown | Identify panel and display controller |
| Touch | Unknown | Identify touch controller and input path |
| Audio / microphone | Unknown | Identify codecs, routing and permissions |
| Bluetooth | Unknown | Identify controller and firmware dependencies |
| Wi-Fi | Unknown | Identify chipset and firmware |
| Sensors | Unknown | Inventory sensor devices and kernel drivers |
| Battery / charging | Unknown | Identify fuel gauge and charging IC |
| Haptics | Unknown | Identify motor driver |
| Power management | Unknown | Map regulators, clocks and suspend states |

A subsystem is "working" only after a reproducible test on the exact SM-R910.
