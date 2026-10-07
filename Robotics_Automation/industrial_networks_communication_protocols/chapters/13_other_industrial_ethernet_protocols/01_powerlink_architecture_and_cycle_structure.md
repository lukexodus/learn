## POWERLINK Architecture and Cycle Structure


### Overview

**Ethernet POWERLINK (EPL)** is a real-time industrial Ethernet protocol originally developed by B&R Industrial Automation (2001) and now maintained by the **Ethernet POWERLINK Standardization Group (EPSG)**. It is standardized in IEC 61784-2 (CPF 13) and is open source (the openPOWERLINK stack is BSD-licensed). POWERLINK runs on standard IEEE 802.3 Fast Ethernet (100BASE-TX) hardware and uses a **time-slot, polling-based (Slot Communication Network Management, SCNM)** mechanism layered on top of standard Ethernet to achieve deterministic behavior. It adopts the **CANopen** device profile model (CiA 301, CiA 402) for its object dictionary, PDO, and SDO concepts.

**Key Points**

- POWERLINK uses EtherType `0x88AB` for its frames.
- A single **Managing Node (MN)** controls all communication; up to 239 **Controlled Nodes (CN)** (node IDs 1–239) can be addressed. The MN uses node ID 240. Node ID 253 is the diagnostic device, 254 is the POWERLINK-to-legacy-Ethernet router, and 255 is the broadcast address.
- Collision-free operation is achieved by allowing a CN to transmit only when polled by the MN, or during the asynchronous phase when the MN grants it the right.
- Cycle times as short as roughly 100 µs are achievable in optimized configurations; typical values are 200 µs to several milliseconds. [Inference: achievable minimum depends on node count, payload, hub/cable delays, and hardware.]
- Standard Ethernet infrastructure is used; hubs (repeaters) are typically preferred over switches inside the real-time segment because they add minimal, predictable delay.

### Architecture

#### Node Types

| Node | Node ID | Role |
| --- | --- | --- |
| Managing Node (MN) | 240 | Sole bus master; schedules the cycle, sends SoC, PReq, SoA; holds the network configuration |
| Controlled Node (CN) | 1–239 | Responds to polls; provides process data and services |
| Diagnostic Device | 253 | Passive monitor, allowed to observe traffic |
| Router | 254 | Bridges POWERLINK to standard IP networks |
| Broadcast | 255 | Address for messages to all nodes |

**Redundancy:** The standard defines **MN redundancy** (a standby MN monitors the network and takes over if the active MN fails) and **cable redundancy** via dual-line configurations. [Unverified: exact redundancy feature availability varies by vendor implementation.]

#### Protocol Layering

POWERLINK follows the ISO/OSI-inspired layout, reusing CANopen for the upper layers:

```mermaid
flowchart TB
    APP[Application Layer: CANopen Device Profiles CiA 401 / 402 / 405 etc.]
    OD[Object Dictionary + PDO Mapping + SDO Services]
    DLL[Data Link Layer: POWERLINK DLL - SCNM state machines, cycle control, NMT]
    MAC[Ethernet MAC IEEE 802.3, EtherType 0x88AB for isochronous frames]
    PHY[Physical Layer: 100BASE-TX / Fast Ethernet, hubs, cabling]
    APP --> OD --> DLL --> MAC --> PHY
```

- **Physical layer**: standard 100BASE-TX Fast Ethernet. Gigabit variants exist in later specifications. [Unverified: availability of specific higher-speed profiles by vendor.]
- **Data Link Layer (DLL)**: implements SCNM, frame scheduling, and the cyclic state machines (DLL_MS for the MN, DLL_CS for the CN).
- **Network Management (NMT)**: state machines that control node startup, operation, and shutdown.
- **Application layer**: PDO (process data), SDO (service data), and the object dictionary follow CANopen conventions.

#### Topology

POWERLINK supports several topologies, mostly built from hubs and integrated device hubs:

- **Line**: devices with two integrated hub ports daisy-chained.
- **Star**: a central hub with individual links.
- **Tree**: hierarchical combinations of hubs.
- **Ring (redundant)**: for cable-redundancy setups.

Each repeater or hub adds a small propagation delay (typically on the order of 0.5 µs or less per hub, plus cable delay of roughly 5 ns/m), which must be included in the timing budget. [Inference: hub delay depends on device.]

### Frame Types

