## OPC UA over TSN


### Overview

**OPC UA over TSN** combines two independent technologies. **OPC UA (Open Platform Communications Unified Architecture, IEC 62541)** provides a vendor-neutral information model, services, and security for industrial data. **Time-Sensitive Networking (TSN)** is the IEEE 802.1/802.3 toolset that gives standard Ethernet bounded latency, low jitter, and optional zero-recovery-time redundancy. OPC UA supplies the *meaning and structure* of the data, and TSN supplies the *deterministic delivery*.

The two are joined through **OPC UA PubSub (OPC 10000-14)**. In the TSN mapping, PubSub sends compact binary **UADP** messages directly in Layer 2 Ethernet frames with an IEEE 802.1Q VLAN tag. Those frames are then scheduled, policed, and protected by TSN features. The OPC Foundation's **Field Level Communications (FLC)** initiative, and its resulting **OPC UA FX (Field eXchange, UAFX)** specifications, add standard connection management, configuration, and profiles. These make multi-vendor controller-to-controller and controller-to-device communication interoperable.

**Key Points**

- OPC UA defines no time synchronization or scheduling. It relies on TSN (IEEE 802.1AS, 802.1Qbv, and related standards) and on a network configuration entity such as a CNC.
- Only the **cyclic, real-time data path** uses PubSub over Ethernet with TSN. Configuration, diagnostics, and engineering still use OPC UA **Client/Server** (`opc.tcp`), typically in a best-effort or lower-priority traffic class.
- Specification part numbers, feature status, and profile names vary by release. Verify against the edition your products claim.

### Why Combine OPC UA and TSN

| Need | Provided by |
| --- | --- |
| Common semantics across vendors (a "drive", a "robot", a "PLC program") | OPC UA information model and companion specifications |
| Secure, authenticated, standardized access to data | OPC UA security (certificates, PubSub keys) |
| One-to-many cyclic data distribution | OPC UA PubSub |
| Bounded latency and jitter | TSN scheduled traffic (802.1Qbv), synchronization (802.1AS) |
| Protection of critical traffic from faults | TSN per-stream filtering and policing (802.1Qci) |
| Seamless redundancy | TSN frame replication and elimination (802.1CB) |
| Coexistence of IT and OT traffic on one network | TSN traffic classes with a converged Ethernet infrastructure |
| Centralized, plug-and-produce configuration | 802.1Qcc (CUC/CNC) combined with OPC UA FX connection management |

Legacy fieldbuses and industrial Ethernet systems combine application semantics and real-time transport in one proprietary stack. OPC UA over TSN separates the two layers, so any TSN-capable network can carry the traffic and any OPC UA-capable device can interpret it.

### Protocol Stack

```mermaid
flowchart TB
    APP["Application: control logic, drives, I/O, robots"] --> IM["OPC UA information model: companion specifications and FX types"]
    IM --> CS["Client/Server services (OPC 10000-4/6): browse, read, write, methods"]
    IM --> PS["PubSub (OPC 10000-14): DataSets and UADP NetworkMessages"]
    CS --> TCP["opc.tcp over TCP/IP"]
    TCP --> BEC["Best-effort or reserved traffic class"]
    PS --> ETH["UADP over Ethernet: EtherType 0xB62C, VLAN tag, PCP"]
    PS --> UDP["UADP over UDP/IP: no TSN scheduling guarantees"]
    ETH --> TSN["TSN: 802.1AS time, 802.1Qbv shaping, 802.1Qci policing, 802.1CB redundancy"]
    UDP --> BEC
    TSN --> PHY["IEEE 802.3 Ethernet MAC and PHY"]
    BEC --> PHY
```

### OPC UA Refresher

OPC UA has two communication patterns:

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Pattern | Request/response over sessions, plus subscriptions and monitored items | Publisher sends messages to any number of subscribers, with no session |
| Transport | `opc.tcp` (TCP), HTTPS, WebSockets | UDP/IP, Ethernet Layer 2, MQTT, AMQP |
| Determinism | None guaranteed (TCP retransmission, queueing) | Achievable on Layer 2 with TSN |
| Coupling | Tight, with connection state | Loose, one-to-many |
| Security | Secure channel with X.509 application certificates | Message-level signing and encryption with keys from a Security Key Service |
| Typical use | Configuration, diagnostics, browsing, method calls, acyclic access | Cyclic process data, controller-to-controller exchange |

