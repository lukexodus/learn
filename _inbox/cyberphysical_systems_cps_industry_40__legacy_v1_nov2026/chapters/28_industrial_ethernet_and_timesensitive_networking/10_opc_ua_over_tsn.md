## OPC UA over TSN


### Overview

**OPC UA over TSN** combines the OPC UA PubSub communication model with the deterministic Layer 2 services of IEEE 802.1 Time-Sensitive Networking (TSN). The goal is a single, vendor-neutral, standard Ethernet infrastructure that carries three kinds of traffic:

- hard real-time cyclic control data (controller-to-device and controller-to-controller)
- semantic, secure information-model access (Client/Server)
- best-effort IT traffic

The combination addresses a long-standing split in industrial networking. Fieldbus-derived real-time Ethernets (PROFINET IRT, EtherCAT, SERCOS III, EtherNet/IP with CIP Sync) are deterministic but proprietary at the lower layers. Plain OPC UA Client/Server is interoperable and semantically rich, but it is not deterministic.

### Foundational Concepts Refresher

**OPC UA PubSub (IEC 62541-14)** is a publish/subscribe model in which a Publisher sends DataSets (named collections of variable values) to Subscribers without a per-message request/response. Its main entities are `PublishedDataSet`, `DataSetWriter`, `WriterGroup`, `DataSetReader`, `ReaderGroup`, and `PubSubConnection`.

**UADP** (UA Datagram Protocol) is the compact binary message mapping of PubSub. It can run over UDP or directly over Ethernet Layer 2. It is the encoding normally used for real-time traffic.

**Time-Sensitive Networking (TSN)** is a family of IEEE 802.1/802.3 standards that add bounded latency, time synchronization, reliability, and resource management to standard Ethernet bridges and end stations.

**Streams** are unidirectional flows from one Talker to one or more Listeners, with defined timing and size requirements. TSN reserves resources for each stream.

### Architecture

The stack separates three planes. The **data plane** carries UADP over Layer 2 with VLAN priority. The **time plane** distributes a common clock with gPTP. The **management plane** configures streams and schedules, and in OPC UA FX it also establishes the application-level connections.

```mermaid
flowchart TD
    A["Application logic: IEC 61131-3 or IEC 61499 runtime"] --> B["OPC UA information model: AutomationComponent, FunctionalEntity"]
    B --> C["OPC UA PubSub: PublishedDataSet, WriterGroup, DataSetWriter"]
    C --> D["UADP NetworkMessage: binary, fixed layout, RawData"]
    D --> E["Ethernet L2: 802.1Q VLAN tag, EtherType 0xB62C"]
    E --> F["TSN data plane: Qbv, Qbu, Qci, CB"]
    F --> G["PHY: 100 Mb/s, 1 Gb/s, 10 Gb/s"]
    H["gPTP IEEE 802.1AS: common time base"] -.-> C
    H -.-> F
    I["OPC UA Client/Server: configuration, diagnostics, ConnectionManager"] --> B
    J["TSN configuration: CUC and CNC, 802.1Qcc"] -.-> F
```

### Mapping OPC UA PubSub onto Ethernet

#### Frame Structure

The Ethernet transport profile is identified by the URI `http://opcfoundation.org/UA-Profile/Transport/pubsub-eth-uadp`. Frames carry the IEEE-registered EtherType `0xB62C`.

| Field | Size (bytes) | Notes |
| --- | --- | --- |
| Destination MAC | 6 | Multicast (for example `01-00-5E-...`) or unicast |
| Source MAC | 6 | Publisher NIC |
| 802.1Q tag | 4 | TPID `0x8100`, PCP (3 bits), DEI (1 bit), VID (12 bits) |
| EtherType | 2 | `0xB62C` (OPC UA PubSub) |
| UADP NetworkMessage | variable | Headers + DataSetMessage payload |
| FCS | 4 | Frame check sequence |

The PCP value selects the traffic class. In a TSN bridge the PCP maps to an egress queue, and the queue's gate state is controlled by the time-aware shaper.

#### Address URL Format

