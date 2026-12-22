## Reduced Three Layer Fieldbus Model

### Overview and Purpose

The **OSI (Open Systems Interconnection) reference model**, specified in ISO/IEC 7498-1, divides communication into seven layers: Physical (1), Data Link (2), Network (3), Transport (4), Session (5), Presentation (6), and Application (7). Each layer adds its own control information (PCI, protocol control information) to the data received from the layer above.

The **Reduced Three Layer Fieldbus Model** (also called the *collapsed OSI model*, the *3-layer model*, or the *1-2-7 model*) implements only three of these layers:

| Retained layer | Role in the reduced stack |
| --- | --- |
| Layer 1: Physical | Signaling, media, connectors, topology |
| Layer 2: Data Link | Framing, station addressing, media access, error detection, link scheduling |
| Layer 7: Application | Services and data model, plus the functions of Layers 3 to 6 that a fieldbus still needs |

Layers 3 to 6 do not exist as separate layers. Whatever they would have provided is either unnecessary (routing on a single segment) or folded into Layer 2 or Layer 7.

The approach appears in several standards families:

- **IEC 61158**, the fieldbus standard, is organized around the Physical, Data Link, and Application layers.
- **MiniMAP**, the reduced version of the original MAP (Manufacturing Automation Protocol), was an early industrial use of the 1-2-7 stack.
- **IEC 60870-5** and **DNP3** use a three-layer architecture, commonly called the *Enhanced Performance Architecture* (EPA). DNP3 adds a transport function between link and application. The acronym EPA is also used for *Ethernet for Plant Automation*, a different Chinese real-time Ethernet specification, so context matters.

**Key Points**

- The reduced model is a design choice for fieldbuses, not a separate standard. It describes which OSI layers a protocol implements.
- The motivation is performance: small messages, short cycle times, and low-cost devices cannot afford a full seven-layer stack.
- The trade-off is that the resulting protocols are generally not routable and need gateways to reach IP networks.

### Why Reduce the Stack

Fieldbus traffic differs from office traffic in ways that make a full stack wasteful:

| Characteristic | Fieldbus traffic | Consequence for stack design |
| --- | --- | --- |
| Message size | A few bits to tens of bytes per device | Headers can dominate the payload |
| Timing | Cyclic, with deterministic cycle times (sub-millisecond to tens of milliseconds) | Each layer's processing delay adds to the cycle |
| Topology | Usually one bus, ring, or line segment | Routing is not needed |
| Devices | Low-cost microcontrollers and ASICs | Limited memory and CPU for complex stacks |
| Reliability | Link-level acknowledgment is often sufficient | End-to-end transport machinery is redundant |

#### Wire Efficiency

The efficiency of a frame is the ratio of useful process data to everything the frame occupies on the wire:

$$\eta = \frac{L_{data}}{L_{wire}}$$

The following compares the transfer of **2 bytes** of process data (a typical read response):

| Protocol | Stack coverage | Wire occupancy for 2 data bytes | Approx. $\eta$ |
| --- | --- | --- | --- |
| PROFIBUS DP (SD2 frame) | 1, 2, 7 | 11 characters (9 overhead + 2 data) | 18% |
| Modbus RTU response | 1, 2, 7 | 7 characters (address, function, byte count, 2 data, 2 CRC) | 29% |
| CAN (11-bit identifier) | 1, 2 (plus 7 above) | 63 bits nominal (47 + 8 × 2) | 25% |
| Modbus TCP response | Full TCP/IP stack | 89 bytes (11 application + 20 TCP + 20 IP + 18 Ethernet header and FCS + 8 preamble + 12 interframe gap) | 2.2% |

The figures compare overhead, not speed. Ethernet runs at 100 Mbit/s or more, so an 89-byte frame still serializes in about 7 µs. Fieldbus advantages show up mainly in cost, determinism, and per-device processing load. Real-time Ethernet fieldbuses address the overhead problem differently, by aggregating many devices' data into one frame (see the real-time Ethernet section below).

