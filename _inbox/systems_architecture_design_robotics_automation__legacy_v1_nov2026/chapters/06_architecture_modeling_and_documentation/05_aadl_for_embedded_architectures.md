## AADL for Embedded Architectures


### Overview

The **Architecture Analysis & Design Language (AADL)** is a textual and graphical modeling language standardized by SAE International as the **AS5506** series. It targets the architecture of **embedded, real-time, safety-critical, and cyber-physical systems**. Unlike general-purpose notations such as UML, AADL has precise execution semantics for threads, processors, buses, memory, and devices. This lets a single model support **quantitative analysis** (schedulability, end-to-end latency, resource budgets, safety, and security) as well as documentation.

An AADL model describes three things:

1. The **software architecture** (processes, threads, data, subprograms).
2. The **execution platform** (processors, memory, buses, devices).
3. The **bindings** that allocate software onto hardware, with **properties** that carry timing, resource, and safety attributes.

**Key Points**

- AADL is a *system architecture* language. It is not a programming language, and thread bodies are normally implemented in C, Ada, or another language and referenced through properties.
- AADL v1 was published in 2004 as AS5506. The v2 line followed as AS5506A, AS5506B (2012), and AS5506C (2017). A later revision, AS5506D, exists. *[Unverified: exact publication years for the later revisions and the feature delta of the newest edition. Consult the SAE catalog and the OSATE release notes.]*
- Core semantics and syntax in this reference reflect AADL v2.x. Details such as property names and annex availability can vary with tool version.

---

### Motivation in Robotics and Automation

Robotic and automation controllers combine hard real-time control loops, soft real-time perception and planning, heterogeneous hardware (MCU, SoC, GPU, PLC), and field buses (CAN, EtherCAT, Ethernet/TSN). Failures in these systems often come from **integration-level** faults, such as unanalyzed timing interactions, unexpected bus load, or bad task-to-core allocations. These are rarely visible in code-level unit testing. AADL addresses this by making the following explicit and analyzable:

- **Timing**: periods, deadlines, execution-time ranges, dispatch protocols
- **Allocation**: which thread runs on which processor, which connection uses which bus
- **Fault behavior**: error propagation across components
- **Data flow**: latency along sensor-to-actuator paths

---

### Core Language Concepts

#### Component Categories

AADL defines a fixed set of **component categories**, each with defined semantics.

| Group | Category | Meaning |
| --- | --- | --- |
| Software | `data` | Static data type or shared data |
| Software | `subprogram` | Callable sequential code |
| Software | `subprogram group` | Library of subprograms |
| Software | `thread` | Schedulable unit of concurrent execution |
| Software | `thread group` | Logical grouping of threads |
| Software | `process` | Protected address space containing threads |
| Execution platform | `processor` | Hardware plus scheduler that executes threads |
| Execution platform | `virtual processor` | Partition or hypervisor scheduling layer |
| Execution platform | `memory` | RAM, ROM, flash, or other storage |
| Execution platform | `bus` | Physical communication medium |
| Execution platform | `virtual bus` | Protocol layer over a bus |
| Execution platform | `device` | Sensor, actuator, or external interface with an interaction port |
| Composite | `system` | Top-level or intermediate composition of any of the above |
| Generic | `abstract` | Category-neutral placeholder for early design |

#### Component Types and Implementations

Every component has two parts:

- **Component type**: the external interface, meaning its features, flow specifications, and properties.
- **Component implementation**: the internal structure, meaning subcomponents, connections, flows, modes, and refined properties. Implementation names follow the form `TypeName.implName`.

Multiple implementations can share one type, which supports variant analysis such as comparing two planner algorithms.

#### Features

| Feature | Notation | Semantics |
| --- | --- | --- |
| Data port | `in/out data port T` | Sampled state data, where the latest value overwrites the previous one |
| Event port | `in/out event port` | Queued signal with no payload |
| Event data port | `in/out event data port T` | Queued message with payload |
| Feature group | `feature group` | Bundle of related features (a connector-like interface) |
| Subprogram access | `provides/requires subprogram access` | Remote procedure call style interaction |
| Data access | `provides/requires data access` | Shared data access |
| Bus access | `provides/requires bus access` | Attachment to a bus |

#### Connections

