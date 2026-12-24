## CPS System Architecture Design Methodology


### Overview

CPS system architecture design methodology refers to the structured processes and frameworks used to design cyber-physical systems that integrate computation, networking, and physical processes. Unlike purely software or purely mechanical system design, CPS architecture must simultaneously address physical dynamics, real-time computational constraints, network communication, and safety/reliability requirements as interdependent concerns rather than separable layers designed in isolation.

### Core Concepts

#### CPS Design Challenges Distinct from Traditional Software or Embedded Systems

- **Key Points**
  - Physical processes are continuous and governed by physical laws (dynamics, thermodynamics), while computation is discrete; the interface between these domains (sampling, actuation, timing) is a first-class architectural concern, not an implementation detail
  - Timing correctness is often as important as logical correctness — a control action computed with correct logic but delivered too late can be as harmful as an incorrect action, requiring architecture-level attention to real-time constraints
  - Tight coupling between cyber and physical components means faults can propagate bidirectionally: a software fault can cause physical harm, and a physical disturbance can destabilize software assumptions (e.g., sensor data validity ranges)

### Architectural Design Process

```mermaid
flowchart TD
    A[Requirements Elicitation] --> B[Functional Decomposition]
    B --> C[Physical/Cyber Partitioning]
    C --> D[Communication Architecture Design]
    D --> E[Timing and Real-Time Constraint Analysis]
    E --> F[Safety and Fault-Tolerance Architecture]
    F --> G[Reference Architecture Selection/Adaptation]
    G --> H[Detailed Component Design]
    H --> I[Verification and Validation Planning]
    I --> J[Prototype/Simulation Validation]
    J -->|Issues Found| B
    J -->|Validated| K[Implementation]
```

#### Requirements Elicitation for CPS

- **Key Points**
  - Requirements must capture both functional behavior and non-functional properties specific to CPS: timing bounds (latency, jitter), reliability targets, safety integrity levels, and physical environmental constraints (temperature, vibration, electromagnetic interference)
  - Stakeholder requirements typically span multiple disciplines (mechanical, electrical, controls, software, safety) simultaneously, requiring cross-disciplinary requirements review rather than sequential handoff between disciplines
  - Requirements should distinguish hard real-time constraints (a missed deadline constitutes a system failure) from soft real-time constraints (a missed deadline degrades quality of service but is not catastrophic), since this distinction drives significant downstream architectural decisions

### Reference Architecture Models

#### RAMI 4.0 (Reference Architecture Model Industrie 4.0)

RAMI 4.0 is a three-dimensional model widely referenced in European industrial CPS design, organizing a system across layers, life cycle stages, and hierarchy levels simultaneously.

```mermaid
flowchart TD
    subgraph Layers["Layer Axis"]
        L1[Business]
        L2[Functional]
        L3[Information]
        L4[Communication]
        L5[Integration]
        L6[Asset]
    end
    subgraph Hierarchy["Hierarchy Level Axis"]
        H1[Connected World]
        H2[Enterprise]
        H3[Work Centers]
        H4[Station]
        H5[Control Device]
        H6[Field Device]
        H7[Product]
    end
    subgraph Lifecycle["Life Cycle Axis - IEC 62890"]
        C1[Type - Development]
        C2[Instance - Maintenance/Usage]
    end
```

- **Key Points**
  - The three axes (Layers, Hierarchy Levels, Life Cycle/Value Stream) allow a component or requirement to be positioned precisely across all three dimensions simultaneously, supporting structured communication across engineering disciplines
  - RAMI 4.0 is a reference/communication model rather than a prescriptive implementation architecture; it does not itself specify particular protocols or technologies, but provides shared vocabulary for architectural discussion

#### NIST CPS Framework

The NIST (U.S. National Institute of Standards and Technology) CPS Framework organizes CPS concerns into a structured set of facets and aspects.

- **Key Points**
  - Organizes concerns into three facets: Conceptualization (defining requirements and system boundaries), Realization (implementation), and Assurance (verification that requirements are met)
  - Defines nine aspects spanning functional, business, human, trustworthiness (safety, security, reliability, resilience, privacy), timing, data, boundaries, composition, and lifecycle concerns, intended to ensure architectural review does not omit a critical cross-cutting concern
  - [Unverified]: exact terminology and aspect groupings have evolved across NIST CPS Framework publication versions; current terminology should be verified against the latest published version for formal reference

