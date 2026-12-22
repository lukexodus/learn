## Edge Gateways and Protocol Translation


### Introduction

A robotic cell mixes protocols from different eras and vendors. Grippers speak Modbus RTU over RS-485, PLCs expose S7 or EtherNet/IP tags, newer controllers offer OPC UA, drives speak CANopen, and the robot itself may use a vendor socket API or ROS 2 topics. Upper layers (historians, MES, cloud analytics, fleet tools) expect IT-friendly interfaces such as MQTT, HTTP/REST, Kafka, or OPC UA.

An **edge gateway** is the device and software stack that sits between these worlds. It connects southbound to assets in their native protocols and northbound to IT or cloud systems. It also decodes, normalizes, filters, buffers, secures, and forwards the data, and it mediates any commands going the other way. **Protocol translation** is the core function: converting one protocol's data model, addressing, timing behavior, and security model into another's. Translation is rarely a one-to-one field mapping, because protocols differ in whether they carry timestamps, quality, types, units, events, and methods at all.

**Key Points**

- A gateway is a **semantic translator**, not only a byte converter. Most integration bugs come from byte/word order, scaling, signedness, address offsets, missing timestamps, and lost quality information rather than from transport problems.
- Use a **canonical data model** (hub-and-spoke) so that $N$ protocols need about $2N$ converters instead of up to $N(N-1)$ point-to-point converters.
- Many legacy protocols (Modbus, many serial protocols) have **no timestamps, no quality, and no authentication**. The gateway must add acquisition timestamps and quality, and network segmentation must compensate for missing security.
- The gateway is a **security boundary** between OT and IT zones. It should initiate outbound connections only, hold its own cryptographic identity, and expose no unneeded services.
- Gateways belong in the **supervisory and telemetry path**. Hard real-time control and safety functions stay in controllers and dedicated real-time networks.
- Design for failure: bounded buffers, store-and-forward, reconnect with backoff, watchdogs, and observable health.
- Library APIs, product features, and hardware limits change across versions. Verify them against current documentation.

### Gateway Roles and Taxonomy

| Term | Meaning | Typical behavior |
| --- | --- | --- |
| Protocol converter / protocol gateway | Translates between two specific protocols | Often a fixed-function box (for example Modbus RTU to Modbus TCP, or PROFINET to EtherNet/IP) |
| Device server / serial-to-Ethernet gateway | Exposes serial ports over TCP/IP | Transparent tunnel or protocol-aware Modbus RTU/TCP bridge |
| Edge gateway | General compute node running connectors, buffering, local logic, and security functions | Linux industrial PC or embedded board, containers, configurable drivers |
| IoT gateway | Edge gateway focused on connecting devices to a cloud IoT service | Cloud-managed agent, certificates, device twin |
| Data diode / unidirectional gateway | Hardware-enforced one-way transfer | Telemetry out only, for high-assurance zones |
| Protocol proxy / reverse proxy | Intermediates same-protocol traffic | Access control, connection pooling, rate limiting |
| Bridge (network) | Layer 2 forwarding | No protocol translation |
| Router / firewall | Layer 3/4 forwarding and filtering | No data model translation |

Two translation styles matter in practice:

1. **Transparent tunneling:** bytes are carried unchanged (for example serial-over-IP). It is simple, but it neither adds semantics nor protects the device.
2. **Semantic translation:** the gateway understands both protocols' data models, decodes values into typed engineering values, and re-encodes them for the other side. This is what an industrial edge gateway normally does.

### Gateway Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 500" width="860" height="500" font-family="Arial, Helvetica, sans-serif">
<title>Edge Gateway Internal Architecture (svg_diagram)</title>
<rect width="860" height="500" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Edge Gateway Internal Architecture (svg_diagram)</text>
<rect x="20" y="50" width="200" height="330" rx="8" fill="#f9cf9a" stroke="#555555" />
<text x="120" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Southbound drivers</text>
<rect x="34" y="88" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="120" y="113" text-anchor="middle" font-size="12" fill="#111111">Modbus RTU / TCP</text>
<rect x="34" y="136" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="120" y="161" text-anchor="middle" font-size="12" fill="#111111">OPC UA client</text>
<rect x="34" y="184" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="120" y="209" text-anchor="middle" font-size="12" fill="#111111">EtherNet/IP, S7</text>
<rect x="34" y="232" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="120" y="257" text-anchor="middle" font-size="12" fill="#111111">CANopen, serial</text>
<rect x="34" y="280" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="120" y="305" text-anchor="middle" font-size="12" fill="#111111">Vendor APIs, ROS 2</text>
<text x="120" y="352" text-anchor="middle" font-size="11" fill="#111111">poll, subscribe, write</text>
<rect x="270" y="50" width="320" height="330" rx="8" fill="#d2e3fc" stroke="#555555" />
<text x="430" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Core pipeline</text>
<rect x="288" y="88" width="284" height="38" rx="5" fill="#ffffff" stroke="#777777" />
<text x="430" y="112" text-anchor="middle" font-size="12" fill="#111111">Decode: byte order, types, bit fields</text>
<rect x="288" y="132" width="284" height="38" rx="5" fill="#ffffff" stroke="#777777" />
<text x="430" y="156" text-anchor="middle" font-size="12" fill="#111111">Normalize: scale, units, canonical names</text>
<rect x="288" y="176" width="284" height="38" rx="5" fill="#ffffff" stroke="#777777" />
<text x="430" y="200" text-anchor="middle" font-size="12" fill="#111111">Validate and add quality, timestamps</text>
<rect x="288" y="220" width="284" height="38" rx="5" fill="#ffffff" stroke="#777777" />
<text x="430" y="244" text-anchor="middle" font-size="12" fill="#111111">Filter: deadband, heartbeat, rules</text>
<rect x="288" y="264" width="284" height="38" rx="5" fill="#ffffff" stroke="#777777" />
<text x="430" y="288" text-anchor="middle" font-size="12" fill="#111111">Local state cache and edge analytics</text>
<rect x="288" y="308" width="284" height="56" rx="5" fill="#fde7c8" stroke="#777777" />
<text x="430" y="330" text-anchor="middle" font-size="12" fill="#111111">Store-and-forward buffer</text>
<text x="430" y="350" text-anchor="middle" font-size="11" fill="#111111">bounded, persistent, priority-aware</text>
<rect x="640" y="50" width="200" height="330" rx="8" fill="#b6d4fa" stroke="#555555" />
<text x="740" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Northbound interfaces</text>
<rect x="654" y="88" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="740" y="113" text-anchor="middle" font-size="12" fill="#111111">MQTT / Sparkplug client</text>
<rect x="654" y="136" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="740" y="161" text-anchor="middle" font-size="12" fill="#111111">OPC UA server</text>
<rect x="654" y="184" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="740" y="209" text-anchor="middle" font-size="12" fill="#111111">REST / gRPC API</text>
<rect x="654" y="232" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="740" y="257" text-anchor="middle" font-size="12" fill="#111111">Kafka / AMQP producer</text>
<rect x="654" y="280" width="172" height="40" rx="5" fill="#ffffff" stroke="#777777" />
<text x="740" y="305" text-anchor="middle" font-size="12" fill="#111111">Command validator</text>
<text x="740" y="352" text-anchor="middle" font-size="11" fill="#111111">publish, serve, accept commands</text>
<line x1="222" y1="215" x2="268" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#g1)" />
<line x1="592" y1="215" x2="638" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#g1)" />
<rect x="20" y="396" width="820" height="84" rx="8" fill="#f3e5f5" stroke="#555555" />
<text x="430" y="420" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Management plane</text>
<text x="430" y="444" text-anchor="middle" font-size="12" fill="#111111">configuration (versioned, validated) | device identity and certificates | OTA updates and rollback</text>
<text x="430" y="464" text-anchor="middle" font-size="12" fill="#111111">metrics, logs, health checks | watchdog | time synchronization | audit trail</text>
</svg>

