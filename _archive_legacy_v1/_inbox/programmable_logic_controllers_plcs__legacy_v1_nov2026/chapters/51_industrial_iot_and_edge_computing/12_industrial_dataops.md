## Industrial DataOps


### Definition and Scope

**Industrial DataOps** is the set of practices, architecture patterns, and tooling used to **collect, contextualize, standardize, secure, and deliver operational technology (OT) data** from industrial assets (PLCs, drives, sensors, SCADA, historians) to the systems and people that consume it (MES, ERP, historians, cloud platforms, analytics, AI/ML). It adapts the IT discipline of DataOps (automated, versioned, monitored data pipelines) to the constraints of the plant floor: deterministic controllers, heterogeneous fieldbus and Ethernet protocols, limited controller resources, and strict cybersecurity zoning.

A **Programmable Logic Controller (PLC)** executes a cyclic scan (read inputs, execute logic, write outputs) and exposes its internal variables, called **tags**, through protocols such as OPC UA, EtherNet/IP, PROFINET/S7, Modbus TCP, and MQTT. Raw tags are typically named by programmers for control purposes (for example `DB10.DBD4` or `N7:0`) and carry no engineering units, asset relationships, or business meaning. Industrial DataOps closes that gap.

**Key Points**

- Industrial DataOps sits **between the control layer and the enterprise/cloud layer**, usually at the edge.
- It converts **tag-centric, point-to-point integrations** into **model-centric, publish/subscribe data flows**.
- Its goals are reusable data models, consistent naming, data quality, security, and operational visibility of the data pipelines themselves.
- It complements, and does not replace, PLC programming, SCADA, or historians.

### The Problem It Solves

Traditional OT integration grows organically. Each consumer (historian, MES, dashboard, cloud connector) opens its own connection to each PLC and maps tags manually.

| Traditional Point-to-Point Integration | Industrial DataOps |
| --- | --- |
| Each consumer polls the PLC directly | One connector reads once, many consumers subscribe |
| Connections scale as $N \times M$ (consumers × sources) | Connections scale as $N + M$ via a hub or broker |
| Tag names reflect programmer conventions | Names follow a governed asset model and namespace |
| No engineering units, quality, or context | Payloads carry units, timestamps, quality, and asset context |
| Scaling and calculations duplicated in every consumer | Transformations defined once, centrally |
| Changes in a PLC program break consumers silently | Data contracts and monitoring detect drift |
| Security configured per connection | Centralized authentication, TLS, and access control |
| Hard to replicate across sites | Templates and models deployed to many sites |

The connection-count argument is straightforward. With $N$ data sources and $M$ consumers, point-to-point integration requires up to $N \times M$ interfaces, while a hub-and-spoke or broker-centered design requires $N + M$. For example, 20 PLCs and 8 consumers need up to 160 point-to-point interfaces versus 28 hub-based connections.

### Core Capabilities

#### 1. Connect

Protocol drivers and subscriptions pull data from heterogeneous sources:

