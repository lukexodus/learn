## UML and MARTE for Real-Time Systems


### Overview

The **Unified Modeling Language (UML)** is the Object Management Group (OMG) general-purpose modeling language for specifying, visualizing, and documenting software-intensive systems. **MARTE (Modeling and Analysis of Real-Time and Embedded Systems)** is an OMG **UML profile** that extends UML with concepts for time, resources, concurrency, allocation, and quantitative analysis of real-time and embedded systems. MARTE replaces the earlier **UML Profile for Schedulability, Performance and Time (SPT)**.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, real-time behavior is a correctness property: a robot controller, a motion-control loop, or a safety function must meet deadlines as well as compute correct values. UML alone has no standard, quantitative notion of deadlines, periods, execution budgets, or processor speed. MARTE supplies these so that a single UML model can be used both for design and for schedulability and performance analysis.

**Key Points**

- UML is the base language. MARTE is not a separate language but a set of **stereotypes, tagged values, and a Value Specification Language (VSL)** layered on UML.
- MARTE is organized into four main parts: **Foundations**, **Design Model**, **Analysis Model**, and **Annexes** (including the VSL and predefined model libraries).
- MARTE enables **model-based schedulability analysis** (e.g., rate-monotonic analysis, response-time analysis) by annotating UML elements with timing data.
- MARTE was designed to support the **allocation** of software to hardware platforms, a core activity in embedded and CPS design.
- MARTE is tied to UML 2.x. Tool support, and the relationship to SysML v2 (which is not UML-based), should be verified for the specific toolchain in use.

### UML Foundations Relevant to Real-Time Design

UML 2 defines structural and behavioral diagrams. The following are most relevant to real-time and embedded modeling.

| Category | Diagram | Real-Time Use |
| --- | --- | --- |
| Structure | **Class Diagram** | Types of software and hardware entities, associations |
| Structure | **Composite Structure Diagram** | Parts, ports, and connectors of active components |
| Structure | **Component Diagram** | Deployable units and provided/required interfaces |
| Structure | **Deployment Diagram** | Allocation of software artifacts to nodes (processors, ECUs, PLCs) |
| Behavior | **State Machine Diagram** | Reactive control logic, modes, event handling |
| Behavior | **Activity Diagram** | Control and data flow, task sequences |
| Behavior | **Sequence Diagram** | Timed message exchange between lifelines |
| Behavior | **Timing Diagram** | State or value changes of lifelines over a time axis |

#### Concepts Important for Real-Time Systems

- **Active class / active object**: an object owning its own thread of control, used to represent tasks or processes.
- **Ports and connectors**: define typed interaction points, supporting encapsulated communication between concurrent components.
- **Signals, events, and triggers**: the reactive mechanisms driving state machine transitions.
- **Run-to-completion (RTC) semantics**: a state machine processes one event fully before dequeuing the next. Concurrency arises between state machines and between orthogonal regions.
- **Time events**: `after(t)` and `at(t)` triggers in state machines, and duration and time constraints in interactions.
- **Behavioral concurrency**: fork/join in activities and orthogonal regions in state machines.

#### Limitations of Plain UML for Real-Time

| Gap | Consequence |
| --- | --- |
| No standard model of time (physical vs. logical, clocks, ticks) | Timing is informal or tool-specific |
| No deadlines, periods, jitter, or worst-case execution time (WCET) | Schedulability cannot be analyzed from the model |
| No hardware resource semantics (processor speed, bus bandwidth, memory) | Allocation is only diagrammatic |
| No scheduling policy or resource-access protocol concepts | Concurrency semantics are underspecified for analysis |
| Loose semantic variation points | Different tools may interpret dynamic semantics differently |

MARTE was created to fill these gaps without changing the UML metamodel, by using the standard **profile mechanism**.

### The UML Profile Mechanism

A **profile** customizes UML for a domain through three constructs:

- **Stereotype**: extends a UML metaclass (e.g., `«SaStep»` extends `Action`).
- **Tagged value**: a named property attached to a stereotype (e.g., `execTime`, `deadline`).
- **Constraint**: a rule restricting how the stereotype may be used.

```mermaid
flowchart TD
    MOF[MOF Meta-Object Facility] --> UML[UML 2 Metamodel]
    UML --> PROF[MARTE Profile]
    PROF --> ST[Stereotypes]
    PROF --> TV[Tagged Values]
    PROF --> CN[Constraints]
    PROF --> VSL[Value Specification Language]
    PROF --> LIB[MARTE Model Libraries]
    ST --> MODEL[Annotated UML Model]
    TV --> MODEL
    VSL --> MODEL
    LIB --> MODEL
```