Connections link features between subcomponents or to the enclosing component. For port connections there are two timing semantics:

- `->` is an **immediate** connection. The value is available at the receiver's dispatch in the same period alignment.
- `->>` is a **delayed** connection. The value is delivered at the next sender-period boundary. It supports deterministic, jitter-free data flow and makes cyclic data flow analyzable.

The `Timing` property (`Sampled`, `Immediate`, or `Delayed`) can also be set explicitly.

#### Flows and End-to-End Flows

- A **flow specification** on a component type declares that data entering one feature can influence output at another (`flow source`, `flow sink`, or `flow path`).
- An **end-to-end flow** on an implementation strings flow elements and connections into a complete sensor-to-actuator chain. This is the basis for **latency analysis**.

#### Properties and Property Sets

Properties are typed name-value attributes attached to model elements. Standard property sets shipped with AADL (`Timing_Properties`, `Thread_Properties`, `Deployment_Properties`, `Memory_Properties`, `Communication_Properties`, and others) cover the common analysis needs. Users can define custom property sets, for example to add ASIL or safety-integrity-level attributes.

#### Modes

A component can define **modes** (for example `Nominal`, `Degraded`, `SafeStop`) and mode transitions triggered by event ports. Active subcomponents, connections, and property values can differ per mode. This supports reconfiguration analysis.

#### Packages

`package ... public ... private ... end` organizes model libraries and namespaces. The `with` clause imports other packages or property sets.

---

### Thread Execution Semantics

A thread is the unit of scheduling. Its behavior over time is defined by its **dispatch protocol**.

| `Dispatch_Protocol` | Trigger | Typical use |
| --- | --- | --- |
| `Periodic` | Timer at `Period` | Control loops, sensor polling |
| `Sporadic` | Event arrival, with a minimum inter-arrival time (`Period`) | Interrupt-driven handlers, command processing |
| `Aperiodic` | Event arrival, with no minimum separation | Non-critical event handling |
| `Timed` | Event or timeout | Watchdog-style behavior |
| `Hybrid` | Timer or event | Periodic with event override |
| `Background` | Dispatched once, runs when the processor is idle | Logging, low-priority tasks |

At each dispatch, input ports are **frozen**. The thread reads a consistent snapshot, executes for a time within `Compute_Execution_Time`, and outputs are made available according to the connection timing semantics. A thread must complete before its `Deadline`, which defaults to `Period` when unspecified. The model can also express `Compute_Deadline`, `Priority`, `Dispatch_Offset`, and similar properties.

**Key Points**

- The frozen-input, deterministic-output model lets AADL tools reason about data-flow determinism and latency without simulating code.
- Property availability and defaults follow the AADL property sets. Verify names against your tool version.

---

### Example: AMR Control Architecture in AADL

The following model sketches an autonomous mobile robot with an edge computer running perception and planning, an MCU running velocity control, and a CAN bus between them. *[Inference: this is a pedagogical model. All numeric timing values are illustrative and must be replaced with measured or derived values. Syntax follows AADL v2.x and should be validated in a tool such as OSATE before use.]*

