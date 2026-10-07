## Three-Layer Collapsed Stack of Fieldbuses


Most fieldbuses do not implement all seven layers of the OSI (Open Systems Interconnection) reference model. Instead, they use a **collapsed three-layer stack** consisting of the Physical layer (OSI Layer 1), the Data Link layer (OSI Layer 2), and the Application layer (OSI Layer 7), with the functions of Layers 3 through 6 either omitted or folded into the Data Link and Application layers. This architecture, formalized in the IEC 61158 fieldbus standard family and IEC 61784 communication profile sets, exists because fieldbus traffic is dominated by short, cyclic, time-critical process data exchanged on a single network segment where routing, session management, and complex data-syntax negotiation add cost without adding value.

**Key Points**

- The collapsed stack keeps OSI Layers 1, 2, and 7 and drops Layers 3 (Network), 4 (Transport), 5 (Session), and 6 (Presentation) as separate entities.
- Removing intermediate layers reduces per-message overhead, processing time, memory footprint, and latency, which supports deterministic behavior on resource-constrained field devices.
- The trade-off is limited scalability: without a Network layer, a fieldbus is generally confined to a single segment or bridged domain, and interoperability across vendors depends on standardized application-layer profiles.
- Many fieldbuses add an optional **User layer** (sometimes called Layer 8) above the Application layer for device profiles and function blocks.
- Modern Industrial Ethernet protocols partially depart from this model by reusing TCP/IP for acyclic services while keeping a lean path for real-time data.

### Motivation for Collapsing the Stack

#### Characteristics of Fieldbus Traffic

| Characteristic | Typical fieldbus behavior | Implication for stack design |
| --- | --- | --- |
| Message size | Small (a few bytes to tens of bytes) | Headers must be minimal |
| Traffic pattern | Cyclic, periodic, often multicast/broadcast | No need for connection setup per message |
| Timing requirement | Bounded latency and low jitter | Fewer processing stages |
| Topology | Single segment or a few bridged segments | Routing (Layer 3) unnecessary |
| Device resources | Low-cost microcontrollers, limited RAM | Small protocol code footprint |
| Reliability model | Deterministic scheduling, often timeouts and cyclic refresh rather than retransmission | Full TCP-style transport unnecessary |

#### Overhead Comparison

A full TCP/IP-over-Ethernet path adds significant header data to a small process value. For a 2-byte process value:

$$\text{Overhead}_{TCP/IP} = 14_{Eth} + 20_{IP} + 20_{TCP} + 4_{FCS} = 58 \text{ bytes}$$



$$\text{Efficiency} = \frac{2}{2 + 58} \approx 3.3\%$$

A typical fieldbus frame (for example, a serial fieldbus with a few bytes of framing) may carry the same value with under 10 bytes of overhead, giving far higher efficiency. The exact overhead varies by protocol and configuration.

### Mapping to the OSI Model

```mermaid
flowchart TB
    subgraph OSI["Full OSI 7-Layer Model"]
        O7["7 Application"]
        O6["6 Presentation"]
        O5["5 Session"]
        O4["4 Transport"]
        O3["3 Network"]
        O2["2 Data Link"]
        O1["1 Physical"]
        O7 --- O6 --- O5 --- O4 --- O3 --- O2 --- O1
    end
    subgraph FB["Collapsed Fieldbus Stack"]
        F8["(Optional) User Layer: device profiles, function blocks"]
        F7["Application Layer: services, data objects"]
        F2["Data Link Layer: medium access, framing, error detection"]
        F1["Physical Layer: signaling, medium, connectors"]
        F8 --- F7 --- F2 --- F1
    end
    O7 -.-> F7
    O6 -.->|"absorbed"| F7
    O5 -.->|"absorbed or omitted"| F7
    O4 -.->|"omitted or in DLL/APP"| F2
    O3 -.->|"omitted"| F2
    O2 -.-> F2
    O1 -.-> F1
```

#### Where the Omitted Functions Go

| OSI layer | Typical fate in a fieldbus | Example |
| --- | --- | --- |
| 6 Presentation | Fixed data types and encoding defined in the Application layer or device profile | PROFIBUS DP data type conventions, CANopen object dictionary types |
| 5 Session | Replaced by connection or relationship setup in the Application layer, or not needed | PROFIBUS DP parameterization and configuration phase, CANopen NMT states |
| 4 Transport | Segmentation and flow control folded into Data Link or Application; some protocols provide it as an optional feature | CAN transport for large data (ISO 15765-2 for diagnostics), CANopen SDO segmented transfer |
| 3 Network | Omitted on a single segment; addressing is a flat node address in Layer 2 | PROFIBUS station address (0 to 126), Modbus RTU slave address (1 to 247) |

### Layer-by-Layer Functions

#### Physical Layer

