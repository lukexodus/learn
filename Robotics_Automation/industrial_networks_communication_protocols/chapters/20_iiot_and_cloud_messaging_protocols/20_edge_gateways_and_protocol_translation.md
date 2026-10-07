## Edge Gateways and Protocol Translation


### Overview

An **edge gateway** is a device or software service placed close to industrial equipment that connects field-level systems to higher-level IT, cloud, and enterprise systems. Its main job is **protocol translation**: reading data in the languages that controllers and instruments speak (Modbus, EtherNet/IP, S7, OPC UA, BACnet, serial ASCII) and republishing it in a form that IT systems and cloud platforms can consume (MQTT, OPC UA PubSub, AMQP, HTTPS, Kafka).

A gateway usually does much more than convert bytes:

- **Connectivity:** acts as a client or master toward field devices, often over several physical networks.
- **Normalization:** converts raw registers and vendor tag names into typed, scaled, named, unit-bearing values with quality and timestamps.
- **Filtering and local processing:** applies deadband, aggregation, and simple rules at the edge.
- **Buffering:** keeps data through uplink outages (store-and-forward).
- **Security termination:** isolates the control network from the enterprise network and enforces authentication and encryption on the uplink.
- **Management:** receives configuration, software updates, and health monitoring remotely.

Terms used in this topic:

- **Modbus** is a master/slave request/response protocol with a simple data model (coils, discrete inputs, input registers, holding registers). It runs over serial lines (RTU/ASCII) or TCP.
- **OPC UA** is an industrial interoperability standard with a client/server model (sessions, browsing, subscriptions) and an information model of typed nodes. It also defines a publish/subscribe model (PubSub).
- **MQTT** is a publish/subscribe protocol over TCP in which clients publish to hierarchical topics and a broker routes messages to subscribers.
- **Purdue model / ISA-95 levels** describe a layered network architecture: Level 0 (process), Level 1 (basic control), Level 2 (supervisory control), Level 3 (operations), Level 3.5 (industrial DMZ), and Levels 4 and 5 (enterprise).

**Key Points**

- Protocol translation has several layers (transport, encoding, semantics, information model, interaction style). Getting bytes across is the easy part. Preserving meaning, quality, and timing is the hard part.
- Gateways turn **polled** data into **event-driven** data by detecting changes and publishing on exception.
- A gateway is both a bridge and a security boundary, so it must be hardened, minimally privileged, and outbound-only toward the cloud.
- A gateway must never keep publishing stale values as "good" after losing contact with a device.

### Roles and Architecture

```mermaid
flowchart LR
    subgraph L0["Level 0 to 2: Field and Control"]
        M["Modbus RTU Devices"]
        P["PLCs: EtherNet/IP, S7, Modbus TCP"]
        O["OPC UA Servers"]
        B["BACnet and Other Systems"]
    end
    subgraph GW["Edge Gateway"]
        SB["Southbound Drivers"]
        NM["Normalize and Contextualize"]
        FL["Filter, Deadband, Local Rules"]
        SP["Store and Forward Spool"]
        NB["Northbound Publishers"]
        SB --> NM --> FL --> SP --> NB
    end
    subgraph UP["Level 3.5 and Above"]
        BR["MQTT Broker or Unified Namespace"]
        SC["SCADA, MES, Historian"]
        CL["Cloud Platform"]
    end
    M -->|"RS-485"| SB
    P -->|"Ethernet"| SB
    O -->|"OPC UA sessions"| SB
    B --> SB
    NB -->|"MQTT over TLS, outbound only"| BR
    BR --> SC
    BR --> CL
    BR -.->|"commands, configuration"| NB
```

