# hp-elitebook-845-G7-s2-sleep-fix

Fix for broken Linux sleep (`s2idle` black-screen / resume hang & missing `S3`) on the **HP EliteBook 845 G7** (AMD Ryzen 4000 / Renoir), backed by full UEFI & ACPI reverse engineering of HP BIOS **`S77 Ver. 01.25.00`** (`sp173929.exe`).

> **Safe & 100% Reversible:** Zero BIOS flashing, zero NVRAM/FeatureByte edits, zero HP Sure Start risk, and zero impact on Windows dual-boot. All fixes persist automatically across Linux kernel and OS updates.

---

## Tested Hardware & Environment

| Component | Details |
| :--- | :--- |
| **Laptop** | HP EliteBook 845 G7 Notebook PC (Board `8760`) |
| **CPU** | AMD Ryzen 5 PRO 4650U with Radeon Graphics (Renoir, SMU FW `55.96.0`) |
| **BIOS** | `S77 Ver. 01.25.00` (`sp173929.exe` / `S77_01250000.bin`) |
| **OS / Kernel** | Fedora 44 (`7.3.3-200.fc44.x86_64`, GNOME) — instructions also apply to Ubuntu/Debian/Arch |
| **Secure Boot** | Disabled *(required for Linux `initrd` ACPI table overrides)* |

---

## Symptoms

- `cat /sys/power/mem_sleep` only shows `[s2idle]` (legacy `S3` / `deep` is missing).
- Suspending turns the screen off, but the laptop **hangs and refuses to resume** (requiring a hard power-off).
- Kernel logs show repeated ACPI errors at boot:
  ```text
  ACPI: PM: (supports S0 S4 S5)
  ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PEP._STA.TPOS], AE_NOT_FOUND
  ACPI Error: Aborting method \_SB.PEP._STA due to previous error (AE_NOT_FOUND)
  Low-power S0 idle used by default for system suspend
  ```
- `/sys/bus/acpi/devices/AMDI0005:00/status` returns `Input/output error`.
- Sleep works fine on Windows, only failing on Linux.

---

## Root Causes (Reverse-Engineered From BIOS `S77 01.25.00`)

### 1. Why S3 (`deep`) Is Missing
HP's BIOS still contains full S3 support (`DSDT` `_S3`, `_PTS(3)`, `_WAK(3)`, `HpSleepStateSmm`, `S3Resume2Pei`, and 31 AGESA Renoir S3 drivers), but dynamically hides it via **Dynamic PCD `0x140` (Modern Standby Enable)**:

```mermaid
flowchart TD
    FB["HP Factory FeatureByte (SMM)"] -->|"Contains token 'ps'?"| SMM["FeatureByteForceS3Smm"]
    SMM -->|"No 'ps' (default): 0x00"| NV["NVRAM: ForceS3FbFactoryConfigFlags"]
    NV --> PEI["ForceS3SupportPei\nSets PCD 0x140 = 1"]
    PEI --> DXE["HP ACPI/GNVS DXE (0601)\nGNVS.MSCE = 1 (hides _S3)\nFACP |= BIT21 (LowPowerS0Idle)"]
    PEI --> MSDXE["AmdCpmModernStandbyInitDxe\nInstalls SSDT_UPEP (unpatched)"]
```

- The `"Modern Standby"` toggle is hardcoded hidden in both F10 BIOS Setup and HP WMI/BCU (`0A0A` / `0A19`).
- **Why you should NOT force S3 via BIOS mod / NVRAM edits:** `FeatureByteForceS3Smm` resets `ForceS3FbFactoryConfigFlags` back to `0x00` unless the factory FeatureByte contains `"ps"`, HP Sure Start guards SPI flash integrity, and switching Modern Standby ↔ S3 breaks an existing Windows dual-boot installation.

### 2. BIOS Bug in `SSDT_UPEP.aml`: Missing `TPOS` Symbol
In HP's `SSDT_UPEP.aml`, device `\_SB.PEP` (`_HID "AMDI0005"`, `_CID "PNP0D80"`) checks:
```asl
External (\TPOS, UnknownObj)
Method (_STA, 0, NotSerialized)
{
    If ((TPOS >= 0x60)) { Return (0x0F) } Else { Return (Zero) }
}
```
**`TPOS` does not exist anywhere else in the 38 MB BIOS ROM.** HP renamed AMD's OS version variable to **`TSOS`** in `DSDT_CARRIZO.aml`, but shipped `SSDT_UPEP.aml` unpatched (`CallbackFn = NULL`).
- **Windows** tolerates `_STA` failure on `PNP0D80` and still runs `_DSM`.
- **Linux** ACPICA strictly aborts `_STA` with `AE_NOT_FOUND`, leaving `AMDI0005:00` broken (`EIO`) so Linux's `s2idle`/`lps0` never calls Microsoft `_DSM` (`\MSEE(1)` → `EC0.SLPT = 0x06`) to notify the HP Embedded Controller.

