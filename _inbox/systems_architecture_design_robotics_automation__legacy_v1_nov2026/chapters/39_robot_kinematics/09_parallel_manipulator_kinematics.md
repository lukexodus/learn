## Parallel Manipulator Kinematics


### Overview and Motivation

A **parallel manipulator** connects a fixed base to a moving **platform** (end effector) through two or more independent kinematic chains, called **legs** or **limbs**. Each leg contains at most one actuated joint in the most common designs, so the actuators share the load and the closed loops formed by the legs constrain the platform's motion.

Compared with serial arms, parallel mechanisms trade workspace for other properties:

| Property | Parallel manipulators | Serial manipulators |
| --- | --- | --- |
| Stiffness | High, since legs share load in a closed loop | Lower, since errors and deflections accumulate along the chain |
| Payload-to-weight ratio | High, because actuators are usually mounted on or near the base | Lower, because distal links carry proximal actuators |
| Speed and acceleration | High, due to low moving mass | Moderate |
| Positioning error | Averaged across legs, with no cumulative chain error | Accumulates joint by joint |
| Workspace | Small relative to footprint, often with complex shape | Large |
| Singularities | Inside the workspace, often hard to predict | Mostly at workspace boundaries and internal alignments |
| Forward kinematics | Hard, with multiple solutions | Easy and unique |
| Inverse kinematics | Often easy and closed form | Harder, multiple branches |

Typical applications include motion simulators (flight simulators), high-speed pick-and-place (delta robots), machine tools and hexapods for precision positioning, telescope and antenna pointing, and surgical and micro-positioning systems.

**Key Points**

- Parallel mechanisms reverse the serial-arm difficulty: **inverse kinematics (IK) is usually simple**, while **forward kinematics (FK)**, also called the direct kinematic problem, is hard.
- The relationship between platform velocity and actuator velocity uses two Jacobians, and singularities can arise from either.
- Mobility is computed with the Chebychev-Grübler-Kutzbach criterion, which fails for special geometries.
- Workspace is limited by actuator strokes, passive joint limits, leg interference, and singularities.

---

### Architecture Classification

#### By Mobility and Structure

| Class | Description | Examples |
| --- | --- | --- |
| Planar | Platform moves in a plane (2 translations and 1 rotation, $SE(2)$) | 3-RPR, 3-RRR |
| Spherical | Platform rotates about a fixed point ($SO(3)$) | 3-RRR spherical wrist, agile eye |
| Spatial | Platform has up to 6 DoF in $SE(3)$ | Stewart-Gough 6-UPS, 6-SPS |
| Translational | Platform translates, no rotation | Delta (3 DoF), Tsai 3-RUU |
| Schönflies (SCARA-like) | 3 translations plus 1 rotation about a fixed axis | Adept Quattro, H4 |
| Fewer-than-six-DoF spatial | 3 to 5 DoF mixed motion | 3-RPS, tripod-based mechanisms |
| Cable-driven | Cables replace rigid legs, unilateral (tension-only) constraints | Cable robots, CDPRs |

#### Leg Notation

Legs are described by a string of joint letters from base to platform: **R** (revolute), **P** (prismatic), **U** (universal), **S** (spherical), **C** (cylindrical). An underline marks the actuated joint. A mechanism named **3-RPR** has three identical RPR legs, and a **6-UPS** has six UPS legs.

---

### Mobility Analysis

The **Chebychev-Grübler-Kutzbach criterion** gives the mobility $M$ of a mechanism from its joint and link counts:

$$M = d\,(N - J - 1) + \sum_{i=1}^{J} f_i$$

where:

- $d$ is the dimension of the motion space ($d = 3$ for planar and spherical mechanisms, $d = 6$ for spatial ones),
- $N$ is the number of rigid bodies including the base,
- $J$ is the number of joints,
- $f_i$ is the number of freedoms of joint $i$.

**Example: 3-RPR planar parallel manipulator**

- Bodies: base, platform, and 2 links per leg, so $N = 2 + 3 \times 2 = 8$.
- Joints: 3 per leg, so $J = 9$, each with $f_i = 1$ ($\sum f_i = 9$).
- $M = 3\,(8 - 9 - 1) + 9 = 3$.

**Example: 6-UPS Stewart-Gough platform**

- Bodies: base, platform, and 2 links per leg, so $N = 14$.
- Joints: each leg has U (2 DoF), P (1 DoF), S (3 DoF), so $J = 18$ and $\sum f_i = 6 \times 6 = 36$.
- $M = 6\,(14 - 18 - 1) + 36 = 6$.

**Limitations of the criterion:**