(svg_diagram) Internal pipeline of a typical gateway:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" role="img">
<title>Edge Gateway Internal Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="310" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">Edge Gateway Internal Pipeline (svg_diagram)</text>
<text x="85" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Southbound</text>
<text x="800" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Northbound</text>
<rect x="20" y="60" width="130" height="45" fill="#f4b183" stroke="#333333" />
<rect x="20" y="115" width="130" height="45" fill="#f4b183" stroke="#333333" />
<rect x="20" y="170" width="130" height="45" fill="#f4b183" stroke="#333333" />
<text x="85" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Modbus RTU / TCP</text>
<text x="85" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">OPC UA client</text>
<text x="85" y="197" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">EtherNet/IP, S7</text>
<rect x="185" y="100" width="110" height="50" fill="#ffd966" stroke="#333333" />
<rect x="315" y="100" width="110" height="50" fill="#ffd966" stroke="#333333" />
<rect x="445" y="100" width="110" height="50" fill="#ffd966" stroke="#333333" />
<rect x="575" y="100" width="110" height="50" fill="#ffd966" stroke="#333333" />
<text x="240" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Point model</text>
<text x="240" y="138" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">tags, types</text>
<text x="370" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Transform</text>
<text x="370" y="138" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">scale, units, quality</text>
<text x="500" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Filter</text>
<text x="500" y="138" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">deadband, rules</text>
<text x="630" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Spool</text>
<text x="630" y="138" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">store and forward</text>
<rect x="725" y="60" width="155" height="45" fill="#c5e0b4" stroke="#333333" />
<rect x="725" y="115" width="155" height="45" fill="#c5e0b4" stroke="#333333" />
<rect x="725" y="170" width="155" height="45" fill="#c5e0b4" stroke="#333333" />
<text x="802" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">MQTT / Sparkplug B</text>
<text x="802" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">OPC UA PubSub / server</text>
<text x="802" y="197" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HTTPS, AMQP, Kafka</text>
<g stroke="#333333" stroke-width="1.5">
<line x1="150" y1="82" x2="185" y2="125" />
<line x1="150" y1="137" x2="185" y2="125" />
<line x1="150" y1="192" x2="185" y2="125" />
<line x1="295" y1="125" x2="315" y2="125" />
<line x1="425" y1="125" x2="445" y2="125" />
<line x1="555" y1="125" x2="575" y2="125" />
<line x1="685" y1="125" x2="725" y2="82" />
<line x1="685" y1="125" x2="725" y2="137" />
<line x1="685" y1="125" x2="725" y2="192" />
</g>
<rect x="20" y="232" width="860" height="28" fill="#fbe5d6" stroke="#333333" />
<text x="450" y="251" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Security: network separation, mTLS uplink, certificate store, signed updates, least privilege</text>
<rect x="20" y="268" width="860" height="28" fill="#deebf7" stroke="#333333" />
<text x="450" y="287" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Management: configuration as code, OTA updates, health metrics, logging, watchdog</text>
</svg>

### Gateway Form Factors and Placement

| Form Factor | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Hardware protocol converter | Dedicated box with fixed protocol pairs (for example, serial Modbus to Modbus TCP, or fieldbus to OPC UA) | Simple, robust, no OS management | Limited transformation logic; vendor-specific configuration |
| Industrial PC or edge computer | General-purpose compute running gateway software or containers | Flexible; supports local analytics and many protocols | Needs OS patching, hardening, and lifecycle management |
| Gateway software on SCADA or HMI server | Vendor module that publishes tags to MQTT | Reuses existing tag database | Couples publishing to the SCADA server's availability |
| PLC-native publishing | Controller publishes MQTT or OPC UA PubSub directly | No extra device | Consumes controller resources; capabilities depend on firmware |
| Containerized or Kubernetes edge | Containers on edge hosts, managed as a fleet | Repeatable deployments and updates | Operational complexity; resource overhead |
| Cloud-vendor edge runtime | Vendor-supplied edge runtime with managed components | Integrated with the vendor's cloud | Vendor coupling; check current lifecycle and platform support |

Placement:

- Put the gateway at the boundary between control and supervisory zones, or in the industrial DMZ (Level 3.5), depending on whether it must reach field devices directly.
- A **two-interface design** is common: one interface on the OT network, one on the uplink network, with IP forwarding disabled between them, so the gateway is an application-level bridge and not a router.

### The Southbound Protocol Landscape

| Protocol | Medium and Defaults | Interaction Style | Notes for Gateways |
| --- | --- | --- | --- |
| Modbus RTU | RS-485/RS-232 serial | Master polls slaves | Single master per bus, serial timing limits throughput |
| Modbus TCP | TCP port 502 | Client polls server | No built-in authentication or encryption; Modbus/TCP Security uses TLS (port 802) |
| EtherNet/IP (CIP) | TCP 44818 explicit messaging, UDP 2222 implicit I/O | Request/response and cyclic I/O | Gateways typically use explicit messaging to read tags |
| Siemens S7 | TCP port 102 | Request/response | Drivers read data blocks; access settings on the PLC matter |
| PROFINET | Ethernet (real-time classes) | Cyclic I/O | Real-time exchange is usually bridged through a controller or specialized interface |
| OPC UA | TCP port 4840 (default) | Sessions, browse, subscriptions | Best southbound source when available; supports push on change |
| BACnet/IP | UDP port 47808 | Read property, COV subscriptions | Building automation, with change-of-value support |
| DNP3 | TCP/serial, port 20000 | Polling plus unsolicited reports | Utilities and SCADA |
| IEC 60870-5-104 | TCP port 2404 | Polling plus spontaneous reports | Power systems |
| MTConnect | HTTP agent | Request/response and streaming | Machine tools |
| Serial ASCII devices | RS-232/RS-485 | Vendor-specific | Needs a custom parser (scales, barcode readers, instruments) |

Prefer a southbound source that can push changes (OPC UA subscriptions, BACnet COV, DNP3 unsolicited) over polling, because it lowers latency and load on the device.

### Northbound Protocols

| Protocol | Role |
| --- | --- |
| MQTT (3.1.1 or 5.0) | The default for publishing to a broker or Unified Namespace, with JSON or Sparkplug B payloads |
| OPC UA PubSub | OPC UA's publish/subscribe model, defined in Part 14 of the specification. It supports two encodings, UADP (compact binary) and JSON, and runs either broker-less over UDP or through brokers using MQTT or AMQP. MQTT is the most widely adopted transport, and a publisher maps its DataSetWriters to MQTT topics. |
| OPC UA server | The gateway exposes translated data as OPC UA nodes. Vendor documentation describes Modbus-to-OPC-UA gateways that poll registers on one side and present the values as OPC UA nodes on the other. |
| AMQP | Enterprise messaging and some cloud hubs |
| HTTPS / REST | Low-rate data, configuration, large file upload |
| Kafka | Direct streaming where the gateway is powerful enough to be a producer |
| SQL / ODBC | Writing to a local or plant database |