Functional responsibilities:

| Function | Description |
| --- | --- |
| Acquisition | Poll registers or tags, subscribe to data changes, receive pushed frames |
| Decoding | Convert raw bits and registers to typed values (byte order, signedness, floats, strings, bit fields) |
| Normalization | Apply scaling and offset, convert units, map to canonical metric names |
| Contextualization | Attach asset ID, hierarchy path, schema identifier, and semantic identifiers |
| Quality and time | Attach acquisition or source timestamps, quality flags, and sequence numbers |
| Data reduction | Deadband, heartbeat, aggregation, feature extraction |
| Buffering | Store-and-forward during uplink loss, with defined overflow policy |
| Command mediation | Validate, authorize, translate, execute, and acknowledge downward writes |
| Security | Authenticate peers, encrypt links, enforce least privilege, isolate zones |
| Management | Remote configuration, updates, diagnostics, and fleet monitoring |

### Hardware and Platform Considerations

| Concern | Considerations |
| --- | --- |
| Compute class | Microcontroller gateways handle one protocol and little buffering. Linux-class SoCs or industrial PCs run multiple drivers, TLS, containers, and local analytics. |
| Interfaces | Isolated RS-485/RS-232, CAN, multiple Ethernet ports (separate OT and IT interfaces), optional fieldbus cards. |
| Environment | Fanless design, extended temperature range, DIN-rail mounting, wide-range DC input, EMC and vibration ratings suited to the cell. |
| Storage | Industrial-grade flash with wear leveling. Batch buffer writes and avoid per-message sync writes to limit wear. |
| Security hardware | TPM or secure element for key storage, secure boot, hardware crypto acceleration. |
| Timing | Hardware timestamping NIC if PTP accuracy is needed. A battery-backed RTC avoids bad timestamps after power loss. |
| Operating system | Hardened Linux with minimal packages. A real-time kernel is only needed if the gateway participates in time-critical exchange. |
| Power and recovery | Graceful shutdown on power loss, hardware watchdog, automatic restart of services. |

[Inference] A common split places one dual-NIC gateway per cell or machine line. This keeps failure domains small and keeps each polling load local.

### Protocol Translation Fundamentals

#### Dimensions of Mismatch

| Dimension | Question the gateway must answer | Typical trouble spot |
| --- | --- | --- |
| Data model | Flat registers, tags, or a rich object graph? | Mapping a Modbus register block to a structured asset model |
| Addressing | Numeric offsets, symbolic names, or node IDs? | Off-by-one errors between 0-based and 1-based register numbering |
| Data types | Which widths, endianness, and encodings? | 32-bit float in two 16-bit registers with vendor-specific word order |
| Timing | Polled, change-notified, or cyclic push? | Polling misses events shorter than the poll period |
| Time and quality | Does the source supply a timestamp and status? | Modbus provides neither, so they must be synthesized |
| Semantics | Units, scaling, enumerations, and meaning | Raw counts that need scaling, undocumented status bits |
| Transport | Serial, UDP, TCP, or broker | Serial buses serialize requests, so latency adds up per device |
| Security | Authentication, authorization, encryption | Legacy protocols have none, so the gateway enforces it elsewhere |
| Services | Read/write only, or methods and events? | OPC UA methods and events have no register equivalent |

#### Information Loss and Addition

Translation can drop or invent information. Be explicit about both.

| Source property | Typical target need | Gateway action |
| --- | --- | --- |
| No timestamp (Modbus, many serial protocols) | Timestamp per value | Add **acquisition time**, and document that it is not the physical sampling time |
| No quality (Modbus) | Good / uncertain / bad | Derive from exception codes, timeouts, staleness, range checks |
| OPC UA StatusCode and source timestamp | Flat MQTT JSON | Carry them as explicit fields rather than discarding them |
| OPC UA method call | Register write | Not generally translatable. Wrap as a command with a defined contract. |
| Alarm with acknowledgment state (OPC UA Alarms and Conditions) | Boolean register | Lossy. Publish an event object and keep the state machine in the gateway if needed. |
| Raw integer with undocumented scaling | Engineering value with unit | Capture the scaling in the mapping config and review it with the device documentation |

#### Hub-and-Spoke versus Point-to-Point

With $N$ protocols and a direct converter for every ordered pair, the number of converters is:

$$C_{\text{p2p}} = N(N-1)$$

With a **canonical model**, each protocol needs one inbound and one outbound adapter to the canonical form:

$$C_{\text{canonical}} = 2N$$

**Example**

With $N = 6$ protocols, point-to-point needs $6 \times 5 = 30$ converters, while a canonical model needs $2 \times 6 = 12$ adapters. The canonical model also gives one place to define names, units, quality, and timestamps. The cost is one extra mapping step, and the canonical model must be governed so it does not become a lowest common denominator.

#### Canonical Data Point

A canonical point commonly includes:

| Field | Purpose |
| --- | --- |
| `asset_id` | Stable identity of the asset (not an IP address or register number) |
| `metric` | Governed metric name (for example `grip_force_n`) |
| `value` | Typed value |
| `unit` | Unit (or reference to a dictionary entry) |
| `quality` | `good`, `uncertain`, `bad`, `stale`, `comm_fail` |
| `ts` | Source or acquisition timestamp (UTC) |
| `ts_kind` | `source` or `acquired`, so consumers know what the timestamp means |
| `seq` | Per-stream sequence number to detect gaps |
| `schema` | Schema identifier and version |

### Translation Pipeline

```mermaid
flowchart LR
    A[Southbound read or notification] --> B[Decode raw bytes to typed value]
    B --> C[Scale and convert units]
    C --> D[Map to canonical name and asset]
    D --> E[Validate range and rate of change]
    E --> F[Attach quality and timestamp]
    F --> G{Deadband or heartbeat passed}
    G -- No --> H[Update local cache only]
    G -- Yes --> I[Serialize to target schema]
    I --> J[Store-and-forward buffer]
    J --> K[Northbound publish]
    K --> L[Acknowledge and trim buffer]
```

Each stage should be separately testable. Keep device-specific knowledge (register maps, scaling, byte order) in **data** (configuration), and keep the pipeline code generic.

### Protocol-Specific Translation Notes

#### Comparison of Common Southbound Protocols

