## MTConnect for Machine Data


### Overview

MTConnect is an open, royalty-free standard for exposing manufacturing equipment data in a vendor-neutral, semantically defined form. It is maintained by the MTConnect Institute and published as ANSI/MTC1.4 (1.x series) and the 2.x series. Instead of each controller vendor shipping a proprietary register map or API, MTConnect defines:

- A **vocabulary**: standardized names, types, units, and semantics for machine data (for example `POSITION`, `SPINDLE_SPEED`, `EXECUTION`).
- A **information model**: a hierarchy of devices, components, and data items that describes what a machine *is* and what it can report.
- A **transport and representation**: read-only HTTP requests that return XML (and, in recent agent implementations, JSON) documents.
- An **architecture**: a split between adapters (device-facing) and agents (client-facing).

MTConnect is **read-only by design**. Clients observe machines and cannot write to them through the standard protocol. This makes it well suited to monitoring, analytics, and digital-twin feeds. Control and command traffic belongs to other mechanisms.

**Key Points**

- Standardized semantics are the core value, not the wire format.
- The Agent buffers observations in a bounded, sequence-numbered circular buffer.
- Clients pull data (`/probe`, `/current`, `/sample`, `/asset`) and can stream it with a multipart HTTP response.
- Adapters translate proprietary controller data into a simple line protocol (SHDR) or an equivalent feed.
- The standard defines information models only. Stored history, analytics, and alerting are the integrator's responsibility.

### Architecture

The reference architecture has four roles:

| Role | Responsibility |
| --- | --- |
| Equipment | CNC, robot, PLC, sensor, or gateway producing raw data |
| Adapter | Collects data from the equipment and forwards it to the Agent (the Agent has no direct controller driver) |
| Agent | Holds the device model, buffers observations, and serves HTTP responses |
| Client / Application | Dashboards, MES, historians, analytics, digital twins |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 300" width="920" height="300" role="img">
<title>MTConnect Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="920" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="460" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">MTConnect Data Flow (svg_diagram)</text>
<rect x="20" y="90" width="170" height="110" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="105" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Equipment</text>
<text x="105" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CNC / Robot / PLC</text>
<text x="105" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Proprietary protocol</text>
<rect x="250" y="90" width="170" height="110" rx="8" fill="#fff4e6" stroke="#e8590c" />
<text x="335" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Adapter</text>
<text x="335" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Maps native data</text>
<text x="335" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">to SHDR lines</text>
<rect x="480" y="90" width="190" height="110" rx="8" fill="#ebfbee" stroke="#2b8a3e" />
<text x="575" y="120" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Agent</text>
<text x="575" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Device model (Devices.xml)</text>
<text x="575" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Circular buffer + sequences</text>
<text x="575" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HTTP: probe/current/sample</text>
<rect x="730" y="90" width="170" height="110" rx="8" fill="#f3e8ff" stroke="#7048e8" />
<text x="815" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Clients</text>
<text x="815" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Dashboards, MES,</text>
<text x="815" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">historians, twins</text>
<line x1="190" y1="145" x2="250" y2="145" stroke="#333333" stroke-width="2" />
<polygon points="250,145 242,140 242,150" fill="#333333" />
<line x1="420" y1="145" x2="480" y2="145" stroke="#333333" stroke-width="2" />
<polygon points="480,145 472,140 472,150" fill="#333333" />
<line x1="730" y1="145" x2="670" y2="145" stroke="#333333" stroke-width="2" />
<polygon points="670,145 678,140 678,150" fill="#333333" />
<text x="220" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">native</text>
<text x="450" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">SHDR/TCP</text>
<text x="700" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">HTTP GET</text>
<text x="460" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Data flows left to right from the machine; clients pull from the Agent (read-only).</text>
</svg>

