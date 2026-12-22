## Industrial Robot Types and Kinematics


An **industrial robot** is, per ISO 8373, an automatically controlled, reprogrammable, multipurpose manipulator programmable in three or more axes, which may be fixed in place or mobile, for use in industrial automation applications. **Kinematics** is the geometry of motion without regard to forces: it describes how joint variables (angles or linear displacements) map to the position and orientation of the robot's tool, and the reverse. Together, robot type and kinematic structure determine the work envelope, payload, speed, accuracy, singularity behavior, and the integration effort with a PLC or motion controller.

This reference covers robot classifications and mechanical architectures (Cartesian, SCARA, articulated, delta, collaborative, and others), coordinate frames and pose representation, forward and inverse kinematics with worked derivations, velocity kinematics (the Jacobian), singularities, workspace and redundancy, kinematic calibration, how kinematics is exposed in PLC and controller programming, and selection and integration guidance.

> Disclaimer: Specifications (payload, reach, speed, repeatability) are typical ranges and vary widely by manufacturer and model. Conventions (Denavit-Hartenberg variants, Euler angle orders, joint zero positions, sign conventions) differ among vendors; always verify the convention in the vendor documentation. Safety-related behavior must be validated against the applicable risk assessment and standards.

---

### Robot Classification

#### By Mechanical Architecture

| Type | Typical axes | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| **Cartesian (gantry)** | 2–4 (X, Y, Z, optional rotation) | Simple kinematics, high stiffness, large rectangular envelope, scalable payload | Large footprint, moving mass of stacked axes |
| **SCARA** | 4 (two rotary in plane, Z linear, tool rotation) | Fast planar motion, compliance in the horizontal plane, high repeatability | Limited reach and vertical stroke, limited tool orientation |
| **Articulated (6-axis)** | 5–7 | Large reach, full 3D pose control, flexible orientation | Complex kinematics, singularities, lower stiffness than Cartesian |
| **Delta (parallel)** | 3–4 | Very high speed and acceleration with light payloads | Small dome-shaped envelope, light payload |
| **Collaborative (cobot)** | 5–7 (usually 6 or 7) | Designed for operation near people, easy teaching, force/torque sensing | Lower speed and payload than traditional robots of similar size |
| **Cylindrical** | 3 | Simple, compact | Limited use today, mostly legacy |
| **Polar (spherical)** | 3 | Long reach in one direction | Largely legacy |
| **Dual-arm / humanoid-type** | 12–14+ | Human-like workspaces | Complex programming and coordination |
| **Hexapod (Stewart platform)** | 6 linear actuators | High stiffness, precision positioning | Small workspace, complex forward kinematics |
| **Mobile manipulator** | Base plus arm | Extended workspace | Localization and combined-motion complexity |

#### By Kinematic Structure

- **Serial kinematics**: joints connected in a chain from base to tool. Large workspace relative to size; errors accumulate along the chain; the inverse kinematics are the harder problem in general, forward kinematics is straightforward.
- **Parallel kinematics**: several chains connect the base to the same platform. High stiffness and low moving mass; smaller workspace; usually the inverse kinematics are simpler and the forward kinematics are harder.
- **Hybrid kinematics**: combinations such as a delta with a serial wrist.

#### By Joint Type

| Joint | Symbol | Variable |
| --- | --- | --- |
| **Revolute (R)** | Rotary | Angle $\theta$ |
| **Prismatic (P)** | Linear | Displacement $d$ |
| **Spherical, universal** | Multi-DOF | Typically decomposed into revolute joints |

Robot structures are often named by their joint sequence from the base, such as **PPP** (Cartesian), **RRP** (SCARA, with the vertical axis prismatic), and **RRRRRR** (6-axis articulated).

#### By Application Role

| Role | Typical robot choice |
| --- | --- |
| High-speed packaging and sorting | Delta, SCARA |
| Small-parts assembly, screw driving, dispensing | SCARA, small Cartesian |
| Welding, painting, material handling, machine tending | 6-axis articulated |
| Palletizing | 4-axis articulated (palletizer), Cartesian gantry |
| Heavy payload handling | Large articulated, gantry |
| Collaborative assembly, light machine tending | Cobot |
| Precision positioning, simulation, testing | Hexapod |
| Large-area linear transfer | Gantry |

---

### Degrees of Freedom and Mobility

The **degrees of freedom (DOF)** of a rigid body in space is 6: three translations and three rotations. A robot needs at least six independent joints to reach an arbitrary pose in its workspace. Robots with fewer joints (SCARA, palletizers, Cartesian) cover tasks whose pose requirements are reduced (for example, vertical-axis orientation only), and robots with more than six joints are **redundant**.

#### Grübler–Kutzbach Mobility

For a mechanism with $N$ links (including the fixed base), $J$ joints, each joint $i$ having $f_i$ degrees of freedom, in a space of dimension $\lambda$ ($\lambda = 6$ for spatial mechanisms, 3 for planar):

$$M = \lambda\,(N - 1 - J) + \sum_{i=1}^{J} f_i$$

**Serial 6R robot**: $N = 7$ (base plus 6 links), $J = 6$, $f_i = 1$:

$$M = 6(7 - 1 - 6) + 6 = 6$$

**Delta robot (3-DOF translational)**: commonly described with 3 actuated revolute joints, 3 parallelogram arms (each parallelogram constrains rotation), and a platform; the formula with the standard link and joint counting for parallelograms (spherical or universal joint equivalents) yields 3 translational DOF for the platform, while the traditional formula is known to need care for mechanisms with special geometry (overconstraint) [Inference: the general formula can mispredict mobility for overconstrained mechanisms, such as the delta, whose parallelograms are a special geometry].

#### Redundancy

| Case | Definition | Consequence |
| --- | --- | --- |
| **Non-redundant** | DOF equals task DOF | Finite set of inverse kinematics solutions |
| **Redundant** | DOF exceeds task DOF (for example a 7-axis arm for a 6D pose task) | Infinite solutions, a null-space for secondary objectives (obstacle avoidance, joint limits, singularity avoidance) |
| **Deficient** | DOF less than task DOF | Cannot reach arbitrary poses (SCARA for full 6D pose) |

---

### Coordinate Frames and Pose Representation

#### Frames in a Robot Cell

| Frame | Description |
| --- | --- |
| **World (cell) frame** | Common reference for the whole cell, tied to the floor or a fixture |
| **Base frame** | Origin at the robot base; the kinematic equations are expressed here by default |
| **Joint frames** | Frames attached to each link (for example by the Denavit-Hartenberg convention) |
| **Flange (mechanical interface) frame** | Frame at the robot's tool mounting flange |
| **Tool frame (TCP)** | Tool Center Point frame, offset from the flange to the working point of the tool |
| **User / work object frame** | Frame fixed to a workpiece, fixture, pallet, or conveyor |
| **Camera frame** | Frame of a vision sensor, related to the robot through hand-eye calibration |

#### Homogeneous Transformation

A rigid transformation (rotation $R$ and translation $\mathbf{p}$) between frames is represented by a $4\times4$ homogeneous matrix:

$${}^{A}T_{B} = \begin{bmatrix} {}^{A}R_{B} & {}^{A}\mathbf{p}_{B} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

The matrix ${}^{A}T_{B}$ expresses the pose of frame $B$ in frame $A$ and maps a point $\mathbf{q}_B$ expressed in $B$ to $A$:

$$\begin{bmatrix}\mathbf{q}_A \\ 1\end{bmatrix} = {}^{A}T_{B}\begin{bmatrix}\mathbf{q}_B \\ 1\end{bmatrix}$$

Transformations chain by multiplication, and the inverse has a closed form:

$${}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C}, \qquad \bigl({}^{A}T_{B}\bigr)^{-1} = \begin{bmatrix} R^{T} & -R^{T}\mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

