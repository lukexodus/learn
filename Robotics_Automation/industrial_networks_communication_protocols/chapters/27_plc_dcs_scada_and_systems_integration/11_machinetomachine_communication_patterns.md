## Machine-to-Machine Communication Patterns


### Introduction and Scope

**Machine-to-machine (M2M) communication** is the automatic exchange of data, commands, and events between automation devices without a human in the loop. In an industrial plant it connects:

- **PLCs** (Programmable Logic Controllers), which execute deterministic control logic in scan cycles.
- **DCS** (Distributed Control System) controllers, which coordinate continuous or batch process control.
- **SCADA** (Supervisory Control and Data Acquisition) servers, which supervise, alarm, and archive plant data.
- Drives, robots, vision systems, remote I/O, gateways, edge computers, and MES/historian/analytics systems.

A **communication pattern** is a reusable solution to a recurring interaction problem. It defines who initiates an exchange, how data is routed, how timing is bounded, and what happens when something fails. Patterns are independent of any single protocol, and one protocol often implements several of them. For example, OPC UA supports request/response, subscriptions, methods, and publish/subscribe.

**Key Points**

- Choosing a pattern is a design decision about **coupling** (time, space, and synchronization), **timing class**, **delivery guarantees**, and **failure behavior**. Choosing a protocol comes after that.
- Cyclic producer/consumer suits deterministic control data. Request/response suits configuration and on-demand reads. Publish/subscribe and report-by-exception suit distribution and telemetry. Handshakes suit commands and material handoff.
- Every pattern needs an explicit **failure model**: what happens on message loss, duplication, delay, partner restart, and network partition. A pattern without a defined failure reaction is incomplete.
- Each datum should have exactly **one authoritative writer** (single-writer principle). Multiple writers create races that are hard to diagnose.
- Treat **stale data** as a first-class hazard. A value that stops updating but still looks valid is more dangerous than a value that is visibly missing.
- Semantic interoperability (units, quality, timestamps, naming, state models) is usually harder than transport interoperability.
- Safety functions must not depend on the standard communication channel. Certified safety protocols with a black-channel design are used instead.
- All timing, bandwidth, and port figures in this material are indicative. Behavior depends on device, firmware, network design, and configuration, so verify against vendor documentation and by measurement.

---

### Fundamental Concepts

#### Roles and Terminology

| Term | Meaning | Where It Appears |
| --- | --- | --- |
| Client / Server | Client initiates requests, server answers | Modbus TCP, OPC UA, REST, CIP explicit messaging |
| Controller / Device | Controller owns the exchange schedule, device responds or produces data | PROFINET IO (IO controller/IO device), fieldbus systems (older documentation says master/slave) |
| Producer / Consumer | Producer sends data without being asked, consumer receives it | EtherNet/IP implicit I/O, produced/consumed tags |
| Publisher / Subscriber | Publisher emits data to a topic or data set, subscribers register interest | MQTT, OPC UA PubSub, DDS |
| Broker | Intermediary that routes and optionally stores messages | MQTT broker, AMQP broker |
| Gateway | Device that translates between protocols or network domains | Modbus-to-OPC UA, fieldbus-to-MQTT |
| Initiator / Responder | Generic names for who starts and who answers an exchange | Handshake interlocks |

#### Coupling Dimensions

Three types of decoupling distinguish the patterns:

| Dimension | Tightly Coupled | Decoupled |
| --- | --- | --- |
| Time | Both parties must be active at the same moment | Messages can be stored and delivered later |
| Space | Sender must know the receiver's address | Sender only knows a topic, data set, or namespace |
| Synchronization | Sender blocks until a reply arrives | Sender continues, and delivery happens asynchronously |

Tight coupling gives simple logic and immediate confirmation, but failures propagate directly to the sender. Decoupling gives resilience and scalability, but adds buffering, ordering, and staleness concerns.

#### Data Classes and Timing Classes

| Data Class | Description | Typical Timing | Typical Pattern |
| --- | --- | --- | --- |
| Process data | Setpoints, measured values, status bits used by control loops | 31.25 µs – 100 ms | Cyclic producer/consumer |
| Parameter / configuration | Recipes, tuning values, device settings | 10 ms – seconds, on demand | Request/response |
| Events and alarms | State changes, faults, operator-relevant occurrences | 10 ms – seconds, on occurrence | Event notification, subscriptions |
| Diagnostics | Link quality, counters, health | Seconds | Polling or subscription |
| Telemetry and analytics | Production counts, energy, condition data | 100 ms – minutes | Brokered pub/sub, historian batching |
| Bulk data | Recipes as files, firmware, logs, images | Seconds – minutes | File transfer, streaming |
| Time synchronization | Common clock | Continuous | PTP or NTP (specialized protocols) |

| Timing Class | Deadline (indicative) | Consequence of Missing |
| --- | --- | --- |
| Hard real-time | Under ~1 ms, bounded jitter | Control instability or machine damage |
| Firm real-time | 1–20 ms | Degraded control, possible stop |
| Soft real-time | 20–500 ms | Quality loss, slower response |
| Near real-time | 0.5–10 s | Delayed visibility, no direct control impact |
| Non-real-time | Minutes or longer | Delayed reports |

---

### Reference Architecture

