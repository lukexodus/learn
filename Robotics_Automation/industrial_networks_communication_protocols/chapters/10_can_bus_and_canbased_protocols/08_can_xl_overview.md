## CAN XL Overview


### Overview

CAN XL (Extra Long) is the third generation of the Controller Area Network data link layer. It follows classical CAN (CAN CC, 8-byte payload, up to 1 Mbit/s) and CAN FD (up to 64 bytes, typically 2 to 8 Mbit/s in the data phase). It was developed by the CAN in Automation (CiA) user organization and is specified in the CiA 610 series. The data link layer is also included in ISO 11898-1:2024, with the matching physical layer options in ISO 11898-2:2024.

CAN XL has three main goals:

- **Bridge the gap between CAN FD and 100 Mbit/s Ethernet**, covering applications that need more than 64 bytes and more than 8 Mbit/s without the cost and topology constraints of switched Ethernet.
- **Retain CAN's core strengths**: priority-based bitwise arbitration, multi-master operation, broadcast messaging, and the established error-confinement model.
- **Provide a clean, layered interface** for tunneling other protocols (for example Ethernet frames, IP, and classical CAN/CAN FD frames) over CAN XL through a service data unit (SDU) type field.

**Key Points**

- Payload: 1 to 2048 bytes per frame.
- Arbitration phase: bitwise arbitration on an 11-bit priority identifier at the nominal rate (up to 1 Mbit/s, typically 500 kbit/s).
- Data phase: a much faster rate, commonly 10 Mbit/s in practice, with a design target up to 20 Mbit/s. This requires a CAN SIC XL transceiver with a dedicated FAST mode.
- The frame adds an 8-bit SDU type (SDT), an 8-bit virtual CAN network ID (VCID), and a 32-bit acceptance field (AF), which separate priority from addressing and content identification.
- Error detection is strengthened: a header CRC, a 32-bit frame CRC, and fixed-position stuff bits in the data phase.
- CAN XL controllers can send and receive CAN CC, CAN FD, and CAN XL frames, so mixed networks are possible with the right node configuration.
- Values marked [Unverified] below are recalled from CiA publications and should be checked against the current specification.

---

### Refresher: CAN CC and CAN FD Concepts Used by CAN XL

- **Bitwise arbitration**: nodes send the identifier MSB first while reading back the bus (a wired-AND with dominant = 0 and recessive = 1). A node that sends recessive but reads dominant loses arbitration, so the lowest numeric identifier wins.
- **Bit-rate switching (BRS)**: CAN FD keeps arbitration at a slow nominal rate, then switches to a faster data-phase rate after arbitration because only one node drives the bus during the data phase.
- **Transceiver delay compensation (TDC)**: at high data-phase rates the transmitter samples its own bit at a Secondary Sample Point (SSP) placed after the measured TX-to-RX loop delay.
- **Protocol exception**: an optional behavior in CAN FD controllers (ISO 11898-1:2015) that lets them ignore frames they cannot interpret and wait for bus idle instead of raising error frames.

---

### Motivation and Comparison

| Property | CAN CC | CAN FD | CAN XL | 10BASE-T1S (Ethernet) |
| --- | --- | --- | --- | --- |
| Max payload | 8 bytes | 64 bytes | 2048 bytes | 1500 bytes (Ethernet MTU) |
| Arbitration rate | up to 1 Mbit/s | up to 1 Mbit/s | up to 1 Mbit/s | Not applicable (PLCA) |
| Data-phase rate | same as arbitration | ~2 to 8 Mbit/s | ~10 Mbit/s typical, up to 20 Mbit/s target | 10 Mbit/s |
| Access method | Bitwise arbitration | Bitwise arbitration | Bitwise arbitration | PLCA (deterministic slots) |
| Priority field | 11/29-bit ID | 11/29-bit ID | 11-bit priority ID | None natively |
| Content/address field | None (ID doubles as content) | None | 32-bit AF, 8-bit VCID | MAC addresses |
| Frame CRC | 15-bit | 17/21-bit | 13-bit header CRC + 32-bit frame CRC | 32-bit FCS |
| Protocol tunneling support | None | None | Yes, via SDT | Native |
| Physical layer | ISO 11898-2 HS | HS or FD-capable | CAN SIC XL (FAST mode) | Single-pair Ethernet |

