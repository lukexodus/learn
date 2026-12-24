## OPC UA FX Field Exchange


### Overview and Scope

**OPC UA FX (Field eXchange, abbreviated UAFX)** is the OPC Foundation's extension of OPC UA for field-level communication between automation components such as PLCs, controllers, drives, and I/O devices. It is developed by the OPC Foundation's Field Level Communications (FLC) Initiative with automation vendors. It specifies a standardized information model and connection model for AutomationComponents, providing timely data delivery, security, and functional safety. [opcfoundation](https://reference.opcfoundation.org/search?q=AutomationComponents)

FX does not replace the underlying OPC UA mechanisms. It combines and constrains them:

- **OPC UA Client/Server** is used to engineer, configure, and diagnose components, and to establish connections.
- **OPC UA PubSub** (IEC 62541 Part 14, using the UADP encoding over UDP/IP) carries the cyclic data. A *Publisher* sends DataSets as NetworkMessages, and *Subscribers* receive and filter them without a session to the publisher.
- **Ethernet networking services** provide topology discovery, time synchronization, and traffic prioritization. They run on wired Ethernet and, with suitable infrastructure, on Ethernet TSN or 5G.
- **OPC UA security** supplies application certificates, group keys for PubSub, and role-based access to configuration.

For a PLC engineer, FX answers one question: how can controllers from different vendors exchange real-time process data, configuration data, and safety data through one vendor-neutral, self-describing interface, without a proprietary fieldbus profile on each side?

Release content, profiles, and product support change over time. Verify details against the current OPC 10000-80 to 10000-84 documents and the conformance statements of your products.

### Interaction Model and Release Scope

UAFX addresses Controller-to-Controller, Controller-to-Device, Controller-to-Compute, Device-to-Device, and Device-to-Compute interactions, but the first release includes only Controller-to-Controller interactions, with the others planned for future releases. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/5.2)

| Interaction | Abbreviation | Example | Status |
| --- | --- | --- | --- |
| Controller-to-Controller | C2C | One PLC sends interlock and process values to another PLC | Specified in the current release series |
| Controller-to-Device | C2D | PLC to drive, I/O block, or instrument | In development; profiles for motion, I/O, and field instruments are planned |
| Device-to-Device | D2D | Sensor directly to actuator | Planned |
| Controller-to-Compute / Device-to-Compute | C2Comp / D2Comp | PLC to an edge or compute node | Planned |