All POWERLINK frames share a common header: destination MAC, source MAC, EtherType (`0x88AB`), then a **MessageType** byte, destination node ID, and source node ID.

| Frame | Full Name | Sender | Destination | Purpose |
| --- | --- | --- | --- | --- |
| SoC | Start of Cyclic | MN | Broadcast (multicast) | Starts the cycle, provides synchronization time base |
| PReq | Poll Request | MN | Single CN (unicast) | Polls a CN and carries the MN's output data for that CN |
| PRes | Poll Response | CN (or MN) | Multicast to all nodes | Carries CN input data; visible to all nodes |
| SoA | Start of Asynchronous | MN | Broadcast (multicast) | Starts the asynchronous phase and grants the send right |
| ASnd | Asynchronous Send | MN or CN | Any | Carries NMT commands, SDO over UDP/ASnd, identification and status |

**Message type codes (typical):**

| MessageType | Frame |
| --- | --- |
| `0x01` | SoC |
| `0x03` | PReq |
| `0x04` | PRes |
| `0x05` | SoA |
| `0x06` | ASnd |

**PRes multicast:** Because a CN's PRes is sent to a multicast address, every node on the segment can receive it. This enables **producer/consumer** data exchange: other CNs can consume the PRes payload of another CN directly, without MN relaying. The MN also sends its own PRes (as node 240) for data that all CNs should receive.

**Key PReq/PRes flags**

- **RD (Ready)**: indicates the data is valid.
- **EN/EA (Exception New / Exception Acknowledge)**: used for error signaling handshakes.
- **MS (Multiplexed Slot)**: identifies whether a PRes belongs to a multiplexed CN.
- **RS (Request to Send)**: number of pending asynchronous send requests, used by the MN to schedule the async phase.
- **PR (Priority)**: priority of the pending asynchronous request.

### Cycle Structure

A POWERLINK cycle has two main phases, plus an idle period:

1. **Isochronous phase** (cyclic, deterministic): SoC, then PReq/PRes exchanges with each CN.
2. **Asynchronous phase** (acyclic, event-driven): SoA followed by one ASnd (or a standard Ethernet frame).
3. **Idle period**: the remaining time until the next SoC, absorbing jitter and ensuring the cycle time is constant.

```mermaid
sequenceDiagram
    participant MN as Managing Node (240)
    participant CN1 as CN 1
    participant CN2 as CN 2
    participant CN3 as CN 3
    Note over MN,CN3: Isochronous phase
    MN->>CN3: SoC (multicast)
    MN->>CN1: PReq (unicast)
    CN1-->>MN: PRes (multicast)
    MN->>CN2: PReq
    CN2-->>MN: PRes (multicast)
    MN->>CN3: PReq
    CN3-->>MN: PRes (multicast)
    Note over MN,CN3: Asynchronous phase
    MN->>CN3: SoA (grants send right to a node)
    CN2-->>MN: ASnd (e.g., SDO or NMT request)
    Note over MN,CN3: Idle period until next SoC
```

#### Cycle Timing Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" font-family="Arial, sans-serif" font-size="12">
<title>POWERLINK Cycle Structure (svg_diagram)</title>
<text x="450" y="20" text-anchor="middle" font-size="14" font-weight="bold">POWERLINK Cycle Structure (svg_diagram)</text>
<rect x="20" y="60" width="50" height="50" fill="#fde68a" stroke="#92400e" />
<text x="45" y="90" text-anchor="middle">SoC</text>
<rect x="70" y="60" width="60" height="50" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="100" y="90" text-anchor="middle">PReq1</text>
<rect x="130" y="60" width="70" height="50" fill="#bbf7d0" stroke="#166534" />
<text x="165" y="90" text-anchor="middle">PRes1</text>
<rect x="200" y="60" width="60" height="50" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="230" y="90" text-anchor="middle">PReq2</text>
<rect x="260" y="60" width="70" height="50" fill="#bbf7d0" stroke="#166534" />
<text x="295" y="90" text-anchor="middle">PRes2</text>
<rect x="330" y="60" width="60" height="50" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="360" y="90" text-anchor="middle">PReqN</text>
<rect x="390" y="60" width="70" height="50" fill="#bbf7d0" stroke="#166534" />
<text x="425" y="90" text-anchor="middle">PResN</text>
<rect x="490" y="60" width="50" height="50" fill="#fecaca" stroke="#991b1b" />
<text x="515" y="90" text-anchor="middle">SoA</text>
<rect x="540" y="60" width="130" height="50" fill="#e9d5ff" stroke="#6b21a8" />
<text x="605" y="90" text-anchor="middle">ASnd / Async</text>
<rect x="670" y="60" width="200" height="50" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="4,3" />
<text x="770" y="90" text-anchor="middle">Idle</text>
<line x1="20" y1="140" x2="460" y2="140" stroke="#1e3a8a" stroke-width="2" />
<text x="240" y="160" text-anchor="middle">Isochronous phase</text>
<line x1="490" y1="140" x2="670" y2="140" stroke="#6b21a8" stroke-width="2" />
<text x="580" y="160" text-anchor="middle">Asynchronous phase</text>
<line x1="20" y1="190" x2="870" y2="190" stroke="#000" stroke-width="2" />
<text x="445" y="210" text-anchor="middle">Cycle time T_cycle</text>
<line x1="20" y1="180" x2="20" y2="200" stroke="#000" stroke-width="2" />
<line x1="870" y1="180" x2="870" y2="200" stroke="#000" stroke-width="2" />
<text x="445" y="240" text-anchor="middle">Legend: blue = MN request, green = CN response, yellow = sync, red = async grant, purple = async data</text>
</svg>

