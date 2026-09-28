## Functional vs Physical Architecture


### Definition and Distinction

Functional architecture and physical architecture are two complementary but distinct views of a system produced during the architecture design phase of the Systems Engineering V-model, sitting between requirements decomposition and detailed component design. The **functional architecture** describes what the system does — the set of functions, their inputs/outputs, and the logical flow of data, energy, and material between them — independent of how those functions are physically implemented. The **physical architecture** describes what the system is — the actual components, subsystems, and hardware/software elements, and how they are physically arranged and interconnected. Maintaining these as separate, explicitly related views is a core systems architecture discipline because it delays commitment to specific implementation technologies until the functional behavior is well understood, widening the design trade space.

**Key Points**

- Functional architecture answers **"what must happen"**; physical architecture answers **"what performs it and how."**
- A single function can be allocated to one or multiple physical components; conversely, a single physical component can implement multiple functions.
- The mapping between functional and physical architecture is called **functional allocation**, and is itself a first-class design artifact requiring traceability.
- Separating the two views prevents **premature design commitment**, allowing architects to explore alternative physical implementations of the same required functionality.

### Functional Architecture

A functional architecture is typically represented as a hierarchical decomposition of functions connected by functional flows (data, energy, material, or control signals), independent of implementation technology.

**Example**

For a robotic pick-and-place system, functional decomposition might include: *Sense Object Pose* → *Plan Grasp* → *Compute Trajectory* → *Actuate Gripper* → *Actuate Arm Joints* → *Verify Grasp Success*. At this stage, no commitment has been made to whether "Sense Object Pose" is performed by a stereo camera, a structured-light sensor, or a LiDAR — only that the function must exist and must produce a pose estimate within specified accuracy and latency bounds.

```mermaid
flowchart LR
    F1["Sense Object Pose"] -->|pose estimate| F2["Plan Grasp"]
    F2 -->|grasp pose| F3["Compute Trajectory"]
    F3 -->|joint trajectory| F4["Actuate Arm Joints"]
    F3 -->|gripper command| F5["Actuate Gripper"]
    F4 --> F6["Verify Grasp Success"]
    F5 --> F6
    F6 -->|status| F2
```

Functional Flow Block Diagrams (FFBDs) and IDEF0 (Integration Definition for Function Modeling) diagrams are standard notations for capturing functional architecture, and in MBSE practice this is represented as SysML activity diagrams or SysML internal block diagrams using flow ports rather than physical ports.

### Physical Architecture

The physical architecture assigns each function (or group of functions) to a specific physical component, subsystem, or software module, and defines the physical interfaces (mechanical, electrical, data) between them, consistent with the interface discipline established at each hierarchy boundary.

**Example**

Continuing the pick-and-place example, the physical architecture might allocate: *Sense Object Pose* → an Intel RealSense stereo depth camera mounted on the end effector; *Plan Grasp* and *Compute Trajectory* → software modules running on an embedded compute unit (e.g., an NVIDIA Jetson SoC); *Actuate Arm Joints* → six servo-driven joint modules with integrated encoders; *Actuate Gripper* → a pneumatic parallel gripper with a solenoid valve.

```mermaid
flowchart LR
    P1["Stereo Depth Camera<br/>(end-effector mounted)"] -->|USB3/Ethernet| P2["Embedded Compute Unit<br/>(Jetson SoC)"]
    P2 -->|EtherCAT| P3["Joint Servo Modules (x6)"]
    P2 -->|digital I/O| P4["Pneumatic Gripper<br/>+ Solenoid Valve"]
    P3 -->|encoder feedback| P2
    P4 -->|pressure sensor| P2
```

### Functional Allocation

Functional allocation is the explicit mapping between functions in the functional architecture and elements in the physical architecture. This mapping is rarely one-to-one, and analyzing its structure is a key architecture trade-off activity.

$$A: F \rightarrow \mathcal{P}(P)$$

Where $F$ is the set of functions, $P$ is the set of physical components, and $A$ maps each function to a subset of physical components that jointly realize it (allowing many-to-many allocation). The inverse mapping $A^{-1}(p)$ identifies all functions realized by a given physical component $p$, which is essential for impact analysis when a component is changed or removed.