Ethernet PubSub addresses take the form `opc.eth://<MAC>[:<VID>[.<PCP>]]`, for example `opc.eth://01-00-5E-7F-00-01:100.6`. This addresses multicast MAC `01-00-5E-7F-00-01` on VLAN 100 with priority 6. [Unverified: exact syntax and defaults may differ between specification editions and stack versions.]

#### UADP NetworkMessage Layout (Typical Minimal Real-Time Case)

| Element | Typical size (bytes) | Purpose |
| --- | --- | --- |
| Version and flags | 1–2 | UADP version, which optional headers are present |
| PublisherId | 1–8 | Identifies the Publisher (UInt16 commonly used) |
| GroupHeader | ~5 | WriterGroupId, SequenceNumber (loss detection) |
| PayloadHeader | ~3 | Message count, DataSetWriterId |
| DataSetMessage header | ~3 | Flags, sequence number |
| Field data | application-defined | Encoded as `RawData` for fixed-size layouts |

[Inference] A minimal real-time header overhead of roughly 12–20 bytes is typical. The actual value depends on the configured content masks.

#### Real-Time Friendly Encoding

For deterministic processing, Publishers and Subscribers use a **fixed message layout**:

- Every field has a fixed length and offset, so a Subscriber can read values at precomputed offsets without parsing.
- The `RawData` field encoding removes per-field type headers.
- The Publisher can pre-build the frame and update only the changed bytes and the sequence number before each transmission.
- Timed messaging parameters (publishing offset, sampling offset, receive offset, processing offset) align sampling, transmission, and consumption within the cycle.

### TSN Mechanisms Used

| Standard | Mechanism | Role for OPC UA PubSub |
| --- | --- | --- |
| IEEE 802.1AS-2020 | gPTP time synchronization | Common time base for schedules and timestamps |
| IEEE 802.1Qbv | Time-aware shaper (TAS) | Gate control lists open transmission windows for cyclic traffic |
| IEEE 802.1Qbu / 802.3br | Frame preemption | Shortens guard bands by interrupting low-priority frames |
| IEEE 802.1Qci | Per-stream filtering and policing | Protects the network from misbehaving or babbling talkers |
| IEEE 802.1CB | FRER (frame replication and elimination) | Seamless redundancy over disjoint paths |
| IEEE 802.1Qcc | Stream reservation and configuration | CUC/CNC models and the user/network interface |
| IEEE 802.1Qav | Credit-based shaper | Bandwidth shaping for less strict streams |
| IEEE 802.1Qcr | Asynchronous traffic shaping | Bounded latency without network-wide time scheduling |
| IEC/IEEE 60802 | TSN profile for industrial automation | Selects and constrains the above for factory networks |

### Configuration Models

IEEE 802.1Qcc defines three models:

1. **Fully distributed.** Talkers and Listeners signal requirements through a protocol (such as SRP), and bridges allocate resources hop by hop. This is limited in scheduled-traffic scenarios.
2. **Centralized network, distributed user.** A Centralized Network Configuration (CNC) entity computes and installs schedules, while end stations signal their own requirements.
3. **Fully centralized.** A Centralized User Configuration (CUC) collects stream requirements from end stations and engineering data and talks to the CNC through the user/network interface. The CNC computes gate control lists and configures bridges, typically with NETCONF/YANG. Industrial profiles favor this model.

[Inference] In OPC UA FX deployments, the controller or engineering function plays the CUC role, and the CNC is a separate network-side entity. The exact split depends on vendor architecture.

### OPC UA FX (Field eXchange)

**UAFX** is the OPC Foundation's specification set for interoperable field-level communication, covering controller-to-controller (C2C) and controller-to-device (C2D) use cases. It is published as part of the OPC 10000 series. [Unverified: exact part numbers within the 10000-8x range, and their publication status, should be checked against the current OPC Foundation release.]

#### Key Modeling Concepts

