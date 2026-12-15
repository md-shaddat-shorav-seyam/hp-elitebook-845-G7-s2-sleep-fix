/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of no_ui__f00b910d-67a7-48f3-8296-920c233262d5__RAW_0_SSDT_CPMOTHPG.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000965 (2405)
 *     Revision         0x01
 *     Checksum         0x6F
 *     OEM ID           "AMD"
 *     OEM Table ID     "CPMOTHPG"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "AMD", "CPMOTHPG", 0x00000001)
{
    External (_SB_.PCI0.LPC0.EC0_, DeviceObj)
    External (_SB_.PCI0.M223, DeviceObj)
    External (_SB_.PCI0.M225, DeviceObj)
    External (M000, MethodObj)    // 1 Arguments
    External (M029, MethodObj)    // 1 Arguments
    External (M032, MethodObj)    // 2 Arguments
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
    External (M112, MethodObj)    // 2 Arguments
    External (M113, MethodObj)    // 1 Arguments
    External (M114, MethodObj)    // 4 Arguments
    External (M115, BuffObj)
    External (M116, BuffFieldObj)
    External (M117, BuffFieldObj)
    External (M118, BuffFieldObj)
    External (M119, BuffFieldObj)
    External (M120, BuffFieldObj)
    External (M122, FieldUnitObj)
    External (M127, DeviceObj)
    External (M128, FieldUnitObj)
    External (M131, FieldUnitObj)
    External (M132, FieldUnitObj)
    External (M133, FieldUnitObj)
    External (M134, FieldUnitObj)
    External (M135, FieldUnitObj)
    External (M136, FieldUnitObj)
    External (M219, MethodObj)    // 2 Arguments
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
        Method (M222, 0, NotSerialized)
        {
            Local0 = M049 (M226, 0x11)
            Local1 = M049 (M226, 0x12)
            Local2 = M049 (M226, 0x14)
            Local3 = M049 (M226, 0x18)
            Local5 = M049 (M226, 0x17)
            If (M029 (Local2))
            {
                M000 (0x91)
                M032 (Local2, Zero)
                M112 (Local3, Zero)
                Sleep (0x0A)
                M111 (Local3, Zero)
                Sleep (0x0A)
                M219 (Local3, Zero)
                M114 (Local0, Local1, Zero, Local5)
                M000 (0x92)
            }
            Else
            {
                M032 (Local2, One)
                Local4 = M113 (Local3)
                If (Local4)
                {
                    M000 (0x93)
                    M219 (Local3, One)
                    M112 (Local3, Zero)
                    M111 (Local3, One)
                    Sleep (0x0A)
                    M112 (Local3, 0x02)
                    M112 (Local3, One)
                    Sleep (0x0A)
                    M114 (Local0, Local1, One, Local5)
                    M219 (Local3, 0x02)
                    M000 (0x94)
                }
            }

            If (CondRefOf (\_SB.PCI0.M223))
            {
                Notify (\_SB.PCI0.M223, Zero) // Bus Check
            }
        }

        Method (M224, 0, NotSerialized)
        {
            Local0 = M049 (M226, 0x19)
            Local1 = M049 (M226, 0x1A)
            Local2 = M049 (M226, 0x1C)
            Local3 = M049 (M226, 0x20)
            Local5 = M049 (M226, 0x1F)
            If (M029 (Local2))
            {
                M000 (0x95)
                M032 (Local2, Zero)
                M112 (Local3, Zero)
                Sleep (0x0A)
                M111 (Local3, Zero)
                Sleep (0x0A)
                M219 (Local3, Zero)
                M114 (Local0, Local1, Zero, Local5)
                M000 (0x96)
            }
            Else
            {
                M032 (Local2, One)
                Local4 = M113 (Local3)
                If (Local4)
                {
                    M000 (0x97)
                    M219 (Local3, One)
                    M112 (Local3, Zero)
                    M111 (Local3, One)
                    Sleep (0x0A)
                    M112 (Local3, 0x02)
                    M112 (Local3, One)
                    Sleep (0x0A)
                    M114 (Local0, Local1, One, Local5)
                    M219 (Local3, 0x02)
                    M000 (0x98)
                }
            }

            If (CondRefOf (\_SB.PCI0.M225))
            {
                Notify (\_SB.PCI0.M225, Zero) // Bus Check
            }
        }
    }

    Scope (\_SB.PCI0.LPC0.EC0)
    {
        Method (M257, 0, Serialized)
        {
            Local0 = M049 (M226, 0x11)
            Local1 = M049 (M226, 0x12)
            Local3 = M049 (M226, 0x18)
            Local5 = M049 (M226, 0x17)
            Local4 = M113 (Local3)
            If (Local4)
            {
                M000 (0x93)
                M219 (Local3, One)
                M112 (Local3, Zero)
                M111 (Local3, One)
                Sleep (0x0A)
                M112 (Local3, 0x02)
                M112 (Local3, One)
                Sleep (0x0A)
                M114 (Local0, Local1, One, Local5)
                M219 (Local3, 0x02)
                M000 (0x94)
            }

            If (CondRefOf (\_SB.PCI0.M223))
            {
                Notify (\_SB.PCI0.M223, Zero) // Bus Check
            }
        }

        Method (M258, 0, Serialized)
        {
            Local0 = M049 (M226, 0x11)
            Local1 = M049 (M226, 0x12)
            Local3 = M049 (M226, 0x18)
            Local5 = M049 (M226, 0x17)
            M000 (0x91)
            M112 (Local3, Zero)
            Sleep (0x0A)
            M111 (Local3, Zero)
            Sleep (0x0A)
            M219 (Local3, Zero)
            M114 (Local0, Local1, Zero, Local5)
            M000 (0x92)
            If (CondRefOf (\_SB.PCI0.M223))
            {
                Notify (\_SB.PCI0.M223, Zero) // Bus Check
            }
        }

        Method (M259, 0, Serialized)
        {
            Local0 = M049 (M226, 0x19)
            Local1 = M049 (M226, 0x1A)
            Local3 = M049 (M226, 0x20)
            Local5 = M049 (M226, 0x1F)
            Local4 = M113 (Local3)
            If (Local4)
            {
                M000 (0x97)
                M219 (Local3, One)
                M112 (Local3, Zero)
                M111 (Local3, One)
                Sleep (0x0A)
                M112 (Local3, 0x02)
                M112 (Local3, One)
                Sleep (0x0A)
                M114 (Local0, Local1, One, Local5)
                M219 (Local3, 0x02)
                M000 (0x98)
            }

            If (CondRefOf (\_SB.PCI0.M225))
            {
                Notify (\_SB.PCI0.M225, Zero) // Bus Check
            }
        }

        Method (M260, 0, Serialized)
        {
            Local0 = M049 (M226, 0x19)
            Local1 = M049 (M226, 0x1A)
            Local3 = M049 (M226, 0x20)
            Local5 = M049 (M226, 0x1F)
            M000 (0x95)
            M112 (Local3, Zero)
            Sleep (0x0A)
            M111 (Local3, Zero)
            Sleep (0x0A)
            M219 (Local3, Zero)
            M114 (Local0, Local1, Zero, Local5)
            M000 (0x96)
            If (CondRefOf (\_SB.PCI0.M225))
            {
                Notify (\_SB.PCI0.M225, Zero) // Bus Check
            }
        }
    }

    Scope (\_SB)
    {
        Name (M261, Zero)
        Name (M262, Zero)
        Method (M263, 1, Serialized)
        {
            If (((Arg0 == 0x03) || (Arg0 == 0x04)))
            {
                M000 (0xAE)
                Local0 = M049 (M226, 0x10)
                Local3 = M049 (M226, 0x18)
                M261 = M113 (Local3)
                If ((Local0 == 0x02))
                {
                    Local3 = M049 (M226, 0x20)
                    M262 = M113 (Local3)
                }

                M000 (0xAF)
            }
        }

        Method (M264, 1, Serialized)
        {
            If (((Arg0 == 0x03) || (Arg0 == 0x04)))
            {
                M000 (0xB0)
                Local0 = M049 (M226, 0x10)
                Local3 = M049 (M226, 0x18)
                If ((M113 (Local3) != M261))
                {
                    If (CondRefOf (\_SB.PCI0.M223))
                    {
                        Notify (\_SB.PCI0.M223, Zero) // Bus Check
                    }
                }

                If ((Local0 == 0x02))
                {
                    Local3 = M049 (M226, 0x20)
                    If ((M113 (Local3) != M262))
                    {
                        If (CondRefOf (\_SB.PCI0.M225))
                        {
                            Notify (\_SB.PCI0.M225, Zero) // Bus Check
                        }
                    }
                }

                M000 (0xB1)
            }
        }
    }
}