#### Cycle Time Composition

The cycle time is a configured value (object `0x1006`, NMT_CycleLen_U32, in µs) and must be at least as long as the sum of all phase durations:

$$T_{cycle} \ge T_{SoC} + \sum_{i=1}^{N_{iso}} \left(T_{PReq,i} + T_{PRes,i} + 2\,T_{prop,i}\right) + T_{async} + T_{idle}$$

where:

- $T_{SoC}$ is the transmission time of the SoC frame plus inter-frame gap
- $N_{iso}$ is the number of isochronously polled CNs
- $T_{PReq,i}$ and $T_{PRes,i}$ are the frame transmission times, including preamble and inter-frame gap
- $T_{prop,i}$ is the one-way propagation delay (cable plus hubs) to CN $i$, applied twice for the request and response
- $T_{async}$ is the reserved duration of the asynchronous phase (SoA plus the largest permitted ASnd or Ethernet frame)
- $T_{idle}$ is the remaining margin

The transmission time of a frame of $L$ bytes at 100 Mbit/s including 8 bytes preamble/SFD and a 12-byte inter-frame gap is:

$$T_{frame} = \frac{8\,(L + 8 + 12)}{10^{8}}\ \text{s}$$

**Example:** With 10 CNs, each PReq and PRes carrying 32 bytes of payload. The Ethernet frame (header 14 bytes + POWERLINK header 3 bytes + payload area, minimum padded to 60 bytes before the CRC, so 64 bytes with FCS) gives:

$$T_{frame,64} = \frac{8\,(64 + 8 + 12)}{10^{8}} = \frac{672}{10^{8}} = 6.72\ \mu s$$

Per CN: PReq + PRes ≈ 2 × 6.72 = 13.44 µs, plus propagation and response latency (say 2 µs combined). For 10 CNs this gives approximately $10 \times 15.44 \approx 154\ \mu s$. Adding SoC (~6.7 µs) and an async phase of about 150 µs (to fit a 1518-byte maximum-size frame at ~123 µs plus SoA) yields roughly 315 µs; a 400 µs cycle with idle margin is therefore realistic. [Inference: actual values depend on hardware response times, hub delays, and stack configuration.]

### Multiplexed Slots

To reduce load for slowly changing data, a CN may be assigned to a **multiplexed slot**. Instead of being polled every cycle, a multiplexed CN is polled once every $M$ cycles (the *multiplexing prescale*), and several multiplexed CNs share the same slot position across successive cycles.

- Configured via object `0x1F9B` (NMT_MultiplCycleAssign_AU8).
- Reduces bandwidth used by low-priority nodes.
- Introduces a longer effective update period: $T_{update} = M \cdot T_{cycle}$.

```mermaid
gantt
    dateFormat X
    axisFormat %s
    title Multiplexing with prescale 3 (cycle index on the axis)
    section Continuous CN 1
    Polled each cycle :0, 3
    section Multiplexed slot
    CN 5 (cycle 1) :0, 1
    CN 6 (cycle 2) :1, 2
    CN 7 (cycle 3) :2, 3
```

