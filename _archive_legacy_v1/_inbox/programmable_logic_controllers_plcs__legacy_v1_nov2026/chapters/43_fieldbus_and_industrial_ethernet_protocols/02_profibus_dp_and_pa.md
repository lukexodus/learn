## PROFIBUS DP and PA


### Introduction

PROFIBUS (PROcess FIeld BUS) is a serial fieldbus family for connecting controllers to distributed field devices. It originated in a German research programme in the late 1980s and is now maintained by PROFIBUS & PROFINET International (PI). It remains widely installed in factory and process plants. It has two main application variants:

- **PROFIBUS DP (Decentralized Periphery):** fast cyclic exchange between a controller (PLC) and distributed I/O, drives, valve terminals, encoders and similar factory-automation devices. It runs on RS-485 (or fiber) at 9.6 kbit/s to 12 Mbit/s.
- **PROFIBUS PA (Process Automation):** the same DP protocol on an intrinsically safe, bus-powered, two-wire physical layer (MBP) at a fixed 31.25 kbit/s. It connects process instruments such as transmitters, analyzers and valve positioners in hazardous areas.

PA is not a separate protocol. A PA device is addressed and scanned like a DP slave. It differs in its physical layer and in the device profile that defines its data and behavior.

Four terms are used throughout:

- **Bit time ($t_{bit}$):** the duration of one bit on the line, $t_{bit} = 1/B$ for baud rate $B$.
- **GSD (General Station Description):** a text file supplied by the device vendor that tells the engineering tool the device's capabilities, baud rates, modules and parameters.
- **Ident number:** a 16-bit number assigned by PI that identifies a device type. A master refuses to exchange data with a slave whose ident number differs from the configured one.
- **Master/slave:** an active station that may initiate transactions (master), versus a passive station that only answers when polled (slave).

### Standards and Variants

PROFIBUS is standardized in IEC 61158 (fieldbus Type 3) and IEC 61784-1 (Communication Profile Family 3). The PA physical layer is the IEC 61158-2 31.25 kbit/s layer, which PA shares with FOUNDATION Fieldbus H1. The two systems share the physical layer but not the protocol or device model.

| Variant | Purpose | Physical layer | Status |
| --- | --- | --- | --- |
| PROFIBUS FMS | General peer-to-peer messaging between controllers | RS-485 | Legacy, rarely used |
| PROFIBUS DP | Cyclic I/O and drive communication | RS-485, RS-485-IS, fiber | Dominant variant |
| PROFIBUS PA | Process instrumentation | MBP (31.25 kbit/s), intrinsically safe | Process industry |

**DP protocol versions**

| Version | Main capabilities |
| --- | --- |
| DP-V0 | Cyclic data exchange, station diagnostics, parameterization and configuration at start-up, Sync/Freeze |
| DP-V1 | Acyclic read/write (record data by slot and index), alarm handling, class 2 master connections, device parameterization at run time |
| DP-V2 | Isochronous mode (cycle-synchronous), slave-to-slave communication (DXB), time stamps, up/download of large data areas, redundancy options |

Versions are backward compatible. A DP-V1 master can run DP-V0-only slaves, and the extended features are used only with slaves that support them.

### Protocol Architecture

PROFIBUS uses a reduced OSI stack of Layer 1, Layer 2 and a user layer. Layers 3 to 6 are not implemented, and DP uses no Layer 7 application layer (that is used by FMS).

| Layer | DP | PA |
| --- | --- | --- |
| User / application | DP functions, DP-V1 services, application profiles (PROFIdrive, PROFIsafe, ...) | DP functions plus PA device profile (block model) |
| DDLM (Direct Data Link Mapper) | Interface between the user layer and Layer 2 | Same |
| Layer 2: FDL (Fieldbus Data Link) | Hybrid medium access, telegram framing, token handling | Same |
| Layer 1 | RS-485 / RS-485-IS / fiber | MBP, IEC 61158-2 |

The FDL layer provides both the token-passing mechanism between masters and the master-slave polling, so a single bus can host several masters and many slaves.

### Network Roles, Addressing and Topology

**Station types**

- **Class 1 DP master (DPM1):** typically the PLC. It runs the cyclic exchange with its assigned slaves. A slave is owned by exactly one DPM1 at a time, which has write access to its outputs.
- **Class 2 DP master (DPM2):** an engineering, commissioning or diagnostic device. It reads slave inputs, outputs and diagnostics without owning the slave. It can also set slave addresses and perform DP-V1 acyclic access.
- **DP slave:** a passive device such as remote I/O, a drive, or a field instrument. It responds only when addressed.

**Addressing**

| Address | Meaning |
| --- | --- |
| 0 to 125 | Valid station addresses |
| 126 | Default address for devices not yet addressed. A DPM2 can assign a new address using `Set_Slave_Add` if the slave supports it |
| 127 | Broadcast, used for example by `Global_Control` |

The maximum is 126 stations per network. A segment holds at most 32 stations, and each repeater counts as one station on each of the segments it joins. A single-master system is the common case. In a multi-master system the masters form a logical token ring, and each slave is still owned by one DPM1.

### Physical Layer: RS-485 (DP)

**Transmission characteristics**

- Differential, half-duplex, shielded twisted pair, NRZ coding.
- Baud rates: 9.6, 19.2, 45.45, 93.75, 187.5, 500 kbit/s, 1.5, 3, 6 and 12 Mbit/s. A segment runs at one baud rate for all stations.
- Each byte is sent as an 11-bit UART character: 1 start bit, 8 data bits (LSB first), 1 even parity bit, 1 stop bit.
- Many slaves detect the baud rate automatically. Masters and engineering tools set it explicitly.

**Maximum segment length for cable type A**

| Baud rate | 9.6 to 93.75 kbit/s | 187.5 kbit/s | 500 kbit/s | 1.5 Mbit/s | 3 to 12 Mbit/s |
| --- | --- | --- | --- | --- | --- |
| Segment length | 1200 m | 1000 m | 400 m | 200 m | 100 m |

**Cable type A (the standard cable)**