An OPC Foundation listing describes an OPC Publisher that converts OPC UA client/server communication into OPC UA PubSub on Azure IoT Edge, using MQTT as the default transport (AMQP also supported) and supporting both JSON and binary encodings. That listing is dated 2020, so confirm the current product behavior before relying on it [Unverified for current versions].

### Translation Fundamentals

Protocol translation happens at several layers, and errors at any layer yield wrong or meaningless data:

| Layer | Question | Example |
| --- | --- | --- |
| Transport | How are bytes carried? | RS-485 serial versus TCP versus UDP multicast |
| Encoding | How are values represented? | Two 16-bit registers forming an IEEE 754 float, with a particular word order |
| Semantics | What does the value mean? | Register 12 is hydraulic pressure in tenths of a bar |
| Information model | How are values organized? | A flat register map versus a hierarchy of typed OPC UA nodes |
| Interaction | How is data requested or delivered? | Master polls every 500 ms versus the server pushes on change |
| Quality and time | How trustworthy and how current? | OPC UA status codes and source timestamps versus Modbus, which carries neither |

#### Interaction-Model Conversion

Polled protocols give the gateway periodic snapshots. The gateway turns them into events:

1. Poll on a **scan class** (for example, fast at 500 ms, slow at 5 s).
2. Compare each value to the last published value.
3. Publish on a change beyond a deadband, or when a heartbeat interval expires.
4. Publish a bad-quality indication when polling fails.

OPC UA works differently. A client creates a subscription containing monitored items. The server samples each item at a sampling interval, applies an optional deadband filter, queues changes, and sends them at the publishing interval. The gateway then relays notifications and does not need to poll, but it must choose sensible sampling, queue size, and publishing interval values.

#### Preserving or Flattening the Information Model

A translation can keep the source's structure (for example, mapping the OPC UA node hierarchy to a topic hierarchy) or flatten it into tag-name-to-value pairs. One vendor describes maintaining the OPC UA data model through translation as a differentiator from gateways that flatten it [vendor claim]. In practice, decide this per use case:

- **Flattening** is simple, but loses types, engineering units, and relationships unless you carry them as metadata.
- **Preserving** structure keeps meaning but needs a consistent mapping to the target namespace, and not every target (a plain MQTT topic tree) can represent every structure.
- A good compromise is to publish a flat, **contextualized** message per metric (value, unit, quality, timestamp, source) under a topic that expresses the asset hierarchy.

### Modbus Specifics

#### Data Model and Addressing

| Table | Access | Function Codes | Classic Reference Range | Protocol Address |
| --- | --- | --- | --- | --- |
| Coils | Read/write bit | 01, 05, 15 | 00001 to 09999 | 0 to 9998 |
| Discrete inputs | Read-only bit | 02 | 10001 to 19999 | 0 to 9998 |
| Input registers | Read-only 16-bit | 04 | 30001 to 39999 | 0 to 9998 |
| Holding registers | Read/write 16-bit | 03, 06, 16 | 40001 to 49999 | 0 to 9998 |

The classic reference numbers are **one-based** and carry a table prefix, but the protocol address on the wire is **zero-based**. Reference 40001 is holding-register address 0. An off-by-one error is one of the most common commissioning faults. Vendor manuals differ on which convention they use, so test against a known value.

Limits: a single read of holding or input registers returns up to 125 registers, and a read of coils returns up to 2000 bits. A serial RTU frame (address, function, data, CRC-16) is at most 256 bytes. Modbus TCP uses a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID) and has no CRC, since TCP provides integrity.

#### Decoding Multi-Register Values

A 32-bit float spans two 16-bit registers, and vendors disagree on word and byte order. Four common layouts exist (named by byte position, A being the most significant byte): `ABCD` (big-endian), `CDAB` (word-swapped), `BADC` (byte-swapped), and `DCBA` (little-endian).

**Example**

The value 187.5 encodes as IEEE 754 single precision `0x433B8000`.

| Order | Register 0 | Register 1 |
| --- | --- | --- |
| `ABCD` | `0x433B` (17211) | `0x8000` (32768) |
| `CDAB` | `0x8000` (32768) | `0x433B` (17211) |

Decoding with the wrong order produces a plausible-looking but wrong number, so verify against a known value from the device display or manual.

Scaling usually converts a raw integer to an engineering value:

$$y = g \cdot x_{raw} + o$$

For example, a raw value of 1874 with gain $g = 0.1$ and offset $o = 0$ gives 187.4. Handle signed versus unsigned interpretation, bit fields (mask and shift), BCD, and string registers explicitly in the point model.

#### Serial Polling Throughput

On RS-485 RTU, the time for one read transaction with $N$ registers is:

$$T_{txn}(N) = \frac{b\,(13 + 2N)}{R} + t_{dev}$$

where $b$ is bits per character (11 for 8E1 or 8N2), $R$ is the baud rate, 13 is the request length (8 bytes) plus the fixed response overhead (5 bytes), $2N$ is the register data in bytes, and $t_{dev}$ is device turnaround time plus inter-frame gaps.

**Example**

At 9600 baud, 8E1, reading $N = 10$ registers in one block, with an assumed $t_{dev} = 10$ ms:

$$T_{txn}(10) = \frac{11 \times 33}{9600} + 0.010 \approx 0.0378 + 0.010 \approx 48\ \text{ms}$$

That allows roughly 21 transactions per second on the bus. Reading the same 10 registers one at a time costs $10 \times \left(\frac{11 \times 15}{9600} + 0.010\right) \approx 10 \times 27.2\ \text{ms} = 272\ \text{ms}$. **Block reads of adjacent registers** therefore reduce poll time roughly sixfold in this example.

The scan budget check is:

$$\sum_{i} T_{txn,i} \le T_{scan}$$

If the sum of all transactions in a scan class exceeds the scan period, scans overrun, timestamps become irregular, and data ages. Reduce the point count, group registers, lower the scan rate, split buses, or move to Modbus TCP.

### Point Model and Mapping Configuration

A gateway needs a declarative **point model** describing each value: where it comes from, how to decode it, and where it goes.

**Example**

A generic mapping file (not tied to a specific product):

```yaml
gateway:
  id: gw-line3-01
  site: manila
sources:
  - id: press07-plc
    type: modbus-tcp
    host: 10.10.3.21
    port: 502
    unit_id: 1
    timeout_ms: 2000
    blocks:
      - name: process
        table: holding
        start: 0
        count: 4
        scan: 500ms
points:
  - name: hyd_pressure
    block: process
    offset: 0
    type: float32
    word_order: ABCD
    unit: bar
    gain: 1.0
    bias: 0.0
    deadband: 0.5
    heartbeat: 60s
    topic: acme/manila/press-shop/line3/cell2/press07/metrics/hyd_pressure
  - name: motor_temp_c
    block: process
    offset: 2
    type: int16
    unit: degC
    gain: 0.1
    deadband: 0.5
    heartbeat: 60s
    topic: acme/manila/press-shop/line3/cell2/press07/metrics/motor_temp_c
quality:
  on_comm_failure: bad
  stale_after: 3s
```

Keep mapping files under version control, validate them (schema, unique topics, valid types), and generate them from an asset register where possible so tag names stay consistent.

#### Quality and Timestamps

- **OPC UA status codes** encode severity in the top two bits: `00` good, `01` uncertain, `10` bad. Map them to the target's quality model without discarding the information.
- **Modbus provides neither quality nor timestamps.** The gateway must stamp the value with a UTC acquisition time (the time of the response is a reasonable approximation, and subtracting half the round trip is a refinement [Inference]) and assign quality from communication status.
- **OPC UA provides a source timestamp and a server timestamp.** Prefer the source timestamp for event time and keep the server timestamp for diagnostics.
- Synchronize the gateway clock (NTP, or PTP where precision matters) and publish times in UTC.

### Translation Scenarios

| Scenario | Approach | Key Pitfalls |
| --- | --- | --- |
| Modbus RTU/TCP to MQTT | Block-read registers, decode, scale, deadband, publish JSON | Word order, addressing offsets, serial throughput, connection limits on devices |
| OPC UA to MQTT | Subscribe to monitored items and publish each change with its status and source time | Session and certificate management, sampling and queue settings, node-ID stability |
| OPC UA to OPC UA PubSub over MQTT | Use a publisher that maps DataSets to topics with JSON or UADP encoding | Consumers must understand the PubSub message format and metadata |
| EtherNet/IP or S7 to OPC UA or MQTT | Use a driver that reads tags or data blocks | Controller CPU load, access protection settings, tag naming |
| MQTT or Sparkplug B to OPC UA | Subscribe to topics and expose values as OPC UA nodes for legacy SCADA | Type fidelity, quality mapping |
| BACnet to MQTT | Use COV subscriptions where available, poll otherwise | Object and property naming, point counts |
| Serial ASCII to MQTT | Write a parser per device with robust framing and error handling | Fragmented frames, timeouts, vendor quirks |
| Database or file to MQTT | Poll queries or tail files, emit rows as events | Duplicates, ordering, high-water-mark tracking |

### Northbound Publication Design

- **Topic mapping:** derive the topic from the point model and the asset hierarchy, not from the source tag name.
- **Payload content:** value, unit, quality, UTC timestamp, and source reference. For payload and namespace conventions, see the namespace design of whatever UNS or broker the gateway feeds.
- **Delivery settings:** QoS 1 for state and metrics that must not be lost, QoS 0 only where the next sample supersedes the last.
- **Retained state:** publish a retained `online` state on connect and register a Last Will that publishes a retained `offline` state, so consumers know the gateway's status.
- **Batching:** grouping several samples per message reduces overhead, at the cost of latency and coarser change semantics.
- **Sparkplug B:** where the target uses it, the gateway acts as an edge node, publishes birth certificates with the full metric set, and manages sequence numbers and rebirth requests.