| Protocol | Data model | Access style | Timestamps / quality | Built-in security | Typical use in a robotic cell |
| --- | --- | --- | --- | --- | --- |
| Modbus RTU / TCP | Coils, discrete inputs, input and holding registers (16-bit) | Client polls, server responds | None | None | Grippers, sensors, drives, power meters, simple PLCs |
| OPC UA (IEC 62541) | Typed node graph with references, methods, events | Client/server sessions with subscriptions, plus PubSub | Source timestamp and StatusCode | Certificates, signing, encryption, user tokens | Modern controllers and machines, standardized robotics models |
| EtherNet/IP (CIP) | Objects and attributes, symbolic tags on some controllers, I/O assemblies | Explicit messaging (request/response) and implicit cyclic I/O | None by default | CIP Security is optional and not universal [Unverified: product support] | Rockwell and other CIP-based PLCs, drives, I/O |
| Siemens S7 (S7comm, S7CommPlus) | Data blocks, merkers, inputs/outputs by address | Request/response | None | Varies by CPU generation and configuration [Unverified] | Siemens PLCs. OPC UA is generally preferred where the CPU supports it. |
| PROFINET | Cyclic I/O data and acyclic records | IO controller/device | None | Limited | Gateways usually act as an IO device or controller using certified hardware |
| EtherCAT | Process data in a shared frame | Master drives a ring | Distributed clocks (not application timestamps) | Limited | Servo drives. Needs a master, and rarely goes through a generic IT gateway |
| CANopen / CAN | Object dictionary, PDO, SDO | Message based | None | None | Drives, sensors, mobile robot subsystems |
| MTConnect | Standardized XML/JSON device model | HTTP pull or stream | Timestamps in the stream | HTTP/TLS options | CNC and machine tools |
| MQTT / Sparkplug | Topic tree, payloads | Publish/subscribe | Depends on payload | TLS and broker auth | Northbound transport and UNS integration |
| ROS 2 (DDS) | Typed topics, services, actions | Data-centric pub/sub | Header stamps in messages | DDS-Security (optional) | Inside the robot or cell |

#### Modbus Details

*Refresher:* Modbus is a client/server protocol in which the client reads and writes 16-bit registers and single-bit coils at numeric addresses on a server identified by a unit (slave) ID, over serial (RTU or ASCII) or TCP.

- **Function codes:** 01 read coils, 02 read discrete inputs, 03 read holding registers, 04 read input registers, 05/06 write single coil/register, 15/16 write multiple coils/registers.
- **Block limits:** the specification limits a read of holding or input registers to 125 registers per request and a multiple-register write to 123, so the gateway must split larger blocks. Many devices set lower limits.
- **Exception responses:** the server returns the function code with the top bit set plus an exception code.

| Exception code | Meaning | Gateway interpretation |
| --- | --- | --- |
| 01 | Illegal function | Configuration error: device does not support the function code |
| 02 | Illegal data address | Configuration error: wrong register map or offset |
| 03 | Illegal data value | Bad request length or value |
| 04 | Slave device failure | Device fault. Mark quality `bad` |
| 06 | Slave device busy | Transient. Retry with backoff |
| 0A | Gateway path unavailable | Upstream Modbus gateway problem |
| 0B | Gateway target device failed to respond | Device offline behind a Modbus gateway. Mark `comm_fail` |

- **Addressing pitfalls:** documentation often uses "40001" notation (reference number with a function-type prefix), while the protocol address in the frame is 0-based. Register 40001 in a manual typically corresponds to protocol address 0, but some vendors number differently. Always confirm with a test read of a known value.
- **Modbus TCP vs RTU:** TCP replaces the address byte and CRC with a 7-byte MBAP header (transaction ID, protocol ID, length, unit ID) and relies on TCP for integrity. A Modbus TCP-to-RTU gateway maps the **unit ID** to the serial slave address. A serial bus carries one request at a time, so the gateway queues requests, and its TCP timeouts must exceed the serial retry budget.
- **Connection limits:** many embedded Modbus TCP servers accept only a few simultaneous connections. Use one connection per device, and avoid running two pollers against the same device.

#### Byte and Word Order

A 32-bit value (for example an IEEE 754 float) occupies two 16-bit registers, and vendors disagree about ordering. The four common variants are named after the byte positions A (most significant) through D (least significant) of the value.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" font-family="Arial, Helvetica, sans-serif">
<title>Register Layouts for the Float 10.0 (0x41200000) (svg_diagram)</title>
<rect width="760" height="290" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Register Layouts for the Float 10.0 (0x41200000) (svg_diagram)</text>
<text x="40" y="58" font-size="12" font-weight="bold" fill="#111111">Name</text>
<text x="190" y="58" font-size="12" font-weight="bold" fill="#111111">Register N</text>
<text x="360" y="58" font-size="12" font-weight="bold" fill="#111111">Register N+1</text>
<text x="540" y="58" font-size="12" font-weight="bold" fill="#111111">Meaning</text>
<text x="40" y="94" font-size="13" fill="#111111">ABCD</text>
<rect x="180" y="72" width="150" height="32" fill="#d2e3fc" stroke="#555555" />
<text x="255" y="93" text-anchor="middle" font-size="12" fill="#111111">0x4120 (A B)</text>
<rect x="350" y="72" width="150" height="32" fill="#fde7c8" stroke="#555555" />
<text x="425" y="93" text-anchor="middle" font-size="12" fill="#111111">0x0000 (C D)</text>
<text x="540" y="93" font-size="12" fill="#111111">big-endian words and bytes</text>
<text x="40" y="146" font-size="13" fill="#111111">CDAB</text>
<rect x="180" y="124" width="150" height="32" fill="#fde7c8" stroke="#555555" />
<text x="255" y="145" text-anchor="middle" font-size="12" fill="#111111">0x0000 (C D)</text>
<rect x="350" y="124" width="150" height="32" fill="#d2e3fc" stroke="#555555" />
<text x="425" y="145" text-anchor="middle" font-size="12" fill="#111111">0x4120 (A B)</text>
<text x="540" y="145" font-size="12" fill="#111111">words swapped</text>
<text x="40" y="198" font-size="13" fill="#111111">BADC</text>
<rect x="180" y="176" width="150" height="32" fill="#d2e3fc" stroke="#555555" />
<text x="255" y="197" text-anchor="middle" font-size="12" fill="#111111">0x2041 (B A)</text>
<rect x="350" y="176" width="150" height="32" fill="#fde7c8" stroke="#555555" />
<text x="425" y="197" text-anchor="middle" font-size="12" fill="#111111">0x0000 (D C)</text>
<text x="540" y="197" font-size="12" fill="#111111">bytes swapped inside each word</text>
<text x="40" y="250" font-size="13" fill="#111111">DCBA</text>
<rect x="180" y="228" width="150" height="32" fill="#fde7c8" stroke="#555555" />
<text x="255" y="249" text-anchor="middle" font-size="12" fill="#111111">0x0000 (D C)</text>
<rect x="350" y="228" width="150" height="32" fill="#d2e3fc" stroke="#555555" />
<text x="425" y="249" text-anchor="middle" font-size="12" fill="#111111">0x2041 (B A)</text>
<text x="540" y="249" font-size="12" fill="#111111">full little-endian</text>
</svg>

For a float stored as bits $b_{31} \dots b_0$, the decoded value is:

$$v = (-1)^{s} \cdot 2^{e-127} \cdot \left(1 + \frac{m}{2^{23}}\right)$$

with sign bit $s$, 8-bit exponent $e$, and 23-bit mantissa $m$ (normal numbers). For `0x41200000`: $s = 0$, $e = 130$, $m = 2097152$, so $v = 2^{3} \cdot 1.25 = 10.0$.

**Scaling** converts raw integers to engineering units:

$$x_{\text{eng}} = k \cdot x_{\text{raw}} + c$$

