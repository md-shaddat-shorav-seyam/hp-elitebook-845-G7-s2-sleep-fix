/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 0223__910c9ccf-433e-44ad-8afe-671c67904f8b__RAW_4_SSDT_UcsiCntr.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x000000FB (251)
 *     Revision         0x02
 *     Checksum         0xAF
 *     OEM ID           "HP    "
 *     OEM Table ID     "UcsiCntr"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 2, "HP    ", "UcsiCntr", 0x00000001)
{
    External (_SB_.UBTC, DeviceObj)
    External (TPLD, MethodObj)    // 2 Arguments

    Scope (\_SB.UBTC)
    {
        Device (CR01)
        {
            Name (_ADR, Zero)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x03))
            }
        }

        Device (CR02)
        {
            Name (_ADR, One)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x04))
            }
        }

        Device (CR03)
        {
            Name (_ADR, 0x02)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x05))
            }
        }

        Device (CR04)
        {
            Name (_ADR, 0x03)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x06))
            }
        }

        Device (CR05)
        {
            Name (_ADR, 0x04)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x07))
            }
        }

        Device (CR06)
        {
            Name (_ADR, 0x05)  // _ADR: Address
            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (\TPLD (One, 0x08))
            }
        }
    }
}

