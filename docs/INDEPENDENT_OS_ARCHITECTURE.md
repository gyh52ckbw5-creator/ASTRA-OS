# ASTRA Independent Watch OS — Target Architecture

Target hardware: Samsung Galaxy Watch5 44 mm Bluetooth, SM-R910.
Observed software: R910XXS2DZG3, Linux 5.15.180, hardware property s5e5515.
Priority: maximum practical on-watch capability, offline-first, independent OS as the long-term target.

## Product definition

ASTRA is intended to become an independent operating system that boots on the exact SM-R910 and provides a local-first personal assistant. It must remain useful with no phone, no PC and no internet. Network-connected models are optional capability extensions, never a boot or core-function dependency.

This is a target architecture, not a claim that the current watch can already boot it.

## Core design principles

1. Offline-first: time, alarms, timers, notes, local settings, local command handling and locally stored data work without network.
2. Graceful capability tiers: on-watch local functions first; paired-phone relay only when available; cloud AI only when internet and credentials are available.
3. Small modular services: avoid keeping multiple heavyweight models resident on 1.5 GB RAM-class hardware.
4. Hardware safety: power, thermal, battery charging, sensors and suspend/resume are release blockers.
5. Open-source reuse: prefer mature upstream projects and compatible libraries; audit license, architecture, footprint, maintenance and device compatibility before adoption.
6. Security: least privilege, encrypted secrets, explicit permissions and confirmation for consequential actions.
7. Reproducibility: pin source revisions, preserve license notices, record build inputs and keep experiments on branches.

## Layered architecture

### A. Boot and hardware enablement
- Boot chain and verified boot research for exact SM-R910 only.
- Linux kernel baseline: compare the matching Samsung GPL kernel source with upstream Linux.
- Exact board DTS/DTB, clocks, regulators, GPIO, interrupt, storage and display configuration.
- Drivers: display, touch, haptics, microphone, speaker, Bluetooth, Wi-Fi, GNSS, NFC, sensors, battery/charging and power management.
- Firmware and proprietary components must be identified separately; do not redistribute proprietary blobs.
- No boot image experiments until a tested restore route and matching stock firmware exist.

### B. Base operating system
- Minimal ARM64 Linux userspace if hardware enablement proves feasible.
- systemd or another appropriately small init/service manager, selected after footprint and suspend behavior tests.
- Read-only system image plus a controlled writable data area.
- Update and rollback design; signed packages and integrity checks.
- Watchdog, crash logs, thermal limits and battery-aware scheduling.

### C. Watch experience
- Reuse a mature open-source wearable shell/UI where licensing and hardware fit permit; otherwise adapt components rather than copying a full desktop stack.
- Round-screen navigation, touch targets, haptics, accessibility, low-power always-on mode.
- Local clock, alarms, timers, stopwatch, calculator, notes, reminders, music controls and settings.
- Offline-first data store with export/backup and explicit retention controls.

### D. Assistant runtime
- Local intent/command router for deterministic watch actions.
- Compact on-device speech recognition only if benchmarks show acceptable RAM, CPU, latency and battery; otherwise local grammar/keyword commands remain the baseline.
- On-device TTS voice only if a suitably small model and Turkish voice are available within resource limits.
- Optional small language model, loaded on demand and benchmarked for memory, latency and battery. Do not promise large-model quality on-watch.
- Tool permission broker: read-only tools by default; confirmations for sending messages, purchases, account changes, unlocking, or other consequential actions.
- Local memory store, encrypted where feasible, with user-visible inspect/export/delete controls.

### E. Connectivity and multi-model federation
- No connectivity required for core operation.
- Optional Bluetooth phone relay when a phone is nearby.
- Optional Wi-Fi/cloud gateway when internet exists.
- Provider adapters for OpenAI, Anthropic Claude and other APIs, using user-supplied API credentials and each provider's terms.
- A router may select a provider per task; optional parallel consultation can compare answers, but it costs more, uses network and is not a shared consciousness.
- MCP-compatible tool adapters may expose approved tools. Every tool gets explicit scopes and user confirmation for consequential actions.
- Never put provider API keys in the watch UI, source repository, logs or plaintext configuration.