- **AutomationComponent (AC):** a logical device or controller that exposes its capabilities in the address space.
- **FunctionalEntity (FE):** a unit of functionality inside an AC (for example a drive control loop) that owns input and output data.
- **ConnectionEndpoint:** a typed input or output of an FE that can be wired to a peer's endpoint.
- **ConnectionManager:** an object on each AC with methods such as `EstablishConnections` and `CloseConnections`. A configuring client calls them to create a connection between two ACs.
- **Connection:** an engineered relationship that is realized as an OPC UA PubSub configuration (WriterGroup, DataSetWriter, DataSetReader) plus the QoS and timing parameters.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant ENG as Engineering or Controller (OPC UA Client)
    participant CUC as CUC
    participant CNC as CNC
    participant P as Publisher AC
    participant S as Subscriber AC
    ENG->>P: Read capabilities and endpoints (Client/Server)
    ENG->>S: Read capabilities and endpoints (Client/Server)
    ENG->>CUC: Stream requirements: period, max size, latency
    CUC->>CNC: Join request via 802.1Qcc user/network interface
    CNC-->>CUC: Stream parameters and schedule installed in bridges
    CUC-->>ENG: Stream configuration result
    ENG->>P: EstablishConnections
    ENG->>S: EstablishConnections
    P-)S: Cyclic UADP frames in scheduled window
    S-->>ENG: Diagnostics via Client/Server
```

Client/Server is used for the non-real-time phases (discovery, configuration, diagnostics, security key management). PubSub over TSN carries the cyclic payload.

### Timing Model

Within each cycle of length $T_c$, bridges and end stations execute a **gate control list** (GCL) that opens specific traffic-class gates for specific intervals. Cyclic OPC UA PubSub frames travel in a protected window, and other traffic is excluded from that window.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" role="img">
<rect width="780" height="290" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Time-Aware Shaper Cycle for OPC UA PubSub Traffic (svg_diagram)</text>
<text x="10" y="72" font-family="sans-serif" font-size="12" fill="#111111">TC0 gate: cyclic</text>
<text x="10" y="122" font-family="sans-serif" font-size="12" fill="#111111">TC1 gate: acyclic</text>
<text x="10" y="172" font-family="sans-serif" font-size="12" fill="#111111">TC2 gate: best effort</text>
<rect x="120" y="55" width="620" height="30" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="120" y="105" width="620" height="30" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="120" y="155" width="620" height="30" fill="#e5e7eb" stroke="#9ca3af" />
<rect x="120" y="55" width="124" height="30" fill="#4ade80" stroke="#166534" />
<text x="182" y="74" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#052e16">UADP cyclic</text>
<rect x="244" y="105" width="124" height="30" fill="#60a5fa" stroke="#1e3a8a" />
<text x="306" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0f172a">Diag / events</text>
<rect x="368" y="155" width="295" height="30" fill="#fde68a" stroke="#92400e" />
<text x="515" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#451a03">Best effort (IT traffic)</text>
<rect x="663" y="155" width="77" height="30" fill="#fca5a5" stroke="#991b1b" />
<text x="701" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#450a0a">guard band</text>
<line x1="120" y1="205" x2="740" y2="205" stroke="#111111" stroke-width="1.5" />
<line x1="120" y1="198" x2="120" y2="212" stroke="#111111" />
<line x1="244" y1="198" x2="244" y2="212" stroke="#111111" />
<line x1="368" y1="198" x2="368" y2="212" stroke="#111111" />
<line x1="663" y1="198" x2="663" y2="212" stroke="#111111" />
<line x1="740" y1="198" x2="740" y2="212" stroke="#111111" />
<text x="120" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0</text>
<text x="244" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">200 µs</text>
<text x="368" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">400 µs</text>
<text x="663" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">877 µs</text>
<text x="740" y="228" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">1000 µs (next cycle)</text>
<text x="390" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T_c = 1000 µs; guard band = one max-size frame (1542 B on wire) at 100 Mb/s ≈ 123 µs</text>
</svg>

#### Transmission Delay

For a frame with application payload $S$ bytes (UADP message) on a link of rate $R$ bits per second:

$$t_{tx} = \frac{(S + O_{eth}) \cdot 8}{R}$$

where the Ethernet overhead is $O_{eth} = 14 + 4 + 4 + 20 = 42$ bytes (MAC header, VLAN tag, FCS, preamble/SFD plus inter-frame gap).

#### End-to-End Latency Bound

For a scheduled stream traversing $n$ store-and-forward hops:

$$L_{e2e} = \sum_{h=1}^{n} \left( t_{tx,h} + t_{proc,h} + t_{prop,h} \right) + t_{wait}$$

where $t_{proc,h}$ is the bridge residence time, $t_{prop,h}$ is the cable propagation delay (about $5\ \text{ns/m}$), and $t_{wait}$ is the wait for the stream's window when frames are not aligned with the schedule. With a network-wide schedule that aligns Talker transmission to gate openings, $t_{wait}$ is bounded by design.

#### Schedule Feasibility

The cyclic window must accommodate all streams crossing a link, plus the guard bands:

$$\sum_{i \in \mathcal{S}} t_{tx,i} + N_{gb} \cdot t_{gb} \le T_c$$

Without preemption, the guard band must cover the largest competing frame:

$$t_{gb} \ge \frac{1542 \cdot 8}{R}$$

This gives $123.36\ \mu s$ at 100 Mb/s and $12.34\ \mu s$ at 1 Gb/s. With frame preemption (802.1Qbu), the guard band is reduced to approximately the time of a minimum preemptable fragment. [Inference] This is on the order of a microsecond or two at 1 Gb/s. It depends on the hardware implementation.

#### Link Utilization

$$U = \frac{1}{R} \sum_i \frac{(S_i + O_{eth}) \cdot 8}{T_i}$$

**Example**

A controller sends 16 streams, each with a 100 B UADP payload, every $T_c = 250\ \mu s$.

- Wire size per frame: $100 + 42 = 142$ B, which is $1136$ bits.
- Per-cycle load: $16 \times 1136 = 18176$ bits.
- At 100 Mb/s the per-cycle transmission time is $181.8\ \mu s$, so the cyclic window uses 72.7% of the cycle. The guard band and acyclic traffic would no longer fit.
- At 1 Gb/s the time is $18.2\ \mu s$ (7.3% of the cycle), which leaves ample room.

**Key Points**

- Short-cycle motion control (hundreds of microseconds) generally needs 1 Gb/s links or faster to leave headroom.
- Per-hop latency for a 142 B frame at 1 Gb/s is about $1.14\ \mu s$ transmission time. An assumed 2 µs bridge residence over 3 hops, plus 100 m of cable, gives roughly 10 µs end to end. Bridge residence times are device-dependent.

### Implementation Example on Linux

#### Time Synchronization

```bash
# gPTP (IEEE 802.1AS) on the TSN-capable NIC, using the linuxptp gPTP profile
ptp4l -i eth0 -f /usr/share/doc/linuxptp/configs/gPTP.cfg -m