### 3. `amd_pmc` SMU `OS_HINT` Resume Hang
After fixing `TPOS` (`AMDI0005:00/status` → `15`), `pm_test` isolation proved:
- `pm_test=devices`: **PASS** (all drivers `amdgpu`, `iwlwifi`, `ahci`, `xhci_hcd` suspend & resume cleanly)
- `pm_test=platform`: **PASS** (ACPI `lps0` `_DSM` + `EC0.SLPT = 0x06` run cleanly)
- `pm_test=none` with `amd_pmc` loaded: **HANG** (Renoir SMU `55.96.0` fails to resume after `SMU_MSG_OS_HINT` S0i3 rail collapse)
- `pm_test=none` with `amd_pmc` unloaded: **PASS** — consecutive full `s2idle` cycles suspend and resume cleanly in **~0.78s** with zero errors.

---

## Check If You Have This Exact Bug

Run these two commands before applying the fix:
```bash
journalctl -b 0 -k | grep -i TPOS
cat /sys/bus/acpi/devices/AMDI0005:00/status
```
If you see `Could not resolve symbol [\_SB.PEP._STA.TPOS], AE_NOT_FOUND` and `Input/output error`, this fix applies directly to your laptop.

---

## Prerequisites

1. **UEFI Secure Boot must be Disabled** in BIOS (otherwise Linux Kernel Lockdown blocks `initrd` ACPI table overrides). Verify with:
   ```bash
   journalctl -b 0 -k | grep -i "secure boot"
   # Expected: secureboot: Secure boot disabled
   ```
2. **Kernel must have `CONFIG_ACPI_TABLE_UPGRADE=y`** (enabled by default on Fedora, Ubuntu, Debian, Arch).
3. *(Optional if compiling from source)* `acpica-tools` (`iasl`). A pre-compiled 44-byte `ssdt_fix_tpos.aml` is already included in this repo.

---

## Step-by-Step Fix

### Step 1: Install the `TPOS` ACPI SSDT Override

The minimal fix (`ssdt_fix_tpos.dsl`) defines `\TPOS = 0x70` in the root ACPI namespace:
```asl
DefinitionBlock ("", "SSDT", 2, "HPFIX ", "FIXTPOS ", 0x00000001)
{
    Name (\TPOS, 0x70)
}
```

*(Optional: compile it yourself with `iasl -p ssdt_fix_tpos ssdt_fix_tpos.dsl`.)*

#### Option A: Fedora / RHEL / openSUSE (Native `dracut` — Survives All Kernel Updates)
```bash
# 1. Back up your current initramfs
sudo cp -a "/boot/initramfs-$(uname -r).img" "/boot/initramfs-$(uname -r).img.bak"

# 2. Install the compiled SSDT
sudo mkdir -p /etc/acpi/tables
sudo cp ./ssdt_fix_tpos.aml /etc/acpi/tables/

# 3. Enable dracut native ACPI override
sudo tee /etc/dracut.conf.d/99-acpi-fix-tpos.conf >/dev/null <<'EOF'
acpi_override="yes"
acpi_table_dir="/etc/acpi/tables"
EOF

# 4. Rebuild initramfs and verify inclusion
sudo dracut --force --verbose 2>&1 | grep -iE "acpi|ssdt_fix_tpos"
lsinitrd "/boot/initramfs-$(uname -r).img" | grep ssdt_fix_tpos
```

#### Option B: Ubuntu / Debian / Arch (Early CPIO Archive in `/boot`)
```bash
mkdir -p /tmp/acpi_fix/kernel/firmware/acpi
cp ./ssdt_fix_tpos.aml /tmp/acpi_fix/kernel/firmware/acpi/
(cd /tmp/acpi_fix && find kernel | cpio -H newc --create > /tmp/acpi_override.img)
sudo cp /tmp/acpi_override.img /boot/acpi_override.img
```
Then load `/boot/acpi_override.img` as the **first** `initrd` before your normal initramfs in GRUB or `systemd-boot`.

---

### Step 2: Permanently Blacklist `amd_pmc`

This prevents the Renoir SMU `OS_HINT` resume hang while keeping `ssdt_fix_tpos.aml`, HP EC Modern Standby (`EC0.SLPT = 0x06`), CPU `C3`, and all hardware power management active:

```bash
sudo tee /etc/modprobe.d/blacklist-amd-pmc.conf >/dev/null <<'EOF'
blacklist amd_pmc
install amd_pmc /bin/false
EOF
```

Now **reboot** your laptop.

---

### Step 3: Verify Everything Works

