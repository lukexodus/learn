## Companion Specifications: PackML, Euromap, Robotics, and Machine Vision


### Overview

An **OPC UA Companion Specification** is a domain-specific information model built on the OPC UA meta-model (IEC 62541). The OPC UA core standard provides the grammar: nodes, references, types, methods, events and state machines. A companion specification provides the vocabulary, meaning the standardized object types, variables, methods, events and conformance profiles that, for example, a robot, an injection molding machine or a vision system must expose. This is what turns generic connectivity into **semantic interoperability**, because any compliant client can interpret the data without a vendor-specific driver.

**Refresher: NodeSet and namespace.** A *NodeSet* is the machine-readable XML definition of an information model's types and nodes. Each model has a globally unique *namespace URI*, and servers publish the URIs they use in the `NamespaceArray`, so clients resolve numeric namespace indices at runtime.

**Refresher: OPC UA state machines.** OPC UA defines `FiniteStateMachineType` objects whose `CurrentState` variable reports the active state. Transitions are triggered by methods whose `Executable` attribute indicates whether the call is currently allowed, and by events that report transitions.

This item covers four families:

| Family | Specification IDs | Domain | Primary Pattern |
| --- | --- | --- | --- |
| **PackML** | OPC 30050 | Packaging and discrete machine control (ISA-TR88.00.02 / OMAC) | Standardized state machine, modes, status and admin data |
| **Euromap / plastics and rubber** | OPC 40083 (general types), OPC 40077 (injection molding machine to MES), OPC 40079 (machine to handling/robot), OPC 40082-x (peripherals) | Injection molding cell | Machine as server, MES as client; datasets, jobs, cycle events |
| **Robotics** | OPC 40010-1 (Vertical Integration) | Industrial robot systems | Structure, asset data, condition monitoring, high-level control |
| **Machine Vision** | OPC 40100-1 (control, recipes, results), OPC 40100-2 (asset management, condition monitoring) | Vision systems | Hierarchical state machine plus recipe, configuration and result management |

**Key Points**

- All four models extend common building blocks: the OPC UA Devices model (OPC 10000-100) for identification, and in several cases the Machinery model (OPC 40001-1).
- PackML and Machine Vision are **state-machine centric**. Robotics is **structure and asset centric** with added operation control. Euromap 77 is **data-exchange and job-management centric**.
- Contents that vary widely between vendors (vision results, recipes, robot programs) are intentionally modeled as managed containers, so the specification standardizes the *handling* but not always the *content*.
- Companion specifications define semantics, not security. Authentication, encryption and authorization come from the OPC UA security model and must be configured separately.
- Version numbers, optional features and node names differ between releases. Always work from the published NodeSet and the specification version your devices declare.

### How Companion Specifications Are Built and Used

#### Anatomy of a Companion Specification

| Element | Purpose |
| --- | --- |
| Namespace URI | Globally unique identifier of the model, used to resolve indices at runtime |
| ObjectTypes / VariableTypes | Reusable type definitions with mandatory and optional members (modelling rules) |
| ReferenceTypes | Typed relationships (for example *Controls* between a controller and a motion device) |
| Methods | Standardized commands with defined signatures and result codes |
| Events and conditions | Standardized notifications and alarms |
| DataTypes | Structures and enumerations |
| Profiles, facets, conformance units | Define what a server or client must support to claim conformance |
| NodeSet XML | Machine-readable model for import into servers, clients and tools |

#### Development Process

The specifications in this item are typically created in **joint working groups (JWG)** between an industry association and the OPC Foundation. EUROMAP and the OPC Foundation set up a JWG for plastics and rubber machinery, and later publications appear both as EUROMAP recommendations and as OPC Companion Specifications, the latter being the neutral base versions for international adoption. The VDMA initiatives for Robotics (started 2017) and Machine Vision (started 2016) follow the same joint model.

#### Layered Reuse

Companion specifications are layered rather than standalone:

1. **OPC UA core** (Parts 3, 5, 9, 10, 14 and others): meta-model, state machines, alarms, PubSub.
2. **Generic building blocks**: OPC 10000-100 Devices, and OPC 40001-1 Machinery (identification, machine state, operation mode).
3. **Domain models**: the specifications covered here.
4. **Vendor extensions**: subtypes and additional objects in the vendor's own namespace.

