## OPC UA over TSN


### Overview

**OPC UA over TSN** combines two technologies into a single vendor-neutral, standards-based communication stack for industrial automation:

- **OPC Unified Architecture (OPC UA)**: A platform-independent, service-oriented architecture (IEC 62541) providing information modeling, discovery, security, and two communication models: Client/Server and Publish/Subscribe (PubSub, defined in OPC UA Part 14).
- **Time-Sensitive Networking (TSN)**: A set of IEEE 802.1 standards extending standard Ethernet (IEEE 802.3) with time synchronization, bounded low latency, traffic scheduling, and reliability (seamless redundancy).

The combination provides deterministic, real-time Layer 2 transport for OPC UA PubSub (UADP over Ethernet), so controller-to-controller (C2C), controller-to-device (C2D), and device-to-cloud traffic can converge on one Ethernet network alongside best-effort IT traffic.

**Key Points**

- OPC UA supplies the **semantics** (what the data means, how it is modeled, secured, and discovered); TSN supplies the **determinism** (when and how reliably the data arrives).
- Real-time traffic uses **OPC UA PubSub** with the **UADP** message encoding mapped directly onto **Ethernet (EtherType 0xB62C)** with VLAN tagging, not TCP/IP.
- Client/Server sessions (TCP) continue to be used for configuration, diagnostics, and non-real-time access, carried as best-effort or lower-priority traffic.
- The effort is promoted by the OPC Foundation's **Field Level Communications (FLC) Initiative**, launched in 2018, with broad vendor participation (e.g., ABB, Beckhoff, B&R, Bosch Rexroth, Cisco, Siemens, and others). [Unverified: exact current membership list]

### Why Combine OPC UA and TSN

