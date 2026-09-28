## Industrial Robot Types and Kinematics


### Overview

Industrial robot kinematics is the study of motion of robotic manipulators without regard to the forces causing that motion, focusing on the geometric relationships between joints, links, and the end-effector position/orientation. Robot classification is primarily based on kinematic structure — the arrangement and type of joints — which determines the robot's workspace geometry, degrees of freedom, and suitability for specific industrial tasks.

**Key Points**

- Kinematic structure determines workspace shape, reachability, and mechanical stiffness characteristics
- Degrees of Freedom (DoF) determine the number of independent parameters needed to fully specify end-effector pose
- Forward kinematics computes end-effector pose from joint variables; inverse kinematics computes joint variables from a desired end-effector pose
- Most industrial arms use 6 DoF, matching the 6 parameters (3 translation, 3 rotation) needed to fully specify a rigid body's pose in 3D space

### Classification of Industrial Robot Types by Kinematic Structure

#### 1. Cartesian (Gantry) Robots

Three linear (prismatic) joints along mutually perpendicular axes (X, Y, Z).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 300">
<text x="200" y="25" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Cartesian Robot Kinematic Structure (svg_diagram)</text>
<line x1="60" y1="250" x2="60" y2="80" stroke="#2c3e50" stroke-width="4" />
<line x1="60" y1="80" x2="280" y2="80" stroke="#2c3e50" stroke-width="4" />
<line x1="280" y1="80" x2="280" y2="150" stroke="#e74c3c" stroke-width="4" />
<circle cx="60" cy="250" r="5" fill="#000" />
<text x="45" y="270" font-size="11">Base</text>
<text x="30" y="165" font-size="11">Z-axis</text>
<text x="160" y="70" font-size="11">X-axis</text>
<text x="290" y="120" font-size="11">Y-axis</text>
<rect x="265" y="150" width="30" height="20" fill="#f39c12" stroke="#000" />
<text x="240" y="185" font-size="11">End-Effector</text>
</svg>

[Confirmed] Cartesian robots use three linear joints to achieve motion in three-dimensional space, resulting in a rectangular (cuboid) work envelope and high positional accuracy due to the mechanical rigidity of linear guideways.

**Typical applications:** pick-and-place, 3D printing gantries, CNC-adjacent automated dispensing, palletizing over large flat areas.

**Kinematic characteristics:**

- Workspace: rectangular prism
- Positioning accuracy: high (typically the highest among robot classes due to linear bearing rigidity)
- Load capacity to footprint ratio: efficient for heavy loads over large areas, but large physical footprint

#### 2. SCARA Robots (Selective Compliance Assembly Robot Arm)

Two parallel revolute joints providing motion in a horizontal plane, plus one prismatic joint for vertical motion, and often a fourth revolute joint for end-effector rotation (4 DoF total in the common configuration).

```mermaid
flowchart LR
    A[Base: Fixed] --> B[Revolute Joint 1: Shoulder]
    B --> C[Revolute Joint 2: Elbow]
    C --> D[Prismatic Joint: Vertical Z-motion]
    D --> E[Revolute Joint 4: Wrist Rotation]
    E --> F[End-Effector]
```

[Confirmed] SCARA robots are named for their selective compliance — they are rigid in the vertical (Z) axis while exhibiting some compliance in the horizontal plane, a characteristic well-suited to vertical insertion tasks such as electronic component assembly.

**Typical applications:** high-speed pick-and-place, PCB assembly, small parts assembly requiring vertical insertion.

**Kinematic characteristics:**

- Workspace: cylindrical/annular
- Degrees of Freedom: typically 4 (3 for position in horizontal plane + Z, 1 for end-effector rotation about Z)
- Speed: generally faster cycle times than 6-DoF articulated arms for planar pick-and-place tasks, due to lower inertia in the horizontal joints

#### 3. Articulated (Anthropomorphic) Robots