- It counts constraints as independent. Mechanisms with **redundant (overconstraining) joints** or **special geometry** (parallel or coincident axes, as in some delta designs) can have mobility *different* from the formula.
- It does not reveal *which* motions are available, only how many.
- For the 6-UPS case, there are also **passive local DoFs**: each leg can spin about its own axis. These do not affect platform motion, but they count in the formula. The result $M = 6$ above already accounts for the six actuated freedoms and six passive leg rotations offsetting each other in the counting.
- Screw theory and constraint analysis give a rigorous mobility determination when the geometry is special.

```mermaid
flowchart TD
    A["Parallel mechanism geometry"] --> B["Count bodies N and joints J"]
    B --> C["Apply Chebychev-Grubler-Kutzbach: M = d(N-J-1) + sum f_i"]
    C --> D{"Special geometry or overconstraint?"}
    D -->|"no"| E["Mobility M valid"]
    D -->|"yes"| F["Screw theory or constraint-wrench analysis"]
    F --> G["Corrected mobility and motion type"]
    E --> H["Choose actuators: M actuated joints"]
    G --> H
```

---

### Kinematic Problems

| Problem | Given | Find | Typical difficulty for parallel robots |
| --- | --- | --- | --- |
| Inverse kinematics (IK) | Platform pose $(p, R)$ | Actuator coordinates $\rho$ | Easy, closed form, usually unique per leg branch |
| Forward kinematics (FK, direct) | Actuator coordinates $\rho$ | Platform pose $(p, R)$ | Hard, multiple solutions, requires polynomial or numerical methods |
| Velocity (Jacobian) | Platform twist or actuator rates | The other | Closed form via two Jacobians |
| Workspace | Limits and geometry | Set of reachable poses | Discretization, geometric, or interval methods |

---

### Inverse Kinematics

#### General Spatial Case (6-UPS Stewart-Gough)

Let $b_i$ be the base anchor point of leg $i$ in the base frame, and $a_i$ the platform anchor point in the platform frame. For a platform pose $(p, R)$, the leg vector and length are:

$$\ell_i = p + R\,a_i - b_i, \qquad \rho_i = \|\ell_i\| = \sqrt{\ell_i^{T}\ell_i}$$

The IK solution is unique for each leg (taking the positive root), so there is one actuator vector $\rho$ per pose. Actuator limits $\rho_{\min,i} \le \rho_i \le \rho_{\max,i}$ must hold for the pose to be feasible.

#### Planar 3-RPR

Each leg $i$ has a base revolute joint at $B_i = (b_{ix}, b_{iy})$, a prismatic actuator of length $\rho_i$, and a platform revolute joint at $A_i$, given in the platform frame by $(a_{ix}, a_{iy})$. For platform pose $(x, y, \phi)$:

$$\rho_i^{2} = \left(x + a_{ix}\cos\phi - a_{iy}\sin\phi - b_{ix}\right)^{2} + \left(y + a_{ix}\sin\phi + a_{iy}\cos\phi - b_{iy}\right)^{2}$$

#### Planar 3-RRR

Each leg has an actuated base revolute joint, an intermediate passive revolute joint (elbow), and a platform revolute joint. With proximal link length $L_1$, distal link length $L_2$, and platform anchor $A_i$ at the given pose, the distance $d_i = \|A_i - B_i\|$ determines the actuated angle through the two-link IK:

$$\cos\gamma_i = \frac{d_i^2 - L_1^2 - L_2^2}{2\,L_1 L_2}, \qquad \theta_i = \operatorname{atan2}\left(A_{iy}-B_{iy},\ A_{ix}-B_{ix}\right) \mp \arccos\left(\frac{d_i^2 + L_1^2 - L_2^2}{2\,d_i L_1}\right)$$

Each leg has two **working modes** (elbow-in or elbow-out), so a 3-RRR has up to $2^3 = 8$ IK solutions per pose.

#### Delta Robot (3-RUU / Parallelogram Legs)

A common delta layout has three arms at $120^\circ$ spacing. Each arm has a motor-driven upper arm (length $r_f$) and a passive parallelogram lower arm (length $r_e$). The platform stays parallel to the base, so it only translates. With base radius $R_b$ and platform radius $R_p$, the effective offset $e = R_b - R_p$ turns the problem into one planar two-link IK per arm. For arm $i$ rotated by $\beta_i$ about the vertical axis, rotate the target into the arm's plane first:

$$\begin{bmatrix} x' \\ y' \end{bmatrix} = \begin{bmatrix}\cos\beta_i & \sin\beta_i \\ -\sin\beta_i & \cos\beta_i\end{bmatrix}\begin{bmatrix} x \\ y \end{bmatrix}$$

The elbow circle (radius $r_f$ about the shoulder) and the sphere (radius $r_e$ about the platform joint) intersect on a plane, and the actuator angle is read from that intersection. See the implementation section for a complete numeric version.

---

### Forward Kinematics

#### Why It Is Hard

FK requires solving $m$ nonlinear equations, one per actuated leg length. For general parallel mechanisms, this has **multiple real solutions**, called **assembly modes**:

| Mechanism | Maximum number of assembly modes (FK solutions) |
| --- | --- |
| Planar 3-RPR | 6 |
| Planar 3-RRR | 6 |
| Spherical 3-RRR | 8 |
| General 6-6 Stewart-Gough | 40 (Dietmaier; Raghavan; Husty) |
| Octahedral 6-3 simplification | 16 |
| Delta robot (translational, 3-DoF) | Up to 2 (physical mode selection is easy) |

The count of 40 for the general Stewart-Gough platform is a theoretical maximum of complex solutions found by algebraic methods. For many practical geometries, fewer solutions are real, and physical constraints (leg interference, joint limits) eliminate more.

#### Methods

| Method | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Newton-Raphson on leg-length equations | Iterate on pose using the IK residual and Jacobian | Fast, simple, good for tracking | Local, needs a good initial guess, may converge to the wrong assembly mode |
| Polynomial elimination | Reduce to a univariate polynomial (for example degree 6 for 3-RPR) | Finds all solutions | Complex derivation, per-architecture |
| Gröbner basis or resultants | Algebraic elimination | Complete | Heavy computation, numerically delicate |
| Homotopy continuation | Track solutions from a known start system to the target system | Complete, general | Computationally heavy |
| Interval analysis | Subdivide pose space with certified bounds | Guaranteed enclosure | Slow in high dimension |
| Extra sensors | Measure passive joint angles or platform pose | Removes ambiguity, unique solution | Added hardware and calibration |
| Learned models | Regress pose from leg lengths | Fast evaluation | [Inference] No completeness guarantee, accuracy depends on training coverage |

#### Newton-Raphson Formulation for 6-UPS

Define the residual for a candidate pose $x = (p, \xi)$ where $\xi$ parameterizes orientation:

$$F(x) = \begin{bmatrix}\rho_1(x)^2 - \rho_{1,\text{meas}}^2 \\ \vdots \\ \rho_6(x)^2 - \rho_{6,\text{meas}}^2\end{bmatrix} = 0$$

Update with a damped Newton step:

$$x_{k+1} = x_k - \alpha\, J_F(x_k)^{-1} F(x_k)$$

Working with squared lengths avoids the square root and gives smooth residuals. Using the previous control cycle's pose as the initial guess makes the method reliable for real-time tracking, because the platform moves only slightly per cycle.

#### Planar 3-RPR: Polynomial Result

For a 3-RPR with arbitrary geometry, eliminating the position variables leaves a **sextic (degree-6) polynomial** in the tangent half-angle $t = \tan(\phi/2)$ of the platform orientation. Each real root gives one assembly mode, so there are at most 6 poses. The count of real roots changes as actuator lengths vary, and the boundaries where two roots merge correspond to singularities.

---

### Velocity Kinematics and Jacobians

#### Two Jacobians

Parallel mechanisms are described by a constraint relation between the platform twist $\dot{x}$ and the actuated joint rates $\dot{\rho}$:

$$J_q\,\dot{\rho} = J_x\,\dot{x}$$

where $J_x$ is the **inverse (task-space) Jacobian** (it maps platform twist to a relation with leg lengths), and $J_q$ is the **forward (joint-space) Jacobian**. Singularities appear where either matrix loses rank.

For the 6-UPS Stewart-Gough platform, the leg length rate for leg $i$ is the projection of the attachment-point velocity onto the leg direction. With unit leg direction $\hat{s}_i = \ell_i / \rho_i$ and platform twist $\dot{x} = (v, \omega)$:

$$\dot{\rho}_i = \hat{s}_i^{T}\left(v + \omega \times R\,a_i\right) = \hat{s}_i^{T}v + \left(R\,a_i \times \hat{s}_i\right)^{T}\omega$$

Stacking all legs gives:

$$\dot{\rho} = J_{\text{inv}}\,\dot{x}, \qquad J_{\text{inv}} = \begin{bmatrix} \hat{s}_1^{T} & \left(R a_1 \times \hat{s}_1\right)^{T} \\ \vdots & \vdots \\ \hat{s}_6^{T} & \left(R a_6 \times \hat{s}_6\right)^{T} \end{bmatrix}$$

Each row is the **Plücker coordinate vector** of the corresponding leg line (direction and moment, in a suitable convention). The Jacobian is therefore built from the six leg lines, and its rank is a property of the line geometry.

#### Static Force Relationship

By the principle of virtual work (neglecting friction and passive-joint effects), actuator forces $\tau$ and the platform wrench $w$ (force and torque) satisfy:

$$w = J_{\text{inv}}^{T}\,\tau$$

This explains the high stiffness near well-conditioned poses, and the force amplification near singularities: when $J_{\text{inv}}$ is nearly singular, small platform wrenches in the unconstrained direction need very large actuator forces to balance, or a platform wrench in a lost direction cannot be resisted at all.

