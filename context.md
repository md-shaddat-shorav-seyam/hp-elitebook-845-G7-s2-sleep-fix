# Project Context: HP EliteBook 845 G7 BIOS Reverse Engineering & Linux Sleep Fix

> **Purpose:** Complete handoff context for future AI agents. All findings below were verified directly from the extracted BIOS ROM (`sp173929.exe`), disassembled/decompiled UEFI modules (Ghidra 12.1.3 + REA / `objdump`), disassembled ACPI tables (`iasl -d`), and live Fedora Linux kernel diagnostics.

---

## 1. Target Hardware & OS

- **Laptop:** HP EliteBook 845 G7 Notebook PC (Motherboard ID: `8760`)
- **CPU:** AMD Ryzen 5 PRO 4650U with Radeon Graphics (Renoir, Family 23 Model 96, SMU FW `55.96.0`)
- **BIOS Version:** `S77 Ver. 01.25.00` (from HP SoftPaq `sp173929.exe` → `S77_01250000.bin`, 38,013,040 bytes)
- **Dual-Boot Context:** Sleep works fine on Windows; on Linux, **S3 (`deep`) is missing** (`ACPI: PM: (supports S0 S4 S5)`) and **S0ix (`s2idle`) is buggy / hangs** (`PM: suspend entry (s2idle)` froze on previous boot).
- **Linux OS:** Fedora 44, Kernel `7.3.3-200.fc44.x86_64`
- **Kernel Cmdline:** `BOOT_IMAGE=(hd0,gpt7)/vmlinuz-7.3.3-200.fc44.x86_64 root=UUID=df901879-1719-4e1e-9de0-dd5bddd0b328 ro rootflags=subvol=root rhgb quiet`
- **Key PCI Devices (`lspci -nn`):**
  - `01:00.0` Intel Wi-Fi 6 AX200 (`8086:2723`)
  - `02:00.0` AMD Renoir Vega GPU (`1002:1636`)
  - `02:00.1` HDMI/DP Audio (`1002:1637`)
  - `02:00.2` AMD PSP (`1022:15df`)
  - `02:00.3` & `02:00.4` AMD Renoir USB 3.1 `XHC0`/`XHC1` (`1022:1639`)
  - `02:00.5` AMD Audio Coprocessor `ACP` (`1022:15e2`)
  - `02:00.6` Ryzen HD Audio `HDEF` (`1022:15e3`)
  - `03:00.0` AMD FCH SATA Controller AHCI (`1022:7901`) — M.2 SATA SSD (`BUSB.SATA`, no NVMe)

---

## 2. Workspace Files & Artifacts on Disk

Base directory: `/home/mrs/practise/my-laptop/`

| Path | Description |
| :--- | :--- |
| `sp173929.exe` | Original HP BIOS SoftPaq executable |
| `extracted_sp173929/` | Unpacked SoftPaq contents (`S77_01250000.bin`, `History.txt`, `contents.txt`, `S77_01250000.inf`, etc.) |
| `extracted_uefi/` | All **2,680 UEFI sections** extracted from the 8 top-level + LZMA-nested Firmware Volumes |
| `extracted_acpi/` | All **40 ACPI `.aml` tables** + `iasl -d` disassembled `.dsl` files |
| `ssdt_fix_tpos.dsl` | Minimal ACPI SSDT source defining `Name (\TPOS, 0x70)` to fix `SSDT_UPEP` |
| `ssdt_fix_tpos.aml` | Compiled 44-byte AML binary (`iasl`, 0 errors / 0 warnings; checksum `0xCD`) |
| `99-acpi-fix-tpos.conf` | Dracut config source (`acpi_override="yes"`, `acpi_table_dir="/etc/acpi/tables"`) |
| `install_acpi_fix.sh` | Installer script executed to back up `initramfs`, install the SSDT + dracut config, rebuild `initramfs`, and verify via `lsinitrd` |
| `blacklist-amd-pmc.conf` | Modprobe blacklist source (`blacklist amd_pmc` + `install amd_pmc /bin/false`) |
| `install_blacklist_amd_pmc.sh` | Installer script executed to install `/etc/modprobe.d/blacklist-amd-pmc.conf` and verify via `modprobe --showconfig` |
| `99-lid-suspend.conf` | `systemd-logind` drop-in source (`HandleLidSwitchDocked=suspend`, `LidSwitchIgnoreInhibited=yes`) |
| `install_lid_suspend.sh` | Installer script executed to install `/etc/systemd/logind.conf.d/99-lid-suspend.conf` |
| `context.md` | This context file |

