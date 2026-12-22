## AADL for Embedded Architecture Modeling


### Overview

The **Architecture Analysis and Design Language (AADL)** is an SAE International standard (SAE AS5506, with revisions commonly referred to as AADL v2.x) for modeling the **software architecture, hardware platform, and their bindings** in embedded, real-time, and safety-critical systems. AADL is a standalone language with a textual syntax, a graphical notation, and an XML/XMI interchange representation. It is designed so that a single architecture model can be analyzed for **timing, resource use, safety, security, and data-flow properties** before implementation.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, embedded controllers (PLCs, drive controllers, edge gateways, ECUs) execute tightly scheduled software on heterogeneous hardware connected by industrial buses. AADL describes this at the architecture level: which threads run, on which processors, communicating over which buses, with which timing and safety properties.

**Key Points**

- AADL models **components** (software, execution platform, and composite), **interfaces** (features), **connections**, and **properties**.
- The language separates **component types** (external interface) from **component implementations** (internal structure), supporting reuse and refinement.
- AADL has **precise execution semantics** for threads, ports, modes, and scheduling, which makes automated analysis feasible.
- The language is **extensible** through **annexes** (e.g., Error Model Annex, Behavior Annex, Data Modeling Annex), and through user-defined **property sets**.
- The standard tooling environment is **OSATE** (Open Source AADL Tool Environment), built on Eclipse. Tool capabilities and plugin versions vary, so verify them for the version in use.

### Historical Context and Positioning

| Aspect | Description |
| --- | --- |
| Origin | Grew out of the avionics domain (MetaH, developed under DARPA programs) and was standardized by SAE as AS5506 (first published in 2004) |
| Revisions | AADL v2 (2009) and later revisions refined the component model, modes, and property handling |
| Primary domains | Avionics, aerospace, automotive, medical, and industrial control |
| Design philosophy | Analyzable architecture description, not general-purpose programming |

Dates and revision numbers reflect the general public record. Consult the SAE catalog for current status.

### Core Language Concepts

#### Component Categories

AADL groups components into three families.

| Family | Categories | Represents |
| --- | --- | --- |
| **Software** | `process`, `thread`, `thread group`, `subprogram`, `subprogram group`, `data` | Address spaces, concurrent tasks, called code, data types |
| **Execution platform** | `processor`, `virtual processor`, `memory`, `bus`, `virtual bus`, `device` | CPUs, partitions/schedulers, storage, networks, sensors/actuators |
| **Composite** | `system`, `abstract` | Assemblies that group other components; generic placeholders |

Key semantic roles:

- **`process`**: a protected address space that contains threads.
- **`thread`**: the schedulable unit of concurrent execution, with dispatch protocols such as periodic, sporadic, aperiodic, timed, hybrid, or background.
- **`processor`**: provides scheduling and execution of threads (it may include an RTOS scheduler abstraction).
- **`virtual processor`**: models a partition or hypervisor-level execution resource, useful for ARINC 653-style partitioning.
- **`device`**: an interface to the physical world (sensor, actuator, or external system).
- **`system`**: the top-level assembly, comprising software, hardware, and their bindings.

#### Types, Implementations, and Extension

```plaintext
-- Component TYPE: external interface (features and properties)
thread ControlLoop
  features
    setpoint : in  data port Physical_Types::Speed;
    feedback : in  data port Physical_Types::Speed;
    command  : out data port Physical_Types::Torque;
  properties
    Dispatch_Protocol      => Periodic;
    Period                 => 5 ms;
    Compute_Execution_Time => 0 ms .. 1 ms;
    Deadline               => 5 ms;
end ControlLoop;

-- Component IMPLEMENTATION: internal structure and refinement
thread implementation ControlLoop.PID
  properties
    Source_Text => ("pid_controller.c");
end ControlLoop.PID;
```

This is a representative sketch of AADL textual syntax. Package names, imported property sets, and unit names must match declarations in the actual project.

- A **type** declares features and properties.
- An **implementation** (`Type.impl`) adds subcomponents, connections, calls, and modes.
- **`extends`** refines a type or implementation, supporting inheritance and product-line variation.

#### Features and Connections

**Features** are a component's interaction points.

