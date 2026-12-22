## Foundation Fieldbus and HART


### Overview

HART and FOUNDATION Fieldbus are the two main digital communication technologies of the process-instrumentation world. They connect field instruments (transmitters, valve positioners, analyzers) to control and asset-management systems.

- **HART** (Highway Addressable Remote Transducer) superimposes a digital signal on the traditional 4 to 20 mA analog loop. The analog signal keeps carrying the primary measurement, while the digital channel adds configuration, diagnostics and extra variables.
- **FOUNDATION Fieldbus** is an all-digital, multi-drop bus. It carries power and data on one twisted pair and lets field devices run control function blocks (such as a PID) themselves, so control can execute in the field.

**Key Points**

- HART is a hybrid analog/digital technology. It is easy to retrofit, and each device still has its own analog wire pair.
- FOUNDATION Fieldbus (FF) is fully digital and bus-powered. It needs engineering of segments, schedules and function blocks, and gives strong diagnostics and control-in-the-field capability.
- Both technologies are standardized in the IEC 61158 and IEC 61784 families and are now maintained by the FieldComm Group.
- Device descriptions (DD, EDDL, FDI, FDT/DTM) let host systems configure devices from different manufacturers consistently.
- Ethernet-APL (Advanced Physical Layer) is the newer Ethernet-based option for process automation. Many existing plants still run HART and FF, so the three are expected to coexist for years.

### Organization and Standards

