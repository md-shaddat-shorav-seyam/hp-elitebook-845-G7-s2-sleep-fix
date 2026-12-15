#!/usr/bin/env bash
set -euo pipefail

KVER="7.3.3-200.fc44.x86_64"
INITRD="/boot/initramfs-${KVER}.img"

echo "[1/4] Backing up ${INITRD} (if backup does not already exist)..."
if [[ -f "${INITRD}" && ! -f "${INITRD}.bak" ]]; then
    cp -a "${INITRD}" "${INITRD}.bak"
    echo "  Created backup: ${INITRD}.bak"
else
    echo "  Backup already exists or initrd check skipped."
fi

echo "[2/4] Installing ssdt_fix_tpos.aml to /etc/acpi/tables/..."
install -d -m 0755 /etc/acpi/tables
install -m 0644 /home/mrs/practise/my-laptop/ssdt_fix_tpos.aml /etc/acpi/tables/ssdt_fix_tpos.aml

echo "[3/4] Installing dracut config /etc/dracut.conf.d/99-acpi-fix-tpos.conf..."
install -d -m 0755 /etc/dracut.conf.d
install -m 0644 /home/mrs/practise/my-laptop/99-acpi-fix-tpos.conf /etc/dracut.conf.d/99-acpi-fix-tpos.conf

echo "[4/4] Rebuilding initramfs for kernel ${KVER}..."
dracut --force --kver "${KVER}" --verbose 2>&1 | grep -iE "acpi|ssdt_fix_tpos|Creating image|early"

echo "[Verify] Checking early CPIO contents with lsinitrd..."
lsinitrd "${INITRD}" | grep -E "acpi|ssdt_fix_tpos"
echo "DONE: Step 1 ACPI TPOS override installed successfully."
