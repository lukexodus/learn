## Gateways and Protocol Translation


### Introduction and Scope

A **gateway** is a network node or software component that connects two or more systems that use different protocols, data models, or security domains, and translates between them. In Cyber-Physical Systems (CPS) and Industry 4.0 architectures, gateways bridge the gap between decades-old fieldbus and PLC protocols (Modbus, PROFINET, EtherNet/IP, S7) and modern IT/cloud-facing protocols (OPC UA, MQTT, HTTP/REST, AMQP).

**Protocol translation** is the process of converting messages from one protocol into another. It operates at several levels, and a gateway that translates only the *syntax* (byte layouts, encodings) without handling the *semantics* (units, quality, state meaning, timestamps) produces data that is parseable but unreliable.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent, service-oriented architecture with a built-in information-modeling framework and security model. A server exposes an *address space* of typed nodes; clients browse, read, write, subscribe, and call methods. OPC UA is the most common *target* model for industrial gateways because it carries typed structure, units, quality (`StatusCode`), and source timestamps.

**Refresher: MQTT and Sparkplug B.** MQTT is a lightweight publish/subscribe transport that carries opaque payloads through a broker. Sparkplug B (Eclipse Sparkplug) adds a topic namespace, a Protocol Buffers payload with typed metrics, and birth/death certificates for state management on top of MQTT.

This topic covers gateway roles and taxonomy, architecture, translation levels, polling-versus-subscription impedance mismatches, mapping design, worked implementations, security, resilience, performance, deployment, and testing.

**Key Points**

- A gateway is a *semantic* component, not just a protocol converter. Its hardest job is preserving meaning (units, quality, timestamps, state) across the translation.
- Protocols differ in **interaction pattern** (poll vs. subscribe vs. publish), **data richness** (raw registers vs. typed objects), and **security** (none vs. certificate-based). The gateway must reconcile all three.
- The gateway is a **trust boundary** and a **single point of failure** unless designed otherwise. Treat it as critical infrastructure.
- Declarative, versioned mapping configuration is preferable to translation logic buried in code.
- Gateways should expose bad quality as bad quality. Mapping a communication failure to the number zero corrupts downstream analytics.

---

### Gateway Taxonomy

| Gateway type | What it connects | Typical example |
| --- | --- | --- |
| **Protocol gateway** | Two protocols at the transport/application level | Modbus TCP to OPC UA; PROFINET to MQTT |
| **Protocol converter (hardware)** | Fieldbus to Ethernet in a DIN-rail device | Serial RS-485 Modbus RTU to Modbus TCP |
| **Edge gateway** | Many field protocols to IT/cloud, with local logic | Industrial PC running a connectivity runtime, local buffering, and a cloud uplink |
| **Semantic / information-model gateway** | Source data to a standardized model | MTConnect agent data re-exposed under an OPC UA companion specification |
| **Aggregating server** | Many OPC UA servers into one endpoint | One address space presenting dozens of machines |
| **API gateway** | HTTP/REST clients to backend services | Authentication, rate limiting, and routing for a REST/AAS API |
| **Security gateway / data diode** | Zones with different trust levels | One-way transfer from OT to IT; TLS-terminating proxy |
| **Cloud gateway / IoT hub** | Edge devices to a cloud platform | Edge MQTT/AMQP/HTTPS uplink with device identity and twins |
| **Brokered bridge** | Two message brokers | MQTT broker bridge replicating a topic subtree to a central broker |

A real deployment often chains several: field device → protocol gateway → edge gateway (OPC UA server) → MQTT/Sparkplug bridge → cloud ingestion.

---

### Why Translation Is Hard

#### Mismatches Between Protocol Families

| Dimension | Classic fieldbus / PLC (for example Modbus) | OPC UA | MQTT / Sparkplug B |
| --- | --- | --- | --- |
| **Interaction pattern** | Master polls slaves (request/response) | Client-server with subscriptions; PubSub option | Publish/subscribe via broker |
| **Addressing** | Numeric register or address | Node identifiers in a browsable graph | Topic strings |
| **Data typing** | Raw 16-bit registers; meaning by convention | Rich type system, structures, enumerations | Opaque (MQTT); typed metrics (Sparkplug) |
| **Units and ranges** | Documented externally | `EngineeringUnits`, `EURange` properties | Metric properties (Sparkplug); otherwise convention |
| **Quality** | Usually none | `StatusCode` per value | Sparkplug `is_null`, birth/death state; otherwise none |
| **Timestamps** | Usually none (assigned at read time) | Source and server timestamps | Per-metric timestamp (Sparkplug) |
| **Discovery** | None; documentation required | Browse and `GetEndpoints` | Sparkplug birth certificates; otherwise none |
| **Security** | Typically none | Certificates, signing, encryption, user auth | TLS, username/password, ACLs on broker |
| **Commands** | Writes to registers | Methods and writes | Command topics (`NCMD`/`DCMD` in Sparkplug) |

#### Levels of Translation

```mermaid
flowchart TD
    A["Transport: TCP, serial, UDP"] --> B["Encoding: binary registers, UA binary, Protobuf, JSON"]
    B --> C["Addressing: register, NodeId, topic"]
    C --> D["Data typing: scaling, byte order, enumerations"]
    D --> E["Semantics: units, quality, timestamps, state meaning"]
    E --> F["Behavior: commands, state machines, alarms"]
```

| Level | Translation task | Common error |
| --- | --- | --- |
| Transport | Open sockets, handle serial framing | Timeouts, half-open connections |
| Encoding | Decode bytes into values | Wrong byte or word order |
| Addressing | Map register or tag to a node or topic | Off-by-one register addresses |
| Data typing | Apply scaling, convert types | Integer overflow, wrong signedness, lost precision |
| Semantics | Attach units, quality, source time | Missing units; stale values marked Good |
| Behavior | Translate commands and alarms | A "reset" with different effects on each side |