The following diagram contrasts the three fundamental interaction patterns and their typical timescales.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Core Machine-to-Machine Interaction Patterns (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Core Machine-to-Machine Interaction Patterns (svg_diagram)</text>
<rect x="20" y="44" width="227" height="250" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="133" y="66" text-anchor="middle" fill="#111111" font-weight="bold">1. Request / Response</text>
<rect x="34" y="110" width="70" height="60" rx="6" fill="#ffffff" stroke="#3b5bdb" />
<text x="69" y="145" text-anchor="middle" fill="#111111">Client</text>
<rect x="163" y="110" width="70" height="60" rx="6" fill="#ffffff" stroke="#3b5bdb" />
<text x="198" y="145" text-anchor="middle" fill="#111111">Server</text>
<line x1="104" y1="125" x2="163" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<line x1="163" y1="152" x2="104" y2="152" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<text x="133" y="119" text-anchor="middle" fill="#111111" font-size="11">request</text>
<text x="133" y="166" text-anchor="middle" fill="#111111" font-size="11">response</text>
<text x="133" y="205" text-anchor="middle" fill="#111111" font-size="12">Initiator waits for an answer</text>
<text x="133" y="222" text-anchor="middle" fill="#111111" font-size="12">Pull model, time-coupled</text>
<text x="133" y="245" text-anchor="middle" fill="#111111" font-size="12">Modbus, OPC UA Read/Call,</text>
<text x="133" y="262" text-anchor="middle" fill="#111111" font-size="12">CIP explicit, REST</text>
<rect x="266" y="44" width="227" height="250" rx="8" fill="#e6f4ea" stroke="#2b8a3e" />
<text x="379" y="66" text-anchor="middle" fill="#111111" font-weight="bold">2. Cyclic Producer / Consumer</text>
<rect x="280" y="110" width="70" height="60" rx="6" fill="#ffffff" stroke="#2b8a3e" />
<text x="315" y="145" text-anchor="middle" fill="#111111">Producer</text>
<rect x="409" y="110" width="70" height="60" rx="6" fill="#ffffff" stroke="#2b8a3e" />
<text x="444" y="145" text-anchor="middle" fill="#111111">Consumer</text>
<line x1="350" y1="140" x2="409" y2="140" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<text x="379" y="132" text-anchor="middle" fill="#111111" font-size="11">every cycle T</text>
<text x="444" y="188" text-anchor="middle" fill="#111111" font-size="11">watchdog = k x T</text>
<text x="379" y="215" text-anchor="middle" fill="#111111" font-size="12">Fixed period, no request</text>
<text x="379" y="232" text-anchor="middle" fill="#111111" font-size="12">Last-value semantics</text>
<text x="379" y="250" text-anchor="middle" fill="#111111" font-size="12">PROFINET RT, EtherNet/IP I/O,</text>
<text x="379" y="267" text-anchor="middle" fill="#111111" font-size="12">EtherCAT, CANopen PDO</text>
<rect x="512" y="44" width="228" height="250" rx="8" fill="#fff4e5" stroke="#e8590c" />
<text x="626" y="66" text-anchor="middle" fill="#111111" font-weight="bold">3. Publish / Subscribe</text>
<rect x="522" y="105" width="60" height="60" rx="6" fill="#ffffff" stroke="#e8590c" />
<text x="552" y="140" text-anchor="middle" fill="#111111">Pub</text>
<rect x="604" y="105" width="56" height="60" rx="6" fill="#ffffff" stroke="#e8590c" />
<text x="632" y="140" text-anchor="middle" fill="#111111">Broker</text>
<rect x="682" y="100" width="50" height="30" rx="6" fill="#ffffff" stroke="#e8590c" />
<text x="707" y="120" text-anchor="middle" fill="#111111" font-size="12">Sub A</text>
<rect x="682" y="140" width="50" height="30" rx="6" fill="#ffffff" stroke="#e8590c" />
<text x="707" y="160" text-anchor="middle" fill="#111111" font-size="12">Sub B</text>
<line x1="582" y1="135" x2="604" y2="135" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<line x1="660" y1="115" x2="682" y2="115" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<line x1="660" y1="155" x2="682" y2="155" stroke="#444444" stroke-width="2" marker-end="url(#marr)" />
<text x="626" y="205" text-anchor="middle" fill="#111111" font-size="12">Decoupled in time and space</text>
<text x="626" y="222" text-anchor="middle" fill="#111111" font-size="12">Topic or data-set routing</text>
<text x="626" y="245" text-anchor="middle" fill="#111111" font-size="12">MQTT, OPC UA PubSub, DDS, AMQP</text>
<text x="626" y="280" text-anchor="middle" fill="#333333" font-size="11">Brokerless variant: UDP multicast or Layer 2</text>
<text x="380" y="318" text-anchor="middle" fill="#111111" font-weight="bold">Indicative timescales</text>
<rect x="45" y="330" width="160" height="44" rx="6" fill="#e6f4ea" stroke="#2b8a3e" />
<text x="125" y="349" text-anchor="middle" fill="#111111" font-weight="bold" font-size="12">Cyclic I/O</text>
<text x="125" y="366" text-anchor="middle" fill="#111111" font-size="11">µs to ~10 ms</text>
<rect x="215" y="330" width="160" height="44" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="295" y="349" text-anchor="middle" fill="#111111" font-weight="bold" font-size="12">Request / Response</text>
<text x="295" y="366" text-anchor="middle" fill="#111111" font-size="11">10 ms to seconds</text>
<rect x="385" y="330" width="160" height="44" rx="6" fill="#fff4e5" stroke="#e8590c" />
<text x="465" y="349" text-anchor="middle" fill="#111111" font-weight="bold" font-size="12">Pub/Sub and events</text>
<text x="465" y="366" text-anchor="middle" fill="#111111" font-size="11">10 ms to seconds</text>
<rect x="555" y="330" width="160" height="44" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="635" y="349" text-anchor="middle" fill="#111111" font-weight="bold" font-size="12">Batch / queued</text>
<text x="635" y="366" text-anchor="middle" fill="#111111" font-size="11">seconds to minutes</text>
<text x="380" y="402" text-anchor="middle" fill="#333333" font-size="11">Figures are indicative. Actual values depend on devices, networks, and configuration.</text>
</svg>

A typical plant combines patterns by layer, as shown below.

```mermaid
flowchart TB
    subgraph L1["Machine and Controller Level"]
        PLC1["PLC A"]
        PLC2["PLC B"]
        ROB["Robot Controller"]
    end
    subgraph L2["Edge and Supervisory Level"]
        EDGE["Edge Gateway / OPC UA Server"]
        SCADA["SCADA / HMI"]
    end
    subgraph L3["Plant Data Hub"]
        BROKER["MQTT Broker / Unified Namespace"]
        HIST["Historian"]
    end
    subgraph L4["Enterprise Level"]
        MES["MES / ERP / Analytics"]
    end
    PLC1 <-->|"Cyclic producer/consumer"| PLC2
    PLC1 -->|"Cyclic I/O"| ROB
    PLC1 -->|"OPC UA client/server and subscriptions"| EDGE
    PLC2 -->|"OPC UA client/server and subscriptions"| EDGE
    EDGE -->|"MQTT publish with store-and-forward"| BROKER
    SCADA <-->|"OPC UA or MQTT"| BROKER
    BROKER --> HIST
    BROKER --> MES
```

---

### Pattern Catalog

| # | Pattern | Initiator | Coupling | Delivery Model | Typical Timing | Typical Protocols |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Request/response (polling) | Client | Tight in time and synchronization | Pull, confirmed | 10 ms – seconds | Modbus TCP/RTU, OPC UA Read/Write/Call, CIP explicit, REST |
| 2 | Cyclic producer/consumer | Schedule | Time-coupled, configured addressing | Push, periodic, unconfirmed (watchdog) | 31.25 µs – 100 ms | PROFINET RT/IRT, EtherNet/IP implicit I/O, EtherCAT, CC-Link IE, CANopen PDO |
| 3 | Brokered publish/subscribe | Publisher | Decoupled in time and space | Push, QoS-based | 10 ms – seconds | MQTT, Sparkplug, AMQP |
| 4 | Brokerless data-centric publish/subscribe | Publisher | Space-decoupled | Push, multicast | 100 µs – 100 ms | DDS, OPC UA PubSub (UADP), IEC 61850 GOOSE |
| 5 | Subscription / report by exception | Server on change | Partly decoupled | Push, change-driven with keep-alive | 50 ms – seconds | OPC UA subscriptions, DNP3 unsolicited responses, IEC 60870-5-104 spontaneous transmission |
| 6 | Command with acknowledgment | Commander | Tight logical coupling | Confirmed, ideally idempotent | 10 ms – seconds | OPC UA Method, Sparkplug NCMD/DCMD, PackML commands, REST POST |
| 7 | Handshake / interlock | Either side | Tight | Confirmed, state-based | ms – seconds | Discrete I/O, fieldbus bits, parallel-I/O handoff |
| 8 | Store-and-forward queueing | Buffering node | Time-decoupled | Durable queue | seconds – hours | MQTT persistent sessions, AMQP queues, Kafka, historian buffering |
| 9 | Gateway / protocol translation | Gateway | Mediated | Mapped | Adds latency | OPC UA gateways, Modbus-to-MQTT bridges |
| 10 | Aggregation / edge processing | Edge node | Mediated | Filtered, summarized | 100 ms – minutes | Edge gateways with OPC UA/MQTT |
| 11 | Shared data model (address space) | Client | Mediated | Browse + read/subscribe | 100 ms – seconds | OPC UA address space, MTConnect, Asset Administration Shell |
| 12 | Bulk / file transfer | Client | Tight | Reliable stream | seconds – minutes | OPC UA file transfer, FoE (EtherCAT), SFTP, HTTP(S) |

---

### Pattern 1: Request/Response (Polling)

The client sends a request and waits for a reply. The server is passive. Timing is controlled by the client's polling schedule.

**Characteristics**

- Simple to implement and debug. The client knows immediately whether a request succeeded.
- Network load is proportional to the poll rate, **whether or not values change**.
- Data age at the client depends on the poll period and on how often the server refreshes its own data.
- A slow or failed server directly blocks the client unless requests use timeouts and parallel connections.

**Design rules**

- Group contiguous items into block reads. For example, Modbus function 03 can read up to 125 registers per request, and function 16 can write up to 123 registers.
- Use **scan classes** (fast, medium, slow groups) instead of polling everything at the fastest rate. Poll only displayed or needed tags on demand.
- Set a **timeout** and **retry limit** for every request, and declare the datum bad (quality) after the limit is exceeded.
- Never write non-volatile parameters (flash/EEPROM) cyclically. Use volatile or runtime parameters for cyclic writes where the device supports them.
- Add a **device-level liveness indicator** such as a heartbeat counter, because a successful TCP exchange does not prove that the application data is fresh.

**Polling cost and staleness**

For $N$ devices, each needing $M$ requests of duration $t_{req}$, with $P$ requests in flight concurrently:

$$T_{sweep} = \frac{N\,M\,t_{req}}{P}$$

The data age at the consumer for a polled value with period $T_p$ and path latency $t_{lat}$ is approximately:

$$A_{avg} \approx \frac{T_p}{2} + t_{lat}, \qquad A_{max} \approx T_p + t_{lat}$$

**Example**

A SCADA driver polls 40 devices, 3 requests each, at 6 ms per request over a single connection:

$$T_{sweep} = \frac{40 \times 3 \times 6\ \text{ms}}{1} = 720\ \text{ms}$$

With 4 independent connections (assuming devices and network scale linearly), $T_{sweep} \approx 180$ ms. If the sweep repeats every second, the worst-case data age is about $1\ \text{s} + 0.05\ \text{s}$, so a 1.05 s age is realistic. This is acceptable for trending but not for interlocking.

---

### Pattern 2: Cyclic Producer/Consumer

A producer transmits a fixed set of data at a fixed period, and one or more consumers receive it. No request is issued. The consumer holds the last value and supervises arrival with a **watchdog**.

**Characteristics**

- Deterministic load and latency bounded by the cycle. Data layout is fixed at configuration time.
- The latest value always replaces the previous one (last-is-best semantics). Events between cycles can be lost unless the design adds sequence counters or handshakes.
- A **watchdog** detects loss of the producer. The timeout is typically a multiple of the cycle time:

$$T_{wd} = k \cdot T_{cycle}, \qquad k \ge 3 \ \text{(common starting point)}$$

For EtherNet/IP implicit connections, the timeout is the Requested Packet Interval (RPI) times a timeout multiplier. CIP defines multiplier steps of 4, 8, 16, and so on. PROFINET uses a data hold factor times the update time.

**Choosing the watchdog.** The value must be longer than the network's worst-case jitter and ring-recovery time, and shorter than the maximum time the process tolerates stale data:

$$T_{jitter,max},\ T_{recovery} \ < \ T_{wd} \ \le \ T_{stale,max}$$

**Controller-to-controller cyclic exchange**

| Mechanism | Description |
| --- | --- |
| Produced/consumed tags (EtherNet/IP) | One controller produces a tag, other controllers consume it through a multicast or unicast connection |
| PROFINET I-Device / controller-to-controller | One controller presents itself as an IO device to another, exposing a fixed I/O image |
| Shared data over real-time Ethernet (EtherCAT, Sercos, CC-Link IE) | Cross-communication between controllers or devices in the same cycle |
| Vendor global data or network variables | Controller-specific cyclic variable sharing, often UDP-based [vendor dependent] |
| OPC UA FX (Field eXchange) | OPC UA-based controller-to-controller and controller-to-device cyclic exchange built on PubSub and TSN-capable Ethernet [verify specification parts and vendor availability; adoption is still evolving] |

**Design rules**

- **Keep the image small and fixed**, and reserve spare words so that future signals do not force layout changes on both partners.
- **Consistency scope.** The guaranteed atomic unit is vendor- and protocol-specific, often a single submodule or a few words. Multi-word values (REAL, DINT arrays, structures) may be torn unless the platform guarantees consistency. Use sequence counters (see the Handshake pattern) if consistency is not guaranteed.
- **Byte and word order.** Siemens platforms are big-endian. Rockwell and many embedded devices are little-endian, and some devices swap 16-bit words inside 32-bit values. Verify with a known test value such as IEEE 754 `1.0` = `0x3F800000`.
- **Heartbeat** in both directions, monitored with a timeout.
- **Define the consumer's behavior on loss**: hold last value, apply a safe fixed value, or ramp to a stop. Document it per signal.

**Example (worst-case latency)**

Treating each asynchronous periodic stage as contributing up to one period of waiting, the worst-case PLC-to-PLC latency over cyclic I/O is roughly:

$$L_{wc} \approx T_{scan,tx} + T_{update} + T_{scan,rx} + t_{wire}$$

For a 10 ms sender scan, 8 ms update time, 12 ms receiver scan, and about 0.5 ms wire and switching delay, $L_{wc} \approx 30.5$ ms [Inference: simplified model that ignores task jitter and I/O update sequencing; measure the real system].

---

### Pattern 3: Brokered Publish/Subscribe

Publishers send messages to named topics on a **broker**. Subscribers register interest in topics, and the broker routes messages. Publishers and subscribers do not need to know each other and need not be online simultaneously.

#### MQTT

MQTT is a lightweight publish/subscribe protocol over TCP (port 1883, or 8883 with TLS) with a small header, wildcard subscriptions, and three delivery levels.

| QoS | Guarantee | Packets per Message | Typical Use |
| --- | --- | --- | --- |
| 0 | At most once (fire and forget) | 1 (PUBLISH) | High-rate telemetry where loss is tolerable |
| 1 | At least once (duplicates possible) | 2 (PUBLISH, PUBACK) | Default for most industrial telemetry and commands with idempotent handling |
| 2 | Exactly once (protocol level) | 4 (PUBLISH, PUBREC, PUBREL, PUBCOMP) | Rare. Higher cost, and still limited to one hop |

Important features:

- **Retained messages** keep the last value per topic, so late subscribers receive the current state immediately. Do not retain commands.
- **Last Will and Testament (LWT)**: a message the broker publishes if a client disconnects ungracefully. The broker declares a client dead after about 1.5 times its keep-alive interval without traffic.
- **Persistent sessions** let the broker queue QoS 1/2 messages for an offline subscriber and redeliver them on reconnect.
- **MQTT 5** adds response topic and correlation data (a request/response convention), message and session expiry, user properties, shared subscriptions for load-balanced consumers, and reason codes.

Failure detection time for an ungraceful client loss is bounded by:

$$T_{detect} \le 1.5 \times T_{keepalive}$$

For a keep-alive of 10 s, the LWT may be published up to about 15 s after the link breaks. Tune the keep-alive to the process's tolerance. Very short values increase load and false disconnects on weak links.

#### Topic Design and the Unified Namespace

A **Unified Namespace (UNS)** is a convention in which a single broker or broker cluster holds the current state of the plant, organized by an ISA-95 style equipment hierarchy. Every system publishes to and subscribes from this hub instead of building point-to-point integrations.

```text
acme/plant1/packaging/line2/filler/state
acme/plant1/packaging/line2/filler/telemetry
acme/plant1/packaging/line2/filler/cmd/setpoint
```

Topic design guidance:

- Use a stable hierarchy (enterprise / site / area / line / cell / device), lower-case, without spaces.
- Never use the wildcard characters `+` and `#` in published topic names, and avoid the reserved `$` prefix (broker system topics such as `$SYS`).
- Separate **state** (retained, latest value), **telemetry** (stream), and **command** (not retained) subtopics.
- Keep payloads self-describing: value, unit, source timestamp, quality, and schema version.
- Apply per-topic access control lists so a device can only publish to its own subtree.

#### Sparkplug

**Sparkplug** (an Eclipse specification, standardized as ISO/IEC 20237 [verify edition]) defines a topic namespace, a binary payload (Protocol Buffers), and a state-management model on top of MQTT:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

| Message Type | Meaning |
| --- | --- |
| NBIRTH / DBIRTH | Edge node or device announces itself with all metrics, types, and current values |
| NDEATH / DDEATH | Edge node or device is offline (NDEATH is delivered as an MQTT Will) |
| NDATA / DDATA | Metrics that changed (report by exception) |
| NCMD / DCMD | Commands to an edge node or device (for example, a rebirth request) |
| STATE | Primary host application online/offline indicator |

Birth and death certificates solve the **late-joiner problem**: a new subscriber learns the complete metric set from the retained or republished birth message and then follows the deltas. Sequence numbers (`seq`, and `bdSeq` for birth/death pairing) let hosts detect missed messages and request a rebirth. Sparkplug builds on MQTT 3.1.1 [verify current specification text for MQTT 5 support].

```mermaid
sequenceDiagram
    participant E as Edge Node
    participant B as MQTT Broker
    participant H as Primary Host
    E->>B: CONNECT with Will message (NDEATH with bdSeq)
    E->>B: NBIRTH (all node metrics, seq 0)
    E->>B: DBIRTH (device metrics)
    B-->>H: NBIRTH and DBIRTH delivered
    loop On value change
        E->>B: NDATA or DDATA (changed metrics, seq incremented)
        B-->>H: Deliver changed metrics
    end
    H->>B: NCMD or DCMD (write or rebirth request)
    B-->>E: Deliver command
    E--xB: Ungraceful disconnect
    B-->>H: NDEATH published from the Will
```

#### AMQP and Streaming Platforms

- **AMQP 1.0** (ISO/IEC 19464) provides queue-oriented messaging with acknowledgments and transactions. It is used mainly between plant and enterprise or cloud systems.
- **Log-based streaming platforms** (for example Apache Kafka) retain ordered message logs that consumers replay. They fit analytics and integration pipelines above the control level, not control-loop exchange.

---

### Pattern 4: Brokerless and Data-Centric Publish/Subscribe

Here publishers send directly to subscribers, usually through UDP multicast or Layer 2 frames, with no central broker.

| Technology | Description | Notes |
| --- | --- | --- |
| OPC UA PubSub (UADP) | Publisher sends DataSetMessages inside NetworkMessages, defined by WriterGroups and DataSetWriters, with matching DataSetReaders on subscribers | Transports include UDP multicast and Ethernet Layer 2. Can run over TSN. Also supports MQTT/AMQP transports with JSON or UADP encoding |
| DDS (Data Distribution Service, OMG) | Data-centric middleware with automatic discovery over RTPS (UDP) and a rich QoS policy set | QoS includes reliability, durability, deadline, liveliness, history depth, and lifespan. Common in robotics middleware and some distributed control systems |
| IEC 61850 GOOSE | Layer 2 multicast for peer-to-peer event messages in substations | Uses burst retransmission with increasing intervals to achieve fast, reliable event delivery |

DDS QoS policies map directly onto M2M design needs:

| DDS QoS | Equivalent Industrial Concept |
| --- | --- |
| Deadline | Watchdog on expected update period |
| Liveliness | Heartbeat |
| Durability (TRANSIENT_LOCAL) | Late-joiner snapshot (retained value) |
| History KEEP_LAST depth N | Bounded queue that discards old samples |
| Lifespan | Time-to-live of a sample |
| Reliability (RELIABLE / BEST_EFFORT) | Acknowledged vs fire-and-forget |

**Design rules**

- Constrain multicast to dedicated VLANs and enable IGMP snooping with a querier, so that multicast does not flood the network.
- Define domain, partition, or multicast group plans centrally. Accidental discovery across cells is a common source of ghost data.
- Subscribers need schemas or data-set definitions agreed in advance (UADP) or a shared type definition (DDS).

---

### Pattern 5: Subscription and Report by Exception

Instead of polling, the client registers interest, and the server sends a notification when a value changes, a threshold is crossed, or an event occurs.

#### OPC UA Subscriptions

OPC UA is a vendor-neutral client/server architecture (IEC 62541) with a typed address space of nodes, and it is widely used for controller-to-supervisory integration. A subscription has these main parameters:

| Parameter | Level | Meaning |
| --- | --- | --- |
| SamplingInterval | MonitoredItem | How often the server samples the underlying value |
| QueueSize and DiscardOldest | MonitoredItem | Buffer depth for samples between publishes, and the discard policy when it overflows |
| Filter (deadband, trigger) | MonitoredItem | Report only if the change exceeds an absolute or percent deadband |
| PublishingInterval | Subscription | How often accumulated notifications are sent |
| MaxKeepAliveCount | Subscription | Number of publishing intervals without data before a keep-alive is sent |
| LifetimeCount | Subscription | Intervals without a client PublishRequest before the server deletes the subscription |

The specification requires the lifetime count to be at least three times the keep-alive count. The worst-case latency from a value change to client delivery is approximately:

$$L_{max} \approx T_{sample} + T_{pub} + t_{net}$$

**Example**

With a 250 ms sampling interval, 500 ms publishing interval, and 10 ms network delay, $L_{max} \approx 760$ ms. With a keep-alive count of 10, the client learns within $10 \times 0.5\ \text{s} = 5$ s that the subscription is alive even without changes, and a lifetime count of 30 keeps the subscription for 15 s without client contact.

Recovery services strengthen delivery: notifications carry sequence numbers, the client can **Republish** a missed notification, and **TransferSubscriptions** lets a reconnecting client resume a subscription on a redundant server.

#### Bandwidth Comparison

Polling transmits every value every period, while report by exception transmits only changes:

$$B_{poll} = \frac{N\,s}{T_p}, \qquad B_{rbe} = \lambda_{chg}\,s$$

where $N$ is the number of items, $s$ the effective bytes per sample (including overhead), $T_p$ the poll period, and $\lambda_{chg}$ the aggregate change rate.

**Example**

For $N = 1000$ tags, $s = 60$ B, and $T_p = 1$ s:

$$B_{poll} = 60{,}000\ \text{B/s} = 480\ \text{kbit/s}$$

If 5 % of the tags change per second ($\lambda_{chg} = 50$/s):

$$B_{rbe} = 3{,}000\ \text{B/s} = 24\ \text{kbit/s}$$

That is a 20-fold reduction. Noisy analog values can defeat the saving, so use deadbands.

#### SCADA Telemetry Protocols

Utility and pipeline SCADA use classic report-by-exception protocols that illustrate the same pattern:

- **DNP3** (default TCP port 20000) combines a **Class 0 integrity poll** (full snapshot), **Class 1/2/3 event polls** (buffered changes with timestamps), and optional **unsolicited responses** (outstation-initiated reports).
- **IEC 60870-5-104** (TCP port 2404) uses spontaneous transmission and general interrogation for the same purpose.

Both start with a snapshot and then follow with deltas, the **snapshot plus delta** structure described below.

#### Alarms and Conditions

OPC UA Alarms and Conditions (Part 9) model alarms as stateful condition objects with acknowledge and confirm methods, in contrast to simple value-change events. A client that reconnects calls **ConditionRefresh** to retrieve the current state of all active conditions. This is a variant of the snapshot-and-delta pattern.

---

### Pattern 6: Command with Acknowledgment

A command changes machine state or starts an action, so it needs stronger guarantees than a read. A robust command pattern has these elements:

1. **Unique command ID** (or sequence number) so the receiver can detect duplicates.
2. **Validation** of authorization, range, and machine state before execution.
3. **Explicit acknowledgment** that distinguishes accepted, rejected (with reason), in progress, and completed.
4. **Timeout and retry policy** on the sender.
5. **Idempotent execution**: re-delivering the same command ID must not repeat the action.
6. **Defined behavior on communication loss** during execution.

| Implementation | Mechanism |
| --- | --- |
| OPC UA Method (Call service) | Typed input/output arguments, status code result |
| MQTT command topic with ack topic | Command carries an ID, the ack message echoes it. MQTT 5 offers response topic and correlation data natively |
| Sparkplug NCMD/DCMD | Command messages, with metrics written by the edge node |
| Fieldbus command word + status word | Bits or codes with a handshake (see Handshake pattern) |
| REST POST/PUT | HTTP status codes plus a resource for operation status |

#### PackML: A Standard Machine State Interface

**PackML** (OMAC / ISA-TR88.00.02, based on ISA-88) defines a standard set of machine states, modes, and command/status tags for packaging machines. It gives a line controller a uniform interface to machines from different vendors: commands such as Start, Stop, Hold, Abort, Reset, and Clear, and status such as the current state. The following diagram shows a subset of the state model. "SC" means State Complete, an automatic transition when the state's activity finishes.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting : Reset
    Resetting --> Idle : SC
    Idle --> Starting : Start
    Starting --> Execute : SC
    Execute --> Completing : SC product done
    Completing --> Complete : SC
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held : SC
    Held --> Unholding : Unhold
    Unholding --> Execute : SC
    Execute --> Suspending : Suspend on blocked or starved
    Suspending --> Suspended : SC
    Suspended --> Unsuspending : Unsuspend
    Unsuspending --> Execute : SC
    Idle --> Stopping : Stop
    Execute --> Stopping : Stop
    Stopping --> Stopped : SC
    Idle --> Aborting : Abort
    Execute --> Aborting : Abort
    Aborting --> Aborted : SC
    Aborted --> Clearing : Clear
    Clearing --> Stopped : SC
```

In the full model, Stop and Abort commands are accepted from most states. Verify the complete transition list in the current specification.

---

### Pattern 7: Handshake and Interlock

Handshakes coordinate two machines through shared signals, typically over discrete I/O or a fieldbus image. They are the foundation of material handoff between upstream and downstream machines, job selection, and shared-resource arbitration.

| Handshake | Mechanism | Strength | Weakness | Typical Use |
| --- | --- | --- | --- | --- |
| Level signal | Bit held while condition is true | Simplest, self-recovering | Cannot represent "new event". Not suitable for one-time actions | Ready, Running, Fault |
| Pulse (one-shot) | Bit high briefly | Simple | Missed if shorter than the slowest sampling stage. Avoid across networks | Local use only |
| Toggle bit | Each new message flips the bit | Detects a new message regardless of pulse width | Needs agreed initial state, lost on restart | Message notification |
| Two-phase request/acknowledge | Request raised, acknowledge raised | Confirms receipt | Reset phase must be defined | Simple job start |
| Four-phase (return-to-zero) | Request↑, Ack↑, Request↓, Ack↓ | Robust to missed edges, explicit idle state | Four edges of latency | Job select, transfers |
| Sequence counter with echo | Counter increments per message, partner echoes it | Detects loss and duplicates, supports structured data | Wrap-around and restart handling needed | Messages over cyclic I/O |
| Token or lock | Resource owner flag with timeout | Mutual exclusion | Deadlock or stale-lock risk | Shared zone, AGV docking |

**Minimum pulse width across a network.** A pulse must persist long enough for the slowest sampling stage on the receive side to observe it:

$$t_{pulse} \gtrsim T_{update} + T_{scan,rx}$$

[Inference: simplified bound. Add margin for jitter.] Using a toggle bit or a four-phase handshake removes this timing dependency.

**Handshake latency.** Each edge passes through the sender's scan, the network update, and the receiver's scan:

$$T_{hs} \approx n_{edges}\left(T_{scan,tx} + T_{net} + T_{scan,rx}\right)$$

With a 10 ms scan on both sides and an 8 ms network update, each edge costs about 28 ms and a four-edge handshake about 112 ms. This is fine for job selection, but it must be included in cycle-time budgets for fast handoffs.

#### Line Coordination Signals

A typical upstream/downstream material handoff between two machines uses signals like these:

| Direction | Signal | Meaning |
| --- | --- | --- |
| Upstream → Downstream | Product available | A unit is ready to be passed |
| Downstream → Upstream | Ready to receive | Downstream can accept a unit |
| Upstream → Downstream | Transfer active | Handoff in progress (both sides move) |
| Downstream → Upstream | Transfer complete | Unit accepted, upstream may release |
| Both | Machine state and mode | Used to enter blocked/starved handling |
| Both | Heartbeat | Partner alive indication |

Use **buffer conveyors** or accumulation zones to decouple machine speeds. When a machine cannot execute because of upstream starvation or downstream blockage, a Suspended-type state avoids false fault counts.

#### Message Exchange with Sequence Counters

A frame with matching head and tail sequence numbers detects **torn reads**, where a multi-word payload is read while the producer is updating it. The consumer accepts a frame only if the head and tail match and the sequence differs from the last accepted message. An echoed acknowledgment tells the producer the message was accepted.

```mermaid
sequenceDiagram
    participant TX as Producer PLC
    participant RX as Consumer PLC
    TX->>TX: Increment sequence, write head, payload, tail
    TX->>RX: Cyclic frame (head, payload, tail)
    RX->>RX: Check head equals tail and tail differs from last accepted
    RX->>RX: Accept payload and store sequence
    RX-->>TX: Cyclic frame with AckSeq equal to sequence
    TX->>TX: AckSeq matches, mark Done
    Note over TX,RX: Timeout without ack raises an error. Partner restart is detected through the heartbeat
```

---

### Pattern 8: Store-and-Forward and Queueing

Store-and-forward decouples producers from consumers in time. A node buffers messages while the downstream link is unavailable and forwards them afterwards, preserving order and timestamps.

**Typical locations**

- Edge gateways buffering OPC UA or MQTT data during WAN or broker outages.
- MQTT persistent sessions with QoS 1/2, where the broker queues messages for offline subscribers.
- SCADA and historian collectors with local disk buffers and backfill.
- Message queues (AMQP) between plant and enterprise systems.

**Sizing the buffer**

$$B = \lambda\,s\,T_{out}$$

where $\lambda$ is the message rate, $s$ the average stored size, and $T_{out}$ the outage duration to survive.

**Example**

At 200 msg/s, 150 B per stored message, and a 30 minute (1800 s) outage:

$$B = 200 \times 150 \times 1800 = 54{,}000{,}000\ \text{B} = 54\ \text{MB}$$

Add overhead for metadata and indexing, and size for the longest credible outage.

**Queue behavior by Little's law.** The mean number of messages in a stable system is:

$$L = \lambda\,W$$

At 500 msg/s with a mean residence time of 40 ms, about $L = 20$ messages are in flight on average. Peak occupancy is higher, so plan queue limits for bursts.

**Design rules**

- Choose an **overflow policy** per data class: drop oldest (keep latest state), drop newest, or block the producer. Control-relevant data normally keeps the latest value, and audit data normally keeps everything.
- **Timestamp at the source**, not at the point of delivery, so backfilled data lands at the right time in trends.
- Implement **rate-limited backfill** so that a recovered link is not flooded, which would starve live data.
- Use **message expiry** for data that becomes meaningless after a time (for example, a setpoint request).

---

### Pattern 9: Gateway and Protocol Translation

Gateways connect devices and networks that speak different protocols. Common cases are serial Modbus RTU to OPC UA, a legacy fieldbus to MQTT, and a PLC proprietary protocol to a standard model.

| Concern | Risk | Mitigation |
| --- | --- | --- |
| Latency | Polling-to-event conversion adds up to one poll period, so event timing is lost | Document the added latency. Use native event protocols where timing matters |
| Timestamps | The gateway stamps data on arrival, hiding the true source time | Preserve source timestamps where the source provides them |
| Quality and status | Source quality or error states map poorly to the target model | Define an explicit mapping table (for example, device timeout → Bad quality) |
| Data types and order | Byte/word order, scaling, signedness, string encoding errors | Test with known values. Keep scaling in one place |
| Single point of failure | One gateway outage cuts a whole cell | Redundant gateways or fallback paths |
| Security boundary | A gateway can bridge trust zones unnoticed | Treat it as a conduit: authenticate, filter, and log |
| Configuration drift | Mapping tables edited in the field | Version control, change approval, and backup |

**Do not route real-time Layer 2 protocols** (such as EtherCAT or PROFINET RT/IRT) through routers or general gateways. Gateways translate their data at the application level, which ends the deterministic behavior.

#### Edge Aggregation

An edge node can also filter, normalize, and summarize data before it leaves the cell:

- Apply deadbands and downsampling, and compute derived values such as OEE components, counters, and moving averages.
- Convert vendor-specific tags into a standard information model (for example, OPC UA companion specifications) once, at the boundary.
- Hold a local copy of state so that the cell keeps operating when the upstream link is lost.

---

### Pattern 10: Shared Data Models and Semantic Interoperability

Transport interoperability moves bytes. **Semantic interoperability** ensures both sides interpret them the same way. Several standard information models address this.

| Standard / Model | Domain | Notes |
| --- | --- | --- |
| OPC UA information models and companion specifications | General, machinery, robotics, machine vision, machine tools, plastics and others | Typed object models, standard methods and events. Verify the current list and versions on the OPC Foundation site |
| PackML / PackTags | Packaging machines | Standard states, modes, commands, and admin/status tags |
| MTConnect | CNC and machine-tool data | Read-only, HTTP/XML or JSON data streams |
| Asset Administration Shell (AAS) | Industry 4.0 digital representation of assets | Submodels describing identity, capabilities, and data [verify current IDTA submodel templates] |
| ISA-95 / B2MML | Enterprise-control integration | Equipment hierarchy, production schedules and performance |
| ISA-88 | Batch control | Procedural model, recipes, physical model |
| SECS/GEM | Semiconductor equipment | Equipment-host messaging and state models |
| IEC 61850 | Substation automation | Logical-node models |

#### Message Content Principles

A well-formed M2M message carries enough context to be interpreted without side channels:

| Field | Purpose |
| --- | --- |
| Value | The measurement or state, with a defined data type |
| Engineering unit | Unit of measure (SI where possible) |
| Source timestamp | Time the value was produced, in UTC |
| Quality | Good, uncertain, or bad, with a reason where possible |
| Sequence or message ID | For ordering, loss, and duplicate detection |
| Schema or model version | For compatibility management |
| Source identity | Which device or node produced it |

```json
{
  "v": 1,
  "ts": 1767225600123,
  "seq": 48213,
  "q": "good",
  "state": "Execute",
  "fillLevel": { "value": 497.8, "unit": "mL" },
  "rejects": { "value": 12, "unit": "count" }
}
```

#### Serialization Choices

| Format | Size | Human Readable | Schema Support | Typical Use |
| --- | --- | --- | --- | --- |
| JSON | Larger | Yes | Optional (JSON Schema) | MQTT telemetry, REST, UNS payloads |
| Protocol Buffers | Compact | No | Required (.proto) | Sparkplug, gRPC |
| CBOR | Compact | No | Optional | Constrained devices |
| Avro | Compact | No | Schema carried or registered | Streaming platforms |
| OPC UA binary (UADP) | Compact | No | Data-set metadata | OPC UA PubSub, Client/Server |
| Fixed fieldbus images | Minimal | No | Configuration files | Cyclic I/O |

Plan **schema evolution**: add fields rather than change meaning, version messages, and keep consumers tolerant of unknown fields.

#### Time and Ordering

- Event ordering across machines depends on clock accuracy. Better than millisecond resolution generally needs PTP (IEEE 1588) rather than NTP, with accuracy depending on hardware support and network design.
- A consumer can compute data age as $A = t_{now} - t_{src}$ only if clocks are synchronized. Where they are not, detect staleness with locally observed sequence or heartbeat changes, which do not depend on clock accuracy.
- Retain both the source timestamp and the receive timestamp. Their difference is a useful network and gateway latency indicator.

---

### Reliability Patterns

#### Delivery Semantics

| Semantics | Meaning | Typical Mechanism | Caveat |
| --- | --- | --- | --- |
| At most once | Message delivered zero or one time | MQTT QoS 0, UDP, cyclic data | Loss is silent |
| At least once | Delivered one or more times | Acknowledge and retry (MQTT QoS 1, command retry) | Duplicates must be handled |
| Exactly once (effective) | Processed once | At-least-once delivery plus idempotent processing with message IDs | Needs state at the receiver |

True end-to-end exactly-once delivery is not generally achievable over unreliable networks, so industrial designs use at-least-once delivery with **idempotent** receivers.

#### Failure Modes and Mitigations

| Failure Mode | Effect | Mitigation |
| --- | --- | --- |
| Message loss | Missing update or command | Acknowledgment, retry, sequence gap detection, periodic resend |
| Duplication | Command executed twice | Message IDs, idempotent handlers, sequence check |
| Reordering | Old value overwrites new one | Sequence numbers or timestamps, "newest wins" rule |
| Delay | Stale data used for control | Age check, deadline, watchdog |
| Corruption | Wrong value accepted | CRC (transport), validation ranges, safety CRC where applicable |
| Partner crash or restart | Lost state, replayed messages | Heartbeat, snapshot on reconnect, sequence resynchronization |
| Network partition | Two sides act on divergent state | Defined partition behavior, fail-safe defaults, single-writer rule |
| Frozen producer | Value looks valid but never changes | Heartbeat or quality change, deadline monitoring |
| Overload | Queue growth, increased latency | Rate limiting, deadband, bounded queues, load shedding |

#### Heartbeat and Watchdog

A **heartbeat** is a counter or toggling bit incremented by the producer. The consumer declares the link lost if the value does not change within a timeout. The detection time is approximately the miss threshold times the heartbeat period, plus the monitor's own sampling period:

$$T_{detect} \approx m\,T_{hb} + T_{mon}$$

Guidelines:

- Generate the heartbeat from the **application task** that processes the data, not from a stand-alone timer, so that a hung application stops the heartbeat.
- Monitor in both directions, and agree on the reaction (for example, ramp stop, hold, or fixed safe value).
- Choose $m \ge 3$ to tolerate occasional jitter, and keep $m\,T_{hb}$ below the process's staleness limit.

#### Retries and Backoff

For a per-attempt failure probability $p$ and $n$ attempts, the probability that all attempts fail is:

$$P_{fail} = p^{n}$$

With $p = 0.05$ and $n = 3$, $P_{fail} = 1.25 \times 10^{-4}$, so the delivery success probability is about 99.99 %. Assuming independent failures (not true of a persistent outage), the expected extra delay from retries with timeout $t_{to}$ is:

$$E[\Delta t] = \frac{p}{1 - p}\,t_{to}$$

For $t_{to} = 200$ ms, the mean extra delay is about 10.5 ms. When many clients retry at once after an outage, they can overload a recovering server. Use **exponential backoff with random jitter** and a maximum delay.

#### Snapshot Plus Delta (Late-Joiner Synchronization)

A consumer that joins or reconnects needs the **current state**, not only future changes. Standard mechanisms are listed below.

| Mechanism | Snapshot Source |
| --- | --- |
| DNP3 | Class 0 integrity poll |
| Sparkplug | BIRTH messages, rebirth command |
| OPC UA | Initial values on subscription creation, ConditionRefresh for alarms |
| MQTT | Retained messages |
| DDS | TRANSIENT_LOCAL durability |

Design every subscription-based exchange with an explicit answer to the question "how does a new or reconnected consumer obtain the full current state?"

#### Single-Writer Principle and Conflict Handling

Assign each datum one authoritative writer. If multiple writers are unavoidable, define:

- An arbitration rule (priority, lock, token, or "last writer wins" with timestamps).
- A mode or ownership flag so a receiver ignores commands from a non-owner.
- Alarms when two sources disagree.

#### Fail-Safe Defaults

Define per signal what the consumer does when data is missing or stale:

| Signal Type | Typical Default on Loss |
| --- | --- |
| Run permissive or enable | Drop to disabled |
| Speed or position setpoint | Hold last, ramp to stop, or fixed safe value, according to risk |
| Quality or inspection result | Treat as failed or unknown, never as passed |
| Measurement used for display | Show with Bad quality, do not hold silently |
| Alarm | Raise a communication-loss alarm |

---

### Redundancy and Failover

| Level | Mechanism | Notes |
| --- | --- | --- |
| Network path | Ring protocols (MRP for PROFINET, DLR for EtherNet/IP), PRP/HSR (IEC 62439-3) | Recovery time must be shorter than the watchdog. PRP/HSR duplicate frames for zero recovery time |
| Controller | Hot-standby PLC pairs, redundant DCS controllers | Needs bumpless transfer of state and consistent device watchdog handling |
| OPC UA server | Redundancy modes (cold, warm, hot) with a ServiceLevel value used by clients to choose the healthier server | Clients need endpoint lists for primary and backup |
| MQTT broker | Clustering, bridging, load balancer with health checks | Verify persistent-session behavior across a failover [broker dependent] |
| Gateway or edge node | Active/standby pair | Prevent two active nodes from writing the same data |
| Data path | Local store-and-forward | Survives upstream failure |

Design guidance:

- Redundancy mechanisms add failure modes of their own. Test failover under load, not only in idle conditions.
- A redundant pair needs a **split-brain** policy: which side wins when the link between them breaks.
- Clients reconnecting to a failed-over server must re-subscribe or transfer subscriptions and request a snapshot.

---

### Security Patterns

M2M links are attractive attack paths because they are authenticated by configuration rather than by a person.

| Layer | Practice |
| --- | --- |
| Architecture | Apply IEC 62443 zones and conduits. Place each cell in its own zone and permit only required flows through a firewall or industrial DMZ |
| Authentication | Use X.509 certificates for devices and clients (OPC UA application instance certificates, MQTT TLS client certificates) instead of shared passwords |
| Encryption | OPC UA SecurityMode SignAndEncrypt with a current security policy (for example Basic256Sha256 or newer. Older policies such as Basic128Rsa15 and Basic256 are deprecated). MQTT over TLS 1.2 or newer |
| Authorization | OPC UA user roles and permissions, MQTT topic ACLs per client, least privilege |
| Legacy protocols | Modbus TCP has no built-in security (a TLS-based Modbus/TCP Security profile exists on TCP port 802 [verify device support]). Isolate and gateway such protocols |
| Real-time Layer 2 protocols | EtherCAT and PROFINET RT/IRT rely mainly on segmentation and physical protection. PROFINET and CIP define security extensions with limited device support [Unverified for specific products] |
| Unidirectional flows | Data diodes or one-way gateways for sensitive zones that only export data |
| Certificate lifecycle | Plan issuance, rotation, revocation, and trust-list management before deployment |
| Monitoring | Log connections and command writes. Alert on new clients, unusual writers, and unexpected protocol use |

Never expose controllers, brokers, or OPC UA endpoints directly to the internet, and do not leave the "None" security mode enabled in production.

---

### Network and Deployment Considerations

| Topic | Guidance |
| --- | --- |
| Segmentation | Separate control, supervisory, and enterprise traffic with VLANs and firewalls. Keep real-time cyclic traffic off general-purpose segments |
| QoS | Mark real-time and control traffic with IEEE 802.1p priorities or DSCP. Verify that switches honor them end to end |
| Multicast | Use IGMP snooping with a querier for EtherNet/IP implicit I/O, OPC UA PubSub multicast, and DDS discovery |
| Time-Sensitive Networking (TSN) | IEEE 802.1 extensions (802.1AS time sync, 802.1Qbv scheduled gates, 802.1CB redundancy) aim to carry deterministic and standard traffic on one network. Product maturity and interoperability vary [Unverified for specific combinations] |
| Time synchronization | PTP for sub-millisecond event correlation, NTP for general logging |
| Addressing | Fixed IP plan, reserved ranges per device class, no DHCP for control devices |
| Capacity | Budget peak, not average, rates. Include retransmissions and discovery traffic |

**Common ports** (defaults; verify in vendor documentation)

| Protocol | Transport |
| --- | --- |
| Modbus TCP | TCP 502 |
| OPC UA (binary) | TCP 4840 |
| MQTT / MQTT over TLS | TCP 1883 / 8883 |
| AMQP / AMQP over TLS | TCP 5672 / 5671 |
| EtherNet/IP | TCP 44818 (explicit), UDP 2222 (implicit I/O) |
| PROFINET | EtherType 0x8892 (RT), UDP 34962–34964 (acyclic, RPC) |
| DNP3 | TCP/UDP 20000 |
| IEC 60870-5-104 | TCP 2404 |
| DDS (RTPS) | UDP ports derived from the domain ID, starting near 7400 for domain 0 [verify] |
| OPC UA PubSub (UADP) | UDP, multicast group and port set per deployment |
| NTP / PTP | UDP 123 / UDP 319 and 320 (or Layer 2 EtherType 0x88F7) |

---

### Selecting a Pattern

```mermaid
flowchart TD
    A["Need to exchange data between machines"] --> B{"Deadline under 10 ms with bounded jitter?"}
    B -- Yes --> C["Cyclic producer/consumer on real-time Ethernet or fieldbus"]
    B -- No --> D{"One-to-many or many-to-many distribution?"}
    D -- Yes --> E{"Need broker decoupling and store-and-forward?"}
    E -- Yes --> F["Brokered pub/sub: MQTT, Sparkplug, AMQP"]
    E -- No --> G["Brokerless pub/sub: OPC UA PubSub UADP, DDS"]
    D -- No --> H{"Initiator needs a confirmed answer?"}
    H -- Yes --> I["Request/response or method call with timeout and retry"]
    H -- No --> J["Event notification: subscription or report by exception"]
```

| Requirement | Suggested Pattern |
| --- | --- |
| Interlocking and setpoints between two PLCs | Cyclic producer/consumer with heartbeat and fail-safe defaults |
| Job start, recipe selection, transfer handoff | Four-phase handshake or sequence counter with echo |
| Supervisory read of many tags | OPC UA subscriptions with deadband, or scan-class polling for legacy devices |
| Plant-wide telemetry to MES, historian, analytics | Brokered pub/sub (MQTT, Sparkplug) through an edge gateway with store-and-forward |
| Parameter changes and configuration | Request/response, acyclic services, with write verification |
| Alarms and events | OPC UA Alarms and Conditions or event subscriptions with refresh on reconnect |
| Remote command from a host application | Command with ID, acknowledgment, and idempotent execution |
| Large files (recipes, firmware, logs) | File transfer service with checksum verification |
| Legacy device integration | Gateway with explicit mapping, quality handling, and version control |
| Safety-related data exchange | Certified safety protocol (black-channel) and hardwired safety signals, not the standard channel |

---

### Code Examples

#### PLC Side: Sequenced Message Exchange (IEC 61131-3 Structured Text)

These blocks implement the sequence-with-echo handshake over a cyclic exchange. Mapping of `stFrame` and `uiAckSeq` to the real I/O image or network variables depends on the platform.

```iecst
TYPE ST_M2M_Payload :
STRUCT
    diRecipeId : DINT;
    rSetpoint  : REAL;
    uiCommand  : UINT;
END_STRUCT
END_TYPE

TYPE ST_M2M_Frame :
STRUCT
    uiSeqHead : UINT;               // Written first by the producer
    stData    : ST_M2M_Payload;
    uiSeqTail : UINT;               // Written last by the producer
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_FrameTx
VAR_INPUT
    xSend       : BOOL;                 // Level request; rising edge starts a transfer
    stData      : ST_M2M_Payload;
    uiAckSeq    : UINT;                 // Sequence echoed by the consumer
    tAckTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    stFrame     : ST_M2M_Frame;         // Mapped to the producer's output image
    xBusy       : BOOL;
    xDone       : BOOL;
    xError      : BOOL;
END_VAR
VAR
    rtSend      : R_TRIG;
    fbTonAck    : TON;
    eState      : INT := 0;
    uiSeq       : UINT;
END_VAR

rtSend(CLK := xSend);
fbTonAck(IN := (eState = 10), PT := tAckTimeout);

CASE eState OF
    0:  // Idle
        xBusy := FALSE;
        IF NOT xSend THEN
            xDone := FALSE;
            xError := FALSE;
        END_IF;
        IF rtSend.Q THEN
            uiSeq := uiSeq + 1;
            IF uiSeq = 0 THEN
                uiSeq := 1;             // Value 0 is reserved for "no message"
            END_IF;
            stFrame.uiSeqHead := uiSeq;
            stFrame.stData := stData;
            stFrame.uiSeqTail := uiSeq;
            xBusy := TRUE;
            eState := 10;
        END_IF;

    10: // Wait for the echo from the consumer
        IF uiAckSeq = uiSeq THEN
            xBusy := FALSE;
            xDone := TRUE;
            eState := 20;
        ELSIF fbTonAck.Q THEN
            xBusy := FALSE;
            xError := TRUE;
            eState := 20;
        END_IF;

    20: // Hold the result until the request is removed
        IF NOT xSend THEN
            eState := 0;
        END_IF;
END_CASE;
```

```iecst
FUNCTION_BLOCK FB_FrameRx
VAR_INPUT
    stFrame      : ST_M2M_Frame;        // From the partner's output image
END_VAR
VAR_OUTPUT
    stData       : ST_M2M_Payload;
    xNewData     : BOOL;                // One-scan pulse per accepted message
    uiAckSeq     : UINT;                // Echoed to the producer
    udiTornCount : UDINT;               // Diagnostic: inconsistent snapshots seen
END_VAR
VAR
    xInit        : BOOL := TRUE;
    uiLastSeq    : UINT;
END_VAR

xNewData := FALSE;

IF xInit THEN
    // Adopt the current sequence without processing it, so an old message
    // is not executed again after a consumer restart
    uiLastSeq := stFrame.uiSeqTail;
    uiAckSeq := uiLastSeq;
    xInit := FALSE;
ELSIF stFrame.uiSeqHead <> stFrame.uiSeqTail THEN
    udiTornCount := udiTornCount + 1;   // Producer is mid-update: ignore this snapshot
ELSIF stFrame.uiSeqTail <> uiLastSeq THEN
    stData := stFrame.stData;
    uiLastSeq := stFrame.uiSeqTail;
    uiAckSeq := uiLastSeq;
    xNewData := TRUE;
END_IF;
```

```iecst
FUNCTION_BLOCK FB_LinkMonitor
VAR_INPUT
    uiRxHeartbeat : UINT;               // Counter incremented by the partner's application task
    tTimeout      : TIME := T#500MS;    // Choose as m x heartbeat period
END_VAR
VAR_OUTPUT
    xLinkOk       : BOOL;
    xLinkLost     : BOOL;
END_VAR
VAR
    uiLast        : UINT;
    xChanged      : BOOL;
    fbTonLoss     : TON;
END_VAR

xChanged := (uiRxHeartbeat <> uiLast);
uiLast := uiRxHeartbeat;
fbTonLoss(IN := NOT xChanged, PT := tTimeout);   // Timer restarts on every change
xLinkLost := fbTonLoss.Q;
xLinkOk := NOT fbTonLoss.Q;
```

**Notes**

- The producer must wait for the echo before sending the next message. Otherwise two messages produced between consumer scans could overwrite each other, and the first would be lost.
- The sequence wrap-around behavior of `UINT` arithmetic depends on the runtime, so check overflow handling on the target. Skipping 0 on wrap prevents a freshly started consumer (echoing 0) from being mistaken for an acknowledgment.
- The startup synchronization in `FB_FrameRx` gives at-most-once behavior for a message in flight during a consumer restart. The producer's timeout then raises an error, and the application decides whether to resend with a new sequence number. Use a different policy if the message must not be lost.
- On a platform that guarantees atomic transfer of the whole frame, the head/tail check is redundant but harmless.
- The consumer should route `xLinkLost` to a defined fail-safe reaction, not just an alarm.

#### MQTT Edge Publisher with Last Will, Retained Status, and Idempotent Commands (Python)

This example uses the `paho-mqtt` library (version 2.x callback API) with TLS and a persistent session. API details differ between library versions [verify with the installed version].

```python
import json
import time

import paho.mqtt.client as mqtt

BROKER_HOST = "broker.plant.example"
BROKER_PORT = 8883
BASE = "acme/plant1/packaging/line2/filler"
CLIENT_ID = "line2-filler-edge-01"

done: dict[str, str] = {}          # command id -> result (bound this store in production)


def now_ms() -> int:
    return int(time.time() * 1000)


def execute(cmd: dict) -> str:
    """Application-specific: validate authorization, range, and machine state first."""
    if cmd.get("name") == "setpoint" and 0.0 <= float(cmd.get("value", -1)) <= 500.0:
        # ... write to the controller here ...
        return "completed"
    return "rejected"


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print(f"Connect failed: {reason_code}")
        return
    # Subscriptions and status are re-established on every (re)connect.
    client.subscribe(f"{BASE}/cmd/#", qos=1)
    client.publish(f"{BASE}/status",
                   json.dumps({"online": True, "ts": now_ms()}),
                   qos=1, retain=True)


def on_message(client, userdata, msg):
    try:
        cmd = json.loads(msg.payload)
        cmd_id = str(cmd["id"])
    except (ValueError, KeyError, TypeError):
        return                                   # Ignore malformed commands

    if cmd_id not in done:                       # Execute each command id only once
        done[cmd_id] = execute(cmd)
    client.publish(f"{BASE}/ack/{cmd_id}",       # Always (re)send the acknowledgment
                   json.dumps({"id": cmd_id, "result": done[cmd_id], "ts": now_ms()}),
                   qos=1)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id=CLIENT_ID, clean_session=False)