The most common industrial robot type, using exclusively revolute joints arranged to mimic a human arm's kinematic chain (shoulder, elbow, wrist).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 320">
<text x="200" y="25" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">6-DoF Articulated Robot Kinematic Chain (svg_diagram)</text>
<rect x="150" y="270" width="60" height="30" fill="#34495e" />
<text x="180" y="315" font-size="10" text-anchor="middle">Base (Fixed)</text>
<circle cx="180" cy="270" r="8" fill="#e74c3c" />
<text x="195" y="255" font-size="9">J1: Base rotation</text>
<line x1="180" y1="270" x2="180" y2="200" stroke="#2c3e50" stroke-width="5" />
<circle cx="180" cy="200" r="8" fill="#e74c3c" />
<text x="195" y="195" font-size="9">J2: Shoulder</text>
<line x1="180" y1="200" x2="240" y2="140" stroke="#2c3e50" stroke-width="5" />
<circle cx="240" cy="140" r="8" fill="#e74c3c" />
<text x="250" y="135" font-size="9">J3: Elbow</text>
<line x1="240" y1="140" x2="280" y2="90" stroke="#2c3e50" stroke-width="5" />
<circle cx="280" cy="90" r="6" fill="#3498db" />
<text x="290" y="85" font-size="9">J4: Wrist roll</text>
<line x1="280" y1="90" x2="310" y2="60" stroke="#2c3e50" stroke-width="4" />
<circle cx="310" cy="60" r="6" fill="#3498db" />
<text x="315" y="50" font-size="9">J5: Wrist pitch</text>
<line x1="310" y1="60" x2="330" y2="40" stroke="#2c3e50" stroke-width="3" />
<circle cx="330" cy="40" r="5" fill="#3498db" />
<text x="335" y="35" font-size="9">J6: Wrist yaw</text>
<rect x="325" y="25" width="15" height="10" fill="#f39c12" />
</svg>

[Confirmed] A standard 6-DoF articulated industrial robot arm consists of six revolute joints, providing three degrees of freedom for positioning the wrist point in space and three additional degrees of freedom for orienting the end-effector, matching the number of parameters needed to fully specify a rigid body pose in three-dimensional space.

**Typical applications:** welding, material handling, painting, complex multi-axis assembly, machine tending.

**Kinematic characteristics:**

- Workspace: complex, roughly spherical with internal void regions (unreachable zones near the base)
- Flexibility: highest orientation flexibility among common industrial robot types
- Common wrist configuration: many designs use a "spherical wrist" where the last three joint axes intersect at a single point, which mathematically decouples position and orientation solving in inverse kinematics

#### 4. Delta (Parallel) Robots

Uses parallel kinematic linkages — three (or more) arms connected to universal joints at the base and a common end-effector platform, rather than a serial chain.

```mermaid
flowchart TD
    A[Fixed Base Platform] --> B1[Arm 1: Upper + Lower Link]
    A --> B2[Arm 2: Upper + Lower Link]
    A --> B3[Arm 3: Upper + Lower Link]
    B1 --> C[Moving End-Effector Platform]
    B2 --> C
    B3 --> C
```

[Confirmed] Delta robots use a parallel kinematic structure in which multiple kinematic chains connect the base to the end-effector simultaneously, in contrast to serial manipulators where a single chain of links connects base to end-effector.

**Typical applications:** ultra-high-speed pick-and-place (food packaging, pharmaceutical sorting), light payload sorting.

**Kinematic characteristics:**

- Workspace: relatively small and dome-shaped compared to serial manipulators of similar size
- Speed: highest acceleration/speed among common industrial robot types, since the actuators remain fixed at the base, minimizing moving mass
- Load capacity: generally lower than serial articulated robots of comparable size, since parallel linkages are optimized for speed over payload

#### 5. Cylindrical and Polar (Spherical) Robots

Legacy configurations, less common in modern deployments but conceptually important:

- **Cylindrical**: one revolute joint (base rotation) + two prismatic joints (radial and vertical extension); workspace is a cylindrical shell
- **Polar/Spherical**: two revolute joints + one prismatic joint; workspace is a partial sphere

[Unverified] The prevalence of cylindrical and polar robot configurations in current industrial deployments is significantly lower than articulated, SCARA, Cartesian, and delta types, though exact current market share figures should be verified against recent industry survey data rather than assumed.

### Comparative Summary Table

| Robot Type | Joint Configuration | Typical DoF | Workspace Shape | Speed | Payload | Accuracy |
| --- | --- | --- | --- | --- | --- | --- |
| Cartesian | 3 Prismatic (+ optional rotary wrist) | 3-6 | Rectangular | Moderate | High | Very High |
| SCARA | 2 Revolute + 1 Prismatic + 1 Revolute | 4 | Cylindrical | High | Low-Moderate | High |
| Articulated | 6 Revolute | 6 | Complex/Spherical-like | Moderate-High | Moderate-High | Moderate-High |
| Delta (Parallel) | 3+ Parallel linkages | 3-4 (typical) | Small Dome | Very High | Low | Moderate-High |
| Cylindrical | 1 Revolute + 2 Prismatic | 3 | Cylindrical Shell | Moderate | Moderate | Moderate |

### Forward Kinematics

Forward kinematics computes the end-effector's position and orientation given known joint angles/displacements. For a serial manipulator, this is computed via successive coordinate transformations along the kinematic chain, commonly using the **Denavit-Hartenberg (DH) convention**.

**DH Transformation Matrix** between consecutive links:

$${}^{i-1}T_i =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i \cos\alpha_i & \sin\theta_i \sin\alpha_i & a_i \cos\theta_i \\
\sin\theta_i & \cos\theta_i \cos\alpha_i & -\cos\theta_i \sin\alpha_i & a_i \sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

where $\theta_i$ is the joint angle, $d_i$ is the link offset, $a_i$ is the link length, and $\alpha_i$ is the link twist — the four DH parameters describing the geometric relationship between consecutive joint axes.

[Confirmed] The Denavit-Hartenberg convention is a standardized method for assigning coordinate frames to the links of a serial manipulator using four parameters per joint, enabling systematic computation of the overall transformation from base to end-effector as the product of successive homogeneous transformation matrices.

The full forward kinematics transformation from base to end-effector is the matrix product:

$${}^{0}T_n = {}^{0}T_1 \cdot {}^{1}T_2 \cdot {}^{2}T_3 \cdots {}^{n-1}T_n$$

**Example** — simplified forward kinematics for a 2-link planar arm (2 DoF, for illustration):

```python
import numpy as np

def forward_kinematics_2link(theta1, theta2, L1, L2):
    """
    Computes end-effector (x, y) position for a 2-link planar
    revolute arm given joint angles theta1, theta2 (radians)
    and link lengths L1, L2.
    """
    x = L1 * np.cos(theta1) + L2 * np.cos(theta1 + theta2)
    y = L1 * np.sin(theta1) + L2 * np.sin(theta1 + theta2)
    return x, y

# Example: 90-degree shoulder, -45-degree elbow
x, y = forward_kinematics_2link(
    theta1=np.radians(90),
    theta2=np.radians(-45),
    L1=0.5, L2=0.4
)
print(f"End-effector position: ({x:.3f}, {y:.3f}) meters")
```

### Inverse Kinematics

Inverse kinematics (IK) computes the joint angles required to achieve a desired end-effector pose — the inverse problem of forward kinematics.

**Key Points**

- Unlike forward kinematics, inverse kinematics often has multiple valid solutions (e.g., "elbow up" vs. "elbow down" configurations) or, for poses outside the workspace, no solution at all
- Closed-form (analytical) IK solutions exist for manipulators with a spherical wrist (where the last three joint axes intersect at one point), since this geometry decouples the position and orientation sub-problems
- Manipulators without this decoupled geometry, or with redundant DoF (more than 6 joints), typically require numerical/iterative IK solvers

