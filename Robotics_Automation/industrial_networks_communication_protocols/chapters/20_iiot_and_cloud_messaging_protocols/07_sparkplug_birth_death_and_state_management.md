## Sparkplug Birth, Death, and State Management


### Overview

**MQTT** is a publish/subscribe protocol in which clients exchange control packets through a central **broker**. It defines transport behavior only: it says nothing about what a topic name means or whether a device is healthy. Three MQTT features matter here:

- **Last Will and Testament (LWT):** a message registered in the CONNECT packet that the broker publishes if the client vanishes without a normal DISCONNECT.
- **Retained messages:** the broker stores the last message on a topic and gives it to future subscribers.
- **Clean Session:** the client starts with no stored subscriptions or queued messages (MQTT 5.0 equivalent: Clean Start = 1 with Session Expiry Interval 0).

**Sparkplug** is an open specification, hosted by the Eclipse Foundation, that adds a topic namespace (`spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]`), a Protocol Buffers payload (Sparkplug B) and a **state management model** on top of MQTT. This document covers the state management model: how **birth certificates**, **death certificates**, sequence numbers, `STATE` messages and **rebirth requests** let every Host Application keep an accurate, real-time picture of which nodes, devices and tags are alive and what their values are.

Sparkplug 3.0 is the reference version here. Exact requirement wording, test IDs and some defaults differ between versions, so verify details against the version you implement.

#### Roles Recap

| Role | Description |
| --- | --- |
| **MQTT Server** | The broker. Must support QoS 0/1, retained messages, Last Will and wildcard subscriptions |
| **Edge Node** | MQTT client (gateway, PLC, software agent) identified by `group_id` + `edge_node_id`. Owns the MQTT session and publishes on behalf of its devices |
| **Device** | Physical or logical equipment behind an Edge Node. Has no MQTT session of its own |
| **Host Application** | Consumer such as SCADA, MES or historian. Builds state from births and deaths |
| **Primary Host Application** | The Host an Edge Node is configured to treat as authoritative. Announces availability through `STATE` |

---

### Why State Management Is Needed

Plain MQTT can tell a broker that a *connection* is gone. Industrial consumers need more:

| Question a Host must answer | Plain MQTT | Sparkplug mechanism |
| --- | --- | --- |
| What tags exist, with what types and units? | Unknown until something is published on each topic | Birth certificates enumerate every metric |
| What is the current value of every tag? | Only if each topic was retained | Birth certificates carry current values |
| Is this node or device alive *right now*? | Not defined | Death certificates, plus `STATE` for hosts |
| Is the last value I hold still trustworthy? | Not defined | Stale marking on NDEATH and DDEATH |
| Did I miss a message? | Not detectable on QoS 0 | `seq` counter and gap detection |
| Is this death message from the current session or an old one? | Not defined | `bdSeq` pairing |
| Is my Host alive from the node's point of view? | Not defined | Retained `STATE` message with a will |
| How do I recover after losing state? | Application-defined | Rebirth request (`Node Control/Rebirth`) |

Sparkplug deliberately avoids retained data messages and persistent sessions. **State is always rebuilt from the source**: the Edge Node republishes its birth certificates on request. This makes recovery deterministic and avoids broker-side stale data.

---

### State Entities and Who Owns Them

| Entity | States | Set to online by | Set to offline by |
| --- | --- | --- | --- |
| **Edge Node** | Online, Offline | NBIRTH | NDEATH (will or explicit), or Host detection of session loss |
| **Device** | Online, Offline | DBIRTH | DDEATH, or NDEATH of its Edge Node |
| **Metric** | Good, Stale (with quality) | Birth, then DATA | Node or device death, marked by the Host |
| **Host Application** | Online, Offline | Retained `STATE` online | `STATE` offline (will or explicit) |

Two rules govern everything:

1. **NDEATH implies every device of that node is offline.** No DDEATH is published for each device in that case.
2. **A death does not delete tags.** The Host keeps the tag definitions and marks values stale, so trend and display configuration survive an outage.

---

### Sequence Counters

Sparkplug uses two independent counters that both wrap at 256.

| Counter | Location | Purpose |
| --- | --- | --- |
| **`seq`** | Top-level Protobuf field of every Edge Node payload except NDEATH | Orders messages within one MQTT session and exposes loss or reordering |
| **`bdSeq`** | Int64 metric named `bdSeq` in NBIRTH and NDEATH | Pairs a death message with the birth of the *same* MQTT session |

$$seq_{n+1} = (seq_n + 1) \bmod 256$$



$$bdSeq_{\text{new connection}} = (bdSeq_{\text{previous}} + 1) \bmod 256$$

#### `seq` Rules

- NBIRTH always carries `seq = 0`.
- **One counter covers the Edge Node and all of its devices.** DBIRTH, DDEATH, NDATA and DDATA messages all increment it in publication order.
- NCMD and DCMD messages from Hosts carry no `seq`, because the counter belongs to the Edge Node.
- NDEATH carries no `seq`.

A Host tracks the next expected value and computes a forward gap:

$$g = (seq_{\text{received}} - seq_{\text{expected}}) \bmod 256$$

| Value of $g$ | Interpretation |
| --- | --- |
| $g = 0$ | In order: process |
| $0 < g < 128$ | A message ahead of the expected one. Earlier messages are lost or delayed: buffer it and start a reorder timer |
| $g \ge 128$ | Treat as late or duplicate: ignore (the 128 split is a common practical heuristic, not a spec rule [Inference]) |

If the reorder timer expires, the Host publishes a rebirth request. The reorder timeout is a Host configuration value with no mandated number [Unverified: some implementations default to a few seconds].

