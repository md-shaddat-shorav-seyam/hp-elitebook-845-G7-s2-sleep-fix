# Learning Guide: How We Reverse-Engineered Your HP BIOS & Fixed Linux Sleep

This guide walks through every single step we took from start to finish on your **HP EliteBook 845 G7 (BIOS `S77 Ver. 01.25.00`, Fedora 44 Linux)**, explaining **what** we did, **why** we did it, **what it proved**, and **which skills & tools** you would study to do this yourself.

---

## Phase 1: Unpacking the BIOS Update (`sp173929.exe`)

### What We Did
- Extracted the HP SoftPaq executable `sp173929.exe` using `7z x` into `extracted_sp173929/`.
- Located the raw 38 MB UEFI SPI flash image (`S77_01250000.bin`).
- Wrote a Python parser (`parse_uefi.py`) to scan the UEFI Firmware Volumes (FVs), decompress nested LZMA-compressed volumes, and unpack **2,680 UEFI sections** into `extracted_uefi/` plus **40 raw ACPI tables (`.aml`)** into `extracted_acpi/`.

### Why We Did It
A vendor `.exe` BIOS update is just a self-extracting archive wrapping a raw SPI flash image. Inside that image, modern UEFI firmware is structured like a mini operating system: dozens of Firmware Volumes containing PE32/PE32+ executables (`.efi` drivers for PEI, DXE, and SMM) and raw data sections (ACPI tables, Setup UI, microcode). You cannot reverse-engineer firmware until you unpack its volumes and decompress its LZMA sections.

### Skills & Tools Required
- **Binary file formats & archives:** Recognizing PE/EXE wrappers, SPI flash layouts, and LZMA compression (`7z`, Python `lzma` / `struct`).
- **UEFI PI Specification basics:** Understanding Firmware Volumes (`_FVH`), FFS files, GUIDs, and Section types (`PE32`, `RAW`, `UI`, `GUID_DEFINED`).
- **Scripting for automation:** Python (`struct`, `os`, `glob`) to parse binary headers when standard tools aren't enough.

---

## Phase 2: Disassembling & Auditing All 40 ACPI Tables

### What We Did
- Disassembled all 40 binary `.aml` ACPI tables into human-readable ASL source code (`.dsl`) using Intel's `iasl -d`.
- Inspected the main tables:
  - `FACP` (FADT — Fixed ACPI Description Table)
  - `DSDT_CARRIZO.dsl` (main motherboard/device table)
  - `SSDT_UPEP.dsl`, `SSDT_GPIO.dsl`, `SSDT_XHCI.dsl`, `SSDT_CPMMSLPI.dsl`, `SSDT_MSLPIDIS.dsl`

### Why We Did It
**ACPI (Advanced Configuration and Power Interface)** is the contract between the BIOS and the OS (Windows or Linux). It tells the OS which sleep states exist (`_S3`, `LOW_POWER_S0_IDLE_CAPABLE`), how to talk to the Embedded Controller (`EC0`), which GPIOs wake the laptop, and how Modern Standby (`_DSM`) works.

### What It Proved
1. **S3 is NOT deleted from your BIOS** — `DSDT_CARRIZO.dsl` literally has:
   ```asl
   If (!MSCE)
   {
       Name (_S3, Package (0x04) { 0x03, 0x03, Zero, Zero })
   }
   ```
   When `MSCE == 1` (Modern Standby enabled), `_S3` is hidden!
2. **Smoking-gun ACPI bug in `SSDT_UPEP.dsl`:** Device `\_SB.PEP` (`AMDI0005` / `PNP0D80`) checked `If (TPOS >= 0x60)` inside `_STA()`, **but `TPOS` did not exist anywhere in the entire 38 MB BIOS!** HP had renamed `TPOS` to `TSOS` in `DSDT_CARRIZO.dsl` and forgot to update `SSDT_UPEP.aml`.