Reuse across domains is common. For example, the tobacco machine specification models its state machines as subtypes of the PackML base state machine, and the weighing technology specification uses PackML state machines for its scale devices. The crane and hoist specification subtypes the robotics `MotionDeviceType` to stay compatible with robotics-aware clients, and the machine vision asset management part references that same motion device type.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-labelledby="t4 d4">
<title id="t4">Companion Specifications in a Production Cell (svg_diagram)</title>
<desc id="d4">An MES client above four OPC UA servers, each using a companion specification, built on shared OPC UA Devices and Machinery building blocks and the OPC UA core.</desc>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#1a1a1a">Companion Specifications in a Production Cell (svg_diagram)</text>
<rect x="20" y="45" width="860" height="60" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="450" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">MES / SCADA / Aggregating Server (OPC UA Client)</text>
<text x="450" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Discovers models by namespace URI, subscribes to state, events and results</text>
<rect x="20" y="140" width="200" height="125" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="120" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Injection Molding Machine</text>
<text x="120" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC 40077 (Euromap 77)</text>
<text x="120" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">+ OPC 40083 general types</text>
<text x="120" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">datasets, jobs, cycle events</text>
<text x="120" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">machine = server</text>
<rect x="240" y="140" width="200" height="125" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="340" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Robot System</text>
<text x="340" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC 40010-1 Robotics</text>
<text x="340" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">MotionDevice, Controller,</text>
<text x="340" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">SafetyState (informational)</text>
<text x="340" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">program load, start, stop</text>
<rect x="460" y="140" width="200" height="125" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="560" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Vision Inspection</text>
<text x="560" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC 40100-1 / 40100-2</text>
<text x="560" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">VisionStateMachine,</text>
<text x="560" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">recipes, configs, results</text>
<text x="560" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">ResultReady events</text>
<rect x="680" y="140" width="200" height="125" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="780" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Packaging Line</text>
<text x="780" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">OPC 30050 PackML</text>
<text x="780" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">unit modes, states,</text>
<text x="780" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">status, admin, statistics</text>
<text x="780" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Start, Stop, Hold, Abort</text>
<line x1="120" y1="105" x2="120" y2="140" stroke="#6d28d9" stroke-width="2" />
<line x1="340" y1="105" x2="340" y2="140" stroke="#6d28d9" stroke-width="2" />
<line x1="560" y1="105" x2="560" y2="140" stroke="#6d28d9" stroke-width="2" />
<line x1="780" y1="105" x2="780" y2="140" stroke="#6d28d9" stroke-width="2" />
<rect x="20" y="300" width="860" height="125" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" />
<text x="450" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Shared Foundations</text>
<text x="450" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC 10000-100 Devices (identification, ComponentType, asset data)</text>
<text x="450" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC 40001-1 Machinery (machine state, operation mode) - used where a model adopts it</text>
<text x="450" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OPC UA core: state machines, methods, events, alarms, security, PubSub</text>
<line x1="450" y1="265" x2="450" y2="300" stroke="#6b7280" stroke-width="2" stroke-dasharray="6,4" />
<text x="458" y="288" font-family="Arial, sans-serif" font-size="10" fill="#444444">types reused / extended</text>
</svg>

### PackML (OPC 30050)

#### Background

PackML is the packaging machine state model of the OMAC organization, standardized as ISA-TR88.00.02. OPC 30050 is its OPC UA mapping. PackML defines three elements: **unit modes** (such as Producing, Maintenance and Manual), **state machines** representing the unit's operational state, and **PackTags** (a standard set of tag names). The OPC UA mapping replaces tag conventions with typed OPC UA constructs, using state machines for state, methods for commands and data types for structured data. The mapping covers PackML 1.01.

#### Information Model

| Element | Role |
| --- | --- |
| `PackMLBaseObjectType` | Entry object type that aggregates state machines, status, admin and mode handling |
| `PackMLBaseStateMachineType` | Top-level PackML state machine |
| Nested machine and execute state machines | Sub-state machines hosted by parent states. The sub-machine of the base machine's *Cleared* state and the execute sub-machine of the running state are driven together |
| `SetUnitMode` method | Lets a client change the unit mode. It can be rejected if the requested mode is not allowed for the current mode or state |
| `PackMLStatusObjectType` | Status data including `CurrentState` and product data |
| Admin object | Administrative functionality, including state statistics |
| `SetMachSpeed` method | Optional machine speed command (a server facet) |