client.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")
client.will_set(f"{BASE}/status", json.dumps({"online": False}), qos=1, retain=True)
client.reconnect_delay_set(min_delay=1, max_delay=30)
client.on_connect = on_connect
client.on_message = on_message

client.connect(BROKER_HOST, BROKER_PORT, keepalive=10)
client.loop_start()
try:
    seq = 0
    while True:
        seq += 1
        payload = {"v": 1, "ts": now_ms(), "seq": seq, "q": "good",
                   "state": "Execute",
                   "fillLevel": {"value": 497.8, "unit": "mL"}}
        client.publish(f"{BASE}/telemetry", json.dumps(payload), qos=1)
        time.sleep(1.0)
except KeyboardInterrupt:
    pass
finally:
    # A graceful disconnect does not trigger the Will, so publish the offline status explicitly.
    info = client.publish(f"{BASE}/status", json.dumps({"online": False}),
                          qos=1, retain=True)
    info.wait_for_publish(timeout=5)
    client.loop_stop()
    client.disconnect()
```

**Output** (illustrative messages)

```text
acme/plant1/packaging/line2/filler/status      {"online": true, "ts": 1767225600000}   (retained)
acme/plant1/packaging/line2/filler/telemetry   {"v": 1, "ts": 1767225601000, "seq": 1, "q": "good", ...}
acme/plant1/packaging/line2/filler/ack/c-1001  {"id": "c-1001", "result": "completed", "ts": 1767225602350}
```

**Notes**

- The retained `status` topic plus the Will make the device's online state visible to late joiners and correct after an unexpected disconnect.
- QoS 1 can deliver a command twice. The `done` dictionary makes execution idempotent while still re-sending the acknowledgment.
- Commands are not published with the retain flag, because a retained command would be executed again whenever a client reconnects.
- The telemetry loop publishes at a fixed rate for simplicity. A production edge node would publish by exception with deadbands and keep a bounded local queue for outages.

#### OPC UA Subscriber with Reconnect and Backoff (Python)

This example uses the open-source `asyncua` library to subscribe to a node, check data quality, and reconnect with exponential backoff. Security configuration and class details vary by library version [verify with the installed version].

```python
import asyncio
import logging
import random

