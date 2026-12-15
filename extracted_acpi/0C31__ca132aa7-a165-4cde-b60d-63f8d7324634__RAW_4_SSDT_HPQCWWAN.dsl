/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 0C31__ca132aa7-a165-4cde-b60d-63f8d7324634__RAW_4_SSDT_HPQCWWAN.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000425 (1061)
 *     Revision         0x01
 *     Checksum         0xB8
 *     OEM ID           "HP"
 *     OEM Table ID     "HPQCWWAN"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP", "HPQCWWAN", 0x00001000)
{
    External (_SB_.CAGS, MethodObj)    // 1 Arguments
    External (_SB_.PCI0.GP12, DeviceObj)
    External (_SB_.PCI0.GP12.D3HT, FieldUnitObj)
    External (_SB_.PCI0.GP12.DL23, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.L23D, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.GP12.PXSX, DeviceObj)
    External (_SB_.PCI0.GP12.SLOT, UnknownObj)
    External (_SB_.PCI0.GP12.VDID, UnknownObj)
    External (_SB_.PCI0.LPCB.EC0_.ECMX, MutexObj)
    External (_SB_.PCI0.LPCB.EC0_.ECRG, IntObj)
    External (_SB_.PCI0.LPCB.EC0_.WWP_, FieldUnitObj)
    External (_SB_.PSD0, MethodObj)    // 1 Arguments
    External (_SB_.PSD3, MethodObj)    // 1 Arguments
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (_SB_.SHPO, MethodObj)    // 2 Arguments
    External (SPCO, MethodObj)    // 2 Arguments
    External (WCLN, IntObj)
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
        Name (_S0W, 0x03)  // _S0W: S0 Device Wake State
        Name (OFEN, One)
        Name (ONEN, Zero)
        Name (LNRD, Zero)
        Method (UPRD, 1, Serialized)
        {
            If ((Arg0 <= 0x2710))
            {
                LNRD = Arg0
            }

            Return (LNRD) /* \_SB_.PCI0.GP12.LNRD */
        }

        Name (WKEN, Zero)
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
        }

        PowerResource (PXP, 0x00, 0x0000)
        {
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (Zero)
            }

            Method (_ON, 0, NotSerialized)  // _ON_: Power On
            {
                If ((ONEN == Zero))
                {
                    Return (Zero)
                }

                \_SB.SHPO (\WPWK, One)
                \_SB.PSD0 (SLOT)
                Stall (0x14)
                If ((\WCLN != Zero))
                {
                    SPCO (\WCLN, One)
                }

                Sleep (0x64)
                If ((\WPPE != Zero))
                {
                    \_SB.SGOV (\WPPE, Zero)
                }

                L23D ()
                OFEN = One
                ONEN = Zero
            }

            Method (_OFF, 0, NotSerialized)  // _OFF: Power Off
            {
                If ((VDID == Ones))
                {
                    Return (Zero)
                }

                If ((OFEN == Zero))
                {
                    Return (Zero)
                }

                DL23 ()
                Divide (LNRD, 0x03E8, Local0, Local1)
                Sleep (Local1)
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

                If ((WKEN != Zero))
                {
                    \_SB.SHPO (\WPWK, Zero)
                }

                OFEN = Zero
                ONEN = One
            }
        }

        Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
        {
            PXP, 
        })
        Name (_PRR, Package (0x01)  // _PRR: Power Resource for Reset
        {
            PXP, 
        })
        Name (_DSD, Package (0x02)  // _DSD: Device-Specific Data
        {
            ToUUID ("6211e2c0-58a3-4af3-90e1-927a4e0c55a4") /* Unknown UUID */, 
            Package (0x01)
            {
                Package (0x02)
                {
                    "HotPlugSupportInD3", 
                    One
                }
            }
        })
        Scope (PXSX)
        {
            Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
            {
                PXP, 
            })
            Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
            {
                PXP, 
            })
            Name (_PRR, Package (0x01)  // _PRR: Power Resource for Reset
            {
                PXP, 
            })
            Name (_S0W, 0x04)  // _S0W: S0 Device Wake State
            OperationRegion (RPXX, PCI_Config, Zero, 0x10)
            Field (RPXX, AnyAcc, NoLock, Preserve)
            {
                VDID,   32
            }

            Method (WWST, 0, Serialized)
            {
                If (CondRefOf (VDID))
                {
                    Switch (ToInteger (VDID))
                    {
                        Case (0x0A6C03F0)
                        {
                            Return (One)
                        }
                        Default
                        {
                            Return (Zero)
                        }

                    }
                }
                Else
                {
                    Return (Zero)
                }
            }
        }
    }
}