- Shielded twisted pair, characteristic impedance about 135 to 165 Ω, capacitance below 30 pF/m, loop resistance up to about 110 Ω/km, conductor cross-section of at least 0.34 mm².
- Wire colors: green for the A line and red for the B line. RS-485 PROFIBUS cable usually has a violet jacket (a widely followed convention).
- Older cable type B is obsolete. Do not use it for new installations.

**Connector (9-pin D-sub) pin use**

| Pin | Signal | Use |
| --- | --- | --- |
| 1 | Shield / PE | Shield connection |
| 3 | RxD/TxD-P (B line) | Data, red |
| 4 | RTS (CNTR-P) | Direction control, optional |
| 5 | DGND | Data ground, for termination |
| 6 | VP (+5 V) | Termination supply |
| 8 | RxD/TxD-N (A line) | Data, green |

IP67 installations commonly use M12 B-coded connectors.

**Termination.** Each segment end needs an **active termination** network that is powered from the device (DGND and VP):

- 390 Ω from VP to the B line.
- 220 Ω between the A and B lines.
- 390 Ω from the A line to DGND.

The powered device at that end must remain energized. If it is switched off, the bias on the bus is lost and communication can fail. Only the two ends of a segment carry termination, and no other stations do.

**Topology rules**

- Wire as a continuous line (daisy chain). Stubs (drop lines) are limited to very short lengths at 1.5 Mbit/s and are not permitted above that rate. Use connectors or devices with two cable entries instead of T-branches.
- Repeaters regenerate signals, join segments, and allow more than 32 stations or longer distances. The number of repeaters in series is limited (commonly cited as up to 9, with stricter limits at high baud rates) [Unverified]. Verify against the repeater manufacturer's rules.
- Fiber optic links (using optical link modules, in line, star or ring topologies) provide galvanic isolation, EMC immunity and long distances. Achievable distance ranges from short runs for plastic fiber to many kilometers for single-mode glass fiber, depending on the module.
- RS-485-IS is an intrinsically safe variant for DP in hazardous areas, with restrictions on baud rate and node count defined by PI guidelines.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 300" width="100%" role="img" aria-label="PROFIBUS DP and PA network topology (svg_diagram)">
<title>PROFIBUS DP and PA Network Topology (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">PROFIBUS DP and PA Network Topology (svg_diagram)</text>
<rect x="20" y="70" width="130" height="60" fill="#1565c0" stroke="#0d47a1" />
<text x="85" y="97" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#ffffff">DP Master</text>
<text x="85" y="115" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">(PLC, class 1)</text>
<line x1="150" y1="100" x2="520" y2="100" stroke="currentColor" stroke-width="3" />
<text x="335" y="84" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">RS-485 DP bus (up to 12 Mbit/s)</text>
<rect x="158" y="112" width="22" height="22" fill="#c62828" />
<text x="169" y="128" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">T</text>
<rect x="488" y="112" width="22" height="22" fill="#c62828" />
<text x="499" y="128" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">T</text>
<line x1="255" y1="100" x2="255" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="200" y="150" width="110" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="255" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Drive (slave)</text>
<line x1="415" y1="100" x2="415" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="360" y="150" width="110" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="415" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Remote I/O</text>
<rect x="520" y="70" width="130" height="60" fill="#6a1b9a" stroke="#4a148c" />
<text x="585" y="97" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#ffffff">DP/PA Link</text>
<text x="585" y="115" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">or coupler</text>
<line x1="650" y1="100" x2="840" y2="100" stroke="#ef6c00" stroke-width="3" />
<text x="745" y="84" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">PA segment, MBP 31.25 kbit/s</text>
<line x1="705" y1="100" x2="705" y2="150" stroke="#ef6c00" stroke-width="2" />
<rect x="665" y="150" width="80" height="50" fill="#ef6c00" stroke="#e65100" />
<text x="705" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Transmitter</text>
<line x1="805" y1="100" x2="805" y2="150" stroke="#ef6c00" stroke-width="2" />
<rect x="765" y="150" width="80" height="50" fill="#ef6c00" stroke="#e65100" />
<text x="805" y="180" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">Positioner</text>
<rect x="828" y="112" width="22" height="22" fill="#c62828" />
<text x="839" y="128" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">T</text>
<text x="20" y="240" font-size="12" font-family="sans-serif" fill="currentColor">T = terminator. Each segment is terminated independently at both of its ends.</text>
<text x="20" y="262" font-size="12" font-family="sans-serif" fill="currentColor">The link is a DP slave towards the master and a PA master towards the field devices.</text>
<text x="20" y="284" font-size="12" font-family="sans-serif" fill="currentColor">A transparent coupler instead keeps the DP-side baud rate low and passes the telegrams through.</text>
</svg>

### Physical Layer: MBP (PA)

**MBP (Manchester Bus Powered)** is the IEC 61158-2 physical layer. It carries data and power on the same two wires.

| Property | Value |
| --- | --- |
| Baud rate | 31.25 kbit/s, fixed |
| Coding | Manchester II, synchronous, 8 bits per byte on the wire |
| Signal | About 0.75 to 1.0 V peak-to-peak on the bus (devices modulate roughly ±9 mA on their base current) |
| Power | Bus-powered devices. Non-intrinsically-safe supplies range from 9 to 32 V DC. |
| Quiescent device current | At least 10 mA per device (typically 10 to 20 mA) |
| Topology | Line, tree (trunk with spurs), star via junction boxes |
| Termination | RC network (typically 100 Ω in series with 1 µF) at each end of the trunk |
| Cable (type A) | Shielded twisted pair, about 100 Ω characteristic impedance at 31.25 kHz, loop resistance up to about 44 Ω/km |
| Maximum length (type A) | 1900 m total for non-intrinsically-safe segments, including spurs. Typically up to 1000 m in intrinsically safe segments. |
| Devices per segment | Up to 32 in non-Ex segments. In Ex segments the available supply current limits the count. |

A **fault disconnection electronics (FDE)** function in each device limits extra current drawn during a device fault, so one failed device does not take down the segment.

**Spur lengths (non-Ex guideline).** The permitted spur length shrinks as the number of spurs rises, from about 120 m for one device to roughly 1 m per device for a segment with 25 to 32 devices. Intrinsically safe segments typically limit spurs to 30 or 60 m. Confirm the values against the installation guideline in use.

**Intrinsic safety.** Process areas can contain explosive gas atmospheres, so PA segments often have to limit the energy available to sparks.

- The **FISCO** concept (Fieldbus Intrinsically Safe Concept, IEC 60079-27) defines permitted limits for the power supply, cable and devices. Any certified FISCO device can then be combined with any certified FISCO supply without calculating each device's capacitance and inductance.
- The **Entity** concept is the alternative, requiring a per-component calculation.
- The **High-Power Trunk** concept uses a protected trunk (increased safety) with field barriers that provide intrinsically safe spurs, supporting more devices per segment.
- Intrinsically safe supplies provide limited current, which usually limits the segment to a handful of devices [Inference: the exact count depends on supply and device currents].
- Shielding and grounding of PA cable differ in Ex areas (for example one-end grounding plus capacitive coupling at the other end). Follow the certified installation rules.

**Worked example: supply current and voltage drop**

Assume an intrinsically safe segment with a supply that delivers 13.5 V and 110 mA, devices drawing 12 mA each, and a 9 mA reserve for FDE:

$$N_{max} \le \frac{I_{supply} - I_{FDE}}{I_{device}} = \frac{110 - 9}{12} \approx 8$$

With 1000 m of type A cable (loop resistance $44\,\Omega$) carrying the full 100 mA:

$$V_{end} = V_{supply} - I \cdot R_{loop} = 13.5 - 0.100 \times 44 = 9.1\ \text{V}$$

A device typically needs at least 9 V, so this segment is at its limit. The figures are illustrative, and actual limits come from the supply, device and cable data sheets.

### Data Link Layer

#### Telegram Formats

| Format | Start delimiter | Use |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field (6 characters) |
| SD2 | `0x68` | Variable length, 0 to 244 bytes of user data |
| SD3 | `0xA2` | Fixed length, 8 data bytes |
| SD4 | `0xDC` | Token telegram (DA, SA only) |
| SC | `0xE5` | Single-character short acknowledgement |

**SD2 layout:** `SD2 | LE | LEr | SD2 | DA | SA | FC | [DSAP SSAP] | DU | FCS | ED(0x16)`.

- **LE / LEr:** length of the field from DA to the end of DU, sent twice for protection.
- **DA / SA:** destination and source addresses. A set extension bit flags a following DSAP/SSAP pair.
- **FC (Function Code):** request or response type, frame count bits for duplicate detection during retries, and priority.
- **DSAP / SSAP (Service Access Points):** select the service. Plain Data_Exchange uses the default SAP, so it carries no SAP bytes.
- **FCS:** frame check sequence, the arithmetic sum of DA, SA, FC and DU modulo 256. It is not a CRC.

The maximum telegram length is 255 bytes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 250" width="100%" role="img" aria-label="PROFIBUS SD2 telegram layout (svg_diagram)">
<title>PROFIBUS SD2 Telegram Layout (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">PROFIBUS SD2 Telegram Layout (svg_diagram)</text>
<rect x="20" y="50" width="60" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="50" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">SD2</text>
<text x="50" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">0x68</text>
<rect x="80" y="50" width="60" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="110" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">LE</text>
<rect x="140" y="50" width="60" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="170" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">LEr</text>
<rect x="200" y="50" width="60" height="50" fill="#1565c0" stroke="#0d47a1" />
<text x="230" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">SD2</text>
<text x="230" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">0x68</text>
<rect x="260" y="50" width="60" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="290" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">DA</text>
<rect x="320" y="50" width="60" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="350" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">SA</text>
<rect x="380" y="50" width="60" height="50" fill="#2e7d32" stroke="#1b5e20" />
<text x="410" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">FC</text>
<rect x="440" y="50" width="240" height="50" fill="#43a047" stroke="#1b5e20" />
<text x="560" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">DU: optional DSAP and SSAP</text>
<text x="560" y="88" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">plus data, up to 244 B</text>
<rect x="680" y="50" width="60" height="50" fill="#c62828" stroke="#8e0000" />
<text x="710" y="80" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">FCS</text>
<rect x="740" y="50" width="60" height="50" fill="#6a1b9a" stroke="#4a148c" />
<text x="770" y="72" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#ffffff">ED</text>
<text x="770" y="88" text-anchor="middle" font-size="11" font-family="sans-serif" fill="#ffffff">0x16</text>
<path d="M20 110 v6 H260 v-6" fill="none" stroke="currentColor" />
<text x="140" y="132" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Header: delimiters and repeated length</text>
<path d="M260 148 v6 H680 v-6" fill="none" stroke="currentColor" />
<text x="470" y="170" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">LE counts these bytes. FCS is their sum modulo 256.</text>
<text x="20" y="206" font-size="12" font-family="sans-serif" fill="currentColor">Maximum telegram length is 255 bytes. Each byte is an 11-bit UART character.</text>
<text x="20" y="228" font-size="12" font-family="sans-serif" fill="currentColor">SD1 (0x10), SD3 (0xA2), SD4 token (0xDC) and SC (0xE5) are the short formats.</text>
</svg>

#### Medium Access: Token Passing and Polling

- Masters form a **logical token ring** in ascending address order. The token passes from the highest address back to the lowest.
- A master holding the token may poll its slaves (master-slave). A slave answers only when addressed.
- The **target token rotation time ($T_{TR}$)** is the time budget for one token cycle. A master that has time left after cyclic traffic uses it for lower-priority tasks such as acyclic DP-V1 services and diagnostics.
- A master periodically checks addresses in its **GAP** (the range between its own address and the next master) to detect masters that join the ring. The **GAP update factor** sets how often.
- A response is expected within a **slot time ($T_{SL}$)**. If none arrives, the master repeats the request up to a **max retry limit** and then flags the slave as failed.

**Bus parameters** are bit-time values calculated by the engineering tool from baud rate, slave data and number of stations. They include slot time, minimum and maximum station delay of responder (min/max $T_{SDR}$), quiet time ($T_{QUI}$), set-up time ($T_{SET}$), $T_{TR}$, highest station address (HSA), GAP factor and retry limit. The tool normally calculates these automatically. They should be set identically in all masters on the same bus.

### DP-V0: Cyclic Communication

#### Start-up Sequence

A master brings each slave from power-up into data exchange through a fixed sequence. The service access points (SAPs) used are standard:

| Service | SAP | Purpose |
| --- | --- | --- |
| `Slave_Diag` | 60 | Read standard and extended diagnostics |
| `Set_Prm` | 61 | Send parameters (watchdog, ident number, user parameters) |
| `Chk_Cfg` | 62 | Send expected I/O configuration |
| `Get_Cfg` | 59 | Read the slave's actual configuration |
| `Global_Control` | 58 | Broadcast Sync, Freeze and clear commands |
| `RD_Inp` / `RD_Outp` | 56 / 57 | Read inputs or outputs (used by DPM2) |
| `Set_Slave_Add` | 55 | Assign a new station address |
| `Data_Exchange` | default | Cyclic output and input transfer |

```mermaid
sequenceDiagram
    participant M as DP Master (class 1)
    participant S as DP Slave
    M->>S: Slave_Diag request (SAP 60)
    S-->>M: Diagnostics (Prm_Req set, Station_Not_Ready)
    M->>S: Set_Prm (SAP 61)
    S-->>M: Short acknowledgement (0xE5)
    M->>S: Chk_Cfg (SAP 62)
    S-->>M: Short acknowledgement (0xE5)
    M->>S: Slave_Diag request (SAP 60)
    S-->>M: Diagnostics (no fault flags)
    loop every bus cycle
        M->>S: Data_Exchange request (outputs)
        S-->>M: Data_Exchange response (inputs)
    end
```

The slave internally steps through Power_On, Wait_Prm, Wait_Cfg and Data_Exchange. A rejected parameter or configuration telegram leaves it in the waiting state, and the diagnostic flags `Prm_Fault` or `Cfg_Fault` report why. When the watchdog expires or another master takes control, the slave drops back to Wait_Prm.

#### Parameter Telegram (`Set_Prm`)

The first seven bytes of the parameter data are defined by the standard:

| Byte | Content |
| --- | --- |
| 1 | Station status: Lock_Req, Unlock_Req, Sync_Req, Freeze_Req, WD_On |
| 2 | WD_Fact_1 (watchdog factor 1) |
| 3 | WD_Fact_2 (watchdog factor 2) |
| 4 | Min_TSDR (minimum station delay of responder) |
| 5 to 6 | Ident number |
| 7 | Group ident (assigns the slave to one of eight groups for Sync/Freeze) |
| 8 onward | DP-V1 status bytes where used, then device-specific user parameters from the GSD |

**Watchdog.** If the slave sees no master telegram for the watchdog time, it moves its outputs to a safe state.

$$T_{WD} = 10\ \text{ms} \times WD\_Fact\_1 \times WD\_Fact\_2$$

For example, factors 10 and 10 give 1000 ms. The watchdog must be longer than the worst-case bus cycle, with margin for retries. Engineering tools typically propose a value several times the cycle time [Inference].

#### Configuration Identifiers (`Chk_Cfg`)

A modular slave is a sequence of **modules** in **slots**. The master sends one configuration identifier per module, and the slave checks it against its actual layout. The general format of one identifier byte is:

| Bits | Meaning |
| --- | --- |
| 0 to 3 | Length of the data minus 1 (so 1 to 16 units) |
| 4 to 5 | Direction: `00` special format, `01` input, `10` output, `11` input and output |
| 6 | Unit: `0` bytes, `1` words |
| 7 | Consistency: `0` over byte or word, `1` over the whole length |

**Example**

| Identifier | Binary | Meaning |
| --- | --- | --- |
| `0x10` | 0001 0000 | 1 byte input |
| `0x53` | 0101 0011 | 4 words input |
| `0x61` | 0110 0001 | 2 words output |
| `0x94` | 1001 0100 | 5 bytes input, consistent over the whole length (the identifier a PA analog input module uses) |

**Output:** a slave configured with `0x10, 0x53, 0x61` provides 1 + 8 = 9 bytes of input data and 4 bytes of output data. Slots are concatenated in order into the slave's input and output areas.

Longer or vendor-specific modules use the **special identifier format** (direction bits `00`), which carries explicit length fields.

**Example: configuration decoder (Python)**

```python
def decode_cfg_byte(b: int) -> dict:
    direction = {0b00: "special format", 0b01: "input",
                 0b10: "output", 0b11: "input/output"}[(b >> 4) & 0b11]
    units = (b & 0x0F) + 1
    unit_name = "word" if b & 0x40 else "byte"
    consistency = "whole length" if b & 0x80 else "byte or word"
    return {"direction": direction, "count": units,
            "unit": unit_name, "consistency": consistency}

for cfg in (0x10, 0x53, 0x61, 0x94):
    print(hex(cfg), decode_cfg_byte(cfg))
```

#### GSD File

The GSD is a plain-text file whose keywords describe a device. The following is an **abbreviated, illustrative** excerpt. Keyword sets depend on the GSD revision, so check the PI GSD specification.

```text
#Profibus_DP
GSD_Revision        = 5
Vendor_Name         = "Example Automation"
Model_Name          = "EX-IO 16DI/16DO"
Ident_Number        = 0x1234
Protocol_Ident      = 0
Station_Type        = 0
9.6_supp            = 1
...
12M_supp            = 1
MaxTsdr_12M         = 100
Freeze_Mode_supp    = 1
Sync_Mode_supp      = 1
Auto_Baud_supp      = 1
Set_Slave_Add_supp  = 0
Min_Slave_Intervall = 6          ; in units of 100 us
Modular_Station     = 1
Max_Module          = 4
Max_Input_Len       = 32
Max_Output_Len      = 32
Module = "16 DI"  0x11
EndModule
Module = "16 DO"  0x21
EndModule
```

The GSD tells the engineering tool which baud rates, modules and parameters the device supports. Vendors normally supply GSD files with each device and update them with firmware revisions.

#### Data Exchange

In each cycle the master sends the output data in one request telegram. The slave answers with its input data in the response (a short acknowledgement or fixed-length frame is used when one direction has no data).

- Per slave, up to 244 bytes of input and 244 bytes of output are possible. Many devices support less, and implementations may also limit the combined size [Unverified: combined limit of 368 bytes is cited for some DP implementations].
- A slave's whole data block travels in one telegram, so it is delivered consistently to the master interface. Whether the PLC program reads it consistently depends on how the CPU copies it (see PLC Integration).
- The slave signals new diagnostic data through its response function code (a high-priority response), which prompts the master to fetch `Slave_Diag`.

#### Sync and Freeze

`Global_Control` is a broadcast (address 127) that targets groups of slaves.

- **Sync:** outputs of the selected group are held until the next Sync command, then applied together. This gives synchronous output update across slaves.
- **Freeze:** inputs of the selected group are latched at the Freeze command and held until the next one. This gives a synchronous snapshot of inputs.
- **Unsync / Unfreeze** return to normal cyclic behavior.

The slave must support these modes (`Sync_Mode_supp` and `Freeze_Mode_supp` in the GSD). They give approximate synchronization only. Strictly cycle-synchronous behavior needs DP-V2 isochronous mode.

#### Master Operating States and Fail-safe Behavior

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Stop: Master joins the bus
    Stop --> Clear: Start command
    Clear --> Operate: All slaves configured and healthy
    Operate --> Clear: Slave failure with Auto_Clear enabled
    Operate --> Stop: Stop command
    Clear --> Stop: Stop command
    Stop --> Offline: Master leaves the bus
```

- **Stop:** no data exchange with slaves.
- **Clear:** slaves are parameterized and configured, inputs are read, and outputs are sent as safe (zero or fail-safe) values.
- **Operate:** normal cyclic exchange with real output values.
- **Auto_Clear:** if enabled, the master leaves Operate for Clear when any slave fails. This sends all outputs to a safe state, which is safer for coupled processes but less tolerant of single-device loss. Without it, the master keeps operating the remaining slaves.

Slaves that support `Fail_Safe` in the GSD accept a zero-length output telegram in Clear state and apply their own configured safe response.

### Diagnostics

**Standard diagnostics** are 6 bytes, returned by `Slave_Diag`:

| Byte | Content |
| --- | --- |
| 1 (Stat_Diag_1) | Bit 0 Station_Non_Existent, 1 Station_Not_Ready, 2 Cfg_Fault, 3 Ext_Diag, 4 Not_Supported, 5 Invalid_Slave_Response, 6 Prm_Fault, 7 Master_Lock |
| 2 (Stat_Diag_2) | Bit 0 Prm_Req, 1 Stat_Diag, 2 always 1, 3 WD_On, 4 Freeze_Mode, 5 Sync_Mode, 6 reserved, 7 Deactivated |
| 3 (Stat_Diag_3) | Bit 7 Ext_Diag_Overflow |
| 4 | Master address (the owning master, 255 if none) |
| 5 to 6 | Ident number |

**Extended diagnostics** follow the standard 6 bytes when `Ext_Diag` is set, and come in three block types, identified by the top two bits of each block's header byte:

- **Device-related** (`00`): vendor-specific status of the whole device.
- **Identifier-related** (`01`): a bit per module showing which modules have diagnostic data.
- **Channel-related** (`10`): module number, channel number, direction, channel type and error type. The standard error types include 1 short circuit, 2 undervoltage, 3 overvoltage, 4 overload, 5 overtemperature, 6 wire break, 7 upper limit exceeded, 8 lower limit exceeded, 9 error.

**Example: channel-related diagnostic block**

```text
83 02 40 A6
|  |  |  |
|  |  |  +-- error type 6 (wire break), channel type 5 (word)
|  |  +----- channel 0, direction input
|  +-------- module (identifier) 2
+----------- header: channel-related block, 3 bytes follow
```

**Example: standard diagnostic decoder (Python)**

```python
STAT1 = ["Station_Non_Existent", "Station_Not_Ready", "Cfg_Fault", "Ext_Diag",
         "Not_Supported", "Invalid_Slave_Response", "Prm_Fault", "Master_Lock"]
STAT2 = ["Prm_Req", "Stat_Diag", None, "WD_On",
         "Freeze_Mode", "Sync_Mode", None, "Deactivated"]

def decode_slave_diag(d: bytes) -> dict:
    flags = [n for i, n in enumerate(STAT1) if d[0] & (1 << i)]
    flags += [n for i, n in enumerate(STAT2) if n and d[1] & (1 << i)]
    return {"flags": flags,
            "ext_diag_overflow": bool(d[2] & 0x80),
            "master_address": d[3],
            "ident_number": hex((d[4] << 8) | d[5])}

print(decode_slave_diag(bytes([0x00, 0x0C, 0x00, 0x02, 0x12, 0x34])))
# {'flags': ['WD_On'], 'ext_diag_overflow': False, 'master_address': 2, 'ident_number': '0x1234'}
```

### DP-V1: Acyclic Services and Alarms

DP-V1 adds services that run alongside cyclic data exchange, using low-priority bandwidth left after the cyclic part.

**Acyclic connections**

- **MSAC_C1:** acyclic channel between a class 1 master and a slave, used for reading or writing parameters from the PLC program.
- **MSAC_C2:** acyclic channel between a class 2 master and a slave, used by engineering and asset-management tools. A slave supports a limited number of simultaneous C2 connections.

**Services**

| Function code | Service |
| --- | --- |
| `0x5E` | Read |
| `0x5F` | Write |
| `0x5C` / `0x5D` | Alarm / Alarm_Ack |
| `0x57` / `0x58` | Initiate / Abort (open and close a C2 connection) |
| `0x51` | Data_Transport |

**Addressing of record data:** a **slot number** (module, 0 to 254) and an **index** (0 to 255), with up to about 240 bytes per access (slave-dependent). Data is read or written by index. This is used for device parameters, calibration data, and Identification & Maintenance (I&M) records (device name, serial number, location, installation date).

**Alarms** deliver events from slave to master immediately, rather than waiting for the master to poll diagnostics. Alarm types include diagnostic, process, pull (module removed), plug (module inserted), status and update alarms. The master must acknowledge each alarm with `Alarm_Ack`.

**Example: acyclic read in a PLC program (generic structured text; function block names vary by vendor)**

```iecst
(* Pseudocode: block names and parameters are vendor specific *)
readRec(REQ    := trigger,
        ID     := hwId,       (* identifies the slave and slot *)
        INDEX  := 16#0010,    (* record index defined by the device *)
        MLEN   := 8);         (* maximum bytes to read *)

IF readRec.VALID THEN
    recordData := readRec.RECORD;
ELSIF readRec.ERROR THEN
    errorStatus := readRec.STATUS;   (* interpret per vendor documentation *)
END_IF;
```

### DP-V2: Advanced Functions

- **Isochronous mode (IsoM):** master and slaves synchronize their cycle to a clock signal sent by the master. Input sampling and output updates occur at fixed times in every bus cycle, with jitter reported as below 1 µs and minimum cycle times around 250 µs. It is used in motion control. [Inference: achievable values depend on hardware and configuration.]
- **Slave-to-slave communication (DXB, Data eXchange Broadcast):** a slave publishes its inputs and other slaves subscribe directly, without routing through the master. This shortens reaction times between devices, for example in drive coupling.
- **Up/download (HUB):** transfer of large data blocks (for example a program or parameter set) to a slave.
- **Time stamping and redundancy options:** time-stamped events and standardized redundant-slave behavior.

### Timing and Cycle-Time Estimation

At a given baud rate, one slave exchange consists of a request and a response, each of 9 overhead characters plus the user data, with idle and delay time between them. With 11 bits per character:

$$T_{ex} \approx \frac{11\,(n_{out} + n_{in} + 18) + t_{idle}}{B}$$

where $n_{out}$ and $n_{in}$ are the data bytes sent and received, 18 is the combined overhead of both frames, and $t_{idle}$ is the sum of idle, synchronization and station delay times in bit times (roughly 80 to 150 in practice) [Inference]. Frames without data use the 6-character SD1 format, so this slightly overestimates them.

The cycle for $N$ slaves is approximately:

$$T_{cyc} \approx \sum_{i=1}^{N} T_{ex,i} + T_{acyclic} + T_{token}$$

**Worked example (assuming $t_{idle} = 100$ bit times; 4 bytes in and 4 bytes out per slave)**

Bits per exchange: $11 \times (4+4+18) + 100 = 386$.

| Baud rate | Time per slave | 10 slaves | 32 slaves |
| --- | --- | --- | --- |
| 1.5 Mbit/s | 257 µs | 2.57 ms | 8.2 ms |
| 12 Mbit/s | 32 µs | 0.32 ms | 1.03 ms |

**Output:** at 12 Mbit/s, 32 compact slaves cycle in about 1 ms. Real cycle times are longer because of acyclic services, diagnostics, the token, each slave's minimum slave interval, and master-side processing. The master's engineering tool reports the calculated value.

**Example: cycle-time estimator (Python)**

```python
def dp_cycle_time(baud, slaves, idle_bits=100, overhead_chars=18):
    """slaves: iterable of (n_out_bytes, n_in_bytes). Returns seconds."""
    bits = sum(11 * (o + i + overhead_chars) + idle_bits for o, i in slaves)
    return bits / baud

print(dp_cycle_time(12_000_000, [(4, 4)] * 32))   # about 0.00103 s
print(dp_cycle_time(1_500_000,  [(4, 4)] * 10))   # about 0.00257 s
```

**Practical guidance:** a higher baud rate shortens the cycle almost proportionally for large data volumes, but the shorter segment lengths and installation demands at 6 and 12 Mbit/s often favor 1.5 Mbit/s or 3 Mbit/s unless the application requires the speed.

### PROFIBUS PA in Detail

#### Connecting PA to DP

A PA segment attaches to a DP network through one of two device types:

| Device | Behavior |
| --- | --- |
| **Segment coupler (DP/PA coupler)** | Physical-layer converter. It converts RS-485 to MBP, stripping start, stop and parity bits (11-bit characters become 8-bit on the PA side) and supplying bus power. It is transparent to the protocol, so PA devices appear directly on the DP bus. The DP side must run at a low baud rate that the coupler supports (commonly 45.45 kbit/s, and some types 93.75 kbit/s) [Unverified: device-specific]. |
| **DP/PA link** | Gateway with its own PA master. It is a DP slave upstream and a PA master downstream, so the DP side can run at high rates (up to 12 Mbit/s) while each PA segment runs at 31.25 kbit/s. PA devices appear as data in the link's I/O area. |

PA devices count against the 126-address limit of a transparent network. In a link topology each PA segment has its own address space.

**Timing.** One byte on MBP takes:

$$t_{byte} = \frac{8}{31250} = 256\ \mu s$$

A cyclic exchange with a single PA transmitter (a short request, a response carrying 5 bytes of data) therefore takes on the order of several milliseconds, and a segment with ten devices on the order of tens to roughly 100 ms [Inference: actual cycle times depend on devices and bus parameters]. PA suits measurement loops, not fast motion control.

#### PA Device Profile

The PA profile (the "PA Profile for Process Control Devices") defines a block model, so devices of the same class from different vendors behave alike.

| Block type | Role |
| --- | --- |
| **Physical Block (PB)** | Device-level data: identity, hardware and software revision, write protection, device status, diagnostics |
| **Transducer Block (TB)** | The measurement or actuation itself: sensor linearization, calibration, flow or level conversions |
| **Function Block (FB)** | Standardized signal processing: Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), Totalizer |

Each function block has a **mode** (for example automatic, manual, out of service), scaling parameters, limits and alarm thresholds. Block parameters are read and written acyclically with DP-V1 services using slot and index.

**Cyclic process value format.** Each measured or commanded value is 5 bytes:

- 4 bytes: IEEE 754 single-precision float, big-endian.
- 1 byte: **status**, which carries signal quality.

| Status bits | Meaning |
| --- | --- |
| 7 to 6 | Quality: `00` bad, `01` uncertain, `10` good (non-cascade), `11` good (cascade) |
| 5 to 2 | Sub-status (for bad: 0 non-specific, 1 configuration error, 2 not connected, 3 device failure, 4 sensor failure, 5 no communication with last usable value, 6 no communication without usable value, 7 out of service) |
| 1 to 0 | Limits: `00` OK, `01` low limited, `10` high limited, `11` constant |

For example, status `0x80` means good with no limit, `0x40` means uncertain, and `0x10` means bad with sensor failure. A PLC program must evaluate this status byte before trusting the value.

**Example: PA process value decoder (Python)**

```python
import struct

def decode_pa_value(b: bytes) -> dict:
    value = struct.unpack(">f", b[:4])[0]
    status = b[4]
    quality = ["bad", "uncertain", "good", "good (cascade)"][(status >> 6) & 3]
    return {"value": value, "quality": quality,
            "substatus": (status >> 2) & 0x0F, "limits": status & 0x03}

print(decode_pa_value(bytes([0x41, 0xC8, 0x00, 0x00, 0x80])))
# {'value': 25.0, 'quality': 'good', 'substatus': 0, 'limits': 0}
```

**Device replacement.** PA profile devices can be replaced by another vendor's device of the same profile class using a **profile-specific GSD** and a profile ident number (in the 0x97xx range), without re-engineering. Vendor-specific GSDs expose additional functions. Always check which GSD the configuration uses.

**HART and PA.** Existing HART instruments can be integrated through remote I/O or gateways with HART pass-through, using acyclic read and write for HART parameters. PA devices themselves use native DP-V1 for configuration.

### Application Profiles

- **PROFIdrive:** drive profile. Standard telegrams define fixed cyclic data layouts. For example, standard telegram 1 carries a control word and a speed setpoint in the output direction and a status word and an actual speed in the input direction. A parameter channel provides access to drive parameters, and DP-V2 isochronous mode supports coordinated multi-axis motion.
- **PROFIsafe:** safety layer over the "black channel" principle. The standard PROFIBUS channel is not trusted. Instead, each safety message carries a status/control byte, a consecutive number, a CRC and addressing data, and is monitored by a safety watchdog, so errors such as corruption, repetition, loss, delay and misrouting are detected at the safety endpoints. It supports applications up to SIL 3 (IEC 61508) and PL e (ISO 13849) [Unverified: the achieved level depends on the complete safety function and certification]. PROFIsafe is also used over PROFINET.
- **Other profiles:** encoders, ident systems (RFID and barcode), weighing and dosing, low-voltage switchgear, and PA devices.

### Engineering Workflow

1. **Collect GSD files** for all devices and import them into the engineering tool's hardware catalog.
2. **Assign station addresses** (hardware switches, DIP switches, or `Set_Slave_Add` from a class 2 master). Avoid the default 126 on operating devices, and keep addresses unique.
3. **Place the DP master** and configure the DP network: baud rate, profile (DP, user-defined, or standard) and bus parameters.
4. **Insert the slaves** and configure modules per slot (the order must match the physical device).
5. **Set parameters** per device: watchdog, diagnostic enables, channel types, substitute values and similar.
6. **Map I/O addresses** into the PLC process image, and decide which areas must be consistent.
7. **Download** to the controller and verify diagnostics.
8. **Use device-description technologies for run-time parameterization:** EDD (IEC 61804), FDT/DTM (IEC 62453) and FDI (IEC 62769) provide device-specific user interfaces over DP-V1 acyclic communication. Process-device management tools use these to configure PA instruments.

### PLC Integration

**Master connection:** a PLC acts as a class 1 master through an integrated DP port or a communication module. Many vendors also offer gateways (for example, PROFIBUS to Ethernet) and slave-interface modules that make a PLC appear as a DP slave to another master. Availability and names are vendor- and model-specific.

**Memory mapping**

- Slave input and output data are mapped into the controller's process image. The PLC program accesses them like local I/O.
- Cyclic exchange runs asynchronously to the program scan. Values can change between scans, so copy related values once per scan when they must be consistent.
- Data larger than the CPU's native consistent-access width (for example, 4 bytes on some CPU families) may need specific system functions or block-copy instructions to be read or written consistently (for example, Siemens SFC 14 and SFC 15 for classic S7 CPUs) [Version-dependent].

**Handling slave loss.** The controller should detect a failed slave through diagnostic organization blocks, interrupts or status bits, and the PLC program should use a defined response. Examples:

- Mark the data invalid and use substitute values.
- Stop the affected machine section in a controlled way.
- Raise an alarm, and log the diagnostic block's channel, error type and time.

**PA data in the PLC:** read the status byte of every PA value, scale per the function block settings, and treat "bad" and "uncertain" qualities as process-relevant events. In PID loops, use the quality to switch to manual control or a safe fallback.

### Installation and Commissioning

**Installation checklist**

1. Use type A cable of the correct jacket color for the area. Keep within segment length limits for the baud rate.
2. Route PROFIBUS cable away from power cables (cross at right angles where unavoidable) and from variable-frequency drive output cables.
3. Connect the shield 360° at each connector and housing, and use equipotential bonding in parallel with the cable run. For PA in Ex areas, follow the certified shield-grounding rules.
4. Terminate both ends of each RS-485 segment (and each PA trunk), and keep the terminated devices powered.
5. Avoid stubs at high baud rates, and check repeater and node counts.
6. Add surge protection at building entries and between areas where lightning exposure is a concern.

**Commissioning checklist**

1. Test cable continuity, shield continuity, short circuits and termination before connecting devices (with the correct meter and per the installation guideline).
2. Power the devices and verify unique station addresses with a bus scan or "live list".
3. Check signal quality with a bus tester or protocol analyzer (amplitude, reflections, noise, jitter) at the planned baud rate.
4. Download the configuration, confirm that all slaves reach Data_Exchange, and clear all diagnostic flags.
5. Verify watchdog, fail-safe and Auto_Clear behavior by pulling a connector, powering off a slave and stopping the master.
6. Record baseline values (cycle time, retries, diagnostics counters) for maintenance comparison.

### Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| No slave responds | Wrong baud rate, A/B swapped, missing termination or termination supply, broken cable | Cable continuity, A/B wiring, powered terminators, baud rate settings |
| Slave never reaches data exchange (flag `Prm_Fault`) | Parameter data rejected, or wrong ident number or GSD | GSD version, parameter bytes, ident number in configuration |
| Flag `Cfg_Fault` | Configured modules differ from the installed ones | Module order and type per slot, configuration identifiers |
| Intermittent dropouts | Noise, poor shield, loose connector, termination issue, too many stubs | Signal quality with analyzer, shield connection, retry counters |
| Several slaves fail at high baud rates | Segment too long, stubs, reflections, too many nodes | Length versus baud rate, repeaters, terminators |
| Slave goes safe state periodically | Watchdog too short for the actual cycle with retries | Watchdog factors against worst-case cycle time |
| Duplicate address behavior (erratic responses or collisions) | Two stations with the same address | Live list, address switches |
| `Master_Lock` flag | Slave owned by another master | Master assignment, ident of the owning master |
| PA values show bad or uncertain status | Sensor failure, configuration error, device out of service | PA status substatus, block mode, transducer block diagnostics |
| PA segment unstable | Voltage too low at far devices, wrong terminator, incorrect cable, spurs too long, wrong shield grounding | Voltage at each device, current budget, termination, spur lengths |
| Master stops or "clears" when one device fails | Auto_Clear enabled | Master parameter, intended behavior |

**Tools:** bus testers and handheld analyzers (signal quality and telegram capture), protocol analyzers (passive monitors), engineering-tool diagnostic views, oscilloscopes (RS-485 waveform), and multimeters for resistance and voltage (PA).

### Security Considerations

PROFIBUS has no authentication, authorization or encryption. Any station that can attach to the bus, or reach it through a gateway, can read data and, if it behaves as a master or class 2 master, write parameters and outputs.

- Treat physical access to cables, connectors and junction boxes as the primary security boundary. Use locked cabinets and tamper-aware routing.
- Secure the gateways and controllers that bridge the bus to Ethernet networks, because they expose the bus to IP-based attackers.
- Restrict engineering workstations (which can act as class 2 masters) with access control, and keep GSD, project and firmware files integrity-checked.
- Monitor for unexpected stations, address changes or abnormal retry rates with a passive analyzer.
- Apply IEC 62443 zone and conduit principles to segment the plant network.

### Migration and Coexistence

- **PROFIBUS to PROFINET:** PROFINET IO uses Ethernet and a similar device and engineering concept. Gateways and proxies ("IE/PB link" style devices) let a PROFINET controller access PROFIBUS slaves, so migration can proceed by plant section. New projects more often choose PROFINET [Inference].
- **PA replacement:** Ethernet-APL (Advanced Physical Layer) is the Ethernet-based successor concept for process instrumentation, offering two-wire, intrinsically safe, bus-powered Ethernet at 10 Mbit/s.
- **Lifecycle:** large installed bases mean PROFIBUS devices, spare parts and engineering skills remain relevant. Plan spares and documentation, since GSD files and tools are needed for any device replacement.

### Limitations and Design Trade-offs

- **Speed versus length:** high baud rates restrict segment length to 100 m, and repeaters add delay.
- **Not deterministic by design for all uses:** token passing and polling give predictable cycle times in single-master networks, but multi-master traffic, acyclic services and retries add variation. Hard-synchronous applications need DP-V2 isochronous mode.
- **Fixed cyclic data size:** configuration is static, and changing the I/O of a slave means reconfiguring and downloading.
- **PA bandwidth:** 31.25 kbit/s limits update rates and the number of devices per segment.
- **Installation sensitivity:** termination, shielding and grounding errors are the dominant sources of field faults.
- **No security features** (see the security section).
- **Interoperability:** differences in GSD interpretation, DP-V1 implementation, and device-specific parameter behavior can occur. Behavior varies by vendor and firmware, so test with the actual devices.
- **Figures** for cycle times, distances and device counts depend on hardware and configuration, and should be confirmed with calculations from the engineering tool and by measurement.

**Key Points**

- PROFIBUS DP is a cyclic master-slave fieldbus with token passing between masters. It runs on RS-485 at 9.6 kbit/s to 12 Mbit/s, and up to 126 addresses are available (32 stations per segment).
- PROFIBUS PA is DP on a bus-powered, intrinsically safe MBP layer at 31.25 kbit/s, attached through couplers or links and described by a standard device profile.
- Each slave goes through parameterization (`Set_Prm`) and configuration (`Chk_Cfg`) before cyclic `Data_Exchange`, and a watchdog drives outputs to a safe state if the master stops.
- GSD files, ident numbers and slot-ordered module configurations are central to engineering, and mismatches show up as `Prm_Fault` or `Cfg_Fault`.
- DP-V1 adds acyclic read/write and alarms, and DP-V2 adds isochronous mode and slave-to-slave communication.
- Segment length falls from 1200 m at 93.75 kbit/s or less to 100 m at 3 to 12 Mbit/s, and correct termination, shielding and grounding determine reliability.
- PA process values are 4-byte floats plus a status byte that the application must evaluate.
- PROFIBUS has no built-in security, so physical protection and network segmentation are required.

**Conclusion**

PROFIBUS DP and PA give PLC systems a mature, standardized way to connect remote I/O, drives and process instruments through one protocol family. DP covers fast discrete and drive communication, and PA extends the same model into hazardous process areas over a two-wire, intrinsically safe segment. Reliable systems depend on correct physical installation, accurate GSD-based configuration, sensible watchdog and fail-safe settings, and disciplined diagnostics. Where legacy installations remain, they can coexist with and migrate toward Ethernet-based technologies using gateways and proxies.

**Related Topics**

- PROFINET IO and migration from PROFIBUS
- Ethernet-APL and the future of process instrumentation networks
- FOUNDATION Fieldbus H1 and the IEC 61158-2 physical layer
- FISCO, Entity and High-Power Trunk concepts for intrinsically safe fieldbus
- PROFIsafe and functional safety communication
- PROFIdrive telegrams and motion-control profiles
- GSD, EDD, FDT/DTM and FDI device description technologies
- DP/PA couplers, links and segment protection
- PROFIBUS bus analyzers and signal-quality diagnostics
- RS-485 physical layer design: termination, biasing and grounding
- Redundant PROFIBUS architectures (master, line and media redundancy)
- HART integration and asset management for process instruments