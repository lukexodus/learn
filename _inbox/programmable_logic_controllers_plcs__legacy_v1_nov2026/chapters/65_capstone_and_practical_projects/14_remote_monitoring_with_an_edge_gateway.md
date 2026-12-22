## Remote Monitoring with an Edge Gateway

<syllabot_broad_topic/>

### Purpose and Scope

An edge gateway is a site-local device that reads data from PLCs and other field equipment over their native protocols. It normalizes and filters that data, buffers it, and publishes it securely to a central platform over a WAN link, typically cellular or a shared corporate network. This reference covers a remote monitoring system for distributed, unattended sites built around a PLC and an edge gateway.

The covered design chain is:

- Requirements and architecture
- Gateway selection
- Network segmentation
- Southbound acquisition (PLC to gateway)
- PLC-side interface logic
- Data modeling
- Northbound publishing (gateway to platform)
- Store-and-forward
- Edge processing
- Reference implementation
- Controlled remote commands
- Time synchronization
- Bandwidth sizing
- Cybersecurity
- Central platform design
- Fleet management
- Resilience
- Testing and acceptance

The reference system is a water utility with 12 remote pump stations. Each station has one PLC, local instruments, a local HMI, and one edge gateway with a cellular modem.

**Key Points**

- The PLC keeps controlling, interlocking, and alarming with no gateway, WAN, or cloud present. The gateway is an observer first and a tightly constrained command conduit second.
- Gateways should initiate all connections outbound. Cellular carriers usually place devices behind carrier NAT, and an outbound-only design needs no inbound firewall openings at the site.
- Data must survive outages. Store-and-forward buffering with original timestamps, message IDs, and idempotent ingestion prevents gaps and duplicates.
- A single design artifact, the data model (names, units, types, quality, timestamps), keeps the PLC, gateway, and platform consistent.
- Security is designed in: per-device certificates, TLS, topic-level authorization, hardened devices, signed updates, and brokered, audited remote access.
- Monitoring must distinguish "site offline", "gateway online but PLC unreachable", and "PLC stopped", because each needs a different response.
- Remote stop or start commands are operational functions and never safety functions.

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="Remote monitoring architecture with an edge gateway (svg_diagram)">
<title>Remote Monitoring Architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Remote Monitoring Architecture (svg_diagram)</text>
<rect x="10" y="40" width="170" height="320" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="95" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Site control zone</text>
<rect x="25" y="70" width="140" height="50" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="95" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC (Modbus / OPC UA)</text>
<rect x="25" y="140" width="140" height="50" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="95" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Local HMI</text>
<rect x="25" y="210" width="140" height="50" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="95" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Drives and meters</text>
<rect x="25" y="280" width="140" height="50" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="95" y="309" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors and I/O</text>
<rect x="240" y="40" width="290" height="320" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Edge gateway</text>
<rect x="255" y="70" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Southbound drivers (Modbus, OPC UA, CIP, S7)</text>
<rect x="255" y="116" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Normalize: scaling, units, quality, timestamps</text>
<rect x="255" y="162" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Edge rules: deadband, events, aggregation</text>
<rect x="255" y="208" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Store-and-forward buffer (disk)</text>
<rect x="255" y="254" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MQTT over TLS client (outbound only)</text>
<rect x="255" y="300" width="260" height="36" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="385" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Health, configuration, and update agent</text>
<rect x="590" y="40" width="200" height="320" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Central platform</text>
<rect x="605" y="70" width="170" height="40" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">MQTT broker (TLS, ACLs)</text>
<rect x="605" y="126" width="170" height="40" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Ingest, dedupe, rules</text>
<rect x="605" y="182" width="170" height="40" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Time-series database</text>
<rect x="605" y="238" width="170" height="40" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Dashboards and alerting</text>
<rect x="605" y="294" width="170" height="40" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="690" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Registry, updates, certificates</text>
<line x1="165" y1="90" x2="255" y2="90" stroke="#37474f" stroke-width="1.5" marker-end="url(#rmArrow)" />
<polyline points="515,272 560,272 560,90 605,90" fill="none" stroke="#37474f" stroke-width="1.5" marker-end="url(#rmArrow)" />
<rect x="201" y="85" width="18" height="10" fill="#e53935" />
<text x="210" y="93" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" font-weight="bold" fill="#ffffff">FW</text>
<rect x="551" y="110" width="18" height="10" fill="#e53935" />
<text x="560" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="8" font-weight="bold" fill="#ffffff">FW</text>
<text x="210" y="200" transform="rotate(-90 210 200)" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#111111">gateway polls (read only)</text>
<text x="575" y="200" transform="rotate(-90 575 200)" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#111111">MQTT over TLS, outbound only</text>
<text x="400" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Red FW = firewall boundary. Every session is opened by the gateway, so no inbound connection to the site exists.</text>
<text x="400" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">The PLC and local HMI keep controlling and operating if the gateway, WAN, or platform fails.</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Rule |
| --- | --- | --- |
| Field devices and PLC | Control, interlocks, alarm detection, source timestamps, local logging | Operates safely with every upper layer absent |
| Local HMI | Local operation and diagnostics | Talks directly to the PLC, with no dependency on the gateway |
| Edge gateway | Protocol conversion, normalization, filtering, buffering, secure publishing, health reporting | Never in the control loop; write access limited to an allow-list |
| WAN link | Cellular, fixed broadband, or satellite | Assumed unreliable; design for outages |
| Broker and ingest | Authenticated message intake, deduplication, routing | Per-device authorization |
| Time-series storage and applications | History, dashboards, alerting, reporting | Alerts use event time, not arrival time |
| Fleet management | Provisioning, certificates, configuration, updates | Signed artifacts, staged rollout, rollback |

### Requirements Specification

| ID | Requirement | Target (illustrative) |
| --- | --- | --- |
| R1 | End-to-end data age (PLC value to dashboard) | ≤ 5 s typical while online |
| R2 | Critical alarm notification latency | ≤ 30 s from PLC event to notification |
| R3 | Data completeness across WAN outages | No loss for outages up to 72 h |
| R4 | Duplicate tolerance | Duplicates may occur on the wire but never appear in stored data |
| R5 | Site-offline detection | ≤ 2 min |
| R6 | Local independence | Station operates and alarms locally with the gateway or WAN down |
| R7 | Security | No inbound connections to the site; mutual TLS; individual device identities |
| R8 | Write-back | Disabled by default; if enabled, limited to a documented command set |
| R9 | Data volume | ≤ 500 MB per site per month including margin |
| R10 | Time accuracy | Timestamps within 1 s of UTC when synchronized; time-quality flag when not |
| R11 | Fleet operations | Remote configuration and signed updates with rollback |
| R12 | Retention | Raw 90 days, 1-minute aggregates 2 years, alarm and event journal 2 years |

These numbers are examples. A project derives its own from operations, regulation, and the cost of the WAN link.

### Gateway Form Factors and Hardware Selection

#### Form Factors

| Option | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| PLC-native publishing | PLC runs an MQTT or OPC UA client and publishes directly | No extra device, no protocol conversion | Consumes PLC resources, limited buffering and filtering, ties security updates to PLC firmware |
| Dedicated industrial gateway or router | Purpose-built box with protocol drivers, cellular, and VPN or MQTT | Fast to deploy, rugged, vendor-supported | Fixed feature set, vendor lock-in |
| Industrial PC or edge computer | General-purpose Linux or Windows device running containers or services | Flexible, local analytics, local databases | More software to secure and patch |
| Hybrid | Gateway plus separate cellular router | Clean separation of the OT and WAN functions | More devices and wiring |

#### Hardware Selection Checklist

