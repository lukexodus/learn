## Architecture Analysis and Design Language (AADL)


### Overview

**AADL (Architecture Analysis and Design Language)** is a standardized modeling language (SAE International standard AS5506, with the current major revision being AADL v2.x) for specifying and analyzing the **software and hardware architecture of embedded, real-time, safety-critical, and cyber-physical systems**. It was originally developed from the DARPA-funded MetaH language and standardized by the SAE AS-2C Embedded Computing Systems Committee.

AADL differs from general-purpose modeling languages in that its **core semantics are precisely defined for runtime architecture**: threads, processes, processors, memory, buses, devices, and the binding of software onto hardware. This makes the model analyzable for timing, resource, safety, and security properties before implementation.

**Key Points**

- AADL models the **execution platform architecture**, not detailed algorithms. Component behavior is captured through interfaces, properties, and optional annexes.
- The language has a **textual syntax** (canonical), a **graphical notation**, and an **XMI/XML interchange** form.
- AADL is **extensible** through *property sets* and *annex sublanguages* (Error Model, Behavior, Data Model, ARINC653) without changing the core language.
- It is widely used in avionics, space, automotive, and defense, and applies naturally to robotics compute architectures (multi-core ECUs, real-time OS partitions, fieldbus-connected devices).
- The reference open-source toolchain is **OSATE (Open Source AADL Tool Environment)**, built on Eclipse.

### Historical Context

1. **MetaH (Honeywell, 1990s)**: An architecture description language for guidance, navigation, and control (GN&C) software.
2. **AADL v1 (AS5506, 2004)**: Standardized by SAE.
3. **AADL v2 (AS5506A/B/C)**: Added refinements, modes, prototypes, flows, and abstract features. Revisions have continued under the AS-2C committee [check the SAE catalog for the currently active revision].
4. **Annex documents**: Error Model Annex (AS5506/1), ARINC653 Annex, Behavior Annex, Data Modeling Annex, Code Generation Annex, and others.

### Core Language Concepts

#### Component Categories

AADL defines a fixed set of **component categories**, grouped by domain:

| Domain | Categories | Purpose |
| --- | --- | --- |
| Software | `process`, `thread`, `thread group`, `subprogram`, `subprogram group`, `data` | Runtime software architecture |
| Execution platform | `processor`, `virtual processor`, `memory`, `bus`, `virtual bus`, `device` | Hardware and OS-level resources |
| Composite | `system` | Integrates software and hardware into an architecture |
| Generic | `abstract` | Early-stage, implementation-neutral components |

**Key semantic roles**

- **`process`**: A protected address space (analogous to an OS process or an ARINC 653 partition).
- **`thread`**: A schedulable unit of concurrent execution.
- **`processor`**: Provides scheduling and execution services (CPU plus scheduler/RTOS).
- **`memory`**: Storage for code and data.
- **`bus`**: Communication medium (CAN, Ethernet, SPI, backplane).
- **`device`**: An interface to the physical environment (sensor, actuator, I/O peripheral) or external system.
- **`system`**: Hierarchical container that composes all of the above.

#### Type and Implementation Separation

Each component is declared in two parts:

- **Component type**: The externally visible interface (features, flows, properties, requires-modes).
- **Component implementation**: Internal structure (subcomponents, connections, modes, property associations). Named `TypeName.ImplName`.

```aadl
thread MotionPlanner
features
    goal_in   : in event data port Pose;
    traj_out  : out data port Trajectory;
properties
    Dispatch_Protocol => Periodic;
    Period            => 50 ms;
    Compute_Execution_Time => 5 ms .. 12 ms;
    Deadline          => 50 ms;
end MotionPlanner;

thread implementation MotionPlanner.impl
end MotionPlanner.impl;
```

#### Features and Ports

Features define the interaction points of a component.

