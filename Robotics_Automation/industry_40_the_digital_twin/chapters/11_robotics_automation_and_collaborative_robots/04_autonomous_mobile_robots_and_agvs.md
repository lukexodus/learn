## Autonomous Mobile Robots and AGVs


### Overview

Autonomous Mobile Robots (AMRs) and Automated Guided Vehicles (AGVs) are self-propelled material handling and transport systems used in manufacturing and warehousing environments. While often used interchangeably in casual industry usage, AGVs and AMRs represent distinct navigation paradigms with different infrastructure requirements, flexibility, and deployment characteristics.

**Key Points**

- AGVs rely on fixed physical or virtual guidance infrastructure (wires, magnetic tape, reflective markers); AMRs navigate dynamically using onboard sensing and mapping without fixed path infrastructure
- AMR navigation is built on the SLAM (Simultaneous Localization and Mapping) problem, combining pose estimation and environment mapping
- Fleet management systems coordinate multiple vehicles to avoid collisions, deadlocks, and optimize traffic flow across shared physical space
- Safety standards for mobile robots (ANSI/ITSDF B56.5 and ISO 3691-4) address hazards distinct from stationary robotic arms, particularly around navigation in dynamic, human-populated environments

### AGV vs. AMR: Fundamental Distinction

```mermaid
flowchart TD
    A[Mobile Industrial Vehicle] --> B{Navigation Method}
    B -->|Fixed Infrastructure-Dependent| C[AGV: Automated Guided Vehicle]
    B -->|Dynamic Onboard Sensing| D[AMR: Autonomous Mobile Robot]
    C --> E[Wire-Guided]
    C --> F[Magnetic Tape-Guided]
    C --> G[Reflective Marker / Laser Triangulation]
    D --> H[SLAM-Based Natural Navigation]
    D --> I[Dynamic Obstacle Avoidance]
    D --> J[Fleet-Optimized Path Planning]
```

| Dimension | AGV | AMR |
| --- | --- | --- |
| Navigation Basis | Fixed physical/virtual path (wire, tape, markers) | Dynamic map built from onboard sensors (SLAM) |
| Path Flexibility | Low — path changes require physical infrastructure modification | High — paths computed dynamically, can reroute in real time |
| Obstacle Handling | Typically stops and waits for path to clear | Can dynamically re-plan around obstacles |
| Installation Cost/Time | Higher (infrastructure installation required) | Lower (primarily software configuration and mapping) |
| Facility Layout Changes | Costly to accommodate | Readily accommodated via re-mapping |
| Typical Positional Accuracy | Very high, due to physical guidance constraint | High, but generally somewhat lower than wire-guided AGVs for absolute positioning |

[Confirmed] Automated Guided Vehicles traditionally rely on fixed guidance mechanisms such as embedded floor wires, magnetic tape, or reflective markers detected by onboard sensors, whereas Autonomous Mobile Robots use onboard sensors combined with mapping and localization algorithms to navigate without dependence on fixed physical path infrastructure.

[Inference] The distinction between AGV and AMR has become increasingly blurred in commercial product offerings, as many vehicles marketed as AGVs now incorporate SLAM-based navigation as an optional or hybrid mode, so the terms are best understood as describing a spectrum of infrastructure-dependence rather than a strict binary classification in current market offerings.

### AGV Guidance Technologies

| Technology | Mechanism | Characteristics |
| --- | --- | --- |
| Wire-Guided | Vehicle follows a buried electrical wire emitting a detectable signal | High reliability, high installation cost, difficult to reroute |
| Magnetic Tape-Guided | Vehicle follows magnetic tape affixed to the floor surface | Lower installation cost than wire; tape subject to physical wear/damage |
| Laser Triangulation | Vehicle triangulates position using onboard laser scanner detecting fixed reflective markers at known positions | High positional accuracy without embedded floor infrastructure; requires marker installation and periodic recalibration |
| QR Code / Fiducial Marker Grid | Vehicle reads floor-mounted markers with known coordinates via onboard camera | Low-cost, simple to install and modify; common in high-density warehouse robotics |

### AMR Navigation: SLAM Fundamentals

SLAM addresses the joint problem of estimating a robot's pose (position and orientation) while simultaneously constructing a map of an unknown environment, using only onboard sensor data.

```mermaid
flowchart TD
    A[Sensor Input: LiDAR/Camera/IMU/Wheel Odometry] --> B[Feature Extraction / Scan Matching]
    B --> C[Pose Estimation: Update Robot Position Estimate]
    B --> D[Map Update: Incorporate New Observations]
    C --> E[Loop Closure Detection]
    D --> E
    E --> F{Loop Closure Found?}
    F -->|Yes| G[Global Map Correction: Reduce Accumulated Drift]
    F -->|No| H[Continue Local Mapping]
    G --> I[Updated Global Map + Pose]
    H --> I
    I --> A
```

