## Data Distribution Service


### Overview

**Data Distribution Service (DDS)** is a data-centric publish/subscribe middleware standard, maintained by the **Object Management Group (OMG)**, for real-time, high-performance, and often safety- or mission-critical distributed systems. Unlike broker-based protocols such as MQTT and AMQP, DDS is **brokerless by default**: participants discover each other automatically and exchange data **peer-to-peer**, directly from publisher to subscribers. Its defining characteristics are a **global data space** (a shared, typed view of the data that all participants read and write), rich **Quality of Service (QoS)** policies, and a standardized wire protocol for interoperability.

The DDS family of OMG specifications includes:

| Specification | Purpose |
| --- | --- |
| **DDS** (DCPS, Data-Centric Publish-Subscribe) | The core API and behavior model; current major version is 1.4 |
| **DDSI-RTPS** (Real-Time Publish-Subscribe wire protocol) | The interoperable wire protocol, version 2.x (2.5 is the most recent revision I am aware of; verify against the OMG catalog) |
| **DDS-XTypes** (Extensible and Dynamic Topic Types) | Type system, type evolution, and dynamic types |
| **DDS-Security** | Authentication, access control, cryptography, logging |
| **DDS-RPC** | Request/reply pattern over DDS |
| **DDS-WEB / DDS-OpenAPI** | HTTP/REST access to a DDS data space |
| **DDS-TSN** | Mapping DDS traffic onto Time-Sensitive Networking |
| **IDL** (Interface Definition Language, version 4.x) | The language for defining data types |
| **DDS-I2I, DDS-PSM-Cxx/Java** | Language mappings and inter-implementation guidance |

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, DDS is used where **deterministic latency, high throughput, and fault tolerance** are required: robotics (it is the default middleware layer in **ROS 2**), autonomous vehicles, industrial control and motion systems, avionics, medical devices, defense systems, and OPC UA FX field-level communication (OPC UA PubSub over UDP and TSN occupies related territory). The Industrial Internet Consortium and the Industry IoT Consortium have also used DDS as a connectivity framework option.

**Key Points**

- DDS is **data-centric**: applications read and write typed **topics** in a shared data space, and the middleware manages delivery, history, and lifecycle of each data **instance**, rather than moving opaque messages between addressed endpoints.
- It is **decentralized**: there is no mandatory broker, so there is no single point of failure and no extra network hop.
- **QoS policies** (about 20 in the standard) are negotiated between each writer and reader, controlling reliability, durability, deadlines, latency budget, history depth, liveliness, ownership, and more.
- **Discovery** is automatic, through the RTPS Simple Discovery Protocol (multicast by default) or configured alternatives for networks where multicast is unavailable.
- Implementations include **eProsima Fast DDS**, **Eclipse Cyclone DDS**, **RTI Connext DDS**, **OpenDDS**, and others. Feature coverage, defaults, and performance vary by vendor and version, so verify against the product you deploy.

### Positioning Among IoT and Industrial Protocols

| Aspect | DDS | MQTT | AMQP | OPC UA (client/server) |
| --- | --- | --- | --- | --- |
| Architecture | Brokerless peer-to-peer, global data space | Central broker | Central broker | Client/server (PubSub variant exists) |
| Data model | Typed topics with keys and instances | Opaque payloads on string topics | Opaque bodies with properties | Rich information model |
| QoS | Extensive, per endpoint pair | 3 delivery levels | Acknowledgments, persistence | Session and subscription settings |
| Discovery | Automatic and dynamic | Client configures broker address | Client configures broker address | Endpoint discovery services |
| Latency profile | Microseconds to low milliseconds on a LAN | Milliseconds, broker-dependent | Milliseconds | Milliseconds |
| Transport | UDP (also TCP, shared memory, TSN) | TCP | TCP | TCP (UDP, TSN for PubSub) |
| Typical tier | Real-time control, robotics, edge | Telemetry from many constrained devices | Enterprise integration | Machine semantics and interop |
| Strength | Determinism, rich QoS, no broker | Scale and simplicity | Routing and reliability | Semantics and vendor interop |

DDS and MQTT are often **combined**: DDS handles real-time traffic inside a machine, cell, or vehicle, while a gateway republishes selected data to MQTT or AMQP for plant-wide and cloud consumers.

### Core Concepts

#### The Global Data Space