```mermaid
sequenceDiagram
    participant D as Device
    participant G as Gateway
    participant Q as Local Spool
    participant B as Broker
    G->>D: Read block, scan class fast
    D-->>G: Register values
    G->>G: Decode, scale, apply deadband
    alt Value changed or heartbeat due
        G->>Q: Enqueue message with source timestamp
        Q->>B: Publish QoS 1
        B-->>Q: PUBACK
        Q->>Q: Delete acknowledged message
    else No change
        G->>G: Suppress message
    end
    Note over G,B: Uplink fails
    G->>Q: Messages accumulate on disk
    Note over G,B: Uplink restored
    Q->>B: Replay in order at a limited rate
    G->>D: Read block, timeout
    G->>B: Publish quality bad once on transition
```

### Reliability: Store-and-Forward

When the uplink is down, the gateway should keep collecting and persist messages to disk, then replay them on reconnection.

- **Sizing:** the buffer required is $B_{buf} = r \cdot T_{outage} \cdot (1 + o)$, where $r$ is the data rate, $T_{outage}$ is the longest outage to survive, and $o$ is storage overhead for indexes and metadata. For example, 500 messages/s at an average of 300 bytes is 150 kB/s, so a 4-hour outage (14,400 s) needs about 2.16 GB before overhead.
- **Overflow policy:** decide in advance what to drop when the buffer fills (oldest low-priority data first), and never silently drop alarms or events.
- **Ordering and duplicates:** replay in time order per source, include a sequence number or source timestamp, and expect that QoS 1 and retries can produce duplicates. Consumers should be idempotent.
- **Replay rate limiting:** flushing hours of backlog at line speed can overwhelm a broker or consumers. Throttle it.
- **Reconnect behavior:** use exponential backoff with jitter, so many gateways recovering together do not storm the broker.
- **Persistence and flash wear:** write in batches, use a write-ahead-log database or an append-only queue, and use industrial-grade storage with appropriate endurance.

Platform examples of these patterns:

- **AWS IoT Greengrass v2** provides an MQTT bridge component that relays messages between local client devices, the local publish/subscribe layer, and AWS IoT Core. It uses QoS 1 toward AWS IoT Core even when a local client publishes with QoS 0. A local Moquette MQTT broker component and a client-device authentication component complete the local MQTT path, and offline authentication of client devices was added in the v2.9.0 release. The documentation also lists a stream manager component, whose release notes mention exports to Kinesis destinations, and a newer lightweight runtime ("Nucleus Lite") introduced in the v2.14.0 release notes. Check current component and runtime availability for your target device.
- **Azure IoT Operations** supports OPC UA and MQTT as open standards, lets you connect an OPC UA asset to its edge MQTT broker, and uses data flows to move data to cloud endpoints. Its documentation describes how the local broker buffers data when a destination is unavailable, with a documented limit on supported offline time that depends on the release [Verify for your version].

### Edge Processing

| Function | Purpose | Notes |
| --- | --- | --- |
| Deadband and change detection | Cut volume | Choose the deadband from measurement noise and consumer needs |
| Heartbeat | Distinguish "unchanged" from "silent" | Consumers treat a value as stale after a multiple of the heartbeat |
| Unit conversion | Standardize engineering units | Keep the original unit in metadata if it matters |
| Aggregation | Min, max, mean, count over windows | Publish window start and end, and the aggregation method |
| Derived values | Totalizers, state machines, calculated tags | Keep the logic simple and versioned; heavy analytics belong elsewhere |
| Event detection | Threshold, rate-of-change, alarm filtering | Include hysteresis to avoid chatter |
| Local inference | Run small models near the machine | Treat as a separate lifecycle with model versioning and monitoring |

The sampling period should be short enough to observe the dynamics you care about. A common rule of thumb is to sample at least twice as fast as the fastest relevant change, with margin [Inference], and sampling slower than the process dynamics risks aliasing.

End-to-end latency from the device to the consumer can be budgeted as:

$$L = L_{acq} + L_{proc} + L_{queue} + L_{net} + L_{broker}$$

For polled sources, $L_{acq}$ includes up to one full scan period before the change is even observed.

### Security

The gateway bridges two trust zones, so it is a high-value target.

| Concern | Control |
| --- | --- |
| Zone separation | Two network interfaces with forwarding disabled, firewall rules that allow only the specific southbound protocols to specific device addresses, and a single outbound path northbound |
| Inbound exposure | No inbound connections from the enterprise or internet into the OT interface. The gateway initiates northbound connections. |
| Uplink security | TLS 1.2 or later with mutual authentication, per-gateway certificates, and least-privilege broker permissions |
| Southbound protocol weakness | Plain Modbus/TCP has no authentication or encryption. Restrict by network segmentation and allow-lists, and use Modbus/TCP Security or OPC UA security modes where the devices support them. |
| OPC UA security | Use signed and encrypted sessions (Sign or SignAndEncrypt) with an appropriate security policy, manage application certificates and trust lists, and avoid anonymous access and security mode None in production |
| Write protection | Default to read-only. Allow writes only through an explicit, whitelisted command path with validation, authorization, and logging. Treat any write to a controller as safety-relevant. |
| Credentials and keys | Store private keys in a TPM or secure element where available, and keep secrets out of configuration files and images |
| Platform hardening | Secure boot, minimal OS, disabled unused services, non-root service accounts, read-only root filesystem, container capability dropping |
| Updates | Signed software and configuration updates with rollback, and a patch process aligned with plant maintenance windows |
| Monitoring | Log connections, authentication failures, configuration changes, and write attempts to a central system |