[Confirmed] SLAM (Simultaneous Localization and Mapping) is the computational problem of constructing or updating a map of an unknown environment while simultaneously tracking an agent's location within that environment, using sensor data collected as the agent moves.

**Common SLAM sensor modalities:**

| Sensor | Role | Trade-offs |
| --- | --- | --- |
| 2D/3D LiDAR | Primary ranging sensor for occupancy grid/point cloud mapping | High accuracy and reliability in most lighting conditions; higher cost than camera-only systems |
| Depth/RGB-D Camera | Visual feature and depth mapping | Lower cost than LiDAR; performance degrades in poor lighting or feature-sparse environments |
| Wheel Odometry | Dead-reckoning position estimate from wheel rotation | Cumulative drift error over distance traveled; requires correction from other sensors |
| IMU (Inertial Measurement Unit) | Orientation and acceleration sensing | Complements odometry, particularly for detecting wheel slip |

[Inference] Because wheel odometry alone accumulates positional drift error over distance traveled due to wheel slip and surface irregularities, and LiDAR/camera-based SLAM alone can suffer from ambiguity in geometrically repetitive or feature-sparse environments (long uniform corridors, open warehouse floors), most production AMR systems use sensor fusion combining multiple modalities rather than relying on any single sensor type, to compensate for each modality's individual weaknesses.

### Occupancy Grid Mapping

A common map representation in SLAM discretizes the environment into a grid of cells, each holding a probability that the cell is occupied by an obstacle.

$$P(m_i \mid z_{1:t}, x_{1:t})$$

where $m_i$ is the occupancy state of grid cell $i$, $z_{1:t}$ is the sequence of sensor observations up to time $t$, and $x_{1:t}$ is the sequence of estimated robot poses up to time $t$. Cells are typically updated using a log-odds representation for computational efficiency in Bayesian updating.

**Example** — simplified log-odds occupancy grid update:

```python
import numpy as np

def update_occupancy_log_odds(prior_log_odds, sensor_hit: bool,
                                 p_hit=0.7, p_miss=0.4):
    """
    Bayesian log-odds update for a single occupancy grid cell
    given a new sensor observation.
    """
    if sensor_hit:
        log_odds_update = np.log(p_hit / (1 - p_hit))
    else:
        log_odds_update = np.log(p_miss / (1 - p_miss))
    return prior_log_odds + log_odds_update

def log_odds_to_probability(log_odds):
    return 1 - (1 / (1 + np.exp(log_odds)))
```

### Path Planning Algorithms

Once a map is available, path planning computes a feasible, collision-free route from the robot's current pose to a target destination.

| Algorithm | Category | Characteristics |
| --- | --- | --- |
| A* (A-star) | Graph search | Guarantees shortest path given an admissible heuristic; widely used for grid-based global planning |
| Dijkstra's Algorithm | Graph search | Guarantees shortest path without heuristic guidance; more computationally expensive than A* for large maps |
| Rapidly-exploring Random Tree (RRT) | Sampling-based | Efficient for high-dimensional configuration spaces; commonly used where continuous/non-grid planning is needed |
| Dynamic Window Approach (DWA) | Local/reactive planning | Real-time obstacle avoidance considering robot kinematic/dynamic constraints |

```mermaid
flowchart LR
    A[Global Path Planner: A*/Dijkstra on Static Map] --> B[Global Path: Waypoint Sequence]
    B --> C[Local Planner: Dynamic Window Approach]
    C --> D{Dynamic Obstacle Detected?}
    D -->|Yes| E[Re-plan Local Trajectory Around Obstacle]
    D -->|No| F[Follow Global Path Waypoint]
    E --> G[Motor Command Output]
    F --> G
```

[Confirmed] A* search guarantees an optimal (shortest) path when using an admissible heuristic function — one that never overestimates the true cost to reach the goal — making it a standard choice for global path planning on grid-based or graph-based map representations.

### Fleet Management Systems

When multiple AMRs/AGVs operate in a shared facility, a Fleet Management System (FMS) coordinates traffic to prevent collisions, deadlocks, and to optimize overall throughput.

```mermaid
flowchart TD
    A[Task Queue: Pickup/Delivery Requests] --> B[Fleet Management System]
    B --> C[Task Assignment: Match Tasks to Available Vehicles]
    C --> D[Traffic Management: Reserve Path Segments]
    D --> E{Path Conflict Detected?}
    E -->|Yes| F[Reroute or Queue Vehicle]
    E -->|No| G[Vehicle Executes Assigned Path]
    F --> D
    G --> H[Task Completion Confirmation]
    H --> A
```

**Key Points**