---

### Gateway Architecture

#### Reference Architecture

(svg_diagram) The following diagram shows a typical edge gateway with southbound drivers, a normalization core, and northbound publishers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Edge Gateway Reference Architecture (svg_diagram)</title>
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Edge Gateway Reference Architecture (svg_diagram)</text>

<text x="110" y="62" text-anchor="middle" font-weight="bold" fill="`#111111`">Southbound</text>

<text x="450" y="62" text-anchor="middle" font-weight="bold" fill="`#111111`">Gateway core</text>

<text x="790" y="62" text-anchor="middle" font-weight="bold" fill="`#111111`">Northbound</text>

<rect x="20" y="75" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="105" text-anchor="middle" fill="#111111">Modbus RTU / TCP</text>
<rect x="20" y="140" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="170" text-anchor="middle" fill="#111111">S7 / EtherNet/IP</text>
<rect x="20" y="205" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="235" text-anchor="middle" fill="#111111">OPC UA servers</text>
<rect x="20" y="270" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="300" text-anchor="middle" fill="#111111">MTConnect agents</text>
<rect x="20" y="335" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="365" text-anchor="middle" fill="#111111">Serial / digital I/O</text>
<rect x="250" y="75" width="400" height="55" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="450" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Protocol drivers</text>
<text x="450" y="116" text-anchor="middle" fill="#111111">connection management, polling or subscription, decoding</text>
<rect x="250" y="145" width="400" height="55" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="450" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Normalization and mapping engine</text>
<text x="450" y="186" text-anchor="middle" fill="#111111">scaling, units, enumerations, quality, timestamps</text>
<rect x="250" y="215" width="400" height="55" rx="8" fill="#f3e8f7" stroke="#6c3483" />
<text x="450" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Canonical model and tag registry</text>
<text x="450" y="256" text-anchor="middle" fill="#111111">versioned types, semantic identifiers</text>
<rect x="250" y="285" width="400" height="55" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="450" y="308" text-anchor="middle" font-weight="bold" fill="#111111">Store-and-forward buffer</text>
<text x="450" y="326" text-anchor="middle" fill="#111111">bounded queue, disk spill, replay</text>
<rect x="250" y="355" width="400" height="55" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="450" y="378" text-anchor="middle" font-weight="bold" fill="#111111">Security, configuration, and observability</text>
<text x="450" y="396" text-anchor="middle" fill="#111111">certificates, ACLs, health metrics, logs</text>
<rect x="700" y="75" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="790" y="105" text-anchor="middle" fill="#111111">OPC UA server</text>
<rect x="700" y="140" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="790" y="170" text-anchor="middle" fill="#111111">MQTT / Sparkplug B</text>
<rect x="700" y="205" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="790" y="235" text-anchor="middle" fill="#111111">REST / AAS API</text>
<rect x="700" y="270" width="180" height="50" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="790" y="300" text-anchor="middle" fill="#111111">AMQP / Kafka / cloud hub</text>
<line x1="200" y1="100" x2="248" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="200" y1="165" x2="248" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="200" y1="230" x2="248" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="650" y1="172" x2="698" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="650" y1="172" x2="698" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="650" y1="190" x2="698" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />
<line x1="650" y1="200" x2="698" y2="295" stroke="#333333" stroke-width="2" marker-end="url(#gw1)" />

<text x="450" y="450" text-anchor="middle" fill="`#333333`">Drivers feed a normalization core; publishers read from the canonical model and buffer.</text>

<text x="450" y="470" text-anchor="middle" fill="`#333333`">Southbound = toward the machines. Northbound = toward IT, cloud, and applications.</text>

</svg>

#### Components

| Component | Responsibility |
| --- | --- |
| **Southbound drivers** | Maintain connections to devices; poll or subscribe; decode raw values |
| **Normalization core** | Apply scaling, byte-order correction, unit conversion, enumeration mapping, quality and timestamp assignment |
| **Canonical model / tag registry** | Defines the target types and identifiers; stores the mapping between source and target |
| **Northbound publishers** | Expose data through OPC UA, MQTT/Sparkplug, REST, or other interfaces |
| **Store-and-forward buffer** | Holds data during northbound outages and replays it on recovery |
| **Command path** | Validates and routes writes and method calls southbound (disabled by default) |
| **Security services** | Certificate stores, credentials, access control, audit logging |
| **Management and observability** | Configuration deployment, health metrics, structured logs, diagnostics |

#### Data Flow

```mermaid
sequenceDiagram
    participant D as Field device (Modbus)
    participant G as Gateway
    participant U as OPC UA client
    participant M as MQTT broker
    loop Every poll cycle
        G->>D: Read holding registers
        D-->>G: Raw 16-bit registers
        G->>G: Decode, scale, attach unit, set quality and timestamp
        G->>G: Update canonical value cache
    end
    U->>G: CreateMonitoredItems on mapped nodes
    G-->>U: DataChange notifications (value, status, source time)
    G->>M: Publish metric payload (retained state, QoS 1)
    U->>G: Write to a mapped node
    G->>G: Authorize, validate range, apply inverse scaling
    G->>D: Write register
    D-->>G: Acknowledge
```

---

### Translation Patterns

| Pattern | Description | Typical use |
| --- | --- | --- |
| **Poll-to-subscribe** | Gateway polls a request/response device and exposes changes to subscribers | Modbus device exposed as OPC UA nodes |
| **Subscribe-to-publish** | Gateway subscribes to an OPC UA server and publishes to MQTT | Plant data to cloud or Unified Namespace |
| **Publish-to-address-space** | Gateway consumes MQTT topics and materializes OPC UA nodes | Sensors that only speak MQTT feeding SCADA |
| **Request-to-event** | Gateway converts a REST call into an OPC UA method call or a device write | Web portal triggering a machine action |
| **Aggregation** | Many servers presented as one namespace | One endpoint for a line or site |
| **Tunneling** | Transport is wrapped, content unchanged | OPC UA over a TLS-protected VPN link |
| **Bridging brokers** | Subtree replication between brokers | Site broker to enterprise broker |
| **Fan-out** | One source feeds several northbound targets | Same value to OPC UA, MQTT, and a historian |

