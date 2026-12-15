/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20260930 (64-bit version)
 * Copyright (c) 2000 - 2026 Intel Corporation
 * 
 * Disassembling to symbolic ASL+ operators
 *
 * Disassembly of no_ui__7e374e25-8e01-4fee-87f2-390c23c606cd__RAW_10_SSDT_AMDNFCI2.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x0000014D (333)
 *     Revision         0x01
 *     Checksum         0x9D
 *     OEM ID           "HP    "
 *     OEM Table ID     "AMDNFCI2"
 *     OEM Revision     0x00000001 (1)
 *     Compiler ID      "INTL"
 *     Compiler Version 0x20160527 (538314023)
 */
DefinitionBlock ("", "SSDT", 1, "HP    ", "AMDNFCI2", 0x00000001)
{
    External (_SB_.I2CB, DeviceObj)
    External (NFCS, FieldUnitObj)
    External (OSIF, FieldUnitObj)

    Scope (\_SB.I2CB)
    {
        Device (NPC2)
        {
            Name (_ADR, One)  // _ADR: Address
            Name (_HID, "NXP8013")  // _HID: Hardware ID
            Name (_DDN, "NXP NFC For Win8.1")  // _DDN: DOS Device Name
            Name (_UID, 0x02)  // _UID: Unique ID
            Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
            {
                Name (RBUF, ResourceTemplate ()
                {
                    I2cSerialBusV2 (0x0029, ControllerInitiated, 0x00061A80,
                        AddressingMode7Bit, "\\_SB.I2CB",
                        0x00, ResourceConsumer, , Exclusive,
                        )
                    GpioInt (Level, ActiveLow, Exclusive, PullNone, 0x0000,
                        "\\_SB.GPIO", 0x00, ResourceConsumer, ,
                        )
                        {   // Pin list
                            0x0073
                        }
                    GpioIo (Exclusive, PullDefault, 0x0000, 0x0000, IoRestrictionOutputOnly,
                        "\\_SB.GPIO", 0x00, ResourceConsumer, ,
                        )
                        {   // Pin list
                            0x0079
                        }
                    GpioIo (Exclusive, PullDefault, 0x0000, 0x0000, IoRestrictionOutputOnly,
                        "\\_SB.GPIO", 0x00, ResourceConsumer, ,
                        )
                        {   // Pin list
                            0x0090
                        }
                })
                Return (RBUF) /* \_SB_.I2CB.NPC2._CRS.RBUF */
            }

            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (NFCS)
                {
                    If ((OSIF >= 0x08))
                    {
                        Return (0x0F)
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
        }
    }
}

