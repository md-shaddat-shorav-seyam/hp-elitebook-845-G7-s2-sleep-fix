# Suggested Issue Title

`[Renoir / HP EliteBook 845 G7] s2idle hangs on resume with amd_pmc (BIOS S77 01.25.00, SMU 55.96.0) + broken SSDT_UPEP TPOS symbol`

> **Where to submit:**
> - **Primary (Recommended):** https://gitlab.freedesktop.org/drm/amd/-/issues/new
> - **Secondary / Mirror:** https://bugzilla.kernel.org (`Product: Platform Specific/Hardware`, `Component: x86` / `amd_pmc`)

---

## Summary

On an **HP EliteBook 845 G7** (AMD Ryzen 5 PRO 4650U / Renoir, BIOS `S77 Ver. 01.25.00`, SMU FW `55.96.0`), `s2idle` suspend turns off the display and **hard-hangs without resuming** (even with `rtcwake`), whereas Modern Standby works on Windows on the same hardware.

Reverse engineering the BIOS (`S77_01250000.bin`) and isolating suspend stages via `/sys/power/pm_test` + `rtcwake` identified **two distinct issues**:

1. **Firmware ACPI bug in `SSDT_UPEP.aml` (`\_SB.PEP._STA`):** References an undefined symbol `TPOS` (HP renamed `TPOS` → `TSOS` in `DSDT` and shipped `SSDT_UPEP` unpatched). Linux ACPICA aborts `_STA` with `AE_NOT_FOUND`, causing `/sys/bus/acpi/devices/AMDI0005:00/status` to return `EIO`.
2. **`amd_pmc` S0i3 resume hang:** Even after fixing `TPOS` via an initrd ACPI SSDT override (`AMDI0005:00/status == 15`, zero ACPI errors), full `s2idle` **still hangs on resume whenever `amd_pmc` is loaded**. Unloading `amd_pmc` (`modprobe -r amd_pmc`) makes consecutive full `s2idle` suspend/resume cycles succeed cleanly in ~0.78s.

---

## System Information

| Field | Value |
| :--- | :--- |
| **System Vendor / Product** | HP / HP EliteBook 845 G7 Notebook PC |
| **Motherboard (`DMI_BOARD_NAME`)** | `8760` |
| **BIOS Version / Date** | `S77 Ver. 01.25.00` (06/08/2026, SoftPaq `sp173929.exe`) |
| **CPU** | AMD Ryzen 5 PRO 4650U with Radeon Graphics (Renoir, Family 23 Model 96) |
| **GPU** | AMD Radeon Vega (`1002:1636` rev `d3`, DCN 2.1, DMUB `0x0101002B`) |
| **SMU Firmware** | `55.96.0` (`smu_program = 0`, `smu driver if version = 0x0e`) |
| **OS / Kernel** | Fedora 44, Linux `7.3.3-200.fc44.x86_64` |
| **Sleep States** | `ACPI: PM: (supports S0 S4 S5)` / `Low-power S0 idle used by default` |
| **Secure Boot** | Disabled |
| **Storage / Wi-Fi** | AMD FCH SATA AHCI (`1022:7901`), Intel Wi-Fi 6 AX200 (`8086:2723`) |

---

## Issue 1: Unresolved `TPOS` Symbol in `SSDT_UPEP.aml` (`AMDI0005` / `PNP0D80`)

### Observed Kernel Errors (Stock Boot)
```text
ACPI: PM: (supports S0 S4 S5)
ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PEP._STA.TPOS], AE_NOT_FOUND (20260408/psargs-365)
ACPI Error: Aborting method \_SB.PEP._STA due to previous error (AE_NOT_FOUND) (20260408/psparse-543)
Low-power S0 idle used by default for system suspend
```
- `/sys/bus/acpi/devices/AMDI0005:00/status` returns `Input/output error` (`EIO`).