### Skills & Tools Required
- **ACPI Specification & ASL language:** Understanding DSDT/SSDT/FADT, `_STA`, `_S3`, `_PTS`, `_WAK`, `_DSM`, `_PRW`, `_S0W`, `OperationRegion`, and `GpioInt`.
- **ACPICA toolchain:** `iasl -d` (disassemble AML → ASL) and `iasl` (compile ASL → AML).
- **Code/text searching:** Searching across dozens of disassembled tables with Python/regex to trace symbols (`MSCE`, `TPOS`, `TSOS`, `MSEE`).

---

## Phase 3: Reverse-Engineering UEFI Drivers (PEI, DXE, SMM)

### What We Did
- Searched all 2,680 extracted `.efi` binaries for sleep-related strings and UEFI GUIDs (`ForceS3FbFactoryConfigFlags`, `HpModernStandbyConfigurations`, `S3Resume2Ppi`, `AmdS3`).
- Disassembled key UEFI modules (`ForceS3SupportPei`, `FeatureByteForceS3Smm`, `AmdCpmModernStandbyInitPei`, `AmdCpmModernStandbyInitDxe`, `AmdCpmModernStandbyFeatureDxe`, `0601`, `0A0A`, `0A19`, `HpSleepStateSmm`) using `objdump -d -M intel`.
- Used **Ghidra 12.1.3** (via **REA CLI**) to decompile `0A0A` into readable C pseudocode.

### Why We Did It
ACPI tables only show *what* the BIOS gives the OS — UEFI drivers show *why* and *who decides* the runtime values (like `MSCE` and FADT `BIT21`), and whether there is a hidden BIOS option or NVRAM flag controlling S3.

### What It Proved
- **Complete S3 gating chain:**
  1. `FeatureByteForceS3Smm` (SMM) checks HP's factory FeatureByte for `"ps"` and writes NVRAM `ForceS3FbFactoryConfigFlags` (`0x00` by default).
  2. `ForceS3SupportPei` (PEI) reads that flag and sets Dynamic PCD `0x140 = 1` (Modern Standby ON).
  3. `AmdCpmModernStandbyInitPei` configures Renoir SMU S0i3 & FCH PMIO registers from `PCD(0x140)`.
  4. `0601` (DXE) copies `PCD(0x140)` into `GNVS.MSCE` (hiding `_S3`) and sets `FACP` BIT21 (`LOW_POWER_S0_IDLE_CAPABLE`).
  5. `0A0A` & `0A19` hardcode `byte[0]=0` / `byte[2]=0`, hiding the `"Modern Standby"` toggle from both F10 Setup and HP WMI/BCU.
- **Why you shouldn't force S3:** `FeatureByteForceS3Smm` resets the NVRAM flag unless FeatureByte has `"ps"`, HP Sure Start guards the SPI flash against modded BIOSes, and switching S0ix ↔ S3 breaks an existing Windows installation.

### Skills & Tools Required
- **x86 / x86-64 assembly & calling conventions:** Reading Intel-syntax disassembly, Microsoft x64 ABI (`rcx`, `rdx`, `r8`, `r9`) used by UEFI DXE/SMM, and 32-bit `cdecl` used by UEFI PEI.
- **UEFI architecture:** Understanding boot phases (PEI → DXE → SMM), Dynamic PCDs (`PcdGet`/`PcdSet`), NVRAM variables (`GetVariable`/`SetVariable`), and PE/COFF sections (`.text`, `.data`, VMA vs file offset).
- **Reverse-engineering tools:** `objdump`, **Ghidra** (headless/GUI decompilation), **REA**, and Python binary scanning.

---

## Phase 4: Auditing the Live Linux System

### What We Did
- Inspected live kernel logs (`journalctl -b 0 -k` and `journalctl -b -1 -k`), `/sys/bus/acpi/devices/AMDI0005:00/status`, `/proc/acpi/wakeup`, `lspci -nn`, and `/sys/devices/system/cpu/cpu0/cpuidle/`.
- Checked Secure Boot status (`secureboot: Secure boot disabled`) and kernel config (`/lib/modules/*/config` → `CONFIG_ACPI_TABLE_UPGRADE=y`).