OPC UA models data as **Nodes** (Objects, Variables, Methods) in an address space with typed **Information Models**. Companion specifications define domain models such as machinery, robotics, and PLCopen-based programs. Both patterns use the same information model, which is why a value published cyclically by PubSub has the same meaning as the same value read by a client.

### PubSub Architecture

PubSub is configured through a set of related entities, all of which have OPC UA information model representations:

| Entity | Purpose |
| --- | --- |
| **PubSubConnection** | Transport binding: address, publisher ID, transport profile (for example UADP over Ethernet) |
| **WriterGroup** | Groups DataSetWriters that share timing and are sent in one NetworkMessage. Holds `PublishingInterval`, `Priority`, `HeaderLayoutUri`, and timing offsets |
| **DataSetWriter** | Writes one DataSet, identified by `DataSetWriterId` |
| **PublishedDataSet** | Selection of variables to publish, with `DataSetMetaData` describing field names and types |
| **ReaderGroup** | Groups DataSetReaders on the subscriber side |
| **DataSetReader** | Filters incoming messages by `PublisherId`, `WriterGroupId`, and `DataSetWriterId`, and applies `MessageReceiveTimeout` |
| **SubscribedDataSet** | Target variables in the subscriber's address space that receive the values |
| **SecurityGroup** | Named set of keys used to sign and encrypt messages for a set of publishers and subscribers |

A publisher sends one **NetworkMessage** per WriterGroup cycle. The NetworkMessage contains one or more **DataSetMessages**, each carrying the current values of one DataSet.

PubSub components use a state machine (`PubSubState`: Disabled, Paused, Operational, Error, PreOperational). A DataSetReader whose `MessageReceiveTimeout` expires moves to an error state. The application should then apply a defined fail-safe or substitute value for the affected inputs.

### UADP over Ethernet

#### Frame Format

For TSN, PubSub uses the **UADP over Ethernet** transport mapping, with EtherType `0xB62C` and an IEEE 802.1Q VLAN tag that carries the priority (PCP).

```plaintext
| Dest MAC (6) | Src MAC (6) | 802.1Q tag (4) | EtherType 0xB62C (2) | UADP NetworkMessage (n) | FCS (4) |
```

The transport address uses the URL form `opc.eth://<MAC>[:<VLAN-ID>[.<PCP>]]`, for example `opc.eth://01-00-5E-00-10-01:100.6`, which encodes a destination multicast MAC, VLAN ID 100, and priority 6. The MAC address, VLAN, and priority must match the stream parameters that the TSN network has been configured to schedule and forward.

#### UADP NetworkMessage Structure

| Field | Purpose |
| --- | --- |
| UADP version and flags | Version and which optional headers follow |
| `PublisherId` | Identifies the publisher (integer types or string) |
| Group header (`WriterGroupId`, `GroupVersion`, `NetworkMessageNumber`, `SequenceNumber`) | Identifies the writer group. The sequence number lets subscribers detect loss and duplicates |
| Payload header | Number of DataSetMessages and their `DataSetWriterId` values |
| Timestamp and picoseconds (optional) | Publishing time |
| Security header (optional) | Security flags, token ID, message nonce |
| Payload | One or more DataSetMessages, each with a small header (flags, sequence number, status) and the field values |
| Signature (optional) | Message authentication code when signing is enabled |

#### Fixed Layout and Raw Encoding

A general OPC UA DataSetMessage is self-describing. Each field is a Variant that carries its type, and string or array fields vary in length. That flexibility is costly for real-time use because a receiver must parse each message. For deterministic operation, PubSub offers:

- **Fixed header layout:** the WriterGroup's `HeaderLayoutUri` selects a fixed layout (for example the UADP-Fixed layout), so the NetworkMessage structure does not change between cycles.
- **RawData field encoding:** fields are encoded without type information, using the `DataSetMetaData` for interpretation.
- **Fixed-length fields only** in cyclic DataSets, so every field sits at a constant byte offset.

With these constraints, the publisher pre-builds the frame once and overwrites only the value bytes and the sequence number each cycle. The subscriber can read fields at known offsets. This is what allows hardware or highly optimized software (FPGA, NIC offload, kernel-bypass stacks) to process frames in microseconds.

**Example**

A cyclic DataSet carries 64 bytes of process data. Assume roughly 30 bytes of UADP overhead (headers plus sequence numbers) for a fixed layout without security [Inference: the exact overhead depends on which headers are enabled].

- UADP payload: 64 + 30 = 94 bytes.
- Ethernet frame: 14 (header) + 4 (VLAN tag) + 94 + 4 (FCS) = 116 bytes.
- On the wire with preamble, SFD, and interframe gap: 116 + 20 = 136 bytes = 1088 bits.

