## Denavit-Hartenberg and Product-of-Exponentials Conventions


### Overview

Both conventions solve the same problem: assigning a systematic, minimal parameterization to the forward kinematics of a serial kinematic chain, so that the pose of the end-effector can be computed as a function of joint variables. The Denavit-Hartenberg (DH) convention builds the transform as a chain of local frame-to-frame homogeneous transformations, each defined by four parameters per joint. The Product of Exponentials (PoE) convention instead expresses forward kinematics as a product of matrix exponentials of joint screw axes, applied to a fixed home configuration. Both are used extensively in robot simulation and digital twin construction, since forward kinematics is the core computation behind visualizing, animating, and validating a robot model against its physical counterpart.

---

### Denavit-Hartenberg Convention

#### Frame Assignment Rules

The classic (Denavit-Hartenberg 1955) convention assigns one coordinate frame to each link such that four parameters, rather than the six generally required to relate two arbitrary frames, fully describe the transform between consecutive links. This reduction is possible because of two geometric constraints imposed on frame placement:

1. The $x_i$ axis is perpendicular to the $z_{i-1}$ axis (common normal between consecutive joint axes).
2. The $x_i$ axis intersects the $z_{i-1}$ axis.

Two sub-conventions exist:

- **Classic (Distal) DH**: frame $i$ is attached to the far (distal) end of link $i$, transform ordering is $\text{Rot}_z(\theta_i) \cdot \text{Trans}_z(d_i) \cdot \text{Trans}_x(a_i) \cdot \text{Rot}_x(\alpha_i)$.
- **Modified (Proximal) DH**, introduced by Craig: frame $i$ is attached to the near (proximal) end of link $i$, transform ordering is $\text{Rot}_x(\alpha_{i-1}) \cdot \text{Trans}_x(a_{i-1}) \cdot \text{Rot}_z(\theta_i) \cdot \text{Trans}_z(d_i)$.

