## Reference Architectures: 4D/RCS, NASREM and CLARAty


### Overview

Reference architectures for robot control are named, reusable blueprints that specify how sensing, world modeling, planning, and execution are partitioned, how the partitions communicate, and at what time scales each operates. They sit between abstract control paradigms (hierarchical, reactive, hybrid deliberative/reactive) and a concrete software implementation. Three influential examples are:

- **NASREM** (NASA/NBS Standard Reference Model for Telerobot Control System Architecture): a layered functional decomposition proposed in the mid-1980s for space telerobotics.
- **4D/RCS** (Four-Dimensional Real-time Control System): the evolution of the NIST RCS lineage, extended with 3D spatial perception (the "4D" being 3D space plus time) and applied to unmanned ground vehicles.
- **CLARAty** (Coupled Layer Architecture for Robotic Autonomy): a JPL architecture, developed from the early 2000s, that couples a declarative decision layer with a procedural functional layer and emphasizes reusable, object-oriented robotic software for planetary rovers.

**Key Points**

- NASREM and 4D/RCS share a common ancestry (the NIST RCS lineage) and a strict hierarchical, time-scaled decomposition.
- CLARAty departs from a pure vertical hierarchy by using two coupled layers with a granularity-based decomposition inside the functional layer.
- All three separate *what to do* (planning/decision) from *how to do it* (execution/control), but differ in where the boundary sits and how tightly coupled the layers are.
- Exact numeric parameters (cycle times, number of levels) vary between published versions and implementations; values below are representative and should be verified against the cited source for a given system.

---

### Design Concerns Addressed by Reference Architectures

| Concern | Question the architecture answers |
| --- | --- |
| Decomposition | How is the overall task divided among modules? |
| Time scaling | What planning horizon and update rate applies to each module? |
| Data flow | How do sensor data, world state, and commands move between modules? |
| Knowledge representation | Where is the world model, and who may read or write it? |
| Reuse and portability | How can modules be reused across robots and missions? |
| Autonomy vs. teleoperation | Where can a human operator inject commands or override? |

---

### NASREM

#### Background

NASREM was developed by NASA and the National Bureau of Standards (now NIST) in the 1980s, chiefly by James Albus, Harry McCain, and Ronald Lumia, to serve the Space Station program's telerobotics needs. It aimed to provide a standard functional model so that different subsystems and vendors could interoperate and so that autonomy could be raised incrementally from teleoperation toward autonomous operation.

#### Structure

NASREM is organized as a two-dimensional structure:

- **Vertical dimension**: a hierarchy of control levels. In the commonly cited form there are six levels, each with a characteristic planning horizon, spatial resolution, and cycle rate.
- **Horizontal dimension**: three parallel functional columns present at every level:
  - **Task Decomposition (TD)**: receives a goal from the level above and produces subgoals/commands for the level below.
  - **World Modeling (WM)**: maintains a knowledge base and estimates of world state, predicts sensory outcomes, and answers queries from TD and SP.
  - **Sensory Processing (SP)**: filters, correlates, and abstracts sensory data upward, comparing it with WM predictions.

A **Global Memory** (knowledge database) is shared by the modules, and an **Operator Interface** can access every level, which supports supervised autonomy and graceful degradation to manual control.

#### Representative Level Decomposition

The following level names follow common presentations of NASREM for a telerobot. Time scales are illustrative.

| Level | Typical name | Responsibility | Representative horizon |
| --- | --- | --- | --- |
| 6 | Mission | Overall mission objective | Hours or longer |
| 5 | Service Bay | Coordination of multiple task groups | Minutes to hours |
| 4 | Task | Task sequencing for a single object/tool | Minutes |
| 3 | Elemental Move (E-move) | Collision-free motion elements | Seconds |
| 2 | Primitive | Dynamic trajectory generation | Tenths of a second |
| 1 | Servo | Actuator servo control | Milliseconds |

**Example**

A telerobotic satellite servicing mission illustrates the flow:

1. Mission level receives "replace failed module."
2. Service Bay level partitions this into inspect, remove, insert, verify.
3. Task level sequences the "remove" job into unbolt, withdraw.
4. E-move level plans collision-free arm motions.
5. Primitive level computes smooth joint trajectories.
6. Servo level closes joint control loops.