The IEC 62443 series (zones and conduits, component and system security requirements) is the usual framework for specifying and assessing these controls in industrial environments.

### Management and Lifecycle

- **Configuration as code:** store mapping files, templates, and deployment manifests in version control and deploy through a pipeline.
- **Fleet management:** identify each gateway uniquely, group by site and role, and roll out changes in stages.
- **Remote updates:** support over-the-air updates for the runtime, the OS, and the mapping files, with health checks and automatic rollback.
- **Health metrics:** per-source connection status, poll success rate, scan duration versus scan period, queue depth, spool fill percentage, publish failures, clock offset, CPU, memory, temperature, and disk health.
- **Watchdog and recovery:** a hardware or software watchdog, automatic restart, and a clear state-recovery process (republish current values and state after restart).
- **Remote access:** brokered, authenticated, time-limited, and logged. Avoid permanent inbound tunnels.

### Platform and Tool Examples

Examples only. Capabilities and lifecycle status change, so verify before selecting.

| Category | Examples |
| --- | --- |
| Cloud-vendor edge runtimes | AWS IoT Greengrass, Azure IoT Operations, Azure IoT Edge with OPC Publisher |
| Open-source gateway frameworks | Node-RED, EdgeX Foundry, Eclipse Kura |
| Data collection and pipeline agents | Telegraf (Modbus and OPC UA input plugins), Benthos-style stream processors |
| Libraries for custom gateways | pymodbus, libmodbus, asyncua, node-opcua, Eclipse Milo, open62541 |
| Commercial protocol gateways and DataOps | Vendor products for OPC and MQTT bridging and industrial data operations |
| Simulators and test tools | Modbus server simulators, OPC UA demo servers, protocol analyzers |

### Implementation Examples

#### Modbus TCP to MQTT Gateway (Python)

The example uses pymodbus 3.x and paho-mqtt 2.x. The keyword for the Modbus unit/slave identifier has changed between pymodbus releases, so check the installed version's API.

```python
import json, struct, time
from datetime import datetime, timezone
from pymodbus.client import ModbusTcpClient
import paho.mqtt.client as mqtt

PLC_HOST, PLC_PORT, UNIT = "10.10.3.21", 502, 1
BASE = "acme/manila/press-shop/line3/cell2/press07"
HEARTBEAT_S = 60
DEADBAND = {"hyd_pressure": 0.5, "motor_temp_c": 0.5}
STATE_TOPIC = f"{BASE}/state"

def utc_iso():
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%f")[:-3] + "Z"

def float32(r0, r1, order="ABCD"):
    hi, lo = (r0, r1) if order == "ABCD" else (r1, r0)
    return struct.unpack(">f", struct.pack(">HH", hi, lo))[0]

mq = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                 client_id="gw-line3-01", protocol=mqtt.MQTTv5)
mq.tls_set(ca_certs="root-ca.pem", certfile="gw.crt", keyfile="gw.key")
mq.will_set(STATE_TOPIC, json.dumps({"state": "offline"}), qos=1, retain=True)
mq.connect("broker.example.com", 8883, keepalive=30)
mq.loop_start()
mq.publish(STATE_TOPIC, json.dumps({"state": "online"}), qos=1, retain=True)

plc = ModbusTcpClient(PLC_HOST, port=PLC_PORT, timeout=2)
last = {}            # name -> (value, time_sent)
comm_ok = True

def emit(name, value, unit, quality, ts):
    payload = {"v": value, "u": unit, "q": quality, "ts": ts,
               "src": f"modbus:{PLC_HOST}/{UNIT}"}
    mq.publish(f"{BASE}/metrics/{name}", json.dumps(payload), qos=1, retain=True)
    last[name] = (value, time.monotonic())

def should_send(name, value):
    if name not in last:
        return True
    prev, t_sent = last[name]
    return (abs(value - prev) >= DEADBAND[name]
            or time.monotonic() - t_sent >= HEARTBEAT_S)

while True:
    t0 = time.monotonic()
    ts = utc_iso()
    if not plc.connected:
        plc.connect()
    rr = plc.read_holding_registers(0, count=3, slave=UNIT)  # one block read
    if rr.isError():
        if comm_ok:                      # publish bad quality once per transition
            comm_ok = False
            for name in DEADBAND:
                v = last.get(name, (None, 0))[0]
                emit(name, v, "", "bad", ts)
        plc.close()
    else:
        comm_ok = True
        regs = rr.registers
        pressure = float32(regs[0], regs[1])
        temp = (regs[2] if regs[2] < 32768 else regs[2] - 65536) * 0.1  # int16, gain 0.1
        for name, val, unit in (("hyd_pressure", pressure, "bar"),
                                ("motor_temp_c", temp, "degC")):
            if should_send(name, val):
                emit(name, round(val, 3), unit, "good", ts)
    time.sleep(max(0.0, 0.5 - (time.monotonic() - t0)))   # 500 ms scan
```