$$t_{tx}=\frac{1088}{10^{9}}\approx 1.09\ \mu s\ \text{at 1 Gbit/s},\qquad \frac{1088}{10^{8}}\approx 10.9\ \mu s\ \text{at 100 Mbit/s}$$

At a 1 ms cycle, the stream needs $\frac{1088\ \text{bit}}{1\ \text{ms}}\approx 1.09\ \text{Mbit/s}$.

### TSN Building Blocks Used

| TSN function | Standard | Role for OPC UA PubSub |
| --- | --- | --- |
| Time synchronization (gPTP, the IEEE 802.1AS PTP profile for TSN) | IEEE 802.1AS | Common time base so that publishers, bridges, and subscribers agree on cycle start and offsets |
| Time-Aware Shaper (gate-based transmission windows on each egress port) | IEEE 802.1Qbv | Reserves a protected window per cycle for cyclic PubSub frames |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Shrinks guard bands so that short cycles are affordable |
| Per-stream filtering and policing (ingress size, time, and rate limits per stream) | IEEE 802.1Qci | Contains a faulty or malicious publisher at the edge |
| Frame replication and elimination for reliability (duplicate frames on disjoint paths) | IEEE 802.1CB | Zero-loss delivery of critical cyclic streams after a link or bridge failure |
| Stream reservation and configuration (CUC and CNC roles) | IEEE 802.1Qcc | Computes paths and schedules, and returns the transmit offset, VLAN, and priority to configure each publisher |
| Cyclic queuing and forwarding | IEEE 802.1Qch | Simplified alternative to per-stream gate schedules |
| Asynchronous traffic shaping | IEEE 802.1Qcr | Alternative for less strictly cyclic traffic without network-wide time |
| Industrial profile | IEC/IEEE 60802 | Selects and constrains TSN features for automation networks |

For industrial deployments, IEC/IEEE 60802 selects the TSN options and OPC UA FX uses them. The exact scope of the profile depends on the edition [Unverified].

### Cyclic Timing Model

PubSub for TSN defines timing offsets relative to the start of each publishing cycle, so that sampling, transmission, reception, and processing form a fixed pipeline aligned to the network time base.

| Parameter | Where | Meaning |
| --- | --- | --- |
| `PublishingInterval` | WriterGroup | Cycle time |
| `SamplingOffset` | Writer group message settings | When within the cycle the publisher samples its data |
| `PublishingOffset` | Writer group message settings | When within the cycle the NetworkMessage is transmitted |
| `ReceiveOffset` | DataSetReader message settings | Time by which the message is expected to have arrived |
| `ProcessingOffset` | DataSetReader message settings | When the subscriber's application processes the received data |

Field placement and naming follow the OPC 10000-14 edition in use [Unverified for specific editions].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" role="img" aria-label="OPC UA PubSub cyclic timing model (svg_diagram)">
<title>OPC UA PubSub Cyclic Timing Model (svg_diagram)</title>
<rect width="760" height="320" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">OPC UA PubSub Cyclic Timing Model (svg_diagram)</text>
<text x="30" y="72" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Publisher</text>
<text x="30" y="132" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Network</text>
<text x="30" y="192" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Subscriber</text>
<line x1="40" y1="250" x2="720" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="40" y1="40" x2="40" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<line x1="110" y1="40" x2="110" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<line x1="230" y1="40" x2="230" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<line x1="380" y1="40" x2="380" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<line x1="480" y1="40" x2="480" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<line x1="720" y1="40" x2="720" y2="250" stroke="#999999" stroke-width="1" stroke-dasharray="4 3" />
<rect x="110" y="52" width="60" height="30" rx="4" fill="#e3f2fd" stroke="#1f6feb" stroke-width="1.5" />
<text x="140" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sample</text>
<rect x="170" y="52" width="60" height="30" rx="4" fill="#eef2ff" stroke="#3b4a8c" stroke-width="1.5" />
<text x="200" y="71" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Encode</text>
<rect x="230" y="112" width="100" height="30" rx="4" fill="#fff3e0" stroke="#d9480f" stroke-width="1.5" />
<text x="280" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TAS window, hops</text>
<rect x="330" y="172" width="50" height="30" rx="4" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="355" y="191" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Receive</text>
<rect x="380" y="172" width="100" height="30" rx="4" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="430" y="191" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Decode, buffer</text>
<line x1="230" y1="82" x2="230" y2="112" stroke="#555555" stroke-width="1.5" />
<line x1="330" y1="142" x2="330" y2="172" stroke="#555555" stroke-width="1.5" />
<text x="40" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">t0</text>
<text x="110" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SamplingOffset</text>
<text x="230" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PublishingOffset</text>
<text x="380" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ReceiveOffset</text>
<text x="480" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ProcessingOffset</text>
<text x="720" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">t0 + PublishingInterval</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">All offsets are relative to a cycle start aligned to the gPTP time base. Values are illustrative.</text>
</svg>

