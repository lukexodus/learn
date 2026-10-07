## Robot Classification by Payload, Reach, and Configuration

### Overview

Industrial and collaborative robots are commonly classified along three primary dimensions — payload capacity, reach, and kinematic configuration — that jointly determine a robot's suitability for a given application. Understanding this classification framework is essential for correctly matching robot selection to task requirements, and for interpreting manufacturer specifications and comparative platform evaluations.

### Payload Classification

**Payload** refers to the maximum mass a robot can reliably manipulate at its end-effector while maintaining rated accuracy, speed, and (where applicable) safety performance across its full range of motion. Payload ratings typically assume a specific worst-case configuration (often full arm extension), since a robot's effective payload capacity generally decreases toward its outer reach limits due to increased joint torque demands.

Common informal payload tiers in collaborative robotics:

- **Light-duty cobots** (roughly 3–10 kg): Suited to small-parts assembly, quality inspection, light material handling, and pick-and-place tasks; typically the lowest-cost and most widely deployed tier in electronics and light manufacturing.
- **Medium-duty cobots** (roughly 10–20 kg): Suited to machine tending, palletizing of moderate-weight items, and general assembly tasks requiring handling of heavier components or tooling.
- **Heavy-duty cobots** (roughly 20–35 kg and above): Suited to heavier material handling, larger part manipulation, and applications requiring substantial end-of-arm tooling mass (e.g., dual grippers, integrated vision or welding equipment) that consumes part of the rated payload budget.

[Inference] The upper boundary of what is marketed as "collaborative" payload capacity has trended upward over time as force-limiting control and sensing technology has matured, though very high payload collaborative-rated arms typically require correspondingly reduced speed to remain within collaborative force/pressure limits during contact events — a direct consequence of the physics underlying Power and Force Limiting.

### Reach Classification

**Reach** refers to the maximum radial distance from the robot's base (or shoulder joint) that the end-effector can access, defining the outer boundary of the reachable workspace.

- **Short reach** (roughly under 700mm): Compact cells, tight workspaces, benchtop or confined assembly applications.
- **Medium reach** (roughly 700mm–1300mm): The most common range for general-purpose industrial and collaborative arms, suited to typical workbench and small-cell applications.
- **Long reach** (roughly 1300mm and above): Larger cells, palletizing across wider areas, or applications requiring the robot to service multiple stations or a wide conveyor without repositioning its base.

Reach and payload are typically inversely related in practical engineering terms: extending reach generally requires longer, and therefore heavier and more torque-demanding, links, which — for a given actuator and structural design — tends to reduce the achievable payload at full extension.

### Configuration (Kinematic Architecture)

Beyond payload and reach, robots are classified by their fundamental kinematic architecture, which determines workspace shape, speed characteristics, and suitable task types:

- **Articulated (revolute) arms**: The dominant configuration in both traditional industrial and collaborative robotics — a series of rotary joints (typically 6, or 7 for redundant designs) providing a roughly spherical/toroidal workspace and full 3D position-and-orientation capability. Most commercial cobots (Universal Robots, KUKA LBR iiwa, ABB GoFa, FANUC CRX) follow this configuration.
- **SCARA (Selective Compliance Assembly Robot Arm)**: A 4-DOF configuration with two parallel-axis revolute joints for planar motion plus a vertical prismatic joint and a wrist rotation, offering high speed and stiffness within a horizontal plane; well suited to high-speed pick-and-place and vertical insertion tasks, less suited to tasks requiring arbitrary 3D orientation.
- **Cartesian/gantry robots**: Constructed from three orthogonal prismatic (linear) joints, providing a rectangular workspace with excellent positioning accuracy and straightforward motion planning (no complex inverse kinematics required for translation), common in large-format pick-and-place, 3D printing, and CNC-adjacent applications.
- **Delta (parallel) robots**: A parallel-kinematic configuration using multiple lightweight arms connecting a fixed base to a moving platform, offering very high speed and acceleration for lightweight payloads over a limited, typically dome-shaped workspace; common in high-speed packaging and sorting rather than collaborative task-sharing applications.
- **Dual-arm and humanoid configurations**: Two articulated arms (optionally mounted on a mobile or humanoid torso), enabling bimanual manipulation tasks (holding while fastening, two-handed part handling) not achievable with a single arm; increasingly relevant to collaborative applications requiring more human-like manipulation versatility.

