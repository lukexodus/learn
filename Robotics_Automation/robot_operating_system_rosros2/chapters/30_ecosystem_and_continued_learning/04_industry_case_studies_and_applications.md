## Industry Case Studies and Applications


### Overview

ROS and ROS 2 have moved well beyond academic and hobbyist robotics into production deployments across logistics, agriculture, manufacturing, autonomous vehicles, service robotics, and space robotics. This section surveys representative case studies across industry verticals, the architectural patterns they share, and the lessons they offer for engineers building production robotic systems on top of ROS 2.

### Why Industry Adoption Matters for Learning

Academic tutorials typically demonstrate ROS 2 on a single robot in a simulated or lab environment. Production deployments surface concerns that tutorials rarely cover: fleet-scale coordination, safety certification, real-time determinism under load, over-the-air software updates, and multi-vendor hardware integration. Studying real deployments closes the gap between "a working demo" and "a system that runs unattended in a warehouse for years."

### Logistics and Warehouse Automation

**Key Points**

- Warehouse robotics is one of the largest commercial ROS 2 application domains, driven by e-commerce fulfillment demand.
- Common architecture: fleets of Autonomous Mobile Robots (AMRs) coordinated by a fleet management system, with individual robot navigation stacks built on `Nav2`.
- Multi-robot coordination requires solving problems beyond single-robot navigation: traffic management at intersections, charging station scheduling, and dynamic task allocation.

**Example**

A typical warehouse AMR deployment separates concerns into three layers:

```mermaid
flowchart TD
    subgraph Fleet Layer
        FM[Fleet Manager / Task Allocator]
    end
    subgraph Robot Layer
        R1[Robot 1: Nav2 stack]
        R2[Robot 2: Nav2 stack]
        R3[Robot N: Nav2 stack]
    end
    subgraph Infrastructure Layer
        WMS[Warehouse Management System]
        MAP[Shared Map Server]
        CHG[Charging Station Scheduler]
    end
    WMS --> FM
    FM --> R1
    FM --> R2
    FM --> R3
    MAP --> R1
    MAP --> R2
    MAP --> R3
    FM --> CHG
```

Individual robots run a standard `Nav2` costmap and planner stack for local navigation, while the fleet manager handles global task assignment and deconfliction (e.g., preventing two robots from entering the same narrow aisle simultaneously). [Inference] Because DDS discovery does not scale cleanly to hundreds of robots on a single network, most large fleet deployments partition robots into separate ROS 2 domains or use zenoh/DDS-bridge configurations rather than a single flat ROS graph, with the fleet manager communicating over a separate, non-ROS protocol (such as MQTT or a REST/gRPC API) to each robot's onboard bridge node.

### Agricultural Robotics

**Key Points**

- Precision agriculture uses ROS/ROS 2 for autonomous tractors, crop-monitoring drones, and selective spraying or weeding robots.
- Outdoor, GPS-denied-adjacent environments (dense foliage, orchards) push localization beyond standard SLAM toward GNSS/INS fusion via `robot_localization`.
- Long-duration missions (multi-hour field coverage) place unusual demands on power management and fault recovery compared to indoor robots.

**Example**

A row-crop weeding robot typically fuses RTK-GPS, wheel odometry, and IMU data through an Extended Kalman Filter node, then plans coverage paths using a boustrophedon (back-and-forth) pattern generator rather than a general-purpose global planner, since the environment is a known, structured field rather than an unmapped space. Computer vision nodes (often running a lightweight CNN via a TensorRT-accelerated inference node) classify individual plants as crop or weed, publishing detections that a downstream actuation node uses to trigger a precision sprayer or mechanical weeding tool.

### Manufacturing and Industrial Arms

**Key Points**

- `MoveIt 2` is the dominant motion planning framework for industrial manipulation tasks integrated with ROS 2.
- Industrial deployments frequently require integration with existing PLC-based factory infrastructure via `ros2_control` hardware interfaces communicating over EtherCAT or Modbus.
- Safety-rated stop conditions (e.g., light curtains, e-stops) are typically handled outside the ROS 2 graph by dedicated safety PLCs, with ROS 2 nodes subscribing to safety status rather than being the safety-certified layer itself. [Inference] This separation exists because ROS 2's real-time guarantees, while improved over ROS 1 through DDS QoS and the real-time executor work, are not formally functional-safety-certified (e.g., to IEC 61508 or ISO 13849) in the way dedicated industrial safety controllers are.

**Example**

