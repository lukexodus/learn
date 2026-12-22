## CAN History and ISO 11898


### Overview

The Controller Area Network (CAN) is a serial, message-oriented, multi-master communication protocol designed for robust real-time communication between electronic control units (ECUs) and other embedded devices over a shared two-wire differential bus. It was developed in the 1980s for road vehicles, where the growth of electronic control systems was multiplying point-to-point wiring, and it has since spread into industrial automation, machinery, medical equipment, building systems, rail, marine, agricultural, and aerospace-adjacent applications.

CAN is standardized by the International Organization for Standardization (ISO) in the **ISO 11898** family. The family defines the data link layer and physical signalling of classical CAN and CAN FD, and several physical-layer variants (high-speed, low-speed fault-tolerant, and others). Higher-layer protocols such as CANopen, DeviceNet, SAE J1939, ISOBUS, and NMEA 2000 are built on top of the CAN data link and are specified separately.

**Key Points**

- CAN was originated by Robert Bosch GmbH, with the first specification (CAN 1.0) presented in 1986 and the CAN 2.0 specification (parts A and B) published in 1991.
- The ISO 11898 family formalizes CAN. The original ISO 11898 (1993) covered data link and high-speed physical layers. The standard was later restructured into multiple parts.
- CAN uses non-destructive, bitwise arbitration, so the highest-priority message wins the bus without losing time or data.
- Differential signalling, bit stuffing, CRC, acknowledgement, and error confinement give CAN strong robustness in electrically noisy environments.
- Part numbers, publication years, and clause contents below should be confirmed against the current ISO catalogue, because ISO revises and withdraws editions over time.

### Historical Background

#### Motivation: The Wiring Problem

By the early 1980s, vehicles were adding electronic systems such as engine management, anti-lock braking, transmission control, and body electronics. Connecting each pair of devices with a dedicated wire produced heavy, costly, failure-prone harnesses. Several systems also needed to share the same sensor data, such as vehicle speed or engine RPM. A shared serial bus offered fewer wires and data sharing, but the existing serial networks of the time did not meet automotive requirements for real-time behaviour, noise immunity, and low cost.

#### Timeline

| Year | Event |
| --- | --- |
| 1983 | Bosch begins investigating a vehicle network concept; engineers (including Uwe Kiencke) start development work |
| 1986 | CAN protocol officially introduced at the Society of Automotive Engineers (SAE) congress in Detroit |
| 1987 | Intel and Philips Semiconductors deliver the first CAN controller chips (the Intel 82526 and the Philips 82C200) |
| 1991 | Bosch publishes CAN Specification 2.0 (Part A: 11-bit identifiers; Part B: 29-bit identifiers) |
| 1991 | First production vehicle to use CAN is generally reported to be the Mercedes-Benz W140 S-Class, as a multiplex wiring system |
| 1993 | ISO publishes ISO 11898 (CAN data link layer and high-speed physical layer) |
| 1994 | CAN in Automation (CiA), a non-profit user and manufacturer group, is founded; the first international CAN Conference is held |
| 1995 | ISO 11898 amended to include the extended (29-bit) identifier format |
| 1990s | CANopen, DeviceNet, and SAE J1939 emerge as higher-layer protocols for industrial and heavy-vehicle use |
| 2003 | ISO 11898 restructured into parts, with the data link layer and high-speed physical layer separated in ISO 11898-1 and ISO 11898-2 |
| 2004 | ISO 11898-3 (low-speed, fault-tolerant) published in the restructured family |
| 2012 | Bosch announces CAN FD (flexible data-rate); the CAN FD specification 1.0 is published |
| 2015 | ISO 11898-1:2015 published, incorporating CAN FD |
| 2016 | ISO 11898-2:2016 published, covering high-speed physical layer and wake-up functions |
| 2018 | CiA and partners advance CAN XL development; the CAN XL specification work is carried out by CiA |
| 2020s | CAN XL (CiA 610 series) and ISO 11898-1 amendments to include CAN XL are progressing through standardization [Inference: confirm current ISO publication status] |

Dates for individual events vary slightly between sources, and the table reflects commonly cited dates.

#### Why CAN Succeeded