---

### Singularity Analysis

Gosselin and Angeles classify parallel-mechanism singularities by which Jacobian loses rank.

| Type | Condition | Physical meaning | Consequence |
| --- | --- | --- | --- |
| Type I (inverse kinematic singularity) | $\det J_{q} = 0$ | A leg cannot produce motion in some direction (for example a fully extended or folded leg) | Platform loses a DoF, usually at the workspace boundary |
| Type II (direct kinematic singularity) | $\det J_{x} = 0$ | Platform can move even with all actuators locked | Loss of control and stiffness, platform gains uncontrolled DoF, large forces needed |
| Type III (combined) | Both Jacobians singular | Occurs for special geometry, such as architecturally singular mechanisms | Mechanism behavior may be indeterminate |

#### Key Observations

- **Type II** singularities are the dangerous ones for parallel robots because they often lie *inside* the workspace and separate assembly modes of the FK problem.
- For the 6-UPS platform, $\det J_{\text{inv}} = 0$ occurs when the six leg lines belong to a **linear complex** (a special line configuration, studied through Grassmann line geometry and the Merlet classification).
- A simple special case: if all six leg lines intersect a common line, the platform is in a singular configuration.
- For planar 3-RPR, the singularity occurs when the **three leg lines are concurrent** (meet at a point) or **parallel** (including a point at infinity).
- **Architecturally singular** mechanisms are singular in every pose (such as the Griffis-Duffy platform family), and they are usually avoided in design.
- Near a Type II singularity, the stiffness along the lost direction goes to zero, so a finite external load produces an arbitrarily large platform displacement.

#### Singularity-Aware Metrics

The **condition number** or **manipulability** of $J_{\text{inv}}$ measures distance from singularity:

$$\kappa(J) = \frac{\sigma_{\max}(J)}{\sigma_{\min}(J)}, \qquad w = \sqrt{\det\left(J J^{T}\right)}$$

Mixed translational and rotational units make these metrics depend on the unit scale, so analysts use a characteristic length to normalize the rotational block (for example, scaling by the platform radius).

---

### Workspace of Parallel Manipulators

For a fixed orientation $R$, leg $i$ constrains the platform reference point $p$ to a spherical shell around the point $c_i(R) = b_i - R\,a_i$:

$$\rho_{\min,i} \le \|p - c_i(R)\| \le \rho_{\max,i}$$

The **constant-orientation workspace** is the intersection of the six shells. It is computed by testing a grid of positions, or analytically for planar mechanisms (intersections of annuli).

| Workspace type | Definition |
| --- | --- |
| Constant-orientation workspace | Positions reachable at a given fixed orientation |
| Inclusive orientation workspace | Positions reachable with at least one orientation in a specified range |
| Total orientation workspace | Positions reachable for all orientations in a specified range |
| Dexterous workspace | Positions reachable with all orientations (usually empty for 6-UPS) |

Constraints that cut the workspace down from the nominal shell intersection:

- Actuator stroke limits $\rho_{\min}, \rho_{\max}$.
- **Passive joint limits**: spherical and universal joints have limited cone angles (commonly in the range of tens of degrees).
- **Leg-leg and leg-platform interference.**
- **Type II singularities** inside the nominal region.
- **Assembly mode connectivity**: the workspace may split into regions not connected without passing a singularity.

```mermaid
flowchart TD
    A["Define geometry: b_i, a_i, stroke limits"] --> B["Choose orientation R or orientation range"]
    B --> C["Compute leg shells: c_i = b_i - R a_i"]
    C --> D["Intersect leg-length constraints"]
    D --> E["Apply passive joint limits"]
    E --> F["Check leg interference"]
    F --> G["Remove poses near Type II singularities"]
    G --> H["Constant-orientation workspace"]
    H --> I["Aggregate over orientations: inclusive or total orientation workspace"]
```

---

### Worked Example: Planar 3-RPR

**Model definition**

| Symbol | Value |
| --- | --- |
| Base anchors $B_i$ | $(0, 0)$, $(4, 0)$, $(2, 3.464)$ (equilateral triangle, side 4) |
| Platform anchors $a_i$ (platform frame) | $(0, 0)$, $(1, 0)$, $(0.5, 0.866)$ (equilateral triangle, side 1) |
| Pose | $(x, y, \phi) = (2.0, 1.2, 0.2\ \text{rad})$ |

**Step 1: compute platform anchor positions.** With $\cos 0.2 = 0.9801$ and $\sin 0.2 = 0.1987$, each anchor in the world frame is $A_i = (x, y) + R(\phi)\,a_i$.

| Leg | $A_i$ (world) |
| --- | --- |
| 1 | $(2.000,\ 1.200)$ |
| 2 | $(2.980,\ 1.399)$ |
| 3 | $(2.318,\ 2.167)$ |