Defines the electrical, optical, or wireless signaling, the medium, connectors, topology limits, and bit timing.

| Fieldbus | Typical physical layer |
| --- | --- |
| PROFIBUS DP | RS-485 (up to 12 Mbit/s), fiber optic options |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | IEC 61158-2, Manchester-encoded 31.25 kbit/s, bus-powered, intrinsically safe options |
| Modbus RTU | RS-232 or RS-485 |
| CAN / CANopen / DeviceNet | ISO 11898 differential signaling, up to 1 Mbit/s |
| HART | 4 to 20 mA current loop with FSK signaling (1200 Hz and 2200 Hz) superimposed at 1200 bit/s |
| AS-Interface | Unshielded two-wire cable carrying power and data, modulated signaling |
| INTERBUS | RS-422/RS-485 ring |
| IO-Link | 3-wire point-to-point, 24 V, COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud |

#### Data Link Layer

Provides framing, medium access control (MAC), node addressing, error detection, and, in some protocols, link-level acknowledgment.

| Function | Typical mechanisms |
| --- | --- |
| Medium access | Token passing, master/slave polling, CSMA with bitwise arbitration, time-division scheduling |
| Framing | Start/end delimiters, length field, fixed-length telegrams |
| Addressing | Flat node address or message identifier |
| Error detection | Parity, checksum, CRC, Hamming distance guarantees |
| Timing | Cycle timers, slot times, token rotation timers |

The main MAC strategies are compared below:

| MAC method | Description | Example | Determinism |
| --- | --- | --- | --- |
| Master/slave polling | A master addresses each slave in turn | Modbus RTU, PROFIBUS DP (master-to-slave portion), AS-Interface, IO-Link | High when the poll cycle is bounded |
| Token passing | A token grants the right to transmit | PROFIBUS (between masters), INTERBUS-like ring behavior is summation-frame based rather than token-based | Bounded by token rotation time |
| CSMA/BA (bitwise arbitration) | Nodes contend with priority-encoded identifiers; lower identifier wins non-destructively | CAN | Deterministic for the highest-priority message; lower priorities depend on bus load |
| Time-scheduled (TDMA) | Fixed time slots per node | Some proprietary and Industrial Ethernet real-time classes | Very high |
| Producer/consumer with scheduler | Link Active Scheduler grants publish times | FOUNDATION Fieldbus H1 | High for scheduled traffic |

#### Application Layer

Provides the services that user programs invoke: reading and writing process data, parameter access, alarms, and device management. Because the Session and Presentation functions are absorbed here, the Application layer typically defines data types, object models, and service primitives.

| Fieldbus | Application layer services (examples) |
| --- | --- |
| PROFIBUS DP | Cyclic data exchange (DP-V0); acyclic read/write and alarms (DP-V1); isochronous mode and slave-to-slave communication (DP-V2) |
| CANopen | PDO (Process Data Objects) for cyclic data, SDO (Service Data Objects) for parameter access, NMT (network management), SYNC, EMCY (emergency), heartbeat |
| DeviceNet | CIP (Common Industrial Protocol) explicit and I/O messaging |
| Modbus | Function codes such as `0x03` Read Holding Registers and `0x10` Write Multiple Registers |
| FOUNDATION Fieldbus H1 | Fieldbus Message Specification (FMS), function block application process, publisher/subscriber and client/server |
| HART | Universal, common-practice, and device-specific commands |
| IO-Link | Process data, on-request data (ISDU acyclic parameters), events |

#### Optional User Layer

Many fieldbuses define a User layer above the Application layer that standardizes device behavior and semantics: device profiles (for example CANopen device profile CiA 402 for drives), Function Blocks (FOUNDATION Fieldbus), and GSD files or Device Description (DD/EDD/FDI) for configuration tools. This layer is what enables multi-vendor interoperability beyond the raw communication service.

### Worked Example: PROFIBUS DP Cyclic Exchange

PROFIBUS DP illustrates the collapsed stack clearly. In the classic configuration:

| OSI layer | PROFIBUS DP implementation |
| --- | --- |
| 7 Application | DP-V0/V1/V2 services (cyclic I/O, acyclic parameter access, alarms) via the Direct Data Link Mapper (DDLM) interface |
| 3 to 6 | Not implemented |
| 2 Data Link | Fieldbus Data Link (FDL): token passing between masters, master/slave polling, SD1 to SD4 frame formats |
| 1 Physical | RS-485 or fiber optic, 9.6 kbit/s to 12 Mbit/s |

**Example: Cycle time estimate for a single-master DP network**

Assume 10 slaves, each exchanging 8 bytes of input and 8 bytes of output data, at 1.5 Mbit/s. An approximate per-slave transaction consists of a request telegram, a response telegram, and idle/synchronization times.

$$t_{bit} = \frac{1}{1.5 \times 10^{6}} \approx 0.667\ \mu s$$