At a publish rate of $r$ messages per second, the counter wraps every $256 / r$ seconds. At $r = 50$ this is about $5.1$ s. Loss of exactly 256 consecutive messages would be undetectable, but that is an extreme outage that other mechanisms (Keep Alive, NDEATH) would catch first.

#### `bdSeq` Rules

- The value is fixed **per MQTT connection**. It increments on every new connection.
- The NDEATH will registered in CONNECT carries the new value, and the NBIRTH published on that connection carries the **same** value.
- A rebirth on the same connection re-publishes NBIRTH with the **same** `bdSeq`, because the session (and its will) did not change.
- A Host that receives NDEATH with a `bdSeq` different from the node's last NBIRTH treats it as **stale** and ignores it.

The stale case occurs in practice: when an Edge Node reconnects with the same ClientId, the broker closes the old connection and publishes its will. That NDEATH can arrive at the Host **after** the new NBIRTH. Without `bdSeq` pairing, the Host would wrongly mark a healthy node offline.

---

### Edge Node Lifecycle

#### Connection Sequence

1. Increment `bdSeq` and reset `seq` to 0.
2. Build the NDEATH payload: a Payload containing **only** the `bdSeq` metric, with no `seq`.
3. CONNECT with:
   - Clean Session true
   - a finite Keep Alive
   - Will Topic `spBv1.0/{group}/NDEATH/{node}`, Will QoS 1, Will Retain false, Will Message = the NDEATH payload
4. SUBSCRIBE to its own `NCMD` topic, `DCMD/+` for its devices, and, if a primary host is configured, `spBv1.0/STATE/{host_id}`.
5. **If a primary host is configured, wait** for its retained `STATE` online message. If the STATE is offline, or none arrives, follow the failover procedure (next section).
6. PUBLISH **NBIRTH** (`seq = 0`).
7. PUBLISH **DBIRTH** for each device the node currently reaches.
8. Enter steady state: NDATA and DDATA by exception.

```mermaid
flowchart TD
    A["Start session: bdSeq = bdSeq + 1, seq = 0"] --> B["CONNECT with NDEATH will carrying bdSeq"]
    B --> C["SUBSCRIBE NCMD, DCMD/+, STATE/host if primary host set"]
    C --> D{"Primary host configured?"}
    D -- "No" --> G["PUBLISH NBIRTH seq 0"]
    D -- "Yes" --> E{"Retained STATE online received?"}
    E -- "Offline or none within timeout" --> F["Disconnect, try next server or retry later"]
    E -- "Online" --> G
    G --> H["PUBLISH DBIRTH per device, seq increments"]
    H --> I["Steady state: NDATA and DDATA by exception"]
    I --> J{"Event"}
    J -- "STATE offline from primary host" --> K["PUBLISH NDEATH, DISCONNECT, reconnect"]
    J -- "NCMD Rebirth true" --> L["PUBLISH NBIRTH seq 0, same bdSeq, then DBIRTH"]
    J -- "Metric set changes" --> L
    J -- "Link lost" --> M["Broker publishes NDEATH will"]
    L --> I
    F --> A
    K --> A
```

#### NBIRTH Content Rules

| Rule | Detail |
| --- | --- |
| Topic | `spBv1.0/{group}/NBIRTH/{node}` |
| QoS / Retain | QoS 0, retain false |
| `seq` | Exactly 0 |
| `timestamp` | UTC milliseconds since the Unix epoch |
| Required metrics | `bdSeq` (Int64), `Node Control/Rebirth` (Boolean, value false) |
| All node metrics | Every metric the node will ever publish in NDATA, each with `name`, `datatype`, a current value and optionally `alias` and properties |
| Optional standard metrics | `Node Control/Next Server`, `Node Control/Reboot`, `Node Control/Scan Rate`, descriptive `Properties/*` metrics |

The birth is the only message in which `name` is mandatory. Later messages may use the numeric `alias` alone.

#### Graceful versus Ungraceful Termination

| Scenario | What the Host sees |
| --- | --- |
| Node loses power or network | The broker detects the dead connection (clean TCP close is immediate, silent failure after up to $1.5K$ seconds of Keep Alive) and publishes the **will** NDEATH |
| Node shuts down deliberately | A normal MQTT DISCONNECT **discards the will**. The node must therefore publish its own NDEATH (QoS 1, same `bdSeq`) and then disconnect, otherwise the Host never learns of the shutdown |
| Broker restarts or crashes | All connections drop. Wills are generally not published for a broker-side crash [Inference: behavior varies by broker]. Nodes reconnect and publish fresh births, which overwrite the Host's state |

#### Metric Set Changes

If the set of metrics changes while connected (new tag added, firmware update), the node republishes its birth certificates. NBIRTH resets the node's view to `seq = 0`, so the node should treat this like a rebirth. For a single device, a **DDEATH followed by a new DBIRTH** announces the new tag list.

---

### Device Lifecycle

| Event | Edge Node action | Host action |
| --- | --- | --- |
| Device becomes reachable | Publish **DBIRTH** (after NBIRTH, before any DDATA) | Mark device online, store tag definitions and aliases |
| Device value changes | Publish **DDATA** with changed metrics only | Update value, quality and timestamp |
| Device becomes unreachable (PLC powered off, fieldbus fault) | Publish **DDEATH** | Mark that device's metrics stale, leave the node online |
| Device returns | Publish a new **DBIRTH** with full metric list and current values | Refresh definitions and values |
| Node dies | Nothing (the will is NDEATH) | Mark the node and **all** of its devices stale |

DDEATH payloads contain a `timestamp` and `seq` and no metrics.

**Important distinction:** the node and its devices can have independent failure modes. A gateway may be fully online while one of several PLCs behind it is unreachable. Hosts that only watch node state will show stale data as good.

---

### Host Application Lifecycle and STATE

#### Purpose of STATE

`STATE` communicates Host availability to Edge Nodes. It is the only Sparkplug message whose sender is a Host application.

