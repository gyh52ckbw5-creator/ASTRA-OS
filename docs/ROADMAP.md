# ASTRA OS Roadmap

ASTRA's long-term goal is an independent smartwatch operating system for
Samsung Galaxy Watch5 (SM-R910), not merely a watch-face or companion app.

## Phase 0 — Documentation and research
- [x] Confirm target model through ADB
- [x] Record kernel/build properties
- [x] Record visible partition names
- [ ] Identify exact stock firmware package and matching source release
- [ ] Document bootloader, verified boot and recovery constraints

## Phase 1 — Reproducible development environment
- [ ] Set up source tree and build instructions
- [ ] Add automated checks for documentation and source formatting
- [ ] Keep all experiments in Git branches; protect main

## Phase 2 — Hardware and kernel feasibility
- [ ] Review Exynos5515 upstream Linux support
- [ ] Identify board/device-tree support specific to SM-R910
- [ ] Inventory display, touch, audio, Bluetooth, Wi-Fi, sensors and power drivers
- [ ] Establish a safe emulation or non-flashing test strategy

## Phase 3 — ASTRA user experience
- [ ] Define compact round-screen UI
- [ ] Prototype animated assistant character
- [ ] Design Turkish voice interaction
- [ ] Define offline-first settings and privacy model

## Phase 4 — Device integration
- [ ] Prove each hardware subsystem independently
- [ ] Add battery and thermal safeguards
- [ ] Validate suspend/resume and charging behavior
- [ ] Only consider device boot tests after a verified recovery route exists

## Non-goals for early milestones
- No bootloader unlock just to "see what happens"
- No flashing Watch6/Watch FE/other-model images on SM-R910
- No writes to boot, recovery, super, vbmeta, EFS or userdata during research
