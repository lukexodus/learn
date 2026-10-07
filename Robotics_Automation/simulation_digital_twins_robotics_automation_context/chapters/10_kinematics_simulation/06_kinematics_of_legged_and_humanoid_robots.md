## Kinematics of Legged and Humanoid Robots


### Overview

Legged and humanoid robot kinematics extends serial-chain manipulator kinematics to systems with **multiple branching kinematic chains** (legs, arms, torso, head) that share a common floating base, and whose feet or hands make and break **intermittent contact** with the environment. Unlike a fixed-base manipulator or a wheeled platform with a well-defined ground-contact constraint, a legged system's base pose is not directly actuated or measured — it is a **floating base** whose position and orientation must be inferred from contact and joint state. This fundamentally changes both the kinematic representation and the role that kinematics plays in simulation and control.

---

### Floating-Base Representation

A legged robot's full configuration is represented as:

$$q = \begin{bmatrix} q_{\text{base}} \\ q_{\text{joints}} \end{bmatrix}, \qquad q_{\text{base}} \in SE(3)$$

where $q_{\text{base}}$ (typically a position vector plus a quaternion or rotation matrix) describes the pose of a reference link — commonly the pelvis for humanoids or the torso/body frame for quadrupeds — relative to the world frame, and $q_{\text{joints}} \in \mathbb{R}^n$ is the vector of actuated joint angles. This gives a robot with $n$ actuated joints a total of $n + 6$ degrees of freedom, the extra 6 corresponding to the unactuated floating-base position and orientation.

This is the key structural difference from the fixed-base serial chains: forward kinematics for any limb must be computed **relative to the floating base**, and then transformed into the world frame using the (separately estimated or simulated) base pose:

$$T_{\text{world}}^{\text{foot}} = T_{\text{world}}^{\text{base}} \cdot T_{\text{base}}^{\text{foot}}(q_{\text{joints}})$$

The second term, $T_{\text{base}}^{\text{foot}}$, is computed with standard serial-chain forward kinematics (DH or product-of-exponentials, applied per limb) once a base link is chosen as the root of the kinematic tree.

---

### Tree-Structured Kinematics

A legged or humanoid robot is naturally represented as a **kinematic tree**, not a single chain: the pelvis or torso is the root, and each limb (and the head, for humanoids) is a separate branch.

```mermaid
flowchart TD
    Base[Floating base: pelvis / torso]
    Base --> LHip[Left hip]
    LHip --> LKnee[Left knee]
    LKnee --> LAnkle[Left ankle]
    LAnkle --> LFoot[Left foot: contact point]

    Base --> RHip[Right hip]
    RHip --> RKnee[Right knee]
    RKnee --> RAnkle[Right ankle]
    RAnkle --> RFoot[Right foot: contact point]

    Base --> Torso[Spine / torso joint]
    Torso --> LShoulder[Left shoulder]
    LShoulder --> LElbow[Left elbow]
    LElbow --> LWrist[Left wrist: end effector]

    Torso --> RShoulder[Right shoulder]
    RShoulder --> RElbow[Right elbow]
    RElbow --> RWrist[Right wrist: end effector]

    Torso --> Neck[Neck]
    Neck --> Head[Head]
```