After rebooting, run:
```bash
# 1. Should print nothing (0 TPOS errors)
journalctl -b 0 -k | grep -i TPOS

# 2. Should print 15 (0x0F = healthy)
cat /sys/bus/acpi/devices/AMDI0005:00/status

# 3. Should print nothing (amd_pmc not loaded)
lsmod | grep amd_pmc

# 4. Safe 10-second timed suspend/resume test
sudo rtcwake -m mem -s 10
```
Your laptop should sleep cleanly and wake back up in ~1 second.

> **Note on waking up:** Linux intentionally disables internal PS/2 keyboard wake (`atkbd serio0: Disabling IRQ1 wakeup source to avoid platform firmware bug`) on this HP model. Wake the laptop by **opening the lid** or **tapping the power button**.

---

### Step 4 (Optional): Suspend on Lid Close When External Monitor Is Plugged In

By default, GNOME / `systemd-logind` stays awake in clamshell mode when an HDMI monitor is connected. To make closing the lid **always** suspend:

```bash
sudo mkdir -p /etc/systemd/logind.conf.d
sudo tee /etc/systemd/logind.conf.d/99-lid-suspend.conf >/dev/null <<'EOF'
[Login]
HandleLidSwitch=suspend
HandleLidSwitchExternalPower=suspend
HandleLidSwitchDocked=suspend
LidSwitchIgnoreInhibited=yes
EOF
```
Reboot for `systemd-logind` to apply the change *(do not run `systemctl restart systemd-logind` inside an active GUI session, as it will close your desktop session)*.

---

### Step 5 (Optional): Disable Spurious USB Wakeups (`XHC0` / `XHC1`)

If your laptop wakes immediately after suspending (e.g. from the internal Synaptics fingerprint reader `06cb:00df` on `XHC0`):
```bash
sudo tee /etc/udev/rules.d/90-disable-xhci-wakeup.rules >/dev/null <<'EOF'
ACTION=="add", SUBSYSTEM=="pci", KERNELS=="0000:02:00.3", ATTR{power/wakeup}="disabled"
ACTION=="add", SUBSYSTEM=="pci", KERNELS=="0000:02:00.4", ATTR{power/wakeup}="disabled"
EOF
sudo udevadm control --reload-rules && sudo udevadm trigger
```

---

## FAQ

- **Does this survive Fedora / Linux updates?**
  **Yes.** `/etc/dracut.conf.d/`, `/etc/modprobe.d/`, and `/etc/systemd/logind.conf.d/` are administrator config directories that automatically persist across kernel upgrades and OS version upgrades.
- **Does blacklisting `amd_pmc` harm the laptop?**
  **No.** `amd_pmc` is only used for `s2idle` S0i3 signaling and telemetry. Active performance, CPU scaling, GPU (`amdgpu`), fan control, and hardware thermal protection are completely unaffected. Standby battery drain is slightly higher (~1–2%/hr instead of ~0.5%/hr); for multi-day travel on battery, use Hibernate (`S4`) or Shut Down.

---

## Rollback / Uninstall

To completely undo all changes:
```bash
sudo rm -f \
  /etc/dracut.conf.d/99-acpi-fix-tpos.conf \
  /etc/acpi/tables/ssdt_fix_tpos.aml \
  /etc/modprobe.d/blacklist-amd-pmc.conf \
  /etc/systemd/logind.conf.d/99-lid-suspend.conf \
  /etc/udev/rules.d/90-disable-xhci-wakeup.rules

# On Fedora, rebuild initramfs (or restore your .bak file):
sudo dracut --force
```

---

## Repository Files

| File | Description |
| :--- | :--- |
| `ssdt_fix_tpos.dsl` | Minimal ASL source defining `Name (\TPOS, 0x70)` |
| `ssdt_fix_tpos.aml` | Pre-compiled 44-byte ACPI SSDT binary (`iasl`, 0 errors / 0 warnings) |
| `99-acpi-fix-tpos.conf` | Fedora `dracut` config for automatic early-initramfs ACPI override |
| `blacklist-amd-pmc.conf` | `modprobe.d` rule to prevent `amd_pmc` SMU `OS_HINT` resume hang |
| `99-lid-suspend.conf` | `systemd-logind` drop-in for lid-close suspend with external monitors |
| `install_acpi_fix.sh` | Automated Fedora installer for Step 1 (with initramfs backup & `lsinitrd` check) |
| `install_blacklist_amd_pmc.sh` | Automated installer for Step 2 |
| `install_lid_suspend.sh` | Automated installer for Step 4 |
| `context.md` | Full technical reverse-engineering notes (UEFI GUIDs, addresses, kernel logs) |
| `learn.md` | Step-by-step educational breakdown of how this investigation was done |