The offsets must satisfy the ordering constraints below. These are design relations derived from the pipeline and are not quoted from the specification:

$$o_s + T_{sample}\le o_p,\qquad o_p + D_{net}^{max} + 2\epsilon_{sync}\le o_r,\qquad o_r + T_{rx}\le o_{pr}$$

where $o_s$, $o_p$, $o_r$, $o_{pr}$ are the sampling, publishing, receive, and processing offsets, $T_{sample}$ is sampling plus encoding time, $D_{net}^{max}$ is the worst-case network latency, $\epsilon_{sync}$ is the time synchronization error, and $T_{rx}$ is the subscriber stack's receive and decode time.

The **data age** at the moment of consumption is fixed by configuration:

$$A = o_{pr} - o_s$$

This is the practical benefit of a scheduled pipeline. The age of every value at the subscriber is constant and known, not a random variable.

**Key Points**

- A frame that arrives after the subscriber's `ReceiveOffset` is consumed in the next cycle or discarded, depending on the implementation, so latency jumps by one cycle.
- The publisher's actual transmit instant must fall inside the TAS window that the network has been configured to expect. If the publisher transmits early or late, PSFP gates can drop the frame, or the frame can miss its window at the first bridge.

### Mapping PubSub Parameters to TSN Configuration

In the 802.1Qcc fully centralized model, a **Centralized User Configuration (CUC)** collects stream requests, and a **Centralized Network Configuration (CNC)** computes and applies bridge configuration. Each PubSub stream is described to the CNC through the User/Network Interface (UNI) talker and listener groups.

| UNI element | Derived from PubSub configuration |
| --- | --- |
| `Interval` | WriterGroup `PublishingInterval` |
| `MaxFramesPerInterval` | Number of NetworkMessages per WriterGroup per cycle (typically 1) |
| `MaxFrameSize` | Fixed-layout NetworkMessage size plus Ethernet, VLAN, and any security overhead |
| `DataFrameSpecification` (destination MAC, VLAN ID, priority) | `NetworkAddressUrl` of the PubSubConnection (`opc.eth://...`) and the WriterGroup priority |
| `TimeAware` (`EarliestTransmitOffset`, `LatestTransmitOffset`, `Jitter`) | `PublishingOffset` and the publisher stack's transmit jitter |
| Listener `MaxLatency` | Constraint from `ReceiveOffset` minus `PublishingOffset` |
| `NumSeamlessTrees` | Redundancy requirement (802.1CB) |
| Returned `InterfaceConfiguration` (VLAN, priority, `TimeAwareOffset`) | Values applied to the PubSubConnection, WriterGroup priority, and `PublishingOffset` |

The returned time-aware offset is the key hand-off. The CNC decides when in the cycle the publisher must transmit. The engineering side then writes that value into the publisher's PubSub configuration, and the subscriber's offsets are set to match.

### OPC UA FX (Field eXchange)

OPC UA FX defines the layer above PubSub: how devices announce capabilities, how connections between them are established, and how the network is configured. It is meant for **controller-to-controller (C2C)** communication first and for **controller-to-device (C2D)** and device-to-device communication as the specification set matures [Unverified: release status of each part]. The specifications are published as parts of the OPC 10000 series (in the range Parts 80 to 84), covering overview and concepts, connecting devices and the information model, networks, and profiles [Unverified: part titles and numbering].

#### Core Concepts

| Concept | Meaning |
| --- | --- |
| **AutomationComponent** | A logical unit (controller, drive, I/O module) exposing the FX information model |
| **Asset** | A physical or logical item that the component represents |
| **FunctionalEntity** | A unit of automation function (for example a function block or program instance) with input and output variables |
| **ConnectionEndpoint** | A set of input or output variables of a FunctionalEntity, bound to a PubSub DataSet |
| **Connection** | A directed data relation from an output endpoint of one component (publisher) to an input endpoint of another (subscriber) |
| **ConnectionManager** | Object on each component with methods such as `EstablishConnections` and `CloseConnections`. Some releases also define a method to reserve communication identifiers [Unverified] |
| **Engineering tool (system configurator)** | An OPC UA client that reads capabilities, chooses connections, and calls the ConnectionManager methods |