| Aspect | Guidance |
| --- | --- |
| Environment | Rated temperature range, humidity, vibration, and conformal coating where required; DIN-rail mounting; 24 VDC input with surge protection |
| Compute and memory | Enough headroom for the driver count, tag count, and local buffering; size from tag count and poll rate, then add margin |
| Storage | Industrial-grade eMMC or SSD with endurance suited to continuous buffer writes; avoid consumer SD cards for write-heavy buffering |
| Network | Two physically separate Ethernet interfaces (OT side and WAN side), optional RS-485 or RS-232 for serial devices |
| Cellular | Modem category and bands for the carrier and region; dual SIM where uptime matters; external antenna with proper placement |
| Security | Hardware root of trust (TPM or secure element) for keys, secure boot, signed firmware, disabled unused services |
| Reliability | Hardware watchdog, real-time clock with backup, optional supercapacitor or battery for clean shutdown |
| Certifications | Industrial EMC, hazardous-area ratings if needed, regional radio approvals |
| Lifecycle | Vendor patch policy, supported lifetime, spare availability |

### Network Design and Segmentation

The gateway is a boundary device. Design the network so that compromise of the WAN side does not reach the control network.

| Interface | Network | Rules |
| --- | --- | --- |
| OT side | Site control LAN with the PLC and HMI | Gateway may reach only the PLC addresses and ports it needs (for example TCP 502 for Modbus TCP or TCP 4840 for OPC UA); no inbound connections from the WAN |
| WAN side | Cellular modem or uplink router | Outbound only: TCP 8883 (MQTT over TLS) to the broker, UDP 123 (NTP) and DNS as needed, optional update server |
| Between interfaces | Gateway internal | IP forwarding disabled so the gateway cannot route between the networks; the only data path is the gateway application |

Additional practices:

- Use a private APN or a carrier VPN where available to keep traffic off the public internet. TLS is still required inside it.
- Lock SIM cards to the device (PIN) and restrict data-plan usage to the platform endpoints.
- Where the PLC supports it, restrict its communication services to the gateway IP address.
- Assign static addresses on the OT side, and document each address and port in the network drawing.

### Southbound Acquisition

#### Protocol Options

| Protocol | Typical Port | Notes |
| --- | --- | --- |
| Modbus TCP | TCP 502 | Simple and universal; no built-in security, no timestamps; 16-bit registers |
| Modbus RTU | RS-485 serial | Multi-drop; polling time depends on baud rate and device count |
| OPC UA | TCP 4840 (default, configurable) | Typed data, subscriptions, built-in security, source timestamps and quality |
| EtherNet/IP (CIP) | TCP 44818, UDP 2222 | Native tag access on many Rockwell controllers |
| S7 communication | TCP 102 | Native access on Siemens controllers; check which access options must be enabled in the PLC |
| MQTT from devices | TCP 1883 or 8883 | Devices already publishing; the gateway can bridge or aggregate |

Protocol availability and licensing depend on the controller and software version. Verify against the vendor documentation. Prefer OPC UA where available because it provides typed values, quality, and subscriptions that report by exception.

#### Polling Design

- Group tags into contiguous blocks so one request reads many values. A Modbus read-holding-registers request can return at most 125 registers.
- Choose poll rates by signal dynamics: fast (1 s) for flows, pressures, and statuses; slow (10 to 60 s) for temperatures, totals, and energy.
- A request count budget matters more than bandwidth. The PLC communication stack handles a limited number of requests per second, and a monitoring gateway must never starve control-critical communication.
- Use timeouts and bounded retries, and mark data bad on failure instead of repeating the last value as if it were fresh.

With OPC UA subscriptions, the sampling interval controls how often the server samples a variable, and the publishing interval controls how often it sends notifications. A deadband on analog subscriptions reduces traffic from noise.

**Modbus Register Map (Reference Station)**

| Address (holding, 0-based) | Type | Tag | Notes |
| --- | --- | --- | --- |
| 0–1 | REAL (32-bit) | `WetWell_Level` | m |
| 2–3 | REAL | `Discharge_Press` | bar |
| 4–5 | REAL | `Flow` | m³/h |
| 6–7 | REAL | `Pump1_Current` | A |
| 8–9 | REAL | `Pump2_Current` | A |
| 10–11 | UDINT | `Flow_Total` | m³ totalizer, wraps at $2^{32}$ |
| 12–13 | UDINT | `Pump1_RunSec` | Accumulated run time, s |
| 14 | WORD | `StatusWord` | bit 0 Pump 1 running, bit 1 Pump 2 running, bit 2 Remote authority, bit 3 Local mode |
| 15 | WORD | `AlarmWord` | bit 0 Wet well high, bit 1 Pump 1 fault, bit 2 Pump 2 fault, bit 3 Power fail, bit 4 Intrusion |
| 16–17 | UDINT | `Plc_UtcEpoch` | UTC seconds since 1970-01-01 |
| 18 | UINT | `Plc_Heartbeat` | Incremented by the PLC about once per second |
| 19 | UINT | `Gw_Heartbeat` | Written by the gateway |
| 100–105 | mixed | Command mailbox | Command ID, code, value, acknowledgment ID, result (see Remote Commands) |

**Byte and Word Order**

Modbus defines 16-bit registers but not how 32-bit values span two registers. Vendors differ: the word order may be high-word first or low-word first, and bytes within a word may also be swapped. Confirm with a known test value, such as writing 1.0 to a REAL and reading the registers. A float32 value of 1.0 is hex `3F800000`, so a high-word-first device returns `0x3F80` followed by `0x0000`.

#### Data Quality at the Source

The PLC should flag bad inputs before the gateway ever sees them. For a 4 to 20 mA input, a current below about 3.6 mA or above about 21 mA is commonly treated as a wire break or device failure (NAMUR NE 43 convention). The PLC publishes a bad-quality bit, or an agreed sentinel, so the gateway forwards `q = "bad"` instead of a plausible-looking number.

### PLC-Side Interface

The PLC exposes a flat, documented memory block. Structure layout and padding differ between platforms, so verify the byte-level layout on the target before relying on a fixed Modbus map.

```iecst
TYPE ST_GwTelemetry :
STRUCT
    rWetWellLevel_m     : REAL;     // regs 0-1
    rDischargePress_bar : REAL;     // regs 2-3
    rFlow_m3h           : REAL;     // regs 4-5
    rPump1Current_A     : REAL;     // regs 6-7
    rPump2Current_A     : REAL;     // regs 8-9
    udiFlowTotal_m3     : UDINT;    // regs 10-11
    udiPump1RunSec      : UDINT;    // regs 12-13
    wStatus             : WORD;     // reg 14
    wAlarm              : WORD;     // reg 15
    udiUtcEpoch         : UDINT;    // regs 16-17
    iPlcHeartbeat       : UINT;     // reg 18
    iGwHeartbeat        : UINT;     // reg 19 (written by the gateway)
END_STRUCT
END_TYPE
```

#### Gateway Watchdog

The PLC tracks whether the gateway is alive and publishes its own heartbeat so the gateway can detect a stopped PLC.

```iecst
FUNCTION_BLOCK FB_GatewayWatchdog
VAR_INPUT
    iGwHeartbeat  : UINT;                  // written by the gateway about once per second
    tTimeout      : TIME := T#10S;
END_VAR
VAR_OUTPUT
    bGatewayAlive : BOOL;
    iPlcHeartbeat : UINT;                  // read by the gateway
END_VAR
VAR
    iLast    : UINT;
    tonStale : TON;
    tonTick  : TON;
END_VAR

tonStale(IN := (iGwHeartbeat = iLast), PT := tTimeout);   // timer resets whenever the value changes
iLast := iGwHeartbeat;
bGatewayAlive := NOT tonStale.Q;

tonTick(IN := NOT tonTick.Q, PT := T#1S);                 // self-retriggering tick; behavior varies by platform
IF tonTick.Q THEN
    IF iPlcHeartbeat = 65535 THEN
        iPlcHeartbeat := 0;
    ELSE
        iPlcHeartbeat := iPlcHeartbeat + 1;
    END_IF
END_IF
```