### Firmware Root Cause (`SSDT_UPEP.aml`, loaded at `0xB41AA000`, length `0x0665`)
```asl
External (\TPOS, UnknownObj)
...
Device (PEP)
{
    Name (_HID, "AMDI0005")
    Name (_CID, EisaId ("PNP0D80"))
    Method (_STA, 0, NotSerialized)
    {
        If ((TPOS >= 0x60)) { Return (0x0F) } Else { Return (Zero) }
    }
    Method (_DSM, 4, Serialized)
    {
        // AMD UUID e3f32452-febc-43ce-9039-932122d37721: Func 0 (0x03), Func 1 (DEVL)
        // Microsoft UUID 11e00d56-ce64-47ce-837b-1f898f9aa461: Func 0 (0x01F9),
        //   Func 3 -> \MSEE(1) (sets GV42=0, \_SB.PCI0.LPCB.EC0.SLPT=0x06)
        //   Func 4 -> \MSEE(0) (sets GV42=1, \_SB.PCI0.LPCB.EC0.SLPT=0x00)
        //   Funcs 5..8 -> MSTP(...)
    }
}
```
- `TPOS` does not exist anywhere else in the 38 MB BIOS image (HP renamed it to `TSOS` in `DSDT`, and `AmdCpmModernStandbyInitDxe` installs `SSDT_UPEP` with `CallbackFn = NULL`).
- **Workaround verified:** Injecting a minimal initrd ACPI SSDT defining `Name (\TPOS, 0x70)` eliminates all `TPOS` errors and changes `/sys/bus/acpi/devices/AMDI0005:00/status` to `15` (`0x0F`):
  ```text
  ACPI: Table Upgrade: install [SSDT-HPFIX -FIXTPOS ]
  ```

---

## Issue 2: `amd_pmc` Causes Hard Hang on Resume in Full `s2idle`

### `pm_test` + `rtcwake` Isolation Matrix (With `TPOS` Fix Active)

| Test | Configuration | Command | Result |
| :--- | :--- | :--- | :--- |
| **A** | `pm_test=devices`, `amd_pmc` loaded | `sudo rtcwake -m mem -s 5` | **PASS** — all drivers (`amdgpu`, `iwlwifi`, `ahci`, `xhci_hcd`) resume in `0.37s` |
| **B** | `pm_test=platform`, `amd_pmc` loaded | `sudo rtcwake -m mem -s 5` | **PASS** — `lps0` `_DSM` + `EC` + `amd_pmc` callbacks run; resumes in `0.71s` |
| **C** | `pm_test=none`, `amd_pmc` loaded | `sudo rtcwake -m mem -s 10` | **HANG** — screen off, never wakes (even on RTC alarm); requires hard power-off |
| **D** | `pm_test=none`, `amd_pmc` **unloaded** (`modprobe -r amd_pmc`) | `sudo rtcwake -m mem -s 10` (×2 consecutive) | **PASS** — both consecutive sleeps suspend and resume cleanly in `0.78s` (`PM: suspend exit`, 0 errors) |

### Excerpt from Successful Resume Log (Test D, `amd_pmc` unloaded)
```text
PM: suspend entry (s2idle)
PM: suspend devices took 0.401 seconds
ACPI: EC: interrupt blocked
ACPI: EC: interrupt unblocked
amdgpu 0000:02:00.0: SMU is resuming...
amdgpu 0000:02:00.0: SMU is resumed successfully!
PM: resume devices took 0.782 seconds
PM: suspend exit
```

### Additional Notes
- `atkbd serio0: Disabling IRQ1 wakeup source to avoid platform firmware bug` is active as expected.
- `acpi PNP0A08:00: FADT indicates ASPM is unsupported, using BIOS configuration` is logged at boot.
- `rtc_cmos PNP0B00:00: RTC can wake from S4` is logged at boot.

---

## Questions for Maintainers

1. Would you like me to collect additional traces (e.g., `amd-s2idle` from `amd-debug-tools`, `pm_debug_messages`, `amd_pmc.enable_stb=1`, or testing an older kernel such as `7.2.15` / `6.12` to check for a regression)?
2. Should this platform (`HP` / board `8760`, HP EliteBook 845 G7) be investigated for a quirk in `drivers/platform/x86/amd/pmc/pmc-quirks.c` or `drivers/acpi/x86/s2idle.c`? I am happy to test patches and submit a proper email patch once the preferred upstream direction is confirmed.