The rotation matrix $R$ is orthonormal: $R^{T}R = I$ and $\det R = +1$ (the group SO(3)).

#### Elementary Rotations

$$R_x(\alpha) = \begin{bmatrix} 1 & 0 & 0 \\ 0 & \cos\alpha & -\sin\alpha \\ 0 & \sin\alpha & \cos\alpha \end{bmatrix},\;
R_y(\beta) = \begin{bmatrix} \cos\beta & 0 & \sin\beta \\ 0 & 1 & 0 \\ -\sin\beta & 0 & \cos\beta \end{bmatrix},\;
R_z(\gamma) = \begin{bmatrix} \cos\gamma & -\sin\gamma & 0 \\ \sin\gamma & \cos\gamma & 0 \\ 0 & 0 & 1 \end{bmatrix}$$

#### Orientation Representations

| Representation | Parameters | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Rotation matrix** | 9 (with 6 constraints) | No singularities, direct composition | Redundant, numerical drift |
| **Euler angles (e.g. ZYX, ZYZ)** | 3 | Compact, human-readable | Gimbal lock singularity, convention dependence |
| **Roll-Pitch-Yaw (RPY)** | 3 | Intuitive | Convention-dependent, gimbal lock at pitch $\pm 90^\circ$ |
| **Axis-angle (rotation vector)** | 3 or 4 | Intuitive geometry | Ambiguity at $0$ and $\pi$ |
| **Unit quaternion** | 4 (with unit norm) | No gimbal lock, smooth interpolation (slerp), efficient | Double cover ($q$ and $-q$ are the same rotation), less intuitive |

Vendors differ: ABB uses quaternions in `robtarget`, FANUC uses W-P-R (Yaw-Pitch-Roll) angles, KUKA uses A-B-C angles (Z-Y-X Euler), and Universal Robots uses a rotation vector (axis-angle) in the pose representation. Confirm the convention and unit (degrees or radians) before exchanging poses between a PLC and a robot controller.

**ZYX Euler (yaw $\gamma$, pitch $\beta$, roll $\alpha$) composition** (rotating about fixed axes in the order X, then Y, then Z, equivalently intrinsic Z-Y'-X''):

$$R = R_z(\gamma)\,R_y(\beta)\,R_x(\alpha)$$

**Extraction** (with $R_{ij}$ as row $i$, column $j$ entries, valid away from $\cos\beta = 0$):

$$\beta = -\arcsin R_{31}, \qquad \alpha = \text{atan2}(R_{32}, R_{33}), \qquad \gamma = \text{atan2}(R_{21}, R_{11})$$

At $\beta = \pm 90^\circ$ (gimbal lock), $\alpha$ and $\gamma$ are not separately determined; only their sum or difference is.

**Quaternion** $q = (w, x, y, z)$ from axis $\hat{\mathbf{n}}$ and angle $\theta$:

$$q = \bigl(\cos\tfrac{\theta}{2},\ \hat{n}_x\sin\tfrac{\theta}{2},\ \hat{n}_y\sin\tfrac{\theta}{2},\ \hat{n}_z\sin\tfrac{\theta}{2}\bigr), \qquad \lVert q\rVert = 1$$



---

### Forward Kinematics

**Forward kinematics (FK)** computes the tool pose from the joint variables:

$${}^{0}T_{n}(\mathbf{q}) = {}^{0}T_{1}(q_1)\,{}^{1}T_{2}(q_2)\cdots{}^{n-1}T_{n}(q_n)$$

where $\mathbf{q} = (q_1, \ldots, q_n)$. For a serial robot, FK always has a unique closed-form answer.

#### Denavit–Hartenberg (DH) Convention

The DH convention describes each link with four parameters. Two variants exist: **standard (distal)** and **modified (proximal, Craig)**; they produce different parameter tables for the same robot.

**Standard DH** parameters for link $i$:

| Parameter | Meaning |
| --- | --- |
| $a_i$ | Link length: distance along $x_i$ from $z_{i-1}$ to $z_i$ |
| $\alpha_i$ | Link twist: angle about $x_i$ from $z_{i-1}$ to $z_i$ |
| $d_i$ | Link offset: distance along $z_{i-1}$ from $x_{i-1}$ to $x_i$ |
| $\theta_i$ | Joint angle: angle about $z_{i-1}$ from $x_{i-1}$ to $x_i$ |

The joint variable is $\theta_i$ for a revolute joint and $d_i$ for a prismatic joint. The link transformation in standard DH is:

$${}^{i-1}T_{i} = R_z(\theta_i)\,T_z(d_i)\,T_x(a_i)\,R_x(\alpha_i) = \begin{bmatrix} c\theta_i & -s\theta_i c\alpha_i & s\theta_i s\alpha_i & a_i c\theta_i \\ s\theta_i & c\theta_i c\alpha_i & -c\theta_i s\alpha_i & a_i s\theta_i \\ 0 & s\alpha_i & c\alpha_i & d_i \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

with $c = \cos$ and $s = \sin$.

**Modified DH** (Craig) uses ${}^{i-1}T_{i} = R_x(\alpha_{i-1})\,T_x(a_{i-1})\,R_z(\theta_i)\,T_z(d_i)$; its parameters are indexed differently, so tables cannot be swapped between conventions without conversion.

**Frame assignment rules (standard DH)**:

1. Axis $z_{i-1}$ lies along the axis of joint $i$.
2. Axis $x_i$ is perpendicular to both $z_{i-1}$ and $z_i$ and points from $z_{i-1}$ to $z_i$ (along their common normal). If the axes intersect, $x_i$ is perpendicular to the plane containing them.
3. Axis $y_i$ completes the right-handed frame.
4. The origin of frame $i$ lies at the intersection of $x_i$ with $z_i$.

#### Example 1: Planar 2R Arm

Link lengths $l_1$ and $l_2$, joint angles $\theta_1$ and $\theta_2$ in a plane:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2), \qquad y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2), \qquad \phi = \theta_1 + \theta_2$$

With $l_1 = 0.4\,\text{m}$, $l_2 = 0.3\,\text{m}$, $\theta_1 = 30^\circ$, $\theta_2 = 45^\circ$:

- $x = 0.4\cos30^\circ + 0.3\cos75^\circ = 0.3464 + 0.0776 = 0.4240\,\text{m}$
- $y = 0.4\sin30^\circ + 0.3\sin75^\circ = 0.2000 + 0.2898 = 0.4898\,\text{m}$

#### Example 2: SCARA (RRP + Tool Rotation)

A SCARA has two parallel vertical revolute axes, a vertical prismatic axis, and a vertical tool-rotation axis. With link lengths $l_1$ and $l_2$, joint angles $\theta_1,\theta_2$, vertical displacement $d_3$ (positive downward in many designs, so check sign), and tool rotation $\theta_4$:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2), \qquad y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2), \qquad z = z_0 - d_3, \qquad \psi = \theta_1 + \theta_2 - \theta_4 \ \ \text{(sign convention dependent)}$$

The tool yaw $\psi$ is a combination of the three vertical rotary axes; the convention for the sign of $\theta_4$ varies between vendors.

#### Example 3: Anthropomorphic Arm (3 Joints for Position)

For an arm with a waist rotation $\theta_1$ about the vertical axis, and shoulder and elbow rotations $\theta_2,\theta_3$ in a vertical plane, with link lengths $l_2$ (upper arm) and $l_3$ (forearm), shoulder height $d_1$ above the base, the wrist center position is:

$$r = l_2\cos\theta_2 + l_3\cos(\theta_2+\theta_3), \qquad z = d_1 + l_2\sin\theta_2 + l_3\sin(\theta_2+\theta_3)$$



$$x = r\cos\theta_1, \qquad y = r\sin\theta_1$$