Syntax and timer behavior differ across platforms, so adapt the template to the target controller.

#### Event Detection and Timestamps

- The PLC latches alarm bits in `wAlarm` and records the UTC time of each rising edge in its own event buffer where the platform supports it. The gateway then forwards PLC-stamped events rather than inventing arrival-time stamps.
- Polling can miss a short event between two reads. Latch the alarm in the PLC until acknowledged locally or until the gateway has read it, or keep a small event queue with timestamps in the PLC.

### Data Model

#### Tag Metadata

Maintain one tag catalog that drives the PLC map, gateway configuration, and platform schema.

| Attribute | Example |
| --- | --- |
| Canonical name | `Site01/PS1/WetWell_Level` |
| Description | Wet well level |
| Source address | Holding register 0, REAL, high-word first |
| Engineering unit | m |
| Range | 0 to 6 m |
| Report mode | On change with deadband 0.02 m, forced every 60 s |
| Alarm class | None (alarm limits live in the PLC) |
| Owner | Operations |

Naming rules: use `<Site>/<Area>/<Equipment>/<Signal>` with no spaces, keep units in metadata, and keep one name across the PLC, gateway, platform, and dashboards.

#### Quality and Timestamps

| Quality | Meaning | Display |
| --- | --- | --- |
| `good` | Fresh value from the source, within range | Normal |
| `uncertain` | Value is questionable (for example sensor near its limit, substituted value) | Marked |
| `bad` | Source unreachable, wire break, or invalid | Hatched or flagged, never shown as a plain number |
| `stale` | Value older than its expected update time (platform-derived) | Marked with age |

Timestamps are stored in UTC. Distinguish the source timestamp (when the PLC measured or detected it) from the gateway timestamp (when the gateway read it) and the receive timestamp (when the platform saw it). Source timestamps order events correctly after an outage.

#### Payload Format

JSON is readable and convenient. A binary format such as Protocol Buffers is smaller. Sparkplug B is a standardized MQTT payload and topic convention built on protobuf. A compact JSON batch looks like this:

```json
{
  "msg_id": "site01-48213",
  "ts": 1767225600000,
  "site": "site01",
  "tags": {
    "WetWell_Level":   {"v": 2.41, "q": "good", "u": "m"},
    "Discharge_Press": {"v": 3.87, "q": "good", "u": "bar"},
    "AlarmWord":       {"v": 0,    "q": "good", "u": "bits"}
  }
}
```

### Northbound Publishing

#### MQTT Essentials

MQTT is a lightweight publish-subscribe protocol over TCP. Clients connect to a broker, publish messages to topics, and subscribe to topics.

| Feature | Guidance |
| --- | --- |
| Transport security | TLS on TCP 8883 (plain TCP 1883 only inside a protected lab); TLS 1.2 minimum, TLS 1.3 preferred |
| Client identity | One client ID and one X.509 certificate per gateway |
| QoS 0 | At most once; no delivery guarantee; acceptable for high-rate, loss-tolerant data |
| QoS 1 | At least once; the sender keeps the message until it receives an acknowledgment; duplicates possible, so include a message ID |
| QoS 2 | Exactly once on the MQTT hop with a four-part handshake; more overhead, and end-to-end uniqueness still needs application-level IDs |
| Keep alive | 30 to 60 s is common on cellular; the broker treats a client as dead after about 1.5 × keep alive without traffic |
| Last Will and Testament (LWT) | Broker publishes the will message if the client disconnects ungracefully; the gateway also publishes a retained "online" status at connect |
| Retained messages | Broker stores the last message on a topic for new subscribers; useful for last-known status |
| Persistent session | Broker keeps subscriptions and queued QoS 1 or 2 messages for an offline client; MQTT 5 adds session expiry, message expiry, reason codes, and topic aliases |

A broker needs about 1.5 × keep alive to notice a silent client, so with a 60 s keep alive an unexpected loss shows up after about 90 s. This fits requirement R5 (≤ 2 min).

#### Topic Namespace

A simple, explicit structure for the JSON design:

| Topic | Direction | Content |
| --- | --- | --- |
| `acme/water/<site>/plc1/telemetry` | Gateway to platform | Batched tag values (QoS 1) |
| `acme/water/<site>/plc1/events` | Gateway to platform | Alarm and state-change events (QoS 1) |
| `acme/water/<site>/gateway/status` | Gateway to platform | Retained online or offline state (LWT) |
| `acme/water/<site>/gateway/health` | Gateway to platform | CPU, memory, disk, signal, buffer depth, firmware, certificate expiry |
| `acme/water/<site>/cmd/request` | Platform to gateway | Commands (QoS 1) |
| `acme/water/<site>/cmd/result` | Gateway to platform | Command outcome |

Design rules: put identity early in the topic for easy authorization, avoid wildcards in publish topics, keep topic length reasonable, and never embed secrets or personal data in topics.

#### Sparkplug B Option

Sparkplug B standardizes topics as `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`.

| Message Type | Meaning |
| --- | --- |
| `NBIRTH` / `NDEATH` | Edge node connects (full metric list) or is declared dead (registered as the MQTT will) |
| `DBIRTH` / `DDEATH` | A device behind the node appears or goes offline |
| `NDATA` / `DDATA` | Changed values for the node or a device |
| `NCMD` / `DCMD` | Commands to the node or a device, including a rebirth request |
| `STATE` | Host application online or offline state |

Sparkplug gives defined data types, metric metadata, birth and death semantics, and sequence numbers that let consumers detect missed messages. The cost is protobuf encoding and tooling that understands the convention. Use it when the platform and other consumers already support it. Use plain JSON when simplicity and platform neutrality dominate. Verify the specification version supported by the chosen broker, host application, and gateway.

#### Connectivity State Machine

```mermaid
stateDiagram-v2
    [*] --> Starting
    Starting --> Buffering : Poll and enqueue begin
    Buffering --> Connecting : Network up
    Connecting --> Online : TLS and MQTT connected
    Connecting --> Buffering : Connect failed or timeout
    Online --> Draining : Backlog present
    Draining --> Online : Backlog empty
    Online --> Buffering : Link lost
    Draining --> Buffering : Link lost
    Buffering --> Buffering : Retry with backoff
```

The poll and enqueue path runs in every state. Only the drain path depends on connectivity. Reconnect attempts use exponential backoff with a cap (for example 1 s doubling to 120 s) plus random jitter, so a regional outage does not cause a synchronized reconnect surge.

### Store-and-Forward

The outbox is a durable queue on the gateway. Each record is written to disk before publication and deleted only after the broker acknowledges it.

| Element | Design |
| --- | --- |
| Storage | Embedded database or append-only files on industrial flash; write in batches to limit wear |
| Ordering | Publish oldest first; live data may be interleaved or prioritized according to policy |
| Message ID | Unique per site and monotonic (for example site ID plus outbox row ID) so consumers can drop duplicates |
| Drain rate limit | Cap the backlog drain rate so live alarms and fresh data are not starved |
| Priority | Alarms and events go ahead of bulk telemetry, or use a separate queue |
| Overflow policy | When the disk fills, drop oldest low-priority telemetry first and never drop events; raise a gateway health alarm |
| Persistence across restart | Queue survives power loss; rows still present after restart are re-sent |

**Example**

Buffer sizing for a 72 h outage with one batch every 10 s and a stored record of about 450 B.

$$S_{buf} = \frac{T_{out}}{T_{batch}} \cdot P_{rec} \cdot k$$

