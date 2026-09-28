## Jacobians and Singularities


### Definition and Scope

The manipulator Jacobian is a matrix that linearly relates joint velocities to end-effector spatial velocity, forming the central mathematical object connecting a robot's kinematic configuration to its instantaneous motion, force-transmission, and manipulability characteristics. Kinematic singularities are configurations where this Jacobian loses full rank, causing a fundamental breakdown in the velocity relationship it represents — a phenomenon with direct, practical consequences for control, numerical inverse kinematics, and trajectory planning.

**Key Points**

- The Jacobian is configuration-dependent — $J(q)$ changes continuously as the robot moves — unlike the fixed matrices of a linear time-invariant system
- Singularities are not failures of the physical robot but properties of specific joint configurations where the achievable instantaneous end-effector motion directions become restricted
- The Jacobian's transpose provides the dual relationship between end-effector force/torque (wrench) and joint torque, making the same matrix central to both velocity and force-domain analysis

---

### 1. The Manipulator Jacobian

#### 1.1 Definition and Derivation

The Jacobian $J(q) \in \mathbb{R}^{6\times n}$ relates the $n$-dimensional joint velocity vector $\dot{q}$ to the 6-dimensional end-effector spatial velocity (linear velocity $v$ and angular velocity $\omega$, stacked):

$$\begin{bmatrix} v \\ \omega \end{bmatrix} = J(q)\,\dot{q}$$

Each column $J_i$ of the Jacobian represents the instantaneous end-effector spatial velocity contribution per unit velocity of joint $i$ alone (all other joints held fixed), derived directly from the forward kinematics chain via partial differentiation:

$$J_i = \frac{\partial}{\partial q_i}\left(\text{position/orientation of end-effector}\right)$$

#### 1.2 Geometric Jacobian Construction

For a serial manipulator, each column is computed directly from the joint type and its axis in the base frame:

- **Revolute Joint $i$:** $J_i = \begin{bmatrix} z_{i-1} \times (p_{end} - p_{i-1}) \\ z_{i-1} \end{bmatrix}$, where $z_{i-1}$ is the joint's rotation axis (expressed in the base frame) and $p_{end} - p_{i-1}$ is the vector from the joint's origin to the end-effector.
- **Prismatic Joint $i$:** $J_i = \begin{bmatrix} z_{i-1} \\ 0 \end{bmatrix}$, since a prismatic joint contributes pure translation along its axis with no rotational contribution.

This geometric construction directly reuses the frame data (joint axes $z_{i-1}$, origin positions $p_{i-1}$) already available from the forward kinematics computation (whether derived via DH parameters or the Product of Exponentials formulation), making Jacobian computation a natural extension of the forward kinematics pipeline rather than an independent derivation.

#### 1.3 Analytical vs. Geometric Jacobian

- **Geometric Jacobian:** Relates joint velocities directly to spatial (linear + angular) velocity, as defined above — angular velocity is a well-defined physical quantity even though it is not the time derivative of any single orientation parameterization.
- **Analytical Jacobian:** Relates joint velocities to the time derivative of a specific *minimal* orientation parameterization (e.g., Euler angles, $\dot{x} = [\dot{p}; \dot{\phi}]$ where $\phi$ is a 3-parameter orientation representation), related to the geometric Jacobian via a transformation matrix that itself depends on the specific orientation parameterization chosen and introduces its own representation-specific singularities (e.g., gimbal lock in Euler angles) distinct from the manipulator's true kinematic singularities.

**Key Points**

- The geometric Jacobian is generally preferred for singularity analysis and force/torque relationships since it uses a representation-independent (angular velocity) formulation
- The analytical Jacobian's representation-dependent singularities (e.g., Euler angle gimbal lock) are a mathematical artifact of the chosen orientation parameterization, not a physical kinematic limitation of the robot itself — a distinction important to avoid conflating representation singularities with true manipulator kinematic singularities