| Property | Value |
| --- | --- |
| Topic (Sparkplug 3.0) | `spBv1.0/STATE/{host_id}` |
| Payload | JSON text: `{"online": true, "timestamp": 1700000000000}` |
| QoS / Retain | QoS 1, retain **true** |
| Will | Same topic, payload `{"online": false, "timestamp": <same ms value>}`, QoS 1, retain true |

**Version note:** Sparkplug 2.2 used the topic `STATE/{host_id}` (no `spBv1.0/` prefix) with plain `ONLINE` or `OFFLINE` strings. Mixed-version deployments must translate or run both conventions.

The timestamp is the UTC time of the Host's connection. An Edge Node keeps the **newest STATE timestamp it has seen** per host and ignores any STATE message with an older timestamp, which protects against an out-of-order old will arriving after a new birth.

#### Host Connection Sequence

1. CONNECT with Clean Session true and the STATE will (retained, QoS 1, offline JSON).
2. SUBSCRIBE to `spBv1.0/#` (or narrower filters such as `spBv1.0/Plant1/#`).
3. PUBLISH the retained STATE online message, using the same `timestamp` as the will.
4. Consume births and data. For any node that publishes data without a known birth, send an NCMD rebirth request.

#### Discovering Nodes That Are Already Online

Births are **not retained**, so a Host that starts while nodes are already running does not automatically receive their tag lists. Recovery paths:

| Mechanism | How it works | Notes |
| --- | --- | --- |
| Primary host failover | Edge Nodes configured with this Host saw its earlier STATE go offline, disconnected, and re-birth when it returned | Only for the configured primary Host |
| Rebirth on unknown data | Host receives NDATA or DDATA from a node with no stored birth and publishes `Node Control/Rebirth = true` | Standard approach for secondary Hosts |
| Broker-cached births | A Sparkplug-aware broker can replay cached births to new subscribers | Vendor-specific [Unverified: check your broker] |

#### Primary Host Behavior at the Edge Node

```mermaid
sequenceDiagram
    participant H as Primary Host scada1
    participant B as Broker
    participant E as Edge Node
    H->>B: CONNECT with Will STATE offline ts=T1
    H->>B: PUBLISH STATE online ts=T1 (retained)
    E->>B: CONNECT, SUBSCRIBE STATE/scada1
    B-->>E: retained STATE online ts=T1
    E->>B: NBIRTH, DBIRTH
    Note over H: Host process crashes
    B->>B: Detect dead connection
    B->>E: STATE offline ts=T1 (Will, retained)
    E->>B: PUBLISH NDEATH (explicit), DISCONNECT
    Note over E: Next server or retry, waits for STATE online
    H->>B: CONNECT with Will ts=T2
    H->>B: PUBLISH STATE online ts=T2 (retained)
    E->>B: CONNECT, SUBSCRIBE STATE/scada1
    B-->>E: retained STATE online ts=T2
    E->>B: NBIRTH, DBIRTH (full state republished)
    B->>H: NBIRTH, DBIRTH
```

What this achieves: if no authoritative Host is recording data, Edge Nodes stop pushing data at the broker and instead buffer. When the Host returns, the node's fresh births deliver a complete, consistent state. The `Node Control/Next Server` metric lets a Host ask a node to move to its next configured MQTT server, and Edge Nodes configured with several servers rotate through them while looking for an online primary host.

---

### Rebirth

A **rebirth request** is an NCMD carrying a `Node Control/Rebirth` metric set to true:



```
Topic:   spBv1.0/Plant1/NCMD/Line2Gateway
Payload: metric "Node Control/Rebirth" (Boolean) = true
```

On receipt, the Edge Node must:

1. Reset `seq` to 0.
2. Re-publish **NBIRTH** with the **same `bdSeq`** as the current session.
3. Re-publish **DBIRTH** for every device, with current values.

It must not reconnect or bump `bdSeq`, because the MQTT session has not changed.

#### When a Host Should Request a Rebirth

| Trigger | Reason |
| --- | --- |
| Sequence gap not resolved within the reorder timeout | Messages were lost, so state may be inconsistent |
| DATA received before any birth for that node or device | Host never learned the tag list |
| DATA received with an alias not in the stored birth | Tag list changed or the birth was lost |
| Host restart or reconfiguration | State was discarded |
| Operator action | Manual resynchronization |

Rebirth is the recovery primitive that makes QoS 0 acceptable: any suspected inconsistency is repaired by asking for the full state rather than by retransmission.

---

### Death Handling and Stale Data

#### Host Processing Rules

| Message | Host action |
| --- | --- |
| **NDEATH**, `bdSeq` equals last NBIRTH `bdSeq` | Mark node offline, mark **all** devices offline, mark all their metrics stale |
| **NDEATH**, `bdSeq` differs | Ignore as stale |
| **DDEATH** | Mark that device offline and its metrics stale |
| **NBIRTH** | Replace all stored state for that node, set expected `seq` to 1, treat all devices as offline until their DBIRTH arrives |
| **DBIRTH** | Replace that device's state, mark online |
| **STATE** received | Ignore (Host-to-Edge Node signal) unless operating as a monitor |

#### Quality and Stale Marking

The `Quality` metric property (a PropertySet entry on the metric) carries a numeric quality code. Hosts commonly write stale quality into their tag database when a death arrives, so HMIs can grey out values and historians can flag the gap. The numeric codes come from OPC-style conventions, with values such as 192 for Good and 500 for Stale widely used [Unverified: confirm the code table in the version you implement].

#### Store and Forward

While an Edge Node cannot reach a Host, it can buffer data locally. After the session is re-established and births are published, buffered values are sent as NDATA or DDATA metrics with `is_historical = true`, so the Host stores them as history rather than overwriting current values. This preserves the record of the outage without corrupting live displays.