**Interaction-style impedance.** Polling samples *state at instants*, while subscriptions deliver *changes*. If a gateway polls a device every $T_{poll}$ and the device value changes faster, the gateway sees aliasing. Conversely, converting a change stream into a polled interface requires the gateway to hold the last known value and its timestamp.

---

### Data Normalization

#### Register Decoding and Scaling

Fieldbus devices such as Modbus expose 16-bit registers. Values wider than 16 bits span several registers, and **word and byte order** vary by vendor.

| Layout | Registers | Word/byte order name (common informal terms) |
| --- | --- | --- |
| Big-endian bytes, high word first | `AB CD` | "Big-endian" |
| Big-endian bytes, low word first | `CD AB` | "Word-swapped" |
| Little-endian bytes, high word first | `BA DC` | "Byte-swapped" |
| Little-endian bytes, low word first | `DC BA` | "Little-endian" |

Naming differs between vendors, so always verify with a known test value from the device documentation.

A raw integer $r$ is converted to an engineering value $x$ by a linear transform:

$$x = s \cdot r + o$$

where $s$ is the scale and $o$ is the offset. For a 4–20 mA analog input digitized into a 12-bit count with range $[L, H]$ engineering units, and raw counts $r_{min}$ at 4 mA and $r_{max}$ at 20 mA:

$$x = L + \frac{r - r_{min}}{r_{max} - r_{min}}\,(H - L)$$

For writes, the inverse transform applies, with clamping to the permitted range:

$$r = \operatorname{clamp}\left(\frac{x - o}{s},\; r_{lo},\; r_{hi}\right)$$

A reading far below $r_{min}$ (for example under 3.6 mA) usually indicates a broken loop. The gateway should map this to a Bad status rather than to a large negative engineering value. Exact thresholds depend on the device (NAMUR NE43 describes a common convention, [Unverified] verify against your device documentation).

**Key Points**

- Document byte and word order per device model in the mapping file.
- Integer width and signedness (`INT16` vs. `UINT16`) determine overflow behavior. A temperature of -5 °C stored as a `UINT16` appears as 65531.
- Floating-point values assembled from two registers can be `NaN` or infinite when decoded with the wrong order. Check for non-finite values.

#### Quality and Timestamp Mapping

| Source condition | OPC UA `StatusCode` | MQTT / Sparkplug B | Notes |
| --- | --- | --- | --- |
| Value read successfully | `Good` | Metric with value and timestamp | Use acquisition time as the source timestamp |
| Device not responding | `BadNoCommunication` or `BadCommunicationError` | Metric with `is_null = true` or DDEATH | Never substitute zero |
| Value outside sensor range | `UncertainSensorNotAccurate` / `BadOutOfRange` [Unverified] exact code choice is a design decision | Quality property if modeled | Preserve the raw value in a diagnostic field if useful |
| Value is stale (not refreshed within a deadline) | `UncertainLastUsableValue` | Stale flag in payload or property | Define the staleness deadline per tag |
| Gateway just started, no data yet | `BadWaitingForInitialData` | Metric omitted until first read | Avoid publishing defaults |
| Device in simulation or manual override | `Uncertain` plus a diagnostic variable | Property flag | Needs explicit device support |

**Timestamp strategy.** Prefer, in order: (1) a timestamp supplied by the device or controller at acquisition, (2) the gateway time at the moment the response was received (minus half the measured round-trip time if precision matters), (3) server publish time as a last resort. Record which source was used. Synchronize gateway and controller clocks with NTP or PTP.

#### Unit and Enumeration Mapping

- Normalize all numeric tags to one canonical unit per quantity (for example °C, bar, mm) at the gateway, and publish the unit identifier alongside the value.
- Map vendor enumerations through an explicit lookup table. Define a policy for unknown values (quarantine, map to an "Unknown" member, or reject) and log each occurrence.
- Use standard identifiers (OPC UA `EngineeringUnits` with UNECE codes, QUDT IRIs, ECLASS IRDIs) so consumers can resolve meaning without reading the gateway configuration.

---

### Declarative Mapping Configuration

Keep mapping data outside code, version it, and review it as a controlled artifact.

**Example** (YAML mapping for a Modbus device exposed through OPC UA and MQTT)

```yaml
gateway:
  id: gw-cell-07
  mappingVersion: 2.1.0

devices:
  - id: press01
    protocol: modbus-tcp
    host: 192.168.20.11
    port: 502
    unitId: 1
    pollIntervalMs: 500
    timeoutMs: 800
    retries: 2
    tags:
      - name: Temperature
        register: { type: holding, address: 100, count: 1, dataType: int16 }
        scale: 0.1
        offset: 0
        unit: { code: CEL, qudt: "http://qudt.org/vocab/unit/DEG_C" }
        range: [-20.0, 200.0]
        deadband: { type: absolute, value: 0.2 }
        staleAfterMs: 3000
      - name: PartCount
        register: { type: holding, address: 102, count: 2, dataType: uint32,
                    wordOrder: low-word-first }
        unit: { code: C62 }     # "one" (dimensionless count)
      - name: State
        register: { type: holding, address: 110, count: 1, dataType: uint16 }
        enum:
          0: Idle
          1: Running
          2: Fault
        unknownValuePolicy: quarantine
      - name: SetpointTemperature
        register: { type: holding, address: 120, count: 1, dataType: int16 }
        scale: 0.1
        unit: { code: CEL }
        access: write
        writeLimits: [20.0, 180.0]
        writeRole: ProcessEngineer

publishers:
  opcua:
    endpoint: opc.tcp://0.0.0.0:4840/gateway
    namespaceUri: "http://example.com/UA/Gateway/"
    securityPolicies: [Basic256Sha256_SignAndEncrypt]
    anonymousAccess: false
  mqtt:
    broker: ssl://broker.site.example.com:8883
    topicRoot: example/siteA/area1/line2/press01
    qos: 1
    retain: true
    payloadFormat: json
```