from asyncua import Client, ua

URL = "opc.tcp://edge-gw.plant.example:4840"
NODE_ID = "ns=2;s=Line2.Filler.State"

logging.basicConfig(level=logging.INFO)


class SubHandler:
    def datachange_notification(self, node, val, data):
        dv = data.monitored_item.Value                 # DataValue
        if dv.StatusCode is not None and not dv.StatusCode.is_good():
            logging.warning("Bad quality for %s: %s", node, dv.StatusCode)
            return
        logging.info("Change %s = %s (source time %s)", node, val, dv.SourceTimestamp)

    def status_change_notification(self, status):
        logging.warning("Subscription status change: %s", status)


async def run() -> None:
    delay = 1.0
    while True:
        try:
            client = Client(url=URL, timeout=4)
            # Production: configure SignAndEncrypt, certificates, and user authentication here, e.g.
            # await client.set_security_string("Basic256Sha256,SignAndEncrypt,cert.der,key.pem")
            async with client:
                delay = 1.0                                    # Reset backoff after success
                sub = await client.create_subscription(500, SubHandler())   # 500 ms publishing interval
                node = client.get_node(NODE_ID)
                await sub.subscribe_data_change(node, queuesize=10)
                while True:
                    await asyncio.sleep(1.0)
                    # Liveness probe: read Server_ServerStatus_State (ns=0;i=2259)
                    await client.get_node("i=2259").read_value()
        except (ConnectionError, asyncio.TimeoutError, ua.UaError, OSError) as exc:
            logging.warning("Link lost: %s. Retrying in %.1f s", exc, delay)
            await asyncio.sleep(delay + random.uniform(0.0, 0.5))   # Jitter avoids synchronized retries
            delay = min(delay * 2, 30.0)