| Feature | Semantics |
| --- | --- |
| **Data port** | Sampled state data; the latest value is available to the receiver |
| **Event port** | Queued events (with a queue size and overflow protocol); triggers dispatch |
| **Event data port** | Queued messages carrying data |
| **Subprogram access / requires-provides** | Remote or shared procedure call interface |
| **Data access** | Shared data with concurrency control |
| **Bus access** | Attachment point to a bus |
| **Feature group** | A bundle of related features treated as one interface |

**Connections** link features between components:

- **Port connections** for data and event flow
- **Access connections** for shared data and buses
- **Feature group connections**
- **Parameter connections** between subprogram calls

```mermaid
flowchart LR
    S[Device: SpeedSensor] -->|data port| C[Thread: ControlLoop]
    SP[Thread: Setpoint] -->|data port| C
    C -->|data port| A[Device: MotorDriver]
    subgraph PROC[Process: ControlProcess]
        C
        SP
    end
```

#### Properties

**Properties** attach quantitative and qualitative information to components, features, connections, and bindings. Properties are typed and grouped into **property sets**. The AADL standard defines predeclared sets such as `Timing_Properties`, `Thread_Properties`, `Memory_Properties`, `Communication_Properties`, `Deployment_Properties`, and `Programming_Properties`.

| Category | Examples of Properties |
| --- | --- |
| **Timing** | `Period`, `Deadline`, `Compute_Execution_Time`, `Dispatch_Protocol`, `Latency` |
| **Scheduling** | `Priority`, `Scheduling_Protocol` (e.g., rate-monotonic, EDF, fixed-priority) |
| **Memory** | `Source_Data_Size`, `Source_Code_Size`, `Memory_Size`, `Word_Size` |
| **Communication** | `Transmission_Time`, `Queue_Size`, `Queue_Processing_Protocol` |
| **Deployment** | `Actual_Processor_Binding`, `Actual_Memory_Binding`, `Actual_Connection_Binding` |
| **Implementation** | `Source_Text`, `Source_Language` |

#### Bindings (Deployment)

Software is mapped to hardware by **binding properties**:

```plaintext
system implementation ServoNode.impl
  subcomponents
    ctrlProc : process ControlProcess.impl;
    cpu      : processor ServoCPU;
    ram      : memory ServoRAM;
    canBus   : bus CAN_Bus;
  properties
    Actual_Processor_Binding => (reference (cpu)) applies to ctrlProc;
    Actual_Memory_Binding    => (reference (ram)) applies to ctrlProc;
end ServoNode.impl;
```

Bindings make deployment explicit and enable analysis of processor load, bus load, and memory budgets. The property names and syntax above follow the AADL standard; confirm the details against the OSATE version in use.

### Modes and Mode Transitions

AADL supports **operational modes** that change the active configuration of a component at runtime (e.g., `Startup`, `Normal`, `Degraded`, `EmergencyStop`).

- **Modes** activate or deactivate subcomponents, connections, and property values.
- **Mode transitions** are triggered by events, with source mode, trigger port, and target mode.
- **Mode-dependent properties** allow different timing values in different modes.

```plaintext
system implementation Cell.impl
  modes
    Normal    : initial mode;
    Degraded  : mode;
    Stopped   : mode;

    Normal   -[ fault_detected ]-> Degraded;
    Degraded -[ estop ]->          Stopped;
    Degraded -[ fault_cleared ]->  Normal;
end Cell.impl;
```

The transition syntax shown here reflects the general AADL form, in which a trigger event port appears in brackets. Exact trigger port declarations must exist in the component type.

### Execution Semantics

AADL defines an **execution model** so that analysis results have consistent meaning.

#### Thread Dispatch and Execution

A thread cycles through states such as **awaiting dispatch**, **computing**, and **awaiting a resource**. Dispatch is determined by `Dispatch_Protocol`:

| Protocol | Dispatch Trigger |
| --- | --- |
| **Periodic** | Time-triggered every `Period` |
| **Sporadic** | Event arrival, with a minimum inter-arrival time |
| **Aperiodic** | Event arrival, with no minimum separation |
| **Timed** | Event arrival or a timeout |
| **Hybrid** | Periodic dispatch plus event-triggered dispatch |
| **Background** | Runs when the processor is idle |

