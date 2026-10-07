## SAE J1939 for Heavy Machinery


### Overview

**SAE J1939** is a family of standards published by SAE International that defines a higher-layer protocol on top of CAN (ISO 11898) for heavy-duty vehicles and machinery: trucks, buses, agricultural tractors, construction equipment, mining machines, generator sets, marine engines, and stationary power units. It standardizes how electronic control units (ECUs) such as the engine, transmission, brakes, and instrument cluster exchange data, so that components from different vendors interoperate on one network.

J1939 is built on **classical CAN with 29-bit extended identifiers**, at **250 kbit/s** (J1939-11/-14 physical layers, original and most widespread) or **500 kbit/s** (J1939-14 and newer designs). Its principal features are:

- **Parameter Group Numbers (PGNs)** that identify message content, and **Suspect Parameter Numbers (SPNs)** that identify individual signals within a message.
- **Source address claiming**, allowing ECUs to dynamically negotiate a unique 8-bit address.
- A **transport protocol** to move messages larger than 8 bytes (up to 1785 bytes with TP, and up to about 112 MB with the Extended Transport Protocol).
- A standardized **diagnostic framework** (DM messages) built around DTCs composed of SPN, FMI, and occurrence count.

**Key Points**

- The 29-bit CAN identifier is decomposed into **Priority (3 bits), Reserved/Extended Data Page (2 bits), PDU Format (8 bits), PDU Specific (8 bits), and Source Address (8 bits)**.
- Two message formats exist: **PDU1** (destination-specific, PF < 240) and **PDU2** (broadcast, PF ≥ 240).
- Lower numeric priority wins arbitration; priority 0 is highest, 7 is lowest. Default priority is often 6 for control-plane traffic and 3 for high-rate control messages.
- Each ECU has a **NAME** (64 bits) and claims a **source address** (0 to 253; 254 = null address, 255 = global).
- Data is transmitted mostly in **little-endian** byte order with SPN-specific resolution and offset scaling.
- Machinery-focused extensions include **ISOBUS (ISO 11783)** for agriculture (derived from J1939) and **NMEA 2000** for marine.
- Specific values below reflect commonly published J1939 conventions; verify against the current SAE documents (J1939-21, J1939-71, J1939-73, J1939-81) and the SAE J1939 Digital Annex for authoritative PGN/SPN definitions.

---

### Refresher: CAN Concepts Used by J1939

- **Extended frame (29-bit identifier)**: the CAN extended format uses a base 11-bit identifier plus an 18-bit extension. J1939 treats the full 29 bits as a structured field.
- **Bitwise arbitration**: when several ECUs transmit simultaneously, the frame with the numerically lowest identifier wins without corruption. Because priority occupies the most significant identifier bits, priority controls arbitration first, followed by PGN, then source address.
- **Classical CAN payload**: at most 8 bytes per frame, so J1939 defines a transport protocol for longer messages.
- **Error confinement**: standard CAN error detection and TEC/REC fault confinement apply.

---

### Protocol Stack and Standards Family

| Standard | Content |
| --- | --- |
| J1939 | Top-level: serial control and communications heavy-duty vehicle network |
| J1939-11 | Physical layer, 250 kbit/s, twisted shielded pair |
| J1939-13 | Off-board diagnostic connector |
| J1939-14 | Physical layer, 500 kbit/s |
| J1939-15 | Reduced physical layer, 250 kbit/s, unshielded twisted pair |
| J1939-21 | Data link layer (frame format, PGNs, transport protocol) |
| J1939-22 | Data link layer for CAN FD (larger payloads, multi-PG frames) |
| J1939-31 | Network layer (bridges, routers, gateways) |
| J1939-71 | Vehicle application layer (SPN and PGN definitions) |
| J1939-73 | Diagnostics layer |
| J1939-74 | Configurable messaging |
| J1939-75 | Generator sets and industrial applications |
| J1939-81 | Network management (address claiming) |
| J1939-82 | Compliance testing |
| J1939 Digital Annex | Spreadsheet of PGNs, SPNs, and scaling definitions |