A DP data exchange telegram with 8 data bytes uses roughly `SD2` framing: start delimiter (1), length fields (2), repeated start delimiter (1), destination address (1), source address (1), function code (1), data (8), FCS (1), end delimiter (1), giving about 17 bytes. Each byte is transmitted as 11 bits (start, 8 data, parity, stop), so:

$$t_{request} \approx 17 \times 11 \times 0.667\ \mu s \approx 125\ \mu s$$

A response of similar size gives about the same time. Adding minimum station delay times (TSDR, in the range of a few tens of bit times depending on the slave and baud rate) and idle time before the next request, a rough per-slave time of 300 to 400 microseconds results. For 10 slaves:

$$t_{cycle} \approx 10 \times 350\ \mu s = 3.5\ \text{ms}$$

[Inference] This figure is an order-of-magnitude estimate; actual cycle times depend on configured minimum slave interval, TSDR values, telegram layouts, and master implementation, and vendor configuration tools provide calculated values.

### Worked Example: CANopen Mapping

CANopen is built on the CAN Data Link layer (ISO 11898-1) and adds an Application layer (CiA 301):

```text
CAN frame (standard 11-bit identifier):
| SOF | 11-bit COB-ID | RTR | Control | Data (0-8 bytes) | CRC | ACK | EOF |

CANopen COB-ID (Communication Object Identifier) allocation (predefined connection set):
  NMT            0x000
  SYNC           0x080
  EMCY           0x080 + NodeID
  TPDO1          0x180 + NodeID
  RPDO1          0x200 + NodeID
  TSDO (server)  0x580 + NodeID
  RSDO (client)  0x600 + NodeID
  Heartbeat      0x700 + NodeID
```

The lower the COB-ID, the higher the bus priority, so NMT and SYNC take precedence over PDOs, which take precedence over SDOs. There is no Network or Transport layer: node addressing is embedded directly in the identifier, and the 8-byte data limit of classic CAN is handled at the Application layer through SDO segmented and block transfer for larger objects.

**Example: TPDO1 from node 5 carrying a 16-bit value of 1000 (0x03E8)**

```text
COB-ID = 0x180 + 0x05 = 0x185
Data   = E8 03      (little-endian 16-bit value)
```

### Advantages and Limitations

| Aspect | Advantage | Limitation |
| --- | --- | --- |
| Latency and jitter | Minimal processing delay; suitable for deterministic control | Determinism depends on MAC scheme and network load |
| Efficiency | Low header overhead for small payloads | Little room for rich metadata per message |
| Device cost | Small code and RAM footprint | Limited advanced services (security, large-file handling) |
| Network scope | Simple flat addressing | No native routing across segments; larger systems need gateways or bridges |
| Interoperability | Standardized profiles enable multi-vendor systems within one fieldbus | Cross-fieldbus interoperability requires gateways and protocol translation |
| Security | Inherently simple | Typically no built-in authentication or encryption; behavior varies by protocol and vendor |

### Evolution Toward Industrial Ethernet

Industrial Ethernet protocols preserve the spirit of the collapsed stack while adopting Ethernet at Layers 1 and 2:

| Protocol | Approach |
| --- | --- |
| PROFINET | Real-time (RT) traffic sent directly over Ethernet (EtherType `0x8892`) without IP; acyclic and configuration services use TCP/IP (RPC over UDP); IRT adds time-scheduled transmission |
| EtherCAT | Frames processed on the fly by slave hardware; Ethernet frame (EtherType `0x88A4`) carries datagrams; UDP encapsulation is optional for crossing routers |
| POWERLINK | Time-slotted access managed by a Managing Node over standard Ethernet (EtherType `0x88AB`) |
| EtherNet/IP | Implicit I/O over UDP and explicit messaging over TCP, using CIP at the Application layer (a full TCP/IP path, so not collapsed) |
| Modbus/TCP | Modbus application PDU carried over TCP (port 502) |
| SERCOS III | Cyclic real-time telegrams on Ethernet with a ring or line topology |

Such protocols are best described as hybrids: a lean real-time channel that resembles a collapsed stack, plus a conventional TCP/IP channel for non-time-critical services.