#### Port Communication Timing

AADL defines when data crosses port boundaries.

- **Input freeze** at dispatch: input port values are frozen at the thread's dispatch time.
- **Output** transmission at completion or at a specified `Output_Time`.
- **Immediate** and **delayed** connection timing determine whether data is visible in the same or the next dispatch.

This determinism supports predictable end-to-end latency analysis and is important for reproducible behavior in control loops.

### Analysis Capabilities

A central value of AADL is that many analyses can be run from the same architecture model.

| Analysis | Purpose | Notes |
| --- | --- | --- |
| **Schedulability** | Check that threads meet deadlines on their bound processors | Classical rate-monotonic and response-time analysis, via OSATE plugins and external tools such as Cheddar or MAST |
| **End-to-end flow latency** | Compute latency along `flow` paths across threads, buses, and devices | Uses flow specifications, sampling delays, and transmission times |
| **Resource budget** | Sum memory, processor, and bus loads against capacity | Depends on the accuracy of property values |
| **Fault and error propagation** | Analyze error sources, propagations, and hazards | Uses the Error Model Annex |
| **Security and information flow** | Check for disallowed data flows across trust boundaries | Tool- and annex-dependent |
| **Power and weight budgets** | Sum modeled quantities across components | Requires user-defined or standard property values |
| **Consistency checking** | Validate connection types, binding legality, and property applicability | Built into OSATE |

#### End-to-End Flows

**Flow specifications** and **end-to-end flows** describe the path of data or control from sensor to actuator.

```plaintext
system implementation ServoNode.impl
  flows
    sensor_to_motor : end to end flow
      speedSensor.flow_out ->
      c1 ->
      ctrlProc.ctrl.cmd_flow ->
      c2 ->
      motorDriver.flow_in
      {Latency => 0 ms .. 8 ms;};
end ServoNode.impl;
```

The flow declaration uses illustrative element names. Actual flow path syntax follows the structure of the implementation's subcomponents and connections.

The analysis computes worst-case latency for the flow. For a chain of $n$ periodic stages with sampling and processing, a common conservative bound sums each stage's worst-case response time and its sampling delay:

$$L_{e2e} \leq \sum_{i=1}^{n} \left( R_i + T_i^{\text{sample}} \right) + \sum_{k} L_k^{\text{comm}}$$

where $R_i$ is the worst-case response time of stage $i$, $T_i^{\text{sample}}$ is the worst-case sampling delay (up to one period for a sampled connection), and $L_k^{\text{comm}}$ is the transmission latency of communication hop $k$. AADL tooling implements more refined semantics depending on connection timing (immediate versus delayed), so treat this as an approximation, not the definitive computation.

### Practical Example: Servo Node Latency and Load

Consider a servo-drive node: a periodic `Sensor` device feeding a `ControlLoop` thread that drives a `MotorDriver` device, all on one processor and one internal bus.

| Element | Period $T$ (ms) | WCET $C$ (ms) | Notes |
| --- | --- | --- | --- |
| ControlLoop thread | 5 | 1.0 | Fixed-priority, highest priority |
| Logger thread | 20 | 3.0 | Lower priority |
| Diagnostics thread | 50 | 5.0 | Lowest priority |

#### Utilization

$$U = \frac{1.0}{5} + \frac{3.0}{20} + \frac{5.0}{50} = 0.20 + 0.15 + 0.10 = 0.45$$

For $n = 3$ under rate-monotonic priorities, the Liu and Layland sufficient bound is:

$$n\left(2^{1/n} - 1\right) = 3\left(2^{1/3} - 1\right) \approx 0.780$$

Since $0.45 \leq 0.780$, the set passes the sufficient test under the stated idealizations (independent tasks, no blocking, negligible overhead).

#### Response Time of the Diagnostics Thread

With $B = 0$ and higher-priority tasks ControlLoop ($T=5$, $C=1.0$) and Logger ($T=20$, $C=3.0$), start at $R^{(0)} = 5.0$:

$$R^{(1)} = 5.0 + \left\lceil \frac{5.0}{5} \right\rceil (1.0) + \left\lceil \frac{5.0}{20} \right\rceil (3.0) = 5.0 + 1.0 + 3.0 = 9.0$$