(here $\theta_2$ is measured from the horizontal, and the convention differs among robots).

#### Example 4: 6-Axis Articulated Robot with Spherical Wrist

Most industrial 6-axis robots (a common design) use a **spherical wrist**: the last three joint axes intersect at one point, the **wrist center** $\mathbf{p}_w$. The first three joints (the **arm**) position the wrist center; the last three joints (the **wrist**) orient the tool. This **decoupling** (Pieper's condition) allows closed-form inverse kinematics.

```mermaid
flowchart LR
    B["Base"] -->|"J1 rotation about vertical axis"| S["Shoulder"]
    S -->|"J2 rotation"| U["Upper arm"]
    U -->|"J3 rotation"| F["Forearm"]
    F -->|"J4 roll"| W1["Wrist link 1"]
    W1 -->|"J5 pitch"| W2["Wrist link 2"]
    W2 -->|"J6 roll"| T["Flange and tool"]
    S -. "Arm joints J1-J3 position the wrist center" .-> F
    W1 -. "Wrist joints J4-J6 orient the tool" .-> T
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Six-axis articulated robot with spherical wrist, schematic (svg_diagram)</title>
<rect x="0" y="0" width="780" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Six-axis articulated robot with spherical wrist, schematic (svg_diagram)</text>
<rect x="90" y="270" width="120" height="30" fill="#d9d9d9" stroke="#555555" />
<text x="150" y="290" text-anchor="middle" font-size="11" fill="#111111">Base</text>
<line x1="150" y1="270" x2="150" y2="210" stroke="#1f4e79" stroke-width="10" stroke-linecap="round" />
<circle cx="150" cy="270" r="9" fill="#ffffff" stroke="#c55a11" stroke-width="2.5" />
<text x="110" y="262" text-anchor="end" font-size="11" fill="#c55a11">J1</text>
<circle cx="150" cy="210" r="9" fill="#ffffff" stroke="#c55a11" stroke-width="2.5" />
<text x="130" y="206" text-anchor="end" font-size="11" fill="#c55a11">J2</text>
<line x1="150" y1="210" x2="300" y2="110" stroke="#38761d" stroke-width="10" stroke-linecap="round" />
<text x="205" y="148" font-size="11" fill="#111111" transform="rotate(-34 205,148)">Upper arm l2</text>
<circle cx="300" cy="110" r="9" fill="#ffffff" stroke="#c55a11" stroke-width="2.5" />
<text x="300" y="92" text-anchor="middle" font-size="11" fill="#c55a11">J3</text>
<line x1="300" y1="110" x2="460" y2="130" stroke="#38761d" stroke-width="10" stroke-linecap="round" />
<text x="375" y="108" text-anchor="middle" font-size="11" fill="#111111">Forearm l3</text>
<circle cx="460" cy="130" r="11" fill="#fff2cc" stroke="#c55a11" stroke-width="2.5" />
<text x="460" y="108" text-anchor="middle" font-size="11" fill="#c55a11">J4, J5, J6 intersect</text>
<text x="460" y="94" text-anchor="middle" font-size="11" fill="#c55a11">at the wrist center p_w</text>
<line x1="460" y1="130" x2="520" y2="160" stroke="#1f4e79" stroke-width="8" stroke-linecap="round" />
<rect x="520" y="150" width="30" height="22" fill="#cfe2f3" stroke="#1f4e79" transform="rotate(27 535,161)" />
<text x="580" y="170" font-size="11" fill="#111111">Flange and tool (TCP)</text>
<rect x="590" y="220" width="170" height="90" fill="#f9f9f9" stroke="#999999" />
<text x="675" y="240" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Decoupling</text>
<text x="675" y="258" text-anchor="middle" font-size="11" fill="#111111">J1-J3: wrist center position</text>
<text x="675" y="276" text-anchor="middle" font-size="11" fill="#111111">J4-J6: tool orientation</text>
<text x="675" y="294" text-anchor="middle" font-size="11" fill="#111111">Closed-form IK</text>
</svg>

---

### Inverse Kinematics

**Inverse kinematics (IK)** computes joint variables that realize a desired tool pose:

$$\mathbf{q} = f^{-1}({}^{0}T_{n}^{desired})$$

Properties of IK in general: solutions may be **multiple** (different joint configurations reach the same pose), **none** (target outside the workspace), or **infinite** (redundant robots or singular configurations). Solution methods are either analytic (closed-form) or numerical (iterative).

#### Example 1: Planar 2R Arm, Closed-Form

Given target $(x, y)$, the distance squared $r^2 = x^2 + y^2$. By the law of cosines:

$$\cos\theta_2 = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1\,l_2} = D$$

A solution exists only if $|D| \le 1$ (the target is within the annulus $|l_1 - l_2| \le r \le l_1 + l_2$). The two solutions ("elbow up" and "elbow down"):

$$\theta_2 = \pm\arccos D, \qquad \theta_1 = \text{atan2}(y, x) - \text{atan2}\bigl(l_2\sin\theta_2,\; l_1 + l_2\cos\theta_2\bigr)$$

**Numeric example**: $l_1 = 0.4$, $l_2 = 0.3$, target $(0.4240, 0.4898)$ (from the FK example):

- $x^2 + y^2 = 0.1798 + 0.2399 = 0.4197$
- $D = (0.4197 - 0.16 - 0.09)/(2 \cdot 0.4 \cdot 0.3) = 0.1697/0.24 = 0.7071$, so $\theta_2 = \pm 45^\circ$.
- For $\theta_2 = +45^\circ$: $\theta_1 = \text{atan2}(0.4898, 0.4240) - \text{atan2}(0.3\sin45^\circ,\ 0.4 + 0.3\cos45^\circ) = 49.1^\circ - \text{atan2}(0.2121, 0.6121) = 49.1^\circ - 19.1^\circ = 30.0^\circ$. This recovers the original joint angles.
- For $\theta_2 = -45^\circ$: $\theta_1 = 49.1^\circ - \text{atan2}(-0.2121, 0.6121) = 49.1^\circ + 19.1^\circ = 68.2^\circ$ (the other elbow configuration).

#### Example 2: SCARA IK

Using the planar 2R solution for $\theta_1,\theta_2$ from the target $(x,y)$, then:

$$d_3 = z_0 - z, \qquad \theta_4 = \theta_1 + \theta_2 - \psi \ \ \text{(per the sign convention of FK above)}$$

A SCARA has two arm configurations (left-handed and right-handed), selectable by the controller.

#### Example 3: Anthropomorphic Arm Position IK

For target wrist-center position $(p_x, p_y, p_z)$:

1. Waist: $\theta_1 = \text{atan2}(p_y, p_x)$ (the other solution adds $180^\circ$ with the arm reaching backward).
2. Reduce to the vertical plane: $r = \sqrt{p_x^2 + p_y^2}$ and $s = p_z - d_1$ (use $-r$ for the backward solution).
3. Elbow: $\cos\theta_3 = \dfrac{r^2 + s^2 - l_2^2 - l_3^2}{2\,l_2\,l_3}$, giving elbow up or down: $\theta_3 = \pm\arccos(\cdot)$.
4. Shoulder: $\theta_2 = \text{atan2}(s, r) - \text{atan2}\bigl(l_3\sin\theta_3,\ l_2 + l_3\cos\theta_3\bigr)$.

#### Example 4: 6-Axis Arm with Spherical Wrist (Kinematic Decoupling)

Given the desired tool pose $({}^{0}R_6, {}^{0}\mathbf{p}_6)$ and a tool-flange offset $d_6$ along the final approach axis $\mathbf{z}_6$ (the last link offset in DH terms), the wrist center is:

$$\mathbf{p}_w = \mathbf{p}_6 - d_6\,{}^{0}R_6\,\hat{\mathbf{z}}$$

**Step 1, arm (J1–J3)**: solve $\theta_1,\theta_2,\theta_3$ so the arm positions $\mathbf{p}_w$ (as in the anthropomorphic arm example, with offsets if the robot's shoulder is offset from the base axis).

**Step 2, wrist (J4–J6)**: compute the rotation that the arm provides, ${}^{0}R_3(\theta_1,\theta_2,\theta_3)$, and the remaining rotation needed from the wrist:

$${}^{3}R_6 = \bigl({}^{0}R_3\bigr)^{T}\,{}^{0}R_6$$

The wrist angles $\theta_4,\theta_5,\theta_6$ follow from extracting Euler angles of ${}^{3}R_6$ in the wrist's rotation structure. For a typical ZYZ wrist-type structure:

$$\theta_5 = \text{atan2}\Bigl(\sqrt{r_{13}^2 + r_{23}^2},\ r_{33}\Bigr), \quad \theta_4 = \text{atan2}(r_{23}, r_{13}), \quad \theta_6 = \text{atan2}(r_{32}, -r_{31}) \quad (\theta_5 \neq 0, \pi)$$

with $r_{ij}$ the entries of ${}^{3}R_6$. The alternate solution (wrist "flip") uses $\theta_5 \to -\theta_5$, $\theta_4 \to \theta_4 + \pi$, $\theta_6 \to \theta_6 + \pi$. The specific expressions depend on the axis structure of the wrist and DH convention; this form corresponds to a ZYZ-type wrist.

**Counting solutions**: arm configurations (waist front or back: 2) × elbow (up or down: 2) × wrist (flip or no flip: 2) = up to **8 solutions** for a typical 6R spherical-wrist robot, reduced by joint limits.

#### Configuration Flags

Controllers expose which of the multiple solutions to use through **configuration flags** (such as ABB's `confdata`, KUKA's Status and Turn, FANUC's configuration string with FUT/NUT, and UR's selection of the closest solution). Joint-limit and multi-turn (axis turn) information resolves the choice between angles that differ by $360^\circ$ for axes with a range above $\pm180^\circ$. The same Cartesian target can be reached by different configurations, and a linear Cartesian move between two points is only possible if both points use the **same configuration**, with no singularity crossing in between.

| Flag concept | Typical meaning |
| --- | --- |
| Shoulder: front/back | Whether the arm reaches over the base or behind it |
| Elbow: up/down | Elbow orientation |
| Wrist: flip/no-flip | Sign of the wrist pitch angle |
| Turn / revolutions | Which multiple of $360^\circ$ for large-range joints |

#### Numerical IK

When no closed form exists (non-spherical-wrist 6R arms, 7-DOF, general kinematic structures), IK uses iterative methods with the Jacobian (defined in the next section). With pose error vector $\mathbf{e}$ (position and orientation error) and Jacobian $J(\mathbf{q})$:

| Method | Update | Properties |
| --- | --- | --- |
| **Newton–Raphson (Jacobian inverse)** | $\Delta\mathbf{q} = J^{-1}\mathbf{e}$ | Fast convergence near the solution; fails near singularities |
| **Pseudo-inverse** | $\Delta\mathbf{q} = J^{+}\mathbf{e}$, $J^{+} = J^{T}(JJ^{T})^{-1}$ | Handles redundancy (minimum-norm step) |
| **Damped least squares (Levenberg–Marquardt)** | $\Delta\mathbf{q} = J^{T}(JJ^{T} + \lambda^2 I)^{-1}\mathbf{e}$ | Robust near singularities, with some residual error |
| **Jacobian transpose** | $\Delta\mathbf{q} = \alpha J^{T}\mathbf{e}$ | Simple, no inversion; slow convergence |
| **Optimization-based** | Minimize cost with constraints (joint limits, collision) | Flexible; heavier computation |

Numerical IK depends on the initial guess (typically the current joint state) and may converge to a different solution than expected or fail to converge; always check the final error and joint limits.

---

### Velocity Kinematics and the Jacobian

#### Definition

The **Jacobian** $J(\mathbf{q})$ maps joint velocities to the tool's linear and angular velocities:

$$\begin{bmatrix}\mathbf{v} \\ \boldsymbol{\omega}\end{bmatrix} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

$J$ is $6\times n$ for an $n$-joint robot. Its columns for a revolute joint $i$ (using the geometric Jacobian) are:

$$J_i = \begin{bmatrix} \mathbf{z}_{i-1}\times(\mathbf{p}_n - \mathbf{p}_{i-1}) \\ \mathbf{z}_{i-1} \end{bmatrix}, \qquad \text{prismatic: } J_i = \begin{bmatrix} \mathbf{z}_{i-1} \\ \mathbf{0} \end{bmatrix}$$

where $\mathbf{z}_{i-1}$ is the joint axis and $\mathbf{p}_{i-1}$ the joint origin, both expressed in the base frame, and $\mathbf{p}_n$ is the tool position.

#### Example: Planar 2R Jacobian

For the linear velocity of the tip in the plane:

$$J = \begin{bmatrix} -l_1\sin\theta_1 - l_2\sin(\theta_1+\theta_2) & -l_2\sin(\theta_1+\theta_2) \\ l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2) & l_2\cos(\theta_1+\theta_2) \end{bmatrix}$$

Its determinant is:

$$\det J = l_1\,l_2\,\sin\theta_2$$

which vanishes at $\theta_2 = 0$ (arm fully extended) and $\theta_2 = \pm 180^\circ$ (arm folded back): the singular configurations.

#### Uses of the Jacobian

| Use | Relation |
| --- | --- |
| **Resolved-rate motion control** | $\dot{\mathbf{q}} = J^{-1}\mathbf{v}_{desired}$ for Cartesian straight-line motion |
| **Static force mapping** | $\boldsymbol{\tau} = J^{T}\mathbf{F}$ (joint torques to produce tool wrench $\mathbf{F}$ when no motion) |
| **Manipulability** | $w = \sqrt{\det(JJ^{T})}$ measures how far a configuration is from a singularity |
| **Condition number** | $\kappa(J) = \sigma_{max}/\sigma_{min}$, large near singularities |
| **Numerical IK** | Iterative updates described above |
| **Collision / external force estimation** | Mapping joint torque deviations to Cartesian forces |

#### Acceleration

Differentiating gives the tool acceleration:

$$\ddot{\mathbf{x}} = J\,\ddot{\mathbf{q}} + \dot{J}\,\dot{\mathbf{q}}$$

The $\dot{J}\dot{\mathbf{q}}$ term (velocity-product terms) matters for fast motion and for model-based control.

---

### Singularities

A **singularity** is a configuration where the Jacobian loses rank: the tool cannot move in some Cartesian direction regardless of joint velocities, and conversely a small Cartesian velocity demands unbounded joint velocities near the singularity.

#### Types

| Type | Description |
| --- | --- |
| **Boundary (workspace-edge) singularity** | Arm fully extended or folded; at the edge of the workspace |
| **Interior singularity** | Inside the workspace where two or more joint axes align |

#### Typical Singularities of a 6-Axis Spherical-Wrist Robot

| Singularity | Condition | Effect |
| --- | --- | --- |
| **Wrist singularity** | $\theta_5 = 0$ (J4 and J6 axes collinear) | Only the sum $\theta_4 + \theta_6$ is determined; one rotational DOF lost; joints J4 and J6 may spin rapidly in opposite directions in a Cartesian path |
| **Elbow (arm-extension) singularity** | Arm stretched out or folded so the wrist center lies on the limit of reach ($\theta_3$ at its extended value) | Loss of radial velocity capability |
| **Shoulder (overhead) singularity** | Wrist center on the axis of J1 | Joint J1 can take any value; J1 may swing rapidly for small Cartesian motion |

#### Behavior Near a Singularity

Using the damped pseudo-inverse $\dot{\mathbf{q}} = J^{T}(JJ^{T}+\lambda^2 I)^{-1}\mathbf{v}$, joint velocities stay bounded with a small tracking error in the singular direction. Practical controller behavior: speed reduction near singularities, an alarm ("singularity" or "joint speed limit exceeded"), or a stop. For programming:

- Keep the tool away from singular poses by changing the tool orientation or robot placement.
- Use joint-space (PTP) motion to pass through or around singular regions, since the joint motion does not require inverting the Jacobian.
- Reposition the workpiece or the robot base so key operations do not lie near the shoulder axis or fully extended arm.
- Use wrist configurations with J5 well away from $0$ (for example, mounting the tool with a $90^\circ$ bend so the nominal pose has $\theta_5$ near $90^\circ$).

#### Manipulability Example (Planar 2R)

$$w = |\det J| = l_1 l_2 |\sin\theta_2|$$

Maximum at $\theta_2 = 90^\circ$ (the "best" posture for isotropic motion) and zero at full extension.

---

### Workspace

#### Definitions

| Term | Meaning |
| --- | --- |
| **Reachable workspace** | All positions the tool point can reach with at least one orientation |
| **Dexterous workspace** | Positions reachable with every orientation (smaller than the reachable workspace) |
| **Work envelope** | Manufacturer's published shape of the reachable region, with joint limits |
| **Usable workspace** | Reachable region excluding singularity neighborhoods, collisions, and cable or cell constraints |

#### Typical Workspace Shapes

| Type | Shape |
| --- | --- |
| Cartesian | Rectangular box |
| Cylindrical | Cylindrical shell |
| Polar | Spherical shell section |
| SCARA | Annular region in the plane extruded by the Z stroke |
| Articulated | Approximately spherical shell around the shoulder, with an inner dead zone near the base and axis |
| Delta | Dome or cylinder-like shape below the base |

**Planar 2R**: reachable workspace is the annulus $|l_1 - l_2| \le r \le l_1 + l_2$; if $l_1 = l_2$, it is a full disk.

**Articulated robot reach** is approximately $l_2 + l_3 + $ offsets measured from the shoulder axis (the J2 axis); manufacturers quote the maximum reach measured at the wrist center or at the flange. Always check how a published reach figure is defined.

#### Payload and Workspace

Rated payload is specified at a defined distance from the flange (a load center) and typically decreases with distance and with wrist orientation. Payload charts show allowable mass versus center-of-gravity offset. The load inertia about the wrist axes (J4–J6) is also limited; a long tool may exceed the permitted inertia even when the mass is within the rating.

---

### Robot Types in Depth

#### Cartesian (Gantry) Robots

- Axes are prismatic and mutually orthogonal; the kinematics are the identity: $\mathbf{p} = (q_1, q_2, q_3)$.
- Stiffness and accuracy are high, as there is no angular amplification of errors; payload and stroke scale with mechanical design.
- Programming is usually done in the PLC motion environment with PLCopen blocks and coordinated groups, so the "robot controller" is often just the PLC.
- H-bot and CoreXY belt arrangements use a linear transform between motor coordinates and tool coordinates:

$$q_A = x + y, \qquad q_B = x - y$$

#### SCARA Robots

- Compliant in the horizontal plane (the structure is stiff vertically but selectively compliant horizontally), suited to insertion tasks.
- Typical cycle time for a standard pick-and-place cycle (25 mm up, 300 mm across, 25 mm down) is in the range of tenths of a second to about 0.5 s for common models [Inference: model dependent].
- Position repeatability commonly in the range of ±0.005 mm to ±0.05 mm for small to mid-size models [Inference: model dependent].
- Reach limited to the annulus; arm configuration (left or right) is a flag.

#### Articulated Robots

- The workhorse for welding, painting, machine tending, assembly, and handling, with 6 axes covering full pose.
- Common payload classes range from a few kilograms to several hundred kilograms, with reach from under 1 m to over 3 m.
- Repeatability is commonly ±0.02 to ±0.1 mm, but **absolute accuracy** (error relative to the commanded pose in space) is typically several times worse unless calibrated (see Calibration).
- Key variants: **5-axis** (no J6), **palletizing robots** (4-axis with parallelogram linkage to keep the tool horizontal), **long-reach** and **wall or ceiling mounted** versions, and **7-axis** redundant arms.

**Parallelogram linkage (palletizer)**: a four-bar linkage keeps the tool orientation constant relative to the base, so only position changes with J2/J3; the wrist adds a vertical-axis rotation. This reduces the DOF to 4 (X, Y, Z, yaw) and simplifies the kinematics to a SCARA-like or articulated planar structure.

#### Delta (Parallel) Robots

Three actuated revolute joints (on the base) drive three parallelogram arms that connect to a small platform; the parallelograms keep the platform parallel to the base, so the platform has pure translation. A fourth axis (a telescopic center shaft) adds tool rotation.

**Geometry**: base circumradius $R_b$ (actuator pivots), platform circumradius $R_p$, upper arm length $L$ (driven), lower parallelogram length $\ell$. The actuators are placed $120^\circ$ apart.

**Inverse kinematics (per arm $i$)**: the platform point $\mathbf{p} = (x, y, z)$ is rotated into the plane of arm $i$ (rotate by $-\phi_i$ about $z$, with $\phi_i = 0^\circ, 120^\circ, 240^\circ$). In the local frame of that arm, with platform offset reducing the effective base radius, $r = R_b - R_p$, the elbow joint $E$ travels on a circle of radius $L$ around the actuator pivot, in the arm plane, and the lower arm must have length $\ell$ to the platform attachment (which, because the parallelogram constrains orientation, can be reduced to a sphere of radius $\ell$ around the platform attachment point). The constraint:

$$(x_i' - r - L\cos\theta_i)^2 + y_i'^2 + (z - L\sin\theta_i)^2 = \ell^2 \quad \text{(sign conventions vary)}$$

where $(x_i', y_i')$ is the platform position in the arm's rotated frame. Since the elbow lies in the arm plane, the parallelogram's out-of-plane freedom is handled by the sphere term $y_i'^2$. This is solved for $\theta_i$ as a quadratic in $\tan(\theta_i/2)$; the solution with the elbow pointing outward is selected. The **forward kinematics** is the intersection of three spheres (a closed-form solution, with two solutions, the lower one used in practice).

**Properties**: very high acceleration (accelerations well above $10\,g$ for light delta robots [Inference: model dependent]), low moving mass, limited payload and rotation (the fourth axis is long and thin), and the workspace is smaller than the robot's footprint suggests. Delta robots often require conveyor tracking and vision for packaging.

#### Collaborative Robots (Cobots)

- Typically 6 or 7 revolute joints with joint torque sensors or motor current-based sensing, rounded geometry, and limited speed and force.
- Collaborative operation modes defined in ISO 10218 and ISO/TS 15066: **safety-rated monitored stop**, **hand guiding**, **speed and separation monitoring**, and **power and force limiting (PFL)**.
- Payload typically a few kilograms to about 30 kg; reach under about 1.9 m [Inference: product-line dependent].
- The collaborative property depends on the whole application (the tool, the workpiece, and the cell), not the robot alone; a risk assessment must cover sharp tools or heavy loads.
- Many cobots use offset-joint (non-spherical-wrist) geometries with closed-form IK for special structures, or numeric IK for general ones.

#### Redundant 7-Axis Arms

An additional joint provides a **null-space**: infinitely many joint configurations for the same tool pose. The null-space motion can be used for:

$$\dot{\mathbf{q}} = J^{+}\mathbf{v} + \bigl(I - J^{+}J\bigr)\,\dot{\mathbf{q}}_0$$

where $\dot{\mathbf{q}}_0$ is chosen to optimize a secondary objective (for example, maximizing manipulability, staying away from joint limits, or avoiding obstacles). The second term moves the joints without moving the tool.

#### Hexapod (Stewart Platform)

Six linear actuators connect a fixed base to a moving platform. **Inverse kinematics is simple and closed form**: each actuator length equals the distance between its base attachment $\mathbf{b}_i$ and the platform attachment transformed to the base frame:

$$\ell_i = \bigl\lVert \mathbf{p} + R\,\mathbf{a}_i - \mathbf{b}_i \bigr\rVert$$

where $\mathbf{a}_i$ is the attachment point in the platform frame, $R$ and $\mathbf{p}$ the platform orientation and position. **Forward kinematics** has no simple closed form and may have multiple solutions (up to 40 for the general Stewart platform) [Inference: the 40-solution bound is a published result for the general case], so it is typically solved numerically from a good initial guess.

#### Comparison

| Attribute | Cartesian | SCARA | Articulated | Delta | Cobot |
| --- | --- | --- | --- | --- | --- |
| DOF for pose | 3 (+1) | 3 position + yaw | 6 | 3 (+1) | 6 or 7 |
| Speed | Moderate–high | High | Moderate–high | Very high | Low–moderate |
| Payload | Wide range | Low–medium | Low–very high | Low | Low–medium |
| Footprint versus envelope | Large footprint | Compact | Compact | Moderate | Compact |
| Kinematic complexity | Trivial | Low | High | Moderate | Moderate–high |
| Orientation flexibility | Limited | Yaw only | Full | Limited | Full |
| Typical PLC integration | Native motion | Controller-based | Controller-based | Controller-based | Controller-based |

---

### Reference Frames and Tool Setup in Practice

#### Tool Center Point (TCP)

The TCP transformation ${}^{flange}T_{TCP}$ describes the position (and orientation) of the working point relative to the robot flange. The Cartesian pose the controller reports and commands is the pose of the TCP in the selected frame:

$${}^{base}T_{TCP} = {}^{base}T_{flange}(\mathbf{q})\;{}^{flange}T_{TCP}$$

An inaccurate TCP produces errors that grow with the tool's reorientation: a TCP error $\delta$ at the tool tip leads to a position error of up to about $\delta$ whenever the tool rotates about the TCP point. Common TCP calibration methods: the **four-point method** (touching the same fixed point from four different orientations and solving for the TCP offset), **orientation methods** (aligning the tool axes), and **measurement with external sensors**.

**Four-point TCP solution**: for each of $k \ge 4$ poses with flange rotation $R_k$ and position $\mathbf{p}_k$, the TCP offset $\mathbf{t}$ (in the flange frame) and the fixed point $\mathbf{c}$ (in the base frame) satisfy:

$$R_k\,\mathbf{t} + \mathbf{p}_k = \mathbf{c}$$

Subtracting equations for consecutive poses eliminates $\mathbf{c}$ and gives a linear system for $\mathbf{t}$, solved by least squares.

#### Work Object (User Frame) Setup

A work object or user frame is typically taught with three points (origin, a point on the X axis, a point on the XY plane) to define a coordinate system on a pallet, fixture, or conveyor. Poses stored relative to this frame remain valid when the fixture moves, requiring only the frame to be retaught.

$${}^{base}T_{point} = {}^{base}T_{user}\;{}^{user}T_{point}$$

#### Motion Types and Their Kinematic Meaning

| Motion type | Interpolation space | Path | Kinematics used |
| --- | --- | --- | --- |
| **Joint (PTP)** | Joint space | Curved in Cartesian space; unpredictable shape | Only joint limits and joint-level dynamics |
| **Linear (LIN)** | Cartesian space | Straight line of the TCP | IK at each interpolation step; subject to singularities and configuration constraints |
| **Circular (CIRC)** | Cartesian space | Arc through a via point | IK at each step |
| **Spline / blended path** | Cartesian | Smooth curve through points | IK at each step with blending |
| **Conveyor-tracked** | Moving user frame | Follows the conveyor | IK in a frame moving with the conveyor |

PTP is the fastest (each joint moves at its best capability, and all joints can be synchronized to finish together); LIN and CIRC are needed when the tool path matters (welding, dispensing, approach to a part).

#### Orientation Interpolation

Linear interpolation between two orientations is normally done with **spherical linear interpolation (slerp)** of quaternions, which gives constant angular velocity along the shortest arc:

$$q(t) = \frac{\sin\bigl((1-t)\Omega\bigr)}{\sin\Omega}\,q_0 + \frac{\sin(t\,\Omega)}{\sin\Omega}\,q_1, \qquad \cos\Omega = q_0\cdot q_1, \quad t\in[0,1]$$

Interpolating Euler angles component-by-component does not generally produce a constant-rate rotation about a fixed axis.

---

### Joint-Level Considerations

#### Joint Limits and Axis Range

Each joint has a travel range; some can exceed $\pm180^\circ$ (multi-turn) and some, such as J4 or J6 on many robots, can rotate more than one revolution. Cartesian motion that requires the wrist to rotate more than the permitted range triggers a limit error even though the Cartesian pose is geometrically reachable. Ensuring consistent turn counts between consecutive points avoids sudden large joint rotations ("wrist unwinding").

#### Joint Speed and the Cartesian Speed Limit

The achievable Cartesian speed depends on configuration. Using the Jacobian, the maximum tool speed in direction $\hat{\mathbf{u}}$ is limited by the joint with the smallest ratio of its speed limit to its demand:

$$v_{max} = \min_i \frac{\dot{q}_{i,max}}{\bigl|\bigl(J^{+}\hat{\mathbf{u}}\bigr)_i\bigr|}$$

Controllers scale down the path speed automatically when any joint would exceed its limit (path-speed reduction), so a programmed Cartesian speed is only a command ceiling.

#### Dynamics (Brief Overview)

Kinematics ignores forces. The robot's joint torques depend on dynamics:

$$\boldsymbol{\tau} = M(\mathbf{q})\,\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\,\dot{\mathbf{q}} + \mathbf{g}(\mathbf{q}) + \mathbf{f}(\dot{\mathbf{q}})$$

with inertia matrix $M$, Coriolis and centrifugal terms $C$, gravity $\mathbf{g}$, and friction $\mathbf{f}$. Payload and tool data entered in the controller (mass, center of gravity, inertia) feed this model; wrong payload data produces poor path accuracy, vibration, and false collision or overload faults.

---

### Accuracy, Repeatability, and Calibration

| Term | Definition |
| --- | --- |
| **Repeatability** | How closely the robot returns to the same taught pose in repeated motions; typically specified per ISO 9283 |
| **Absolute (pose) accuracy** | Difference between a commanded pose and the actual pose in space; includes kinematic model error |
| **Path accuracy and repeatability** | Deviation of the actual path from the commanded path (important for LIN and CIRC motion) |
| **Resolution** | Smallest commanded increment (encoder and gear limited) |

Repeatability is typically much better than absolute accuracy because systematic errors (kinematic parameter errors, link deflection, gearbox and encoder offsets, thermal growth) repeat in each visit to the same pose and so cancel in repeatability measurements.

#### Sources of Absolute Error

| Source | Notes |
| --- | --- |
| Kinematic parameter errors (link lengths, joint offsets, axis misalignment) | The dominant error in uncalibrated robots; the effect is magnified by reach |
| Joint compliance and gear deflection | Load- and pose-dependent |
| Link deflection under payload | Grows with payload and reach |
| Thermal expansion | Warm-up drift |
| Encoder and gearbox transmission errors | Periodic with joint angle |
| TCP, payload, and frame calibration errors | Application setup |

#### Kinematic Calibration

Calibration identifies the actual kinematic parameters (for example, DH parameter deviations $\Delta\boldsymbol{\phi}$) by measuring the tool pose at many configurations with an external instrument (laser tracker, camera-based system, or touch probe on a precision artifact) and minimizing the pose errors:

$$\min_{\Delta\boldsymbol{\phi}} \sum_{k=1}^{N} \bigl\lVert \mathbf{x}_{meas,k} - f(\mathbf{q}_k;\ \boldsymbol{\phi}_{nom}+\Delta\boldsymbol{\phi}) \bigr\rVert^2$$

solved by linearizing with the identification Jacobian $\partial f/\partial\boldsymbol{\phi}$ and iterating (least squares). Many vendors offer factory-calibrated models or software options that import measured parameter sets.

**Practical compensation**: for tasks needing absolute accuracy (offline-programmed paths, vision-guided placement without a local refinement), use a calibrated robot and a good TCP/frame setup, or correct the position locally with sensors (touch-sensing, vision feedback on the target).

#### Hand-Eye Calibration

Relating a camera to the robot requires solving for an unknown fixed transform $X$ (the camera pose in the flange frame for an eye-in-hand camera, or the camera in the base frame for a fixed camera). For eye-in-hand with robot poses $A_i$ (flange motions between stations) and camera-measured motions $B_i$ (of a calibration target):

$$A_i\,X = X\,B_i$$

This classical **AX = XB** problem is solved from at least two motions with non-parallel rotation axes, typically using many poses and a least-squares method. For a fixed camera, the equivalent form is $AX = ZB$ when the target is also mounted on the robot flange and both the camera-to-base transform $X$ and the target-to-flange transform $Z$ are unknown.

---

### Kinematics in PLC and Controller Integration

#### Integration Architectures

```mermaid
flowchart LR
    subgraph A["Architecture A: PLC as motion controller"]
        PLC1["PLC with motion kernel and kinematic transform library"] --> D1["Servo drives"]
    end
    subgraph B["Architecture B: Dedicated robot controller"]
        PLC2["PLC (cell master)"] <--> RC["Robot controller (kinematics, trajectory, safety)"]
        RC --> D2["Robot servo drives"]
    end
    subgraph C["Architecture C: Robot function in PLC runtime"]
        PLC3["PLC runtime with robotics library (kinematic models, Cartesian paths)"] --> D3["Servo drives or robot drive cabinet"]
    end
```

| Architecture | Description | Typical use |
| --- | --- | --- |
| **A: PLC as motion controller** | Kinematic transform runs in the PLC motion task for Cartesian, SCARA, delta, and similar | Machines where robots are part of the machine |
| **B: Dedicated robot controller with PLC as cell master** | The robot controller handles kinematics, path planning, and safety; PLC exchanges commands and status | Typical for articulated robots from robot manufacturers |
| **C: Robotics library inside the PLC runtime** | PLC vendor provides kinematic models and path planning inside the PLC environment | Integrated automation platforms with supported robot models |

#### PLC–Robot Interface Signals (Architecture B)

A typical exchange over a fieldbus (PROFINET, EtherNet/IP, EtherCAT, or others) includes:

| Direction | Typical signals |
| --- | --- |
| PLC → Robot | Program number or job select, start, stop, hold, reset, enable, speed override, handshake bits, target index or numeric pose data |
| Robot → PLC | Ready, running, in home position, error code, program done, current mode, position-reached flags, safe-zone flags |
| Process I/O | Gripper commands, sensor feedback, tool changer states |

**Handshake pattern**: the PLC sets a request bit with a job number; the robot acknowledges with a busy bit, executes, then sets a done bit; the PLC clears its request, and the robot clears done. Edge-based and level-based handshakes avoid missed pulses, and a timeout detects an unresponsive robot.

```pascal
// PLC-side handshake with a robot controller (job request pattern)
TYPE E_RobState : (R_IDLE, R_REQUEST, R_BUSY, R_DONE, R_FAULT); END_TYPE

VAR
    eRob          : E_RobState := R_IDLE;
    bStartJob     : BOOL;            // From machine sequence
    nJobNo        : INT;             // Job to execute
    // Interface bits (mapped to fieldbus)
    qJobRequest   : BOOL;            // PLC -> Robot
    qJobNumber    : INT;             // PLC -> Robot
    iRobBusy      : BOOL;            // Robot -> PLC
    iRobDone      : BOOL;            // Robot -> PLC
    iRobError     : BOOL;            // Robot -> PLC
    iRobReady     : BOOL;            // Robot -> PLC
    tAck          : TON;             // Acknowledge timeout
    tJob          : TON;             // Job execution timeout
    bJobComplete  : BOOL;
END_VAR

CASE eRob OF
R_IDLE:
    qJobRequest := FALSE;
    bJobComplete := FALSE;
    IF bStartJob AND iRobReady AND NOT iRobError THEN
        qJobNumber  := nJobNo;
        qJobRequest := TRUE;
        eRob := R_REQUEST;
    END_IF

R_REQUEST:
    tAck(IN := TRUE, PT := T#2S);
    IF iRobBusy THEN
        tAck(IN := FALSE);
        eRob := R_BUSY;
    ELSIF tAck.Q OR iRobError THEN
        tAck(IN := FALSE);
        eRob := R_FAULT;
    END_IF

R_BUSY:
    tJob(IN := TRUE, PT := T#30S);
    IF iRobDone THEN
        tJob(IN := FALSE);
        qJobRequest := FALSE;        // Drop request; robot clears Done
        bJobComplete := TRUE;
        eRob := R_DONE;
    ELSIF tJob.Q OR iRobError THEN
        tJob(IN := FALSE);
        eRob := R_FAULT;
    END_IF

R_DONE:
    IF NOT iRobDone AND NOT iRobBusy THEN
        eRob := R_IDLE;
    END_IF

R_FAULT:
    qJobRequest := FALSE;
    // Operator reset and recovery logic here
END_CASE
```

#### Passing Poses from the PLC to the Robot

When the PLC supplies targets (from vision, a recipe, or a palletizing routine), the data structure must match the robot's conventions:

| Item | Check |
| --- | --- |
| Units | mm versus m, degrees versus radians |
| Orientation format | Euler order, quaternion order (wxyz versus xyzw), rotation vector |
| Frame | Which user frame or base frame the pose refers to |
| Configuration data | Configuration flags and turn counts, or "closest solution" behavior |
| Data type and byte order | REAL versus LREAL, endianness, alignment in the fieldbus data block |
| Update and validity | Consistency (a valid flag, an increment counter) to avoid reading half-updated data |

```pascal
TYPE ST_RobotPose :
STRUCT
    X, Y, Z   : REAL;     // [mm] in user frame UF1
    A, B, C   : REAL;     // [deg] ZYX Euler (vendor convention: verify)
    Config    : INT;      // Vendor-specific configuration flags
    Valid     : BOOL;     // Set after all fields written
    Counter   : UINT;     // Incremented per new pose to detect updates
END_STRUCT
END_TYPE
```

#### Kinematic Transforms in the PLC Motion Environment (Architecture A and C)

Many PLC platforms provide **kinematic transformation** libraries for standard structures (Cartesian, SCARA, delta, six-axis, H-bot, polar) selectable by a configuration parameter. The application defines geometry (link lengths, offsets, base and tool transforms, joint limits, home positions), and the motion kernel performs the transform between the axes coordinate system (ACS) and the Cartesian machine coordinate system (MCS) each cycle. Programming then uses PLCopen Part 4 style coordinated motion in the Cartesian system:

```pascal
// Coordinated linear move of the TCP in Cartesian space (kinematic transform active in the group)
FB_Lin(AxisGroup := RobotGroup, Execute := bGo,
       Position := [X := 350.0, Y := 120.0, Z := 80.0, A := 0.0, B := 180.0, C := 0.0],
       Velocity := 800.0, Acceleration := 4000.0, Deceleration := 4000.0,
       Jerk := 40000.0, BufferMode := mcBlendingNext,
       CoordSystem := mcMcs);          // Machine/Cartesian coordinate system
```

Names such as `MC_MoveLinearAbsolute`, `MC_MoveCircularAbsolute`, `MC_MoveDirectAbsolute`, and coordinate system enumerations are defined by PLCopen Part 4 and vendor extensions; verify support and parameter names for the target platform.

#### Timing Aspects

- The kinematic transform (especially IK with trigonometric functions or numeric iteration) must complete within the motion task cycle; closed-form IK is cheap, numeric IK may need a faster CPU or a longer cycle.
- Path planning typically produces Cartesian setpoints at the interpolation rate; IK converts them to joint setpoints sent to drives every cycle.
- Robot controllers commonly use interpolation cycles of 1–8 ms with higher-rate servo loops in the drives [Inference: vendor dependent].

---

### Safety and Collaborative Aspects Related to Kinematics

- **Safe workspace restriction**: safety-rated axis range limiting and Cartesian zone monitoring (for example, restricted zones, tool orientation limits) are implemented in safety-rated controller functions; they depend on a validated kinematic model and TCP definition, so TCP and payload errors reduce the validity of the protection.
- **Safe tool speed**: Cartesian speed monitoring at the TCP uses forward kinematics; changing the tool without updating the TCP invalidates the limit.
- **Speed and separation monitoring**: protective separation distance depends on the robot's stopping distance and speed in the direction of the human; stopping distance varies with posture, payload, and speed, and must come from the manufacturer's data.
- **Power and force limiting**: collaborative contact force and pressure limits depend on the effective mass and geometry at the contact point, which are posture dependent. Application-level validation by measurement is required.
- **Standards**: ISO 10218-1 and ISO 10218-2 (industrial robots and integration), ISO/TS 15066 (collaborative operation), ISO 13849-1 (safety-related control system performance level), IEC 62061, and ISO 12100 (risk assessment) [Unverified: confirm current editions and any recent revisions or replacements before design]. Standards require a risk assessment of the complete application.

---

### Selection Guidance

| Requirement | Guidance |
| --- | --- |
| Fast planar pick and place of light parts | SCARA or delta; delta for the highest speed and lightest parts |
| Large rectangular area and heavy or long-stroke handling | Cartesian gantry |
| Full 3D reach and arbitrary tool orientation (welding, painting, machine tending) | 6-axis articulated |
| Palletizing | 4-axis palletizing robot, or gantry |
| Shared workspace with people, light assembly | Collaborative robot, after risk assessment |
| Tight absolute accuracy | Cartesian, hexapod, or calibrated articulated robot with sensing |
| Constrained spaces and obstacles | 7-axis redundant robot or a robot with a favorable envelope |
| Integration with an existing PLC motion platform | Prefer the robot types for which that platform has kinematic libraries |

**Sizing checks** (before selection): payload including tool and workpiece; load center and tool inertia versus wrist limits; reach to the farthest point including approach distance and orientation requirement; cycle time estimate from the path length and acceleration limits; repeatability and accuracy requirements versus specifications; protection class (dust, washdown, cleanroom); mounting (floor, wall, ceiling, inverted); cable routing and dress pack; and safety concept.

**Reach check example**: a six-axis robot with a 1.4 m maximum reach (wrist center measured from the J2 axis) must place parts at a distance 1.2 m horizontally from J1 at 0.3 m below shoulder height, using a 0.2 m long tool pointing downward. The wrist center is 0.2 m above the target, so it is at $r = 1.2\,\text{m}$ and $s = -0.1\,\text{m}$ relative to the shoulder, giving a distance $\sqrt{1.2^2 + 0.1^2} = 1.204\,\text{m} < 1.4\,\text{m}$: reachable, with a margin that keeps the elbow away from full extension (where $\theta_3 \to$ singular and the payload rating drops). Always check the vendor's work envelope diagram and load chart, since the quoted reach is not equally usable in all poses.

---

### Common Pitfalls

- Mixing DH conventions (standard versus modified) when transferring parameters between tools.
- Assuming Euler angle conventions, units, or quaternion ordering are the same between PLC and robot controller.
- Programming a linear move between points with different arm configurations or turn counts, which the controller rejects or resolves unpredictably.
- Placing the process near a wrist or shoulder singularity, causing sudden joint speed demands and path speed reduction.
- Using an uncalibrated TCP or wrong payload data, producing position error that grows with tool reorientation and poor dynamic behavior.
- Expecting absolute accuracy from a robot specified only for repeatability.
- Neglecting joint range limits and multi-turn axes in generated (offline) programs.
- Interpolating Euler angles directly instead of using proper orientation interpolation.
- Running numeric IK in a fast cycle without checking convergence, joint limits, and solution continuity between cycles.
- Forgetting that the delta robot's platform orientation is constrained, and the telescopic rotation axis has limited torque and inertia capability.
- Not validating safety zones after changing tools, payloads, or frames.

---

**Key Points**

- Robot types differ in kinematic structure: Cartesian (PPP), SCARA (RRP + rotation), articulated 6R, delta (parallel), cobots (mostly 6R or 7R), and hexapods (parallel). The structure determines workspace, speed, stiffness, and the complexity of kinematics.
- Forward kinematics (joints to pose) is a product of homogeneous transforms, such as those from Denavit-Hartenberg parameters; the result is unique for a serial robot.
- Inverse kinematics (pose to joints) may have several solutions (up to 8 for a 6R spherical-wrist robot), none, or infinitely many (redundant robots); closed-form solutions exist for spherical-wrist structures through arm/wrist decoupling, and numerical methods (Jacobian-based) handle the general case.
- The Jacobian relates joint velocity to tool velocity and joint torque to tool force; its rank loss defines singularities, where Cartesian motion demands extreme joint speeds.
- Joint (PTP) motion avoids IK-path problems; linear and circular motion require consistent configuration and avoid singularities.
- Correct frames (base, tool/TCP, user) and consistent pose conventions between the PLC and robot controller are essential for reliable integration.
- Repeatability is not accuracy; kinematic calibration and sensor-based correction raise absolute accuracy.
- Safety functions that rely on kinematics (zones, tool speed limits) depend on a correct TCP, payload, and kinematic model.

**Conclusion**

Industrial robot types and their kinematics form the foundation for selecting, programming, and integrating a robot into a PLC-controlled machine or cell. Simple Cartesian structures map directly to PLC motion functions, SCARA and delta robots use compact closed-form transforms often available in PLC kinematic libraries, and articulated robots rely on spherical-wrist decoupling, configuration flags, and Jacobian-based path control managed by dedicated controllers. Success depends on understanding the work envelope and singularities, setting up tool and work frames correctly, matching pose conventions across systems, and validating accuracy and safety functions for the complete application.

**Related Topics**

- Robot programming: teach pendant, offline programming, and PLCopen-based robot control
- Robot dynamics, payload identification, and trajectory optimization
- Hand-eye calibration and vision-guided robotics
- Conveyor tracking and moving-frame applications
- Collaborative robot safety (ISO 10218, ISO/TS 15066) and risk assessment
- Gantry and pick and place applications, motion networks, and multi-axis synchronization
- Robot-to-PLC fieldbus interfaces (PROFINET, EtherNet/IP, EtherCAT) and standardized interfaces such as PackML-based coordination
- Path planning, collision avoidance, and motion planning frameworks
- End-of-arm tooling, grippers, and tool changers
- Force/torque control, compliance control, and force-guided assembly
- Mobile manipulators and AGV/AMR integration
- Robot simulation, digital twins, and virtual commissioning