---

### Host State Machine

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Online: NBIRTH received
    Online --> Online: DATA with expected seq
    Online --> Online: NBIRTH (rebirth, same bdSeq)
    Online --> Suspect: seq gap or unknown alias or DATA before birth
    Suspect --> Online: NBIRTH after rebirth request
    Suspect --> Stale: NDEATH with matching bdSeq
    Online --> Stale: NDEATH with matching bdSeq
    Stale --> Online: new NBIRTH
    Stale --> Stale: NDEATH with old bdSeq ignored
```

Per-device state is a nested machine inside the node's Online state, with the transitions DBIRTH to Online and DDEATH to Stale. The node's Stale state forces every device into Stale at once.

---

### Failure Scenarios Walkthrough

| Scenario | What happens | Resulting Host view |
| --- | --- | --- |
| **Edge Node power loss** | Broker detects timeout after at most $1.5K$ s and publishes the NDEATH will (`bdSeq = n`) | Node and all devices stale |
| **Node restarts quickly** | New connection, `bdSeq = n+1`, NBIRTH `seq 0`. The old will may arrive after the new NBIRTH | Stale NDEATH (`bdSeq n`) ignored, node stays online |
| **Network blip on QoS 0 data** | One DDATA lost, the next arrives with a `seq` gap | Host waits for the reorder timeout, then requests rebirth and receives a full state refresh |
| **PLC unplugged behind a live gateway** | Node publishes DDEATH | Only that device stale, node still online |
| **Metric added in firmware** | Node republishes births (DDEATH then DBIRTH for one device) | Host refreshes its tag list |
| **Primary Host crash** | Will publishes retained STATE offline. Node publishes NDEATH, disconnects and buffers | Host returns, publishes STATE online, nodes re-birth |
| **Broker restart** | All sessions drop, nodes reconnect with new `bdSeq` and republish births | State rebuilt from births |
| **Host restarts while nodes run** | Host sees DATA without births | Host sends NCMD rebirth to each unknown node |
| **Duplicate `edge_node_id`** (cloned image) | MQTT session takeover loop, repeated will publications | Node flaps online and offline. Fix the identity |
| **Clock skew on an edge device** | Metric timestamps in the past or future | Historians misorder data. Sparkplug sequencing still works because it uses `seq`, not time |

---

### Message Requirements Summary

| Message | Sender | QoS | Retain | `seq` | Key content |
| --- | --- | --- | --- | --- | --- |
| NBIRTH | Edge Node | 0 | false | 0 | All node metrics, `bdSeq`, `Node Control/Rebirth` |
| NDEATH | Broker (will) or Edge Node | 1 | false | none | `bdSeq` only |
| DBIRTH | Edge Node | 0 | false | counter | All device metrics with current values |
| DDEATH | Edge Node | 0 | false | counter | No metrics |
| NDATA / DDATA | Edge Node | 0 | false | counter | Changed metrics, usually by alias |
| NCMD / DCMD | Host | 0 | false | none | Command metrics (for example Rebirth) |
| STATE | Host | 1 | **true** | none | JSON `online` and `timestamp` |

Sparkplug 3.0 is defined around MQTT 3.1.1 semantics. Whether MQTT 5.0 features are supported depends on the specification version [Unverified], so verify before relying on them.

---

### Payload Examples

Payloads below are **JSON renderings for readability**. On the wire they are binary Protobuf, except STATE, which really is JSON.

**Example** (Host STATE birth and will)



```
Topic:   spBv1.0/STATE/scada1
Birth:   {"online": true,  "timestamp": 1700000000000}   QoS 1, retained
Will:    {"online": false, "timestamp": 1700000000000}   QoS 1, retained
```

**Example** (NDEATH will registered at CONNECT, topic `spBv1.0/Plant1/NDEATH/Line2Gateway`)

```json
{ "metrics": [ {"name": "bdSeq", "datatype": 4, "long_value": 3} ] }
```

Minimal Protobuf bytes for this payload (optional metric timestamp omitted; real implementations usually include one):



```
12 0B                   field 2 (metrics), length 11
   0A 05 62 64 53 65 71   Metric.name = "bdSeq"
   20 04                  Metric.datatype = 4 (Int64)
   58 03                  Metric.long_value = 3
