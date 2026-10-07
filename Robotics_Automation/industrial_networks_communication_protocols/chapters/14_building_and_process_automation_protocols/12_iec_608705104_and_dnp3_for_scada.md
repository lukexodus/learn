## IEC 60870-5-104 and DNP3 for SCADA


### Scope and Purpose

**SCADA** (Supervisory Control and Data Acquisition) systems monitor and control geographically distributed assets such as substations, pumping stations, pipelines, and district energy plants. A central **master** (controlling station) exchanges data with many **outstations** (controlled stations: RTUs, IEDs, gateways). Two protocols dominate wide-area telecontrol for electric power and water utilities:

- **IEC 60870-5-104** ("IEC 104"), an IEC standard that carries the IEC 60870-5-101 application layer over TCP/IP. It is prevalent in Europe, Asia, and Latin America.
- **DNP3** (Distributed Network Protocol 3, standardized as IEEE 1815), which is prevalent in North America, Australia, and South Africa, and in water, oil and gas, and electric distribution.

Both are **event-oriented, point-based, master/outstation** protocols designed for low-bandwidth, high-latency, unreliable links. They report by exception, time-stamp events at the source, and provide select-before-operate control. Neither is a building automation protocol like BACnet. They appear in building and process automation at campus, district-energy, microgrid, and utility-interconnection boundaries, usually behind a gateway to BACnet, Modbus, or IEC 61850.

**Key Points**

- Both protocols transfer *data points* (binary, analog, counter) with quality flags and optional time stamps, not raw memory registers as Modbus does.
- Both support a **general/integrity poll** for a full snapshot and **spontaneous/unsolicited event reporting** for changes.
- Neither has built-in security in its base form. Security comes from IEC 62351, DNP3 Secure Authentication, TLS, VPNs, and network segmentation.

### Standards Landscape

| Area | IEC 60870-5 family | DNP3 |
| --- | --- | --- |
| Governing body | IEC TC 57 | IEEE (originally the DNP Users Group) |
| Key documents | 60870-5-1 to -5 (frame formats, link procedures, application data structure, information element coding, basic functions), -101 (serial companion), -104 (network access), -6 (conformance testing) | IEEE 1815-2010, IEEE 1815-2012 (adds Secure Authentication v5), IEEE 1815.1-2015 (mapping to IEC 61850) |
| Security | IEC 62351-3 (TLS), 62351-5 (authentication for 60870-5 and derivatives), 62351-8 (role-based access control), 62351-9 (key management) | Secure Authentication v5 (IEEE 1815-2012), TLS, IEC 62351-3 and -5 |
| Default TCP port | 2404 | 20000 (19999 is commonly used for secured/TLS DNP3) |
| Interoperability mechanism | Interoperability list (tables of supported types, COTs, parameters) | Device Profile document and subset definition levels |

Historically, DNP3 was developed in the early 1990s and derived from early IEC 60870-5 drafts, which explains the shared layered model (an Enhanced Performance Architecture) and the FT3-style link frame. It then evolved independently.

### Reference Architecture