All applications that join the same **domain** share a conceptual global data space. A **Topic** names a data stream and binds it to a data **type**. Writers publish samples, readers receive samples, and the middleware matches them by topic name, type, and QoS compatibility.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>DDS Global Data Space (svg_diagram)</title>
<rect width="760" height="340" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">DDS Global Data Space (svg_diagram)</text>
<rect x="20" y="60" width="150" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="84" text-anchor="middle" font-weight="bold" fill="#0d47a1">Motion Controller</text>
<text x="95" y="102" text-anchor="middle" fill="#263238">DataWriter: AxisState</text>
<rect x="20" y="150" width="150" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="174" text-anchor="middle" font-weight="bold" fill="#0d47a1">Vision Node</text>
<text x="95" y="192" text-anchor="middle" fill="#263238">DataWriter: Detections</text>
<rect x="20" y="240" width="150" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="264" text-anchor="middle" font-weight="bold" fill="#0d47a1">Safety PLC</text>
<text x="95" y="282" text-anchor="middle" fill="#263238">Reader and Writer</text>
<ellipse cx="380" cy="178" rx="160" ry="110" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="380" y="130" text-anchor="middle" font-weight="bold" fill="#bf360c">Global Data Space (Domain 7)</text>
<text x="380" y="158" text-anchor="middle" fill="#263238">Topic: AxisState</text>
<text x="380" y="180" text-anchor="middle" fill="#263238">Topic: Detections</text>
<text x="380" y="202" text-anchor="middle" fill="#263238">Topic: SafetyCommand</text>
<text x="380" y="230" text-anchor="middle" fill="#37474f" font-size="11">QoS matched per writer/reader pair</text>
<rect x="590" y="60" width="150" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="84" text-anchor="middle" font-weight="bold" fill="#1b5e20">HMI</text>
<text x="665" y="102" text-anchor="middle" fill="#263238">DataReader: AxisState</text>
<rect x="590" y="150" width="150" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="174" text-anchor="middle" font-weight="bold" fill="#1b5e20">Analytics</text>
<text x="665" y="192" text-anchor="middle" fill="#263238">DataReader: all topics</text>
<rect x="590" y="240" width="150" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="264" text-anchor="middle" font-weight="bold" fill="#1b5e20">Edge Gateway</text>
<text x="665" y="282" text-anchor="middle" fill="#263238">Bridge to MQTT / cloud</text>
<line x1="172" y1="88" x2="260" y2="130" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<line x1="172" y1="178" x2="218" y2="178" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<line x1="172" y1="268" x2="260" y2="226" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<line x1="500" y1="130" x2="588" y2="90" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<line x1="540" y1="178" x2="588" y2="178" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<line x1="500" y1="226" x2="588" y2="266" stroke="#37474f" stroke-width="1.5" marker-end="url(#ddsArrow)" />
<text x="380" y="326" text-anchor="middle" fill="#37474f">The data space is logical. Samples travel directly from writers to matched readers, with no central broker.</text>
</svg>

#### Entity Hierarchy

| Entity | Role |
| --- | --- |
| **Domain** | An isolated communication universe identified by an integer **domain ID**. Participants in different domains cannot exchange data |
| **DomainParticipant** | An application's entry point into a domain; factory for all other entities |
| **Topic** | Name plus data type plus topic-level QoS |
| **Publisher** | Groups DataWriters and applies shared QoS (for example partition) |
| **DataWriter** | Writes typed samples to one topic |
| **Subscriber** | Groups DataReaders and applies shared QoS |
| **DataReader** | Receives samples of one topic, with `read` and `take` access |
| **Listener / WaitSet / Condition** | Mechanisms for event-driven or blocking notification (data available, subscription matched, deadline missed) |
| **ContentFilteredTopic / QueryCondition** | Reader-side filtering by content expression |
| **Type support** | Generated code that serializes and deserializes the data type |

```mermaid
flowchart TD
    D[Domain ID 7] --> DP[DomainParticipant]
    DP --> T[Topic: AxisState, type AxisState_t]
    DP --> PUB[Publisher]
    DP --> SUB[Subscriber]
    PUB --> DW[DataWriter]
    SUB --> DR[DataReader]
    DW -. writes samples .-> T
    T -. delivers samples .-> DR
    DR --> L[Listener or WaitSet]
```

#### Keys, Instances, and Samples

DDS is **data-centric**, so a topic type may declare **key fields**. Each distinct key value identifies an **instance**, a particular real-world object whose state changes over time.

- A **sample** is one update to an instance.
- The middleware tracks the **lifecycle** of each instance: alive, not-alive-disposed, or not-alive-no-writers.
- **History** and **resource limits** are applied per instance.

For example, a topic `AxisState` keyed by `axis_id` holds one instance per axis. The reader sees the latest position of axis 3 independently from axis 5, and a deadline or ownership rule applies per axis. This differs from MQTT, where a topic string is the only identity, and where "last known value per entity" requires retained messages and a topic naming convention.

### Type System and IDL