For leg 3: $A_3 = (2 + 0.5 \times 0.9801 - 0.866 \times 0.1987,\ 1.2 + 0.5 \times 0.1987 + 0.866 \times 0.9801) = (2.318, 2.188)$. The values above are rounded from the exact computation, and the code below gives precise numbers.

**Step 2: leg lengths** follow from $\rho_i = \|A_i - B_i\|$:

- Leg 1: $\rho_1 = \sqrt{2.000^2 + 1.200^2} \approx 2.332$.
- Leg 2: $\rho_2 = \sqrt{(2.980 - 4)^2 + 1.399^2} \approx 1.731$.
- Leg 3: $\rho_3 = \sqrt{(2.318 - 2)^2 + (2.188 - 3.464)^2} \approx 1.315$.

**Output**

Each pose has exactly one set of leg lengths (IK is unique), and the code in the next section reproduces the values with full precision. Feeding those lengths back into the FK solver with different initial guesses recovers up to six poses, one of which is the original.

---

### System Architecture: Parallel Robot Control Stack

```mermaid
flowchart LR
    P["Trajectory planner: platform pose and twist"] --> I["Inverse kinematics: leg lengths"]
    I --> V["Jacobian and singularity monitor"]
    V --> L["Limit checker: strokes, passive joints, interference"]
    L --> C["Actuator controllers: position, velocity, torque"]
    C --> R["Robot: legs and platform"]
    R --> S["Sensors: leg encoders, optional platform pose"]
    S --> F["Forward kinematics: Newton with warm start"]
    F --> E["Pose estimate"]
    E --> P
    V -->|"near singularity"| G["Slow down, reroute, or stop"]
    S -->|"mode ambiguity"| M["Assembly-mode tracker"]
    M --> F
```

**Design guidance:**

- Compute **IK in the control loop** (cheap and unique), and use **FK only for state estimation**, warm-started from the previous estimate.
- Keep an **assembly-mode tracker** that stores the previous FK solution and rejects jumps to other roots, since a mode flip is physically implausible within a control cycle.
- Monitor the singularity measure (such as $\sigma_{\min}(J_{\text{inv}})$) each cycle, and slow, reroute, or stop as it falls below a threshold.
- Enforce limits in IK: stroke limits, passive joint angles (computed from leg directions and the platform and base normals), and leg-to-leg distances.
- For high-speed machines, add dynamic feedforward, since parallel robot dynamics are strongly coupled. Dynamics are an important further topic beyond kinematics.
- Calibrate the geometry. Because the platform pose depends on all legs, small errors in anchor positions $a_i, b_i$ and leg offsets matter, so calibration of these parameters is a standard step.

---

### Implementation Examples

All examples use NumPy. Behavior may vary with library versions, and tolerances should be tuned for the specific mechanism.

#### Example 1: Stewart-Gough Inverse Kinematics, Jacobian, and Singularity Metric

```python
import numpy as np

def rot_zyx(roll, pitch, yaw):
    """Rotation matrix R = Rz(yaw) @ Ry(pitch) @ Rx(roll)."""
    cr, sr = np.cos(roll), np.sin(roll)
    cp, sp = np.cos(pitch), np.sin(pitch)
    cy, sy = np.cos(yaw), np.sin(yaw)
    Rx = np.array([[1, 0, 0], [0, cr, -sr], [0, sr, cr]])
    Ry = np.array([[cp, 0, sp], [0, 1, 0], [-sp, 0, cp]])
    Rz = np.array([[cy, -sy, 0], [sy, cy, 0], [0, 0, 1]])
    return Rz @ Ry @ Rx

def hexagon_points(radius, offset_deg, pair_gap_deg):
    """Six anchors arranged as three pairs, a common Stewart-Gough layout."""
    pts = []
    for k in range(3):
        center = np.deg2rad(offset_deg + 120.0 * k)
        for s in (-1.0, +1.0):
            ang = center + s * np.deg2rad(pair_gap_deg / 2.0)
            pts.append([radius * np.cos(ang), radius * np.sin(ang), 0.0])
    return np.array(pts)

class StewartPlatform:
    def __init__(self, base_radius=0.5, plat_radius=0.3,
                 base_gap=20.0, plat_gap=40.0,
                 rho_min=0.5, rho_max=0.9):
        self.b = hexagon_points(base_radius, 0.0, base_gap)      # base anchors (base frame)
        self.a = hexagon_points(plat_radius, 60.0, plat_gap)     # platform anchors (platform frame)
        self.rho_min, self.rho_max = rho_min, rho_max

    def ik(self, p, R):
        """Leg vectors and lengths for pose (p, R)."""
        legs = p + (R @ self.a.T).T - self.b
        return legs, np.linalg.norm(legs, axis=1)

    def feasible(self, p, R):
        _, rho = self.ik(p, R)
        return bool(np.all(rho >= self.rho_min) and np.all(rho <= self.rho_max))

    def jacobian(self, p, R):
        """Inverse Jacobian: rho_dot = J @ [v; omega]. Rows are leg-line coordinates."""
        legs, rho = self.ik(p, R)
        s = legs / rho[:, None]
        Ra = (R @ self.a.T).T
        return np.hstack([s, np.cross(Ra, s)])

    def singularity_metrics(self, p, R, length_scale=0.3):
        J = self.jacobian(p, R)
        Jn = J.copy()
        Jn[:, 3:] /= length_scale                  # normalize rotational block to a length
        sv = np.linalg.svd(Jn, compute_uv=False)
        return {"sigma_min": sv[-1], "sigma_max": sv[0],
                "condition": sv[0] / max(sv[-1], 1e-12)}

sp = StewartPlatform()
p = np.array([0.0, 0.0, 0.7])
R = rot_zyx(0.05, -0.03, 0.10)
legs, rho = sp.ik(p, R)
print("leg lengths (m):", rho.round(4))
print("feasible:", sp.feasible(p, R))
print("metrics:", {k: round(float(v), 4) for k, v in sp.singularity_metrics(p, R).items()})
```

