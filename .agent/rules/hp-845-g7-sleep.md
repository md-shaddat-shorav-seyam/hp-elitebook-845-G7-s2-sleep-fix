---
description: Project rules, hardware context, and safety constraints for the HP EliteBook 845 G7 Linux sleep fix repository.
---

# Agent Rules: HP EliteBook 845 G7 Linux Sleep Fix

## Hardware & OS Context
- **Laptop:** HP EliteBook 845 G7 (Board `8760`, AMD Ryzen 5 PRO 4650U Renoir, SMU FW `55.96.0`)
- **BIOS:** `S77 Ver. 01.25.00` (`sp173929.exe`)
- **OS:** Fedora 44 Linux (GNOME, `dracut`, `systemd-logind`, Secure Boot disabled)
- **Full technical handoff:** Read [context.md](./context.md) before making any firmware or power-management changes.

## Hard Safety Constraints
1. **Never flash a modified BIOS or write HP NVRAM/FeatureByte variables** (`ForceS3FbFactoryConfigFlags`, `HpModernStandbyConfigurations`, FeatureByte) without explicit user confirmation:
   - HP **Sure Start** protects SPI flash integrity.
   - `FeatureByteForceS3Smm` resets `ForceS3FbFactoryConfigFlags` on boot unless factory FeatureByte contains `"ps"`.
   - Switching Modern Standby ↔ S3 breaks an existing Windows dual-boot installation.
2. **Never run `systemctl restart systemd-logind`** inside an active GNOME Wayland session (it kills the GUI session); instruct the user to reboot instead.
3. **Always back up `/boot/initramfs-*.img`** before running `dracut --force`, and verify ACPI table inclusion with `lsinitrd`.
4. **Never commit proprietary BIOS binaries** (`sp173929.exe`, `extracted_sp173929/`, `extracted_uefi/`, `extracted_acpi/`) to public Git repositories.

## Installed Permanent Fixes (Do Not Overwrite Silently)
- `/etc/acpi/tables/ssdt_fix_tpos.aml` + `/etc/dracut.conf.d/99-acpi-fix-tpos.conf` (fixes HP's missing `\TPOS` symbol in `SSDT_UPEP.aml` so `AMDI0005:00/status == 15`).
- `/etc/modprobe.d/blacklist-amd-pmc.conf` (`blacklist amd_pmc` + `install amd_pmc /bin/false`, fixes Renoir SMU `OS_HINT` resume hang).
- `/etc/systemd/logind.conf.d/99-lid-suspend.conf` (`HandleLidSwitchDocked=suspend`, `LidSwitchIgnoreInhibited=yes`, enables lid-close suspend with external monitors).