$$R^{(2)} = 5.0 + \left\lceil \frac{9.0}{5} \right\rceil (1.0) + \left\lceil \frac{9.0}{20} \right\rceil (3.0) = 5.0 + 2.0 + 3.0 = 10.0$$



$$R^{(3)} = 5.0 + \left\lceil \frac{10.0}{5} \right\rceil (1.0) + \left\lceil \frac{10.0}{20} \right\rceil (3.0) = 5.0 + 2.0 + 3.0 = 10.0$$

**Output**

The iteration converges at $R = 10\ \text{ms}$, which is at most the 50 ms deadline, so the Diagnostics thread meets its deadline in this idealized model. Real analyses should add blocking, release jitter, interrupt handling, and context-switch overhead.

#### End-to-End Latency Estimate

Suppose the sensor period is 5 ms (sampling delay up to 5 ms), the ControlLoop worst-case response time is 1.0 ms, bus transmission is 0.2 ms, and the actuator output stage adds 0.1 ms:

$$L_{e2e} \leq 5.0 + 1.0 + 0.2 + 0.1 = 6.3\ \text{ms}$$

This satisfies an 8 ms flow latency requirement in this simplified model. The estimate ignores clock skew, bus arbitration delay, and queueing, which a real analysis would need to include.

### Annexes and Extensions

The AADL standard is extended through **annexes**, published as parts of the SAE AS5506 series.

| Annex | Purpose |
| --- | --- |
| **Error Model Annex (EMV2)** | Model error sources, propagations, and component failure behavior for hazard analysis, FMEA/FTA generation |
| **Behavior Annex (BA)** | Specify component behavior through state-transition-style automata, supporting verification and simulation |
| **Data Modeling Annex** | Precisely describe data types and representations |
| **ARINC 653 Annex** | Model partitioned avionics platforms (partitions, time windows) |
| **Code Generation Annex** | Guidelines for mapping AADL to implementation languages |
| **Runtime Services** | Standardize runtime behavior of ports and services |

Annex availability, tool support, and maturity differ, so verify that a chosen annex is supported by the toolchain in use.

### Tooling Ecosystem

| Tool / Project | Function | Notes |
| --- | --- | --- |
| **OSATE** | Reference open-source modeling environment on Eclipse | Includes editors, validation, and analysis plugins |
| **Cheddar** | Real-time scheduling analysis | Often connected through model export |
| **MAST** | Schedulability analysis suite | Used via transformations |
| **Ocarina** | Model processing and code generation | Research and industrial use |
| **AGREE / Resolute** | Compositional contract-based verification and assurance arguments | Developed in the AADL research community; treat capabilities as version-dependent |
| **ASSERT / TASTE** | Space-domain toolchain using AADL concepts | Domain-specific |
| **Simulink integration** | Link architecture models to control models | Through import/export bridges of varying maturity |

Tool names and capabilities change over time, and some are research-oriented, so confirm current status before adoption.

### Model-Based Workflow with AADL

```mermaid
flowchart TD
    REQ[Requirements: timing, safety, resources] --> SW[Software Architecture: processes, threads, data]
    REQ --> HW[Hardware Architecture: processors, buses, memories]
    SW --> BIND[Binding: software to hardware]
    HW --> BIND
    BIND --> PROP[Property Annotation: periods, WCET, sizes]
    PROP --> CHK[Consistency Checks in OSATE]
    CHK --> ANA[Analyses: schedulability, latency, budgets, safety]
    ANA --> DEC{Requirements Met?}
    DEC -->|No| REF[Refine Architecture or Bindings]
    REF --> SW
    DEC -->|Yes| GEN[Code Generation and Integration]
    GEN --> TEST[Hardware-in-the-Loop Testing]
    TEST -->|Measured timing feedback| PROP
```

Measured execution times from testing should be fed back into the property values, because early WCET numbers are often estimates.

### Comparison with Related Languages