```mermaid
flowchart LR
    subgraph Shopfloor
        M1[CNC Controller] --> A1[Adapter 1]
        R1[Robot Controller] --> A2[Adapter 2]
        S1[Sensor Gateway] --> A3[Adapter 3]
    end
    A1 -->|SHDR over TCP| AG[MTConnect Agent]
    A2 -->|SHDR over TCP| AG
    A3 -->|SHDR over TCP| AG
    AG -->|HTTP /probe /current /sample| C1[Dashboard]
    AG -->|HTTP| C2[Historian / TSDB]
    AG -->|HTTP| C3[MES / Analytics]
```

**Deployment variants**

- **Embedded agent**: the controller vendor runs an Agent on the CNC itself.
- **Edge agent**: one Agent on an industrial PC serves many adapters, which suits retrofits.
- **Agent hierarchy**: a plant-level Agent aggregates cell-level Agents, which is useful for network segmentation.

### Information Model

#### Devices, Components, and DataItems

A **Device** is the top-level logical entity (a machine, robot, or cell). It owns **Components** arranged in a tree, and each Component owns **DataItems**, the observable points.



```
Device (Mill01)
├── DataItems: AVAILABILITY, EMERGENCY_STOP
├── Axes
│   ├── Linear X  → POSITION(ACTUAL), LOAD, AXIS_STATE
│   ├── Linear Y
│   ├── Linear Z
│   └── Rotary C  → ROTARY_VELOCITY, ANGLE
├── Controller
│   └── Path      → EXECUTION, CONTROLLER_MODE, PROGRAM, PART_COUNT
└── Systems
    ├── Electric  → CONDITION (power)
    └── Coolant   → TEMPERATURE, CONDITION
```

Component type names are drawn from the standard vocabulary (for example `Axes`, `Linear`, `Rotary`, `Controller`, `Path`, `Systems`). A **Composition** can describe lower-level physical parts of a component, such as a motor or amplifier. Components can also reference one another with `References`, for example a data item referenced by another component.

#### DataItem Categories

| Category | Meaning | Example | Value form |
| --- | --- | --- | --- |
| `SAMPLE` | Continuously varying numeric value | `POSITION`, `SPINDLE_SPEED`, `TEMPERATURE` | Number (units required) |
| `EVENT` | Discrete state or message | `EXECUTION`, `CONTROLLER_MODE`, `PART_COUNT`, `AVAILABILITY` | Enumeration, string, or integer |
| `CONDITION` | Health status with severity | Axis overtravel, over-temperature | `NORMAL`, `WARNING`, `FAULT`, `UNAVAILABLE` |

DataItem attributes commonly used:

- `id` (required, unique within the Device and stable over time)
- `name` (optional alias)
- `type` and `subType` (vocabulary terms such as `POSITION` / `ACTUAL`)
- `units` and `nativeUnits` (the Agent converts native units to standard units when configured)
- `representation` (`VALUE` by default; `TIME_SERIES`, `DISCRETE`, `DATA_SET`, `TABLE` are alternatives in later versions)

#### Special Values

If a value is not known (for example, when the adapter is disconnected), the Agent reports `UNAVAILABLE`. Clients must treat this as a first-class state and not as zero or empty.

#### Assets

Assets are data that is not tied to a single stream position and may be created, updated, or removed independently. Common asset types include `CuttingTool`, `File`, `QIF` documents, and `RawMaterial`. Assets are retrieved with `/asset` and `/assets`, and are stored in a separate bounded asset buffer.

#### Interfaces for Coordination

MTConnect Interfaces support coordination between devices, for example a robot loading a CNC. Each side publishes its own *request* or *response* state (such as `READY`, `ACTIVE`, `COMPLETE`, `FAIL`; the exact enumeration is version-dependent). Because MTConnect is read-only, each party observes the other's Agent and acts on the observed state through its own control path.

```mermaid
sequenceDiagram
    participant R as Robot (Requester) Agent
    participant C as Cell Controller
    participant M as Machine (Responder) Agent
    C->>R: GET /current (OpenDoor request state)
    R-->>C: OpenDoor = ACTIVE
    C->>M: GET /current (OpenDoor response state)
    M-->>C: OpenDoor = READY
    Note over C,M: Machine control opens door via its own PLC logic
    C->>M: GET /current
    M-->>C: OpenDoor = ACTIVE then COMPLETE
    C->>R: Observe COMPLETE, robot proceeds with load
    C->>M: GET /current
    M-->>C: OpenDoor = READY (handshake cleared)
```

