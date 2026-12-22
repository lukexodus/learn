## OPC UA FX Field Level Communication


### Overview

OPC UA FX (Field eXchange, abbreviated UAFX) is the set of OPC UA extensions that bring OPC UA down to the field level of factory and process automation. It adds a standardized information model for automation components, a connection model for establishing and managing real-time data links, networking requirements built on Ethernet and Time-Sensitive Networking (TSN), and conformance profiles for cross-vendor interoperability.

**Refresher: OPC UA PubSub.** OPC UA PubSub (IEC 62541 Part 14) is a session-less publish/subscribe model in which Publishers emit NetworkMessages carrying DataSets and Subscribers filter them with DataSetReaders. UAFX uses it as the data plane for cyclic exchange.

**Refresher: TSN.** Time-Sensitive Networking is a family of IEEE 802.1 standards (time synchronization, scheduled traffic, frame preemption, redundancy) that gives standard Ethernet bounded latency. This lets real-time and best-effort traffic share one network.

**Key Points**

- UAFX combines **Client/Server** (engineering, verification, connection establishment) with **PubSub** (cyclic process data exchange).
- The foundation of the UAFX information model is the AutomationComponent, an entity representing one or more Assets that perform automation functions represented by FunctionalEntities, and which can also provide health status. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)
- Data links are modeled as **logical connections** between **ConnectionEndpoints**, set up by a **ConnectionManager**.
- UAFX supports the simultaneous exchange of standard and safety process data using the OPC safety communication layer defined in OPC 10000-15. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)
- TSN is an integral part of OPC UA FX, and the intent is that time-critical control data and non-deterministic traffic coexist on a single network. [br-automation](https://www.br-automation.com/en/technologies/opc-ua-fx/)
- The first release scope is **Controller-to-Controller (C2C)**. Controller-to-Device (C2D) and other interactions are in progress (see Status and Release Timeline).
- Specification details, node identifiers and profile names change between releases. Verify against the exact specification and NodeSet versions you implement.

### Motivation and Positioning

Classical fieldbuses and industrial Ethernet systems (PROFINET, EtherNet/IP, EtherCAT, Sercos and others) are usually tied to one vendor ecosystem or protocol family. They typically carry raw process data without self-describing semantics, so multi-vendor integration requires gateways or hard-coded mappings.

UAFX targets three problems:

| Problem | UAFX Approach |
| --- | --- |
| Vendor-specific data exchange between controllers and devices | A standardized, vendor-neutral information model and connection model |
| Semantics lost at the field level | OPC UA metadata and information modeling carried down to the field |
| Fragmented real-time Ethernet stacks | A common L2/L3 networking baseline with TSN and an OPC UA PubSub data plane |
| Manual, tool-specific commissioning | A defined engineering workflow with offline engineering data and automated connection establishment |

UAFX extends the existing OPC UA communication solution to address discrete and process manufacturing requirements, providing vendor-independent, end-to-end interoperability of field-level devices. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/5.2)

**Where UAFX sits among OPC UA communication styles**

| Style | Typical Role |
| --- | --- |
| Client/Server | Browse, read, write, methods, configuration, diagnostics |
| PubSub (base Part 14) | Generic one-to-many data distribution (telemetry, cloud) |
| UAFX | Deterministic, engineered, connection-oriented field communication that uses Client/Server for setup and PubSub for data |

### Status and Release Timeline

This status reflects public sources as of early October 2026. Verify against the OPC Foundation site before relying on it.

