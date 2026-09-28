## Controller-to-Controller Communication

### Definition and Scope

Controller-to-Controller (C2C) communication is the primary use case addressed by the first formal release of the OPC UA FX specifications. It refers to horizontal, peer-to-peer data exchange directly between programmable controllers — PLCs, DCS controllers, motion controllers — without routing through a supervisory SCADA or MES tier. This release of the UAFX specifications is focused on Controller-to-Controller communication to exchange process and configuration/parameterisation data (both non-safety and safety) using OPC UA PubSub in combination with UAFX Connections and basic diagnostics.

C2C communication targets scenarios historically handled by proprietary fieldbus cross-communication mechanisms or vendor-specific controller-to-controller links (e.g., PLC-to-PLC data exchange across a production line built from mixed-vendor cells), replacing them with a vendor-neutral, standardized alternative built on OPC UA.

### Why Controller-to-Controller First

The FLC Initiative's phased rollout targets C2C before Controller-to-Device (C2D) and Device-to-Device (D2D) use cases. A future version of the UAFX specifications is expected to address other communication interactions and OPC UA Client Server for UAFX data exchange, meaning C2D and D2D remain designated for later releases.

[Inference] Controllers represent comparatively resource-rich endpoints (adequate processing power and memory for a full OPC UA stack) compared to constrained field devices such as simple sensors or I/O modules, which likely explains why the specification authors prioritized standardizing the C2C case first — it presents fewer implementation constraints while still addressing a significant real-world integration gap (mixed-vendor controller interoperability on the shop floor).

### The UAFX Connection as the Core Abstraction

C2C communication in UAFX is organized around the **UAFX Connection** — a configured, peer-to-peer data exchange relationship between two AutomationComponents, each hosted on a controller. A Connection specifies:

- Which **FunctionalEntities** on each AutomationComponent are exchanging data
- The **data set** being exchanged (mapped to OPC UA PubSub DataSets)
- Whether the exchange is standard process data, safety data, or both simultaneously
- Diagnostic and health reporting associated with the exchange

```mermaid
graph LR
    subgraph "Controller A"
        AC1[AutomationComponent A]
        FE1[FunctionalEntity: e.g. Axis Control]
        AC1 --> FE1
    end
    subgraph "Controller B"
        AC2[AutomationComponent B]
        FE2[FunctionalEntity: e.g. Conveyor Control]
        AC2 --> FE2
    end
    FE1 <-->|UAFX Connection: PubSub DataSet| FE2
    FE1 -.safety data.-> SAFE1[OPC UA Safety Layer]
    FE2 -.safety data.-> SAFE2[OPC UA Safety Layer]
    SAFE1 <--> SAFE2
```

Because Connections are defined at the FunctionalEntity level rather than the whole-device level, a single controller can maintain multiple independent Connections to different peer controllers for different automation functions, without those exchanges interfering with one another.

**Key Points**

- The UAFX Connection is a configuration construct, not a new transport protocol — it configures how existing OPC UA PubSub messaging is used between two peers.
- Connections are scoped to FunctionalEntities, enabling fine-grained, function-level peer relationships rather than coarse device-level links.
- Diagnostics are a first-class part of the Connection model, not an optional add-on, reflecting the operational need to monitor field-level links continuously.

### Transport: OPC UA PubSub as the C2C Mechanism

C2C communication uses OPC UA PubSub rather than the request/response Client/Server model, because PubSub better matches the cyclic, deterministic data-exchange patterns required at the field level:

- **Publishers** (FunctionalEntities producing data) periodically publish DataSets onto the network.
- **Subscribers** (FunctionalEntities on the peer controller) receive and consume those DataSets according to the negotiated Connection configuration.
- Underlying transport can run over UDP multicast, or — in TSN-enabled networks — over Ethernet frames scheduled for deterministic, low-jitter delivery, which is essential for closed-loop control applications where jitter directly affects control-loop stability.

This is consistent with base OPC UA PubSub concepts (Part 14) but adds UAFX-specific Connection semantics that describe *why* and *between which FunctionalEntities* a given publish/subscribe relationship exists, rather than leaving that entirely to application-level configuration as base PubSub does.

### Simultaneous Standard and Safety Data Exchange

UAFX supports the exchange of standard and safety process data simultaneously using the OPC safety communication layer. In a C2C context, this means a single UAFX Connection between two controllers can carry:

- **Non-safety process data** — e.g., production counts, current setpoints, status flags
- **Safety-related data** — e.g., emergency-stop states, safety-rated position feedback — protected by the OPC UA Safety protocol (Part 15), which adds a black-channel safety layer (CRC-based integrity checking, sequence numbering, timeout monitoring) on top of the standard, non-safety-rated PubSub transport

