# Device Safety and Recovery Rules

These rules apply to all ASTRA work on the physical SM-R910.

## Current state

- Wireless ADB is connected and read-only inspection has succeeded.
- `ro.boot.flash.locked` returned `1`.
- `ro.boot.vbmeta.device_state` returned `locked`.
- No partition has been written by this project.

## Non-negotiable rules

1. Do not run `dd`, `flash`, `fastboot`, Heimdall, Odin or partition-write
   commands as an experiment.
2. Do not unlock the bootloader until the user has reviewed the consequences
   and an exact stock restore package and recovery route are verified.
3. Bootloader unlocking can wipe user data and permanently trip Samsung Knox.
4. Never use firmware, boot images, kernels or device trees for a different
   watch model just because the SoC is shared.
5. Never write to EFS, keydata, keyrefuge, keystorage, persistent or security
   partitions.
6. Keep personal data and credentials out of this repository.
7. Every proposed device-changing step must include the exact target,
   expected result, failure mode and recovery procedure before approval.

## Before any future boot experiment

- Verify exact model SM-R910 and firmware revision.
- Download the matching official stock firmware from a trustworthy source.
- Verify package integrity and document checksums.
- Confirm a working recovery/download-mode path and compatible restore tool.
- Preserve a copy of all required device-specific calibration/identity data
  using a lawful, supported method.
- Test build reproducibility and inspect image contents before any write.
- Obtain explicit user confirmation for the specific destructive operation.

Until all prerequisites are met, use source builds, emulation and read-only
ADB inspection only.
