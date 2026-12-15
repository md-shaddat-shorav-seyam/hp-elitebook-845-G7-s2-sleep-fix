# AGENTS.md

This repository contains the BIOS reverse-engineering notes, ACPI SSDT fix, and automated Fedora scripts for fixing Linux `s2idle` sleep on the **HP EliteBook 845 G7** (BIOS `S77 Ver. 01.25.00`).

- **Workspace Rules:** [.agent/rules/hp-845-g7-sleep.md](./.agent/rules/hp-845-g7-sleep.md)
- **Diagnostic & Fix Skill:** [.agent/skills/linux-sleep-bios-debug/SKILL.md](./.agent/skills/linux-sleep-bios-debug/SKILL.md)
- **Full Technical Context:** [context.md](./context.md)

## Key Rules for Any AI Agent
1. Do **not** flash BIOS or edit HP NVRAM/FeatureByte variables without explicit user approval (HP Sure Start & Windows dual-boot safety).
2. Do **not** run `systemctl restart systemd-logind` inside an active GUI session.
3. Always back up `/boot/initramfs-*.img` before rebuilding with `dracut --force`.
4. Do **not** commit proprietary BIOS binaries (`sp173929.exe`, `extracted_*`) to Git.