| Language | Focus | Relationship to AADL |
| --- | --- | --- |
| **UML/MARTE** | General modeling with real-time profile | Overlapping goals; AADL has stricter execution semantics and native analysis, while MARTE benefits from the UML ecosystem |
| **SysML v1 / v2** | System-level engineering and requirements | Complementary; SysML captures system-level structure and requirements, AADL provides embedded architecture analysis. Mappings between them have been researched, and results depend on tooling |
| **Simulink/Stateflow** | Control algorithm and behavior modeling | Complementary; AADL models the architecture that hosts the algorithm |
| **IEC 61499 / IEC 61131-3** | Industrial automation implementation | Possible implementation targets; AADL can describe the deployment architecture around them |
| **Lustre/SCADE** | Synchronous dataflow implementation | AADL can wrap synchronous components as threads or subprograms |
| **Modelica** | Physical system dynamics | Different level; AADL does not model continuous physical dynamics |

### Application to CPS and Industry 4.0

| Need | AADL Contribution |
| --- | --- |
| Deterministic control on PLCs, drives, and edge nodes | Thread dispatch, priorities, and schedulability analysis |
| Networked control over industrial buses | Bus and virtual bus modeling, transmission times, end-to-end flow latency |
| Multi-core and mixed platforms | Processor, virtual processor, and memory binding exploration |
| Partitioned and mixed-criticality execution | Virtual processors, ARINC 653 annex concepts [Inference: fully general mixed-criticality scheduling analysis may require custom properties or extensions] |
| Safety cases | Error Model Annex for FMEA/FTA-style analysis, supporting evidence for standards such as IEC 61508 or ISO 26262 |
| Security zoning | Information-flow modeling across components, aligned conceptually with IEC 62443 zones and conduits [Inference: enforcement analysis depends on tools and annex support] |
| Architecture reuse and variants | Type extension, implementation refinement, and packages |

### Best Practices

- **Separate concerns** into packages: software, hardware, deployment, and property sets.
- **Model types and implementations deliberately**: keep interfaces stable and vary implementations.
- **Use consistent units** and declared property sets to avoid interpretation errors.
- **Record the origin of timing values** (measured, estimated, or derived) and update them as the system matures.
- **Bind explicitly**: state processor, memory, and connection bindings rather than relying on implicit defaults.
- **Analyze early and repeatedly**: run consistency and schedulability checks at each refinement.
- **Model only what the analysis needs**: excessive detail raises cost without improving results.
- **Version-control the textual models** and baseline them together with analysis inputs.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unrealistic WCET values | Unsafe schedulability conclusions | Use measured or statically derived bounds |
| Missing or implicit bindings | Analyses that silently skip components | Require explicit bindings and validation rules |
| Ignoring bus and communication delays | Optimistic end-to-end latency | Model buses, virtual buses, and transmission times |
| Misunderstanding port timing semantics | Off-by-one-period latency errors | Study immediate versus delayed connection semantics |
| Treating AADL as an implementation language | Models diverge from code | Link `Source_Text` and use code generation or verification |
| Overlooking interrupts and overheads | Underestimated processor load | Model interrupt handlers and scheduler overhead explicitly |
| Assuming tool equivalence | Divergent analysis results | Validate assumptions of each analysis plugin |

### Conclusion

AADL provides a precise, analyzable way to describe embedded software and hardware architectures, their deployment bindings, and their timing, resource, and safety properties. Its strict component model and execution semantics allow schedulability, end-to-end latency, resource budget, and fault analyses to be derived from one architecture model. For CPS and Industry 4.0, where distributed embedded controllers must meet deadlines and safety obligations, AADL offers a rigorous architecture layer that complements system-level languages such as SysML and control-oriented tools such as Simulink. Effective use depends on trustworthy property data, explicit bindings, and awareness of the limits of each analysis and tool.

### Related Topics

- AADL Error Model Annex (EMV2) and hazard analysis
- AADL Behavior Annex and formal verification
- OSATE workflow, plugins, and project setup
- AADL component connections, flows, and feature groups in depth
- Fixed-priority, EDF, and response-time analysis theory
- ARINC 653 partitioning and virtual processors
- Contract-based compositional verification with AGREE
- AADL and SysML integration and model exchange
- AADL code generation for RTOS and Linux targets
- Time-triggered and mixed-criticality architectures
- Security and information-flow modeling
- Hardware-in-the-loop validation of architecture timing assumptions