#### ISA-95 / Purdue Model

The Purdue Enterprise Reference Architecture (and its refinement in ISA-95) remains a foundational architectural pattern specifically for factory-level CPS, organizing systems into hierarchical levels from field devices to business planning.

| Level | Scope | Typical Systems |
| --- | --- | --- |
| Level 0 | Physical process | Sensors, actuators |
| Level 1 | Basic control | PLCs, DCS controllers |
| Level 2 | Area supervisory control | SCADA, HMI |
| Level 3 | Site operations | MES |
| Level 4 | Business planning/logistics | ERP |

- **Key Points**
  - This hierarchical model directly informs network segmentation and security zone design (see IEC 62443), since each level has distinct real-time requirements, protocol needs, and trust boundaries
  - Increasingly, Industry 4.0 architectures introduce controlled, selective communication paths that cross levels directly (e.g., Level 0/1 sensor data streamed directly to a Level 4 cloud analytics platform), which requires deliberate security and architecture review since it departs from the traditional strict hierarchical data flow the Purdue Model originally assumed

### Cyber-Physical Partitioning Decisions

```mermaid
flowchart LR
    A[Function to Implement] --> B{Timing Criticality?}
    B -->|Hard Real-Time, Low Latency| C[Implement at Edge/Local Controller]
    B -->|Soft Real-Time, Analytics-Oriented| D[Implement at Fog/Gateway Layer]
    B -->|Non-Real-Time, Compute-Intensive| E[Implement at Cloud Layer]
    C --> F[Local PLC / Embedded Controller]
    D --> G[Edge Gateway / On-Premise Server]
    E --> H[Cloud Platform]
```

- **Key Points**
  - Edge/local placement minimizes latency and network dependency but constrains available compute resources and complicates centralized software updates
  - Cloud placement provides scalable compute and centralized management but introduces network latency and availability dependency, generally unsuitable for hard real-time control loops
  - Fog/edge computing architectures (intermediate processing layer between field devices and cloud) are commonly used to balance these tradeoffs, performing time-sensitive aggregation/filtering locally while forwarding non-time-critical data to cloud analytics
  - This partitioning decision should be revisited as network reliability, compute cost, and edge hardware capability evolve, since an appropriate partitioning at initial design time may become suboptimal as constraints change

### Timing and Real-Time Analysis

- **Key Points**
  - Worst-Case Execution Time (WCET) analysis estimates the maximum possible execution time of a computational task, forming the basis for schedulability analysis in real-time systems
  - Schedulability analysis (e.g., Rate Monotonic Analysis for fixed-priority scheduling) verifies that all tasks can meet their deadlines given the processor's available capacity and task periodicity, and is a standard technique in real-time embedded systems design
  - Network-induced latency and jitter must be included in end-to-end timing analysis for distributed CPS, not just individual node computation time, since a control loop distributed across multiple networked nodes has its timing budget consumed by both computation and communication delay

A simplified schedulability condition for a set of $n$ periodic tasks under Rate Monotonic scheduling (sufficient but not necessary condition):

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \leq n(2^{1/n} - 1)$$

where $C_i$ is the worst-case execution time of task $i$ and $T_i$ is its period.

[Unverified]: this bound is a sufficient (conservative) condition; systems exceeding it may still be schedulable under exact analysis techniques, and this simplified formula does not account for factors like context-switch overhead or blocking time from shared resources.

### Safety and Fault-Tolerance Architecture

- **Key Points**
  - Redundancy strategies (hardware redundancy, software diversity, N-version programming) should be selected based on the specific failure modes being mitigated, since different redundancy approaches protect against different fault categories (e.g., hardware redundancy does not protect against a systematic design fault present in all redundant copies)
  - Fail-safe versus fail-operational design philosophy must be an explicit architectural decision per subsystem: some subsystems should default to a safe stopped state on fault (fail-safe), while others (e.g., certain continuous chemical processes) may require continued safe operation despite a fault (fail-operational) because an uncontrolled stop itself creates hazard
  - IEC 61508 (functional safety) and domain-specific derivatives (ISO 26262 for automotive, IEC 62061 for machinery) provide structured methodologies for determining required safety integrity levels and corresponding architectural redundancy/diagnostic coverage requirements