1. Outage: $T_{out} = 72 \times 3600 = 259{,}200$ s.
2. Records: $259{,}200 / 10 = 25{,}920$.
3. Raw size: $25{,}920 \times 450 \approx 11.7$ MB.
4. With an overhead factor $k = 2$ for database indexes and journaling: about 23 MB.
5. Drain at an allowed 50 messages/s: $25{,}920 / 50 \approx 518$ s, or about 8.6 minutes.

**Output**

The buffer needs tens of megabytes, so even a small flash device holds days of data. [Inference] The real constraint is usually the cost and time to drain the backlog over a slow cellular link, which the rate limit controls.

### Edge Processing

Keep edge processing small, deterministic, and documented. Control logic stays in the PLC.

| Function | Purpose | Guidance |
| --- | --- | --- |
| Scaling and unit conversion | Convert raw counts or vendor units to canonical engineering units | Prefer scaling in the PLC; do it in the gateway only for third-party devices |
| Deadband (report by exception) | Publish only when a value changes by more than a threshold | Starting point near 0.5 percent of span for noisy analogs [Inference]; always add a forced periodic report so silence is distinguishable from failure |
| Batching | Combine several tags into one message | 5 to 30 s windows are common; shorter for alarms |
| Event bypass | Alarms and state changes skip batching and deadband | Publish immediately |
| Aggregation | Min, max, average, and count over a window | Useful to cut volume while retaining characteristics |
| Derived values | Run-time hours, specific energy, rolling flow | Prefer deriving in the platform from raw values and counters |
| Format conversion | Modbus or OPC UA to MQTT payload | One canonical tag name |

**Reduction Floor from the Forced Report**

If a tag is read every 1 s, it generates $86{,}400$ samples per day. With report by exception and a forced report every 60 s, a perfectly steady tag still produces $1440$ samples per day, a 60-fold reduction. A tag that changes constantly can still report much more, so deadbands must fit the signal.

**Totalizer Counters with Rollover**

Totalizers, run-time counters, and energy meters are counters. Publish the raw counter and let the platform compute deltas. For a 32-bit counter that wraps:

$$\Delta = (c_{new} - c_{old}) \bmod 2^{32}$$

**Example**

Old reading 4,294,967,000, new reading 120 after a rollover.

1. $2^{32} = 4{,}294{,}967{,}296$.
2. $\Delta = (120 - 4{,}294{,}967{,}000) \bmod 4{,}294{,}967{,}296 = 416$.

**Output**

The counter advanced by 416 units across the wrap. Integrating a sampled flow rate at the gateway instead would lose volume during outages and sampling gaps, so a PLC-side totalizer is more reliable.

### Reference Gateway Implementation

#### Illustrative Configuration (Vendor-Neutral)

```yaml
# Illustrative structure only. Real products use their own schemas.
gateway:
  id: site01
  time:
    ntp_servers: [pool.example.com]
    max_offset_ms: 500
sources:
  - name: plc1
    protocol: modbus-tcp
    host: 192.168.10.10
    port: 502
    unit_id: 1
    poll_ms: 1000
    timeout_ms: 2000
    word_order: high-first
    blocks:
      - {start: 0, count: 20, function: holding}
    write_allow: [19, 100, 101, 102, 103]   # heartbeat and command mailbox only
tags:
  - {name: WetWell_Level,   source: plc1, reg: 0, type: float32, unit: m,    deadband: 0.02, force_s: 60}
  - {name: Discharge_Press, source: plc1, reg: 2, type: float32, unit: bar,  deadband: 0.05, force_s: 60}
  - {name: Flow,            source: plc1, reg: 4, type: float32, unit: m3/h, deadband: 1.0,  force_s: 60}
  - {name: AlarmWord,       source: plc1, reg: 15, type: uint16, event: true}
publish:
  broker: tls://broker.example.com:8883
  base_topic: acme/water/site01
  qos: 1
  batch_s: 10
  keepalive_s: 60
  outbox: {path: /var/lib/gw/outbox.db, max_mb: 512, drop_policy: oldest-telemetry}
  tls: {ca: /etc/gw/ca.pem, cert: /etc/gw/gw.crt, key: /etc/gw/gw.key, min_version: "1.2"}
```

#### Python Skeleton

This skeleton shows the core loop: poll, apply deadband, batch, persist, and publish with QoS 1 and acknowledged deletion. It is a teaching sketch, not production code. Library APIs vary by version (for example the pymodbus unit keyword `slave` versus `device_id`, and the paho-mqtt 1.x versus 2.x client constructor and callback signatures), so check the installed versions.

```python
#!/usr/bin/env python3
import json, sqlite3, struct, threading, time
from pymodbus.client import ModbusTcpClient
import paho.mqtt.client as mqtt

SITE, PLC_HOST, UNIT = "site01", "192.168.10.10", 1
BROKER, BASE = "broker.example.com", "acme/water/site01"
POLL_S, BATCH_S, FORCE_S, KEEPALIVE = 1.0, 10.0, 60.0, 60
MAX_INFLIGHT = 20
WRITE_ALLOW = {19}                    # gateway may write only its heartbeat in this skeleton
ALARM_REG = 15
TAGS = [
    {"name": "WetWell_Level",   "reg": 0, "unit": "m",    "db": 0.02},
    {"name": "Discharge_Press", "reg": 2, "unit": "bar",  "db": 0.05},
    {"name": "Flow",            "reg": 4, "unit": "m3/h", "db": 1.0},
    {"name": "Pump1_Current",   "reg": 6, "unit": "A",    "db": 0.5},
]

def to_float(r):                      # high-word-first; swap r[0] and r[1] for low-word-first devices
    return struct.unpack(">f", struct.pack(">HH", r[0], r[1]))[0]

db = sqlite3.connect("outbox.db", check_same_thread=False)
lock = threading.Lock()
db.execute("CREATE TABLE IF NOT EXISTS outbox (id INTEGER PRIMARY KEY AUTOINCREMENT, payload TEXT NOT NULL)")
db.commit()
inflight = {}                         # MQTT message id -> outbox row id

def enqueue(record):
    with lock:
        db.execute("INSERT INTO outbox (payload) VALUES (?)", (json.dumps(record),))
        db.commit()

def on_connect(cli, userdata, flags, rc, *args):
    with lock:
        inflight.clear()              # unacknowledged rows remain stored and are re-sent; consumers dedupe on msg_id
    cli.publish(f"{BASE}/gateway/status", json.dumps({"online": True}), qos=1, retain=True)

def on_publish(cli, userdata, mid, *args):
    with lock:
        rid = inflight.pop(mid, None)
        if rid is not None:           # delete only after the broker acknowledged the message
            db.execute("DELETE FROM outbox WHERE id = ?", (rid,))
            db.commit()

def drain(cli):
    if not cli.is_connected():
        return
    with lock:
        if len(inflight) >= MAX_INFLIGHT:
            return
        busy = set(inflight.values())
        rows = db.execute("SELECT id, payload FROM outbox ORDER BY id LIMIT ?", (MAX_INFLIGHT * 2,)).fetchall()
        for rid, payload in rows:
            if rid in busy:
                continue
            if len(inflight) >= MAX_INFLIGHT:
                break
            msg = json.loads(payload)
            msg["msg_id"] = f"{SITE}-{rid}"
            info = cli.publish(f"{BASE}/plc1/telemetry", json.dumps(msg), qos=1)
            inflight[info.mid] = rid

def safe_write(plc, reg, value):
    if reg not in WRITE_ALLOW:
        raise PermissionError(f"write to register {reg} not allowed")
    return plc.write_register(reg, value & 0xFFFF, slave=UNIT)

def main():
    cli = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=f"gw-{SITE}", clean_session=False)
    cli.tls_set(ca_certs="ca.pem", certfile="gw.crt", keyfile="gw.key")      # mutual TLS
    cli.will_set(f"{BASE}/gateway/status", json.dumps({"online": False}), qos=1, retain=True)
    cli.on_connect, cli.on_publish = on_connect, on_publish
    cli.reconnect_delay_set(min_delay=1, max_delay=120)
    cli.connect_async(BROKER, 8883, keepalive=KEEPALIVE)
    cli.loop_start()

    plc = ModbusTcpClient(PLC_HOST, port=502, timeout=2)
    last, pending, last_flush, last_alarm, hb = {}, {}, time.time(), None, 0
    nxt = time.monotonic()
    while True:
        nxt += POLL_S
        now, urgent, regs = time.time(), False, None
        try:
            if not plc.connected:
                plc.connect()
            rr = plc.read_holding_registers(0, count=20, slave=UNIT)
            if rr.isError():
                raise IOError(str(rr))
            regs = rr.registers
            hb = (hb + 1) & 0xFFFF
            safe_write(plc, 19, hb)
        except Exception:
            plc.close()               # quality is reported as bad; reconnect on the next cycle
        q = "good" if regs else "bad"
        for t in TAGS:
            v = to_float(regs[t["reg"]:t["reg"] + 2]) if regs else None
            if v is not None and v != v:          # NaN guard
                v = None
            tq = q if v is not None else "bad"
            prev = last.get(t["name"])            # (last reported value, time, quality)
            if (prev is None or prev[2] != tq or now - prev[1] >= FORCE_S
                    or (v is not None and prev[0] is not None and abs(v - prev[0]) >= t["db"])):
                pending[t["name"]] = {"v": v, "q": tq, "u": t["unit"]}
                last[t["name"]] = (v if v is not None else (prev[0] if prev else None), now, tq)
        if regs and regs[ALARM_REG] != last_alarm:
            last_alarm = regs[ALARM_REG]
            pending["AlarmWord"] = {"v": last_alarm, "q": "good", "u": "bits"}
            urgent = True                         # events bypass the batching window
        if pending and (urgent or now - last_flush >= BATCH_S):
            enqueue({"ts": int(now * 1000), "site": SITE, "tags": pending})
            pending, last_flush = {}, now
        drain(cli)
        time.sleep(max(0.0, nxt - time.monotonic()))

if __name__ == "__main__":
    main()
```