**J1939 layered model (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="monospace" font-size="12">
<title>SAE J1939 Layered Model (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold">SAE J1939 Layered Model (svg_diagram)</text>
<rect x="160" y="40" width="400" height="45" fill="#fdebd0" stroke="#b9770e" />
<text x="360" y="68" text-anchor="middle">Application: J1939-71 (SPNs), J1939-73 (DM)</text>
<rect x="160" y="85" width="400" height="45" fill="#d5f5e3" stroke="#1e8449" />
<text x="360" y="113" text-anchor="middle">Network Mgmt: J1939-81 (address claim)</text>
<rect x="160" y="130" width="400" height="45" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="360" y="158" text-anchor="middle">Network: J1939-31 (bridges, gateways)</text>
<rect x="160" y="175" width="400" height="45" fill="#e8daef" stroke="#6c3483" />
<text x="360" y="203" text-anchor="middle">Data Link: J1939-21 (PGN, TP, 29-bit ID)</text>
<rect x="160" y="220" width="400" height="45" fill="#fadbd8" stroke="#c0392b" />
<text x="360" y="248" text-anchor="middle">Physical: J1939-11 / -14 / -15 (CAN)</text>
<text x="360" y="295" text-anchor="middle">CAN 2.0B (ISO 11898) underlies the data link and physical layers</text>
</svg>

---

### The 29-Bit Identifier

The J1939 identifier layout is:

| Field | Bits | Width | Description |
| --- | --- | --- | --- |
| Priority (P) | 28 to 26 | 3 | 0 = highest, 7 = lowest |
| Reserved (R) / Extended Data Page (EDP) | 25 | 1 | Reserved, transmitted as 0 (EDP used by some extensions) |
| Data Page (DP) | 24 | 1 | Selects PGN page 0 or 1 |
| PDU Format (PF) | 23 to 16 | 8 | Determines message format and part of the PGN |
| PDU Specific (PS) | 15 to 8 | 8 | Destination address (PDU1) or Group Extension (PDU2) |
| Source Address (SA) | 7 to 0 | 8 | Address of the sending ECU |

#### PDU1 and PDU2 Formats

| Format | PF range | PS meaning | Use |
| --- | --- | --- | --- |
| **PDU1** | 0 to 239 (0x00 to 0xEF) | **Destination Address (DA)**; 255 (0xFF) = global | Peer-to-peer or targeted messages, requests, commands |
| **PDU2** | 240 to 255 (0xF0 to 0xFF) | **Group Extension (GE)**, part of the PGN | Broadcast messages (most periodic data) |

For PDU1, the PS byte is not part of the PGN (it is treated as 0 when computing the PGN). For PDU2, the PS byte forms the low byte of the PGN.

**PGN computation**

$$\text{PGN} = (\text{EDP} \ll 17) \,|\, (\text{DP} \ll 16) \,|\, (\text{PF} \ll 8) \,|\, \text{PS}'$$

where $\text{PS}' = \text{PS}$ for PDU2 (PF ≥ 240) and $\text{PS}' = 0$ for PDU1 (PF < 240).

**Example: Electronic Engine Controller 1 (EEC1)**

EEC1 is PGN 61444 (0xF004). Sent by the engine at source address 0 with priority 3:

| Field | Value |
| --- | --- |
| Priority | 3 (0b011) |
| EDP / DP | 0 / 0 |
| PF | 0xF0 (240, PDU2) |
| PS (Group Extension) | 0x04 |
| SA | 0x00 |

The CAN identifier is built as:

$$\text{ID} = (3 \ll 26) \,|\, (0xF0 \ll 16) \,|\, (0x04 \ll 8) \,|\, 0x00 = \texttt{0x0CF00400}$$

**Example: Request PGN (PGN 59904, 0xEA00) to the engine**

Request PGN is PDU1 with PF = 0xEA. A controller at SA 0x80 asks the engine (DA 0x00), priority 6:

$$\text{ID} = (6 \ll 26) \,|\, (0xEA \ll 16) \,|\, (0x00 \ll 8) \,|\, 0x80 = \texttt{0x18EA0080}$$

The 3-byte payload contains the requested PGN, little-endian (for example `04 F0 00` for EEC1).

**Identifier field layout (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 200" width="800" height="200" font-family="monospace" font-size="12">
<title>J1939 29-Bit Identifier Layout (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-weight="bold">J1939 29-Bit Identifier Layout (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" fill="#fadbd8" stroke="#c0392b" />
<text x="80" y="76" text-anchor="middle">Priority</text>
<text x="80" y="96" text-anchor="middle">3 bits</text>
<rect x="140" y="50" width="60" height="60" fill="#fef9e7" stroke="#b7950b" />
<text x="170" y="76" text-anchor="middle">R/EDP</text>
<text x="170" y="96" text-anchor="middle">1</text>
<rect x="200" y="50" width="60" height="60" fill="#fef9e7" stroke="#b7950b" />
<text x="230" y="76" text-anchor="middle">DP</text>
<text x="230" y="96" text-anchor="middle">1</text>
<rect x="260" y="50" width="220" height="60" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="370" y="76" text-anchor="middle">PDU Format (PF)</text>
<text x="370" y="96" text-anchor="middle">8 bits</text>
<rect x="480" y="50" width="160" height="60" fill="#d5f5e3" stroke="#1e8449" />
<text x="560" y="76" text-anchor="middle">PDU Specific (PS)</text>
<text x="560" y="96" text-anchor="middle">DA or GE, 8 bits</text>
<rect x="640" y="50" width="140" height="60" fill="#e8daef" stroke="#6c3483" />
<text x="710" y="76" text-anchor="middle">Source Addr</text>
<text x="710" y="96" text-anchor="middle">8 bits</text>
<text x="400" y="150" text-anchor="middle">|--------------- PGN (18 bits: EDP, DP, PF, PS) ---------------|</text>
<text x="400" y="175" text-anchor="middle">MSB (bit 28) on the left, LSB (bit 0) on the right</text>
</svg>

---

### Parameter Groups and Signals

A **Parameter Group (PG)** is a set of related signals packed into one message, identified by its PGN. Each signal is an **SPN**, defined by its bit position, length, resolution, offset, range, and unit.

**Physical value**

$$\text{Value} = \text{Raw} \times \text{Resolution} + \text{Offset}$$

**Special raw values** (for 8-bit signals; scaled analogously for wider fields):

| Raw value | Meaning |
| --- | --- |
| 0x00 to 0xFA | Valid data |
| 0xFB to 0xFC | Reserved |
| 0xFE | Error indicator |
| 0xFF | Not available or not requested |

Wider fields use analogous top-of-range codes (for example 0xFF00 to 0xFFFF for 16-bit signals, and 0xFB00 to 0xFBFF as reserved). Applications must check these codes before using a value. A "not available" reading is a valid, expected state (for example, a sensor the machine does not have), not a fault.

#### Commonly Used PGNs and SPNs

| PGN | Acronym | Name | Typical rate | Example SPNs |
| --- | --- | --- | --- | --- |
| 61444 (0xF004) | EEC1 | Electronic Engine Controller 1 | 10 to 20 ms | SPN 190 Engine speed, SPN 513 Actual torque, SPN 899 Engine torque mode |
| 65262 (0xFEEE) | ET1 | Engine Temperature 1 | 1 s | SPN 110 Engine coolant temperature, SPN 174 Fuel temperature |
| 65263 (0xFEEF) | EFL/P1 | Engine Fluid Level/Pressure 1 | 500 ms | SPN 100 Engine oil pressure |
| 65265 (0xFEF1) | CCVS1 | Cruise Control/Vehicle Speed | 100 ms | SPN 84 Wheel-based vehicle speed |
| 65266 (0xFEF2) | LFE | Fuel Economy (Liquid) | 100 ms | SPN 183 Fuel rate |
| 65270 (0xFEF6) | IC1 | Intake/Exhaust Conditions 1 | 500 ms | SPN 102 Boost pressure |
| 65271 (0xFEF7) | VEP1 | Vehicle Electrical Power 1 | 1 s | SPN 168 Battery potential |
| 65253 (0xFEE5) | HOURS | Engine Hours, Revolutions | On request | SPN 247 Total engine hours |
| 65226 (0xFECA) | DM1 | Active Diagnostic Trouble Codes | 1 s while active | Lamp status, DTC list |
| 65227 (0xFECB) | DM2 | Previously Active DTCs | On request | DTC list |
| 60928 (0xEE00) | AC | Address Claimed | On claim or request | NAME |
| 59904 (0xEA00) | RQST | Request | On demand | Requested PGN |
| 65259 (0xFEEB) | CI | Component Identification | On request | Make, model, serial |
| 65242 (0xFEDA) | SOFT | Software Identification | On request | Version strings |
| 60416 (0xEC00) | TP.CM | Transport Protocol Connection Management | Session | Control bytes |
| 60160 (0xEB00) | TP.DT | Transport Protocol Data Transfer | Session | Data packets |

Rates and SPN assignments are typical values and can differ by manufacturer, so confirm against the Digital Annex.

**Example: Decode EEC1 engine speed**

EEC1 payload (8 bytes): `F0 7D 82 A0 0F 00 F0 FF` (hypothetical capture).

Engine speed (SPN 190) occupies bytes 4 and 5 (little-endian, 16 bits), resolution 0.125 rpm/bit, offset 0:

- Bytes 4 to 5: `A0 0F` gives raw = 0x0FA0 = 4000.

$$\text{Speed} = 4000 \times 0.125 = 500\ \text{rpm}$$

Byte numbering follows J1939 convention starting at byte 1, and the signal positions used here follow the typical EEC1 layout (SPN 899 in byte 1, SPN 512 in byte 2, SPN 513 in byte 3, SPN 190 in bytes 4 and 5).

---

### Message Types and Communication Patterns

| Pattern | Mechanism | Example |
| --- | --- | --- |
| **Broadcast (periodic)** | PDU2 or PDU1 to global address, sent cyclically | EEC1, ET1, CCVS1 |
| **Destination-specific command** | PDU1 message to a specific SA | TSC1 (Torque/Speed Control 1, PGN 0) |
| **Request/response** | Request PGN (59904) followed by the requested PG | Requesting HOURS, DM2, component ID |
| **Acknowledgment** | PGN 59392 (ACK/NACK) | Response to commands that cannot be executed |
| **Transport (multi-packet)** | TP.CM/TP.DT (BAM or RTS/CTS) | DM1 with several DTCs, software ID |
| **Proprietary A / B** | PGN 61184 (Proprietary A, PDU1), PGN 65280 to 65535 (Proprietary B, PDU2) | Manufacturer-specific traffic |

**TSC1 (Torque/Speed Control 1)** is a typical control message: PGN 0 (0x0000), priority 3, sent by a transmission, brake controller, or machine controller to the engine to request torque or speed limits. It is destination-specific (PDU1) and has the highest-priority PGN numbering, so it wins arbitration over most other traffic with the same priority value.

**ACK and NACK**

PGN 59392 with the control byte (0 = positive, 1 = negative, 2 = access denied, 3 = cannot respond) is used to answer a request that cannot be fulfilled, so a requester does not wait indefinitely.

---

### Address Claiming (J1939-81)

Every ECU has a **source address (SA)** from 0 to 253. Some addresses are preassigned to functions (see below), while others are for self-configurable ECUs. Address 254 is the **null address** (used by an ECU that has not claimed an address or failed to), and 255 is the **global address** (broadcast destination).

**The NAME field (64 bits)** identifies the ECU uniquely and determines arbitration priority when two ECUs want the same address:

| Field | Bits | Description |
| --- | --- | --- |
| Arbitrary Address Capable | 1 | 1 = ECU can change address if it loses a claim |
| Industry Group | 3 | 0 = global, 1 = on-highway, 2 = agricultural and forestry, 3 = construction, 4 = marine, 5 = industrial and process control |
| Vehicle System Instance | 4 | Distinguishes multiple identical vehicle systems on one network |
| Vehicle System | 7 | Vehicle system (for example, tractor, trailer) |
| Reserved | 1 | 0 |
| Function | 8 | Function (for example, engine 0, transmission 3) |
| Function Instance | 5 | Distinguishes multiple identical functions |
| ECU Instance | 3 | Distinguishes multiple identical ECUs |
| Manufacturer Code | 11 | Assigned by SAE |
| Identity Number | 21 | Unique serial number assigned by the manufacturer |

**Claim procedure**

1. On power-up (or after a reset), the ECU sends **Address Claimed** (PGN 60928) with its preferred SA and its NAME. Some ECUs first send a **Request for Address Claimed** to see who is on the network.
2. If another ECU has already claimed that address, the ECU with the **numerically lower NAME** wins (lower NAME value = higher priority).
3. The loser must either choose another address (if arbitrary-address capable) or send **Cannot Claim Address** (PGN 60928 from SA 254) and stay silent.
4. After sending its claim, an ECU waits **250 ms** before sending other messages (unless it has a preconfigured address and is not required to wait, such as some engine ECUs in J1939 practice), to allow contention to resolve.

```mermaid
sequenceDiagram
    participant A as ECU A (NAME lower)
    participant B as ECU B (NAME higher)
    participant Bus
    A->>Bus: Address Claimed SA=0x80, NAME_A
    B->>Bus: Address Claimed SA=0x80, NAME_B
    Note over A,B: Both claim 0x80, compare NAMEs
    Note over B: NAME_B > NAME_A, B loses
    B->>Bus: Address Claimed SA=0x81 (if arbitrary-address capable)
    Note over A: A keeps 0x80
    Note over A,B: Wait 250 ms before normal traffic
```

**Typical preferred addresses** (industry convention, from J1939-81 / SAE tables):

| SA | Function |
| --- | --- |
| 0 | Engine #1 |
| 1 | Engine #2 |
| 3 | Transmission #1 |
| 11 | Brakes, system controller |
| 17 | Retarder, exhaust |
| 23 | Instrument cluster |
| 33 | Body controller |
| 37 | Auxiliary valve control, implement control (machinery) |
| 128 to 247 | Preferred range for self-configurable ECUs |
| 248 to 253 | Reserved for special purposes, off-board tools |
| 254 | Null address |
| 255 | Global address |

Confirm the address table in the current J1939-81 edition, since function assignments are refined between revisions.

---

### Transport Protocol (TP)

Messages longer than 8 bytes use one of two J1939-21 transport mechanisms:

| Mode | Destination | Size | Notes |
| --- | --- | --- | --- |
| **BAM** (Broadcast Announce Message) | Global (255) | 9 to 1785 bytes | No flow control; sender paces packets 50 to 200 ms apart |
| **CMDT / RTS-CTS** (Connection Mode Data Transfer) | Specific | 9 to 1785 bytes | Handshake with flow control and retransmission |

Extended Transport Protocol (ETP, PGN 199424 / 200192, `0x30C00` / `0x31000`) allows messages up to about 112 MB, used for large transfers such as software downloads.

**TP.CM control bytes (Connection Management, PGN 60416, 0xEC00)**

| Control byte | Meaning |
| --- | --- |
| 16 (0x10) | RTS (Request To Send) |
| 17 (0x11) | CTS (Clear To Send) |
| 19 (0x13) | End of Message Acknowledge |
| 32 (0x20) | BAM |
| 255 (0xFF) | Connection Abort |

**TP.DT (Data Transfer, PGN 60160, 0xEB00)**: byte 1 = sequence number (1 to 255), bytes 2 to 8 = 7 data bytes. Unused bytes in the last packet are filled with 0xFF.

**Example: BAM announcing a 20-byte message with PGN 65226 (DM1)**

TP.CM BAM frame (data field):

| Byte | Value | Meaning |
| --- | --- | --- |
| 1 | 0x20 | BAM control byte |
| 2 to 3 | 0x14 0x00 | Total message size = 20 bytes |
| 4 | 0x03 | Number of packets = ceil(20/7) = 3 |
| 5 | 0xFF | Reserved |
| 6 to 8 | 0xCA 0xFE 0x00 | PGN of the message, little-endian (65226 = 0x00FECA) |

Three TP.DT frames follow (sequence numbers 1, 2, 3), the last padded with 0xFF.

$$N_{packets} = \left\lceil \frac{\text{size}}{7} \right\rceil$$

**Timeouts** (J1939-21): typically 1250 ms for the receiver waiting for TP.DT, 750 ms for the sender waiting for CTS, and 1250 ms for the T-timers in RTS/CTS sessions. Exact values are defined in J1939-21 and must be checked in the current revision.

**BAM sequence**

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as All Receivers
    S->>R: TP.CM BAM (size 20, packets 3, PGN 0xFECA)
    Note over S,R: 50 to 200 ms gap
    S->>R: TP.DT seq 1 (7 bytes)
    S->>R: TP.DT seq 2 (7 bytes)
    S->>R: TP.DT seq 3 (6 bytes + 0xFF pad)
    Note over R: Reassemble and process PGN 0xFECA
```

---

### Diagnostics (J1939-73)

J1939 defines **Diagnostic Messages (DMs)** for fault reporting and service tooling.

| DM | PGN | Purpose |
| --- | --- | --- |
| DM1 | 65226 | Active DTCs, broadcast every 1 s while faults are active (and on state changes) |
| DM2 | 65227 | Previously active DTCs, on request |
| DM3 | 65228 | Diagnostic Data Clear/Reset of previously active DTCs |
| DM11 | 65235 | Diagnostic Data Clear/Reset for active DTCs |
| DM4 | 65229 | Freeze frame parameters |
| DM5 | 65230 | Diagnostic readiness 1 |
| DM13 | 57088 | Stop/start broadcast (suspend periodic broadcasts during service) |
| DM14 to DM18 | 55552 to ... | Memory access (read/write) and data security for programming |

#### DTC Structure

Each DTC is 4 bytes:

| Bits | Field | Description |
| --- | --- | --- |
| 19 | SPN (bits 0 to 18) | Suspect Parameter Number (19 bits) |
| 5 | FMI | Failure Mode Identifier (0 to 31) |
| 1 | CM | SPN Conversion Method |
| 7 | OC | Occurrence Count (0 to 126, 127 = not available) |

**Common FMI values**

| FMI | Meaning |
| --- | --- |
| 0 | Data valid but above normal operating range (most severe) |
| 1 | Data valid but below normal operating range (most severe) |
| 2 | Data erratic, intermittent, or incorrect |
| 3 | Voltage above normal, or shorted to high source |
| 4 | Voltage below normal, or shorted to low source |
| 5 | Current below normal or open circuit |
| 6 | Current above normal or grounded circuit |
| 7 | Mechanical system not responding or out of adjustment |
| 9 | Abnormal update rate |
| 12 | Bad intelligent device or component |
| 13 | Out of calibration |
| 14 | Special instructions |
| 15 | Data valid but above normal operating range (least severe) |
| 16 | Data valid but above normal operating range (moderate severity) |
| 17 | Data valid but below normal operating range (least severe) |
| 18 | Data valid but below normal operating range (moderate severity) |
| 31 | Condition exists |

#### DM1 Message Layout

| Byte | Content |
| --- | --- |
| 1 | Lamp status: Malfunction Indicator Lamp (MIL), Red Stop Lamp, Amber Warning Lamp, Protect Lamp (2 bits each) |
| 2 | Lamp flash status |
| 3 to 6 | First DTC (SPN, FMI, CM, OC) |
| 7 to 8 onward | Further DTCs (multi-packet through TP if more than one DTC) |

If no faults are active, DM1 contains lamp bytes set to "off" and a DTC field of SPN 0, FMI 0, OC 0 (with 0xFF in unused bytes as defined by the standard).

**Example: Decode a DTC**

Bytes: `6E 00 03 01` (hypothetical). Bytes 1 to 2 are the low 16 bits of SPN, byte 3 holds the top 3 SPN bits in its upper bits and the FMI in its lower 5 bits.

- SPN low 16 bits = 0x006E = 110
- Byte 3 = 0x03: FMI = 0x03 & 0x1F = 3; SPN high bits = 0x03 >> 5 = 0
- Byte 4 = 0x01: CM = bit 7 = 0, OC = 0x01 = 1

Result: **SPN 110 (engine coolant temperature), FMI 3 (voltage above normal or shorted to high source), occurrence count 1**.

In wire order, DTC bytes are: SPN bits 7:0, SPN bits 15:8, then bits [7:5] = SPN bits 18:16 and bits [4:0] = FMI, then bit 7 = CM and bits [6:0] = OC.

---

### Physical Layer and Wiring for Heavy Machinery

| Parameter | J1939-11 (250 kbit/s) | J1939-14 (500 kbit/s) | J1939-15 (250 kbit/s reduced) |
| --- | --- | --- | --- |
| Cable | Shielded twisted pair | Shielded twisted pair | Unshielded twisted pair |
| Nominal impedance | 120 Ω | 120 Ω | 120 Ω |
| Termination | 120 Ω at both ends of the backbone | Same | Same |
| Max backbone length | About 40 m | About 40 m (lower at times) | About 40 m |
| Max stub length | About 1 m | About 1 m | About 3 m (in reduced topology) |
| Max nodes | 30 (J1939-11) | 30 | 30 |
| Connector (off-board diagnostic) | Deutsch 9-pin (J1939-13) | Same | Same |

Values are typical design targets; the standards define exact limits for cable, capacitance, and stub length.

**Heavy-machinery considerations**

- **Vibration and environment**: sealed connectors (Deutsch DT/DTM, AMP Superseal) and cable with abrasion-resistant jackets.
- **Electrical noise**: alternators, solenoids, inverters, and welding equipment create transients, so shield termination and routing away from power cables matter.
- **Power supply**: 12 V or 24 V systems; ECUs must tolerate load dump, reverse polarity, and cranking dips.
- **Long machines**: articulated equipment and trailers use additional bus segments with bridges or gateways (J1939-31), so each segment respects its length and stub limits.
- **Diagnostic connector (J1939-13)**: 9-pin Deutsch connector, pin A = ground, B = battery, C = CAN_H, D = CAN_L, E = CAN shield.

---

### J1939 in Agricultural and Construction Machinery: ISOBUS and Related

| Standard | Domain | Relation to J1939 |
| --- | --- | --- |
| **ISO 11783 (ISOBUS)** | Tractors and implements | Derived from J1939 with a virtual terminal, task controller, and implement messages |
| **NMEA 2000** | Marine | J1939-derived data link with different application PGNs |
| **J1939-75** | Generator sets and industrial power | Application layer additions |
| **CANopen / CiA 447 and others** | Special-purpose vehicles | Alternative, not J1939-compatible |

ISOBUS uses the same 29-bit identifier scheme, address claiming, and transport protocol concepts, with its own PGN allocations and additional services (for example, the **Virtual Terminal** for a common operator display and the **Task Controller** for precision farming).

---

### CAN FD and J1939-22

J1939-22 defines J1939 over **CAN FD**:

- Payloads up to **64 bytes** in one frame.
- A **multi-PG** frame format that can carry several parameter groups in one CAN FD frame.
- Bit-rate switching for higher throughput in the data phase, with the nominal (arbitration) rate typically kept at 500 kbit/s.
- A modified transport protocol (**FD TP**) for larger messages.
- Compatibility rules for coexistence with classical J1939-21 nodes are limited, because classical CAN nodes cannot receive CAN FD frames without protocol exception support. Mixed networks usually require gateways.

[Unverified] Adoption timelines and exact parameter values for J1939-22 depend on the specific SAE revision and the OEM, so check the current standard.

---

### Implementation Examples

#### Linux SocketCAN Setup and Monitoring

```bash
sudo ip link set can0 type can bitrate 250000
sudo ip link set can0 up

# Show all traffic
candump can0

# Filter for EEC1 (PGN 0xF004): match on PF/PS bytes, ignore priority and SA
candump can0,00F00400:00FFFF00
```

**Output** (example):



```
  can0  0CF00400   [8]  F0 7D 82 A0 0F 00 F0 FF
  can0  18FEEE00   [8]  5A FF FF FF FF FF FF FF
```

The first frame is EEC1 from SA 0 at priority 3; the second is ET1 (PGN 0xFEEE) at priority 6.

The Linux kernel (5.4 and later) also has a native `CAN_J1939` protocol family with address claiming and transport protocol support. Availability depends on the kernel configuration.

```bash
# Kernel J1939 stack (requires can-j1939 kernel module and can-utils j1939 tools)
sudo modprobe can-j1939
sudo ip link set can0 type can bitrate 250000
sudo ip link set can0 up

# Claim address 0x80 with a given NAME and listen
j1939acd -r 128-247 -c /tmp/j1939.cache 0x1122334455667788 can0 &
testj1939 -r can0:0x80 -P
```

Tool names and options vary with the can-utils version.

#### C: Building and Parsing a J1939 Identifier

```c
#include <stdint.h>
#include <stdio.h>

typedef struct {
    uint8_t  priority;   /* 0..7 */
    uint32_t pgn;        /* 18 bits */
    uint8_t  dest;       /* PDU1 only */
    uint8_t  sa;
} j1939_id_t;

uint32_t j1939_build_id(uint8_t prio, uint32_t pgn, uint8_t dest, uint8_t sa)
{
    uint8_t pf = (pgn >> 8) & 0xFF;
    uint32_t id = ((uint32_t)(prio & 0x7) \<\< 26)
| ((pgn & 0x3FFFFu) << 8)
| sa;
    if (pf < 240) {                    /* PDU1: PS carries destination */
        id = (id & ~0xFFu << 8) | ((uint32_t)dest << 8);
    }
    return id & 0x1FFFFFFFu;
}

j1939_id_t j1939_parse_id(uint32_t id)
{
    j1939_id_t r;
    uint8_t pf = (id \>\> 16) & 0xFF;
    uint8_t ps = (id >> 8)  & 0xFF;
    uint8_t dp = (id >> 24) & 0x01;
    uint8_t edp= (id >> 25) & 0x01;
    r.priority = (id >> 26) & 0x07;
    r.sa       = id & 0xFF;
    if (pf < 240) { r.dest = ps; r.pgn = ((uint32_t)edp \<\< 17) | ((uint32_t)dp << 16) | ((uint32_t)pf << 8); }
    else          { r.dest = 0xFF; r.pgn = ((uint32_t)edp << 17) | ((uint32_t)dp << 16) | ((uint32_t)pf << 8) | ps; }
    return r;
}

int main(void)
{
    uint32_t id = j1939_build_id(3, 0xF004, 0xFF, 0x00);
    j1939_id_t p = j1939_parse_id(id);
    printf("ID=0x%08X prio=%u PGN=0x%05X SA=%u\n", id, p.priority, p.pgn, p.sa);
    return 0;
}
```

**Output**



```
ID=0x0CF00400 prio=3 PGN=0x0F004 SA=0
```

The build routine for PDU1 replaces the PS byte with the destination address. Production code must also validate the reserved and data-page bits and handle both extended-frame flag conventions of the CAN driver.

#### Python: Decoding EEC1 with python-can

```python
import can

def decode_eec1(data: bytes):
    speed_raw = data[3] | (data[4] << 8)       # SPN 190, bytes 4-5
    torque_raw = data[2]                       # SPN 513, byte 3
    return {
        "engine_speed_rpm": speed_raw * 0.125 if speed_raw < 0xFB00 else None,
        "actual_torque_pct": torque_raw - 125 if torque_raw < 0xFB else None,
    }

bus = can.Bus(interface="socketcan", channel="can0", bitrate=250000)
for msg in bus:
    if msg.is_extended_id:
        pf = (msg.arbitration_id \>\> 16) & 0xFF
        ps = (msg.arbitration_id >> 8) & 0xFF
        pgn = (pf << 8) | (ps if pf >= 240 else 0)
        if pgn == 0xF004:
            print(decode_eec1(msg.data))
```

**Output** (example):



```
{'engine_speed_rpm': 500.0, 'actual_torque_pct': 5}
```

Actual torque (SPN 513) has a resolution of 1 %/bit and an offset of −125 %, which the snippet applies. The `python-can` message iterator API varies with the library version.

---

### Bus Load and Timing Analysis

J1939 networks combine periodic broadcasts with event-driven messages, so load must be estimated with worst-case frame times.

A classical CAN extended-format frame with 8 data bytes has a worst-case length of

$$N_{bits} = 64 + 8 \cdot 8 + 13 + \left\lfloor \frac{54 + 8 \cdot 8 - 1}{4} \right\rfloor = 64 + 64 + 13 + 29 \cdot 0 + \dots$$

which is more usefully stated with the standard worst-case expression for extended frames, $g = 54$:

$$C = \left(g + 8s + 13 + \left\lfloor \frac{g + 8s - 1}{4} \right\rfloor\right)\tau_{bit} = \left(54 + 64 + 13 + 29\right)\tau_{bit} = 160\,\tau_{bit}$$

At 250 kbit/s ($\tau_{bit} = 4\ \mu s$) this is 640 µs per frame in the worst case.

**Example: 12 periodic messages**

| Message | Period | Count | Frame time (worst case) |
| --- | --- | --- | --- |
| EEC1 | 20 ms | 1 | 640 µs |
| TSC1 | 10 ms | 1 | 640 µs |
| CCVS1 | 100 ms | 1 | 640 µs |
| ET1, EFL/P1, IC1, VEP1, LFE, DM1 and others | 100 ms to 1 s | 9 | 640 µs each |

$$U = 640 \times \left(\frac{1}{20} + \frac{1}{10} + \frac{1}{100} + 9 \times \frac{1}{500}\right) \times 10^{-3} \approx 0.640 \times (0.05 + 0.10 + 0.01 + 0.018) \approx 11.4\%$$

(using an assumed 500 ms average period for the nine slower messages, with periods in ms and frame time in ms). This is a worst-case figure; real loads are lower because average stuffing is well below the worst case. Typical J1939 networks are designed to stay below roughly 30 to 50% load at 250 kbit/s to keep headroom for diagnostics, transport sessions, and error retransmission [Inference], and TP sessions or DM downloads can raise the load temporarily.

---

### Design Guidelines

1. **Assign priorities deliberately.** Use low values (for example 0 to 3) for control messages such as torque/speed commands, and higher values for status and diagnostics. Avoid using priority 0 unless required, and follow the priority defaults of each PGN definition.
2. **Use standard PGNs and SPNs whenever one exists.** This keeps devices interchangeable and allows generic tools to decode traffic. Use Proprietary A/B PGNs only for manufacturer-specific data.
3. **Implement address claiming correctly.** Provide a unique NAME, honor the 250 ms hold-off, and handle losing a claim (re-claim or go silent).
4. **Handle "not available" and "error" codes** in every consumer, and never treat 0xFF as a valid measurement.
5. **Set transmit rates per the PGN definition** and avoid uncontrolled event-driven bursts.
6. **Respect physical-layer rules**: two 120 Ω terminators at the backbone ends only, short stubs, and shield termination as specified.
7. **Support the diagnostics layer**: DM1 while faults are active, DM2 on request, DM3/DM11 for clearing, and correct SPN/FMI/OC coding.
8. **Guard critical commands** with timeouts: an ECU that stops receiving TSC1 or a similar command should revert to a defined safe behavior (for example, release the torque limit), as the standard message definitions recommend.
9. **Use gateways or bridges** (J1939-31) to isolate subnetworks on large machines and limit bus load per segment.
10. **Test against compliance requirements** (J1939-82) and validate under load, temperature, and EMC conditions specific to the machine.
11. **Treat J1939 as unsecured.** The protocol has no native authentication or encryption; safety-relevant functions and remote access paths need additional protection (for example, gateways with filtering, and application-level authentication such as those described in SAE J1939-91C, a security-related document [Unverified: check current status]).

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| No traffic from an ECU | ECU has not claimed an address, wrong bit rate, or wiring fault | Check for Address Claimed (PGN 0xEE00); verify 250 or 500 kbit/s; measure about 60 Ω between CAN_H and CAN_L |
| Address conflicts, ECU stays silent | Two ECUs with the same preferred address and non-arbitrary-address capability | Assign distinct addresses; verify NAME fields |
| Values shown as 0xFF or "N/A" | Sensor not fitted or PG not configured | Check the ECU configuration and whether the SPN applies to this machine |
| Intermittent data loss | Bus load or noise, weak connectors | Measure load; inspect shield, ground, and connector pins |
| DM1 shows persistent SPN/FMI | Real fault or faulty sensor wiring | Decode SPN/FMI, check the harness and the sensor, clear with DM11 after repair |
| TP session aborts | Timeouts or a sender/receiver mismatch | Check T1 to T4 timeouts, sequence numbers, and abort codes in TP.CM |
| Bus-off on an ECU | Physical fault or bit-rate mismatch | Check cabling, termination, and error counters |
| Wrong signal scaling | Resolution or offset misapplied | Verify against the Digital Annex definition for the SPN |
| Commands ignored | Wrong destination address, priority too low, or the ECU in a mode that rejects the command | Verify the PDU1 destination and check ACK/NACK responses (PGN 59392) |
| Cannot access a service tool | Diagnostic connector wiring or address | Verify the J1939-13 pinout, and confirm the tool's source address does not conflict |

**Diagnostic techniques**

1. Capture traffic with a J1939-aware analyzer, or `candump` with a decoder, and sort by PGN and source address.
2. Verify address claims at power-up and compare NAME values.
3. Read DM1/DM2 to see active and historical faults, and use DM4 freeze frames where supported.
4. Check TEC/REC counters and bus load to separate physical problems from configuration problems.
5. Use DM13 to suspend broadcasts on the network during a service session so a tool can communicate reliably.

---

**Conclusion**

SAE J1939 gives heavy machinery a common language on CAN: a 29-bit identifier that embeds priority, PGN, and source address; PGN and SPN definitions that make signals interpretable across vendors; address claiming that lets ECUs join a network without manual addressing; a transport protocol for messages beyond 8 bytes; and a diagnostic layer built on DTCs and DM messages. Successful designs follow the standard PGN and SPN definitions, respect the physical layer rules of J1939-11, -14, or -15, keep bus load moderate, and add protection for safety and security concerns that the base protocol does not address. Derived standards such as ISOBUS and NMEA 2000, and the CAN FD variant J1939-22, extend the same concepts to agriculture, marine, and higher-bandwidth applications.

**Related Topics**

- CAN arbitration and bit stuffing
- CAN error handling and fault confinement
- CAN bit timing and baud rate configuration
- CAN FD protocol and J1939-22
- ISOBUS (ISO 11783): Virtual Terminal and Task Controller
- NMEA 2000 for marine networks
- J1939 diagnostics: DM1 through DM18 and DTC handling
- J1939 address claiming and NAME management
- J1939 transport protocol and extended transport protocol
- J1939 digital annex and SPN databases (DBC files)
- Linux kernel J1939 stack and can-utils j1939 tools
- CAN bus security and J1939 gateways
- CANopen and CANopen device profiles