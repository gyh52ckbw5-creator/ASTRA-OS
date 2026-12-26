# Open-source reuse strategy

Target: Samsung Galaxy Watch5 Bluetooth, SM-R910, firmware observed as R910XXS2DZG3.

## Principle

Reuse mature open-source components wherever their licenses and hardware compatibility permit. Do not fork or rewrite entire subsystems without a reason. Keep the stock watch bootable while research and prototypes are developed.

## Candidate building blocks

| Area | Candidate | Intended use | Current status |
|---|---|---|---|
| Alternative smartwatch OS | AsteroidOS | Porting reference, smartwatch UX and middleware | Not a confirmed SM-R910 image; its porting guide requires an unlockable bootloader, a write path, kernel source and device tree |
| Linux kernel | Upstream Linux + Samsung vendor kernel sources | Kernel baseline and hardware adaptation | Exynos5515 upstream support is early; not a complete Watch5 board port |
| Hardware description | Linux device tree (DTS/DTB) | Describe exact board peripherals, clocks, interrupts and buses | Exact SM-R910 device tree still needs to be identified and audited |
| Assistant UI | Web technologies for desktop prototype; native watch UI later | Animated avatar, chat, settings and status | Desktop-only prototype exists at prototype/index.html |
| Speech | Vosk or whisper.cpp for speech recognition; Piper for speech synthesis | Evaluate offline voice pipeline on a companion computer first | Not integrated; benchmark resource use before targeting watch |
| Assistant orchestration | Local service with explicit tool permissions | Conversation, memory, task routing and confirmations | Design stage; no autonomous privileged control |
| Device bridge | Android Debug Bridge during development; supported Wear OS APIs where available | Read-only diagnostics and later approved integrations | ADB read-only inventory script exists |

## Important compatibility boundaries

- AsteroidOS is not Android/Wear OS and does not run Wear OS apps. Its own FAQ explains that proprietary hardware drivers make ports difficult.
- The AsteroidOS porting guide requires an unlockable bootloader and a way to write boot images, plus kernel source and device-tree support.
- AsteroidOS currently lists Galaxy Watch FE and Galaxy Watch 4 family devices as ports in progress, not a ready SM-R910 Watch5 release. Shared Exynos5515 silicon does not make their board images interchangeable.
- The Exynos5515 upstream patch series is initial SoC support, not a complete device port. It covers only a subset of SoC infrastructure; display, touch, sensors, audio, wireless, charging, power management and board-specific configuration remain separate work.
- Never flash a Watch4, Watch FE, Watch5 Pro or Watch6 image to this SM-R910.

## Staged plan

1. Collect and inspect the read-only SM-R910 inventory report. Record exact build, partitions, boot state and available interfaces.
2. Retrieve and inspect the exact Samsung open-source kernel package matching the firmware family. Identify defconfig, DTS, modules and license notices.
3. Compare the Watch5 board description with the public Exynos5515 SoC work and the closest community ports. Track every driver as confirmed, partial, proprietary or unknown.
4. Continue the desktop ASTRA interface and build a companion-service proof of concept. Keep voice, memory and tool execution modular.
5. Test only non-destructive Wear OS integrations on the stock watch before considering any OS replacement.
6. Consider bootloader or flashing experiments only after an exact-device recovery route, verified stock images and a tested restore procedure exist, and only with explicit owner approval.

## Definition of done

Do not call ASTRA an independent watch OS until it boots on the exact SM-R910, survives reboot, drives the display/touch/input, manages battery and charging safely, supports required radios and sensors, and has a verified recovery/update path. A browser demo or Wear OS companion app is not an independent OS.