**Notes**

- The timestamp here is the gateway poll time. Where the PLC provides source timestamps (OPC UA source time or the `Plc_UtcEpoch` register for events), publish those instead.
- Batching keeps only the latest value per tag within a window, so intermediate excursions are lost. Use PLC-latched events for anything that must not be missed.
- A message may be delivered more than once (QoS 1 and re-send after reconnect), so the consumer must deduplicate on `msg_id`.
- Production code adds a log, a supervisor or watchdog, configuration loading, outbox size limits, health publishing, and a prioritized event queue.

### Remote Commands and Write-Back

Remote monitoring is read-only by default. If remote operation is required, treat each command as a controlled request that the PLC may accept or reject.

#### Design Rules

- The platform authenticates and authorizes the user, records an audit entry, and sends a command with a unique ID and an expiry time.
- The gateway validates the message (topic, signature or certificate identity, command ID, expiry, command code in its allow-list), then writes only to the PLC's command mailbox.
- The PLC makes the final decision: control authority must be Remote, the gateway link must be alive, interlocks and permissives must be satisfied, and values must be inside configured ranges.
- Commands are idempotent. The PLC acts once per command ID, so a retried or duplicated message cannot cause a second action.
- After a PLC restart, the PLC ignores whatever stale command is in the mailbox.
- The gateway reports the result (accepted, rejected with reason, timed out) back to the platform.
- A remote stop is an operational stop. Safety functions such as emergency stop run in a safety-rated system, independent of the gateway, WAN, and cloud.

#### Command Flow

```mermaid
sequenceDiagram
    participant U as Operator
    participant P as Platform
    participant B as Broker
    participant G as Gateway
    participant C as PLC
    U->>P: Request pump 1 start
    P->>P: Check role, confirm, write audit entry
    P->>B: Publish command with ID and expiry
    B->>G: Deliver command
    G->>G: Validate source, allow-list, expiry
    G->>C: Write mailbox with new command ID
    C->>C: Check authority, link, interlocks, range
    C-->>G: Write acknowledgment ID and result code
    G-->>B: Publish result
    B-->>P: Deliver result
    P-->>U: Show accepted or reason rejected
```

#### PLC Command Mailbox

```iecst
TYPE ST_RemoteCmd :
STRUCT
    iCmdId    : UINT;    // written by the gateway; changes once per new command
    iCmdCode  : INT;     // 1 start, 2 stop, 3 reset, 10 setpoint
    rCmdValue : REAL;
    iAckId    : UINT;    // written by the PLC after processing
    iResult   : INT;     // 1 accepted, 2 rejected: authority or link, 3 rejected: interlock, 4 rejected: range, 5 unknown code
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_RemoteCmdHandler
VAR_INPUT
    bRemoteAuthority : BOOL;
    bGatewayAlive    : BOOL;
    bPermit          : BOOL;       // process interlocks and permissives satisfied
    rSpMin           : REAL;
    rSpMax           : REAL;
END_VAR
VAR_IN_OUT
    Cmd              : ST_RemoteCmd;
END_VAR
VAR_OUTPUT
    bStartReq, bStopReq, bResetReq : BOOL;   // one-scan pulses
    rSetpoint        : REAL;
END_VAR
VAR
    iLastId    : UINT;
    bFirstScan : BOOL := TRUE;
END_VAR

bStartReq := FALSE;  bStopReq := FALSE;  bResetReq := FALSE;

IF bFirstScan THEN                       // ignore any stale command left in the mailbox
    iLastId := Cmd.iCmdId;
    Cmd.iAckId := Cmd.iCmdId;
    bFirstScan := FALSE;
END_IF

IF Cmd.iCmdId <> iLastId THEN           // a new command ID: act exactly once
    iLastId := Cmd.iCmdId;
    IF Cmd.iCmdCode = 2 THEN             // stop is accepted regardless of authority (moves toward a safer state)
        bStopReq := TRUE;
        Cmd.iResult := 1;
    ELSIF NOT (bRemoteAuthority AND bGatewayAlive) THEN
        Cmd.iResult := 2;
    ELSE
        CASE Cmd.iCmdCode OF
            1:  IF bPermit THEN
                    bStartReq := TRUE;  Cmd.iResult := 1;
                ELSE
                    Cmd.iResult := 3;
                END_IF
            3:  bResetReq := TRUE;  Cmd.iResult := 1;
            10: IF (Cmd.rCmdValue >= rSpMin) AND (Cmd.rCmdValue <= rSpMax) THEN
                    rSetpoint := Cmd.rCmdValue;  Cmd.iResult := 1;
                ELSE
                    Cmd.iResult := 4;
                END_IF
        ELSE
            Cmd.iResult := 5;
        END_CASE
    END_IF
    Cmd.iAckId := Cmd.iCmdId;            // result is written before the acknowledgment ID
END_IF
```

The setpoint handler writes `rSetpoint` once, and a persistent downstream block should apply it after its own checks. Whether a stop should be accepted without remote authority is a site policy decision, so define it in the operating philosophy.

### Time Synchronization

- Synchronize the gateway and PLC to a common source. NTP typically gives millisecond-to-tens-of-milliseconds accuracy over a WAN, which is enough for most monitoring. Use UDP 123 outbound or a carrier or local time source.
- Store and transmit UTC. Convert to local time only in the display layer to avoid daylight saving ambiguity.
- Have the gateway publish a time-quality indicator (synchronized, last sync age, estimated offset). Data stamped while unsynchronized is flagged.
- A free-running crystal oscillator with 20 ppm error drifts about $20 \times 10^{-6} \times 86{,}400 \approx 1.7$ s per day. After 7 days offline without synchronization the error could reach about 12 s, which exceeds requirement R10 (1 s). [Inference] Real drift varies with temperature and the clock hardware, so a battery-backed real-time clock and re-sync on reconnect are both needed.
- Where PLC events carry PLC-generated timestamps, the PLC clock must be synchronized (to the gateway or a time server) and checked periodically.
- Never reject buffered data because its timestamp is old. Use the event time for storage and alert decisions.