where $k$ is the scale and $c$ the offset. Signed 16-bit values use two's complement, so a raw register `0xFFFF` is $-1$ when the point is declared `s16` and $65535$ when declared `u16`.

#### OPC UA Southbound Details

*Refresher:* OPC UA (IEC 62541) exposes a typed address space of nodes. A client opens a session and creates **subscriptions** containing **monitored items**, and the server sends notifications when values change.

| Parameter | Role | Guidance |
| --- | --- | --- |
| Publishing interval | How often the server sends notification batches | Match the slowest acceptable end-to-end latency |
| Sampling interval | How often the server samples the underlying variable | Set at or below the publishing interval. The server may revise it |
| Queue size and discard policy | Values retained between publishes | Use a queue size above 1 when bursts matter, so changes are not overwritten |
| Data change filter (deadband) | Absolute or percent deadband on analog values | Pushes report-by-exception into the server |
| Keep-alive and lifetime counts | Detect dead subscriptions | Gateways must republish or recreate subscriptions after a lifetime timeout |
| StatusCode | Severity in the top two bits: `00` good, `01` uncertain, `10` bad | Map into canonical quality and carry the original code for diagnostics |
| Source and server timestamps | Time at the source vs time at the server | Prefer the source timestamp, and record which one was used |

Gateway tips: prefer subscriptions over polling, handle certificate trust (application instance certificates) explicitly, and handle session re-establishment and node ID changes after a controller program download. Browse names and namespace URIs are more stable than numeric namespace indexes, so resolve namespace indexes by URI at connect time.

#### EtherNet/IP and S7 Details

- **EtherNet/IP:** Logix-class controllers expose symbolic tags via CIP explicit messaging. Open-source libraries such as `libplctag` and `pycomm3` implement tag read/write [Unverified: supported controller families and firmware]. Tag reads consume controller communication resources, so group reads and avoid very fast polling.
- **Siemens S7:** the classic approach reads data blocks by absolute address (for example with `snap7`). Modern S7-1200/1500 CPUs may require enabling PUT/GET access and non-optimized block access for this method, which weakens the security posture [Unverified: current CPU behavior]. OPC UA from the CPU is usually the cleaner and more secure option where available.

#### CAN and Serial Notes

- **CANopen:** map PDOs for cyclic data and SDOs for configuration. Decode using the device's EDS or object dictionary, and do not hard-code indexes without the device description.
- **RS-485:** needs correct termination and biasing, isolation between segments, and consistent baud, parity, and stop bits across the bus. Wrong parity settings look like random CRC errors.

### Polling Design and Timing

#### Polling vs Subscription

| Approach | Pros | Cons |
| --- | --- | --- |
| Polling | Works with any request/response protocol, simple, predictable load | Wastes bandwidth when nothing changes, misses events shorter than the poll period, latency up to one period |
| Subscription / notification | Efficient, lower latency for changes | Requires protocol support, needs recovery logic for lost subscriptions |
| Cyclic push (implicit I/O, PubSub) | Deterministic, low overhead | Needs configuration of connections and RPI, limited visibility into semantics |

Polling at period $T$ can miss pulses shorter than $T$. To capture an event of minimum duration $\tau$, the poll period must satisfy $T \le \tau$ (with margin for jitter). If the device offers latched flags, event counters, or an event buffer, read those instead of sampling the instantaneous state.

#### Modbus RTU Transaction Time

For serial framing with $n_{\text{bits}}$ bits per character (start, data, parity, stop) at baud rate $R$, one character takes $t_c = n_{\text{bits}}/R$. A transaction consists of the request frame, the response frame, and the inter-frame silent interval (3.5 character times, at least 1.75 ms recommended above 19200 baud), plus the device's turnaround time $t_{\text{slave}}$:

$$T_{\text{txn}} = (b_{\text{req}} + b_{\text{resp}})\,t_c + 2 \cdot 3.5\,t_c + t_{\text{slave}}$$

For a function 03 read of $n$ registers: $b_{\text{req}} = 8$ and $b_{\text{resp}} = 5 + 2n$ bytes.

**Example**

At 19200 baud with 8E1 framing (11 bits per character), $t_c = 11/19200 \approx 0.573$ ms. Reading $n = 10$ registers gives $b_{\text{req}} = 8$ and $b_{\text{resp}} = 25$, so 33 bytes on the wire: $33 \times 0.573 \approx 18.9$ ms. The two silent intervals add $2 \times 3.5 \times 0.573 \approx 4.0$ ms. With an assumed slave turnaround of 5 ms (device dependent), $T_{\text{txn}} \approx 27.9$ ms. Ten devices on one bus therefore need about 279 ms per full scan, so no device can be refreshed faster than about 3.6 Hz on that bus. Faster refresh needs a higher baud rate, fewer registers per read, multiple buses, or slower polling for non-critical points.

#### Block Read Planning

Reading contiguous registers in one request is far cheaper than one request per point, because per-request overhead (framing, silence, turnaround) dominates. A planner merges nearby registers into blocks and tolerates small gaps, limited by the device's maximum block size.

#### Throughput Planning

The raw point rate entering the gateway is:

$$\Theta_{\text{raw}} = \sum_{i} \frac{n_i}{T_i}$$

where $n_i$ is the number of points of device $i$ and $T_i$ its poll period. After report-by-exception with reduction ratio $\rho$:

$$\Theta_{\text{out}} = (1-\rho)\,\Theta_{\text{raw}}$$

**Example**

20 devices with 25 points each, polled every 0.5 s, give $\Theta_{\text{raw}} = 20 \times 25 / 0.5 = 1000$ points/s. With a deadband that removes 90% of samples, $\Theta_{\text{out}} \approx 100$ points/s. Batching several points per MQTT message lowers broker message rates further.

#### Timestamp Uncertainty for Polled Data

For a source without timestamps, the best available estimate of when a value was sampled is the midpoint of the request round trip:

$$\hat{t}_{\text{sample}} \approx t_{\text{req}} + \frac{t_{\text{rtt}}}{2}, \qquad \text{uncertainty} \approx \pm\frac{t_{\text{rtt}}}{2}$$

This assumes symmetric network delay and ignores any internal sampling delay inside the device. Record these timestamps as **acquisition time**, and use a precise, synchronized gateway clock (NTP for millisecond-class needs, PTP where sub-millisecond alignment across gateways is required).

### Code Examples

#### Mapping Configuration

Device-specific knowledge lives in declarative configuration. This YAML is an illustrative schema.

```yaml
gateway:
  id: gw-site1-cell3
  topic_base: acme/site1/assembly/cell3
  schema: https://example.com/schemas/telemetry/1.0

devices:
  - id: gripper01
    driver: modbus_tcp
    host: 192.168.10.31
    port: 502
    unit_id: 1
    poll_ms: 200
    timeout_ms: 500
    retries: 2
    points:
      - {name: grip_position_mm, register: 100, dtype: f32, word_order: big,
         unit: mm, deadband: 0.1, heartbeat_s: 30}
      - {name: grip_force_n, register: 102, dtype: u16, scale: 0.1,
         unit: N, deadband: 0.2, heartbeat_s: 30}
      - {name: temperature_c, register: 103, dtype: s16, scale: 0.1,
         unit: degC, deadband: 0.5, heartbeat_s: 60}
```

#### Decoder, Block Planner, and Change Filter (Python)

