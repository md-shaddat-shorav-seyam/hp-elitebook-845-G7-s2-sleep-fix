/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of 060E__1ab317d9-3f48-45a6-a8ad-d8f8df3483e0__RAW_3_SSDT_AMDTPL.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00000542 (1346)
 *     Revision         0x01
 *     Checksum         0x56
 *     OEM ID           "HP"
 *     OEM Table ID     "AMDTPL"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP", "AMDTPL", 0x00001000)
{
    External (_SB_.I2CC, DeviceObj)
    External (_SB_.IM71, FieldUnitObj)
    External (_SB_.IM72, FieldUnitObj)
    External (_SB_.THID, MethodObj)    // 0 Arguments
    External (G03E, FieldUnitObj)
    External (THHA, FieldUnitObj)
    External (TPLE, FieldUnitObj)
    External (TPSA, FieldUnitObj)

    Scope (\_SB.I2CC)
    {
        Device (TPL0)
        {
            Name (SBFB, ResourceTemplate ()
            {
                I2cSerialBusV2 (0x0010, ControllerInitiated, 0x00061A80,
                    AddressingMode7Bit, "\\_SB.I2CC",
                    0x00, ResourceConsumer, _Y00, Exclusive,
                    )
            })
            CreateWordField (SBFB, \_SB.I2CC.TPL0._Y00._ADR, BADR)  // _ADR: Address
            CreateDWordField (SBFB, \_SB.I2CC.TPL0._Y00._SPE, SPED)  // _SPE: Speed
            Name (SBFG, ResourceTemplate ()
            {
                GpioInt (Level, ActiveLow, Exclusive, PullUp, 0x0000,
                    "\\_SB.GPIO", 0x00, ResourceConsumer, ,
                    )
                    {   // Pin list
                        0x0000
                    }
            })
            CreateWordField (SBFG, 0x17, INT1)
            Name (_ADR, One)  // _ADR: Address
            Method (_HID, 0, NotSerialized)  // _HID: Hardware ID
            {
                Local1 = G03E /* External reference */
                CreateWordField (Local1, 0x08, PNID)
                CreateWordField (Local1, 0x0A, DNID)
                If ((PNID == 0xAF06))
                {
                    If ((DNID == 0x232D))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x333D))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x203D))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x20ED))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x518B))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x9B8B))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0xA68B))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x569E))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x9B95))
                    {
                        Return ("ELAN2513")
                    }
                }
                ElseIf ((PNID == 0xE509))
                {
                    If ((DNID == 0x07F5))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x07EF))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x07F0))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x07EE))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x08A2))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x08BF))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x08CB))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x0999))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x0803))
                    {
                        Return ("GTCH7503")
                    }
                    ElseIf ((DNID == 0x0A49))
                    {
                        Return ("GTCH7503")
                    }
                }
                ElseIf ((PNID == 0xAE0D))
                {
                    If ((DNID == 0x1392))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x14F5))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x14F4))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x1505))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x1407))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x13AB))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x1518))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x13BC))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x141E))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x1531))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x13CA))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x143D))
                    {
                        Return ("ELAN2513")
                    }
                }
                ElseIf ((PNID == 0xCF26))
                {
                    If ((DNID == 0x057D))
                    {
                        Return ("ELAN2513")
                    }
                    ElseIf ((DNID == 0x8C5F))
                    {
                        Return ("ELAN2513")
                    }
                }

                If (CondRefOf (\_SB.THID))
                {
                    Return (\_SB.THID ())
                }

                Return ("ELAN2513")
            }

            Name (_CID, "PNP0C50" /* HID Protocol Device (I2C bus) */)  // _CID: Compatible ID
            Name (_UID, 0x02)  // _UID: Unique ID
            Name (_S0W, 0x04)  // _S0W: S0 Device Wake State
            Method (_INI, 0, NotSerialized)  // _INI: Initialize
            {
                \_SB.IM71 = One
                \_SB.IM72 = One
                BADR = TPSA /* External reference */
                SPED = 0x00061A80
                INT1 = 0x5C
            }

            Method (_DSM, 4, NotSerialized)  // _DSM: Device-Specific Method
            {
                If ((Arg0 == ToUUID ("3cdff6f7-4267-4555-ad05-b30a3d8938de") /* HID I2C Device */))
                {
                    If ((Arg2 == Zero))
                    {
                        If ((Arg1 == One))
                        {
                            Return (Buffer (One)
                            {
                                 0x03                                             // .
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

                    If ((Arg2 == One))
                    {
                        Return (THHA) /* External reference */
                    }
                }
                Else
                {
                    Return (Buffer (One)
                    {
                         0x00                                             // .
                    })
                }
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                Return (TPLE) /* External reference */
            }

            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                Return (ConcatenateResTemplate (SBFB, SBFG))
            }
        }
    }
}