The C2C release covers the exchange of process data and configuration or parameterization data, both non-safety and safety, using OPC UA PubSub together with UAFX Connections and basic diagnostics. A secondary industry source reports that C2D, D2D, and device profiles were still at release-candidate or prototype stage in autumn 2026 [Unverified]. The OPC Foundation and the FieldComm Group are also jointly defining an instrumentation device profile for OPC UA FX that is based on PubSub and can be combined with physical layers such as Ethernet-APL, with safety (OPC UA Safety) and TSN-based deterministic exchange where appropriate. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)[opcfoundation](https://opcconnect.opcfoundation.org/?p=3931)

### Specification Parts and Release Status

The OPC UA FX specification is a multi-part document of five parts, OPC 10000-80 through OPC 10000-84. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

| Part | Title | Content |
| --- | --- | --- |
| OPC 10000-80 | UAFX Overview and Concepts | Motivation, architecture, interaction model, engineering workflow and actors, concept summary |
| OPC 10000-81 | UAFX Connecting Devices and Information Model | AutomationComponent, Asset, FunctionalEntity, ConnectionManager, ConnectionEndpoint, EstablishConnections, capabilities, security configuration |
| OPC 10000-82 | UAFX Networking | Bridge and End Station component models, IA-station and UAFX Station, topology discovery (LLDP), time synchronization (gPTP), remote management (NETCONF), priority mapping |
| OPC 10000-83 | UAFX OfflineEngineering | Data structures and file formats (AutomationML-based) for engineering systems offline |
| OPC 10000-84 | UAFX Profiles | Conformance units, facets, and profiles (for example the Controller profile), including safety facets |

**Release timeline (as retrieved; verify for updates):**

- The first released version, 1.00 of Part 80, is dated 8 November 2022. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/)
- The FX information model NodeSet has releases 1.00.03 (published 2025-07-17) and 1.00.04 (published 2026-07-22). [opcfoundation](https://reference.opcfoundation.org/nodesets/?u=http%3A%2F%2Fopcfoundation.org%2FUA%2FFX%2FData%2F)
- On 27 July 2026 the OPC Foundation published OPC UA FX Maintenance Release V1.00.04, updating Parts 81 and 84. It adds improved Asset and FunctionalEntity linking, support for multiple GDS addresses, additional DataSetReader and DataSetWriter identification, configurable communication intervals, and updated Publisher and Subscriber capabilities, along with new conformance units. [opcfoundation](https://opcconnect.opcfoundation.org/2026/09/field-level-communications-corner-september-2026/)
- A secondary source reports that a certification programme for UAFX controllers started in November 2024 using the OPC UA Compliance Test Tool [Unverified].

The consequence for implementers is that interoperability depends on the *version* of the information model and the *facets* a product claims. A product built to 1.00.03 and one built to 1.00.04 should be tested against each other before they are deployed together.

### Architecture and Communication Stack

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 376" width="100%" role="img" aria-labelledby="fx-stack-title">
<title id="fx-stack-title">OPC UA FX Communication Stack (svg_diagram)</title>
<rect width="780" height="376" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA FX Communication Stack (svg_diagram)</text>
<rect x="40" y="44" width="700" height="52" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="390" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Application: AutomationComponents, Assets, FunctionalEntities</text>
<text x="390" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">UAFX information model (Part 81), OfflineEngineering descriptors (Part 83)</text>
<rect x="40" y="106" width="330" height="52" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="205" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">OPC UA Client/Server</text>
<text x="205" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">ConnectionManager, EstablishConnections, diagnostics</text>
<rect x="380" y="106" width="360" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="560" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">OPC UA PubSub (UADP)</text>
<text x="560" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Cyclic process data, configuration data, safety data</text>
<rect x="40" y="168" width="330" height="40" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="205" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">TCP/IP (opc.tcp)</text>
<rect x="380" y="168" width="360" height="40" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="560" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">UDP/IP (unicast or multicast)</text>
<rect x="40" y="218" width="700" height="48" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="390" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Ethernet: VLAN, priority (PCP) QoS</text>
<text x="390" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Wired Ethernet, Ethernet TSN where available, 5G links</text>
<rect x="40" y="276" width="700" height="48" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="390" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Network services (Part 82)</text>
<text x="390" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">LLDP topology discovery, gPTP time synchronization, NETCONF/YANG management</text>

<text x="40" y="348" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">OPC UA security (application certificates, Security Key Service group keys) applies to both the</text>

<text x="40" y="364" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Client/Server path and the PubSub path.</text>

</svg>

This release of the UAFX specification defines Connections that use OPC UA PubSub for data exchange. The Client/Server side exists to *set up* and *manage* those connections. After a connection is established, the data path runs without a session between the two controllers. [opcfoundation](https://reference.opcfoundation.org/search?q=Connection)

### Core Concepts

| Term | Meaning |
| --- | --- |
| **AutomationComponent** | An entity that performs one or more automation functions, modelled by an AutomationComponentType. It is the base ObjectType for an FX device, controller, PLC, or instrument. |
| **Asset** | A physical or logical element represented inside an AutomationComponent (for example a controller module). A component can contain one or more Assets. |
| **FunctionalEntity** | A unit of automation function (for example a program, function block instance, or I/O function) that exposes inputs and outputs for connections. FunctionalEntities can be nested. |
| **ConnectionManager** | The entity responsible for establishing Connections. It can run on any Server that supports the FX information model. |
| **Connection** | A logical relationship between FunctionalEntities of two (or more) AutomationComponents for exchanging data. |
| **ConnectionEndpoint** | The representation of an established Connection on a connected FunctionalEntity. |
| **Descriptor** | A structured set of documents describing an AutomationComponent's functionality, capabilities, and configuration, used offline and for compatibility checks. |
| **OfflineEngineering** | The engineering of FX systems in tools before devices are online, using standardized data structures (AutomationML-based). |
| **IA-station / UAFX Station** | Network-level abstractions in Part 82. An IA-station is an assembly of one or more End Station Components and zero or more Bridge Components. A UAFX Station is an IA-station that supports the FX communication and application layer. |
| **SKS** | Security Key Service: an OPC UA server that distributes PubSub group keys to publishers and subscribers. |
| **GDS** | Global Discovery Server: provides discovery and certificate management for OPC UA applications. |
| **Publisher / Subscriber** | PubSub roles. The publisher sends NetworkMessages, and the subscriber filters them by PublisherId, WriterGroupId, and DataSetWriterId. [OPC Unified Architecture - Part 80: UAFX Overview and Concepts (Full) +3](https://reference.opcfoundation.org/specs/OPC-10000-80/full) |

### UAFX Information Model

```mermaid
flowchart TD
    AC["AutomationComponent - AutomationComponentType"]
    AS["Assets folder - FxAsset objects"]
    FES["FunctionalEntities folder"]
    FE["FunctionalEntity"]
    CEPS["ConnectionEndpoints folder - ConnectionEndpoint"]
    CD["ConfigurationData"]
    CG["ControlGroups"]
    PDS["Optional preconfigured PublishedDataSet or StandaloneSubscribedDataSet"]
    CM["ConnectionManager"]
    EC["EstablishConnections method"]
    CAP["PublisherCapabilities and SubscriberCapabilities"]
    PS["PubSub configuration - PubSubConnection, WriterGroup, DataSetWriter, ReaderGroup, DataSetReader"]
    AC --> AS
    AC --> FES --> FE
    AC --> CM
    AC --> PS
    FE --> CEPS
    FE --> CD
    FE --> CG
    FE --> PDS
    CM --> EC
    CM --> CAP
    CEPS -. "CommunicationLinks" .-> PS
```

The structure is a simplified view [Inference]. The authoritative definition is the Part 81 NodeSet.

#### AutomationComponent, Assets, and FunctionalEntities

- The **AutomationComponent** is the root object of a device's FX interface. It carries a FunctionalEntities folder and an Assets folder. [opcfoundation](https://reference.opcfoundation.org/search?q=AutomationComponentType)
- Assets and FunctionalEntities include identification information so that compatibility can be verified for each Connection. A connection should therefore be rejected or flagged when the identification or version of the two ends does not match the engineered expectation. [opcfoundation](https://reference.opcfoundation.org/search?q=Connection)
- A FunctionalEntity represents the part of the application that actually produces or consumes data. It exposes its connection points as ConnectionEndpoints, may hold *ConfigurationData*, and may expose *ControlGroups* that a connected party can take control of.

#### ConnectionManager and Capabilities

The ConnectionManager is an Object with the `EstablishConnections` Method and capability descriptions. *PublisherCapabilities* and *SubscriberCapabilities* describe what an AutomationComponent can do as publisher or subscriber (for example supported publishing intervals, numbers of connections, and security options). A ConnectionManager reads these before it proposes a configuration, so the capability values bound the legal engineering space.

#### Data Types

The Controller profile's datatype-support conformance unit lists Boolean, SByte, Byte, Int16, UInt16, Int32, UInt32, and Float. Additional types may be covered by other conformance units or optional facets [Unverified]. For cross-vendor exchange, restrict DataSets to these basic types, scale values into integers where a wider type such as a 64-bit double is not covered, and verify support for structures, arrays, and strings with each partner. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-84/full)

### Connections and the ConnectionManager

#### Connection Establishment Model

A connection is established by *configuring* both ends consistently and then letting PubSub run. The configuration is described in a **ConnectionConfigurationSet**: the endpoints, the links to PubSub objects, publishing intervals, and QoS parameters. An engineering tool or system commissioner produces it, and the ConnectionManager applies it by calling `EstablishConnections` on each AutomationComponent involved.

If a ConnectionEndpoint is not preconfigured (IsPreconfigured is FALSE), the EstablishConnections implementation creates it in the ConnectionEndpoints folder of the referenced FunctionalEntity. A preconfigured PublishedDataSet restricts such an endpoint to that DataSet for communication. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/6)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-81/full)

#### EstablishConnections Commands

`EstablishConnections` takes a sequence of commands. The following were identified in the specification text retrieved:

| Command | Purpose |
| --- | --- |
| `CreateConnectionEndpointCmd` | Create a ConnectionEndpoint on a FunctionalEntity |
| `EstablishControlCmd` | Take control of specific ControlGroups of a FunctionalEntity |
| `SetConfigurationDataCmd` | Set the FunctionalEntity's ConfigurationData |
| `ReassignControlCmd` | Reassign control to another party |
| `SetCommunicationConfigurationCmd` | Set the communication model configuration (PubSub) for the connection |
| `ReserveCommunicationIdsCmd` | Reserve WriterGroupIds, DataSetWriterIds, and the default PublisherId |

A single EstablishConnections call can contain the required commands, and the specified command order is then maintained. An `FxCommandMask` type defines which commands a ConnectionManager may use in its call. A component can therefore restrict which operations remote managers may perform. [opcfoundation](https://reference.opcfoundation.org/search?q=EstablishConnections+Call)[opcfoundation](https://reference.opcfoundation.org/search?q=EstablishConnections+Method)

#### PubSub Mapping and Identifier Handling

PubSub requires that the PublisherId, WriterGroupId, and DataSetWriterId on the publisher match the filters on its subscribers. The addressed AutomationComponent can generate unique IDs that the ConnectionManager does not know beforehand. The specification therefore offers two patterns: [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-81/e-2)

1. **Reserve, then configure.** The ConnectionManager first calls `ReserveCommunicationIdsCmd` on the publishing component to get IDs, and then distributes them to the subscribers in `SetCommunicationConfigurationCmd`.
2. **Null IDs.** The ConnectionManager can pass the PubSub configuration with identifiers set to null so that the AutomationComponent generates and assigns them. The subscribing side is then configured in a separate step. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/6.16.3)

Other points from Part 81:

- Placeholder NodeIds in the special namespace `http://opcfoundation.org/UA/FX/CM/Translation/` are not valid NodeIds and must be resolved before the ConnectionManager can use the PubSub configuration. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/6.16.3)
- There is exactly one PubSubConnection with a given Address, which determines the PublisherId used for that address. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part81/v100/docs/6.16.3)
- The relation between PubSubConfiguration elements and a ConnectionEndpoint is expressed by CommunicationLinks. [opcfoundation](https://reference.opcfoundation.org/search?q=CommunicationLinks)
- The `PubSubCommunicationFlowConfiguration` describes the sender and receiver addresses and the QoS settings of a flow. [opcfoundation](https://reference.opcfoundation.org/search?q=PubSubCommunicationFlowConfiguration)
- Part 81 describes unicast and multicast publishing, and it describes optimizing several flows between the same components into a single NetworkMessage [Unverified for the exact conditions].

#### Establishment Sequence

```mermaid
sequenceDiagram
    participant ENG as Engineering tool
    participant CM as ConnectionManager
    participant AC1 as AutomationComponent 1 (publisher)
    participant AC2 as AutomationComponent 2 (subscriber)
    participant SKS as Security Key Service
    ENG->>CM: ConnectionConfigurationSet (endpoints, links, intervals, QoS)
    CM->>CM: Resolve placeholder identifiers
    CM->>AC1: EstablishConnections with ReserveCommunicationIdsCmd
    AC1-->>CM: WriterGroupIds, DataSetWriterIds, default PublisherId
    CM->>AC1: EstablishConnections with CreateConnectionEndpointCmd and SetCommunicationConfigurationCmd
    CM->>AC2: EstablishConnections with CreateConnectionEndpointCmd and SetCommunicationConfigurationCmd
    Note over CM,AC2: Subscriber receives PublisherId, WriterGroupId, DataSetWriterId filters and security group
    AC1->>SKS: Pull security keys for the SecurityGroup
    AC2->>SKS: Pull security keys for the SecurityGroup
    AC1->>AC2: Cyclic PubSub NetworkMessages
```

The sequence is a simplified example [Inference]. Real sequences depend on the connection type, whether endpoints are preconfigured, and the capabilities of both components.

#### Commissioning Changes

The system commissioner can adjust the connection configuration, such as the addresses of the connection partners, publishing intervals, and QoS mapping tables, using a generic OPC UA client. This is intended for site-specific tuning after the offline engineering is complete. [opcfoundation](https://reference.opcfoundation.org/search?q=Connection)

### Security

FX relies on standard OPC UA security rather than a separate scheme.

| Mechanism | Use in FX |
| --- | --- |
| **Application instance certificates (X.509)** | Authenticate each AutomationComponent for Client/Server sessions, including the ConnectionManager's calls to `EstablishConnections` |
| **GDS** | Certificate management and discovery. The 1.00.04 release candidate added GDS address support in the ConnectionManager. |
| **Role-based access** | Restricts which identities may call `EstablishConnections`, set communication configuration, or take control |
| **PubSub security (SignAndEncrypt)** | Protects the cyclic NetworkMessages with group keys |
| **SKS** | The ConnectionManager configures the Security Key Server and SecurityGroupIds on the AutomationComponent as part of EstablishConnections, and publishers and subscribers then pull keys from the SKS periodically. Keys can also be pushed to targets, with the SKS retrying at a configured interval if a push target rejects them. [opcfoundation](https://opcconnect.opcfoundation.org/2026/03/field-level-communications-corner-march-2026/)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-81/annex-e) |

A secondary source summarizes FX security the same way: application certificates on each controller and device, with encrypted and authenticated connections [Unverified]. Part 80 also names a **Security Administrator** as one of the engineering actors, responsible for certificates, trust, and security groups.

**Operational guidance:**

- Keep SKS reachable from every publisher and subscriber, and keep all clocks synchronized. Key validity windows depend on time.
- Use separate security groups per zone or per application so a compromised member exposes less traffic.
- Restrict the identities that may configure connections, and log every `EstablishConnections` call.
- Plan certificate renewal. An expired certificate can stop a controller from being configured or from fetching keys.

### Networking

Part 82 defines the network-level requirements for FX, so that controllers from different vendors can share a network without custom per-vendor setup.

#### Component Models

- **End Station Component:** a network endpoint that hosts the application, remote management, time synchronization, topology discovery, and the FX layer.
- **Bridge Component:** a switching function acting as a traffic relay.
- **IA-station:** an assembly of one or more End Station Components and zero or more Bridge Components. A controller with an integrated switch is an example. [opcfoundation](https://reference.opcfoundation.org/search?q=Bridge)
- **UAFX Station:** an IA-station that supports the UAFX communication and application layer, so each UAFX Station contains at least one End Station Component where that layer lives. [opcfoundation](https://reference.opcfoundation.org/search?q=UAFX)

#### Network Services

| Service | Standard | FX requirement |
| --- | --- | --- |
| **Topology discovery** | IEEE 802.1AB (LLDP) | UAFX uses LLDP to announce IA-stations, their external ports, and their connectivity. A Topology Discovery Entity queries this through remote management to derive the physical topology for the engineer. A UAFX Station supports LLDP transmit mode on an external End Station port, and transmit and receive mode on an external Bridge port. |
| **Time synchronization** | IEEE 802.1AS-2020 (gPTP) | UAFX uses gPTP for time synchronization of UAFX Stations. |
| **Remote management** | NETCONF with YANG modules | UAFX intends all networking configuration of End Station and Bridge Components to be done through NETCONF, with LLDP YANG modules selected for topology discovery. |
| **Server announcement** | mDNS or LDS-ME (OPC 10000-12) | Clients can discover UAFX servers either with mDNS directly or with the local discovery server multicast extension. [Services and capabilities +4](https://reference.opcfoundation.org/specs/OPC-10000-82/7) |

In this release, vendor-specific means are still required for networking-related End Station and Bridge configuration, including VLAN configuration, time synchronization, and QoS. A system designer should therefore plan to use each vendor's tools for those items, and treat NETCONF-based configuration as the specified direction rather than a universal capability today. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-82/5)

LLDP and gPTP frames are untagged by their respective standards. The Part 82 text notes that gPTP frames therefore carry no priority information, and that the standard defines no device-internal priority or management for choosing their traffic class. Bridges and VLAN filters must not drop these frames. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-82/7)

#### Quality of Service and Priority Mapping

FX data flows request their treatment through two PubSub QoS attributes in the connection's flow configuration:

- **QosCategory:** the only category defined in the current Part 14 release is `opc.qos.cat://priority`. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part82/v100/docs/5)
- **PriorityLabel:** the only standard label is `opc.qos.lbl://green`, used for PubSub-based exchange of control data with FX. The DataSetWriter's datagram QoS array carries the supported label. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part82/v100/docs/5)

A UAFX Station provides a PriorityMappingTable with at least the default entries for QosCategory and PriorityLabel defined in Part 82. The table maps each label to a VLAN priority (PCP) and an IP DSCP value, so the sender marks frames consistently, and bridges map them to egress queues. The default values are listed in Part 82, and they should be reproduced from the specification rather than from memory. [opcfoundation](https://reference.opcfoundation.org/search?q=UAFX)

The retrieved text describes **priority-based** QoS. Whether a network additionally uses scheduled traffic (IEEE 802.1Qbv) or other TSN mechanisms is a network design decision outside the standardized QoS labels of this release [Inference]. Part 80 contains a concept section on networking and TSN, and Part 82 references IEEE 802.1Q-2022, 802.1AS-2020, 802.1AB-2016, and 802.3-2018 as normative inputs.

Part 82 expects the networking requirements to scale to networks with large numbers of UAFX Stations (on the order of more than a thousand), multiple network segments, multiple controllers, and multiple TSN configuration domains. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part82/v100/docs/5)

### OfflineEngineering

OfflineEngineering lets engineering tools from different vendors prepare an FX system before devices are connected.

- FX information model AML files must be based on the OPC UA FX AML libraries, and the OpcAmlMetaModel libraries support creating FX information models. AML is AutomationML, an XML-based engineering data exchange format. [opcfoundation](https://reference.opcfoundation.org/search?q=Information)
- Part 83 defines five kinds of files, and includes a worked example of configuring the information model of an AutomationComponent. [opcfoundation](https://reference.opcfoundation.org/search?q=Information)
- A *Descriptor* describes a component's capabilities and structure so a tool can check compatibility without the device.
- The engineering workflow includes setting QoS parameters such as QosCategory and PriorityLabel, and sender and receiver addresses, in the ConnectionManager's flow configuration. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part82/v100/docs/5)

The engineering workflow in Part 80 names four actors: Controls Engineer, Network Engineer, Security Administrator, and System Commissioner. Each has a phase: application engineering, security configuration, network configuration, and system integration. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/)

```mermaid
flowchart LR
    A["Controls Engineer - application engineering: programs, FunctionalEntities, Descriptors, ConnectionConfigurationSets"]
    B["Security Administrator - certificates, trust, GDS, SKS, security groups"]
    C["Network Engineer - VLANs, priority mapping, gPTP, topology"]
    D["System Commissioner - ConnectionManager, establish and adjust connections"]
    E["Operation - diagnostics, monitoring, maintenance"]
    A --> B --> C --> D --> E
    E -. "changes and fixes" .-> A
```

### Profiles, Conformance, and Certification

Part 84 defines the conformance structure:

- **Conformance units** describe single testable capabilities. They are grouped into UAFX Base, AutomationComponent, FxAsset, FunctionalEntity, and ConnectionManager groups. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-84/full)
- **Facets** bundle conformance units for a role, such as an Asset facet, a FunctionalEntity facet, a SubscriberConfiguration facet, or a UAFX Station facet.
- **Profiles** combine facets. Examples include the UAFX Controller 2024 Profile and the UAFX Controller Server 2024 Profile. [opcfoundation](https://reference.opcfoundation.org/search?q=Controller&scope=core)
- **Safety facets.** The UAFX Controller Safety Facet covers SafetyProvider and SafetyConsumer facets together with their PubSub mapper facets. Safety data is exchanged using OPC UA Safety as a safety layer over PubSub (a "black channel" principle) [Inference], and it still needs a separately certified safety implementation. [opcfoundation](https://reference.opcfoundation.org/search?q=Controller&scope=core)
- **Newer facets.** A "FunctionalEntity 2026 Facet" makes the ConnectionEndpoint ApplicationUri conformance unit mandatory. Facets are dated, so a product may claim a 2024 or 2026 variant. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-84/full)

Certification of controllers is performed with the OPC Foundation's test tooling. A secondary source reports that the OPC UA Compliance Test Tool has included several hundred FX test scripts since November 2024 [Unverified]. Ask suppliers for a certification statement, the claimed profiles and facets, and the information model version.

**What a "certified controller" does not tell you:**

- Whether it supports the *specific* data types, sizes, and publishing intervals your application needs. Check the capabilities.
- Whether the network configuration is supported without vendor-specific tools.
- Whether safety facets were tested, unless the safety facet is explicitly part of the claim.

### Practical Examples

#### Example: Browsing an AutomationComponent with Python

The following client checks that a server exposes FX namespaces and lists its FunctionalEntities and ConnectionEndpoints. Browse names such as `FunctionalEntities` and `ConnectionEndpoints` are inferred from the type definitions in Part 81 and must be verified against the NodeSet of the version you use. The code matches on names and does not depend on namespace indices.

**Example**

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.0.21:4840"


async def child_by_name(node, name):
    for child in await node.get_children():
        bn = await child.read_browse_name()
        if bn.Name == name:
            return child
    return None


async def main():
    async with Client(url=URL, timeout=10) as client:
        ns_array = await client.get_namespace_array()
        fx_uris = [u for u in ns_array if "/UA/FX/" in u]
        if not fx_uris:
            print("No FX namespaces exposed; not a UAFX AutomationComponent server")
            return
        print("FX namespaces:", fx_uris)

        for obj in await client.nodes.objects.get_children():
            fes = await child_by_name(obj, "FunctionalEntities")
            if fes is None:
                continue  # not an AutomationComponent (subtype-safe check)
            ac_name = (await obj.read_browse_name()).Name
            print(f"AutomationComponent: {ac_name}")

            for fe in await fes.get_children():
                fe_name = (await fe.read_browse_name()).Name
                print(f"  FunctionalEntity: {fe_name}")
                ceps = await child_by_name(fe, "ConnectionEndpoints")
                if ceps is None:
                    continue
                for cep in await ceps.get_children():
                    print("    ConnectionEndpoint:", (await cep.read_browse_name()).Name)

            cm = await child_by_name(obj, "ConnectionManager")
            print("  ConnectionManager present:", cm is not None)


asyncio.run(main())
```

**Output** (illustrative):

```text
FX namespaces: ['http://opcfoundation.org/UA/FX/Data/', 'http://opcfoundation.org/UA/FX/AC/']
AutomationComponent: Controller_A
  FunctionalEntity: CellInterlocks
    ConnectionEndpoint: ToControllerB_Out
  FunctionalEntity: LineStatus
    ConnectionEndpoint: FromControllerB_In
  ConnectionManager present: True
```

Library APIs and defaults differ between versions. Use a secure endpoint with a trusted certificate in production, and configure the client's security settings accordingly.

#### Example: Verifying Network Services and Priority Marking on a Capture Host

**Example**

```bash
# LLDP topology announcements (EtherType 0x88CC)
sudo tshark -i eth0 -f "ether proto 0x88cc" -Y lldp

# gPTP time synchronization messages (EtherType 0x88F7)
sudo tshark -i eth0 -f "ether proto 0x88f7" -Y ptp

# Cyclic PubSub traffic: adjust the port to the configured connection address,
# and show VLAN priority and DSCP of each frame
sudo tshark -i eth0 -f "udp port 4840" \
  -T fields -e frame.time_delta_displayed -e vlan.id -e vlan.priority \
  -e ip.dsfield.dscp -e frame.len
```

**Output** (illustrative):

```text
0.000999    100    5    40    125
0.001001    100    5    40    125
0.000998    100    5    40    125
```

A capture host's NIC may strip VLAN tags in hardware, so capture on a mirror port or disable tag offload to see them. Inter-arrival times of about the publishing interval indicate a healthy stream. Use a hardware-timestamped capture for jitter measurements.

#### Example: IEC 61131-3 Exchange Structure and Consumer Guard

The structure below uses only data types from the controller profile's list. A heartbeat counter lets the consumer detect that the publisher stopped updating, independently of the PubSub layer.

**Example**

```iecst
TYPE ST_FxC2CStatus :
STRUCT
    Heartbeat      : UINT;   // UInt16, incremented by the producer on every publish
    StateWord      : UINT;   // UInt16, bit-coded states
    Running        : BOOL;   // Boolean
    Mode           : BYTE;   // Byte
    FaultCode      : INT;    // Int16
    ActualPosition : DINT;   // Int32, scaled integer, for example 0.001 mm per count
    ActualSpeed    : REAL;   // Float
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_FxConsumerGuard
VAR_INPUT
    Rx               : ST_FxC2CStatus;  // bound to the subscribed DataSet fields
    PublishDivider   : UINT := 1;       // consumer cycles per expected producer update
    MaxMissedUpdates : UINT := 3;
END_VAR
VAR_OUTPUT
    Valid            : BOOL;
    Safe             : ST_FxC2CStatus;  // values to use by the application
END_VAR
VAR
    LastHeartbeat    : UINT;
    CycleCount       : UINT;
    MissedUpdates    : UINT;
    FirstScan        : BOOL := TRUE;
END_VAR

// Call exactly once per task cycle
IF FirstScan THEN
    LastHeartbeat := Rx.Heartbeat;
    FirstScan := FALSE;
END_IF

CycleCount := CycleCount + 1;
IF Rx.Heartbeat <> LastHeartbeat THEN
    LastHeartbeat := Rx.Heartbeat;
    CycleCount := 0;
    MissedUpdates := 0;
ELSIF CycleCount >= PublishDivider THEN
    CycleCount := 0;
    IF MissedUpdates < 65535 THEN
        MissedUpdates := MissedUpdates + 1;
    END_IF
END_IF

Valid := MissedUpdates < MaxMissedUpdates;

IF Valid THEN
    Safe := Rx;
ELSE
    Safe.Running := FALSE;      // defined substitute values on loss of the producer
    Safe.ActualSpeed := 0.0;
    Safe.StateWord := 0;
    Safe.FaultCode := -1;
END_IF
END_FUNCTION_BLOCK
```

This is application-level supervision and is not a safety function. Functional safety requires the certified safety layer and the safety facets of the controller profile.

### Timing, Bandwidth, and Sizing

#### Message Size and Bandwidth

For a stream publishing every $T_{pub}$ with an on-wire size of $S_{wire}$ bytes (UADP payload plus UDP, IP, VLAN-tagged Ethernet headers, FCS, preamble, and inter-frame gap), the bitrate is:

$$B = \frac{8\,S_{wire}}{T_{pub}}$$

The Ethernet overhead on top of the UDP payload for a VLAN-tagged IPv4 frame is $20 + 8 + 14 + 4 + 4 + 8 + 12 = 70$ bytes.

**Worked example (illustrative configuration):** one connection carrying ten 32-bit values as RawData has a UADP NetworkMessage of about 55 B. It uses a 4 B header, a 5 B group header, a 3 B payload header, a 3 B DataSetMessage header, and 40 B of fields. Its wire size is $55 + 70 = 125$ B, so at $T_{pub} = 1$ ms:

$$B = \frac{8 \times 125}{0.001} = 1\ \text{Mbit/s}$$

**Combining flows.** If three such flows between the same two components are sent as separate NetworkMessages, the wire load is $3 \times 125 = 375$ B, or 3000 bits per cycle. In one NetworkMessage with three DataSetMessages, the sizes are:

- Headers: $4 + 5 + (1 + 3 \times 2) = 16$ B
- Size array: $3 \times 2 = 6$ B
- DataSetMessages: $3 \times 43 = 129$ B
- NetworkMessage total: $151$ B, so $S_{wire} = 151 + 70 = 221$ B, or 1768 bits

The saving is about $\frac{3000 - 1768}{3000} \approx 41\ \%$ [Inference: the byte counts assume the header options chosen above]. Part 81 provides for this kind of optimization, and implementations vary in whether and how they apply it.

#### Latency Under Priority QoS

With strict-priority queuing and no scheduled gates, a high-priority frame can still wait for one lower-priority frame that has already started transmission at each hop. The worst-case blocking per hop is the transmission time of a maximum-size frame, 1542 B on the wire:

$$t_{block} = \frac{8 \times 1542}{R}$$

For $R = 100$ Mbit/s this is $123.36\ \mu s$, and for $R = 1$ Gbit/s it is $12.336\ \mu s$. Over a path of $n$ bridges ($n+1$ links):

$$D_{max} \approx \sum_{k=1}^{n+1} t_{tx,k} + \sum_{j=1}^{n} t_{br,j} + n\,t_{block} + t_{same\text{-}prio}$$

where $t_{br}$ is the bridge residence time and $t_{same\text{-}prio}$ is queueing behind other frames of the same priority.

**Illustrative numbers [Inference]:** 1 Gbit/s links, three bridges, a 125 B frame ($t_{tx} = 1\ \mu s$), an assumed $t_{br} = 5\ \mu s$ per bridge, and no other same-priority traffic:

$$D_{max} \approx 4 \times 1 + 3 \times 5 + 3 \times 12.336 = 56.0\ \mu s$$

The figure grows quickly with lower link speeds and with competing same-priority traffic. Measure on the real network, and treat the result as a budget for the control-loop dead time.

#### Age of Data

The data a consumer uses is older than the producer's sampling instant by:

$$A_{max} \approx T_{sample} + t_{offset} + D_{max} + T_{cons}$$

For 1 ms producer and consumer cycles and $D_{max} = 56\ \mu s$, $A_{max} \approx 2.1$ ms, so control loops closed across controllers must tolerate this dead time. Choose publishing intervals as multiples of the producer and consumer task cycles.

#### Receive Timeout

Each subscriber needs a timeout for each stream. A sensible rule is $T_{timeout} \ge k\,T_{pub} + J_{max}$ with $k$ of 2 to 3, where $J_{max}$ is the expected jitter. Too short a timeout causes spurious faults, and too long a timeout delays reaction to a real failure.

### Positioning Against Other Technologies

| Aspect | OPC UA FX | PROFINET | EtherNet/IP (CIP) | EtherCAT |
| --- | --- | --- | --- | --- |
| Governance | OPC Foundation | PROFIBUS & PROFINET International | ODVA | EtherCAT Technology Group |
| Data model | OPC UA information model, self-describing | GSD-based, controller-to-device centric | CIP object model | ESI-based device description |
| Transport | PubSub over UDP/IP on standard Ethernet, optionally TSN | Dedicated real-time Ethernet frames and IRT | CIP over UDP/TCP | Processing on the fly in a ring or line |
| Controller-to-controller | Core target of the first release | Supported by specific mechanisms | Supported by specific mechanisms | Typically a master-device topology |
| Controller-to-device | In development | Established | Established | Established |
| Vertical integration | Same model reaches MES, cloud, and edge | Gateways | Gateways | Gateways |

The comparison is a high-level view [Inference]. FX is a newer technology with C2C as its current focus. Established fieldbuses remain the mainstream choice for device-level, microsecond-class I/O and motion, and FX is positioned for vendor-neutral controller interoperability and a long-term unified OPC UA stack. Siemens and Unified Automation implemented the UAFX Connection Managers used in the OPC Foundation's multi-vendor demonstration. A secondary source reports the first drives with native FX support, such as the B&R ACOPOS M4, as announced [Unverified]. [arcweb](https://www.arcweb.com/blog/opc-ua-field-exchange-uafx-specifications-released-opc-foundation)

### Troubleshooting

| Symptom | Likely Cause | Typical Fix |
| --- | --- | --- |
| ConnectionManager cannot find an AutomationComponent | mDNS or LDS-ME multicast blocked; wrong or unreachable GDS address; DNS issue | Check multicast forwarding and VLAN, set explicit server addresses |
| `EstablishConnections` rejected | Command not allowed (FxCommandMask), insufficient role, or capability limit exceeded | Check permissions, publisher and subscriber capabilities, and requested interval |
| Placeholder NodeIds unresolved | Translation-namespace NodeIds not resolved before the call | Resolve the identifiers in the ConnectionConfigurationSet |
| Subscriber receives nothing | PublisherId, WriterGroupId, or DataSetWriterId mismatch; wrong address, VLAN, or multicast group | Reserve IDs through the publisher, or use generated IDs; compare captures |
| Subscriber times out intermittently | Priority mapping mismatch; congestion; interval and timeout mismatch | Align the PriorityMappingTable on both ends and the bridges; verify queue mapping; review timeout rule |
| Security failures on the data path | SKS unreachable, wrong SecurityGroupId, expired key, or clock offset | Verify SKS access and group IDs, synchronize time, check key pull or push status |
| Topology not discovered | LLDP disabled or blocked; NETCONF not reachable; non-standard bridge | Enable LLDP; verify untagged LLDPDUs pass the VLAN filters; check management access |
| gPTP does not lock | Non-gPTP bridge in the path, domain or profile mismatch, asymmetric link | Replace or reconfigure bridges; verify the grandmaster and path delay |
| Values wrong or rejected | Unsupported data type, size, or layout; mismatch between partners | Restrict to the common types; compare descriptors and DataSet definitions |
| Connection refused due to incompatibility | Asset or FunctionalEntity identification does not match the engineered expectation | Check the Descriptor, versions, and the connection's compatibility settings |
| Interoperability failure between vendors | Different information model versions or facet generations | Compare 1.00.03 versus 1.00.04 and 2024 versus 2026 facets; update or constrain features |
| Connections lost after power cycle | Configuration not persisted, or dynamic endpoints not re-established | Check persistence behavior and use preconfigured endpoints where supported |

### Best Practices

- Pin the FX information model and facet versions for the whole system, and test mixed-vendor connections before commissioning.
- Engineer offline first (Descriptors, ConnectionConfigurationSets), and keep those artifacts under version control.
- Keep DataSets small, fixed in layout, and limited to widely supported data types. Put a heartbeat or counter in every stream.
- Reserve identifiers deliberately and document the PublisherId, WriterGroupId, and DataSetWriterId of every flow.
- Define the PriorityMappingTable consistently on every end station and bridge, and verify with a capture that the marked PCP and DSCP survive each hop.
- Plan timing from measurements: compute the bandwidth and worst-case latency per path, then confirm with hardware timestamps.
- Use separate security groups per zone, restrict who can call `EstablishConnections`, keep SKS reachable, and keep clocks synchronized.
- Treat safety data separately. Use the safety facets and a certified safety implementation, and do not rely on the data link alone.
- Do not rely on a "FX-ready" label. Ask for the claimed profiles, facets, certification evidence, and supported capabilities.
- Expect the specification to keep evolving. Watch the maintenance releases and conformance-unit changes.

**Key Points**

- OPC UA FX extends OPC UA to the field level with a standardized information model (AutomationComponent, Asset, FunctionalEntity), a connection model (ConnectionManager, `EstablishConnections`, ConnectionEndpoint), and networking requirements.
- It combines Client/Server for configuration and management with PubSub (UADP over UDP/IP) for cyclic data, on Ethernet, Ethernet TSN, or 5G links.
- The first release series covers Controller-to-Controller communication, including safety data. Controller-to-Device, Device-to-Device, and compute interactions are planned for later releases.
- The specification has five parts: 80 (overview), 81 (information model and connections), 82 (networking), 83 (OfflineEngineering), and 84 (profiles).
- Part 82 uses LLDP for topology discovery, gPTP (802.1AS-2020) for time, and NETCONF as the intended configuration path. In the current release, vendor-specific means are still needed for VLAN, time synchronization, and QoS configuration.
- QoS is priority-based, through the QosCategory `opc.qos.cat://priority` and the PriorityLabel `opc.qos.lbl://green`, mapped to PCP and DSCP by a PriorityMappingTable.
- PubSub identifiers (PublisherId, WriterGroupId, DataSetWriterId) must match between ends. The ConnectionManager reserves them or lets components generate them.
- Security uses application certificates, role-based access, a GDS, and SKS group keys configured as part of connection establishment.
- Interoperability depends on the information model version (for example 1.00.03 versus 1.00.04), the claimed facets, and the supported capabilities.
- Latency, bandwidth, and age of data must be calculated and measured for each system, since standard Ethernet with priority QoS does not by itself guarantee deterministic timing.

**Conclusion**

OPC UA FX brings the OPC UA information model and security into cyclic controller communication, so that controllers from different vendors can be engineered, connected, and diagnosed with one standardized mechanism. The practical work for a PLC engineer is to engineer connections offline, choose compatible data types and intervals, align network priority and time services, configure security groups, and validate the result with captures and measurements. Starting with controller-to-controller exchange, FX is intended to grow toward device-level profiles. Until then it complements established fieldbuses rather than replacing them.

**Next Steps**

- Read the Part 80 overview and the Part 81 ConnectionManager clauses, and download the FX NodeSet for the version your products claim.
- Browse a UAFX-capable controller with a generic OPC UA client and map its FunctionalEntities and ConnectionEndpoints to your application.
- Build a two-controller lab: engineer one connection, capture its PubSub stream, and verify PCP and DSCP, LLDP, and gPTP traffic.
- Measure end-to-end latency and jitter at the planned publishing interval, with and without competing traffic.
- Review each supplier's conformance statement for profiles, facets, and information model versions.

**Related Topics**

- OPC UA Publish Subscribe and TSN
- OPC UA Security Key Service and Group Key Management
- OPC UA Global Discovery Server and Certificate Management
- OPC UA Safety (OPC 10000-15) over PubSub
- IEEE 802.1AS gPTP Profiles and Time Synchronization
- IEEE 802.1Qbv Scheduled Traffic and IEEE 802.1Qcc Configuration
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- NETCONF and YANG for Industrial Network Management
- LLDP Topology Discovery in Industrial Networks
- AutomationML for Engineering Data Exchange
- Ethernet-APL and OPC UA for Process Instrumentation
- OPC UA Compliance Testing and Certification