```

That is 13 bytes in total.

**Example** (NBIRTH, `seq 0`, same `bdSeq`)

```json
{
  "timestamp": 1700000001000,
  "seq": 0,
  "metrics": [
    {"name": "bdSeq", "datatype": 4, "long_value": 3},
    {"name": "Node Control/Rebirth", "datatype": 11, "boolean_value": false},
    {"name": "Uptime", "alias": 1, "datatype": 4, "long_value": 0}
  ]
}
```

**Example** (DDEATH, topic `spBv1.0/Plant1/DDEATH/Line2Gateway/PLC01`)

```json
{ "timestamp": 1700000060000, "seq": 7 }
```

**Example** (Host rebirth request)

```json
{
  "timestamp": 1700000070000,
  "metrics": [
    {"name": "Node Control/Rebirth", "datatype": 11, "boolean_value": true}
  ]
}
```

#### Session Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="sans-serif" font-size="11">
<title>Edge Node Session Timeline (svg_diagram)</title>
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Edge Node Session Timeline (svg_diagram)</text>
<line x1="30" y1="120" x2="750" y2="120" stroke="#333333" stroke-width="2" />
<circle cx="70" cy="120" r="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="160" cy="120" r="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="250" cy="120" r="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="340" cy="120" r="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="430" cy="120" r="8" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<circle cx="520" cy="120" r="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<circle cx="610" cy="120" r="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<circle cx="700" cy="120" r="8" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="70" y="98" text-anchor="middle" fill="#000000" font-weight="bold">CONNECT</text>
<text x="70" y="146" text-anchor="middle" fill="#000000">will bdSeq 3</text>
<text x="160" y="98" text-anchor="middle" fill="#000000" font-weight="bold">NBIRTH</text>
<text x="160" y="146" text-anchor="middle" fill="#000000">seq 0, bdSeq 3</text>
<text x="250" y="98" text-anchor="middle" fill="#000000" font-weight="bold">DBIRTH</text>
<text x="250" y="146" text-anchor="middle" fill="#000000">seq 1</text>
<text x="340" y="98" text-anchor="middle" fill="#000000" font-weight="bold">DDATA</text>
<text x="340" y="146" text-anchor="middle" fill="#000000">seq 2</text>
<text x="430" y="98" text-anchor="middle" fill="#000000" font-weight="bold">DDATA</text>
<text x="430" y="146" text-anchor="middle" fill="#000000">seq 5 (3, 4 missing)</text>
<text x="520" y="98" text-anchor="middle" fill="#000000" font-weight="bold">NCMD</text>
<text x="520" y="146" text-anchor="middle" fill="#000000">Rebirth = true</text>
<text x="610" y="98" text-anchor="middle" fill="#000000" font-weight="bold">NBIRTH</text>
<text x="610" y="146" text-anchor="middle" fill="#000000">seq 0, bdSeq 3</text>
<text x="700" y="98" text-anchor="middle" fill="#000000" font-weight="bold">NDEATH</text>
<text x="700" y="146" text-anchor="middle" fill="#000000">will, bdSeq 3</text>
<rect x="60" y="190" width="14" height="14" fill="#e3f2fd" stroke="#1565c0" />
<text x="80" y="201" fill="#000000">Edge Node publishes</text>
<rect x="220" y="190" width="14" height="14" fill="#ffe0b2" stroke="#ef6c00" />
<text x="240" y="201" fill="#000000">Host publishes</text>
<rect x="360" y="190" width="14" height="14" fill="#ffcdd2" stroke="#c62828" />
<text x="380" y="201" fill="#000000">Gap or death event</text>
<text x="390" y="232" text-anchor="middle" fill="#000000">Rebirth keeps bdSeq at 3 because the MQTT session did not change</text>
</svg>

---

### Timing and Scaling Considerations

#### Failure Detection Latency

The Host learns of a silent node failure only when the broker's Keep Alive logic fires. For MQTT Keep Alive $K$ seconds and network delay $\delta$:

$$T_{\text{NDEATH}} \le 1.5K + \delta$$

A clean TCP close or reset is noticed immediately. Choose $K$ below the shortest NAT or firewall idle timeout on the path, and balance detection speed against bandwidth on metered links.

#### Rebirth Storms

When a Host (or broker) returns after an outage, many nodes publish births at once. If $P$ nodes each publish birth data totaling $B$ bytes and the broker and Host can ingest $W$ bytes per second, the recovery time is approximately:

$$T_{\text{recovery}} \approx \frac{P \cdot B}{W}$$

**Example:** $P = 200$ nodes, $B = 150$ KB each, $W = 10$ MB/s gives about $30$ MB of births and roughly $3$ s of pure transfer time. Parsing, database writes and TLS overhead usually dominate in practice [Inference]. Mitigations include randomized reconnect back-off at the edge, birth payload compression, and narrower Host subscriptions.

#### Sizing Births

A birth carries names, types and initial values for every tag. Protobuf names cost roughly the name length plus 2 bytes of tag and length. Keeping names short and stable, using aliases in DATA messages, and modeling repeated equipment with templates keep births small, because tag definitions are declared once per type.

---

### Implementation Examples

API names below follow paho-mqtt 2.x and the Protobuf Python runtime. Verify them against your installed versions. The `sparkplug_b_pb2` module is generated from the `sparkplug_b.proto` file in Eclipse Tahu:

```bash
pip install protobuf paho-mqtt
protoc --python_out=. sparkplug_b.proto
```

#### Edge Node: Session, bdSeq, Primary Host Gating and Rebirth

```python
import json
import time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp

NS, GROUP, NODE, DEVICE = "spBv1.0", "Plant1", "Line2Gateway", "PLC01"
HOST_ID = "scada1"                      # primary host; set None to disable gating
INT32, INT64, BOOLEAN = 3, 4, 11

bd_seq = 0                              # value used by the CURRENT connection
seq = 0
born = False
last_state_ts = 0


def now_ms():
    return int(time.time() * 1000)


def topic(mtype, device=None):
    t = f"{NS}/{GROUP}/{mtype}/{NODE}"
    return f"{t}/{device}" if device else t


def next_seq():
    global seq
    s, seq = seq, (seq + 1) % 256
    return s


def metric(p, name, dtype, value, alias=None):
    m = p.metrics.add()
    if name:
        m.name = name
    if alias is not None:
        m.alias = alias
    m.timestamp = now_ms()
    m.datatype = dtype
    if dtype == INT32:
        m.int_value = value & 0xFFFFFFFF
    elif dtype == INT64:
        m.long_value = value & 0xFFFFFFFFFFFFFFFF
    elif dtype == BOOLEAN:
        m.boolean_value = value


def ndeath_bytes():
    p = sp.Payload()                    # NDEATH: bdSeq only, no seq
    metric(p, "bdSeq", INT64, bd_seq)
    return p.SerializeToString()


def publish_births(client):
    """Used for the first birth and for every rebirth (bdSeq is NOT changed)."""
    global seq, born
    seq = 0
    nb = sp.Payload()
    nb.timestamp = now_ms()
    nb.seq = next_seq()                 # always 0 for NBIRTH
    metric(nb, "bdSeq", INT64, bd_seq)
    metric(nb, "Node Control/Rebirth", BOOLEAN, False)
    client.publish(topic("NBIRTH"), nb.SerializeToString(), qos=0)

    db = sp.Payload()
    db.timestamp = now_ms()
    db.seq = next_seq()
    metric(db, "Motor/Speed", INT32, 210, alias=1)
    client.publish(topic("DBIRTH", DEVICE), db.SerializeToString(), qos=0)
    born = True