- OPC UA (client to the PLC's embedded server or to a gateway server)
- EtherNet/IP and CIP, Siemens S7 protocols, Modbus TCP/RTU
- MQTT (including Sparkplug B), REST/HTTP, SQL databases, files
- Legacy serial devices through protocol gateways

#### 2. Contextualize and Model

Raw tags are mapped into **asset models** composed of:

- **Templates** (for example, `FillerMachine`, `Pump`, `Tank`) that define the standard attributes, data types, and units
- **Instances** of those templates bound to real tags on specific PLCs
- **Hierarchy** that places each instance in a physical or logical structure, commonly **ISA-95** (Enterprise → Site → Area → Line → Cell)

**ISA-95** is the international standard for integrating enterprise and control systems. Its equipment hierarchy is widely reused for naming and organizing industrial data.

#### 3. Transform

Common transformations include:

- Scaling raw counts to engineering units
- Unit conversion (for example, °F to °C)
- Deadband and exception filtering
- State mapping (integer codes to named states)
- Derived metrics (OEE, rolling averages, rates of change)
- Aggregation and batching
- Schema conversion (flat tags to a nested JSON object)

#### 4. Govern and Secure

- Data contracts (schemas, versioning)
- Authentication, authorization, TLS, and certificate management
- Segmentation consistent with IEC 62443 zones and conduits
- Audit trails and change management for pipeline configuration

#### 5. Publish and Deliver

- Publish to an MQTT broker as a **Unified Namespace (UNS)**
- Write to historians, time-series databases, data lakes, and cloud services
- Expose REST/OPC UA interfaces for request/response consumers

#### 6. Observe

- Pipeline health: connection state, message rate, latency, backlog
- Data health: stale tags, bad-quality percentage, schema violations
- Alerting on anomalies in the data flow itself

### Reference Architecture

The architecture below shows a typical edge-centered deployment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 440" width="860" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="860" height="440" fill="#f8fafc" />
<text x="430" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Industrial DataOps Reference Architecture (svg_diagram)</text>
<rect x="20" y="50" width="170" height="340" rx="8" fill="#e2e8f0" stroke="#64748b" />
<text x="105" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Control Layer</text>
<rect x="35" y="90" width="140" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="105" y="113" text-anchor="middle" fill="#0f172a">PLC</text>
<text x="105" y="131" text-anchor="middle" font-size="11" fill="#334155">OPC UA / S7 / CIP</text>
<rect x="35" y="160" width="140" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="105" y="193" text-anchor="middle" fill="#0f172a">Drives and Sensors</text>
<rect x="35" y="230" width="140" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="105" y="263" text-anchor="middle" fill="#0f172a">Remote I/O</text>
<rect x="35" y="300" width="140" height="55" rx="6" fill="#ffffff" stroke="#475569" />
<text x="105" y="323" text-anchor="middle" fill="#0f172a">Legacy Device</text>
<text x="105" y="341" text-anchor="middle" font-size="11" fill="#334155">Modbus RTU/TCP</text>
<rect x="230" y="50" width="250" height="340" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="355" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Edge DataOps Layer</text>
<rect x="245" y="90" width="220" height="48" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="355" y="119" text-anchor="middle" fill="#0f172a">1. Connect (protocol drivers)</text>
<rect x="245" y="148" width="220" height="48" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="355" y="177" text-anchor="middle" fill="#0f172a">2. Contextualize (asset models)</text>
<rect x="245" y="206" width="220" height="48" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="355" y="235" text-anchor="middle" fill="#0f172a">3. Transform (scale, units, calc)</text>
<rect x="245" y="264" width="220" height="48" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="355" y="293" text-anchor="middle" fill="#0f172a">4. Govern (contracts, security)</text>
<rect x="245" y="322" width="220" height="48" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="355" y="351" text-anchor="middle" fill="#0f172a">5. Observe (quality, health)</text>
<rect x="520" y="50" width="130" height="340" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="585" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Hub</text>
<rect x="530" y="170" width="110" height="100" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="585" y="205" text-anchor="middle" fill="#0f172a">MQTT Broker</text>
<text x="585" y="225" text-anchor="middle" fill="#0f172a">Unified</text>
<text x="585" y="243" text-anchor="middle" fill="#0f172a">Namespace</text>
<rect x="690" y="50" width="150" height="340" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="765" y="72" text-anchor="middle" font-weight="bold" fill="#0f172a">Consumers</text>
<rect x="700" y="90" width="130" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="765" y="119" text-anchor="middle" fill="#0f172a">Historian</text>
<rect x="700" y="148" width="130" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="765" y="177" text-anchor="middle" fill="#0f172a">MES / ERP</text>
<rect x="700" y="206" width="130" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="765" y="235" text-anchor="middle" fill="#0f172a">Cloud / Lakehouse</text>
<rect x="700" y="264" width="130" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="765" y="293" text-anchor="middle" fill="#0f172a">ML / Analytics</text>
<rect x="700" y="322" width="130" height="48" rx="6" fill="#ffffff" stroke="#d97706" />
<text x="765" y="351" text-anchor="middle" fill="#0f172a">Dashboards</text>
<line x1="190" y1="220" x2="228" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="480" y1="220" x2="518" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="220" x2="688" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="430" y="420" text-anchor="middle" font-size="12" fill="#334155">Data flows from OT sources through modeling and transformation to a broker, then fans out to many consumers.</text>
</svg>

The same flow as a pipeline diagram:

```mermaid
flowchart LR
    subgraph OT["OT Zone (Levels 0-2)"]
        PLC1["PLC A (OPC UA)"]
        PLC2["PLC B (EtherNet/IP)"]
        PLC3["PLC C (S7)"]
    end
    subgraph EDGE["Edge DataOps Node"]
        CONN["Connectors"]
        MODEL["Asset Models and Templates"]
        XFORM["Transforms and Filters"]
        POLICY["Security and Contracts"]
        MON["Pipeline Monitoring"]
    end
    BROKER["MQTT Broker (UNS)"]
    subgraph IT["IT / Cloud Zone"]
        HIST["Historian"]
        MES["MES / ERP"]
        LAKE["Data Lake"]
        ML["ML Models"]
    end
    PLC1 --> CONN
    PLC2 --> CONN
    PLC3 --> CONN
    CONN --> MODEL --> XFORM --> POLICY --> BROKER
    CONN -.-> MON
    XFORM -.-> MON
    BROKER --> HIST
    BROKER --> MES
    BROKER --> LAKE
    BROKER --> ML
```

### Foundational Technologies

#### OPC UA

**OPC UA (Unified Architecture)** is a platform-independent, service-oriented standard (IEC 62541) for industrial data exchange. It provides an address space of typed nodes, built-in security (certificates, signing, encryption), data change subscriptions, and **information models** (including companion specifications) that give standardized semantics to machine data. Each value read carries a **StatusCode** (Good, Uncertain, Bad) and timestamps (source and server), which are valuable for data quality handling.

#### MQTT

**MQTT** is a lightweight publish/subscribe protocol running over TCP (typically with TLS). Clients publish messages to hierarchical **topics** on a **broker**, and other clients subscribe to topic filters. Relevant features:

- **QoS levels** 0, 1, 2 for delivery guarantees
- **Retained messages** that let new subscribers receive the last known value immediately
- **Last Will and Testament (LWT)** for signaling unexpected client disconnects
- Outbound-only connections from the plant, which simplifies firewall policy

#### Unified Namespace (UNS)

A **Unified Namespace** is an architectural pattern in which a central, event-driven hub (commonly an MQTT broker) holds the current state of the enterprise in a consistent, hierarchical topic structure. Producers publish to their location in the hierarchy, and consumers subscribe to what they need. Example topic structure based on ISA-95:

```text
enterprise/site/area/line/cell/asset/attribute-group
acme/dallas/packaging/line1/filler/state
acme/dallas/packaging/line1/filler/counts
acme/dallas/packaging/line1/filler/tank1/level
```

#### Sparkplug B

**Sparkplug B** is an Eclipse Foundation specification that defines an MQTT topic namespace, a Protobuf payload format, and a state-management protocol for industrial devices. Its topic format is:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

| Message Type | Purpose |
| --- | --- |
| NBIRTH / DBIRTH | Edge node or device announces its full metric list (names, types, current values) |
| NDEATH / DDEATH | Signals the node or device is offline (NDEATH is registered as the MQTT Will) |
| NDATA / DDATA | Report-by-exception changes to metrics |
| NCMD / DCMD | Commands to the node or device (for example, a rebirth request) |
| STATE | Primary host application online/offline status |

Sparkplug lifecycle sequence:

```mermaid
sequenceDiagram
    participant EN as Edge Node
    participant BR as MQTT Broker
    participant PH as Primary Host
    EN->>BR: CONNECT (with NDEATH as Will)
    EN->>BR: NBIRTH (all node metrics)
    EN->>BR: DBIRTH (all device metrics)
    BR->>PH: NBIRTH / DBIRTH
    loop Report by exception
        EN->>BR: NDATA / DDATA (changed metrics only)
        BR->>PH: NDATA / DDATA
    end
    PH->>BR: NCMD (Rebirth request)
    BR->>EN: NCMD
    EN->>BR: NBIRTH / DBIRTH (refresh)
    Note over EN,BR: Unexpected disconnect
    BR->>PH: NDEATH (Will delivered)
```

Details of STATE topics and some behaviors differ between Sparkplug specification versions, so verify against the version implemented by your tools.

### Data Modeling

#### From Tags to Models

PLC tag lists are flat and programmer-oriented. A model groups related tags into a self-describing object. Consider a packaging line filler with these raw PLC tags:

| Raw PLC Tag | Type | Meaning |
| --- | --- | --- |
| `Filler1.State` | INT | Machine state code (0=Idle, 1=Starting, 2=Running, 3=Held, 4=Faulted) |
| `Filler1.GoodCount` | DINT | Cumulative good packages |
| `Filler1.RejectCount` | DINT | Cumulative rejected packages |
| `Filler1.Tank1.Lvl_Raw` | INT | Analog level, raw counts 0–27648 |
| `Filler1.Speed_SP` | REAL | Speed setpoint in units per minute |

A **template** defines the contract. The example below is illustrative and vendor-neutral:

```json
{
  "template": "FillerMachine",
  "version": "1.2.0",
  "attributes": {
    "state":        { "type": "string", "enum": ["Idle", "Starting", "Running", "Held", "Faulted"] },
    "goodCount":    { "type": "integer", "unit": "count" },
    "rejectCount":  { "type": "integer", "unit": "count" },
    "tank1Level":   { "type": "number", "unit": "m", "range": [0, 5] },
    "speedSetpoint":{ "type": "number", "unit": "units/min" }
  }
}
```

An **instance** binds the template to physical tags and a location in the hierarchy:

```yaml
# Illustrative pipeline definition (not tied to a specific product)
instance: acme/dallas/packaging/line1/filler
template: FillerMachine@1.2.0
source:
  type: opcua
  endpoint: opc.tcp://192.168.10.20:4840
bindings:
  state:         { node: "ns=3;s=Filler1.State",         map: stateMap }
  goodCount:     { node: "ns=3;s=Filler1.GoodCount" }
  rejectCount:   { node: "ns=3;s=Filler1.RejectCount" }
  tank1Level:    { node: "ns=3;s=Filler1.Tank1.Lvl_Raw", transform: "raw / 27648 * 5.0", deadband: 0.02 }
  speedSetpoint: { node: "ns=3;s=Filler1.Speed_SP" }
publish:
  broker: mqtts://broker.plant.local:8883
  topic: acme/dallas/packaging/line1/filler
  qos: 1
  retain: true
```

#### Modeling in the PLC

Where possible, align PLC data structures with the model:

- Use **User-Defined Types (UDTs)** or Add-On Instructions/structured data blocks so a machine exposes one structured tag per asset rather than hundreds of loose tags.
- Keep units and ranges documented, and consider exposing engineering-unit values directly where scan-time cost is acceptable.
- Provide a **heartbeat** counter or toggling bit so the pipeline can detect a stalled controller (as distinct from a stalled network).
- Use consistent state enumerations across machine types.

The trade-off is between standardizing in the PLC (consistent but requires program changes and revalidation) and standardizing at the edge (no controller changes but mapping logic lives outside the control system). Many sites do both incrementally.

### Transformations and Data Quality

#### Linear Scaling

Analog inputs are often delivered as raw counts. A linear scaling from raw range to engineering range is:

$$y = \frac{x - x_{min}}{x_{max} - x_{min}} \times (EU_{max} - EU_{min}) + EU_{min}$$

where $x$ is the raw value, $[x_{min}, x_{max}]$ is the raw range, and $[EU_{min}, EU_{max}]$ is the engineering-unit range.

**Example**

A level transmitter is scaled 0–5 m and the analog module reports raw values 0–27648 (a common normalized range for Siemens analog modules). For $x = 20736$:

$$y = \frac{20736 - 0}{27648 - 0} \times (5 - 0) + 0 = 0.75 \times 5 = 3.75 \text{ m}$$

**Output**

```text
tank1Level = 3.75 (unit: m)
```

#### Deadband (Report by Exception)

To reduce traffic, publish only when the value changes by at least a threshold $\delta$:

$$\text{publish if } |x_t - x_{last}| \ge \delta$$

where $x_{last}$ is the last published value. Deadband should be chosen relative to sensor noise and process significance. Pair it with a periodic **heartbeat publish** so consumers can tell a stable value from a dead pipeline.

#### Derived Metrics: OEE

**Overall Equipment Effectiveness (OEE)** is a common derived KPI:

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance, and $Q$ is quality. Quality is computed from counters as:

$$Q = \frac{N_{good}}{N_{good} + N_{reject}}$$

**Example**

With $N_{good} = 980$, $N_{reject} = 20$, $A = 0.90$, $P = 0.95$:

$$Q = \frac{980}{1000} = 0.98, \quad OEE = 0.90 \times 0.95 \times 0.98 = 0.8379$$

**Output**

```text
OEE = 83.8 %
```

Calculating this once at the edge means every consumer sees the same definition.

#### Quality, Timestamps, and Buffering

- **Quality flag**: Carry the source status (Good, Uncertain, Bad) with each value rather than dropping or silently forwarding questionable data.
- **Source timestamp**: Prefer the timestamp assigned by the device or PLC over the time the edge node received the value, and keep both if possible. Synchronize clocks (NTP or PTP) across PLCs and edge nodes.
- **Store-and-forward**: Buffer data locally during network or broker outages and replay it in order, preserving original timestamps.
- **Stale detection**: Flag values whose source timestamp has not advanced within an expected interval.
- **Rollover handling**: Counters (for example, 16-bit INT or 32-bit DINT) wrap around. Derived rate calculations must handle rollover.

### Example Implementation

The following Python edge pipeline reads PLC tags through OPC UA subscriptions, scales and filters them, and publishes modeled JSON to an MQTT UNS topic. It is a teaching sketch and not production-hardened. Library APIs (notably `paho-mqtt` 2.x vs 1.x, and `asyncua` versions) differ, so verify against your installed versions.

```python
import asyncio
import json
import datetime as dt

from asyncua import Client
import paho.mqtt.client as mqtt

OPC_URL = "opc.tcp://192.168.10.20:4840"
BROKER_HOST = "broker.plant.local"
BROKER_PORT = 8883
BASE_TOPIC = "acme/dallas/packaging/line1/filler"

STATE_MAP = {0: "Idle", 1: "Starting", 2: "Running", 3: "Held", 4: "Faulted"}

# NodeId -> modeling rules (topic suffix, unit, transform, deadband)
TAGS = {
    "ns=3;s=Filler1.State": {
        "topic": "state", "unit": None,
        "transform": lambda v: STATE_MAP.get(int(v), "Unknown"), "deadband": None,
    },
    "ns=3;s=Filler1.Tank1.Lvl_Raw": {
        "topic": "tank1/level", "unit": "m",
        "transform": lambda v: round(float(v) / 27648.0 * 5.0, 3), "deadband": 0.02,
    },
    "ns=3;s=Filler1.GoodCount": {
        "topic": "counts/good", "unit": "count",
        "transform": lambda v: int(v), "deadband": None,
    },
}


class SubHandler:
    """Receives OPC UA data-change notifications and publishes modeled payloads."""

    def __init__(self, mq):
        self.mq = mq
        self.last_published = {}

    def datachange_notification(self, node, val, data):
        node_id = node.nodeid.to_string()
        rule = TAGS.get(node_id)
        if rule is None:
            return

        dv = data.monitored_item.Value
        good = dv.StatusCode.is_good()
        value = rule["transform"](val)

        # Deadband filter for numeric values (always publish state changes/non-numeric)
        last = self.last_published.get(node_id)
        if (rule["deadband"] is not None and isinstance(value, (int, float))
                and last is not None and abs(value - last) < rule["deadband"]):
            return
        self.last_published[node_id] = value

        ts = dv.SourceTimestamp or dt.datetime.now(dt.timezone.utc)
        payload = {
            "value": value,
            "unit": rule["unit"],
            "quality": "Good" if good else "Bad",
            "sourceTimestamp": ts.isoformat(),
            "model": "FillerMachine@1.2.0",
        }
        self.mq.publish(f"{BASE_TOPIC}/{rule['topic']}",
                        json.dumps(payload), qos=1, retain=True)


async def run_pipeline(mq):
    async with Client(url=OPC_URL) as client:
        handler = SubHandler(mq)
        sub = await client.create_subscription(500, handler)  # 500 ms publishing interval
        nodes = [client.get_node(nid) for nid in TAGS]
        await sub.subscribe_data_change(nodes)
        while True:
            await asyncio.sleep(5)
            await client.check_connection()  # raises if the session is lost


async def main():
    mq = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="edge-filler1")
    mq.tls_set()  # production: configure CA, client certificate, and key
    mq.will_set(f"{BASE_TOPIC}/status", json.dumps({"online": False}), qos=1, retain=True)
    mq.connect(BROKER_HOST, BROKER_PORT, keepalive=30)
    mq.loop_start()
    mq.publish(f"{BASE_TOPIC}/status", json.dumps({"online": True}), qos=1, retain=True)

    while True:  # reconnect loop for the OPC UA side
        try:
            await run_pipeline(mq)
        except Exception as exc:
            print(f"OPC UA connection issue: {exc!r}; retrying in 5 s")
            await asyncio.sleep(5)


if __name__ == "__main__":
    asyncio.run(main())
```

**Output**

Example message received by a subscriber on `acme/dallas/packaging/line1/filler/tank1/level`:

```json
{
  "value": 3.75,
  "unit": "m",
  "quality": "Good",
  "sourceTimestamp": "2026-11-17T08:42:15.310000+00:00",
  "model": "FillerMachine@1.2.0"
}
```

### Data Contracts and Governance

A **data contract** is a formal, versioned agreement describing the structure, semantics, and quality expectations of a data product. It lets producers (OT engineers) and consumers (IT, analytics) change independently without breaking each other.

An example JSON Schema for the level message:

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "TankLevelMessage",
  "type": "object",
  "required": ["value", "unit", "quality", "sourceTimestamp"],
  "properties": {
    "value": { "type": "number", "minimum": 0, "maximum": 5 },
    "unit": { "const": "m" },
    "quality": { "enum": ["Good", "Uncertain", "Bad"] },
    "sourceTimestamp": { "type": "string", "format": "date-time" }
  }
}
```

Governance practices:

- **Versioning**: Semantic versioning for templates (breaking change = major version).
- **Naming standards**: Enforced topic and attribute naming conventions (case, delimiters, ISA-95 levels).
- **Change control**: Store pipeline configuration in source control, review changes, and deploy through automated pipelines (GitOps-style).
- **Testing**: Validate transforms against recorded sample data and validate payloads against schemas before promotion to production.
- **Ownership**: Assign a data owner per asset model and document consumers.
- **Lineage**: Track which PLC tag feeds which model attribute and which downstream consumers depend on it.

### Security and Network Design

Industrial DataOps crosses zone boundaries, so security design is central.

**Key Points**

- Align with **IEC 62443** concepts of zones and conduits, and with the Purdue/ISA-95 layered model.
- Prefer **outbound-only connections** from the OT network to a broker in a DMZ or IT zone, which avoids opening inbound firewall ports into the control network.
- Use **TLS** for MQTT and OPC UA security modes (Sign or SignAndEncrypt) with managed certificates. Avoid anonymous access and security mode None in production.
- Apply **least privilege** at the broker: per-client credentials and topic-level ACLs (for example, an edge node may publish only under its own namespace branch).
- Keep **write paths** (commands to PLCs) separate and tightly controlled. Many deployments are read-only by design.
- Harden and patch edge nodes, and monitor them like any other control-network asset.
- Where required by risk assessment, use data diodes or unidirectional gateways for one-way transfer.

| Concern | Mitigation |
| --- | --- |
| Unauthorized broker access | Client certificates or credentials, topic ACLs |
| Data tampering in transit | TLS, signed payloads where needed |
| PLC overload from polling | Subscriptions, shared connector, tuned intervals |
| Credential sprawl | Central secrets management, rotation |
| Unauthorized commands | Separate command namespace, role-based authorization, audit logging |

### Impact on PLCs

Industrial DataOps should not degrade control performance. Practical considerations:

- **Read once, share many**: A single connector reading a tag avoids multiple clients each polling the same controller.
- **Subscriptions over polling**: OPC UA subscriptions with sampling and publishing intervals matched to process dynamics typically reduce load compared with tight polling loops. [Inference] Large numbers of monitored items on a PLC-embedded OPC UA server can raise controller CPU and communication load. Test on the target model and firmware.
- **Connection limits**: Controllers have finite communication resources and session limits. Plan connections accordingly.
- **Scan-time awareness**: Do not move data-shaping logic into the PLC program if it risks scan-time increases. Heavy transformation belongs on the edge.
- **Access to data**: Some controllers require specific settings (for example, enabling external access to optimized or symbolic data) for tags to be browsable, and behavior varies by vendor, model, and firmware.
- **Consistency**: Multi-tag values read at different instants may be inconsistent. If atomicity matters, group related values in a structure the PLC updates in one scan, or add a sequence number.

### Bandwidth Estimation

A first-order estimate of raw traffic:

$$B \approx N_{tags} \times f \times S_{msg}$$

where $N_{tags}$ is the number of tags, $f$ is the update rate in messages per second, and $S_{msg}$ is the payload size in bytes. For 2,000 tags at 1 Hz with 100-byte payloads:

$$B \approx 2000 \times 1 \times 100 = 200{,}000 \text{ B/s} \approx 1.6 \text{ Mbit/s}$$

This ignores MQTT, TLS, and TCP overhead. Report-by-exception, deadbands, and batching reduce traffic, and actual savings depend on process dynamics.

### Observability of the Data Pipeline

Treat the pipeline itself as a monitored system:

| Metric | Why It Matters |
| --- | --- |
| Connector state (connected/reconnecting) | Detects PLC or network loss |
| Messages per second in/out | Detects stalls or floods |
| End-to-end latency (source timestamp to broker receipt) | Detects clock issues and congestion |
| Bad-quality tag percentage | Detects sensor or driver faults |
| Stale tag count | Detects frozen values |
| Schema validation failures | Detects contract violations |
| Buffer depth (store-and-forward) | Detects prolonged outages |
| Broker client count and queue depth | Detects capacity problems |

Alert on trends as well as hard failures, and route alerts to both OT and IT on-call teams.

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Values stuck at last known value | Connector lost session but did not flag quality | Enforce quality propagation and stale detection |
| Duplicate or out-of-order data after outage | Replay without preserving timestamps or order | Store-and-forward with source timestamps and sequence numbers |
| Spikes at counter wrap | Rollover not handled in rate calculation | Detect negative deltas and apply modulo arithmetic |
| Consumers break after PLC program change | Tag renamed or moved | Decouple via models and bindings, use contracts and CI tests |
| High PLC CPU or communication load | Too many clients or tight polling | Consolidate connectors, increase intervals, use subscriptions |
| Wrong engineering values | Mismatched raw range or scaling | Verify analog module configuration and scaling formula against commissioning documents |
| Late data in dashboards | Clock drift between devices | Implement NTP/PTP, compare source and arrival timestamps |
| Birth/death storms in Sparkplug | Unstable network or duplicate client IDs | Fix connectivity, ensure unique client IDs and appropriate keepalive |

### Implementation Roadmap

1. **Identify use cases**: Choose a concrete value driver (for example, OEE reporting, predictive maintenance, energy monitoring).
2. **Inventory sources**: List PLCs, protocols, firmware, available tags, and OPC UA support.
3. **Define the namespace and models**: Agree on the ISA-95-based hierarchy, naming, templates, units, and state enumerations.
4. **Design the network and security architecture**: Zones, conduits, broker placement, certificate management.
5. **Pilot on one line**: Deploy an edge node, build models for one machine type, publish to a broker.
6. **Validate**: Compare published values against HMI/SCADA, test failure scenarios (PLC power loss, network cut, broker restart).
7. **Add consumers**: Historian, MES, analytics, each subscribing rather than connecting directly to PLCs.
8. **Operationalize**: Monitoring, backups, version control, documented runbooks, and change management.
9. **Scale**: Reuse templates across lines and sites, and centralize governance with local autonomy.

### Tooling Landscape

The market includes dedicated Industrial DataOps platforms (for example, HighByte Intelligence Hub, Litmus Edge), SCADA/IIoT platforms with MQTT modules (for example, Inductive Automation Ignition with Sparkplug modules), open tools (Node-RED, Telegraf, Eclipse Mosquitto, EMQX), commercial brokers (HiveMQ), cloud-native offerings (for example, AWS IoT SiteWise, Azure IoT Operations), and vendor edge platforms (for example, Siemens Industrial Edge). Features, licensing, and supported protocols change frequently, so verify current capabilities in vendor documentation before selection.

Selection criteria:

- Protocol coverage for your PLC fleet
- Modeling and templating capabilities
- Support for Sparkplug B, OPC UA, and MQTT
- Store-and-forward and high availability
- Security features and audit
- Deployment options (container, gateway, VM) and fleet management
- Integration with existing historians and cloud services
- Licensing and total cost of ownership

### Maturity Progression

| Level | Characteristics |
| --- | --- |
| 1. Ad hoc | Point-to-point tag mappings, per-project scripts |
| 2. Centralized collection | Single historian or gateway, limited context |
| 3. Modeled and contextualized | Templates, ISA-95 hierarchy, standard units |
| 4. Governed UNS | Data contracts, versioning, security policies, monitored pipelines |
| 5. Enterprise-scale reuse | Models deployed across sites, automated CI/CD, closed-loop analytics |

**Conclusion**

Industrial DataOps turns raw, controller-centric PLC tags into governed, contextualized, reusable data products. It does this by combining protocol connectivity (OPC UA, MQTT, Sparkplug B), asset modeling (ISA-95 and templates), edge transformation, a publish/subscribe backbone such as a Unified Namespace, and the operational disciplines of versioning, testing, security, and monitoring. Done well, it protects PLC performance, decouples consumers from control code changes, and makes it practical to scale analytics and integration across many assets and sites.

**Next Steps**

- Practice by building a small pipeline: a PLC simulator or OPC UA server, an MQTT broker, and a transform that publishes a modeled payload.
- Define an ISA-95-based namespace and template set for one machine type in your environment.
- Add schema validation and pipeline monitoring to the prototype.

**Related Topics**

- Unified Namespace design patterns and topic governance
- OPC UA information models and companion specifications
- Sparkplug B implementation details (birth/death handling, primary host)
- MQTT broker clustering, high availability, and bridging
- ISA-95 and ISA-88 models for equipment and batch hierarchies
- IEC 62443 zones, conduits, and secure remote access
- Time-series databases and industrial historians
- Edge container orchestration and fleet management
- Data contracts, schema registries, and GitOps for OT pipelines
- Machine learning at the edge and MLOps for industrial data
- OEE and KPI calculation standards (for example, ISO 22400)