- The OPC Foundation announced the first UAFX specification release on November 8, 2022, describing it as groundwork for using OPC UA at the field level. [opcfoundation](https://opcfoundation.org/news/press-releases/the-opc-foundation-releases-the-opc-ua-field-exchange-uafx-specifications/)
- The Field Level Communications Initiative had earlier published release candidates, and more than 320 experts from more than 65 member companies contributed to the work. [controldesign](https://www.controldesign.com/industry-news/news/11291494/opc-foundation-initiative-completes-second-opc-ua-fx-specification-release-candidate)
- The UAFX NodeSet (namespace `http://opcfoundation.org/UA/FX/Data/`) has releases 1.00.03 (2025-07-17) and 1.00.04 (2026-07-22). [opcfoundation](https://reference.opcfoundation.org/nodesets/?u=http%3A%2F%2Fopcfoundation.org%2FUA%2FFX%2FData%2F)
- On July 27, 2026 the OPC Foundation published Maintenance Release V1.00.04, updating Parts 81 and 84. It includes improved Asset and FunctionalEntity linking, support for multiple GDS addresses, additional DataSetReader/DataSetWriter identification, configurable communication intervals, and updated Publisher and Subscriber capabilities. [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/)
- As of June 2026 the technical working groups were preparing a release candidate with Controller-to-Device extensions, covering motion devices, remote I/O, sensors and actuators, and a multi-vendor demo wall was being prepared for SPS 2026. [opcfoundation](https://opcconnect.opcfoundation.org/2026/06/field-level-communications-corner-june-2026/)
- An interoperability event in Esslingen, Germany (September 7-10, 2026) brought together 28 participants from 16 companies. [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/)

### Specification Structure

UAFX is a multi-part document: Part 80 (Overview and Concepts), Part 81 (Connecting Devices and Information Model), Part 82 (Networking), Part 83 (OfflineEngineering) and Part 84 (Profiles). [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

| Part | Title | Content |
| --- | --- | --- |
| OPC 10000-80 | Overview and Concepts | Motivation, interaction model, engineering workflow, terminology |
| OPC 10000-81 | Connecting Devices and Information Model | `AutomationComponent`, `Asset`, `FunctionalEntity`, `ConnectionEndpoint`, `ConnectionManager`, connection establishment, health, SKS configuration |
| OPC 10000-82 | Networking | Bridge and End Station components, UAFX Station, traffic priority/QoS, LLDP topology discovery, time synchronization, NETCONF/YANG remote management |
| OPC 10000-83 | OfflineEngineering | Data structures for sharing engineering information offline (AML-based exchange has been verified in prototyping events) |
| OPC 10000-84 | Profiles | ConformanceUnits, ConformanceGroups and profiles (for example the Controller profile) |
| OPC 10000-15 | Safety (referenced) | OPC UA Safety communication layer used for safety process data |
| OPC 10000-14 | PubSub (referenced) | Data plane for UAFX connections |

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-labelledby="t3 d3">
<title id="t3">OPC UA FX System Architecture (svg_diagram)</title>
<desc id="d3">A management plane with ConnectionManager, GDS/SKS and engineering tools above two controllers connected through TSN bridges. A dashed device box shows the Controller-to-Device extension.</desc>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#1a1a1a">OPC UA FX System Architecture (svg_diagram)</text>
<rect x="20" y="45" width="860" height="105" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="36" y="68" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Engineering and Management Plane (OPC UA Client/Server)</text>
<rect x="40" y="82" width="230" height="52" rx="6" fill="#ffffff" stroke="#6d28d9" stroke-width="1.5" />
<text x="155" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">ConnectionManager</text>
<text x="155" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">EstablishConnections</text>
<rect x="335" y="82" width="230" height="52" rx="6" fill="#ffffff" stroke="#6d28d9" stroke-width="1.5" />
<text x="450" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">GDS + SKS</text>
<text x="450" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">certificates, PubSub keys</text>
<rect x="630" y="82" width="230" height="52" rx="6" fill="#ffffff" stroke="#6d28d9" stroke-width="1.5" />
<text x="745" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Offline Engineering + NETCONF</text>
<text x="745" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Descriptors, network config</text>
<rect x="40" y="215" width="260" height="150" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="170" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Controller A (UAFX Station)</text>
<rect x="56" y="250" width="228" height="42" rx="5" fill="#ffffff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="170" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">AutomationComponent</text>
<text x="170" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Asset + FunctionalEntity</text>
<rect x="56" y="300" width="228" height="52" rx="5" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="170" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ConnectionEndpoint</text>
<text x="170" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">PubSub Writer / Reader</text>
<rect x="600" y="215" width="260" height="150" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="730" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Controller B (UAFX Station)</text>
<rect x="616" y="250" width="228" height="42" rx="5" fill="#ffffff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="730" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">AutomationComponent</text>
<text x="730" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Asset + FunctionalEntity</text>
<rect x="616" y="300" width="228" height="52" rx="5" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="730" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ConnectionEndpoint</text>
<text x="730" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">PubSub Writer / Reader</text>
<rect x="350" y="255" width="200" height="90" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="450" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">TSN Bridges</text>
<text x="450" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">gPTP time, scheduled traffic,</text>
<text x="450" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">LLDP, priority mapping</text>
<line x1="300" y1="326" x2="350" y2="326" stroke="#15803d" stroke-width="4" />
<line x1="550" y1="326" x2="600" y2="326" stroke="#15803d" stroke-width="4" />
<line x1="155" y1="134" x2="155" y2="215" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6,4" />
<line x1="745" y1="134" x2="745" y2="215" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6,4" />
<line x1="450" y1="134" x2="450" y2="255" stroke="#6d28d9" stroke-width="2" stroke-dasharray="6,4" />
<text x="165" y="185" font-family="Arial, sans-serif" font-size="10" fill="#444444">Client/Server</text>
<text x="755" y="185" font-family="Arial, sans-serif" font-size="10" fill="#444444">Client/Server</text>
<text x="458" y="200" font-family="Arial, sans-serif" font-size="10" fill="#444444">NETCONF / keys</text>
<rect x="350" y="390" width="200" height="56" rx="8" fill="#ffffff" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<text x="450" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Field Devices (I/O, drives)</text>
<text x="450" y="432" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Controller-to-Device: in progress</text>
<line x1="450" y1="345" x2="450" y2="390" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<text x="640" y="415" font-family="Arial, sans-serif" font-size="11" fill="#444444">Thick green line: PubSub (UADP) cyclic data</text>
<text x="640" y="433" font-family="Arial, sans-serif" font-size="11" fill="#444444">Dashed purple line: management traffic</text>
</svg>

**Layer view.** The UAFX communication and application layer sits above the standard OPC UA stack and uses these building blocks:

| Layer | Contents |
| --- | --- |
| UAFX application layer | AutomationComponent model, ConnectionManager, FunctionalEntities, health |
| OPC UA services | Client/Server (establishment, verification, diagnostics), PubSub (data), Safety layer (Part 15) |
| Security | Application certificates, GDS, SKS keys, user and role permissions |
| Transport | Ethernet (layer 2) and UDP/IP PubSub mappings |
| Network services | gPTP time sync, LLDP topology discovery, NETCONF/YANG management, QoS mapping |
| Link layer | Ethernet with TSN (IEEE 802.1) bridges and end stations |

### Interaction Model

UAFX addresses Controller-to-Controller, Controller-to-Device, Controller-to-Compute, Device-to-Device and Device-to-Compute interactions. The first release includes only Controller-to-Controller, and other interactions are planned for future releases. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/5.2)

| Interaction | Example | Release Scope |
| --- | --- | --- |
| C2C | PLC-to-PLC exchange of interlocks, set points, production state | Included in the 1.00 series |
| C2D | Controller to drive, remote I/O, sensor, actuator | Extension in progress (as of the cited reports) |
| D2D | Sensor to actuator without controller in the data path | Future |
| C2Compute / D2Compute | Controller or device to edge/compute workloads | Future |

### Information Model

#### Core Object Types

| Concept | Description |
| --- | --- |
| **AutomationComponent** | Entity that performs automation functions and offers connection capabilities. It is the root UAFX object that exposes assets, functional entities and health |
| **Asset** | Hard asset (physical device) or soft asset (virtual representation, for example a runtime). It carries identification used for compatibility checking |
| **FunctionalEntity** | A logical piece of automation functionality (for example a program block, an axis function, an I/O group). It owns ConnectionEndpoints, ControlGroups and ConfigurationData |
| **ConnectionEndpoint** | One end of a logical connection, living on a FunctionalEntity |
| **ControlGroup** | A selectable set of items of a FunctionalEntity over which one controlling party can hold control |
| **ConfigurationData** | Variables within a FunctionalEntity used to set up its functionality |
| **Descriptor** | Description of an Asset or FunctionalEntity (identity, version, expected variables) used to verify that what is connected matches the engineering |
| **ConnectionManager** | Server object that exposes ConnectionConfigurationSets and drives connection establishment and monitoring |
| **ConnectionConfigurationSet** | A named set of logical connections to be established |

An important part of the functional model is data exchange between FunctionalEntities using logical connections. A logical connection is represented by two ConnectionEndpoints, one on each participating FunctionalEntity. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5)

**Health.** Health status is aggregated from child to parent objects: from ConnectionEndpoints to the FunctionalEntity, from FunctionalEntities to the AutomationComponent, and from ConnectionConfigurationSets to the ConnectionManager. A supervisory client can therefore read one node and learn whether anything below it is degraded. The exact health value set is defined in Part 81. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5)

**Aggregation.** AutomationComponents can be reflected in a higher-level server (an aggregating server). Actions such as method calls performed there are passed down to the actual server, while only status and configuration information of a ConnectionEndpoint is mirrored. This supports plant-level views without giving up the control-level source of truth. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5)

#### Object Hierarchy

```mermaid
classDiagram
    class AutomationComponent {
        +Health
        +Assets
        +FunctionalEntities
        +EstablishConnections()
        +CloseConnections()
    }
    class Asset {
        +Identification
        +Descriptor
        +Verify()
    }
    class FunctionalEntity {
        +ConfigurationData
        +ControlGroups
        +PreconfiguredDataSets
        +Verify()
    }
    class ConnectionEndpoint {
        +Health
        +Direction
        +PubSub references
    }
    class ConnectionManager {
        +ConnectionConfigurationSets
        +Establish and monitor
    }
    AutomationComponent "1" --> "1..*" Asset
    AutomationComponent "1" --> "1..*" FunctionalEntity
    FunctionalEntity "1" --> "0..*" ConnectionEndpoint
    ConnectionManager ..> AutomationComponent : calls EstablishConnections
```

Class and member names in the diagram are conceptual. Use the UAFX NodeSet for the normative type definitions.

### Connection Model

#### Logical Connections over PubSub

In the PubSub-based connection model, each FunctionalEntity contains a PubSubConnectionEndpoint that references a DataSetReader and a DataSetWriter. Unidirectional connections describe one-way data exchange between FunctionalEntities, and a bidirectional exchange uses a pair of them. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5.5)

