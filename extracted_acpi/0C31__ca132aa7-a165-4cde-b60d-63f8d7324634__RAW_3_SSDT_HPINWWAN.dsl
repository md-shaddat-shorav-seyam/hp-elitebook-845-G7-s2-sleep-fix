/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 0C31__ca132aa7-a165-4cde-b60d-63f8d7324634__RAW_3_SSDT_HPINWWAN.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000865 (2149)
 *     Revision         0x01
 *     Checksum         0xA1
 *     OEM ID           "HP"
 *     OEM Table ID     "HPINWWAN"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP", "HPINWWAN", 0x00001000)
{
    External (_SB_.CAGS, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.GP12, DeviceObj)
    External (_SB_.PCI0.GP12._ADR, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.D3HT, FieldUnitObj)
    External (_SB_.PCI0.GP12.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.LASX, UnknownObj)
    External (_SB_.PCI0.GP12.PXSX, DeviceObj)
    External (_SB_.PCI0.GP12.PXSX._ADR, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.SLOT, UnknownObj)
    External (_SB_.PCI0.GP12.SPCO, MethodObj)    // 2 Arguments
    External (_SB_.PCI0.GPCB, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PCI0.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PCI0.LPCB.EC0_.WWP_, FieldUnitObj)
    External (_SB_.PSD0, MethodObj)    // 1 Arguments
    External (_SB_.PSD3, MethodObj)    // 1 Arguments
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (_SB_.SHPO, MethodObj)    // 2 Arguments
    External (NEXP, IntObj)
    External (PEP0, UnknownObj)
    External (WCLN, IntObj)
    External (WDC2, IntObj)
    External (WDCT, IntObj)
    External (WLCT, IntObj)
    External (WMNS, IntObj)
    External (WMXS, IntObj)
    External (WPPE, IntObj)
    External (WPWK, IntObj)
    External (WWBR, IntObj)

    Scope (\_GPE)
    {
        Method (WAWK, 0, NotSerialized)
        {
            \_SB.SHPO (\WPWK, One)
            Notify (\_SB.PCI0.GP12, 0x02) // Device Wake
            \_SB.CAGS (\WPWK)
        }
    }

    Scope (\_SB.PCI0.GP12)
    {
        OperationRegion (PCI, PCI_Config, Zero, 0x0100)
        Field (PCI, AnyAcc, NoLock, Preserve)
        {
            WVID,   16, 
            WDID,   16
        }

        Method (PC2M, 1, Serialized)
        {
            Local0 = \_SB.PCI0.GPCB ()
            Local0 += ((Arg0 & 0x001F0000) >> One)
            Local0 += ((Arg0 & 0x07) << 0x0C)
            Return (Local0)
        }

        Method (GMIO, 1, Serialized)
        {
            OperationRegion (PXCS, SystemMemory, PC2M (\_SB.PCI0.GP12._ADR ()), 0x20)
            Field (PXCS, AnyAcc, NoLock, Preserve)
            {
                Offset (0x18), 
                PBUS,   8, 
                SBUS,   8
            }

            Local0 = \_SB.PCI0.GPCB ()
            Local0 += ((Arg0 & 0x001F0000) >> One)
            Local0 += ((Arg0 & 0x07) << 0x0C)
            Local0 += (SBUS << 0x14)
            Return (Local0)
        }

        Name (WKEN, Zero)
        Name (MOL3, One)
        Name (OFEN, One)
        Name (ONEN, Zero)
        Name (FLGN, Zero)
        Name (FLGF, Zero)
        Name (FLGW, Zero)
        Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
        {
            Return (Zero)
        }

        Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
        {
            If (Arg1)
            {
                WKEN = Zero
            }
            ElseIf ((Arg0 && Arg2))
            {
                WKEN = One
            }
            Else
            {
                WKEN = Zero
            }

            If ((Arg0 == Zero))
            {
                MOL3 = One
            }
            Else
            {
                MOL3 = Zero
            }
        }

        PowerResource (PXP, 0x00, 0x0000)
        {
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (PSTA ())
            }

            Method (_ON, 0, NotSerialized)  // _ON_: Power On
            {
                If (\_SB.PCI0.LPCB.EC0.ECRG)
                {
                    FLGN = MOL3 /* \_SB_.PCI0.GP12.MOL3 */
                    If ((ONEN == Zero))
                    {
                        Return (Zero)
                    }

                    \_SB.SHPO (\WPWK, One)
                    PON ()
                    L23D ()
                    If (FLGN)
                    {
                        Sleep (0x01F4)
                    }

                    OFEN = One
                    ONEN = Zero
                }
            }

            Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
            {
                If (\_SB.PCI0.LPCB.EC0.ECRG)
                {
                    If ((WVID == 0xFFFF))
                    {
                        Return (Zero)
                    }

                    If ((OFEN == Zero))
                    {
                        Return (Zero)
                    }

                    FLGF = MOL3 /* \_SB_.PCI0.GP12.MOL3 */
                    FLGW = WKEN /* \_SB_.PCI0.GP12.WKEN */
                    DL23 ()
                    POFF ()
                    If (FLGF)
                    {
                        If ((\WWBR != Zero))
                        {
                            \_SB.SGOV (\WWBR, Zero)
                            Sleep (0x1E)
                        }

                        Acquire (\_SB.PCI0.LPCB.EC0.ECMX, 0xFFFF)
                        \_SB.PCI0.LPCB.EC0.WWP = One
                        Release (\_SB.PCI0.LPCB.EC0.ECMX)
                    }

                    If (FLGW)
                    {
                        \_SB.SHPO (\WPWK, Zero)
                    }
                    Else
                    {
                        \_SB.SHPO (\WPWK, One)
                    }
                }

                OFEN = Zero
                ONEN = One
            }
        }

        Method (PSTA, 0, NotSerialized)
        {
            If (\_SB.PCI0.LPCB.EC0.ECRG)
            {
                If ((Zero == \_SB.PCI0.LPCB.EC0.WWP))
                {
                    If ((WVID == 0xFFFF))
                    {
                        Return (Zero)
                    }
                    Else
                    {
                        Return (One)
                    }
                }
                Else
                {
                    Return (Zero)
                }
            }
            Else
            {
                Return (Zero)
            }
        }

        Method (PON, 0, NotSerialized)
        {
            \_SB.PSD0 (SLOT)
            If (FLGN)
            {
                Acquire (\_SB.PCI0.LPCB.EC0.ECMX, 0xFFFF)
                \_SB.PCI0.LPCB.EC0.WWP = Zero
                Release (\_SB.PCI0.LPCB.EC0.ECMX)
                Sleep (PEP0)
                If ((\WWBR != Zero))
                {
                    \_SB.SGOV (\WWBR, One)
                }

                Sleep (0x14)
            }
            Else
            {
                Stall (0x14)
            }

            If ((\WCLN != Zero))
            {
                SPCO (\WCLN, One)
            }

            Sleep (0x64)
            If ((\WPPE != Zero))
            {
                \_SB.SGOV (\WPPE, Zero)
            }
        }

        Method (POFF, 0, NotSerialized)
        {
            If ((\WPPE != Zero))
            {
                \_SB.SGOV (\WPPE, One)
            }

            \_SB.PSD3 (SLOT)
            If ((\WCLN != Zero))
            {
                SPCO (\WCLN, Zero)
                Sleep (0x10)
            }
        }

        Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
        {
            Return (Package (0x01)
            {
                PXP, 
            })
        }

        Scope (PXSX)
        {
            Name (L850, Zero)
            Method (_PR0, 0, NotSerialized)  // _PR0: Power Resources for D0
            {
                Return (Package (0x01)
                {
                    \_SB.PCI0.GP12.PXP, 
                })
            }

            Method (_RST, 0, NotSerialized)  // _RST: Device Reset
            {
                OperationRegion (PXCS, SystemMemory, GMIO (\_SB.PCI0.GP12.PXSX._ADR ()), 0x0480)
                Field (PXCS, AnyAcc, NoLock, Preserve)
                {
                    VDID,   16, 
                    DVID,   16, 
                    Offset (0x78), 
                    DCTL,   16, 
                    DSTS,   16, 
                    Offset (0x80), 
                    LCTL,   16, 
                    LSTS,   16, 
                    Offset (0x98), 
                    DCT2,   16, 
                    Offset (0x148), 
                    Offset (0x14C), 
                    MXSL,   16, 
                    MNSL,   16, 
                    Offset (0x158), 
                    L1SC,   32
                }

                If ((VDID == 0x73608086))
                {
                    L850 = One
                }

                \_SB.SGOV (\WWBR, Zero)
                Local0 = Zero
                While ((\_SB.PCI0.GP12.LASX == One))
                {
                    If ((Local0 > 0x0C))
                    {
                        Break
                    }

                    Sleep (0x10)
                    Local0++
                }

                Notify (\_SB.PCI0.GP12.PXSX, One) // Device Check
                Local0 = Zero
                While (One)
                {
                    If ((Local0 > 0x0C))
                    {
                        Break
                    }

                    Sleep (0x10)
                    Local0++
                }

                \_SB.SGOV (\WPPE, Zero)
                \_SB.SGOV (\WWBR, One)
                Local0 = Zero
                While (One)
                {
                    If ((Local0 > 0x0C))
                    {
                        Break
                    }

                    Sleep (0x10)
                    Local0++
                }

                Local0 = Zero
                While ((\_SB.PCI0.GP12.LASX == Zero))
                {
                    If ((Local0 > 0x0C))
                    {
                        Break
                    }

                    Sleep (0x10)
                    Local0++
                }

                Sleep (0x0A)
                L1SC |= 0x0F
                If ((NEXP == Zero))
                {
                    DCTL = \WDCT /* External reference */
                    LCTL = \WLCT /* External reference */
                    DCT2 = \WDC2 /* External reference */
                    MXSL = \WMXS /* External reference */
                    MNSL = \WMNS /* External reference */
                }
                Else
                {
                    LCTL = 0x0142
                }

                Notify (\_SB.PCI0.GP12.PXSX, One) // Device Check
            }
        }
    }
}

