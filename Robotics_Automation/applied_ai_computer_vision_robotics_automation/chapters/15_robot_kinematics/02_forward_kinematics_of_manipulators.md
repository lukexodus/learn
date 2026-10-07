## Forward Kinematics of Manipulators


### Overview

Forward kinematics (FK) computes the pose (position and orientation) of a manipulator's end-effector given the joint variables (angles for revolute joints, displacements for prismatic joints). This is a direct, well-posed function — unlike inverse kinematics, forward kinematics has a unique solution and is computationally straightforward, consisting of composing a sequence of rigid transformations along the kinematic chain.

### Kinematic Chain Representation

**Key Points**

- A serial manipulator is modeled as a chain of rigid links connected by joints, each contributing one (or more, for compound joints) degrees of freedom
- Each joint's local transformation depends on its type: revolute joints contribute a rotation parameterized by joint angle $\theta_i$; prismatic joints contribute a translation parameterized by joint displacement $d_i$
- The end-effector pose is the composition of each link's transformation, expressed in the base frame:

$$T_{base}^{ee} = T_1(q_1) \, T_2(q_2) \cdots T_n(q_n)$$

where $q_i$ is the $i$-th joint variable.

### Denavit-Hartenberg (DH) Parameters

The standard, systematic method for assigning link frames and parameterizing each joint's transformation with exactly four parameters.

**Key Points**

- Each link $i$ is assigned four parameters relative to link $i-1$: link length $a_i$, link twist $\alpha_i$, link offset $d_i$, and joint angle $\theta_i$
- For a revolute joint, $\theta_i$ is the variable; for a prismatic joint, $d_i$ is the variable — the other three parameters are fixed by the mechanical design
- The individual transformation matrix per the standard (Denavit-Hartenberg, non-modified) convention:

$$T_i = \begin{bmatrix}
\cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\
\sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