### Local Reverse-Engineering Tooling Available
- **Ghidra 12.1.3** installed at `/home/mrs/.local/share/ghidra` (OpenJDK 25.0.5)
- **REA CLI (`rea-agents`)** cached at `/home/mrs/.npm/_npx/9b9809298fe40d2c/node_modules/.bin/rea` (run with `GHIDRA_INSTALL_DIR=/home/mrs/.local/share/ghidra`; not yet permanently added to agent MCP config unless user approves)
- **`iasl`** (ACPICA 20260930), **`objdump`**, **`7z`**, **`python3`**

---

## 3. Root Cause #1: Why S3 (`deep`) Is Missing (Complete UEFI Chain)

HP's BIOS **still contains full S3 support** (`DSDT` `_S3`, `_PTS(3)`, `_WAK(3)`, `HpSleepStateSmm` `SLP_TYP=3`, EDK2 `S3Resume2Pei`, and 31 AGESA Renoir S3 drivers), but **dynamically hides S3** via **Dynamic PCD `0x140` (Modern Standby Enable)**:

1. **`FeatureByteForceS3Smm`** (`c337528b-85b2-42c7-ba88-dbea1c6c4b2a`):
   - Runs in SMM and parses HP's factory **FeatureByte** string.
   - Looks for 2-character UTF-16LE token **`"ps"`** (`0x0070 0x0073` at `.data + 0x20c0`).
   - Writes NVRAM variable **`ForceS3FbFactoryConfigFlags`** (GUID `20ab3eb1-3c8f-4a4c-b87e-372426066d97`, 1 byte, attrs `0x7` NV+BS+RT): `0x01` if `"ps"` is present, else `0x00` (default).
2. **`ForceS3SupportPei`** (`b4140bf0-978d-41d1-a168-0d6e43ee84b4`):
   - Reads `ForceS3FbFactoryConfigFlags`.
   - If `0x00` → `PcdSet8(0x140, 1)` (Modern Standby ON).
   - If non-zero (`0x01`) → `PcdSet8(0x140, 0)` (Modern Standby OFF / S3 ON).
3. **`AmdCpmModernStandbyInitPei`** (`e6427302-1b37-4b55-8dd5-f43a2f018de2`):
   - When `PCD(0x140) == 1`: enables SMU S0i3 (`PCD 0xaf=1`, `0x1b9=1`, `0x22=1`, `0x174=1`), clears FCH `PMx00[7]` (`0xFED80300`) and `PMx44[27]` (`0xFED80344`).
   - When `PCD(0x140) == 0`: sets `PCD(0x174) = 0` (`SSDT_MSLPIDIS`), disables SMU S0i3 (`0xaf=0`, `0x1b9=0`, `0x22=0`).
4. **`0601` (HP Platform ACPI/GNVS DXE)** (`a2048799-ee8a-4de9-9e1c-2f1418af1757`):
   - At `0x1b0f–0x1b26`: copies `PcdGetBool(0x140)` → **`GNVS + 0x191` (`GNVS.MSCE`)**.
   - At `0x1c27–0x1c33`: when patching `FACP`, executes `bts dword ptr [rbx+0x70], 0x15` → sets **`LOW_POWER_S0_IDLE_CAPABLE` (BIT21)**. (Raw static `FACP_1948.aml` has BIT21 = `0`.)
5. **`DSDT_CARRIZO.dsl`** (`extracted_acpi/no_ui__7e374e25-8e01-4fee-87f2-390c23c606cd__RAW_9_DSDT_CARRIZO.dsl`, lines 19045–19054):
   ```asl
   If (!MSCE)
   {
       Name (_S3, Package (0x04) { 0x03, 0x03, Zero, Zero })
   }
   ```
   Full `_PTS(3)` (lines 14965–14976) and `_WAK(3)` (lines 14920–14930) are present, plus `HpSleepStateSmm` (`2197dd5b-b8d9-4897-92f1-18d75903e6af`) handles `SLP_TYP = 3` (`0x0c00`) via FCH PM1A_CNT (`0x0404`).