### Model Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-label="Reduced Three Layer Fieldbus Model (svg_diagram)">
<title>Reduced Three Layer Fieldbus Model (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Reduced Three Layer Fieldbus Model (svg_diagram)</text>
<text x="140" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">OSI reference model (7 layers)</text>
<text x="580" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Reduced fieldbus model (3 layers)</text>
<rect x="40" y="70" width="200" height="44" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="55" y="97" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">7 Application</text>
<rect x="40" y="122" width="200" height="44" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="55" y="149" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">6 Presentation</text>
<rect x="40" y="174" width="200" height="44" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="55" y="201" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">5 Session</text>
<rect x="40" y="226" width="200" height="44" rx="6" fill="#dcfce7" stroke="#334155" />
<text x="55" y="253" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">4 Transport</text>
<rect x="40" y="278" width="200" height="44" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="55" y="305" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">3 Network</text>
<rect x="40" y="330" width="200" height="44" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="55" y="357" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">2 Data Link</text>
<rect x="40" y="382" width="200" height="44" rx="6" fill="#fee2e2" stroke="#334155" />
<text x="55" y="409" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">1 Physical</text>
<path d="M 250 70 L 262 70 L 262 322 L 250 322" fill="none" stroke="#334155" stroke-width="2" />
<line x1="262" y1="196" x2="418" y2="196" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="240" y1="352" x2="418" y2="352" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="240" y1="404" x2="418" y2="404" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="420" y="70" width="320" height="252" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="440" y="100" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">7 Application (fieldbus AL)</text>
<text x="440" y="130" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Services: cyclic and acyclic data, alarms, config</text>
<text x="440" y="152" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Data types and encoding (from Layer 6)</text>
<text x="440" y="174" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Connections, relationships, watchdogs (from Layer 5)</text>
<text x="440" y="196" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Segmentation, retries, flow handling (from Layer 4)</text>
<text x="440" y="218" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Addressing by station address, no routing (Layer 3)</text>
<text x="440" y="256" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Layers 3 to 6 do not exist as separate layers.</text>
<text x="440" y="276" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Needed functions are folded into Layer 7 or Layer 2.</text>
<rect x="420" y="330" width="320" height="44" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="440" y="357" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">2 Data Link</text>
<rect x="420" y="382" width="320" height="44" rx="6" fill="#fee2e2" stroke="#334155" />
<text x="440" y="409" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">1 Physical</text>
<text x="390" y="455" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Layers 1, 2 and 7 are implemented; each device addresses peers directly on its segment</text>
</svg>

```mermaid
flowchart TD
    subgraph Full["Full OSI stack"]
        O7["7 Application"] --> O6["6 Presentation"] --> O5["5 Session"] --> O4["4 Transport"] --> O3["3 Network"] --> O2["2 Data Link"] --> O1["1 Physical"]
    end
    subgraph Reduced["Reduced fieldbus stack"]
        R7["7 Application: services, data model, connections, segmentation"] --> R2["2 Data Link: framing, addressing, access, CRC"] --> R1["1 Physical: media, signaling"]
    end
    O7 -.-> R7
    O6 -.-> R7
    O5 -.-> R7
    O4 -.-> R7
    O3 -.-> R7
    O2 -.-> R2
    O1 -.-> R1
```

**Key Points**

- Peer entities communicate at only three levels, so a frame carries one data link header and one application payload, without intermediate headers.
- Because there is no Network layer, a station address identifies a device on its own segment. It is not a globally routable address.
- Standards and vendors often add a **user layer** above Layer 7 for device profiles and function blocks. It is not an OSI layer (see the user layer section below).

### Layer 1: Physical Layer

The Physical layer defines how bits become signals: voltage, current, or light levels, encoding, timing, connectors, cable types, and topology limits. In IEC 61158 it is specified in the *-2* parts of the series.

| Technology | Typical characteristics (verify against the standard and device datasheet) |
| --- | --- |
| RS-485 | Differential multidrop, up to 32 unit loads in the base standard, about 1200 m at low rates, up to about 10 Mbit/s at short range |
| IEC 61158-2 MBP (Manchester Bus Powered) | 31.25 kbit/s, Manchester encoding, bus power and intrinsic safety support (FOUNDATION Fieldbus H1, PROFIBUS PA) |
| CAN (ISO 11898-2) | Differential bus, up to 1 Mbit/s (about 40 m at 1 Mbit/s, longer at lower rates) |
| HART | FSK on a 4 to 20 mA loop, 1200 Hz for logic 1 and 2200 Hz for logic 0, 1200 bit/s |
| IO-Link | Three-wire point-to-point, 4.8, 38.4, or 230.4 kbaud |
| Fast Ethernet PHY | 100BASE-TX or 100BASE-FX, used by real-time Ethernet fieldbuses |
| 10BASE-T1L (IEEE 802.3cg) | Single Pair Ethernet, 10 Mbit/s, up to about 1000 m |

**Industrial design concerns:**

- **Termination and biasing:** RS-485 and CAN buses need termination at both ends, commonly 120 Ω. RS-485 also needs bias resistors so idle lines have a defined state.
- **Grounding and shielding:** Shielded twisted pair, correct shield bonding, and separation from power cabling reduce interference.
- **Segment limits:** Maximum cable length falls as bit rate rises. Repeaters regenerate signals but do not interpret frames.
- **Hazardous areas:** Intrinsic safety (Ex i) limits energy on field wiring and constrains the number of devices per segment.
- **Bus power:** MBP and Ethernet-APL can power field devices over the signal pair.

**Key Points**

- Many intermittent field problems originate at Layer 1: missing termination, wrong baud rate, damaged shields, loose connectors.
- Baud rate is typically a Layer 1/2 parameter that must match on every node of a segment.

### Layer 2: Data Link Layer

The Data Link layer carries frames between stations that share a segment. In the reduced model it takes on more than in a general-purpose stack because it is the only layer between the media and the application.

**Core functions:**

| Function | Description |
| --- | --- |
| Framing | Delimiting frames (start and end delimiters, length fields, silent intervals) |
| Station addressing | Identifying source and destination on the segment |
| Media access control | Deciding which station may transmit and when |
| Error detection | CRC, LRC, or parity to detect corrupted frames |
| Acknowledgment and retry | Optional link-level acknowledgment of frames |
| Scheduling | Cyclic polling, token passing, or time slots to bound latency |

**Media access methods:**

| Method | Used by |
| --- | --- |
| Master/slave polling | Modbus serial, HART, PROFIBUS DP (master to slave) |
| Token passing | PROFIBUS FDL among masters |
| Centralized scheduler | FOUNDATION Fieldbus H1 (Link Active Scheduler issues Compel Data and token-pass messages) |
| CSMA/CR with bitwise arbitration | CAN, CANopen, DeviceNet |
| Summation frame with shift-register ring | INTERBUS |
| Time-slot (TDMA) cycles | SERCOS III, Ethernet POWERLINK, WirelessHART |

**Error detection by protocol:**

| Protocol | Method |
| --- | --- |
| Modbus RTU | 16-bit CRC |
| Modbus ASCII | 8-bit LRC |
| CAN | 15-bit CRC |
| PROFIBUS FDL | Frame check sequence (FCS, arithmetic sum) and per-character even parity |
| Ethernet-based | 32-bit CRC (FCS) |

**Link services example (PROFIBUS FDL):** The data link layer exposes a small service set: SDA (send data with acknowledge), SDN (send data with no acknowledge), SRD (send and request data with reply), and CSRD (cyclic send and request data). The application layer builds cyclic I/O exchange on SRD.

**Key Points**

- Frame-level error detection is strong against random noise but is not a safety mechanism on its own. Functional safety protocols add their own safety layer above the application layer.
- Master/slave scheduling gives predictable response times because the master controls the line. Slaves speak only when polled.
- The data link layer is where most deterministic behavior is defined.

### Layer 7: Application Layer

The Application layer provides the services the user's applications call, and it also absorbs the functions of OSI Layers 3 to 6 that the fieldbus needs.

#### Where Missing Layer Functions Go

| OSI layer | Classic function | How the reduced stack handles it | Examples |
| --- | --- | --- | --- |
| 6 Presentation | Data syntax and encoding | Fixed by the application protocol specification | Modbus registers are 16-bit big-endian. CANopen uses little-endian. CIP defines a type system |
| 5 Session | Dialog and connection management | Application relationships, connection objects, watchdogs | CIP Forward_Open, FOUNDATION Fieldbus VCRs (virtual communication relationships), PROFIBUS DP parameterization and configuration check at startup |
| 4 Transport | Segmentation, end-to-end reliability, flow control | Link acknowledgments, application segmentation, master retries and timeouts | CANopen SDO segmented transfer, Modbus master response timeout and retry |
| 3 Network | Logical addressing and routing | Station addresses at Layer 2, no routing, gateways at segment boundaries | PROFIBUS station address 0 to 126, Modbus unit address 1 to 247 |

#### Typical Application Services

| Service type | Description | Examples |
| --- | --- | --- |
| Cyclic process data | Periodic exchange of I/O values | PROFIBUS DP data exchange, CANopen PDOs, CIP implicit I/O |
| Acyclic parameter access | On-demand read or write of parameters | PROFIBUS DP-V1 read/write record, CANopen SDOs, Modbus function codes 0x03 and 0x10 |
| Alarms and events | Device-initiated notifications | PROFIBUS diagnostics and alarms, CANopen EMCY |
| Network management | Start, stop, configure, supervise | CANopen NMT and heartbeat, FOUNDATION Fieldbus system management |
| Time synchronization | Common time base | SYNC and timestamp objects, device-specific mechanisms |

#### Data Models

Each fieldbus defines how a device's data is organized and addressed:

- **Modbus:** flat tables of coils, discrete inputs, input registers, and holding registers.
- **CANopen:** an object dictionary indexed by a 16-bit index and an 8-bit sub-index, with PDO mapping objects that configure cyclic messages.
- **CIP (DeviceNet, EtherNet/IP):** an object model of classes, instances, and attributes.
- **PROFIBUS DP:** slot and index addressing for modules and parameters, with device descriptions in GSD files.
- **FOUNDATION Fieldbus:** function blocks (such as AI, PID, AO) described by device descriptions.

**Key Points**

- Because Layer 7 absorbs the missing layers, it differs sharply between protocols. Two fieldbuses with identical Layer 1 and 2 (for example, DeviceNet and CANopen on CAN) are not interoperable at Layer 7.
- Layer 7 interoperability requires agreement on services and the data model, not just on cabling and framing.

#### Example: CANopen Segmented Transfer as a Transport Function

CAN frames carry at most 8 data bytes (classic CAN). An SDO transfer of a larger object is therefore split by the application layer itself:

- **Expedited transfer:** up to 4 data bytes fit in the initiating frame.
- **Segmented transfer:** an initiate frame is followed by segments carrying up to 7 data bytes each, with a toggle bit to detect duplicated or lost segments.

This is the Transport layer's segmentation and sequencing, implemented inside Layer 7.

### The User Layer

Many fieldbus architectures describe a further element above Layer 7, often called the **user layer** or **device profile layer**. It is outside the OSI layering but part of how products are defined. It standardizes:

- **Device profiles:** shared behavior for a device class, such as drive profiles (for example, CiA 402 for CANopen drives, PROFIdrive for PROFIBUS and PROFINET) and PA profiles for process instruments.
- **Function blocks:** standard control building blocks (FOUNDATION Fieldbus).
- **Device descriptions:** machine-readable files (GSD, EDS, DD, or EDD) used by engineering tools to configure devices.

Exact terminology varies by fieldbus and by standards body.

### Service Primitives in the Reduced Stack

Services between layers are specified with four abstract primitives: **request** (user to provider), **indication** (provider to remote user), **response** (remote user to provider), and **confirm** (provider to originating user). A confirmed service uses all four, and an unconfirmed service uses request and indication only. IEC 61158 service specifications use this notation.

```mermaid
sequenceDiagram
    participant UA as Master application (L7)
    participant DA as Master data link (L2)
    participant DB as Slave data link (L2)
    participant UB as Slave application (L7)
    UA->>DA: Request (read parameter)
    DA->>DB: Frame with CRC over the physical medium (L1)
    DB->>UB: Indication
    UB->>DB: Response (parameter value)
    DB->>DA: Reply frame with CRC (L1)
    DA->>UA: Confirm (value or error)
```

### Standards Landscape

| Standard | Content |
| --- | --- |
| IEC 61158-1 | Overview and guidance for the fieldbus series |
| IEC 61158-2 | Physical layer specification and service definition |
| IEC 61158-3 / -4 | Data link layer service definition / protocol specification |
| IEC 61158-5 / -6 | Application layer service definition / protocol specification |
| IEC 61784-1 | Communication profile families (CPF) selecting protocol types for fieldbuses |
| IEC 61784-2 | Additional profiles for real-time Ethernet |
| IEC 61784-3 | Functional safety communication profiles |
| IEC 60870-5 | Telecontrol protocols using a reduced three-layer architecture |
| IEC 62439 | Network redundancy (MRP, PRP, HSR) used with Ethernet-based fieldbuses |

IEC 61158 specifies multiple "types" of each layer (types 1 to 24 or so across the layers). A communication profile family in IEC 61784 selects the combination of types that makes up a real, interoperable fieldbus. Which exact types a given product implements is documented by the profile and vendor.

### Protocol Layer Coverage

| Protocol | Layer 1 | Layer 2 | Layer 7 |
| --- | --- | --- | --- |
| Modbus serial (RTU/ASCII) | RS-232, RS-485 | Modbus serial line: address, CRC or LRC, framing | Modbus application protocol (function codes) |
| PROFIBUS DP | RS-485 or fiber | FDL: token plus master/slave, SD frames | DP-V0, V1, V2 services |
| PROFIBUS PA | MBP, 31.25 kbit/s | FDL | DP-V1 services plus PA device profile |
| FOUNDATION Fieldbus H1 | MBP, 31.25 kbit/s | DLL with Link Active Scheduler | Fieldbus Access Sublayer and Fieldbus Message Specification; function blocks above |
| CANopen | ISO 11898-2 | ISO 11898-1 CAN frame and arbitration | CiA 301: NMT, SDO, PDO, SYNC, EMCY |
| DeviceNet | CAN physical | CAN | CIP |
| HART | 4 to 20 mA plus FSK | HART frame, master/slave | Universal, common-practice, and device-specific commands |
| AS-Interface | Two-wire power and data | Master call, slave response, cyclic polling | Slave profiles |
| IO-Link | Three-wire | IO-Link frame | Process data and ISDU parameters |
| INTERBUS | RS-485 ring | Summation frame (shift-register ring) | Process data plus PCP (Peripherals Communication Protocol) |
| PROFINET RT | Ethernet | Ethernet, EtherType 0x8892 | PROFINET IO services |
| EtherCAT (native) | Ethernet PHY | EtherType 0x88A4, on-the-fly processing | Mailbox protocols (CoE, FoE, EoE) and process data |
| Ethernet POWERLINK | Ethernet | EtherType 0x88AB, time-slot cycle | POWERLINK application layer, CANopen-based object model |
| SERCOS III | Ethernet | EtherType 0x88CD | SERCOS IDN-based services |
| IEC 61850 GOOSE and SV | Ethernet | EtherType 0x88B8 and 0x88BA, multicast | GOOSE and Sampled Value encoding |

Behavior and layer boundaries vary by implementation, and some of these protocols use IP-based services for configuration while keeping cyclic data on the reduced stack.

### Worked Example: Modbus RTU Across the Three Layers

A master reads 2 holding registers starting at address 0 from unit 1.

| Layer | Content | Bytes |
| --- | --- | --- |
| 7: Application (PDU) | Function code 0x03, start address 0x0000, quantity 0x0002 | 03 00 00 00 02 |
| 2: Data Link (frame) | Unit address 0x01 in front, 16-bit CRC appended (low byte first) | 01 + PDU + C4 0B |
| 1: Physical | Each byte sent as a 11-bit character (start, 8 data, parity, stop) on RS-485 | 8 bytes × 11 bits = 88 bits |

```mermaid
flowchart LR
    A["L7: PDU = FC + address + quantity (5 bytes)"] --> B["L2: ADU = unit address + PDU + CRC16 (8 bytes)"]
    B --> C["L1: 8 characters x 11 bits on RS-485"]
    C --> D["Receiver: silent interval ends frame, CRC check, then PDU delivered to L7"]
```

**Example**

```python
import struct


def crc16_modbus(data: bytes) -> int:
    """Layer 2: CRC-16 (polynomial 0xA001 reflected, initial value 0xFFFF)."""
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


def build_request(unit, start, qty):
    pdu = struct.pack(">BHH", 0x03, start, qty)          # Layer 7
    adu = bytes([unit]) + pdu                             # Layer 2: address
    return adu + struct.pack("<H", crc16_modbus(adu))    # Layer 2: CRC, low byte first


def build_response(unit, regs):
    pdu = bytes([0x03, 2 * len(regs)]) + struct.pack(f">{len(regs)}H", *regs)
    adu = bytes([unit]) + pdu
    return adu + struct.pack("<H", crc16_modbus(adu))


def crc_ok(frame: bytes) -> bool:
    """A frame with its CRC appended yields a CRC of zero."""
    return crc16_modbus(frame) == 0


def frame_time_us(frame, baud, bits_per_char=11):
    """Layer 1: serialization time of a UART-framed message."""
    return len(frame) * bits_per_char / baud * 1e6


req = build_request(1, 0, 2)
rsp = build_response(1, [10, 20])
print("Request :", req.hex(" "), "| CRC ok:", crc_ok(req))
print("Response:", rsp.hex(" "), "| CRC ok:", crc_ok(rsp))

for baud in (9600, 19200, 115200):
    print(f"{baud:>6} baud: request {frame_time_us(req, baud):.0f} us, "
          f"response {frame_time_us(rsp, baud):.0f} us")

corrupted = bytearray(rsp)
corrupted[4] ^= 0x01
print("Corrupted frame CRC ok:", crc_ok(bytes(corrupted)))
```

**Output**



```
Request : 01 03 00 00 00 02 c4 0b | CRC ok: True
Response: 01 03 04 00 0a 00 14 da 3e | CRC ok: True
  9600 baud: request 9167 us, response 10312 us
 19200 baud: request 4583 us, response 5156 us
115200 baud: request 764 us, response 859 us
Corrupted frame CRC ok: False
```

Frame delimiting in Modbus RTU relies on a silent interval of at least 3.5 character times (about 2 ms at 19200 baud), and the specification fixes it at 1.75 ms for rates above 19200. Slave turnaround time and these gaps add to the figures above and vary by device.

### Timing Analysis

#### Cycle Time of a Polled Segment

For a master that polls $N$ slaves in sequence, the cycle time is approximately:

$$T_{cycle} = \sum_{i=1}^{N}\left(T_{req,i} + T_{resp,i} + T_{overhead,i}\right)$$

where $T_{overhead,i}$ covers synchronization time, slave turnaround, and idle gaps.

**Example (illustrative, PROFIBUS DP at 1.5 Mbit/s):** each slave exchanges 2 bytes in each direction. An SD2 frame has 9 overhead characters, so each frame is 11 characters of 11 bits, or 121 bits:

$$t_{bit} = \frac{1}{1.5 \times 10^{6}} \approx 0.667\ \mu s \qquad t_{frame} = 121 \times 0.667 \approx 80.7\ \mu s$$

Assuming 100 bit-times per transaction for synchronization, slave response delay, and idle time (an assumption, since actual values are device and configuration dependent):

$$T_{slave} = \frac{121 + 121 + 100}{1.5 \times 10^{6}} = 228\ \mu s$$



$$T_{cycle} \approx 10 \times 228\ \mu s = 2.28\ ms$$

This ignores token handling, acyclic traffic, and diagnostics, so real cycle times are longer.

#### CAN Frame Time

A classic CAN data frame with an 11-bit identifier and $n$ data bytes occupies, nominally, including a 3-bit interframe space:

$$L_{bits} = 47 + 8n$$

Bit stuffing can add up to $\left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor$ bits in the worst case. For $n = 2$ at 500 kbit/s:

$$t_{nominal} = \frac{63}{500 \times 10^{3}} = 126\ \mu s \qquad t_{worst} = \frac{63 + 12}{500 \times 10^{3}} = 150\ \mu s$$

**Key Points**

- Cycle time depends on overhead and turnaround as much as on raw bit rate, so timing must be calculated and then verified by measurement.
- Fewer layers mean fewer per-message processing steps, which reduces both delay and jitter in the device.

### Real-Time Ethernet and the Reduced Model

Ethernet-based industrial protocols apply the same idea on a faster medium. They keep the standard Ethernet PHY and MAC (Layers 1 and 2) and place their own application layer on top, often bypassing the IP and TCP/UDP layers for cyclic data.

| Approach | Reduced-stack behavior | Examples |
| --- | --- | --- |
| Direct EtherType mapping with priority tagging | Cyclic data in Ethernet frames, no IP | PROFINET RT, IEC 61850 GOOSE |
| Time-slotted cycle | Master schedules slots for each node | Ethernet POWERLINK, SERCOS III, PROFINET IRT |
| On-the-fly summation frame | One frame passes through all nodes, each reads and inserts data | EtherCAT |
| Hybrid | Reduced stack for cyclic data, full TCP/IP for configuration, diagnostics, and web services | PROFINET, EtherCAT with Ethernet over EtherCAT |

Frame aggregation solves the per-message overhead problem for Ethernet, because many devices' data share one frame header. For example, EtherCAT's summation frame carries many nodes' data in a single Ethernet frame.

**Key Points**

- Skipping Layers 3 and 4 trades routability for latency and jitter. These frames stop at the first router.
- Many real-time Ethernet protocols also offer routable variants (for example, R-GOOSE in IEC 61850-90-5, or EtherCAT encapsulated in UDP), with different timing characteristics.
- Time-Sensitive Networking (IEEE 802.1) adds time synchronization, scheduled traffic, and seamless redundancy at Layer 2 so reduced-stack and IP traffic can share one network.

### Integration Through Gateways

Because the reduced stack has no Network layer, a fieldbus segment cannot be routed to an IP network. A **gateway** (or protocol converter) terminates the fieldbus stack on one side and presents the data through another protocol on the other.

```mermaid
flowchart LR
    subgraph Seg["Fieldbus segment (L1, L2, L7 only)"]
        S1["Slave 1"]
        S2["Slave 2"]
        S3["Slave 3"]
    end
    M["Fieldbus master"] --- S1
    M --- S2
    M --- S3
    M --> G["Gateway: L7 mapping of registers, types, units, scaling, quality"]
    G --> N["IP network: OPC UA, MQTT, Modbus TCP"]
    N --> H["SCADA, historian, cloud"]
```

A gateway operates at Layer 7 and must map:

- **Data types and byte or word order** (endianness differs between protocols, and Modbus does not standardize how 32-bit values span two registers).
- **Units and scaling** (raw counts versus engineering units).
- **Quality and status information** (whether a value is valid, stale, or from a faulted device).
- **Timing** (polling cadence versus event-driven updates).

### Advantages and Limitations

| Aspect | Advantages | Limitations |
| --- | --- | --- |
| Performance | Low per-message overhead, short and predictable cycles | Throughput limited by segment bit rate |
| Device cost | Small code and memory footprint, simple ASICs | Fewer standard facilities (no built-in routing or global addressing) |
| Determinism | Master or scheduler control over access | Determinism is lost if the segment is bridged through non-deterministic networks |
| Topology | Simple bus, line, or ring | Segment size, node count, and cable length limits |
| Interoperability | Vendor-neutral profiles for each protocol | Different Layer 7 per protocol, so mixed networks need gateways |
| Security | Isolated segments are harder to reach | Typically no authentication or encryption in the protocol |

### Security and Safety Considerations

- **Limited native security:** Many reduced-stack protocols (Modbus serial, PROFIBUS, HART, CANopen) provide no authentication or encryption. Anyone with physical access to the bus can read or inject frames.
- **Protection by segmentation:** Security relies on physical access control, isolated segments, and carefully controlled gateways. Under IEC 62443, a fieldbus segment is typically a *zone*, and the gateway or firewall is the *conduit*.
- **Gateway hardening:** Gateways expose the segment to IP networks, so they need access control, minimal enabled services, and logging.
- **Functional safety:** The error detection of Layer 2 is not sufficient for safety integrity levels. Safety protocols (for example, PROFIsafe, CIP Safety, Fail Safe over EtherCAT) add their own sequence numbers, timeouts, and CRCs above Layer 7 using a *black channel* approach, where the underlying fieldbus is treated as untrusted. They are specified in IEC 61784-3 profiles.

### Troubleshooting by Layer

```mermaid
flowchart TD
    S["Symptom: device not communicating"] --> P{"L1: signal levels, termination, baud rate, shield OK?"}
    P -- No --> F1["Fix cabling, termination, grounding, baud rate, power"]
    P -- Yes --> D{"L2: station address unique, frame and CRC errors low, token and polling healthy?"}
    D -- No --> F2["Fix address conflicts, check error counters, bus load, retries"]
    D -- Yes --> A{"L7: configuration, mapping, and data types match?"}
    A -- No --> F3["Check device description, parameters, PDO or register mapping, byte order"]
    A -- Yes --> OK["Issue is in application logic or device behavior"]
```

| Symptom | Likely layer | Typical checks |
| --- | --- | --- |
| No signal, intermittent loss, noise bursts | 1 | Termination, shielding, cable length, bias, connectors, supply |
| CRC or parity errors, lost tokens, duplicate addresses, bus-off state | 2 | Error counters, baud rate on every node, station address uniqueness, bus load |
| Device present but wrong values, parameter faults, configuration mismatch | 7 | GSD, EDS, or DD version, process data mapping, scaling, endianness |
| Modbus exception code 0x02 (Illegal Data Address) | 7 | Register map of the device |
| Slave responds too slowly | 2 / 7 | Master timeout and retry settings, slave turnaround, polling order |

Useful tools include an oscilloscope or bus signal analyzer for Layer 1, protocol analyzers or bus monitors for Layer 2 and Layer 7, and the fieldbus master's diagnostic buffers. Tool capabilities and output vary by protocol and vendor.

### Design Guidelines

1. **Choose protocols by layer coverage.** A reduced-stack protocol cannot cross a router, so plan the gateway at the segment boundary.
2. **Keep Layer 1 clean.** Follow the termination, topology, grounding, and cable specifications for the chosen protocol and bit rate.
3. **Budget cycle times analytically.** Calculate frame times, turnaround, and scheduler overhead, then confirm by measurement.
4. **Match bit rate to segment length.** Reduce the bit rate before extending a segment beyond the specified distance.
5. **Define data conventions at integration time.** Agree on byte order, word order, scaling, units, and quality flags before commissioning.
6. **Document every link.** Record medium, data link parameters, addresses, device descriptions, and application mapping per segment.
7. **Isolate and harden.** Place segments in zones, control access at gateways, and use safety protocols above the black channel where safety functions are required.
8. **Plan migration paths.** Where IP access is required, consider protocols with a reduced-stack cyclic channel and a TCP/IP side channel for configuration and diagnostics.

**Conclusion**

The Reduced Three Layer Fieldbus Model keeps only the Physical, Data Link, and Application layers of the OSI reference model, folding the necessary functions of the Network, Transport, Session, and Presentation layers into Layer 2 and Layer 7. This yields compact frames, short and predictable cycle times, and devices that are cheap to build, at the cost of routability and a standard transport service. Most traditional fieldbuses (PROFIBUS, Modbus serial, CANopen, DeviceNet, HART, FOUNDATION Fieldbus H1) follow this pattern, and real-time Ethernet protocols extend it to faster media by mapping directly onto Ethernet frames. Knowing which layers a protocol implements explains how it is addressed, whether it can be routed, where it needs a gateway, and how to design, secure, and troubleshoot it.

**Related Topics**

- OSI Seven Layer Model
- TCP/IP Model
- IEC 61158 Physical, Data Link, and Application Layer Types
- IEC 61784 Communication Profile Families
- Master/Slave, Token Passing, and Producer/Consumer Access Methods
- Cyclic and Acyclic Communication Services
- PROFIBUS DP and PA Protocol Architecture
- CANopen Object Dictionary, PDO, and SDO
- Real-Time Ethernet (PROFINET, EtherCAT, POWERLINK, SERCOS III)
- Time-Sensitive Networking (TSN) Standards
- Protocol Gateways and Data Mapping
- Functional Safety Communication and the Black Channel Principle
- IEC 62443 Zones and Conduits