| Feature Kind | Semantics |
| --- | --- |
| `data port` | Sampled (or queued via properties) state data; latest value semantics by default |
| `event port` | Signals without data; queued with configurable queue size |
| `event data port` | Queued messages carrying data |
| `feature group` | Named, reusable bundle of features (with inverse for the counterpart) |
| `requires/provides data access` | Shared data access |
| `requires/provides bus access` | Bus connectivity |
| `provides/requires subprogram access` | Remote procedure call-style interaction |
| `subprogram parameter` | Parameter of a subprogram |

Direction is `in`, `out`, or `in out`.

#### Connections

Connections link features between subcomponents or between a component and its subcomponents. Kinds include port connections, access connections, parameter connections, and feature group connections. Connections can be bound to physical buses to model actual transport.

#### Flows

**Flow specifications** and **end-to-end flows** describe the logical path of information or control from a source (e.g., a sensor device) through software components to a sink (e.g., an actuator). Flows are the basis for **end-to-end latency analysis**.

#### Modes

Modes model alternative configurations (e.g., `Normal`, `Degraded`, `SafeStop`). Mode transitions are triggered by events. Components and connections can be active only in specific modes.

#### Properties

Properties annotate components with typed data that drives analysis. Groups are defined in **property sets**. Standard property sets include `Timing_Properties`, `Deployment_Properties`, `Memory_Properties`, `Thread_Properties`, `Communication_Properties`, and `Programming_Properties`.

Frequently used properties:

| Property | Meaning |
| --- | --- |
| `Dispatch_Protocol` | Periodic, Aperiodic, Sporadic, Timed, Hybrid, Background |
| `Period` | Dispatch period |
| `Compute_Execution_Time` | Best-case to worst-case execution time range |
| `Deadline` | Relative deadline |
| `Priority` | Static scheduling priority |
| `Scheduling_Protocol` (on processor) | e.g., `RATE_MONOTONIC_PROTOCOL`, `EARLIEST_DEADLINE_FIRST_PROTOCOL`, `POSIX_1003_HIGHEST_PRIORITY_FIRST_PROTOCOL` |
| `Actual_Processor_Binding` | Binds threads/processes to processors |
| `Actual_Connection_Binding` | Binds connections to buses |
| `Actual_Memory_Binding` | Binds software to memory |
| `Latency` | Latency bound on flows or connections |
| `Data_Size`, `Code_Size` | Memory footprint |
| `Source_Text` | Link to implementation source files |

### AADL Language Architecture

```mermaid
flowchart TB
    subgraph CORE["AADL Core Language (AS5506)"]
        SW["Software Components<br/>process, thread, data, subprogram"]
        HW["Execution Platform<br/>processor, memory, bus, device"]
        SYS["System Composition<br/>system, abstract"]
        FEAT["Features, Connections, Flows, Modes"]
        PROP["Property Sets and Property Associations"]
    end
    subgraph ANNEX["Annex Sublanguages"]
        EMV2["Error Model Annex (EMV2)"]
        BA["Behavior Annex"]
        ARINC["ARINC653 Annex"]
        DM["Data Modeling Annex"]
    end
    subgraph TOOLS["Tooling"]
        OSATE["OSATE / Eclipse"]
        ANALYSIS["Analysis Plug-ins<br/>Scheduling, Latency, Resource, Safety"]
        CODEGEN["Code Generation<br/>Ocarina, RAMSES, others"]
    end
    CORE --> ANNEX
    CORE --> OSATE
    ANNEX --> OSATE
    OSATE --> ANALYSIS
    OSATE --> CODEGEN
```

### Complete Textual Example: Robotic Arm Controller

The following is a compact, illustrative AADL package modeling a 6-axis robot arm controller with a sensor, control software, a CAN bus, and an actuator drive. Timing values are illustrative.