Data types are defined in **IDL** (Interface Definition Language), and a code generator produces language-specific type support (C, C++, Java, Python, C#, and others).

```idl
module Plant {
  enum MachineState { IDLE, RUNNING, FAULT };

  @appendable
  struct AxisState {
    @key unsigned long axis_id;      // key: one instance per axis
    double position_mm;
    double velocity_mm_s;
    double torque_nm;
    MachineState state;
    long long sample_time_ns;
  };

  @mutable
  struct Detection {
    @key string<32> camera_id;
    sequence<float, 4> bbox;         // bounded sequence
    float confidence;
    @optional string<64> label;
  };
};
```

#### XTypes Extensibility

The **XTypes** specification allows types to evolve while remaining interoperable:

| Extensibility | Annotation | Allowed Evolution |
| --- | --- | --- |
| **Final** | `@final` | No change; most compact and fastest to serialize |
| **Appendable** | `@appendable` | New members may be appended at the end |
| **Mutable** | `@mutable` | Members may be added, removed, or reordered, identified by member ID (with parameter-list serialization overhead) |

Related features include `@optional` members, `@key`, bounded strings and sequences, unions, bitsets, **type assignability rules** (a reader with a compatible type accepts a writer's data under the configured type consistency policy), and **dynamic types** (build and inspect types at run time, which tooling and gateways use). Choose the extensibility model deliberately: `@final` gives the best performance, while `@mutable` supports long-lived heterogeneous systems at some cost.

### Discovery

DDS participants find each other automatically. The standard wire protocol (RTPS) defines two phases.

1. **Participant discovery (SPDP, Simple Participant Discovery Protocol):** each participant periodically announces itself, by default via **UDP multicast** to a well-known port derived from the domain ID.
2. **Endpoint discovery (SEDP, Simple Endpoint Discovery Protocol):** matched participants exchange information about their writers and readers (topic, type, QoS) over reliable built-in channels, and the middleware creates **matches** when topic, type, and QoS are compatible.

The well-known port numbers follow a formula with a domain gain, participant gain, and offsets. With the default RTPS parameters ($PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$), the metatraffic multicast port for domain $d$ is:

$$P_{mc}(d) = PB + DG \cdot d + d_0$$

and the unicast port for participant index $p$ is:

$$P_{uc}(d,p) = PB + DG \cdot d + d_1 + PG \cdot p$$

So domain 0 uses multicast discovery port 7400, and domain 7 uses $7400 + 250 \times 7 = 9150$. Domain IDs above roughly 232 can overflow the available port range with default settings, which is why domain IDs are limited in practice. These constants are configurable and vendor defaults may differ.

| Discovery Mode | Description | Fit |
| --- | --- | --- |
| **Simple (multicast)** | Default; automatic on a LAN | Single subnet, lab, machine network |
| **Unicast initial peers** | Participants are given a list of peer addresses | Networks without multicast, such as many cloud and Wi-Fi setups |
| **Discovery Server** | A designated server (vendor feature, in Fast DDS for example) aggregates discovery to reduce traffic | Large systems with many participants |
| **Static discovery** | Endpoints are configured in advance, with no runtime exchange | Very small or tightly controlled systems |
| **Routing Service / gateways / cloud relays** | A router forwards between domains, subnets, or WAN links | Multi-site and cloud connectivity |

**Discovery traffic scaling.** With $N$ participants in simple discovery, each pair exchanges endpoint information, so announcement and match state grow roughly with $N^2$ in the worst case. Discovery servers, partitions, domain separation, and filtering of unneeded topics limit this growth [Inference: exact scaling depends on the implementation and the number of endpoints per participant].

### RTPS Wire Protocol

**RTPS (Real-Time Publish-Subscribe)** is the interoperable wire protocol, designed to run over unreliable, multicast-capable transports such as UDP, and it is the basis for interoperability between vendors that implement DDSI-RTPS.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>RTPS Message Structure (svg_diagram)</title>
<rect width="760" height="210" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">RTPS Message Structure (svg_diagram)</text>
<rect x="20" y="50" width="140" height="64" fill="#e3f2fd" stroke="#1565c0" />
<text x="90" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">RTPS Header</text>
<text x="90" y="94" text-anchor="middle" fill="#263238">"RTPS", version,</text>
<text x="90" y="107" text-anchor="middle" fill="#263238">vendor ID, GUID prefix</text>
<rect x="160" y="50" width="130" height="64" fill="#fff3e0" stroke="#e65100" />
<text x="225" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">INFO_TS</text>
<text x="225" y="94" text-anchor="middle" fill="#263238">source timestamp</text>
<rect x="290" y="50" width="130" height="64" fill="#fff3e0" stroke="#e65100" />
<text x="355" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">INFO_DST</text>
<text x="355" y="94" text-anchor="middle" fill="#263238">destination prefix</text>
<rect x="420" y="50" width="150" height="64" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="495" y="76" text-anchor="middle" font-weight="bold" fill="#4a148c">DATA / DATA_FRAG</text>
<text x="495" y="94" text-anchor="middle" fill="#263238">serialized sample</text>
<rect x="570" y="50" width="170" height="64" fill="#e8f5e9" stroke="#2e7d32" />
<text x="655" y="76" text-anchor="middle" font-weight="bold" fill="#1b5e20">HEARTBEAT / ACKNACK</text>
<text x="655" y="94" text-anchor="middle" fill="#263238">reliability control</text>
<text x="380" y="150" text-anchor="middle" fill="#37474f">One UDP datagram carries a header plus several submessages; several can be batched together.</text>
<text x="380" y="172" text-anchor="middle" fill="#37474f">Each endpoint is identified by a 16-byte GUID: a 12-byte participant prefix and a 4-byte entity ID.</text>
</svg>

| Submessage | Purpose |
| --- | --- |
| `DATA`, `DATA_FRAG` | Carry serialized samples, with fragmentation for large samples |
| `HEARTBEAT` | Writer announces the range of sequence numbers it holds |
| `ACKNACK` | Reader acknowledges received sequence numbers and requests missing ones |
| `GAP` | Writer states that certain sequence numbers are irrelevant (for example filtered) |
| `INFO_TS`, `INFO_DST`, `INFO_SRC`, `INFO_REPLY` | Context information for following submessages |
| `NACK_FRAG`, `HEARTBEAT_FRAG` | Fragment-level reliability |

**Reliable delivery** over UDP uses the **HEARTBEAT/ACKNACK** exchange, which is a selective-repeat scheme.

```mermaid
sequenceDiagram
    participant W as DataWriter
    participant R as DataReader
    W->>R: DATA seq 1
    W->>R: DATA seq 2 (lost in network)
    W->>R: DATA seq 3
    W->>R: HEARTBEAT first 1, last 3
    R-->>W: ACKNACK received 1 and 3, missing 2
    W->>R: DATA seq 2 (repair)
    W->>R: HEARTBEAT first 1, last 3
    R-->>W: ACKNACK all received
```

Samples are serialized with **CDR (Common Data Representation)**, in its original form or the XCDR2 encoding defined by XTypes (the exact encoding used depends on type extensibility and the negotiated representation).

### Quality of Service

QoS policies are attached to entities and **matched between writer and reader** using a **requested versus offered (RxO)** model: a writer *offers* a QoS level and a reader *requests* one, and they connect only if the offer is at least as strong as the request. An incompatibility raises an **incompatible QoS** status event on both sides, which is a common cause of "my reader gets no data".

| Policy | Entities | Purpose | RxO |
| --- | --- | --- | --- |
| **RELIABILITY** | Topic, Writer, Reader | `BEST_EFFORT` (no retransmission) or `RELIABLE` (retransmit until acknowledged, with a `max_blocking_time` on the writer) | Yes |
| **DURABILITY** | Topic, Writer, Reader | `VOLATILE`, `TRANSIENT_LOCAL` (writer retains samples for late joiners), `TRANSIENT`, `PERSISTENT` (survives restart, through a persistence service) | Yes |
| **HISTORY** | Topic, Writer, Reader | `KEEP_LAST(depth)` or `KEEP_ALL`, applied per instance | No |
| **RESOURCE_LIMITS** | Topic, Writer, Reader | Maximum samples, instances, samples per instance | No |
| **DEADLINE** | Topic, Writer, Reader | Maximum expected period between updates of an instance; a missed deadline raises an event | Yes |
| **LATENCY_BUDGET** | Topic, Writer, Reader | Hint on acceptable delivery delay, which lets the middleware batch | Yes |
| **LIFESPAN** | Topic, Writer | Samples expire after a duration | No |
| **LIVELINESS** | Topic, Writer, Reader | `AUTOMATIC`, `MANUAL_BY_PARTICIPANT`, `MANUAL_BY_TOPIC`, with a lease duration; detects dead writers | Yes |
| **OWNERSHIP** | Topic, Writer, Reader | `SHARED` or `EXCLUSIVE`; with exclusive ownership only the writer with the highest **OWNERSHIP_STRENGTH** supplies data for an instance | Yes |
| **DESTINATION_ORDER** | Topic, Reader, Writer | Order samples by reception time or by source timestamp | Yes |
| **PARTITION** | Publisher, Subscriber | Logical name filters (wildcards allowed) for grouping within a domain | Match on overlap |
| **PRESENTATION** | Publisher, Subscriber | Coherent and ordered access across several writers | Yes |
| **TIME_BASED_FILTER** | Reader | Limits update rate seen by a reader | No |
| **TRANSPORT_PRIORITY** | Topic, Writer | Hint to map data to a transport priority (for example DSCP) | No |
| **WRITER_DATA_LIFECYCLE** | Writer | Automatic disposal of unregistered instances | No |
| **READER_DATA_LIFECYCLE** | Reader | Delay before purging instance state | No |
| **ENTITY_FACTORY** | Factories | Whether child entities are auto-enabled | No |
| **USER_DATA, TOPIC_DATA, GROUP_DATA** | Various | Opaque application metadata sent during discovery | No |

**Compatibility ordering for common RxO policies**

- Reliability: `RELIABLE` ≥ `BEST_EFFORT`. A best-effort writer does **not** match a reliable reader.
- Durability: `PERSISTENT` ≥ `TRANSIENT` ≥ `TRANSIENT_LOCAL` ≥ `VOLATILE`. A volatile writer does not match a transient-local reader.
- Deadline: the writer's offered period must be **less than or equal to** the reader's requested period.
- Liveliness lease: the writer's lease must be less than or equal to the reader's.
- Ownership kind must be identical.

**Deadline example.** If a motion controller publishes axis state every 1 ms and a reader requests a 5 ms deadline, the match succeeds when the writer offers a deadline of 1 to 5 ms. A missed deadline raises a status callback, which a safety application can map to a fault reaction.

**QoS profiles for common patterns**

| Pattern | Reliability | Durability | History | Notes |
| --- | --- | --- | --- | --- |
| High-rate sensor stream | `BEST_EFFORT` | `VOLATILE` | `KEEP_LAST(1)` | Latest value matters; loss acceptable |
| Command or event | `RELIABLE` | `VOLATILE` | `KEEP_ALL` or deep `KEEP_LAST` | No command may be lost |
| Configuration or state | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(1)` | Late joiners receive current state (analogous to MQTT retained messages) |
| Alarm | `RELIABLE` | `TRANSIENT_LOCAL` | `KEEP_LAST(n)` | Late-joining operators see recent alarms |
| Redundant controllers | `RELIABLE` | `VOLATILE` | `KEEP_LAST(1)` | `EXCLUSIVE` ownership with strengths for failover |

### Delivery Semantics and Latency

DDS reliability is configured per writer/reader pair, and it offers per-instance ordering guarantees (the default destination order is by reception time, and source-timestamp ordering is available). End-to-end latency on a LAN is the sum of serialization, queueing, transport, and deserialization:

$$L_{e2e} = t_{ser} + t_{queue} + t_{net} + t_{deser}$$

On a quiet LAN, with `@final` types and a small payload, vendors report latencies in the tens of microseconds, and shared memory transports for same-host communication can be faster still [Unverified: figures are vendor- and hardware-specific, so benchmark with your own payloads, QoS, and network].

For reliable delivery, the writer's history depth bounds how many samples can be repaired. A writer publishing at rate $f$ (samples/s) with a repair window $T_r$ (the time it may take for a reader to detect loss and request repair) needs at least:

$$D_{history} \geq f \cdot T_r$$

For $f = 1000$ Hz and $T_r = 50$ ms, a depth of at least 50 samples per instance keeps repairs possible. Undersized history causes unrecoverable gaps for slow or recovering readers.

**Bandwidth estimate.** For $N_w$ writers publishing $S$-byte samples at rate $f$ to $N_r$ readers over unicast, aggregate network load is approximately:

$$B \approx N_w \cdot f \cdot (S + H) \cdot N_r$$

where $H$ is per-sample protocol overhead (RTPS submessage headers, typically a few tens of bytes). Multicast delivery makes the load independent of $N_r$ on supported networks:

$$B_{mc} \approx N_w \cdot f \cdot (S + H)$$

### Transports

| Transport | Typical Use | Notes |
| --- | --- | --- |
| **UDP/IPv4, UDP/IPv6** | Default for LAN and WAN | Supports multicast on suitable networks |
| **Shared memory** | Processes on the same host | Avoids network stack, lowest latency; offered by several vendors |
| **Intra-process** | Participants in the same process | Zero-copy delivery within one process |
| **TCP** | WAN, firewalled, or multicast-unfriendly networks | Vendor-specific or optional; no RTPS-over-TCP standard in every product |
| **TLS over TCP** | Secured WAN links | Vendor feature |
| **TSN (Time-Sensitive Networking)** | Deterministic Ethernet in factories | Via DDS-TSN and vendor integration |
| **Zero-copy / loaned samples** | Large data (images, point clouds) | Writer and reader share the buffer, subject to vendor support and type constraints |
| **Serial and constrained links** | Microcontroller targets | **DDS-XRCE** (eXtremely Resource Constrained Environments) lets tiny clients talk to a DDS **Agent** that acts on their behalf |

**DDS-XRCE** is the way DDS reaches microcontrollers. A small client (implemented by, for example, Micro XRCE-DDS, used in **micro-ROS**) connects over serial, UDP, or TCP to an Agent running on a more capable machine. The Agent creates DDS entities on the client's behalf, which introduces a broker-like intermediary for those clients while the rest of the system remains brokerless.

### Security (DDS-Security)

The DDS-Security specification defines a plug-in architecture with standard built-in plugins.

| Service | Built-in Mechanism | Function |
| --- | --- | --- |
| **Authentication** | PKI with X.509 certificates, DH key agreement | Verifies participant identities against a Certificate Authority |
| **Access Control** | Signed **permissions** XML documents and a **governance** document | Domain-wide rules and per-participant rights to publish or subscribe on topics |
| **Cryptography** | AES-GCM (with GMAC for signing only) | Encrypts or signs payloads and submessages, with per-endpoint keys |
| **Logging** | Logging plugin | Records security events |
| **Data Tagging** | Optional plugin | Attaches security labels to data |

**Governance** defines domain-wide policy: whether discovery is protected, whether topic names are visible, and for each topic whether data is encrypted, signed, or plain, and whether reads and writes require authorization. **Permissions** are signed grants that state which topics a participant (identified by its certificate subject name) may publish or subscribe to, and for which domains and validity period.

```xml
<!-- Excerpt: permissions grant (illustrative; exact schema and tags follow the DDS-Security spec) -->
<permissions>
  <grant name="MotionController">
    <subject_name>CN=motion-ctrl-01,O=PlantA</subject_name>
    <validity><not_before>2026-01-01T00:00:00</not_before>
              <not_after>2027-01-01T00:00:00</not_after></validity>
    <allow_rule>
      <domains><id>7</id></domains>
      <publish><topics><topic>AxisState</topic></topics></publish>
      <subscribe><topics><topic>SafetyCommand</topic></topics></subscribe>
    </allow_rule>
    <default>DENY</default>
  </grant>
</permissions>
```

**Hardening checklist**

- Use per-participant certificates with a private CA, and rotate and revoke them on a schedule.
- Use `DENY` as the default rule and grant least-privilege topic rights.
- Protect discovery as well as data, because topic names and endpoint metadata reveal system structure.
- Treat writes to command topics as control-plane access to physical equipment: authorize narrowly, validate values and machine state in the receiver, and audit.
- Use separate **domains** and network segments (VLANs, firewalls, IEC 62443 zones and conduits) for safety, control, and IT-facing traffic.
- Account for the CPU and latency cost of encryption, and test it on target hardware.
- Restrict multicast and UDP ports at network boundaries, and rate-limit exposed endpoints.

### Content Filtering, Partitions, and Domains

Three mechanisms limit who sees which data, and they differ in where filtering happens.

| Mechanism | Scope | Behavior |
| --- | --- | --- |
| **Domain ID** | Strongest isolation | Separate discovery and data space; no data crosses domains without a router |
| **Partition** | Within a domain, Publisher/Subscriber level | String-based logical grouping (for example `line1`, `line*`); matching partitions are required for data flow |
| **Content-filtered topic** | Reader side | SQL-like expression on sample fields (for example `torque_nm > 50 AND axis_id = 3`); many implementations filter on the writer side to save bandwidth |
| **Time-based filter** | Reader side | Downsamples to a maximum rate |



```
ContentFilteredTopic: HighTorque
  expression:  "torque_nm > %0 AND axis_id = %1"
  parameters:  ["50.0", "3"]
```

### Patterns

#### Request/Reply (DDS-RPC)

DDS is publish/subscribe, so request/reply is layered on top using two topics with correlation identifiers (a request topic and a reply topic, with a sample identity to match replies). DDS-RPC standardizes this and is supported by several vendors.

```mermaid
sequenceDiagram
    participant C as Requester
    participant S as Replier
    C->>S: Request topic: sample (request id 42)
    S-->>C: Reply topic: sample (related request id 42)
    Note over C,S: Matching uses the sample identity,<br/>and each side needs a matched writer and reader
```

#### Redundancy and Failover

Two controllers publish the same topic with `OWNERSHIP = EXCLUSIVE`, strengths 100 (primary) and 50 (backup), and a `LIVELINESS` lease of 200 ms. Readers accept data from the primary only. If the primary stops asserting liveliness, the lease expires, and readers switch to the backup writer automatically, without application logic. The achievable failover time is bounded by the lease duration plus detection and match latency.

#### Late-Joiner State

A writer with `DURABILITY = TRANSIENT_LOCAL` and `HISTORY = KEEP_LAST(1)` delivers the current state of every instance to any reader that joins later, and the reader sets a matching durability. This gives MQTT-retained-message behavior per instance, but it only lasts as long as the writer participant stays alive (unless a `TRANSIENT` or `PERSISTENT` durability service is used).

#### Bridging to MQTT, OPC UA, and Cloud

| Bridge | Approach |
| --- | --- |
| **DDS to MQTT** | A gateway maps topic and instance to an MQTT topic tree (for example `Plant/AxisState/<axis_id>`), serializes to JSON or Protobuf, and republishes selected data upstream. Reverse mapping handles commands |
| **DDS to OPC UA** | Map IDL structures to OPC UA object types; OPC UA is richer semantically and DDS is faster at the control level |
| **DDS to cloud** | Vendor routing services or WebSocket/TCP/TLS relays carry data across WAN links; Web-enabled DDS (DDS-WEB) exposes REST access |
| **DDS to ROS 2** | ROS 2 uses DDS (or other RMW layers, such as Zenoh) beneath its API; ROS 2 topic names are mapped to DDS topics with a `rt/` prefix |

### Practical Examples

#### Example: Defining and Generating Types

```bash
# eProsima Fast DDS: generate C++ from IDL
fastddsgen -replace -d gen AxisState.idl

# Eclipse Cyclone DDS: generate C from IDL
idlc -o gen AxisState.idl
```

Tool names, options, and generated file layouts vary by vendor and version.

#### Example: Publisher and Subscriber (Python, Cyclone DDS)

This sketch uses the `cyclonedds` Python binding. APIs differ between versions and vendors.

```python
# axis_types.py
from dataclasses import dataclass
from cyclonedds.idl import IdlStruct
from cyclonedds.idl.annotations import key
from cyclonedds.idl.types import int64

@dataclass
class AxisState(IdlStruct, typename="Plant.AxisState"):
    axis_id: int
    position_mm: float
    velocity_mm_s: float
    torque_nm: float
    sample_time_ns: int64
    key("axis_id")
```

```python
# publisher.py
import time
from cyclonedds.domain import DomainParticipant
from cyclonedds.topic import Topic
from cyclonedds.pub import DataWriter
from cyclonedds.core import Qos, Policy
from cyclonedds.util import duration
from axis_types import AxisState

dp = DomainParticipant(7)                              # domain ID 7
topic = Topic(dp, "AxisState", AxisState)

qos = Qos(
    Policy.Reliability.BestEffort,                     # high-rate sensor stream
    Policy.Durability.Volatile,
    Policy.History.KeepLast(1),
    Policy.Deadline(duration(milliseconds=5)),         # promise an update every 5 ms
)
writer = DataWriter(dp, topic, qos=qos)

pos = 0.0
while True:
    pos += 0.01
    writer.write(AxisState(axis_id=3, position_mm=pos, velocity_mm_s=10.0,
                           torque_nm=12.5, sample_time_ns=time.time_ns()))
    time.sleep(0.001)
```

```python
# subscriber.py
from cyclonedds.domain import DomainParticipant
from cyclonedds.topic import Topic
from cyclonedds.sub import DataReader
from cyclonedds.core import Qos, Policy
from cyclonedds.util import duration
from axis_types import AxisState
import time

dp = DomainParticipant(7)
topic = Topic(dp, "AxisState", AxisState)

qos = Qos(
    Policy.Reliability.BestEffort,                     # must not be stronger than the writer's offer
    Policy.Durability.Volatile,
    Policy.History.KeepLast(1),
    Policy.Deadline(duration(milliseconds=10)),        # requested deadline >= offered deadline
)
reader = DataReader(dp, topic, qos=qos)

while True:
    for sample in reader.take(N=100):                  # take removes samples; read leaves them
        latency_us = (time.time_ns() - sample.sample_time_ns) / 1000
        print(f"axis={sample.axis_id} pos={sample.position_mm:.2f} latency~{latency_us:.0f} us")
    time.sleep(0.01)
```

**Output**

Illustrative console output (values vary; measuring latency this way assumes synchronized clocks on both ends):



```
axis=3 pos=12.41 latency~85 us
axis=3 pos=12.42 latency~79 us
axis=3 pos=12.43 latency~91 us
```

#### Example: Waiting for Events with a Listener (Python, Cyclone DDS)

```python
from cyclonedds.core import Listener

class AxisListener(Listener):
    def on_requested_deadline_missed(self, reader, status):
        print(f"Deadline missed: total={status.total_count} -> trigger safe state")

    def on_requested_incompatible_qos(self, reader, status):
        print(f"QoS mismatch with a writer; last policy id={status.last_policy_id}")

    def on_subscription_matched(self, reader, status):
        print(f"Matched writers: {status.current_count}")

reader = DataReader(dp, topic, qos=qos, listener=AxisListener())
```

Listener callbacks run on middleware threads, so keep them short and hand work to application threads.

#### Example: ROS 2 QoS Selection (rclpy)

ROS 2 exposes DDS QoS through named profiles, which makes the mapping concrete.

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy
from std_msgs.msg import Float64

class Torque(Node):
    def __init__(self):
        super().__init__("torque_monitor")
        sensor_qos = QoSProfile(reliability=ReliabilityPolicy.BEST_EFFORT,
                                durability=DurabilityPolicy.VOLATILE,
                                history=HistoryPolicy.KEEP_LAST, depth=1)
        self.create_subscription(Float64, "torque", self.cb, sensor_qos)

    def cb(self, msg):
        self.get_logger().info(f"torque={msg.data:.2f}")

rclpy.init(); rclpy.spin(Torque())
```

The RMW (middleware) layer is selected with the `RMW_IMPLEMENTATION` environment variable, for example `rmw_cyclonedds_cpp` or `rmw_fastrtps_cpp`.

#### Example: Cyclone DDS Configuration for Unicast Discovery

For networks without multicast, list peers explicitly. Element names and defaults vary by version.

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="7">
    <General>
      <Interfaces><NetworkInterface name="eth1"/></Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <Peers>
        <Peer address="10.10.1.11"/>
        <Peer address="10.10.1.12"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

```bash
export CYCLONEDDS_URI=file:///etc/cyclonedds/plant.xml
```

#### Example: Fast DDS XML QoS Profile

```xml
<profiles xmlns="http://www.eprosima.com">
  <data_writer profile_name="axis_writer">
    <qos>
      <reliability><kind>BEST_EFFORT</kind></reliability>
      <durability><kind>VOLATILE</kind></durability>
      <deadline><period><sec>0</sec><nanosec>5000000</nanosec></period></deadline>
    </qos>
    <topic>
      <historyQos><kind>KEEP_LAST</kind><depth>1</depth></historyQos>
    </topic>
  </data_writer>
</profiles>
```

Profiles keep QoS out of application code, so operators can tune behavior per deployment.

### Operations and Observability

- **Tooling:** vendor monitors (for example RTI Admin Console, eProsima Fast DDS Monitor, Cyclone DDS tools), `ros2` CLI for ROS 2 systems, and Wireshark's RTPS dissector for packet inspection (encrypted data requires keys).
- **Status events to monitor:** incompatible QoS, deadline missed, liveliness lost or changed, sample lost, sample rejected, publication/subscription matched.
- **Metrics:** matched endpoint counts, retransmission and NACK rates, history and queue fill, discovery traffic volume, per-topic throughput and latency.
- **Time:** use PTP (IEEE 1588) or gPTP (802.1AS in TSN) when comparing source and reception timestamps across hosts.
- **Testing:** run discovery, QoS-match, and failover tests in CI and during commissioning, and replicate production network conditions (multicast filtering, switch IGMP snooping, firewalls) in test.

### Common Pitfalls

- **QoS incompatibility:** a `BEST_EFFORT` writer with a `RELIABLE` reader, or a `VOLATILE` writer with a `TRANSIENT_LOCAL` reader, never matches and delivers nothing. Monitor incompatible-QoS statuses.
- **Multicast blocked or filtered:** discovery silently fails across switches, VLANs, Wi-Fi, containers, and cloud networks. Configure unicast peers or a discovery server.
- **Wrong domain ID or partition:** participants in different domains or non-overlapping partitions never see each other.
- **Type mismatch:** the same topic name with an incompatible type, or incompatible XTypes extensibility and member IDs, prevents a match or corrupts decoding.
- **Using `KEEP_ALL` with unbounded resource limits:** a slow reader makes writers block or exhaust memory. Set resource limits and `max_blocking_time`.
- **Large samples over UDP without tuning:** fragmentation, socket buffer limits, and loss cause stalls. Increase socket buffers, use shared memory or zero-copy for large payloads, and consider flow controllers.
- **Reliable QoS on lossy wireless links:** retransmissions can swamp the link. Use best-effort for replaceable data or tune heartbeat and NACK timing.
- **Discovery storms:** many participants or topics on one domain flood the network at startup. Use a discovery server, partitions, or separate domains.
- **Blocking in listener callbacks:** stalls the middleware receive thread. Hand off to worker threads.
- **Misusing `take` and `read`:** `take` removes samples, while `read` leaves them and marks them as read, so repeated `read` calls return the same data.
- **Ignoring instance lifecycle:** disposed or no-writers instances still appear in samples with invalid-data flags. Check `valid_data`.
- **Assuming a broker-like buffer:** with volatile durability, data published before a reader matches is gone.
- **Unsynchronized clocks:** latency computed from source timestamps is meaningless without clock synchronization.
- **Mixing vendors without testing:** RTPS is interoperable in principle, but vendor-specific extensions and defaults differ, so run interoperability tests.
- **Security as an afterthought:** an unsecured DDS domain lets any host on the network read and write every topic, including commands.
- **Exposing DDS ports to untrusted networks:** UDP discovery and data ports should stay inside segmented zones.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Reader receives nothing | No match: QoS, type, topic name, domain, or partition | Matched status, incompatible-QoS status, domain ID, partition names |
| Works on one host, fails across hosts | Multicast or firewall issue | `AllowMulticast`, peer lists, UDP ports derived from domain ID, IGMP settings |
| Intermittent loss | Best-effort over congested link, small socket buffers | Reliability setting, OS receive buffer sizes, switch drops |
| Rising latency under load | Reliable retransmission storms, history growth, CPU saturation | NACK and heartbeat rates, queue depth, `LATENCY_BUDGET` batching |
| Late joiner misses state | Durability volatile, or writer gone | `TRANSIENT_LOCAL` on both sides, writer lifetime |
| Deadline missed events | Publisher slower than offered period, or scheduling jitter | Writer rate, real-time thread priority, CPU isolation |
| Wrong writer's data seen | Exclusive ownership with unexpected strengths | `OWNERSHIP_STRENGTH`, liveliness lease |
| Security handshake fails | Certificate, clock, or permissions mismatch | CA chain, validity dates, subject names, governance and permissions signatures |
| Type decode errors | Extensibility or version mismatch | IDL versions, `@appendable`/`@mutable` use, type consistency enforcement |
| High CPU at startup | Discovery traffic | Participant and endpoint count, discovery server, topic filtering |
| ROS 2 nodes cannot see each other | Different `ROS_DOMAIN_ID`, RMW mismatch, or network setup | Domain ID, `RMW_IMPLEMENTATION`, multicast between hosts |

**Conclusion**

DDS gives real-time and safety-critical systems a decentralized, data-centric communication fabric: typed topics in a global data space, automatic discovery, a standard interoperable wire protocol (RTPS), and an extensive QoS model that expresses reliability, durability, deadlines, liveliness, and ownership declaratively rather than in application code. Its brokerless design delivers low, predictable latency and removes a single point of failure, while extensions cover constrained devices (DDS-XRCE), secure operation (DDS-Security), deterministic networks (DDS-TSN), and request/reply (DDS-RPC). In Industry 4.0 architectures it typically occupies the machine-, cell-, and vehicle-level real-time tier, with gateways bridging selected data to MQTT, AMQP, OPC UA, and cloud services for broader integration. Successful deployments plan domains and partitions, choose QoS profiles and type extensibility deliberately, tune discovery for the actual network, secure discovery and data with certificates and least-privilege permissions, and test QoS matching, failover, and load under realistic network conditions.

**Related Topics**

- RTPS wire protocol internals and DDSI interoperability testing
- DDS-XTypes: type evolution, dynamic types, and type consistency enforcement
- DDS-Security: PKI, governance, permissions, and key management
- DDS-TSN and deterministic networking with IEEE 802.1 TSN
- DDS-XRCE and micro-ROS for microcontroller integration
- ROS 2 architecture, RMW layers, and QoS profiles
- OPC UA PubSub and OPC UA FX compared with DDS
- Bridging DDS with MQTT, AMQP, and cloud platforms
- Real-time tuning: CPU isolation, PREEMPT_RT, socket buffers, and zero-copy transports
- Discovery Server and large-scale DDS deployment patterns