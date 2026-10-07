## Forward Kinematics of Serial Manipulators


### Overview

Forward kinematics (FK) computes the pose (position and orientation) of a serial manipulator's end-effector, or any intermediate link, as a function of its joint variables — given a joint configuration $\mathbf{q} = [q_1, q_2, \ldots, q_n]^T$, FK answers "where is the tool frame in space?" This is the foundational computation underlying nearly everything else in kinematics simulation: visualization, Jacobian computation, workspace analysis, and as the forward model that inverse kinematics solvers iterate against.

### Key Points

- Forward kinematics for a serial chain is computed by composing a sequence of **homogeneous transformation matrices**, one per joint, each expressing the pose of one link's frame relative to the previous link's frame — the end-effector's pose relative to the base is simply the product of this chain of transforms.
- The **Denavit-Hartenberg (DH) convention** is the traditional, systematic method for assigning link frames and parameterizing each joint's transform with exactly four parameters, though modern robotics increasingly also uses direct transform composition (via URDF/SDF joint origins directly, as covered under the robot description format items) without strict DH frame assignment.
- FK is a **purely algebraic, non-iterative** computation (unlike inverse kinematics, which is generally iterative or requires closed-form case analysis) — given joint angles, the chain of matrix multiplications directly yields the answer with no search or convergence involved.
- Numerical conditioning and representation choices (rotation matrices vs. quaternions vs. Euler angles for expressing orientation) matter for FK's downstream consumers (Jacobians, IK, simulation state representation) even though the core FK computation itself is straightforward regardless of representation.

### Homogeneous Transformations

A rigid body pose (position + orientation) in 3D is compactly represented as a $4\times 4$ homogeneous transformation matrix:

$$T = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^T & 1 \end{bmatrix}$$

where $R \in SO(3)$ is a $3\times3$ rotation matrix and $\mathbf{p} \in \mathbb{R}^3$ is the translation vector. This representation is chosen specifically because composing two sequential rigid transformations reduces to ordinary matrix multiplication:

$$T_{\text{combined}} = T_1 \, T_2$$

which is exactly the operation forward kinematics needs to chain together a manipulator's sequence of joint transforms.

### The Forward Kinematics Chain

For a serial manipulator with $n$ joints, define $T_i^{i-1}$ as the homogeneous transform from link frame $i-1$ to link frame $i$ (a function of joint variable $q_i$ for a single-DOF joint, or the identity/fixed transform for a rigidly-attached, non-actuated connection). The end-effector's pose relative to the base frame is the accumulated product:

$$T_n^0(\mathbf{q}) = T_1^0(q_1) \, T_2^1(q_2) \, T_3^2(q_3) \, \cdots \, T_n^{n-1}(q_n)$$

```mermaid
flowchart TD
    A["Base frame (link 0)"] -->|"T_1^0(q_1)"| B["Link 1 frame"]
    B -->|"T_2^1(q_2)"| C["Link 2 frame"]
    C -->|"T_3^2(q_3)"| D["Link 3 frame"]
    D -->|"..."| E["Link n frame (end-effector)"]
    F["T_n^0 = T_1^0 * T_2^1 * T_3^2 * ... * T_n^(n-1)"]
```

Each individual joint transform $T_i^{i-1}(q_i)$ depends on the joint type:

- **Revolute joint**: $T_i^{i-1}(q_i)$ combines a fixed offset (the joint's static position/orientation relative to the previous link, as specified in the robot's description — the URDF `<joint><origin>` and `<axis>` elements, or the DH parameters, discussed below) with a rotation of $q_i$ radians about the joint's axis.
- **Prismatic joint**: combines the fixed offset with a translation of $q_i$ meters along the joint's axis.
- **Fixed joint**: a constant transform with no joint-variable dependence at all (this is exactly the `fixed` joint type discussed under URDF structure).

This formulation is a direct generalization of the same joint-transform concept introduced under URDF's `<joint>` element and MJCF's nested-body joint model — forward kinematics is, in effect, the mathematical operation those description formats' joint/link trees are structured to support efficiently.

