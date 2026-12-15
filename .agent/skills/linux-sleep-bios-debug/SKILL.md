---
name: linux-sleep-bios-debug
description: >-
  Diagnose and safely fix Linux s2idle / Modern Standby hangs and missing S3 sleep
  on laptops by combining BIOS/UEFI & ACPI reverse engineering with live kernel
  pm_test/rtcwake isolation and reversible OS-level fixes (dracut ACPI SSDT overrides,
  modprobe.d, systemd-logind). Use when the user asks to debug broken Linux suspend/resume,
  reverse-engineer a BIOS update for sleep/ACPI bugs, or apply/verify/rollback the HP
  EliteBook 845 G7 sleep fix.
---

# Linux Sleep & BIOS ACPI Debugging Skill

Follow this structured, evidence-first runbook to diagnose and safely fix Linux `s2idle` / `S3` sleep bugs without risking BIOS corruption or breaking Windows dual-boot.

## Phase 1: Live Linux Triage (Always Check Hardware State First)
1. Check supported sleep states, wakeup sources, and ACPI/PM errors across boots:
   ```bash
   cat /sys/power/mem_sleep
   cat /proc/acpi/wakeup
   journalctl -b 0 -k | grep -iE "ACPI BIOS Error|AE_NOT_FOUND|Low-power S0|secureboot|amd_pmc|lps0"
   journalctl -b -1 -k | tail -n 50
   ```
2. On AMD laptops, check `AMDI0005` (`\_SB.PEP` / `PNP0D80`) health:
   ```bash
   cat /sys/bus/acpi/devices/AMDI0005:00/status
   ```
   - `15` (`0x0F`) = healthy.
   - `Input/output error` (`EIO`) = `_STA` aborted (check for missing ACPI symbols such as `TPOS`).
3. Verify prerequisites for safe initrd ACPI overrides:
   - `secureboot: Secure boot disabled` (Kernel Lockdown blocks `LOCKDOWN_ACPI_TABLES` when Secure Boot is enabled).
   - `CONFIG_ACPI_TABLE_UPGRADE=y` in `/lib/modules/$(uname -r)/config`.

## Phase 2: BIOS / UEFI & ACPI Reverse Engineering (When Firmware File Is Provided)
1. Unpack vendor BIOS installer (`7z x`) to locate the raw SPI flash `.bin`.
2. Extract UEFI Firmware Volumes (including nested LZMA-compressed volumes) into PE32 `.efi` drivers and raw `.aml` ACPI tables.
3. Disassemble all `.aml` tables with `iasl -d` and audit:
   - `DSDT`: `_S3` gating variables (e.g., `GNVS.MSCE`), `_PTS`/`_WAK`, `MSEE` (EC sleep register), `_PRW`/`_S0W`.
   - `FACP`: `LOW_POWER_S0_IDLE_CAPABLE` (BIT21).
   - `SSDT_UPEP` / `SSDT_GPIO`: `_STA`, `_DSM` UUIDs (AMD & Microsoft), unresolved `External` symbols, and `GpioInt` wake pins.
4. Disassemble/decompile UEFI PEI/DXE/SMM drivers (`objdump -d -M intel` or Ghidra) only to trace what controls the ACPI flags (PCDs, NVRAM variables, FeatureByte) — **do not recommend flashing modded BIOSes or modifying factory NVRAM/FeatureByte when an OS-level fix exists**.

## Phase 3: Safe ACPI SSDT Override (If Missing ACPI Symbols Exist)
1. Verify AML symbol scoping before writing a patch (e.g., `External (\TPOS, UnknownObj)` resolves at root `\TPOS`).
2. Write the smallest possible `.dsl` SSDT defining the missing symbol (see [ssdt_fix_tpos.dsl](../../../ssdt_fix_tpos.dsl)), compile with `iasl`, and verify with `iasl -d` round-trip disassembly.
3. Back up `/boot/initramfs-$(uname -r).img` first.
4. On Fedora/dracut, install via `/etc/acpi/tables/*.aml` + `/etc/dracut.conf.d/*.conf` (`acpi_override="yes"`, `acpi_table_dir="/etc/acpi/tables"`), rebuild with `dracut --force`, and verify with `lsinitrd`.
5. Reboot and confirm `ACPI: Table Upgrade` loaded and `AMDI0005:00/status` returns `15`.

## Phase 4: Binary-Search Suspend Hang Isolation (`pm_test` + `rtcwake`)
If suspend still hangs after ACPI errors are fixed, isolate the exact failing layer in order:
1. **Drivers (`devices`):**
   ```bash
   echo devices | sudo tee /sys/power/pm_test && sudo rtcwake -m mem -s 5
   ```
2. **ACPI `lps0` / EC / `amd_pmc` callbacks (`platform`):**
   ```bash
   echo platform | sudo tee /sys/power/pm_test && sudo rtcwake -m mem -s 5
   ```
3. **Full `s2idle_loop()` (`none`):**
   ```bash
   echo none | sudo tee /sys/power/pm_test && sudo rtcwake -m mem -s 10
   ```
4. If `devices` and `platform` pass but `none` hangs on AMD Renoir/Cezanne, isolate `amd_pmc` SMU `OS_HINT` vs CPU `C3`:
   ```bash
   sudo modprobe -r amd_pmc && sudo rtcwake -m mem -s 10
   ```
   - If unloading `amd_pmc` fixes resume, persist via `/etc/modprobe.d/blacklist-amd-pmc.conf` (`blacklist amd_pmc` + `install amd_pmc /bin/false`).

## Phase 5: Lid-Close & Wakeup Polish
- If lid close does not suspend with an external monitor connected (GNOME/logind clamshell default), add `/etc/systemd/logind.conf.d/99-lid-suspend.conf` with `HandleLidSwitchDocked=suspend` and `LidSwitchIgnoreInhibited=yes`, then **reboot** (never restart `systemd-logind` in an active GUI session).
- If USB devices cause immediate spurious wakeups, disable PCI wakeup on `XHC0`/`XHC1` via `/etc/udev/rules.d/`.

## Validation Checklist
- [ ] `journalctl -b 0 -k | grep -iE "TPOS|AE_NOT_FOUND"` shows no `PEP` errors.
- [ ] `cat /sys/bus/acpi/devices/AMDI0005:00/status` prints `15`.
- [ ] `sudo rtcwake -m mem -s 10` logs `PM: suspend exit` cleanly on two consecutive runs.
- [ ] All fixes live in `/etc/{acpi,dracut.conf.d,modprobe.d,systemd/logind.conf.d}` so they survive OS/kernel updates and remain 100% reversible.

## Reference
- Full hardware/firmware notes for this machine: [context.md](../../../context.md)
- Step-by-step educational walkthrough: [learn.md](../../../learn.md)
