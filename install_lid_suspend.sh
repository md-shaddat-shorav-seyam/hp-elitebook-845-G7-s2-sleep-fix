#!/usr/bin/env bash
set -euo pipefail

install -d -m 0755 /etc/systemd/logind.conf.d
install -m 0644 /home/mrs/practise/my-laptop/99-lid-suspend.conf /etc/systemd/logind.conf.d/99-lid-suspend.conf

echo "=== Installed /etc/systemd/logind.conf.d/99-lid-suspend.conf ==="
cat /etc/systemd/logind.conf.d/99-lid-suspend.conf
echo "DONE: Lid-close suspend configuration installed (takes effect after reboot)."
