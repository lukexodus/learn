## Autonomy Stack Reference Models


### Overview

An autonomy stack is the complete set of software (and supporting compute, middleware, and data infrastructure) that turns sensor data into vehicle or robot actions. An autonomy stack reference model is an abstract, vendor-neutral description of how that stack is partitioned into functional layers, what each layer consumes and produces, and how layers exchange data and commands. Such models serve as a shared vocabulary for design reviews, interface standardization, safety analysis, and benchmarking.

Reference models in this area fall into several families:

- **Functional pipeline models**: sense, perceive, localize, plan, control, actuate (the "sense-plan-act" lineage, generalized for modern robots and vehicles).
- **Hierarchical/echelon models**: multi-rate decompositions such as the NIST RCS lineage (4D/RCS), where identical nodes recur at each level.
- **Layered software-platform models**: for example, the Robot Operating System (ROS/ROS 2) graph of nodes, topics, services, and actions, and the AUTOSAR Adaptive Platform for automotive.
- **Taxonomy and standards models**: the SAE J3016 driving-automation levels, the SAE J3131 reference architecture for automated driving systems, and ISO 26262 / ISO 21448 (SOTIF) / UL 4600 safety frameworks, which constrain architecture rather than prescribe algorithms. Exact clause content and revision status should be verified against the current standard.

**Key Points**

- A reference model is a structural guide, not an implementation; it must be tailored to the platform, mission, and safety case.
- Most models agree on the same core functions but differ on where the boundaries sit, whether perception and planning are separated or learned end-to-end, and how safety monitoring is placed.
- Time scaling (planning horizon versus update rate) is the most reusable organizing principle across models.

---

### Canonical Functional Layers

The following decomposition is a synthesis of common practice. Layer names vary by source.

| Layer | Purpose | Typical inputs | Typical outputs | Representative rate |
| --- | --- | --- | --- | --- |
| Hardware abstraction / drivers | Uniform access to sensors and actuators | Raw device data | Timestamped sensor messages | Device dependent |
| Perception | Detect, classify, and track entities; estimate free space | Camera, lidar, radar, IMU, GNSS | Object lists, occupancy/semantic maps | 10 to 100 Hz |
| Localization and state estimation | Estimate pose and velocity in a map or odometric frame | Sensors, map, prior pose | Pose, twist, covariance | 50 to 1000 Hz |
| World model / mapping | Maintain fused, persistent representation of environment | Perception, localization, prior maps | Local and global maps, entity states | 1 to 20 Hz |
| Prediction | Forecast behavior of dynamic agents | Tracked objects, map context | Multi-modal trajectories with probabilities | 5 to 20 Hz |
| Mission / route planning | Choose global route or task sequence | Goal, world model | Route or task plan | 0.1 to 1 Hz |
| Behavior planning | Select tactical behavior (follow, yield, overtake, grasp strategy) | Route, predictions, rules | Behavior decision, constraints | 1 to 10 Hz |
| Motion planning | Generate feasible, collision-free trajectory | Behavior, map, predictions | Time-parameterized trajectory | 5 to 50 Hz |
| Control | Track trajectory using vehicle/robot dynamics | Trajectory, state estimate | Actuator commands | 50 to 1000 Hz |
| Safety and monitoring | Detect faults, enforce limits, trigger fallback | Health data, all layer outputs | Overrides, minimal-risk maneuvers | Continuous |
| Supervision / HMI / fleet | Operator interface, logging, remote assistance | Status, telemetry | Goals, overrides | Event driven |

The rates above are representative ranges, not requirements; actual values depend on platform dynamics and sensor hardware.

---

### Reference Model Families

#### 1. Sense-Plan-Act Pipeline

The simplest reference model is a serial pipeline: sensing produces a world estimate, planning produces a plan, and acting executes it.

- **Strengths**: easy to reason about, straightforward interface definitions, direct mapping to modular teams.
- **Weaknesses**: cumulative latency, brittleness when an upstream module errs, limited reactivity unless lower layers implement reflexes.

Modern stacks retain the pipeline shape but add parallel paths (for example, a fast emergency-braking path that bypasses planning).

#### 2. Hierarchical Multi-Rate Model (RCS-style)

Hierarchical models such as 4D/RCS use a recurring node containing behavior generation, world modeling, sensory processing, and value judgment at each echelon. Each level has a bounded planning horizon and spatial resolution, and adjacent levels differ by roughly a constant ratio. This maps well onto the mission, behavior, motion, and control split in the table above.

- **Strengths**: explicit time scaling, uniform structure, clear command/status flow, natural human command insertion points.
- **Weaknesses**: heavy modeling effort, and strict layering can propagate disturbances slowly unless lower levels hold local reflexes.

#### 3. Three-Layer (Deliberation, Sequencing, Skills)