if __name__ == "__main__":
    asyncio.run(run())
```

**Notes**

- A new subscription delivers the initial value of each monitored item, so the client obtains its snapshot automatically after every reconnect.
- The monitored-item `queuesize` bounds buffering between publishes. A value larger than 1 preserves short bursts of changes.
- The liveness probe makes a silent link failure raise an exception, which triggers the reconnect loop.
- Production code should check quality for every value, apply deadband filters server-side, and mark displayed data as Bad when the link is down.

---

### Commissioning and Test Workflow

```mermaid
flowchart TD
    A["Write interface specification: signals, units, timing, owners, failure reactions"] --> B["Design network: addressing, VLANs, QoS, multicast, security zones"]
    B --> C["Configure devices and import description files"]
    C --> D["Verify link and data exchange with simulated values"]
    D --> E["Verify encoding: byte order, scaling, strings, quality mapping"]
    E --> F["Test handshakes, sequence counters, and duplicate handling"]
    F --> G["Fault injection: cable pull, partner stop, restart, broker or server failover"]
    G --> H["Measure latency, jitter, and load under realistic traffic"]
    H --> I["Validate security: certificates, ACLs, port scans, firewall rules"]
    I --> J["Soak test with monitoring and logging"]
    J --> K["Back up configuration, record versions, and document"]