```mermaid
sequenceDiagram
    participant CA as Controller A - AutomationComponent
    participant NET as Network - PubSub / TSN
    participant CB as Controller B - AutomationComponent

    CA->>NET: Publish DataSet (standard process data)
    CA->>NET: Publish SafetyDataSet (OPC UA Safety layer, black channel)
    NET->>CB: Deliver DataSet
    NET->>CB: Deliver SafetyDataSet
    CB->>CB: Verify safety integrity (CRC, sequence, timeout)
    CB-->>CA: Diagnostic / health status (UAFX Connection monitoring)
```

This architecture allows a single physical and logical Connection to serve both purposes, avoiding the need for a separate safety-specific network segment — a capability directly inherited from OPC UA Safety's PubSub extensions developed jointly with the PROFIBUS/PROFINET International Safety Working Group as part of the FLC Initiative.

### Configuration and OfflineEngineering

Establishing a C2C Connection between controllers from different vendors requires shared configuration data describing each AutomationComponent's capabilities, available FunctionalEntities, and supported DataSets. This configuration information is addressed by the OfflineEngineering part of the specification (Part 83), which specifies the data structures used for sharing information that supports the offline engineering of UAFX systems — i.e., configuring Connections at design time, before the controllers are physically commissioned on the network, using engineering tools that can exchange a standardized device description independent of the controller vendor's own tool.

**Example**

A conceptual (illustrative, not normative) two-step engineering workflow for establishing a C2C Connection:

1. **Design time**: An engineer uses an OfflineEngineering-conformant tool to select Controller A's `AxisControl` FunctionalEntity and Controller B's `ConveyorControl` FunctionalEntity, and defines a Connection mapping specific process variables between them (e.g., Controller A's `CurrentPosition` maps to Controller B's `UpstreamAxisPosition` input).
2. **Runtime**: Upon commissioning, both controllers instantiate the configured UAFX Connection, negotiate PubSub DataSet parameters, and begin cyclic exchange — with the Connection's diagnostic status becoming visible to the OPC UA information model on both sides for supervisory-level monitoring.

### Networking Requirements for C2C

Because C2C communication frequently underlies time-critical control interactions (e.g., synchronized motion between two axes controlled by separate controllers), Part 82 (Networking) defines requirements including:

- **Topology discovery** — controllers can discover their network neighbors and relevant Bridges/End Stations
- **Time synchronization** — necessary for TSN-scheduled traffic and for correlating timestamps across controllers exchanging safety or motion data
- **TSN support** — for deterministic, bounded-latency delivery where the application requires it

[Inference] Not all C2C use cases require full TSN determinism; simpler configuration/parameter exchanges between controllers likely tolerate best-effort UDP multicast delivery, while closed-loop motion or safety-critical exchanges are the primary drivers for the TSN requirements defined in Part 82, though the specification's Profile mechanism (Part 84) is what formally distinguishes which networking capabilities a given implementation must support.

### Conformance via Profiles

A controller claiming C2C support conforms to a **Controller Profile** as defined in Part 84 (Profiles), which specifies the OPC UA and networking profiles required for OPC UA FX compliance. The Controller Profile aggregates the specific conformance units (analogous to companion-specification conformance units generally) a vendor's controller implementation must satisfy — covering AutomationComponent modeling, Connection establishment, PubSub messaging, and applicable networking services — to be considered UAFX C2C interoperable.

### Conclusion

Controller-to-Controller communication is the foundational use case of OPC UA FX's first specification release, enabling vendor-neutral, peer-to-peer data exchange directly between controllers using OPC UA PubSub, organized around FunctionalEntity-scoped UAFX Connections. It supports simultaneous standard and functional-safety data exchange over a shared Connection, is configured via OfflineEngineering data structures independent of any single vendor's engineering tool, and is validated for interoperability through the Controller Profile defined in Part 84. This C2C foundation is expected to be extended by future UAFX releases addressing Controller-to-Device and Device-to-Device communication.

**Related Topics**

- OPC UA FX Architecture and Scope
- OPC UA PubSub Communication Model (Part 14)
- OPC UA Safety and the Black-Channel Safety Principle (Part 15)
- Time-Sensitive Networking (TSN) Fundamentals for Industrial Control
- UAFX OfflineEngineering Data Structures (Part 83)
- UAFX Profiles and the Controller Profile (Part 84)
- Future UAFX Scope: Controller-to-Device and Device-to-Device Communication