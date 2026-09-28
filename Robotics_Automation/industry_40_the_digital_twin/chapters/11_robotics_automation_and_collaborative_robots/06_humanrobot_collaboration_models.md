## Human-Robot Collaboration Models

### Overview

Human-robot collaboration (HRC) models define the operational and spatial relationships between human workers and robotic systems sharing a task or workspace. Within Industry 4.0, HRC is a foundational element of flexible, human-centric manufacturing (often associated with the "Operator 4.0" concept), where robots handle repetitive, high-precision, or high-payload work while humans contribute dexterity, judgment, and adaptability. HRC models are typically classified by the degree of spatial and temporal overlap between human and robot, ranging from fully separated systems to fenceless, simultaneous collaboration.

### Classification by ISO Standards

The ISO 10218 (Parts 1 and 2) and ISO/TS 15066 standards define four canonical collaborative operation types. These classifications remain the primary reference taxonomy used across industrial deployments.

#### 1. Coexistence

- Human and robot share the same workspace but do not share a task or working envelope at the same time.
- No physical barrier is required, but the robot's motion range and the human's zone are functionally separated (e.g., time-multiplexed or spatially bounded by software limits).
- No direct interaction occurs; this is the weakest form of "collaboration" and is sometimes excluded from strict HRC taxonomies.

#### 2. Sequential Collaboration (Synchronized/Cooperation)

- Human and robot work in the same space but on the task at different times, alternating turns.
- Example: a robot places a part, retracts, and only then does the human enter the zone to inspect or assemble further.
- Often implemented using safety-rated monitored stop, where the robot halts entirely when a human enters its zone and resumes only after the human exits.

#### 3. Simultaneous Collaboration (Cooperation)

- Human and robot work concurrently on the same workpiece or task but perform physically distinct sub-actions (e.g., robot holds a part while the human fastens it).
- Requires continuous safety monitoring since both agents are active in overlapping space and time.

#### 4. Responsive Collaboration (True Collaboration / Power and Force Limiting)

- The highest level of integration: human and robot physically interact, potentially with direct contact, and the robot dynamically adapts its motion (speed, trajectory, force) in real time based on human proximity or contact.
- Relies on Power and Force Limiting (PFL) technology and/or Speed and Separation Monitoring (SSM).

### The Four ISO/TS 15066 Collaborative Modes (Safety-Focused View)

ISO/TS 15066 specifies the technical safety mechanisms underlying collaboration, distinct from the task-relationship taxonomy above:

| Mode | Mechanism | Description |
| --- | --- | --- |
| Safety-Rated Monitored Stop | Robot halts completely | Robot stops when a human enters the collaborative workspace; no motion occurs during human presence |
| Hand Guiding | Direct manual control | Operator uses a hand-operated device to directly command robot motion, typically for teaching or fine positioning |
| Speed and Separation Monitoring (SSM) | Dynamic distance-based speed control | Robot speed is continuously reduced as separation distance decreases, per a calculated protective separation distance; stops if minimum distance is breached |
| Power and Force Limiting (PFL) | Contact-permitted, force-capped | Robot is designed (mechanically and/or via control) so that any contact force/pressure stays below biomechanical injury thresholds defined in ISO/TS 15066 Annex A |

### Speed and Separation Monitoring: Protective Separation Distance

SSM relies on a continuously recalculated protective separation distance $S_p$, which determines the minimum allowable distance before the robot must decelerate or stop. A simplified formulation (per ISO/TS 15066) is:

$$S_p(t_0) = S_h + S_r + S_s + C + Z_d + Z_r$$

Where:

- $S_h$ = contribution of human's change in position during reaction time
- $S_r$ = robot's reaction distance during its own response time
- $S_s$ = robot's stopping distance
- $C$ = intrusion distance (how far a body part may intrude before detection)
- $Z_d$ = position uncertainty of the detection system
- $Z_r$ = position uncertainty of the robot

As measured separation approaches $S_p$, the robot control system commands a speed reduction; if the distance drops below the minimum threshold, a protective stop is triggered.

### Power and Force Limiting: Biomechanical Thresholds

PFL collaboration permits intentional or incidental contact, provided that transferred energy and pressure remain under body-region-specific limits. ISO/TS 15066 Annex A tabulates maximum permissible values for quasi-static contact pressure (N/cm²) and force (N) across body regions such as the skull, face, chest, abdomen, and hands, distinguishing between **transient contact** (brief, unconstrained) and **quasi-static contact** (sustained, e.g., pinning against a fixed surface). Quasi-static limits are always stricter than transient limits for the same body region. [Inference — the exact numeric thresholds vary by standard revision and body region; a specific value should be verified against the current ISO/TS 15066 edition before use in a real safety validation.]

### Architecture of a Collaborative Robot Cell