This is a driver-independent core. The decoding functions are pure and easy to unit test.

```python
import struct
import time
from dataclasses import dataclass

WIDTH = {"u16": 1, "s16": 1, "u32": 2, "s32": 2, "f32": 2}
FMT = {"u16": ">H", "s16": ">h", "u32": ">I", "s32": ">i", "f32": ">f"}


@dataclass(frozen=True)
class PointMap:
    name: str
    register: int
    dtype: str                  # u16, s16, u32, s32, f32
    unit: str = ""
    word_order: str = "big"     # "big" = ABCD/BADC family, "little" = CDAB/DCBA family
    swap_bytes: bool = False    # True swaps the two bytes inside each register
    scale: float = 1.0
    offset: float = 0.0
    deadband: float = 0.0
    heartbeat_s: float = 60.0


def decode(registers, dtype, word_order="big", swap_bytes=False):
    """Decode 16-bit Modbus registers into a Python number."""
    words = list(registers)
    if len(words) != WIDTH[dtype]:
        raise ValueError(f"{dtype} needs {WIDTH[dtype]} register(s), got {len(words)}")
    if word_order == "little":
        words.reverse()
    pack = "<H" if swap_bytes else ">H"
    raw = b"".join(struct.pack(pack, w) for w in words)
    return struct.unpack(FMT[dtype], raw)[0]


def to_engineering(point: PointMap, registers):
    raw = decode(registers, point.dtype, point.word_order, point.swap_bytes)
    return raw * point.scale + point.offset


def plan_blocks(points, max_gap=4, max_regs=125):
    """Group register points into a few contiguous read blocks (start, count)."""
    spans = sorted((p.register, p.register + WIDTH[p.dtype]) for p in points)
    blocks = []
    for start, end in spans:
        if blocks and start - blocks[-1][1] <= max_gap and end - blocks[-1][0] <= max_regs:
            blocks[-1][1] = max(blocks[-1][1], end)
        else:
            blocks.append([start, end])
    return [(s, e - s) for s, e in blocks]


class ChangeFilter:
    """Report by exception: send on deadband exceed or heartbeat expiry."""

    def __init__(self):
        self._last = {}         # key -> (value, time)

    def should_send(self, key, value, now, deadband, heartbeat_s):
        last = self._last.get(key)
        if (last is None
                or abs(value - last[0]) > deadband
                or now - last[1] >= heartbeat_s):
            self._last[key] = (value, now)
            return True
        return False
```

#### Modbus TCP Driver and Poll Loop (Python)

The driver wraps `pymodbus`. The keyword used for the unit ID has changed across `pymodbus` releases (`unit`, `slave`, and later `device_id` in some versions), so check the release you use. Error handling is simplified for readability.

```python
import asyncio
import json
import time

from pymodbus.client import AsyncModbusTcpClient

# PointMap, plan_blocks, to_engineering, ChangeFilter as defined above


class ModbusTcpDriver:
    def __init__(self, host, port=502, unit=1, timeout=0.5):
        self._client = AsyncModbusTcpClient(host, port=port, timeout=timeout)
        self._unit = unit

    async def connect(self):
        await self._client.connect()

    async def read_holding(self, address, count):
        # Parameter name for the unit ID depends on the pymodbus version
        rr = await self._client.read_holding_registers(address, count=count, slave=self._unit)
        if rr.isError():
            raise IOError(f"modbus error at {address}+{count}: {rr}")
        return rr.registers


async def poll_device(driver, points, asset_id, period_s, publish, topic):
    blocks = plan_blocks(points)
    flt = ChangeFilter()
    seq = 0
    while True:
        started = time.monotonic()
        t_req = time.time()
        quality = "good"
        regs = {}
        try:
            for start, count in blocks:
                data = await driver.read_holding(start, count)
                for i, value in enumerate(data):
                    regs[start + i] = value
        except (IOError, asyncio.TimeoutError):
            quality = "comm_fail"

        t_acq = t_req + (time.time() - t_req) / 2      # midpoint estimate
        for p in points:
            if quality == "good":
                words = [regs[p.register + k] for k in range(WIDTH[p.dtype])]
                value = to_engineering(p, words)
            else:
                value = None
            key = (asset_id, p.name)
            numeric = value if value is not None else float("nan")
            send = value is None or flt.should_send(key, numeric, t_acq,
                                                    p.deadband, p.heartbeat_s)
            if send:
                seq += 1
                publish(topic, json.dumps({
                    "schema": "https://example.com/schemas/telemetry/1.0",
                    "asset_id": asset_id, "metric": p.name, "value": value,
                    "unit": p.unit, "quality": quality,
                    "ts": t_acq, "ts_kind": "acquired", "seq": seq,
                }))
        await asyncio.sleep(max(0.0, period_s - (time.monotonic() - started)))
```

**Output** (illustrative message published for one point)

```json
{"schema": "https://example.com/schemas/telemetry/1.0", "asset_id": "gripper01",
 "metric": "grip_force_n", "value": 25.3, "unit": "N", "quality": "good",
 "ts": 1790000130.131, "ts_kind": "acquired", "seq": 812}
```

In production, publish `comm_fail` only on state transitions (not every cycle), publish a retained `status` message, apply exponential backoff on reconnect, and keep one task per device so a slow device does not delay others.

#### Unit Tests for Decoding (pytest)

Decoding is the most common source of silent errors, so test every byte-order variant against known vectors.

```python
import pytest
from gateway_core import decode, plan_blocks, PointMap


@pytest.mark.parametrize("regs, dtype, word_order, swap, expected", [
    ([0x4120, 0x0000], "f32", "big",    False, 10.0),   # ABCD
    ([0x0000, 0x4120], "f32", "little", False, 10.0),   # CDAB
    ([0x2041, 0x0000], "f32", "big",    True,  10.0),   # BADC
    ([0x0000, 0x2041], "f32", "little", True,  10.0),   # DCBA
    ([0xFFFF],         "s16", "big",    False, -1),
    ([0xFFFF],         "u16", "big",    False, 65535),
    ([0x0001, 0x86A0], "u32", "big",    False, 100000),
])
def test_decode_variants(regs, dtype, word_order, swap, expected):
    assert decode(regs, dtype, word_order, swap) == pytest.approx(expected)


def test_decode_wrong_width_raises():
    with pytest.raises(ValueError):
        decode([0x4120], "f32")


def test_plan_blocks_merges_small_gaps_and_splits_large_ones():
    pts = [PointMap("a", 100, "f32"), PointMap("b", 102, "u16"),
           PointMap("c", 300, "u16")]
    assert plan_blocks(pts, max_gap=4) == [(100, 3), (300, 1)]
```

### Canonical Model Mapping and Quality

#### Quality Mapping

| Source condition | Canonical quality |
| --- | --- |
| OPC UA StatusCode severity `00` (good) | `good` |
| OPC UA StatusCode severity `01` (uncertain) | `uncertain` |
| OPC UA StatusCode severity `10` (bad) | `bad` |
| Modbus exception 04 | `bad` |
| Modbus timeout, connection loss, exception 0B | `comm_fail` |
| Value outside configured physical range | `bad` (or `uncertain` if only suspicious) |
| Age of last good value above threshold | `stale` |
| Device reports a simulated or manual-override status bit | `uncertain` |

Keep the original source status in an optional field (for example the OPC UA StatusCode) so diagnostics are not lost.