The model's `CurrentState` variable follows the standard OPC UA state machine pattern. PackML methods have an `Executable` attribute that follows the state, so a client can discover which commands are valid right now instead of hard-coding the transition table. The standard "acting" states (for example Starting, Stopping, Holding) complete automatically or are left by the equipment, while "waiting" states (for example Idle, Held, Stopped) wait for a command.

#### State Model

The Aborted state keeps machine status information relevant to the abort condition, and the machine can leave it only after an explicit Clear command, typically following manual intervention. The Execute state means the machine is actively carrying out the behaviour of the selected mode. In production mode that means producing product.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting: Reset
    Resetting --> Idle: SC
    Idle --> Starting: Start
    Starting --> Execute: SC
    Execute --> Completing: SC
    Completing --> Complete: SC
    Complete --> Resetting: Reset
    Execute --> Holding: Hold
    Holding --> Held: SC
    Held --> Unholding: Unhold
    Unholding --> Execute: SC
    Execute --> Suspending: Suspend
    Suspending --> Suspended: SC
    Suspended --> Unsuspending: Unsuspend
    Unsuspending --> Execute: SC
    Execute --> Stopping: Stop
    Held --> Stopping: Stop
    Suspended --> Stopping: Stop
    Stopping --> Stopped: SC
    Execute --> Aborting: Abort
    Stopped --> Aborting: Abort
    Aborting --> Aborted: SC
    Aborted --> Clearing: Clear
    Clearing --> Stopped: SC
```

In the diagram, SC means *state complete*, an automatic transition when an acting state finishes. This is the conventional production-mode flow of the PackML model and is simplified. In a given implementation, which commands are accepted depends on the active unit mode, and different modes may use different state subsets. Check the mode definitions of the target machine.

#### Standardized Commands

The method set maps to PackML commands: `Abort`, `Clear`, `Stop`, `Reset`, `Start`, `Hold`, `Unhold`, `Suspend`, `Unsuspend` and `ToComplete`. Server and client facets in the specification declare which of these an implementation supports or can issue.

#### Typical Uses

| Use Case | How PackML Helps |
| --- | --- |
| Line-level coordination | A line controller issues the same Start/Stop/Hold semantics to heterogeneous machines |
| OEE and downtime analysis | State durations (admin statistics) are classified uniformly across vendors |
| Operator displays and alarms | One state vocabulary regardless of machine builder |
| Reuse in other models | Other specifications subtype the PackML state machines to add domain guards and states |

### Euromap and Plastics and Rubber Machinery (OPC 40083, 40077, 40079, 40082-x)

#### Specification Family

The EUROMAP OPC UA work started as pure EUROMAP recommendations. The foundation of all OPC UA specifications for plastics and rubber machinery is EUROMAP 83, which defines general types used by the specific models. EUROMAP 77 (data exchange between injection molding machines and MES) is identical to OPC 40077, and the EUROMAP 82 series for peripheral devices is identical to the OPC 40082 series. According to the EUROMAP overview page at the time of research, EUROMAP 83 was at release 1.03 (June 2021) and EUROMAP 77 at release 1.01 (June 2020). Newer releases may exist, so check the current EUROMAP and OPC Foundation listings.

| Specification | Scope |
| --- | --- |
| OPC 40083 / EUROMAP 83 | General type definitions shared by the family |
| OPC 40077 / EUROMAP 77 | Injection molding machine (IMM) to MES (vertical) |
| OPC 40079 / EUROMAP 79 | IMM to robot or handling device (horizontal) |
| OPC 40082-1 / 82.1 | Temperature control units |
| OPC 40082-2 / 82.2 | Hot runner controllers |
| OPC 40082-3 / 82.3 | Liquid silicone rubber (LSR) dosing units |

The vertical and horizontal split matters. OPC 40077 and OPC 40079 together provide vertical and horizontal communication of injection molding machines. When the specifications moved under the OPC Foundation umbrella, the namespace that identifies the interface standard globally moved from euromap.org to opcfoundation.org, so servers and clients built on early recommendation drafts need to be checked for old namespace URIs.

#### Relationship to Euromap 63

EUROMAP 63 is the older, file-based data exchange interface for injection molding machines, typically exporting data files per cycle to a host computer. EUROMAP 77 follows a different pattern. The injection molding machine becomes an OPC UA server and the MES a client that connects to it, giving a live, structured data model instead of file transfer. Some machines and retrofits still bridge 63-style data into 77-style address spaces through gateways.

#### OPC 40077 Content

OPC 40077 describes the interface between injection molding machines and manufacturing execution systems. It allows datasets to be transferred between the machine and the MES for building a central dataset repository. It builds on OPC 10000-100 (Devices) and the conventions of OPC 40083.

Types defined in the general model and used by 40077 include:

| Type (from OPC 40083) | Purpose |
| --- | --- |
| `MachineInformationType` | Identification and descriptive machine data |
| `MachineConfigurationType` | Static or semi-static machine configuration |
| `MachineMESConfigurationType` | Configuration relevant to the MES interface |
| `MachineStatusType` | Current machine status |
| `MachineMESStatusType` | Status of the MES interface and jobs |
| `PowerUnitsType` | Power unit data |
| `CycleParametersEventType` | Event carrying per-cycle parameters |
| `ProductionDatasetManagementType` | Management of production datasets |

The IMM interface covers machine information, status, MES job and dataset management, and cycle events. Which optional blocks (job management, dataset management, cycle events) a given machine implements is partly at the manufacturer's discretion, so purchase specifications should name them explicitly.

#### Typical Data Flow

```mermaid
sequenceDiagram
    autonumber
    participant MES as MES (OPC UA Client)
    participant IMM as Injection Molding Machine (OPC 40077 Server)
    MES->>IMM: Connect, secure channel, session
    MES->>IMM: Read MachineInformation, MachineConfiguration
    MES->>IMM: Subscribe to MachineStatus, MachineMESStatus
    MES->>IMM: Subscribe to CycleParametersEvent
    MES->>IMM: Provide job and dataset via management methods
    IMM-->>MES: Status changes, job acceptance state
    loop every molding cycle
        IMM-->>MES: CycleParametersEvent with measured cycle values
    end
    IMM-->>MES: Job complete, counters updated