Figures are typical for orientation. Confirm the exact numbers in the relevant ISO/CiA documents.

---

### CAN XL Frame Format

A CAN XL frame is organized into an **arbitration phase** (nominal rate, identical in coding to CAN FD arbitration), a **data phase** (fast rate), and a trailing arbitration-rate section (ACK and EOF).

#### Field Layout

| Field | Length (bits) | Phase | Notes |
| --- | --- | --- | --- |
| SOF | 1 | Arbitration | Dominant |
| Priority ID | 11 | Arbitration | Base-format identifier used only for arbitration priority |
| RRS | 1 | Arbitration | Dominant (replaces RTR; there are no remote frames) |
| IDE | 1 | Arbitration | Dominant (11-bit identifier; CAN XL has no 29-bit identifier) |
| FDF | 1 | Arbitration | Recessive |
| XLF | 1 | Arbitration | Recessive = CAN XL frame (takes the position of the reserved bit in CAN FD) |
| resXL | 1 | Arbitration | Reserved, dominant |
| ADH | few bits | Transition | Arbitration-to-data hand-off; carries the switch to the FAST transceiver mode |
| SDT | 8 | Data | SDU type: identifies the kind of content carried |
| SEC | 1 | Data | Simple Extended Content (indicates the presence of an extended-content interpretation of the frame) |
| DLC | 11 | Data | Payload length minus one (0 to 2047 maps to 1 to 2048 bytes) |
| Stuff count and parity | 4 | Data | Protects the header against stuffing errors [Unverified: exact field width] |
| PCRC | 13 | Data | Header CRC, so the receiver can trust DLC early |
| VCID | 8 | Data | Virtual CAN network ID |
| AF | 32 | Data | Acceptance field (content or address for filtering) |
| Data | 8 to 16384 | Data | 1 to 2048 bytes |
| FCRC | 32 | Data | Frame CRC over the header and payload |
| DAH | few bits | Transition | Data-to-arbitration hand-off; returns to the SLOW mode and nominal rate |
| ACK slot and delimiter | 2 | Arbitration | Receivers acknowledge as in CAN FD |
| EOF | 7 | Arbitration | Recessive |
| Intermission | 3 | Arbitration | Recessive |