- Traffic management commonly uses a reservation-based approach, where vehicles reserve path segments or intersection zones in advance to prevent simultaneous occupation
- Deadlock avoidance is a critical FMS responsibility in facilities with narrow aisles or single-lane pathways, since two vehicles facing each other in a constrained space cannot resolve the conflict independently
- Task assignment algorithms balance factors including vehicle battery state, proximity to task origin, and current queue load, typically framed as a variant of the vehicle routing problem

[Inference] As fleet size increases, centralized fleet management architectures face growing computational and communication-latency challenges in real-time conflict resolution, which is why larger deployments often adopt hybrid architectures combining centralized task assignment with decentralized, vehicle-to-vehicle local collision avoidance for fine-grained real-time conflicts.

### Safety Standards for Mobile Robots

| Standard | Scope |
| --- | --- |
| ANSI/ITSDF B56.5 | North American standard for safety of driverless, automatic guided industrial vehicles |
| ISO 3691-4 | International standard for safety requirements of driverless industrial trucks, including AGVs and AMRs |
| ISO 13482 | Safety requirements for personal care robots (less directly applicable to industrial AMRs but relevant reference for mobile robot human-safety design) |

**Key safety mechanisms mandated or commonly implemented per these standards:**

- **Safety-rated laser scanners**: define protective fields around the vehicle that trigger slow-down or emergency stop upon intrusion, with field size dynamically adjusted based on vehicle speed and direction
- **Emergency stop (E-stop)**: physical, immediately accessible manual stop mechanism
- **Bumper/contact sensors**: mechanical backup detection for obstacles not caught by non-contact sensing
- **Audible/visual warning indicators**: alert nearby personnel to vehicle presence and intended movement direction

```mermaid
flowchart TD
    A[Vehicle in Motion] --> B[Safety-Rated Laser Scanner: Dynamic Protective Field]
    B --> C{Obstacle in Warning Zone?}
    C -->|Yes| D[Reduce Speed]
    C -->|No| E[Maintain Normal Speed]
    D --> F{Obstacle in Protective Stop Zone?}
    F -->|Yes| G[Emergency Stop Triggered]
    F -->|No| H[Continue at Reduced Speed]
    G --> I[Manual Reset Required]
```

[Confirmed] Safety-rated laser scanners on AGVs/AMRs typically define multiple concentric protective field zones, with an outer warning zone triggering speed reduction and an inner protective zone triggering a full safety stop, with field geometry commonly adjusted dynamically based on the vehicle's current speed and direction of travel.

[Unverified] Specific field size and response time requirements vary by standard, jurisdiction, and application risk assessment, and should be verified against the applicable current standard and a formal risk assessment for the specific facility rather than assumed from general principles.

### Localization Accuracy and Drift Correction

[Inference] All SLAM-based localization is subject to some degree of accumulated drift error over time and distance traveled, which is why production AMR deployments typically incorporate periodic re-localization against known map features or fiducial markers, rather than relying solely on continuous dead-reckoning-corrected SLAM, to bound long-term positional error within acceptable operational tolerances.

### AMR/AGV Integration with Warehouse/MES Systems

```mermaid
flowchart LR
    A[WMS/MES: Order/Task Generation] --> B[Fleet Management System API]
    B --> C[Vehicle Task Assignment]
    C --> D[AMR/AGV Execution]
    D --> E[Task Status Feedback]
    E --> B
    B --> F[WMS/MES: Inventory/Status Update]
```

Integration typically occurs via REST APIs or message queue protocols connecting the FMS to warehouse management (WMS) or manufacturing execution (MES) systems, allowing task generation (pick, transport, deliver) to originate from upstream business logic rather than manual dispatch.

### Deployment Selection Checklist

**Next Steps**

- Assess facility layout stability: frequently reconfigured layouts favor AMR (SLAM-based) over AGV (fixed-infrastructure) deployment
- Evaluate required positional accuracy for the specific task (e.g., precision docking with automated equipment may favor AGV-level guidance precision or AMR with fiducial-assisted docking)
- Determine fleet size and traffic complexity to decide between centralized and hybrid fleet management architecture
- Select sensor suite (LiDAR, depth camera, IMU, odometry) based on facility lighting conditions, floor surface characteristics, and required mapping accuracy
- Confirm compliance with applicable mobile robot safety standards (ISO 3691-4, ANSI/ITSDF B56.5) through formal risk assessment for the specific deployment environment
- Plan integration architecture (API/message queue) between the fleet management system and existing WMS/MES infrastructure

**Related Topics**

- Simultaneous Localization and Mapping (SLAM) algorithm variants: EKF-SLAM, particle filter SLAM, graph-based SLAM
- Path planning algorithm implementation: A*, RRT, Dynamic Window Approach
- Fleet management traffic control and deadlock avoidance strategies
- Sensor fusion techniques for mobile robot localization
- ISO 3691-4 and ANSI/ITSDF B56.5 mobile robot safety requirements
- Warehouse Management System (WMS) integration architectures for robotic fleets