Mapping files should be schema-validated at load time. A gateway that loads an invalid mapping should refuse to start (or keep running with the previous valid version) and report the error.

---

### Worked Example 1: Modbus TCP to OPC UA Gateway (Python)

This sketch polls a Modbus device, decodes and scales registers, assigns quality and source timestamps, and serves the result through an OPC UA server. It uses `pymodbus` and `asyncua`. **API names differ between library releases**, so verify them against the versions you install. For brevity it exposes read-only values, and it is **not** production-ready.

**Example**

```python
import asyncio
import struct
from datetime import datetime, timezone

from asyncua import Server, ua
from pymodbus.client import AsyncModbusTcpClient

MODBUS_HOST, MODBUS_PORT, UNIT = "192.168.20.11", 502, 1
NS_URI = "http://example.com/UA/Gateway/"
POLL_S = 0.5

# Tag definitions (loaded from a mapping file in real systems)
TAGS = {
    "Temperature": {"addr": 100, "count": 1, "kind": "int16",  "scale": 0.1, "range": (-20.0, 200.0)},
    "PartCount":   {"addr": 102, "count": 2, "kind": "uint32", "scale": 1,   "range": None},
}


def decode(regs, kind):
    if kind == "int16":
        return struct.unpack(">h", struct.pack(">H", regs[0]))[0]
    if kind == "uint32":  # low word first in this device
        return (regs[1] << 16) | regs[0]
    raise ValueError(kind)


def make_dv(value, status, ts):
    variant = ua.Variant(value, ua.VariantType.Double) if value is not None \
        else ua.Variant(None, ua.VariantType.Double)
    return ua.DataValue(variant, StatusCode_=ua.StatusCode(status), SourceTimestamp=ts)


async def poll_loop(nodes):
    client = AsyncModbusTcpClient(MODBUS_HOST, port=MODBUS_PORT, timeout=1)
    while True:
        ts = datetime.now(timezone.utc)
        try:
            if not client.connected:
                await client.connect()
            for name, t in TAGS.items():
                rr = await client.read_holding_registers(
                    t["addr"], count=t["count"], slave=UNIT)  # keyword differs by release
                if rr.isError():
                    await nodes[name].write_value(
                        make_dv(None, ua.StatusCodes.BadCommunicationError, ts))
                    continue
                raw = decode(rr.registers, t["kind"])
                value = raw * t["scale"]
                lo_hi = t["range"]
                if lo_hi and not (lo_hi[0] <= value <= lo_hi[1]):
                    status = ua.StatusCodes.UncertainSensorNotAccurate
                else:
                    status = ua.StatusCodes.Good
                await nodes[name].write_value(make_dv(float(value), status, ts))
        except Exception:
            # Communication failure: mark everything Bad, never keep Good stale values.
            for name in TAGS:
                await nodes[name].write_value(
                    make_dv(None, ua.StatusCodes.BadNoCommunication, ts))
            client.close()
        await asyncio.sleep(POLL_S)


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/gateway")
    idx = await server.register_namespace(NS_URI)
    press = await server.nodes.objects.add_object(idx, "Press01")
    nodes = {}
    for name in TAGS:
        nodes[name] = await press.add_variable(idx, name, 0.0)
    async with server:
        await poll_loop(nodes)


asyncio.run(main())
```

Points to note:

- On any failure the gateway writes a **Bad status**, so subscribed clients see the problem instead of a frozen Good value.
- The source timestamp is set by the gateway at the moment of the poll, because this device provides none.
- Engineering units, ranges, writes, security, and reconnect backoff are omitted here and must be added (for example `AnalogItemType` variables with `EURange` and `EngineeringUnits`).

**Output** (illustrative, as seen by a subscribed OPC UA client)

```plaintext
DATA ns=2;i=2001 = 68.4 status=Good           src=2026-01-01 08:30:00.500000
DATA ns=2;i=2002 = 1523.0 status=Good         src=2026-01-01 08:30:00.500000
DATA ns=2;i=2001 = None status=BadNoCommunication src=2026-01-01 08:30:03.000000
```

---

### Worked Example 2: OPC UA to MQTT Publisher (Python)

This example subscribes to OPC UA nodes and publishes JSON messages to an MQTT broker, carrying value, unit, quality, and source timestamp. It uses `asyncua` and `paho-mqtt` (v2 API; the callback API version argument differs in v1).

**Example**

