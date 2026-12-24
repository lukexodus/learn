## Umati and Machine Tool Interoperability


### Overview

**umati** (universal machine technology interface) is a community-driven initiative for open, standardized communication between machine tools (and other production machinery) and higher-level software. It was started by the VDW (German Machine Tool Builders' Association) and the VDMA (German Engineering Federation), working with the OPC Foundation. The community has been described as comprising more than 200 partners sharing a "plug and play" vision for machine building users [Inference: membership has changed since that 2022 figure]. [google](https://groups.google.com/g/open62541/c/VjeJRD13Rxg)

Technically, umati is not a new protocol. It is a **governance and ecosystem layer** built on top of **OPC UA** (a platform-independent, service-oriented industrial communication architecture with a typed, browsable address space) and its **companion specifications**. The key specifications for machine tools are:

- **OPC 40001-1 (OPC UA for Machinery, Part 1: Basic Building Blocks)**: identification, nameplate, component discovery, and machine state concepts reused across all machine types.
- **OPC 40501-1 (OPC UA for Machine Tools, Part 1)**: a machine-tool-specific information model for monitoring, production, tools, and notifications, also published as VDMA 40501-1.
- **OPC 40001-3 (OPC UA for Machinery, Part 3: Job Management)**: a model for exchanging job orders between higher-level systems and machines.

The scope of the Machine Tools specification is a common interface among machine tools of different technologies, manufacturers, and model series, enabling exchange of information with MES, SCADA, ERP, or analytics systems. Interoperability here means that a client written once can discover, identify, and monitor a machine from any compliant vendor without vendor-specific drivers. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-40501-1/1)

### The Interoperability Problem

A typical machine shop operates mixed-vendor equipment with heterogeneous controls, each with its own data API, naming, units, and state semantics. Without a common model, every integration becomes a custom project.

| Problem | Consequence | How umati / OPC UA for Machine Tools Addresses It |
| --- | --- | --- |
| Different identification schemes | Inventory, asset tracking, and audit require manual mapping | Standard machine identification and nameplate information |
| Different state semantics ("running", "idle", "stopped") | KPIs are not comparable across machines | Harmonized machine state and operation mode definitions |
| Vendor-specific alarm formats | Alarm analytics cannot be shared | Standard alert and notification types |
| Proprietary tool data | Tool management integration needs per-vendor work | Standard tool and tool-life information |
| Custom job and program exchange | MES-to-machine integration is bespoke | Standard job management model |
| Fragmented integration effort | High cost per machine | Plug-and-play discovery through a well-known entry point |

Interoperability can be described at several levels:

| Level | Question | Provided By |
| --- | --- | --- |
| Technical | Can the two sides exchange bytes securely? | OPC UA transport, sessions, and security |
| Syntactic | Can they agree on data structure? | OPC UA information modeling and services |
| Semantic | Do they mean the same thing by each value? | Companion specifications (Machinery, Machine Tools) |
| Conformance | Can I trust the claim of compliance? | Server profiles and facets, plus umati community endorsement and showcase processes |

### Standards Stack and Versions

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 420" width="880" height="420" font-family="sans-serif" font-size="12">
<title>umati Specification Stack (svg_diagram)</title>
<rect width="880" height="420" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">umati Specification Stack (svg_diagram)</text>
<rect x="20" y="50" width="560" height="60" rx="8" fill="#fbf1e6" stroke="#8a5a2b" />
<text x="300" y="75" text-anchor="middle" font-weight="bold" fill="#111111">umati community: endorsement, sample servers, dashboard, onboarding</text>
<text x="300" y="95" text-anchor="middle" fill="#111111" font-size="11">Shared reference implementations and interoperability demonstrations</text>
<rect x="20" y="125" width="560" height="60" rx="8" fill="#eaf6ee" stroke="#3a6b4a" />
<text x="300" y="150" text-anchor="middle" font-weight="bold" fill="#111111">OPC 40501-1 UA for Machine Tools (and other sector specs)</text>
<text x="300" y="170" text-anchor="middle" fill="#111111" font-size="11">Monitoring, production, tools, notifications, job overview</text>
<rect x="20" y="200" width="560" height="60" rx="8" fill="#eef3fa" stroke="#445566" />
<text x="300" y="225" text-anchor="middle" font-weight="bold" fill="#111111">OPC 40001 series UA for Machinery</text>
<text x="300" y="245" text-anchor="middle" fill="#111111" font-size="11">Identification, components, machine state, job management</text>
<rect x="20" y="275" width="560" height="60" rx="8" fill="#f2eefa" stroke="#5a4a8a" />
<text x="300" y="300" text-anchor="middle" font-weight="bold" fill="#111111">OPC UA base companion specs (DI, IA) and OPC UA core</text>
<text x="300" y="320" text-anchor="middle" fill="#111111" font-size="11">Address space, services, security, PubSub</text>
<rect x="20" y="350" width="560" height="50" rx="8" fill="#f5f5f5" stroke="#666666" />
<text x="300" y="380" text-anchor="middle" fill="#111111">Transport: OPC UA TCP / HTTPS / MQTT (PubSub)</text>
<rect x="630" y="50" width="230" height="350" rx="8" fill="#ffffff" stroke="#445566" />
<text x="745" y="76" text-anchor="middle" font-weight="bold" fill="#111111">Consumers</text>
<text x="745" y="120" text-anchor="middle" fill="#111111">MES / ERP</text>
<text x="745" y="155" text-anchor="middle" fill="#111111">SCADA / HMI</text>
<text x="745" y="190" text-anchor="middle" fill="#111111">Analytics / OEE</text>
<text x="745" y="225" text-anchor="middle" fill="#111111">Tool management</text>
<text x="745" y="260" text-anchor="middle" fill="#111111">Edge gateways / brokers</text>
<text x="745" y="295" text-anchor="middle" fill="#111111">Digital twins (AAS)</text>
<text x="745" y="340" text-anchor="middle" fill="#111111" font-size="11">Generic OPC UA clients</text>
<text x="745" y="358" text-anchor="middle" fill="#111111" font-size="11">work across vendors</text>
<line x1="582" y1="225" x2="628" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#u1)" />
</svg>