### Asynchronous Phase

The asynchronous phase permits non-real-time traffic without disrupting the isochronous schedule.

1. The MN has a queue of asynchronous requests (from its own stack and from CNs indicating pending requests via the RS field in their PRes).
2. The MN selects a requester by priority (PR field) and issues an **SoA** carrying a **RequestedServiceID** and **RequestedServiceTarget**.
3. The addressed node transmits exactly one **ASnd** (or, for legacy Ethernet, a standard IP frame if permitted by the MN).

**SoA RequestedServiceID values**

| ID | Service |
| --- | --- |
| `0x00` | NO_SERVICE (async phase not used) |
| `0x01` | IDENT_REQUEST |
| `0x02` | STATUS_REQUEST |
| `0x03` | NMT_REQUEST_INVITE |
| `0x04` | UNSPECIFIED_INVITE |
| `0xFF` | Manufacturer-specific (range) |

**ASnd ServiceID values**

| ID | Content |
| --- | --- |
| `0x01` | IdentResponse |
| `0x02` | StatusResponse |
| `0x03` | NMTRequest |
| `0x04` | NMTCommand |
| `0x05` | SDO (via ASnd) |

**Async traffic types**

- **NMT commands and requests** (start/stop nodes, reset).
- **SDO transfers** for configuration and parameter access, either as **SDO over ASnd** or **SDO over UDP/IP** (allowing IP-based tools to reach devices).
- **Identification and status** responses used during startup and monitoring.
- **Standard IP traffic** (legacy Ethernet), permitted only if the MN allows it, and it must fit the time reserved for the async phase.

### Synchronization and Timing

#### SoC as the Time Base

The **SoC** frame marks the cycle start. All CNs synchronize their local cycle timers to the moment of SoC reception. The SoC carries optional **relative time** information (and, with **PDO time stamping**, the **NetTime**) enabling applications to align to a common time base. [Unverified: precise SoC payload layout should be checked against EPSG DS 301.]

#### Jitter Considerations

- **MN cycle jitter**: variation in the MN's SoC transmit instant directly appears as CN jitter. Hardware-assisted transmission (timer-triggered MAC transmit) keeps it below 1 µs; software-only timing typically yields greater jitter. [Inference: depends on OS and hardware.]
- **Hub and cable delay variation**: small and constant if topology is static.
- **CN response time**: a CN must respond to PReq within a specified maximum (the configured *PResTimeOut*); the value defines a slot budget in the timing plan.

Because each PReq is transmitted only after the previous PRes has been received (or the timeout has elapsed), a non-responding CN consumes its full timeout in that cycle. A timeout therefore shortens the idle period and can cause a cycle overrun if the timing plan lacks margin.

$$T_{idle} = T_{cycle} - (T_{iso} + T_{async}) \ge 0$$

### NMT State Machines

POWERLINK NMT defines states for both the MN and CNs.

**CN NMT states**

| State | Description |
| --- | --- |
| NMT_GS_INITIALISATION (sub-states: RESET_APPLICATION, RESET_COMMUNICATION, RESET_CONFIGURATION) | Power-up and reset processing |
| NMT_CS_NOT_ACTIVE | Waits for SoC/SoA/PReq to detect a running network (timeout, basic Ethernet mode if none) |
| NMT_CS_PRE_OPERATIONAL_1 | Waits for the MN's SoA; only async communication |
| NMT_CS_PRE_OPERATIONAL_2 | Cyclic frames begin; the CN participates in the isochronous phase but its outputs are not valid; configuration is completed here |
| NMT_CS_READY_TO_OPERATE | Configuration finished; CN signals readiness |
| NMT_CS_OPERATIONAL | Full cyclic data exchange with valid process data |
| NMT_CS_STOPPED | Stopped by the MN; only async NMT/ASnd communication |
| NMT_CS_BASIC_ETHERNET | Fallback: acts as a plain Ethernet node when no POWERLINK network is present |

**MN NMT states** include NMT_MS_NOT_ACTIVE, NMT_MS_PRE_OPERATIONAL_1, NMT_MS_PRE_OPERATIONAL_2, NMT_MS_READY_TO_OPERATE, NMT_MS_OPERATIONAL, and NMT_MS_BASIC_ETHERNET.