# Synchronize the system clock (CLOCK_REALTIME) from the NIC's PTP hardware clock
phc2sys -s eth0 -c CLOCK_REALTIME --transportSpecific=1 -w -m
```

**Output** (illustrative values)

```text
ptp4l[1234.567]: master offset         -12 s2 freq   +1523 path delay       540
ptp4l[1235.567]: master offset           8 s2 freq   +1530 path delay       541
```

Once the servo is locked (`s2`), the offset typically settles to tens of nanoseconds, depending on hardware timestamping quality.

#### VLAN and Priority Mapping

```bash
# VLAN 100 interface; map socket priority 6 to 802.1Q PCP 6
ip link add link eth0 name eth0.100 type vlan id 100 \
    egress-qos-map 0:0 3:3 6:6
ip link set eth0.100 up
```

#### Time-Aware Shaper with taprio

```bash
# 1 ms cycle: 200 us cyclic, 200 us acyclic, 600 us best effort
# Priority 6 -> TC0 (cyclic), priority 3 -> TC1 (acyclic), everything else -> TC2
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 3 \
    map 2 2 2 1 2 2 0 2 2 2 2 2 2 2 2 2 \
    queues 1@0 1@1 2@2 \
    base-time 1000000000 \
    sched-entry S 01 200000 \
    sched-entry S 02 200000 \
    sched-entry S 04 600000 \
    flags 0x2 \
    clockid CLOCK_TAI

