#!/usr/bin/env bash
set -euo pipefail

install -d -m 0755 /etc/modprobe.d
install -m 0644 /home/mrs/practise/my-laptop/blacklist-amd-pmc.conf /etc/modprobe.d/blacklist-amd-pmc.conf

if lsmod | grep -q '^amd_pmc '; then
    modprobe -r amd_pmc
fi

echo "=== Installed /etc/modprobe.d/blacklist-amd-pmc.conf ==="
cat /etc/modprobe.d/blacklist-amd-pmc.conf
echo "=== modprobe config check ==="
modprobe --showconfig | grep amd_pmc || true
echo "DONE: amd_pmc permanently blacklisted."