```mermaid
stateDiagram-v2
    [*] --> Initialisation
    Initialisation --> NotActive
    NotActive --> PreOp1: SoA received
    NotActive --> BasicEthernet: timeout, no POWERLINK
    PreOp1 --> PreOp2: NMTEnableReadyToOperate / SoC-based cycle starts
    PreOp2 --> ReadyToOperate: NMTEnableReadyToOperate
    ReadyToOperate --> Operational: NMTStartNode
    Operational --> Stopped: NMTStopNode
    Stopped --> PreOp2: NMTEnterPreOperational2
    Operational --> PreOp1: NMTResetCommunication / error
```

### MN Startup Sequence

1. **MN boots** and enters NMT_MS_NOT_ACTIVE, listening for existing POWERLINK traffic for a configured time (`NMT_MNBasicEthernetTimeout_U32`, object `0x1F99`). A running MN on the network triggers redundancy behavior or an error.
2. **Pre-Operational 1**: the MN sends SoA frames at a low rate. It uses IdentRequest and StatusRequest to discover CNs and check identity (device type, vendor ID, product code, revision) against the expected configuration (`0x1F84`–`0x1F88` verification objects).
3. **Pre-Operational 2**: the MN begins sending SoC/PReq/PRes cycles. It configures the CNs by SDO (from the *Concise DCF* stored in `0x1F22`).
4. **Ready to Operate**: the MN sends NMTEnableReadyToOperate; CNs report ready.
5. **Operational**: the MN sends NMTStartNode (individually or as broadcast). Cyclic PDO data becomes valid.

**Mandatory vs. optional nodes:** Object `0x1F81` (NMT_NodeAssignment_AU32) flags each CN as *mandatory* or optional. A mandatory node failure prevents or stops the MN's progression to Operational, while optional nodes are tolerated as absent.

### PDO Mapping and Process Data

- **PDO mapping objects**: TPDO mapping in `0x1A00`–`0x1AFF`, RPDO mapping in `0x1600`–`0x16FF`; communication parameters in `0x1800` and `0x1400` ranges. In POWERLINK, PDO communication objects reference the *source node ID* (the producer), enabling cross-traffic reception.
- **Payload size**: the PReq/PRes payload can contain up to 1490 bytes (Ethernet MTU-limited, dependent on configuration).
- **PDO version and validity**: a *PDO Mapping Version* field detects mapping mismatches between producer and consumer.
- **Cross traffic**: a CN can consume another CN's PRes payload directly by mapping it as an RPDO from the producer's node ID. This lowers latency versus routing through the MN.

**Example (object dictionary entries configuring cycle time and mapping):**

```text
0x1006:00  NMT_CycleLen_U32          = 400   (µs)
0x1C0A:00  DLL_CNCollision_REC       (collision handling)
0x1F98:01  NMT_CycleTiming_REC / IsochrTxMaxPayload_U16 = 36
0x1F98:02  IsochrRxMaxPayload_U16    = 36
0x1F98:03  PresMaxLatency_U32        = 2000  (ns)
0x1F98:05  AsyncSlotTimeout_U32      = 100000 (ns)
0x1F92:nn  NMT_MNCNPResTimeout_AU32  (per-CN PRes timeout)
```

[Unverified: exact sub-index assignments should be confirmed against EPSG DS 301 for the stack version in use.]

### Error Handling and Diagnostics

POWERLINK includes standardized error signaling, error counters, and status objects.

| Mechanism | Description |
| --- | --- |
| **Loss of SoC (LossSoC)** | CN detects a missing SoC within the expected window |
| **Loss of PReq (LossPReq)** | CN did not receive its poll |
| **Loss of PRes (LossPRes)** | MN did not receive a CN's response within the timeout |
| **CRC errors** | Corrupted frames are counted and dropped |
| **Collision** | Detected when a non-POWERLINK Ethernet frame overlaps; counted in `0x1C0A` |
| **Cycle time exceeded** | MN could not finish the phases within the cycle |
| **Error signaling** | The EN/EA flag handshake between CN and MN, using the StatusResponse frame to convey error entries |
| **Error history** | `0x1003` (ERR_History_ADOM) stores errors and status entries |
| **Emergency queue** | Static error bit fields in `0x1001`, `0x1002`, and StatusResponse |