This tree structure is exactly what formats like URDF and SDF encode natively (each joint has exactly one parent link), and is the reason general-purpose rigid-body dynamics libraries (Pinocchio, RBDL, Drake's `MultibodyPlant`) implement kinematics using **spatial algebra over trees** (via recursive Newton-Euler-style traversal) rather than the flat sequential chain product used for a single manipulator.

---

### Forward Kinematics on a Tree

For each limb, forward kinematics is a straightforward extension of serial-chain FK, computed by traversing from the root to the desired end link and composing transforms along the unique path:

$$T_{\text{base}}^{\text{link}_k} = \prod_{i \in \text{path}(base \to k)} T_{i-1}^{i}(\theta_i)$$

using either DH parameters or PoE screw axes per joint along that path. Since branches share the same base frame but not the same path, changing the torso/pelvis pose or a shared upper-chain joint (e.g., a humanoid's spine yaw) affects the world pose of every limb attached distal to it — a key reason kinematic solvers for humanoids typically process the tree in root-to-leaf topological order.

---

### Multi-Contact Kinematic Constraints

The defining kinematic complexity of legged locomotion is that **ground contact points are not fixed frames** — they change with the gait cycle as feet lift off (swing phase) and touch down (stance phase). During stance, a supporting foot acts as a temporary closed-loop constraint on the floating base:

$$T_{\text{world}}^{\text{stance foot}} = \text{constant during stance phase}$$

This constraint is what allows the floating base pose to be computed at all from joint encoders: given a known (or assumed) stance foot pose, forward kinematics can be run "backward" from the foot through the stance leg to solve for the base pose — a standard technique in legged state estimation, distinct from a wheeled robot's continuous rolling-without-slipping constraint.

For multi-legged robots with more than one foot on the ground simultaneously (e.g., quadruped trot/stand, or a humanoid's double-support phase), the system becomes a **closed kinematic chain** — both stance legs simultaneously constrain the base pose, and the mechanism is technically overconstrained (statically indeterminate) unless contact compliance or a least-squares/optimization-based approach is used to resolve the redundancy.

---

### Inverse Kinematics for Limbs

Given a desired foot or hand pose in the base frame, each limb's IK can often be solved **analytically** for common leg/arm configurations (e.g., a 3-DOF hip + 1-DOF knee + limited ankle leg, or a 6-7 DOF humanoid arm), since many humanoid limbs are specifically designed with a spherical wrist/hip or other geometric decoupling that admits closed-form solutions — the same decoupling technique used for 6-DOF industrial arm wrists.

Where analytic IK is unavailable (e.g., redundant arms, or coupled multi-joint spines), numerical IK via the damped least-squares (Levenberg-Marquardt) Jacobian method is standard:

$$\Delta\theta = J^T(JJ^T + \lambda^2 I)^{-1} \Delta x$$

where $\lambda$ is a damping factor that trades solution accuracy for numerical stability near singularities — a common necessity for humanoid limbs given frequent near-singular configurations (e.g., near-straight knee) during normal gait.

---

### Whole-Body Kinematics and Redundancy

A humanoid performing a task (e.g., reaching while balancing) typically has substantially more DOF than the task strictly requires, creating **kinematic redundancy** that must be resolved using a defined priority or optimization scheme rather than a single unique IK solution. The standard approach is a **task-priority (hierarchical) inverse kinematics** formulation:

$$\dot{\theta} = J_1^{+} \dot{x}_1 + N_1 \left( J_2^{+} \dot{x}_2 + N_2(\ldots) \right)$$

where $J_1^+$ is a (weighted, damped) pseudo-inverse of the highest-priority task Jacobian (e.g., maintain balance / center of mass position), $N_1 = I - J_1^+ J_1$ is the null-space projector removing any lower-priority motion component that would disturb the higher-priority task, and subsequent terms handle progressively lower-priority tasks (e.g., end-effector reaching, then posture regularization). This hierarchical structure is the kinematic foundation underlying most whole-body controllers used in humanoid simulation frameworks.

---

### Center of Mass and Support Polygon Kinematics

Beyond limb and end-effector kinematics, legged robot simulation requires tracking the **center of mass (CoM)** position as a function of joint configuration, since CoM position relative to the **support polygon** (the convex hull of ground contact points) is the primary geometric quantity governing static and dynamic balance.

$$p_{\text{CoM}} = \frac{\sum_i m_i \, p_i(\theta, q_{\text{base}})}{\sum_i m_i}$$

where $p_i$ is the world-frame position of link $i$'s center of mass, itself a function of the full kinematic chain from base to that link. The **CoM Jacobian** $J_{\text{CoM}} = \partial p_{\text{CoM}} / \partial q$ is a standard quantity computed by rigid-body dynamics libraries and used directly in balance controllers and in the higher-priority task of the hierarchical IK scheme above.

This purely kinematic (mass-weighted position) computation is distinct from, but foundational to, dynamic balance criteria such as the **Zero Moment Point (ZMP)**, which additionally requires the CoM's acceleration and is therefore a dynamics rather than kinematics quantity, though it is frequently introduced alongside CoM kinematics in humanoid locomotion contexts.

---

### Comparison: Manipulator, Wheeled, and Legged Kinematics

| Aspect | Fixed-base manipulator | Wheeled mobile robot | Legged / humanoid |
| --- | --- | --- | --- |
| Base | Fixed to world | Planar floating (SE(2)) | Full 3D floating (SE(3)) |
| Structure | Single serial chain | N/A (base + steering/drive) | Kinematic tree, multiple branches |
| Ground contact | N/A | Continuous (rolling) | Intermittent (swing/stance) |
| Base pose source | Known (fixed) | Odometry integration | Contact-constrained FK / state estimation |
| Constraint type | None (fully actuated chain) | Nonholonomic (most types) | Time-varying holonomic (per stance foot) |
| Typical redundancy handling | Task-space IK, null-space (if redundant) | N/A | Hierarchical whole-body IK |

---

### Simulation Toolchain Considerations

- **Rigid-body dynamics libraries**: Pinocchio, RBDL, and Drake's `MultibodyPlant` are built specifically around tree-structured, floating-base kinematics and expose direct APIs for forward kinematics, Jacobians (including CoM Jacobian), and their derivatives — these are strongly preferred over hand-rolled DH-chain code once a robot has more than one branch.
- **Physics engines for legged simulation**: MuJoCo, Isaac Sim/Isaac Gym, and Gazebo/Bullet-based simulators compute contact forces dynamically rather than assuming an idealized rolling or stance constraint, meaning the "clean" holonomic stance-foot constraint described above is an idealization used for state estimation and control design — the simulated contact in these engines is compliant and can involve slip, bounce, or penetration correction depending on solver settings.
- **URDF/SDF floating-base declaration**: unlike a fixed-base arm's URDF (which typically fixes the base link to a `world` frame via a fixed joint), a legged robot's description omits this fixed joint or uses a `floating` joint type so the simulator treats the base as a free 6-DOF body subject to the physics engine's own dynamics rather than a kinematic constraint.
- **State estimation dependency**: because the floating base pose is not directly measured, simulated humanoid/legged control stacks typically include (or explicitly bypass, using simulator ground-truth) a **base state estimator** fusing IMU data with stance-leg forward kinematics — a component with no equivalent in fixed-base manipulator simulation, and one whose fidelity (sensor noise, contact detection latency) is a common source of sim-to-real discrepancy.

[Unverified: specific library API names, feature completeness, and default contact solver behavior may have changed since training data and should be checked against current documentation before implementation.]

---

### Floating-Base Kinematic Tree Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="Helvetica, Arial, sans-serif">
<title>Humanoid Floating-Base Kinematic Tree with Stance Constraint (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Floating Base Tree with Stance-Foot Constraint (svg_diagram)</text>

<line x1="50" y1="380" x2="650" y2="380" stroke="#999" stroke-width="2" />
<text x="600" y="398" font-size="11" fill="#777">world / ground</text>

<rect x="300" y="150" width="100" height="50" rx="8" fill="#eaf2f8" stroke="#2980b9" stroke-width="2" />
<text x="315" y="180" font-size="11" fill="#1a1a1a">Base (pelvis)</text>
<text x="240" y="160" font-size="10" fill="#c0392b">T_world_base = ?</text>
<text x="240" y="172" font-size="10" fill="#c0392b">(estimated, not measured)</text>

<line x1="320" y1="200" x2="270" y2="270" stroke="#7f8c8d" stroke-width="2" />
<line x1="270" y1="270" x2="290" y2="330" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="4,3" />
<circle cx="270" cy="270" r="5" fill="#7f8c8d" />
<circle cx="290" cy="330" r="6" fill="#e67e22" />
<text x="200" y="345" font-size="10" fill="#e67e22">swing foot (no ground constraint)</text>

<line x1="380" y1="200" x2="420" y2="270" stroke="#27ae60" stroke-width="2.5" />
<line x1="420" y1="270" x2="410" y2="380" stroke="#27ae60" stroke-width="2.5" />
<circle cx="420" cy="270" r="5" fill="#27ae60" />
<circle cx="410" cy="380" r="6" fill="#27ae60" />
<text x="425" y="345" font-size="10" fill="#27ae60">stance foot</text>
<text x="425" y="358" font-size="10" fill="#27ae60">T_world_foot = fixed</text>

<line x1="300" y1="165" x2="240" y2="130" stroke="#8e44ad" stroke-width="2" />
<line x1="240" y1="130" x2="210" y2="90" stroke="#8e44ad" stroke-width="2" />
<circle cx="210" cy="90" r="5" fill="#8e44ad" />
<text x="130" y="85" font-size="10" fill="#8e44ad">left arm end-effector</text>
<line x1="400" y1="165" x2="460" y2="130" stroke="#8e44ad" stroke-width="2" />
<line x1="460" y1="130" x2="490" y2="90" stroke="#8e44ad" stroke-width="2" />
<circle cx="490" cy="90" r="5" fill="#8e44ad" />
<text x="500" y="85" font-size="10" fill="#8e44ad">right arm end-effector</text>

<rect x="40" y="220" width="150" height="40" rx="6" fill="#fdf2e9" stroke="#e67e22" />
<text x="50" y="245" font-size="10" fill="#333">Base pose solved via</text>
<text x="50" y="257" font-size="10" fill="#333">stance-leg FK + IMU fusion</text>
</svg>

---

### Practical Simulation Workflow

```mermaid
flowchart TD
    A[Load kinematic tree: URDF/SDF with floating base joint] --> B[Read joint encoder values]
    B --> C[Detect current stance foot via contact sensor or force threshold]
    C --> D[Compute forward kinematics from stance foot to base frame]
    D --> E[Fuse with IMU orientation for base pose estimate]
    E --> F[Compute full-tree forward kinematics from estimated base pose]
    F --> G[Compute CoM position and CoM Jacobian]
    G --> H[Evaluate balance margin relative to support polygon]
    H --> I[Feed into whole body hierarchical IK / controller]
    I --> J[Command joint actuators]
    J --> B
```

---

**Related Topics**

- Zero Moment Point (ZMP) and dynamic balance criteria
- Whole-body control and hierarchical task-priority optimization
- Gait generation and footstep planning for bipeds and quadrupeds
- Contact dynamics and friction modeling in physics engines (MuJoCo, Isaac Gym)
- Floating-base state estimation (IMU + leg odometry fusion, Kalman filtering)
- Closed-loop kinematic chains and parallel mechanisms
- Sim-to-real transfer challenges specific to legged locomotion