#### Version Landscape

| Specification | Notes (check for newer releases before implementing) |
| --- | --- |
| OPC 40501-1 v1.00 | Published September 2020 as the first companion specification fully endorsed by the umati community |
| OPC 40501-1 v1.01 / 1.01.1 | Added analysis data and KPI-oriented content, and aligned with updated Machinery versions (the 1.01.1 document is dated July 2022) |
| OPC 40501-1 v1.02.0 | Published 2024-11-01, listed as the current release on the OPC Foundation reference site. The 1.02 update added the Machinery Job Management use case, enabling bidirectional exchange of job data, NC programs, and tool management data with the machine |
| OPC 40001-1 | Basic building blocks, versioned independently. The Machine Tools specification depends on specific minimum Machinery versions |
| OPC 40001-3 | Job Management [connecting the world of machinery EN UA BASED ON +2](https://www.vdma.eu/documents/34570/0/Umati%20Info-Brosch%C3%BCre.pdf/c1334bd5-73dc-2496-735f-7cea052fc290) |

The release tag and the nodeset model version can be written differently (for example 1.2.0 and 1.02.0 refer to the same release), so record the model version each server reports [Unverified: applies to the latest release naming].

Other sector specifications reuse the same Machinery and Machine Tools building blocks. For example, the additive manufacturing specification builds on OPC 40001-1 and OPC 40501-1, inheriting use cases such as machine identification, finding machines in a server, and KPI data provisioning. The OPC Foundation reference site also lists specifications for surface technology and other sectors. This reuse is the core interoperability argument: generic clients learn the building blocks once. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-40540/full)

### OPC UA Essentials for umati

A short refresher on the OPC UA concepts that the machine tool models depend on.

| Concept | Meaning | Relevance to Machine Tools |
| --- | --- | --- |
| **Address space** | Graph of nodes (Objects, Variables, Methods, Types) connected by references | A machine tool appears as an object tree |
| **Namespace** | URI-identified scope for node identifiers and names | Machinery, Machine Tools, DI, and vendor extensions each have a namespace |
| **NodeId** | Identifier consisting of namespace index and identifier | Namespace indexes differ between servers, so clients resolve them by URI |
| **BrowseName** | Name of a node, qualified by namespace | Used to find elements by path |
| **Services** | Browse, Read, Write, Call, Subscribe, TranslateBrowsePathsToNodeIds | Discovery, reading, and job methods |
| **Subscriptions and monitored items** | Server-side sampling with change notifications | Efficient live monitoring instead of polling |
| **Events and conditions** | Notifications with severity, source, and state | Alerts and machine notifications |
| **Methods** | Callable functions on objects | Job control and tool operations |
| **Profiles and facets** | Named sets of required features | Conformance claims for machine tools |
| **Security** | X.509 application certificates, signing and encryption, user authentication, roles | Protecting machine access |
| **PubSub** | Brokerless or broker-based publish/subscribe (for example over MQTT) | Edge-to-cloud distribution |