| UAFX Concept | PubSub Counterpart |
| --- | --- |
| Connection | Matched pair of ConnectionEndpoints |
| Producing endpoint | `DataSetWriter` + `WriterGroup` + `PublishedDataSet` |
| Consuming endpoint | `DataSetReader` + `ReaderGroup` + target variables |
| Security configuration | `SecurityGroup` + SKS keys |
| Communication parameters | `PublishingInterval`, offsets, message sizes, addressing |

An AutomationComponent may provide preconfigured objects, such as a PublishedDataSet. The remaining parts of the logical connection (ConnectionEndpoint, WriterGroup, DataSetWriter) are then created during connection establishment. Preconfigured DataSets let a vendor define a stable data interface for a FunctionalEntity. Integrators wire up the transport and timing at commissioning time. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5.5)

**Independent lifecycle.** Another engineering tool can update a FunctionalEntity, including its preconfigured DataSets, independent of the lifetime of a connection. The Descriptor can also describe a different version of the FunctionalEntity to be connected at runtime. This is why verification during establishment (below) exists. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5.5)

### Connection Establishment

The ConnectionManager is an OPC UA client that uses the `EstablishConnections` Method on each AutomationComponent. Establishing connections requires identity and compatibility verification of Asset and FunctionalEntity, establishing control via ControlGroup selection, setting ConfigurationData, and communication configuration. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/5)

