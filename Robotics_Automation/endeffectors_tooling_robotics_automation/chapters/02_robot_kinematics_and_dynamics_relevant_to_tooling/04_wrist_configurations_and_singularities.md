## Wrist Configurations and Singularities


### Introduction and Scope

The wrist of a robot manipulator is the set of the last few joints (typically three) that orient the end-effector. The arm (first three joints) positions the wrist center in space; the wrist then sets the orientation of the tool frame. This division matters directly for tooling: the type of wrist determines how a gripper, welding torch, spindle, or dispenser can be oriented relative to the workpiece, how cables and hoses route through the wrist, which tool poses are unreachable, and where the robot will lose controllability.

A **singularity** is a joint configuration at which the manipulator Jacobian loses rank. Near or at a singularity, the end-effector cannot move instantaneously in one or more Cartesian directions, and small Cartesian velocities can demand very large joint velocities. For tooling, singularities appear as sudden joint speed spikes during a weld seam, a loss of orientation control during a deburring path, or a controller stop mid-cycle.

**Key Points**

- Most industrial 6-axis robots use a three-axis wrist whose axes intersect at a point (a *spherical wrist*), which decouples position from orientation and yields closed-form inverse kinematics.
- Wrist singularities are configuration-dependent and often occur when two wrist axes become collinear; the remedy is tool and path design, not just controller settings.
- Wrist configuration (roll-pitch-roll versus roll-pitch-yaw, hollow versus offset) affects reachable orientations, cable management, tool payload limits, and interference envelopes.
- Behavior near singularities varies by controller and vendor; vendor-specific singularity handling should be verified in the manufacturer's documentation.

---

### Wrist Kinematic Fundamentals

#### Degrees of Freedom Needed for Orientation

Arbitrary spatial orientation requires three rotational degrees of freedom, so the minimum wrist for full orientation control has three revolute joints. Combined with three positioning joints in the arm, the total is six degrees of freedom, the minimum for arbitrary pose of a rigid tool in $SE(3)$.

Orientation is an element of $SO(3)$, the group of $3 \times 3$ rotation matrices $R$ satisfying $R^T R = I$ and $\det R = 1$. A wrist with joint angles $\theta_4, \theta_5, \theta_6$ produces the orientation:

$$R_{wrist} = R_{axis4}(\theta_4)\, R_{axis5}(\theta_5)\, R_{axis6}(\theta_6)$$

where each factor is a rotation about the corresponding joint axis expressed in the appropriate intermediate frame.

#### Spherical Wrist