```

The sequence is conceptual. Method names, required arguments and the job state model are defined in OPC 40077 and OPC 40083, and the exact set depends on the implemented profile.

#### Production Estimate Example

For a mold with $c$ cavities and cycle time $T_{cycle}$, the nominal output rate is:

$$R = \frac{3600\,c}{T_{cycle}} \quad \text{[parts/h]}$$

With $c = 4$ and $T_{cycle} = 24\,\text{s}$, $R = 600$ parts/h. A `CycleParametersEvent` stream at this rate is one event per 24 s, which is a negligible load. The data volume is dominated by the number of parameters carried per event and by any high-rate monitored variables.

### Robotics (OPC 40010-1)

#### Background and Scope

The VDMA OPC Robotics Initiative was established in 2017 because no unified interface standard for robots existed. OPC 40010-1 (Vertical Integration) structures an integrated robot system into components, provides vendor-independent access to asset information of the system and its components, represents motion devices with one or more axes, and defines common condition-monitoring parameters. Version 1.02 was announced on October 23, 2025. It adds remote operation: starting and stopping the robot system and loading and unloading robot programs through dedicated state machines.

#### Core Structure

The `MotionDeviceSystemType`, a subtype of the Devices `ComponentType`, is the root. It contains containers for the following:

| Container | Contents |
| --- | --- |
| `MotionDevices` | One or more `MotionDeviceType` instances |
| `Controllers` | One or more `ControllerType` instances |
| `SafetyStates` | One or more `SafetyStateType` instances |

A motion device is an independent device with at least one axis, such as an industrial robot, a positioner or a mobile platform. A motion device system is the whole system with one or more motion devices and one or more controllers, such as a robot cell. Each motion device that has its own type plate gets its own `MotionDeviceType` instance. A controller is the control unit of one or more motion devices, for example a control cabinet or a PLC.

```mermaid
classDiagram
    class MotionDeviceSystemType {
        MotionDevices
        Controllers
        SafetyStates
    }
    class MotionDeviceType {
        Axes
        PowerTrains
        Identification
    }
    class ControllerType {
        Programs
        SystemOperation
        TaskControl
    }
    class SafetyStateType {
        EmergencyStopFunctions
        ProtectiveStopFunctions
    }
    MotionDeviceSystemType --> MotionDeviceType : contains
    MotionDeviceSystemType --> ControllerType : contains
    MotionDeviceSystemType --> SafetyStateType : contains
    ControllerType --> MotionDeviceType : Controls
    ControllerType --> SafetyStateType : HasSafetyStates