1. **Low cost:** controllers were inexpensive and quickly integrated into microcontrollers.
2. **Deterministic priority access:** safety-relevant messages can be given low identifiers (high priority).
3. **Robustness:** differential signalling and strong error detection suit noisy electrical environments.
4. **Broadcast model:** all nodes receive all frames, and acceptance filtering selects relevant messages.
5. **Multi-vendor ecosystem:** an open specification and ISO standardization promoted interoperability.
6. **Scalability across domains:** the same data link works in cars, trucks, machines, and instruments.

### The ISO 11898 Family

#### Parts and Scope

| Part | Title (short) | Scope | Notes |
| --- | --- | --- | --- |
| ISO 11898-1 | Data link layer and physical signalling | Frame formats, arbitration, error handling, bit timing, classical CAN and CAN FD | Edition 2015 includes CAN FD; later amendments address CAN XL [Inference] |
| ISO 11898-2 | High-speed medium access unit (HS-PMA) | Differential bus at up to 1 Mbit/s for classical CAN; higher rates for CAN FD in practice; also covers low-power mode and selective wake-up | Most widely deployed physical layer |
| ISO 11898-3 | Low-speed, fault-tolerant medium dependent interface | Up to 125 kbit/s, bus continues to operate with a single-wire fault | Used in some automotive body-electronics domains |
| ISO 11898-4 | Time-triggered communication (TTCAN) | Time-triggered extension for deterministic scheduling | Limited adoption |
| ISO 11898-5 | High-speed MAU with low-power mode | Earlier part, later merged into -2 | Withdrawn or merged in restructured family [Inference] |
| ISO 11898-6 | High-speed MAU with selective wake-up | Earlier part, later merged into -2 | Withdrawn or merged in restructured family [Inference] |

The ISO 11898 numbering and part structure have changed over time, and some parts have been consolidated or withdrawn. Always consult the current ISO catalogue for the in-force edition of each part.

#### Related (Non-ISO 11898) Standards and Specifications

| Document | Role |
| --- | --- |
| ISO 11992 | CAN-based interface between towing and towed vehicles (trucks and trailers) |
| ISO 15765 | Diagnostics over CAN (transport protocol, diagnostic services such as UDS carriage) |
| ISO 11783 (ISOBUS) | CAN-based networking for agricultural and forestry equipment |
| SAE J1939 | CAN-based higher-layer protocol for heavy-duty vehicles |
| CiA 301 (CANopen) | Application layer and communication profile (also EN 50325-4) |
| ISO 11519-2 | Earlier low-speed CAN standard, superseded by ISO 11898-3 |
| Bosch CAN 2.0 / CAN FD specifications | Original vendor specifications, later aligned with ISO 11898-1 |
| CiA 601 series | CiA specifications covering CAN FD node and system design recommendations |
| CiA 610 series | CAN XL specifications |

#### Mapping to the OSI Model

CAN covers the lower two OSI layers, and everything above is protocol specific.

```mermaid
flowchart TD
    A["Application layers: CANopen, DeviceNet, J1939, ISOBUS, NMEA 2000, UDS"] --> B["Data link layer: ISO 11898-1 (LLC and MAC)"]
    B --> C["Physical signalling: ISO 11898-1 (bit encoding, timing, synchronization)"]
    C --> D["Physical medium attachment: ISO 11898-2 (HS) or ISO 11898-3 (LS fault tolerant)"]
    D --> E["Medium: twisted pair cable, connectors, termination"]
```

Within the data link layer, ISO 11898-1 distinguishes:

- **Logical Link Control (LLC):** acceptance filtering, overload notification, recovery management.
- **Medium Access Control (MAC):** data encapsulation and decapsulation, frame coding (stuffing), medium access management (arbitration), error detection, error signalling, acknowledgement, and serialization.

### Core CAN Concepts

#### Multi-Master, Message-Oriented Communication

CAN has no master node and no node addresses in the usual sense. Each frame carries an **identifier** that names the content of the message (for example, "engine speed") rather than the destination. Any node may start transmission when the bus is idle. All nodes receive every frame, and each node uses its acceptance filter to decide whether to process it.

#### Dominant and Recessive Bits