### MARTE Architecture

MARTE is divided into packages, commonly summarized as follows.

```mermaid
flowchart TD
    M[MARTE Profile]
    M --> F[MARTE Foundations]
    M --> D[MARTE Design Model]
    M --> A[MARTE Analysis Model]
    M --> X[Annexes]

    F --> F1[CoreElements]
    F --> F2[NFPs: Non-Functional Properties]
    F --> F3[Time]
    F --> F4[GRM: Generic Resource Modeling]
    F --> F5[Alloc: Allocation]

    D --> D1[GCM: Generic Component Model]
    D --> D2[HRM: Hardware Resource Modeling]
    D --> D3[SRM: Software Resource Modeling]
    D --> D4[HLAM: High-Level Application Modeling]

    A --> A1[GQAM: Generic Quantitative Analysis Modeling]
    A --> A2[SAM: Schedulability Analysis Modeling]
    A --> A3[PAM: Performance Analysis Modeling]

    X --> X1[VSL: Value Specification Language]
    X --> X2[Model Libraries]
```

| Part | Subprofile | Purpose |
| --- | --- | --- |
| Foundations | **NFPs** | Declare, qualify, and annotate non-functional properties (units, measures, sources) |
| Foundations | **Time** | Model physical, logical, and multiform time; clocks and clock constraints |
| Foundations | **GRM** | Generic resources, services, resource usage, concurrency, and scheduling concepts |
| Foundations | **Alloc** | Allocate application elements to execution platform elements |
| Design | **GCM** | Component-based modeling with flow ports and connectors |
| Design | **HRM** | Hardware resources: processors, buses, memories, devices |
| Design | **SRM** | Software resources: tasks, semaphores, schedulers, RTOS concepts |
| Design | **HLAM** | Real-time units and active objects at a high level |
| Analysis | **GQAM** | Common concepts for quantitative analysis (workload, scenarios, resources) |
| Analysis | **SAM** | Schedulability analysis annotations |
| Analysis | **PAM** | Performance analysis annotations (queueing, response time) |

### Non-Functional Properties (NFP) and the Value Specification Language

Real-time requirements are largely **non-functional properties**: latency, throughput, jitter, power, and memory footprint. MARTE's **NFP** subprofile provides typed, unit-aware property declarations.

The **Value Specification Language (VSL)** is a textual expression language for writing values of tagged properties. It supports:

- Numeric values with **units** (e.g., `ms`, `us`, `MHz`)
- **Variables** (prefixed with `$`) that link properties to analysis parameters
- **Probability distributions** (e.g., exponential, uniform)
- **Collections, intervals, and tuples**
- **Composite expressions** combining operators

**Example** (VSL-style tagged values on an action stereotype)

```plaintext
«SaStep»
  execTime  = (value=(2.5, ms), source=est, statQ=max)
  deadline  = (value=(10.0, ms), kind=hard)
  priority  = 5
```

The exact tuple syntax and qualifier names follow the MARTE and VSL specification. The sketch above is illustrative, so consult the specification and tool documentation for precise grammar.

### Time Modeling

MARTE's **Time** subprofile supports a richer notion of time than UML's simple time expressions.

| Time Model | Description | Typical Use |
| --- | --- | --- |
| **Chronometric (physical) time** | Dense or discrete real-time measured by physical clocks | Deadlines, periods, sampling intervals |
| **Logical (discrete) time** | Ordering by ticks of a logical clock (e.g., sensor sample count) | Synchronous languages, dataflow models |
| **Multiform time** | Multiple clocks with defined relations | Distributed and multi-rate systems |

Key stereotypes:

- **`«Clock»`** and **`«ClockType»`**: define clocks and their properties (unit, resolution, nature).
- **`«TimedElement»`**, **`«TimedEvent»`**, **`«TimedProcessing»`**: attach timing to UML elements.
- **Clock constraints**: relate clocks to each other. MARTE includes a **Clock Constraint Specification Language (CCSL)** as an annex for expressing such relations. [Inference: practical CCSL tool support is narrower than support for the core MARTE stereotypes.]

### Generic Resource Modeling and Allocation

Real-time behavior depends on how software competes for hardware resources.

- **`«Resource»`**, **`«ResourceUsage»`**, **`«ExecutionHost»`**, **`«SchedulableResource»`**: generic resource abstractions.
- **`«Scheduler»`**: models scheduling policy such as fixed priority, earliest deadline first (EDF), or round robin.
- **`«MutualExclusionResource»`**: shared resources protected by a protocol such as priority inheritance or priority ceiling.
- **`«allocate»` (Alloc)**: maps application elements onto platform elements, either **spatially** (which processor) or **temporally** (which schedule slot).