| Problem in Legacy Industrial Networks | How OPC UA over TSN Addresses It |
| --- | --- |
| Multiple incompatible fieldbuses (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, etc.) | One common Layer 2/Layer 7 stack |
| Proprietary real-time extensions or dedicated hardware | Standard IEEE 802 Ethernet switches and endpoints |
| Separate networks for control and IT | Converged network with traffic isolation via scheduling |
| Vendor-specific data semantics | OPC UA information models and Companion Specifications |
| Limited vertical integration (field to cloud) | Same data model from sensor to MES/cloud |
| Weak or absent security in legacy fieldbuses | OPC UA application-layer security on top of network-level controls |

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA over TSN Protocol Stack (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">OPC UA over TSN Stack (svg_diagram)</text>
<rect x="40" y="45" width="680" height="55" fill="#e8f0fe" stroke="#1a56db" />
<text x="380" y="68" text-anchor="middle" font-weight="bold">Application Layer</text>
<text x="380" y="88" text-anchor="middle">Information Models, Companion Specifications (PLCopen, PackML, Robotics, Machinery)</text>
<rect x="40" y="110" width="330" height="55" fill="#fff4e5" stroke="#c77700" />
<text x="205" y="133" text-anchor="middle" font-weight="bold">OPC UA Client/Server</text>
<text x="205" y="153" text-anchor="middle">Sessions, Services (non-real-time)</text>
<rect x="390" y="110" width="330" height="55" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="555" y="133" text-anchor="middle" font-weight="bold">OPC UA PubSub (Part 14)</text>
<text x="555" y="153" text-anchor="middle">Publisher / Subscriber, DataSets</text>
<rect x="40" y="175" width="330" height="50" fill="#fff4e5" stroke="#c77700" />
<text x="205" y="205" text-anchor="middle">UA Binary / TCP / TLS-like SecureChannel</text>
<rect x="390" y="175" width="330" height="50" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="555" y="205" text-anchor="middle">UADP Encoding + Security (Message Level)</text>
<rect x="40" y="235" width="330" height="45" fill="#f1f3f4" stroke="#5f6368" />
<text x="205" y="262" text-anchor="middle">TCP / IP</text>
<rect x="390" y="235" width="330" height="45" fill="#f1f3f4" stroke="#5f6368" />
<text x="555" y="262" text-anchor="middle">Ethernet Layer 2 (EtherType 0xB62C) + VLAN Tag</text>
<rect x="40" y="290" width="680" height="110" fill="#fce8e6" stroke="#d93025" />
<text x="380" y="312" text-anchor="middle" font-weight="bold">TSN Toolbox (IEEE 802.1 / 802.3)</text>
<text x="380" y="335" text-anchor="middle">Time Sync: 802.1AS-2020 | Scheduling: 802.1Qbv, 802.1Qbu/802.3br</text>
<text x="380" y="355" text-anchor="middle">Reliability: 802.1CB | Policing: 802.1Qci | Config: 802.1Qcc</text>
<text x="380" y="375" text-anchor="middle">Stream Reservation: 802.1Qat (SRP), Path Control: 802.1Qca</text>
<rect x="40" y="410" width="680" height="35" fill="#e8eaed" stroke="#3c4043" />
<text x="380" y="433" text-anchor="middle" font-weight="bold">Ethernet PHY/MAC (IEEE 802.3)</text>
</svg>

### Foundation: OPC UA PubSub

#### Publisher/Subscriber Model

OPC UA PubSub decouples data producers (**Publishers**) from data consumers (**Subscribers**). Unlike Client/Server, there is no session between the two. Data is published according to a configured **DataSetWriter** and consumed according to a **DataSetReader**.

Core PubSub entities:

| Entity | Role |
| --- | --- |
| **PublishedDataSet** | Defines the set of variables/events (DataSetMetaData + fields) to be published |
| **DataSetWriter** | Produces DataSetMessages from a PublishedDataSet |
| **WriterGroup** | Groups DataSetWriters; defines publishing interval, transport settings, and encoding (UADP/JSON) |
| **Connection** | Holds PubSub transport configuration (address, network interface) |
| **DataSetReader** | Filters and decodes DataSetMessages at the subscriber |
| **ReaderGroup** | Groups DataSetReaders for a connection |
| **SubscribedDataSet** | Target for received values (e.g., a TargetVariables mapping into the address space) |

#### Transport Mappings

| Mapping | Encoding | Use |
| --- | --- | --- |
| UDP multicast/unicast | UADP | Controller-to-controller on IP networks without TSN |
| **Ethernet (Layer 2)** | **UADP** | **Real-time, TSN-capable field networks** |
| MQTT | UADP or JSON | Cloud/IT integration, broker-based |
| AMQP | UADP or JSON | Enterprise messaging |

For TSN deployments the **Ethernet mapping with UADP** is the relevant one: it avoids the IP/UDP stack, reducing per-packet overhead and jitter.

#### UADP Message Structure

A UADP **NetworkMessage** typically contains:

1. **NetworkMessage Header**: version, flags, PublisherId, WriterGroupId
2. **Group Header** (optional): GroupVersion, NetworkMessageNumber, SequenceNumber
3. **Payload Header**: number and IDs of DataSetMessages
4. **Extended Network Message Header** (optional): timestamp, PicoSeconds
5. **Security Header** (optional): SecurityTokenId, nonce, footer size
6. **Payload**: one or more DataSetMessages
7. **Security Footer / Signature** (optional)

Fixed-layout (**RT**) DataSetMessages use a **Raw** field encoding with a pre-agreed static layout so that publishers and subscribers can copy field data directly from/to memory without dynamic decoding, which is essential for hard real-time performance.

### Foundation: TSN Toolbox

TSN is not a single protocol but a collection of IEEE standards. OPC UA over TSN uses a profile-driven subset.

#### Time Synchronization: IEEE 802.1AS (gPTP)

- A profile of IEEE 1588 (PTP) for Layer 2 networks.
- Establishes a common **working clock** across all nodes through a grandmaster clock selected via the Best Master Clock Algorithm (BMCA).
- Link delay is measured using peer-to-peer **peer delay** mechanism; each bridge acts as a transparent-style relay with residence time correction.
- Typical achievable synchronization accuracy is in the sub-microsecond range; actual accuracy depends on hardware timestamping and network topology. [Inference]

The essential synchronization relationship:

$$t_{slave} = t_{master} + \text{offset}_{corrected} + \text{delay}_{path}$$

with peer mean path delay:

$$d = \frac{(t_{4} - t_{1}) - (t_{3} - t_{2})}{2}$$

where $t_1,t_4$ are timestamps at the initiator and $t_2,t_3$ at the responder.

#### Scheduled Traffic: IEEE 802.1Qbv (Time-Aware Shaper)

The **Time-Aware Shaper (TAS)** uses a **Gate Control List (GCL)** per egress port. Each of the eight traffic-class queues has a gate that is open or closed at specific times within a repeating **cycle**.

- Gates for scheduled (real-time) queues open in exclusive time windows, guaranteeing no interference from other traffic.
- A **guard band** precedes scheduled windows so that a lower-priority frame that started transmitting cannot overrun into the protected window.

Guard band sizing (worst case, one maximum-size frame):

$$T_{guard} \geq \frac{L_{max} \cdot 8}{R}$$

where $L_{max}$ is the maximum frame size in bytes (including preamble, IFG, and overhead) and $R$ is the link rate in bit/s. For a 1518-byte frame plus overhead (~1542 bytes) at 100 Mbit/s, $T_{guard} \approx 123.4\ \mu s$; at 1 Gbit/s, $\approx 12.3\ \mu s$.

**Example GCL (cycle = 1 ms)**

| Window (µs) | Gate States (TC7..TC0) | Purpose |
| --- | --- | --- |
| 0 – 150 | `10000000` | Scheduled OPC UA PubSub (TC7) |
| 150 – 300 | `01000000` | Scheduled traffic class 6 (other cyclic) |
| 300 – 1000 | `00111111` | Best-effort / reserved / management |

#### Frame Preemption: IEEE 802.1Qbu / IEEE 802.3br

Allows an **express** frame to interrupt a **preemptable** frame mid-transmission. The interrupted frame is fragmented (mPackets) and resumed later. This reduces guard-band overhead because the lower-priority frame need not finish before a scheduled window begins. Both link partners must support and negotiate preemption (verified via LLDP/Verify-Response).

#### Per-Stream Filtering and Policing: IEEE 802.1Qci

Ingress policing based on **stream filters**, **stream gates**, and **flow meters**. It protects the network from misbehaving or malicious publishers by dropping frames that violate their reserved time window or bandwidth.

#### Frame Replication and Elimination for Reliability: IEEE 802.1CB (FRER)

Replicates frames of a stream over disjoint paths (e.g., a ring's two directions) and eliminates duplicates at the receiver using a sequence number. This provides **seamless redundancy** (zero recovery time) for single-point failures.

#### Configuration: IEEE 802.1Qcc

Defines stream reservation configuration models. Three models exist:

| Model | Description |
| --- | --- |
| **Fully Distributed** | End stations signal requirements via SRP; bridges configure themselves |
| **Centralized Network / Distributed User** | A **Central Network Controller (CNC)** configures bridges; end stations signal via SRP |
| **Fully Centralized** | A **CNC** configures bridges and a **Central User Configurator (CUC)** gathers end-station requirements; uses NETCONF/YANG |

Industrial deployments mainly use the **Fully Centralized** model.

#### Profiles: IEC/IEEE 60802

The **TSN Profile for Industrial Automation (IEC/IEEE 60802)** selects and constrains the TSN features (802.1AS-2020, 802.1Qbv, 802.1Qbu, 802.1CB, 802.1Qci, 802.1Qcc, etc.) for factory networks, defining configuration behavior, conformance classes, and interoperability requirements. [Unverified: final publication status and exact feature set across revisions]

### System Architecture and Configuration Flow

```mermaid
flowchart TD
    subgraph Engineering
        ENG[Engineering Tool]
    end
    subgraph TSN_Control_Plane
        CUC[CUC - Central User Configurator]
        CNC[CNC - Central Network Controller]
    end
    subgraph Network
        SW1[TSN Bridge 1]
        SW2[TSN Bridge 2]
    end
    subgraph End_Stations
        PUB[Talker / OPC UA Publisher]
        SUB[Listener / OPC UA Subscriber]
    end
    ENG -->|PubSub config, stream requirements| CUC
    CUC -->|Stream requests: talker/listener, period, size, latency| CNC
    CNC -->|NETCONF/YANG: GCL, FRER, Qci| SW1
    CNC -->|NETCONF/YANG: GCL, FRER, Qci| SW2
    CNC -->|Stream config: VLAN, PCP, offsets| CUC
    CUC -->|OPC UA PubSub config: Part 14 and Part 22| PUB
    CUC -->|OPC UA PubSub config: Part 14 and Part 22| SUB
    PUB -->|Scheduled UADP frames| SW1
    SW1 --> SW2
    SW2 -->|Scheduled UADP frames| SUB
```

#### Configuration Sequence

1. **Engineering**: Application designer defines PublishedDataSets, WriterGroups, and ReaderGroups.
2. **Stream Requirements**: The CUC derives TSN stream requirements per WriterGroup: publishing interval (period), max payload/frame size, and max end-to-end latency.
3. **Topology Discovery**: The CNC discovers topology using LLDP and NETCONF/YANG models for bridges.
4. **Schedule Computation**: The CNC computes a network-wide transmission schedule (offsets and GCLs), solving a constrained scheduling problem.
5. **Deployment**: The CNC pushes configuration to bridges (802.1Qbv GCLs, 802.1Qci filters, 802.1CB streams).
6. **Return to CUC**: The CNC returns stream parameters (destination MAC, VLAN ID, PCP, transmission offset) to the CUC.
7. **End-Station Configuration**: The CUC configures publishers/subscribers, typically via OPC UA methods defined by **OPC UA Part 22 (Base Network Model)** and PubSub configuration models in **Part 14**.
8. **Operation**: Publishers transmit in their assigned windows; subscribers receive within bounded latency.

#### OPC UA Part 22: Base Network Model

Part 22 of the OPC UA specification defines an information model for describing **network and TSN-related configuration** in a vendor-neutral manner, allowing OPC UA to expose and configure Ethernet interfaces, VLANs, and TSN parameters. [Unverified: exact scope and release state should be confirmed against the current specification version]

### Traffic Classes and Priority Mapping

Industrial TSN networks typically separate traffic into classes mapped onto IEEE 802.1Q **Priority Code Points (PCP)** and traffic class queues.

| Traffic Class | Typical PCP | Example Traffic | Delivery Mechanism |
| --- | --- | --- | --- |
| Isochronous / Scheduled | 7 (or 6) | Cyclic OPC UA PubSub, motion control | 802.1Qbv window |
| Cyclic, Non-isochronous | 5–6 | Less strict cyclic I/O | Strict priority or CBS |
| Network Control | 7/6 | PTP (gPTP), LLDP, SRP | Highest priority |
| Alarms/Events | 4 | Safety/alarm notifications | Priority queue |
| Best Effort | 0–3 | OPC UA Client/Server, HTTP, file transfer | Remaining bandwidth |

The exact PCP assignment is an implementation and profile decision; the table is illustrative.

#### Ethernet Frame with VLAN Tag for OPC UA PubSub

| Field | Size (bytes) | Value/Notes |
| --- | --- | --- |
| Destination MAC | 6 | Multicast (e.g., `01-00-5E-...` or reserved stream address) |
| Source MAC | 6 | Publisher NIC |
| 802.1Q Tag: TPID | 2 | `0x8100` |
| 802.1Q Tag: PCP/DEI/VID | 2 | PCP=priority, VID=VLAN ID |
| EtherType | 2 | `0xB62C` (OPC UA PubSub) |
| UADP NetworkMessage | 46–1500 | Payload, padded if needed |
| FCS | 4 | CRC-32 |

### Latency Analysis

The end-to-end latency of a scheduled stream across $n$ hops in a TSN network with a coordinated schedule is bounded by the sum of:

$$L_{e2e} = \sum_{i=1}^{n}\left( T_{tx,i} + T_{prop,i} + T_{proc,i} \right) + T_{wait}$$

where:

- $T_{tx,i} = \dfrac{8 \cdot L_{frame}}{R_i}$ is the transmission delay on hop $i$
- $T_{prop,i}$ is the propagation delay (~5 µs per km on copper/fiber)
- $T_{proc,i}$ is the bridge processing/store-and-forward delay
- $T_{wait}$ is the queue wait time, which is zero (or bounded by window alignment) for a well-coordinated schedule

**Worked Example**

Parameters: 3 hops, 100 Mbit/s links, 128-byte frames (plus 20 bytes preamble+IFG), ~10 m cables, $T_{proc} \approx 3\ \mu s$ per bridge.

$$T_{tx} = \frac{8 \cdot 148}{100 \times 10^{6}} = 11.84\ \mu s$$



$$L_{e2e} \approx 3 \cdot (11.84 + 0.05 + 3)\ \mu s \approx 44.7\ \mu s$$

(Real values depend on hardware; [Inference] hardware-specific bridge latencies can differ substantially.)

### Conformance and Profiles

Within the OPC UA specification, PubSub functionality is defined through **Facets** and **Profiles** in Part 7. Relevant TSN-oriented facets include:

| Facet (conceptual) | Purpose |
| --- | --- |
| PubSub UADP Publisher/Subscriber | Basic UADP messaging |
| PubSub Ethernet | Layer 2 transport mapping |
| PubSub Fixed Layout (RT) | Fixed-offset DataSetMessage layout for real-time |
| PubSub Security (SKS) | Message-level signing/encryption with Security Key Service |
| PubSub Configuration Model | Dynamic configuration through OPC UA methods |

[Unverified: exact facet names and URIs; verify against the current OPC UA Part 7 release]

### Security

OPC UA over TSN uses **defense in depth**:

#### Application Layer (OPC UA PubSub Security)

- **Message signing and encryption** of NetworkMessages using symmetric keys (e.g., AES-CTR with HMAC-SHA256 in `PubSub-Aes128-CTR` / `PubSub-Aes256-CTR` policies).
- **Security Key Service (SKS)** distributes group keys to publishers and subscribers (keys are rotated through **SecurityGroups** with a **SecurityTokenId**).
- Replay protection through sequence numbers and nonce construction.

#### Network Layer

- **802.1Qci** policing prevents bandwidth/time-window violations by rogue publishers.
- VLAN segmentation isolates traffic domains.
- **802.1X/MACsec (802.1AE)** can provide port authentication and link-layer encryption. [Inference: MACsec usage in deterministic industrial profiles may add latency and depends on hardware support]
- Authentication and authorization of TSN configuration (NETCONF over SSH/TLS) protects the control plane.

#### Security Design Considerations

| Threat | Mitigation |
| --- | --- |
| Spoofed publisher | PubSub message signing, SKS-managed keys, 802.1X port auth |
| Denial of service through flooding | 802.1Qci, port rate limiting, scheduled windows |
| Grandmaster tampering | gPTP authentication (where available), network segmentation, redundant grandmasters |
| Malicious CNC configuration | Authenticated, authorized NETCONF sessions; audit logging |
| Eavesdropping | Message encryption (Encrypt policy), MACsec |

### Practical Example: Fixed-Layout PubSub Publisher

The following example uses the open62541 C library (an open-source OPC UA stack) to illustrate a simplified Ethernet-based PubSub publisher configuration. API names and required build options may vary between library versions, and TSN-specific scheduling (e.g., launch-time offloading) requires platform support.

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <open62541/server_pubsub.h>

static UA_NodeId connectionId, publishedDataSetId, writerGroupId, dataSetWriterId;

static void addPubSubConnection(UA_Server *server, const char *iface) {
    UA_PubSubConnectionConfig cfg;
    memset(&cfg, 0, sizeof(cfg));
    cfg.name = UA_STRING("TSN-UADP-Connection");
    cfg.transportProfileUri =
        UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-eth-uadp");
    cfg.enabled = UA_TRUE;
    cfg.publisherIdType = UA_PUBLISHERIDTYPE_UINT16;
    cfg.publisherId.uint16 = 2234;

    /* Network address: interface name + destination multicast MAC */
    UA_NetworkAddressUrlDataType addr;
    addr.networkInterface = UA_STRING((char *)iface);
    addr.url = UA_STRING("opc.eth://01-00-5E-7F-00-01:8.3"); /* VLAN ID 8, PCP 3 */
    UA_Variant_setScalar(&cfg.connectionProperties.variant, &addr,
                         &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
    UA_Server_addPubSubConnection(server, &cfg, &connectionId);
}

static void addPublishedDataSet(UA_Server *server) {
    UA_PublishedDataSetConfig pds;
    memset(&pds, 0, sizeof(pds));
    pds.publishedDataSetType = UA_PUBSUB_DATASET_PUBLISHEDITEMS;
    pds.name = UA_STRING("TSN-DataSet");
    UA_Server_addPublishedDataSet(server, &pds, &publishedDataSetId);
}

static void addDataSetField(UA_Server *server, UA_NodeId variableNode, const char *alias) {
    UA_DataSetFieldConfig dsf;
    memset(&dsf, 0, sizeof(dsf));
    dsf.dataSetFieldType = UA_PUBSUB_DATASETFIELD_VARIABLE;
    dsf.field.variable.fieldNameAlias = UA_STRING((char *)alias);
    dsf.field.variable.promotedField = UA_FALSE;
    dsf.field.variable.publishParameters.attributeId = UA_ATTRIBUTEID_VALUE;
    dsf.field.variable.publishParameters.publishedVariable = variableNode;
    /* Raw encoding is required for fixed-layout real-time messages */
    dsf.field.variable.staticValueSourceEnabled = UA_TRUE;
    UA_Server_addDataSetField(server, publishedDataSetId, &dsf, NULL);
}

static void addWriterGroup(UA_Server *server) {
    UA_WriterGroupConfig wg;
    memset(&wg, 0, sizeof(wg));
    wg.name = UA_STRING("TSN-WriterGroup");
    wg.publishingInterval = 1.0;      /* 1 ms cycle */
    wg.enabled = UA_FALSE;
    wg.writerGroupId = 100;
    wg.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
    wg.rtLevel = UA_PUBSUB_RT_FIXED_SIZE; /* fixed layout real-time */
    UA_Server_addWriterGroup(server, connectionId, &wg, &writerGroupId);
}

static void addDataSetWriter(UA_Server *server) {
    UA_DataSetWriterConfig dsw;
    memset(&dsw, 0, sizeof(dsw));
    dsw.name = UA_STRING("TSN-Writer");
    dsw.dataSetWriterId = 62541;
    dsw.keyFrameCount = 10;
    UA_Server_addDataSetWriter(server, writerGroupId, publishedDataSetId, &dsw, &dataSetWriterId);
}
```

**Output** (conceptual, per cycle of 1 ms): An Ethernet frame with EtherType `0xB62C`, VLAN ID 8, PCP 3, containing a UADP NetworkMessage with PublisherId 2234, WriterGroupId 100, and a DataSetMessage from DataSetWriter 62541.

Notes:

- Real-time operation on Linux typically requires `SO_TXTIME`/`SCM_TXTIME` with an `etf` qdisc and `taprio` qdisc (Linux TAS implementation), PTP synchronization via `linuxptp` (`ptp4l`, `phc2sys`), and a PREEMPT_RT kernel. [Inference: actual jitter depends heavily on hardware and kernel tuning]
- Network interface must support hardware timestamping and, for launch-time transmission, compatible NIC features (e.g., Intel i210/i225).

### Practical Example: Linux TSN Endpoint Setup

```bash
# 1. Synchronize the PTP hardware clock to the gPTP grandmaster
ptp4l -i eth0 -f /etc/linuxptp/gPTP.cfg -m &

# 2. Synchronize system clock to the PHC
phc2sys -s eth0 -c CLOCK_REALTIME -w -m &

# 3. Configure a Time-Aware Shaper with taprio (1 ms cycle)
#    Queue map: 4 traffic classes; TC3 is the scheduled class
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 4 \
    map 0 0 1 1 2 2 3 3 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 1@3 \
    base-time 1000000000 \
    sched-entry S 08 150000 \
    sched-entry S 07 850000 \
    flags 0x2 \
    txtime-delay 500000 \
    clockid CLOCK_TAI

# 4. Add an ETF qdisc for launch-time transmission on the scheduled queue
tc qdisc replace dev eth0 parent 100:4 etf \
    clockid CLOCK_TAI delta 150000 offload
```

Key parameters:

| Parameter | Meaning |
| --- | --- |
| `num_tc` / `map` | Number of traffic classes and skb priority to TC mapping |
| `sched-entry S <mask> <ns>` | Gate state bitmask and interval duration in nanoseconds |
| `base-time` | Absolute start time of the schedule cycle |
| `flags 0x2` | Full hardware offload (where supported) |
| `etf ... offload` | Launch-time scheduling offloaded to the NIC |

Command syntax and supported flags vary across kernel and `iproute2` versions.

### Deployment Topologies

| Topology | Characteristics | Redundancy Approach |
| --- | --- | --- |
| Line | Simple, lowest cabling, no redundancy | None (or 802.1CB not possible) |
| Star | Central switch, common in cells | Dual star with FRER |
| Ring | Common in factory lines | 802.1CB FRER over both directions, or MRP/RSTP (non-seamless) |
| Hybrid | Combination across cells | Mix per segment |

### Application Domains

**Controller-to-Controller (C2C)**: Peer PLCs exchange synchronized state via PubSub (e.g., line coordination between machine cells from different vendors).

**Controller-to-Device (C2D)**: Real-time I/O and drive communication where the OPC UA FX (Field eXchange) specifications provide a standardized device-level interface. [Unverified: completeness of OPC UA FX coverage for all device classes]

**Vertical Integration**: The same PubSub data can be consumed by edge gateways that bridge to MQTT/JSON for analytics and cloud platforms.

**Motion Control**: Synchronized multi-axis applications require cycle times in the range of tens of microseconds to ~1 ms and jitter below ~1 µs. [Inference: requirements vary by application]

### OPC UA FX (Field eXchange)

**OPC UA FX** is the OPC Foundation's initiative (under the FLC Initiative) to define a comprehensive, interoperable **field-level** specification layered on OPC UA and TSN. It extends Part 14 PubSub with:

- **Connection management** for establishing/tearing down cyclic data connections between automation components (AutomationComponents, FunctionalEntities).
- **Information models** for Controller-to-Controller (UAFX C2C) and later Controller-to-Device communication.
- **Asset and configuration management** for commissioning and diagnostics.

In this model, an **AutomationComponent** exposes **FunctionalEntities** with inputs/outputs; a controller uses the **EstablishConnections** method to create PubSub connections among them, mapped onto TSN streams. [Unverified: exact method names and model structure should be confirmed against the current OPC UA FX specification]

### Comparison with Other Industrial Ethernet Approaches

| Aspect | OPC UA over TSN | PROFINET IRT | EtherCAT | EtherNet/IP (CIP Motion) |
| --- | --- | --- | --- | --- |
| Standards Body | OPC Foundation + IEEE | PI | ETG | ODVA |
| Real-time Mechanism | TSN (802.1Qbv etc.) | Proprietary time slots | Processing on the fly | CIP Sync (PTP) |
| Standard Ethernet Hardware | Yes (TSN-capable) | Special ASICs (IRT) | Special slave ASICs | Yes (with CIP Sync) |
| Mixed Traffic Convergence | Native | Limited | Via Ethernet-over-EtherCAT | Via QoS |
| Multi-Vendor Semantics | OPC UA information models | GSDML | ESI/CoE | EDS |
| Cycle Time Capability | Sub-ms to ms (hardware-dependent) | ~31.25 µs – ms | ~12.5 µs – ms | ms range |

Figures are indicative and depend on implementations. Many vendors also plan to run PROFINET and EtherNet/IP over TSN as part of TSN-based convergence.

### Design and Commissioning Checklist

1. **Define requirements**: cycle times, jitter tolerances, payload sizes, number of streams.
2. **Select hardware**: TSN-capable bridges (802.1AS-2020, 802.1Qbv at minimum) and endpoints with hardware timestamping.
3. **Plan time synchronization**: grandmaster placement, redundant grandmaster (hot standby), domain configuration.
4. **Plan traffic classes**: PCP-to-queue mapping consistent across all devices.
5. **Model data**: PubSub DataSets, fixed-layout messages, information models.
6. **Compute schedule** using a CNC or offline tool; verify worst-case latency.
7. **Configure security**: SKS, SecurityGroups, 802.1X, VLAN isolation.
8. **Validate**: measure synchronization offset, per-stream latency, jitter, and frame loss under worst-case background load.
9. **Monitor**: use OPC UA diagnostics and network telemetry (gPTP offset, queue drops, 802.1Qci counters).

### Common Pitfalls

**Key Points**

- **Mismatched PCP/queue mappings** across devices can cause scheduled frames to be placed in unscheduled queues.
- **Insufficient synchronization accuracy** causes frames to miss their gate windows; windows should include margin for clock error.
- **Ignoring guard bands** without preemption leads to interference from maximum-size best-effort frames.
- **Using dynamic (non-fixed-layout) DataSetMessages** in hard real-time paths adds encoding jitter.
- **Forgetting end-station scheduling**: network determinism is useless if the application or OS stack introduces jitter (requires real-time OS, NIC launch-time, CPU isolation).
- **Vendor-specific CNC/CUC interoperability**: standardized configuration interfaces are still maturing. [Inference]

### Conclusion

OPC UA over TSN delivers a unified, open stack for industrial communication: OPC UA PubSub over Ethernet with UADP provides secure, semantically rich, vendor-neutral data exchange, while IEEE 802.1 TSN features (802.1AS time synchronization, 802.1Qbv scheduled traffic, 802.1Qbu preemption, 802.1CB redundancy, 802.1Qci policing, 802.1Qcc configuration) provide bounded latency, low jitter, and high availability on standard Ethernet infrastructure. Successful deployments require coordinated design across data modeling, schedule computation, time synchronization, security, and end-station real-time behavior.

**Related Topics**

- OPC UA PubSub (Part 14) in depth: DataSetMetaData, message mapping, and SKS
- OPC UA FX (Field eXchange) specification and Controller-to-Device models
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- IEEE 802.1AS-2020 gPTP and multi-domain time synchronization
- IEEE 802.1Qbv scheduling algorithms and CNC schedule computation
- IEEE 802.1CB FRER and network redundancy design
- NETCONF/YANG models for TSN configuration (IEEE 802.1Qcw, 802.1Qcp)
- Linux TSN stack tuning (`taprio`, `etf`, `linuxptp`, PREEMPT_RT)
- OPC UA Security (SecureChannel, PubSub security policies, Security Key Service)
- Convergence with PROFINET over TSN and EtherNet/IP over TSN
- 5G and TSN integration for wireless industrial networks