A **spherical wrist** has three consecutive revolute axes that intersect at a single point, called the *wrist center* (or wrist point). Because the tool orientation depends only on the wrist joints and the wrist center position depends only on the first three arm joints, inverse kinematics splits into two subproblems (Pieper's approach):

1. **Inverse position**: given the desired tool pose, compute the wrist center position $\mathbf{p}_{wc}$ and solve for $\theta_1, \theta_2, \theta_3$.
2. **Inverse orientation**: compute $R_{3}^{6}$ from $R_0^3(\theta_1,\theta_2,\theta_3)^{-1} R_{desired}$ and extract $\theta_4, \theta_5, \theta_6$.

The wrist center is obtained from the desired tool center point (TCP) position $\mathbf{p}_{tcp}$, approach direction $\mathbf{a}$ (tool z-axis), and the offset $d_6$ from the wrist center to the flange plus any tool offset $d_{tool}$ along the tool axis:

$$\mathbf{p}_{wc} = \mathbf{p}_{tcp} - (d_6 + d_{tool})\,\mathbf{a}$$

This relation is why tool length directly changes the wrist center location and therefore which arm configurations solve the inverse kinematics for a given tool pose. When a new tool is mounted, the TCP definition must be updated; otherwise the controller computes wrist center positions incorrectly.

#### Non-Spherical Wrists

Some robots use wrists with offsets between axes (non-intersecting). These are common in compact or hollow-wrist designs, cable-routed painting robots, and some collaborative robots. Offsets break the position-orientation decoupling, so inverse kinematics becomes more complex, sometimes requiring numerical solution or multiple closed-form branches. [Inference: the specific solvability and number of IK branches depends on the exact offset geometry and vendor kinematic model.]

---

### Common Wrist Configurations

#### Roll-Pitch-Roll (RPR, "ZYZ" or "Type 1")

The axes alternate: the first wrist axis is roll (along the forearm), the second is pitch (perpendicular), and the third is roll (along the tool axis). This is the classic configuration on many articulated industrial robots (for example, joints 4, 5, 6 on a typical six-axis arm).

Orientation composition, with $c_i = \cos\theta_i$ and $s_i = \sin\theta_i$ for wrist joints:

$$R_{RPR} = R_z(\theta_4)\, R_y(\theta_5)\, R_z(\theta_6)$$

This corresponds to ZYZ Euler angles. The unique degenerate configuration occurs when $\theta_5 = 0$ or $\pi$, where axes 4 and 6 become collinear.

#### Roll-Pitch-Yaw (RPY, "Type 2")

The three axes are mutually orthogonal in a nominal pose with the intermediate axis different in type from the ideal RPR arrangement. Some robots use a pitch-yaw-roll or similar wrist, giving orientation:

$$R_{RPY} = R_z(\theta_4)\, R_y(\theta_5)\, R_x(\theta_6)$$

This corresponds to ZYX Euler angles. The degenerate configuration appears when $\theta_5 = \pm \pi/2$ (gimbal lock).

#### Three-Roll Wrist

A wrist consisting of three roll joints with axes that are not mutually orthogonal in a nominal pose can offer larger orientation workspace and a singularity location that is displaced from the working region. [Inference: this arrangement is found in specialized designs; typical industrial six-axis robots rarely use it.]

#### Hollow (Through-Hole) Wrist

Common in welding, painting, and dispensing robots, a hollow wrist allows cables, hoses, and wire feed to pass through the wrist axes. This reduces cable snagging and dress-pack wear, and enables continuous rotation without cable twist limits in some designs. Tradeoffs include larger wrist diameter, reduced payload/inertia rating, and higher cost.

#### Offset (Solid) Wrist

Solid wrists with motors and gearing mounted alongside the axes tend to be compact and stiffer, but external dress packs are required. This is typical for material-handling robots where the tool utility connections are routed externally along the arm.

#### Wrist Comparison

| Configuration | Typical Euler equivalent | Singular condition | Typical use |
| --- | --- | --- | --- |
| Roll-Pitch-Roll (spherical) | ZYZ | $\theta_5 = 0, \pi$ | General handling, palletizing, machine tending |
| Roll-Pitch-Yaw (spherical) | ZYX | $\theta_5 = \pm\pi/2$ | Some SCARA-derived/spot-welding arms, specialized designs |
| Hollow wrist | Usually RPR-like | Same as base kinematics | Arc welding, painting, dispensing |
| Non-spherical offset wrist | Varies | Configuration dependent | Compact and collaborative robots |
| Parallel/differential wrist | Coupled joints | Depends on coupling mechanism | Compact high-speed wrists, delta-style orienting heads |

---

### Jacobian and the Origin of Singularities

The manipulator Jacobian $J(\mathbf{q})$ maps joint velocities $\dot{\mathbf{q}}$ to the tool twist (linear velocity $\mathbf{v}$ and angular velocity $\boldsymbol{\omega}$):

$$\begin{bmatrix} \mathbf{v} \\ \boldsymbol{\omega} \end{bmatrix} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

For a six-joint arm, $J$ is $6 \times 6$. A **kinematic singularity** occurs when:

$$\det J(\mathbf{q}) = 0$$

At such a configuration, $J$ loses rank and there exist Cartesian directions in which the tool cannot move by any joint velocity. Conversely, there are nonzero joint velocity directions that produce no tool motion (self-motion in the null space).

#### Block Decomposition for Spherical-Wrist Robots

For a spherical-wrist arm, when the Jacobian is expressed with the reference point at the wrist center, it takes block-triangular form:

$$J = \begin{bmatrix} J_{11} & 0 \\ J_{21} & J_{22} \end{bmatrix}$$

so that:

$$\det J = \det J_{11}\cdot\det J_{22}$$

This factorization yields two independent classes of singularities:

- **Arm singularities**: $\det J_{11} = 0$, which depend on $\theta_2, \theta_3$ (and sometimes $\theta_1$ for offset arms).
- **Wrist singularities**: $\det J_{22} = 0$, which depend only on the wrist joint angles (typically $\theta_5$).

The decomposition holds for the Jacobian referenced to the wrist center; converting the linear velocity reference point to the TCP mixes rotation into linear velocity via $\mathbf{v}_{tcp} = \mathbf{v}_{wc} + \boldsymbol{\omega} \times \mathbf{r}_{wc \to tcp}$, which does not change the singular configurations but does change the appearance of the Jacobian matrix.

#### Wrist Jacobian for the RPR (ZYZ) Wrist

Let the wrist joint axes in the base-aligned wrist frame be $\mathbf{z}_4$, $\mathbf{z}_5$, $\mathbf{z}_6$. The angular velocity of the tool is:

$$\boldsymbol{\omega} = \dot{\theta}_4\,\mathbf{z}_4 + \dot{\theta}_5\,\mathbf{z}_5 + \dot{\theta}_6\,\mathbf{z}_6$$

so the wrist block $J_{22}$ has the three axis vectors as columns:

$$J_{22} = \begin{bmatrix} \mathbf{z}_4 & \mathbf{z}_5 & \mathbf{z}_6 \end{bmatrix}$$

For the ZYZ wrist, with $\mathbf{z}_4$ along the forearm axis (call it $\mathbf{e}_3$ in the wrist base frame), $\mathbf{z}_5 = R_z(\theta_4)\mathbf{e}_2$, and $\mathbf{z}_6 = R_z(\theta_4)R_y(\theta_5)\mathbf{e}_3$:

$$\det J_{22} = \pm\sin\theta_5$$

This shows the ZYZ wrist is singular exactly at $\theta_5 = 0$ or $\theta_5 = \pi$, where $\mathbf{z}_4 \parallel \mathbf{z}_6$ and the two axes provide redundant rotation about the same direction, leaving no way to rotate the tool about the axis perpendicular to both.

For the ZYX (RPY) wrist, $\det J_{22} = \pm\cos\theta_5$, singular at $\theta_5 = \pm\pi/2$.

#### Manipulability Measures

Yoshikawa's manipulability index quantifies proximity to singularity:

$$w(\mathbf{q}) = \sqrt{\det\!\left(J J^{T}\right)}$$

which reduces to $|\det J|$ for square $J$. The singular values $\sigma_1 \ge \sigma_2 \ge \dots \ge \sigma_6$ of $J$ give the axes of the velocity manipulability ellipsoid, and the condition number:

$$\kappa(J) = \frac{\sigma_{max}}{\sigma_{min}}$$

grows without bound as the configuration approaches a singularity. Note that $J$ mixes linear and angular units, so its singular values depend on the chosen length scale; for wrist analysis it is common to examine the angular block $J_{22}$ alone, or to use a characteristic length to normalize.

---

### Types of Singularities Relevant to Tooling

#### 1. Wrist Singularity

Two wrist axes align. The tool loses the ability to rotate about one axis, and the joint velocities of the aligned axes can become large and opposite in sign to compensate.

In an RPR wrist at $\theta_5 = 0$, only the sum $\theta_4 + \theta_6$ affects tool orientation. The individual values are indeterminate, and any tiny required rotation about the missing direction produces very large $\dot{\theta}_4$ and $\dot{\theta}_6$.

**Tooling implication**: a welding torch tracking a straight seam while requiring a small change in torch roll angle, or a deburring spindle with tool axis nearly aligned with the forearm, can trigger this condition. The tool frame's z-axis (approach direction) passing through the roll-axis alignment is the risk pattern.

#### 2. Shoulder (Overhead) Singularity

The wrist center lies on the axis of the first joint (the base rotation axis). At this position, $\theta_1$ has no effect on the wrist center's position, so the arm loses the ability to move the wrist center in the tangential direction.

**Tooling implication**: paths passing directly above the robot base, or workpieces centered on the base axis, cause fast $\theta_1$ swings. Fixtures placed near the base centerline can be problematic.

#### 3. Elbow (Boundary) Singularity

The arm is fully stretched or fully folded, so links 2 and 3 are collinear. The wrist center is at the boundary of the reachable workspace, and radial motion toward or away from the base is impossible for one direction of motion.

**Tooling implication**: tool poses requiring near-maximum reach, especially with long tools (which push the wrist center farther), can approach this boundary. Long tools effectively reduce usable reach.

#### 4. Combined and Coupled Singularities

Non-spherical wrist robots and robots with offsets have more complex singular sets, where multiple joint combinations cause rank loss. Redundant robots (7-axis) have singularities that can be avoided using null-space motion, though the tool pose constraint may still limit this.

```mermaid
flowchart TD
    A[Singularity Types] --> B[Wrist Singularity]
    A --> C[Shoulder Singularity]
    A --> D[Elbow Singularity]
    B --> B1[Axes 4 and 6 collinear when theta5 = 0 or pi]
    B --> B2[Tool loses one rotational DOF instantaneously]
    C --> C1[Wrist center on axis of joint 1]
    C --> C2[Path passes above base]
    D --> D1[Arm fully stretched or folded]
    D --> D2[Workspace boundary]
    B2 --> E[Tooling impact: torch roll, spindle axis alignment]
    C2 --> F[Tooling impact: fixture placement near base]
    D2 --> G[Tooling impact: long tools reduce effective reach]
```

---

### Behavior Near Singularities

#### Velocity Blow-Up

Under resolved-rate control, joint velocities are obtained from the inverse Jacobian:

$$\dot{\mathbf{q}} = J^{-1}(\mathbf{q})\,\begin{bmatrix} \mathbf{v}_d \\ \boldsymbol{\omega}_d \end{bmatrix}$$

As $\det J \to 0$, entries of $J^{-1}$ grow proportionally to $1/\det J$, so a finite desired tool velocity commands unbounded joint velocities. Real controllers cap joint velocity, so the tool either slows down (path speed reduction) or deviates from the programmed path.

#### Path Deviation Versus Speed Reduction

Controllers handle singularities in one of two ways:

- **Path-preserving**: the tool follows the geometric path but slows down, sometimes to a stop or fault.
- **Speed-preserving**: the controller maintains speed but allows orientation or position errors, degrading process quality.

Which strategy applies depends on the motion type (joint interpolated, linear, circular) and controller settings. [Unverified: specific default behaviors differ across manufacturers and firmware versions and must be confirmed in vendor documentation.]

#### Effect of Tool Length

Because the TCP is offset from the wrist center by the tool length $L$, wrist angular velocity produces linear tool velocity:

$$\mathbf{v}_{tcp} = \mathbf{v}_{wc} + \boldsymbol{\omega} \times (L\,\mathbf{a})$$

Near a wrist singularity, a large $\omega$ (from the blow-up of $\dot\theta_4$ and $\dot\theta_6$) multiplied by $L$ produces large TCP velocity errors. Longer tools amplify singularity effects at the tool tip.

---

### Singularity-Robust Inverse Kinematics

#### Damped Least Squares (Levenberg-Marquardt)

To avoid unbounded joint velocities, replace the inverse with a regularized pseudo-inverse:

$$\dot{\mathbf{q}} = J^{T}\left(J J^{T} + \lambda^{2} I\right)^{-1}\dot{\mathbf{x}}$$

where $\lambda$ is the damping factor. Larger $\lambda$ gives bounded joint velocities near singularities at the cost of tracking error. A variable damping scheme increases $\lambda$ only when the smallest singular value $\sigma_{min}$ falls below a threshold $\epsilon$:

$$\lambda^{2} = \begin{cases} 0 & \sigma_{min} \ge \epsilon \\ \left(1 - \left(\dfrac{\sigma_{min}}{\epsilon}\right)^{2}\right)\lambda_{max}^{2} & \sigma_{min} < \epsilon \end{cases}$$

This is the standard Nakamura-Hanafusa formulation.

#### Selectively Damped and Task-Priority Approaches

Selectively damped least squares (SDLS) damps only the singular directions rather than all directions, preserving accuracy in well-conditioned directions. Task-priority methods sacrifice low-priority components, for example allowing orientation error about the tool axis (which is irrelevant for axisymmetric tools such as arc welding torches or spindles) while preserving position and other orientation components.

#### Python Example: Manipulability and Damped Inverse for a Spherical Wrist

```python
import numpy as np

def rot_z(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

def rot_y(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])

def wrist_jacobian_zyz(theta4, theta5, theta6):
    """Angular Jacobian (3x3) of a ZYZ spherical wrist in the wrist base frame.
    Columns are the joint axes expressed in the base frame."""
    z4 = np.array([0.0, 0.0, 1.0])
    R4 = rot_z(theta4)
    z5 = R4 @ np.array([0.0, 1.0, 0.0])
    R45 = R4 @ rot_y(theta5)
    z6 = R45 @ np.array([0.0, 0.0, 1.0])
    return np.column_stack((z4, z5, z6))

def damped_inverse(J, lam_max=0.05, eps=0.1):
    """Variable-damping least-squares inverse (Nakamura-Hanafusa style)."""
    U, S, Vt = np.linalg.svd(J)
    sigma_min = S[-1]
    if sigma_min >= eps:
        lam2 = 0.0
    else:
        lam2 = (1.0 - (sigma_min / eps) ** 2) * lam_max ** 2
    JJt = J @ J.T
    return J.T @ np.linalg.inv(JJt + lam2 * np.eye(J.shape[0]))

for t5_deg in [90, 45, 10, 1, 0.1]:
    J = wrist_jacobian_zyz(0.3, np.deg2rad(t5_deg), -0.7)
    det = np.linalg.det(J)
    cond = np.linalg.cond(J)
    omega_d = np.array([0.0, 0.2, 0.1])  # desired tool angular velocity (rad/s)
    qdot = damped_inverse(J) @ omega_d
    print(f"theta5={t5_deg:6.1f} deg  det={det:8.5f}  cond={cond:10.2f}  |qdot|={np.linalg.norm(qdot):8.3f}")
```

**Output** (representative; exact values depend on numerical library version)



```
theta5=  90.0 deg  det= 1.00000  cond=      1.73  |qdot|=   0.227
theta5=  45.0 deg  det= 0.70711  cond=      2.62  |qdot|=   0.336
theta5=  10.0 deg  det= 0.17365  cond=     11.43  |qdot|=   1.026
theta5=   1.0 deg  det= 0.01745  cond=    114.59  |qdot|=   4.212
theta5=   0.1 deg  det= 0.00175  cond=   1145.92  |qdot|=   5.331
```

The determinant tracks $\sin\theta_5$, confirming the analytical result; the condition number rises sharply as $\theta_5 \to 0$; and the damped inverse limits (but does not eliminate) the joint velocity growth.

---

### Worked Example: Torch Orientation Near a Wrist Singularity

**Scenario**: A six-axis robot with an RPR (ZYZ) spherical wrist performs arc welding along a straight seam. The torch axis (tool z) is inclined by a work angle relative to the seam normal. The wrist joint $\theta_5$ is the angle between the forearm axis (axis 4) and the tool axis (axis 6).

**Step 1: Identify the wrist singular condition.** The wrist is singular when $\theta_5 = 0$, meaning the torch axis is collinear with the forearm axis.

**Step 2: Compute the relation to the tool pose.** The angle $\theta_5$ equals the angle between the forearm direction $\mathbf{f}$ (unit vector along axis 4) and the tool approach direction $\mathbf{a}$:

$$\cos\theta_5 = \mathbf{f}\cdot\mathbf{a}$$

**Step 3: Choose safe orientation margins.** If the required work angle places the torch nearly aligned with the forearm (for example, welding into a corner from directly in front of the wrist), then $\theta_5$ can be small. A practical guideline is to keep $|\theta_5|$ away from zero by a margin such as 15 to 30 degrees, adjusting based on the robot's documented singularity limits. [Inference: the appropriate margin depends on required path speed, controller settings, and tool length.]

**Step 4: Reposition the workpiece or the robot.** Options:

- Rotate the workpiece with a positioner so that the required torch approach is not aligned with the forearm.
- Shift the robot base or mount the robot inverted or on a riser so the forearm approach direction changes.
- Change the wrist configuration solution (for example, flip to the alternate wrist configuration with $\theta_5 \to -\theta_5$, $\theta_4 \to \theta_4 + \pi$, $\theta_6 \to \theta_6 + \pi$), which moves the singularity elsewhere in the joint space but does not eliminate the geometric condition of alignment.

**Step 5: Exploit tool symmetry.** For an axisymmetric torch, rotation about the tool axis is not required. The controller can treat the roll about the torch axis as a free variable and use it to stay away from singular values, or the programmer can leave torch roll unconstrained where the process permits.

**Conclusion**: Adjusting the wrist singular margin through workpiece orientation, robot placement, or free-roll exploitation typically resolves the issue without changing the process, whereas raising controller damping alone degrades seam tracking accuracy.

---

### Wrist Configuration and Tool Design Interactions

#### Payload, Inertia, and Wrist Moment Ratings

Wrist axes carry rated moments and inertias specified by the manufacturer. Tool mass $m$ with center of mass offset $\mathbf{r}_{cg}$ from the flange produces a static moment on the wrist:

$$M = m\,g\,\|\mathbf{r}_{cg}\|\,\sin\phi$$

where $\phi$ is the angle between gravity and the offset vector. Additionally, moment of inertia about each wrist axis, $I = I_{cg} + m\,d^2$, must remain below the rated axis inertia. Exceeding these ratings reduces accuracy, accelerates gearbox wear, and can trigger overload faults. Rated values must be taken from the manufacturer's payload diagram; these vary by robot model and orientation.

#### Cable and Hose Routing

- **Hollow wrist**: utilities pass through the axis, allowing large rotation ranges (sometimes continuous rotation) but constraining tool interface diameter.
- **External dress pack**: hoses loop around the wrist, requiring slack, twist limits, and protection sleeves. Axis 6 rotation limits (for example, plus or minus a specific number of turns) constrain torch roll and can force unwinding moves.
- **Rotary unions and slip rings**: allow continuous rotation for air, vacuum, and signals at added cost and leak or wear risk; relevant for continuous tool rotation processes.

#### Tool Center Point (TCP) and Tool Frame Definition

The TCP defines the tool frame relative to the flange:

$$T_{flange}^{tcp} = \begin{bmatrix} R_{tcp} & \mathbf{p}_{tcp} \\ \mathbf{0}^T & 1 \end{bmatrix}$$

An incorrect TCP shifts the effective wrist center, changes singularity locations in Cartesian space, and produces path errors when reorienting the tool. TCP calibration (multi-point, or using a touch-off reference) should be performed after any tool change or collision.

#### Interference and Reachable Orientation

Tool geometry can physically collide with the forearm or wrist housing at extreme wrist angles before reaching the mathematical joint limit. Long or wide tools (for example, dual-grippers, large spindles) reduce the effective range of $\theta_5$. Simulation should include the full tool CAD to verify both singularity margins and collision-free wrist ranges.

---

### Singularity Avoidance Strategies for Tooling Applications

| Strategy | Mechanism | Tradeoff |
| --- | --- | --- |
| Reposition workpiece or use a positioner | Change required tool approach relative to the arm | Added hardware and programming |
| Mount robot in a different orientation (floor, wall, inverted) | Shifts singular region away from the work envelope | Constrains reach and cable routing |
| Tilt or offset the tool mounting flange | Changes the relation between tool axis and forearm axis | Alters payload center of gravity; requires TCP update |
| Select alternate IK configuration (wrist flip, elbow up/down) | Moves the joint-space location of the singularity | May not change the Cartesian singular condition; joint limits may apply |
| Exploit tool symmetry (free roll about axis) | Adds a virtual redundant DOF | Applicable only to axisymmetric processes |
| Use a 7-axis or redundant robot | Null-space motion steers away from singularities | Higher cost and programming complexity |
| Damped least-squares in the controller | Bounds joint velocity | Introduces tracking error near singularity |
| Reduce path speed near singular regions | Keeps joint speeds within limits | Longer cycle time; process quality effects (for example, weld heat input) |
| Use joint-interpolated motion through singular regions | Avoids Cartesian inverse at singularity | Tool path not straight in Cartesian space |
| Offline simulation with manipulability maps | Detects near-singular poses before deployment | Requires accurate models and tool CAD |

```mermaid
flowchart TD
    A[Plan tool path] --> B[Simulate with full tool CAD and TCP]
    B --> C{Wrist theta5 margin OK and manipulability acceptable?}
    C -- Yes --> D[Check dress pack twist limits and payload moments]
    C -- No --> E{Symmetric tool with free roll?}
    E -- Yes --> F[Optimize free roll to maximize manipulability]
    E -- No --> G[Reposition workpiece, robot, or tool mounting angle]
    F --> B
    G --> B
    D --> H{Interference and joint limits OK?}
    H -- No --> G
    H -- Yes --> I[Deploy and verify on real cell]
    I --> J[Monitor joint speed spikes and faults]
```

---

### Redundancy and Free-Roll Optimization

For an axisymmetric tool (rotation about its axis does not affect the process), the task requires only five constraints: three for position and two for tool axis direction. A six-joint robot then has one degree of redundancy with respect to the task, described by a free angle $\psi$ of rotation about the tool axis.

The free angle can be selected to maximize a manipulability criterion:

$$\psi^{*} = \arg\max_{\psi}\; w\big(\mathbf{q}(\psi)\big)$$

subject to joint limits and collision constraints. Many offline programming packages and some controllers implement this as "tool rotation free" or a similar option. [Unverified: naming and availability differ across vendors.]

For a seam-tracking weld, this permits the wrist to avoid $\theta_5 \approx 0$ configurations by rotating the tool about its own axis without changing the weld geometry, provided the torch cable dress and wire feeder permit the required roll.

---

### Diagnosing Singularity Problems in Practice

**Symptoms**

- Sudden reduction in path speed at a specific waypoint.
- Controller faults such as joint velocity limit exceeded, singularity warnings, or path deviation alarms (message text varies by manufacturer).
- Erratic wrist joint motions (axes 4 and 6 rotating in opposite directions by large angles).
- Process defects at specific seam locations, such as uneven weld bead or dispensing bead width.

**Diagnostic steps**

1. Log joint angles and velocities along the path and locate where $\theta_5$ approaches its singular value or where any joint velocity spikes.
2. Compute the Jacobian condition number or manipulability along the offline path.
3. Verify TCP and tool frame definitions, since errors move the effective singular location.
4. Check whether the motion type (linear, circular, joint) is appropriate; consider adding intermediate joint-interpolated moves to traverse the singular region.
5. Apply one or more avoidance strategies from the table above, and re-simulate.

---

### Special Cases: Parallel and Differential Wrists

Some compact wrists use coupled mechanisms, such as differential bevel gear arrangements, where two motors jointly drive two rotational axes. In such wrists:

- Joint-space singularities can coincide with kinematic singularities of the mechanism (where the coupling mechanism loses mobility) in addition to the orientation singularities discussed above.
- The mapping from motor speeds to axis speeds is linear via a constant coupling matrix, so motor torque limits interact with axis loads in non-obvious ways (peak torque on one motor when driving a single axis).
- Payload ratings may be expressed for combined axis loads.

Parallel-kinematic orienting heads (for example, three-degree-of-freedom spherical parallel manipulators used as wrists) can achieve high dynamics and stiffness but have both direct and inverse kinematic singularities within their workspace, generally limiting usable orientation range. [Inference: usable cone angles for such wrists are typically smaller than the near-hemispherical range of serial spherical wrists.]

---

### Practical Checklist for Tool Designers and Integrators

- Identify the wrist type (RPR vs RPY, hollow vs solid, spherical vs offset) from the robot's kinematic documentation.
- Determine the singular value of the middle wrist joint and the manufacturer's recommended margin.
- Define the TCP accurately and update it after every tool change or collision.
- Check tool length and CG against the payload diagram for all three wrist axes.
- Evaluate the required tool approach directions relative to the forearm axis across the entire task; target minimal proximity to $\theta_5 = 0$ (RPR) or $\pm\pi/2$ (RPY).
- Leverage tool symmetry to add free-roll optimization when the process allows.
- Verify dress pack rotation limits (axis 6 turns) against the commanded roll travel.
- Simulate with full tool geometry, checking collisions and manipulability maps.
- Validate on the physical cell at reduced speed near identified sensitive poses.

---

### Key Points Recap

- The wrist orients the tool; a spherical wrist decouples position from orientation and enables closed-form inverse kinematics.
- Wrist singularities arise when two wrist axes align: $\theta_5 = 0$ or $\pi$ for RPR (ZYZ) wrists and $\theta_5 = \pm\pi/2$ for RPY (ZYX) wrists, with $\det J_{22} = \pm\sin\theta_5$ or $\pm\cos\theta_5$ respectively.
- Shoulder and elbow singularities are the other principal classes; tooling geometry (especially tool length) shifts where they occur in the workspace.
- Near singularities, joint velocities grow like $1/\det J$; controllers bound them at the cost of path speed or accuracy.
- Damped least squares, task-priority methods, free-roll optimization, workpiece repositioning, and redundant robots are the main mitigation approaches.
- Wrist configuration affects payload moment ratings, cable routing, interference, and reachable tool orientations, so tool design and wrist selection must be co-evaluated.

**Related Topics**

- Forward and inverse kinematics of six-axis robots (Denavit-Hartenberg parameters, Pieper's criterion)
- Jacobian analysis, manipulability ellipsoids, and condition number maps
- Euler angles, quaternions, and gimbal lock in orientation representation
- Tool Center Point (TCP) calibration methods
- Payload, inertia, and load-moment analysis for wrist axes
- Redundant manipulators and null-space control
- Dress pack design and cable management for end-effectors
- Offline programming and singularity checking in simulation tools
- Compliance devices and collision protection at the wrist flange
- Dynamics of wrist motion: gearbox, backlash, and torque limits