Points to notice: one block read for all registers, explicit word order and signedness, deadband plus heartbeat, a retained state with a Last Will, and bad quality on communication failure instead of republishing the last value as good.

#### OPC UA to MQTT Gateway (Python)

The example uses the asyncua library. Subscription and status-code helper names may differ across versions.

```python
import asyncio, json
from asyncua import Client
import paho.mqtt.client as mqtt

OPC_URL = "opc.tcp://10.10.3.30:4840"
NODE_MAP = {
    "ns=2;s=Press07.HydPressure": ("hyd_pressure", "bar"),
    "ns=2;s=Press07.MotorTemp":   ("motor_temp_c", "degC"),
}
BASE = "acme/manila/press-shop/line3/cell2/press07/metrics/"

mq = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                 client_id="gw-line3-opcua", protocol=mqtt.MQTTv5)
mq.tls_set(ca_certs="root-ca.pem", certfile="gw.crt", keyfile="gw.key")
mq.connect("broker.example.com", 8883)
mq.loop_start()

class Handler:
    def datachange_notification(self, node, val, data):
        name, unit = NODE_MAP[node.nodeid.to_string()]
        dv = data.monitored_item.Value
        payload = {
            "v": val,
            "u": unit,
            "q": "good" if dv.StatusCode.is_good() else "bad",
            "ts": dv.SourceTimestamp.strftime("%Y-%m-%dT%H:%M:%S.%f")[:-3] + "Z",
        }
        mq.publish(BASE + name, json.dumps(payload), qos=1, retain=True)

async def main():
    # Production use needs a secure channel, application certificate, and trust list
    async with Client(url=OPC_URL) as client:
        nodes = [client.get_node(n) for n in NODE_MAP]
        sub = await client.create_subscription(500, Handler())   # publishing interval, ms
        await sub.subscribe_data_change(nodes)
        while True:
            await asyncio.sleep(1)

asyncio.run(main())
```

#### Durable Spool with SQLite

```python
import sqlite3, time

db = sqlite3.connect("/var/lib/gw/spool.db", isolation_level=None)
db.execute("PRAGMA journal_mode=WAL")
db.execute("PRAGMA synchronous=NORMAL")
db.execute("""CREATE TABLE IF NOT EXISTS spool (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    topic TEXT NOT NULL,
    payload BLOB NOT NULL,
    created REAL NOT NULL)""")

def enqueue(topic, payload):
    db.execute("INSERT INTO spool(topic, payload, created) VALUES (?,?,?)",
               (topic, payload, time.time()))

def drain(client, batch=200, per_second=500):
    rows = db.execute("SELECT id, topic, payload FROM spool ORDER BY id LIMIT ?",
                      (batch,)).fetchall()
    for row_id, topic, payload in rows:
        info = client.publish(topic, payload, qos=1)
        info.wait_for_publish(timeout=5)
        if info.is_published():
            db.execute("DELETE FROM spool WHERE id=?", (row_id,))  # delete after ack
        else:
            break                          # stop at the first failure; keep order
        time.sleep(1.0 / per_second)       # replay rate limit
```

A real implementation also needs a size cap with an overflow policy, priorities, corruption recovery, and metrics on spool depth.

#### Hardened Container Deployment (Docker Compose)

```yaml
services:
  gateway:
    image: registry.example.com/gateway:1.4.2
    restart: unless-stopped
    read_only: true
    cap_drop: [ALL]
    security_opt:
      - no-new-privileges:true
    user: "10001:10001"
    tmpfs:
      - /tmp
    volumes:
      - gw-spool:/var/lib/gw
      - ./config:/etc/gateway:ro
      - ./certs:/etc/gateway/certs:ro
    networks:
      - ot_net
      - uplink_net
    healthcheck:
      test: ["CMD", "/usr/local/bin/gw-health"]
      interval: 30s
      timeout: 5s
      retries: 3
volumes:
  gw-spool:
networks:
  ot_net:
    driver: bridge
    internal: true        # no routing out from the OT-facing network
  uplink_net:
    driver: bridge
```

In production the OT-facing network usually maps to a physical interface (for example with a macvlan or host networking) so the gateway can reach field devices on their subnet. Container network details depend on the host and orchestrator, so confirm the design against your environment.

**Output**

A published metric from the Modbus example, with the matching retained state, looks like:

```text
acme/manila/press-shop/line3/cell2/press07/state                  {"state": "online"}
acme/manila/press-shop/line3/cell2/press07/metrics/hyd_pressure   {"v": 187.5, "u": "bar", "q": "good", "ts": "2026-10-01T02:15:29.200Z", "src": "modbus:10.10.3.21/1"}
```