```mermaid
flowchart LR
    subgraph APP[Application Model]
        T1[Task: SensorRead]
        T2[Task: ControlLaw]
        T3[Task: ActuatorWrite]
    end
    subgraph PLAT[Execution Platform Model]
        CPU[ExecutionHost: ARM Cortex-R]
        BUS[CommunicationMedia: CAN Bus]
        MEM[Memory: RAM]
    end
    T1 -- allocate --> CPU
    T2 -- allocate --> CPU
    T3 -- allocate --> CPU
    CPU --- MEM
    CPU --- BUS
```

### Hardware and Software Resource Modeling

**Hardware Resource Modeling (HRM)** describes the execution platform at multiple levels:

- **Logical view**: computing, storage, communication, timing, and device resources (`«HwProcessor»`, `«HwRAM»`, `«HwBus»`, `«HwTimer»`).
- **Physical view**: layout, packaging, and power aspects.

**Software Resource Modeling (SRM)** describes RTOS-level concepts:

- **`«SwSchedulableResource»`** (tasks and threads), **`«SwMutualExclusionResource»`** (mutexes, semaphores)
- **`«SwTimerResource»`**, **`«MemoryPartition»`**, **`«InterruptResource»`**, **`«Alarm»`**

This lets a model express both "what runs" and "what it runs on", which schedulability analysis requires.

### Schedulability Analysis Modeling (SAM)

SAM annotates a UML model so external analysis tools can decide whether all deadlines are met. Common stereotypes:

| Stereotype | Applies To | Typical Tagged Values |
| --- | --- | --- |
| **`«SaAnalysisContext»`** | Whole analysis scenario | Platform reference, workload reference |
| **`«SaExecHost»`** | Processor / execution host | Speed factor, scheduler, context-switch time |
| **`«SaSharedResources»`** | Protected shared resources | Protocol (e.g., priority ceiling), ceiling |
| **`«SaEndToEndFlow»`** | Chain of steps | End-to-end deadline, flow latency |
| **`«SaStep»`** | Action or message | Execution time, priority, blocking time |
| **`«SaCommHost»`** | Communication resource | Packet time, blocking, transmission overhead |

#### Classical Schedulability Foundations

For a set of $n$ independent, periodic tasks with periods $T_i$ and worst-case execution times $C_i$, processor utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under **rate-monotonic scheduling** (shorter period gets higher priority) with implicit deadlines, a sufficient (not necessary) utilization test is the Liu and Layland bound:

$$U \leq n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, this bound approaches $\ln 2 \approx 0.693$. For **EDF** with implicit deadlines on a single processor, the exact condition is $U \leq 1$.

**Response-time analysis** for fixed-priority preemptive scheduling computes the worst-case response time $R_i$ of task $i$ iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $B_i$ is the blocking time and $hp(i)$ is the set of higher-priority tasks. Iteration starts from $R_i^{(0)} = C_i$ and stops when the value converges. Task $i$ meets its deadline if $R_i \leq D_i$. These are standard results, though their assumptions (independent tasks, known WCET, single processor, no release jitter unless added) must hold for the conclusion to be valid.

### Practical Example: Motion-Control Node in a Packaging Line

Consider a servo-drive controller with three periodic tasks on one processor under fixed-priority preemptive scheduling.

| Task | Period $T$ (ms) | WCET $C$ (ms) | Deadline $D$ (ms) | Priority (RM) |
| --- | --- | --- | --- | --- |
| CurrentLoop | 1 | 0.2 | 1 | High |
| VelocityLoop | 5 | 1.0 | 5 | Medium |
| PositionLoop | 20 | 4.0 | 20 | Low |

#### Utilization Check

$$U = \frac{0.2}{1} + \frac{1.0}{5} + \frac{4.0}{20} = 0.2 + 0.2 + 0.2 = 0.6$$

For $n = 3$, the Liu and Layland bound is:

$$3\left(2^{1/3} - 1\right) \approx 0.780$$

Since $0.6 \leq 0.780$, the task set is schedulable under rate-monotonic priorities (ignoring blocking, release jitter, and context-switch overhead).

#### Response-Time Check for PositionLoop (Lowest Priority)

Let $B = 0$. Start with $R^{(0)} = C = 4.0$:

$$R^{(1)} = 4.0 + \left\lceil \frac{4.0}{1} \right\rceil (0.2) + \left\lceil \frac{4.0}{5} \right\rceil (1.0) = 4.0 + 0.8 + 1.0 = 5.8$$