### SVG Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif">
<text x="350" y="22" font-size="15" font-weight="bold" text-anchor="middle">OSI Model vs. Collapsed Fieldbus Stack (svg_diagram)</text>
<text x="130" y="48" font-size="13" font-weight="bold" text-anchor="middle">OSI (7 layers)</text>
<text x="520" y="48" font-size="13" font-weight="bold" text-anchor="middle">Fieldbus (3 layers + optional user layer)</text>
<rect x="30" y="58" width="200" height="30" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="130" y="78" font-size="12" text-anchor="middle">7 Application</text>
<rect x="30" y="88" width="200" height="30" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="130" y="108" font-size="12" text-anchor="middle">6 Presentation</text>
<rect x="30" y="118" width="200" height="30" fill="#fef3c7" stroke="#78350f" stroke-width="2" />
<text x="130" y="138" font-size="12" text-anchor="middle">5 Session</text>
<rect x="30" y="148" width="200" height="30" fill="#fce7f3" stroke="#831843" stroke-width="2" />
<text x="130" y="168" font-size="12" text-anchor="middle">4 Transport</text>
<rect x="30" y="178" width="200" height="30" fill="#ede9fe" stroke="#4c1d95" stroke-width="2" />
<text x="130" y="198" font-size="12" text-anchor="middle">3 Network</text>
<rect x="30" y="208" width="200" height="30" fill="#ffedd5" stroke="#7c2d12" stroke-width="2" />
<text x="130" y="228" font-size="12" text-anchor="middle">2 Data Link</text>
<rect x="30" y="238" width="200" height="30" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="130" y="258" font-size="12" text-anchor="middle">1 Physical</text>
<rect x="330" y="58" width="380" height="30" fill="#f1f5f9" stroke="#475569" stroke-width="2" stroke-dasharray="6,4" />
<text x="520" y="78" font-size="12" text-anchor="middle">User layer (optional): device profiles, function blocks</text>
<rect x="330" y="88" width="380" height="90" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="520" y="126" font-size="13" font-weight="bold" text-anchor="middle">Application Layer</text>
<text x="520" y="146" font-size="11" text-anchor="middle">services, data types, connection setup</text>
<rect x="330" y="178" width="380" height="60" fill="#ffedd5" stroke="#7c2d12" stroke-width="2" />
<text x="520" y="203" font-size="13" font-weight="bold" text-anchor="middle">Data Link Layer</text>
<text x="520" y="222" font-size="11" text-anchor="middle">MAC, framing, addressing, error detection</text>
<rect x="330" y="238" width="380" height="30" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="520" y="258" font-size="12" text-anchor="middle" font-weight="bold">Physical Layer</text>
<line x1="230" y1="73" x2="330" y2="110" stroke="#1e3a8a" stroke-width="1.5" />
<line x1="230" y1="103" x2="330" y2="120" stroke="#14532d" stroke-width="1.5" />
<line x1="230" y1="133" x2="330" y2="130" stroke="#78350f" stroke-width="1.5" />
<line x1="230" y1="163" x2="330" y2="200" stroke="#831843" stroke-width="1.5" />
<line x1="230" y1="223" x2="330" y2="208" stroke="#7c2d12" stroke-width="1.5" />
<line x1="230" y1="253" x2="330" y2="253" stroke="#374151" stroke-width="1.5" />
<text x="350" y="300" font-size="11" text-anchor="middle">Layers 3 to 6 are omitted or absorbed into the Data Link and Application layers</text>
</svg>

### Design and Selection Considerations

- Choose a collapsed-stack fieldbus when the network is a single segment, traffic is cyclic and small, and determinism and low device cost dominate.
- Verify that device profiles (GSD/GSDML, EDS, CiA profiles, IODD for IO-Link) are available, because interoperability depends on the User layer rather than the raw stack.
- Plan gateways where the fieldbus must interface with IP networks; the gateway must supply the missing Network and Transport functions and translate addressing and data representation.
- Account for cybersecurity: because the stack lacks authentication and encryption, rely on network segmentation, physical access control, and defense-in-depth measures such as those described in IEC 62443.
- Confirm cable length, baud rate, and node count limits; these interact (for example, PROFIBUS RS-485 segment length decreases as baud rate increases, and CAN maximum bus length decreases as bit rate increases).

**Conclusion**

The three-layer collapsed stack trades generality for efficiency: by keeping only the Physical, Data Link, and Application layers, fieldbuses achieve small frames, low latency, and inexpensive devices suited to cyclic process control on a single segment. The functions of the omitted OSI layers are not eliminated so much as relocated into the Data Link layer (addressing, framing) and the Application layer (data types, connection management). Understanding this mapping explains why fieldbuses interoperate well within their own family through device profiles, why they need gateways to reach IP networks, and why modern Industrial Ethernet protocols adopt a hybrid approach that combines a lean real-time path with standard TCP/IP services.

**Related Topics**

- IEC 61158 and IEC 61784 fieldbus standards and communication profiles
- Medium access control methods: token passing, master/slave, CSMA/BA, TDMA
- PROFIBUS DP and PA architecture and services
- CAN bus arbitration and CANopen object dictionary
- FOUNDATION Fieldbus H1 and the Link Active Scheduler
- Device description technologies (GSD, EDS, EDDL, FDI, IODD)
- Gateways and protocol conversion between fieldbus and Ethernet
- Real-time Industrial Ethernet: PROFINET IRT, EtherCAT, POWERLINK, SERCOS III