SP nodes at each level compress raw data (for example, pixels to edges to object pose to scene state) and feed WM, which supplies predictions used for tracking and error detection.

#### Strengths and Limitations

**Key Points**

- Strengths: clear separation of concerns, well-defined interfaces, natural insertion points for operator input, and explicit predict-and-compare sensory processing.
- Limitations: rigid vertical layering can add latency to reactive behaviors, and the reference model does not by itself prescribe an implementation, so interoperability depends on additional interface standardization.

---

### 4D/RCS

#### Background

RCS originated at NIST and evolved through several generations, with NASREM as one instance. 4D/RCS is the version developed for the Army Research Laboratory's Demo III unmanned ground vehicle program and later for the Future Combat Systems-era autonomous mobility work. The "4D" refers to integrating 3D geometry with time in the world model, so that perception and planning reason about dynamic, spatiotemporal scenes.

#### The RCS Node

The fundamental building block is the **RCS node**, which is replicated at every level and every branch of the hierarchy. A node contains:

- **Behavior Generation (BG)**: planning, plan selection, and execution. It typically comprises a Job Assigner, Schedulers, Plan Selectors, and Executors.
- **World Modeling (WM)**: a knowledge database, simulation and prediction, and a value-judgment interface. It answers "what if" queries from BG and keeps the knowledge database consistent with perception.
- **Sensory Processing (SP)**: filtering, detection, grouping, and classification, comparing observed data with WM predictions.
- **Value Judgment (VJ)**: assigns cost/benefit and importance to entities, events, and candidate plans.

Each node receives commands from a supervisor node above, issues commands to subordinate nodes below, and shares status and knowledge with peers. Nodes at the same level and under the same supervisor form a **Unit**; the group of nodes at one level forms a **Echelon/Level**.

#### Hierarchical Organization

4D/RCS organizes nodes by echelon, mirroring military command structure. A representative decomposition for an autonomous ground vehicle:

| Echelon | Scope | Representative planning horizon | Representative output |
| --- | --- | --- | --- |
| Section/Platoon level | Multi-vehicle coordination | Tens of minutes | Tasks to individual vehicles |
| Vehicle | Whole-vehicle route and behavior | Minutes | Route segments, behavior selection |
| Subsystem | Mobility, communications, mission package | Tens of seconds | Path plans per subsystem |
| Primitive | Trajectory segments | Seconds | Short-horizon trajectories |
| Servo | Actuator control | Fractions of a second to milliseconds | Actuator commands |

The number of levels and their names are application-dependent; the published Demo III and later descriptions use different level counts, so treat the table as representative rather than canonical.

A defining property is a **roughly constant ratio of planning horizon and spatial resolution between adjacent levels** (often described as about an order of magnitude), so that each level reasons about a bounded amount of detail.

#### World Model and Perception

The world model in 4D/RCS is layered by resolution. Each level holds:

- **Maps** at the appropriate range and resolution (for example, coarse road networks at higher levels and fine obstacle grids at lower levels).
- **Entity frames**: symbolic descriptions of objects and agents, with attributes, state, and relationships.
- **Event and state history**, enabling prediction.

Sensory processing implements a bottom-up flow of increasingly abstract perceptual results and a top-down flow of expectations (attention, priors) from the world model, which improves segmentation and classification.

#### Plan Execution Loop

Within each node, BG operates in a repeating cycle:

1. Receive a commanded task and goal from the supervisor.
2. Generate candidate plans for the current horizon.
3. Use WM to simulate outcomes; VJ scores each.
4. Select a plan and issue subtasks to subordinates.
5. Monitor feedback from SP/WM; replan if deviations exceed thresholds.

**Example**

For an off-road traversal, the vehicle-level node selects a route toward a waypoint. The subsystem node for mobility plans a path avoiding mapped obstacles. The primitive-level node produces a dynamically feasible trajectory that respects speed and steering limits. The servo level tracks it. When perception at a lower level detects an unexpected obstacle, the fast lower-level loop adjusts locally, while the status change propagates upward and may trigger a replan at a higher level.