$$R^{(2)} = 4.0 + \left\lceil \frac{5.8}{1} \right\rceil (0.2) + \left\lceil \frac{5.8}{5} \right\rceil (1.0) = 4.0 + 1.2 + 2.0 = 7.2$$



$$R^{(3)} = 4.0 + \left\lceil \frac{7.2}{1} \right\rceil (0.2) + \left\lceil \frac{7.2}{5} \right\rceil (1.0) = 4.0 + 1.6 + 2.0 = 7.6$$



$$R^{(4)} = 4.0 + \left\lceil \frac{7.6}{1} \right\rceil (0.2) + \left\lceil \frac{7.6}{5} \right\rceil (1.0) = 4.0 + 1.6 + 2.0 = 7.6$$

**Output**

The iteration converges at $R = 7.6\ \text{ms}$. Since $7.6 \leq 20$, PositionLoop meets its deadline in this idealized model.

#### Annotated Model Sketch

The following textual sketch shows how these values map onto MARTE annotations. It is illustrative and not the concrete syntax of any specific tool.

```plaintext
«SaAnalysisContext» ServoNodeAnalysis
  platform = ServoPlatform
  workload = ServoWorkload

«SaExecHost» ServoCPU
  schedPolicy = FixedPriority
  speedFactor = 1.0

«SaStep» CurrentLoop
  execTime = (value=(0.2, ms), statQ=max)
  period   = (value=(1.0, ms))
  deadline = (value=(1.0, ms), kind=hard)
  priority = 3

«SaStep» VelocityLoop
  execTime = (value=(1.0, ms), statQ=max)
  period   = (value=(5.0, ms))
  deadline = (value=(5.0, ms), kind=hard)
  priority = 2

«SaStep» PositionLoop
  execTime = (value=(4.0, ms), statQ=max)
  period   = (value=(20.0, ms))
  deadline = (value=(20.0, ms), kind=hard)
  priority = 1
```

Priority numbering conventions (whether a higher number means higher priority) differ between RTOSs and analysis tools, so the mapping must be checked for the target platform.

### Performance Analysis Modeling (PAM)

PAM targets throughput, latency, and utilization in systems better described by stochastic workloads than strict deadlines (e.g., a plant-floor gateway aggregating sensor traffic).

- **`«PaRunTInstance»`** (run-time instance), **`«PaStep»`**, **`«PaWorkloadEvent»`**: annotate scenarios with arrival patterns and service demands.
- **Workload patterns**: periodic, sporadic, bursty, or stochastic (e.g., Poisson arrivals).
- Typical analysis back ends: queueing networks, layered queueing networks, stochastic Petri nets, and simulation. [Inference: available transformations from MARTE to these formalisms depend on the tool and research prototype used.]

A basic queueing relationship often used in such analysis is Little's Law:

$$L = \lambda W$$

where $L$ is the mean number of items in the system, $\lambda$ is the mean arrival rate, and $W$ is the mean time an item spends in the system, under stable steady-state conditions.

### Generic Component Model (GCM) and Flow Ports

GCM extends UML components for **data-flow and event-flow** architectures common in control systems:

- **`«FlowPort»`**: a port carrying continuous or discrete flows of data, with direction (`in`, `out`, `inout`).
- **`«FlowSpecification»`**: groups related flow properties.
- **`«ClientServerPort»`** and **`«ModalBehavior»`**: support service-oriented interaction and modal components (operating modes with associated configurations).

This aligns with block-diagram thinking in control engineering, where signals connect components continuously.

### Model-Driven Development Workflow with UML and MARTE

```mermaid
flowchart TD
    R[Requirements: timing, safety, resources] --> AM[Application Model in UML]
    R --> PM[Platform Model with HRM and SRM]
    AM --> AL[Allocation with Alloc]
    PM --> AL
    AL --> AN[Annotate with SAM and PAM plus NFPs]
    AN --> TR[Model Transformation to Analysis Tool]
    TR --> RES[Analysis Results: response times, utilization]
    RES --> DEC{Requirements Met?}
    DEC -->|No| REF[Refine Design or Allocation]
    REF --> AM
    DEC -->|Yes| CG[Code Generation and Integration]
    CG --> TEST[Hardware-in-the-Loop Testing]
    TEST -->|Measured WCET feedback| AN
```

A common practice is to feed **measured execution times** from testing back into the model annotations, because early WCET values in models are frequently estimates.

### Tools and Ecosystem