### Comparison Table

| Configuration | Typical DOF | Workspace Shape | Speed | Best Suited For |
| --- | --- | --- | --- | --- |
| Articulated (revolute) | 6–7 | Spherical/toroidal | Moderate | General assembly, collaborative tasks, machine tending |
| SCARA | 4 | Cylindrical (planar-dominant) | High | High-speed planar pick-and-place, vertical insertion |
| Cartesian/gantry | 3+ | Rectangular | Moderate–high | Large-format handling, precise linear positioning |
| Delta (parallel) | 3–4 | Dome-shaped, limited | Very high | High-speed lightweight sorting/packaging |
| Dual-arm/humanoid | 12–14+ (combined) | Overlapping bimanual zones | Moderate | Bimanual assembly, human-like manipulation tasks |

### Diagram: Configuration Selection by Task Profile

```mermaid
flowchart TD
    Start["Task Requirements"] --> Q1{"Requires full 3D<br/>orientation control?"}
    Q1 -->|Yes| Q2{"Requires two-handed<br/>manipulation?"}
    Q1 -->|No, planar sufficient| Q3{"High-speed planar<br/>pick-and-place?"}

    Q2 -->|Yes| DualArm["Dual-Arm / Humanoid"]
    Q2 -->|No| Q4{"Very lightweight,<br/>very high speed?"}

    Q4 -->|Yes| Delta["Delta/Parallel Robot"]
    Q4 -->|No| Articulated["Articulated (6/7-DOF)<br/>Standard Cobot Configuration"]

    Q3 -->|Yes| SCARA["SCARA Robot"]
    Q3 -->|No, large rectangular area| Cartesian["Cartesian/Gantry Robot"]
```

### Application to Collaborative Robot Selection

- **Payload-to-task matching should include tooling mass**: Effective payload for the actual task equals rated payload minus the mass of the mounted gripper, sensors, or tooling — a common specification error is comparing rated robot payload directly to workpiece mass without accounting for end-of-arm tooling weight.
- **Reach-to-cell-layout matching**: Selecting a robot with reach barely sufficient for the task often forces operation near the edge of the workspace, where reduced payload capacity, degraded dexterity, and proximity to singular configurations can all become practical concerns.
- **Configuration constrains collaborative suitability**: Articulated arms dominate collaborative deployment specifically because their spherical workspace and full orientation control suit the varied, often improvisational nature of human-shared tasks; delta and SCARA configurations, while valuable for speed-critical automated tasks, are less commonly deployed in direct physical collaboration scenarios due to more restrictive motion characteristics and, in delta robots' case, typically less compliant/force-limited actuator design.

### Key Points

- Robot classification by payload, reach, and configuration provides the primary framework for matching robot selection to application requirements, prior to any collaborative-specific safety considerations.
- Payload and reach are typically inversely related through structural engineering constraints, and effective task payload must account for end-of-arm tooling mass, not just rated capacity.
- Kinematic configuration (articulated, SCARA, Cartesian, delta, dual-arm) fundamentally shapes workspace geometry and speed characteristics, with articulated arms dominating collaborative deployment due to their full 3D orientation capability and compatibility with force-limited compliant actuation.
- Configuration selection should precede detailed collaborative safety analysis, since the kinematic architecture determines which collaborative operation methods and safety strategies are even applicable to a given robot type.

### Related Topics

- Degrees of Freedom and Workspace Analysis
- Payload and Reach Trade-offs in Cobot Design
- Comparative Platform Evaluation Criteria
- Dual-Arm and Bimanual Collaborative Manipulation
- Power and Force Limiting (PFL) Techniques
- End-of-Arm Tooling for Collaborative Tasks