```aadl
package AMR_Architecture
public
  with Base_Types;

  ------------------------------------------------------------
  -- Data types
  ------------------------------------------------------------
  data ObstacleMap
  end ObstacleMap;

  data VelocityCmd
  end VelocityCmd;

  data GlobalPath
  end GlobalPath;

  ------------------------------------------------------------
  -- Execution platform
  ------------------------------------------------------------
  processor EdgeCPU
    properties
      Scheduling_Protocol => (Rate_Monotonic_Protocol);
  end EdgeCPU;

  processor MotionMCU
    properties
      Scheduling_Protocol => (Rate_Monotonic_Protocol);
  end MotionMCU;

  bus CAN
    properties
      Transmission_Time => [ Fixed => 100 us .. 300 us; PerByte => 2 us .. 4 us; ];
  end CAN;

  memory RAM
  end RAM;

  ------------------------------------------------------------
  -- Software: threads
  ------------------------------------------------------------
  thread ObstacleDetector
    features
      map_out : out data port ObstacleMap;
    flows
      src : flow source map_out;
    properties
      Dispatch_Protocol => Periodic;
      Period => 100 ms;
      Compute_Execution_Time => 8 ms .. 20 ms;
  end ObstacleDetector;

  thread LocalPlanner
    features
      map_in  : in data port ObstacleMap;
      path_in : in data port GlobalPath;
      cmd_out : out data port VelocityCmd;
    flows
      fp : flow path map_in -> cmd_out;
    properties
      Dispatch_Protocol => Periodic;
      Period => 50 ms;
      Compute_Execution_Time => 4 ms .. 12 ms;
  end LocalPlanner;

  thread VelocityController
    features
      cmd_in : in data port VelocityCmd;
    flows
      snk : flow sink cmd_in;
    properties
      Dispatch_Protocol => Periodic;
      Period => 10 ms;
      Compute_Execution_Time => 1 ms .. 2 ms;
  end VelocityController;

  ------------------------------------------------------------
  -- Software: processes (address-space / partition boundaries)
  ------------------------------------------------------------
  process PerceptionNavProc
    features
      cmd_out : out data port VelocityCmd;
    flows
      chain : flow path cmd_out; -- simplified
  end PerceptionNavProc;

  process PerceptionNavProc.impl
    subcomponents
      detector : thread ObstacleDetector;
      planner  : thread LocalPlanner;
    connections
      c1 : port detector.map_out -> planner.map_in;
      c2 : port planner.cmd_out -> cmd_out;
  end PerceptionNavProc.impl;

  process ControlProc
    features
      cmd_in : in data port VelocityCmd;
  end ControlProc;

  process ControlProc.impl
    subcomponents
      vc : thread VelocityController;
    connections
      c3 : port cmd_in -> vc.cmd_in;
  end ControlProc.impl;

  ------------------------------------------------------------
  -- Top-level system
  ------------------------------------------------------------
  system AMR
  end AMR;

  system implementation AMR.impl
    subcomponents
      nav_proc  : process PerceptionNavProc.impl;
      ctrl_proc : process ControlProc.impl;
      edge      : processor EdgeCPU;
      mcu       : processor MotionMCU;
      can0      : bus CAN;
      ram_edge  : memory RAM;
      ram_mcu   : memory RAM;
    connections
      cmd_link : port nav_proc.cmd_out -> ctrl_proc.cmd_in;
      -- bus attachments omitted for brevity (bus access features)
    properties
      Actual_Processor_Binding => (reference (edge)) applies to nav_proc;
      Actual_Processor_Binding => (reference (mcu))  applies to ctrl_proc;
      Actual_Connection_Binding => (reference (can0)) applies to cmd_link;
      Actual_Memory_Binding => (reference (ram_edge)) applies to nav_proc;
      Actual_Memory_Binding => (reference (ram_mcu))  applies to ctrl_proc;
  end AMR.impl;

end AMR_Architecture;
```

**Explanation**

- Types (`ObstacleDetector`) and implementations (`PerceptionNavProc.impl`) are separated. The interface is stable while internals can vary.
- `Actual_Processor_Binding`, `Actual_Memory_Binding`, and `Actual_Connection_Binding` allocate software to hardware. Changing a binding and re-running analysis is how **design-space exploration** is done in AADL.
- The `cmd_link` connection crosses the processor boundary and is bound to the CAN bus. This makes bus latency part of any end-to-end flow analysis.
- In a complete model, the bus attachment is expressed through `requires bus access` features on the processors and `provides bus access` on the bus. Consult the OSATE documentation for the exact form.

#### End-to-End Flow Declaration

Inside an implementation, an end-to-end flow can be added, for example:

```aadl
etef_sense_to_act : end to end flow
    nav_proc.detector.src -> c1 -> nav_proc.planner.fp
    -> c2 -> cmd_link -> ctrl_proc.vc.snk
    { Latency => 0 ms .. 150 ms; };
```

