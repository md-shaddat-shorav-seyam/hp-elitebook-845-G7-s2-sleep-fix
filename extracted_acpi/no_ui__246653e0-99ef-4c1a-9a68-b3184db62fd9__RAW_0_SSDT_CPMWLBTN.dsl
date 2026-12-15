/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of no_ui__246653e0-99ef-4c1a-9a68-b3184db62fd9__RAW_0_SSDT_CPMWLBTN.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000070D (1805)
 *     Revision         0x01
 *     Checksum         0x11
 *     OEM ID           "AMD"
 *     OEM Table ID     "CPMWLBTN"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "AMD", "CPMWLBTN", 0x00000001)
{
    External (_SB_.PCI0.M123, DeviceObj)
    External (_SB_.PCI0.M124, DeviceObj)
    External (_SB_.PCI0.M125, DeviceObj)
    External (_SB_.PCI0.M126, DeviceObj)
    External (M000, MethodObj)    // 1 Arguments
    External (M011, MethodObj)    // 4 Arguments
    External (M012, MethodObj)    // 5 Arguments
    External (M013, MethodObj)    // 4 Arguments
    External (M037, DeviceObj)
    External (M046, DeviceObj)
    External (M047, DeviceObj)
    External (M049, MethodObj)    // 2 Arguments
    External (M050, DeviceObj)
    External (M051, DeviceObj)
    External (M052, DeviceObj)
    External (M053, DeviceObj)
    External (M054, DeviceObj)
    External (M055, DeviceObj)
    External (M056, DeviceObj)
    External (M057, DeviceObj)
    External (M058, DeviceObj)
    External (M059, DeviceObj)
    External (M062, DeviceObj)
    External (M068, DeviceObj)
    External (M069, DeviceObj)
    External (M070, DeviceObj)
    External (M071, DeviceObj)
    External (M072, DeviceObj)
    External (M074, DeviceObj)
    External (M075, DeviceObj)
    External (M076, DeviceObj)
    External (M077, DeviceObj)
    External (M078, DeviceObj)
    External (M079, DeviceObj)
    External (M080, DeviceObj)
    External (M081, DeviceObj)
    External (M082, FieldUnitObj)
    External (M083, FieldUnitObj)
    External (M084, FieldUnitObj)
    External (M085, FieldUnitObj)
    External (M086, FieldUnitObj)
    External (M087, FieldUnitObj)
    External (M088, FieldUnitObj)
    External (M089, FieldUnitObj)
    External (M090, FieldUnitObj)
    External (M091, FieldUnitObj)
    External (M092, FieldUnitObj)
    External (M093, FieldUnitObj)
    External (M094, FieldUnitObj)
    External (M095, FieldUnitObj)
    External (M096, FieldUnitObj)
    External (M097, FieldUnitObj)
    External (M098, FieldUnitObj)
    External (M099, FieldUnitObj)
    External (M100, FieldUnitObj)
    External (M101, FieldUnitObj)
    External (M102, FieldUnitObj)
    External (M103, FieldUnitObj)
    External (M104, FieldUnitObj)
    External (M105, FieldUnitObj)
    External (M106, FieldUnitObj)
    External (M107, FieldUnitObj)
    External (M108, FieldUnitObj)
    External (M109, FieldUnitObj)
    External (M110, FieldUnitObj)
    External (M111, MethodObj)    // 2 Arguments
    External (M114, MethodObj)    // 4 Arguments
    External (M115, BuffObj)
    External (M116, BuffFieldObj)
    External (M117, BuffFieldObj)
    External (M118, BuffFieldObj)
    External (M119, BuffFieldObj)
    External (M120, BuffFieldObj)
    External (M122, FieldUnitObj)
    External (M128, FieldUnitObj)
    External (M131, FieldUnitObj)
    External (M132, FieldUnitObj)
    External (M133, FieldUnitObj)
    External (M134, FieldUnitObj)
    External (M135, FieldUnitObj)
    External (M136, FieldUnitObj)
    External (M220, FieldUnitObj)
    External (M221, FieldUnitObj)
    External (M226, FieldUnitObj)
    External (M227, DeviceObj)
    External (M229, FieldUnitObj)
    External (M231, FieldUnitObj)
    External (M233, FieldUnitObj)
    External (M235, FieldUnitObj)
    External (M251, FieldUnitObj)
    External (M280, FieldUnitObj)
    External (M290, FieldUnitObj)
    External (M310, FieldUnitObj)
    External (M320, FieldUnitObj)
    External (M321, FieldUnitObj)
    External (M322, FieldUnitObj)
    External (M323, FieldUnitObj)
    External (M324, FieldUnitObj)
    External (M325, FieldUnitObj)
    External (M326, FieldUnitObj)
    External (M327, FieldUnitObj)
    External (M328, FieldUnitObj)
    External (M329, DeviceObj)
    External (M32A, DeviceObj)
    External (M32B, DeviceObj)
    External (M330, DeviceObj)
    External (M331, FieldUnitObj)
    External (M378, FieldUnitObj)
    External (M379, FieldUnitObj)
    External (M380, FieldUnitObj)
    External (M381, FieldUnitObj)
    External (M382, FieldUnitObj)
    External (M383, FieldUnitObj)
    External (M384, FieldUnitObj)
    External (M385, FieldUnitObj)
    External (M386, FieldUnitObj)
    External (M387, FieldUnitObj)
    External (M388, FieldUnitObj)
    External (M389, FieldUnitObj)
    External (M390, FieldUnitObj)
    External (M391, FieldUnitObj)
    External (M392, FieldUnitObj)
    External (M404, DeviceObj)
    External (M414, FieldUnitObj)

    Scope (\_GPE)
    {
        Name (M127, Zero)
        Method (M121, 0, NotSerialized)
        {
            Local7 = Zero
            Local0 = M131 /* External reference */
            If (Local0)
            {
                Local0 = M049 (M131, 0x10)
                Local1 = M049 (M131, 0x11)
                Local1 = (M084 + ((Local0 * 0x0100) + Local1))
                M012 (Local1, 0x0C, Zero, 0x08, M127)
            }

            M127 ^= One
            Local1 = M122 /* External reference */
            Local2 = M049 (M128, 0x6C)
            If ((Local1 && Local2))
            {
                If (M127)
                {
                    M000 (0x99)
                    M111 (M013 (M122, 0x15, Zero, 0x08), Zero)
                    M111 (M013 (M122, 0x17, Zero, 0x08), Zero)
                    If ((Local2 == 0x02))
                    {
                        Local0 = M011 (M122, 0x10, Zero, 0x05)
                        Local1 = M011 (M122, 0x10, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, Zero, Zero)
                            Local7 |= One
                        }

                        Local0 = M011 (M122, 0x11, Zero, 0x05)
                        Local1 = M011 (M122, 0x11, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, Zero, Zero)
                            Local7 |= 0x02
                        }

                        Local0 = M011 (M122, 0x12, Zero, 0x05)
                        Local1 = M011 (M122, 0x12, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, Zero, Zero)
                            Local7 |= 0x04
                        }

                        Local0 = M011 (M122, 0x13, Zero, 0x05)
                        Local1 = M011 (M122, 0x13, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, Zero, Zero)
                            Local7 |= 0x08
                        }

                        M111 (M013 (M122, 0x16, Zero, 0x08), Zero)
                        M000 (0x9A)
                    }
                }
                Else
                {
                    M000 (0x9B)
                    If ((Local2 == 0x02))
                    {
                        M111 (M013 (M122, 0x16, Zero, 0x08), One)
                        Sleep (0xC8)
                        Local0 = M011 (M122, 0x10, Zero, 0x05)
                        Local1 = M011 (M122, 0x10, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, One, Zero)
                            Local7 |= One
                        }

                        Local0 = M011 (M122, 0x11, Zero, 0x05)
                        Local1 = M011 (M122, 0x11, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, One, Zero)
                            Local7 |= 0x02
                        }

                        Local0 = M011 (M122, 0x12, Zero, 0x05)
                        Local1 = M011 (M122, 0x12, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, One, Zero)
                            Local7 |= 0x04
                        }

                        Local0 = M011 (M122, 0x13, Zero, 0x05)
                        Local1 = M011 (M122, 0x13, 0x05, 0x03)
                        If ((Local0 || Local1))
                        {
                            M114 (Local0, Local1, One, Zero)
                            Local7 |= 0x08
                        }

                        M000 (0x9C)
                    }

                    M111 (M013 (M122, 0x15, Zero, 0x08), One)
                    M111 (M013 (M122, 0x17, Zero, 0x08), One)
                }

                If ((Local7 & One))
                {
                    If (CondRefOf (\_SB.PCI0.M123))
                    {
                        Notify (\_SB.PCI0.M123, Zero) // Bus Check
                    }
                }

                If ((Local7 & 0x02))
                {
                    If (CondRefOf (\_SB.PCI0.M124))
                    {
                        Notify (\_SB.PCI0.M124, Zero) // Bus Check
                    }
                }

                If ((Local7 & 0x04))
                {
                    If (CondRefOf (\_SB.PCI0.M125))
                    {
                        Notify (\_SB.PCI0.M125, Zero) // Bus Check
                    }
                }

                If ((Local7 & 0x08))
                {
                    If (CondRefOf (\_SB.PCI0.M126))
                    {
                        Notify (\_SB.PCI0.M126, Zero) // Bus Check
                    }
                }
            }
        }
    }
}