These two variants are **not interchangeable** — mixing parameter tables between them is a common source of simulation bugs. [Unverified: exact parameter values are implementation-specific and must be checked against the source table's stated convention.]

#### The Four Parameters

| Parameter | Symbol | Meaning | Type |
| --- | --- | --- | --- |
| Link length | $a_i$ | distance along $x_i$ from $z_{i-1}$ to $z_i$ | constant |
| Link twist | $\alpha_i$ | angle about $x_i$ from $z_{i-1}$ to $z_i$ | constant |
| Link offset | $d_i$ | distance along $z_{i-1}$ from $x_{i-1}$ to $x_i$ | joint variable if prismatic |
| Joint angle | $\theta_i$ | angle about $z_{i-1}$ from $x_{i-1}$ to $x_i$ | joint variable if revolute |

For a revolute joint, $\theta_i$ is the variable and $d_i, a_i, \alpha_i$ are fixed. For a prismatic joint, $d_i$ is the variable and $\theta_i, a_i, \alpha_i$ are fixed.

#### Homogeneous Transform (Classic DH)

$${}^{i-1}T_i =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i \cos\alpha_i & \sin\theta_i \sin\alpha_i & a_i \cos\theta_i \\
\sin\theta_i & \cos\theta_i \cos\alpha_i & -\cos\theta_i \sin\alpha_i & a_i \sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The full forward kinematics for an $n$-joint manipulator is the chained product:

$${}^{0}T_n = {}^{0}T_1 \, {}^{1}T_2 \, \cdots \, {}^{n-1}T_n$$

#### Worked Example: 2-Link Planar Arm

For a planar 2R arm with link lengths $l_1, l_2$, both joints revolute, $\alpha_i = 0$, $d_i = 0$:

| Link | $a_i$ | $\alpha_i$ | $d_i$ | $\theta_i$ |
| --- | --- | --- | --- | --- |
| 1 | $l_1$ | 0 | 0 | $\theta_1$ |
| 2 | $l_2$ | 0 | 0 | $\theta_2$ |

The resulting end-effector position:

$$x = l_1 \cos\theta_1 + l_2 \cos(\theta_1 + \theta_2)$$



$$y = l_1 \sin\theta_1 + l_2 \sin(\theta_1 + \theta_2)$$

This matches the standard closed-form planar kinematics solution and is a useful sanity check when validating a new DH table in simulation.

#### Singularities in DH Frame Assignment

DH parameters become **ill-defined** (not the robot's physical singularity, but a modeling ambiguity) when consecutive joint axes are parallel, since the common normal is not unique in that case, and any placement along the shared direction is valid. Most implementations resolve this by convention (e.g., setting $d_i = 0$ arbitrarily), but this must be documented per-robot to avoid mismatched parameter tables between tools.

---

### Product of Exponentials (PoE) Convention

#### Motivation

PoE, developed from screw theory (Brockett, later formalized in Lynch & Park's *Modern Robotics*), avoids the need to define intermediate link frames altogether. Only two things are required:

1. The **home configuration** $M \in SE(3)$: the end-effector pose when all joints are at zero.
2. A **screw axis** $\mathcal{S}_i \in \mathbb{R}^6$ for each joint, expressed in the fixed base frame (space form) or body frame (body form).

This removes the frame-assignment ambiguity inherent to DH and makes the convention more natural for robots with non-intersecting or parallel consecutive axes, and for tree-structured or parallel mechanisms.

#### Screw Axis Representation

A screw axis is a 6-vector $\mathcal{S} = (\omega, v) \in \mathbb{R}^6$ where $\omega \in \mathbb{R}^3$ is the unit angular velocity direction and $v \in \mathbb{R}^3$ encodes linear velocity contribution.

- **Revolute joint** about axis direction $\hat{\omega}$ through point $q$: $\mathcal{S} = (\hat{\omega}, -\hat{\omega} \times q)$
- **Prismatic joint** along direction $\hat{v}$: $\mathcal{S} = (0, \hat{v})$

Each screw axis corresponds to a $4 \times 4$ matrix in $\mathfrak{se}(3)$ via the operator $[\mathcal{S}]$:

$$[\mathcal{S}] =
\begin{bmatrix}
[\omega]_\times & v \\
0 & 0
\end{bmatrix}$$

where $[\omega]_\times$ is the skew-symmetric cross-product matrix of $\omega$.

#### Forward Kinematics: Space Form

$$T(\theta) = e^{[\mathcal{S}_1]\theta_1} \, e^{[\mathcal{S}_2]\theta_2} \, \cdots \, e^{[\mathcal{S}_n]\theta_n} \, M$$

Each $e^{[\mathcal{S}_i]\theta_i}$ is computed via the matrix exponential, which for a unit screw reduces to a closed form (the screw motion analog of Rodrigues' formula):

$$e^{[\mathcal{S}]\theta} =
\begin{bmatrix}
e^{[\omega]\theta} & (I\theta + (1-\cos\theta)[\omega] + (\theta - \sin\theta)[\omega]^2)v \\
0 & 1
\end{bmatrix}$$

with the rotation block given by Rodrigues' rotation formula:

$$e^{[\omega]\theta} = I + \sin\theta \, [\omega]_\times + (1 - \cos\theta)\, [\omega]_\times^2$$

#### Forward Kinematics: Body Form

$$T(\theta) = M \, e^{[\mathcal{B}_1]\theta_1} \, e^{[\mathcal{B}_2]\theta_2} \, \cdots \, e^{[\mathcal{B}_n]\theta_n}$$

where $\mathcal{B}_i$ are screw axes expressed in the end-effector's body frame at the home configuration. Space-form and body-form screws are related by the adjoint transformation of $M$:

$$\mathcal{B}_i = [\text{Ad}_{M^{-1}}] \, \mathcal{S}_i$$

#### Worked Example: 2-Link Planar Arm (PoE)

Using the same 2R arm, home configuration with both links extended along $x$:

$$M =
\begin{bmatrix}
1 & 0 & 0 & l_1 + l_2 \\
0 & 1 & 0 & 0 \\
0 & 0 & 1 & 0 \\
0 & 0 & 0 & 1
\end{bmatrix}$$

Both joints rotate about $\hat{z}$ through the origin and through $(l_1, 0, 0)$ respectively:

$$\mathcal{S}_1 = (0,0,1,\ 0,0,0), \qquad \mathcal{S}_2 = (0,0,1,\ 0,-l_1,0)$$

Substituting into the space-form product and simplifying recovers the identical closed-form $x, y$ expressions obtained from the DH derivation, confirming consistency between the two conventions for the same physical arm.

---

### Comparison: DH vs. PoE

| Aspect | Denavit-Hartenberg | Product of Exponentials |
| --- | --- | --- |
| Parameters per joint | 4 (with axis-assignment rules) | 6 (screw axis) + shared home pose $M$ |
| Intermediate frames | Required, per link | Not required |
| Handles parallel axes | Ambiguous frame placement | No ambiguity |
| Singular parameterization cases | Yes (common normal undefined) | None (screw axes always well-defined) |
| Physical intuition | Frame-based, geometric | Twist/velocity-based, screw-theoretic |
| Common tooling | URDF-adjacent legacy tools, older textbooks | *Modern Robotics* toolchain, MuJoCo/Drake internals, modern research code |
| Differentiability for Jacobians | Requires per-frame partial derivatives | Natural Jacobian via adjoint of partial products |

[Inference: Tool prevalence trends (e.g., "PoE is more common in modern research code") reflect general practice as of the author's training data and search results, and specific project choices vary.]

---

### Relevance to Digital Twins and Robot Simulators

Simulation engines (MuJoCo, Drake, PyBullet, Isaac Sim) and description formats (URDF, SDF, MJCF) internally rely on one of these conventions, or an equivalent parameterization, to compute link poses each timestep:

- **URDF** does not use classic DH parameters directly; it specifies each joint's origin as a full 6-DOF transform (translation + RPY) plus an axis vector, which is closer in spirit to an *ad hoc* body-fixed frame chain, though it can be **derived from a DH table** during model authoring.
- **MuJoCo's MJCF** similarly specifies body-to-body transforms and joint axes directly, sidestepping the DH frame-assignment constraints.
- Drake explicitly documents and uses **PoE-style spatial algebra** internally for its multibody dynamics engine.
- When authoring a digital twin from a CAD model or vendor DH table, a frequent workflow step is **converting a DH parameter table into a URDF joint chain**, which requires composing each ${}^{i-1}T_i$ and re-expressing incremental frame offsets in the target format's expected joint-origin convention.

Because DH tables and PoE screw lists are just different serializations of the same rigid-body chain, correctness in simulation is verified by end-effector pose comparison at several joint configurations (including zero) rather than by parameter-by-parameter inspection.

---

### Kinematic Chain Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" font-family="Helvetica, Arial, sans-serif">
<title>DH Frame Chain vs PoE Screw Chain (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />

<text x="20" y="30" font-size="16" font-weight="bold" fill="`#1a1a1a`">DH Frame Chain vs. PoE Screw Chain (svg_diagram)</text>



<text x="40" y="65" font-size="14" font-weight="bold" fill="`#2c3e50`">Denavit-Hartenberg: Sequential Local Frames</text>

<circle cx="60" cy="120" r="8" fill="`#2980b9`" />

<text x="45" y="145" font-size="11" fill="`#2c3e50`">Frame 0</text>

<line x1="68" y1="120" x2="180" y2="120" stroke="`#7f8c8d`" stroke-width="2" marker-end="url(#arrow)" />

<text x="90" y="112" font-size="10" fill="#555">T01(θ1,d1,a1,α1)</text>

<circle cx="190" cy="120" r="8" fill="#2980b9" />
<text x="175" y="145" font-size="11" fill="#2c3e50">Frame 1</text>
<line x1="198" y1="120" x2="310" y2="120" stroke="#7f8c8d" stroke-width="2" marker-end="url(#arrow)" />
<text x="220" y="112" font-size="10" fill="#555">T12(θ2,d2,a2,α2)</text>
<circle cx="320" cy="120" r="8" fill="#2980b9" />
<text x="300" y="145" font-size="11" fill="#2c3e50">Frame 2</text>
<line x1="328" y1="120" x2="410" y2="120" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="4,3" />
<text x="335" y="112" font-size="10" fill="#555">...</text>
<rect x="30" y="170" width="380" height="45" rx="6" fill="#eaf2f8" stroke="#2980b9" />
<text x="45" y="197" font-size="11" fill="#1a1a1a">T0n = T01 · T12 · ... · T(n-1)n</text>


<text x="440" y="65" font-size="14" font-weight="bold" fill="`#8e44ad`">Product of Exponentials: Home Pose + Screws</text>

<rect x="460" y="100" width="90" height="40" rx="6" fill="`#f4ecf7`" stroke="`#8e44ad`" />

<text x="470" y="124" font-size="11" fill="`#1a1a1a`">Home M</text>

<circle cx="600" cy="120" r="8" fill="#8e44ad" />
<text x="585" y="145" font-size="11" fill="#2c3e50">S1, θ1</text>
<line x1="608" y1="120" x2="660" y2="120" stroke="#7f8c8d" stroke-width="2" marker-end="url(#arrow2)" />
<circle cx="670" cy="120" r="8" fill="#8e44ad" />
<text x="655" y="145" font-size="11" fill="#2c3e50">S2, θ2</text>
<rect x="440" y="170" width="300" height="45" rx="6" fill="#f4ecf7" stroke="#8e44ad" />
<text x="452" y="197" font-size="11" fill="#1a1a1a">T(θ) = e^[S1]θ1 · e^[S2]θ2 · ... · M</text>

<line x1="20" y1="250" x2="740" y2="250" stroke="#bdc3c7" stroke-width="1" />
<text x="20" y="275" font-size="11" fill="#555">DH: each arrow is a full 4x4 transform requiring frame-assignment rules.</text>
<text x="20" y="295" font-size="11" fill="#555">PoE: joints are axes (screws) applied directly to a single fixed home pose — no intermediate frames.</text>
<text x="20" y="320" font-size="11" fill="#555">Both yield the identical end-effector pose T for the same physical mechanism.</text>
</svg>

---

### DH-to-URDF Conversion Workflow

```mermaid
flowchart TD
    A[Vendor / textbook DH table] --> B[Compute per joint 4x4 transform]
    B --> C[Chain transforms to verify end effector pose at test configs]
    C --> D{Matches expected pose?}
    D -- No --> B
    D -- Yes --> E[Decompose each incremental transform into URDF joint origin xyz + rpy]
    E --> F[Assign joint axis vector per URDF convention]
    F --> G[Author URDF or SDF links and joints]
    G --> H[Load into simulator: MuJoCo, PyBullet, Isaac Sim, Drake]
    H --> I[Validate FK against original DH derived poses]
```

---

### Practical Considerations for Simulation Engineers

- **Convention mismatches** between a robot vendor's DH table (often classic) and a modeling library expecting modified DH parameters are a frequent source of silently incorrect forward kinematics; always confirm which sub-convention a reference table uses before implementation.
- **Jacobian computation** differs structurally between the two: DH-based Jacobians are typically built column-by-column from each joint's contribution to linear/angular velocity using the accumulated transforms, while PoE Jacobians follow directly from the adjoint representation of the partial products of exponentials, often making analytic differentiation more systematic in PoE-based code.
- **Numerical validation practice**: regardless of convention, digital twin pipelines commonly validate forward kinematics by comparing simulated end-effector poses against either a manufacturer's kinematic datasheet or physical robot encoder readings at several reference configurations, since a parameterization error tends to only appear away from the zero/home configuration.
- **Library support**: [Unverified: exact current API surface] — check the specific simulation or robotics library's documentation (e.g., `modern_robotics` Python package for explicit PoE utilities, or `orocos_kdl` / `pinocchio` for DH- and URDF-based chains) before assuming a given function signature.

---

**Related Topics**

- Forward vs. inverse kinematics solvers (analytic and numerical, e.g., Jacobian pseudo-inverse, Newton-Raphson on manifolds)
- Screw theory fundamentals: twists, wrenches, and the adjoint representation
- URDF and SDF robot description formats
- Jacobian computation: geometric vs. analytical Jacobians
- Singularity analysis and manipulability ellipsoids
- Rigid body transformations and $SE(3)$/$SO(3)$ Lie group representations
- Kinematic calibration for sim-to-real digital twin alignment