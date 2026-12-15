#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="$(dirname "$0")/attachments"
mkdir -p "${OUT_DIR}"

echo "Collecting non-sensitive diagnostic logs into ${OUT_DIR}..."
uname -a > "${OUT_DIR}/uname.txt"
lspci -nn > "${OUT_DIR}/lspci.txt"
cat /proc/acpi/wakeup > "${OUT_DIR}/acpi_wakeup.txt"
cat /sys/bus/acpi/devices/AMDI0005:00/status > "${OUT_DIR}/amdi0005_status.txt" 2>&1 || true
journalctl -b 0 -k --no-pager > "${OUT_DIR}/dmesg_current_boot.txt"
cp /home/mrs/practise/my-laptop/ssdt_fix_tpos.dsl "${OUT_DIR}/ssdt_fix_tpos.dsl"

echo "Done! Review files in ${OUT_DIR} (especially dmesg_current_boot.txt for any personal Wi-Fi/hostname info) before uploading."
ls -lh "${OUT_DIR}"