## Operating modes

| Mode | Available capability |
|---|---|
| Fully offline | Time, alarms, timers, local notes, local data, sensors and supported device controls; local voice/AI only if measured hardware budget allows |
| Phone nearby, no internet | Bluetooth relay, local phone services and any locally available phone-side compute; watch remains functional if relay disappears |
| Internet available | Optional OpenAI/Claude APIs, web retrieval, cloud speech, sync and other online services |
| Low battery / thermal limit | Defer or disable heavy inference, preserve timekeeping, alarms, emergency UI and safe shutdown |

## Resource policy

The Watch5 has tight RAM, CPU, storage and battery budgets. The reported 1.5 GB RAM-class device cannot be treated like a phone or PC. Establish measured budgets before selecting UI toolkit, speech models or LLM:
- Measure idle RAM and CPU for base OS and UI.
- Measure wake-to-interaction latency and suspend/resume.
- Measure sustained battery drain and temperature.
- Load at most one optional heavy model at a time.
- Unload models aggressively after idle periods.
- Prefer deterministic local commands over LLM inference for basic controls.

## Feasibility gate: current public evidence

AsteroidOS documents Galaxy Watch FE and Galaxy Watch 4 family devices as ports in progress, not as supported daily-driver ports. Its own feature table shows many hardware functions still unavailable for those ports. SM-R910 Watch5 is not listed as a supported target. AsteroidOS is a useful reference, not a ready image.

Upstream Linux Exynos5515 work is initial SoC-level support. It identifies the Watch5 family as using Exynos5515, but initial SoC support does not provide the exact SM-R910 board DTS or all peripheral drivers.

AsteroidOS also does not run Wear OS applications. A move to an independent Linux OS means replacing the current Wear OS environment and rebuilding required functionality.

## Milestones and acceptance criteria

### M0 — Preserve and document stock device
- Keep the current watch bootable and unmodified.
- Obtain exact stock firmware and Samsung source package.
- Identify region/CSC, bootloader state, recovery method and verified restore path.
- Acceptance: exact source and restore artifacts documented and verified for SM-R910.

### M1 — Source audit and hardware map
- Compare Samsung kernel source with the running kernel build.
- Identify defconfig, DTS/DTB, modules, firmware dependencies and licenses.
- Build a subsystem matrix: confirmed, partial, proprietary, unknown.
- Acceptance: no guessed cross-model compatibility.

### M2 — Host-side assistant prototype
- Reuse established projects for local speech, TTS, memory and provider routing.
- Test Turkish speech and local command workflows on the PC first.
- Create API adapters for OpenAI and Anthropic without embedding credentials.
- Acceptance: works offline for basic commands; cloud adapters fail gracefully without internet.

### M3 — Watch UI and companionless baseline
- Select a wearable UI framework based on actual device support and footprint.
- Implement clock, alarms, notes, settings, local commands and status UI.
- Acceptance: usable without PC, phone or internet in the target runtime.

### M4 — Kernel bring-up in a safe development path
- Build and boot only with a proven recovery path and explicit owner approval.
- First acceptance target: stable kernel boot and debug console, not a polished OS.
- Add one peripheral at a time; never assume a different model's DTB or image is compatible.

### M5 — Daily-use alpha
- Display, touch, timekeeping, storage, battery, charging, suspend/resume, haptics and core sensors stable.
- Wireless features added only after drivers are proven.
- Acceptance: repeated reboot, charge, suspend and recovery tests pass.

### M6 — ASTRA assistant release
- Local command assistant and offline data work reliably.
- Optional local speech/LLM meets measured resource and battery budgets.
- OpenAI/Claude integrations work only when online and configured.
- Acceptance: safe permission model, update/rollback, documented limitations and recovery procedure.

## Non-negotiable safety gates

- Never flash images for another watch model or board revision.
- Never write to partitions based only on their names.
- Never unlock the bootloader before the user understands wipe/Knox/recovery consequences and explicitly approves.
- Do not proceed with a boot experiment without exact stock firmware and a tested restore route.
- No claim of independent OS support until the exact SM-R910 boots and its critical hardware, charging, suspend/resume and recovery path are validated.