#### Establishing a Connection

```mermaid
sequenceDiagram
    participant ENG as Engineering tool
    participant A as Component A, publisher
    participant B as Component B, subscriber
    participant CUC as CUC
    participant CNC as CNC
    ENG->>A: Read capabilities and endpoints, client/server
    ENG->>B: Read capabilities and endpoints, client/server
    ENG->>CUC: Stream request, interval, size, latency, redundancy
    CUC->>CNC: Join request, UNI talker and listener groups
    CNC->>CNC: Compute paths, gate schedules, policing, redundancy
    CNC-->>CUC: Status, VLAN, priority, transmit offset
    CUC-->>ENG: Network parameters for the stream
    ENG->>A: EstablishConnections, output endpoint, PubSub parameters, security group
    ENG->>B: EstablishConnections, input endpoint, PubSub parameters, security group
    A-->>B: Cyclic UADP frames over TSN
```

The CUC role can be played by the engineering tool, by a controller, or by a separate service, depending on the product [Unverified: the FX binding between the connection manager and a CUC is product-specific in some releases].

**Example**

An illustrative, vendor-neutral connection request, with structure following the concepts above rather than a real schema:



```
EstablishConnections (on Component B, subscriber)
  connection: "PLC_A.SpeedSetpoint -> DriveB.SpeedInput"
  input endpoint:   DriveB / FunctionalEntity "SpeedControl" / Inputs [Setpoint: Float, Enable: Boolean]
  publisher:        PublisherId 0x0A01, WriterGroupId 10, DataSetWriterId 1
  address:          opc.eth://01-00-5E-00-10-01:100.6
  publishingInterval: 2 ms
  offsets (us):     sampling 50, publishing 150, receive 200, processing 300
  fieldEncoding:    RawData, header layout fixed
  messageReceiveTimeout: 3 cycles
  security:         SecurityGroup "cell1-control", SignAndEncrypt
```

**Output** (illustrative result)



```
ConnectionResult
  status:            Good
  subscriberState:   Operational
  networkStatus:     Ready (CNC), accumulatedLatency 21700 ns
```

### Traffic Classes and Priorities

A typical converged plant network separates traffic types into classes. The mapping below is an illustrative design, not a normative assignment.

| Traffic type | Example content | Suggested class treatment |
| --- | --- | --- |
| Time synchronization | gPTP messages | Highest priority, express or protected |
| Isochronous cyclic real-time | PubSub frames with scheduled offsets | Scheduled window (Qbv), express if preemption is used, policed (Qci) |
| Non-isochronous cyclic | PubSub frames with looser timing | Reserved priority with shaping |
| Alarms and events | Fast alarm and diagnostic notifications | High priority, bounded rate |
| Network control | LLDP, spanning tree if used | Protected priority |
| Configuration and diagnostics | OPC UA Client/Server (`opc.tcp`), engineering | Middle priority, rate-limited |
| Best effort | IT traffic, file transfer, web | Lowest priority, uses remaining bandwidth and guard-band-free time |

OPC UA Client/Server sessions run over TCP, whose retransmissions and congestion control make it unsuitable for a scheduled window. Keeping it in a lower class isolates the cyclic path from engineering activity.

### Security

OPC UA has a security model at both layers, and TSN adds network-level protection.

**PubSub message security**

- Messages can be **signed** or **signed and encrypted**. The standard PubSub security policies are `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR`, which use AES in counter mode for encryption and HMAC-SHA256 for the signature.
- Keys come from a **Security Key Service (SKS)**. Publishers and subscribers fetch keys for a `SecurityGroup` through an authenticated OPC UA Client/Server call (the `GetSecurityKeys` method), so key distribution itself is protected by the client/server secure channel.
- Keys rotate on a lifetime (`KeyLifetime`) and are identified by a security token ID in the message header. Each message carries a nonce derived from a random part and a sequence number, which prevents reuse of a nonce with a key.
- The SKS is a dependency for **starting and rekeying** connections. Devices normally cache upcoming keys so that running streams do not depend on SKS availability during a cycle. Verify the caching behavior of your implementation.

**Client/Server security**

- X.509 application instance certificates, trust lists, and secure channels protect engineering and configuration access. Certificate lifecycle is often centralized through a Global Discovery Server or similar certificate management service.

**Network-level protection**