### Response Document Types

| Document | Produced by | Contents |
| --- | --- | --- |
| `MTConnectDevices` | `/probe` | Device model: components, data items, metadata |
| `MTConnectStreams` | `/current`, `/sample` | Observations (samples, events, conditions) |
| `MTConnectAssets` | `/asset`, `/assets` | Asset documents |
| `MTConnectError` | any failed request | Error code and message (for example `OUT_OF_RANGE`, `INVALID_REQUEST`) |

Every response begins with a `Header` element. For stream documents, the header carries `instanceId`, `bufferSize`, `firstSequence`, `lastSequence`, and `nextSequence`. These attributes drive client synchronization.

### HTTP Request Interface

| Request | Purpose |
| --- | --- |
| `GET /probe` | Return the device model |
| `GET /current` | Return the most recent value of every selected data item |
| `GET /current?at=<seq>` | Return state as of a past sequence number |
| `GET /sample?from=<seq>&count=<n>` | Return a window of observations |
| `GET /sample?interval=<ms>` | Stream continuously as a multipart response |
| `GET /asset/<id>` / `GET /assets` | Retrieve assets |
| `GET /<device>/<request>` | Scope a request to a single device |
| `?path=<xpath>` | Filter by an XPath expression |

**Example**



```
GET /Mill01/current?path=//Axes//DataItem[@type="POSITION"]
GET /sample?from=1201&count=500
GET /sample?from=1201&interval=1000&heartbeat=10000
```

#### Sequence Numbers and the Buffer

Each observation receives a monotonically increasing 64-bit sequence number. The Agent keeps the most recent $N$ observations in a circular buffer. `firstSequence` is the oldest retained observation, `lastSequence` is the newest, and `nextSequence` is the value a client should pass as `from` on its next poll. If a client requests a `from` below `firstSequence`, the Agent returns `MTConnectError` with `OUT_OF_RANGE`, and the client must resynchronize with `/current`.

The `instanceId` identifies one run of the Agent. If it changes between responses, the Agent restarted, sequence numbers were reset, and the client must discard its cursor and resynchronize.

**Buffer sizing.** With buffer capacity $N$ observations and an aggregate observation rate $R$ in observations per second, the buffer residence time is:

$$T_{buf} = \frac{N}{R}$$

A client must poll at least once per $T_{buf}$ to avoid data loss. A practical rule is to poll with period:

$$\Delta t_{poll} \le \alpha\, T_{buf}, \quad 0 < \alpha \le 0.5$$

For example, a common default buffer is $N = 131072 = 2^{17}$. If the machine produces $R = 500$ observations per second, then $T_{buf} = 131072 / 500 \approx 262$ seconds, so a safe poll period is at most about 131 seconds with $\alpha = 0.5$. [Inference] Default buffer sizes and rates vary by Agent configuration, so confirm both for a given deployment.

### Example Documents

**Example: Probe response (abbreviated)**

