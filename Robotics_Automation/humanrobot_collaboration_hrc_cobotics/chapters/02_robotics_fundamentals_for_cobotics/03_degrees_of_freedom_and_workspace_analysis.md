## Degrees of Freedom and Workspace Analysis

### Overview

Degrees of freedom (DOF) and workspace define the fundamental capability envelope of a robot manipulator — what motions it can independently execute and what physical volume it can reach. These properties directly determine whether a given robot is geometrically suitable for a task, and in collaborative contexts, they also define the spatial extent over which safety analysis (shared workspace boundaries, reachability into human-occupied space) must be conducted.

### Degrees of Freedom

**Definition**: The number of independent parameters required to fully specify the configuration of a mechanical system. For a serial robot manipulator, DOF typically equals the number of independently actuated joints.

**Task-space DOF requirements**: A rigid body moving freely in 3D space has 6 DOF — three translational (x, y, z) and three rotational (roll, pitch, yaw). Consequently:

- **6-DOF manipulators** are the minimum configuration capable of achieving arbitrary position *and* orientation at the end-effector within their workspace, and represent the most common configuration for general-purpose industrial and collaborative arms.
- **Fewer than 6 DOF** (e.g., 4-DOF SCARA robots) restrict achievable end-effector orientations, but are well suited to tasks that don't require full spatial orientation control — such as pick-and-place operations constrained to a horizontal plane, where SCARA's high speed and stiffness in that plane are advantageous.
- **More than 6 DOF** (e.g., 7-DOF arms) introduce **kinematic redundancy**: the manipulator has more independently actuated joints than the minimum needed to achieve any given end-effector pose, producing an infinite family of joint configurations achieving the same task-space pose. This redundancy is exploited for null-space motion, discussed under redundant manipulator control.

### Joint Types and Their DOF Contribution

- **Revolute joints** (rotational, 1 DOF each) — the dominant joint type in articulated robot arms, providing angular motion about a single axis.
- **Prismatic joints** (linear/translational, 1 DOF each) — common in SCARA robots (vertical z-axis) and gantry/Cartesian robots.
- **Spherical/ball joints** (3 DOF) — less common as a single physical joint in industrial robots but conceptually useful in kinematic modeling of wrist assemblies, which are often realized as three intersecting revolute joints.

### Workspace: Definitions and Classification

**Reachable workspace**: The complete set of points in space that the robot's end-effector can reach in at least one orientation, considering only joint limits and link geometry (not orientation constraints).

**Dexterous workspace**: The subset of the reachable workspace where the end-effector can achieve *any* orientation (within the mechanism's rotational capability), not merely some orientation. The dexterous workspace is always a subset of (or equal to) the reachable workspace, and for many manipulator geometries it is substantially smaller, particularly near the boundaries of the reachable envelope.

**Workspace shape characteristics**: For typical 6-DOF articulated arms, the reachable workspace commonly resembles a roughly spherical or toroidal (donut-like) volume, with:

- An **inner exclusion zone** near the base, unreachable due to link length and joint limit constraints (the arm physically cannot fold tightly enough to reach very close to its own mounting point in most configurations).
- An **outer boundary** defined by full arm extension.
- Irregular boundary features caused by joint limits (most joints do not rotate a full 360°) and self-collision avoidance zones.

### Workspace Analysis Methods

- **Analytical/geometric methods**: For simple manipulator geometries, workspace boundaries can be derived in closed form from link lengths and joint limits (as in the worked 2-DOF planar example under forward/inverse kinematics).
- **Monte Carlo sampling**: Randomly sampling joint configurations within their limits, computing forward kinematics for each sample, and plotting the resulting end-effector positions — a computationally simple and widely used method for visualizing complex, high-DOF workspace shapes without deriving closed-form boundaries.
- **Jacobian-based dexterity analysis**: Evaluating manipulability measures (functions of the Jacobian, such as its determinant or condition number) across the workspace to identify regions of high dexterity versus near-singular regions where motion capability degrades.

### Diagram: Workspace Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="Helvetica, Arial, sans-serif">
<text x="350" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Typical 6-DOF Arm Workspace Cross-Section (svg_diagram)</text>
<circle cx="350" cy="210" r="150" fill="#3498db" opacity="0.12" stroke="#3498db" stroke-width="2" />
<circle cx="350" cy="210" r="55" fill="#ffffff" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,3" />
<text x="350" y="215" text-anchor="middle" font-size="11" fill="#c0392b">Inner exclusion</text>
<text x="350" y="228" text-anchor="middle" font-size="11" fill="#c0392b">zone (unreachable)</text>
<rect x="330" y="255" width="40" height="60" fill="#666" />
<text x="350" y="335" text-anchor="middle" font-size="11" fill="#333">Robot base mount</text>
<path d="M 350 210 L 500 210" stroke="#27ae60" stroke-width="2" marker-end="url(#arr3)" />
<text x="470" y="200" font-size="11" fill="#27ae60">Reachable boundary</text>
<circle cx="350" cy="210" r="95" fill="none" stroke="#8e44ad" stroke-width="2" stroke-dasharray="4,2" />
<text x="450" y="140" font-size="11" fill="#8e44ad">Dexterous workspace</text>
<text x="450" y="153" font-size="11" fill="#8e44ad">(any orientation achievable)</text>
</svg>

### Relevance to Collaborative Robot Selection and Deployment

- **Task envelope matching**: An application's required motion range must fall within the robot's reachable — ideally dexterous — workspace across all required orientations; a task point at the outer boundary of the reachable workspace may only be achievable in a single, potentially inconvenient, orientation, or not achievable near singular configurations, complicating trajectory planning.
- **DOF selection trade-offs**: 6-DOF arms suffice for most general tasks and are common in cost-sensitive deployments; 7-DOF redundant arms carry higher cost and control complexity but provide elbow-repositioning flexibility valuable in cluttered or human-populated collaborative cells, where obstacle and human avoidance in the null space is a meaningful safety and usability benefit.
- **Shared workspace scoping**: Because the shared workspace (defined in the coexistence/cooperation/collaboration terminology) is typically a deliberately restricted subset of the robot's full reachable workspace, workspace analysis directly informs where safety-rated monitoring or physical restriction is required versus where the robot's own kinematic limits already prevent human-zone intrusion.
- **Mounting and layout planning**: The inner exclusion zone and outer reach boundary jointly determine optimal robot mounting position and orientation relative to fixtures, conveyors, and human workstations during cell layout design.

### Key Points

- Degrees of freedom count independent joint parameters; 6 DOF is the minimum for arbitrary position and orientation control, while more than 6 DOF introduces exploitable kinematic redundancy.
- Reachable workspace (some orientation achievable) and dexterous workspace (any orientation achievable) are distinct concepts — the dexterous workspace is always a subset of the reachable workspace and is often meaningfully smaller.
- Monte Carlo sampling is a common practical method for visualizing complex workspace boundaries where closed-form geometric analysis becomes unwieldy.
- Workspace analysis directly informs collaborative cell design, since shared workspace boundaries are typically a constrained subset of the robot's full kinematic reach, and DOF selection (6 versus 7+) trades cost/complexity against redundancy-enabled safety flexibility.

### Related Topics

- Forward and Inverse Kinematics
- Redundant Manipulators and Null-Space Control
- Robot Classification by Payload, Reach, and Configuration
- Coordinate Frames and Transformations
- Collaborative Cell Design Principles
- Shared and Traded Control Frameworks