The bus has two logical states:

| Logical state | Typical meaning | Electrical behaviour |
| --- | --- | --- |
| Dominant (0) | Overrides recessive | Transceivers actively drive the bus |
| Recessive (1) | Bus idle level | Transceivers release the bus; termination resistors return it to rest |

If any node transmits a dominant bit, the bus is dominant. This wired-AND behaviour underpins arbitration.

#### Non-Destructive Bitwise Arbitration

When two or more nodes start at the same time, each transmits its identifier bit by bit while monitoring the bus. A node that sends a recessive bit but reads a dominant bit has lost arbitration and immediately becomes a receiver. The node with the numerically lowest identifier wins. The winner continues without any corruption or delay, and the losers automatically retry when the bus becomes free.

```mermaid
sequenceDiagram
    participant A as Node A, ID 0x120
    participant B as Node B, ID 0x0F0
    participant Bus as CAN bus
    A->>Bus: Start of frame, ID bits MSB first
    B->>Bus: Start of frame, ID bits MSB first
    Note over A,B: Identical bits until bit where A sends recessive and B sends dominant
    Bus-->>A: Reads dominant, A loses arbitration
    A->>A: Switches to receive mode
    B->>Bus: Continues transmitting frame
    Bus-->>A: Frame from B received
    A->>Bus: Retries after bus idle
```

**Example**

Compare 11-bit identifiers 0x120 and 0x0F0:

| Bit position (MSB first) | 0x120 = 001 0010 0000 | 0x0F0 = 000 1111 0000 |
| --- | --- | --- |
| Bits 10, 9 | 0, 0 | 0, 0 |
| Bit 8 | 1 (recessive) | 0 (dominant) |

At bit 8, node A sends recessive while node B sends dominant. The bus reads dominant, so A detects the mismatch and stops. 0x0F0 (240 decimal) is lower than 0x120 (288 decimal), so it has higher priority.

#### Priority and Bus Load

Priority equals identifier value, so identifiers are assigned deliberately. A system designer typically gives low identifiers to safety-critical or time-critical messages. A single identifier must never be transmitted by two nodes simultaneously with different data, because the arbitration phase cannot resolve such a conflict.

### Classical CAN Frame Formats

#### Base Frame (11-bit Identifier, CAN 2.0A)

| Field | Length (bits) | Function |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Dominant bit, synchronizes nodes |
| Identifier | 11 | Message name and priority |
| RTR | 1 | Remote Transmission Request (dominant for data frame) |
| IDE | 1 | Identifier Extension (dominant for base frame) |
| r0 | 1 | Reserved |
| DLC | 4 | Data length code, 0 to 8 bytes (values above 8 mean 8 in classical CAN) |
| Data | 0 to 64 | Payload |
| CRC | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Transmitter sends recessive; receivers that got the frame correctly overwrite with dominant |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | Seven recessive bits |
| IFS (Intermission) | 3 | Minimum gap before the next frame |

#### Extended Frame (29-bit Identifier, CAN 2.0B)

The extended format splits the identifier into a base ID (11 bits) and an extension (18 bits), joined by the SRR (Substitute Remote Request, recessive) and IDE (recessive) bits. This lets 11-bit and 29-bit frames coexist on the same bus, with base frames winning arbitration over extended frames that share the same first 11 bits.

#### Frame Types

| Frame | Purpose |
| --- | --- |
| Data frame | Carries up to 8 bytes (classical CAN) |
| Remote frame | Requests transmission of a data frame with the same identifier (rarely used in modern designs) |
| Error frame | Signals a detected error; consists of an error flag and delimiter |
| Overload frame | Requests extra delay between frames |

#### Frame Length and Worst-Case Timing

Bit stuffing inserts a complementary bit after five consecutive bits of the same polarity, so that edges occur often enough for resynchronization. For a base data frame with $n$ data bytes, the number of bits before stuffing in the stuffed region is $34+8n$, and the total frame length including non-stuffed fields is $44+8n$. The worst-case stuffed length (a commonly cited bound) is:

$$L_{max}=8n+44+\left\lfloor\frac{34+8n-1}{4}\right\rfloor$$

