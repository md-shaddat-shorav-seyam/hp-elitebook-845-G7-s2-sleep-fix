/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 0C31__7c4ff4d6-806c-4aed-93ea-6ed7971fe2b0__RAW_4_SSDT_HPADNBWL.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000E88 (3720)
 *     Revision         0x01
 *     Checksum         0x44
 *     OEM ID           "HP"
 *     OEM Table ID     "HPADNBWL"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP", "HPADNBWL", 0x00001000)
{
    External (_SB_.PCI0.GP13, DeviceObj)
    External (_SB_.PCI0.GP13.NCRD, DeviceObj)
    External (DS21, FieldUnitObj)
    External (DS22, FieldUnitObj)
    External (DS23, FieldUnitObj)
    External (DS24, FieldUnitObj)
    External (DS25, FieldUnitObj)
    External (DS26, FieldUnitObj)
    External (DS27, FieldUnitObj)
    External (DS28, FieldUnitObj)
    External (DS29, FieldUnitObj)
    External (DS2A, FieldUnitObj)
    External (DS31, FieldUnitObj)
    External (DS32, FieldUnitObj)
    External (DS33, FieldUnitObj)
    External (DS34, FieldUnitObj)
    External (DS35, FieldUnitObj)
    External (DS36, FieldUnitObj)
    External (DS37, FieldUnitObj)
    External (DS38, FieldUnitObj)
    External (DS39, FieldUnitObj)
    External (DS3A, FieldUnitObj)
    External (DS41, FieldUnitObj)
    External (DS42, FieldUnitObj)
    External (DS43, FieldUnitObj)
    External (DS44, FieldUnitObj)
    External (DS45, FieldUnitObj)
    External (DS46, FieldUnitObj)
    External (DS47, FieldUnitObj)
    External (DS48, FieldUnitObj)
    External (DS49, FieldUnitObj)
    External (DS4A, FieldUnitObj)
    External (DWNS, FieldUnitObj)
    External (DWRS, FieldUnitObj)
    External (GA20, FieldUnitObj)
    External (GA21, FieldUnitObj)
    External (GA22, FieldUnitObj)
    External (GA23, FieldUnitObj)
    External (GA24, FieldUnitObj)
    External (GA50, FieldUnitObj)
    External (GA51, FieldUnitObj)
    External (GA52, FieldUnitObj)
    External (GA53, FieldUnitObj)
    External (GA54, FieldUnitObj)
    External (GB20, FieldUnitObj)
    External (GB21, FieldUnitObj)
    External (GB22, FieldUnitObj)
    External (GB23, FieldUnitObj)
    External (GB24, FieldUnitObj)
    External (GB50, FieldUnitObj)
    External (GB51, FieldUnitObj)
    External (GB52, FieldUnitObj)
    External (GB53, FieldUnitObj)
    External (GB54, FieldUnitObj)
    External (GC20, FieldUnitObj)
    External (GC21, FieldUnitObj)
    External (GC22, FieldUnitObj)
    External (GC23, FieldUnitObj)
    External (GC24, FieldUnitObj)
    External (GC50, FieldUnitObj)
    External (GC51, FieldUnitObj)
    External (GC52, FieldUnitObj)
    External (GC53, FieldUnitObj)
    External (GC54, FieldUnitObj)
    External (NF2A, FieldUnitObj)
    External (NF2B, FieldUnitObj)
    External (NF2M, FieldUnitObj)
    External (NF5A, FieldUnitObj)
    External (NF5B, FieldUnitObj)
    External (NF5M, FieldUnitObj)
    External (NJ2A, FieldUnitObj)
    External (NJ2B, FieldUnitObj)
    External (NJ2M, FieldUnitObj)
    External (NJ5A, FieldUnitObj)
    External (NJ5B, FieldUnitObj)
    External (NJ5M, FieldUnitObj)
    External (NR2A, FieldUnitObj)
    External (NR2B, FieldUnitObj)
    External (NR2M, FieldUnitObj)
    External (NR5A, FieldUnitObj)
    External (NR5B, FieldUnitObj)
    External (NR5M, FieldUnitObj)
    External (RT00, FieldUnitObj)
    External (RT01, FieldUnitObj)
    External (RT02, FieldUnitObj)
    External (RT03, FieldUnitObj)
    External (RT04, FieldUnitObj)
    External (RT05, FieldUnitObj)
    External (RT06, FieldUnitObj)
    External (RT07, FieldUnitObj)
    External (RT08, FieldUnitObj)
    External (RT09, FieldUnitObj)
    External (RT10, FieldUnitObj)
    External (RT11, FieldUnitObj)
    External (RT12, FieldUnitObj)
    External (RT13, FieldUnitObj)
    External (RT14, FieldUnitObj)
    External (RT15, FieldUnitObj)
    External (RT16, FieldUnitObj)
    External (RT17, FieldUnitObj)
    External (RT18, FieldUnitObj)
    External (RT19, FieldUnitObj)
    External (RTXE, FieldUnitObj)
    External (WGEN, FieldUnitObj)
    External (WGR1, FieldUnitObj)
    External (WGR2, FieldUnitObj)
    External (WGR3, FieldUnitObj)
    External (WGR4, FieldUnitObj)
    External (WRD1, FieldUnitObj)
    External (WRD2, FieldUnitObj)
    External (WTX0, FieldUnitObj)
    External (WTX1, FieldUnitObj)
    External (WTX2, FieldUnitObj)
    External (WTX3, FieldUnitObj)
    External (WTX4, FieldUnitObj)
    External (WTX5, FieldUnitObj)
    External (WTX6, FieldUnitObj)
    External (WTX7, FieldUnitObj)
    External (WTX8, FieldUnitObj)
    External (WTX9, FieldUnitObj)
    External (WTXE, FieldUnitObj)

    Scope (\_SB.PCI0.GP13)
    {
    }

    Scope (\_SB.PCI0.GP13.NCRD)
    {
        OperationRegion (FLDR, PCI_Config, 0x44, 0x06)
        Field (FLDR, ByteAcc, NoLock, Preserve)
        {
            DCAP,   32, 
            DCTR,   16
        }

        PowerResource (WLRT, 0x05, 0x0000)
        {
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (One)
            }

            Method (_ON, 0, NotSerialized)  // _ON_: Power On
            {
            }

            Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
            {
            }

            Method (_RST, 0, NotSerialized)  // _RST: Device Reset
            {
                If ((DCAP & 0x10000000))
                {
                    Local0 = DCTR /* \_SB_.PCI0.GP13.NCRD.DCTR */
                    Local0 |= 0x8000
                    DCTR = Local0
                }
            }
        }

        Name (_PRR, Package (0x01)  // _PRR: Power Resource for Reset
        {
            WLRT, 
        })
        OperationRegion (RPWL, PCI_Config, Zero, 0x10)
        Field (RPWL, AnyAcc, NoLock, Preserve)
        {
            VNID,   16
        }

        Name (WRDX, Package (0x03)
        {
            Zero, 
            Package (0x02)
            {
                0x80000000, 
                0x8000
            }, 

            Package (0x02)
            {
                0x80000000, 
                0x8000
            }
        })
        Method (WRDD, 0, Serialized)
        {
            DerefOf (WRDX [One]) [Zero] = 0x07
            DerefOf (WRDX [One]) [One] = \WRD1 /* External reference */
            DerefOf (WRDX [0x02]) [Zero] = 0x10
            DerefOf (WRDX [0x02]) [One] = \WRD2 /* External reference */
            Return (WRDX) /* \_SB_.PCI0.GP13.NCRD.WRDX */
        }

        Name (WRDY, Package (0x03)
        {
            Zero, 
            Package (0x0C)
            {
                0x07, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80
            }, 

            Package (0x06)
            {
                0x10, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80
            }
        })
        Name (WRDR, Package (0x17)
        {
            0x48, 
            0x50, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero
        })
        Method (WRDS, 0, Serialized)
        {
            DerefOf (WRDY [One]) [One] = \WTXE /* External reference */
            DerefOf (WRDY [One]) [0x02] = \WTX0 /* External reference */
            DerefOf (WRDY [One]) [0x03] = \WTX1 /* External reference */
            DerefOf (WRDY [One]) [0x04] = \WTX2 /* External reference */
            DerefOf (WRDY [One]) [0x05] = \WTX3 /* External reference */
            DerefOf (WRDY [One]) [0x06] = \WTX4 /* External reference */
            DerefOf (WRDY [One]) [0x07] = \WTX5 /* External reference */
            DerefOf (WRDY [One]) [0x08] = \WTX6 /* External reference */
            DerefOf (WRDY [One]) [0x09] = \WTX7 /* External reference */
            DerefOf (WRDY [One]) [0x0A] = \WTX8 /* External reference */
            DerefOf (WRDY [One]) [0x0B] = \WTX9 /* External reference */
            DerefOf (WRDY [0x02]) [One] = \WGEN /* External reference */
            DerefOf (WRDY [0x02]) [0x02] = \WGR1 /* External reference */
            DerefOf (WRDY [0x02]) [0x03] = \WGR2 /* External reference */
            DerefOf (WRDY [0x02]) [0x04] = \WGR3 /* External reference */
            DerefOf (WRDY [0x02]) [0x05] = \WGR4 /* External reference */
            WRDR [0x02] = \RTXE /* External reference */
            WRDR [0x03] = \RT00 /* External reference */
            WRDR [0x04] = \RT01 /* External reference */
            WRDR [0x05] = \RT02 /* External reference */
            WRDR [0x06] = \RT03 /* External reference */
            WRDR [0x07] = \RT04 /* External reference */
            WRDR [0x08] = \RT05 /* External reference */
            WRDR [0x09] = \RT06 /* External reference */
            WRDR [0x0A] = \RT07 /* External reference */
            WRDR [0x0B] = \RT08 /* External reference */
            WRDR [0x0C] = \RT09 /* External reference */
            WRDR [0x0D] = \RT10 /* External reference */
            WRDR [0x0E] = \RT11 /* External reference */
            WRDR [0x0F] = \RT12 /* External reference */
            WRDR [0x10] = \RT13 /* External reference */
            WRDR [0x11] = \RT14 /* External reference */
            WRDR [0x12] = \RT15 /* External reference */
            WRDR [0x13] = \RT16 /* External reference */
            WRDR [0x14] = \RT17 /* External reference */
            WRDR [0x15] = \RT18 /* External reference */
            WRDR [0x16] = \RT19 /* External reference */
            If (CondRefOf (VNID))
            {
                Switch (ToInteger (VNID))
                {
                    Case (0x8086)
                    {
                        Return (WRDY) /* \_SB_.PCI0.GP13.NCRD.WRDY */
                    }
                    Case (0x10EC)
                    {
                        Return (WRDR) /* \_SB_.PCI0.GP13.NCRD.WRDR */
                    }
                    Default
                    {
                        Return (WRDY) /* \_SB_.PCI0.GP13.NCRD.WRDY */
                    }

                }
            }
        }

        Name (EWRY, Package (0x02)
        {
            Zero, 
            Package (0x21)
            {
                0x07, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80
            }
        })
        Method (EWRD, 0, Serialized)
        {
            DerefOf (EWRY [One]) [One] = \DWRS /* External reference */
            DerefOf (EWRY [One]) [0x02] = \DWNS /* External reference */
            DerefOf (EWRY [One]) [0x03] = \DS21 /* External reference */
            DerefOf (EWRY [One]) [0x04] = \DS22 /* External reference */
            DerefOf (EWRY [One]) [0x05] = \DS23 /* External reference */
            DerefOf (EWRY [One]) [0x06] = \DS24 /* External reference */
            DerefOf (EWRY [One]) [0x07] = \DS25 /* External reference */
            DerefOf (EWRY [One]) [0x08] = \DS26 /* External reference */
            DerefOf (EWRY [One]) [0x09] = \DS27 /* External reference */
            DerefOf (EWRY [One]) [0x0A] = \DS28 /* External reference */
            DerefOf (EWRY [One]) [0x0B] = \DS29 /* External reference */
            DerefOf (EWRY [One]) [0x0C] = \DS2A /* External reference */
            DerefOf (EWRY [One]) [0x0D] = \DS31 /* External reference */
            DerefOf (EWRY [One]) [0x0E] = \DS32 /* External reference */
            DerefOf (EWRY [One]) [0x0F] = \DS33 /* External reference */
            DerefOf (EWRY [One]) [0x10] = \DS34 /* External reference */
            DerefOf (EWRY [One]) [0x11] = \DS35 /* External reference */
            DerefOf (EWRY [One]) [0x12] = \DS36 /* External reference */
            DerefOf (EWRY [One]) [0x13] = \DS37 /* External reference */
            DerefOf (EWRY [One]) [0x14] = \DS38 /* External reference */
            DerefOf (EWRY [One]) [0x15] = \DS39 /* External reference */
            DerefOf (EWRY [One]) [0x16] = \DS3A /* External reference */
            DerefOf (EWRY [One]) [0x17] = \DS41 /* External reference */
            DerefOf (EWRY [One]) [0x18] = \DS42 /* External reference */
            DerefOf (EWRY [One]) [0x19] = \DS43 /* External reference */
            DerefOf (EWRY [One]) [0x1A] = \DS44 /* External reference */
            DerefOf (EWRY [One]) [0x1B] = \DS45 /* External reference */
            DerefOf (EWRY [One]) [0x1C] = \DS46 /* External reference */
            DerefOf (EWRY [One]) [0x1D] = \DS47 /* External reference */
            DerefOf (EWRY [One]) [0x1E] = \DS48 /* External reference */
            DerefOf (EWRY [One]) [0x1F] = \DS49 /* External reference */
            DerefOf (EWRY [One]) [0x20] = \DS4A /* External reference */
            Return (EWRY) /* \_SB_.PCI0.GP13.NCRD.EWRY */
        }

        Name (WGDY, Package (0x02)
        {
            Zero, 
            Package (0x13)
            {
                0x07, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80, 
                0x80
            }
        })
        Method (WGDS, 0, Serialized)
        {
            DerefOf (WGDY [One]) [One] = \NF2M /* External reference */
            DerefOf (WGDY [One]) [0x02] = \NF2A /* External reference */
            DerefOf (WGDY [One]) [0x03] = \NF2B /* External reference */
            DerefOf (WGDY [One]) [0x04] = \NF5M /* External reference */
            DerefOf (WGDY [One]) [0x05] = \NF5A /* External reference */
            DerefOf (WGDY [One]) [0x06] = \NF5B /* External reference */
            DerefOf (WGDY [One]) [0x07] = \NJ2M /* External reference */
            DerefOf (WGDY [One]) [0x08] = \NJ2A /* External reference */
            DerefOf (WGDY [One]) [0x09] = \NJ2B /* External reference */
            DerefOf (WGDY [One]) [0x0A] = \NJ5M /* External reference */
            DerefOf (WGDY [One]) [0x0B] = \NJ5A /* External reference */
            DerefOf (WGDY [One]) [0x0C] = \NJ5B /* External reference */
            DerefOf (WGDY [One]) [0x0D] = \NR2M /* External reference */
            DerefOf (WGDY [One]) [0x0E] = \NR2A /* External reference */
            DerefOf (WGDY [One]) [0x0F] = \NR2B /* External reference */
            DerefOf (WGDY [One]) [0x10] = \NR5M /* External reference */
            DerefOf (WGDY [One]) [0x11] = \NR5A /* External reference */
            DerefOf (WGDY [One]) [0x12] = \NR5B /* External reference */
            Return (WGDY) /* \_SB_.PCI0.GP13.NCRD.WGDY */
        }

        Name (RWGY, Package (0x1E)
        {
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero, 
            Zero
        })
        Method (RWGS, 0, Serialized)
        {
            RWGY [Zero] = \GA20 /* External reference */
            RWGY [One] = \GA21 /* External reference */
            RWGY [0x02] = \GA22 /* External reference */
            RWGY [0x03] = \GA23 /* External reference */
            RWGY [0x04] = \GA24 /* External reference */
            RWGY [0x05] = \GA50 /* External reference */
            RWGY [0x06] = \GA51 /* External reference */
            RWGY [0x07] = \GA52 /* External reference */
            RWGY [0x08] = \GA53 /* External reference */
            RWGY [0x09] = \GA54 /* External reference */
            RWGY [0x0A] = \GB20 /* External reference */
            RWGY [0x0B] = \GB21 /* External reference */
            RWGY [0x0C] = \GB22 /* External reference */
            RWGY [0x0D] = \GB23 /* External reference */
            RWGY [0x0E] = \GB24 /* External reference */
            RWGY [0x0F] = \GB50 /* External reference */
            RWGY [0x10] = \GB51 /* External reference */
            RWGY [0x11] = \GB52 /* External reference */
            RWGY [0x12] = \GB53 /* External reference */
            RWGY [0x13] = \GB54 /* External reference */
            RWGY [0x14] = \GC20 /* External reference */
            RWGY [0x15] = \GC21 /* External reference */
            RWGY [0x16] = \GC22 /* External reference */
            RWGY [0x17] = \GC23 /* External reference */
            RWGY [0x18] = \GC24 /* External reference */
            RWGY [0x19] = \GC50 /* External reference */
            RWGY [0x1A] = \GC51 /* External reference */
            RWGY [0x1B] = \GC52 /* External reference */
            RWGY [0x1C] = \GC53 /* External reference */
            RWGY [0x1D] = \GC54 /* External reference */
            Return (RWGY) /* \_SB_.PCI0.GP13.NCRD.RWGY */
        }

        Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
        {
            If ((Arg0 == ToUUID ("f21202bf-8f78-4dc6-a5b3-1f738e285ade") /* Unknown UUID */))
            {
                If ((Arg2 == Zero))
                {
                    If ((Arg1 == Zero))
                    {
                        Return (Buffer (One)
                        {
                             0x05                                             // .
                        })
                    }
                    Else
                    {
                        Return (Buffer (One)
                        {
                             0x00                                             // .
                        })
                    }
                }

                If ((Arg2 == 0x02))
                {
                    Local0 = One
                    Return (Local0)
                }

                Return (Zero)
            }
            ElseIf ((Arg0 == ToUUID ("d2a8c3e8-4b69-4f00-82bd-fe8607803aa7") /* Unknown UUID */))
            {
                If ((Arg2 == Zero))
                {
                    If ((Arg1 == Zero))
                    {
                        Return (Buffer (One)
                        {
                             0x05                                             // .
                        })
                    }
                    Else
                    {
                        Return (Buffer (One)
                        {
                             0x00                                             // .
                        })
                    }
                }

                If ((Arg2 == 0x02))
                {
                    Local0 = One
                    Return (Local0)
                }

                Return (Zero)
            }
            Else
            {
                Return (Buffer (One)
                {
                     0x00                                             // .
                })
            }
        }
    }
}