**Output**

The script prints six leg lengths (all inside the stroke range for this pose), `feasible: True`, and finite singular-value statistics. A well-conditioned pose near the workspace center gives a moderate condition number, and the value grows as the pose approaches a singularity.

#### Example 2: Forward Kinematics by Damped Newton with Warm Start

```python
def rotvec_to_R(w):
    """Rodrigues: rotation matrix from a rotation vector."""
    th = np.linalg.norm(w)
    if th < 1e-12:
        return np.eye(3)
    k = w / th
    K = np.array([[0, -k[2], k[1]], [k[2], 0, -k[0]], [-k[1], k[0], 0]])
    return np.eye(3) + np.sin(th) * K + (1 - np.cos(th)) * (K @ K)

def fk_newton(sp, rho_meas, p0, R0, iters=50, tol=1e-12, damping=1e-9):
    """
    Solve for the platform pose given leg lengths. Residual uses squared lengths.
    The orientation is updated multiplicatively: R <- exp([dw]x) @ R.
    """
    p, R = p0.copy(), R0.copy()
    for _ in range(iters):
        legs, rho = sp.ik(p, R)
        F = rho**2 - rho_meas**2
        if np.linalg.norm(F) < tol:
            return p, R, True
        J = sp.jacobian(p, R)                       # d(rho)/d(p, omega)
        Jf = 2.0 * rho[:, None] * J                 # d(rho^2)/d(p, omega)
        dx = np.linalg.solve(Jf.T @ Jf + damping * np.eye(6), -Jf.T @ F)
        p = p + dx[:3]
        R = rotvec_to_R(dx[3:]) @ R
    legs, rho = sp.ik(p, R)
    return p, R, bool(np.linalg.norm(rho**2 - rho_meas**2) < 1e-8)

# Recover the pose from leg lengths, starting near the truth (warm start).
p_true, R_true = p.copy(), R.copy()
_, rho_meas = sp.ik(p_true, R_true)
p_guess = p_true + np.array([0.02, -0.015, 0.03])
R_guess = rot_zyx(0.0, 0.0, 0.0)
p_est, R_est, ok = fk_newton(sp, rho_meas, p_guess, R_guess)
print("converged:", ok)
print("position error (m):", np.linalg.norm(p_est - p_true))
print("rotation error (rad):", np.arccos(np.clip((np.trace(R_est.T @ R_true) - 1) / 2, -1, 1)))
```

**Output**

With a nearby initial guess, the solver converges in a handful of iterations and prints errors near machine precision. A distant initial guess can converge to a different assembly mode, which is why a warm start from the previous pose is standard in real-time use.

#### Example 3: Planar 3-RPR Inverse Kinematics and Multi-Start Forward Kinematics