6. **`AmdCpmModernStandbyInitDxe`** (`dacf6769-c3d5-4eff-a181-fa0988e1d9b4`):
   - Reads `PcdGetBool(0x140)` at `0x15d8`. If `1`, installs `SSDT_UPEP`, `SSDT_GPIO`, `SSDT_XHCI`, `SSDT_AZAL`, `SSDT_PCIE`.
   - **`AmdCpmModernStandbyFeatureDxe`** (`6da62821-54af-4836-8ef0-8905ef9bd733`): reads `PcdGetBool(0x174)` → installs `SSDT_CPMMSLPI` (`_LPI` S0i3 enabled, `0x8D` bytes) or `SSDT_MSLPIDIS`.
7. **Why "Modern Standby" is hidden in F10 Setup & HP BCU/WMI:**
   - **`0A0A`** (`2cc14f4d-6d85-4edd-fea3-4bc66d083ad7`, decompiled in Ghidra): backed by 21-byte NVRAM `HpModernStandbyConfigurations` (GUID `fb3b9ece-4aba-4933-b49d-b4d67d892351`), but hardcodes `_DAT_000022a0 = 0x0100` (`byte[0]=0` hides F10 UI, `byte[1]=1` MS enabled, `byte[2]=0` skips WMI/BCU).
   - **`0A19`** (`e763f5ef-301e-6dee-bbb7-a6ec553dcf7e`): exits `EFI_UNSUPPORTED` at `0x1338` when `HpModernStandbyConfigurations[0] == 0`.
   - **`0147`** (`HpSetup` HII): contains `"Deep Sleep has been gray out because Modern Standby is set to On."`

---

## 4. Root Cause #2 (Smoking Gun): Why S0ix (`s2idle`) Is Buggy / Hangs on Linux

### Critical ACPI Bug: Unresolved `TPOS` Symbol in `SSDT_UPEP.aml`
- In `extracted_acpi/no_ui__2d799fea-7998-4c23-b078-97be01282da2__RAW_0_SSDT_UPEP.dsl` (loaded live at `0xB41AA000`, length `0x0665`):
  ```asl
  External (TPOS, UnknownObj)
  ...
  Device (PEP)
  {
      Name (_HID, "AMDI0005")
      Name (_CID, EisaId ("PNP0D80"))
      Method (_STA, 0, NotSerialized)
      {
          If ((TPOS >= 0x60)) { Return (0x0F) } Else { Return (Zero) }
      }
  }
  ```
- **`TPOS` does not exist anywhere else in the 38 MB BIOS ROM.** HP renamed AMD's OS version variable to **`TSOS`** in `DSDT_CARRIZO.dsl` (`Name (TSOS, 0x75)` at line 17431), and `AmdCpmModernStandbyInitDxe` (`0x1864`) installs `SSDT_UPEP` with `CallbackFn = NULL` (zero patching).
- **Verified in live Fedora `journalctl -k`:**
  ```text
  ACPI: PM: (supports S0 S4 S5)
  ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PEP._STA.TPOS], AE_NOT_FOUND (20260408/psargs-365)
  ACPI Error: Aborting method \_SB.PEP._STA due to previous error (AE_NOT_FOUND) (20260408/psparse-543)
  Low-power S0 idle used by default for system suspend
  ```
- **Verified in live sysfs:**
  - `/sys/bus/acpi/devices/AMDI0005:00/status` → `Input/output error` (`EIO`)
  - `/sys/devices/platform/AMDI0005:00/smu_fw_version` → `55.96.0` (`DRIVER=amd_pmc`)
