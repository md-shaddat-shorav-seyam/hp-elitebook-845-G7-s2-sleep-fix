/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of FFFF__bf0cecdc-aa62-44c5-9183-b46e5eb8290b__RAW_3_SSDT_OPALPWD.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000148 (328)
 *     Revision         0x01
 *     Checksum         0x4C
 *     OEM ID           "HP    "
 *     OEM Table ID     "OPALPWD"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP    ", "OPALPWD", 0x00000001)
{
    External (_SB_.PCI0.GP24, DeviceObj)
    External (_SB_.PCI0.GP24.NVME, DeviceObj)
    External (_SB_.SSMI, MethodObj)    // 5 Arguments

    Scope (\_SB)
    {
        OperationRegion (PM80, SystemMemory, 0xFED80380, 0x10)
        Field (PM80, AnyAcc, NoLock, Preserve)
        {
            SI3R,   1
        }
    }

    Scope (\_SB.PCI0.GP24)
    {
        OperationRegion (ONVS, SystemMemory, 0xFFFF0000, 0x10)
        Field (ONVS, AnyAcc, NoLock, Preserve)
        {
            SMIN,   8
        }

        PowerResource (P0NV, 0x00, 0x0000)
        {
            Name (D0NV, One)
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (D0NV) /* \_SB_.PCI0.GP24.P0NV.D0NV */
            }

            Method (_ON, 0, NotSerialized)  // _ON_: Power On
            {
                If (SI3R)
                {
                    \_SB.SSMI (SMIN, Zero, Zero, Zero, Zero)
                    SI3R = Zero
                }

                D0NV = One
            }

            Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
            {
                D0NV = Zero
            }
        }
    }

    Scope (\_SB.PCI0.GP24.NVME)
    {
        Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
        {
            P0NV, 
        })
        Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
        {
            P0NV, 
        })
        Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
        {
            P0NV, 
        })
        Method (_PS0, 0, NotSerialized)  // _PS0: Power State 0
        {
        }

        Method (_PS3, 0, NotSerialized)  // _PS3: Power State 3
        {
        }
    }
}