### Connectivity and Bandwidth Sizing

#### Bandwidth Model

$$B_{day} = \frac{86400}{T_{batch}} \cdot (P + O)$$

where $T_{batch}$ is the batch period in seconds, $P$ is the payload size in bytes, and $O$ is the per-message overhead (MQTT header and topic, TLS record, TCP/IP headers, and acknowledgments).

**Example**

$T_{batch} = 10$ s, $P = 400$ B, $O = 200$ B.

1. Messages per day: $86{,}400 / 10 = 8{,}640$.
2. Daily volume: $8{,}640 \times 600 = 5{,}184{,}000$ B, about 5.2 MB.
3. Monthly (30 days): about 155 MB.
4. Keep-alive traffic (a ping every 60 s at roughly 100 B including TLS and TCP): $1{,}440 \times 100 \approx 144$ kB per day, about 4 MB per month.
5. Total: about 160 MB per site per month.
6. For 12 sites: about 1.9 GB per month pooled.

**Output**

Planning 500 MB per site per month leaves a margin of roughly three times for retransmissions, backlog drains, health messages, and updates. [Inference] The overhead $O$ depends on the TLS version, the cipher, whether the connection is reused, and how often it reconnects. Measure on the actual link.

#### End-to-End Latency Budget

$$t_{age} \approx t_{scan} + t_{poll} + t_{gw} + t_{net} + t_{broker} + t_{refresh}$$

**Example**

$t_{scan} = 20$ ms, $t_{poll} = 1000$ ms, $t_{gw} = 50$ ms (including batching for events only), $t_{net} = 300$ ms (cellular), $t_{broker} = 20$ ms, $t_{refresh} = 1000$ ms (dashboard refresh).

1. Sum: $20 + 1000 + 50 + 300 + 20 + 1000 = 2390$ ms.
2. This is about 2.4 s worst case for urgent data.

For batched telemetry, add up to $T_{batch}$ (10 s), which exceeds the 5 s target in requirement R1. Either reduce the batch window for the signals that need a 5 s age, or send those through the urgent path.

#### Link Selection

| Link | Typical Use | Considerations |
| --- | --- | --- |
| LTE Cat-1 or Cat-4 and above | General telemetry | Sufficient throughput for most monitoring; widely available |
| LTE-M | Low-power, moderate throughput | Lower rates than Cat-1; supports mobility and low power |
| NB-IoT | Very small, infrequent payloads | Very low throughput and higher latency; choose compact payloads |
| Fixed broadband or fiber | Sites with wired service | Best bandwidth and cost; still use outbound-only TLS |
| Satellite | Sites without cellular coverage | High latency and cost; minimize payload and chatter |

[Inference] Throughput and latency ranges differ by carrier and region, so confirm with the carrier and a field test.

#### Link Availability

With a single link of availability $A = 0.995$ (about 44 hours of downtime per year), the buffer prevents data loss, but live visibility is lost for those hours. With two independent links:

$$A_{sys} = 1 - (1 - A)^2 = 1 - 0.000025 = 0.999975$$

[Inference] The two-link model assumes independent failures. Dual SIMs from carriers sharing the same tower, backhaul, or power are not independent, and antenna or modem faults hit both. Test failover instead of assuming it.

### Cybersecurity

#### Principles and Standards

The gateway is a conduit between the control zone and an untrusted network. Align the design with IEC 62443: zone and conduit modeling and risk assessment (IEC 62443-3-2), secure product development and component requirements (IEC 62443-4-1, 4-2), and the operating organization's security program and patch management (IEC 62443-2-1, 2-3). NIST SP 800-82 gives complementary guidance for industrial control systems. Verify the current editions.

#### Controls

| Area | Measures |
| --- | --- |
| Connection model | Outbound-only; no port forwarding; no public inbound services on the gateway |
| Identity | One X.509 certificate and private key per gateway, ideally generated and stored in a TPM or secure element; certificate subject carries the site ID |
| Transport | TLS 1.2 minimum, TLS 1.3 preferred, certificate validation with hostname checking, no blanket "accept any certificate" |
| Authorization | Broker access control lists limit each gateway to its own topics |
| Credentials | No shared passwords or keys across the fleet; no credentials in images or scripts |
| Certificate lifecycle | Short-to-moderate validity, automated renewal, expiry monitored in the health report, revocation procedure |
| Hardening | Remove unused packages and services, disable default accounts, close unused ports, disable USB or console where policy allows, read-only root filesystem where practical |
| Updates | Signed firmware and configuration, staged rollout, automatic rollback on failure, patch process with test before release |
| Logging | Local and remote logging of logins, configuration changes, command requests, and rejects |
| Physical | Locked enclosure, tamper switch, disabled unused interfaces, SIM lock |
| Network | Two separate interfaces with forwarding disabled; PLC accepts the gateway address only where supported |
| Remote engineering access | Use a separate brokered, time-limited, multi-factor, recorded session; do not tunnel engineering access through the telemetry channel |
| Supply chain | Vendor security advisories, bill of materials, signed images |

#### Broker Authorization Example (Illustrative)

The Mosquitto-style excerpt below uses the client certificate identity as the username and lets each gateway publish only under its own site prefix. Option names and behavior vary by broker and version.



```
# mosquitto.conf (excerpt)
listener 8883
cafile   /etc/mosquitto/certs/ca.pem
certfile /etc/mosquitto/certs/broker.crt
keyfile  /etc/mosquitto/certs/broker.key
require_certificate true
use_identity_as_username true
allow_anonymous false
acl_file /etc/mosquitto/acl.conf
```



```
# acl.conf
# Gateways (username = certificate CN = site ID, for example site01)
pattern write acme/water/%u/#
pattern read  acme/water/%u/cmd/#

# Platform ingest service
user ingest
topic read  acme/water/#
topic write acme/water/+/cmd/#
```

Because the gateway's write pattern includes `acme/water/site01/cmd/#`, tighten the pattern in production so gateways cannot publish to their own command topics. Separate telemetry, event, health, and result topics are preferable to a broad wildcard.

#### Threats and Mitigations

| Threat | Mitigation |
| --- | --- |
| Stolen or cloned gateway credentials | Hardware-stored keys, per-device certificates, revocation, anomaly detection on connection patterns |
| Spoofed commands | Authenticated broker, command signing, expiry times, allow-list, PLC-side validation |
| Replay of old commands | Unique command IDs, expiry, PLC accepts each ID once |
| Compromised cloud or broker | PLC and gateway reject commands outside the allow-list; no safety functions reachable remotely |
| Compromised gateway as a pivot into the OT network | Forwarding disabled, minimal PLC access, PLC access control, monitoring |
| Eavesdropping or tampering on the WAN | TLS with certificate validation |
| Denial of service on the WAN | Buffering, local autonomy, rate limits |
| Malicious update | Signed updates, verification before install, rollback |

### Central Platform

#### Components

| Component | Function | Notes |
| --- | --- | --- |
| MQTT broker (or cluster) | Intake, authorization, session handling | Capacity-plan by connections and message rate; use clustering and a load balancer for availability |
| Ingest service | Parse, validate, deduplicate, enrich with metadata, write | Idempotent writes keyed by site, tag, and timestamp |
| Time-series database | Store tag history | Retention tiers and downsampling |
| Metadata store | Site, tag catalog, device registry, certificate status | Single source for names and units |
| Alert engine | Rules, thresholds, offline detection, notification routing | Use event time; suppress notifications for old backfilled events |
| Dashboards | Fleet map, site overview, trends, alarm list, gateway health | Role-based access |
| Archive | Long-term object storage for raw data and logs | Lifecycle rules |