This is a sketch. Flow element naming and the exact path through nested processes require flow specifications on the process types. *[Unverified: check the flow path syntax against OSATE's instantiation output for your model.]*

---

### Architecture Structure Visualization

```mermaid
flowchart LR
    subgraph SW["Software Architecture"]
        subgraph P1["process PerceptionNavProc"]
            T1["thread ObstacleDetector (100 ms)"]
            T2["thread LocalPlanner (50 ms)"]
        end
        subgraph P2["process ControlProc"]
            T3["thread VelocityController (10 ms)"]
        end
        T1 -- "map (data port)" --> T2
    end

    subgraph HW["Execution Platform"]
        EDGE["processor EdgeCPU"]
        MCU["processor MotionMCU"]
        BUS["bus CAN"]
    end

    P1 -. "Actual_Processor_Binding" .-> EDGE
    P2 -. "Actual_Processor_Binding" .-> MCU
    T2 -- "cmd_link (VelocityCmd)" --> T3
    T2 -. "Actual_Connection_Binding" .-> BUS
    EDGE --- BUS
    MCU --- BUS
```

The solid arrows are logical data flow, the dashed arrows are binding relations, and the plain lines are physical attachments to the bus.

---

### Model Forms: Declarative vs. Instance

| Aspect | Declarative model | Instance model |
| --- | --- | --- |
| Content | Types, implementations, packages | Fully expanded tree from a chosen root implementation |
| Purpose | Authoring, reuse, libraries | Analysis and code generation |
| Bindings | Written as properties | Resolved into concrete relations |
| Produced by | The designer | Tool instantiation (for example OSATE's "Instantiate") |

Analysis is generally performed on the **instance model**, because bindings, arrays, and property inheritance are fully resolved there.

---

### Analyses Enabled by AADL

#### 1. Schedulability Analysis

For a processor hosting $n$ periodic threads with worst-case execution times $C_i$ and periods $T_i$:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

The Liu and Layland sufficient utilization bound for rate-monotonic scheduling (independent tasks, deadlines equal to periods, negligible overhead) is:

$$U \le n\left(2^{1/n} - 1\right)$$

For an exact test under fixed priorities, **response-time analysis** iterates:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority threads, $B_i$ is the blocking time, and the iteration continues until $R_i^{(k+1)} = R_i^{(k)}$. The thread is schedulable if $R_i \le D_i$. AADL supplies $C_i$ (`Compute_Execution_Time`), $T_i$ (`Period`), $D_i$ (`Deadline`), priorities, and the processor binding. External tools such as Cheddar, or analyses within OSATE, perform the computation. *[Unverified: which schedulability plugins ship with a given OSATE release. Check the installed feature list.]*

#### 2. End-to-End Latency Analysis

For a flow with $k$ elements (threads and connections), the worst-case latency can be bounded as:

$$L_{e2e} \le \sum_{j=1}^{k} \left( L_{\text{proc},j} + L_{\text{comm},j} + L_{\text{sampling},j} \right)$$

Here $L_{\text{sampling},j}$ captures the wait for the next dispatch at a periodic stage, which is up to one period for asynchronous sampled hand-offs. Delayed connections (`->>`) shift this analysis to a deterministic, period-aligned form. *[Inference: the additive bound is a conservative approximation. Tighter bounds depend on the tool's flow-latency algorithm and the connection timing semantics.]*

#### 3. Resource Budget Analysis

Comparing `Memory_Size`, `Source_Data_Size`, `Source_Code_Size`, `Bandwidth`/`Data_Size`, and `Output_Rate` against `Memory_Size`, `Bandwidth`, or `Transmission_Time` on hosts and buses verifies memory and bus capacity. For a shared bus, the load constraint is:

$$\sum_{c \in \text{bus}} \frac{S_c}{T_c} \le \beta_{\text{usable}}$$

where $S_c$ is the message size in bits, $T_c$ is the message period, and $\beta_{\text{usable}}$ is the usable bandwidth after protocol overhead.

#### 4. Safety and Fault Analysis (Error Model Annex)

The **Error Model Annex (EMV2)** attaches error behavior to components:

- **Error types** and type hierarchies (for example `ServiceError`, `ValueError`, `TimingError`)
- **Error propagations** in and out of features, and through bindings (for example a processor fault propagating to bound threads)
- **Error states and transitions** per component
- **Composite error behavior** deriving system-level failure from subcomponent states

Tooling can generate **fault trees**, **FMEA** tables, and **hazard reports** from EMV2 annotations. This supports ISO 26262, ARP4761, and IEC 61508 style work. *[Unverified: exact export formats and standard-compliance claims. Tool output supports, but does not replace, a certified safety process.]*

#### 5. Behavior Verification (Behavior Annex, AGREE)

- The **Behavior Annex (BA)** specifies thread behavior as state machines with guards and actions, which enables model-level simulation and code skeleton generation.
- **AGREE** is an assume-guarantee compositional verification framework layered on AADL. Component contracts are written as assumptions and guarantees, and a model checker proves system-level properties from them.
- **Resolute** supports assurance-case style claims and checks over architecture models.

*[Unverified: availability, maintenance status, and licensing of these plugins in current OSATE releases.]*

#### 6. Security and Partitioning Analysis

Using virtual processors, virtual buses, and process boundaries, the model can express **ARINC 653** style time and space partitioning (`ARINC653` annex properties such as partition and major-frame schedules). This makes isolation between safety-critical and non-critical software explicit.

---

### Annexes Overview

| Annex | Purpose |
| --- | --- |
| Error Model Annex (EMV2) | Fault propagation, hazards, FMEA/FTA inputs |
| Behavior Annex | Thread and subprogram state-machine behavior |
| Data Modeling Annex | Precise data types, representations, encodings |
| ARINC 653 Annex | Partitioned avionics architecture properties |
| Code Generation Annex | Mapping to implementation languages and runtimes |

*[Unverified: annex document numbering and the current normative status of each annex. Check the SAE and AADL.info listings.]*

---

### Workflow for Embedded Architecture Design

```mermaid
flowchart TD
    A["1. Capture requirements and hazards"] --> B["2. Model abstract system architecture"]
    B --> C["3. Refine into software and platform components"]
    C --> D["4. Add properties: periods, WCET, sizes, priorities"]
    D --> E["5. Bind software to hardware"]
    E --> F["6. Instantiate the model"]
    F --> G{"7. Run analyses"}
    G -->|"Schedulability / latency / resources"| H["Timing and capacity results"]
    G -->|"EMV2 fault analysis"| I["Hazard and FMEA outputs"]
    G -->|"AGREE / contracts"| J["Compositional proofs"]
    H --> K{"Requirements met?"}
    I --> K
    J --> K
    K -->|"No"| C
    K -->|"Yes"| L["8. Generate code skeletons / configuration"]
    L --> M["9. Integrate implementations and measure real WCET"]
    M --> N["10. Feed measurements back into model properties"]
    N --> F
```

**Notes on each phase**

- **Start abstract.** Use `abstract` components and coarse properties early, then refine.
- **Feed measurements back.** Model-based analysis is only as good as its inputs. Replace estimated execution times with measured or statically analyzed WCET as implementation progresses.
- **Use refinement (`extends`).** A refined component inherits and specializes its parent's type or implementation, keeping variants traceable.

---

### Tooling Ecosystem

| Tool | Role |
| --- | --- |
| **OSATE** (Open Source AADL Tool Environment) | Eclipse-based reference IDE with textual and graphical editors, instantiation, and analysis plugins |
| **AADL Inspector** (Ellidiss) | Analysis and simulation environment for scheduling and behavior |
| **Ocarina** | Compiler and code generator toolset, historically used for Ada and C targets with real-time OS runtimes |
| **RAMSES** | Model-to-model and code refinement toolchain |
| **Cheddar** | Real-time scheduling analysis and simulation |
| **AGREE / Resolute** | Compositional verification and assurance reasoning |

*[Unverified: current versions, maintenance state, and supported targets of each tool. Some toolchains may target POSIX, ARINC 653, or ROS 2 style runtimes, so confirm against the tool's documentation before relying on a specific target.]*

---

### Comparison with Related Modeling Approaches

| Aspect | AADL | UML (component/deployment) | SysML | MARTE profile |
| --- | --- | --- | --- | --- |
| Primary focus | Embedded real-time architecture | General software design | Systems engineering | Real-time and embedded UML extension |
| Execution semantics | Precise, built into the language | Largely informal | Largely informal | Provided via profile stereotypes |
| Hardware/software binding | First-class | Deployment diagrams, loosely defined | Allocations | Allocation stereotypes |
| Native analysis | Schedulability, latency, EMV2 | Requires extensions | Requires extensions | Requires external analysis tools |
| Standard notation | Textual and graphical | Graphical | Graphical | Graphical (UML profile) |

AADL and UML/SysML can be combined. AADL models can be exported to or synchronized with SysML, and UML profiles for AADL exist. *[Inference: the choice between them typically follows organizational standards and toolchains rather than technical necessity.]*

---

### Mapping to Robotics Middleware

| AADL concept | ROS 2-style analogue *(conceptual mapping, not an official standard)* |
| --- | --- |
| `thread` (periodic) | Node timer callback or executor-scheduled callback |
| `data port` | Topic with keep-last(1) QoS |
| `event data port` | Topic with queued (keep-last N) QoS |
| `subprogram access` (remote) | Service or action |
| `process` | OS process or container hosting one or more nodes |
| `processor` binding | CPU affinity, `taskset`, or a real-time scheduling configuration |
| `bus` and connection binding | Ethernet/DDS network path or CAN bridge |

Behavior differences matter. Generic ROS 2 executors and DDS transports do not by default provide the strict frozen-input, deterministic-dispatch semantics AADL assumes. Achieving equivalence requires deliberate configuration (real-time executor design, fixed QoS, and priority and affinity settings). *[Inference: exact guarantees depend on the executor implementation, OS scheduler configuration, and DDS vendor.]*

---

### Best Practices

1. **Model at the right level.** Use separate views (a top-level system, plus process and thread views) instead of one monolithic diagram.
2. **Keep interfaces stable and implementations swappable.** Use component types with multiple implementations for variant analysis.
3. **Use property sets deliberately.** Define custom properties for project-specific attributes (safety integrity level, criticality, security level) rather than overloading standard ones.
4. **Prefer delayed connections for feedback loops.** Delayed semantics make cyclic data flow deterministic and analyzable.
5. **Separate criticality domains.** Use processes, virtual processors, or partitions to encode isolation between safety-critical and non-critical functions.
6. **Version models with code.** Store `.aadl` files in version control and run instantiation and analyses in CI.
7. **Calibrate with measurements.** Update WCET, message sizes, and bus parameters from measured or statically derived data.
8. **Document assumptions as properties or annotations.** Untracked assumptions (for example, "sensor jitter is below 1 ms") should appear in the model as properties or contracts.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Missing or default timing properties | Analysis silently skipped or meaningless | Enforce a property-completeness check before analysis |
| Optimistic `Compute_Execution_Time` values | False schedulability claims | Use measured or statically bounded WCET, and keep margins |
| Unbound components | Instance model lacks allocation, so analyses are incomplete | Verify all bindings after instantiation |
| Ignoring bus and network latency | End-to-end latency underestimated | Bind cross-processor connections to buses and set transmission properties |
| Assuming ROS 2 runtime matches AADL semantics | Model-implementation gap | Constrain the runtime configuration and validate empirically |
| One giant flat model | Unreviewable and slow to instantiate | Use hierarchy, packages, and library reuse |
| Treating the model as documentation only | Diagram drift and unused analysis potential | Automate analysis in the build pipeline |
| Confusing `->` and `->>` | Wrong latency and determinism assumptions | Set connection timing explicitly and review it in design reviews |

---

### Conclusion

AADL gives embedded and robotic system architects a single, analyzable model that ties together software structure, hardware platform, and their allocation, with explicit timing, resource, and fault semantics. Its main value is **early, model-level verification**. Schedulability, latency, capacity, and fault propagation can be evaluated before implementation, and the model can then anchor code generation, integration, and assurance evidence. The results are only as trustworthy as the input properties and the fidelity of the runtime implementation to AADL's execution semantics, so continuous calibration against measurements is part of the method.

**Related Topics**

- OSATE setup, project structure, and instantiation workflow
- AADL Error Model Annex (EMV2) and fault tree generation
- AADL Behavior Annex and state-machine modeling
- AGREE assume-guarantee contracts for compositional verification
- Fixed-priority scheduling theory (rate-monotonic, deadline-monotonic, response-time analysis)
- ARINC 653 partitioning and mixed-criticality architectures
- SysML v1/v2 and MARTE for real-time modeling
- Model-based systems engineering (MBSE) toolchains and traceability
- Time-Sensitive Networking (TSN) and CAN bus scheduling analysis
- Code generation from architecture models to real-time runtimes
- ROS 2 real-time executor design and DDS QoS profiles