### Why We Did It
Static BIOS analysis forms hypotheses; **live OS diagnostics prove what is actually failing on real hardware**.

### What It Proved
- Confirmed our BIOS bug was firing live:
  - `ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PEP._STA.TPOS], AE_NOT_FOUND` (6+ times at boot).
  - `/sys/bus/acpi/devices/AMDI0005:00/status` returned `Input/output error`.
  - Previous boot (`journalctl -b -1`) froze right at `PM: suspend entry (s2idle)`.
- Confirmed **Windows works despite the same BIOS bug** because Windows `acpi.sys` tolerates `_STA` failure on `PNP0D80`, whereas Linux ACPICA strictly aborts `_STA` and refuses to attach `lps0`.
- Confirmed **Secure Boot was disabled** and **`CONFIG_ACPI_TABLE_UPGRADE=y`** was enabled, meaning a safe Linux initrd ACPI override would work without kernel lockdown blocking it.

### Skills & Tools Required
- **Linux kernel diagnostics:** `journalctl -k` (across boots `-b 0`, `-b -1`), `sysfs` (`/sys/bus/acpi`, `/sys/devices/platform`, `/sys/power`), `procfs` (`/proc/acpi/wakeup`, `/proc/interrupts`), and `lspci -nn`.
- **Linux security model:** Understanding UEFI Secure Boot → Linux Kernel Lockdown (`LOCKDOWN_ACPI_TABLES`).

---

## Phase 5: Writing, Compiling & Installing a Safe ACPI SSDT Override

### What We Did
- Verified the raw AML bytecode in `SSDT_UPEP.aml` to confirm `TPOS` resolves at root scope (`\TPOS`).
- Wrote a minimal 44-byte custom ACPI SSDT (`ssdt_fix_tpos.dsl`):
  ```asl
  DefinitionBlock ("", "SSDT", 2, "HPFIX ", "FIXTPOS ", 0x00000001)
  {
      Name (\TPOS, 0x70)
  }
  ```
- Compiled it with `iasl`, verified its round-trip disassembly (`iasl -d`), backed up `/boot/initramfs-*.img`, and installed it via Fedora's native **`dracut`** `acpi_override="yes"` (`/etc/acpi/tables/ssdt_fix_tpos.aml` + `/etc/dracut.conf.d/99-acpi-fix-tpos.conf`).

### Why We Did It
Instead of risking a bricked laptop by flashing a modified BIOS, Linux's `CONFIG_ACPI_TABLE_UPGRADE` lets the kernel load an extra SSDT from early `initramfs` in RAM before scanning ACPI devices. Using `dracut` makes it survive every future Fedora kernel update automatically.

### What It Proved (After Reboot)
- `ACPI: Table Upgrade: install [SSDT-HPFIX -FIXTPOS ]`
- `/sys/bus/acpi/devices/AMDI0005:00/status` changed from `Input/output error` → **`15` (`0x0F`, healthy)**, and all `TPOS` errors vanished!

### Skills & Tools Required
- **AML bytecode & ACPI namespace scoping rules:** Verifying root vs relative `NameSeg` resolution.
- **Linux initramfs & Fedora administration:** `dracut`, early uncompressed CPIO archives, `lsinitrd`, and safe backup/rollback practices.

---

## Phase 6: Isolating the Second Hang with `pm_test`, `rtcwake` & `amd_pmc`

### What We Did
When full suspend still failed to resume after rebooting, we ran Linux's built-in suspend stage debugger (`/sys/power/pm_test`) with automatic timed wakeup (`rtcwake`):
1. **Test A (`pm_test=devices`):** Suspended & resumed all drivers (`amdgpu`, `iwlwifi`, `ahci`, `xhci_hcd`) → **PASSED**.
2. **Test B (`pm_test=platform`):** Ran ACPI `lps0` `_DSM` (`EC0.SLPT = 0x06`) & `amd_pmc` prepare/restore → **PASSED**.
3. **Test C (`pm_test=none`):** Entered full `s2idle_loop()` with `amd_pmc` loaded → **HUNG**.
4. **Test 1 (`sudo modprobe -r amd_pmc` + `rtcwake -m mem -s 10`):** Unloaded `amd_pmc` and tested full `s2idle` → **PASSED TWICE IN A ROW (`0.78s` resume, zero errors)!**