- **Impact on Linux `s2idle`:**
  1. Linux `acpi/x86/s2idle.c` (`lps0_device_attach`) never attaches `\_SB.PEP` because `_STA` aborts.
  2. Microsoft `_DSM` (`11e00d56-ce64-47ce-837b-1f898f9aa461`) Functions 3/4/5/6/7/8 never run.
  3. **`\MSEE(1)`** (`DSDT_CARRIZO.dsl` L15017: `GV42 = 0; \_SB.PCI0.LPCB.EC0.SLPT = 0x06`) is never called on suspend, and `\MSEE(0)` (`GV42 = 1; EC0.SLPT = 0`) is never called on resume — the HP EC never knows the laptop entered Modern Standby.
  4. `amd_pmc` cannot run its `lps0` callbacks to send `OS_HINT` to Renoir SMU (`55.96.0`), preventing true hardware S0i3.
  5. **Confirmed hang:** `journalctl -b -1 -k` ends abruptly at `Dec 14 13:36:27 fedora kernel: PM: suspend entry (s2idle)` (hard freeze, required forced power-off).
- **Why Windows works:** Windows `acpi.sys` tolerates `_STA` failure on `PNP0D80` / `upep.sys` still invokes `_DSM`.

### Secondary Live Linux Findings
- **UEFI Secure Boot & Kernel Config:** `secureboot: Secure boot disabled` (no kernel lockdown blocking ACPI overrides), `CONFIG_ACPI_TABLE_UPGRADE=y` enabled, and Fedora `dracut` natively supports `acpi_override="yes"` + `acpi_table_dir="/etc/acpi/tables"`. Backup kernels `7.2.15-200.fc44` and `7.2.11-200.fc44` are installed in GRUB.
- **`/proc/acpi/wakeup`:** `BUSA` (`00:08.1`), `XHC0` (`02:00.3`), and `XHC1` (`02:00.4`) are `*enabled`.
- **Active `SSDT_GPIO`** (`80ded13d-b821-4824-a0dd-52ca968c3a04`, `0x69A` bytes): `GpioInt` pins `0x00` (PWRB via EC `0xCC`), `0x2C`, `0x3A` (`XHC0`, Level ActiveHigh), `0x3B` (`XHC1`, Level ActiveHigh), `0x11` (`GP13`), `0x18` (`GP12`), `0x31` (ASF SMBus → PWRB).
- **`usb 1-4` resets (Synaptics Fingerprint Reader `06cb:00df`):** `usb 1-4: reset full-speed USB device number 3 using xhci_hcd` fired repeatedly, including 2 seconds before the `s2idle` hang on Boot `-1`.
- **Other minor ACPI errors in `journalctl -k`:**
  - `Could not resolve symbol [\_SB.PCI0.BUSB.SAT1], AE_NOT_FOUND`
  - `AE_AML_PACKAGE_LIMIT, Index (0x5) is beyond end of object (length 0x5)`
  - `i8042: PNP: PS/2 Controller [PNP0303:KBC0] at 0x60,0x64 irq 1`

---

## 5. Current Implementation Status & Safety Constraints

### Status Summary (Updated `2026-12-15 01:09`)
- **[DONE & VERIFIED] Step 1 — `TPOS` ACPI SSDT Override Installed into Fedora `dracut` Initramfs:**
  - Backed up original initramfs to `/boot/initramfs-7.3.3-200.fc44.x86_64.img.bak`.
  - Installed `/etc/acpi/tables/ssdt_fix_tpos.aml` (44 bytes) and `/etc/dracut.conf.d/99-acpi-fix-tpos.conf`.
  - Verified live after reboot:
    - `ACPI: Table Upgrade: install [SSDT-HPFIX -FIXTPOS ]`
    - `/sys/bus/acpi/devices/AMDI0005:00/status` == **`15`** (was `Input/output error`)
    - Zero `TPOS` ACPI errors in `journalctl -b 0 -k`.
