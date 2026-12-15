/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 0C31__bcb84fba-ee54-44ca-9c32-65685b1b50d9__RAW_3_SSDT_HPNBCONV.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000019B (411)
 *     Revision         0x01
 *     Checksum         0x30
 *     OEM ID           "HP"
 *     OEM Table ID     "HPNBCONV"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP", "HPNBCONV", 0x00001000)
{
    External (_SB_.CAGS, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PCI0.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PCI0.LPCB.EC0_.KBBL, FieldUnitObj)
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (_SB_.WMIV.GVWE, MethodObj)    // 2 Arguments
    External (CDP1, UnknownObj)
    External (RAFB, IntObj)
    External (RCWG, IntObj)
    External (RFCR, IntObj)
    External (RVFB, IntObj)

    Scope (\_GPE)
    {
        Method (RFBL, 0, NotSerialized)
        {
            Local0 = \CDP1 /* External reference */
            Local0 += One
            \CDP1 = Local0
            If ((RVFB == One))
            {
                Acquire (\_SB.PCI0.LPCB.EC0.ECMX, 0xFFFF)
                \_SB.PCI0.LPCB.EC0.KBBL = 0xFF
                Release (\_SB.PCI0.LPCB.EC0.ECMX)
            }

            If ((RAFB == One))
            {
                If ((RCWG != Zero))
                {
                    \_SB.SGOV (\RCWG, Zero)
                    Sleep (0xC8)
                    \_SB.SGOV (\RCWG, One)
                }
            }

            \_SB.WMIV.GVWE (0x1C, Zero)
            \_SB.CAGS (RFCR)
        }
    }

    Scope (\_SB)
    {
    }
}