```

The class diagram is conceptual and omits many optional members. The `Controls` reference (inverse name `IsControlledBy`) relates a motion device and its controller. The `HasSafetyStates` reference (inverse `SafetyStatesOf`) relates safety states to a controller. A system with several controllers is modelled by multiple `ControllerType` instances. For example, one controller may control both articulated robots while another controls a mobile platform.

#### Operation and Control

The `ControllerType` offers add-ins such as `SystemOperationType` (system-level operation) and a `Programs` folder based on a file directory type for robot programs. Related task control types describe the controller's task execution. Stop-type methods carry a `StopMode` argument to distinguish stop categories. Control and program management are optional features reflected in server facets: Base, MDS Operation, AM Extended (asset management) and CM Extended (condition monitoring).

#### Safety State: Informational Only

`SafetyStateType` describes safety states of motion devices and controllers, but the specification states that this is for information only and not intended for functional safety applications as defined in IEC 61508. Emergency stops and protective stops must still be implemented through the certified safety system. OPC UA only reports their state upward.

#### Typical Uses

| Use Case | Notes |
| --- | --- |
| Asset and condition monitoring of mixed robot fleets | Same structure for different robot brands |
| Cloud and MES dashboards | Vendor-independent status data (the specification explicitly targets IIoT integration) |
| Remote program load and start/stop | Introduced with 1.02 for high-level control |
| Reuse by other equipment | The motion device type is reused or subtyped by other specifications |
| Cell integration | An informative annex describes use together with the OPC UA Machinery building blocks |

Low-level motion control (servo loops, path planning) and hard real-time exchange are outside the scope of this specification. Those use fieldbus, motion networks or the UAFX field-level extensions, not Client/Server companion models.

### Machine Vision (OPC 40100)

#### Background and Scope

The VDMA OPC Machine Vision Initiative began in January 2016. Part 1 was released in 2019 and Part 2 in 2024. Part 1 (control, configuration management, recipe management, result management) focuses on behavior control and observation of a vision system, using a generic state machine, and on data management methods that do not restrict the content. Part 2 is titled *Asset Management and Condition Monitoring*.

The premise is that a vision system in production goes through a sequence of states that matter to, and may be influenced by, the outside world. A core element is therefore a state-machine view of the system, together with methods and data types for information flow. Because vision systems and applications are so diverse, the data types allow vendor- and application-specific extensions. Recipes, configurations and results are managed in a standardized way while their contents stay vendor-specific, effectively treated as black boxes.

#### VisionSystemType

`VisionSystemType` has a mandatory hierarchical finite state machine (the `VisionStateMachine`) and four optional management objects:

| Management Object | Purpose |
| --- | --- |
| `RecipeManagement` | Prepare, activate and manage recipes (job definitions) |
| `ConfigurationManagement` | Manage system configurations |
| `ResultManagement` | Handle and announce inspection results |
| `SafetyStateManagement` | Report safety-related state information |

#### State Machine

After power-up the system goes into the Preoperational state. A reset returns the system to Preoperational so a different mode-selection method can be called. A call to `Halt` moves it into the Halted state, and a reset leaves Halted back to Preoperational. In the Operational state, the mandatory automatic mode sub-state machine starts in its Initialized sub-state, entered through the `SelectModeAutomatic` method. Other modes can be added as vendor-specific sub-state machines using the `ModeStateMachineType` and `SelectMode` naming scheme. In case of error handling, the specification describes re-initializing a recipe and returning to Initialized, and forcing a return to Initialized from other states means going through Preoperational via a reset.

```mermaid
stateDiagram-v2
    [*] --> Preoperational: power-up
    Preoperational --> Operational: SelectModeAutomatic
    state Operational {
        [*] --> Initialized
        Initialized --> Ready: recipe prepared
        Ready --> Executing: StartSingleJob or StartContinuous
        Executing --> Ready: job done or stopped
    }
    Operational --> Halted: Halt
    Halted --> Preoperational: Reset
    Operational --> Error: failure
    Error --> Preoperational: Reset
    Operational --> Preoperational: Reset