- **IEEE 802.1Qci** limits size, timing, and rate per stream at the edge, so a compromised publisher cannot flood the scheduled class.
- **IEEE 802.1X and IEEE 802.1AR** authenticate ports and devices.
- **MACsec (IEEE 802.1AE)** can protect links, but the timestamping and latency effects must be checked on timing paths.
- Port security, VLAN isolation, and filtering restrict who may send frames with the OPC UA EtherType or with gPTP.

**Key Points**

- Message security adds computation and message overhead (security header, signature). At short cycle times this cost must be included in `SamplingOffset`, `PublishingOffset`, and `ReceiveOffset`, and hardware crypto acceleration is often needed.
- Encryption protects confidentiality but not timing. An attacker who can inject frames into the scheduled window can still cause disruption, which is why Qci policing matters.

### Redundancy

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Network, per stream | IEEE 802.1CB replicates the stream on disjoint paths and eliminates duplicates | Configured by the CNC (`NumSeamlessTrees`). The 6-byte R-TAG must be counted in the frame size |
| Network, per network | IEC 62439-3 PRP or HSR | Frame formats are not interoperable with 802.1CB, so a gateway is needed to mix them |
| Ring | MRP (IEC 62439-2) | Fast reconvergence in tens of milliseconds, not zero recovery |
| Application | Two publishers or dual DataSetReaders using the message sequence numbers | Design-specific and needs deterministic handling of duplicates [Unverified: profile support] |
| Time | Multiple gPTP domains with separate grandmasters | Keeps schedules valid if one time source fails |

### Implementation on Linux

A software publisher reaches TSN behavior through four cooperating pieces: PTP-synchronized clocks, a time-aware qdisc, launch-time transmission, and a PubSub stack that supports fixed-layout messages.

**Example**

```bash
# 1. Synchronize the NIC clock and the system clock
ptp4l -f gPTP.cfg -i eth0 -m &
phc2sys -s eth0 -c CLOCK_REALTIME -w -m &

# 2. VLAN interface that maps socket priority 6 to PCP 6
ip link add link eth0 name eth0.100 type vlan id 100 \
    egress-qos-map 6:6 ingress-qos-map 6:6

# 3. Time-aware shaper: TC1 = cyclic PubSub (socket priority 6), TC0 = everything else
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 2 \
    map 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 \
    base-time 1700000000000000000 \
    sched-entry S 02 100000 \
    sched-entry S 01 900000 \
    flags 0x2 \
    clockid CLOCK_TAI

# 4. Launch-time qdisc on the cyclic queue (requires NIC support for launch time)
tc qdisc replace dev eth0 parent 100:2 etf clockid CLOCK_TAI delta 150000 offload
```

**Output** (illustrative)



```
$ tc qdisc show dev eth0
qdisc taprio 100: root refcnt 9 tc 2 map 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0
queues offset 0 count 1 offset 1 count 1
clockid TAI flags 0x2 base-time 1700000000000000000 cycle-time 1000000
        index 0 cmd S gatemask 0x2 interval 100000
        index 1 cmd S gatemask 0x1 interval 900000
qdisc etf 8003: parent 100:2 clockid TAI delta 150000 offload on deadline_mode off
```

Notes:

- The window layout here (100 µs cyclic, 900 µs other, 1 ms cycle) is an example. In a real system, the CNC or design tool computes it.
- The application sets socket priority 6 (`SO_PRIORITY`) and passes each frame's launch time with `SO_TXTIME`, computed from the cycle start plus `PublishingOffset`.
- Flag semantics, `etf` offload, and driver support depend on the kernel version and NIC [Unverified: check your platform].
- Some PubSub stacks build the Ethernet frame and VLAN tag themselves through a raw socket, which makes step 2 unnecessary for those frames.

#### Real-Time Levels in a PubSub Stack

| Level | Behavior | Typical determinism [Inference] |
| --- | --- | --- |
| Dynamic (general) | Full message encode and decode on every cycle, dynamic memory | Milliseconds of jitter, suitable for non-critical exchange |
| Fixed-size buffers | Pre-encoded message, only values and sequence numbers are updated | Tens of microseconds of jitter on a real-time OS |
| Direct value access | Fields are read and written directly from application memory | Lower CPU cost and jitter |
| Hardware offload | NIC or FPGA sends and receives cyclic frames | Sub-microsecond scheduling precision, cycles of a few hundred microseconds and below |

Open-source stacks such as open62541 expose comparable levels (for example fixed-size and direct-value-access modes) and include Ethernet PubSub examples with TSN launch-time transmission [Unverified: option names and support vary by release].

