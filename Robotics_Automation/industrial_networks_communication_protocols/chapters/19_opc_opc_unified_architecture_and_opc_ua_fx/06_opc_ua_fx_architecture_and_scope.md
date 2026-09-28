## OPC UA FX Architecture and Scope


### Definition and Purpose

OPC UA FX (Field eXchange, also written UAFX) is a set of specification extensions to base OPC UA that bring standardized, vendor-independent communication down to the field level of industrial automation — the layer traditionally occupied by proprietary fieldbuses and industrial Ethernet variants (PROFINET, EtherCAT, EtherNet/IP, etc.). Where classical OPC UA client/server communication has predominantly served SCADA/MES-to-controller and controller-to-controller integration at the supervisory level, OPC UA FX extends the same information-modeling and security framework to controller-to-controller, controller-to-device, and device-to-device communication, including real-time and functional-safety data exchange.

OPC UA FX summarises the OPC Unified Architecture Field Level Communications Initiative field extensions, and this release of the UAFX specifications is focused on Controller-to-Controller communication to exchange process and configuration/parameterisation data, both non-safety and safety, using OPC UA PubSub in combination with UAFX Connections and basic diagnostics. A future version of the specifications is expected to address other communication interactions and OPC UA Client/Server for UAFX data exchange. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)

### Origin: The Field Level Communications Initiative

OPC UA FX emerged from the OPC Foundation's Field Level Communications (FLC) Initiative, launched in November 2018 with the explicit goal of extending OPC UA into Factory Automation and Process Automation use cases requiring real-time performance, motion control, and functional safety. More than 320 experts from over 60 OPC Foundation member companies contributed to the specifications, which extend the OPC UA framework down to the field level. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3695)

The initiative's scope explicitly targeted three previously-unaddressed capability gaps in base OPC UA:

- **Real-time determinism** at the field level, via Time-Sensitive Networking (TSN)
- **Motion control**, developed in collaboration with ODVA and Sercos International
- **Functional safety**, developed in collaboration with the PROFIBUS/PROFINET International (PI) Safety Working Group, feeding into OPC UA Safety (Part 15) with PubSub extensions

[Inference] The choice to collaborate with existing fieldbus organizations (ODVA, Sercos, PI) rather than compete with them suggests the FLC Initiative's strategic intent was convergence of field-level protocols under a common OPC UA-based framework rather than displacement of established real-time fieldbus ecosystems outright.

### The Five-Part Specification Structure

The OPC UA FX specification is a multi-part document made up of 5 parts, each addressing a distinct architectural concern: [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/4)

| Part | Number | Scope |
| --- | --- | --- |
| Overview and Concepts | OPC 10000-80 | Non-normative summary of UAFX concepts and how the remaining parts specify them |
| Connecting Devices and Information Model | OPC 10000-81 | Specifies the UAFX Information Model and how it meets communication requirements of industrial automation |
| Networking | OPC 10000-82 | Defines the general networking requirements for UAFX |
| OfflineEngineering | OPC 10000-83 | Specifies data structures for sharing information supporting the offline engineering of UAFX systems |
| Profiles | OPC 10000-84 | Specifies the OPC UA and networking profiles required for OPC UA FX compliance |

The first formal release, published as Release 1.00, consisted of four parts (80, 81, 82, and 84) focused on exchanging process and configuration data between automation components using OPC UA Client/Server and PubSub extensions in combination with peer-to-peer connections and basic diagnostics. This initial release laid the foundation for upcoming specification extensions addressing Controller-to-Device (C2D) and Device-to-Device (D2D) use cases, along with application profiles for motion control devices, field instruments, and I/O peripherals. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)[opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)

```mermaid
graph TD
    subgraph "OPC UA FX Specification Set"
        P80["Part 80: Overview and Concepts (non-normative)"]
        P81["Part 81: Connecting Devices and Information Model"]
        P82["Part 82: Networking"]
        P83["Part 83: OfflineEngineering"]
        P84["Part 84: Profiles"]
    end
    P80 -.describes.-> P81
    P80 -.describes.-> P82
    P80 -.describes.-> P83
    P80 -.describes.-> P84
    P81 --> AC[AutomationComponent Model]
    P82 --> NET[Network Services: TSN, Topology Discovery, Time Sync]
    P84 --> PROF[Controller Profile / Conformance Requirements]
    AC --> FE[FunctionalEntities]
    AC --> HS[Health Status]
```

### Core Architectural Concept: The AutomationComponent

The foundation of the UAFX Information Model is the AutomationComponent, an entity representing one or more Assets that may perform automation functions represented by FunctionalEntities. The AutomationComponent can also provide health status. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

This is the central abstraction that lets UAFX describe heterogeneous field equipment (a PLC, a drive, a sensor) in a uniform way:

- **Asset** — the physical or logical device being represented
- **FunctionalEntity** — a discrete automation function the AutomationComponent exposes (e.g., a specific control loop or I/O function), allowing a single physical device to expose multiple independently addressable functions
- **Health status** — standardized diagnostic reporting, consistent with the semantic-tagging approach used across OPC UA companion specifications generally

### Communication Stack and Relationship to Base OPC UA

OPC UA FX extends the core OPC UA functionality for field-level communications. Rather than replacing the OPC UA layered architecture, UAFX adds field-specific layers beneath and alongside it: [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

```mermaid
graph TB
    APP["Application Layer: AutomationComponent, FunctionalEntity Information Model"]
    SVC["OPC UA Services: PubSub, Client/Server"]
    SAFE["OPC Safety Communication Layer - Part 15"]
    CONN["UAFX Connections: peer-to-peer configuration"]
    NETSVC["UAFX Network Services: End Stations, Bridges, Topology Discovery"]
    PHY["Physical/Network Layer: TSN, SPE, VLAN, WLAN, standard Ethernet"]

    APP --> SVC
    SVC --> SAFE
    SVC --> CONN
    CONN --> NETSVC
    NETSVC --> PHY
```

OPC UA FX also adds definitions for network services and component models for End Stations and Bridges, with profiles defining the selection of specific networking services supported by these component models specified in Part 84. UAFX supports the exchange of standard and safety process data simultaneously using the OPC safety communication layer. [opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)[opcfoundation](https://reference.opcfoundation.org/UAFX/Part80/v100/docs/4)

**Key Points**

- UAFX does not introduce a new wire protocol; it standardizes an information model and connection/configuration semantics layered on existing OPC UA PubSub and Client/Server services.
- Safety and non-safety data can traverse the same UAFX Connection simultaneously, coordinated through the OPC UA Safety layer rather than a separate safety-specific channel.
- Networking scope explicitly includes Single Pair Ethernet (SPE), TSN, VLAN, and WLAN as underlying transport options, reflecting the initiative's aim to support both wired field segments and constrained/industrial wireless topologies.

### Scope Boundaries and Phased Rollout

The first release of the UAFX specifications is scoped specifically to Controller-to-Controller (C2C) communication, exchanging process and configuration/parameterisation data using OPC UA PubSub combined with UAFX Connections and basic diagnostics. This deliberate scope-limiting reflects a phased standardization strategy: [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)

```mermaid
timeline
    title UAFX Scope Rollout (Phased)
    2018 : FLC Initiative launched
    2021 : Release Candidate 1 - Controller-to-Controller focus
    2023-2025 : Formal Release - Parts 80/81/82/84 - C2C communication
    Future : Controller-to-Device (C2D) and Device-to-Device (D2D)
    Future : OPC UA Client-Server for UAFX data exchange
    Future : Motion control device profiles
```

A future version of the UAFX specifications is expected to address other communication interactions and OPC UA Client Server for UAFX data exchange, meaning the current architecture should be understood as the C2C foundation of a larger planned scope rather than the complete field-level communication model. [Inference] Given that C2D and D2D use cases involve substantially more resource-constrained end devices than controllers, their eventual specifications will likely require lighter-weight profiles than the Controller Profile defined in Part 84, though the exact mechanism for this had not been finalized in publicly available documentation at the time of writing. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)

### Relationship to Companion Specifications

UAFX is architecturally consistent with the broader OPC UA companion specification model: its AutomationComponent and FunctionalEntity types are themselves expressed as standard OPC UA ObjectTypes, and Part 81 is expected to reference or align with existing companion specs (such as Devices/DI) so that a field-level AutomationComponent's health and identification semantics remain consistent with equipment already modeled at the SCADA/MES layer. This preserves a single semantic vocabulary across the full automation pyramid rather than introducing a field-specific parallel one.

### Conclusion

OPC UA FX represents the extension of OPC UA's unified information-modeling and security architecture into the field level of industrial automation, historically the domain of proprietary real-time fieldbuses. Structured as five specification parts (Overview, Information Model, Networking, OfflineEngineering, and Profiles), its current formal scope covers Controller-to-Controller communication of process, configuration, and safety data over OPC UA PubSub, built around the central AutomationComponent/FunctionalEntity information model and supporting TSN-based deterministic networking. Controller-to-Device and Device-to-Device communication, along with Client/Server-based UAFX data exchange, remain designated for future specification releases.

**Related Topics**

- OPC UA PubSub Communication Model and Time-Sensitive Networking (TSN) Integration
- OPC UA Safety (Part 15) and Safety PubSub Extensions
- AutomationComponent and FunctionalEntity Information Modeling in UAFX Part 81
- OPC UA FX Networking: End Stations, Bridges, and Topology Discovery (Part 82)
- OPC UA FX Profiles and Conformance (Part 84)
- Comparison of OPC UA FX with Traditional Fieldbus Architectures (PROFINET, EtherCAT, EtherNet/IP)
- OfflineEngineering Workflows for UAFX System Configuration