(svg_diagram) below shows a typical topology. A front-end processor at the control center polls or receives events from outstations over an IP WAN through a firewall or VPN.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>SCADA Master with IEC 104 and DNP3 Outstations (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">SCADA Master with IEC 104 and DNP3 Outstations (svg_diagram)</text>
<rect x="20" y="70" width="190" height="210" rx="8" fill="#e8f0fe" stroke="#1a4d99" stroke-width="2" />
<text x="115" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Control Center</text>
<text x="115" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">SCADA Master / HMI</text>
<text x="115" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Front-End Processor</text>
<text x="115" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Historian / EMS</text>
<text x="115" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Time Source (GNSS/NTP)</text>
<text x="115" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Controlling station / Master</text>
<rect x="290" y="140" width="180" height="70" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="380" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">IP WAN</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Firewall / VPN / TLS</text>
<rect x="550" y="55" width="190" height="70" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="645" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">RTU A</text>
<text x="645" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">IEC 60870-5-104 (TCP 2404)</text>
<rect x="550" y="140" width="190" height="70" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="645" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">RTU B</text>
<text x="645" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">DNP3 (TCP/UDP 20000)</text>
<rect x="550" y="225" width="190" height="70" rx="8" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="645" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Protocol Gateway</text>
<text x="645" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">104 or DNP3 up, 61850/Modbus down</text>
<line x1="210" y1="175" x2="290" y2="175" stroke="#333333" stroke-width="2" />
<line x1="470" y1="175" x2="510" y2="175" stroke="#333333" stroke-width="2" />
<line x1="510" y1="90" x2="510" y2="260" stroke="#333333" stroke-width="2" />
<line x1="510" y1="90" x2="550" y2="90" stroke="#333333" stroke-width="2" />
<line x1="510" y1="175" x2="550" y2="175" stroke="#333333" stroke-width="2" />
<line x1="510" y1="260" x2="550" y2="260" stroke="#333333" stroke-width="2" />
<text x="380" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Master polls and receives events; outstations report by exception and execute controls</text>
</svg>

### Common Data Model Concepts

| Concept | IEC 60870-5-104 term | DNP3 term |
| --- | --- | --- |
| Station addressing | Common Address of ASDU (2 bytes) | Data link address (2 bytes, 0xFFF0 to 0xFFFF reserved for broadcast and special uses) |
| Point addressing | Information Object Address, IOA (3 bytes) | Point index within an object group (1, 2, or 4 byte index) |
| Point type | Type Identification (Type ID) | Object group and variation |
| Reporting reason | Cause of Transmission (COT) | Function code and event class |
| Full snapshot | General Interrogation (C_IC_NA_1) | Integrity poll (Class 1, 2, 3, 0) |
| Change reporting | Spontaneous (COT 3) | Event classes 1, 2, 3; unsolicited responses |
| Quality | Quality descriptors (IV, NT, SB, BL, OV) | Flags byte (ONLINE, RESTART, COMM_LOST, and others) |
| Control safety | Select/Execute bit in command qualifier | Select (FC 3) then Operate (FC 4) |

### IEC 60870-5-104 in Depth

#### Protocol Stack and Transport

IEC 104 replaces the serial link layer of IEC 101 with **TCP/IP**. The controlled station listens on TCP port 2404. The application layer (ASDU) is the IEC 101 structure, wrapped by a small **APCI** (Application Protocol Control Information) header that provides framing and flow control. Because TCP is a byte stream, the APCI length field delimits each APDU.

The **APDU** (Application Protocol Data Unit) is:

- Start byte `0x68`
- Length (1 byte): number of octets after the length field, 4 to 253
- Control field (4 octets)
- Optional ASDU, at most 249 octets

#### APCI Frame Formats

The lowest bits of control octet 1 select the format:

| Format | Purpose | Control octet 1 bits | Content |
| --- | --- | --- | --- |
| **I-format** (information transfer) | Carries an ASDU with send and receive sequence numbers | `xxxxxxx0` | N(S), 15-bit send sequence number, and N(R), 15-bit receive sequence number |
| **S-format** (supervisory) | Acknowledges received I-frames without data | `00000001` | N(R) only |
| **U-format** (unnumbered) | Connection control | `xxxxxx11` | STARTDT act `0x07` / con `0x0B`; STOPDT act `0x13` / con `0x23`; TESTFR act `0x43` / con `0x83` |

Sequence decoding: $N(S) = (oct_2 \ll 7) \mid (oct_1 \gg 1)$ and $N(R) = (oct_4 \ll 7) \mid (oct_3 \gg 1)$. Both counters wrap modulo $2^{15} = 32768$.

#### Flow Control and Timers

IEC 104 uses a **sliding window** on top of TCP to detect lost or stuck data at the application level.

| Parameter | Meaning | Typical default |
| --- | --- | --- |
| $k$ | Max unacknowledged I-frames the sender may have outstanding | 12 |
| $w$ | Receiver must acknowledge after at most $w$ received I-frames | 8 |
| $t_0$ | Timeout for TCP connection establishment | 30 s |
| $t_1$ | Timeout for acknowledgement of a sent I-frame or a U-frame (TESTFR/STARTDT/STOPDT) | 15 s |
| $t_2$ | Timeout for sending an S-frame acknowledgement when there is no data to send | 10 s |
| $t_3$ | Idle time after which a TESTFR act is sent | 20 s |

Constraints: $t_2 < t_1$, and $w$ should not exceed about $\tfrac{2}{3}k$. If $t_1$ expires, the connection must be closed and re-established. Values are configurable and vary by vendor.

A useful throughput upper bound follows from the window: with round-trip time $RTT$ and APDU length $L_{APDU}$,

$$R_{max} \lesssim \frac{k \cdot L_{APDU}}{RTT}$$

This means a satellite link with $RTT \approx 600$ ms and $k = 12$ limits the rate to about 20 APDUs per second regardless of bandwidth.

#### Connection Lifecycle

1. The controlling station opens the TCP connection.
2. Data transfer is **inactive** until the controlling station sends `STARTDT act`. The controlled station replies `STARTDT con`.
3. I-frames flow in both directions. Either side sends S-frames or piggybacks N(R) on I-frames.
4. During idle periods, `TESTFR` frames verify liveness (timer $t_3$).
5. `STOPDT act/con` quiesces the data transfer, and the TCP connection closes.

For redundancy, a controlled station can accept several TCP connections from a **redundancy group** of controlling stations, but only one connection is in the STARTDT-active state at a time.

```mermaid
sequenceDiagram
    participant M as Controlling Station (Master)
    participant O as Controlled Station (RTU)
    M->>O: TCP connect to port 2404
    M->>O: U-frame STARTDT act
    O->>M: U-frame STARTDT con
    O->>M: I-frame M_EI_NA_1 End of Initialization (COT 4)
    M->>O: I-frame C_IC_NA_1 General Interrogation (COT 6 act)
    O->>M: I-frame C_IC_NA_1 (COT 7 actcon)
    O->>M: I-frames M_SP/M_ME data (COT 20 inrogen)
    O->>M: I-frame C_IC_NA_1 (COT 10 actterm)
    M->>O: S-frame acknowledge (N(R))
    O->>M: I-frame M_ME_NC_1 (COT 3 spontaneous)
    M->>O: I-frame C_SC_NA_1 Select (COT 6)
    O->>M: I-frame C_SC_NA_1 (COT 7 actcon)
    M->>O: I-frame C_SC_NA_1 Execute (COT 6)
    O->>M: I-frame C_SC_NA_1 (COT 7 actcon)
    O->>M: I-frame C_SC_NA_1 (COT 10 actterm)
    Note over M,O: TESTFR act/con after t3 idle
```

#### ASDU Structure

Every ASDU begins with a **data unit identifier** (6 bytes in IEC 104):

| Field | Size | Description |
| --- | --- | --- |
| Type ID | 1 byte | Selects the information element format (for example 13 = short float measurement) |
| VSQ | 1 byte | Bit 7 = SQ (sequence flag); bits 0 to 6 = number of information objects |
| COT | 2 bytes | Cause (bits 0 to 5), P/N (bit 6, negative confirm), T (bit 7, test), then the originator address byte |
| Common Address | 2 bytes | Station address (0 is not used, 0xFFFF is broadcast) |

Following this are the information objects. With **SQ = 0**, each object carries its own 3-byte IOA. With **SQ = 1**, a single IOA is sent for the first object and subsequent objects have consecutive addresses, which is much more compact for contiguous point ranges.

#### Common Type Identifiers

| Type ID | Name | Meaning |
| --- | --- | --- |
| 1 / 30 | M_SP_NA_1 / M_SP_TB_1 | Single-point information (without / with CP56Time2a) |
| 3 / 31 | M_DP_NA_1 / M_DP_TB_1 | Double-point information (breaker position) |
| 9 / 34 | M_ME_NA_1 / M_ME_TD_1 | Measured value, normalized |
| 11 / 35 | M_ME_NB_1 / M_ME_TE_1 | Measured value, scaled |
| 13 / 36 | M_ME_NC_1 / M_ME_TF_1 | Measured value, short floating point |
| 15 / 37 | M_IT_NA_1 / M_IT_TB_1 | Integrated totals (counters) |
| 45 / 58 | C_SC_NA_1 / C_SC_TA_1 | Single command |
| 46 / 59 | C_DC_NA_1 / C_DC_TA_1 | Double command |
| 48, 49, 50 | C_SE_NA_1 / NB_1 / NC_1 | Setpoint command (normalized, scaled, float) |
| 70 | M_EI_NA_1 | End of initialization |
| 100 | C_IC_NA_1 | Interrogation command |
| 101 | C_CI_NA_1 | Counter interrogation command |
| 102 | C_RD_NA_1 | Read command |
| 103 | C_CS_NA_1 | Clock synchronization command |
| 105 | C_RP_NA_1 | Reset process command |

IEC 104 uses only the **CP56Time2a** 7-octet time tag (milliseconds 0 to 59999, minutes with invalid bit, hours with summer-time bit, day of month and day of week, month, year modulo 100). The 3-octet CP24Time2a variants from IEC 101 are not used.

#### Cause of Transmission Values

| COT | Meaning | COT | Meaning |
| --- | --- | --- | --- |
| 1 | Periodic/cyclic | 10 | Activation termination |
| 2 | Background scan | 20 | Interrogated by station interrogation |
| 3 | Spontaneous | 21 to 36 | Interrogated by group 1 to 16 |
| 4 | Initialized | 37 to 41 | Counter interrogation general and groups |
| 5 | Request/requested | 44 | Unknown type ID |
| 6 | Activation | 45 | Unknown COT |
| 7 | Activation confirmation | 46 | Unknown common address |
| 8 / 9 | Deactivation / confirmation | 47 | Unknown IOA |

A confirmation with the P/N bit set indicates a negative confirmation (the command was rejected).

#### Quality Descriptors

Single-point (SIQ) and double-point (DIQ) information use the upper bits of the same byte for quality, and measured values use QDS:

| Bit | Flag | Meaning |
| --- | --- | --- |
| 7 | IV | Invalid: value not reliable |
| 6 | NT | Not topical: value not updated recently |
| 5 | SB | Substituted: value entered manually or by an operator |
| 4 | BL | Blocked: value blocked from transmission or update |
| 0 | OV | Overflow (measured values only) |

For a double point (DPI in bits 0 to 1): 0 = intermediate, 1 = off, 2 = on, 3 = indeterminate.

#### Command Procedures

Commands use **select-before-operate (SBO)** through the S/E bit in the command qualifier (bit 7 of SCO/DCO/RCO): S/E = 1 is select, S/E = 0 is execute. Each phase is confirmed (COT 7) and the execute phase ends with termination (COT 10). Pulse durations are given by the qualifier of command (QU: 0 = unspecified, 1 = short pulse, 2 = long pulse, 3 = persistent output). Many RTUs also accept a direct execute (S/E = 0 without a prior select), depending on configuration.

Normalized values encode a 16-bit two's-complement fraction. The engineering value is

$$V = \frac{N}{32768} \cdot V_{range}$$

with $N \in [-32768, 32767]$, so the representable range is $[-1, 1 - 2^{-15}]$ of $V_{range}$.

**Example**

Byte-level decoding of typical frames (all values in hexadecimal):

| Frame | Meaning |
| --- | --- |
| `68 04 07 00 00 00` | U-format STARTDT act |
| `68 0E 00 00 00 00 64 01 06 00 01 00 00 00 00 14` | I-frame, N(S)=0, N(R)=0, Type 100 (C_IC_NA_1), 1 object, COT 6 (activation), originator 0, common address 1, IOA 0, QOI 0x14 = 20 (station interrogation) |
| `68 12 02 00 02 00 0D 01 03 00 01 00 10 27 00 00 00 48 42 00` | I-frame, N(S)=1, N(R)=1, Type 13 (M_ME_NC_1), COT 3 (spontaneous), CA 1, IOA 0x002710 = 10000, float bytes `00 00 48 42` = 0x42480000 = 50.0 (little-endian), QDS 0x00 (good) |
| `68 0E 04 00 02 00 2D 01 06 00 01 00 05 00 00 81` | I-frame, N(S)=2, N(R)=1, Type 45 (C_SC_NA_1), COT 6, IOA 5, SCO 0x81 = select, command state ON |
| `68 04 01 00 04 00` | S-format acknowledging N(R)=2 |

#### Bandwidth Sizing Example

A general interrogation of 2,000 short-float measurands:

- With **SQ = 1**: ASDU header 6 bytes plus one 3-byte IOA leaves $249 - 9 = 240$ bytes, and each element takes 5 bytes (4-byte float plus QDS). That gives $\lfloor 240/5 \rfloor = 48$ objects per ASDU, so $\lceil 2000/48 \rceil = 42$ APDUs of 255 bytes each.
- With **SQ = 0**: each element takes 8 bytes (3 IOA plus 5), so $\lfloor 243/8 \rfloor = 30$ objects per ASDU and $\lceil 2000/30 \rceil = 67$ APDUs.

Adding 40 bytes of TCP/IP headers per segment, the SQ = 1 case moves about $42 \times 295 \approx 12.4$ kB, or roughly 1.5 s on a 64 kbit/s link ignoring window stalls and acknowledgements.

### DNP3 in Depth

#### Layered Architecture

DNP3 uses a simplified layered model: **Data Link**, **Transport (pseudo-transport)**, and **Application**. Over TCP or UDP (port 20000) the same three layers are used unchanged, with the data link frame carried as a payload. On serial links, the data link layer also provides addressing, framing, and optional confirmation.

#### Data Link Frame

| Field | Size | Description |
| --- | --- | --- |
| Start | 2 bytes | `0x05 0x64` |
| Length | 1 byte | Counts Control, Destination, Source, and user data (not CRCs); value 5 to 255 |
| Control | 1 byte | DIR (bit 7), PRM (bit 6), FCB/DFC (bit 5), FCV/reserved (bit 4), function code (bits 0 to 3) |
| Destination | 2 bytes | Little-endian address |
| Source | 2 bytes | Little-endian address |
| Header CRC | 2 bytes | CRC-16 over the 8 header bytes |
| User data blocks | up to 16 bytes each, each followed by a 2-byte CRC | Up to 250 bytes of user data per frame |

The CRC is CRC-16 with polynomial 0x3D65 (reflected form 0xA6BC), initial value 0, with the final result complemented and sent low byte first.

The total frame size for $n$ user data bytes ($n \ge 1$) is:

$$L_{frame} = 10 + n + 2\left\lceil \frac{n}{16} \right\rceil$$

For the maximum $n = 250$ this gives 292 bytes. Common primary function codes are 0 (reset link states), 2 (test link states), 3 (confirmed user data), 4 (unconfirmed user data), and 9 (request link status). Over TCP, unconfirmed user data (function 4) is typical.

#### Transport and Application Layers

The **transport function** is one byte: FIR (bit 7), FIN (bit 6), and a 6-bit sequence number. It segments an application **fragment** (commonly configured up to 2048 bytes) into link frames of at most 249 application bytes each.

The **application header** is:

- Request: application control (FIR, FIN, CON, UNS, 4-bit SEQ) plus a function code.
- Response: application control, function code, and **IIN** (Internal Indications, 2 bytes).

| Function code | Name | Function code | Name |
| --- | --- | --- | --- |
| 0 | Confirm | 20 | Enable unsolicited responses |
| 1 | Read | 21 | Disable unsolicited responses |
| 2 | Write | 22 | Assign class |
| 3 | Select | 23 | Delay measurement |
| 4 | Operate | 24 | Record current time |
| 5 | Direct operate | 129 | Response |
| 6 | Direct operate, no acknowledgement | 130 | Unsolicited response |
| 13 / 14 | Cold restart / Warm restart | 131 | Authentication response |

#### Internal Indications (IIN)

| Byte 1 bit | Meaning | Byte 2 bit | Meaning |
| --- | --- | --- | --- |
| 0 | ALL_STATIONS (broadcast received) | 0 | NO_FUNC_CODE_SUPPORT |
| 1 | CLASS_1_EVENTS available | 1 | OBJECT_UNKNOWN |
| 2 | CLASS_2_EVENTS available | 2 | PARAMETER_ERROR |
| 3 | CLASS_3_EVENTS available | 3 | EVENT_BUFFER_OVERFLOW |
| 4 | NEED_TIME | 4 | ALREADY_EXECUTING |
| 5 | LOCAL_CONTROL | 5 | CONFIG_CORRUPT |
| 6 | DEVICE_TROUBLE |  |  |
| 7 | DEVICE_RESTART |  |  |

DEVICE_RESTART is cleared by the master writing binary value 0 to object group 80 (Internal Indications), variation 1, index 7: `C0 02 50 01 00 07 07 00`.

#### Object Model and Data Classes

Data is organized into **object groups** with numbered **variations** (encodings), addressed by point index.

| Group | Object | Common variations |
| --- | --- | --- |
| 1 / 2 | Binary input / binary input event | g1v1 packed, g1v2 with flags; g2v1 without time, g2v2 absolute time, g2v3 relative time |
| 10 / 12 | Binary output / Control Relay Output Block (CROB) | g12v1 |
| 20 / 21 / 22 | Counter / frozen counter / counter event | 32-bit and 16-bit, with or without flag |
| 30 / 32 | Analog input / analog input event | g30v1 32-bit with flag, v2 16-bit with flag, v3 32-bit no flag, v4 16-bit no flag, v5 single float, v6 double |
| 40 / 41 | Analog output status / analog output block | 32-bit, 16-bit, float, double |
| 50 | Time and date | g50v1 (48-bit ms since Unix epoch, UTC) |
| 60 | Class data | v1 = Class 0, v2 = Class 1, v3 = Class 2, v4 = Class 3 |
| 80 | Internal indications | v1 |
| 120 | Authentication | Secure Authentication v5 messages |

**Class 0** is the current static value of every point. **Classes 1, 2, 3** are event classes to which each point's changes are assigned (for example, Class 1 for breaker status, Class 3 for slow analogs). Assignment is a configuration in the outstation and can be changed by the master with function code 22.

Object headers use a **qualifier code** to describe the range or count. Frequently seen qualifiers: `0x00` (1-byte start and stop index), `0x01` (2-byte start and stop), `0x06` (all objects), `0x07` (1-byte count), `0x17` (1-byte count with 1-byte index prefix), `0x28` (2-byte count with 2-byte index prefix).

#### Polling and Unsolicited Reporting

- **Integrity poll**: Read of g60v2, g60v3, g60v4, g60v1 (Class 1, 2, 3, then 0) with qualifier `0x06`. It is run at startup, after a restart, and periodically.
- **Event poll**: Read of Class 1/2/3 only. It returns buffered events with time stamps, so bandwidth scales with activity.
- **Unsolicited responses (FC 130)**: The master enables classes with FC 20. The outstation then transmits events when they occur and the master must send an application **Confirm** (FC 0). Outstations typically send a null unsolicited response after restart with DEVICE_RESTART set, then wait for the master to enable unsolicited reporting.
- **Event buffer overflow** sets IIN2.3 and indicates lost events, so the master should follow with an integrity poll.

```mermaid
sequenceDiagram
    participant M as Master
    participant O as Outstation
    O->>M: Null unsolicited response (FC 130, IIN DEVICE_RESTART)
    M->>O: Confirm (FC 0)
    M->>O: Disable unsolicited (FC 21) classes 1,2,3
    M->>O: Write clear restart IIN (FC 2, g80v1 idx 7)
    M->>O: Write time (FC 2, g50v1) if NEED_TIME
    M->>O: Integrity poll (FC 1: g60v2,v3,v4,v1)
    O->>M: Response (FC 129) static data plus buffered events
    M->>O: Enable unsolicited (FC 20) classes 1,2,3
    O->>M: Unsolicited response (FC 130) with events
    M->>O: Confirm (FC 0)
    M->>O: Select (FC 3) CROB g12v1
    O->>M: Response (FC 129) echo, status SUCCESS
    M->>O: Operate (FC 4) same CROB, SEQ+1
    O->>M: Response (FC 129) echo, status SUCCESS
    M->>O: Event poll (FC 1: g60v2,v3,v4) periodic fallback
```

#### Control Operations

DNP3 controls use the **Control Relay Output Block (g12v1)**: control code (trip/close bits, latch on/off, pulse on/off, clear, queue), count, on-time (ms), off-time (ms), and a status byte returned by the outstation.

- **Select (FC 3) then Operate (FC 4)**: the operate request must carry an application sequence number one greater than the select, must repeat the same object contents, and must arrive within the outstation's select timeout. This gives the same two-step safety as IEC 104.
- **Direct Operate (FC 5)**: one-step execution.
- **Direct Operate No Ack (FC 6)**: one-step with no response, useful for broadcast.

Analog setpoints use g41 variations (32-bit, 16-bit, float, double) with the same select/operate options.

#### Time Synchronization

The outstation sets IIN1.4 (NEED_TIME) when it wants a time update. On LAN links the master writes g50v1 directly. On higher-latency links the master uses the **delay measurement** procedure (FC 23, then Write time with the measured propagation delay compensated). Where possible, outstations should use GNSS/IRIG-B or NTP/PTP instead, so that event time stamps are accurate to the source.

**Example**

Building a DNP3 integrity poll request (master address 1, outstation address 10). The user data is the transport header (`C0`, FIR+FIN, sequence 0), application control `C0`, function `01` (Read), and four class objects:

| Bytes | Field |
| --- | --- |
| `05 64 14 C4 0A 00 01 00 8F ED` | Link header: length 0x14 = 20 (5 + 15 user bytes), control 0xC4 (DIR=1, PRM=1, unconfirmed user data), dest 10, source 1, header CRC |
| `C0 C0 01 3C 02 06 3C 03 06 3C 04 06 3C 01 06` | Transport `C0`, application control `C0`, Read, then g60v2, g60v3, g60v4, g60v1 with qualifier `06` |
| `8A 51` | CRC of the 15-byte data block |

The full frame is 27 bytes, matching $L_{frame} = 10 + 15 + 2 = 27$.

### Reference Implementation of Frame Handling

The following Python uses only the standard library. It decodes IEC 104 APDUs and builds DNP3 link frames with the correct CRC.

```python
import struct

# ---------------- IEC 60870-5-104 APDU decoder ----------------
U_CODES = {0x07: "STARTDT act", 0x0B: "STARTDT con", 0x13: "STOPDT act",
           0x23: "STOPDT con", 0x43: "TESTFR act", 0x83: "TESTFR con"}
TYPE_NAMES = {1: "M_SP_NA_1", 3: "M_DP_NA_1", 9: "M_ME_NA_1", 11: "M_ME_NB_1",
              13: "M_ME_NC_1", 30: "M_SP_TB_1", 36: "M_ME_TF_1", 45: "C_SC_NA_1",
              46: "C_DC_NA_1", 50: "C_SE_NC_1", 100: "C_IC_NA_1", 103: "C_CS_NA_1"}

def parse_apdu(buf: bytes) -> dict:
    if buf[0] != 0x68:
        raise ValueError("bad start byte")
    if len(buf) != buf[1] + 2:
        raise ValueError("length mismatch")
    c1, c2, c3, c4 = buf[2:6]
    if c1 & 0x01 == 0:                        # I-format
        asdu = buf[6:]
        return {
            "format": "I",
            "N(S)": (c2 \<\< 7) | (c1 \>\> 1),
            "N(R)": (c4 \<\< 7) | (c3 \>\> 1),
            "type": TYPE_NAMES.get(asdu[0], asdu[0]),
            "SQ": asdu[1] >> 7,
            "n_objects": asdu[1] & 0x7F,
            "cause": asdu[2] & 0x3F,
            "negative": bool(asdu[2] & 0x40),
            "test": bool(asdu[2] & 0x80),
            "originator": asdu[3],
            "common_addr": struct.unpack("<H", asdu[4:6])[0],
            "ioa": int.from_bytes(asdu[6:9], "little"),
            "body": asdu[9:].hex(" "),
        }
    if c1 & 0x03 == 0x01:                     # S-format
        return {"format": "S", "N(R)": (c4 \<\< 7) | (c3 \>\> 1)}
    return {"format": "U", "function": U_CODES.get(c1, hex(c1))}

# ---------------- DNP3 data link framing ----------------
def dnp3_crc(data: bytes) -> int:
    crc = 0
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA6BC if crc & 1 else crc >> 1
    return (~crc) & 0xFFFF

def dnp3_link_frame(dest: int, src: int, control: int, user_data: bytes) -> bytes:
    hdr = bytes([0x05, 0x64, 5 + len(user_data), control]) + struct.pack("<HH", dest, src)
    out = bytearray(hdr + struct.pack("<H", dnp3_crc(hdr)))
    for i in range(0, len(user_data), 16):    # 16-byte blocks, each with a CRC
        blk = user_data[i:i + 16]
        out += blk + struct.pack("<H", dnp3_crc(blk))
    return bytes(out)

if __name__ == "__main__":
    print(parse_apdu(bytes.fromhex("68 12 02 00 02 00 0D 01 03 00 01 00 10 27 00 00 00 48 42 00")))
    poll = bytes([0xC0, 0xC0, 0x01, 0x3C, 0x02, 0x06, 0x3C, 0x03, 0x06,
                  0x3C, 0x04, 0x06, 0x3C, 0x01, 0x06])
    print(dnp3_link_frame(dest=10, src=1, control=0xC4, user_data=poll).hex(" "))
```

**Output**

```text
{'format': 'I', 'N(S)': 1, 'N(R)': 1, 'type': 'M_ME_NC_1', 'SQ': 0, 'n_objects': 1, 'cause': 3, 'negative': False, 'test': False, 'originator': 0, 'common_addr': 1, 'ioa': 10000, 'body': '00 00 48 42 00'}
05 64 14 c4 0a 00 01 00 8f ed c0 c0 01 3c 02 06 3c 03 06 3c 04 06 3c 01 06 8a 51
```

For production work, well-tested stacks are preferable to hand-written code: lib60870 (C/C#/Java) and the `c104` Python bindings for IEC 104, and opendnp3 for DNP3. Consult each library's current documentation, since APIs change between versions.

### Side-by-Side Comparison

| Aspect | IEC 60870-5-104 | DNP3 (IEEE 1815) |
| --- | --- | --- |
| Origin and region | IEC, Europe/Asia | Westronic/GE Harris, later DNP Users Group and IEEE, North America/Australia |
| Transport | TCP only (port 2404) | TCP, UDP, or serial (port 20000) |
| Addressing | 2-byte common address plus 3-byte IOA | 2-byte link address plus object group, variation, and point index |
| Flow control | APCI sliding window ($k$, $w$) | Application confirms, link-layer optional confirms |
| Event model | Spontaneous transmission with COT; per-point time tags | Event classes 1 to 3 with event buffers; unsolicited responses with confirm |
| Point encoding | Type ID selects a fixed element format | Group and variation, many encodings per point type |
| Time stamps | CP56Time2a, 1 ms resolution | 48-bit ms UTC in event objects |
| Control | SBO through S/E bit | Select/Operate, Direct Operate, CROB |
| Multi-master | Redundancy group, one active connection | Multiple masters commonly supported by outstation configuration; unsolicited destination is usually a single master |
| Secure extension | IEC 62351-3/-5 | Secure Authentication v5 (IEEE 1815-2012), TLS |
| Conformance | Interoperability list per device | Device profile and subset levels |

### Security

Both base protocols carry **no authentication, integrity protection, or confidentiality**. Any host that can reach the port can, in principle, issue reads or control commands.

**Threats**

- Spoofed or injected control commands (breaker trip/close, setpoint changes).
- Replay of captured commands, and modification of measurement or status in transit.
- Denial of service through session exhaustion (for example, repeated `STARTDT` from unauthorized clients) or by disrupting sequence numbers and timers.
- Reconnaissance through general interrogation or integrity polls.
- Real-world context: the Industroyer malware used in the December 2016 attack on the Ukrainian grid included payloads speaking IEC 60870-5-101, IEC 60870-5-104, IEC 61850, and OPC DA, and used them to open breakers.

**Mitigations**

- **Network**: segment SCADA networks, allow-list master IP addresses and ports on firewalls, use unidirectional or DMZ patterns where feasible, and apply deep packet inspection that understands IEC 104 and DNP3 semantics (function codes and Type IDs) so that unauthorized control commands can be blocked.
- **Encapsulation**: IPsec or TLS-based VPNs; IEC 62351-3 defines a TLS profile for TCP-based telecontrol, and DNP3 over TLS is commonly deployed on port 19999.
- **Application layer authentication**:
  - DNP3 **Secure Authentication v5** uses challenge-response with an HMAC (truncated HMAC-SHA-256 is the commonly recommended algorithm; other MACs such as AES-GMAC are defined), session keys wrapped with an update key, and object group 120 messages. It can be applied to *critical* function codes (Write, Select, Operate, Direct Operate, restarts) and can use an *aggressive mode* that avoids an extra round trip.
  - IEC 62351-5 defines an equivalent challenge-response scheme for the IEC 60870-5 family.
  - [Inference] Deployed adoption of application-layer authentication remains uneven, and many operators rely on network controls and TLS.
- **Operations**: monitor for unexpected control commands, unexpected STARTDT or unsolicited enable requests, restarts (DEVICE_RESTART), and time changes.

### Engineering Practices

**Point list and addressing**

- Maintain a single authoritative point list mapping each signal to IEC IOA and DNP3 index, type, scaling, deadband, class, and alarm limits.
- Group related points at contiguous IOAs/indices so that IEC 104 SQ = 1 packing and DNP3 range qualifiers (`0x00`/`0x01`) are efficient.
- Keep common address and link address plans documented and unique per site.

**Reporting strategy**

- Prefer event reporting (spontaneous or unsolicited) with periodic integrity or general interrogation as a safety net (for example every 10 to 60 minutes).
- Use analog **deadbands** (absolute or percentage) and minimum reporting intervals to prevent event floods from noisy signals.
- Use time-tagged types (IEC 30 to 40 series, DNP3 event variations with time) for sequence-of-events data. Use non-time-tagged static types only for slow-changing values.

**Time and quality**

- Synchronize outstations to a reliable clock. Send timestamps in UTC to avoid time-zone and daylight-saving ambiguities.
- Propagate quality faithfully. A communication failure to a downstream device should set IEC `NT|IV` or the DNP3 `COMM_LOST` flag rather than freeze the last value with GOOD quality.

**Typical quality mapping in gateways** (design convention, vendor behavior varies)

| DNP3 flag | Typical IEC 104 equivalent |
| --- | --- |
| ONLINE | none of IV/NT set |
| COMM_LOST | IV and NT |
| REMOTE_FORCED / LOCAL_FORCED | SB |
| OVER_RANGE | OV (measured values) |
| RESTART | NT until first refresh |

**Redundancy**

- IEC 104: configure each controlled station to accept connections from both control center front-ends but send data only on the connection that received `STARTDT`.
- DNP3: use dual-master polling or a primary/backup scheme, and ensure only the intended master(s) receive unsolicited responses.
- Use redundant communication paths with fast failover, and keep $t_1$/$t_3$ values consistent with failover timings.

### Troubleshooting Checklist

- **Nothing arrives after TCP connect (IEC 104)**: `STARTDT act` was never sent or confirmed.
- **Connection drops periodically**: NAT or firewall idle timers shorter than $t_3$, or $t_1$ expiring due to high latency or lost acknowledgements.
- **Window stalls**: $k$ outstanding I-frames without S-frame acknowledgement. Check $w$, $t_2$, and receive processing time.
- **Wrong values or unknown-point errors**: IOA offset or index-base mismatch (0-based vs 1-based), COT 45/46/47 responses, or scaling and type mismatches (normalized vs scaled vs float).
- **Times off by hours**: mixing local time and UTC, or ignoring the summer-time bit.
- **DNP3 IIN2.1 / 2.2 set**: unsupported object variation or bad range; check the device profile.
- **DNP3 events missing**: Class assignments not enabled on the outstation, unsolicited never enabled, or EVENT_BUFFER_OVERFLOW (IIN2.3).
- **DNP3 constantly reports restart**: master never cleared DEVICE_RESTART.
- **Controls fail**: Select-to-Operate timeout, wrong sequence number, control code unsupported, or the point in LOCAL_CONTROL.

Behavior and defaults vary by vendor and firmware version, so always check the device's interoperability list or device profile.

**Wireshark display filters** (field names may vary by version)

- `tcp.port == 2404` and `iec60870_104` for IEC 104 traffic
- `tcp.port == 20000` and `dnp3` for DNP3 traffic

### Practical Deployment Notes

- **Choosing a protocol**: follow the regional and vendor ecosystem of the connected utility, EMS, or RTU fleet. Both cover the same functional ground.
- **Gateways** in substations commonly translate IEC 61850 (MMS/GOOSE) or Modbus to upstream IEC 104 or DNP3. This makes the point mapping table and quality mapping central design artifacts.
- **Testing**: validate against a protocol simulator or test harness (open-source stacks, or commercial suites such as Triangle MicroWorks Test Harness) and run conformance tests defined in IEC 60870-5-6 or the IEEE 1815 test procedures before commissioning.
- **Integration into building/process automation**: at campus or district-energy scale, a gateway typically presents BACnet or Modbus data to the utility as IEC 104 or DNP3 points, for demand response, metering, and breaker status.

**Conclusion**

IEC 60870-5-104 and DNP3 solve the same problem in different ways: reliable, bandwidth-efficient telecontrol of distributed assets with time-stamped events and safe control. IEC 104 leans on a compact fixed-format ASDU plus TCP and a sliding-window supervisor, while DNP3 offers a richer object and class model with flexible polling and unsolicited reporting. Successful deployments depend less on frame syntax than on disciplined point lists, correct time and quality handling, sound reporting strategy, and layered security around inherently unauthenticated protocols.

**Related Topics**

- IEC 60870-5-101 serial link layer and balanced/unbalanced transmission
- IEC 61850 MMS, GOOSE, and Sampled Values in substation automation
- IEC 62351 security parts (TLS profiles, RBAC, key management)
- DNP3 Secure Authentication v5 key management and update keys
- IEEE 1815.1 mapping between DNP3 and IEC 61850
- Modbus TCP and OPC UA gateways to SCADA protocols
- BACnet/IP to SCADA integration for district energy and microgrids
- Time synchronization for SCADA (GNSS, NTP, PTP, IRIG-B)
- Industrial firewall and deep packet inspection rule design for telecontrol protocols
- SCADA point list engineering and gateway mapping methodologies