---

### 2. Kinematic Singularities

#### 2.1 Definition

A configuration $q_s$ is a kinematic singularity if the Jacobian $J(q_s)$ loses rank — for a 6-DOF manipulator with a square Jacobian, this means $\det(J(q_s)) = 0$; more generally (including redundant manipulators), it means $\text{rank}(J(q_s)) < \min(6, n)$. At a singularity, the set of achievable instantaneous end-effector velocities collapses from the full 6-dimensional space to a lower-dimensional subspace — certain spatial velocity directions become instantaneously unachievable regardless of joint velocity magnitude.

#### 2.2 Consequences of Operating Near Singularities

- **Loss of Mobility:** In the exact direction(s) corresponding to the Jacobian's lost rank, no combination of joint velocities can produce end-effector motion — a fundamental, not merely practical, limitation at the singular configuration itself.
- **Velocity Amplification:** Near (but not exactly at) a singularity, achieving a small commanded end-effector velocity in directions close to the losing-rank direction requires disproportionately large joint velocities — formally, the required joint velocity $\dot{q} = J^{-1}\dot{x}$ (or $J^+\dot{x}$ for the pseudo-inverse) grows without bound as the configuration approaches the singularity, since $J^{-1}$'s smallest singular value approaches zero.
- **Numerical IK Instability:** As covered under forward/inverse kinematics, numerical IK methods based on the Jacobian pseudo-inverse become ill-conditioned near singularities, producing large, erratic joint velocity commands unless singularity-robust regularization (damped least squares) is used.
- **Force Transmission Breakdown:** Via the dual force relationship (Section 3), near a singularity the manipulator loses the ability to resist external forces in certain directions while simultaneously being able to sustain very large static forces in other directions with minimal joint torque — a property that is sometimes deliberately exploited (e.g., certain singular configurations provide mechanically efficient high-force-output poses) but is generally undesirable for general-purpose motion control.

#### 2.3 Types of Singularities

- **Boundary Singularities:** Occur at the edge of the manipulator's reachable workspace (e.g., the arm fully outstretched) — physically intuitive, since no further extension in that direction is possible regardless of joint velocity.
- **Interior Singularities:** Occur within the interior of the reachable workspace, often less physically obvious, typically arising from specific joint axis alignments (e.g., two revolute joint axes becoming collinear, causing their individual rotational contributions to the end-effector velocity to become linearly dependent).
- **Wrist Singularities:** A common interior singularity type for manipulators with a spherical wrist (three intersecting wrist axes), occurring when the first and third wrist joint axes become aligned (collinear), causing the wrist to lose one rotational degree of freedom instantaneously — a well-known, specifically named singularity type precisely because spherical-wrist designs are so common in industrial manipulators.
- **Elbow (Shoulder) Singularities:** Occur when the arm is fully extended or when specific shoulder/elbow joint configurations cause the position-affecting joint axes to become linearly dependent in their velocity contribution.

**Example**

A 6-DOF industrial manipulator with a spherical wrist encounters a wrist singularity when the axes of joints 4 and 6 (the first and third wrist joints) become collinear — a configuration that can occur, for instance, when joint 5 (the middle wrist joint) passes through zero angle in certain manipulator designs. At this exact configuration, the wrist instantaneously loses the ability to rotate about the axis perpendicular to the now-aligned joints 4/6 axis using only wrist motion; a trajectory planned to pass directly through this configuration typically causes joints 4 and 6 to suddenly reverse direction or spin at very high velocity immediately before and after the singular point, a well-known practical symptom that motivates either explicit trajectory replanning to avoid the singular region or the use of singularity-robust control methods.

---

### 3. Force/Torque Duality

#### 3.1 The Transpose Jacobian Relationship

By the principle of virtual work, the same Jacobian relates end-effector wrench (force + torque, $F \in \mathbb{R}^6$) to the equivalent joint torque vector via its transpose:

$$\tau = J^T(q)\,F$$

This relationship — rather than requiring an independent derivation — is why the manipulator Jacobian appears directly in force/torque sensing applications, impedance/admittance control, and static force analysis: the same geometric object computed once for velocity kinematics directly provides the force-transmission relationship as well.

#### 3.2 Force Ellipsoid and Manipulability

- **Manipulability Ellipsoid:** The image, under the linear map $J(q)$, of a unit sphere in joint-velocity space forms an ellipsoid in end-effector velocity space, whose shape (principal axes given by the singular values of $J$) visually and quantitatively characterizes how easily the manipulator can move in different spatial directions from the current configuration — a highly elongated or degenerate ellipsoid indicates proximity to a singularity.
- **Yoshikawa's Manipulability Measure:** $w(q) = \sqrt{\det(J(q)J(q)^T)}$, a scalar summary of the manipulability ellipsoid's volume, equal to zero exactly at kinematic singularities and providing a continuous, differentiable measure that can be used as an optimization objective (e.g., in redundancy resolution, preferring configurations that maximize manipulability, keeping the manipulator away from singular regions during motion planning).
- **Force Ellipsoid:** The dual ellipsoid (via $J^{-T}$ or the pseudo-inverse transpose for redundant manipulators) characterizing the manipulator's static force-generation capability by direction — notably, directions of *high* velocity manipulability correspond to directions of *low* force capability and vice versa, an inherent trade-off following directly from the transpose relationship between the two ellipsoids.

**Key Points**

- Yoshikawa's manipulability measure provides a single continuous scalar quantifying distance from singularity, useful as both a diagnostic tool and a direct optimization objective for singularity-avoidant motion/redundancy planning
- The velocity and force ellipsoids are inherently inversely related in each spatial direction — a manipulator configuration favorable for fast motion in a given direction is simultaneously unfavorable for exerting large forces in that same direction
- This velocity/force trade-off is a fundamental kinematic property, not a limitation specific to any particular actuator or control implementation

---

### 4. Handling Singularities in Practice

#### 4.1 Trajectory Planning Avoidance

The most direct mitigation: explicitly plan end-effector trajectories that avoid passing through or near known singular configurations, using the manipulability measure or direct singularity-condition checks (e.g., wrist-axis alignment angle) as a constraint or penalty during trajectory generation.

#### 4.2 Damped Least Squares (Singularity-Robust Inverse)

As introduced under inverse kinematics, replacing the exact pseudo-inverse $J^+$ with the damped form $J^T(JJ^T + \lambda^2 I)^{-1}$ trades some velocity-tracking accuracy for bounded, well-conditioned joint velocity commands even at or very near exact singular configurations — the standard practical numerical remedy for real-time control passing near unavoidable singular regions.

#### 4.3 Redundancy Resolution for Singularity Avoidance

For kinematically redundant manipulators, the extra degrees of freedom (the "null space" of the Jacobian, corresponding to joint velocity combinations producing zero end-effector velocity) can be actively used to steer the manipulator's overall configuration away from singular regions while still exactly tracking the primary end-effector task — typically implemented by adding a gradient-ascent term on the manipulability measure $w(q)$ projected into the Jacobian's null space.

---

### 5. Jacobian and Singularity Analysis Diagram

```mermaid
flowchart TD
    A[Joint Configuration q] --> B[Compute Jacobian J(q)]
    B --> C[Velocity Relationship: x_dot = J q_dot]
    B --> D[Force Relationship: tau = J^T F]
    B --> E{Check Rank of J}
    E -->|Full Rank| F[Well-Conditioned: Normal Operation]
    E -->|Rank Deficient| G[Kinematic Singularity Detected]
    F --> H[Compute Manipulability: w = sqrt det J J^T]
    G --> I{Handling Strategy}
    I -->|Planning Stage| J[Replan Trajectory to Avoid Singularity]
    I -->|Real-Time Control| K[Damped Least Squares Regularization]
    I -->|Redundant Manipulator| L[Null-Space Manipulability Gradient]
    H --> M{Approaching Singularity?}
    M -->|Yes| I
    M -->|No| N[Continue Normal Trajectory Execution]
```