```mermaid
flowchart TD
    subgraph Functional["Functional Architecture"]
        FA["Sense Object Pose"]
        FB["Verify Grasp Success"]
        FC["Compute Trajectory"]
    end
    subgraph Physical["Physical Architecture"]
        PA["Stereo Depth Camera"]
        PB["Embedded Compute Unit"]
    end

    FA -->|allocated to| PA
    FB -->|allocated to| PA
    FA -->|allocated to| PB
    FC -->|allocated to| PB
```

In this illustration, the *Sense Object Pose* function is allocated to both the camera (raw sensing) and the compute unit (pose estimation processing), while the compute unit alone realizes two distinct functions — a common many-to-many pattern in embedded robotics systems, and a case where the RTM-style traceability discipline from requirements engineering extends naturally into allocation traceability.

### Comparison Table

| Aspect | Functional Architecture | Physical Architecture |
| --- | --- | --- |
| Answers | What must the system do? | What performs it and how? |
| Representation | Functions, flows, data/energy/material | Components, subsystems, hardware/software |
| Notation | FFBD, IDEF0, SysML activity/IBD (flow ports) | SysML block definition diagram, physical schematics, CAD |
| Stability | Relatively stable across technology changes | Changes as implementation technology evolves |
| Verification focus | Functional correctness, behavioral completeness | Physical interface compliance, manufacturability |
| Typical artifact | Functional flow diagram, N² diagram of functions | Physical block diagram, interconnect/wiring diagram |

### Why Separate the Two Views

- **Design space exploration**: keeping functions technology-agnostic allows multiple candidate physical architectures (e.g., centralized single-SoC compute versus distributed multi-MCU compute) to be evaluated against the same functional baseline before committing.
- **Reuse and modularity**: a stable functional architecture can be re-allocated to a new physical architecture as technology evolves (e.g., migrating from a wired EtherCAT joint bus to a wireless alternative) without re-deriving the underlying functional requirements.
- **Early verification**: functional architecture can be verified through simulation or analysis (e.g., a functional/behavioral model executed in a simulation environment) before physical hardware exists, shifting defect discovery earlier in the V-model's left leg.
- **Clearer trade studies**: allocation decisions become explicit, auditable trade studies (e.g., "should *Compute Trajectory* be allocated to a centralized GPU or a distributed set of joint-local microcontrollers?") rather than implicit assumptions baked into a single combined diagram.

### Relationship to the Hierarchy of Systems and V-model

Functional and physical architectures are developed in parallel during the System Architecture / Subsystem Requirements stage of the V-model's left leg, following the same hierarchy of systems levels: a functional architecture exists at the system level and is decomposed into subsystem-level functional architectures, each allocated to a corresponding physical subsystem architecture, continuing recursively down to the component level. The physical architecture at each level becomes the input to the paired right-leg integration and verification activity at that same hierarchy level.

### Common Pitfalls

- **Premature physical commitment**: skipping functional architecture entirely and designing physical architecture directly from stakeholder needs, which locks in implementation choices before the required behavior is fully understood and limits later design trade-offs.
- **Allocation ambiguity**: leaving the mapping between functions and physical components implicit or undocumented, making it difficult to perform impact analysis when a physical component changes.
- **Function/component conflation**: naming physical components using functional language (or vice versa) in architecture diagrams, which obscures the distinction and undermines the value of maintaining separate views.
- **Unbalanced allocation**: allocating too many unrelated functions to a single physical component without justification, increasing that component's criticality and creating a single point of failure not evident from the functional view alone. [Inference: the failure-mode implications of concentrated allocation are a standard concern in systems architecture practice, though the specific risk magnitude depends on the criticality of the functions involved.]

**Next Steps**

- Trade study methodology and architecture decision records
- SysML activity diagrams and internal block diagrams (IBD) for functional/physical modeling
- N² diagrams applied to functional interaction analysis
- Functional Flow Block Diagrams (FFBD) and IDEF0 notation
- Modularity, coupling, and cohesion in physical architecture design
- Technology readiness levels (TRL) and their influence on allocation decisions
- Simulation-based verification of functional architecture prior to hardware availability