```xml
<MTConnectDevices xmlns="urn:mtconnect.org:MTConnectDevices:2.2">
  <Header creationTime="2026-10-05T08:00:00Z" sender="edge-agent-01"
          instanceId="1759651200" version="2.2.0.0"
          bufferSize="131072" assetBufferSize="1024" assetCount="0"/>
  <Devices>
    <Device id="mill01" name="Mill01" uuid="MILL01-K162N">
      <Description manufacturer="ExampleCo" model="VMC-3000" serialNumber="K162N"/>
      <DataItems>
        <DataItem id="avail" type="AVAILABILITY" category="EVENT"/>
        <DataItem id="estop" type="EMERGENCY_STOP" category="EVENT"/>
      </DataItems>
      <Components>
        <Axes id="axes" name="Axes">
          <Components>
            <Linear id="x" name="X">
              <DataItems>
                <DataItem id="Xpos" type="POSITION" subType="ACTUAL"
                          category="SAMPLE" units="MILLIMETER" nativeUnits="MILLIMETER"/>
                <DataItem id="Xload" type="LOAD" category="SAMPLE" units="PERCENT"/>
                <DataItem id="Xtravel" type="POSITION" category="CONDITION"/>
              </DataItems>
            </Linear>
          </Components>
        </Axes>
        <Controller id="ctl" name="Controller">
          <Components>
            <Path id="path1" name="Path1">
              <DataItems>
                <DataItem id="exec" type="EXECUTION" category="EVENT"/>
                <DataItem id="mode" type="CONTROLLER_MODE" category="EVENT"/>
                <DataItem id="pcount" type="PART_COUNT" category="EVENT" subType="ALL"/>
              </DataItems>
            </Path>
          </Components>
        </Controller>
      </Components>
    </Device>
  </Devices>
</MTConnectDevices>
```

**Example: Current response (abbreviated)**

```xml
<MTConnectStreams xmlns="urn:mtconnect.org:MTConnectStreams:2.2">
  <Header creationTime="2026-10-05T08:00:05Z" instanceId="1759651200"
          bufferSize="131072" firstSequence="1" lastSequence="1204" nextSequence="1205"/>
  <Streams>
    <DeviceStream name="Mill01" uuid="MILL01-K162N">
      <ComponentStream component="Linear" name="X" componentId="x">
        <Samples>
          <Position dataItemId="Xpos" timestamp="2026-10-05T08:00:04.812Z"
                    sequence="1201" subType="ACTUAL">100.500</Position>
          <Load dataItemId="Xload" timestamp="2026-10-05T08:00:04.812Z"
                sequence="1202">23.4</Load>
        </Samples>
        <Condition>
          <Normal dataItemId="Xtravel" timestamp="2026-10-05T08:00:00Z"
                  sequence="12" type="POSITION"/>
        </Condition>
      </ComponentStream>
      <ComponentStream component="Path" name="Path1" componentId="path1">
        <Events>
          <Execution dataItemId="exec" timestamp="2026-10-05T08:00:03Z"
                     sequence="1190">ACTIVE</Execution>
          <ControllerMode dataItemId="mode" timestamp="2026-10-05T08:00:00Z"
                          sequence="1100">AUTOMATIC</ControllerMode>
        </Events>
      </ComponentStream>
    </DeviceStream>
  </Streams>
</MTConnectStreams>
```

Notice that the element names in the stream document (`Position`, `Load`, `Execution`) are the PascalCase form of the DataItem `type`. This is how clients can parse by vocabulary without a model lookup, although a model lookup is still required to interpret units and component context.

### Conditions

A Condition data item holds a *set of active conditions*, not a single value. Each condition is identified by its `nativeCode`:

- `NORMAL` clears all active conditions for that data item (or for a specific `nativeCode`).
- `WARNING` and `FAULT` activate a condition. Multiple distinct `nativeCode` values can be active at once.
- `UNAVAILABLE` means the condition state is not known.

Optional attributes include `nativeSeverity`, `qualifier` (`HIGH`, `LOW`), and a text message. Clients should keep an active-condition table keyed by `(dataItemId, nativeCode)` and apply `NORMAL` as a clear operation, not as a simple overwrite of the last row.

### The Adapter and SHDR

SHDR (Simple Hierarchical Data Representation) is the pipe-delimited line protocol most adapters use to feed an Agent over a TCP socket. Each line is a timestamp followed by key/value pairs, where the key is the DataItem `id` or `name`.

**Example: SHDR lines**



```
2026-10-05T08:00:04.812Z|avail|AVAILABLE|exec|ACTIVE|Xpos|100.500|Xload|23.4
2026-10-05T08:00:06.100Z|Xtravel|FAULT|X-OT|500|HIGH|X axis overtravel
2026-10-05T08:00:09.300Z|Xtravel|NORMAL||||
```

