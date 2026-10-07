## MTConnect for Machine Tools


### Overview

**MTConnect** is an open, royalty-free standard for exchanging data from manufacturing equipment. It is maintained by the MTConnect Institute and defines a semantic vocabulary, a device information model, and a simple HTTP-based read interface. It was first released in 2008 and is most widely used on CNC machine tools, but its scope has since grown to robots, additive manufacturing equipment, sensors, and other discrete-manufacturing assets.

Its design goals are narrow and deliberate:

- **Semantics first.** Every data item has a standardized type (for example `POSITION`, `EXECUTION`, `PART_COUNT`), so a spindle speed from one vendor's control means the same thing as from another's.
- **Read-only by design.** The standard defines how to *publish* and *query* machine data, not how to command a machine. This keeps it safe to deploy for monitoring and analytics.
- **Lightweight integration.** A small software component called an **agent** collects data from **adapters** near the controller and serves it over HTTP as XML (and optionally JSON).

The MTConnect documentation site lists version 2.5.0 of the standard, added in January 2026, as the most recent documentation set in its index. Later versions may exist, so verify the current release before implementing. [mtconnect](https://docs.mtconnect.org/)

In an industrial network stack, MTConnect occupies the **machine-to-application tier**. Field-level protocols (PROFINET, EtherNet/IP, and similar) and controller-internal buses stay inside the machine. MTConnect publishes a normalized, vendor-neutral view of machine state upward to MES, historians, dashboards, edge analytics, and cloud messaging systems. It complements OPC UA, MQTT, and Kafka rather than replacing them.

### Positioning and Scope

| Question | Answer |
| --- | --- |
| Is it real-time control? | No. It is for monitoring and analytics. Latency is typically in the tens of milliseconds to seconds, depending on configuration [Inference: no hard real-time guarantee exists]. |
| Can it write to machines? | The standard is read-only by design. Some agents offer optional write endpoints, which should stay disabled unless a controlled use case requires them. |
| What data types does it describe? | Positions, feeds, speeds, loads, program and tool state, alarms, part counts, energy, and more, organized by device and component. |
| What transport is standard? | HTTP request/response (probe, current, sample, assets). Vendors and open-source agents add MQTT and other sinks. |
| What problem does it solve? | Semantic interoperability across heterogeneous CNC makes, models, and controller generations. |
| What does it not solve? | Long-term storage, analytics, device control, and plant-wide identity. Those come from surrounding systems. |

### Standard Structure and Versions

The second major version family is model-based. The information model is maintained in SysML, with documents generated from it. Starting with version 2.0, the information model is distributed as SysML with an XMI interchange file rather than text documents. [designworldonline](https://www.designworldonline.com/mtconnect-institute-releases-version-2-0-of-the-mtconnect-standard/)

The current document set is divided into parts:

| Part | Title | Content |
| --- | --- | --- |
| 1 | Fundamentals | Architecture, terminology, conformance concepts, protocol basics |
| 2 | Device Information Model | Devices, components, compositions, data item definitions |
| 3 | Observation Information Model | Samples, events, conditions, and their types and values |
| 4 | Asset Information Model | Cutting tools, fixtures, files, and other assets |
| 5 | Interface Interaction Model | Coordinated request/response interaction between devices |

The Part 1 document for version 2.5.0 is dated January 5, 2026 and refers to Parts 2 and 5 as the Device Information Model and Interface Interaction Model. Earlier 1.x releases were published as a smaller set of documents, so older tutorials use different part numbering. [mtconnect](https://docs.mtconnect.org/MBSD_MTConnect_Part_1_2-5-0.pdf)

Key practical points about versions:

- Agents and standard versions are separate. An agent may serve a configured schema version, and a `Devices.xml` file must conform to the schema version it claims.
- Deprecated items remain in the standard for compatibility, but new implementations should use their current replacements.
- Version features differ by controller vendor, so conformance is item by item, not all or nothing [Inference: common in practice].

### System Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="sans-serif" font-size="12">
<title>MTConnect Machine Tool Data Path (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">MTConnect Machine Tool Data Path (svg_diagram)</text>
<rect x="15" y="50" width="160" height="300" rx="8" fill="#eef3fa" stroke="#445566" />
<text x="95" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Machine Tool</text>
<text x="95" y="110" text-anchor="middle" fill="#111111">CNC controller</text>
<text x="95" y="135" text-anchor="middle" fill="#111111">Axes / spindle</text>
<text x="95" y="160" text-anchor="middle" fill="#111111">PLC / I/O</text>
<text x="95" y="185" text-anchor="middle" fill="#111111">Tool changer</text>
<text x="95" y="210" text-anchor="middle" fill="#111111">Coolant / hydraulics</text>
<text x="95" y="250" text-anchor="middle" fill="#111111">Add-on sensors</text>
<text x="95" y="275" text-anchor="middle" fill="#111111">(power, vibration)</text>
<rect x="215" y="50" width="160" height="300" rx="8" fill="#f2eefa" stroke="#5a4a8a" />
<text x="295" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Adapter</text>
<text x="295" y="110" text-anchor="middle" fill="#111111">Native control API</text>
<text x="295" y="135" text-anchor="middle" fill="#111111">(vendor driver)</text>
<text x="295" y="170" text-anchor="middle" fill="#111111">Maps values to</text>
<text x="295" y="190" text-anchor="middle" fill="#111111">MTConnect items</text>
<text x="295" y="225" text-anchor="middle" fill="#111111">Streams SHDR text</text>
<text x="295" y="245" text-anchor="middle" fill="#111111">or publishes MQTT</text>
<rect x="415" y="50" width="200" height="300" rx="8" fill="#eaf6ee" stroke="#3a6b4a" />
<text x="515" y="74" text-anchor="middle" font-weight="bold" fill="#111111">MTConnect Agent</text>
<text x="515" y="110" text-anchor="middle" fill="#111111">Devices.xml model</text>
<text x="515" y="135" text-anchor="middle" fill="#111111">Circular observation buffer</text>
<text x="515" y="160" text-anchor="middle" fill="#111111">Asset store</text>
<text x="515" y="195" text-anchor="middle" fill="#111111">REST: probe / current /</text>
<text x="515" y="215" text-anchor="middle" fill="#111111">sample / assets</text>
<text x="515" y="250" text-anchor="middle" fill="#111111">Optional sinks: MQTT, etc.</text>
<rect x="655" y="50" width="230" height="300" rx="8" fill="#fbf1e6" stroke="#8a5a2b" />
<text x="770" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Consumers</text>
<text x="770" y="110" text-anchor="middle" fill="#111111">Dashboards / OEE</text>
<text x="770" y="140" text-anchor="middle" fill="#111111">MES / ERP</text>
<text x="770" y="170" text-anchor="middle" fill="#111111">Time-series database</text>
<text x="770" y="200" text-anchor="middle" fill="#111111">MQTT broker / Kafka</text>
<text x="770" y="230" text-anchor="middle" fill="#111111">Predictive maintenance</text>
<text x="770" y="260" text-anchor="middle" fill="#111111">Tool management</text>
<text x="770" y="290" text-anchor="middle" fill="#111111">Digital twin (AAS)</text>
<line x1="175" y1="200" x2="213" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="375" y1="200" x2="413" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="615" y1="200" x2="653" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<text x="450" y="385" text-anchor="middle" fill="#111111" font-size="11">Data flows upward as read-only observations. No control path is defined by the standard.</text>
</svg>

The adapter handles controller-specific access. The agent owns the information model and the data buffer and serves clients. The reference agent collects, transforms, and delivers data to sinks, with REST as the primary standard method, and lists plugins for OPC UA, Kafka, InfluxDB, and MQTT. Plugin maturity varies, so check the project documentation for the version you deploy. [github](https://github.com/mtconnect/mtcup/blob/main/C++_Agent.md)

```mermaid
flowchart LR
    subgraph Cell[Machine Cell - OT Zone]
        CNC[CNC Controller]
        AD[Adapter]
        AG[MTConnect Agent]
        CNC --> AD
        AD -->|SHDR over TCP| AG
    end
    subgraph Edge[Edge Gateway]
        GW[Protocol Gateway / Normalizer]
    end
    subgraph Plant[Plant / Cloud Zone]
        BR[MQTT Broker or Kafka]
        TS[(Time-Series Store)]
        APP[OEE, MES, Analytics]
    end
    AG -->|HTTP: current / sample| GW
    AG -->|MQTT sink| BR
    GW --> BR
    BR --> TS
    BR --> APP
```

### Core Information Model

#### Devices, Components, and Data Items

MTConnect represents equipment as a tree:

- A **Device** represents a machine or other piece of equipment (for example a three-axis mill).
- **Components** form the physical and logical structure beneath it (axes, controller, path, spindle, door, coolant system, sensors). Components may contain **compositions** for finer-grained parts (a motor and an amplifier within an axis).
- **Data items** are the measurable or reportable values attached to a component or device. Each data item has an `id` that is unique in the device model.

The agent's **probe** response returns this tree. It is the machine's self-description, so clients can discover what a machine provides without prior knowledge of its model.

#### Observation Categories

| Category | Nature | Examples | Notes |
| --- | --- | --- | --- |
| **Sample** | Continuous numeric value at a point in time | Axis position, spindle speed, load, temperature, feedrate | Has `units`. May be a time series (array of values at a sample rate) |
| **Event** | Discrete state or message | Execution state, controller mode, program name, tool number, part count, door state, availability | Value is text, enumeration, or integer |
| **Condition** | Health or alarm state | System, motion, temperature, and other faults | Has a level: `NORMAL`, `WARNING`, `FAULT`, or `UNAVAILABLE` |

All observations can report `UNAVAILABLE` when the source cannot provide a value (for example when the adapter loses its connection). This distinction between "no change" and "unknown" matters in analytics.

#### Important Data Item Attributes

| Attribute | Meaning |
| --- | --- |
| `id` | Unique identifier within the device model (referenced in streams) |
| `name` | Optional alias, often the original tag name |
| `type` / `subType` | Standardized semantic type and refinement (for example `POSITION` + `ACTUAL`) |
| `category` | `SAMPLE`, `EVENT`, or `CONDITION` |
| `units` / `nativeUnits` | Standard unit and the source's unit. The agent can convert when configured |
| `representation` | `VALUE` (default), `TIME_SERIES`, `DATA_SET`, `TABLE`, or `DISCRETE` |
| `coordinateSystem` | For example `MACHINE` or `WORK`, important for positions |
| `compositionId` | Attaches an item to a composition within a component |
| `statistic` | Indicates a derived value such as an average |
| `significantDigits` | Precision hint |

#### Example Device Model

**Example:** a simplified `Devices.xml` for a three-axis mill (attribute values and version namespace are illustrative)

```xml
<MTConnectDevices xmlns="urn:mtconnect.org:MTConnectDevices:2.5">
  <Header creationTime="2026-10-01T00:00:00Z" sender="agent-01" instanceId="1"
          version="2.5.0" bufferSize="131072"/>
  <Devices>
    <Device id="mill01" name="Mill01" uuid="8f3c2a10-5b7e-4a61-9d2f-3e6b1c7a0011">
      <DataItems>
        <DataItem category="EVENT" id="avail" type="AVAILABILITY"/>
        <DataItem category="EVENT" id="estop" type="EMERGENCY_STOP"/>
      </DataItems>
      <Components>
        <Axes id="axes" name="Axes">
          <Components>
            <Linear id="x" name="X">
              <DataItems>
                <DataItem category="SAMPLE" id="xpos" type="POSITION" subType="ACTUAL"
                          units="MILLIMETER" nativeUnits="MILLIMETER" coordinateSystem="MACHINE"/>
                <DataItem category="SAMPLE" id="xload" type="LOAD" units="PERCENT"/>
              </DataItems>
            </Linear>
            <Linear id="y" name="Y">
              <DataItems>
                <DataItem category="SAMPLE" id="ypos" type="POSITION" subType="ACTUAL"
                          units="MILLIMETER" nativeUnits="MILLIMETER" coordinateSystem="MACHINE"/>
              </DataItems>
            </Linear>
            <Linear id="z" name="Z">
              <DataItems>
                <DataItem category="SAMPLE" id="zpos" type="POSITION" subType="ACTUAL"
                          units="MILLIMETER" nativeUnits="MILLIMETER" coordinateSystem="MACHINE"/>
              </DataItems>
            </Linear>
            <Rotary id="spindle" name="S">
              <DataItems>
                <DataItem category="SAMPLE" id="sspeed" type="ROTARY_VELOCITY" subType="ACTUAL"
                          units="REVOLUTION/MINUTE"/>
                <DataItem category="SAMPLE" id="sload" type="LOAD" units="PERCENT"/>
                <DataItem category="EVENT" id="smode" type="ROTARY_MODE">
                  <Constraints><Value>SPINDLE</Value></Constraints>
                </DataItem>
              </DataItems>
            </Rotary>
          </Components>
        </Axes>
        <Controller id="cn" name="controller">
          <Components>
            <Path id="path1" name="path">
              <DataItems>
                <DataItem category="EVENT" id="exec" type="EXECUTION"/>
                <DataItem category="EVENT" id="mode" type="CONTROLLER_MODE"/>
                <DataItem category="EVENT" id="pgm" type="PROGRAM"/>
                <DataItem category="EVENT" id="line" type="LINE"/>
                <DataItem category="EVENT" id="tool" type="TOOL_NUMBER"/>
                <DataItem category="EVENT" id="pcount" type="PART_COUNT" subType="ALL"/>
                <DataItem category="SAMPLE" id="feed" type="PATH_FEEDRATE" subType="ACTUAL"
                          units="MILLIMETER/SECOND"/>
                <DataItem category="CONDITION" id="sys" type="SYSTEM"/>
                <DataItem category="CONDITION" id="motion" type="MOTION_PROGRAM"/>
              </DataItems>
            </Path>
          </Components>
        </Controller>
      </Components>
    </Device>
  </Devices>
</MTConnectDevices>
```

The exact set of valid types, sub-types, unit strings, and required attributes depends on the schema version. Validate your file against the published schema for the version you configure.

### Machine Tool Vocabulary

| Area | Typical Data Items | Analytics Use |
| --- | --- | --- |
| **Availability** | `AVAILABILITY`, `EMERGENCY_STOP`, `POWER_STATE` | Connectivity and readiness, separating "machine off" from "adapter down" |
| **Execution and mode** | `EXECUTION`, `CONTROLLER_MODE`, `FUNCTIONAL_MODE` | Utilization, run/idle/stop classification |
| **Program** | `PROGRAM`, `BLOCK`, `LINE`, `PROGRAM_COMMENT`, `ACTIVE_AXES` | Cycle segmentation, program-to-part traceability |
| **Motion** | `POSITION` (actual, commanded, target), `AXIS_FEEDRATE`, `PATH_FEEDRATE`, `ROTARY_VELOCITY` | Tool path analysis, feed override analysis |
| **Load and torque** | `LOAD`, `TORQUE`, `WATTAGE` | Tool wear and overload detection |
| **Tool** | `TOOL_NUMBER`, `TOOL_ASSET_ID`, cutting tool assets | Tool life, offset tracking, tool-to-part traceability |
| **Production** | `PART_COUNT`, `PART_ID`, `PROCESS_STATE`, `WORKHOLDING_ID` | Throughput, traceability, yield |
| **Safety and doors** | `DOOR_STATE`, `EMERGENCY_STOP` | Operator interaction analysis, safety event history |
| **Environment** | `TEMPERATURE`, `HUMIDITY` | Thermal compensation and quality correlation |
| **Energy** | Electrical power and energy items | Energy cost per part and per cycle |
| **Health** | `SYSTEM`, `MOTION_PROGRAM`, `TEMPERATURE`, `LOAD`, `POSITION` conditions | Alarm analytics and maintenance triggers |

Not every controller exposes every item. Coverage depends on the control's API, options, and the adapter implementation.

#### EXECUTION Lifecycle

```mermaid
stateDiagram-v2
    [*] --> READY
    READY --> ACTIVE : cycle start
    ACTIVE --> FEED_HOLD : feed hold
    FEED_HOLD --> ACTIVE : resume
    ACTIVE --> INTERRUPTED : interrupt or alarm
    INTERRUPTED --> ACTIVE : resume
    ACTIVE --> PROGRAM_STOPPED : programmed stop
    ACTIVE --> OPTIONAL_STOP : optional stop
    PROGRAM_STOPPED --> ACTIVE : resume
    OPTIONAL_STOP --> ACTIVE : resume
    ACTIVE --> READY : program end
    ACTIVE --> STOPPED : stop or reset
    STOPPED --> READY : reset complete
```

The diagram shows typical transitions. Actual behavior, and whether the agent sees every transition, depends on the controller and on adapter polling rate. A fast transition between two polls can be missed.

#### Conditions Semantics

Conditions behave differently from events and samples:

- A condition data item reports a **level** (`NORMAL`, `WARNING`, `FAULT`, `UNAVAILABLE`) plus optional `nativeCode`, `nativeSeverity`, a qualifier (for example `HIGH` or `LOW`), and a text message.
- The **current** response returns the **set of active conditions**. If three separate faults are active on the same data item, all three appear.
- A fault clears when the source reports `NORMAL`, or the same native code with `NORMAL`, depending on adapter behavior.
- `UNAVAILABLE` means the source is unknown, not healthy. Treat it differently from `NORMAL`.

### Assets

Some information is not a continuous stream but a structured document with its own lifecycle. MTConnect represents these as **assets**, stored by the agent and retrieved through asset requests.

| Asset Type | Purpose |
| --- | --- |
| **CuttingTool** and **CuttingToolArchetype** | Tool definition and instance data (geometry, measurements, life counters, status). The model draws on ISO 13399 concepts |
| **File** and **FileArchetype** | References to program files, setup sheets, or other documents |
| **QIF document wrapper** | Quality Information Framework data (inspection plans and results) |
| **RawMaterial** | Stock material information |
| **Fixture / workholding and Pallet** | Workholding and pallet descriptions, as supported by the version |
| **Part, Process, Task** | Production-related assets, as defined in recent versions |

Assets are addressed by an `assetId`, change through `ASSET_CHANGED` and `ASSET_REMOVED` events in the observation stream, and are **not** limited to the circular buffer, because they are stored in a separate asset store with its own capacity (for example `MaxAssets` in the reference agent). Clients watch for asset-changed events and fetch the updated document.

### Interface Interaction Model

Part 5 defines a request/response protocol between two devices that coordinate through observable state (for example a machine tool and a bar feeder, door actuator, or robot). Each side publishes its state through MTConnect data items, and the partner observes them. The coordination is modeled as states such as `READY`, `ACTIVE`, and `FAIL` for requests like opening a door or feeding material. In practice, acting on these requests requires a controlled write or signaling path outside pure read-only monitoring, so implementations need careful safety and security design [Inference].

### The Agent

#### Responsibilities

- Load the device model (`Devices.xml`) and publish it through `probe`.
- Receive observations from one or more adapters and assign a **sequence number** to each.
- Store observations in a fixed-size **circular buffer** and serve them by sequence range.
- Store assets and serve them through asset requests.
- Publish through HTTP (optionally TLS) and through optional sinks such as MQTT.

#### Buffer, Sequence Numbers, and Retention

Every observation gets a monotonically increasing sequence number. The agent keeps the latest $B$ observations. In the reference agent, the buffer size setting is expressed as a power of two. With a buffer exponent $n$: [github](https://github.com/mtconnect/cppagent)

$$B = 2^{n}$$

For an aggregate observation rate $r$ (observations per second across all devices feeding that agent), the approximate retention time is:

$$t_{\text{ret}} = \frac{B}{r}$$

**Example:** `BufferSize = 17` gives $B = 2^{17} = 131{,}072$ observations. At an aggregate $r = 200$ observations per second:

$$t_{\text{ret}} = \frac{131072}{200} \approx 655\ \text{s} \approx 10.9\ \text{minutes}$$

A client that falls behind by more than $t_{\text{ret}}$ requests sequence numbers that are no longer available. The agent answers with an `OUT_OF_RANGE` error, and the client must resynchronize from `current`. The buffer is **not** a historian. Persist data to a database or broker if you need history.

#### HTTP Requests

| Request | Path (illustrative) | Returns |
| --- | --- | --- |
| **probe** | `/probe` or `/{device}/probe` | `MTConnectDevices` document (the model) |
| **current** | `/current` | Latest value of every data item (snapshot), or value at a given sequence with `at` |
| **sample** | `/sample` | Observations in a sequence range, in order |
| **assets** | `/assets`, `/asset/{assetId}` | `MTConnectAssets` documents |
| **error** | (returned on failure) | `MTConnectError` document |

Common query parameters:

| Parameter | Used with | Purpose |
| --- | --- | --- |
| `path` | current, sample | XPath-style filter to select components or data items |
| `at` | current | Snapshot at a specific sequence number |
| `from` | sample | First sequence number to return |
| `count` | sample | Maximum number of observations (positive forward, negative backward) |
| `interval` | current, sample | Milliseconds between pushes, turning the request into a **stream** (multipart response) |
| `heartbeat` | streams | Interval to send keepalive documents when no data changed |

The response **header** carries the information clients need to stay in sync:

| Header attribute | Meaning |
| --- | --- |
| `instanceId` | Changes when the agent restarts, signaling that sequence numbers reset |
| `firstSequence` / `lastSequence` | Range currently held in the buffer |
| `nextSequence` | Sequence to request next for gap-free reading |
| `bufferSize` | Buffer capacity |
| `creationTime` | Time the document was created |
| `version` | Schema or agent version information |

**Example:** request the latest position and execution data

```bash
curl -s "http://agent.plant.local:5000/Mill01/current?path=//DataItem[@type='POSITION' or @type='EXECUTION']"
```

**Output** (abbreviated and illustrative)

```xml
<MTConnectStreams xmlns="urn:mtconnect.org:MTConnectStreams:2.5">
  <Header creationTime="2026-10-01T09:15:02Z" sender="agent-01"
          instanceId="1759310000" version="2.5.0"
          bufferSize="131072" firstSequence="1" lastSequence="88123" nextSequence="88124"/>
  <Streams>
    <DeviceStream name="Mill01" uuid="8f3c2a10-5b7e-4a61-9d2f-3e6b1c7a0011">
      <ComponentStream component="Linear" name="X" componentId="x">
        <Samples>
          <Position dataItemId="xpos" sequence="88101" timestamp="2026-10-01T09:15:01.850Z"
                    subType="ACTUAL">123.4500</Position>
        </Samples>
      </ComponentStream>
      <ComponentStream component="Path" name="path" componentId="path1">
        <Events>
          <Execution dataItemId="exec" sequence="88090"
                     timestamp="2026-10-01T09:14:58.120Z">ACTIVE</Execution>
        </Events>
      </ComponentStream>
    </DeviceStream>
  </Streams>
</MTConnectStreams>
```

**Example:** a condition in a stream (illustrative)

```xml
<Condition>
  <Fault dataItemId="sys" type="SYSTEM" nativeCode="2001" nativeSeverity="HIGH"
         sequence="88120" timestamp="2026-10-01T09:15:00.300Z">Spindle overload</Fault>
</Condition>
```

#### Recommended Client Synchronization Algorithm

1. Request `probe` once and cache the model, keyed by device UUID and `instanceId`.
2. Request `current`. Store `nextSequence` and `instanceId`.
3. Loop: request `sample?from={nextSequence}&count=...` (or use an `interval` stream). Process observations in order and update `nextSequence` from the header.
4. If `instanceId` changes or the agent returns `OUT_OF_RANGE`, go to step 2 and treat the gap as data loss (mark it in storage).
5. If the agent or network is unreachable, back off with jitter and resynchronize on reconnect.

### Adapters and SHDR

#### Role of the Adapter

An adapter reads from the controller or sensor through its native interface (a vendor API, a PLC protocol, OPC UA, Modbus, or a direct I/O read) and emits observations in a form the agent understands. Some controls include an embedded agent or an integrated adapter. Others need an external adapter running on a gateway.

#### SHDR Protocol

SHDR is a simple, low-overhead text streaming format created for MTConnect, intended for controls and legacy equipment that cannot easily support MQTT or HTTP. The agent connects to the adapter's TCP port (commonly 7878), and the adapter sends pipe-delimited lines. [github](https://github.com/mtconnect/cppagent)

| Line Form | Meaning |
| --- | --- |
| `timestamp|key|value` | One observation (event or sample) |
| `timestamp|key1|value1|key2|value2` | Multiple observations sharing one timestamp |
| `timestamp|key|level|nativeCode|nativeSeverity|qualifier|message` | Condition |
| `timestamp|key|UNAVAILABLE` | Value unknown |
| `timestamp|key|count|rate|v1 v2 v3 ...` | Time-series observation |
| `timestamp|key|k1=v1 k2=v2` | Data set observation |
| `timestamp|@ASSET@|assetId|type|<xml>` | Asset update |
| `* PING` (agent) and `* PONG <ms>` (adapter) | Heartbeat |
| `* key: value` | Adapter metadata commands (for example device name or UUID) |

The `key` is the data item `id` or `name` in `Devices.xml`. The timestamp is ISO 8601 UTC. If omitted, the agent stamps the observation on arrival, which loses the source timing. SHDR also defines variations (for example device-prefixed keys for multi-device adapters and protocol version settings), so confirm the syntax against the agent version in use.

**Example:** SHDR stream from an adapter

```text
2026-10-01T09:14:58.120Z|avail|AVAILABLE|exec|ACTIVE|mode|AUTOMATIC
2026-10-01T09:14:58.120Z|pgm|O1234|line|120|tool|7
2026-10-01T09:15:01.850Z|xpos|123.4500|ypos|-45.2100|zpos|10.0000
2026-10-01T09:15:01.850Z|sspeed|8000|sload|37.5
2026-10-01T09:15:00.300Z|sys|fault|2001|HIGH||Spindle overload
2026-10-01T09:15:10.000Z|sys|normal||||
```

#### Minimal Python SHDR Adapter

**Example:** an illustrative skeleton that serves values to an agent (error handling and reconnection kept short)

```python
import socket, threading, time
from datetime import datetime, timezone

HOST, PORT = "0.0.0.0", 7878
clients, lock = [], threading.Lock()

def ts() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%f")[:-3] + "Z"

def send_all(line: str) -> None:
    data = (line + "\n").encode()
    with lock:
        for c in clients[:]:
            try:
                c.sendall(data)
            except OSError:
                clients.remove(c)

def handle(conn: socket.socket) -> None:
    with lock:
        clients.append(conn)
    # Send initial state so the agent does not show stale or unavailable data
    conn.sendall((f"{ts()}|avail|AVAILABLE|exec|READY|mode|AUTOMATIC\n").encode())
    buf = b""
    try:
        while True:
            chunk = conn.recv(1024)
            if not chunk:
                break
            buf += chunk
            while b"\n" in buf:
                line, buf = buf.split(b"\n", 1)
                if line.strip().startswith(b"* PING"):
                    conn.sendall(b"* PONG 10000\n")   # agent expects heartbeat replies
    finally:
        with lock:
            if conn in clients:
                clients.remove(conn)
        conn.close()

def read_controller() -> dict:
    # Replace with vendor API calls. Return engineering units.
    return {"xpos": 123.45, "ypos": -45.21, "zpos": 10.0, "sspeed": 8000, "sload": 37.5}

def publisher() -> None:
    last = {}
    while True:
        vals = read_controller()
        changed = {k: v for k, v in vals.items() if last.get(k) != v}   # report by exception
        if changed:
            send_all(ts() + "|" + "|".join(f"{k}|{v}" for k, v in changed.items()))
            last.update(changed)
        time.sleep(0.1)

threading.Thread(target=publisher, daemon=True).start()
srv = socket.create_server((HOST, PORT))
while True:
    conn, _ = srv.accept()
    threading.Thread(target=handle, args=(conn,), daemon=True).start()
```

The adapter is responsible for sending `UNAVAILABLE` when the control connection fails, for timestamping at the source when possible, and for restating full state after reconnection.

### Agent Configuration

The reference C++ agent is configured by an `agent.cfg` file. Agent version 2.0 was a rearchitecture that added TLS, an MQTT adapter, and a Ruby interpreter. Version 2.1 added an MQTT sink, agent restart, and a second JSON format. Version 2.3 added JSON ingress to the MQTT adapter. [github](https://github.com/mtconnect/cppagent_dev)[github](https://github.com/virajdere/cppagent)

**Example:** minimal configuration for one SHDR adapter (key names from the reference agent, simplified)

```text
Devices = Devices.xml
Port = 5000
ServerIp = 0.0.0.0
BufferSize = 17
MaxAssets = 1024
AllowPut = false
MonitorConfigFiles = true

Adapters {
    Mill01 {
        Host = 192.168.10.21
        Port = 7878
    }
}
```

Keep `AllowPut = false` unless you deliberately need write endpoints and have protected them.

#### MQTT Output

The agent can publish to an MQTT broker as a **sink**, and can ingest from MQTT as a **source** (adapter). Sink defaults in the reference agent use topic patterns of the form MTConnect/Probe/[device], MTConnect/Current/[device], MTConnect/Sample/[device], and MTConnect/Asset/[device], plus an availability topic under the probe topic, and a configurable MQTT quality of service. [github](https://github.com/mtconnect/cppagent/wiki/Configuration-Parameters)

**Example:** illustrative sink section (key names vary between agent versions, so confirm against the configuration reference)

```text
Sinks {
    MqttService {
        MqttHost = broker.plant.local
        MqttPort = 8883
        MqttTls = true
        MqttQOS = 1
    }
}
```

Design choices for MQTT output:

- **Topic layout:** align with your site's namespace conventions (for example ISA-95 hierarchy), either by configuring topics or by remapping in a gateway.
- **Payload format:** JSON is easier to consume in IT systems than XML. Verify which JSON format version your agent and consumers expect.
- **Retained messages:** useful for probe and availability state so late subscribers get the model immediately.
- **QoS:** QoS 1 is a common balance for telemetry. Consumers should tolerate duplicates.

### Client Example: Stream and Compute State Durations

**Example:** Python client that synchronizes correctly and accumulates time per `EXECUTION` state

```python
import time, requests
import xml.etree.ElementTree as ET
from collections import defaultdict
from datetime import datetime

BASE = "http://agent.plant.local:5000/Mill01"
session = requests.Session()

def header(root):
    return next(e for e in root.iter() if e.tag.endswith("}Header") or e.tag == "Header")

def parse_ts(s: str) -> datetime:
    return datetime.fromisoformat(s.replace("Z", "+00:00"))

def resync():
    r = session.get(f"{BASE}/current", timeout=5)
    r.raise_for_status()
    root = ET.fromstring(r.content)
    h = header(root)
    return root, int(h.get("nextSequence")), h.get("instanceId")

def executions(root):
    # Wildcard namespace works in ElementTree for Python 3.8+
    for e in root.iterfind(".//{*}Execution"):
        yield int(e.get("sequence")), parse_ts(e.get("timestamp")), (e.text or "UNAVAILABLE")

durations = defaultdict(float)
last_state, last_time = None, None

root, next_seq, instance = resync()
for _, t, s in sorted(executions(root)):
    last_state, last_time = s, t

while True:
    try:
        r = session.get(f"{BASE}/sample",
                        params={"from": next_seq, "count": 1000, "path": "//DataItem[@type='EXECUTION']"},
                        timeout=10)
        root = ET.fromstring(r.content)
        if root.find(".//{*}OUT_OF_RANGE") is not None or r.status_code != 200:
            root, next_seq, instance = resync()      # data gap: mark it in storage
            continue
        h = header(root)
        if h.get("instanceId") != instance:
            root, next_seq, instance = resync()
            continue
        for _, t, s in sorted(executions(root)):
            if last_state is not None:
                durations[last_state] += (t - last_time).total_seconds()
            last_state, last_time = s, t
        next_seq = int(h.get("nextSequence"))
    except requests.RequestException:
        time.sleep(2)           # add jittered exponential backoff in production
    time.sleep(1)
```

In production, use `interval` streaming or a broker subscription instead of polling, persist `nextSequence`, and record gaps explicitly.

### Machine Tool Analytics

#### Utilization and OEE

**Overall Equipment Effectiveness (OEE)** combines availability $A$, performance $P$, and quality $Q$:

$$\text{OEE} = A \times P \times Q$$

MTConnect can supply most of the inputs:

- **Availability** from `AVAILABILITY`, `EXECUTION`, `CONTROLLER_MODE`, and planned-production calendars:

$$A = \frac{t_{\text{run}}}{t_{\text{planned}}}$$

where $t_{\text{run}}$ is the time the machine is ready or active under the chosen definition.

- **Performance** from part counts and ideal cycle time $T_{\text{ideal}}$:

$$P = \frac{T_{\text{ideal}} \cdot N_{\text{total}}}{t_{\text{run}}}$$

- **Quality** from good versus total parts (`PART_COUNT` sub-types, QIF results, or external quality systems):

$$Q = \frac{N_{\text{good}}}{N_{\text{total}}}$$

**Example:** an 8-hour shift (28,800 s) with 26,000 s planned production time, 21,000 s in `ACTIVE`, an ideal cycle of 90 s, 210 parts made, and 204 good:

$$A = \frac{21000}{26000} \approx 0.808, \quad P = \frac{90 \times 210}{21000} = 0.900, \quad Q = \frac{204}{210} \approx 0.971$$



$$\text{OEE} \approx 0.808 \times 0.900 \times 0.971 \approx 0.706$$

So OEE is about 70.6 percent. Which states count as "run" (for example whether `FEED_HOLD` counts) is a policy decision, so document your definition.

#### Cycle Segmentation

Cycle boundaries can be inferred from combinations of events:

1. `EXECUTION` transitions into `ACTIVE`.
2. `PROGRAM` name, `LINE`, or `BLOCK` changes (for example a program-end block).
3. `PART_COUNT` increments.
4. Optional `PROCESS_STATE` or `WORKHOLDING_ID` changes.

Part count increments can lag the actual end of a cycle, depending on when the controller updates the counter. Reconcile with `EXECUTION` transitions when precision matters [Inference: controller-dependent].

#### Tool and Health Analytics

- **Tool life**: combine `TOOL_NUMBER` or `TOOL_ASSET_ID` changes with cutting time (time in `ACTIVE` while a tool is loaded) and cutting-tool asset life counters.
- **Load trend analysis**: track `LOAD` and `TORQUE` windows against baselines for each program and tool.
- **Alarm analytics**: count and classify condition transitions by `nativeCode`, time to clear, and recurrence.
- **Energy**: join power and energy samples with cycle boundaries for energy per part.

### Integration with Messaging and Interoperability Layers

#### Patterns

| Pattern | Description | Trade-offs |
| --- | --- | --- |
| **Pull from agent** | Consumers call `current` and `sample` over HTTP | Simple and standard. Polling load and the agent buffer limit scale |
| **Stream from agent** | Long-lived `interval` HTTP stream | Lower latency than polling. Needs connection management |
| **Agent MQTT sink** | Agent publishes to a broker | Decouples consumers and supports fan-out. Topic and payload design are yours |
| **Gateway normalization** | An edge service reads agents and republishes in a site-standard schema | Adds control over naming, units, and quality. Another component to operate |
| **Kafka ingestion** | Agent or gateway produces to Kafka topics | Durable replay and stream processing for plant-wide analytics |
| **OPC UA bridge** | Map MTConnect model to an OPC UA server | Reaches OPC UA-only clients. Mapping fidelity varies |

#### Mapping to a Unified Namespace

A **Unified Namespace (UNS)** is an architectural pattern that publishes all operational data into one hierarchical topic space, usually on MQTT. A gateway can map MTConnect structure into it:

```text
<enterprise>/<site>/<area>/<line>/<cell>/<device>/<component>/<dataItemType>[/<subType>]
example: acme/plant1/machining/line2/cell4/Mill01/Axes/X/POSITION/ACTUAL
```

Carry the data item `id`, units, source timestamp, and condition qualifiers in the payload so that downstream consumers do not need to consult the probe model.

#### Relationship to OPC UA and umati

OPC UA is a client/server and pub/sub industrial standard with a typed address space. The OPC Foundation and the MTConnect Institute collaborated on an OPC UA companion specification that maps MTConnect concepts into OPC UA [Unverified: exact specification numbering and the coverage of current MTConnect versions]. Separately, the **umati** initiative (VDW and partners) promotes OPC UA for machine tools, supported by the OPC UA Machine Tools companion specification.

| Attribute | MTConnect | OPC UA for Machine Tools (umati) | MQTT with Sparkplug B | Vendor APIs (FOCAS and others) |
| --- | --- | --- | --- | --- |
| Direction | Read-only by design | Read and (optionally) method calls | Publish/subscribe | Often read and write |
| Semantics | Standard vocabulary for discrete manufacturing | Standard machine tool information model | Payload conventions, not machine semantics | Vendor-specific |
| Transport | HTTP (plus MQTT and other sinks) | OPC UA binary or pub/sub | MQTT | Proprietary |
| Typical deployment | Edge or cell-level agent | Native server in the control | Edge and broker tier | Adapter internals |
| Best for | Monitoring and cross-vendor analytics with low integration cost | Rich, typed access and controlled interaction | Fan-out and event streaming | Extracting data from a specific control |

These are complementary. Many plants run a vendor API inside an adapter, publish through MTConnect, forward to MQTT or Kafka, and expose selected data through OPC UA or a digital-twin layer.

#### Relationship to the Asset Administration Shell

The **Asset Administration Shell (AAS)** is the Industrie 4.0 standardized digital-twin container that holds identity, submodels, and semantics for an asset. MTConnect data can feed AAS submodels (for example operational data for a machine's shell), and MTConnect asset documents such as cutting tools can be referenced or mapped into AAS submodels. A bridge must carry units, quality, and time, and should avoid pushing high-rate streams through the AAS API [Inference: design guidance].

### Security

MTConnect's read-only design lowers risk, but machine data still has value and exposure:

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Unauthenticated SHDR port exposed | Anyone on the network can read or feed observations | Bind adapters to localhost or an isolated VLAN, and firewall agent-to-adapter paths |
| Unprotected HTTP agent | Disclosure of production data, program names, and tool data | Use TLS, authentication at a reverse proxy, and network segmentation |
| Write endpoints enabled | Unauthorized changes to agent data or assets | Keep `AllowPut` disabled, or restrict it strictly |
| Injection of false observations | Wrong analytics or hidden faults | Authenticate and isolate adapter links. Validate data ranges |
| Sensitive content in program or asset data | Intellectual property exposure | Filter or hash program names, blocks, and embedded documents before leaving the plant |
| Agent availability loss | Blind spots in monitoring | Redundant collection, health checks, and alerting on `UNAVAILABLE` |
| Cross-zone exposure | Attack path from IT to machines | Zone and conduit design per IEC 62443, with the agent or gateway acting as a controlled conduit |

The reference agent supports TLS for its HTTP server and TLS to an MQTT broker. Use certificate-based identity per agent, rotate certificates, and store credentials in a secret manager. Keep machine-control networks isolated from the agent's upstream interface, preferably with outbound-initiated connections and a DMZ for data leaving the plant.

### Capacity and Sizing

#### Observation Rate and Bandwidth

For $M$ machines each producing $n$ changing data items at an average update rate $f$ (Hz):

$$r_{\text{total}} = M \cdot n \cdot f$$

**Example:** 50 machines, 25 changing items each, 4 Hz average:

$$r_{\text{total}} = 50 \times 25 \times 4 = 5000\ \text{observations/s}$$

If an XML observation is roughly 200 bytes on the wire, the stream rate is about 1 MB/s [Inference: per-observation size depends on element names, attributes, and formatting]. JSON over MQTT may be smaller or larger depending on payload design. Compression at the broker or HTTP layer helps.

#### Buffer Sizing

Use one agent per machine or per small group so that buffer retention is predictable:

$$B \ge r \cdot t_{\text{outage,client}}$$

where $t_{\text{outage,client}}$ is the longest client outage you want to recover from without a gap. For $r = 100$ observations per second and a 30-minute tolerance, $B \ge 180{,}000$, so the next power-of-two exponent is 18 ($2^{18} = 262{,}144$).

#### Polling Load

If $C$ clients each issue $q$ requests per second to one agent, agent request load is $C \cdot q$. Prefer streaming or broker fan-out for many consumers rather than many pollers.

### Deployment Patterns

| Pattern | When to Use | Notes |
| --- | --- | --- |
| **Embedded agent in control** | Modern controls with native MTConnect | Least hardware. Limited customization and vendor-specific feature coverage |
| **Agent per machine on a cell PC** | Mixed fleets with external adapters | Clear failure domains and simple buffer sizing |
| **Central agent for many adapters** | Small plants and pilots | One buffer for all machines. A single point of failure |
| **Agent-to-agent aggregation** | Multi-cell or multi-site consolidation | Agents can read from other agents. Watch identifier and UUID uniqueness |
| **Containerized agent and gateway** | Edge orchestration (Docker, K3s) | Mount configuration and model files. Monitor restarts, which change `instanceId` |
| **Gateway plus broker** | Plant-wide analytics and IT integration | Normalizes naming and payloads before broker publication |

Practical deployment notes:

- Give each device a stable, unique **UUID** and a consistent naming convention, because those identifiers anchor history.
- Keep machine clocks and gateways synchronized (NTP, or PTP where needed), and prefer source timestamps from the adapter in UTC.
- Monitor the pipeline itself: adapter connection state, agent buffer occupancy, time since last observation, and consumer lag.
- Use a public or local demo agent and sample datasets for client development, but do not depend on third-party demo endpoints being available.

### Testing and Validation

- **Schema validation:** validate `Devices.xml` and streams against the XSD for the target version. The reference agent offers validation options.
- **Model review:** check each data item's type, sub-type, units, and category against the current information model. Reject ad-hoc types that do not exist in the standard, or label them as extensions.
- **Replay tests:** feed recorded SHDR files into an agent and compare outputs across agent versions.
- **Failure tests:** disconnect the adapter (expect `UNAVAILABLE`), restart the agent (expect a new `instanceId`), and overrun the buffer (expect `OUT_OF_RANGE` handling).
- **Timing tests:** compare source timestamps, agent receipt times, and consumer times to quantify latency and clock skew.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Polling `current` only | Missed short transitions and alarms | Use `sample` with sequence tracking or streaming |
| Ignoring `instanceId` changes | Corrupt history after agent restart | Resynchronize and mark gaps |
| Treating `UNAVAILABLE` as zero or normal | Wrong utilization and false health | Model unknown as a separate state |
| Undersized buffer | `OUT_OF_RANGE` and lost data | Size from observation rate and outage tolerance |
| Stamping data at the agent instead of the adapter | Inaccurate durations and sequence | Emit source timestamps from the adapter |
| Mismatched units | Wrong engineering values | Declare `units` and `nativeUnits`, and enable conversion deliberately |
| Invented data item types | Breaks interoperability and validation | Use standard types, or document extensions |
| Exposing SHDR or agent ports broadly | Data exposure and injection risk | Segment networks and require TLS and authentication upstream |
| Duplicate UUIDs across cloned machines | History merged across unrelated machines | Enforce unique UUIDs per device |
| Treating the agent as a historian | Data loss beyond buffer retention | Persist to a database or broker |
| Computing OEE from `CONTROLLER_MODE` alone | Overstated utilization | Combine `EXECUTION`, mode, part counts, and planned time |
| Assuming all controls expose the same items | Gaps in analytics | Maintain a per-model coverage matrix |
| Enabling write endpoints by default | Security and integrity risk | Keep disabled unless justified and protected |

Behavior and defaults differ between standard versions, agent versions, adapter implementations, and controller firmware. Verify against the documentation for the exact versions you deploy.

### End-to-End Design Checklist

1. Define the use cases (OEE, tool tracking, alarm analytics, energy) and list the required data items.
2. Choose a standard version and schema for your device models, and confirm agent support.
3. Inventory controllers and pick an adapter approach for each (native, vendor API, OPC UA-based, sensor add-on).
4. Author `Devices.xml` with stable UUIDs, standard types and units, and a consistent component hierarchy.
5. Emit source-timestamped observations, and handle `UNAVAILABLE` and reconnection state restoration in every adapter.
6. Size the agent buffer and plan for asset storage capacity.
7. Decide the upstream path (REST pull, stream, MQTT sink, gateway to Kafka) and define topic and payload conventions.
8. Persist observations to a time-series or event store, and record gaps explicitly.
9. Implement cycle, utilization, and OEE logic with documented state definitions.
10. Secure ports, TLS, authentication, and network zones, and keep write endpoints off.
11. Validate schemas, test failure modes, and measure end-to-end latency and clock skew.
12. Monitor adapters, agents, and consumers, and manage versions and model changes through change control.

**Key Points**

- MTConnect is an open, read-only semantic standard for equipment data, used widely on CNC machine tools, with a device model, observation model, asset model, and interface model.
- The architecture is machine or controller, adapter, agent, and consumer. The agent assigns sequence numbers and serves data through probe, current, sample, and asset requests.
- Data items are samples (numeric), events (discrete), and conditions (health with levels). `UNAVAILABLE` means unknown, not normal.
- Correct clients track `nextSequence` and `instanceId`, and handle `OUT_OF_RANGE` by resynchronizing. The agent's circular buffer is not a historian.
- SHDR is a simple pipe-delimited text protocol from adapter to agent. Modern agents also support MQTT ingestion and publication.
- Machine tool analytics such as OEE, cycle segmentation, tool life, and alarm statistics depend on careful state definitions and source timestamps.
- MTConnect complements OPC UA, MQTT, Kafka, and the Asset Administration Shell. A gateway typically normalizes naming and payloads for plant-wide use.
- Security relies on network segmentation, TLS, authentication at the edge, disabled write endpoints, and filtering of sensitive program data.

**Conclusion**

MTConnect gives machine tool data a common vocabulary and a low-cost path from the controller to the rest of the plant. A well-designed deployment combines a validated device model, source-timestamped adapters, correctly sized agents, and a durable upstream path to a broker or database. The standard's strengths are semantic consistency and simple integration for monitoring and analytics. Its limits are equally clear. It is not a control protocol, not a historian, and not a substitute for security architecture, and feature coverage varies by controller and version. Used alongside OPC UA, MQTT, and digital-twin standards, it provides the machine-level foundation for utilization tracking, tool and health analytics, and cross-vendor shop-floor visibility.

**Related Topics**

- MTConnect device models, compositions, and information model extensions
- MTConnect Cutting Tool assets and ISO 13399 concepts
- SHDR protocol details, adapter development, and the MQTT adapter
- MTConnect Interface Interaction Model for machine-to-automation coordination
- MTConnect agent deployment, containers, and agent aggregation
- MQTT and Sparkplug B for machine telemetry and Unified Namespace design
- Kafka and streaming pipelines for machine data
- OPC UA for Machine Tools (umati) and MTConnect-to-OPC UA mapping
- Asset Administration Shell submodels for machine operational data
- OEE calculation, downtime classification, and production analytics
- Time-series storage for machine data (retention, downsampling, gap handling)
- Predictive maintenance and tool-wear models from load and vibration data
- IEC 62443 zones and conduits for machine data egress
- QIF and inspection data integration with MTConnect assets
- Clock synchronization (NTP, PTP) for machine data timestamps