def graceful_death(client):
    """A normal DISCONNECT discards the will, so announce death ourselves."""
    global born
    client.publish(topic("NDEATH"), ndeath_bytes(), qos=1).wait_for_publish()
    born = False
    client.disconnect()


def on_connect(client, userdata, flags, reason_code, properties):
    global born
    if reason_code.is_failure:
        return
    born = False
    client.subscribe(topic("NCMD"), qos=0)
    client.subscribe(topic("DCMD", "+"), qos=0)
    if HOST_ID:
        client.subscribe(f"{NS}/STATE/{HOST_ID}", qos=1)   # wait for retained STATE
    else:
        publish_births(client)


def on_message(client, userdata, msg):
    global last_state_ts
    if msg.topic == f"{NS}/STATE/{HOST_ID}":
        state = json.loads(msg.payload)
        if state["timestamp"] < last_state_ts:
            return                                          # stale STATE, ignore
        last_state_ts = state["timestamp"]
        if state["online"] and not born:
            publish_births(client)
        elif not state["online"] and born:
            graceful_death(client)                          # primary host is gone
        return
    p = sp.Payload()
    p.ParseFromString(msg.payload)
    if msg.topic == topic("NCMD"):
        for m in p.metrics:
            if m.name == "Node Control/Rebirth" and m.boolean_value:
                publish_births(client)


def on_disconnect(client, userdata, flags, reason_code, properties):
    # Every new MQTT connection needs a new bdSeq and a matching will.
    global bd_seq
    bd_seq = (bd_seq + 1) % 256
    client.will_set(topic("NDEATH"), ndeath_bytes(), qos=1, retain=False)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=NODE,
                     protocol=mqtt.MQTTv311, clean_session=True)
client.on_connect = on_connect
client.on_message = on_message
client.on_disconnect = on_disconnect
client.will_set(topic("NDEATH"), ndeath_bytes(), qos=1, retain=False)

while True:                               # loop_forever also auto-reconnects on link loss
    client.connect("broker.plant.local", 1883, keepalive=30)
    client.loop_forever()                 # returns after graceful_death() disconnects
    time.sleep(5)                         # back-off before trying again
```

Whether the stored will is re-sent with updated contents on automatic reconnect depends on the client library version, so confirm it with a test (for example, kill the broker connection and inspect the NDEATH `bdSeq`). A deliberate edge-node design also bounds reconnect attempts and cycles through several configured servers.

#### Host: State Tracker with Reorder Buffer

```python
import time
from dataclasses import dataclass, field

REORDER_TIMEOUT = 3.0                     # seconds, configurable


@dataclass
class NodeState:
    online: bool = False
    bd_seq: int | None = None
    expected_seq: int = 0
    devices: dict = field(default_factory=dict)   # device_id -> online bool
    aliases: dict = field(default_factory=dict)   # device_id or None -> {alias: name}
    pending: dict = field(default_factory=dict)   # seq -> (mtype, device, payload)
    deadline: float | None = None


class StateTracker:
    def __init__(self, request_rebirth):
        self.nodes: dict[tuple, NodeState] = {}
        self.request_rebirth = request_rebirth    # callable(group, node)

    def handle(self, group, node, mtype, device, p):
        key = (group, node)
        st = self.nodes.setdefault(key, NodeState())

        if mtype == "NBIRTH":
            st.online = True
            st.bd_seq = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
            st.expected_seq = (p.seq + 1) % 256    # p.seq is 0
            st.devices.clear()                      # devices offline until DBIRTH
            st.pending.clear()
            st.deadline = None
            st.aliases = {None: {m.alias: m.name for m in p.metrics if m.alias}}
            return

        if mtype == "NDEATH":
            bd = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
            if st.bd_seq is None or bd == st.bd_seq:
                st.online = False                   # node and all devices stale
                for d in st.devices:
                    st.devices[d] = False
            return                                   # mismatch: stale will, ignore

        if not st.online:                            # data before any birth
            self.request_rebirth(group, node)
            return

        gap = (p.seq - st.expected_seq) % 256
        if gap == 0:
            self._process(key, st, mtype, device, p)
            self._drain(key, st)
        elif gap < 128:                              # something earlier is missing
            st.pending[p.seq] = (mtype, device, p)
            st.deadline = st.deadline or time.time() + REORDER_TIMEOUT
        # gap >= 128: late or duplicate, ignore

    def _drain(self, key, st):
        while st.expected_seq in st.pending:
            mtype, device, p = st.pending.pop(st.expected_seq)
            self._process(key, st, mtype, device, p)
        if not st.pending:
            st.deadline = None

    def _process(self, key, st, mtype, device, p):
        st.expected_seq = (st.expected_seq + 1) % 256
        if mtype == "DBIRTH":
            st.devices[device] = True
            st.aliases[device] = {m.alias: m.name for m in p.metrics if m.alias}
        elif mtype == "DDEATH":
            st.devices[device] = False               # mark device metrics stale
        else:                                        # NDATA or DDATA
            table = st.aliases.get(device, {})
            for m in p.metrics:
                name = m.name or table.get(m.alias)
                if name is None:                     # unknown metric: state is suspect
                    self.request_rebirth(*key)
                    return
                # ... update value, timestamp and quality in the tag store ...

    def check_timeouts(self):
        """Call periodically (for example every 500 ms)."""
        now = time.time()
        for key, st in self.nodes.items():
            if st.deadline and now >= st.deadline:
                st.pending.clear()
                st.deadline = None
                st.online = False                    # treat as suspect until rebirth
                self.request_rebirth(*key)