#### Bit Fields and Enumerations

Status words usually pack several flags. Map each bit to its own named boolean or enumeration in the configuration, and document the bit numbering convention (bit 0 is the least significant bit of the register, which is not the same as the first bit shown in some vendor tables).

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | `ready` | Device ready |
| 1 | `moving` | Motion in progress |
| 2 | `fault` | Fault active |
| 3 | `object_detected` | Object detected between fingers |

Extraction: `flag = (status_word >> bit) & 1`.

### Southbound Connection Management

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting : start or retry timer
    Connecting --> Connected : link established
    Connecting --> Backoff : connect failed
    Connected --> Degraded : read errors above threshold
    Degraded --> Connected : reads succeed again
    Degraded --> Backoff : error budget exhausted
    Connected --> Backoff : link lost
    Backoff --> Connecting : delay elapsed
    Backoff --> Disconnected : disabled by configuration
```

Backoff delay with jitter avoids reconnect storms when many devices return at once:

$$d_k = \min\bigl(d_{\max},\; d_0 \cdot 2^{k}\bigr) \cdot (1 + u), \qquad u \sim \text{Uniform}(-j, j)$$

Publish connection state as a retained status message so consumers can distinguish a device that is offline from a value that simply did not change.

### Northbound Publishing and Buffering

*Refresher:* MQTT is a broker-based publish/subscribe protocol where clients publish to hierarchical topics. QoS 1 gives at-least-once delivery, and a Last Will message lets the broker announce an ungraceful disconnect.

- **Topic design:** use a stable hierarchy (for example `enterprise/site/area/cell/asset/class`), with classes such as `telemetry`, `state`, `events`, `cmd`, and `status`. Do not put mutable attributes such as IP addresses or register numbers in topics.
- **Retained state:** retain `state` and `status`. Do not retain high-rate telemetry.
- **Batching:** combine several points per message when the target charges or limits per message.
- **Idempotency:** with at-least-once delivery, consumers see duplicates. Include `asset_id`, `metric`, `ts`, and `seq` so writes can be made idempotent.
- **Sparkplug:** where a SCADA-style ecosystem is the target, the gateway can publish Sparkplug birth/data/death messages with Protobuf payloads instead of custom JSON [Unverified: confirm the Sparkplug edition supported by the receiving platform].
- **Northbound OPC UA server:** an alternative to pushing data is to expose a normalized OPC UA address space. Clients pull what they need, and the gateway acts as an aggregator.

#### Store-and-Forward Sizing

For arrival rate $\lambda$ (messages/s), drain capacity $\mu$ (messages/s), and outage duration $T_{\text{out}}$:

$$B = \lambda\,T_{\text{out}}, \qquad T_{\text{catch}} = \frac{B}{\mu-\lambda} \quad (\mu>\lambda)$$

**Example**

With $\lambda = 100$ msg/s and a 2-hour outage, $B = 100 \times 7200 = 720{,}000$ messages. At 250 bytes each, the buffer needs about 180 MB. If the uplink and broker can drain $\mu = 400$ msg/s, catch-up takes $720{,}000/300 = 2400$ s (40 minutes). If $\mu \le \lambda$, the backlog never drains.

Overflow policy should be explicit and priority-aware: shed high-rate diagnostics first, then telemetry, and keep alarms, state changes, and events as long as possible. Record how many messages were shed so downstream consumers can see the gap.

### Command and Write Path

Writing to devices through a gateway is a safety-relevant function. The gateway must not become a path for uncontrolled actions.

```mermaid
sequenceDiagram
    participant U as Upstream service
    participant G as Gateway command validator
    participant D as Southbound driver
    participant P as Device
    U->>G: Command with id, target, value, expiry
    G->>G: Authenticate, authorize, check allow-list
    G->>G: Check range, rate limit, expiry, interlock state
    alt command rejected
        G-->>U: Rejected with reason code
    else command accepted
        G->>D: Translate to protocol write
        D->>P: Write register or invoke method
        P-->>D: Write response
        D->>P: Read back target value
        P-->>D: Current value
        D-->>G: Result with read-back value
        G-->>U: Completed or failed with evidence
    end
    G->>G: Append audit record
```

Design rules:

1. **Allow-list writes.** Only configured points marked writable can be written, with minimum and maximum limits, a maximum rate of change, and a maximum command rate.
2. **Idempotency keys.** Each command carries a unique `command_id`, and the gateway remembers recent IDs so a redelivered message is not executed twice.
3. **Expiry.** A command carries an `expires_at` time. A command delivered after expiry (for example after a buffered reconnect) is discarded.
4. **Read-back verification.** Confirm that the device accepted the value, and report the read-back value, not just the write acknowledgment.
5. **Interlock awareness.** Reject commands when the device or cell state does not permit them (for example a motion command while in manual mode).
6. **Audit.** Log who requested what, the decision, and the outcome, in append-only storage.
7. **Keep safety out.** Emergency stop, safety interlocks, and safeguarding functions must never depend on a gateway, a broker, or an uplink.

Example command message:

```json
{
  "command_id": "6f1c1c1e-5a40-4f5f-8f3d-0c5d2d1f9a11",
  "issued_by": "svc-scheduler",
  "ts": "2026-10-04T08:20:00Z",
  "expires_at": "2026-10-04T08:20:30Z",
  "target": {"asset_id": "gripper01", "metric": "grip_force_setpoint_n"},
  "value": 30.0
}
```

### Security Architecture

#### Zones and Conduits

*Refresher:* IEC 62443 divides industrial systems into **zones** of assets with similar security requirements and **conduits** that carry controlled communication between zones. A gateway usually forms the conduit between a cell zone and a site or DMZ zone.

| Concern | Measures |
| --- | --- |
| Network separation | Dedicated OT-facing and IT-facing interfaces. IP forwarding disabled so the gateway does not route between them. |
| Connection direction | Gateway initiates outbound connections to the broker or cloud. No inbound ports from IT, except an authenticated management channel on a separate management network. |
| Legacy protocol exposure | Modbus and similar protocols have no authentication, so restrict who can reach the device network and let only the gateway talk to the devices. |
| Transport security | TLS 1.2 or higher (prefer 1.3 where supported) with mutual authentication toward the broker or cloud. |
| Identity | Per-gateway X.509 certificate, ideally with the private key in a TPM or secure element, and short-lived credentials where the platform supports them. |
| Authorization | Topic ACLs so the gateway can write only its own subtree and read only its command subtree. |
| Hardening | Minimal OS, no default credentials, disabled unused services, read-only root filesystem where practical, secure boot. |
| Secrets | Not in images or repositories. Use a secret store or protected files with tight permissions. |
| Updates | Signed update images, A/B partitions with rollback, staged rollout. |
| Supply chain | SBOM for the gateway image, pinned dependency versions, vulnerability scanning. |
| Monitoring | Log authentication failures, certificate expiry, unexpected connection attempts, and configuration changes. |
| Physical | Lock the enclosure, disable unused physical ports, and consider tamper detection. |

#### Firewall Example (nftables)

An illustrative default-deny policy for a gateway with interfaces `ot0` (device network), `it0` (uplink), and `mgmt0` (management). Addresses and ports are placeholders.



```
table inet gw {
  chain input {
    type filter hook input priority 0; policy drop;
    ct state established,related accept
    iifname "lo" accept
    iifname "mgmt0" tcp dport 22 accept
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
  }
  chain output {
    type filter hook output priority 0; policy drop;
    ct state established,related accept
    oifname "lo" accept
    oifname "ot0" ip daddr 192.168.10.0/24 tcp dport { 502, 4840 } accept
    oifname "it0" ip daddr 10.20.0.10 tcp dport 8883 accept
    oifname "it0" ip daddr 10.20.0.2 udp dport 123 accept
  }
}
```

#### Threat Examples

| Threat | Impact | Mitigation |
| --- | --- | --- |
| Rogue device on the OT network answers as a Modbus server | False data enters analytics | Network access control, static ARP or port security, plausibility checks, device allow-list |
| Compromised gateway injects false telemetry or commands | Misleading decisions or process disturbance | Per-gateway ACLs, command validation at the device or controller, anomaly monitoring |
| Stolen gateway credentials | Impersonation | Hardware-backed keys, short-lived certificates, revocation |
| Unpatched gateway OS or library | Foothold in OT | Signed OTA updates, SBOM tracking, minimal attack surface |
| Time manipulation | Corrupted event ordering | Authenticated or redundant time sources, drift alarms |
| Malformed frames from a device | Parser crash or exploit | Strict length checks, fuzz-tested parsers, process isolation and restarts |

### Time Synchronization

Timestamps from different gateways are only comparable when their clocks agree to the required accuracy.

| Method | Typical accuracy | Notes |
| --- | --- | --- |
| NTP (`chrony`) | Roughly milliseconds on a LAN | Adequate for most telemetry and event logs |
| PTP (IEEE 1588) with hardware timestamping | Sub-microsecond to microseconds, hardware dependent | Needed for cross-device correlation of fast signals |
| GNSS-disciplined clock | Sub-microsecond at the reference | For sites needing an independent reference |

[Inference] For monitoring and analytics of cycle-level behavior, millisecond-level NTP usually suffices. Use PTP when correlating high-rate signals from several gateways or when the control network already distributes PTP time.

Rules: store timestamps in UTC (or TAI where applicable), record whether a timestamp is `source` or `acquired`, and alarm when the measured clock offset exceeds a threshold. Sudden clock steps corrupt time series, so configure time daemons to slew gradually when possible.

### Deployment, Configuration, and Operations

#### Containerized Deployment Example

```yaml
# docker-compose.yml (illustrative; adjust images, paths, and limits)
services:
  translator:
    image: registry.example.com/edge/translator:1.4.2
    restart: unless-stopped
    read_only: true
    cap_drop: [ALL]
    security_opt: ["no-new-privileges:true"]
    mem_limit: 512m
    cpus: 1.0
    tmpfs: ["/tmp"]
    volumes:
      - ./config:/etc/gateway:ro
      - buffer:/var/lib/gateway-buffer
      - ./certs:/etc/gateway/certs:ro
    networks: [ot_net, it_net]
    healthcheck:
      test: ["CMD", "/app/healthcheck"]
      interval: 15s
      timeout: 3s
      retries: 3