#### Command Sequence

The ConnectionManager uses the commands in this order: `CreateConnectionEndpointCmd`, `EstablishControlCmd`, `SetConfigurationDataCmd`, `ReassignControlCmd` and `SetCommunicationConfigurationCmd`. The sequence can be sent in one `EstablishConnections` call, in which case the AutomationComponent maintains the order, or across several calls, in which case the ConnectionManager maintains it. [opcfoundation](https://reference.opcfoundation.org/search?q=SetConfigurationDataCmd)

| Command (CommandMask flag) | Purpose |
| --- | --- |
| `VerifyAssetCmd` | Check that the Asset matches the engineered Descriptor |
| `VerifyFunctionalEntityCmd` | Verify that the FunctionalEntity is the one expected by system engineering, by executing the FunctionalEntity `Verify` Method for elements that carry expected verification variables. |
| `CreateConnectionEndpointCmd` | Create a ConnectionEndpoint on the FunctionalEntity, or verify and update a preconfigured one. |
| `EstablishControlCmd` | Take control of selected ControlGroups |
| `SetConfigurationDataCmd` | Apply configured values to the keys in the endpoint configurations and the ConfigurationData (for example setting engineering units). |
| `ReassignControlCmd` | Hand control to the newly created ConnectionEndpoint |
| `SetCommunicationConfigurationCmd` | Configure the PubSub communication links, timing and security references [reference.opcfoundation.org +2](https://reference.opcfoundation.org/search?q=VerifyFunctionalEntityCmd) |

The specification defines `CloseConnections` for teardown. `CloseConnections` releases any locks that were acquired during connection establishment. [opcfoundation](https://reference.opcfoundation.org/search?q=Connection)

```mermaid
sequenceDiagram
    autonumber
    participant CM as ConnectionManager
    participant A as AutomationComponent A
    participant B as AutomationComponent B
    participant SKS as SKS
    Note over CM: Load ConnectionConfigurationSet
    CM->>A: EstablishConnections VerifyAsset, VerifyFunctionalEntity
    A-->>CM: Verification results
    CM->>B: EstablishConnections VerifyAsset, VerifyFunctionalEntity
    B-->>CM: Verification results
    CM->>A: CreateConnectionEndpoint, EstablishControl
    CM->>B: CreateConnectionEndpoint, EstablishControl
    CM->>A: SetConfigurationData, ReassignControl
    CM->>B: SetConfigurationData, ReassignControl
    CM->>SKS: Configure SecurityGroup for the connection
    CM->>A: SetCommunicationConfiguration - Writer, interval, security
    CM->>B: SetCommunicationConfiguration - Reader, filters, security
    A-->>B: PubSub DataSetMessages, cyclic, scheduled
    Note over A,B: ConnectionEndpoint health aggregated to AutomationComponent and ConnectionManager
```

#### Security Keys During Establishment

If any ConnectionEndpoints require SKS configuration, the ConnectionManager also takes care of it. If a push target rejects `SetSecurityKeys`, the SKS retries at the `RetryInterval`. After the AutomationComponent configuration is finished, the Publisher or Subscriber periodically accesses the SKS and pulls keys. Both push and pull key distribution are therefore part of the model. [opcfoundation](https://reference.opcfoundation.org/search?q=EstablishConnections+Call)

#### Auditing and Tracing

If auditing is supported, the ConnectionManager generates an `AuditClientUpdateMethodResultEventType` event for all calls of `EstablishConnections` and passes the `AuditEntryId` as part of the method invocation. The ConnectionManager also provides the `SpanContextDataType` (OPC 10000-26) in the call so log records can be correlated between the ConnectionManager and each AutomationComponent. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/6.7)

### Engineering Workflow

Part 80 defines four actors (Controls Engineer, Network Engineer, Security Administrator, System Commissioner) and four workflow phases: application engineering, security configuration, network configuration and system integration. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

```mermaid
flowchart TD
    A["Application engineering<br/>Controls Engineer: programs, DataSets,<br/>offline engineering data"] --> B["Security configuration<br/>Security Administrator: PKI, trust lists,<br/>SKS, roles"]
    B --> C["Network configuration<br/>Network Engineer: VLANs, priorities,<br/>TSN schedules, time sync"]
    C --> D["System integration<br/>System Commissioner: verify assets,<br/>establish connections, check health"]
    D --> E{"Verification OK?"}
    E -- Yes --> F["Operation: cyclic PubSub,<br/>monitoring, diagnostics"]
    E -- No --> G["Correct engineering data<br/>or device mismatch"]
    G --> A
```

**OfflineEngineering (Part 83).** Controls engineers can prepare applications without physical devices. The offline data supplies the Descriptors and connection configurations later used for verification and establishment. During the February 2026 interoperability event, participants also verified AML-based offline description exchange. [opcfoundation](https://opcconnect.opcfoundation.org/2026/03/field-level-communications-corner-march-2026/)

### Networking (Part 82)

Part 82 defines functional networking requirements including the Bridge Component, End Station Component, IA-station and UAFX Station, plus network services such as remote management, topology discovery and time synchronization for Ethernet networks. [opcfoundation](https://reference.opcfoundation.org/search?q=UAFX)

| Concern | Mechanism | Notes |
| --- | --- | --- |
| Remote network management | NETCONF with YANG modules | A UAFX Station supporting remote management supports a NETCONF server as defined in RFC 7589 (NETCONF over TLS). |
| Topology discovery | LLDP (IEEE 802.1AB) | Stations announce themselves to peers using LLDP for device and topology discovery, and Bridge Components expose remote systems data. |
| Time synchronization | gPTP (IEEE 802.1AS) | Common time base for cycle alignment and scheduled traffic |
| Traffic classes and QoS | Priority mapping | A `PriorityMappingTable` maps QosCategory and PriorityLabel combinations to PCP and DSCP values. |
| Control data | OPC UA PubSub | Real-time data plane |
| Connection setup | OPC UA Client/Server | Lower-rate, reliable management traffic |
| VLANs | Per-station VLAN interfaces | The System Commissioner updates VLAN interfaces and priority mappings on stations when the network uses deviating VLAN IDs or mechanisms. [reference.opcfoundation.org +3](https://reference.opcfoundation.org/search?q=UAFX) |

TSN devices, non-TSN OPC UA devices and standard IP Ethernet devices can coexist on the same network. Whether a given real-time guarantee holds, however, depends on every bridge on the path supporting and being configured for the required TSN features. [br-automation](https://www.br-automation.com/en/technologies/opc-ua-fx/)

**Protocol constants.** LLDP uses EtherType `0x88CC`. gPTP uses EtherType `0x88F7`. Both use the link-local multicast address `01-80-C2-00-00-0E`. OPC UA PubSub over Ethernet uses EtherType `0xB62C`.

#### Traffic Classes (Conceptual)

| Traffic | Delivery Pattern | Typical Handling |
| --- | --- | --- |
| gPTP | Periodic, tiny | Highest priority, never starved |
| Cyclic real-time PubSub | Periodic, bounded latency | Scheduled traffic class (time-aware shaper) |
| Acyclic / alarms | Event-driven, bounded | Priority class |
| Management (Client/Server, NETCONF) | Reliable, not time-critical | Best effort or lower |
| IT traffic | Bulk | Best effort, protected from interfering with scheduled windows |

### Timing and Performance Calculations

#### Cyclic Bandwidth

For one stream with payload $P$ bytes, per-frame overhead $O$ bytes (headers, FCS, preamble, inter-frame gap) and cycle time $T_c$:

$$B = \frac{8\,(P + O)}{T_c}$$

**Example.** An Ethernet-mapped (layer 2) UADP message of 200 bytes payload with a VLAN tag has $O = 14 + 4 + 4 + 8 + 12 = 42$ bytes. At $T_c = 1\,\text{ms}$:

$$B = \frac{8\,(200 + 42)}{0.001} = 1.936 \text{ Mbit/s}$$

A UDP/IPv4 mapping adds 28 bytes of IP and UDP headers, raising this to $8 \cdot 270 / 0.001 = 2.16$ Mbit/s.

#### Wire Time and Guard Band

The serialization time of a frame of $S$ bytes on a link of rate $R$ bit/s is:

$$t_{tx} = \frac{8\,S}{R}$$

A maximum-size tagged frame (1522 bytes plus 20 bytes of preamble and inter-frame gap) takes $t_{tx} = 8 \cdot 1542 / 10^{9} = 12.3\,\mu\text{s}$ at 1 Gbit/s, and about $123\,\mu\text{s}$ at 100 Mbit/s. In a time-aware shaper (IEEE 802.1Qbv) schedule, a guard band at least this long protects the scheduled window from an already-started best-effort frame. Frame preemption (IEEE 802.1Qbu/802.3br) can shrink this guard band where bridges support it.

#### End-to-End Wire Latency

For $n$ links and $n-1$ store-and-forward bridges, with bridge residence time $t_{br}$ and propagation delay $t_{prop}$:

$$L_{wire} = n \cdot t_{tx} + (n-1) \cdot t_{br} + t_{prop}$$

**Example (illustrative values).** $n = 4$, 320 bytes on the wire at 1 Gbit/s ($t_{tx} = 2.56\,\mu\text{s}$), $t_{br} = 3\,\mu\text{s}$, $t_{prop} = 0.5\,\mu\text{s}$:

$$L_{wire} = 4(2.56) + 3(3) + 0.5 = 19.74\,\mu\text{s}$$

With scheduled traffic the queuing component is designed to be zero, so $L_{wire}$ is mostly deterministic. Bridge residence times differ by device, so use measured or datasheet values.

#### Application-to-Application Latency

If publisher and subscriber applications run on independent cycles, the worst-case age of a value at the point of use can approach two cycles plus network delay:

$$L_{app}^{\max} \approx 2\,T_c + L_{wire} + J$$

where $J$ is application and scheduling jitter. If publishing, transmission window and consumption are aligned through offsets on a synchronized time base, $L_{app}$ can approach one cycle plus $L_{wire}$. This is a design model, so confirm it against your controllers' execution model.

#### Loss Detection

A subscriber that tolerates $k-1$ missed cycles declares a connection fault after:

$$T_{timeout} = k \cdot T_c$$

Choose $k$ to balance availability against reaction time. Safety connections define their own timing rules in the safety layer.

#### Time Synchronization Error Budget

Scheduled transmission needs the clock error between publisher and bridges to be small relative to the schedule's guard margins:

$$\epsilon_{sync} \ll t_{guard}$$

gPTP accuracy in practice is commonly in the sub-microsecond range on well-engineered networks [Inference]. Verify against measurements for your topology and hardware.

### Functional Safety

UAFX supports exchanging standard and safety process data simultaneously through the OPC safety communication layer (OPC 10000-15). The model follows the black-channel principle: safety communication does not trust the underlying channel. It detects corruption, loss, repetition, insertion, wrong ordering, delay and masquerading with end-to-end measures such as sequence/consecutive numbers, time expectation (watchdog), connection authentication and CRCs. Safety certification of products remains the responsibility of the product vendor and an assessment body. Network security measures are complementary to safety measures and not a substitute. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

### Security

UAFX reuses the standard OPC UA security model and adds engineering roles:

| Layer | Mechanism |
| --- | --- |
| Application authentication | X.509 application instance certificates, trust lists, GDS-based provisioning. The V1.00.04 maintenance release added support for multiple GDS addresses. |
| Client/Server channels | SecurityPolicy + `SignAndEncrypt` for `EstablishConnections`, verification and diagnostics |
| PubSub data | Message signing and optional encryption using SecurityGroup keys from the Security Key Service (SKS) |
| Authorization | Roles and permissions restrict who may call `EstablishConnections`, take control and read configuration |
| Network management | NETCONF over TLS |
| Audit | Audit events and `AuditEntryId` / span context correlation |
| Segmentation | IEC 62443 zones and conduits, VLANs [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/) |

**Refresher: SKS.** The Security Key Service is a server component that generates and distributes symmetric keys per SecurityGroup so PubSub Publishers and Subscribers can sign and encrypt NetworkMessages. Keys are distributed by pull (`GetSecurityKeys`) or push (`SetSecurityKeys`).

Encrypting a 250 µs cycle stream adds per-message cryptographic cost. Whether signing or encryption is feasible at a given cycle time depends on hardware acceleration and implementation [Unverified for specific products]. Decide per connection, using zone-based risk assessment.

### Profiles and Conformance (Part 84)

Part 84 arranges ConformanceUnits into named ConformanceGroups, including UAFX Base (for all Controllers and devices), UAFX AutomationComponent and UAFX FxAsset. The units are expressed for both roles, for example a server-side AutomationComponent that supports `VerifyFunctionalEntityCmd` and a client-side ConnectionManager capable of issuing it. The 1.00.04 Part 84 release introduced new ConformanceUnits reflecting added Part 81 functionality and refined the Descriptor content ConformanceUnits. [reference.opcfoundation.org +2](https://reference.opcfoundation.org/search?q=UAFX)

| Role | What Conformance Covers |
| --- | --- |
| UAFX Server / AutomationComponent | Information model, `EstablishConnections` commands, verification, health, PubSub endpoint support |
| UAFX Client / ConnectionManager | Ability to issue the commands and manage ConnectionConfigurationSets |
| Networking | Station requirements: LLDP, gPTP, NETCONF/YANG, priority mapping |
| Security | Certificate handling, SKS interaction |

Features beyond the Controller profile (motion, I/O, process instruments) are expected to be defined as application profiles built on the AutomationComponent model. Check the current Part 84 release for what is normative today.

### Practical Example: Two-Controller Interlock

**Scenario.** Controller A (line control) publishes a `LineRunning` flag and a `SetpointSpeed` value to Controller B (packaging) every 4 ms. Controller B publishes `Ready` and `Fault` back to A every 10 ms. Both sit on a TSN-capable network.

#### Conceptual Connection Configuration

The following structure is conceptual. It shows the information a ConnectionConfigurationSet must resolve. It is not the normative data type.

```yaml
connectionConfigurationSet: LineA_to_Packaging
connections:
  - name: A_to_B_process
    direction: unidirectional          # A produces, B consumes
    producer:
      server: opc.tcp://ctrlA.plant.local:4840
      path: AutomationComponent/LineControl      # BrowsePath-style reference
      expectedAsset: { model: "CtrlA-X", minVersion: "3.2" }
    consumer:
      server: opc.tcp://ctrlB.plant.local:4840
      path: AutomationComponent/Packaging
    dataSet: [LineRunning:Boolean, SetpointSpeed:Float]
    communication: { cycleTime_ms: 4, transport: eth-uadp, vlan: 10, priorityLabel: green }
    security: { mode: SignAndEncrypt, securityGroup: SG_LineA_Packaging, sks: "opc.tcp://sks.plant.local:4840" }
  - name: B_to_A_status
    direction: unidirectional          # B produces, A consumes
    dataSet: [Ready:Boolean, Fault:Boolean]
    communication: { cycleTime_ms: 10, transport: eth-uadp, vlan: 10, priorityLabel: green }
```

#### Orchestrator Sketch (Python, illustrative)

This script models the required command ordering and verification gating of a ConnectionManager. It does not call a real UAFX stack. Real implementations use the structures defined in the UAFX NodeSet and the method signatures of Part 81.

**Example**

```python
from dataclasses import dataclass, field
from enum import IntFlag, auto

class Cmd(IntFlag):                      # mirrors the command ordering of Part 81
    VERIFY_ASSET = auto()
    VERIFY_FE = auto()
    CREATE_ENDPOINT = auto()
    ESTABLISH_CONTROL = auto()
    SET_CONFIG_DATA = auto()
    REASSIGN_CONTROL = auto()
    SET_COMM_CONFIG = auto()

ORDER = [Cmd.VERIFY_ASSET, Cmd.VERIFY_FE, Cmd.CREATE_ENDPOINT, Cmd.ESTABLISH_CONTROL,
         Cmd.SET_CONFIG_DATA, Cmd.REASSIGN_CONTROL, Cmd.SET_COMM_CONFIG]

@dataclass
class Component:
    name: str
    expected_model: str
    actual_model: str
    log: list = field(default_factory=list)

    def establish(self, cmd: Cmd) -> bool:
        if cmd is Cmd.VERIFY_ASSET and self.actual_model != self.expected_model:
            self.log.append(f"{cmd.name}: MISMATCH ({self.actual_model} != {self.expected_model})")
            return False
        self.log.append(f"{cmd.name}: ok")
        return True

def establish_connection(producer: Component, consumer: Component) -> bool:
    for cmd in ORDER:                                   # mandated sequence
        for comp in (producer, consumer):
            if not comp.establish(cmd):
                print(f"Abort at {cmd.name} on {comp.name}; release locks and report")
                return False
    return True

a = Component("CtrlA/LineControl", "CtrlA-X", "CtrlA-X")
b = Component("CtrlB/Packaging",  "CtrlB-Y", "CtrlB-Y")
print("Connection established:", establish_connection(a, b))
print(*a.log, sep="\n")
```

**Output**

```text
Connection established: True
VERIFY_ASSET: ok
VERIFY_FE: ok
CREATE_ENDPOINT: ok
ESTABLISH_CONTROL: ok
SET_CONFIG_DATA: ok
REASSIGN_CONTROL: ok
SET_COMM_CONFIG: ok
```

With a mismatched asset model on Controller B, the run stops at `VERIFY_ASSET` and prints an abort message instead of configuring any PubSub link. This models the intent of verification: no data flows to a component that differs from the engineered one.

#### Generic NETCONF Query Shape

NETCONF payloads are standard IETF XML. The following retrieves interface configuration using the standard `ietf-interfaces` YANG module. Which modules and nodes a given UAFX Station exposes depends on its Part 82 profile and vendor implementation.

```xml
<rpc message-id="101" xmlns="urn:ietf:params:xml:ns:netconf:base:1.0">
  <get-config>
    <source><running/></source>
    <filter type="subtree">
      <interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces"/>
    </filter>
  </get-config>
</rpc>
```

### Comparison with Established Industrial Networks

| Aspect | Typical Fieldbus / Industrial Ethernet | OPC UA FX |
| --- | --- | --- |
| Ownership | Vendor- or consortium-specific stacks | OPC Foundation open standard |
| Data semantics | Mostly raw I/O images, device descriptions separate | OPC UA information model and metadata |
| Network | Often dedicated or specialized real-time hardware | Standard Ethernet + TSN, shared with IT traffic |
| Setup | Vendor engineering tool and configuration files | Standardized Descriptors, `EstablishConnections`, offline engineering data |
| Integration to IT/cloud | Gateway required | Same OPC UA stack, with aggregation and Client/Server access |
| Safety | Dedicated safety protocol per ecosystem | OPC UA Safety on the shared stack |
| Maturity | Decades of field proof | Early, with the C2C specification released and C2D still being completed |

Migration is typically stepwise: UAFX C2C between controllers first, existing fieldbuses retained below, and field devices moved as C2D and product support become available. Planned coexistence with legacy protocols depends on vendor offerings [Speculation for specific products].

### Design Patterns

| Pattern | Description |
| --- | --- |
| Cell-to-cell interlock | C2C connections exchange small, fast interlock and handshake DataSets between PLCs of different vendors |
| Supervisory aggregation | An aggregating OPC UA server mirrors AutomationComponents and ConnectionEndpoint status for plant-level HMI, MES and analytics |
| Preconfigured interface DataSets | Vendors expose stable `PublishedDataSet`s on FunctionalEntities, and integrators bind them through ConnectionConfigurationSets |
| Offline-first engineering | Build the whole connection design from Descriptors and offline data, then verify against hardware at commissioning |
| Zoned security | One SecurityGroup per connection or per cell, with SKS in a protected management zone |
| Hybrid time-critical and IT traffic | Scheduled traffic class for cyclic PubSub, best-effort for Client/Server, diagnostics and IT |

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Establishment fails at verification | Asset or FunctionalEntity does not match the Descriptor (version, model) | Descriptor in engineering data vs. the device's actual identification |
| `EstablishConnections` rejected | Missing role permission, wrong command order, ControlGroup already controlled by another party | Roles, lock/control state, call sequence |
| Connection created but no data | Reader filters (PublisherId, WriterGroupId, DataSetWriterId) or addressing differ from the writer | Communication configuration on both ends, VLAN, multicast membership |
| Data corrupted or rejected | DataSet metadata/version mismatch between endpoints | `ConfigurationVersion`, preconfigured DataSet changes |
| Encrypted stream fails | SKS unreachable, key epoch mismatch, clock offset | SKS push/pull status, `SecurityGroup`, time sync |
| Latency jitter / missed cycles | Time not synchronized, priority mapping inconsistent, bridge without TSN features on path | gPTP status, `PriorityMappingTable`, PCP/DSCP values on every hop, TSN schedule |
| Station not discovered | LLDP disabled or filtered | LLDP configuration, bridge pass-through of `01-80-C2-00-00-0E` |
| Configuration works on one vendor pair only | Optional features, different release of Part 81/84 | Conformance declarations, NodeSet versions (1.00.03 vs 1.00.04) |

Behavior varies by product and release. Use packet captures, gPTP/LLDP diagnostics and the OPC UA audit trail to localize faults.

### Best Practices Checklist

1. Fix the specification and NodeSet versions (for example 1.00.04) across all vendors before commissioning.
2. Define DataSets as small, stable, versioned interfaces, and use preconfigured `PublishedDataSet`s where supported.
3. Engineer offline first and use Descriptors to verify real devices against the design.
4. Use the full verification path (`VerifyAssetCmd`, `VerifyFunctionalEntityCmd`) in commissioning. Do not disable it to get a connection up.
5. Choose cycle times from application needs and compute bandwidth, guard bands and latency budgets per link.
6. Make time synchronization (gPTP) a prerequisite. Monitor its offset as a health indicator.
7. Keep one consistent priority mapping (PCP/DSCP) across all stations and bridges, and document it.
8. Separate management traffic (Client/Server, NETCONF) from scheduled real-time traffic.
9. Use SKS-managed `SignAndEncrypt` where data crosses zones, and measure the real-time impact before enabling it on the fastest streams.
10. Provide GDS and SKS redundancy, and plan certificate and key lifecycle in the security configuration phase.
11. Enable auditing and propagate trace context so connection establishment is traceable end to end.
12. Treat safety connections separately: follow safety layer timing rules and product safety manuals.
13. Run multi-vendor interoperability tests with packet captures, since optional features differ between implementations.

**Conclusion**

OPC UA FX extends OPC UA to the field level by combining a standardized AutomationComponent information model, ConnectionManager-driven connection establishment, PubSub-based real-time data exchange, TSN networking services and conformance profiles. The 1.00 specification series currently focuses on Controller-to-Controller communication, with Controller-to-Device extensions in progress. Successful deployments depend on disciplined engineering (offline data and Descriptors), a correctly configured and synchronized TSN network, managed security keys and certificates, and verified conformance across vendors.

**Related Topics**

- TSN standards in depth: IEEE 802.1AS, 802.1Qbv, 802.1Qbu/802.3br, 802.1CB and the IEC/IEEE 60802 industrial profile
- OPC UA Safety (Part 15) and black-channel safety communication
- OPC UA PubSub configuration model and Security Key Service operation
- Offline engineering data exchange with AutomationML (Part 83)
- NETCONF/YANG for network commissioning of industrial devices
- OPC UA FX Controller-to-Device: motion, remote I/O and field instruments
- Aggregating servers and plant-wide OPC UA architectures
- IEC 62443 zone and conduit design for OPC UA FX networks
- Conformance and interoperability testing of UAFX implementations
- Migration strategies from PROFINET, EtherNet/IP, EtherCAT and Sercos to OPC UA FX