```python
import asyncio
import json
import os

import paho.mqtt.client as mqtt
from asyncua import Client

OPC_URL = "opc.tcp://192.168.10.50:4840/gateway"
NS_URI = "http://example.com/UA/Gateway/"
TOPIC_ROOT = "example/siteA/area1/line2/press01"

UNITS = {"Temperature": "CEL", "PartCount": "C62"}

mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="gw-cell-07")
mqttc.tls_set()                                      # use TLS; configure CA and client certs as needed
mqttc.username_pw_set("gw-cell-07", os.environ["MQTT_PASSWORD"])
mqttc.will_set(f"{TOPIC_ROOT}/status", json.dumps({"online": False}), qos=1, retain=True)
mqttc.connect("broker.site.example.com", 8883, keepalive=30)
mqttc.loop_start()
mqttc.publish(f"{TOPIC_ROOT}/status", json.dumps({"online": True}), qos=1, retain=True)


class Handler:
    def __init__(self, names):
        self.names = names  # nodeid string -> tag name

    def datachange_notification(self, node, val, data):
        mi = data.monitored_item.Value
        name = self.names[node.nodeid.to_string()]
        payload = {
            "value": val if mi.StatusCode_.is_good() else None,
            "unit": UNITS[name],
            "quality": mi.StatusCode_.name,
            "sourceTimestamp": mi.SourceTimestamp.isoformat() if mi.SourceTimestamp else None,
        }
        mqttc.publish(f"{TOPIC_ROOT}/{name}", json.dumps(payload), qos=1, retain=True)


async def main():
    async with Client(url=OPC_URL) as client:
        idx = await client.get_namespace_index(NS_URI)
        press = await client.nodes.objects.get_child([f"{idx}:Press01"])
        nodes, names = [], {}
        for name in UNITS:
            n = await press.get_child([f"{idx}:{name}"])
            nodes.append(n)
            names[n.nodeid.to_string()] = name
        sub = await client.create_subscription(500, Handler(names))
        await sub.subscribe_data_change(nodes)
        await asyncio.sleep(3600)


asyncio.run(main())
```

**Output** (illustrative MQTT messages)

```plaintext
example/siteA/area1/line2/press01/Temperature
{"value": 68.4, "unit": "CEL", "quality": "Good", "sourceTimestamp": "2026-01-01T08:30:00.500000+00:00"}
example/siteA/area1/line2/press01/Temperature
{"value": null, "unit": "CEL", "quality": "BadNoCommunication", "sourceTimestamp": null}
```

Design choices worth noting:

- A **Last Will** message marks the gateway offline if its connection drops unexpectedly, so consumers can distinguish "no change" from "gateway down".
- Retained messages give new subscribers the last known state. For Bad quality, retention should carry the Bad status, not an old Good value.
- The JSON payload is self-describing for this example. For wide adoption, define a schema or use a standard payload format (see the Sparkplug section).
- The `datachange_notification` callback should stay fast. Queue messages for a publisher task in production code, as blocking MQTT calls inside the callback can delay the subscription.

---

### Worked Example 3: MQTT to OPC UA (Node.js)

Many devices and edge applications only speak MQTT. A gateway can materialize those topics as OPC UA variables for SCADA clients. This sketch uses `node-opcua` and `mqtt`.

**Example**

```javascript
const mqtt = require("mqtt");
const {
  OPCUAServer, Variant, DataType, StatusCodes, DataValue, VariantArrayType,
} = require("node-opcua");

async function main() {
  const server = new OPCUAServer({ port: 4841, resourcePath: "/mqtt-bridge" });
  await server.initialize();

  const addressSpace = server.engine.addressSpace;
  const ns = addressSpace.registerNamespace("http://example.com/UA/MqttBridge/");
  const device = ns.addObject({
    organizedBy: addressSpace.rootFolder.objects,
    browseName: "Sensor01",
  });

  const state = { value: 0, status: StatusCodes.BadWaitingForInitialData, ts: new Date() };

  ns.addVariable({
    componentOf: device,
    browseName: "Temperature",
    dataType: "Double",
    value: {
      timestamped_get: () =>
        new DataValue({
          value: new Variant({ dataType: DataType.Double, value: state.value }),
          statusCode: state.status,
          sourceTimestamp: state.ts,
        }),
    },
  });

  await server.start();

  const client = mqtt.connect("mqtts://broker.site.example.com:8883", {
    username: "bridge",
    password: process.env.MQTT_PASSWORD,
  });
  client.on("connect", () => client.subscribe("example/siteA/sensor01/temperature", { qos: 1 }));
  client.on("message", (_topic, buf) => {
    try {
      const m = JSON.parse(buf.toString());
      if (typeof m.value === "number" && Number.isFinite(m.value)) {
        state.value = m.value;
        state.status = StatusCodes.Good;
        state.ts = m.sourceTimestamp ? new Date(m.sourceTimestamp) : new Date();
      } else {
        state.status = StatusCodes.BadNoCommunication;   // missing/invalid: never fabricate a value
      }
    } catch {
      state.status = StatusCodes.BadDecodingError;
    }
  });
  client.on("close", () => { state.status = StatusCodes.BadNoCommunication; });
}

main().catch((e) => { console.error(e); process.exit(1); });
```

The server's `timestamped_get` pull model reads the latest cached values whenever the sampling engine asks. Exact `node-opcua` API details (for example how variable value callbacks are declared) vary between releases, so consult the documentation for your version.

---

### Sparkplug B Considerations

Sparkplug B standardizes MQTT *behavior*, which makes it a convenient northbound target for gateways.

| Message type | Direction | Purpose |
| --- | --- | --- |
| `NBIRTH` | Edge node to host | Declares the edge node and all its metrics when it connects |
| `NDEATH` | Broker (Last Will) | Signals the edge node went offline |
| `DBIRTH` / `DDEATH` | Edge node to host | Declares or removes a device behind the edge node |
| `NDATA` / `DDATA` | Edge node to host | Reports changed metric values |
| `NCMD` / `DCMD` | Host to edge node | Commands to the node or device (writes, rebirth requests) |
| `STATE` | Host application | Primary host online/offline status |

Topic format: `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`.

Gateway responsibilities in a Sparkplug deployment:

- Publish a **birth certificate** containing every metric (name, type, initial value, properties such as engineering units) before publishing data.
- Maintain consistent metric names and data types after birth. Changing a metric's type requires a new birth.
- Honor **rebirth** requests from the primary host by republishing the birth certificate.
- Keep the sequence number (`seq`) and birth/death sequence (`bdSeq`) values consistent so hosts can detect lost messages.
- Map OPC UA quality to the metric's `is_null` flag or to a dedicated quality metric/property.

Sparkplug defines *structure and state*, not the domain vocabulary. A metric called `Press01/Temperature` still needs a documented unit and definition, ideally through standard identifiers in metric properties or an external model.