```

The diagram simplifies the hierarchy. The automatic-mode sub-states, their exact names and the allowed transitions are version dependent [Unverified here for the latest release]. The `Part ID` and `MeasId` arguments let clients tie jobs and results to a physical part or measurement.

#### Events, Conditions and Results

- The system raises information and diagnostic events, plus warning, error and persistent error conditions that clients can monitor, acknowledge and confirm.
- A `ResultReadyEventType` event announces that a result is available for retrieval. Result transfer details are handled by `ResultManagement`, and the machinery family also contains a result transfer specification (OPC 40001-101) used by related models.
- Optional `StepModel` state machines can expose finer-grained processing steps of a job, which clients can discover and monitor.

#### Timing Budget Example

OPC UA transports state, commands and results. It does not trigger image capture in hard real time, so the camera trigger is normally a hardware signal. For a conveyor moving at $v = 0.5\,\text{m/s}$ with part pitch $p = 100\,\text{mm}$:

$$T_{budget} = \frac{p}{v} = \frac{0.1}{0.5} = 0.2\,\text{s per part}$$

The inspection chain (trigger, acquisition, processing, result publication) must complete within this window with margin. A `ResultReadyEvent` that arrives with tens of milliseconds of network latency is acceptable for downstream sorting only if the reject actuator is placed far enough downstream. Otherwise, the reject decision has to use a dedicated fast signal and OPC UA reports the result afterwards [Inference: typical design practice].

### Cross-Specification Comparison

| Aspect | PackML (30050) | Euromap 77 / 83 | Robotics (40010-1) | Machine Vision (40100) |
| --- | --- | --- | --- | --- |
| Central idea | Standard machine state and mode model | Machine-to-MES dataset, job and cycle data | Structure, assets, condition and control of robot systems | State-driven control plus recipes, configurations, results |
| State machine | Core element (nested) | Status and job states within the model | Operation state machines for program and system control (1.02) | Core element (hierarchical) |
| Commands | Start, Stop, Hold, Abort, Clear, Reset, ... | Job and dataset management methods | Start, Stop, load/unload program | `SelectModeAutomatic`, `Halt`, `Reset`, start job methods |
| Data focus | Status, product, admin statistics | Production data, configuration, cycle parameters | Asset data, condition monitoring parameters | Opaque recipes and results with standardized handling |
| Typical client | Line controller, MES, OEE tool | MES, quality system | MES, cloud, maintenance tool | PLC, line controller, MES |
| Reuse by others | Subtyped by tobacco and used by weighing models | Peripheral specifications build on the general types | Motion device reused by other models | Asset model references motion devices |

#### Semantic Alignment Across Models

When one client integrates several of these models, state vocabularies need explicit mapping. The following table is **design guidance**, not normative [Inference].

| Aggregated Cell State | PackML | Vision | Robotics | Euromap 77 |
| --- | --- | --- | --- | --- |
| Not ready / safe | Stopped, Aborted | Preoperational, Halted | Controller not in automatic operation | Machine not in automatic or MES mode |
| Ready to run | Idle | Initialized / Ready | Program loaded and idle | Job accepted, waiting |
| Producing | Execute | Executing a job | Program running | Automatic cycle running |
| Paused | Held, Suspended | Ready between jobs | Program paused | Interrupted production |
| Faulted | Aborting, Aborted | Error | Safety or fault state (informational) | Alarm / error status |

### Practical Implementation

#### Discovering Companion Models at Runtime (Python asyncua)

This script reads the server's namespace array, finds namespaces that look like the four families, and lists objects whose type definition comes from one of those namespaces. It matches by substring because exact URIs differ between releases, so confirm real URIs from the NodeSet or the server.

**Example**

```python
import asyncio, os
from asyncua import Client

FAMILIES = {
    "PackML": "PackML (OPC 30050)",
    "PlasticsRubber": "Plastics/Rubber (OPC 40083/40077/40079/40082)",
    "Robotics": "Robotics (OPC 40010)",
    "MachineVision": "Machine Vision (OPC 40100)",
}

async def scan(node, companion_idx, depth, out, indent=0):
    if depth == 0:
        return
    for child in await node.get_children():
        try:
            bname = await child.read_browse_name()
            tdef = await child.read_type_definition()
        except Exception:
            continue  # variables/methods without a type definition, or access denied
        if tdef is not None and tdef.NamespaceIndex in companion_idx:
            out.append(f"{'  ' * indent}{bname.Name}  ->  type in ns={tdef.NamespaceIndex}")
        await scan(child, companion_idx, depth - 1, out, indent + 1)