```mermaid
flowchart TD
    subgraph Perception
        A[Safety-rated Lidar / 3D ToF Camera] --> D[Zone Monitoring Controller]
        B[Force/Torque Sensors - Joint or Wrist] --> D
        C[Capacitive Skin / Proximity Sensors] --> D
    end
    subgraph Decision
        D --> E{Human in Zone?}
        E -->|No| F[Full Speed Operation]
        E -->|Warning Zone| G[Reduced Speed Mode]
        E -->|Protective Zone| H[Safety-Rated Monitored Stop]
    end
    subgraph Execution
        F --> I[Robot Motion Controller]
        G --> I
        H --> I
        I --> J[Collaborative Robot Arm - PFL Rated]
    end
    J --> K[Shared Workspace / Workpiece]
    L[Human Operator] --> K
    L -.proximity.-> A
```

### Digital Twin Integration in HRC

In an Industry 4.0 deployment, the digital twin of a collaborative cell serves several functions beyond passive monitoring:

- **Pre-deployment risk simulation**: Virtual commissioning tools simulate protective separation distances and reachability envelopes before physical installation, allowing engineers to validate $S_p$ calculations against cell geometry.
- **Real-time synchronization**: Sensor data (joint torques, human skeletal tracking from vision systems) streams into the twin, enabling supervisors to visualize live risk zones without being physically present.
- **Predictive ergonomics**: Motion capture and force data feed ergonomic risk models (e.g., RULA/REBA-based scoring) to flag repetitive strain risk for the human collaborator over a shift.
- **What-if reconfiguration**: Line balancing between human and robot tasks can be tested virtually before physical retooling, optimizing cycle time allocation between agents.

### Collaboration Models by Interaction Paradigm

Beyond the ISO safety taxonomy, HRC is often described by functional interaction paradigm:

- **Leader-follower**: The robot passively follows human-guided motion (common in hand-guiding teach mode).
- **Peer-to-peer task sharing**: Human and robot each own independent sub-tasks within a shared cycle, synchronized by a cell controller.
- **Assistive/exoskeleton-based**: The robot (often a wearable exoskeleton) augments human physical capability rather than acting as an independent agent. [Inference — this paradigm is sometimes classified separately from "industrial HRC" since the robot has no autonomous task allocation.]
- **Supervisory control**: The human issues high-level goals; the robot autonomously plans and executes low-level motion, common in mobile manipulation and AMR-integrated cells.

### Practical Example: Collaborative Assembly Cell

**Example**

A cobot (e.g., a 6-axis PFL-rated arm) is configured for simultaneous collaboration in a small-parts assembly cell:

1. The robot picks a housing component from a bin and presents it in a fixture.
2. Speed and Separation Monitoring governs the approach phase — the robot moves at full speed while the operator is outside the warning zone (defined by a safety-rated 3D camera), then decelerates smoothly as the operator's hand enters the reduced-speed zone to place a sub-component.
3. Once the operator's hands clear the immediate work envelope (detected via zone monitoring), the robot resumes full speed to apply a controlled fastening torque.
4. If unplanned contact occurs during any phase, the arm's joint torque sensors detect the deviation from expected torque profile and trigger a Category 0 or Category 1 stop per ISO 13850, within force limits defined by ISO/TS 15066.

This illustrates responsive collaboration (SSM for approach phases, PFL as a backstop safety layer) — the two mechanisms are frequently layered rather than used in isolation.

### Key Points

- HRC models range from simple **coexistence** to **responsive collaboration** with physical contact, forming a spectrum of increasing spatial/temporal overlap and safety complexity.
- ISO 10218-1/2 defines the robot and system safety requirements; **ISO/TS 15066** provides the quantitative collaborative-specific parameters (forces, pressures, separation distances).
- The four collaborative mechanisms — **Safety-Rated Monitored Stop, Hand Guiding, SSM, and PFL** — are often combined rather than used exclusively.
- Digital twins extend HRC beyond static safety compliance into continuous, data-driven ergonomic and productivity optimization.
- Actual force/pressure/distance thresholds are standard-defined values that should always be verified against the current published standard revision during implementation, since revisions can update specific numeric limits.

### Related Topics

- ISO/TS 15066 biomechanical limit tables and body-region mapping
- Speed and Separation Monitoring (SSM) sensor technologies (LiDAR, 3D ToF, safety mats)
- Power and Force Limiting (PFL) cobot hardware design (series elastic actuators, torque sensing joints)
- Digital twin-based virtual commissioning for robotic cells
- Ergonomic risk assessment methods (RULA, REBA) in human-robot workflows
- Safety-rated PLCs and functional safety architectures (Category 3/PLd, PLe per ISO 13849)
- Vision-based human pose tracking for real-time zone monitoring
- Task allocation and line balancing algorithms in mixed human-robot cells