A palletizing cell might structure its control graph as: a `MoveIt 2` node planning trajectories for a 6-DOF arm, a `ros2_control` controller manager executing joint trajectories on the physical or simulated hardware interface, and a perception pipeline (using a depth camera and a pose-estimation node) supplying pick poses for randomly placed objects on a conveyor.

### Autonomous Vehicles

**Key Points**

- Full self-driving stacks (e.g., Autoware, built on ROS 2) integrate perception, prediction, planning, and control into a single large software system.
- Autonomous vehicle stacks push ROS 2's real-time and determinism guarantees harder than most other domains, since planning-to-actuation latency directly affects safety margins at highway speeds.
- Large-scale sensor fusion (multiple lidars, cameras, radar) generates substantial data volume, motivating careful DDS QoS tuning (e.g., `BEST_EFFORT` reliability with appropriate history depth for high-frequency sensor topics versus `RELIABLE` for control commands).

**Example**

Autoware's architecture separates the stack into `Sensing`, `Localization`, `Perception`, `Planning`, and `Control` components, each as a distinct set of ROS 2 nodes/composable nodes, communicating primarily through well-defined message types (`autoware_auto_msgs` and successors). [Unverified] The precise current module boundaries and message definitions in the Autoware Core/Universe split have continued to evolve, so developers should consult the current Autoware Foundation documentation rather than assume a fixed architecture.

### Service and Field Robotics

**Key Points**

- Service robots (delivery robots, hospital logistics robots, cleaning robots) operate in unstructured, human-populated environments, emphasizing social navigation and human-robot interaction over raw throughput.
- Field robotics (inspection robots for pipelines, mining, or disaster response) emphasizes ruggedized `ros2_control` hardware interfaces and long-range, often intermittent, communication links.
- Both domains commonly rely on `Nav2`'s pluginlib-based costmap layers to encode domain-specific constraints (e.g., a "keep-out" layer around hospital equipment, or a "social navigation" layer that increases costs near detected pedestrians).

### Space Robotics

**Key Points**

- NASA and other space agencies have explored ROS 2 for planetary rover software architecture and International Space Station robotic systems research, valuing its modularity and hardware abstraction for research and simulation, though flight software for safety-critical space missions typically undergoes additional certification processes beyond stock ROS 2.
- Extreme communication latency (Earth-to-Mars round-trip delays) makes centralized real-time control infeasible, pushing architectures toward greater onboard autonomy and supervised, goal-based command structures rather than direct teleoperation.

### Cross-Cutting Lessons from Industry Deployments

| Lesson | Explanation |
| --- | --- |
| Simulation-to-reality gap | Sim2Real transfer (Gazebo/Ignition to physical hardware) consistently surfaces sensor noise and latency characteristics that pure simulation testing misses. |
| Fleet-scale networking | Flat DDS discovery does not scale to large robot counts; domain partitioning, discovery servers, or non-ROS transport bridges become necessary. |
| Safety separation | Safety-critical stop/interlock logic is generally kept outside the ROS 2 graph in dedicated certified hardware/firmware, with ROS 2 treated as the non-safety-rated application layer. |
| Observability at scale | Production fleets require centralized logging, metrics, and diagnostics aggregation beyond what `ros2 topic echo`-style debugging provides on a single robot. |
| Update and rollback | Over-the-air update mechanisms with rollback capability are essential for fleets, since a bad update to one robot's software should not require physical intervention. |

### Common Pitfalls

- **Assuming a single-robot tutorial architecture scales linearly to a fleet.** Fleet coordination, network partitioning, and centralized monitoring are distinct engineering problems, not a simple multiplication of single-robot code.
- **Treating ROS 2 as inherently safety-certified.** Using `ros2_control` and standard QoS settings does not by itself satisfy functional safety standards; dedicated safety hardware and processes are still required for regulated deployments.
- **Underestimating outdoor/field localization challenges.** GPS-based localization approaches that work well outdoors can degrade sharply near structures, under canopy, or in urban canyons, requiring sensor fusion strategies distinct from indoor SLAM.
- **Ignoring update/deployment tooling until late in a project.** Retrofitting OTA update and fleet monitoring infrastructure onto an already-deployed fleet is considerably more disruptive than designing for it from the start.

**Related Topics**

- `Nav2` multi-robot navigation and namespace isolation
- DDS discovery servers and large-scale ROS 2 networking
- `MoveIt 2` motion planning for industrial manipulation
- `ros2_control` hardware interface design for real hardware
- Autoware architecture and autonomous vehicle software stacks
- Fleet management systems and task allocation algorithms
- Functional safety standards (IEC 61508, ISO 13849) in robotics
- Sim2Real transfer techniques and domain randomization