volumes:
  buffer:

networks:
  ot_net:
    driver: bridge
  it_net:
    driver: bridge
```

Containers simplify packaging and rollback, but they do not replace network zoning. Do not give a protocol-translation container more privileges than it needs. Serial ports or CAN interfaces require explicit device mappings, which should be as narrow as possible.

#### Configuration Management

- Keep configuration in version control, validate it against a schema before applying, and support **atomic apply with rollback** on health-check failure.
- Separate **device maps** (register layouts, reusable per device model) from **instance configuration** (IP addresses, asset IDs, thresholds). One validated device map serves a fleet.
- Record the configuration version in the gateway's reported state so the platform can detect drift.
- Test configuration changes against recorded data or a simulator before rollout.

#### High Availability

| Strategy | Description | Caveat |
| --- | --- | --- |
| Cold spare | Pre-provisioned replacement swapped manually | Simple, but recovery time depends on staff |
| Active/standby with health-based failover | Standby takes over (for example with a virtual IP) | Standby must not poll in parallel if devices accept one connection or have limited capacity |
| Redundant gateways, partitioned devices | Each gateway owns a subset of devices | Needs ownership and takeover logic |
| Redundant buffering/uplinks | Dual uplinks, mirrored buffers | Added complexity, justified for critical data |

Decide the recovery time and acceptable data gap per use case. For many monitoring use cases, the edge buffer and a fast restart are enough.

#### Observability

Expose metrics for the gateway itself, not just the data it carries.

| Metric | Why it matters |
| --- | --- |
| Per-device read success rate, latency, and error counts by type | Finds flaky wiring, timeouts, and misconfigured maps |
| Poll cycle time vs configured period | Detects overload (cycle time exceeding the period) |
| Points received, filtered, published per second | Verifies deadband and throughput expectations |
| Buffer fill level, oldest message age, shed count | Early warning for uplink problems |
| Northbound connection state and publish latency | Network and broker health |
| Data freshness per critical point (age of newest sample) | Detects silent stalls |
| Clock offset | Timestamp trustworthiness |
| Certificate expiry time | Prevents avoidable outages |
| CPU, memory, disk, flash wear indicators, temperature | Hardware health |
| Configuration version and last successful apply | Drift detection |

Use structured logs with correlation IDs, a hardware or software watchdog to restart a hung process, and a health endpoint that reflects real function (for example, "has published within the expected interval"), not only process liveness.

### Robotics and Automation Considerations

| Source in a robotic cell | Typical interface | Gateway approach |
| --- | --- | --- |
| Electric gripper or tool changer | Modbus RTU/TCP, digital I/O, sometimes IO-Link | Poll status and force/position registers at a few Hz, expose commands through the validated write path |
| Robot controller | Vendor API (socket or web services), OPC UA, EtherNet/IP or PROFINET data | Subscribe or stream where supported, and publish state, program, cycle events at a modest rate. Check the vendor's documentation for supported rates and interfaces. |
| PLC cell controller | OPC UA, EtherNet/IP tags, S7 | Prefer OPC UA subscriptions. Read tags in groups. |
| Servo drives | EtherCAT, CANopen, PROFINET | Keep control cyclic exchange in the controller. Read diagnostics through acyclic or controller-provided interfaces. |
| Vision systems | TCP/IP vendor protocols, REST, files | Translate results (pass/fail, coordinates, confidence) into events, and keep images local with selective upload |
| ROS 2 nodes | DDS topics, services, actions | Bridge selected topics (for example joint states at a reduced rate) to MQTT, with synchronized timestamps. Keep sensor streams local. |
| AMR/AGV fleet | VDA 5050 over MQTT, vendor APIs | Treat the fleet manager as its own platform component with its own safety boundary |
| Power meters, I/O blocks | Modbus TCP | Block reads, slow polling |

Guidelines specific to robotics:

- **Separate rates:** control-rate data (hundreds of Hz to kHz) stays in the controller. The gateway handles state at roughly 1 to 50 Hz and events as they occur.
- **Event semantics:** publish cycle start/stop, program changes, tool changes, and faults as **events** with context (program name, part ID), not only as sampled values, because analytics compares like with like.
- **ROS 2 bridging:** DDS discovery is LAN oriented. Use an explicit bridge component, throttle and filter messages, and map ROS message header stamps to the canonical timestamp with `ts_kind` set accordingly. Bridge behavior and tooling differ between ROS 2 distributions [Unverified: verify for the distribution used].
- **Real-time isolation:** do not run translation workloads on CPU cores reserved for real-time control. Keep gateway software off the robot controller unless the vendor supports hosted applications.
- **Safety separation:** safety signals may be *read* for monitoring through certified interfaces, but safety logic and functions must remain independent of the gateway.

### Platform Landscape

Product capabilities and licensing change often [Unverified: confirm current features before selecting].

| Category | Examples | Notes |
| --- | --- | --- |
| Open-source connectors and flows | Node-RED, Telegraf, Apache PLC4X, Eclipse Kura, EdgeX Foundry, Redpanda Connect (formerly Benthos), Eclipse Zenoh bridges | Flexible and portable. Hardening and long-term maintenance are your responsibility. |
| Protocol libraries | `libplctag`, `pycomm3`, `snap7`, `pymodbus`, `open62541`, `asyncua`, `python-can` | Building blocks for custom gateways. API stability varies by project. |
| Commercial industrial connectivity | Kepware, Ignition with MQTT modules, Neuron (EMQ), HMS Anybus and Ewon gateways, Moxa and Advantech gateways | Broad driver catalogs, vendor support, certified hardware |
| Cloud-managed edge runtimes | AWS IoT Greengrass, Azure IoT Operations on Arc-enabled Kubernetes | Integrated identity and deployment with a cloud platform. Lock-in considerations apply. |
| Vendor ecosystems | Siemens Industrial Edge, Rockwell and Schneider edge offerings | Strong inside the vendor's ecosystem |

Selection criteria: required southbound drivers and their depth, northbound options, offline buffering, security features and certification, remote management, footprint, licensing model, and whether configuration and data models are exportable in open formats.

### Testing and Validation

| Test | Purpose | Method |
| --- | --- | --- |
| Decoder unit tests | Verify types, signedness, byte/word order, scaling | Known vectors from device documentation (see the pytest example) |
| Register map review | Catch address offset and documentation errors | Read known values from the live device (for example serial number, firmware, a measured quantity) |
| Simulator-based integration | Run the full pipeline without hardware | Modbus and OPC UA simulators or test servers, scripted fault injection |
| Replay tests | Reproduce field issues | Record raw frames or register snapshots and replay them through the pipeline |
| Fault injection | Behavior under timeouts, garbage frames, disconnects | Drop packets, delay responses, close sockets, corrupt CRC |
| Uplink outage test | Buffer sizing, ordering, catch-up | Block the broker port, measure backlog and drain time, compare with the sizing formula |
| Load test | Capacity at expected and peak point counts | Synthetic devices, measure CPU, memory, poll cycle time |
| Security tests | ACL enforcement, certificate rotation, closed ports | Port scans, negative authorization tests, expired-certificate drills |
| Command path tests | Allow-list, limits, expiry, idempotency | Send out-of-range, duplicate, and expired commands |
| Long-duration soak | Memory leaks, flash wear, clock drift | Multi-day runs with monitoring |

Fault injection on the uplink (non-production systems only):

```bash
# Add latency, jitter, and loss on the uplink interface
sudo tc qdisc add dev it0 root netem delay 120ms 30ms loss 2%
# Remove it again
sudo tc qdisc del dev it0 root