### Communication Architecture Design

- **Key Points**
  - Protocol selection (OPC UA, MQTT, Modbus, Time-Sensitive Networking/TSN-based Ethernet) should be driven by the timing and determinism requirements identified during real-time analysis, not selected independently as a purely IT-driven decision
  - Time-Sensitive Networking (TSN) extensions to standard Ethernet are increasingly used where deterministic, low-jitter communication is required over a shared network infrastructure, allowing convergence of formerly separate OT and IT networks with quality-of-service guarantees for time-critical traffic
  - Network topology (star, ring, mesh) selection involves tradeoffs between cost, fault tolerance (ring topologies can support redundant paths), and latency characteristics appropriate to the specific facility layout and criticality requirements

### Model-Based Systems Engineering (MBSE) in CPS Design

```mermaid
flowchart TD
    A[System Requirements Model] --> B[Functional Architecture Model]
    B --> C[Physical Architecture Model]
    C --> D[Behavioral/Simulation Model]
    D --> E[Verification Against Requirements]
    E -->|Traceability Maintained| A
    E --> F[Generate Documentation/Specifications]
```

- **Key Points**
  - MBSE approaches (using formal modeling languages such as SysML) maintain explicit, traceable links between requirements, architecture, and behavior models, reducing the risk of undocumented drift between design intent and implementation compared to document-based systems engineering
  - Simulation of the architectural model before physical implementation (co-simulation of cyber and physical components together) allows early detection of timing, stability, or interface issues at substantially lower cost than discovering them during physical integration
  - [Inference] The adoption maturity of full MBSE workflows varies considerably across organizations and industries; smaller-scale CPS projects may use lighter-weight modeling practices without full MBSE tooling investment, and the appropriate level of formality is generally scaled to system criticality and complexity

### Verification and Validation Strategy

- **Key Points**
  - Verification and validation planning should begin during architecture design, not after implementation, since architectural decisions (partitioning, redundancy strategy, timing budgets) directly determine what is practically verifiable and how
  - Hardware-in-the-Loop (HIL) simulation, testing control software against a real-time simulated physical plant model, is standard practice for validating CPS control logic before commissioning on actual physical equipment
  - Digital twin models developed during architecture design can be reused for ongoing validation and monitoring post-deployment, extending their value beyond the initial design phase

### Practical Implementation Considerations

- **Key Points**
  - Cross-disciplinary architecture review (mechanical, electrical, controls, software, safety, and cybersecurity stakeholders reviewing the same architecture artifacts together) reduces the risk of interface assumptions that are individually reasonable within one discipline but incompatible across disciplines
  - Architecture decisions should be documented with explicit rationale (not just the resulting design), since CPS systems typically have long operational lifespans and future maintainers/upgraders need to understand why specific tradeoffs were made, not only what was decided
  - Legacy system integration constraints (existing brownfield equipment with fixed protocols/interfaces) frequently limit the achievable architecture more than greenfield design theory suggests, and architecture methodology should explicitly account for integration constraints rather than assuming an unconstrained design space

### Conclusion

CPS system architecture design methodology requires treating cyber and physical domains as tightly coupled rather than separable concerns, with timing correctness, safety, and cross-domain fault propagation as first-class architectural considerations from the outset. Reference models such as RAMI 4.0, the NIST CPS Framework, and the Purdue/ISA-95 hierarchy provide structured vocabularies and organizing principles, while real-time schedulability analysis, redundancy strategy selection, and Model-Based Systems Engineering practices provide the technical rigor needed to translate architectural decisions into verifiable, safe implementations. Effective methodology integrates cross-disciplinary review and explicit rationale documentation throughout the process, rather than treating architecture as a document produced once and handed off to implementation.

**Related Topics**

- RAMI 4.0 layer, hierarchy, and life-cycle axis details
- Real-time scheduling theory (Rate Monotonic, Earliest Deadline First)
- Time-Sensitive Networking (TSN) standards and implementation
- IEC 61508 functional safety integrity level determination
- Model-Based Systems Engineering (MBSE) and SysML modeling practices
- Hardware-in-the-Loop (HIL) simulation methodology