### Denavit-Hartenberg (DH) Parameterization

The classical, still widely-taught systematic method for defining $T_i^{i-1}$ is the Denavit-Hartenberg convention, which assigns a coordinate frame to each link according to specific geometric rules (each frame's $z$-axis along that link's joint axis, its $x$-axis along the common normal between consecutive joint axes) such that the transform between consecutive frames is fully described by exactly **four parameters**:

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Link length | $a_i$ | Distance along $x_i$ from $z_{i-1}$ to $z_i$ |
| Link twist | $\alpha_i$ | Angle about $x_i$ from $z_{i-1}$ to $z_i$ |
| Link offset | $d_i$ | Distance along $z_{i-1}$ from $x_{i-1}$ to $x_i$ |
| Joint angle | $\theta_i$ | Angle about $z_{i-1}$ from $x_{i-1}$ to $x_i$ |

For a revolute joint, $\theta_i$ is the joint variable ($a_i, \alpha_i, d_i$ are fixed constants describing the link geometry); for a prismatic joint, $d_i$ is the joint variable instead. The per-joint transform decomposes into four elementary transforms:

$$T_i^{i-1} = \text{Rot}_z(\theta_i) \, \text{Trans}_z(d_i) \, \text{Trans}_x(a_i) \, \text{Rot}_x(\alpha_i)$$



$$T_i^{i-1} = \begin{bmatrix} \cos\theta_i & -\sin\theta_i \cos\alpha_i & \sin\theta_i \sin\alpha_i & a_i \cos\theta_i \\ \sin\theta_i & \cos\theta_i \cos\alpha_i & -\cos\theta_i \sin\alpha_i & a_i \sin\theta_i \\ 0 & \sin\alpha_i & \cos\alpha_i & d_i \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

**Why DH remains relevant despite modern description formats not requiring it**: DH's four-parameter-per-joint minimality made it valuable historically for compact tabulation and for certain closed-form IK derivation techniques (discussed under inverse kinematics), and it remains the standard notation in much of the academic robotics literature and many industrial robot datasheets — but it is not a requirement for computing FK in general. A robot's URDF or SDF joint origins and axes already fully specify the same information (the fixed offset plus joint-axis direction), and FK can be computed directly from those without ever constructing an explicit DH table, which is the more common practice in modern URDF/ROS-based tooling (e.g., `tf`/`tf2`'s frame transform chain and `robot_state_publisher`, which compute FK directly from the URDF's joint tree rather than a separately-authored DH parameterization).

[Unverified] There are multiple historically-used DH convention variants (the "standard" or "classic" DH convention versus the "modified" or "Craig" convention), which differ in transform ordering and can produce different-looking parameter tables for the same physical robot; when consulting a specific robot's published DH parameters, the convention in use should be confirmed rather than assumed, since mixing conventions produces incorrect results.

```mermaid
flowchart TD
    A["DH frame assignment: z-axis along joint axis, x-axis along common normal"] --> B["Four parameters per joint: a, alpha, d, theta"]
    B --> C["Elementary transform decomposition: Rot_z * Trans_z * Trans_x * Rot_x"]
    C --> D["Per-joint homogeneous transform matrix"]
    D --> E["Chain-multiply across all joints for full FK"]
```

### Direct Transform Composition (Non-DH Approach)

Given a modern robot description (URDF, SDF, MJCF, USD, as covered across the format items), each joint's fixed offset (`<origin>`) and axis (`<axis>`) are already directly specified without needing DH-style frame-assignment rules. FK is then computed as:

$$T_i^{i-1}(q_i) = T_{\text{origin},i} \cdot T_{\text{joint-motion}}(q_i)$$

where $T_{\text{origin},i}$ is the fixed joint-origin transform (as authored directly in the robot description) and $T_{\text{joint-motion}}(q_i)$ is a pure rotation about the joint's axis (for revolute) or translation along it (for prismatic), evaluated at the current joint variable. This is functionally equivalent to the DH approach in the sense of producing the same overall chain-composed result, but doesn't require adherence to DH's specific frame-placement rules — it works directly with whatever frames the robot's actual description format assigns to each link, which is why it's the more natural fit for computing FK programmatically from a URDF/SDF/MJCF/USD-described robot rather than first converting the description into an explicit DH table.