#### Storage Schema Example

```sql
-- PostgreSQL-style sketch; adapt to the chosen time-series database.
CREATE TABLE telemetry (
    ts       TIMESTAMPTZ      NOT NULL,   -- source or gateway event time (UTC)
    site_id  TEXT             NOT NULL,
    tag      TEXT             NOT NULL,
    value    DOUBLE PRECISION,
    quality  TEXT             NOT NULL,
    msg_id   TEXT,
    PRIMARY KEY (site_id, tag, ts)        -- makes re-delivered messages harmless
);

INSERT INTO telemetry (ts, site_id, tag, value, quality, msg_id)
VALUES (to_timestamp(1767225600), 'site01', 'WetWell_Level', 2.41, 'good', 'site01-48213')
ON CONFLICT (site_id, tag, ts) DO NOTHING;
```

#### Retention Tiers (Example)

| Tier | Resolution | Retention |
| --- | --- | --- |
| Raw telemetry | As reported | 90 days |
| 1-minute aggregates (min, max, average, last) | 1 min | 2 years |
| 1-hour aggregates | 1 h | 10 years or per policy |
| Alarm and event journal | Each event | 2 years |
| Command audit trail | Each command | Per regulation or policy |
| Gateway health | 1 min | 90 days |

#### Distinguishing Failure Modes

| Condition | Detection | Typical Detection Time | Dashboard Indication |
| --- | --- | --- | --- |
| WAN or broker link lost | Broker publishes the gateway LWT after missed keep alive | About 1.5 × keep alive (90 s at 60 s) | Site offline |
| Gateway power or hardware failure | Same as above | Same | Site offline |
| Gateway up, PLC unreachable | Poll failures set quality to bad | Seconds, visible in the next batch window | PLC communication lost |
| PLC stopped or not scanning | PLC heartbeat stops changing | Heartbeat timeout (for example 10 s) | PLC not running |
| Sensor failure | PLC flags out-of-range or wire break, quality bad | PLC scan plus batch window | Sensor fault |
| Clock not synchronized | Gateway time-quality flag | At next health report | Time warning |
| Gateway silent but connected | No data and no forced reports within 3 × forced interval | 180 s at a 60 s forced interval | Data stale |

#### Alert Design

- Alarm decisions stay in the PLC. The platform adds notification, escalation, and reporting around them.
- Notify on the PLC event timestamp, and flag or suppress notifications for events older than a defined age (for example 15 minutes) that arrive from a backlog. They are still stored.
- Group and rate-limit notifications to avoid floods. Provide escalation (for example SMS to on-call, then phone) and acknowledgment at the platform level.
- A platform acknowledgment of a notification is distinct from a PLC alarm acknowledgment. Label them separately in the interface.
- Add health alerts: buffer depth growing, disk above 80 percent, certificate expiring within 30 days, weak cellular signal, data usage nearing the plan limit, and failed updates.

#### Dashboards

| View | Content |
| --- | --- |
| Fleet overview | Map or list of all sites with online status, active alarm count, last-data age |
| Site overview | Key process values with quality, equipment states, alarm list |
| Trends | Preset trend groups per station with alarm limits overlaid |
| Gateway health | Connectivity, signal strength, buffer depth, CPU, memory, storage, firmware, certificate expiry |
| Reports | Daily production, run hours, energy, alarm statistics |

### Fleet and Device Management

| Function | Practice |
| --- | --- |
| Provisioning | Zero-touch or factory provisioning with a unique identity; register the device ID, site, and certificate in the registry before shipping |
| Configuration | Version-controlled configuration files generated from the tag catalog; push signed configs; keep the last known good configuration on the device |
| Updates | Signed images, staged rollout (pilot site, then groups), automatic rollback if health checks fail, bandwidth-aware scheduling |
| Monitoring | Health topic every 60 s, alert on missing health reports |
| Remote recovery | Remote reboot of the gateway and modem, watchdog-triggered reset, out-of-band access path where justified |
| Decommissioning | Revoke the certificate, wipe keys and buffered data, remove from the registry |
| Spares and replacement | Replacement process that reuses the site identity or issues a new one, with documented steps |

### Power and Resilience

The gateway, modem, and any local switch should ride through short power interruptions and shut down cleanly during long ones.

$$t_{run} = \frac{C \cdot V \cdot DoD \cdot \eta}{P}$$

where $C$ is battery capacity in ampere-hours, $V$ is the battery voltage, $DoD$ is the allowed depth of discharge, $\eta$ is conversion efficiency, and $P$ is the load power.

**Example**

12 V, 7 Ah battery, allowed depth of discharge 0.5, efficiency 0.85, load (gateway, modem, and switch) 8 W.

1. Stored energy: $7 \times 12 = 84$ Wh.
2. Usable energy: $84 \times 0.5 \times 0.85 = 35.7$ Wh.
3. Runtime: $35.7 / 8 \approx 4.5$ h.

**Output**

About 4.5 hours of runtime. [Inference] Real runtime drops with battery age and cold temperatures, and cellular transmit power rises with weak signal, so size with margin.

#### Failure Behavior

| Failure | Expected Behavior |
| --- | --- |
| WAN loss | Gateway keeps polling and buffering; PLC and HMI unaffected; backlog drains on reconnect |
| Broker outage | Same as WAN loss; reconnect with backoff and jitter |
| Gateway crash | Hardware or software watchdog restarts it; outbox persists; PLC sets gateway-alive FALSE and rejects remote commands |
| Gateway power loss | PLC continues; platform shows offline via LWT; clean restart resumes from the outbox |
| PLC restart | Gateway reconnects, marks quality bad during the gap; PLC ignores the stale command mailbox |
| Disk full | Drop policy for low-priority telemetry; events retained; health alarm |
| Certificate expiry | Health warning in advance; fall back to a documented renewal procedure |
| Clock jump | Gateway detects, flags time quality, avoids reordering outbox |

### Platform Mapping

| Component | Common Options (verify availability, licensing, and versions) |
| --- | --- |
| Gateway software | Node-RED with MQTT and protocol nodes; vendor edge runtimes; OPC UA to MQTT bridges; custom services in containers |
| Industrial gateways and edge computers | Products from industrial networking and automation vendors in DIN-rail and fanless form factors |
| PLC-native options | Some controller families offer built-in or library-based MQTT or OPC UA clients |
| Protocol servers on the PLC | Modbus TCP server, OPC UA server, or vendor protocol access, depending on the platform |
| Brokers | Eclipse Mosquitto, EMQX, HiveMQ, and cloud-managed IoT brokers |
| Time-series storage | InfluxDB, TimescaleDB (PostgreSQL), and cloud-managed equivalents |
| Dashboards | Grafana, vendor SCADA or web dashboards, cloud-native tools |
| Fleet management | Vendor device-management consoles, cloud IoT device registries, container orchestration for edge |

Product names, features, and licensing change over time. Confirm against current vendor documentation.

### Test Plan