For $n=8$:

$$L_{max}=64+44+\left\lfloor\frac{97}{4}\right\rfloor=108+24=132\ \text{bits}$$

At 500 kbit/s, bit time is $2\ \mu s$, so the worst-case transmission time of an 8-byte base frame is:

$$t_{frame}=132\times2\ \mu s=264\ \mu s$$

Without stuffing the frame would be 108 bits, which is 216 µs at 500 kbit/s. Intermission time is additional.

**Output**

A short script that reproduces the figures:

```python
def worst_case_bits(n_bytes: int, extended: bool = False) -> int:
    if extended:
        stuffed_region = 54 + 8 * n_bytes
        total_unstuffed = 64 + 8 * n_bytes
    else:
        stuffed_region = 34 + 8 * n_bytes
        total_unstuffed = 44 + 8 * n_bytes
    return total_unstuffed + (stuffed_region - 1) // 4

for ext in (False, True):
    for n in (0, 8):
        bits = worst_case_bits(n, ext)
        t_us = bits * 2  # 500 kbit/s -> 2 us per bit
        print(f"{'ext' if ext else 'base'} n={n}: {bits} bits, {t_us} us at 500 kbit/s")
```



```
base n=0: 55 bits, 110 us at 500 kbit/s
base n=8: 132 bits, 264 us at 500 kbit/s
ext n=0: 80 bits, 160 us at 500 kbit/s
ext n=8: 160 bits, 320 us at 500 kbit/s
```

Frame-size formulas are widely cited design bounds from the CAN literature. Controllers differ in how intermission and overload handling affect the effective bus time.

### Error Detection and Confinement

#### Five Error Detection Mechanisms

| Mechanism | Detects |
| --- | --- |
| Bit monitoring | A transmitter reads back a different bit than it sent (outside arbitration and the ACK slot) |
| Bit stuffing check | Six consecutive bits of the same polarity |
| Frame (form) check | Fixed-format fields (delimiters, EOF) with illegal values |
| ACK check | No receiver acknowledged the frame |
| CRC check | Mismatch between the computed and received 15-bit CRC |

The 15-bit CRC uses the generator polynomial $x^{15}+x^{14}+x^{10}+x^8+x^7+x^4+x^3+1$ (0x4599), with a Hamming distance of 6 over the relevant frame length, so that up to 5 randomly distributed bit errors in the protected region are detected.

#### Error Counters and Node States

Each controller maintains a Transmit Error Counter (TEC) and a Receive Error Counter (REC):

| State | Condition | Behaviour |
| --- | --- | --- |
| Error active | TEC and REC both below 128 | Node participates normally and sends active (dominant) error flags |
| Error passive | TEC or REC at or above 128 (and TEC below 256) | Sends passive (recessive) error flags and must wait an extra 8 bit times (suspend transmission) after its own transmissions |
| Bus off | TEC above 255 | Node disconnects from the bus and must recover through a defined procedure (for example, 128 occurrences of 11 consecutive recessive bits) |

Counter increments and decrements follow a fixed rule set. In simplified form, a transmit error adds 8 to the TEC, a successful transmission subtracts 1, and a receive error adds 1 to the REC. Error confinement keeps a faulty node from permanently disturbing the bus.

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC or REC at least 128
    ErrorPassive --> ErrorActive: TEC and REC at most 127
    ErrorPassive --> BusOff: TEC above 255
    BusOff --> ErrorActive: Recovery sequence completed