| Category | Examples | Notes |
| --- | --- | --- |
| UML/MARTE modeling | Eclipse **Papyrus** (with MARTE profile), IBM Rhapsody, Sparx Enterprise Architect | MARTE profile availability and completeness vary by tool |
| Schedulability analysis | **MAST** (Modeling and Analysis Suite for Real-Time Applications), **Cheddar**, commercial RTA tools | Often reached through model transformations |
| Time/clock analysis | **TimeSquare** (CCSL) | Academic and open-source tooling |
| Simulation | Discrete-event and Simulink co-simulation via FMI | Used to validate timing assumptions |

Tool names and capabilities change over time, and some are research-oriented rather than production-grade, so confirm current status before adoption.

### Relationship to SysML, AADL, and Other Languages

| Language | Focus | Relationship to UML/MARTE |
| --- | --- | --- |
| **SysML v1** | System-level engineering | UML profile; can be combined with MARTE, though overlap and profile compatibility require care |
| **SysML v2** | System-level engineering | Not UML-based; MARTE does not apply directly, and timing modeling relies on v2 libraries and analysis constructs |
| **AADL** | Architecture analysis of embedded real-time systems | Standalone SAE standard language with strong analysis focus; MARTE and AADL have overlapping goals, and mappings between them have been researched |
| **Simulink/Stateflow** | Control and signal modeling | Complementary; often linked through code generation or co-simulation |
| **IEC 61499 / IEC 61131-3** | Industrial automation implementation | Target platform for deployment of allocated software |
| **Lustre/SCADE, Esterel** | Synchronous languages | Relate to MARTE logical time and CCSL |

### Application to CPS and Industry 4.0

| Need | UML/MARTE Contribution |
| --- | --- |
| Deterministic motion and robot control | Task, deadline, and priority annotation with SAM |
| Networked control over industrial buses | Communication host modeling and end-to-end flow latency |
| Multi-core PLC or edge gateway sizing | HRM/SRM platform modeling and allocation exploration |
| Mixed-criticality functions | Partition and scheduler modeling [Inference: full mixed-criticality semantics in MARTE requires user-defined extensions] |
| Design-space exploration | Alternative allocations compared through repeated analysis |
| Certification evidence | Traceability from timing requirements to analysis results, supporting arguments under standards such as IEC 61508 or ISO 26262 |

### Best Practices

- **Model for analysis intent**: annotate only the elements and properties the chosen analysis needs.
- **Separate application, platform, and allocation models** to support reuse and design-space exploration.
- **Use units consistently** through NFP and VSL to prevent mismatches (ms vs. us).
- **Record the source of each timing value** (measured, estimated, or derived) and keep it updated.
- **Validate tool assumptions**: confirm the analysis tool's task model (independence, preemption, jitter handling) matches the annotated model.
- **Keep models under version control** and baseline them alongside the analysis inputs.
- **Combine with testing**: analysis proves properties of the model; hardware-in-the-loop tests check whether the model reflects reality.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating WCET estimates as certain | Unsafe schedulability conclusions | Use measured or statically derived bounds; document uncertainty |
| Annotating everything | Heavy, unmaintainable models | Annotate to the needs of the analysis |
| Ignoring interrupts, DMA, and cache effects | Optimistic response times | Model interrupt handlers and overheads explicitly |
| Assuming tool semantic equivalence | Divergent analysis results | Verify profile support and semantic interpretation per tool |
| Mixing timing units | Order-of-magnitude errors | Enforce NFP unit types |
| Overlooking blocking and priority inversion | Missed deadlines despite passing utilization tests | Model shared resources and protocols |

### Conclusion

UML provides a widely used foundation for describing the structure and behavior of software-intensive systems, but it lacks the quantitative timing and resource semantics needed for real-time design. MARTE addresses this through a profile that adds a rich time model, non-functional property annotations, hardware and software resource modeling, allocation, and analysis-oriented stereotypes for schedulability and performance. Together, they support a model-based workflow for CPS and Industry 4.0 in which timing requirements are captured, analyzed, and traced within the same model used for design. Effective use depends on disciplined annotation, trustworthy timing data, and awareness of tool and semantic limits.

### Related Topics

- UML state machine semantics and run-to-completion execution
- UML Timing Diagrams and Interaction Overview
- MARTE Time subprofile and CCSL clock constraints
- MARTE Value Specification Language (VSL) in depth
- Fixed-priority and EDF scheduling theory
- Priority inversion, priority inheritance, and priority ceiling protocols
- Worst-case execution time (WCET) analysis techniques
- AADL and its error and behavior annexes
- Model transformation from MARTE to analysis tools (MAST, Cheddar)
- Mixed-criticality and time-triggered architectures
- Hardware-in-the-loop testing and timing validation
- Comparison of MARTE with SysML v2 timing and analysis constructs