### Latency and Jitter Analysis

The end-to-end delay from sampling to consumption has two parts, the pipeline defined by the offsets and the network bound:

$$D_{net}^{max}=\sum_{h=1}^{n}\left(\frac{L+L_{ovh}}{R_h}+d_{proc,h}+d_{wait,h}+d_{prop,h}\right)$$

where $L$ is the frame length, $L_{ovh}$ is the wire overhead, $R_h$ is the link rate, $d_{proc,h}$ is the bridge processing delay, $d_{wait,h}$ is the wait for the gate to open, and $d_{prop,h}$ is propagation delay (about 5 ns per meter). With well-aligned schedules, $d_{wait,h}$ is small and bounded.

The required window at each hop is:

$$W_{gate}\ge J_{pub}+J_{net}+2\epsilon_{sync}$$

where $J_{pub}$ is the publisher's transmit jitter and $J_{net}$ is the jitter accumulated by upstream hops.

**Example**

Two controllers exchange a 200-byte DataSet every 2 ms across three bridges at 1 Gbit/s. With about 30 bytes of UADP overhead, the frame is 14 + 4 + 230 + 4 = 252 bytes, or 272 bytes on the wire (2176 bits), so each link transmission takes 2.18 µs.

- Transmission on 4 links: 4 × 2.18 = 8.7 µs.
- Bridge processing: 3 × 3 µs = 9 µs [Inference: device-dependent].
- Propagation over 4 links of 100 m: 4 × 0.5 = 2 µs.
- Network bound: $D_{net}^{max}\approx 19.7\ \mu s$.
- Synchronization margin with $\epsilon_{sync}=1\ \mu s$: $2\epsilon_{sync}=2\ \mu s$.

Choose offsets (in µs) of sampling 50, publishing 150, receive 200, processing 300:

- $150+19.7+2=171.7\le 200$, so the receive constraint holds with margin for the subscriber stack.
- Data age at consumption: $A=300-50=250\ \mu s$, constant every cycle.
- Bandwidth consumed: $\frac{2176\ \text{bit}}{2\ \text{ms}}\approx 1.09\ \text{Mbit/s}$ per stream, about 0.11% of a 1 Gbit/s link.

The processing figures are illustrative and must be measured on the actual devices.

### Comparison with Other Industrial Protocols over TSN

| Technology | Application layer | Use of TSN | Notes |
| --- | --- | --- | --- |
| **OPC UA FX** | OPC UA PubSub (UADP), OPC UA information model | Layer 2 UADP frames scheduled with 802.1Qbv, configured through 802.1Qcc | Vendor-neutral, information-model-based, controller-to-controller first |
| **PROFINET over TSN** | PROFINET RT | PROFINET traffic mapped to TSN mechanisms, with PI defining the mapping | Retains PROFINET engineering and device model [Unverified: feature set by release] |
| **EtherNet/IP over TSN** | CIP | ODVA integrates TSN mechanisms with CIP | Uses UDP/IP encapsulation of CIP [Unverified: specification status] |
| **CC-Link IE TSN** | CC-Link IE protocol | Built on TSN for synchronization and scheduling | CLPA ecosystem |
| **EtherCAT** | EtherCAT (on-the-fly processing) | Not TSN-based. It coexists through gateways or as a separate segment | Distributed clocks instead of gPTP |
| **Sercos** | Sercos | Sercos over TSN definitions exist in parallel to its native mode [Unverified] | Motion control focus |

The main differentiator of OPC UA over TSN is that the **same information model** used for engineering, diagnostics, and IT integration also describes the cyclic data. The other approaches keep separate device models or require translation.

### Deployment Patterns

| Pattern | Description |
| --- | --- |
| **Controller-to-controller across cells** | PLCs exchange cyclic data through FX connections, with a CNC scheduling the exchange |
| **Controller to drives and I/O** | FX-capable field devices publish and subscribe directly, as the C2D part of the standard matures |
| **Edge and cloud integration** | The same OPC UA information model is exposed through Client/Server or PubSub over MQTT to IT systems, while the cyclic path stays on TSN |
| **Brownfield coexistence** | An FX/TSN backbone connects to existing fieldbus segments through gateways that map process data into OPC UA DataSets |
| **Mixed with 5G** | A 5G system acts as a virtual TSN bridge, with the CNC configuring it for mobile or wireless cells [Unverified: maturity varies] |
| **Functional safety** | OPC UA Safety (OPC 10000-15) provides a safety layer over a black channel, which can run over the same TSN transport [Unverified: certification scope] |