```

### Bit Timing and Synchronization

Each nominal bit time is divided into time quanta ($t_q$) and four segments:

| Segment | Function |
| --- | --- |
| Sync_Seg | Expected position of the bit edge (1 $t_q$) |
| Prop_Seg | Compensates physical propagation delay (round trip through bus and transceivers) |
| Phase_Seg1 | Can be lengthened during resynchronization |
| Phase_Seg2 | Can be shortened during resynchronization |

The sample point sits at the end of Phase_Seg1. A common recommendation is a sample point between about 75% and 87.5% of the bit time, with the exact value depending on bus length and the bit rate profile in use.

$$t_{bit}=t_q\,(1+N_{Prop}+N_{PS1}+N_{PS2}),\qquad t_q=\frac{BRP}{f_{clk}}$$

where $BRP$ is the baud rate prescaler and $f_{clk}$ is the controller clock.

**Example**

Configure 500 kbit/s with an 80 MHz clock, 16 time quanta per bit, and an 87.5% sample point:

- $t_{bit}=2\ \mu s$, so $t_q=2\ \mu s/16=125\ \text{ns}$.
- $BRP=t_q\times f_{clk}=125\ \text{ns}\times80\ \text{MHz}=10$.
- Sample point after 14 $t_q$ gives 87.5%, so Sync_Seg + Prop_Seg + Phase_Seg1 = 14 and Phase_Seg2 = 2.
- One valid split is Sync_Seg 1, Prop_Seg 7, Phase_Seg1 6, Phase_Seg2 2, with Synchronization Jump Width of 1 or 2.

Resynchronization happens on every recessive-to-dominant edge. Hard synchronization occurs on the start of frame edge, and resynchronization adjusts the phase segments within the Synchronization Jump Width during the frame.

#### Bit Rate Versus Bus Length

The propagation delay requirement ties maximum bus length to bit rate. Typical, commonly cited approximate figures for high-speed CAN on suitable twisted-pair cable are:

| Bit rate | Approximate maximum bus length |
| --- | --- |
| 1 Mbit/s | about 40 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 10 kbit/s | about 5000 m |

These values are guidelines. Actual limits depend on cable propagation delay, transceiver delay, node count, stub lengths, and the sample point settings.

### ISO 11898-2: High-Speed Physical Layer

#### Signalling

ISO 11898-2 defines a differential bus with two lines, CAN_H and CAN_L.

| State | CAN_H | CAN_L | Differential voltage $V_{diff}=V_{CANH}-V_{CANL}$ |
| --- | --- | --- | --- |
| Recessive | about 2.5 V | about 2.5 V | about 0 V (below 0.5 V is read as recessive) |
| Dominant | about 3.5 V | about 1.5 V | about 2 V (above 0.9 V is read as dominant) |

The receiver input thresholds are typically 0.5 V to 0.9 V differential, with the common-mode range of -12 V to +12 V for many transceivers in the 2016 edition [Inference: check the transceiver datasheet and the current edition for the exact range].

#### Bus Topology and Termination

```mermaid
flowchart LR
    T1["120 ohm terminator"] --- N1["Node 1"]
    N1 --- N2["Node 2"]
    N2 --- N3["Node 3"]
    N3 --- N4["Node n"]
    N4 --- T2["120 ohm terminator"]
