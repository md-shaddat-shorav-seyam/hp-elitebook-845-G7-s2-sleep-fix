/*
 * Minimal ACPI SSDT override for HP EliteBook 845 G7 (BIOS S77 01.25.00)
 * Fixes HP's TPOS/TSOS typo in SSDT_UPEP (\_SB.PEP._STA) so Linux ACPICA
 * resolves TPOS (0x70 = Windows 10 / Modern Standby) instead of aborting
 * with AE_NOT_FOUND and leaving AMDI0005/PNP0D80 unattached to s2idle/lps0.
 */
DefinitionBlock ("", "SSDT", 2, "HPFIX ", "FIXTPOS ", 0x00000001)
{
    Name (\TPOS, 0x70)
}