A widely used abstraction that groups the stack into a deliberative planner, a sequencer or executive, and a reactive skill layer. Most autonomy stacks can be mapped onto it: mission/route planning is deliberation, behavior planning and task execution is sequencing, and motion planning and control are skills.

#### 4. Publish/Subscribe Component Graph (ROS 2 style)

Rather than fixed layers, the stack is a graph of components communicating over typed channels:

- **Topics**: many-to-many streaming data.
- **Services**: request/response.
- **Actions**: long-running goals with feedback and cancellation.
- **Parameters and lifecycle**: configuration and managed node states.

ROS 2 uses a Data Distribution Service (DDS)-based middleware layer with configurable Quality of Service (QoS) policies such as reliability, durability, and deadline. Specific middleware implementations and default QoS values vary by distribution and vendor.

#### 5. Service-Oriented Automotive Platform (AUTOSAR Adaptive style)

Automotive stacks separate a deterministic classic platform (safety-critical, microcontroller-based control) from a service-oriented adaptive platform (high-performance compute for perception and planning), connected by defined communication mechanisms. This mixed-criticality partition is an architectural pattern independent of any single vendor.

#### 6. End-to-End Learned Models

Some stacks replace part or all of the perception-to-planning chain with a learned network that maps sensor input to trajectories or controls. In practice, hybrid designs are common: learned components inside a modular skeleton, wrapped by a rule-based safety monitor. The reference-model implication is that interface boundaries become less inspectable, so runtime monitoring and validation placement matter more. [Inference: hybrid designs remain more common in safety-critical deployment than fully end-to-end designs; this varies by program.]

---

### Cross-Cutting Concerns

#### Time and Synchronization

All layers rely on consistent timestamps. Sensor fusion requires hardware or protocol-level time sync (for example, PTP-style synchronization), and every message should carry a timestamp and coordinate frame identifier.

#### Coordinate Frames

A reference model should define standard frames and their transforms, for example sensor, body, odometry (continuous, drifting), and map (globally consistent, may jump) frames. A transform tree provides the mechanism to relate them.

$${}^{map}T_{sensor} = {}^{map}T_{odom} \cdot {}^{odom}T_{base} \cdot {}^{base}T_{sensor}$$

#### Safety Architecture

Common patterns constraining the stack:

- **Safety monitor / supervisor**: an independent, simpler component that checks the primary stack's outputs against limits.
- **Redundancy**: duplicated sensing, compute, or actuation paths to tolerate single faults.
- **Fallback and minimal-risk condition**: a defined degraded mode, such as controlled stop, when the primary function cannot continue.
- **Runtime assurance (simplex-style)**: a verified simple controller can override an unverified complex one when a safety envelope is violated.

**Key Points**

- The safety monitor should have independent inputs and minimal dependence on the components it supervises.
- Behavior of these mechanisms depends on implementation and certification scope; the standards listed in the overview define processes, not specific designs.

#### Data and Interface Contracts

Each interface should specify message schema, units, frame, rate, latency budget, validity/confidence fields, and failure semantics (what a consumer does on stale or missing data).

#### Observability and Logging

Reference models typically include a record/replay path, telemetry, and diagnostic channels so that failures can be reproduced offline and regressions detected in simulation.

---

### Illustration: Generic Autonomy Stack

```mermaid
flowchart TB
    SENS["Sensors: camera, lidar, radar, IMU, GNSS"] --> DRV["Hardware Abstraction and Drivers"]
    DRV --> PER["Perception"]
    DRV --> LOC["Localization and State Estimation"]
    PER --> WM["World Model and Mapping"]
    LOC --> WM
    WM --> PRED["Prediction"]
    PRED --> BEH["Behavior Planning"]
    WM --> BEH
    MISSION["Mission and Route Planning"] --> BEH
    BEH --> MOT["Motion Planning"]
    WM --> MOT
    PRED --> MOT
    MOT --> CTRL["Control"]
    LOC --> CTRL
    CTRL --> ACT["Actuators"]
    SAFE["Safety Monitor and Fallback"]
    PER -.-> SAFE
    LOC -.-> SAFE
    MOT -.-> SAFE
    CTRL -.-> SAFE
    SAFE -- "override / minimal-risk maneuver" --> CTRL
    HMI["Supervision, HMI, Fleet, Logging"] <--> MISSION
    HMI <--> SAFE
```

---

### Mapping Existing Models onto a Common Stack

| Generic layer | 4D/RCS echelon | Three-layer | ROS 2 example component |
| --- | --- | --- | --- |
| Mission/route planning | Higher echelons | Deliberation | Navigation server, route planner |
| Behavior planning | Vehicle/subsystem | Sequencing | Behavior tree or state machine executor |
| Motion planning | Primitive | Skills | Local planner / trajectory generator |
| Control | Servo | Skills | Controller plugin, `ros2_control` |
| Perception, world model | Sensory processing plus world modeling at each level | Spans layers | Detection, tracking, costmap nodes |
| Safety | Value judgment and supervisory nodes | Cross-cutting | Safety controller, watchdog, lifecycle manager |