```mermaid
flowchart TD
    A[Desired End-Effector Pose] --> B{Spherical Wrist Geometry?}
    B -->|Yes| C[Decouple Position and Orientation Sub-problems]
    C --> D[Analytical/Closed-Form Solution]
    B -->|No, or Redundant DoF| E[Numerical/Iterative Solver]
    E --> F[Jacobian-Based Methods: e.g. Damped Least Squares]
    D --> G[Joint Angle Solution Set]
    F --> G
    G --> H{Multiple Solutions Exist?}
    H -->|Yes| I[Select via Cost Function: e.g. Minimize Joint Travel]
    H -->|No| J[Apply Solution]
    I --> J
```

[Inference] Numerical IK solvers based on Jacobian methods are generally preferred over analytical solutions for redundant manipulators (7+ DoF) because a closed-form solution to the inverse kinematics equations becomes intractable to derive symbolically as the number of joints and possible configurations increases, whereas iterative methods scale more practically to arbitrary kinematic chains at the cost of computational overhead per solve and potential convergence to local rather than global solutions.

**Example** conceptual damped least-squares IK iteration:

```python
import numpy as np

def ik_step_damped_least_squares(jacobian, error, damping=0.1):
    """
    One iteration of damped least-squares (Levenberg-Marquardt-style)
    inverse kinematics update.

    jacobian: (6 x n) manipulator Jacobian matrix
    error: (6,) pose error vector (position + orientation error)
    damping: damping factor lambda for numerical stability
    """
    J = jacobian
    JT = J.T
    n_joints = J.shape[1]
    damped_term = JT @ np.linalg.inv(
        J @ JT + (damping ** 2) * np.eye(J.shape[0])
    )
    delta_theta = damped_term @ error
    return delta_theta  # joint angle update
```

### Degrees of Freedom and Redundancy

A manipulator is described as **kinematically redundant** when it has more DoF than required to achieve arbitrary poses in its task space (more than 6 for general 3D positioning and orientation tasks).

[Confirmed] Redundant degrees of freedom in a manipulator provide additional solution flexibility, allowing the robot to achieve a desired end-effector pose while simultaneously satisfying secondary objectives such as obstacle avoidance or joint limit avoidance, at the cost of a more complex inverse kinematics problem with an infinite family of solutions rather than a finite discrete set.

### Robot Selection Criteria Matrix

| Task Requirement | Recommended Robot Type |
| --- | --- |
| High-speed planar pick-and-place | SCARA or Delta |
| Complex 3D orientation (welding, spray painting) | Articulated (6-DoF) |
| Heavy payload over large flat work area | Cartesian |
| Ultra-high-speed light sorting | Delta |
| High positional precision along fixed axes | Cartesian |
| Vertical insertion assembly (electronics) | SCARA |
| Obstacle-dense workspace requiring path flexibility | Redundant articulated (7-DoF) |

**Conclusion**

Industrial robot classification follows directly from kinematic structure — the type, number, and arrangement of joints — which in turn determines workspace geometry, achievable speed, payload capacity, and precision. Forward kinematics (joint angles to pose) and inverse kinematics (pose to joint angles) form the mathematical foundation for programming and controlling any of these robot types, with the Denavit-Hartenberg convention providing the standard systematic framework for forward kinematic modeling of serial manipulators.

**Related Topics**

- Robot dynamics and torque control (as distinct from kinematics)
- Trajectory planning and path interpolation for industrial robots
- Collaborative robot (cobot) safety standards (ISO/TS 15066) and force limiting
- Robot workspace and singularity analysis
- Denavit-Hartenberg parameter derivation for specific robot geometries
- Robot end-effector and gripper design for varied industrial payloads