- Both technologies were originally managed by separate organizations (the HART Communication Foundation and the Fieldbus Foundation), which merged into the FieldComm Group.
- FieldComm Group membership covers HART, WirelessHART, HART-IP, FOUNDATION Fieldbus, FDI, FDT/DTM, PA-DIM and Ethernet-APL technologies, and the FDT/DTM assets were transferred to FieldComm Group in 2024. [automation](https://www.automation.com/article/unified-device-integration-roadmap-fieldcomm-fdt)
- Relevant standards (verify edition and numbering for your project):

| Technology | Typical standard references |
| --- | --- |
| HART (wired) | IEC 61158 Type 20; IEC 61784-1 profile family 9 |
| WirelessHART | IEC 62591 |
| FOUNDATION Fieldbus H1 | IEC 61158 Type 1; physical layer in IEC 61158-2 |
| FOUNDATION Fieldbus HSE | IEC 61158 Type 5 |
| Device description | IEC 61804-3 (EDDL), IEC 62769 (FDI) |

### HART

#### Principle of Operation

A HART field device is a normal 4 to 20 mA transmitter that can also communicate digitally. The digital signal is a low-level frequency-shift keying (FSK) signal based on the Bell 202 standard, added on top of the loop current.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="100%" role="img">
<title>HART Loop and FSK Signal (svg_diagram)</title>
<rect width="760" height="390" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">HART Loop and FSK Signal (svg_diagram)</text>
<rect x="40" y="70" width="170" height="60" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="125" y="96" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">HART transmitter</text>
<text x="125" y="115" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">(slave device)</text>
<rect x="560" y="70" width="150" height="60" rx="6" fill="#e6f5e6" stroke="#2e7d32" />
<text x="635" y="96" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">24 V DC supply</text>
<text x="635" y="115" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">(loop power)</text>
<polyline points="125,70 125,45 635,45 635,70" fill="none" stroke="#555555" stroke-width="2" />
<polyline points="125,130 125,170 330,170" fill="none" stroke="#555555" stroke-width="2" />
<polyline points="450,170 635,170 635,130" fill="none" stroke="#555555" stroke-width="2" />
<text x="380" y="38" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">4 to 20 mA loop</text>
<rect x="330" y="150" width="120" height="40" rx="4" fill="#dbe9ff" stroke="#1f4e99" />
<text x="390" y="168" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">250 ohm / AI card</text>
<text x="390" y="182" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(primary master)</text>
<line x1="200" y1="170" x2="200" y2="225" stroke="#555555" stroke-width="2" stroke-dasharray="5 4" />
<line x1="300" y1="170" x2="300" y2="225" stroke="#555555" stroke-width="2" stroke-dasharray="5 4" />
<rect x="170" y="225" width="160" height="45" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="250" y="244" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Handheld / HART modem</text>
<text x="250" y="259" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(secondary master)</text>
<text x="60" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">FSK signal superimposed on loop current (illustrative, not to scale)</text>
<text x="130" y="322" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">1 (1200 Hz)</text>
<text x="270" y="322" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">0 (2200 Hz)</text>
<text x="410" y="322" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">1 (1200 Hz)</text>
<line x1="60" y1="350" x2="480" y2="350" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<path d="M60,350 q35,-30 70,0 t70,0 q17.5,-30 35,0 t35,0 t35,0 t35,0 q35,-30 70,0 t70,0" fill="none" stroke="#b71c1c" stroke-width="2" />
<text x="500" y="335" font-family="Arial, sans-serif" font-size="11" fill="#111111">Signal: about 0.5 mA peak, zero average</text>
<text x="500" y="353" font-family="Arial, sans-serif" font-size="11" fill="#111111">so the DC analog value is unaffected</text>
<text x="500" y="371" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data rate: 1200 bit/s (Bell 202 FSK)</text>
</svg>

| Aspect | Value |
| --- | --- |
| Modulation | Bell 202 FSK, 1200 Hz for logic 1 and 2200 Hz for logic 0 |
| Data rate | 1200 bit/s |
| Signal level | Roughly 0.5 mA peak, averaging to zero over time |
| Character format | 11 bits: 1 start, 8 data, 1 odd parity, 1 stop |
| Medium | Twisted pair, usually shielded, shared with the 4 to 20 mA loop |
| Loop resistance for communication | About 230 to 600 ohms; 250 ohms is the common choice |
| Typical cable length | Up to roughly 1500 m multi-conductor and 3000 m single shielded pair, depending on cable capacitance |

#### Communication Model

- HART is master/slave. A device speaks only when addressed.
- Up to two masters are supported: a primary master (typically the control system or asset manager) and a secondary master (typically a handheld communicator or a configuration laptop).
- A normal request/response exchange takes roughly 0.5 s, so a point-to-point HART link handles about two exchanges per second. This is adequate for configuration and diagnostics but not for fast control.
- **Burst mode:** a device can send a chosen command response repeatedly without being polled, giving roughly three to four updates per second.
- **Point-to-point mode:** one device per loop, poll address 0, analog signal active.
- **Multi-drop mode:** several devices share one pair. Each device fixes its current (typically 4 mA) and communicates digitally only. The number of devices is limited by the specification version (up to 15 in older revisions, up to 63 in HART 6 and 7) and by the practical update rate. It is rarely used for control.

#### Frame Structure

| Field | Size | Purpose |
| --- | --- | --- |
| Preamble | 5 to 20 bytes of 0xFF | Receiver synchronization |
| Delimiter | 1 byte | Frame type (master request STX, slave response ACK, burst BACK) and address format |
| Address | 1 byte (short) or 5 bytes (long) | Poll address or unique device identity (manufacturer ID, device type, device ID) |
| Command | 1 byte (expanded forms exist) | Command number |
| Byte count | 1 byte | Number of status and data bytes that follow |
| Response code and status | 2 bytes (responses only) | Communication errors or command response code, then field device status |
| Data | 0 to about 25 bytes (typical) | Command-specific data |
| Checksum | 1 byte | Longitudinal parity over the frame |

The short address (poll address) is used on a known loop. The long address is a globally unique device identifier and is the preferred form because it avoids addressing the wrong device.

#### Field Device Status Byte

| Bit | Meaning |
| --- | --- |
| 7 | Device malfunction |
| 6 | Configuration changed |
| 5 | Cold start |
| 4 | More status available |
| 3 | Loop current fixed |
| 2 | Loop current saturated |
| 1 | Non-primary variable out of limits |
| 0 | Primary variable out of limits |

#### Command Classes

| Class | Command range | Description |
| --- | --- | --- |
| Universal | 0 to 30, plus selected higher numbers | Supported by every HART device |
| Common practice | 32 to 126 | Optional, widely implemented functions |
| Device-specific | 128 to 253 | Manufacturer-defined functions, described in the DD |

Selected universal commands:

| Command | Function |
| --- | --- |
| 0 | Read unique identifier |
| 1 | Read primary variable |
| 2 | Read loop current and percent of range |
| 3 | Read dynamic variables and loop current |
| 6 | Write polling address |
| 12 / 17 | Read / write message |
| 13 / 18 | Read / write tag, descriptor, date |
| 20 / 22 | Read / write long tag |
| 38 | Reset configuration-changed flag |
| 48 | Read additional device status |

Devices expose up to four dynamic variables: the primary (PV), secondary (SV), tertiary (TV) and quaternary (QV) variables. The PV normally maps to the 4 to 20 mA output.

```mermaid
sequenceDiagram
    participant H as Host (primary master)
    participant D as HART device
    H->>D: STX, command 0 (read unique identifier), short frame
    D-->>H: ACK, manufacturer ID, device type, device ID
    H->>D: STX, command 3 (read dynamic variables), long frame
    D-->>H: ACK, loop current, PV, SV, TV, QV, status bytes
    H->>D: STX, command 38 (reset configuration-changed flag)
    D-->>H: ACK, response code OK
```

#### Device Descriptions and Integration

- Device-specific commands and menus are described in a DD (Device Description), written in EDDL, so hosts can configure any HART device without custom code.
- FDT/DTM and FDI are the later device-integration technologies. FieldComm Group's Strategic Integration Committee announced an updated FDI specification for the end of 2026. Its roadmap lists the updated FDI Developer Toolkit for the end of 2027 and market availability of registered FDI-enabled systems and devices in 2029. [itwire](https://itwire.com/it-industry-news/deals/unified-device-integration-roadmap-solidified-following-fieldcomm-group-and-fdt-group-business-combination)[automation](https://www.automation.com/article/unified-device-integration-roadmap-fieldcomm-fdt)
- FieldComm Group continues to publish revised HART DD Library releases, such as the 2026 Release 1. [fieldcommgroup](https://www.fieldcommgroup.org/node/1561)

#### WirelessHART and HART-IP

- **WirelessHART** (IEC 62591) is a self-organizing mesh network at 2.4 GHz using IEEE 802.15.4 radios, time-slotted communication (10 ms slots), channel hopping and AES-128 encryption. A gateway connects the mesh to the plant network, and a network manager schedules the traffic. Update intervals range from about 1 s to hours, which suits monitoring and battery-powered devices.
- **HART-IP** carries HART messages over TCP or UDP (port 5094), letting hosts reach wired and wireless HART devices through Ethernet-connected gateways or devices.

#### Current Specification Status

- HART Protocol Specification Release 7.10 was published in August 2026. It clarified how minor protocol revisions are adopted, simplified the handling of Device Family specifications (five proposed families were enabled), and brought the Block Transfer Specification to Revision 2.0. [fieldcommgroup](https://support.fieldcommgroup.org/support/solutions/articles/8000056458-change-log-for-the-hart-protocol-specifications)
- The ballot for HART 7.10 also discussed enhancements such as digital write protect, HART-IP improvements (DiffServ, mDNS with DNS-SD) and SafeHART. Confirm which of these items are in the final published specifications before relying on them [Unverified]. [fieldcommgroup](https://support.fieldcommgroup.org/support/solutions/articles/8000125558-hart-protocol-7-10-specification-ballot-we-need-your-insights-)

#### HART Loop Design

The supply voltage must cover the transmitter's minimum operating voltage plus the voltage drop across the total loop resistance at the maximum loop current:

$$V_{supply} \ge V_{min,tx} + I_{max} \times R_{loop}$$

**Example**

A transmitter needs at least 10.5 V. The loop includes a 250 ohm input resistor and 50 ohms of cable, and the maximum current (alarm level) is 22 mA:

$$V_{supply} \ge 10.5\,V + 0.022\,A \times 300\,\Omega = 17.1\,V$$

**Output**

A 24 V supply leaves about 6.9 V of margin. If the margin were negative, the transmitter could not reach its high alarm current or its HART signal could distort.

Additional HART installation notes:

- Never remove the loop resistance. HART needs a minimum impedance (typically 230 ohms or more) for the digital signal to be seen.
- Check that analog input filters, isolators, barriers and surge protectors pass the HART frequency band (about 500 Hz to 10 kHz). Devices labeled "HART transparent" are designed for this.
- NAMUR NE43 defines the analog signal range: 3.8 to 20.5 mA is the valid measurement range, and currents below about 3.6 mA or above about 21 mA indicate failure.
- HART is compatible with intrinsically safe installations when certified barriers and devices are used.

#### PLC Integration of HART

HART-enabled analog input modules read the analog value and also read HART data from the device. The module maps selected HART variables and status into the PLC process image, or it passes HART messages to an asset-management host (a HART multiplexer or pass-through function). The way HART data is presented varies by module vendor.

**Example**

A function block that scales a 4 to 20 mA pressure signal, applies NE43 limits, and compares the analog result to the HART primary variable delivered by a HART-enabled input module:

```st
FUNCTION_BLOCK FB_HartPressure
VAR_INPUT
    AI_mA       : REAL;   // measured loop current, mA
    HartPV      : REAL;   // HART primary variable in engineering units (bar) from the module
    HartCommOk  : BOOL;   // module flag: HART communication healthy
    HartMalfunc : BOOL;   // device status bit 7: device malfunction
END_VAR
VAR_OUTPUT
    PV_Analog   : REAL;
    Valid       : BOOL;
    Mismatch    : BOOL;
    DeviceAlarm : BOOL;
END_VAR
VAR CONSTANT
    RangeLo       : REAL := 0.0;    // bar at 4 mA
    RangeHi       : REAL := 10.0;   // bar at 20 mA
    NE43_LowFail  : REAL := 3.6;    // mA
    NE43_HighFail : REAL := 21.0;   // mA
    Tolerance     : REAL := 0.1;    // bar
END_VAR

Valid := (AI_mA >= NE43_LowFail) AND (AI_mA <= NE43_HighFail);
IF Valid THEN
    PV_Analog := RangeLo + (AI_mA - 4.0) / 16.0 * (RangeHi - RangeLo);
ELSE
    PV_Analog := 0.0;
END_IF;
Mismatch    := Valid AND HartCommOk AND (ABS(PV_Analog - HartPV) > Tolerance);
DeviceAlarm := HartMalfunc OR (NOT Valid);
END_FUNCTION_BLOCK
```

**Output**

With `AI_mA = 12.0`, `PV_Analog` is 5.0 bar. If the HART PV reads 5.02 bar, `Mismatch` stays FALSE. If the loop current falls to 3.5 mA, `Valid` goes FALSE and `DeviceAlarm` goes TRUE. A persistent difference between the analog and digital values indicates a range or calibration mismatch, which is a valuable diagnostic that a plain 4 to 20 mA input cannot provide.

### FOUNDATION Fieldbus

#### Variants

| Variant | Speed and medium | Role |
| --- | --- | --- |
| H1 | 31.25 kbit/s, twisted pair with bus power | Connects field devices on a segment |
| HSE (High Speed Ethernet) | 100 Mbit/s Ethernet, TCP/UDP/IP | Backbone connecting linking devices, controllers, hosts and HSE field devices |

H1 shares its physical layer concept with PROFIBUS PA (IEC 61158-2). The two protocols above the physical layer are different and incompatible.

#### H1 Physical Layer

| Item | Typical value |
| --- | --- |
| Bit rate | 31.25 kbit/s (about 32 µs per bit) |
| Coding | Manchester (biphase-L) |
| Signal | Roughly 0.75 to 1 V peak-to-peak on the bus |
| Bus power | 9 to 32 V DC (intrinsically safe segments use lower voltage under FISCO) |
| Cable Type A | Shielded twisted pair, up to 1900 m segment length |
| Repeaters | Up to four repeaters, extending the total reach |
| Termination | Two terminators (about 100 ohm in series with about 1 µF), one at each end of the trunk |
| Devices per segment | Up to 32 by address, usually 12 to 16 on non-IS segments and fewer on IS segments |

Spur lengths shrink as the device count grows (typical guidance, verify with the installation guide):

| Devices on segment | Maximum spur length |
| --- | --- |
| 1 to 12 | 120 m |
| 13 to 14 | 90 m |
| 15 to 18 | 60 m |
| 19 to 24 | 30 m |
| 25 to 32 | 1 m |

The trunk length plus all spur lengths must remain within the 1900 m segment limit.

An FF segment needs a fieldbus power supply (power conditioner). Its impedance keeps the supply from shorting out the communication signal. For hazardous areas, FISCO (Fieldbus Intrinsically Safe Concept) and FNICO (Fieldbus Non-Incendive Concept) simplify certification of intrinsically safe segments, usually at the cost of fewer devices and shorter cable.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="100%" role="img">
<title>FOUNDATION Fieldbus H1 Segment (svg_diagram)</title>
<rect width="760" height="350" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">FOUNDATION Fieldbus H1 Segment (svg_diagram)</text>
<rect x="30" y="50" width="150" height="50" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="105" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">H1 interface / linking device</text>
<text x="105" y="89" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(Link Active Scheduler)</text>
<rect x="230" y="50" width="160" height="50" rx="6" fill="#e6f5e6" stroke="#2e7d32" />
<text x="310" y="72" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Power supply and</text>
<text x="310" y="89" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">power conditioner</text>
<line x1="105" y1="100" x2="105" y2="160" stroke="#555555" stroke-width="2" />
<line x1="310" y1="100" x2="310" y2="160" stroke="#555555" stroke-width="2" />
<line x1="40" y1="160" x2="720" y2="160" stroke="#1f4e99" stroke-width="4" />
<rect x="25" y="148" width="15" height="24" fill="#eeeeee" stroke="#555555" />
<text x="32" y="164" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">T</text>
<rect x="720" y="148" width="15" height="24" fill="#eeeeee" stroke="#555555" />
<text x="727" y="164" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">T</text>
<line x1="150" y1="160" x2="150" y2="250" stroke="#555555" stroke-width="2" />
<line x1="290" y1="160" x2="290" y2="250" stroke="#555555" stroke-width="2" />
<rect x="90" y="250" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="150" y="272" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Device A</text>
<text x="150" y="288" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Transmitter (AI)</text>
<rect x="230" y="250" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="290" y="272" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Device B</text>
<text x="290" y="288" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Backup LAS (link master)</text>
<rect x="440" y="135" width="170" height="50" rx="4" fill="#eeeeee" stroke="#555555" />
<text x="525" y="157" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Junction box</text>
<text x="525" y="173" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">(spur protection)</text>
<line x1="470" y1="185" x2="450" y2="250" stroke="#555555" stroke-width="2" />
<line x1="525" y1="185" x2="540" y2="250" stroke="#555555" stroke-width="2" />
<line x1="590" y1="185" x2="630" y2="250" stroke="#555555" stroke-width="2" />
<rect x="410" y="250" width="80" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="450" y="272" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Device C</text>
<text x="450" y="288" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Positioner (PID)</text>
<rect x="500" y="250" width="80" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="540" y="272" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Device D</text>
<text x="540" y="288" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Transmitter</text>
<rect x="590" y="250" width="80" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="630" y="272" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Device E</text>
<text x="630" y="288" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Valve (AO)</text>
<text x="380" y="332" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Trunk plus spurs: max 1900 m (Type A cable); spur length depends on device count; T = terminator</text>
</svg>

#### Data Link Layer: Link Active Scheduler

- One device on the segment acts as the **Link Active Scheduler (LAS)**. It controls who may transmit and when, which makes communication deterministic.
- Devices capable of becoming LAS are **Link Master** devices. If the active LAS fails, a backup LAS takes over. Devices that cannot become LAS are called basic devices.
- **Scheduled (cyclic) traffic:** the LAS sends a Compel Data (CD) message to a device that publishes a value. The publisher broadcasts it on the bus, and all subscribers receive it in the same transmission (publisher/subscriber model).
- **Unscheduled (acyclic) traffic:** between scheduled slots, the LAS passes a token to devices for client/server exchanges, such as parameter reads and writes, alarms, trends and diagnostics.
- **Housekeeping:** the LAS maintains a live list of active devices by probing addresses and distributes time so that function block execution is synchronized.
- **Macrocycle:** the repeating schedule period. All scheduled transfers and block executions fit within it, and it is typically hundreds of milliseconds to about a second for process loops.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240" width="100%" role="img">
<title>FOUNDATION Fieldbus Macrocycle (svg_diagram)</title>
<rect width="700" height="240" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">FOUNDATION Fieldbus Macrocycle (svg_diagram)</text>
<text x="40" y="58" font-family="Arial, sans-serif" font-size="12" fill="#111111">Bus activity (LAS)</text>
<rect x="110" y="70" width="90" height="40" fill="#e6f5e6" stroke="#2e7d32" />
<text x="155" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">CD: AI-1</text>
<rect x="200" y="70" width="90" height="40" fill="#e6f5e6" stroke="#2e7d32" />
<text x="245" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">CD: AI-2</text>
<rect x="290" y="70" width="150" height="40" fill="#eeeeee" stroke="#555555" stroke-dasharray="4 3" />
<text x="365" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Unscheduled window</text>
<rect x="440" y="70" width="80" height="40" fill="#e6f5e6" stroke="#2e7d32" />
<text x="480" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">CD: PID out</text>
<rect x="520" y="70" width="140" height="40" fill="#eeeeee" stroke="#555555" stroke-dasharray="4 3" />
<text x="590" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Unscheduled window</text>
<text x="40" y="138" font-family="Arial, sans-serif" font-size="12" fill="#111111">Function block execution</text>
<rect x="40" y="150" width="70" height="36" fill="#fff4d6" stroke="#8a6d00" />
<text x="75" y="173" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">AI-1 exec</text>
<rect x="130" y="150" width="70" height="36" fill="#fff4d6" stroke="#8a6d00" />
<text x="165" y="173" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">AI-2 exec</text>
<rect x="290" y="150" width="80" height="36" fill="#fff4d6" stroke="#8a6d00" />
<text x="330" y="173" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">PID exec</text>
<rect x="520" y="150" width="80" height="36" fill="#fff4d6" stroke="#8a6d00" />
<text x="560" y="173" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">AO exec</text>
<line x1="40" y1="208" x2="660" y2="208" stroke="#555555" stroke-width="1.5" />
<line x1="40" y1="202" x2="40" y2="214" stroke="#555555" stroke-width="1.5" />
<line x1="660" y1="202" x2="660" y2="214" stroke="#555555" stroke-width="1.5" />
<text x="350" y="228" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">One macrocycle (repeats; CD = Compel Data, publisher transmits when compelled)</text>
</svg>

```mermaid
flowchart TD
    A[LAS starts macrocycle] --> B[Send Compel Data to publisher per schedule]
    B --> C[Publisher broadcasts value and status]
    C --> D[Subscribers receive data]
    D --> E{More scheduled transfers?}
    E -- Yes --> B
    E -- No --> F[Unscheduled window: LAS passes token]
    F --> G[Client/server requests, alarms, trends, diagnostics]
    G --> H[LAS probes addresses, updates live list, distributes time]
    H --> I{Macrocycle finished?}
    I -- No --> F
    I -- Yes --> A
```

Node addresses on an H1 segment follow this pattern: 0 to 15 are reserved, 16 to 247 are for permanent devices, 248 to 251 are default addresses for unassigned devices, and 252 to 255 are for temporary (visitor) devices such as handheld tools.

#### Application and User Layers

- **Virtual Communication Relationships (VCRs)** define the communication patterns: client/server, publisher/subscriber (cyclic data) and report distribution (alarms and events).
- A device's functionality is organized into **blocks**:
  - **Resource block:** device-level data such as identity, manufacturer, hardware status and write protection.
  - **Transducer blocks:** the interface to the sensor or actuator hardware, including calibration and linearization.
  - **Function blocks:** standardized signal-processing and control algorithms, such as AI (analog input), AO (analog output), DI, DO, PID, bias, ratio, selector and arithmetic blocks.
- **Block modes:** each block has a target mode, actual mode and permitted modes, for example Out of Service (O/S), Manual (MAN), Auto, Cascade (CAS) and Remote Cascade (RCAS). Modes determine whether the block runs, accepts a setpoint, or follows a remote setpoint.
- **Control in the field:** a PID block can run inside a positioner or transmitter. The host supplies setpoints and monitors, while the loop continues to run if the host communication fails.
- **Status with every value:** every function block value carries a status byte describing quality (bad, uncertain, good non-cascade, good cascade), a substatus and limit bits, so a receiving block knows whether to trust the value.
- **Device description:** DD files (and capability files, which describe supported block types and resources) allow host systems to configure and commission devices from any vendor.

#### Linking Devices and HSE

- A **linking device** connects one or more H1 segments to the HSE backbone, so a controller or host can reach many segments over Ethernet.
- HSE supports Ethernet redundancy, higher-level control strategies (flexible function blocks for discrete and batch tasks) and HSE field devices that attach directly to Ethernet.
- Some linking devices also expose the H1 data through other protocols such as Modbus TCP, EtherNet/IP, PROFINET or OPC UA, so a PLC without native FF support can read function block outputs [verify what each product supports].

#### FF Segment Power Budget

**Example**

A segment has 8 devices, each drawing 15 mA, and the farthest device sits 1000 m from the power supply on Type A cable with a loop resistance of about 44 ohms per kilometer. The worst case lumps the full load at the far end:

$$I_{total} = 8 \times 15\,mA = 120\,mA$$



$$\Delta V = I_{total} \times R_{loop} = 0.12\,A \times 44\,\Omega = 5.3\,V$$

**Output**

With a 24 V supply, about 18.7 V remains at the far end, comfortably above the 9 V minimum device voltage. An intrinsically safe (FISCO) segment has a lower supply voltage and current limit, so it supports fewer devices and requires a separate calculation.

#### Macrocycle Estimate

The macrocycle must be long enough for all scheduled transfers plus a share for unscheduled traffic:

$$T_{macrocycle} \ge \sum T_{sched} + T_{unsched,min}$$

For example, with an assumed 10 ms per scheduled publication, 6 publishing function blocks need about 60 ms. If at least 40% of the cycle is reserved for unscheduled traffic, the total cycle is about 100 ms at minimum. Real timing depends on message length and device response, so use the host engineering tool's schedule calculation.

#### PLC and DCS Integration of FF

- FF is usually integrated by a DCS or by an HSE linking device. PLC-based systems typically use a linking device gateway to receive function block values as I/O tags.
- Values commonly arrive as a floating-point number plus a one-byte status, with block mode and alarm data available through other mappings. The layout depends on the gateway.
- The status byte holds quality in bits 7 and 6, substatus in bits 5 to 2 and limit information in bits 1 and 0.

**Example**

```st
FUNCTION FF_Quality : USINT
VAR_INPUT
    StatusByte : BYTE;
END_VAR
// 0 = Bad, 1 = Uncertain, 2 = Good (non-cascade), 3 = Good (cascade)
FF_Quality := BYTE_TO_USINT(SHR(StatusByte, 6) AND 16#03);
END_FUNCTION
```

```st
// Value and status delivered by an FF linking device for an AI block
Q := FF_Quality(StatusByte := Ai1_Status);
IF Q >= 2 THEN
    Level_m := Ai1_Value;      // trust the value
    LevelFault := FALSE;
ELSE
    LevelFault := TRUE;        // bad or uncertain: apply the plant's fail-safe rule
END_IF;
```

**Output**

A status byte of `16#80` yields quality 2 (good), `16#C0` yields quality 3 (good, cascade), `16#40` yields quality 1 (uncertain) and `16#00` yields quality 0 (bad). Only values with quality 2 or 3 are used, and anything else raises `LevelFault`.

### Commissioning Workflows

#### HART

1. Confirm wiring, loop resistance (at least about 250 ohms) and supply margin.
2. Connect a handheld communicator or HART modem across the loop resistor (never across the supply).
3. Read the device identity (command 0), then check tag, range, units and damping.
4. Perform the sensor trim and loop test (fixed-current output), and compare the digital PV to the analog reading.
5. Reset the configuration-changed flag after approved changes and document them.

#### FOUNDATION Fieldbus

1. Verify segment cabling, terminators, shield grounding, polarity and power conditioner outputs.
2. Check segment signal quality and voltage with an FF segment checker.
3. Commission devices in the host tool: assign tags and addresses, load the DD files and decommission any visitor addresses.
4. Configure function blocks, links between blocks and block modes, then set the macrocycle schedule.
5. Download the schedule to the LAS and verify block execution, alarms, and status propagation.
6. Test backup LAS failover and device replacement behavior.

### Diagnostics and Troubleshooting

| Technology | Symptom | Likely cause | Check |
| --- | --- | --- | --- |
| HART | No response | Loop resistance too low, wrong address, HART-blocking filter or barrier | Loop impedance, long address, transparent barriers |
| HART | Intermittent communication | Noise, long cable, high capacitance | Shield grounding, cable run, other loads |
| HART | Analog and digital PV differ | Range or trim mismatch | Compare trim points, scaling, device range |
| HART | Loop current fixed at 4 mA | Multi-drop address set or device in fixed-current test mode | Poll address, loop test state |
| FF | Device missing from live list | Address conflict, low voltage, wiring or polarity fault | Segment voltage, polarity, address |
| FF | Segment unstable | Missing or extra terminator, cable too long, too many devices | Terminators, length budget, device count |
| FF | Bad or uncertain status | Sensor fault, block out of service, upstream block problem | Block mode, transducer status, upstream blocks |
| FF | Slow acyclic response | Unscheduled time too short | Macrocycle and schedule |

### Comparison

| Aspect | HART | FOUNDATION Fieldbus H1 | Ethernet-APL |
| --- | --- | --- | --- |
| Nature | Digital on 4 to 20 mA | All-digital bus | Ethernet over single pair |
| Wiring | One pair per device (typical) | Multi-drop trunk and spurs | Single pair Ethernet, point-to-point to switches |
| Primary measurement | Analog 4 to 20 mA | Digital with status | Digital via the chosen protocol |
| Speed | 1200 bit/s | 31.25 kbit/s | 10 Mbit/s |
| Power | Loop-powered | Bus-powered | Powered on the same pair |
| Control in the field | No | Yes (function blocks) | Depends on protocol |
| Installed base focus | Very large, brownfield friendly | Process plants with bus architectures | New and upgraded plants |

Ethernet-APL was developed jointly by FieldComm Group, ODVA, the OPC Foundation and PI, and a joint working group completed key extensions in 2025 that align Single Pair Ethernet (10BASE-T1L) standardization with Ethernet-APL. Ethernet-APL uses IEEE 802.3cg 10BASE-T1L physical signaling for field instruments, with cable runs up to about 1000 m and support for hazardous areas [general knowledge; verify port classes for your installation]. [opcfoundation](https://opcfoundation.org/?p=22189)

### Selection Guidance

- **Choose HART** when upgrading existing 4 to 20 mA instrumentation, when you need diagnostics and remote configuration without changing the control architecture, or when wireless monitoring is needed (WirelessHART).
- **Choose FOUNDATION Fieldbus** where a plant already uses FF, or where control in the field, high device density per cable and rich diagnostics justify the added engineering effort.
- **Consider Ethernet-APL** for new projects that want Ethernet connectivity down to the instrument. [Inference] Market direction suggests APL will gain share over time, but existing HART and FF installations will remain in service for many years.

### Security and Reliability Notes

- Wired HART and FF H1 have limited built-in security. Control physical and network access to handhelds, gateways, linking devices and engineering workstations.
- WirelessHART provides encryption and authentication within the mesh, but the gateway and network manager still need network protection.
- Use write protection (hardware or software) on critical devices, and track changes with the configuration-changed flag (HART) or the resource block write lock (FF).
- Validate any behavior claim, limit or timing against the specific device and host documentation, because implementations vary by manufacturer and specification version.

**Conclusion**

HART and FOUNDATION Fieldbus solve different problems. HART adds digital intelligence to an existing analog loop with minimal change. FF replaces the analog loop with a digital bus that supports multi-drop wiring and field-based control. PLC and DCS engineers should know the loop and segment design rules, understand how status and quality travel with values, and plan device-management tools (DD, FDT, FDI) for the long term. They should also follow Ethernet-APL as the next physical layer for process instrumentation.

**Related Topics**

- PROFIBUS PA and the shared 31.25 kbit/s physical layer
- Ethernet-APL and 10BASE-T1L single pair Ethernet
- WirelessHART network design and gateways
- HART-IP and asset-management integration
- FDI, FDT/DTM and EDDL device integration
- Intrinsic safety concepts (entity and FISCO)
- NAMUR NE43 and analog signal diagnostics
- Control in the field versus controller-based control

**Next Steps**

- Calculate loop voltage margins and verify HART-transparent components for a sample instrument loop.
- Practice reading HART commands 0 and 3 with a HART modem and a test transmitter.
- Design an H1 segment (device count, spur lengths, power budget, terminators) and estimate its macrocycle.
- Write a PLC function that decodes FF status quality and applies fail-safe handling.