---

### 6. Manipulability Ellipsoid Near a Singularity (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Manipulability Ellipsoid: Well-Conditioned vs Near-Singular (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="30" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Manipulability Ellipsoid (svg_diagram)</text>

<text x="170" y="55" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Well-Conditioned Configuration</text>

<ellipse cx="170" cy="170" rx="90" ry="70" fill="`#dceefb`" stroke="`#1f6f9f`" stroke-width="2" />

<text x="170" y="175" font-size="11" text-anchor="middle" font-family="sans-serif">roughly circular:</text>

<text x="170" y="190" font-size="11" text-anchor="middle" font-family="sans-serif">motion equally easy</text>

<text x="170" y="205" font-size="11" text-anchor="middle" font-family="sans-serif">in all directions</text>

<text x="530" y="55" font-size="13" text-anchor="middle" font-family="sans-serif" font-weight="bold">Near Singularity</text>

<ellipse cx="530" cy="170" rx="140" ry="15" fill="`#fde8e8`" stroke="`#d9534f`" stroke-width="2" />

<text x="530" y="150" font-size="11" text-anchor="middle" font-family="sans-serif">highly elongated:</text>

<text x="530" y="210" font-size="11" text-anchor="middle" font-family="sans-serif">easy motion along major axis,</text>

<text x="530" y="225" font-size="11" text-anchor="middle" font-family="sans-serif">nearly impossible along minor axis</text>

<text x="350" y="265" font-size="12" text-anchor="middle" font-family="sans-serif">Ellipsoid degenerates to a line/point exactly at a singularity (w(q) → 0)</text>

</svg>

---

### 7. Comparative Summary

| Concept | Definition | Practical Significance |
| --- | --- | --- |
| Jacobian $J(q)$ | Maps joint velocity to end-effector spatial velocity | Central to velocity kinematics, numerical IK, force transmission |
| Kinematic singularity | Configuration where $J(q)$ loses rank | Loss of instantaneous mobility in specific directions |
| Manipulability $w(q)$ | $\sqrt{\det(JJ^T)}$ | Continuous scalar distance-from-singularity measure |
| Damped least squares | Regularized Jacobian inverse | Standard numerical remedy for near-singular IK/control |
| Force/velocity ellipsoid duality | $J$ vs $J^{-T}$ | High velocity capability in a direction implies low force capability, and vice versa |

**Conclusion**

The manipulator Jacobian is the central mathematical bridge between joint-space and task-space motion (and, via its transpose, force/torque), and kinematic singularities — configurations where this Jacobian loses rank — represent fundamental, geometry-driven limitations on instantaneous manipulator mobility that manifest as velocity amplification, numerical IK instability, and force-transmission trade-offs. Practical robotic systems address singularities through a combination of trajectory-level avoidance, damped least-squares regularization for real-time numerical robustness, and, where kinematic redundancy is available, active null-space steering using the manipulability measure — making Jacobian and singularity analysis foundational not only to kinematics itself but to virtually all subsequent motion planning and force-aware control covered elsewhere in this domain.

**Related Topics**

- Damped least-squares (Levenberg-Marquardt) inverse kinematics near singularities
- Yoshikawa's manipulability measure and its use in redundancy resolution
- Null-space projection and secondary task optimization for redundant manipulators
- Force/impedance control using the transpose Jacobian relationship
- Wrist singularity avoidance strategies for spherical-wrist industrial manipulators
- Analytical vs. geometric Jacobian and orientation-representation-specific singularities
- Trajectory planning with explicit singularity-avoidance constraints
- Workspace and dexterity analysis using manipulability across the reachable workspace