```aadl
package RobotArmArchitecture
public
    with Timing_Properties, Deployment_Properties, Thread_Properties;
    with Memory_Properties, Communication_Properties, Data_Model;
    with SEI;   -- illustrative; property set availability depends on installed libraries

    ------------------------------------------------------------
    -- Data types
    ------------------------------------------------------------
    data JointAngles
    properties
        Data_Model::Data_Representation => Array;
        Data_Size => 48 Bytes;    -- 6 x double (illustrative)
    end JointAngles;

    data TorqueCommand
    properties
        Data_Size => 48 Bytes;
    end TorqueCommand;

    ------------------------------------------------------------
    -- Software: threads
    ------------------------------------------------------------
    thread EncoderReader
    features
        angles_out : out data port JointAngles;
    properties
        Dispatch_Protocol      => Periodic;
        Period                 => 1 ms;
        Compute_Execution_Time => 50 us .. 120 us;
        Deadline               => 1 ms;
    end EncoderReader;

    thread PositionController
    features
        angles_in  : in data port JointAngles;
        torque_out : out data port TorqueCommand;
    properties
        Dispatch_Protocol      => Periodic;
        Period                 => 1 ms;
        Compute_Execution_Time => 100 us .. 250 us;
        Deadline               => 1 ms;
    end PositionController;

    thread SafetyMonitor
    features
        angles_in  : in data port JointAngles;
        estop_out  : out event port;
    properties
        Dispatch_Protocol      => Periodic;
        Period                 => 5 ms;
        Compute_Execution_Time => 100 us .. 400 us;
        Deadline               => 5 ms;
    end SafetyMonitor;

    ------------------------------------------------------------
    -- Software: process
    ------------------------------------------------------------
    process ControlProcess
    features
        angles_in  : in data port JointAngles;
        torque_out : out data port TorqueCommand;
        estop_out  : out event port;
    end ControlProcess;

    process implementation ControlProcess.impl
    subcomponents
        controller : thread PositionController;
        monitor    : thread SafetyMonitor;
    connections
        c1 : port angles_in -> controller.angles_in;
        c2 : port angles_in -> monitor.angles_in;
        c3 : port controller.torque_out -> torque_out;
        c4 : port monitor.estop_out -> estop_out;
    end ControlProcess.impl;

    ------------------------------------------------------------
    -- Execution platform
    ------------------------------------------------------------
    bus CANBus
    properties
        Transmission_Time => [ Fixed => 100 us .. 300 us; PerByte => 0 ns .. 0 ns; ];
    end CANBus;

    processor RealTimeCPU
    properties
        Scheduling_Protocol => (RATE_MONOTONIC_PROTOCOL);
    end RealTimeCPU;

    memory SharedRAM
    properties
        Memory_Size => 512 KByte;
    end SharedRAM;

    device EncoderDevice
    features
        angles_out : out data port JointAngles;
        bus_conn   : requires bus access CANBus;
    end EncoderDevice;

    device MotorDriveDevice
    features
        torque_in : in data port TorqueCommand;
        bus_conn  : requires bus access CANBus;
    end MotorDriveDevice;

    ------------------------------------------------------------
    -- System composition
    ------------------------------------------------------------
    system ArmControlSystem
    end ArmControlSystem;

    system implementation ArmControlSystem.impl
    subcomponents
        encoders : device EncoderDevice;
        drives   : device MotorDriveDevice;
        cpu      : processor RealTimeCPU;
        ram      : memory SharedRAM;
        can      : bus CANBus;
        ctrl     : process ControlProcess.impl;
    connections
        k1 : port encoders.angles_out -> ctrl.angles_in
             { Actual_Connection_Binding => (reference (can)); };
        k2 : port ctrl.torque_out -> drives.torque_in
             { Actual_Connection_Binding => (reference (can)); };
        b1 : bus access can -> encoders.bus_conn;
        b2 : bus access can -> drives.bus_conn;
    flows
        control_loop : end to end flow
            encoders.angles_out -> k1 -> ctrl.controller.angles_in
            -> ctrl.controller.torque_out -> k2 -> drives.torque_in
            { Latency => 0 ms .. 3 ms; };
    properties
        Actual_Processor_Binding => (reference (cpu)) applies to ctrl;
        Actual_Memory_Binding    => (reference (ram)) applies to ctrl;
    end ArmControlSystem.impl;
end RobotArmArchitecture;
```