async def main():
    client = Client("opc.tcp://cell-gw.plant.local:4840", timeout=10)
    client.set_user("viewer")
    client.set_password(os.environ["OPCUA_PASSWORD"])        # never hard-code credentials
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,pki/own/client_cert.der,pki/own/client_key.pem,pki/trusted/server_cert.der")
    async with client:
        uris = await client.get_namespace_array()
        companion_idx = {}
        for idx, uri in enumerate(uris):
            for key, label in FAMILIES.items():
                if key.lower() in uri.lower():
                    companion_idx[idx] = label
                    print(f"ns={idx}: {uri}  [{label}]")
        found = []
        await scan(client.nodes.objects, set(companion_idx), depth=3, out=found)
        print("\n".join(found) or "No companion-typed objects found")

asyncio.run(main())
```

**Output**

```text
ns=4: http://opcfoundation.org/UA/Robotics/  [Robotics (OPC 40010)]
ns=5: http://opcfoundation.org/UA/PackML/  [PackML (OPC 30050)]
Cell1_Robot  ->  type in ns=4
  Controllers  ->  type in ns=4
Packaging_Unit  ->  type in ns=5
```

The output is illustrative. Namespace indices, URIs and object names depend on the server and its models.

#### Guarded PackML Command (Python asyncua)

This sketch reads `CurrentState` and checks the method's `Executable` attributes before invoking it, instead of duplicating the PackML transition table in the client.

**Example**

```python
from asyncua import ua

async def send_packml_command(state_machine, packml_ns_idx, command):
    """state_machine: asyncua Node of the PackML state machine object."""
    state = await (await state_machine.get_child("0:CurrentState")).read_value()
    method = await state_machine.get_child(f"{packml_ns_idx}:{command}")

    executable = (await method.read_attribute(ua.AttributeIds.Executable)).Value.Value
    user_exec = (await method.read_attribute(ua.AttributeIds.UserExecutable)).Value.Value
    if not (executable and user_exec):
        raise RuntimeError(f"'{command}' not allowed in state '{state.Text}'")

    await state_machine.call_method(method)      # may still fail with a Bad_* status code
    return state.Text