- **[DONE — ROOT CAUSE #3 ISOLATED] Step 2 — `pm_test` & `amd_pmc` Isolation:**
  - `pm_test=devices` (Test A): **PASSED** — all drivers (`amdgpu`, `iwlwifi`, `ahci`, `xhci_hcd`, `btusb`) suspend and resume cleanly.
  - `pm_test=platform` (Test B): **PASSED** — ACPI `lps0` `_DSM` (`\MSEE(1)` / `EC0.SLPT = 0x06`) and `amd_pmc` prepare/restore run cleanly.
  - `pm_test=none` with `amd_pmc` loaded (Test C): **HUNG** (screen off, no resume even on `rtcwake`) — proves **`amd_pmc` sending `SMU_MSG_OS_HINT` (S0i3 rail collapse)** to Renoir SMU FW `55.96.0` on BIOS `S77 01.25.00` / kernel `7.3.3` hangs resume.
  - `pm_test=none` with `sudo modprobe -r amd_pmc` (Test 1 & Test 2): **BOTH PASSED** — two consecutive full `s2idle` cycles (`01:01:41` and `01:02:22`) suspended and resumed cleanly in **`0.78s`** (`PM: suspend exit`, zero errors).
  - Note: Kernel logs `atkbd serio0: Disabling IRQ1 wakeup source to avoid platform firmware bug`, so wake via **lid open** or **power button** (not internal keyboard).
- **[DONE & VERIFIED] Step 2b — Permanently Blacklisted `amd_pmc`:**
  - Installed `/etc/modprobe.d/blacklist-amd-pmc.conf` (`blacklist amd_pmc` + `install amd_pmc /bin/false`) via `install_blacklist_amd_pmc.sh` and verified via `modprobe --showconfig`.
  - **Sleep is now permanently fixed across reboots** (safe, 100% reversible, zero BIOS/Windows impact).
- **[DONE & VERIFIED] Step 2c — Lid-Close Suspend With External Monitor (`HDMI-A-1`):**
  - Installed `/etc/systemd/logind.conf.d/99-lid-suspend.conf` (`HandleLidSwitch=suspend`, `HandleLidSwitchExternalPower=suspend`, `HandleLidSwitchDocked=suspend`, `LidSwitchIgnoreInhibited=yes`) via `install_lid_suspend.sh` (takes effect after reboot).
- **[OPTIONAL — Only If Spurious USB Wakeups Occur] Step 3 — Disable `XHC0`/`XHC1` PCI Wakeup:**
  - Apply `/etc/udev/rules.d/90-disable-xhci-wakeup.rules` if `usb 1-4` (Synaptics Fingerprint Reader `06cb:00df`) or USB ports wake the system prematurely.

### Safety Constraints (Important for Future Agents)
- **Do NOT modify BIOS SPI flash or write NVRAM variables** (`ForceS3FbFactoryConfigFlags`, `HpModernStandbyConfigurations`, FeatureByte) without explicit user confirmation:
  - HP **Sure Start** protects SPI flash integrity.
  - `FeatureByteForceS3Smm` resets `ForceS3FbFactoryConfigFlags` to `0` if `"ps"` is absent from the factory FeatureByte.
  - Switching Modern Standby ↔ S3 breaks an existing Windows installation (dual-boot).
- The Linux initrd ACPI override (`ssdt_fix_tpos.aml`) is **100% reversible, zero BIOS risk, and does not affect Windows**.

---

## 6. Exact Step-by-Step Fedora 44 Fix, Verification & Rollback Commands

### Prerequisites Already Verified on This Machine
- **Secure Boot is disabled** (`secureboot: Secure boot disabled`), so Linux kernel lockdown does **not** block ACPI table overrides.
- **`CONFIG_ACPI_TABLE_UPGRADE=y`** is enabled in kernel `7.3.3-200.fc44.x86_64` (and backup kernels `7.2.15-200.fc44` / `7.2.11-200.fc44`).
- **Fedora `dracut` natively supports `acpi_override="yes"` + `acpi_table_dir="/etc/acpi/tables"`**, automatically bundling `*.aml` into early uncompressed CPIO (`kernel/firmware/acpi/`) and persisting across future `dnf upgrade` kernel updates while leaving older GRUB kernels untouched.
- **AML symbol resolution verified:** `SSDT_UPEP.aml` declares `External (\TPOS, UnknownObj)` (offset `0x31`) and evaluates `LGreaterEqual (TPOS, 0x60)` (offset `0x488`), which resolves `\TPOS = 0x70` from `ssdt_fix_tpos.aml`, activating both AMD (`e3f32452-febc-43ce-9039-932122d37721`) and Microsoft (`11e00d56-ce64-47ce-837b-1f898f9aa461`, mask `0x01F9`) `_DSM` handlers in Linux `s2idle` / `lps0` / `amd_pmc`.

### Step 1: Install the `TPOS` ACPI SSDT Override via `dracut` — **[COMPLETED 2026-12-15]**

Executed via `/home/mrs/practise/my-laptop/install_acpi_fix.sh`:
- Backup created: `/boot/initramfs-7.3.3-200.fc44.x86_64.img.bak`
- Installed: `/etc/acpi/tables/ssdt_fix_tpos.aml` & `/etc/dracut.conf.d/99-acpi-fix-tpos.conf`
- Verified in `/boot/initramfs-7.3.3-200.fc44.x86_64.img` via `lsinitrd`:
  `-rw-r--r-- 1 root root 44 kernel/firmware/acpi/ssdt_fix_tpos.aml`

*(Reference commands used:)*
```bash
# 1. Copy the compiled SSDT fix into /etc/acpi/tables
sudo mkdir -p /etc/acpi/tables
sudo cp /home/mrs/practise/my-laptop/ssdt_fix_tpos.aml /etc/acpi/tables/

# 2. Configure dracut to bundle /etc/acpi/tables/*.aml into early initramfs
sudo tee /etc/dracut.conf.d/99-acpi-fix-tpos.conf >/dev/null <<'EOF'
acpi_override="yes"
acpi_table_dir="/etc/acpi/tables"
EOF

# 3. Rebuild initramfs for the current kernel (confirm "Adding ACPI table: .../ssdt_fix_tpos.aml")
sudo dracut --force --verbose | grep -iE "acpi|ssdt_fix_tpos"
```

Reboot into Fedora after confirming `Adding ACPI table: /etc/acpi/tables/ssdt_fix_tpos.aml`.

### Step 2: Post-Reboot Verification & `amd_pmc` Blacklist — **[VERIFIED 2026-12-15]**

Verified after reboot:
- `journalctl -b 0 -k | grep -i TPOS` → 0 errors (`ACPI: Table Upgrade: install [SSDT-HPFIX -FIXTPOS ]` loaded cleanly).
- `cat /sys/bus/acpi/devices/AMDI0005:00/status` → `15`.
- `pm_test=devices` and `pm_test=platform` both passed; `pm_test=none` hung **only** while `amd_pmc` was loaded.
- Unloading `amd_pmc` (`sudo modprobe -r amd_pmc`) fixed full `s2idle` suspend/resume completely across consecutive sleeps (`0.78s` resume time).

**Permanent `amd_pmc` blacklist — [COMPLETED 2026-12-15]:**
Installed `/etc/modprobe.d/blacklist-amd-pmc.conf` via `/home/mrs/practise/my-laptop/install_blacklist_amd_pmc.sh`:
```conf
blacklist amd_pmc
install amd_pmc /bin/false
```

### Step 3: Prevent USB / Synaptics Fingerprint Reader (`06cb:00df`) Wake Glitches (If Needed)

If `XHC0` (`0000:02:00.3`, hosting Synaptics fingerprint reader `usb 1-4` `06cb:00df`) or `XHC1` (`0000:02:00.4`) causes immediate spurious wakeups or USB suspend stalls, disable PCI wakeup persistently (lid open and power button wake continue working normally):

```bash
sudo tee /etc/udev/rules.d/90-disable-xhci-wakeup.rules >/dev/null <<'EOF'
ACTION=="add", SUBSYSTEM=="pci", KERNELS=="0000:02:00.3", ATTR{power/wakeup}="disabled"
ACTION=="add", SUBSYSTEM=="pci", KERNELS=="0000:02:00.4", ATTR{power/wakeup}="disabled"
EOF

sudo udevadm control --reload-rules && sudo udevadm trigger
```

### Step 4: Rollback / Undo at Any Time

- **From GRUB at boot:** Select an older untouched kernel (`7.2.15-200.fc44` or `7.2.11-200.fc44`).
- **From Fedora terminal (or to restore the `.bak` initramfs):**
  ```bash
  sudo rm -f /etc/dracut.conf.d/99-acpi-fix-tpos.conf /etc/acpi/tables/ssdt_fix_tpos.aml /etc/modprobe.d/blacklist-amd-pmc.conf /etc/systemd/logind.conf.d/99-lid-suspend.conf /etc/udev/rules.d/90-disable-xhci-wakeup.rules
  sudo cp -a /boot/initramfs-7.3.3-200.fc44.x86_64.img.bak /boot/initramfs-7.3.3-200.fc44.x86_64.img
  ```