# Simulate a broker outage, then restore it
sudo iptables -A OUTPUT -p tcp --dport 8883 -j DROP
sudo iptables -D OUTPUT -p tcp --dport 8883 -j DROP
```

### Pitfalls and Best Practices

**Key Points**

- **Verify with real values.** Cross-check every mapped register against a value the device also shows locally (display, engineering tool). Documentation errors in register maps are common.
- **Make byte order explicit** in configuration, never implicit in code, and cover every variant with unit tests.
- **Do not hide missing timestamps.** Mark acquired versus source time, and keep sequence numbers to expose gaps.
- **Do not publish invented quality.** If the source has no quality, derive it from observable conditions (timeouts, exceptions, staleness, range checks) and document the rules.
- **Read in blocks, poll sensibly.** Excessive polling can overload slow devices and serial buses, and can disturb controllers. Match poll rates to process dynamics.
- **One poller per device.** Parallel clients can exceed connection limits and produce unpredictable behavior.
- **Prefer subscriptions** where the protocol supports them, and use deadband and heartbeat to cut traffic without hiding dead connections.
- **Separate device maps from code,** and version them. A fleet of identical devices should share one validated map.
- **Bound everything.** Queues, buffers, retries, and log volume need explicit limits and overflow policies.
- **Never route safety or hard real-time control through the gateway.** Use it for monitoring, supervision, and governed, validated commands.
- **Treat the gateway as a security boundary.** Default-deny firewall, outbound-only connections, hardware-backed identity, signed updates, and no unnecessary services.
- **Plan operations.** Remote diagnostics, configuration rollback, certificate rotation, and spares matter more over a 10-year lifetime than the initial feature list.
- **Keep an exit path.** Use open data formats and exportable configuration so the gateway product can be replaced.
- **Behavior varies.** Device quirks, firmware versions, and library releases differ. Validate on the actual hardware and versions in use.

### Conclusion

Edge gateways and protocol translation connect the heterogeneous protocols of robotic cells and machines to IT systems that expect uniform, contextualized data. Effective gateways translate meaning rather than only bytes: they decode types and byte order correctly, apply scaling and units, add timestamps and quality where the source lacks them, map to a governed canonical model, reduce data at the edge, and buffer through outages. They also act as a security boundary and a mediated, auditable path for commands. Reliable results come from declarative device maps, tested decoders, careful polling design, bounded buffers, hardened and observable deployments, and a strict separation between supervisory data flow and real-time or safety-critical control.

**Related Topics**

- OPC UA information models, companion specifications for robotics and machinery, and PubSub
- Sparkplug state management and unified namespace design
- Asset Administration Shell and interface description submodels for gateway configuration
- Time Sensitive Networking and the boundary between real-time control and IT networks
- IEC 62443 zone and conduit design, secure development, and OT security monitoring
- Industrial IoT platform architectures: messaging backbones, historians, and data lakes
- Modbus, CANopen, and EtherNet/IP protocol internals and diagnostics
- ROS 2 bridging patterns, DDS security, and Zenoh-based transport
- Stream processing and event-time handling for edge analytics
- Device provisioning, certificate lifecycle, and signed OTA update systems
- IO-Link masters and smart sensor integration
- Data diode and unidirectional gateway architectures

**Next Steps**

1. Choose one device (for example a gripper with Modbus) and write its register map as a validated, versioned device map, verifying each register against values shown on the device.
2. Implement the decoder with unit tests covering all four byte-order variants, signed and unsigned types, and scaling.
3. Build a poller with block planning, report-by-exception, quality derivation, and acquisition timestamps, and publish canonical messages to a local broker.
4. Add a persistent store-and-forward buffer and test it by blocking the uplink, then compare the observed backlog and catch-up time with the sizing formulas.
5. Harden the gateway with default-deny firewall rules, per-device certificates, topic ACLs, and a signed update and rollback process.
6. Add a validated command path with allow-listed writable points, range and rate limits, expiry, idempotency, read-back verification, and an audit trail.
7. Instrument the gateway with metrics for read success, poll cycle time, buffer fill, data freshness, and certificate expiry, and define alert thresholds.