### Interoperability and Conformance

- OPC UA products are tested against **profiles and conformance units** defined by the OPC Foundation, and certification labs test them. FX profiles define which capabilities a controller or device must support.
- Interoperability depends on all layers agreeing: PubSub parameters, header layout, field encoding, security policy, TSN features, and time synchronization profile.
- IEC/IEEE 60802 conformance for the network side and FX conformance for the application side are separate. A product can satisfy one without the other.
- Multi-vendor demonstrations and plugfests are the normal way to validate combinations. Treat published compatibility matrices as the authoritative source for a given release [Unverified].

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Subscriber in error state, `MessageReceiveTimeout` expired | Publisher not sending, wrong multicast MAC or VLAN, frames dropped by a Qci gate, or a bridge not forwarding the stream |
| Latency steps of exactly one cycle | Frame missed its TAS window or the subscriber's `ReceiveOffset`, due to publisher jitter or synchronization error |
| Frames dropped at the first bridge | Publisher transmits outside its assigned window, wrong PCP, or `MaxFrameSize` exceeded (for example by security or R-TAG overhead) |
| Correct data but changing values in fields | Layout mismatch: publisher and subscriber disagree on `DataSetMetaData`, field order, or encoding (RawData versus Variant) |
| Connection establishment fails | Incompatible security policy, missing certificate trust, SKS unreachable, or duplicate `PublisherId` and `WriterGroupId` |
| Works at 100 ms cycles, fails at 1 ms | Software stack jitter, missing launch-time support, or a non-real-time OS scheduling the publisher |
| Sporadic drops after a grandmaster change | Time error temporarily exceeds the window margin |
| Only one redundant path carries traffic | Topology lacks disjoint paths, a bridge lacks 802.1CB, or duplicate elimination is misconfigured |
| Best-effort traffic interferes with cyclic frames | Cyclic frames mapped to the wrong class, guard band too small, or no preemption or Qci protection |

### Design Guidance

- Start from the application's timing needs (cycle time, data age, tolerable jitter) and derive the offsets, then let the CNC confirm feasibility.
- Use **fixed layouts and RawData encoding** for cyclic DataSets, and keep variable-length data in acyclic Client/Server exchanges.
- Give the publisher's clock and the TAS the **same time base** (gPTP), and include the synchronization error and stack jitter in every window.
- Keep cycle times **harmonic** so that gate schedules stay short.
- Put Qci policing at the network edge and size the stream gate window from measured publisher jitter.
- Include security overhead (header, signature, encryption time) in frame size and offset calculations, and use hardware crypto for short cycles.
- Use 802.1CB (or another zero-recovery mechanism) only for streams that justify the doubled bandwidth, and monitor duplicate-elimination counters to detect silent path failure.
- Keep engineering traffic (`opc.tcp`) in a separate, rate-limited class.
- Define a **fail-safe behavior** for subscriber timeouts in the application, since PubSub itself only reports the state.
- Validate with hardware timestamps, per-stream counters, and gPTP offset monitoring, and compare the results with the CNC's computed latency.

**Conclusion**

OPC UA over TSN separates what data means from how it is delivered. OPC UA PubSub, with fixed-layout UADP messages on Layer 2 Ethernet, provides compact cyclic data with an information model that is shared with engineering and IT systems. TSN provides synchronized time, scheduled transmission windows, policing, and seamless redundancy. OPC UA FX adds standardized connection management and configuration, and the CUC/CNC architecture turns stream requirements into consistent schedules and device parameters. The result is an open, multi-vendor path toward converged industrial networks. Its costs are configuration complexity, dependence on accurate time synchronization, careful sizing of offsets and windows, and the need for real-time-capable stacks and hardware at the shortest cycle times.

**Related Topics**

- OPC UA PubSub (OPC 10000-14): DataSet metadata, message mappings, and security key services
- OPC UA FX specifications: connection management, engineering workflows, and profiles
- IEC/IEEE 60802 TSN profile for industrial automation
- IEEE 802.1Qcc CUC/CNC architecture and the UNI information model
- IEEE 802.1Qbv Time-Aware Shaper and schedule synthesis
- IEEE 802.1Qci Per-Stream Filtering and Policing for PubSub streams
- IEEE 802.1CB Frame Replication and Elimination for cyclic streams
- IEEE 802.1AS gPTP and redundant time domains
- OPC UA Safety over a black channel
- Linux TSN stack: `taprio`, `etf`, `SO_TXTIME`, and hardware launch-time offload
- 5G and TSN integration for wireless industrial cells