---

### Aggregation and Namespace Management

An **aggregating server** presents the address spaces of multiple downstream OPC UA servers through one endpoint.

| Concern | Guidance |
| --- | --- |
| **Namespace collisions** | Each downstream server has its own namespace table. The aggregator must remap namespace indexes and preserve namespace URIs |
| **Node identity** | Generate stable NodeIds for proxied nodes (for example using the downstream server's identifier plus the node's path) so subscriptions survive restarts |
| **Type reuse** | Proxy types from companion specifications once, not once per downstream server |
| **Subscriptions** | Forward client subscriptions to downstream servers or serve from a cache, and bound the total load |
| **Browse performance** | Cache the downstream address space; invalidate on `ModelChangeEvent` or at a defined interval |
| **Security** | The aggregator holds two trust relationships (northbound clients and southbound servers). Do not forward user identities blindly; apply the aggregator's own authorization |
| **Failure isolation** | One failing downstream server must degrade only its subtree (Bad status), not the whole aggregator |

---

### Bridging Information Models (Semantic Translation)

Where the source already has a model (for example MTConnect, Sparkplug metrics, or another vendor's OPC UA model), the gateway maps *model to model* rather than *register to node*.

| Task | Guidance |
| --- | --- |
| **Structure** | Map devices, components, and data items to Objects and Variables of the target types |
| **Enumerations** | Map each source value explicitly and record the match type (exact, close, broader). Log unknown values |
| **Units** | Convert to the target model's unit and set the unit property |
| **Quality** | Translate source indicators (such as MTConnect `UNAVAILABLE`) to status codes. Never convert to zero |
| **Alarms** | Map conditions to OPC UA Alarms and Conditions, preserving native code, severity, and message |
| **Methods and commands** | Map only operations that exist on both sides, and add authorization |
| **Version drift** | Pin both model versions; test the mapping when either changes |

Mappings can be lossy (several source states collapse to one target state). Record the loss in the mapping documentation and keep the original value in a diagnostic field when downstream users may need it.

---

### Security

A gateway typically straddles trust zones, so a compromise lets an attacker pivot between them.

| Threat | Mitigation |
| --- | --- |
| Unauthenticated field protocols (Modbus, many fieldbus protocols) | Isolate the southbound network; allow only the gateway to reach devices; use industrial firewalls with protocol-aware rules |
| Unauthorized northbound access | OPC UA with certificates, `SignAndEncrypt`, role-based access; MQTT with TLS and per-client ACLs |
| Write abuse (setpoint changes) | Disable writes by default; per-tag write permissions, range limits, rate limits, and audit logging |
| Credential leakage | Use a secret store; never place credentials in mapping files or images; rotate regularly |
| Certificate sprawl and expiry | Central certificate management (for example OPC UA GDS); monitoring of expiry dates |
| Gateway compromise and lateral movement | Hardened OS, minimal services, least-privileged accounts, segmented management plane |
| Denial of service | Limit sessions, subscriptions, monitored items, and message sizes; rate-limit northbound clients |
| Supply chain and firmware | Signed updates, software bill of materials, controlled update process |
| Man-in-the-middle on northbound links | TLS or OPC UA security; validate peer certificates; never disable validation |
| Data exfiltration | Network egress allow-lists; unidirectional gateways where the data flow is one-way |

**Architecture guidance.** Place the gateway in an industrial DMZ or a defined zone with explicit conduits, in the spirit of IEC 62443 zone-and-conduit models. Where data flows only from OT to IT, consider a **data diode** or a unidirectional gateway, and design the reverse path (acknowledgements, commands) deliberately.

**Command path hardening.** For any write or method call passing through a gateway:

1. Authenticate and authorize the caller.
2. Validate type, range, and rate.
3. Check that the machine state permits the action (interlocks remain the responsibility of the controller, not the gateway).
4. Log the request, the decision, and the outcome.

Safety functions must never depend on a general-purpose gateway. [Inference] Treat the gateway as a non-safety, best-effort component and keep safety logic in certified controllers.

---

### Reliability and Resilience

#### Failure Modes

| Failure | Consequence | Design response |
| --- | --- | --- |
| Device unreachable | Stale or missing data | Bad status after timeout; reconnect with backoff; per-device isolation |
| Northbound link down | Data loss or backlog | Store-and-forward buffer with replay |
| Broker or server restart | Lost subscriptions or sessions | Automatic reconnect and resubscribe; Sparkplug rebirth; retained messages |
| Gateway crash | All translated data lost | Watchdog and auto-restart; optional active/standby pair |
| Configuration error | Wrong mapping, silent data corruption | Schema validation, staged rollout, rollback |
| Clock drift or jump | Misordered or misleading timestamps | NTP/PTP monitoring; reject implausible jumps |
| Resource exhaustion | Slow publish, memory growth | Bounded queues, limits, backpressure |

#### Store-and-Forward Sizing

With an average message rate $R_{msg}$ (messages per second), an average message size $S_{msg}$ (bytes), and an outage duration to be tolerated $T_{out}$:

$$B_{required} = R_{msg} \cdot S_{msg} \cdot T_{out}$$

For example, $R_{msg} = 2000$ msg/s, $S_{msg} = 250$ bytes, and $T_{out} = 4$ hours ($14400$ s) give $2000 \times 250 \times 14400 = 7.2 \times 10^{9}$ bytes, about 7.2 GB, before overhead. Plan for compression, filtering (deadbands), and an explicit eviction policy.

After an outage, the backlog drains while new data keeps arriving. With a northbound link rate $R_{link}$ (messages per second) greater than the live rate $R_{msg}$, the time to drain a backlog of $Q_0$ messages is:

$$T_{drain} = \frac{Q_0}{R_{link} - R_{msg}}$$

If $R_{link} \le R_{msg}$, the backlog never drains. Replayed data must carry its **original source timestamps** so consumers can order it correctly, and replay should be rate-limited so it does not starve live data.

#### Reconnect Backoff

After $k$ consecutive failures, a reasonable retry delay with a cap $T_{max}$, an initial delay $T_0$, and random jitter $J$ is:

$$T_{retry} = \min\left(T_{max},\; T_0 \cdot 2^{k}\right) + J$$

Jitter prevents many gateways from reconnecting at the same instant after a shared outage.

#### High Availability

| Pattern | Notes |
| --- | --- |
| Active/standby pair | A standby takes over on failure. Both must not poll the same single-master device simultaneously unless the device supports it |
| Active/active with partitioned devices | Each gateway owns a subset of devices; a coordinator reassigns on failure |
| Container orchestration | Restart policies, health probes, rolling updates; persistent volumes for buffers and certificates |
| Redundant OPC UA servers | OPC UA defines server redundancy modes (cold, warm, hot) with `ServerRedundancy` information. Client support varies |

---

### Performance and Scalability

#### Polling Budget

For a serial bus or a single-master device, the achievable poll rate is limited by transaction time. With $n_t$ transactions per cycle, each taking $t_x$ seconds (request, device response time, and inter-frame delay), the minimum cycle time is:

$$T_{cycle,min} = n_t \cdot t_x$$

On a 9600-baud RS-485 Modbus RTU link, each byte takes about $11 / 9600 \approx 1.15$ ms (start bit, 8 data bits, parity, stop bit). A read-registers exchange of roughly 8 request bytes plus $5 + 2N$ response bytes for $N$ registers, plus device turnaround time, can easily consume tens of milliseconds, so a bus with dozens of devices may not sustain sub-second polling. [Inference] Actual figures depend on device response times and framing, so measure on the real network.

**Block reads.** Reading one contiguous block of registers in one transaction is far cheaper than many single-register reads. Group tags by address proximity, within the device's maximum registers per request.

#### Northbound Load

The northbound publishing rate is bounded by the change rate and filters:

$$R_{north} = \sum_{i=1}^{N} f_{change,i}\,(1 - \eta_i)$$

where $f_{change,i}$ is the rate at which tag $i$ changes (or is sampled) and $\eta_i \in [0,1)$ is the fraction suppressed by deadband or on-change filtering. Deadbands should be chosen from process knowledge: too wide hides real behavior, too narrow floods the network.

**Percent deadband** on a variable with range $[L, H]$ corresponds to an absolute change of $\Delta_{abs} = \frac{p}{100}(H - L)$.

#### Tuning Guidelines

| Technique | Benefit |
| --- | --- |
| Block reads and batching | Fewer transactions per cycle |
| Report by exception (deadband, on-change) | Lower northbound traffic |
| Different poll rates per tag class | Fast for process values, slow for configuration data |
| Bounded, prioritized queues | Predictable memory; alarms ahead of bulk data |
| Compression and batching of MQTT payloads | Lower bandwidth on constrained links |
| Separate threads or tasks per device | One slow device does not stall others |
| Load testing with representative data | Finds limits before production |

[Inference] Throughput and latency depend on hardware, the SDK, security policy (encryption adds CPU load), and network conditions, so benchmark with representative loads instead of relying on published figures.

**Latency budget.** The end-to-end latency from a physical change to a northbound consumer is approximately:

$$L_{e2e} \approx L_{sense} + L_{poll} + L_{process} + L_{publish} + L_{network}$$

where the polling term averages $T_{poll}/2$ for a change occurring at a random time within the poll cycle, and the worst case equals $T_{poll}$. Gateways are generally unsuitable for hard real-time control loops. Use them for monitoring, supervisory control, and data collection.

---

### Deployment Patterns

| Scenario | Pattern |
| --- | --- |
| Greenfield with capable machines | Prefer native OPC UA servers on the machine; use gateways only for aggregation and cloud uplink |
| Brownfield with legacy PLCs | Edge gateway with southbound drivers per protocol; central mapping repository |
| Multi-site enterprise | Site gateways publish into a site broker; broker bridges replicate selected subtrees to a central broker |
| Cloud connectivity | Edge gateway with outbound-only connections (no inbound firewall holes), store-and-forward, device identity via certificates |
| Containerized edge | Gateway as a container with mounted secrets and certificate volumes, health checks, resource limits |
| Regulated or high-security | Data diode or unidirectional gateway for OT-to-IT flow; separate command path |

**Unified Namespace (UNS) integration.** A UNS places a single broker hierarchy (commonly modeled on ISA-95 levels: enterprise/site/area/line/cell) at the center of data flow. Gateways act as the producers that normalize and publish into this hierarchy. The topic hierarchy supplies location context but not payload semantics, so pair it with a payload schema or standard model.

**Configuration management.** Store mappings and gateway configuration in version control, deploy them through a pipeline, and keep the deployed version visible as a metric. Treat a configuration change like a software release, with review, testing, and rollback.

---

### Observability

| Metric / log | Why it matters |
| --- | --- |
| Per-device connection state, last successful read time | Detects silent device failure |
| Poll cycle duration and overrun count | Reveals overload |
| Northbound publish latency and queue depth | Early warning of backlog |
| Buffer fill level and drops | Capacity planning |
| Count of Bad/Uncertain values by tag and cause | Data quality tracking |
| Unknown enumeration values, unmapped identifiers | Mapping gaps |
| Authentication failures, rejected certificates | Security signals |
| Write attempts and outcomes (audit log) | Accountability |
| Clock offset from the time source | Timestamp reliability |
| Mapping and software version | Traceability |

Expose a **health endpoint** and publish the gateway's own status as data (for example an `online` flag and a diagnostics object), so consumers can tell "the machine is stopped" from "the gateway lost the machine".

---

### Testing and Validation

| Test type | Approach |
| --- | --- |
| **Unit tests** | Register decoding, scaling, byte order, enumeration lookup, quality mapping |
| **Simulation** | Simulated devices (Modbus simulator, OPC UA test server) to exercise the gateway without hardware |
| **Round-trip tests** | Source value → canonical → northbound → decoded, compared with expected values, including inverse scaling for writes |
| **Fault injection** | Disconnect devices, drop the broker, delay responses, corrupt frames, change the clock |
| **Soak and load tests** | Long runs with representative tag counts and rates; watch memory and queue growth |
| **Conformance tests** | OPC UA clients and compliance tools against the northbound server; Sparkplug host application tests |
| **Security tests** | Certificate rejection, anonymous access disabled, write authorization, malformed-input robustness |
| **Mapping review** | Domain experts verify units, enumerations, and state meaning against device documentation |

**Example** (unit test for decoding and scaling; `pytest`)

```python
import struct
import pytest


def decode_int16(reg: int) -> int:
    return struct.unpack(">h", struct.pack(">H", reg))[0]


def decode_uint32_low_word_first(regs):
    return (regs[1] << 16) | regs[0]


def scale(raw, s=0.1, o=0.0):
    return raw * s + o


def test_negative_temperature():
    # -5.0 degC stored as int16 -50 appears on the wire as 65486
    assert scale(decode_int16(65486)) == pytest.approx(-5.0)


def test_word_order():
    # 0x0001_0000 + 0x0002 -> low word 0x0002 first on the wire
    assert decode_uint32_low_word_first([0x0002, 0x0001]) == 0x00010002


def test_scale_roundtrip():
    raw = 685
    x = scale(raw)
    assert round((x - 0.0) / 0.1) == raw
```

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Translating syntax only | Wrong or ambiguous meaning downstream | Map units, quality, timestamps, and enumerations explicitly |
| Mapping communication failure to zero | Corrupted analytics and false alarms | Publish Bad quality with a null value |
| Wrong byte or word order | Garbage floats and counters | Verify with known test values; document per device |
| Off-by-one register addressing (0-based vs. 1-based, 4xxxx notation) | Reading the neighbouring register | Follow the device manual; test against a known register |
| Polling faster than the device can answer | Timeouts, bus saturation | Measure transaction time; use block reads |
| Applying a single timestamp to a whole batch without noting it | Misleading time ordering | Use the best available acquisition time and record its origin |
| Unbounded buffers | Memory exhaustion during long outages | Bounded queues with disk spill and eviction policy |
| Replaying old data with new timestamps | Corrupted time series | Preserve original source timestamps |
| Writes enabled by default | Unauthorized setpoint changes | Default read-only; explicit per-tag write rules |
| Hardcoded credentials and certificates | Leakage and difficult rotation | Secret store; automated certificate lifecycle |
| Hardcoded OPC UA namespace indexes | Breakage after restart | Resolve by namespace URI |
| Single gateway for a whole plant | Large failure domain | Partition by cell or line; add redundancy |
| Hidden translation logic in code | Unreviewable semantics | Declarative, versioned mappings |
| Ignoring retained-message behavior | Stale state seen by new subscribers | Publish Bad or offline state; use Last Will |
| Gateway used in a safety function | Unsafe dependence on a non-safety component | Keep safety in certified controllers |
| No monitoring of the gateway itself | Silent failures | Health metrics, alarms on staleness |

---

### Design Guidance

1. **Define the canonical model first.** Decide which standard or internal model represents the asset (companion specification, AAS submodel, Sparkplug metric set) and map every source onto it.
2. **Prefer native standards where available.** Use a gateway to adapt what cannot be changed, not to replace capable native interfaces.
3. **Preserve meaning.** Every value leaves the gateway with a unit, a quality status, and a source timestamp.
4. **Make mappings declarative and versioned**, reviewed by someone who knows the device.
5. **Default to read-only**, and gate writes with authorization, range limits, and audit logs.
6. **Design for failure.** Use bounded buffers, store-and-forward, reconnect with backoff, and visible health status.
7. **Isolate failure domains.** One failing device or downstream server should degrade only its own data.
8. **Secure both sides.** Segment the networks, authenticate and encrypt northbound traffic, and keep secrets out of configuration files.
9. **Measure.** Benchmark polling budgets and throughput on real hardware before committing to rates and tag counts.
10. **Keep real-time and safety functions out of the gateway.**

**Conclusion**

Gateways and protocol translation make heterogeneous industrial systems cooperate by converting between protocols, encodings, addressing schemes, and, most importantly, meanings. A robust gateway handles transport and decoding, but its real value lies in normalization: consistent units, honest quality indicators, trustworthy timestamps, and explicit enumeration and state mappings. It must also reconcile polling devices with subscription and publish/subscribe consumers, protect a critical trust boundary, and survive outages without losing or falsifying data. Treating the gateway as engineered infrastructure, with declarative versioned mappings, a canonical model, store-and-forward, observability, and thorough testing, turns an ad hoc adapter into a dependable foundation for Industry 4.0 data flows.

**Related Topics**

- OPC UA aggregating servers, GDS-based certificate management, and server redundancy
- Sparkplug B state management, host applications, and payload design
- Unified Namespace architecture with ISA-95 hierarchies and MQTT broker bridging
- Mapping MTConnect, Modbus, PROFINET, and EtherNet/IP data into OPC UA companion specifications
- OPC UA PubSub over MQTT and UDP as a gateway alternative
- Time synchronization (NTP, PTP, IEEE 802.1AS) and timestamp integrity in data pipelines
- IEC 62443 zones and conduits, industrial DMZ design, and data diodes
- Edge computing platforms, containerization, and fleet configuration management
- Store-and-forward, delivery guarantees (at-most-once, at-least-once, exactly-once), and backpressure handling
- Asset Administration Shell APIs and registries as northbound interfaces
- Industrial protocol testing, simulators, and fault-injection frameworks