The umati showcase guidance recommends that servers avoid predefined NodeIds for instances, so clients use the Browse and TranslateBrowsePathsToNodeIds services to reach nodes of interest. This matters for interoperability. A client must navigate by **type and browse path**, not by hard-coded numeric identifiers. [umati](https://showcase.umati.org/Specs/MachineTool.html)

### OPC UA for Machinery: The Common Foundation

OPC 40001-1 defines building blocks shared by all machine types:

| Building Block | Purpose |
| --- | --- |
| **Machine identification and nameplate** | Manufacturer, model, serial number, product instance URI, year of construction, location, and similar fields |
| **Finding all machines in a server** | A well-known entry point folder lists every machine instance |
| **Finding all components of a machine** | A component hierarchy that lets clients traverse sub-assemblies |
| **Machine monitoring and state** | A common, coarse machine state and operation mode |
| **Machinery building blocks folder** | A directory of which building blocks a machine implements |

The umati showcase describes a well-known entry point called Machines, at the Machinery namespace with node identifier 1001, which contains all Machinery instances (normally one, sometimes several). A generic client connects, resolves the Machinery namespace index, and browses this folder. [umati](https://showcase.umati.org/Server.html)

#### Machine State Concepts

The Machinery specification defines harmonized, intentionally coarse state models so that machines from different sectors can be compared:

| State Model | Typical Values (as defined in OPC 40001-1) | Purpose |
| --- | --- | --- |
| Machinery item state | Not available, out of service, not executing, executing | "Is the machine doing its main job right now?" |
| Machinery operation mode | None, processing, setup, maintenance | "What kind of activity is the machine in?" |

The Machine Tools community contributed to this harmonization. The Machine Tool working group took part in the Machinery Machine State work to standardize a common machine state definition for the whole machinery and plant engineering sector. Exact state names and semantics should be read from the specification version a server implements. [umati](https://umati.org/machine-tool-ua4mt-1_01-rc/)

### OPC UA for Machine Tools (OPC 40501-1)

#### Use Cases

The specification defines use cases that drive its information model:

1. Identify machines of different manufacturers.
2. Overview whether production is running.
3. Overview of parts in a job.
4. Overview of runtimes for a job.
5. Overview of machine tool state.
6. Overview of upcoming manual activities.
7. Overview of errors and warnings.
8. Providing data (for example for KPI calculations).
9. Overview of tool data.
10. Job management (added in the 1.02 release through the Machinery Job Management use case).

#### Information Model Overview

```mermaid
classDiagram
    class MachineToolType {
        Identification
        Monitoring
        Production
        Equipment
        Notification
        Components
    }
    class MachineIdentificationType {
        Manufacturer
        Model
        SerialNumber
        ProductInstanceUri
        Location
    }
    class MonitoringType {
        Stacklight
        PowerOnDuration
        Channels
        OperationMode
    }
    class ProductionType {
        ActiveProgram
        ActiveJob
        ProductionPlan
        ProductionStatistics
    }
    class ToolManagement {
        Tools
        ToolLifeIndication
        ToolLocked
    }
    class NotificationType {
        Messages
        Prognoses
    }
    class JobManagement {
        JobOrderControl
        JobOrderList
    }
    MachineToolType --> MachineIdentificationType
    MachineToolType --> MonitoringType
    MachineToolType --> ProductionType
    MachineToolType --> ToolManagement
    MachineToolType --> NotificationType
    MachineToolType --> JobManagement
```

The diagram is a simplified conceptual view. Names, optionality, and exact placement of nodes are defined by the normative nodeset, and servers may expose only a subset according to the facets they claim.

The root type is MachineToolType, which aggregates identification, production, monitoring, tools, and notifications. Important parts: [opcuaconnect](https://opcuaconnect.com/en/models/machine-tool/)

| Area | Content | Notes |
| --- | --- | --- |
| **Identification** | Nameplate fields inherited from Machinery | Mandatory core fields are set by the specification |
| **Monitoring** | Machine tool monitoring, stacklight, power-on duration, channels, spindle information, operation mode | The 1.01.1 document lists monitoring elements such as stacklight, power-on duration, and channels |
| **Production** | Active program, job, part information, production plan, and statistics | Production statistics hold produced and rejected part counts, making them a natural OEE input, and a job state machine lets a stoppage be attributed to an order |
| **Tools** | Tool list, tool life indication, tool lock state, multitools | Tool management data from the control |
| **Notifications** | Messages, prognoses, alerts | See below |
| **Components** | Sub-components of the machine (for example channels, axes, spindles) | Traversed through the Machinery component hierarchy [vdma](https://attachments.vdma.org/attachments/7q75gI7NFzSY73hwsdoK)[opcuaconnect](https://opcuaconnect.com/en/models/machine-tool/) |

#### Notifications, Prognoses, and Events

The specification defines prognosis types for production job end, tool change, tool load, tool unload, and utility change. It also defines event types such as alert, interruption condition, notification event, and production job, part, and program transition events, plus an operator condition class. [opcfoundation](https://reference.opcfoundation.org/MachineTool/v101/docs/)

| Event / Type | Use |
| --- | --- |
| Alert and condition types | Errors and warnings with severity and state |
| Transition events | Notify clients of job, part, and program lifecycle changes |
| Prognosis types | Forecast upcoming manual activities (tool change, material loading, end of job) |
| Notification events | Informational messages for operators and systems |

Events allow clients to react to changes without polling. They also give analytics a reliable source of alarm start and clear times.

#### Facets and Server Profiles

Conformance is expressed by server profiles and facets. The specification lists facets including MachineTool Monitoring, KPI Monitoring, and Components. As an example of a product claim, a machine-tool training software vendor documents an umati-compatible server based on OPC 40501-1, with the MachineTool Basic Server Profile and monitoring, tools, and errors-and-alerts facets, and also exposes read/write parameters and commands beyond pure monitoring. [opcfoundation](https://reference.opcfoundation.org/MachineTool/v101/docs/)[emco-world](https://www.emco-world.com/en/products/industrial-training/softwarecontrols/accessory/umati.html)

| Element | Meaning |
| --- | --- |
| **Basic profile** | Minimum mandatory set (identification and core monitoring) |
| **Monitoring facet** | Machine state and operation data |
| **Tools facet** | Tool information |
| **Errors and alerts facet** | Alerts and conditions |
| **KPI monitoring facet** | Data needed for KPI calculations |
| **Components facet** | Component hierarchy exposure |

A server advertises supported profiles through its capabilities (the server profile array), and clients should inspect them before assuming a feature exists.

### Job Management

Version 1.02 brought the Machinery **Job Management** use case into the machine tool ecosystem. The job model aligns with production-management concepts (job orders with states, inputs, and results) and gives higher-level systems a standard way to send work to a machine and observe it.

```mermaid
sequenceDiagram
    participant MES as MES / Client
    participant M as Machine Tool (OPC UA Server)
    MES->>M: Browse Machines entry point
    MES->>M: Read JobManagement capabilities
    MES->>M: Call method: store or start job order (program, part data)
    M-->>MES: Job accepted (job identifier)
    M-->>MES: Event: ProductionJobTransitionEvent (started)
    M-->>MES: Event: ProductionPartTransition (part finished)
    M-->>MES: Event: ProductionJobTransitionEvent (ended)
    MES->>M: Read ProductionStatistics and job result
```

Key points:

- Job management **writes** to the machine (methods and file transfer), unlike read-only monitoring. It needs stricter security, role-based authorization, and operational approval workflows.
- Method names, input structures, and state machine details are defined by OPC 40001-3 and OPC 40501-1, so verify them against the version implemented [Unverified: exact method and state names].
- Machine acceptance of a job does not mean the physical setup is ready. Setup checks, tool availability, and operator confirmation remain in the plant's process control.

### The umati Ecosystem

| Element | Description |
| --- | --- |
| **Community and MoU** | Machine builders, component suppliers, and software vendors participate under a memorandum of understanding |
| **Sample servers** | An open-source sample implementation of OPC 40501-1 and OPC 40001-1 based on open62541, with a public Docker image and a public simulated server endpoint (public endpoint availability is not guaranteed) |
| **Sample server variants** | Variants exist for other stacks (node-opcua and opcua-asyncio) |
| **Simulated data** | The open62541 sample server provides simulated instances whose values change in a pseudo-random way, and implements read access only |
| **Dashboard (umati.app)** | A neutral sample application that shows error-free machine servers according to the defined companion specifications, with machine data delivered through an MQTT broker |
| **Gateways** | An archived OPC UA gateway published subscribed data through MQTT to the broker behind the dashboard, and another repository describes a gateway that publishes OPC UA data to MQTT as JSON messages |
| **PubSub reference** | A fork of an OPC UA cloud publisher serves as a reference implementation of OPC UA PubSub over MQTT |
| **MTConnect bridge** | A mirrored repository describes a bidirectional data bridge between umati OPC UA for Machine Tools and MTConnect |
| **Client tooling** | A TypeScript OPC UA Machinery client library is published in the community repositories [OPC UA for Machine Tools - sample implementation published - umati - universal machine technology interface +6](https://umati.org/opc-ua-for-machine-tools-sample-implementation-published/) |

Onboarding a server to the showcase dashboard follows a documented process. Participants sign the MoU, provide a GitHub account, and open an onboarding issue. The server must provide at least the Machinery namespace and a namespace for the machine instance. The requirements document is a showcase guideline, not a substitute for the normative specifications. [umati](https://showcase.umati.org/Server.html)

Practical value of the ecosystem:

- **Development without hardware**: use a sample server to develop and test clients.
- **Regression testing**: run the same client against several implementations (C, TypeScript, Python servers).
- **Demonstration**: show cross-vendor interoperability at trade fairs and pilot projects.
- **Reference behavior**: compare your server's address space against a known-good one.

### Client Implementation

#### Discovery and Monitoring Flow

```mermaid
sequenceDiagram
    participant C as Generic OPC UA Client
    participant S as Machine OPC UA Server
    C->>S: Connect (secure channel, session, certificates)
    C->>S: Read NamespaceArray and ServerProfileArray
    C->>C: Resolve Machinery and MachineTool namespace indexes by URI
    C->>S: Browse Machines entry point (Machinery namespace, node 1001)
    S-->>C: List of machine instances
    C->>S: TranslateBrowsePathsToNodeIds (Identification, Monitoring, Production)
    S-->>C: NodeIds for this server
    C->>S: Read identification properties
    C->>S: CreateSubscription and MonitoredItems (state, program, counts)
    S-->>C: DataChange notifications (value, status, source timestamp)
    C->>S: Subscribe to events (alerts, transitions)
    S-->>C: Event notifications
```

**Example:** a Python client (using the `asyncua` library) that finds machines and subscribes to a value. It matches nodes by browse name and namespace URI fragment, not by fixed numeric identifiers, so it tolerates differences between servers.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://localhost:4840"     # the machine or a local sample server

async def ns_index(client, fragment: str) -> int:
    uris = await client.get_namespace_array()
    for i, uri in enumerate(uris):
        if fragment in uri:
            return i
    raise RuntimeError(f"namespace containing {fragment!r} not found")

async def child(node, name: str):
    for c in await node.get_children():
        if (await c.read_browse_name()).Name == name:
            return c
    return None

async def descend(node, *names):
    for n in names:
        node = await child(node, n)
        if node is None:
            return None
    return node

class Handler:
    def datachange_notification(self, node, val, data):
        dv = data.monitored_item.Value
        print(f"{node} -> {val} | status={dv.StatusCode.name} | source_ts={dv.SourceTimestamp}")

async def main():
    async with Client(url=URL, timeout=10) as client:
        ns_mach = await ns_index(client, "UA/Machinery")
        machines = client.get_node(ua.NodeId(1001, ns_mach))      # well-known Machines folder

        for m in await machines.get_children():
            name = (await m.read_browse_name()).Name
            ident = await child(m, "Identification")
            info = {}
            if ident is not None:
                for p in await ident.get_properties():
                    bn = (await p.read_browse_name()).Name
                    if bn in ("Manufacturer", "Model", "SerialNumber", "ProductInstanceUri", "Location"):
                        v = await p.read_value()
                        info[bn] = getattr(v, "Text", v)
            print(name, info)

            # Example: subscribe to a variable found by browse path (path names are illustrative)
            node = await descend(m, "Monitoring", "MachineTool", "OperationMode")
            if node is not None:
                sub = await client.create_subscription(500, Handler())
                await sub.subscribe_data_change(node)
                await asyncio.sleep(30)
                await sub.delete()

asyncio.run(main())
```

**Output** (illustrative)

```text
Machine01 {'Manufacturer': 'Example Machine Tools GmbH', 'Model': 'VMC-500', 'SerialNumber': 'SN-000123', 'ProductInstanceUri': 'https://example.com/machines/sn-000123', 'Location': 'Plant1/Hall2/Cell4'}
ns=3;i=6155 -> 2 | status=Good | source_ts=2026-10-01 09:15:02.120000+00:00
```

Design notes:

- Real servers use secure channels with certificates, so production clients configure security policy, application certificate, and trust lists. The example shows an unsecured connection only for local development.
- Browse paths and type names vary by version and facet. Use TranslateBrowsePathsToNodeIds with the browse names from the specification version you target, and handle missing optional nodes gracefully.
- Always read the **StatusCode** and **SourceTimestamp** with the value.

### Edge-to-Cloud Data Path

Machine tools usually sit in a restricted OT network. Cloud and plant-wide systems consume their data through an edge component.

```mermaid
flowchart LR
    subgraph Machine[Machine Network]
        MT[Machine Tool<br/>OPC UA server<br/>umati-compatible]
    end
    subgraph Edge[Edge Gateway]
        CL[OPC UA Client<br/>subscriptions]
        NORM[Normalize<br/>units, quality, names]
        BUF[Local Buffer]
    end
    subgraph Plant[Plant / Cloud]
        BR[MQTT Broker or Kafka]
        TS[(Time-Series Store)]
        APPS[OEE, Tool Mgmt, MES, Dashboards]
    end
    MT -->|OPC UA session, SignAndEncrypt| CL
    CL --> NORM
    NORM --> BUF
    BUF -->|MQTT / Kafka| BR
    BR --> TS
    BR --> APPS
```

#### Patterns

| Pattern | Description | Considerations |
| --- | --- | --- |
| **Client/server subscription at the edge** | An edge client subscribes to machine servers and forwards data | Most common. The edge controls sessions and limits load on the control |
| **OPC UA PubSub over MQTT** | The publisher (machine or gateway) sends network messages to a broker using UADP or JSON encoding | Decouples consumers. Requires metadata handling and topic design |
| **Gateway to custom JSON** | A gateway flattens the address space into JSON messages | Easy for IT consumers. Loses some type richness unless designed carefully |
| **Aggregation server** | One OPC UA server aggregates many machines | Central entry point. Single point of failure and identity mapping work |
| **Digital twin feed** | Machine data populates asset shell submodels | Keep high-rate data outside the twin API. Publish selected values and links |

**Example:** an illustrative JSON message produced by an edge normalizer. The format is not defined by umati and is shown only to illustrate the fields worth preserving.

```json
{
  "machine": {
    "manufacturer": "Example Machine Tools GmbH",
    "model": "VMC-500",
    "serialNumber": "SN-000123",
    "productInstanceUri": "https://example.com/machines/sn-000123"
  },
  "topicPath": "acme/plant1/machining/cell4/SN-000123/monitoring/operationMode",
  "value": "Processing",
  "statusCode": "Good",
  "sourceTimestamp": "2026-10-01T09:15:02.120Z",
  "serverTimestamp": "2026-10-01T09:15:02.150Z",
  "specVersions": {
    "machinery": "as reported by server",
    "machineTool": "1.02.0"
  }
}
```

Good practice for messages leaving the machine network:

- Preserve the **source timestamp**, **status code**, and **model version** with each value.
- Carry stable machine identity from `ProductInstanceUri` and serial number, not IP addresses.
- Map the OPC UA browse path into a consistent topic or key hierarchy (for example an ISA-95-based Unified Namespace, which is a single hierarchical topic space for all plant data).
- Publish identification and capability information as retained or low-rate metadata, and telemetry at the rate consumers need.

#### Latency Bound

For a monitored item with sampling interval $T_s$, subscription publishing interval $T_p$, and network plus processing delay $L_n$, the worst-case delay from a value change to the client is approximately:

$$L_{\max} \approx T_s + T_p + L_n$$

For $T_s = 250\ \text{ms}$, $T_p = 500\ \text{ms}$, and $L_n = 50\ \text{ms}$, $L_{\max} \approx 800\ \text{ms}$. The server's supported minimum sampling rate and the control's internal update period can make real latency larger [Inference].

### KPIs and Analytics

The Machine Tools specification includes informative annexes that map machine signals to KPI calculations, and a KPI monitoring facet. Generic, time-based KPIs from state data take this form, with definitions you must document for your site:

$$U = \frac{t_{\text{executing}}}{t_{\text{powered}}}$$



$$\text{cycle time}_{\text{avg}} = \frac{t_{\text{executing}}}{N_{\text{parts}}}$$

**Example:** in a shift, a machine is powered for 480 min and executing for 312 min, producing 130 parts with 127 accepted:

$$U = \frac{312}{480} = 0.65, \qquad \text{cycle time}_{\text{avg}} = \frac{312 \times 60}{130} \approx 144\ \text{s}, \qquad Q = \frac{127}{130} \approx 0.977$$

If planned production time is 450 min and the ideal cycle time is 130 s, then:

$$A = \frac{312}{450} \approx 0.693,\quad P = \frac{130 \times 130}{312 \times 60} \approx 0.903,\quad \text{OEE} = A \cdot P \cdot Q \approx 0.693 \times 0.903 \times 0.977 \approx 0.611$$

OEE is about 61 percent under this definition. Which states count as "executing" and how planned downtime is treated are site policy choices. Different definitions make KPIs incomparable, so document and version the calculation. Also treat status quality: a `Bad` status or a disconnected client must produce a data gap, not a zero.

Useful analytics fed by the standard model:

1. **State timelines** from machine state and operation mode, with transitions from events.
2. **Job and part tracking** from transition events and production statistics.
3. **Alarm analytics** from alert and condition events (frequency, duration, recurrence).
4. **Tool analytics** from tool life indication, locks, and tool change prognoses.
5. **Forecasting** of manual interventions from prognosis types [Inference: accuracy depends on control vendor implementation].

### Bridging MTConnect and umati

**MTConnect** is an open, read-only standard with a semantic vocabulary for manufacturing equipment, served by an agent over HTTP (probe, current, sample, asset requests). Many installed machines offer MTConnect, while newer machines increasingly offer OPC UA with umati models. A bridge lets both worlds coexist.

| MTConnect Concept | Related OPC UA for Machine Tools Concept | Mapping Quality |
| --- | --- | --- |
| `AVAILABILITY` | Machinery item state "not available" versus available states | Approximate |
| `EXECUTION` (`ACTIVE`, `READY`, `STOPPED`, and so on) | Machinery item state (executing / not executing), plus job and program transitions | Approximate. Finer MTConnect states collapse |
| `CONTROLLER_MODE` | Operation mode (processing, setup, maintenance) | Approximate and control-dependent |
| `PROGRAM` | Active program in production | Good |
| `PART_COUNT` | Production statistics (produced, rejected counts) | Good, with sub-type care |
| `TOOL_NUMBER` and cutting tool assets | Tool management information | Partial |
| Conditions (`NORMAL`, `WARNING`, `FAULT`) | Alert and condition types | Good for severity, partial for lifecycle |
| Device and component model | Machinery components hierarchy | Structural mapping needs design |
| Identification (device name, UUID) | `ProductInstanceUri`, serial number | Needs explicit identity mapping |

The mapping quality column is a conceptual assessment [Inference]. Concrete bridges, such as the umatiConnect project noted earlier, define their own mapping rules. Bridge design guidance:

- Define a **canonical identity** for each machine and keep the mapping table under version control.
- Preserve **source timestamps** and map MTConnect `UNAVAILABLE` to an explicit unknown/`Bad` quality, not to a default value.
- Do not claim full compliance with a facet unless all mandatory elements are provided with correct semantics.
- Document what is lost in translation, for example MTConnect asset documents and high-rate sample detail.

### Security

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Anonymous or weakly secured sessions | Unauthorized data access or writes | Require authentication, use signed and encrypted channels (SignAndEncrypt), and avoid deprecated security policies |
| Untrusted certificates accepted by default | Man-in-the-middle exposure | Manage trust lists explicitly, and consider a Global Discovery Server or certificate authority process for renewals |
| Shared credentials across many clients | Wide blast radius | Per-application identities, role-based authorization, and least privilege |
| Job management or method calls misused | Unauthorized programs or job orders | Separate roles for read, job, and program transfer. Approvals, logging, and program integrity checks |
| NC program and job data exposure | Intellectual property loss | Restrict file access, filter data at the edge, and encrypt in transit and at rest where stored |
| Excessive sessions or monitored items | Denial of service on the control | Session and item limits, edge aggregation, and rate control |
| Flat network reachability | Lateral movement between IT and OT | Segmentation and a DMZ using IEC 62443 zone and conduit principles |
| Time and certificate expiry | Session failures | Time synchronization and expiry monitoring |

Practical rules:

- Prefer **outbound-initiated** connections from the OT zone where the architecture permits (for example edge to broker), and keep inbound OPC UA access limited to the edge gateway.
- Treat **write** capabilities (job orders, parameters, commands) as a separate risk class from monitoring. Sample servers and many deployments are read-only by design.
- Audit: log sessions, method calls, and certificate events.
- Never route safety functions through an information interface.

### Performance and Sizing

- **Monitored item count**: with $M$ machines, $n$ items each, and average change rate $f$, expect roughly $M \cdot n \cdot f$ notifications per second. For 100 machines, 60 items, and 1 Hz average: 6,000 notifications per second at the edge.
- **Server limits**: embedded servers in controls may support only a small number of sessions, subscriptions, and monitored items [Inference: vendor-specific]. Use one edge client per machine, and consume only required items.
- **Filters**: use deadbands and appropriate sampling intervals to reduce noise, and use events for alarms instead of polling.
- **Queueing**: configure monitored item queue sizes and keep-alive handling so brief client disconnections do not lose critical transitions.
- **Metadata caching**: cache namespace arrays, type information, and resolved NodeIds per session, and re-resolve after reconnection.
- **Payload size**: high-frequency waveform data does not belong in the standard monitoring model. Use separate data paths designed for it.

### Deployment Patterns

| Pattern | When to Use | Notes |
| --- | --- | --- |
| **Native server in the control** | New machines with umati support | Least hardware. Feature coverage follows the vendor's facets |
| **External OPC UA server (gateway) per machine** | Retrofit or limited control APIs | The gateway translates the control's native API into the standard model |
| **Aggregating server per cell or line** | Many machines to one entry point | Must maintain correct identity and namespaces |
| **Edge client with broker forwarding** | Plant-wide analytics and cloud | Adds buffering, normalization, and security isolation |
| **Hybrid MTConnect plus OPC UA** | Mixed fleets | Normalize to one canonical model at the edge |
| **Sample-server-based test bench** | Development and CI | Run simulated machines in containers |

Operational guidance:

- Keep a **machine registry**: identity, specification versions, supported profiles, security settings, and owner.
- Synchronize clocks (NTP, or PTP when needed) on machines and edge nodes.
- Monitor connectivity, subscription health, data freshness, and certificate expiry.
- Test client behavior after machine power-cycles, network outages, and control software updates.

### Conformance and Testing

- **Namespace and model checks**: verify loaded namespaces, model versions, and required nodes against the published nodesets.
- **Profile checks**: compare declared profiles and facets to actual address space content.
- **Client compatibility tests**: run your client against several servers (for example sample servers built on different OPC UA stacks) to catch hard-coded assumptions.
- **Identifier discipline**: verify that no client logic depends on fixed NodeIds for instance nodes.
- **Semantic checks**: validate units, enumerations, timestamps, and status handling, and test alert lifecycle (raise, acknowledge, clear).
- **Failure tests**: session loss, server restart, certificate renewal, time jumps, and high notification bursts.
- **Security tests**: reject untrusted certificates, enforce roles, and confirm write paths are blocked where intended.

The OPC Foundation publishes the normative specifications and nodesets. The umati community supplies examples and demonstration infrastructure. A product claim of "umati compatible" is most credible when it names the implemented specification versions, server profiles, and facets [Inference].

### Versioning and Lifecycle

- **Independent versions**: Machinery, Machine Tools, and base specifications evolve separately. A server states the versions it implements through namespace metadata. Clients should read them.
- **Backward compatibility**: OPC UA companion specifications follow compatibility rules, but new versions add optional and mandatory content, so test upgrades.
- **Extensions**: vendors may add proprietary nodes in their own namespaces. Keep extensions clearly separated from standard types and document them.
- **Minimum versions**: dependent specifications can require a minimum Machinery version. The cutting tool and additive manufacturing documents, for instance, cite a minimum Machine Tools version.
- **Retirement**: plan for machines that stay in service for decades while specifications keep changing. Keep gateways and adapters updateable.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coded NodeIds | Client fails on the next vendor or firmware | Resolve by browse path and namespace URI |
| Assuming all facets exist | Missing data or exceptions | Read the server profile array and handle optional nodes |
| Ignoring status codes | Bad data treated as valid | Carry quality with every value |
| Using server time instead of source time | Wrong durations and ordering | Prefer source timestamps and record both |
| Mapping vendor states loosely to standard states | Incomparable KPIs | Document mappings, and test them with the vendor |
| Treating the sample server as a full reference for behavior | Gaps in error, timing, and security handling | Also test against real controls |
| Enabling anonymous access in production | Unauthorized access | Authentication, roles, and certificate management |
| Subscribing to everything | Overloaded control | Select items, tune intervals, and aggregate at the edge |
| Mixing write and monitoring privileges | Unsafe job or program changes | Separate roles and approval processes |
| Relying on machine IP addresses as identity | Broken history when networks change | Use `ProductInstanceUri` and serial number |
| Not versioning KPI definitions | Shifting dashboards | Version calculation logic and data definitions |
| Assuming "umati" guarantees full interoperability | Integration surprises | Verify versions, profiles, and semantics per machine model |

Behavior and support levels vary between machine vendors, control firmware versions, and OPC UA stacks. Verify details against the vendor's server documentation and the normative specification versions.

### End-to-End Design Checklist

1. Inventory machines and their interfaces (native umati server, other OPC UA, MTConnect, proprietary APIs).
2. Select target specification versions (Machinery, Machine Tools, Job Management) and record them.
3. Require or document supported profiles and facets per machine model.
4. Define a canonical machine identity and naming scheme (for example `ProductInstanceUri` and serial number).
5. Build clients that discover by the Machines entry point, resolve namespaces by URI, and use browse paths.
6. Design subscriptions and events for state, production, tools, and alerts, with appropriate intervals and filters.
7. Preserve status codes and source timestamps end to end.
8. Choose the edge-to-cloud path (client subscription plus MQTT or Kafka, or OPC UA PubSub) and define topics and payloads.
9. Define KPI calculations, state mappings, and downtime rules, and version them.
10. Secure sessions with certificates, roles, and segmentation, and treat job management as a separate, controlled capability.
11. Build a test bench from sample servers and validate against real machines, including failure modes.
12. Operate with monitoring of connectivity, freshness, certificates, and model versions, and plan upgrade procedures.

**Key Points**

- umati is an ecosystem and governance initiative built on OPC UA companion specifications, not a separate protocol.
- The main standards are OPC 40001-1 (Machinery building blocks), OPC 40501-1 (Machine Tools monitoring and job management), and OPC 40001-3 (Job Management). Release 1.02.0 of the Machine Tools specification is shown as current on the OPC Foundation reference site, but verify for newer releases.
- Interoperability comes from semantic agreement: common identification, machine state, production, tool, and alert models, discoverable through a well-known Machines entry point.
- Clients must navigate by namespace URI, type, and browse path. Hard-coded NodeIds break interoperability.
- Conformance is expressed through server profiles and facets. Clients should inspect capabilities rather than assume features.
- Sample servers, a dashboard, and gateways from the community provide practical test benches, but real-control behavior still needs validation.
- Edge gateways typically bridge OPC UA to MQTT, Kafka, or PubSub while preserving quality, timestamps, and identity.
- MTConnect and umati coexist through bridges, with conceptual mappings that are approximate in places.
- Write-capable features such as job management need strict authorization, audit, and operational controls, separate from read-only monitoring.

**Conclusion**

umati and the OPC UA for Machinery and Machine Tools specifications give machine tool data a shared meaning, so one client can identify, monitor, and integrate machines from many vendors. The value comes from combining OPC UA's secure, typed communication with harmonized semantics and a community that provides reference implementations and interoperability demonstrations. In practice, success depends on careful engineering: resolving nodes by browse path, reading profiles and model versions, preserving quality and time, controlling subscriptions, securing sessions and write paths, and normalizing data at the edge before it enters MQTT, Kafka, historians, and digital-twin systems. Mixed fleets will keep using bridges to MTConnect and vendor APIs for years, so a canonical model at the edge is the pragmatic architecture.

**Related Topics**

- OPC UA information modeling, nodesets, and companion specification design
- OPC UA for Machinery (OPC 40001 series): machine state, components, and result transfer
- OPC UA Job Management and ISA-95 job order concepts
- OPC UA PubSub over MQTT: UADP and JSON encodings, metadata, and topic design
- OPC UA security: certificates, trust lists, Global Discovery Server, and role-based access
- MTConnect for machine tools and MTConnect-to-OPC UA bridging
- Unified Namespace design with machine tool data
- Asset Administration Shell submodels for machine operational and nameplate data
- OEE and KPI calculation standards for machine tools
- Tool management data, cutting tool models, and tool life analytics
- Edge gateway design: buffering, normalization, and store-and-forward
- Kafka and streaming pipelines for machine data
- IEC 62443 zones and conduits for machine data egress
- Other umati sector specifications (additive manufacturing, robotics, surface technology, woodworking, plastics)
- Interoperability testing, conformance programs, and sample server test benches