```

Wiring: parse `msg.topic` as `spBv1.0/{group}/{type}/{node}[/{device}]`, decode the Protobuf `Payload`, then call `tracker.handle(...)`. The rebirth callback publishes an NCMD like the one in the payload examples. A production Host also needs:

- signed-integer casting by declared datatype
- tag-store updates and quality marking on stale transitions
- per-node rebirth rate limiting (avoid storms)
- the STATE birth and will from the Host lifecycle section

#### Observing State with Mosquitto

```bash
# Watch Host availability (JSON is readable)
mosquitto_sub -h broker.plant.local -t 'spBv1.0/STATE/#' -v

# Simulate a Host: retained online message, plus an offline will that fires on kill -9
mosquitto_pub -h broker.plant.local -t 'spBv1.0/STATE/scada1' -q 1 -r \
  -m '{"online":true,"timestamp":1700000000000}' \
  --will-topic 'spBv1.0/STATE/scada1' \
  --will-payload '{"online":false,"timestamp":1700000000000}' \
  --will-qos 1 --will-retain -l

# Node and device traffic is binary Protobuf, so show topics and hex payloads
mosquitto_sub -h broker.plant.local -t 'spBv1.0/Plant1/#' -F '%t %x' -v
```

Flag and format-specifier spellings differ between Mosquitto releases, so confirm them with `--help`. Decode payloads with a Sparkplug-aware client (for example MQTT Explorer with a Sparkplug decoder or a Tahu-based tool).

#### Broker Settings Relevant to State Management

```conf
listener 1883

# Retained STATE survives a broker restart. See caution below.
persistence true
persistence_location /var/lib/mosquitto/

# Bound how long a dead link can go unnoticed
max_keepalive 120

# Sparkplug does not rely on offline queues
max_queued_messages 100
```

Option names follow Mosquitto 2.x documentation. **Caution:** a persisted retained `STATE online` can outlive a crashed broker while the Host is actually down. Design Hosts to republish STATE on every connect, and consider whether Edge Nodes should also apply their own timeouts [Inference].

---

### Testing and Observing Behavior

**Output**

A Host log during start, sequence gap, rebirth and power loss:



```
Plant1/Line2Gateway   NBIRTH   seq=0 bdSeq=3          node ONLINE
Plant1/Line2Gateway   DBIRTH   PLC01 seq=1            device ONLINE
Plant1/Line2Gateway   DDATA    PLC01 seq=2            Motor/Speed = 215
Plant1/Line2Gateway   DDATA    PLC01 seq=5            gap (expected 3), buffered, timer started
Plant1/Line2Gateway   reorder timeout -> NCMD Rebirth requested
Plant1/Line2Gateway   NBIRTH   seq=0 bdSeq=3          state refreshed
Plant1/Line2Gateway   NDEATH   bdSeq=3                node and devices STALE
```

| Test | Procedure | Expected result |
| --- | --- | --- |
| Normal birth | Start a node while the Host is online | NBIRTH (`seq 0`) then DBIRTH (`seq 1`) per device |
| Ungraceful death | `kill -9` the node or cut its network | NDEATH (matching `bdSeq`) within about $0.5K$ to $1.5K$ seconds, nodes and devices stale |
| Graceful shutdown | Stop the node through its exit path | Explicit NDEATH before DISCONNECT, no duplicate from the broker |
| Reconnect | Restore the link | `bdSeq` incremented, NBIRTH `seq 0` |
| Stale NDEATH | Restart the node quickly with the same ClientId | Old will's `bdSeq` ignored, node remains online |
| Rebirth | Send NCMD `Node Control/Rebirth = true` | Births republished, `bdSeq` unchanged, `seq` restarts at 0 |
| Sequence gap | Drop one DDATA with a test harness | Host waits for the reorder timeout, then requests rebirth |
| Unknown alias | Publish DDATA with an undeclared alias | Host requests rebirth |
| Device death | Disconnect the PLC behind the gateway | DDEATH, node still online, other devices unaffected |
| Primary host loss | Kill the Primary Host | Retained STATE offline, node publishes NDEATH and disconnects, buffers data |
| Primary host return | Restart the Host | STATE online with a newer timestamp, node reconnects and re-births |
| Late Host | Start a second Host after nodes are up | Host sees DATA without births and requests rebirth per node |
| ACL enforcement | Try to publish STATE or NCMD with an Edge Node credential | Publish denied |

Use the Sparkplug Technology Compatibility Kit (TCK) to check conformance of Edge Node and Host implementations before relying on them.

---

### Security and Safety Considerations

- **STATE spoofing:** a forged `STATE offline` makes Edge Nodes disconnect and stop publishing. A forged `online` can trick nodes into trusting a Host that is not recording. Restrict publish rights on `spBv1.0/STATE/#` to the Host credentials.
- **Rebirth abuse:** repeated NCMD rebirth requests cause load. Restrict NCMD/DCMD publishing to authorized Hosts and rate-limit rebirth requests per node.
- **Identity binding:** tie `edge_node_id` to the authenticated identity so one node cannot publish births or deaths on behalf of another.
- **Transport:** use TLS on every connection, with client certificates or strong credentials per node.
- **Command safety:** NCMD and DCMD can change physical outputs, so ACLs on command topics are safety controls as well as security controls.

---

### Best Practices