- Timestamps are optional. If omitted, the Agent uses its arrival time. UTC ISO 8601 is the convention.
- Condition lines use the form `key|level|nativeCode|nativeSeverity|qualifier|message`.
- Multiple pairs may share one line and one timestamp.
- Sending the literal string `UNAVAILABLE` marks a data item as unavailable.

**Heartbeat.** The Agent sends `* PING` at a configured interval, and the adapter must reply `* PONG <ms>` where the value is the heartbeat period. If the heartbeat lapses, the Agent drops the connection and marks the device's data items `UNAVAILABLE`.

**Commands and assets.** Lines starting with `*` carry adapter commands (for example `* uuid: MILL01-K162N` or `* manufacturer: ExampleCo`). Assets are sent with an `@ASSET@` key in a dedicated syntax, and multi-line payloads use `--multiline--` delimiters. [Unverified] Exact SHDR extensions differ between Agent versions, so check the Agent's documentation.

**Adapter design patterns**

| Pattern | When to use |
| --- | --- |
| Native vendor driver (for example FOCAS, Siemens S7, Haas Q-commands) | A controller-specific API is available |
| OPC UA client to SHDR | The controller already exposes OPC UA |
| PLC polling (Modbus, EtherNet/IP, S7) | Retrofit of discrete automation |
| Robot controller API (REST, socket, or vendor SDK) | Robots exposing joint, program, and I/O state |
| MQTT subscriber to SHDR | Data already flows through a broker |

Recent Agent releases also support non-SHDR input paths such as MQTT sources and sinks. [Unverified] Verify availability and configuration keys against the installed release.

### Agent Implementation

The open-source reference implementation is the C++ **cppagent** (MTConnect GitHub organization). It reads a configuration file and a device model file.

**Example: `agent.cfg` (illustrative)**



```
Devices = Devices.xml
Port = 5000
ServiceName = MTConnectAgent
BufferSize = 17
MaxAssets = 1024
SchemaVersion = 2.2
AllowPut = false

Adapters {
    Mill01 {
        Host = 192.168.10.21
        Port = 7878
        Heartbeat = 10000
    }
}
```

In cppagent, `BufferSize` is expressed as a power of two ($N = 2^{\text{BufferSize}}$), so the value 17 yields 131072 slots. Parameter names and defaults are version-dependent.

**Example: container deployment (illustrative)**

```yaml
services:
  mtconnect-agent:
    image: mtconnect/agent:latest   # pin a specific tag in production
    ports:
      - "5000:5000"
    volumes:
      - ./agent.cfg:/mtconnect/config/agent.cfg:ro
      - ./Devices.xml:/mtconnect/config/Devices.xml:ro
    restart: unless-stopped
```

**Operational notes**

- Keep `Devices.xml` under version control. A model change that alters `id` values breaks downstream consumers.
- Keep `uuid` stable for the lifetime of the physical machine.
- Enable `AllowPut = false` (the default) unless a trusted adapter source requires inbound writes.

### Client Consumption

**Example: Python polling client with resynchronization**

```python
import time
import requests
import xml.etree.ElementTree as ET

BASE = "http://agent.example.local:5000"

def get_root(path, **params):
    r = requests.get(f"{BASE}{path}", params=params, timeout=5)
    r.raise_for_status()
    return ET.fromstring(r.content)

def resync():
    root = get_root("/current")
    h = root.find("{*}Header")
    return int(h.get("nextSequence")), h.get("instanceId")

def run(poll_period=1.0, count=1000):
    next_seq, instance = resync()
    while True:
        root = get_root("/sample", **{"from": next_seq, "count": count})
        if root.tag.endswith("MTConnectError"):
            next_seq, instance = resync()      # e.g. OUT_OF_RANGE
            continue
        h = root.find("{*}Header")
        if h.get("instanceId") != instance:    # Agent restarted
            next_seq, instance = resync()
            continue
        for obs in root.iterfind(".//{*}Samples/*"):
            handle("sample", obs)
        for obs in root.iterfind(".//{*}Events/*"):
            handle("event", obs)
        for obs in root.iterfind(".//{*}Condition/*"):
            handle("condition", obs)
        next_seq = int(h.get("nextSequence"))
        time.sleep(poll_period)

def handle(kind, el):
    tag = el.tag.split("}")[-1]
    print(kind, tag, el.get("dataItemId"), el.get("timestamp"), (el.text or "").strip())

if __name__ == "__main__":
    run()
```