tc -s qdisc show dev eth0
```

**Key Points**

- `flags 0x2` requests full hardware offload of the schedule. It requires NIC and driver support, and support varies by kernel version and hardware. [Unverified: check the driver documentation for your NIC.]
- In software-only mode the kernel cannot guarantee gate-accurate transmission, so it is unsuitable for hard real-time use.
- `base-time` must be in the future and aligned to the PTP-disciplined TAI clock. All devices in the network need schedules consistent with that time base.

#### Publisher Configuration Sketch (open62541)

```c
/* Ethernet (Layer 2) UADP publisher connection. The API is version-dependent;
   verify against the open62541 release in use. */
UA_ServerConfig *config = UA_Server_getConfig(server);
UA_ServerConfig_addPubSubTransportLayer(config, UA_PubSubTransportLayerEthernet());

UA_PubSubConnectionConfig connectionConfig;
memset(&connectionConfig, 0, sizeof(connectionConfig));
connectionConfig.name = UA_STRING("UADP Ethernet Connection");
connectionConfig.transportProfileUri =
    UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-eth-uadp");
connectionConfig.enabled = UA_TRUE;

UA_NetworkAddressUrlDataType networkAddressUrl = {
    UA_STRING("eth0"),
    UA_STRING("opc.eth://01-00-5E-7F-00-01:100.6")  /* MAC, VLAN 100, PCP 6 */
};
UA_Variant_setScalar(&connectionConfig.address, &networkAddressUrl,
                     &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);

connectionConfig.publisherIdType = UA_PUBLISHERIDTYPE_UINT16;
connectionConfig.publisherId.uint16 = 2234;

UA_NodeId connectionIdent;
UA_Server_addPubSubConnection(server, &connectionConfig, &connectionIdent);
/* Next: add a PublishedDataSet, WriterGroup (with the cycle time and fixed-size
   real-time settings), and DataSetWriter with RawData field encoding. */
```

[Unverified] For deterministic operation, the publish callback should be driven by a dedicated real-time thread synchronized to the PTP clock. The stack's default timer-based publishing is not hard real-time.

#### Diagnostics

```bash
# Capture OPC UA PubSub frames by EtherType with hardware timestamps
tcpdump -i eth0 -j adapter_unsynced --time-stamp-precision=nano ether proto 0xb62c