**Notes on the example**

- The example is intentionally simplified. Real OSATE projects require correctly imported standard property sets and, for the end-to-end flow, matching flow specifications declared on subcomponent types. [Inference] Some declarations above may require adjustment to pass strict OSATE validation, depending on the OSATE version and installed property sets.
- Bindings (`Actual_Processor_Binding`, `Actual_Connection_Binding`, `Actual_Memory_Binding`) are what make the architecture *analyzable* by mapping logical software to physical resources.

### Semantics: Threads, Dispatch, and Timing

AADL defines a precise **thread execution model** in the standard, based on states and transitions (Awaiting Dispatch, Performing Thread Computation, and others) and specific **input/output timing semantics**.

**Dispatch protocols**

| Protocol | Behavior |
| --- | --- |
| `Periodic` | Dispatched every `Period` |
| `Aperiodic` | Dispatched by event arrival |
| `Sporadic` | Event-dispatched with minimum inter-arrival time (`Period`) |
| `Timed` | Event-dispatched with a timeout fallback |
| `Hybrid` | Periodic and event-driven |
| `Background` | Runs when no other thread needs the processor |

**Port timing**

- Inputs are frozen at dispatch time (input-time defaults), and outputs are typically transferred at completion or deadline, depending on `Output_Time` and connection timing properties (`Immediate`, `Delayed`, `Sampled`).
- The choice of **immediate vs. delayed** connections determines determinism and end-to-end latency, and is central to deterministic control-loop design.

**Scheduling analysis basics**

For a set of periodic tasks under rate-monotonic scheduling, the classic Liu and Layland utilization bound gives a sufficient schedulability test:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is worst-case execution time and $T_i$ is period. Exact response-time analysis is:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

iterated until convergence, with schedulability requiring $R_i \le D_i$. OSATE analysis plug-ins implement schedulability checks of this kind; exact algorithms and supported models vary by plug-in.

**Worked example (utilization)**

For the three threads above using WCET upper bounds: $U = \frac{120\,\mu s}{1\,ms} + \frac{250\,\mu s}{1\,ms} + \frac{400\,\mu s}{5\,ms} = 0.12 + 0.25 + 0.08 = 0.45$.

The Liu-Layland bound for $n=3$ is $3(2^{1/3}-1) \approx 0.780$. Since $0.45 \le 0.780$, the set passes the sufficient test.

### Analyses Supported by AADL

```mermaid
flowchart LR
    M[AADL Instance Model] --> A1[Schedulability Analysis]
    M --> A2[End-to-End Flow Latency]
    M --> A3[Resource Budgets<br/>CPU, Memory, Bus Bandwidth]
    M --> A4[Power and Weight Budgets]
    M --> A5[Safety: EMV2 Fault Propagation,<br/>FTA, FMEA, Hazard Analysis]
    M --> A6[Security: Data Flow and Boundary Analysis]
    M --> A7[Model Checking<br/>via Behavior Annex Translation]
    M --> A8[Code Generation<br/>C, Ada, RTOS Configuration]
```

| Analysis | Inputs (AADL) | Result |
| --- | --- | --- |
| Schedulability | Thread periods, WCETs, deadlines, processor bindings, scheduling protocol | Pass/fail plus utilization and response times |
| Flow latency | End-to-end flows, connection timing, sampling/queuing, bus transmission times | Best/worst-case latency bounds |
| Resource budgeting | `Data_Size`, `Code_Size`, memory sizes, bus capacity | Overallocation detection |
| Power/weight | Property-annotated component budgets | Rolled-up totals per configuration |
| Safety | Error Model Annex (EMV2) | Fault trees, FMEA tables, propagation |
| Security/data flow | Connections, boundaries, classification properties | Policy violations (via plug-ins/annex) |
| Behavior verification | Behavior Annex state machines | Model checking via translations (tool-dependent) |