```

**Step details**

1. **Interface specification.** For each signal, record direction, data type, unit, scaling, valid range, update rate, authoritative writer, timeout, and fail-safe reaction. Most integration defects trace back to an incomplete specification.
2. **Encoding checks.** Send known values (for example, `1.0` as IEEE 754, the maximum and minimum of each integer type, a negative number, and a maximum-length string) and compare both ends.
3. **Fault injection.** For each link, test cable removal, partner power cycle, partner program stop, network switch restart, and (where used) ring break and server failover. Confirm the documented reaction and the recovery without manual intervention.
4. **Restart and resynchronization.** Restart each side separately and verify that no stale message is re-executed, and that the consumer obtains a fresh snapshot.
5. **Load and latency measurement.** Timestamp at both ends, or use a capture, to measure end-to-end latency distribution (mean, 99th percentile, maximum), and test during peak traffic such as alarm floods or backfill.
6. **Soak test.** Run for days with logging to catch rare events such as sequence wrap, memory growth, certificate expiry, and clock drift.

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Values look valid but never change | Frozen producer, stale gateway cache, polling a stopped device | Monitor heartbeat or source timestamp, check gateway quality mapping |
| Wrong numeric values at the consumer | Byte or word order mismatch, scaling or signedness error | Send a known value such as 1.0 and compare raw words |
| Occasional missed commands | Pulse signals shorter than update plus scan time, missing handshake | Replace pulses with toggle or four-phase handshake, capture signals |
| Duplicate command execution | At-least-once delivery without idempotency, retry after slow acknowledgment | Add command IDs and duplicate detection, check timeouts |
| Intermittent link loss alarms | Watchdog too tight, network jitter, ring recovery longer than watchdog, cable problems | Compare watchdog with measured jitter and recovery time, check port error counters |
| Large data age at SCADA | Long poll period, slow device, queue backlog, overloaded gateway | Measure each stage with timestamps, review scan classes and queue depth |
| Subscription stops delivering | Lifetime expired after link loss, client not publishing requests, server limit reached | Check keep-alive and lifetime settings, session and subscription counts |
| MQTT messages missing after reconnect | Clean session used, QoS 0, queue limits, client ID clash | Use persistent sessions with QoS 1, ensure unique client IDs, check broker queue limits |
| Two clients keep disconnecting each other | Same MQTT client ID used by both | Assign unique IDs |
| Stale retained values after a device dies | No Last Will, or Will not retained | Add a retained LWT that overwrites status |
| Multicast traffic floods the network | No IGMP snooping or querier, DDS or PubSub discovery across zones | Enable snooping and a querier, restrict domains and VLANs |
| Gateway data timestamps are wrong | Gateway stamps at receive time, time not synchronized | Pass through source timestamps, verify NTP/PTP |
| Events appear out of order | Unsynchronized clocks, multiple paths with different latency | Synchronize time, order by sequence per source |
| Alarm flood overloads the link | Chattering signals, no deadband or shelving, unbounded event queues | Add deadbands and debounce, rate-limit, bound queues |

**Tools**

- **Wireshark** with dissectors for Modbus, OPC UA, MQTT, EtherNet/IP, PROFINET, and DNP3, preferably through a TAP or port mirror.
- Broker and server administration tools (client lists, queue depths, subscription counts).
- Controller trace and watch tables for handshake timing.
- Synchronized logging with timestamps at each stage to locate latency.
- An MQTT or OPC UA test client for manual publish, subscribe, and browse.

Behavior varies by device, firmware, and library version. Confirm settings and limits in the vendor documentation.

---

### Design Checklist and Common Pitfalls

**Design checklist**

- Classify every data flow by timing class and criticality, then choose the pattern accordingly.
- Write an interface specification with units, scaling, timeouts, owners, and fail-safe reactions.
- Assign a single authoritative writer per datum.
- Add heartbeats, sequence counters, and quality indicators so that stale or lost data is detectable.
- Define how late joiners and reconnecting consumers obtain the full current state.
- Make commands idempotent with unique IDs, and acknowledge them explicitly.
- Size watchdogs from measured jitter and redundancy recovery times.
- Bound every queue and define its overflow policy.
- Preserve source timestamps across gateways, and synchronize clocks where event ordering matters.
- Segment networks, authenticate devices with certificates, and restrict each client to the topics or nodes it needs.
- Keep safety functions on certified safety communication and hardwired circuits.
- Version-control interface specifications, mappings, schemas, and configurations.

**Common pitfalls**

- Polling every tag at the fastest rate and overloading devices and networks.
- Using pulses across a network without considering the slowest sampling stage.
- Treating a successful TCP connection as proof that the application data is fresh.
- Assuming MQTT QoS 2 or any protocol-level guarantee makes an application end-to-end exactly-once.
- Publishing commands with the MQTT retain flag, causing replay on reconnect.
- Relying on the receiver's arrival time as the event time.
- Allowing multiple writers to the same setpoint or state without an arbitration rule.
- Leaving communication-loss reactions at defaults without matching them to process risk.
- Setting a watchdog shorter than the ring-recovery time or tolerated jitter.
- Letting gateways silently remap quality, timestamps, or scaling.
- Using unbounded queues that hide an overload until memory is exhausted.
- Routing real-time Layer 2 protocols through general-purpose routers or gateways.
- Leaving security mode "None" or default credentials enabled after commissioning.
- Skipping fault-injection and restart tests, so the first real failure is the first test.

---

**Conclusion**

Machine-to-machine communication patterns provide the vocabulary for designing industrial data exchange independently of any one protocol. Cyclic producer/consumer gives deterministic control data. Request/response serves configuration and on-demand access. Subscriptions and publish/subscribe distribute changes efficiently. Commands with acknowledgments and handshakes coordinate actions between machines. Store-and-forward, gateways, and shared information models connect the plant to supervisory and enterprise layers. Reliable designs make failure behavior explicit through heartbeats, sequence numbers, idempotent commands, snapshot synchronization, bounded queues, and fail-safe defaults. They protect every link with segmentation and authentication, keep safety functions on certified channels, and prove their behavior with fault-injection tests before production.

**Related Topics**

- OPC UA in depth: address space modeling, security policies, subscriptions, methods, and companion specifications
- OPC UA PubSub and OPC UA FX for controller-to-controller communication
- MQTT 5 features and Sparkplug state management for industrial telemetry
- Unified Namespace design and ISA-95 equipment hierarchy modeling
- PackML state model and line-level machine coordination
- DDS and RTPS QoS configuration for distributed control and robotics
- Time-Sensitive Networking: IEEE 802.1AS, 802.1Qbv, and 802.1CB configuration
- PTP and NTP time synchronization for sequence-of-events recording
- Industrial gateway and edge architecture: protocol mapping, buffering, and local autonomy
- Redundancy protocols: MRP, DLR, PRP/HSR, and redundant OPC UA servers
- Functional safety communication: PROFIsafe, CIP Safety, and Safety over EtherCAT
- IEC 62443 zones, conduits, and certificate lifecycle management for M2M links
- Alarm management and event flood control across SCADA and DCS interfaces
- Asset Administration Shell and digital twin synchronization