# Inspect queue and gate statistics
tc -s qdisc show dev eth0
```

Wireshark includes a UADP dissector. Checking the `SequenceNumber` and inter-arrival time against $T_c$ reveals loss and jitter directly.

### Security

- **Message-level security:** UADP supports `Sign` and `SignAndEncrypt` modes (for example the AES-CTR based PubSub security policies with HMAC-SHA256 signatures). Security applies per WriterGroup, so cyclic traffic can be protected without per-connection handshakes.
- **Security Key Service (SKS):** Publishers and Subscribers obtain and rotate symmetric group keys, typically through an OPC UA method call (`GetSecurityKeys`) authenticated over a Client/Server session.
- **Hop-by-hop protection:** IEEE 802.1AE (MACsec) can complement message-level security, though its processing latency must be budgeted. [Inference] Using both can be redundant in some deployments.
- **Network protection:** Per-stream filtering and policing (802.1Qci) limits the damage from compromised or faulty talkers. TSN management interfaces (NETCONF/YANG) need their own authentication and authorization.
- **Latency impact:** Cryptographic processing adds per-frame delay. Hardware acceleration is usually required for sub-millisecond cycles. [Unverified: actual overhead varies significantly by platform.]

### Redundancy and Fault Handling

- **Subscriber supervision:** `MessageReceiveTimeout` on the DataSetReader detects missing frames. Setting it to a small multiple of the cycle time (commonly 2–3 cycles) is a typical practice. [Inference]
- **Sequence numbers:** `SequenceNumber` fields detect loss and duplication.
- **802.1CB FRER:** replicates frames over disjoint paths and eliminates duplicates at the receiver, giving seamless redundancy with no failover delay.
- **Ring redundancy:** protocols such as MRP, HSR, and PRP remain relevant in installed base. How they coexist with TSN scheduling depends on the profile and vendor. [Unverified]
- **Fail-safe behavior:** the application defines the substitute values or safe state if a Subscriber loses its input.

### Comparison with Other Industrial Ethernets

| Aspect | OPC UA over TSN | PROFINET IRT | EtherCAT | EtherNet/IP (CIP Sync / TSN) |
| --- | --- | --- | --- | --- |
| Real-time basis | Standard Ethernet + IEEE TSN | Specialized hardware scheduling | On-the-fly frame processing | Standard Ethernet, TSN in development |
| Information model | Built-in OPC UA models | GSDML/device models | ESI/CoE profiles | CIP objects, EDS |
| Vendor-neutral lower layers | Yes (IEEE) | Partly (IRT ASICs) | No (ETG-specific hardware) | Partly |
| Topology flexibility | Any TSN bridged topology | Line/ring/star | Primarily line/ring | Star/ring |
| Convergence with IT traffic | High | Moderate | Low | Moderate |
| Maturity | Emerging, rapidly growing | Very mature | Very mature | Mature |

[Inference] The rows on convergence and maturity reflect general industry positioning and vary by product generation and deployment.

### Design Guidelines and Pitfalls

| Concern | Guideline |
| --- | --- |
| Link speed | Use 1 Gb/s or higher for cycles below a few hundred microseconds |
| Cycle selection | Choose a base cycle and use integer multiples for other streams to simplify the schedule |
| Guard bands | Enable preemption where hardware supports it to reclaim window capacity |
| Time quality | Monitor gPTP offset and path delay. Poor synchronization breaks scheduling guarantees |
| Hardware support | Verify TSN features (Qbv, Qci, CB) on every bridge in the path, not only the end stations |
| Traffic mapping | Keep a documented map of PCP, traffic class, queue, and gate for the whole network |
| Policing | Enable Qci with limits matching the engineered stream parameters |
| Commissioning | Validate with hardware-timestamped captures, not application-level logs |
| Stack determinism | Run the publisher in a real-time thread with pre-allocated buffers and no dynamic allocation in the cycle |
| Interoperability | Test against the OPC Foundation's UAFX conformance and plug-test results where available |

**Key Points**

- OPC UA PubSub (UADP over Ethernet, EtherType `0xB62C`) provides the application-level data exchange model, and TSN provides deterministic delivery.
- gPTP, the time-aware shaper, per-stream filtering, and frame replication form the core TSN toolbox. IEC/IEEE 60802 selects the subset for industrial use.
- OPC UA FX adds an interoperable engineering model (AutomationComponents, FunctionalEntities, ConnectionManager) on top of PubSub for controller-to-controller and controller-to-device communication.
- Schedule feasibility is a calculable constraint on transmission time, guard bands, and cycle time. It should be verified during engineering, not discovered during commissioning.
- Client/Server remains essential for configuration, diagnostics, and security key management alongside the cyclic PubSub traffic.

**Conclusion**

OPC UA over TSN moves industrial real-time communication from proprietary, protocol-specific networks to a standardized, converged Ethernet infrastructure with a common semantic layer. Its determinism comes from the combination of synchronized time, scheduled transmission windows, and policed streams. Its interoperability comes from the OPC UA information model and the UAFX connection management. Practical success depends on careful schedule engineering, hardware that supports the required TSN features end to end, and real-time capable software stacks.

**Related Topics**

- IEEE 802.1AS gPTP: clock hierarchy, best master selection, and path delay measurement
- IEEE 802.1Qbv gate control list design and schedule synthesis algorithms
- IEEE 802.1Qcc CUC/CNC interfaces and YANG data models
- IEC/IEEE 60802 TSN profile for industrial automation
- OPC UA PubSub security: Security Key Service and key rotation
- OPC UA FX offline engineering and information models
- IEEE 802.1CB FRER and redundancy planning
- Asynchronous traffic shaping (802.1Qcr) for non-scheduled streams
- Linux real-time networking: `taprio`, `etf`, `SO_TXTIME`, and AF_XDP
- Conformance and interoperability testing for TSN and UAFX devices