| ID | Test | Expected Result |
| --- | --- | --- |
| T1 | Unplug the WAN uplink for 1 h, then restore | Data buffered; after reconnect the gap fills with original timestamps; no duplicates stored |
| T2 | Break the connection mid-publish (cut link during a batch) | Message re-sent; platform stores a single copy |
| T3 | Reboot the gateway during a backlog drain | Outbox persists; drain resumes; no loss |
| T4 | Power-cycle the gateway repeatedly | Clean restart; no outbox corruption |
| T5 | Disconnect the PLC from the gateway | Quality bad in the next batch; "PLC communication lost" indication; recovery on reconnect |
| T6 | Stop the PLC | Heartbeat timeout shown as "PLC not running" |
| T7 | Trigger each PLC alarm bit | Event reaches the platform within 30 s; notification sent once |
| T8 | Replay an old command message | PLC ignores it; no action |
| T9 | Send a command with a mismatched or expired ID | Gateway or PLC rejects it; result reported |
| T10 | Send a start command with an unmet interlock | PLC rejects with the interlock result code |
| T11 | Attempt a gateway write outside the allow-list | Blocked; logged |
| T12 | Present a certificate from another site or an expired certificate | Broker refuses the connection |
| T13 | Publish to another site's topic using a valid gateway certificate | Broker denies it |
| T14 | Port-scan the gateway from the WAN side | No listening services |
| T15 | Remove NTP reachability for 7 days (or simulate) | Time-quality flag set; resynchronization on return |
| T16 | Fill the outbox disk | Drop policy applies to telemetry; events kept; health alarm raised |
| T17 | Roll out a firmware update to a test gateway, then a failing update | Success path verified; failing update rolls back |
| T18 | Measure monthly data usage over a week and extrapolate | Within the plan and requirement R9 |
| T19 | Measure end-to-end data age with a timed input change | Within R1 for urgent data |
| T20 | Failover to the second SIM or link (if provided) | Reconnects within the target time |

### Commissioning Order

1. Verify power, grounding, antenna placement, and signal strength at the site.
2. Configure the OT-side network and confirm the gateway can reach the PLC and only the PLC.
3. Load the register map or OPC UA nodes in the PLC and test each value against a known source, including byte and word order.
4. Verify scaling, units, and quality flags for each tag by forcing or simulating inputs.
5. Install the device certificate and bring up the WAN link; confirm TLS with hostname validation and broker authorization.
6. Verify heartbeats in both directions and the PLC's gateway-alive behavior.
7. Verify batching, deadbands, forced reports, and urgent event paths against the specification.
8. Verify store-and-forward by disconnecting and reconnecting the WAN link.
9. Confirm dashboard values, alerts, and notifications end to end.
10. If write-back is enabled, test the command set with interlocks, authority, range, and replay cases.
11. Run the security checks (port scan, certificate, ACL tests) and record the results.
12. Run an extended soak period, review data usage and health metrics, then sign off and archive the configuration.

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Treating the gateway as part of the control system | Control depends on a WAN device | Keep all control, interlocks, and alarms in the PLC |
| Inbound connections or port forwarding to the site | Exposed PLC and gateway | Outbound-only design, firewall, no public services |
| Wrong byte or word order | Garbage values | Confirm with known test values per device |
| No forced periodic report | Silence cannot be distinguished from "unchanged" | Forced report interval and stale detection |
| Last value shown when a device is offline | Operators trust frozen values | Quality flags and stale indicators |
| Alarm polling with no latching | Short events missed | PLC latches events and timestamps them |
| Using arrival time for event ordering | Misordered backfill, false alerts | Source timestamps and event-time processing |
| No message IDs | Duplicates after reconnects | IDs and idempotent writes |
| Unbounded outbox | Disk full and gateway failure | Size limits and drop policy |
| Draining the backlog at full speed | Live data and alarms delayed | Rate-limited, prioritized drain |
| Shared credentials across gateways | One compromise exposes the fleet | Per-device certificates and ACLs |
| Broad broker wildcards | One device can read or write others' data | Topic-level authorization |
| Unlimited write access | Remote actions beyond the intended set | Allow-list, PLC-side validation, audit |
| Remote commands used for safety functions | Hazard if the link fails | Safety functions stay in the safety system |
| Forgetting NAT timeouts on cellular | Silent dropped connections | Keep alive of 30 to 60 s and reconnect logic |
| Underestimating data cost | Overage charges | Measure, set alerts, and set caps |
| Consumer SD cards for buffering | Early failure from write wear | Industrial flash with adequate endurance |
| Untested updates and certificate renewals | Fleet-wide outage | Staged rollout, rollback, expiry monitoring |
| Bridging both gateway interfaces | WAN compromise reaches the OT network | Forwarding disabled, minimal rules |

### Capstone Deliverables and Acceptance Criteria

**Deliverables**

1. Requirements specification and risk assessment, including the zone and conduit design.
2. Architecture and network drawings with addresses, ports, and firewall rules.
3. Tag catalog (names, units, types, ranges, deadbands, report modes) and the PLC register map.
4. PLC code for the telemetry block, gateway watchdog, event latching, and command mailbox.
5. Gateway configuration, buffering design, and the implementation source or exported project.
6. Broker configuration with authorization rules, and the certificate and key management procedure.
7. Platform configuration: ingest, schema, retention, alert rules, and dashboards.
8. Health monitoring definitions and fleet management procedures.
9. Test protocol and signed results (T1 to T20).
10. Bandwidth and buffer sizing calculations with measured field values.
11. Operations and recovery documentation, including replacement and decommissioning steps.

**Acceptance Criteria**

| Criterion | Pass Condition |
| --- | --- |
| Data age | Urgent data within the R1 limit; batched data within the configured window |
| Completeness | 72 h outage test shows no gaps and no stored duplicates |
| Alarm delivery | PLC events reach notification within 30 s, stamped with source time |
| Local independence | PLC and local HMI unaffected by gateway, WAN, or platform failures |
| Failure visibility | Offline, PLC-lost, PLC-stopped, and stale-data conditions each show a distinct indication |
| Security | No inbound services; certificate and ACL tests pass; allow-list enforced; audit trail complete |
| Command integrity | Replay, expiry, interlock, authority, and range tests pass |
| Data volume | Measured usage within the data plan with margin |
| Recoverability | Gateway replacement and configuration restore completed in the target time |
| Documentation | Complete and consistent with the as-built system; configuration under version control |

**Key Points**

- The PLC keeps full control authority and alarm detection. The gateway observes, buffers, and forwards, and executes remote commands only through a constrained, validated mailbox.
- Outbound-only, mutually authenticated TLS with per-device identity and topic-level authorization is the foundation of the security design.
- Reliability comes from persistent store-and-forward, QoS 1 delivery, unique message IDs, idempotent storage, and source timestamps.
- Heartbeats in both directions, quality flags, and a forced periodic report separate "no change" from "no data" and distinguish the different failure modes.
- Size bandwidth, buffers, batteries, and latency with explicit formulas, then confirm them with field measurements.
- Prove behavior by test: outages, restarts, replayed commands, certificate faults, full disks, and failed updates.

**Conclusion**

Remote monitoring with an edge gateway succeeds when the gateway extends visibility without becoming a dependency of control. The PLC detects, timestamps, and latches events and owns every decision. The gateway turns field protocols into a clean, well-modeled stream, survives connectivity loss through durable buffering, and reaches the platform only through outbound, authenticated, encrypted connections. The platform deduplicates, stores, alerts on event time, and manages the fleet. A tag catalog that every layer shares, an explicit failure-mode model, and a test plan that deliberately breaks the links turn a connected device into a dependable remote operations capability.

**Related Topics**

- MQTT 5 features: session expiry, shared subscriptions, and flow control
- Sparkplug B birth and death certificates, and Unified Namespace design
- OPC UA information modeling, PubSub over MQTT, and companion specifications
- IEC 62443 zone and conduit risk assessment for remote sites
- Certificate lifecycle management and hardware-backed device identity
- Cellular IoT networking: APNs, LTE-M, NB-IoT, and dual-SIM failover
- Time-series database design, downsampling, and retention policies
- Edge analytics: anomaly detection, predictive maintenance, and condition monitoring
- Secure remote engineering access and brokered VPN design
- Containerized edge runtimes and over-the-air update frameworks
- Alarm management and notification escalation for unattended sites
- Digital twins and device-shadow models for fleet state