**Output**



```
sample Position Xpos 2026-10-05T08:00:04.812Z 100.500
sample Load Xload 2026-10-05T08:00:04.812Z 23.4
event Execution exec 2026-10-05T08:00:03Z ACTIVE
condition Normal Xtravel 2026-10-05T08:00:00Z
```

**Client design rules**

- Always start with `/current`, then continue with `/sample` from `nextSequence`.
- Handle `OUT_OF_RANGE` and an `instanceId` change by resynchronizing. After a resync, treat any gap as lost data and mark it in the downstream store.
- Prefer the streaming form (`interval=`) for low-latency dashboards. Prefer polling windows for batch ingestion.
- Use the Probe model to map `dataItemId` to type, units, and component path, and cache it keyed by `instanceId` and the Header `deviceModelChangeTime` when present. [Unverified] The change-time attribute is version-dependent.

### Deriving Metrics from MTConnect Data

Standardized semantics make cross-vendor KPIs computable with one implementation.

**Utilization and OEE.** Using $EXECUTION = \text{ACTIVE}$ as the productive state:

$$A = \frac{t_{run}}{t_{planned}}, \qquad P = \frac{N_{parts}\, T_{ideal}}{t_{run}}, \qquad Q = \frac{N_{good}}{N_{parts}}$$



$$OEE = A \times P \times Q$$

Here $t_{run}$ is the time with `EXECUTION` equal to `ACTIVE`, $t_{planned}$ is scheduled production time, $N_{parts}$ comes from `PART_COUNT` deltas, $T_{ideal}$ is the ideal cycle time, and $N_{good}$ comes from good-part counts. Quality typically requires an external source or a `PART_COUNT` subtype that distinguishes good from bad parts.

**Duration from events.** Because events are state-change records, state durations are computed from consecutive timestamps:

$$t_{state} = \sum_{k} \left(\tau_{k+1} - \tau_k\right)\ \text{for observations } k \text{ where state}_k = s$$

Handle the open final interval by capping it at the query end time, and exclude intervals whose state is `UNAVAILABLE` from availability calculations.

### Integration Patterns

```mermaid
flowchart TD
    AG[MTConnect Agent] -->|poll / stream| GW[Edge Ingestion Service]
    GW -->|normalize + enrich| TS[(Time-Series DB)]
    GW -->|publish| BR[MQTT Broker or Kafka]
    BR --> TWIN[Digital Twin]
    BR --> ALERT[Alerting Rules]
    TS --> BI[Dashboards / BI]
    AG -.->|OPC UA companion mapping| UA[OPC UA Server]
```

- **To MQTT or Kafka**: MQTT is a lightweight publish/subscribe messaging protocol built around a central broker. A bridge service polls the Agent and publishes each observation to a topic such as `plant/cellA/mill01/Xpos`. This decouples many consumers from the Agent's HTTP interface.
- **To time-series databases**: store one row per observation with columns `(timestamp, device_uuid, data_item_id, type, subtype, value, units, sequence)`.
- **To OPC UA**: OPC UA is a client/server industrial interoperability standard with its own typed address space. An OPC UA companion specification for MTConnect exists, mapping MTConnect concepts into the OPC UA address space so OPC UA clients can browse MTConnect-modeled equipment. [Unverified] Check the published companion specification for coverage of newer MTConnect versions.

### Comparison with Related Standards