**CAN XL frame phases (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 260" width="940" height="260" font-family="monospace" font-size="11">
<title>CAN XL Frame Phases (svg_diagram)</title>
<text x="470" y="20" text-anchor="middle" font-weight="bold">CAN XL Frame Phases (svg_diagram)</text>
<rect x="20" y="50" width="250" height="70" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="145" y="76" text-anchor="middle">Arbitration phase</text>
<text x="145" y="94" text-anchor="middle">SOF, Priority ID, RRS,</text>
<text x="145" y="108" text-anchor="middle">IDE, FDF, XLF, resXL</text>
<rect x="270" y="50" width="50" height="70" fill="#e8daef" stroke="#6c3483" />
<text x="295" y="90" text-anchor="middle">ADH</text>
<rect x="320" y="50" width="400" height="70" fill="#fdebd0" stroke="#b9770e" />
<text x="520" y="76" text-anchor="middle">Data phase (FAST mode)</text>
<text x="520" y="94" text-anchor="middle">SDT, SEC, DLC, PCRC, VCID, AF,</text>
<text x="520" y="108" text-anchor="middle">Data (1 to 2048 bytes), FCRC</text>
<rect x="720" y="50" width="50" height="70" fill="#e8daef" stroke="#6c3483" />
<text x="745" y="90" text-anchor="middle">DAH</text>
<rect x="770" y="50" width="150" height="70" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="845" y="76" text-anchor="middle">Arbitration rate</text>
<text x="845" y="94" text-anchor="middle">ACK, EOF, IFS</text>
<line x1="270" y1="40" x2="270" y2="150" stroke="#000" stroke-dasharray="5,3" />
<line x1="770" y1="40" x2="770" y2="150" stroke="#000" stroke-dasharray="5,3" />
<text x="270" y="168" text-anchor="middle">SLOW to FAST mode switch</text>
<text x="770" y="186" text-anchor="middle">FAST to SLOW mode switch</text>
<text x="470" y="230" text-anchor="middle">Not to scale: the data phase runs at the higher bit rate</text>
</svg>

#### The Priority ID, VCID, SDT, and AF Fields

CAN XL separates concerns that CAN CC and CAN FD combine in a single identifier:

- **Priority ID (11 bits)**: used only for arbitration, so bus access is still lowest-ID-wins.
- **VCID (8 bits)**: allows up to 256 virtual networks to share one physical bus, which is useful for segregating traffic classes or tenants.
- **SDT (8 bits)**: tells the receiver how to interpret the payload (for example an Ethernet frame, a CAN CC/FD frame tunneled inside CAN XL, or a native CAN XL content type). The assignment of SDT values is defined in CiA higher-layer specifications. [Unverified: consult the current CiA 611 series for the assigned values.]
- **AF (32 bits)**: an acceptance field that lets controllers filter frames on content or destination address in hardware, similar to Ethernet MAC filtering, without consuming arbitration bits.

Unlike CAN CC and CAN FD, the arbitration identifier no longer has to double as the content label, so priorities can be assigned independently of message meaning.

---

### Mode Switching and Physical Layer

CAN XL uses two signaling modes in the transceiver:

| Mode | Used during | Behavior |
| --- | --- | --- |
| **SLOW mode** | Arbitration and ACK/EOF | Standard CAN signaling (dominant and recessive with the passive recessive state), compatible with CAN CC and CAN FD nodes |
| **FAST mode** | Data phase | The transceiver actively drives both bit states, suppressing ringing and enabling short bit times; only the transmitting node drives the bus |

The controller instructs a **CAN SIC XL** transceiver (Signal Improvement Capability, extended) to change mode around the ADH and DAH transition sequences. Because the transceiver actively drives the recessive state in FAST mode, the wave shape is much cleaner than with a passively recessive bus, and it can tolerate the reflections that would otherwise limit unshielded multi-drop topologies at 10 Mbit/s.

**Mode transition sequence**

```mermaid
sequenceDiagram
    participant TX as Transmitting node (winner)
    participant RX as Receiving nodes
    participant Bus
    TX->>Bus: SOF + Priority ID (SLOW mode, nominal rate)
    RX->>Bus: Read bits, may lose arbitration
    TX->>Bus: RRS, IDE, FDF, XLF, resXL
    Note over TX,RX: XLF recessive: CAN XL frame recognized
    TX->>Bus: ADH (arbitration-to-data hand-off)
    Note over TX,RX: Transceivers switch SLOW to FAST mode
    TX->>Bus: SDT, SEC, DLC, PCRC, VCID, AF, Data, FCRC (fast rate)
    TX->>Bus: DAH (data-to-arbitration hand-off)
    Note over TX,RX: Transceivers switch FAST to SLOW mode
    RX->>Bus: ACK (dominant, nominal rate)
    TX->>Bus: ACK delimiter, EOF, intermission
```

Key physical-layer characteristics:

- **Bit rates**: arbitration up to 1 Mbit/s; data phase commonly 10 Mbit/s, with a target of up to 20 Mbit/s achievable in suitable topologies. [Unverified: the practical maximum depends on topology, node count, and transceiver.]
- **Optional PWM coding**: for the highest rates, the specification defines a pulse-width-modulated symbol coding in the data phase in which the bit value is carried by the duty cycle of a fixed-length symbol. This keeps timing robust against edge asymmetry. [Unverified: applicable rate ranges and exact scope should be checked against CiA 610-1.]
- **Topology**: linear multi-drop bus with short stubs is the baseline. Compared with CAN FD at similar rates, CAN SIC XL relaxes stub-length and node-count constraints.
- **Termination**: 120 Ω at both ends of the bus, as for other high-speed CAN.
- **EMC**: shorter edges at higher rates require careful layout, common-mode filtering, and validated wiring harnesses.

---

### Bit Stuffing and Error Detection

CAN XL revisits the error-detection design to cover much larger frames.

#### Stuffing

- **Arbitration phase**: dynamic bit stuffing after five identical bits, exactly as in CAN CC and CAN FD, so edges remain available for resynchronization.
- **Data phase**: dynamic stuffing is replaced with **fixed stuff bits** inserted at regular positions (recalled as a stuff bit after every 10 bits of the stuffed region [Unverified]). Fixed stuffing makes the frame length deterministic given the payload, which simplifies timing analysis and avoids stuffing-induced misalignment of long fields.
- A stuff bit count with parity protects the header against stuff-bit insertion/deletion errors before the payload is trusted.

#### CRCs

| CRC | Length | Covers | Purpose |
| --- | --- | --- | --- |
| **PCRC** (header CRC) | 13 bits | Header fields up to and including the fields needed to interpret the frame | Lets receivers validate DLC and other header fields early, so a corrupted length does not cause them to consume the wrong number of bits |
| **FCRC** (frame CRC) | 32 bits | Header and payload | Detects errors in the payload, with a Hamming distance stated as at least 6 up to the maximum frame length [Unverified: check CiA 610-1 for the exact guarantee] |

The two-stage design (header CRC, then frame CRC) is important because the DLC field spans 11 bits and controls how many further bits belong to the frame. A single undetected bit error in DLC would otherwise desynchronize framing across the network.

**Retained mechanisms**

- The five error detection mechanisms (bit, stuff, CRC, form, ACK) and the error-signaling model still apply.
- The TEC/REC counters and the error-active, error-passive, and bus-off states are retained.
- Error flags are signaled in SLOW mode so that all nodes, including CAN CC and CAN FD nodes, can interpret them. [Inference: precise switching behavior on error inside the data phase follows the ISO 11898-1:2024 rules and should be checked in the standard.]

---

### Arbitration in CAN XL

Arbitration still resolves contention bit by bit on the 11-bit Priority ID and then on the following control bits, all at the nominal rate.

**Interaction with other frame types** (same 11-bit identifier, base format):

| Contending frames | Winner | Reason |
| --- | --- | --- |
| CAN CC data frame vs. CAN FD frame | CAN CC frame | The FDF bit is dominant in CAN CC and recessive in CAN FD and CAN XL |
| CAN FD frame vs. CAN XL frame | CAN FD frame | The bit after FDF is dominant in CAN FD (reserved bit, dominant) and recessive in CAN XL (XLF) |
| CAN XL vs. CAN XL | Lower Priority ID | Standard bitwise arbitration |

The practical rule is unchanged: use unique priority identifiers per transmitter so that two nodes never both survive arbitration with an identical header.

Because arbitration is non-preemptive, a 2048-byte frame can block a higher-priority message for its entire data phase once it wins the bus. Latency analysis must therefore account for the maximum XL frame length as blocking time.

---

### Frame Duration and Throughput

The total frame time is approximately:

$$T_{frame} \approx \frac{N_{arb}}{f_{arb}} + \frac{N_{data}}{f_{data}}$$

where $N_{arb}$ is the number of bits sent at the arbitration rate, $N_{data}$ is the number of bits sent at the data rate (including fixed stuff bits), and $f_{arb}$ and $f_{data}$ are the respective bit rates.

**Example: 2048-byte frame, 500 kbit/s arbitration, 10 Mbit/s data phase**

Approximate bit counts (rounded; exact field lengths depend on the specification revision):

- Arbitration-rate bits: about 35 (SOF, ID, control bits, ACK, EOF, intermission).
- Data-phase bits before stuffing: about 77 header bits + 16,384 payload bits + 32 FCRC bits, which is about 16,493.
- Fixed stuff overhead of one bit per 10 bits: about 1.1 × 16,493 ≈ 18,142.

$$T_{frame} \approx \frac{35}{500{,}000} + \frac{18{,}142}{10{,}000{,}000} = 70\ \mu s + 1814\ \mu s \approx 1.88\ ms$$

**Output**: about 1.88 ms per frame, giving an effective payload rate of roughly

$$\frac{16{,}384\ \text{bit}}{1.88\ ms} \approx 8.7\ \text{Mbit/s}$$

This is well above the payload rate of about 0.58 Mbit/s for an 8-byte classical CAN frame at 1 Mbit/s (64 payload bits in about 111 bit times). These are estimates only, and real values vary with the exact field layout, nominal rate, and stuffing.

**Worst-case blocking**

A high-priority message that arrives just after a maximum-length XL frame has started must wait for the full frame:

$$B_{max} \approx T_{frame,max} \approx 1.9\ ms\ \text{(at the rates above)}$$

Systems with tight latency budgets often cap the payload size of low-priority traffic (for example limiting bulk transfers to 256-byte frames) to bound this blocking term.

---

### Bit Timing Configuration

As in CAN FD, a CAN XL controller has two independent bit-timing configurations:

| Parameter | Arbitration (nominal) | Data (fast) |
| --- | --- | --- |
| Prescaler | NBRP | XBRP |
| Time segments | NTSEG1, NTSEG2 | XTSEG1, XTSEG2 |
| SJW | NSJW | XSJW |
| TDC / SSP | Not applicable | Required at high rates (TDCV, TDCO) |
| PWM symbol timing | Not applicable | Optional (PWM offset and length) |

Register names are illustrative and differ between silicon vendors. The bit rate follows the standard formula:

$$f_{bit} = \frac{f_{clk}}{BRP \cdot (1 + TSEG1 + TSEG2)}$$

**Example: 500 kbit/s arbitration and 10 Mbit/s data phase from an 80 MHz clock**

| Parameter | Arbitration | Data |
| --- | --- | --- |
| BRP | 10 | 1 |
| TSEG1 / TSEG2 | 13 / 2 | 6 / 1 |
| $N_{TQ}$ | 16 | 8 |
| Sample point | 87.5% | 87.5% |
| Bit rate | 500 kbit/s | 10 Mbit/s |

$$f_{arb} = \frac{80\ \text{MHz}}{10 \times 16} = 500\ \text{kbit/s}, \qquad f_{data} = \frac{80\ \text{MHz}}{1 \times 8} = 10\ \text{Mbit/s}$$

At 10 Mbit/s the bit time is 100 ns, so with only 8 time quanta per bit the time quantum is 12.5 ns. Achieving finer sample-point resolution or higher rates requires a faster controller clock, a small prescaler, and precise oscillators. Oscillator tolerance constraints are tighter at higher data rates.

---

### Interoperability and Coexistence

CAN XL controllers are designed to handle CAN CC, CAN FD, and CAN XL frames on the same bus. Node types are commonly described as follows:

| Node type | Behavior on CAN XL frames |
| --- | --- |
| **CAN XL controller** | Sends and receives CAN CC, CAN FD, and CAN XL frames |
| **CAN FD controller with protocol exception** | Ignores CAN XL frames (waits for bus idle), so it tolerates XL traffic but cannot receive it |
| **CAN FD or CAN CC controller without protocol exception** | Interprets XL frames as errors and disrupts the bus, so it cannot share a bus with XL traffic |

**Mixed-network decision flow**

```mermaid
flowchart TD
    A[Plan to send CAN XL frames on a bus] --> B{All nodes CAN XL capable?}
    B -- Yes --> C[Enable XL frames, use CAN SIC XL FAST mode]
    B -- No --> D{Legacy nodes support protocol exception?}
    D -- Yes --> E[XL frames allowed; legacy nodes ignore them and keep using CC/FD]
    D -- No --> F[Do not send XL frames on this segment]
    F --> G[Use a gateway to a separate CAN XL segment]
    E --> H[Phase in XL nodes and retire legacy nodes over time]
    C --> H
```

Practical migration options:

1. **Greenfield XL segment**: all nodes are XL-capable, so the network can run at the full data rate.
2. **Coexistence via protocol exception**: use only if the legacy nodes have been verified to support it. The legacy nodes cannot receive XL frames.
3. **Gateway/zonal architecture**: keep CC/FD on domain segments and use CAN XL as a higher-capacity backbone or zone link.

---

### Higher-Layer Usage and Tunneling

The SDT field lets CAN XL carry different payload types. Typical uses under discussion or defined in CiA specifications include:

- **Ethernet frame tunneling**: an Ethernet frame (up to about 1500 bytes) fits in a single CAN XL frame, so CAN XL can act as a low-cost transport between Ethernet-based zone controllers and sensors. Whether and how an Ethernet header is compressed or stripped is defined at the adaptation layer. [Unverified: consult the current CiA adaptation-layer specification.]
- **CAN CC and CAN FD frame tunneling**: allows legacy frames to be carried over CAN XL links (for example between remote segments).
- **Native CAN XL content**: services such as CANopen or J1939 style protocols adapted to larger payloads. [Unverified: standardization status varies by protocol.]
- **AUTOSAR**: support for CAN XL in AUTOSAR Classic communication stacks has been introduced in recent releases. [Unverified: verify the release and module versions.]
- **Software update and diagnostics**: 2048-byte payloads reduce protocol overhead when flashing ECUs (ISO-TP style segmentation may be less necessary for many messages).

---

### Application Domains

| Domain | How CAN XL fits |
| --- | --- |
| Automotive zonal architectures | Backbone between zone controllers and sensors/actuators where full Ethernet is too costly |
| Software-defined vehicles | Higher bandwidth for OTA updates, sensor data, and bulk parameter transfer |
| Industrial machinery and automation | Connects intelligent I/O and drives where 8 Mbit/s CAN FD is limiting |
| Mobile machinery and off-highway | Multi-drop topologies with long cable runs and cost pressure |
| Building and elevator systems | Legacy CAN infrastructure with higher throughput demand |
| Medical and embedded equipment | Robust multi-master bus with larger payload support |

---

### Implementation Examples

The following are illustrative. CAN XL support in operating systems and tools is recent, and syntax and availability depend on software versions.

#### Linux SocketCAN (illustrative)

Recent Linux kernels and `iproute2` versions are adding CAN XL support alongside CAN FD. [Unverified: the exact kernel version, driver support, and option names should be checked in the current kernel documentation.]

```bash
# Illustrative only: CAN XL requires a driver and hardware with XL support
sudo ip link set can0 type can \
    bitrate 500000 sample-point 0.875 \
    dbitrate 2000000 dsample-point 0.8 fd on \
    xbitrate 10000000 xsample-point 0.75 xl on
sudo ip link set can0 up

ip -details link show can0
```

**Output** (illustrative):



```
can0: <NOARP,UP,LOWER_UP,ECHO> mtu 2060 state UP
    can <FD,XL> state ERROR-ACTIVE
    bitrate 500000 sample-point 0.875
    xbitrate 10000000 xsample-point 0.750
```

The MTU and fields shown are examples and vary by kernel version.

#### Conceptual C Frame Structure

The following sketch models the logical content of an XL frame. It is not a specific kernel API and is provided to show how the fields relate.

```c
#include <stdint.h>

typedef struct {
    uint16_t prio_id;     /* 11-bit arbitration priority */
    uint8_t  sdt;         /* SDU type: how to interpret the payload */
    uint8_t  sec;         /* Simple Extended Content flag (1 bit) */
    uint8_t  vcid;        /* Virtual CAN network ID */
    uint32_t af;          /* 32-bit acceptance field */
    uint16_t len;         /* payload length in bytes: 1..2048 */
    uint8_t  data[2048];
} canxl_frame_model_t;

/* DLC on the wire encodes len - 1 (0..2047) in 11 bits */
static inline uint16_t canxl_dlc_from_len(uint16_t len) { return len - 1; }
static inline uint16_t canxl_len_from_dlc(uint16_t dlc) { return dlc + 1; }
```

**Output**: a payload of 1500 bytes (an Ethernet MTU) is encoded on the wire as DLC = 1499.

#### Hardware Acceptance Filtering Concept

```c
/* Match on VCID and a masked acceptance field, independent of priority ID */
static int accept(const canxl_frame_model_t *f) {
    const uint8_t  wanted_vcid = 0x05;
    const uint32_t af_value = 0x0000A100u;
    const uint32_t af_mask  = 0x0000FF00u;

    return (f->vcid == wanted_vcid) &&
           ((f->af & af_mask) == (af_value & af_mask));
}
```

This shows why the AF and VCID fields matter: filtering is decoupled from the priority identifier, so a node can accept frames by content or destination without constraining the priority assignment.

---

### Design Considerations

1. **Plan for blocking.** Cap payload sizes for low-priority traffic and budget worst-case XL frame time in schedulability analysis.
2. **Assign priority IDs by urgency and VCID/AF by function.** Keep the two concerns separate to preserve flexibility.
3. **Use CAN SIC XL transceivers** for data rates beyond CAN FD capabilities, and validate the topology with measurements rather than relying on tables.
4. **Keep the topology linear with short stubs** and verify termination, connectors, and harness quality.
5. **Configure both bit-timing sets identically on all nodes**, including sample points and TDC/SSP or PWM settings, following the applicable CiA guidance.
6. **Verify legacy behavior.** Confirm protocol exception support on every FD node before sending XL frames on a shared bus.
7. **Add application-layer protection** (message counters, timeouts, end-to-end CRCs) for safety-relevant data, because link-layer CRCs do not cover every fault.
8. **Consider security.** CAN XL itself does not define authentication or encryption, but the larger payload leaves room for message authentication codes and secure-communication layers such as those built for CAN FD. [Inference: the standardized secure profiles for CAN XL are still evolving.]

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Legacy nodes generate error frames when XL traffic starts | Nodes lack protocol exception support | Replace or gateway them; do not put XL frames on that segment |
| Errors only in the data phase | FAST mode, TDC/SSP, or data timing misconfigured | Verify transceiver mode switching, SSP offset, and data sample point |
| Frame drops or CRC failures on long frames | Noise, reflections, or oscillator tolerance | Improve harness and termination; use crystal oscillators; recheck timing |
| High latency on high-priority messages | Long low-priority XL frames blocking the bus | Limit payload size or reduce bulk traffic during critical windows |
| Data rate works on the bench but not in the vehicle | Topology, connectors, or stubs differ | Re-validate with signal measurements and adjust the topology or rate |
| Payload length rejected | Length outside 1 to 2048 bytes, or DLC encoding error | Check length and the DLC = length − 1 mapping |

**Diagnostic techniques**

1. Use an oscilloscope with CAN XL decoding to inspect both signaling modes and the hand-off sequences.
2. Use protocol analyzers that support XL and report error types per phase.
3. Monitor TEC/REC to detect marginal links early.
4. Raise the data rate in steps while watching error counters.

---

**Conclusion**

CAN XL extends the CAN family with payloads up to 2048 bytes, data-phase rates commonly around 10 Mbit/s (with a design target up to 20 Mbit/s), and a frame format that separates priority (11-bit Priority ID) from content and addressing (SDT, VCID, and the 32-bit AF). It retains bitwise arbitration, the multi-master broadcast model, and the TEC/REC fault-confinement framework, while adding a header CRC, a 32-bit frame CRC, fixed stuffing in the data phase, and a SLOW/FAST transceiver mode switch supported by CAN SIC XL. These features position CAN XL as a bus for zonal and industrial architectures that need more bandwidth and payload than CAN FD but not the full cost and topology of switched Ethernet. Its main design tasks are careful bit timing and physical-layer validation, blocking-time analysis for long frames, and a controlled migration plan for any legacy CAN CC and CAN FD nodes.

**Related Topics**

- CAN FD protocol
- CAN arbitration and bit stuffing
- CAN error handling and fault confinement
- CAN bit timing and baud rate configuration
- CAN SIC and CAN SIC XL transceivers
- ISO 11898-1:2024 and ISO 11898-2:2024
- CiA 610 series (CAN XL specification) and CiA 611 series (higher-layer functions)
- Ethernet tunneling over CAN XL and adaptation layers
- Zonal E/E architectures and 10BASE-T1S comparison
- Worst-case response-time analysis for long-frame CAN
- Secure communication and message authentication for CAN
- SocketCAN and CAN XL tooling