- **Convention ambiguity**: "standard DH" and "modified DH" (Craig's convention) place the frame origins and axes differently, producing structurally different-looking parameter tables for the identical physical robot; mixing conventions between a reference table and an implementation is a common source of FK errors
- Frame assignment rules: the $z$-axis is conventionally aligned with the joint's axis of rotation/translation, and the $x$-axis points along the common normal between consecutive $z$-axes

#### DH Parameter Table Example (3-DOF Planar Arm)

| Link | $a_i$ | $\alpha_i$ | $d_i$ | $\theta_i$ |
| --- | --- | --- | --- | --- |
| 1 | $L_1$ | 0 | 0 | $\theta_1$ (variable) |
| 2 | $L_2$ | 0 | 0 | $\theta_2$ (variable) |
| 3 | $L_3$ | 0 | 0 | $\theta_3$ (variable) |

### Alternative: Product of Exponentials (POE)

A more modern, singularity-free-in-parameterization formulation using screw theory.

**Key Points**

- Each joint is represented by a twist $\xi_i \in \mathfrak{se}(3)$ describing its screw axis, and the transformation contribution is $e^{\hat{\xi}_i\theta_i}$
- Forward kinematics is expressed as:

$$T_{base}^{ee}(\theta) = e^{\hat{\xi}_1\theta_1} e^{\hat{\xi}_2\theta_2} \cdots e^{\hat{\xi}_n\theta_n} \, T_{ee}(0)$$

where $T_{ee}(0)$ is the end-effector pose at the zero (home) configuration.

- **Advantages over DH**: requires only a single fixed reference frame per joint axis (rather than a per-link frame assignment ritual with associated convention ambiguity), and composes more naturally with Lie group-based optimization methods used in modern motion planning libraries

### Forward Kinematics Chain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.joint { fill: #fdeecd; stroke: #b8860b; stroke-width: 1.5; }
.small { font-family: sans-serif; font-size: 11px; fill: #444; }
\</style\>
<rect class="node" x="20" y="105" width="120" height="50" />
<text class="label" x="80" y="135" text-anchor="middle">Base</text>
<circle class="joint" cx="220" cy="130" r="28" />
<text class="small" x="220" y="134" text-anchor="middle">θ₁</text>
<circle class="joint" cx="380" cy="130" r="28" />
<text class="small" x="380" y="134" text-anchor="middle">θ₂</text>
<circle class="joint" cx="540" cy="130" r="28" />
<text class="small" x="540" y="134" text-anchor="middle">θ₃</text>
<rect class="node" x="660" y="105" width="120" height="50" />
<text class="label" x="720" y="135" text-anchor="middle">End-Effector</text>
<line x1="140" y1="130" x2="192" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="248" y1="130" x2="352" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="408" y1="130" x2="512" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="568" y1="130" x2="660" y2="130" stroke="#555" stroke-width="1.5" marker-end="url(#a3)" />
<rect class="node" x="140" y="190" width="540" height="45" fill="#e6f4ea" stroke="#2e7d32" />
<text class="label" x="410" y="217" text-anchor="middle">T_ee = T₁(θ₁) · T₂(θ₂) · T₃(θ₃)</text>
</svg>

### Computation Flow

```mermaid
flowchart TD
    A[Read joint variables q1...qn] --> B[Look up DH parameters or twists per joint]
    B --> C[Compute per-joint transformation Ti]
    C --> D[Sequentially multiply: T_base_ee = T1 * T2 * ... * Tn]
    D --> E[Extract position: translation column of T_base_ee]
    D --> F[Extract orientation: rotation submatrix of T_base_ee]
    E --> G[End-effector pose in base frame]
    F --> G
```

### Degrees of Freedom and Workspace

**Key Points**

- A manipulator's number of independently controllable joint variables equals its degrees of freedom (DOF); 6 DOF is the minimum required to reach an arbitrary position and orientation in 3D space (3 for position, 3 for orientation)
- Manipulators with more than 6 DOF are termed **kinematically redundant**, offering a continuum of joint configurations (null space) that achieve the identical end-effector pose — useful for obstacle avoidance or singularity avoidance, at the cost of a more complex inverse kinematics problem
- The **reachable workspace** is the set of all end-effector poses achievable by some joint configuration; this is typically visualized numerically (Monte Carlo sampling of joint space and plotting resulting end-effector positions) since closed-form workspace boundaries are generally intractable for chains beyond simple planar arms

### Practical Considerations

- **Computational cost**: FK for a serial chain is $O(n)$ in the number of joints (a fixed number of matrix multiplications), making it cheap enough for real-time control loops running at kHz rates
- **Singularities**: forward kinematics itself has no singularities (it is a well-defined function for any joint configuration), but the *Jacobian* of forward kinematics (used for velocity-level differential kinematics) can become rank-deficient at certain configurations, a distinct topic from FK itself
- **Validation practice**: FK implementations are commonly validated against a physical robot or simulator by commanding known joint angles and independently measuring end-effector pose (e.g., via motion capture or a calibrated fixture), since a subtle DH parameter sign error can produce plausible-looking but incorrect results across most of the workspace

### Example

For a 2-link planar arm with link lengths $L_1, L_2$ and joint angles $\theta_1, \theta_2$, the closed-form end-effector position is:

$$x = L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2)$$



$$y = L_1\sin\theta_1 + L_2\sin(\theta_1+\theta_2)$$

Given $L_1 = 0.5$ m, $L_2 = 0.4$ m, $\theta_1 = 30°$, $\theta_2 = 45°$:

- $x = 0.5\cos(30°) + 0.4\cos(75°) \approx 0.433 + 0.104 = 0.537$ m
- $y = 0.5\sin(30°) + 0.4\sin(75°) \approx 0.250 + 0.386 = 0.636$ m

### Conclusion

Forward kinematics provides the deterministic mapping from joint space to task space that underlies every higher-level manipulator capability — control, planning, and calibration all rely on evaluating this mapping repeatedly and efficiently. While DH parameters remain the traditional and widely-taught parameterization, the product-of-exponentials formulation is increasingly preferred in modern software stacks for its cleaner mathematical structure and avoidance of convention ambiguity.

### Related Topics

- Inverse kinematics: analytical and numerical solution methods
- Manipulator Jacobians and differential kinematics
- Kinematic singularities and manipulability measures
- Redundant manipulator null-space control
- Screw theory and the product-of-exponentials formula
- Workspace analysis and reachability mapping
- URDF (Unified Robot Description Format) and kinematic model specification in ROS