```

- A linear bus (line) topology with a **120 Ω resistor at each end**.
- The characteristic impedance of the cable is nominally 120 Ω, so the bus sees a matched terminated line.
- Stubs (drop lines) to nodes should be as short as possible, with typical recommendations of a few tens of centimetres at 1 Mbit/s.
- With both terminators in parallel, an unpowered bus should measure about 60 Ω between CAN_H and CAN_L, a quick field check for the two terminators.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img">
<title>CAN Differential Signalling Levels (svg_diagram)</title>
<rect x="0" y="0" width="800" height="380" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">CAN Differential Signalling Levels (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="320" stroke="#333333" stroke-width="2" />
<line x1="70" y1="320" x2="740" y2="320" stroke="#333333" stroke-width="2" />
<text x="30" y="60" font-family="Arial, sans-serif" font-size="11" fill="#333333">3.5 V</text>
<text x="30" y="125" font-family="Arial, sans-serif" font-size="11" fill="#333333">2.5 V</text>
<text x="30" y="190" font-family="Arial, sans-serif" font-size="11" fill="#333333">1.5 V</text>
<line x1="65" y1="56" x2="740" y2="56" stroke="#dddddd" stroke-width="1" />
<line x1="65" y1="121" x2="740" y2="121" stroke="#dddddd" stroke-width="1" />
<line x1="65" y1="186" x2="740" y2="186" stroke="#dddddd" stroke-width="1" />
<polyline points="70,121 200,121 200,56 340,56 340,121 480,121 480,56 560,56 560,121 740,121" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="70,121 200,121 200,186 340,186 340,121 480,121 480,186 560,186 560,121 740,121" fill="none" stroke="#2e6db4" stroke-width="3" />
<text x="705" y="112" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">CAN_H</text>
<text x="705" y="140" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e6db4">CAN_L</text>
<rect x="70" y="335" width="130" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="135" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
<rect x="200" y="335" width="140" height="22" fill="#fdecea" stroke="#333333" />
<text x="270" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dominant (0)</text>
<rect x="340" y="335" width="140" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="410" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
<rect x="480" y="335" width="80" height="22" fill="#fdecea" stroke="#333333" />
<text x="520" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dominant (0)</text>
<rect x="560" y="335" width="180" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="650" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
</svg>

#### Cable and Connectors

- Shielded or unshielded twisted pair with nominal impedance of 120 Ω is typical. Shielded cable is common in industrial installations.
- Common connector conventions exist for specific higher-layer protocols (for example, DB9 per CiA 303-1, M12 for DeviceNet and CANopen, SAE J1939 deutsch connectors). These are defined by those protocols, not by ISO 11898-2 itself.

#### Low-Power and Selective Wake-Up

ISO 11898-2:2016 includes optional functions that were previously in parts 5 and 6:

- **Low-power mode:** the transceiver reduces current consumption while still able to detect a wake-up pattern on the bus.
- **Selective wake-up:** the transceiver filters wake-up frames by identifier and data so that only intended nodes are woken, reducing unnecessary power use in vehicles with partial networking.

### ISO 11898-3: Low-Speed, Fault-Tolerant Physical Layer

ISO 11898-3 specifies a physical layer for up to 125 kbit/s that keeps communicating after certain wiring faults.

| Property | ISO 11898-2 (high-speed) | ISO 11898-3 (low-speed fault-tolerant) |
| --- | --- | --- |
| Maximum bit rate | 1 Mbit/s (classical) | 125 kbit/s |
| Termination | Two 120 Ω at the ends | Distributed termination at each node |
| Topology | Linear bus | Bus, star, or mixed |
| Fault tolerance | Bus stops on open or short | Continues on a single wire open, short to ground, or short to supply (single-wire mode) |
| Typical use | Powertrain, chassis, industrial | Body and comfort electronics in some automotive systems |

When a single wire fails, the transceiver switches to a one-wire mode with reduced noise immunity, but communication continues. Specific voltage levels and termination values vary by transceiver and should be taken from the standard and datasheets.

### CAN FD and the ISO 11898-1:2015 Evolution

#### Motivation

Classical CAN is limited to 8 data bytes per frame and about 1 Mbit/s. Growing data volumes in vehicles (for example, ECU reprogramming and sensor data) led to **CAN FD (Flexible Data-rate)**, which retains arbitration but permits faster bit rates and longer payloads.

#### Key Differences From Classical CAN

| Aspect | Classical CAN | CAN FD |
| --- | --- | --- |
| Payload | 0 to 8 bytes | 0 to 64 bytes |
| Arbitration phase bit rate | Same as data | Nominal bit rate (unchanged) |
| Data phase bit rate | Same as arbitration | Optionally higher (for example, 2 to 8 Mbit/s in practice, depending on transceiver and topology) |
| New control bits | Not applicable | FDF (FD format), BRS (bit rate switch), ESI (error state indicator) |
| RTR frames | Supported | Not supported in FD frames |
| CRC | 15 bits | 17 bits (up to 16 data bytes) or 21 bits (more than 16 bytes), with fixed stuff bits |
| DLC mapping | Linear 0 to 8 | 0 to 8, then 12, 16, 20, 24, 32, 48, 64 bytes |

The DLC code to payload mapping for CAN FD:

| DLC | 0 to 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Bytes | 0 to 8 | 12 | 16 | 20 | 24 | 32 | 48 | 64 |

At a given data-phase rate, throughput improves in two ways: faster bits during the data phase and a larger payload per frame, which amortizes the overhead of the arbitration phase and control fields.

**Example**

A 64-byte CAN FD frame with a 500 kbit/s arbitration phase and a 2 Mbit/s data phase, approximating (ignoring stuff bits and some control-field details):

- Arbitration-phase bits (SOF, ID, control up to BRS): roughly 30 to 35 bits at 2 µs each, about 64 µs.
- Data-phase bits (data 512 bits, CRC about 25 including stuff counts, plus the remaining control bits): roughly 540 bits at 0.5 µs each, about 270 µs.
- Total of about 330 µs for 64 bytes, around 1.6 Mbit/s effective payload rate (about 6.2 times better than classical CAN at the same arbitration rate, where eight bytes of data take about 216 µs unstuffed).

These numbers are an estimate [Inference]; exact timing depends on stuffing, identifier format, and bit-rate configuration.

#### Physical Layer Implications of CAN FD

Higher data-phase rates need tighter signal integrity: controlled stubs, accurate termination, and transceivers that meet the CAN FD timing requirements (for example, symmetry of dominant and recessive bit times and loop delay limits). ISO 11898-2:2016 and CiA guidelines address transceivers suited to rates of 2 Mbit/s and beyond. Many implementations also use **Transmitter Delay Compensation (TDC)** so that the sample point in the data phase accounts for the transceiver loop delay.

#### Mixing Classical CAN and CAN FD

Classical CAN controllers cannot tolerate CAN FD frames on the same bus, as they will detect form errors. Classical-only nodes must be absent, or the bus must be operated in a mode where FD traffic is not sent. CAN FD controllers handle both formats, and some controllers support a "protocol exception" handling mode so that they ignore FD frames when not enabled for FD [Inference: protocol exception behaviour is implementation-specific].

### CAN XL (Emerging Extension)

CAN XL is the third-generation CAN data link, developed to close the gap between CAN FD and automotive Ethernet.

| Property | CAN FD | CAN XL |
| --- | --- | --- |
| Payload size | up to 64 bytes | 1 to 2048 bytes |
| Data-phase bit rate | typically up to 8 Mbit/s | targeted at 10 Mbit/s and above, with an optional signal-improvement mode on the physical layer |
| Arbitration | Same bitwise arbitration, 11-bit identifier plus additional fields | Same bitwise arbitration, with a priority ID, plus a separate acceptance field and virtual CAN network ID (VCID) |
| Protocol identification | Not available | Service data unit type (SDU type) field to label the payload content |
| Standardization | ISO 11898-1:2015 and later | CiA 610 series; ISO 11898-1 and -2 amendments in progress [Inference: confirm status] |

CAN XL keeps CAN's priority arbitration but adds features aimed at carrying higher-layer protocols such as Ethernet frames or IP tunnelling. Because it is newer, product availability and standardization status should be verified against current CiA and ISO publications.

### CAN in Industrial Automation

Although born in automotive, CAN is widespread in industrial networks, usually under a higher-layer protocol.

| Higher-layer protocol | Domain | Notes |
| --- | --- | --- |
| CANopen (CiA 301, EN 50325-4) | Machine control, motion, medical devices, lifts | Object dictionary, PDO and SDO services, NMT network management |
| DeviceNet (ODVA) | Factory automation I/O | Uses CAN with specific physical-layer and connector requirements; part of the CIP family |
| SAE J1939 and ISO 11783 (ISOBUS) | Heavy trucks, agriculture, construction | 29-bit identifiers with parameter group numbers |
| NMEA 2000 | Marine electronics | Based on J1939 concepts |
| CANaerospace, ARINC 825 | Avionics | Aerospace-specific profiles |
| ISO 15765 / UDS | Vehicle diagnostics | Transport protocol and diagnostic services |

Selection of a higher-layer protocol determines identifier allocation, node configuration, device profiles, and network management, none of which are defined by ISO 11898 itself.

### Design and Troubleshooting Guidance

#### Design Checklist

1. Choose a bit rate that meets throughput and bus-length needs, and use the sample-point settings recommended for the topology.
2. Use a linear bus with exactly two 120 Ω terminators, and keep stubs short.
3. Select transceivers appropriate to the standard edition and data rate (classical, CAN FD capable, wake-up capable).
4. Assign identifiers deliberately, with high-priority messages at low values, and avoid duplicate identifiers across nodes.
5. Estimate worst-case bus load and message latency, using schedulability analysis for hard real-time systems.
6. Provide ESD and surge protection and appropriate common-mode choking for noisy environments.
7. Plan for bus-off recovery behaviour and supervision at the application level.
8. Connect cable shields according to the system grounding concept (commonly with a defined single-point or controlled multi-point scheme).

#### Bus Load and Latency

Bus load is the fraction of time the bus is occupied:

$$U=\sum_{i}\frac{C_i}{T_i}$$

where $C_i$ is the transmission time of message $i$ (including stuffing worst case and intermission) and $T_i$ is its period. Many designs aim to keep average utilization well below 100% (a common guideline is 30 to 50% for event-heavy systems and below roughly 70% for strictly periodic ones, depending on the latency requirements) [Inference: guideline values vary by application and OEM].

The worst-case response time of a message under fixed-priority non-preemptive scheduling can be analyzed with the classical CAN schedulability analysis, which accounts for blocking by one lower-priority frame already in transmission, interference from higher-priority messages, and error recovery overhead.

#### Common Faults and Symptoms

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Bus off events | Wrong bit rate or sample point, short or open on bus, bad transceiver | Verify bit-timing configuration, measure waveforms |
| Resistance not near 60 Ω (powered off) | Missing or extra terminator, broken cable | Measure between CAN_H and CAN_L at the connector |
| Intermittent errors under load | Poor termination, long stubs, grounding issues | Inspect topology, measure with an oscilloscope |
| Errors only at high bit rate | Excessive propagation delay or reflections | Reduce bit rate, shorten bus, review stub lengths |
| Error frames from a single node | Faulty controller, clock tolerance, or cable fault at that node | Isolate the node and test separately |
| CAN FD frames cause errors | Classical-only node on the bus | Check controller capabilities across all nodes |
| Dominant-stuck bus | Transceiver fault or short | Disconnect nodes one at a time to find the culprit |

### Standardization and Ecosystem Summary

- **Bosch** originated the protocol and holds the licensing of the original CAN and CAN FD specifications (the CAN protocol licensing for chip implementations was historically managed by Bosch).
- **ISO TC 22/SC 31** (Road vehicles, data communication) is the committee responsible for ISO 11898 [Inference: confirm committee assignment in the current ISO catalogue].
- **CAN in Automation (CiA)** is the international user and manufacturer group, developing CANopen, CAN FD guidelines, and CAN XL specifications.
- **SAE, ODVA, ISO (agricultural), and NMEA** maintain higher-layer protocols that build on CAN.
- Conformance testing against ISO 16845 (conformance test plan for the CAN data link layer) and ISO 16845-2 (physical-layer and transceiver testing is covered under related transceiver specifications) supports interoperability.

**Conclusion**

CAN grew from a 1980s Bosch project to reduce vehicle wiring into one of the most widely deployed fieldbus-class networks in the world. Its core strengths, priority-based non-destructive arbitration, differential signalling, layered error detection, and error confinement, have remained constant while the standard evolved through CAN 2.0, the ISO 11898 family, CAN FD, and the emerging CAN XL. ISO 11898-1 defines the data link and signalling, ISO 11898-2 the high-speed physical layer, and ISO 11898-3 the low-speed fault-tolerant physical layer. Higher-layer protocols such as CANopen, DeviceNet, J1939, and ISOBUS add the addressing, profiles, and network management needed for specific industries. Edition years, part structure, and publication status change over time, so confirm them against the current ISO and CiA catalogues before specifying a system.

**Related Topics**

- CAN frame structure, arbitration, and bit stuffing in detail
- CAN bit timing calculation and sample-point tuning
- CAN FD frame format, bit rate switching, and transmitter delay compensation
- CAN XL architecture and use cases
- ISO 11898-2 transceiver parameters and EMC considerations
- CAN bus cabling, termination, and grounding practice
- CANopen object dictionary, PDO, SDO, and NMT
- DeviceNet and CIP over CAN
- SAE J1939 parameter groups and addressing
- ISO 15765 transport protocol and UDS diagnostics
- CAN schedulability and worst-case response-time analysis
- CAN bus analysis tools, oscilloscopes, and troubleshooting methodology