| Area | Recommendation |
| --- | --- |
| `bdSeq` | Increment on every new MQTT connection, and confirm the will is re-registered with the new value |
| `seq` | One counter per Edge Node, reset at every NBIRTH, wrap at 255 |
| Shutdown | Always publish NDEATH before a deliberate DISCONNECT |
| Births | Publish complete metric lists including types and initial values. Use aliases for frequently changing tags |
| Device faults | Publish DDEATH as soon as a device is unreachable, not only when the gateway dies |
| Host design | Never delete tags on death, mark them stale. Track `bdSeq`, `seq` and per-device state |
| Reorder timeout | Keep it short enough to recover quickly, long enough to tolerate normal broker reordering. Tune per deployment |
| Sessions | Use Clean Session true. State recovery relies on births, not queued messages |
| Keep Alive | Finite, and below the shortest NAT or firewall idle timeout on the path |
| Reconnect behavior | Randomize back-off so a fleet does not rebirth in lockstep |
| Redundancy | Configure multiple broker endpoints and a primary host, test failover regularly |
| Time | Synchronize clocks (NTP or PTP). Timestamps matter for STATE ordering and history, although sequencing does not depend on them |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reusing one `bdSeq` across reconnects | Hosts cannot distinguish stale from current NDEATH | Increment on every connection and re-register the will |
| Forgetting to publish NDEATH before DISCONNECT | Host keeps showing the node online | Explicit QoS 1 NDEATH, then disconnect |
| NBIRTH with `seq` other than 0 | Host flags a sequence error | Reset `seq` at every NBIRTH |
| Separate `seq` counters per device | Gap detection produces false alarms | One counter across node and devices |
| Publishing DATA before the birth | Hosts reject it or request rebirth | Births first, then DATA |
| DATA metrics missing from the birth | Unknown-alias rebirth loops | Declare every metric in the birth, rebirth when the set changes |
| Bumping `bdSeq` on rebirth | New NBIRTH no longer matches the session's will | Rebirth reuses the current `bdSeq` |
| Retained births or retained DATA | Stale state served to new subscribers | Only STATE is retained |
| Persistent sessions | Stale queued data confuses state | Clean Session true |
| Host ignoring `bdSeq` on NDEATH | Healthy restarted node marked offline | Compare to last NBIRTH's `bdSeq` |
| Marking only the node stale on NDEATH | Device values appear current | Mark all devices and metrics stale |
| Deleting tags on death | Trend and display configuration lost | Keep tags, mark stale |
| Mixed STATE formats (2.2 strings and 3.0 JSON) | Edge Nodes never see the host online | Use one convention, or run a translation layer |
| Different STATE timestamps in will and birth | Stale-message logic misbehaves | Use the same timestamp for both |
| No reorder timeout on the Host | Immediate rebirth storms on harmless reordering | Buffer briefly before requesting rebirth |
| No rate limit on rebirth requests | Load spikes and possible loops | Limit per node and back off |
| Duplicate `edge_node_id` | Session takeover loop and continuous flapping | Derive IDs from unique hardware identity |
| Keep Alive of 0 | Dead nodes never detected | Set a finite Keep Alive |
| Hand-written Protobuf encoders | Type and alias mistakes | Generate code from `sparkplug_b.proto` or use Tahu libraries |

---

**Key Points**

- Sparkplug state management replaces "is the TCP connection up?" with an explicit model: **birth certificates** declare tags and values, **death certificates** mark them stale, and **rebirth** repairs any inconsistency.
- Edge Nodes register an **NDEATH will** (QoS 1, `bdSeq` only) at CONNECT, publish **NBIRTH** (`seq 0`, `bdSeq`, `Node Control/Rebirth`, all metrics) and then **DBIRTH** per device.
- `seq` (0 to 255, one per Edge Node) detects loss and reordering. `bdSeq` pairs NDEATH with the NBIRTH of the same MQTT session, so stale wills are ignored.
- NDEATH makes the node and all devices stale. DDEATH makes one device stale. Tags are never deleted, only marked stale.
- A normal MQTT DISCONNECT discards the will, so Edge Nodes publish their own NDEATH before disconnecting.
- Hosts announce availability with a retained, QoS 1 **STATE** message (`spBv1.0/STATE/{host_id}`, JSON in Sparkplug 3.0) and an offline will. A primary-host node stops publishing and reconnects when the host is offline, and uses STATE timestamps to discard stale messages.
- **Rebirth** (`Node Control/Rebirth = true`) keeps the same `bdSeq`, resets `seq` to 0 and republishes every birth. Hosts use it for sequence gaps, unknown aliases, data without births and Host restarts.
- Failure detection latency for silent failures is at most $1.5K$ seconds plus network delay, and recovery after a mass reconnect scales as $P \cdot B / W$.
- Protect STATE and command topics with ACLs and TLS, bind node identity to credentials, and verify behavior against the specification version and the TCK.

**Conclusion**

Birth, death and state management are what make Sparkplug more than a topic convention. Because every recovery path ends in the same primitive, the Edge Node republishing its complete state, Hosts can tolerate QoS 0 delivery, restarts, broker failovers and late joins without retained data or persistent sessions. Correct implementation hinges on a few disciplines: a fresh `bdSeq` and will for every connection, a single `seq` counter that restarts at every birth, explicit NDEATH on shutdown, stale marking instead of deletion, and Hosts that verify order and request rebirth rather than guessing. Test these failure paths deliberately, and validate against the TCK, before relying on them in production.

**Related Topics**

- MQTT sessions, Last Will and Keep Alive behavior
- Sparkplug B payload structure: metrics, datatypes, properties and aliases
- Sparkplug Templates (user-defined types) and equipment modeling
- Sparkplug store-and-forward and historical data handling
- Sparkplug Technology Compatibility Kit (TCK) and conformance testing
- Eclipse Tahu reference implementations
- Primary Host redundancy, multi-broker topologies and Next Server failover
- Sparkplug-aware brokers, bridging and clustering
- Unified Namespace (UNS) architecture with Sparkplug
- MQTT topic ACL design and TLS for industrial brokers