#### Illustration

The following diagram shows the recurring node structure and inter-level command/status flow.

```mermaid
flowchart TB
    subgraph L3["Higher Level Node"]
        BG3["Behavior Generation"]
        WM3["World Modeling"]
        SP3["Sensory Processing"]
        VJ3["Value Judgment"]
        SP3 --> WM3
        WM3 <--> BG3
        VJ3 <--> WM3
    end
    subgraph L2["Middle Level Node"]
        BG2["Behavior Generation"]
        WM2["World Modeling"]
        SP2["Sensory Processing"]
        VJ2["Value Judgment"]
        SP2 --> WM2
        WM2 <--> BG2
        VJ2 <--> WM2
    end
    subgraph L1["Lower Level Node"]
        BG1["Behavior Generation"]
        WM1["World Modeling"]
        SP1["Sensory Processing"]
        VJ1["Value Judgment"]
        SP1 --> WM1
        WM1 <--> BG1
        VJ1 <--> WM1
    end
    BG3 -- "commands" --> BG2
    BG2 -- "commands" --> BG1
    BG2 -- "status" --> BG3
    BG1 -- "status" --> BG2
    SP1 -- "abstracted percepts" --> SP2
    SP2 -- "abstracted percepts" --> SP3
    WM3 -- "expectations" --> WM2
    WM2 -- "expectations" --> WM1
    BG1 --> ACT["Actuators"]
    SENS["Sensors"] --> SP1
```

#### Implementation Notes

NIST developed the **RCS Library** and an associated **Neutral Message Language (NML)** for inter-module communication, along with the RCS Design Methodology, which guides analysis of task knowledge into node definitions. NML provides buffered, typed message passing, often via shared memory locally and network transports remotely. The RCS lineage also underlies the open-source **EMC/LinuxCNC** motion controller, which reuses the hierarchical task/motion/servo separation.

**Key Points**

- Uniform node structure supports systematic decomposition and scaling from single vehicles to multi-agent teams.
- Explicit value judgment and simulation-based plan evaluation distinguish it from purely reactive schemes.
- The design process (task analysis to node specification) is as much a part of 4D/RCS as the runtime structure.
- Complexity and engineering effort to populate the knowledge base are significant practical costs.

---

### CLARAty

#### Background

CLARAty was developed at NASA's Jet Propulsion Laboratory, with contributions from partners including NASA Ames, Carnegie Mellon University, and the University of Minnesota, among others. Its motivation was practical: planetary rover research produced many capable but incompatible algorithms and platforms, and integrating or reusing them was costly. CLARAty targets **reuse, interoperability, and integration** of robotic capabilities across different rovers, manipulators, and research groups. It was demonstrated on multiple JPL rover testbeds and has been associated with research rovers rather than being the flight software architecture of missions such as the Mars Exploration Rovers [Inference: flight software used separate mission-specific implementations].

#### Two Coupled Layers

CLARAty divides the system into two layers that share a common representation of the robot and its state:

- **Decision Layer**: declarative, goal-oriented. It reasons globally about resources, time, and constraints. It combines planning and scheduling with execution, and works with a model of activities, resources, and constraints. Its planner and executor are designed so that plans are repaired or regenerated when circumstances change (for example, in JPL's implementations, the CASPER continuous-planning system and the TDL/executive family have been used).
- **Functional Layer**: procedural, object-oriented. It provides the hierarchy of robotic capabilities (locomotion, manipulation, perception, navigation, estimation, and so on) as reusable, adaptable modules.

The two layers are **coupled** rather than strictly stacked: the decision layer may query the functional layer for predicted resource usage, feasibility, and state, and may command it at any granularity level, rather than only at the top or bottom.

#### Granularity Hierarchy in the Functional Layer

Within the functional layer, capabilities are organized by **granularity**, from low-level primitives to high-level behaviors, using object-oriented abstraction:

| Granularity | Content | Examples |
| --- | --- | --- |
| Fine | Hardware abstraction and device drivers | Motor controllers, encoders, cameras |
| Intermediate | Generic algorithms and subsystem controllers | Kinematics, trajectory generation, stereo vision, visual odometry |
| Coarse | Integrated capabilities and behaviors | Navigator, Locomotor, Mobility/Manipulation coordinators |

The decision layer can issue a command at coarse granularity (for example, "drive to location") and let the functional layer expand it, or command finer-grained actions when tight control is needed. Each level exposes state and predicted-cost queries so the decision layer can reason about resources such as energy and time.

#### Reuse Mechanisms

CLARAty stresses software engineering practices that support reuse:

- **Abstract base classes** for generic robot components (for example, motors, vehicles, arms, cameras) with platform-specific subclasses.
- **Separation of generic algorithms from hardware-specific code**, so a navigation algorithm can run on different rovers by binding to different hardware abstractions.
- **Adaptable interfaces** and the use of design patterns to reduce coupling.
- **Multiple levels of access** so an application may use high-level behaviors or drop to lower-level control.

**Example**

Consider a rover asked to reach a science target:

1. The decision layer's planner schedules "traverse to target," "acquire image," and "downlink," subject to energy and time-window constraints.
2. For "traverse," the decision layer queries the functional layer's Navigator for predicted energy and duration.
3. The Navigator uses stereo perception and a local map to select a path, delegating to the Locomotor, which commands motor controllers through hardware-abstraction classes.
4. If the Navigator reports a blockage, the executive updates the state and the planner repairs the schedule.

#### Illustration

```mermaid
flowchart TB
    subgraph DL["Decision Layer (declarative)"]
        PLAN["Planner / Scheduler"]
        EXEC["Executive"]
        GM["Global Model: goals, resources, constraints"]
        PLAN <--> GM
        EXEC <--> GM
        PLAN --> EXEC
    end
    subgraph FL["Functional Layer (procedural, object-oriented)"]
        COARSE["Coarse: Navigator, Manipulation Coordinator"]
        MID["Intermediate: Kinematics, Stereo, Estimation"]
        FINE["Fine: Hardware Abstraction and Drivers"]
        COARSE --> MID --> FINE
    end
    EXEC -- "commands at any granularity" --> COARSE
    EXEC -- "commands at any granularity" --> MID
    COARSE -- "state, predictions, resource estimates" --> GM
    MID -- "state, predictions" --> GM
    FINE --> HW["Sensors and Actuators"]
```

**Key Points**

- Coupling of a declarative layer with a procedural layer lets global resource-aware planning coexist with modular low-level control.
- Granularity-based access avoids forcing every command through every level.
- The primary emphasis is software reuse and integration across platforms, which is less prominent in NASREM and 4D/RCS.

---

### Comparative Analysis

| Aspect | NASREM | 4D/RCS | CLARAty |
| --- | --- | --- | --- |
| Origin | NASA/NBS, 1980s | NIST, late 1990s onward | NASA JPL and partners, 2000s |
| Primary domain | Space telerobotics | Unmanned ground vehicles, manufacturing | Planetary rovers and research platforms |
| Decomposition | Vertical levels with TD/WM/SP columns | Uniform RCS nodes in echelons | Two coupled layers plus granularity hierarchy |
| Planning locus | Task Decomposition at each level | Behavior Generation at each node | Centralized decision layer with global model |
| World model | Per-level WM with global memory | Per-level WM with maps and entity frames | Shared model accessed by both layers |
| Value judgment | Implicit | Explicit VJ module | Resource and constraint reasoning |
| Reuse emphasis | Standard interfaces | Design methodology, RCS Library | Object-oriented class hierarchies |
| Human role | Operator interface at all levels | Command interface at echelon levels | Command and plan-level interaction |

#### Architectural Trade-offs

- **Reactivity vs. structure**: Strict hierarchies (NASREM, 4D/RCS) provide clear structure but can be slow to propagate high-level responses to disturbances unless lower levels contain adequate local reflexes. CLARAty's ability to command at any granularity mitigates this.
- **Uniformity vs. specialization**: 4D/RCS's identical node structure aids design consistency but may impose overhead where a level does not need every module.
- **Global optimization vs. modularity**: CLARAty's centralized planner can reason about global resources, while RCS-style architectures distribute planning across levels, each with bounded horizons.
- **Engineering cost**: All three require substantial modeling effort; the reported benefit depends on the application, and quantitative comparisons across architectures are rarely standardized [Unverified].

#### Relationship to Control Paradigms

- All three are **hybrid deliberative/reactive** in spirit, but implement it differently: multi-rate hierarchy (NASREM, 4D/RCS) versus layered declarative/procedural coupling (CLARAty).
- Each can be viewed as an instance of a **three-layer architecture** (deliberation, sequencing, skills) with different partitioning and interfaces.

---

### Design Guidance

1. **Identify time scales first.** Enumerate planning horizons and required update rates, then map them to levels or granularities.
2. **Define interfaces before internals.** Specify command, status, and query message types between levels or layers.
3. **Place the world model deliberately.** Decide which entities and maps live at which resolution, and who is permitted to write to them.
4. **Preserve fast local loops.** Ensure safety-critical and high-rate control does not depend on upper-level round trips.
5. **Plan for operator intervention.** Provide defined points where a human can override, supply goals, or inspect state.
6. **Design for replanning.** Define triggers, such as deviations from predicted state or resource shortfalls, that cause plan repair.

**Example: Minimal RCS-style node interface (Python sketch)**

```python
from dataclasses import dataclass, field
from typing import Any, Dict, List

@dataclass
class Command:
    task: str
    goal: Dict[str, Any]
    deadline_s: float

@dataclass
class Status:
    task: str
    state: str          # "pending" | "executing" | "done" | "failed"
    progress: float

class RCSNode:
    def __init__(self, level: str, subordinates: List["RCSNode"]):
        self.level = level
        self.subordinates = subordinates
        self.world_model: Dict[str, Any] = {}

    def sensory_processing(self, raw: Dict[str, Any]) -> Dict[str, Any]:
        # Filter/abstract raw input into entities for the world model
        return {k: v for k, v in raw.items() if v is not None}

    def update_world_model(self, percepts: Dict[str, Any]) -> None:
        self.world_model.update(percepts)

    def behavior_generation(self, cmd: Command) -> List[Command]:
        # Decompose command into subordinate commands (placeholder logic)
        return [Command(f"{cmd.task}/step{i}", cmd.goal, cmd.deadline_s / 2)
                for i in range(2)]

    def step(self, cmd: Command, raw: Dict[str, Any]) -> Status:
        self.update_world_model(self.sensory_processing(raw))
        subcmds = self.behavior_generation(cmd)
        for sub, node in zip(subcmds, self.subordinates or [None] * len(subcmds)):
            if node:
                node.step(sub, raw)
        return Status(cmd.task, "executing", 0.0)
```

This sketch shows only the recurring node pattern (sensory processing, world model update, behavior generation, delegation); it omits value judgment, real planning, timing, and inter-process messaging, and actual implementations vary.

---

### Applications and Legacy

- **NASREM**: informed telerobotics standards thinking and served as a conceptual ancestor to later NIST work. Its adoption as a full implemented standard was limited [Inference].
- **4D/RCS**: applied to Army unmanned ground vehicle programs and other autonomy research; the RCS design methodology and NML have been used in manufacturing and machine-control contexts.
- **CLARAty**: used on JPL research rovers and as a framework for integrating contributed algorithms from several institutions; several of its ideas on layered reuse and integrated planning/execution influenced later NASA autonomy software.

---

### Common Pitfalls

- Treating a reference architecture as a complete implementation rather than a structural guide.
- Copying level counts and time scales without re-deriving them from the target task.
- Allowing the world model to become an unmanaged global state with unclear ownership.
- Over-centralizing planning so that latency or failure at the top stalls low-level safety behaviors.
- Underestimating the effort of building and maintaining the knowledge base and interfaces.

---

### Related Topics

- Three-Layer (3T) Architectures
- Subsumption and Behavior-Based Architectures
- Hybrid Deliberative/Reactive Architectures
- ROS and ROS 2 Node/Topic Architectures
- Task Planning and Executive Systems (CASPER, PLEXIL, TDL)
- World Modeling and Semantic Mapping
- Real-Time Middleware and Communication (DDS, NML)
- Human-Robot Supervisory Control
- Architecture Evaluation Metrics and Trade-off Analysis