```

The browse name namespace of PackML methods, the child path and the exact node layout depend on the server's implementation, so browse the actual address space first. Treat the call as asynchronous: acting states complete automatically, so subscribe to state changes instead of assuming immediate completion.

#### OEE from PackML State Statistics

If state durations are available (for example through the admin statistics), a client can derive OEE:

$$A = \frac{T_{planned} - T_{down}}{T_{planned}}, \qquad P = \frac{N}{R_{ideal}\,T_{run}}, \qquad Q = \frac{N_{good}}{N}, \qquad \text{OEE} = A \cdot P \cdot Q$$

**Example.** $T_{planned} = 480$ min, $T_{down} = 60$ min, so $T_{run} = 420$ min. The ideal rate is $R_{ideal} = 60$ units/min and the machine produced $N = 22{,}050$ with $N_{good} = 21{,}609$:

$$A = \frac{420}{480} = 0.875, \quad P = \frac{22050}{60 \cdot 420} = 0.875, \quad Q = \frac{21609}{22050} = 0.98$$



$$\text{OEE} = 0.875 \cdot 0.875 \cdot 0.98 \approx 0.750$$

Which PackML states count as planned or unplanned downtime is a plant policy decision. Define the mapping once and apply it to all machines.

#### Monitoring Load Estimate

Fifty machines with 40 monitored variables each, sampled every 500 ms, produce at most:

$$\frac{50 \cdot 40}{0.5\,\text{s}} = 4000 \text{ value changes/s}$$

At roughly 20 bytes per notification (an assumption that varies with encoding and timestamps) this is about $4000 \cdot 20 \cdot 8 = 0.64$ Mbit/s. The practical limits are usually server session and subscription limits, not bandwidth. Use deadbands, event-based reporting for state and results, and an aggregating server for plant-wide access.

### Deployment Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| Machine-native server | Each machine runs its own OPC UA server with its companion model | Preferred where the vendor supports it |
| Retrofit gateway | A gateway maps legacy interfaces (files, PLC tags, older Euromap 63 exports) to a companion model | Validate the mapping carefully, because semantic errors are silent |
| Aggregating server | One server mirrors the address spaces of many machines | Central security and access point, but plan for namespace index remapping |
| Cell-level orchestration | A line controller drives PackML commands and coordinates robot and vision state | Keep safety functions outside OPC UA |
| Cloud and data-space export | Companion-typed data mapped to PubSub, MQTT or other platform formats | Preserve namespace URIs and type information in the payload so semantics survive |

### Security Considerations

- Companion specifications define **no security profile of their own**. Use secure channels (`SignAndEncrypt`), application certificates and user authentication from the OPC UA security model.
- Restrict **command methods** (Start, Stop, Abort, program load, job and dataset write, `SelectModeAutomatic`) with role permissions. Read-only roles should be the default for MES dashboards and analytics.
- Recipe, program and dataset transfer paths can carry production-critical or proprietary content. Protect confidentiality and integrity, and audit the calls.
- Robotics `SafetyState` is informational. Never use it as a safety function or as the sole basis for personnel protection.
- Machines that cross trust boundaries should be exposed through an aggregating server or DMZ rather than directly.

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Client cannot find expected nodes | Namespace index hard-coded instead of resolved by URI | Read `NamespaceArray`, resolve by URI |
| Old Euromap clients fail against new servers | Namespace moved from euromap.org to opcfoundation.org, or release differences | Namespace URI and specification version on both sides |
| Method call rejected in PackML | State or mode does not allow the command | `Executable` attribute, `CurrentState`, active unit mode |
| Mode change refused | Requested unit mode not allowed from current state | `SetUnitMode` result code and supported modes list |
| Vision system stuck after error | Re-initialization requires a reset through Preoperational | Reset sequence, recipe re-preparation |
| Optional features missing | Server implements only the base facet or profile | Server profile and conformance declaration |
| Vendor extension nodes unreadable | Extension in vendor namespace without imported NodeSet | Import vendor NodeSets, or treat extensions as opaque |
| Data meaning differs between vendors | Optional or loosely specified fields filled differently | Specification text, vendor documentation, interoperability tests |
| Duplicate or missing events after reconnect | Event subscription not re-established or no history | Subscription recovery, `HistoryRead` support if needed |

Behavior varies by implementation and release, so confirm findings with the NodeSet, the server's profile list and packet or log captures.

### Best Practices Checklist

1. Resolve models by **namespace URI** at runtime and never rely on fixed indices.
2. Import the official **NodeSet** versions for clients, simulators and test tools, and record versions per device.
3. Check the server's **profiles and facets** before relying on optional features such as program load or dataset management.
4. Drive PackML-like commands from the **`Executable` attribute** and `CurrentState`, and subscribe to state changes rather than polling.
5. Define a **plant-wide state mapping** for aggregation across PackML, vision, robotics and Euromap models and keep it under version control.
6. Treat vendor-specific content (vision recipes, robot programs) as **opaque blobs** with checksums and versioning, and transfer them through the standardized management methods.
7. Use **events** for state transitions, cycle data and results. Use subscriptions with deadbands for analog values.
8. Apply least-privilege **roles** to commands and file or program transfer, and log method calls with audit events.
9. Keep **functional safety** in certified safety systems, and use OPC UA safety-state information only for display and diagnostics.
10. Verify with **conformance and interoperability tests** between actual vendor pairs, since optional blocks differ.
11. Plan for **specification evolution** (for example robotics 1.02 additions) with feature discovery instead of hard version assumptions.
12. Prefer **aggregating servers or gateways** to expose heterogeneous machines consistently to enterprise and cloud consumers.

**Conclusion**

PackML, the Euromap/plastics-and-rubber family, Robotics and Machine Vision show the main modelling patterns of OPC UA companion specifications. PackML standardizes machine state and mode behavior, Euromap 77 standardizes machine-to-MES datasets, jobs and cycle events, Robotics standardizes the structure, asset data and high-level control of robot systems, and Machine Vision standardizes state-driven control and the management of recipes, configurations and results. They share OPC UA foundations (Devices, often Machinery) and can be combined in one production cell. Successful integration depends on resolving namespaces at runtime, checking declared profiles, defining an explicit cross-model state mapping, securing command methods, and keeping safety functions outside the information model.

**Related Topics**

- OPC UA for Machinery (OPC 40001-1) building blocks: identification, machine state and operation mode
- OPC UA Devices model (OPC 10000-100) and asset identification
- umati (universal machine technology interface) and machine tool companion specifications
- Euromap 79 (injection molding machine to robot) and the EUROMAP 82 peripheral specifications in detail
- OPC UA Robotics skills and capability-based control concepts
- Result transfer and recipe management models across machinery specifications
- Aggregating servers, NodeSet tooling and information model compilers
- OPC UA conformance testing (Compliance Test Tool) and interoperability events
- PubSub and cloud mapping of companion-typed data (Manufacturing-X, Catena-X data spaces)
- OPC UA FX for field-level communication below the companion model layer