---

### Example: Interface Contract Specification

The following sketch shows an explicit, machine-checkable contract for one interface (trajectory from motion planning to control). Field names are illustrative.

```python
from dataclasses import dataclass
from typing import List

@dataclass(frozen=True)
class TrajectoryPoint:
    t_s: float        # time offset from header stamp, seconds
    x_m: float        # position in frame_id, meters
    y_m: float
    yaw_rad: float
    v_mps: float      # longitudinal speed
    kappa_1pm: float  # curvature

@dataclass(frozen=True)
class Trajectory:
    stamp_s: float          # generation time, synchronized clock
    frame_id: str           # e.g., "map" or "odom"
    valid_until_s: float    # consumer must stop trusting after this time
    points: List[TrajectoryPoint]

def is_usable(traj: Trajectory, now_s: float, max_age_s: float = 0.3) -> bool:
    """Consumer-side staleness and sanity check."""
    if now_s > traj.valid_until_s:
        return False
    if now_s - traj.stamp_s > max_age_s:
        return False
    if len(traj.points) < 2:
        return False
    return all(b.t_s > a.t_s for a, b in zip(traj.points, traj.points[1:]))
```

The staleness limit and validity fields make failure semantics explicit: a controller receiving an unusable trajectory can fall back to a defined behavior rather than track outdated data. Thresholds shown are placeholders and must be derived from the platform's latency budget.

---

### Latency Budget Analysis

End-to-end reaction latency is the sum of stage latencies along the critical path:

$$L_{total} = L_{sense} + L_{perception} + L_{planning} + L_{control} + L_{actuation}$$

A stopping-distance requirement then bounds acceptable latency. For a vehicle at speed $v$ with deceleration $a$:

$$d_{stop} = v \cdot L_{total} + \frac{v^2}{2a}$$

**Example**

At $v = 10\ \text{m/s}$, $a = 4\ \text{m/s}^2$, and $L_{total} = 0.3\ \text{s}$:

$$d_{stop} = 10 \cdot 0.3 + \frac{100}{8} = 3 + 12.5 = 15.5\ \text{m}$$

Each additional 100 ms of latency adds $v \cdot 0.1 = 1\ \text{m}$ of travel at this speed. This calculation assumes constant deceleration and ignores brake ramp-up and road conditions; real values vary.

---

### Evaluating a Reference Model

| Criterion | Question |
| --- | --- |
| Completeness | Does it cover perception through actuation plus safety and supervision? |
| Modularity | Can components be replaced without changing neighbors? |
| Timing clarity | Are rates, horizons, and latency budgets specified? |
| Safety fit | Can independent monitoring and fallback be placed cleanly? |
| Verifiability | Can each interface be tested and simulated in isolation? |
| Portability | Does it depend on a specific vendor, middleware, or hardware? |
| Learnability | Can learned components be integrated with defined guardrails? |

---

### Design Guidance

1. **Start from the operational design domain (ODD).** Define where and under what conditions the system must operate before choosing layers.
2. **Fix time scales and latency budgets.** Allocate a budget per stage from the stopping or reaction requirement.
3. **Define frames, units, and timestamps globally.** Inconsistent conventions are a leading source of integration defects.
4. **Isolate the safety path.** Keep the monitor simple, independent, and able to override.
5. **Make interfaces explicit and versioned.** Include validity and confidence data, not only values.
6. **Design for replay and simulation.** Every interface should be recordable and injectable.
7. **Plan graceful degradation.** Define what each layer does when its inputs are degraded.

---

### Common Pitfalls

- Adopting a reference model's layer names without deriving rates and budgets for the actual platform.
- Letting the world model become unmanaged shared state with unclear ownership and update rules.
- Placing the safety monitor downstream of, and dependent on, the components it should supervise.
- Ignoring clock and frame consistency across sensors and compute nodes.
- Treating an end-to-end learned component as a black box without runtime monitors.
- Assuming middleware defaults (QoS, threading, transport) provide real-time guarantees without measurement. [Unverified: behavior varies by middleware, OS scheduling, and configuration.]

---

### Related Topics

- Three-Layer (3T) Architectures
- 4D/RCS, NASREM, and CLARAty
- Behavior Trees and Hierarchical State Machines
- ROS 2 Node Graph, DDS, and QoS
- AUTOSAR Adaptive Platform and Mixed-Criticality Design
- Runtime Assurance and Simplex Architectures
- SAE J3016 Levels and Operational Design Domains
- ISO 26262, ISO 21448 (SOTIF), and UL 4600 Safety Cases
- Sensor Fusion and Time Synchronization
- Simulation, Record/Replay, and Regression Testing for Autonomy