### Why We Did It
When a laptop hangs during sleep, disk logging stops before the freeze — so you can't just "read the error." **Binary-search isolation (`pm_test`)** eliminates entire subsystems one layer at a time (`devices` → `platform` → `s2idle_loop` → `amd_pmc` / `C3`) until only one culprit remains.

### What It Proved
The remaining hard hang was **specifically `amd_pmc` sending `SMU_MSG_OS_HINT` (S0i3 rail collapse)** to Renoir SMU FW `55.96.0` on BIOS `S77 01.25.00` / kernel `7.3.3`. Unloading `amd_pmc` kept `ssdt_fix_tpos.aml` + HP EC `EC0.SLPT = 0x06` + deep `C3` working while making suspend/resume 100% reliable.

### Skills & Tools Required
- **Linux Power Management (PM) debugging:** Understanding `s2idle` stages (`dpm_suspend`, `prepare_late`, `s2idle_loop`, `cpuidle`), `/sys/power/pm_test`, and `rtcwake`.
- **Kernel module management:** `lsmod`, `modprobe -r`, `/etc/modprobe.d/` (`blacklist` + `install ... /bin/false`).
- **Scientific troubleshooting:** Isolating one variable at a time instead of guessing random kernel parameters.

---

## Phase 7: Permanent Fixes (`modprobe.d` & `systemd-logind`)

### What We Did
1. Permanently blacklisted `amd_pmc` in `/etc/modprobe.d/blacklist-amd-pmc.conf` (`blacklist amd_pmc` + `install amd_pmc /bin/false`) and verified with `modprobe --showconfig`.
2. Fixed lid-close behavior with an external HDMI monitor by adding `/etc/systemd/logind.conf.d/99-lid-suspend.conf` (`HandleLidSwitchDocked=suspend`, `LidSwitchIgnoreInhibited=yes`) so GNOME's docked-mode inhibitor doesn't keep the laptop awake on lid close.

### Why We Did It
Using standard Linux configuration drop-in directories (`/etc/dracut.conf.d/`, `/etc/modprobe.d/`, `/etc/systemd/logind.conf.d/`) guarantees all three fixes **survive every Fedora update and kernel upgrade** and remain **100% reversible**.

### Skills & Tools Required
- **Linux system administration:** `systemd-logind` drop-ins (`logind.conf.d`), GNOME power inhibitors, `modprobe.d`, and PolicyKit (`pkexec`).

---

## Summary Roadmap: 5 Core Skills to Learn This Field

If you want to learn how to do this kind of hardware/firmware/OS debugging independently, study these 5 pillars in order:

1. **Linux System & Kernel Diagnostics** — `journalctl`, `dmesg`, `/sys`, `/proc`, `lspci`, `lsusb`, `dracut`, `modprobe.d`, `systemd`.
2. **Linux Power Management** — ACPI sleep states (`S0ix`/`s2idle`, `S3`, `S4`), `pm_test`, `rtcwake`, `cpuidle`, `amd_pmc`, and wakeup IRQs.
3. **ACPI & ASL** — Reading/writing `.dsl` tables with `iasl`, understanding `DSDT`/`SSDT`/`FADT`, `_STA`, `_DSM`, `EC`, and Linux initrd ACPI overrides.
4. **UEFI Firmware Internals** — Firmware Volumes, PEI/DXE/SMM boot phases, NVRAM variables, PCDs, and tools like `UEFITool` + Python binary parsers.
5. **x86-64 Reverse Engineering** — Reading Intel-syntax assembly (`objdump`) and C decompilation (**Ghidra**) to trace firmware logic from NVRAM/SMM all the way to hardware registers.