### Orientation Representation Considerations

While the rotation component $R$ within the homogeneous transform is conceptually a $3\times3$ matrix throughout the FK derivation above, practical implementations often use alternative representations for storage, interpolation, or numerical reasons:

- **Rotation matrices**: direct, unambiguous, but over-parameterized (9 numbers for 3 DOF of actual rotational freedom) and require explicit re-orthonormalization after repeated numerical composition to avoid drift away from a valid rotation.
- **Quaternions**: a common choice for representing and composing rotations numerically (4 parameters, one redundancy easily maintained via unit-norm normalization), avoiding the gimbal-lock singularity that Euler-angle representations suffer from, and composing via quaternion multiplication rather than matrix multiplication — many simulation and robotics libraries store link orientations as quaternions internally even while the underlying FK derivation is most naturally expressed via the homogeneous-transform/rotation-matrix formalism above.
- **Euler angles / roll-pitch-yaw**: intuitive for human authoring (this is why URDF's `<origin rpy="...">` uses this representation) but suffer from gimbal lock (loss of one rotational degree of freedom at certain orientations) and are generally converted to rotation matrices or quaternions internally before FK's chain-multiplication is actually performed, rather than composed directly in Euler-angle form.

### Computational Considerations

- **Chain length and computational cost**: FK's cost scales linearly with the number of joints in the chain (one $4\times4$ matrix multiplication per joint), making it cheap enough to compute at very high rates (control-loop frequencies, real-time simulation) even for manipulators with many DOF — this is a key reason FK, unlike IK, rarely presents a performance bottleneck in practice.
- **Branching kinematic trees**: for a robot with multiple end-effectors or branches (e.g., a humanoid with two arms and a head, all branching from a common torso), FK for each branch is computed independently by following that branch's specific chain of transforms from the base — the underlying computation is unchanged from the single-serial-chain case, just applied per-branch, which is exactly the tree structure URDF/SDF/MJCF/USD all represent natively (as discussed across those format items).
- **Relationship to the Jacobian**: the derivative of the FK chain with respect to joint variables (how end-effector pose changes for small changes in joint angles) is exactly the manipulator Jacobian, a distinct but closely related computation built directly on top of the FK chain's structure, relevant to velocity kinematics, force/torque relationships, and as a core ingredient in most iterative inverse kinematics methods.

### Comparison: DH vs. Direct Description-Based FK

| Aspect | DH Parameterization | Direct Description-Based (URDF/SDF/MJCF/USD) |
| --- | --- | --- |
| Parameters per joint | Exactly 4 ($a, \alpha, d, \theta$), given specific frame-assignment rules | Full 6-DOF origin transform (position + orientation) plus axis, generally more parameters but no frame-assignment constraint |
| Frame assignment | Rule-governed (z along joint axis, x along common normal) | Whatever the description format's authored link frames happen to be |
| Traditional use | Academic robotics literature, manufacturer datasheets, closed-form IK derivation | Modern ROS/simulation tooling (`tf`/`tf2`, `robot_state_publisher`), general programmatic FK |
| Ambiguity risk | Multiple DH convention variants can produce differing parameter tables for the same robot | None (URDF/SDF/MJCF/USD each have one well-defined joint-transform convention per format) |
| Compactness | More compact tabulation for documentation purposes | Less compact but directly matches the authored robot description with no re-derivation step |

### Related Topics

- URDF structure and best practices, MJCF format for MuJoCo-based models (source of joint origin/axis data for direct FK computation)
- Inverse kinematics methods for serial and redundant manipulators
- The manipulator Jacobian and velocity kinematics
- Quaternion and rotation representation for robotics
- Workspace analysis and reachability for serial manipulators
- ROS `tf`/`tf2` frame transform tree architecture