| Aspect | MTConnect | OPC UA | MQTT with Sparkplug |
| --- | --- | --- | --- |
| Primary purpose | Read-only machine data semantics | General industrial interoperability | Lightweight pub/sub telemetry |
| Direction | Read-only | Read and write, methods, events | Publish/subscribe (commands possible) |
| Transport | HTTP (pull or streamed) | Binary TCP, optionally HTTPS or pub/sub | MQTT broker |
| Semantic model | Fixed vocabulary for machine tools and similar | Extensible information models via companion specs | Metric naming conventions |
| Typical use | Monitoring, analytics, OEE | Control integration, rich type systems | Edge-to-cloud streaming |

These standards are complementary: a common architecture uses MTConnect or OPC UA at the machine edge for semantics and MQTT for transport to the enterprise layer.

### Modeling Best Practices

1. **Model what the machine is**, not what the dashboard needs. Axes, spindles, and paths belong in the component tree.
2. **Use standard types first.** Add custom data items only when the vocabulary has no match, and use a distinct namespace prefix for extensions.
3. **Keep `id` values immutable.** Treat them as primary keys in downstream databases.
4. **Always specify `units`** for samples, and `nativeUnits` when conversion is expected.
5. **Report `UNAVAILABLE` honestly.** Do not fill gaps with last-known values.
6. **Use Conditions for health, Events for state, Samples for measurements.** Mixing these produces ambiguous analytics.
7. **One Device per independently operating machine.** For a robot cell, model each robot and each machine as its own Device, and use Interfaces for coordination.
8. **Time-synchronize adapters** (NTP or PTP) so cross-device timestamps are comparable.

### Security Considerations

- The standard has no built-in authentication or authorization. Apply controls at the network and transport layers.
- Terminate TLS at a reverse proxy, or use TLS support in the Agent where the release provides it. [Unverified] TLS configuration options are Agent-version-dependent.
- Place Agents in a segmented zone (an industrial DMZ in a layered architecture such as the Purdue model) and expose only the Agent HTTP port to consumer networks.
- Never expose the SHDR adapter port beyond the machine network, because it accepts data from any connected peer.
- Treat `/probe` output as sensitive. It reveals machine inventory and topology.
- Rate-limit clients, since unbounded `count` or very short intervals can load the Agent.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring `instanceId` | Silent corruption after an Agent restart | Resynchronize on change |
| Polling slower than $T_{buf}$ | Lost observations and `OUT_OF_RANGE` | Size the buffer and poll period together |
| Treating `UNAVAILABLE` as 0 | Wrong averages and false alarms | Filter or explicitly model it |
| Overwriting conditions with the last row | Missed concurrent faults | Track active conditions by `nativeCode` |
| Changing `id` values between releases | Broken history joins | Version-control the model, and treat `id` as immutable |
| Mixed timezones in adapters | Misordered events | Use UTC everywhere |

### Testing and Validation

- Validate `Devices.xml` against the published XSD for the declared schema version before deployment.
- Use a simulated adapter that replays recorded SHDR files to test Agent configuration and client logic without a physical machine.
- Run a conformance check on the vocabulary: every `type` and `subType` should come from the standard or an explicitly namespaced extension.
- Soak-test with a realistic observation rate to verify buffer residence $T_{buf}$ against your poll or stream design.

**Conclusion**

MTConnect gives a robotics and automation architecture a consistent, vocabulary-driven way to read machine state. Its adapter/agent split isolates proprietary controller access, its sequence-numbered buffer supports reliable incremental consumption, and its model of Devices, Components, and DataItems makes cross-vendor analytics practical. Because it is read-only, it is best used as the observation layer. Pair it with an appropriate control-capable standard or a transport layer such as MQTT when commands or enterprise-scale streaming are required.

**Related Topics**

- SHDR protocol details and adapter development
- MTConnect Interfaces for robot-to-machine-tool coordination
- MTConnect Assets (CuttingTool and QIF)
- OPC UA companion specification for MTConnect
- Information model extension and custom vocabulary
- Edge ingestion pipelines to Kafka, MQTT, and time-series databases
- OEE and KPI derivation from event streams
- Industrial network segmentation and Agent hardening
- Digital twin synchronization using MTConnect streams