**Threshold counters:** the standard defines cumulative error counters with thresholds (e.g., `DLL_MNCycTimeExceedThreshold`, `DLL_MNCRCErrorThreshold`, `DLL_CNLossSoCThreshold`). Each occurrence increments a counter by a fixed amount, and the counter decays each successful cycle; exceeding the threshold triggers a state change to Pre-Operational 1 or a reset. This leaky-bucket design tolerates isolated errors but reacts to sustained faults.

**Diagnostic tools**

- **Wireshark** with the built-in POWERLINK dissector (`epl` filter): view SoC/PReq/PRes/SoA/ASnd timing and content. Capture with a hub or TAP in the segment.
- **openPOWERLINK** stack diagnostics, including the object dictionary and NMT state read-out.
- **Vendor engineering tools** (for example, B&R Automation Studio) for cycle statistics and configuration.
- **Diagnostic device (node ID 253)** as a dedicated passive analyzer.

**Example (Wireshark filters):**

```text
epl                                # all POWERLINK frames
epl.mtyp == 0x01                   # SoC frames
epl.mtyp == 0x04 && epl.src == 3   # PRes from node 3
frame.time_delta > 0.0005          # inter-frame gaps larger than 500 µs
```

### Configuration Workflow

1. **Plan the topology** and compute propagation delays through hubs and cables.
2. **Define the node list** with node IDs, device descriptions (XDD files, the XML-based device description in the EPSG format, analogous to EDS).
3. **Assign PDO mappings** and determine payload sizes per CN.
4. **Compute the cycle time** using the timing equation, including the async slot and margin.
5. **Configure multiplexing** for slow nodes to shorten the isochronous phase.
6. **Generate the configuration** (XDC files, and the concise DCF `mnobd.cdc` for the MN) with a tool such as openCONFIGURATOR.
7. **Deploy and start** the MN, and verify that all CNs reach Operational.
8. **Validate with capture**: confirm cycle jitter, PRes latency, and absence of errors.

### Comparison with Related Protocols

| Feature | POWERLINK | EtherCAT | PROFINET IRT |
| --- | --- | --- | --- |
| Access method | Polling with time slots (SCNM) | On-the-fly frame processing | Time-scheduled TDMA |
| Special hardware in CN | Not required for basic operation (standard Ethernet MAC; FPGA/hardware assists recommended for high performance) | ESC required | ASIC required for IRT |
| Topology infrastructure | Hubs, line, star | Line/ring with ESC ports | Switches with IRT support |
| Application layer | CANopen | CoE, others | PROFINET IO |
| Producer/consumer cross-traffic | Yes (PRes multicast) | Via MainDevice mapping | Yes (in IO) |

### Best Practices

**Key Points**

- Keep the real-time segment free of non-POWERLINK traffic, or restrict it to the async phase through a router configuration.
- Use hubs or devices with integrated hubs in the real-time path; avoid store-and-forward switches unless the timing budget accounts for their latency.
- Reserve a timing margin (idle time) of at least 5–10% of the cycle. [Inference: a common engineering rule of thumb, not a standard requirement.]
- Set PRes timeouts based on measured worst-case propagation and CN response times.
- Use multiplexing for slow-changing data such as temperatures or configuration values.
- Use mandatory node flags only for devices essential to operation.
- Keep firmware and XDD/XDC files consistent to avoid identification failures at startup.
- Behavior of timing values, object indices, and fault handling can vary between stack versions and vendors; verify against the EPSG specification and device documentation.

**Conclusion**

POWERLINK achieves determinism on standard Fast Ethernet through a master-controlled, polling-based cycle: an isochronous phase in which the MN sequentially polls each CN with PReq and receives multicast PRes frames, followed by an asynchronous phase that carries acyclic traffic, and an idle period that provides timing margin. Layering CANopen concepts (object dictionary, PDO, SDO, NMT) on top of this DLL yields a familiar engineering model, while features such as PRes multicast cross-traffic, multiplexed slots, and leaky-bucket error handling provide efficiency and robustness.

**Related Topics**

- Slot Communication Network Management (SCNM) in detail
- POWERLINK NMT state machines and startup sequences
- openPOWERLINK stack architecture and porting
- XDD/XDC device descriptions and openCONFIGURATOR
- POWERLINK redundancy (MN redundancy and cable redundancy)
- POWERLINK Safety (openSAFETY) integration
- POWERLINK Gigabit and hub/switch timing analysis
- Comparison of CANopen-based and Ethernet-based industrial protocol stacks
- Wireshark analysis of POWERLINK cycles