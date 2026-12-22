## MTConnect and umati for Machine Tools


### Introduction and Scope

Machine tools (CNC mills, lathes, grinders, machining centers) are the most data-rich assets on a metal-cutting shop floor, but historically each controller vendor exposed data through a proprietary protocol and a proprietary vocabulary. **Semantic interoperability** means that two systems agree on the *meaning* of exchanged data (for example, that "Execution = ACTIVE" means the same thing on every machine), not only on the byte format. This topic covers the two dominant machine-tool interoperability efforts:

- **MTConnect**: an open, royalty-free, read-only standard for describing and streaming manufacturing equipment data over HTTP (XML/JSON), maintained by the MTConnect Institute.
- **umati** (universal machine tool interface): an initiative led by the VDW (German Machine Tool Builders' Association) together with the OPC Foundation. It promotes a standardized OPC UA interface based on the **OPC UA Companion Specification for Machine Tools** (OPC 40501-1).

**Refresher: OPC UA and Companion Specifications.** OPC UA (IEC 62541) is a platform-independent, service-oriented architecture with a built-in information-modeling framework and security model. A *Companion Specification* is a domain-specific information model (object types, variables, methods, enumerations, references) defined on top of OPC UA, so that every compliant server exposes the same structure and semantics for that domain.

**Key Points**

- MTConnect defines a *vocabulary and a pull-oriented HTTP protocol*. It is read-only by design (no control commands) and has a very low adoption barrier.
- umati/OPC UA Machine Tools defines a *typed information model on a rich service stack*: subscriptions, methods, alarms and conditions, security with certificates, and PubSub.
- Both standardize semantics. They differ in transport, data model expressiveness, security, and ecosystem.
- Real plants frequently run both: MTConnect for brownfield and analytics pipelines, OPC UA/umati for native controller interfaces and vendor-neutral MES/SCADA integration.
- Mapping between the two is possible but is a semantic mapping exercise, not a trivial format conversion.

---

### The Machine Tool Integration Problem

| Challenge | Consequence | How the standards help |
| --- | --- | --- |
| Proprietary controller protocols | One driver per vendor/model | A single, vendor-neutral interface |
| Different names for the same concept | Custom mapping per machine | Standardized vocabulary or information model |
| Different units and coordinate conventions | Wrong analytics results | Mandatory units, coordinate-system attributes, typed variables |
| Brownfield fleet of mixed age | Not all machines can run an OPC UA server | Adapters/agents (MTConnect) or gateways |
| Cybersecurity requirements | Unsecured shop-floor ports | OPC UA security, network segmentation, TLS proxies |

---

### MTConnect

#### History and Governance

- Announced at IMTS 2008 by the Association For Manufacturing Technology (AMT), building on research from UC Berkeley and Georgia Tech.
- Maintained by the MTConnect Institute as an open standard; the schemas and specification documents are freely downloadable.
- The standard has evolved through a 1.x series and a 2.x series, with frequent minor releases that add data item types and capabilities. [Unverified] The current latest version should be checked at mtconnect.org before deployment, because this changes regularly.
- A reference open-source agent (`cppagent`, C++) is maintained on GitHub, and other implementations exist (for example .NET and Java based).

#### Architecture

MTConnect separates the equipment, a translation layer, an HTTP server, and the consuming applications.

```mermaid
flowchart LR
    subgraph EQUIP["Equipment layer"]
        M["Machine Tool: CNC, PLC, sensors"]
    end
    subgraph EDGE["Edge layer"]
        A["Adapter (SHDR over TCP, or vendor API)"]
        G["MTConnect Agent: circular buffer, HTTP server"]
    end
    subgraph APPS["Application layer"]
        D["Dashboards"]
        E["MES / ERP"]
        F["Analytics / ML"]
        Q["MQTT broker / UNS"]
    end
    M --> A
    A -->|"SHDR text lines"| G
    G -->|"HTTP + XML/JSON: probe, current, sample, asset"| D
    G --> E
    G --> F
    G -->|"MQTT sink (agent-dependent)"| Q
```

| Element | Role |
| --- | --- |
| **Device / Equipment** | The machine tool and its controller; the source of raw data. |
| **Adapter** | Reads native data (FOCAS-like APIs, Modbus, OPC UA, PLC tags, etc.) and emits it to the agent. Many agents accept the simple text protocol **SHDR**. |
| **Agent** | Holds the device model (`Devices.xml`), stores observations in a fixed-size circular buffer with monotonically increasing sequence numbers, and serves them over HTTP. |
| **Application** | Any HTTP client that consumes the XML or JSON documents. |

#### Information Model

The MTConnect model is a hierarchy: **Device → Components → DataItems**.

- **Components** represent physical or logical parts: `Axes`, `Linear`, `Rotary`, `Controller`, `Path`, `Systems`, `Door`, `Coolant`, and so on.
- **DataItems** describe what can be reported. Each has an `id`, a `type`, an optional `subType`, a `category`, and often `units`.

| Category | Meaning | Example types | Value shape |
| --- | --- | --- | --- |
| `SAMPLE` | Continuously varying numeric value | `POSITION`, `LOAD`, `ROTARY_VELOCITY`, `TEMPERATURE` | Number (or `UNAVAILABLE`) |
| `EVENT` | Discrete state or message | `EXECUTION`, `CONTROLLER_MODE`, `PROGRAM`, `AVAILABILITY`, `EMERGENCY_STOP` | Controlled vocabulary value or string |
| `CONDITION` | Health/alarm status with severity | `SYSTEM`, `TEMPERATURE`, `MOTION_PROGRAM` | `Normal`, `Warning`, `Fault`, `Unavailable` |

Key semantic elements:

- **Execution** values include `ACTIVE`, `READY`, `INTERRUPTED`, `FEED_HOLD`, `STOPPED`, `OPTIONAL_STOP`, `PROGRAM_STOPPED`, `PROGRAM_COMPLETED`, `WAIT`, and `UNAVAILABLE`. This is the foundation for utilization calculations.
- **UNAVAILABLE** is a first-class value, reported when the agent cannot obtain data (for example, the adapter disconnected). Consumers must handle it explicitly.
- **Assets** are non-streaming, versioned entities such as `CuttingTool`, `CuttingToolArchetype`, `File`, `Fixture`, `Part`, and `Process`. They are retrieved through `/assets`.
- **Sequence numbers and buffer.** Every observation receives a sequence number. The `Header` of each response carries `instanceId`, `bufferSize`, `firstSequence`, `lastSequence`, and `nextSequence`.

**Spindle naming note.** Older versions use `SPINDLE_SPEED`. Newer 2.x versions model spindle speed as `ROTARY_VELOCITY` on a `Rotary` component. This is version-dependent, so check the target agent's schema version.

#### Devices.xml Example

**Example**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<MTConnectDevices xmlns="urn:mtconnect.org:MTConnectDevices:2.3"
                  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <Header creationTime="2026-01-01T00:00:00Z" sender="localhost"
          instanceId="1" version="2.3.0.0" bufferSize="131072"/>
  <Devices>
    <Device id="d1" name="Mill01" uuid="mill01-8f1c2d">
      <Description manufacturer="ExampleMachines" model="VMC-500"
                   serialNumber="SN-0001">3-axis vertical machining center</Description>
      <DataItems>
        <DataItem id="avail" type="AVAILABILITY" category="EVENT"/>
      </DataItems>
      <Components>
        <Axes id="axes" name="Axes">
          <Components>
            <Linear id="x" name="X">
              <DataItems>
                <DataItem id="Xpos" type="POSITION" subType="ACTUAL"
                          category="SAMPLE" units="MILLIMETER"
                          coordinateSystem="MACHINE"/>
                <DataItem id="Xload" type="LOAD" category="SAMPLE" units="PERCENT"/>
              </DataItems>
            </Linear>
            <Rotary id="c" name="C">
              <DataItems>
                <DataItem id="Sspeed" type="ROTARY_VELOCITY" subType="ACTUAL"
                          category="SAMPLE" units="REVOLUTION/MINUTE"/>
                <DataItem id="Cmode" type="ROTARY_MODE" category="EVENT"/>
              </DataItems>
            </Rotary>
          </Components>
        </Axes>
        <Controller id="cn1" name="controller">
          <DataItems>
            <DataItem id="estop" type="EMERGENCY_STOP" category="EVENT"/>
            <DataItem id="cond_sys" type="SYSTEM" category="CONDITION"/>
          </DataItems>
          <Components>
            <Path id="path1" name="path">
              <DataItems>
                <DataItem id="exec" type="EXECUTION" category="EVENT"/>
                <DataItem id="mode" type="CONTROLLER_MODE" category="EVENT"/>
                <DataItem id="prog" type="PROGRAM" category="EVENT"/>
              </DataItems>
            </Path>
          </Components>
        </Controller>
      </Components>
    </Device>
  </Devices>
</MTConnectDevices>
```

Schema versions and element placement rules vary between releases, so validate against the XSD of the schema version you configure.

#### The REST Interface

| Request | Purpose | Typical parameters |
| --- | --- | --- |
| `GET /probe` | Returns the device model (`MTConnectDevices`) | none |
| `GET /current` | Latest value of every data item (snapshot) | `at=<sequence>`, `path=<filter>`, `interval=<ms>` (streaming) |
| `GET /sample` | Time-series of observations from the buffer | `from=<sequence>`, `count=<n>`, `path=`, `interval=<ms>`, `heartbeat=<ms>` |
| `GET /assets` or `/asset/<id>` | Retrieves asset documents (tools, fixtures) | `type=`, `count=`, `removed=` |
| `GET /<device>/current` | Scopes a request to a single device | same as above |

Responses are one of four document types: `MTConnectDevices`, `MTConnectStreams`, `MTConnectAssets`, or `MTConnectError`. Error codes include `INVALID_REQUEST`, `OUT_OF_RANGE`, `NO_DEVICE`, `INVALID_XPATH`, `UNSUPPORTED`, `ASSET_NOT_FOUND`, and `INTERNAL_ERROR`. Recent agents also offer JSON representations, but support is version-dependent.

**Streaming vs. polling.** With `interval`, the agent holds the connection open and pushes multipart responses. Without it, clients poll and track `nextSequence`.

**Example** (abbreviated `/current` response)

```xml
<MTConnectStreams xmlns="urn:mtconnect.org:MTConnectStreams:2.3">
  <Header creationTime="2026-01-01T08:30:06Z" sender="agent-host"
          instanceId="1735720000" version="2.3.0.0" bufferSize="131072"
          firstSequence="1" lastSequence="5821" nextSequence="5822"/>
  <Streams>
    <DeviceStream name="Mill01" uuid="mill01-8f1c2d">
      <ComponentStream component="Linear" name="X" componentId="x">
        <Samples>
          <Position dataItemId="Xpos" subType="ACTUAL"
                    timestamp="2026-01-01T08:30:05.223456Z" sequence="5801">125.4321</Position>
        </Samples>
      </ComponentStream>
      <ComponentStream component="Path" name="path" componentId="path1">
        <Events>
          <Execution dataItemId="exec" timestamp="2026-01-01T08:30:00.123456Z"
                     sequence="5790">ACTIVE</Execution>
          <ControllerMode dataItemId="mode" timestamp="2026-01-01T08:30:00.123456Z"
                          sequence="5791">AUTOMATIC</ControllerMode>
          <Program dataItemId="prog" timestamp="2026-01-01T08:30:01.000000Z"
                   sequence="5800">O1234</Program>
        </Events>
      </ComponentStream>
      <ComponentStream component="Controller" name="controller" componentId="cn1">
        <Condition>
          <Fault dataItemId="cond_sys" type="SYSTEM" nativeCode="SV401"
                 timestamp="2026-01-01T08:30:05.000000Z"
                 sequence="5810">Servo overheat on X axis</Fault>
        </Condition>
      </ComponentStream>
    </DeviceStream>
  </Streams>
</MTConnectStreams>
```

#### SHDR: The Adapter Protocol

SHDR is a line-oriented, pipe-delimited text protocol over TCP. Each line is `timestamp|key|value[|key|value...]`, where the key is a data item `id` or `name`.

```plaintext
2026-01-01T08:30:00.123456Z|avail|AVAILABLE|exec|ACTIVE|mode|AUTOMATIC
2026-01-01T08:30:00.223456Z|Xpos|125.4321|Sspeed|8000
2026-01-01T08:30:01.000000Z|prog|O1234
2026-01-01T08:30:05.000000Z|cond_sys|FAULT|SV401|1||Servo overheat on X axis
* PING
```

- Condition lines follow `timestamp|key|level|nativeCode|nativeSeverity|qualifier|message`.
- The agent sends `* PING`; the adapter answers `* PONG <heartbeat-ms>`, which lets the agent detect dead connections and mark data items `UNAVAILABLE`.
- Asset updates use `@ASSET@|assetId|assetType|<XML>` (multi-line variants exist).
- Timestamps should be UTC with microsecond precision; if omitted, the agent stamps arrival time.

#### Running an Agent (cppagent)

**Example** (`agent.cfg`)

```plaintext
Devices = Devices.xml
Port = 5000
ServerIp = 0.0.0.0
BufferSize = 17
MaxAssets = 1024
SchemaVersion = 2.3

Adapters {
    Mill01 {
        Host = 192.168.10.21
        Port = 7878
    }
}
```

- The adapter block name must match the device `name` in `Devices.xml`.
- In the reference agent, `BufferSize` is typically an exponent (buffer holds $2^{n}$ observations); option names and semantics can differ between agent versions and implementations.
- Start the agent with the config file, then verify with `curl http://localhost:5000/probe`.

**Buffer retention sizing.** With a buffer of $N_{buffer}$ observations and an average observation rate $R_{obs}$ (observations per second), the time a client can fall behind before data is lost is:

$$T_{retain} = \frac{N_{buffer}}{R_{obs}}$$

For $N_{buffer} = 2^{17} = 131072$ and $R_{obs} = 500$ obs/s, $T_{retain} \approx 262$ s. Clients that poll slower than this will receive `OUT_OF_RANGE` errors and must resynchronize.

#### Python Client Example

**Example**

```python
import time
import requests
import xml.etree.ElementTree as ET

AGENT = "http://localhost:5000"
DEVICE = "Mill01"


def local(tag: str) -> str:
    """Strip the XML namespace so code survives schema-version changes."""
    return tag.rsplit("}", 1)[-1]


def get_header(root):
    for el in root.iter():
        if local(el.tag) == "Header":
            return el.attrib
    raise ValueError("No Header element found")


def snapshot():
    r = requests.get(f"{AGENT}/{DEVICE}/current", timeout=5)
    r.raise_for_status()
    root = ET.fromstring(r.content)
    h = get_header(root)
    return int(h["nextSequence"]), h["instanceId"]


def run():
    next_seq, instance_id = snapshot()
    while True:
        r = requests.get(
            f"{AGENT}/{DEVICE}/sample",
            params={"from": next_seq, "count": 1000},
            timeout=5,
        )
        root = ET.fromstring(r.content)
        h = get_header(root)

        # Agent restarted (new instanceId) or we fell out of the buffer: resync.
        if local(root.tag) == "MTConnectError" or h["instanceId"] != instance_id:
            next_seq, instance_id = snapshot()
            continue

        for el in root.iter():
            if "dataItemId" in el.attrib and "sequence" in el.attrib:
                print(el.attrib["timestamp"], el.attrib["dataItemId"],
                      local(el.tag), (el.text or "").strip())

        next_seq = int(h["nextSequence"])
        time.sleep(0.5)


if __name__ == "__main__":
    run()
```

**Output** (illustrative)

```plaintext
2026-01-01T08:30:05.223456Z Xpos Position 125.4321
2026-01-01T08:30:05.500000Z exec Execution ACTIVE
2026-01-01T08:30:06.000000Z cond_sys Fault Servo overheat on X axis
```

#### Deriving Utilization from Execution Events

Machine utilization is often derived from the time spent in `Execution = ACTIVE`. With planned production time $T_{planned}$:

$$A = \frac{T_{ACTIVE}}{T_{planned}}$$

Overall Equipment Effectiveness combines availability, performance, and quality:

$$OEE = A \times P \times Q$$

Here $A$ is availability, $P$ is performance, and $Q$ is quality. MTConnect alone typically provides the state data for $A$. The $P$ and $Q$ terms need part counts, ideal cycle times, and reject data from other sources. Definitions of "availability" differ between organizations, so this simple `ACTIVE`-based ratio is a utilization approximation.

```python
from collections import defaultdict
from datetime import datetime, timezone


def parse_ts(ts: str) -> datetime:
    return datetime.fromisoformat(ts.replace("Z", "+00:00"))


def time_in_state(events, end):
    """events: list of (datetime, state) sorted by time; end: datetime."""
    totals = defaultdict(float)
    boundaries = events[1:] + [(end, None)]
    for (t0, state), (t1, _) in zip(events, boundaries):
        totals[state] += (t1 - t0).total_seconds()
    return dict(totals)


events = [
    (parse_ts("2026-01-01T08:00:00Z"), "READY"),
    (parse_ts("2026-01-01T08:10:00Z"), "ACTIVE"),
    (parse_ts("2026-01-01T08:50:00Z"), "FEED_HOLD"),
    (parse_ts("2026-01-01T08:55:00Z"), "ACTIVE"),
]
end = datetime(2026, 1, 1, 9, 0, tzinfo=timezone.utc)
totals = time_in_state(events, end)
print(totals, "utilization =", totals["ACTIVE"] / 3600)
```

**Output**

```plaintext
{'READY': 600.0, 'ACTIVE': 2700.0, 'FEED_HOLD': 300.0} utilization = 0.75
```

---

### OPC UA Machine Tools and umati

#### The umati Initiative

- **umati** (universal machine tool interface) is driven by the VDW in cooperation with the OPC Foundation. Its goal is "plug-and-play" connectivity so a machine from any builder can be connected to any consumer (MES, SCADA, cloud) through one standardized interface.
- It was publicly presented at EMO Hannover 2019 and showcased at later trade fairs, with live dashboards displaying many machines from different vendors over the same interface. [Unverified] Participant counts and exact event timelines vary by source.
- The initiative is not a protocol of its own. It is a *community and promotion layer* around the OPC UA Companion Specification for Machine Tools, plus reference tooling.

Typical umati ecosystem elements:

| Element | Description |
| --- | --- |
| Companion Specification | OPC 40501-1, the information model all participants implement. |
| Reference/sample server | Open sample implementations that mimic a machine tool for client developers. [Unverified] Check the umati community site for the current repositories. |
| Dashboard / demo clients | Web applications that connect to many machine servers and display standardized monitoring data. |
| Information portal | umati.info, offering specifications, guidance, and participant listings. |
| Conformance practice | Testing against the specification, typically using generic OPC UA tooling and community test material. [Unverified] The exact certification/conformance program should be confirmed with the community. |

#### Specification Stack

```mermaid
flowchart LR
    UA["OPC UA base: IEC 62541"] -->|"extended by"| DI["OPC UA for Devices: DI, OPC 10000-100"]
    DI -->|"extended by"| MACH["OPC UA for Machinery: OPC 40001-1"]
    MACH -->|"extended by"| MT["OPC UA for Machine Tools Part 1: OPC 40501-1"]
```

- **OPC UA for Devices (DI)** supplies vendor nameplate concepts such as manufacturer, model, and serial number.
- **OPC UA for Machinery** supplies the common building blocks for all machinery: an entry-point `Machines` object, machine identification, machine item state, and operation mode concepts.
- **OPC UA for Machine Tools, Part 1** adds machine-tool-specific monitoring and job overview: channels, spindles, stack light, production plan/jobs, and related data.
- Separate specifications address other aspects of CNC systems (for example OPC UA for CNC Systems, OPC 40502). [Unverified] Additional machine tool parts, such as tool management, are released or in progress at varying maturity; check the OPC Foundation for the current publication list.

Typical namespace URIs (resolve namespace *indexes* dynamically, never hardcode them):

| Specification | Namespace URI |
| --- | --- |
| DI | `http://opcfoundation.org/UA/DI/` |
| Machinery | `http://opcfoundation.org/UA/Machinery/` |
| Machine Tools | `http://opcfoundation.org/UA/MachineTool/` |

#### Information Model Overview

```mermaid
flowchart TD
    OBJ["Objects"] --> MACHS["Machines (Machinery entry point)"]
    MACHS --> MT["Machine tool instance (MachineToolType)"]
    MT --> ID["Identification"]
    MT --> MON["Monitoring"]
    MT --> PROD["Production"]
    MT --> EXTRA["Further optional parts (version dependent)"]
    MON --> CH["Channels"]
    MON --> SP["Spindles"]
    MON --> SL["Stacklight"]
    MON --> ST["State and mode variables"]
    PROD --> PLAN["Production plan"]
    PLAN --> JOB["Production jobs"]
    PROD --> ACT["Active program information"]
```

The following table lists representative elements. Exact names, optionality, and structure depend on the specification version, so always browse the server's actual address space or read the published NodeSet2 XML for the version you implement against. [Unverified] for each individual node name.

| Area | Representative content | MTConnect analogue (conceptual) |
| --- | --- | --- |
| **Identification** | Manufacturer, model, serial number, product instance URI, location, year of construction | `Device/Description` attributes, `uuid` |
| **Monitoring** | Machine/channel state and mode, feed and spindle overrides, spindle activity, active program, stack light, power-on duration | `Execution`, `ControllerMode`, `PROGRAM`, `ROTARY_VELOCITY`, `PATH_FEEDRATE_OVERRIDE`, etc. |
| **Production** | Production plan, job identifiers, planned/completed runs, job state, program names | Mostly `PROGRAM`, `PART_COUNT`, plus `Process`/`Part` assets (partial) |
| **Alerts/Notifications** | Alarms/conditions raised by the machine | `CONDITION` category |

**Typed semantics.** Unlike MTConnect, where meaning is conveyed by a standardized `type` string and a vocabulary of values, OPC UA expresses meaning through:

- **ObjectTypes and VariableTypes** (the type definition is part of the address space),
- **Enumeration DataTypes** (for state and mode values),
- **EngineeringUnits and EURange** properties on analog variables,
- **References** (`HasComponent`, `HasProperty`, `Organizes`, `HasTypeDefinition`) that give structure and navigability.

#### OPC UA Session Flow

```mermaid
sequenceDiagram
    participant C as OPC UA Client (MES, dashboard)
    participant S as OPC UA Server (machine tool)
    C->>S: GetEndpoints
    S-->>C: Endpoints and security policies
    C->>S: OpenSecureChannel
    C->>S: CreateSession and ActivateSession
    C->>S: Browse Objects, Machines
    S-->>C: Machine tool instances and sub-objects
    C->>S: CreateSubscription
    C->>S: CreateMonitoredItems for state, program, spindle
    loop Every publishing interval
        C->>S: Publish request
        S-->>C: DataChange and Event notifications
    end
```

#### Python OPC UA Client Example

**Example** (`asyncua`; generic browse so it works regardless of exact node names)

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.10.50:4840"
MACHINERY_NS = "http://opcfoundation.org/UA/Machinery/"


class Handler:
    def datachange_notification(self, node, val, data):
        print("CHANGE", node.nodeid.to_string(), "=", val)


async def dump(node, depth=0, max_depth=3):
    bn = await node.read_browse_name()
    print("  " * depth + f"{bn.NamespaceIndex}:{bn.Name}")
    if depth >= max_depth:
        return
    for child in await node.get_children():
        await dump(child, depth + 1, max_depth)


async def main():
    async with Client(url=URL) as client:
        # Always resolve the namespace index by URI at runtime.
        m_idx = await client.get_namespace_index(MACHINERY_NS)
        machines = await client.nodes.objects.get_child([f"{m_idx}:Machines"])

        for machine in await machines.get_children():
            await dump(machine)

        # Subscribe to every Variable under the first machine's Monitoring branch
        # (browse the tree first to pick specific nodes in production code).
        sub = await client.create_subscription(500, Handler())
        first = (await machines.get_children())[0]
        for child in await first.get_children():
            bn = await child.read_browse_name()
            if bn.Name == "Monitoring":
                for item in await child.get_children():
                    try:
                        await sub.subscribe_data_change(item)
                    except Exception:
                        pass  # skip non-variable nodes
        await asyncio.sleep(30)


asyncio.run(main())
```

**Output** (illustrative; names depend on the server and specification version)

```plaintext
3:MachineTool_01
  2:Identification
    4:Manufacturer
    4:SerialNumber
  5:Monitoring
    5:Channels
    5:Spindles
    5:Stacklight
  5:Production
CHANGE ns=5;i=6021 = 1
```

#### Security in OPC UA

| Aspect | Mechanism |
| --- | --- |
| Transport security | SecureChannel with message signing/encryption; recommended policies such as `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss`. Legacy policies (`None`, `Basic128Rsa15`, `Basic256`) should be disabled in production. |
| Application authentication | X.509 application instance certificates, trust lists, optionally a Global Discovery Server (GDS) for certificate management |
| User authentication | Anonymous (discouraged), username/password, certificate, or token-based |
| Authorization | Role-based permissions on nodes; read-only roles for monitoring consumers |
| Network | Segmentation and zones/conduits per IEC 62443-style architectures; firewall only the required TCP port (commonly 4840 or a configured port) |

---

### MTConnect vs. OPC UA Machine Tools (umati)

| Dimension | MTConnect | OPC UA Machine Tools / umati |
| --- | --- | --- |
| Governance | MTConnect Institute | OPC Foundation with VDW (umati) |
| Primary protocol | HTTP(S) request/response, optional streaming | OPC UA binary over TCP, HTTPS, plus PubSub (UDP, MQTT) |
| Data format | XML (JSON supported in recent agents) | OPC UA binary encoding (JSON for PubSub) |
| Semantic mechanism | Standard vocabulary of types/subtypes/values | Typed information model with ObjectTypes, enumerations, references |
| Direction | Read-only by design | Read, subscribe, call methods, and write (as permitted by the server) |
| Change detection | Polling or HTTP streaming with sequence numbers | Native subscriptions and event notifications |
| History | Circular buffer on the agent | Optional OPC UA Historical Access; typically a separate historian |
| Alarms | `CONDITION` category | OPC UA Alarms and Conditions |
| Security | Not built in (HTTP); rely on TLS proxy, network controls | Built in: certificates, signing, encryption, user auth |
| Discovery | `/probe` | GetEndpoints, browse, optional discovery servers |
| Typical host | External agent on an edge PC | Server embedded in the controller or in a gateway |
| Strength | Simple, quick retrofit, rich equipment vocabulary | Rich semantics, security, vendor-embedded, broad cross-industry ecosystem |
| Typical limitation | No standard for secure access or control semantics in the protocol itself | Larger implementation effort; model versions and optional parts must be negotiated |

**Key Points**

- Neither standard "replaces" the other. Many plants use MTConnect for data collection and analytics and OPC UA for integration with automation and IT systems.
- OPC UA's information model can express the same concept in more structured form, while MTConnect's vocabulary is often easier to adopt quickly.

---

### Bridging MTConnect and OPC UA

#### Integration Patterns

(svg_diagram) markers are included in the diagram label below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>MTConnect and umati Data Paths (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">MTConnect and umati Data Paths (svg_diagram)</text>
<rect x="20" y="90" width="180" height="270" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="110" y="120" text-anchor="middle" font-weight="bold" fill="#111111">Machine Tool</text>
<text x="110" y="150" text-anchor="middle" fill="#111111">CNC controller</text>
<text x="110" y="175" text-anchor="middle" fill="#111111">PLC / drives</text>
<text x="110" y="200" text-anchor="middle" fill="#111111">Sensors</text>
<rect x="250" y="70" width="150" height="70" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="325" y="100" text-anchor="middle" font-weight="bold" fill="#111111">MTConnect Adapter</text>
<text x="325" y="120" text-anchor="middle" fill="#111111">SHDR / native API</text>
<rect x="450" y="70" width="170" height="70" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="535" y="100" text-anchor="middle" font-weight="bold" fill="#111111">MTConnect Agent</text>
<text x="535" y="120" text-anchor="middle" fill="#111111">HTTP XML/JSON, buffer</text>
<rect x="690" y="70" width="190" height="70" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="785" y="100" text-anchor="middle" font-weight="bold" fill="#111111">MTConnect Consumers</text>
<text x="785" y="120" text-anchor="middle" fill="#111111">Dashboards, analytics, MES</text>
<rect x="450" y="190" width="170" height="60" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="535" y="216" text-anchor="middle" font-weight="bold" fill="#111111">Gateway / Mapper</text>
<text x="535" y="236" text-anchor="middle" fill="#111111">Semantic mapping</text>
<rect x="250" y="300" width="370" height="70" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="435" y="330" text-anchor="middle" font-weight="bold" fill="#111111">OPC UA Server</text>
<text x="435" y="350" text-anchor="middle" fill="#111111">Machinery (40001-1) + Machine Tools (40501-1)</text>
<rect x="690" y="300" width="190" height="70" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="785" y="330" text-anchor="middle" font-weight="bold" fill="#111111">umati / OPC UA Clients</text>
<text x="785" y="350" text-anchor="middle" fill="#111111">Dashboard, SCADA, MES</text>
<line x1="200" y1="105" x2="248" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="400" y1="105" x2="448" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="620" y1="105" x2="688" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="535" y1="140" x2="535" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="535" y1="250" x2="535" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="200" y1="335" x2="248" y2="335" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="620" y1="335" x2="688" y2="335" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />

<text x="450" y="405" text-anchor="middle" fill="`#333333`">Top path: MTConnect. Bottom path: native OPC UA. Middle: optional bridge between the two.</text>

</svg>

| Pattern | Description | When to use |
| --- | --- | --- |
| **A. Native OPC UA** | The controller or machine builder embeds an OPC UA server implementing the Machine Tool companion specification. | Greenfield purchases; umati-ready machines |
| **B. MTConnect agent** | An adapter plus an agent on an edge PC; consumers read HTTP. | Brownfield retrofit; analytics-first projects |
| **C. Generic bridge** | The agent's device model is exposed through OPC UA using a generic MTConnect-to-OPC UA model. The OPC Foundation and MTConnect Institute published an OPC UA companion specification for MTConnect (OPC 30070 series). [Unverified] Part titles and current revision should be checked. | Consumers speak OPC UA but only an MTConnect agent exists |
| **D. Semantic mapping to Machine Tool CS** | A gateway maps MTConnect data items onto the typed Machine Tool model so that clients see a umati-style server. | Fleet standardization on umati-style clients |

#### Conceptual Semantic Mapping

**[Inference]** This mapping is a design aid, not a normative table. Exact equivalence depends on versions and on how each vendor implements the data.

| MTConnect | OPC UA Machine Tools concept (representative) | Notes |
| --- | --- | --- |
| `Device` (uuid, Description) | Machine tool object under `Machines`, with `Identification` | Map `manufacturer`, `model`, `serialNumber` to nameplate properties |
| `Execution` | Channel state / machine item state | Value sets differ; define an explicit lookup table (for example `ACTIVE` ↔ executing; `READY`, `STOPPED` ↔ not executing) |
| `ControllerMode` | Channel/operation mode | `AUTOMATIC`, `MANUAL`, `MANUAL_DATA_INPUT`, `EDIT` need explicit mapping |
| `Program` | Active program name | String to String |
| `ROTARY_VELOCITY` (spindle) | Spindle actual speed | Check units (`REVOLUTION/MINUTE` vs. OPC UA unit codes) |
| `CONDITION` (`Fault`, `Warning`) | OPC UA Alarm/Condition instances | Preserve `nativeCode`, severity, and message; map `Normal` to inactive |
| `Assets/CuttingTool` | Tool-related types (where specified) | Coverage depends on the specification version in use |
| `UNAVAILABLE` | Bad status code (for example `BadWaitingForInitialData` / `Uncertain`) | Do not map to a numeric zero; use OPC UA StatusCodes |

#### Gateway Sketch

The following is a simplified illustration of the pattern: poll an MTConnect agent and republish values in an OPC UA server. It uses a custom namespace and is **not** a conformant Machine Tool companion specification server.

**Example**

```python
import asyncio
import requests
import xml.etree.ElementTree as ET
from asyncua import Server

AGENT = "http://localhost:5000"


def local(tag):
    return tag.rsplit("}", 1)[-1]


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4841/bridge")
    idx = await server.register_namespace("urn:example:mtconnect-bridge")

    mill = await server.nodes.objects.add_object(idx, "Mill01")
    nodes = {
        "exec": await mill.add_variable(idx, "Execution", "UNAVAILABLE"),
        "Xpos": await mill.add_variable(idx, "XPosition", 0.0),
    }
    numeric = {"Xpos"}

    async with server:
        while True:
            try:
                resp = await asyncio.to_thread(
                    requests.get, f"{AGENT}/Mill01/current", timeout=2)
                root = ET.fromstring(resp.content)
                for el in root.iter():
                    di = el.attrib.get("dataItemId")
                    if di in nodes:
                        text = (el.text or "").strip()
                        if di in numeric:
                            value = float("nan") if text == "UNAVAILABLE" else float(text)
                        else:
                            value = text
                        await nodes[di].write_value(value)
            except Exception as exc:
                print("poll failed:", exc)
            await asyncio.sleep(0.5)


asyncio.run(main())
```

#### Common Pitfalls When Bridging

- **Loss of semantics.** Collapsing typed OPC UA structure into flat tags (or the reverse) loses information. Preserve units, status, and timestamps.
- **Timestamp handling.** MTConnect carries source timestamps per observation; OPC UA distinguishes `SourceTimestamp` and `ServerTimestamp`. Map the source time to `SourceTimestamp`.
- **Sampling vs. event semantics.** Polling `/current` can miss short-lived states. Use `/sample` with sequence tracking or HTTP streaming when state transitions matter.
- **Namespace index instability.** OPC UA namespace indexes may differ between sessions and servers; resolve them by URI.
- **Version drift.** MTConnect schema versions and OPC UA companion specification versions evolve; pin versions and validate in CI.

---

### Deployment Patterns

| Scenario | Recommended approach |
| --- | --- |
| New machine, vendor supports umati | Use the native OPC UA server; subscribe from MES/SCADA; add a historian for time-series |
| Mixed fleet with old controllers | Edge adapter + MTConnect agent per cell; optionally bridge to OPC UA for IT consumers |
| Cloud analytics | Edge agent or OPC UA client forwards to MQTT/Unified Namespace or a time-series platform via TLS-protected channels |
| Multi-site standardization | Define one canonical model (for example the Machine Tool CS) and map all other sources onto it at the edge |

**Security hardening checklist**

- Never expose an MTConnect agent (plain HTTP) directly to untrusted networks; place it behind a TLS-terminating reverse proxy with authentication, or restrict by network segmentation.
- Use the agent's read-only nature to your advantage: monitoring requires no write path to the machine.
- For OPC UA, disable the `None` security policy, use CA-signed or properly trusted application certificates, and apply least-privilege roles.
- Keep adapters and gateways on a dedicated, firewalled industrial DMZ with explicit allow-lists.
- Synchronize clocks (NTP/PTP) across controllers, adapters, and agents so timestamps are comparable.

---

### Validation, Testing, and Troubleshooting

| Tool / Method | Purpose |
| --- | --- |
| XSD validation | Validate `Devices.xml` and response documents against the MTConnect schema for your version |
| `curl` / browser | Quick checks of `/probe`, `/current`, `/sample` |
| OPC UA client tools (for example UaExpert or similar) | Browse the address space and check types, namespaces, and status codes |
| Reference/sample servers | Build and test client logic before real machines are available |
| Specification NodeSet2 files | Verify that a server's type definitions match the published model |

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| All values `UNAVAILABLE` | Adapter not connected or heartbeat lost | Check adapter host/port, `PING/PONG` timing, firewall |
| `OUT_OF_RANGE` error on `/sample` | Client fell behind the buffer or used a stale `from` | Resync with `/current`; increase buffer or poll faster |
| `instanceId` changes | Agent restarted | Re-read `/probe`; restart sequence tracking |
| Wrong units in dashboards | Missing/ignored `units` or `nativeUnits` conversion | Read units from `/probe`; convert explicitly |
| `BadSecurityChecksFailed` | Certificate not trusted or policy mismatch | Exchange and trust certificates; align security policy |
| `BadNodeIdUnknown` | Hardcoded NodeId or namespace index | Resolve by browse path and namespace URI |
| Duplicate/missing data after reconnect | Subscription not re-created or sequence not stored | Persist last sequence (MTConnect); recreate subscriptions on reconnect (OPC UA) |

Behavior can vary by agent implementation, controller firmware, and specification version; confirm against your specific products' documentation.

---

### Design Guidance

1. **Start from use cases.** Utilization monitoring, alarm management, job tracking, and tool management each need different parts of the models.
2. **Choose a canonical semantic model** and map every source onto it. Document unit conversions and state mappings in a versioned mapping table.
3. **Prefer native interfaces where available**, and use adapters and gateways for the rest.
4. **Handle `UNAVAILABLE`/bad quality explicitly** in downstream analytics; never convert it to zero.
5. **Version everything**: schema version, companion specification version, mapping version, and agent/gateway software.
6. **Plan for scale**: one agent per cell or machine group, with a bounded polling or subscription load per machine.

**Conclusion**

MTConnect and umati address the same fundamental problem, namely vendor-neutral, semantically consistent access to machine tool data, from two directions. MTConnect offers a lightweight, vocabulary-driven, read-only HTTP model that is excellent for retrofit and analytics. The umati effort, built on the OPC UA Machine Tools companion specification, delivers a typed, secure, subscription-capable interface that machine builders can embed natively. A practical Industry 4.0 architecture standardizes on one canonical semantic model, uses native OPC UA where machines support it, wraps older equipment with adapters and agents, and bridges between the two with explicit, version-controlled semantic mappings.

**Related Topics**

- OPC UA information modeling: ObjectTypes, VariableTypes, NodeSet2 XML, and UA Modelling Tools
- OPC UA for Machinery (OPC 40001-1) building blocks: machine identification, item state, operation mode
- OPC UA for CNC Systems (OPC 40502) and additional machine tool parts such as tool management
- OPC UA PubSub over MQTT and the Unified Namespace pattern
- MTConnect MQTT sinks, JSON output, and asset (cutting tool) management
- OPC UA Alarms and Conditions, and mapping from MTConnect `CONDITION`
- Machine data semantics with ECLASS, Asset Administration Shell, and semantic identifiers
- IEC 62443 zones-and-conduits architecture for shop-floor networks
- OEE computation, time-series historians, and machine-learning pipelines for predictive maintenance
- Conformance testing, certificate management (GDS), and CI validation of companion specification servers