After a communication failure, the same topic receives one message with `"q": "bad"`, and consumers know not to trust the value.

### Commissioning and Testing

| Test | Method | Pass Criterion |
| --- | --- | --- |
| Point-to-point checkout | Compare each gateway value with the device display or engineering tool | Values, units, and signs match across the range |
| Decode verification | Write known test values (or use known display values) and check word order and scaling | Exact match, including negative and boundary values |
| Scan performance | Measure transaction time per block and total scan duration under load | Scan duration stays within the scan period with margin |
| Deadband and heartbeat | Hold, step, and ramp a signal | Publish on changes beyond the deadband, heartbeat at the configured interval |
| Communication failure | Unplug the device or stop the OPC UA server | Quality turns bad, no stale-good values, quality recovers on reconnect |
| Uplink outage | Block the uplink for longer than typical outages | Spool fills as planned, replay in order, no loss beyond overflow policy, no duplicates visible to idempotent consumers |
| Reboot and power loss | Power-cycle during operation | State and values republish, the spool survives, no corruption |
| Security | Port scan, certificate expiry and revocation tests, attempted unauthorized writes | Only intended ports open, expired or untrusted certificates rejected, writes blocked |
| Time | Check clock offset and behavior after clock jumps | Offset within tolerance, timestamps monotonic or flagged |
| Load | Simulate the full point count and fan-out | Resource use and latency within limits |

Packet capture tools with Modbus and OPC UA dissectors help isolate faults between the gateway and the device.

### Common Failure Modes

- **Wrong word or byte order:** values look plausible but are wrong. Verify with known values.
- **Address off-by-one:** reference numbering (one-based) confused with wire addressing (zero-based).
- **Serial overrun:** the sum of poll times exceeds the scan period, so data ages and timestamps jitter.
- **Connection limits:** many Modbus TCP devices support only a few simultaneous client connections, and extra gateways or SCADA clients can lock each other out.
- **Stale data published as good:** the gateway keeps republishing a cached value after the device stops responding.
- **Certificate expiry:** OPC UA application certificates or uplink certificates expire and the gateway silently stops.
- **Clock drift or jumps:** event ordering and time-series storage break.
- **Duplicate or reordered replay:** a spool replay without sequence numbers or timestamps confuses consumers.
- **Reconnect storm:** many gateways recover at once and overload the broker.
- **Flash wear and full disks:** unbounded logging or spool writes shorten storage life or crash the gateway.
- **Mapping drift:** the PLC program changes, but the mapping file does not, so tags silently refer to different data.
- **Untracked write paths:** a gateway that can write to controllers without authorization and audit becomes a safety and security risk.

### Verification Notes

Confirm these before using them in a design or specification:

- Product-specific statements (cloud-vendor edge runtimes, OPC Publisher, third-party gateways) come from vendor documentation and listings that may be dated or promotional. The OPC Foundation listing cited above is from 2020.
- Greengrass component names, runtime options, stream manager export targets, and Azure IoT Operations buffering and offline limits change by release.
- The Python examples depend on library versions (pymodbus keyword names, asyncua helper names, paho-mqtt 2.x callbacks).
- Default ports and protocol limits listed here are standard values, but individual devices can be configured differently, and device manuals take precedence.
- Throughput and buffer calculations are illustrative and rest on stated assumptions, including a 10 ms device turnaround time.
- Compliance statements (IEC 62443 and related) should be checked against the specific certifications of the products and the facility's risk assessment.

**Key Points**

- A gateway translates across transport, encoding, semantics, information model, and interaction style. A correct translation preserves value, unit, quality, and time, and not only the number.
- Prefer push-capable sources (OPC UA subscriptions, COV, unsolicited reports), and for polled sources use block reads, scan classes, deadband, and heartbeats.
- Model every point declaratively and verify the decode (word order, addressing, scaling) against a known value.
- Design for outages with a bounded, persistent store-and-forward spool, ordered and rate-limited replay, and explicit overflow rules.
- Treat the gateway as a security boundary: separate interfaces, outbound-only uplink, mutual TLS, read-only by default, hardened and signed software.
- Operate gateways as a managed fleet with configuration as code, health metrics, and tested rollback.

**Conclusion**

Edge gateways make legacy and modern industrial equipment usable by IT, cloud, and analytics systems without modifying controllers. They deliver value when the translation is semantically correct, resilient to link and device failures, secure by design, and manageable at scale, with a clear point model, honest quality reporting, and disciplined lifecycle practices.

**Related Topics**

- Modbus function codes, exception responses, and Modbus/TCP Security
- OPC UA information models, subscriptions, and security modes
- OPC UA PubSub (Part 14): UADP and JSON encodings, DataSetWriters, and MQTT mappings
- Sparkplug B edge node behavior, birth and death certificates, and sequence numbers
- Unified Namespace design and contextualization at the edge
- Industrial DataOps and edge data pipelines
- Containerized edge deployments and fleet management
- IEC 62443 zones, conduits, and secure gateway design
- Time synchronization at the edge (NTP and PTP)
- Edge analytics and local inference deployment