```python
import numpy as np

B = np.array([[0.0, 0.0], [4.0, 0.0], [2.0, 3.464]])         # base anchors
a = np.array([[0.0, 0.0], [1.0, 0.0], [0.5, 0.866]])         # platform anchors (platform frame)

def rpr_ik(x, y, phi):
    c, s = np.cos(phi), np.sin(phi)
    R = np.array([[c, -s], [s, c]])
    A = np.array([x, y]) + (R @ a.T).T
    return np.linalg.norm(A - B, axis=1)

def rpr_residual(v, rho):
    return rpr_ik(*v)**2 - rho**2

def rpr_jac(v, eps=1e-7):
    f0 = rpr_residual(v, np.zeros(3))
    J = np.zeros((3, 3))
    for i in range(3):
        dv = np.zeros(3); dv[i] = eps
        J[:, i] = (rpr_residual(v + dv, np.zeros(3)) - f0) / eps
    return J

def rpr_fk_all(rho, n_starts=400, seed=0, tol=1e-10):
    """Collect distinct FK solutions by Newton from many random starts."""
    rng = np.random.default_rng(seed)
    found = []
    for _ in range(n_starts):
        v = np.array([rng.uniform(0.5, 3.5), rng.uniform(0.5, 3.0), rng.uniform(-np.pi, np.pi)])
        for _ in range(60):
            F = rpr_residual(v, rho)
            if np.linalg.norm(F) < tol:
                break
            try:
                v = v - np.linalg.solve(rpr_jac(v), F)
            except np.linalg.LinAlgError:
                break
            v[2] = (v[2] + np.pi) % (2 * np.pi) - np.pi
        if np.linalg.norm(rpr_residual(v, rho)) < 1e-8:
            if not any(np.allclose(v, u, atol=1e-5) for u in found):
                found.append(v.copy())
    return found

rho_true = rpr_ik(2.0, 1.2, 0.2)
print("leg lengths:", rho_true.round(4))
sols = rpr_fk_all(rho_true)
print("distinct FK solutions found:", len(sols))
for v in sols:
    print(v.round(4))
```

**Output**

The solver finds between one and six distinct poses (the sextic bound), including $(2.0, 1.2, 0.2)$. The exact count depends on the geometry and leg lengths, and random multi-start search is a numerical approach without a completeness guarantee.

#### Example 4: Delta Robot Inverse Kinematics

```python
import numpy as np

class DeltaRobot:
    """Translational delta: base radius R_b, platform radius R_p, upper arm r_f, lower arm r_e."""
    def __init__(self, R_b=0.2, R_p=0.05, r_f=0.3, r_e=0.6):
        self.R_b, self.R_p, self.r_f, self.r_e = R_b, R_p, r_f, r_e
        self.e = R_b - R_p                          # effective offset

    def _arm_angle(self, x, y, z):
        """Shoulder angle for one arm in its own plane (arm along +x). z is negative below the base."""
        r_f, r_e = self.r_f, self.r_e
        # Platform joint reduces to point (x - e, y, z) relative to shoulder at origin.
        px = x - self.e
        # Intersection of the elbow circle (radius r_f, in the x-z plane) with the
        # sphere of radius r_e around (px, y, z), after projecting out y.
        r_e_eff2 = r_e**2 - y**2
        if r_e_eff2 < 0:
            return None
        # Elbow at (r_f cos a, r_f sin a) in the (x, z) plane: |(px, z) - elbow|^2 = r_e_eff2
        A = 2.0 * r_f * px
        Bc = 2.0 * r_f * z
        C = px**2 + z**2 + r_f**2 - r_e_eff2
        rho = np.hypot(A, Bc)
        k = C / rho if rho > 1e-12 else np.inf
        if abs(k) > 1.0:
            return None                             # outside reach
        base = np.arctan2(Bc, A)
        cand = [base + np.arccos(k), base - np.arccos(k)]
        # Choose the elbow-outward branch: the larger elbow x-coordinate.
        return max(cand, key=lambda a: np.cos(a))

    def ik(self, x, y, z):
        angles = []
        for beta in np.deg2rad([0.0, 120.0, 240.0]):
            c, s = np.cos(beta), np.sin(beta)
            xl, yl = c * x + s * y, -s * x + c * y   # rotate target into the arm's plane
            a = self._arm_angle(xl, yl, z)
            if a is None:
                return None
            angles.append(a)
        return np.array(angles)

    def fk_check(self, angles):
        """Verify an IK result: each elbow-to-platform-joint distance must equal r_e."""
        raise NotImplementedError("FK is solved as a three-sphere intersection (omitted here).")

delta = DeltaRobot()
q = delta.ik(0.05, 0.02, -0.45)
print(None if q is None else np.degrees(q).round(2))
```

**Notes**

- This delta IK uses an elbow-circle and sphere intersection per arm, with the target rotated into each arm's plane. The branch with the elbow pointing away from the axis is the physical one, and the numeric angles depend on the zero-angle convention (here measured from the horizontal toward the platform axis, a convention that must match the actual motor zero).
- A `None` result means the target is outside the reachable volume.
- FK for the delta is the intersection of three spheres, which has a closed-form solution with at most two real roots, and the lower root is the physical one.

---

### Calibration and Error Sources

Because the platform pose depends on every leg, small geometric errors have systematic effects:

- **Anchor position errors:** errors in $a_i$ and $b_i$ shift every computed leg length.
- **Leg length offsets:** zero-position errors in each actuator.
- **Passive joint clearance and backlash.**
- **Thermal expansion and link elasticity.**

Common calibration approaches:

1. **Kinematic calibration with an external measurement** (laser tracker or camera): collect leg lengths and measured poses at many configurations, then solve a nonlinear least-squares problem for the geometric parameters.
2. **Self-calibration** using redundant sensing (extra passive joint encoders) or redundantly actuated legs, where closure constraints replace external measurement.
3. **Constraint-based calibration**, where the platform is constrained (for example, to a plane or a fixed point) while legs move.

---

### Redundancy in Parallel Mechanisms

- **Actuation redundancy:** more actuators than DoF. This removes some Type II singularities, increases stiffness, and allows internal preload to remove backlash, but needs a consistent force-distribution scheme to avoid actuators fighting each other.
- **Kinematic redundancy:** more joints per leg than needed, giving self-motions of the legs, which can be used for singularity avoidance and workspace enlargement.
- **Cable robots** require positive cable tensions, so a feasible wrench set must be computed (a wrench-feasible workspace), and redundancy gives the freedom to keep tensions positive.

---

### Validation and Common Pitfalls

**Validation workflow:**

- **IK-FK round trip:** pick random feasible poses, compute leg lengths by IK, run FK from perturbed starts, and verify the original pose appears among the solutions.
- **Mobility check:** compare the Grübler count with a numerical rank test of the constraint Jacobian at random poses.
- **Jacobian check:** compare the analytic Jacobian to finite differences of the IK.
- **Singularity scan:** sweep the workspace, plot $\sigma_{\min}$ or the condition number, and confirm the minimum is positive over the intended region.
- **Datasheet check:** compare computed workspace limits and anchor geometry to the manufacturer's specification.

**Common pitfalls:**

- **Using the Grübler formula blindly:** special geometry and overconstraint make it unreliable.
- **Wrong assembly mode in FK:** Newton from a poor initial guess converges to a different valid pose. Always warm-start and track the mode.
- **Ignoring passive joint limits:** actuator strokes alone give an overly optimistic workspace.
- **Singularities inside the workspace:** a pose can satisfy all stroke limits and still sit near a Type II singularity with lost stiffness.
- **Orientation parameterization:** Euler angles introduce representation singularities. Use rotation vectors or quaternions, with multiplicative updates.
- **Unit mixing in Jacobian metrics:** the translational and rotational blocks have different units, so normalize before taking condition numbers.
- **Ignoring leg interference:** legs and platform collide at extreme poses even when kinematically feasible.
- **Forgetting calibration:** nominal geometry rarely gives sub-millimeter accuracy on a real mechanism.
- **Sign and frame conventions:** anchor definitions (platform frame versus base frame) and rotation order cause silent errors, so verify by a closed-loop IK-FK test.
- **Treating the 40-solution FK bound as typical:** it is a maximum of complex roots for the general geometry, and most real mechanisms have far fewer real, feasible poses.

---

**Key Points**

- Parallel manipulators have closed kinematic loops, so IK is easy and FK is hard, the reverse of serial arms.
- Mobility from the Chebychev-Grübler-Kutzbach criterion works for generic geometry and needs screw-theory checks for special cases.
- The 6-UPS Stewart-Gough platform has $\rho_i = \|p + R a_i - b_i\|$ for IK, up to 40 complex FK solutions in the general case, and a Jacobian whose rows are the leg line coordinates.
- Singularities are classified into Type I (inverse), Type II (direct), and Type III (combined). Type II singularities lie inside the workspace and cause loss of stiffness and control.
- Workspace is the intersection of leg-length shells at fixed orientation, reduced by passive joint limits, interference, and singularities.
- Real-time control uses IK in the loop and warm-started Newton FK for state estimation, with mode tracking and singularity monitoring.
- Calibration of anchor geometry and leg offsets is a necessary step for accuracy.

**Conclusion**

Parallel manipulator kinematics inverts the usual serial-arm picture: pose-to-actuator mapping is cheap and unique, while actuator-to-pose mapping has multiple assembly modes and needs numerical or algebraic solving. A sound design combines closed-form IK, warm-started FK for estimation, Jacobian-based singularity monitoring, and workspace analysis that includes passive joint limits and interference, all validated against measurements from the physical mechanism.

**Related Topics**

- Screw theory and constraint analysis for mobility and singularity classification
- Dynamics of parallel manipulators (Lagrange, virtual work, and Newton-Euler formulations)
- Stewart-Gough platform design optimization and workspace maximization
- Delta and Schönflies-motion robots for high-speed pick-and-place
- Cable-driven parallel robots and wrench-feasible workspaces
- Redundantly actuated parallel mechanisms and force distribution
- Kinematic calibration of parallel robots
- Interval analysis and algebraic geometry methods for FK
- Hybrid serial-parallel manipulators and mobile parallel robots
- Workspace and reachability analysis
- Control of parallel robots (computed torque, task-space impedance)