### Annex Sublanguages

#### Error Model Annex (EMV2)

EMV2 augments architecture with **error types, error propagations, error behavior state machines, and composite error behavior**, enabling safety analyses aligned with ARP4761, ISO 26262-style practices, and similar processes.

```aadl
annex EMV2 {**
    use types ErrorLibrary;
    use behavior ErrorLibrary::Simple;

    error propagations
        angles_out : out propagation {ServiceError, ItemOmission};
    flows
        ef1 : error source angles_out {ServiceError} when {Failed};
    end propagations;

    component error behavior
    events
        SensorFailure : error event;
    transitions
        Operational -[SensorFailure]-> Failed;
    end component;
**};
```

The syntax above is illustrative; exact error type libraries and syntax details depend on the EMV2 version and OSATE release.

#### Behavior Annex

Describes component behavior as **state-transition systems** with guards, actions, and communication through ports. Supports translation to model checkers and simulation tools.

```aadl
annex behavior_specification {**
    states
        idle : initial complete state;
        computing : state;
    transitions
        idle -[on dispatch]-> computing { velocity_out := compute_velocity(angles_in) };
        computing -[]-> idle;
**};
```

#### ARINC653 Annex

Models **partitioned architectures** (partitions, time windows, health monitoring, inter-partition communication) consistent with ARINC 653 integrated modular avionics. It is relevant to robotics on hypervisor- or partition-based mixed-criticality platforms.

#### Data Modeling Annex

Provides representation details for data types (structures, arrays, enumerations, base types), aiding code generation and interface consistency.

### Tooling: OSATE and the Ecosystem

**OSATE (Open Source AADL Tool Environment)**

- Eclipse-based; textual editor with syntax highlighting, validation, and content assist.
- Graphical editor (AADL Graphical Editor, AGE) for structural diagrams.
- Instance model generation: expands a `system implementation` into a fully instantiated model used by analyses.
- Analysis plug-ins: schedulability (RMA/EDF-based), flow latency, resource budget, EMV2 safety, ARINC653, and others.

**Typical workflow**

```mermaid
flowchart TD
    A[Define requirements and interfaces] --> B[Create AADL package<br/>types and implementations]
    B --> C[Add properties<br/>timing, size, bindings]
    C --> D[Instantiate system<br/>instance model .aaxl2]
    D --> E{Run analyses}
    E -->|fail| F[Refine architecture<br/>rebind, retime, repartition]
    F --> C
    E -->|pass| G[Generate code or configuration]
    G --> H[Integrate with RTOS and application code]
    H --> I[Validate against measured WCET and traces]
    I -->|update properties| C
```

**Related tools and integrations** [Unverified: availability and maintenance status vary]

- **Ocarina**: AADL toolchain with code generation for Ada, C, and middleware targets.
- **RAMSES**: Model refinement and code generation.
- **AADL-to-simulation/verification bridges**: Translations to Cheddar (scheduling), AGREE/AGREE compositional verification (with Lustre/JKind), and model checkers.
- **AGREE**: Assume-Guarantee REasoning Environment; annotates AADL components with contracts for compositional verification.
- **Resolute**: Assurance-case and rule-checking language for AADL.
- **ROS 2 integration**: Not a native standard; commonly done via custom code generators mapping AADL processes/threads/ports to ROS 2 nodes/executors/topics [Inference: project-specific practice, not a standardized mapping].

### AADL and SysML

| Aspect | AADL | SysML / SysML v2 |
| --- | --- | --- |
| Focus | Runtime/embedded architecture with precise execution semantics | General systems engineering (requirements, structure, behavior, analysis) |
| Strengths | Timing, scheduling, resources, deployment binding, safety/error analysis | Broad system scope, requirements, stakeholder views, multi-domain |
| Weaknesses | Narrow domain, less requirements support | Weaker built-in execution and scheduling semantics |
| Interplay | Often used to refine a SysML architecture into an analyzable embedded design | Provides upstream system context, requirements, allocation to AADL |

A **SysML-to-AADL** flow is common: SysML captures requirements and system decomposition, then the embedded subsystem is refined in AADL for timing, safety, and deployment analysis. Transformations and profiles exist (e.g., AADL profiles for UML/SysML), though fidelity depends on tooling.

### Applying AADL to Robotics and Automation

**Typical modeling targets**

- Multi-rate control loops (current loop at kHz, velocity loop, position loop, trajectory planner) on real-time cores.
- Sensor fusion pipelines with bounded end-to-end latency (IMU, encoders, LiDAR, camera).
- Fieldbus topologies: CAN, EtherCAT, PROFINET modeled as `bus` components with transmission-time properties.
- Mixed-criticality consolidation: safety PLC or safety partition alongside non-safety perception software.
- Redundant and degraded modes: mode-based reconfiguration on sensor or processor failure.

**Mapping guidance**

| Robotics Concept | AADL Construct |
| --- | --- |
| Control loop task | `thread` with `Periodic` dispatch |
| Sensor/actuator hardware | `device` |
| Compute unit / MCU / SoC core | `processor` (+ `virtual processor` for partitions or cores) |
| RTOS partition or container | `process` + `virtual processor` binding |
| DDS/ROS topic | `data port` / `event data port` connection with `Queue_Size` |
| Fieldbus | `bus` / `virtual bus` |
| Operating mode (Teach, Auto, E-Stop) | `mode` with transitions |
| Safety-monitor channel | Separate thread/process with EMV2 error annotation |

### Best Practices

**Key Points**

- Start with `abstract` components for early architectural exploration, then refine to concrete categories.
- Use **packages** and **`extends`/refinement** to manage variants and product lines.
- Define **reusable property sets** for project-specific metrics (SIL level, power draw, mass).
- Use **feature groups** for standardized interfaces (e.g., a sensor bundle) to reduce wiring errors.
- Keep timing properties **measured or justified**; WCET values without provenance undermine analysis results.
- Model **bindings explicitly**; unbound components cannot be meaningfully analyzed for scheduling or bandwidth.
- Run analyses **continuously** in CI where tool support allows (OSATE supports headless execution) [tool-dependent].
- Maintain **traceability** from requirements to AADL components and flows.
- Validate analysis assumptions against **target measurements** (tracing, hardware-in-the-loop).

### Common Pitfalls

- Treating AADL as a drawing tool rather than an analyzable model; missing properties yield vacuous analysis.
- Using optimistic WCET estimates, resulting in false schedulability confidence.
- Ignoring **bus and connection timing** in latency analysis.
- Omitting **modes**, so degraded or safe-state behavior is unanalyzed.
- Mixing abstraction levels within one model without refinement discipline.
- Assuming an analysis plug-in's assumptions (e.g., independent tasks, no blocking) match the actual system.

### Conclusion

AADL provides a rigorous, standardized way to model the **runtime architecture of embedded and cyber-physical systems** and to analyze timing, resource, safety, and security properties early in the lifecycle. For robotics and automation, it complements higher-level system modeling languages such as SysML by supplying precise execution and deployment semantics, supporting design-space exploration, certification evidence, and model-driven code generation. Effective use depends on disciplined property specification, explicit bindings, and validation against real measurements.

**Related Topics**

- OSATE Setup and Project Structure
- AADL Thread Dispatch and Port Timing Semantics
- End-to-End Flow Latency Analysis
- Schedulability Analysis with Rate Monotonic and EDF
- Error Model Annex (EMV2) and Safety Analysis
- AGREE Compositional Verification with AADL
- ARINC 653 Partitioning and Mixed-Criticality Modeling
- AADL Behavior Annex and Model Checking
- SysML to AADL Model Transformation
- Code Generation from AADL for RTOS and ROS 2 Targets