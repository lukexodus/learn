## Forward Kinematics of Serial Manipulators


### Overview

Forward kinematics (FK) is the computation of the end-effector's position and orientation in a fixed reference (base) frame, given the values of all joint variables. For a serial manipulator — a chain of rigid links connected sequentially by joints — FK is a direct, closed-form calculation (unlike inverse kinematics, which is generally non-unique and often requires numerical or geometric solution methods). FK forms the foundation for velocity analysis (Jacobians), workspace determination, and trajectory verification.

### Problem Statement

**Key Points**

Given a serial chain of $n$ joints with joint variable vector $\mathbf{q} = [q_1, q_2, \ldots, q_n]^T$ (each $q_i$ being either a joint angle $\theta_i$ for a revolute joint or a displacement $d_i$ for a prismatic joint), forward kinematics computes the homogeneous transformation:

$${}^{0}_{n}T(\mathbf{q}) =
\begin{bmatrix}
{}^{0}_{n}R(\mathbf{q}) & {}^{0}_{n}p(\mathbf{q}) \\
0\;0\;0 & 1
\end{bmatrix}$$

where ${}^{0}_{n}R$ is the $3\times3$ rotation matrix describing end-effector orientation relative to the base, and ${}^{0}_{n}p$ is the $3\times1$ position vector of the end-effector origin relative to the base origin.

### Method 1: Denavit-Hartenberg Transformation Chain

The most widely taught method assigns a coordinate frame to each link using the Denavit-Hartenberg (DH) convention: each link's frame is related to the previous link's frame by exactly four parameters ($a_i, \alpha_i, d_i, \theta_i$), reducing the general six-degree-of-freedom rigid transform to a constrained four-parameter form. The individual link transform is:

$${}^{i-1}_{i}T =
\begin{bmatrix}
\cos\theta_i & -\sin\theta_i \cos\alpha_i & \sin\theta_i \sin\alpha_i & a_i \cos\theta_i \\
\sin\theta_i & \cos\theta_i \cos\alpha_i & -\cos\theta_i \sin\alpha_i & a_i \sin\theta_i \\
0 & \sin\alpha_i & \cos\alpha_i & d_i \\
0 & 0 & 0 & 1
\end{bmatrix}$$

The complete forward kinematics transform is the ordered matrix product of all individual link transforms:

$${}^{0}_{n}T = {}^{0}_{1}T \cdot {}^{1}_{2}T \cdot {}^{2}_{3}T \cdots {}^{n-1}_{n}T = \prod_{i=1}^{n} {}^{i-1}_{i}T(q_i)$$

Because matrix multiplication is not commutative, the order of multiplication must strictly follow the kinematic chain from base to end-effector; reversing or reordering the product yields an incorrect transform. This method is systematic and well-suited to tabulated parameter data but requires care in distinguishing the standard versus modified DH convention, since the two produce structurally different matrices for parameters describing the same physical robot.

```mermaid
flowchart LR
    A["Base Frame 0"] -- "T1(theta1)" --> B["Frame 1"]
    B -- "T2(theta2)" --> C["Frame 2"]
    C -- "..." --> D["Frame n-1"]
    D -- "Tn(theta_n)" --> E["End-Effector Frame n"]
```

### Method 2: Product of Exponentials (POE) / Screw Theory

An alternative formulation represents each joint's motion as a rigid-body screw motion (rotation and translation about/along a fixed axis in space), expressed via the matrix exponential of a twist (element of $\mathfrak{se}(3)$). For a revolute joint with axis $\boldsymbol\omega_i$ and a point $\mathbf{q}_i$ on that axis (both expressed in the base frame at the robot's reference/home configuration), the twist is:

$$\xi_i = \begin{bmatrix} \boldsymbol\omega_i \times (-\mathbf{q}_i \times \boldsymbol\omega_i) \\ \boldsymbol\omega_i \end{bmatrix}, \quad \text{(commonly written as } [\boldsymbol\omega_i, \mathbf{v}_i] \text{)}$$

The forward kinematics map is then:

$${}^{0}_{n}T(\mathbf{q}) = e^{[\xi_1]\theta_1} \, e^{[\xi_2]\theta_2} \cdots e^{[\xi_n]\theta_n} \, M$$

where $M$ is the home-configuration transform of the end-effector frame (when all joint variables are zero), and $[\xi_i]$ is the $4\times4$ matrix representation of the twist. Each exponential term $e^{[\xi_i]\theta_i}$ is computed via the Rodrigues-like closed-form formula for rigid motions, avoiding the need to define an intermediate frame per link.

**Advantages of POE relative to DH**: only one reference frame (the base) and one home-configuration frame ($M$) are required rather than a full chain of per-link frames; joint axes can be read directly from the physical robot's home configuration without the common-normal construction ambiguities that arise in DH when consecutive axes are parallel or intersecting. [Inference] Whether POE or DH is more convenient in a given software or teaching context is partly a matter of established toolchain support and pedagogical tradition rather than a strictly technical superiority in every case.

### Step-by-Step Procedure (DH-Based)

**Example**

1. Assign DH frames to every link following the standard frame-assignment rules ($z_i$ along joint $i+1$'s axis, $x_i$ along the common normal).
2. Tabulate the four DH parameters $(a_i, \alpha_i, d_i, \theta_i)$ for each link, marking which single parameter is the joint variable.
3. Compute each individual transform ${}^{i-1}_iT$ by substituting the parameters (numeric constants and the symbolic/numeric joint variable) into the standard DH matrix form.
4. Multiply the transforms in chain order to obtain ${}^{0}_{n}T$.
5. Extract end-effector position from the fourth column and orientation (as a rotation matrix, Euler angles, or quaternion) from the upper-left $3\times3$ block.

### Worked Example: 3-DOF Articulated Arm (RRR, Spatial)

**Example**

Consider a 3-DOF articulated manipulator: joint 1 rotates about a vertical axis (waist/yaw), joints 2 and 3 are parallel and rotate about horizontal axes (shoulder and elbow, pitch), with link lengths $a_2$ and $a_3$ for the upper arm and forearm respectively (a common "elbow manipulator" configuration).

| Link $i$ | $a_i$ | $\alpha_i$ | $d_i$ | $\theta_i$ |
| --- | --- | --- | --- | --- |
| 1 | $0$ | $90°$ | $d_1$ | $\theta_1$ |
| 2 | $a_2$ | $0$ | $0$ | $\theta_2$ |
| 3 | $a_3$ | $0$ | $0$ | $\theta_3$ |

Substituting into the standard DH matrix and multiplying ${}^{0}_1T \cdot {}^{1}_2T \cdot {}^{2}_3T$, the end-effector position resolves to:

$$x = \cos\theta_1 \left[a_2\cos\theta_2 + a_3\cos(\theta_2+\theta_3)\right]$$



$$y = \sin\theta_1 \left[a_2\cos\theta_2 + a_3\cos(\theta_2+\theta_3)\right]$$



$$z = d_1 + a_2\sin\theta_2 + a_3\sin(\theta_2+\theta_3)$$

**Output**: For $d_1 = 0.3\,m$, $a_2 = 0.4\,m$, $a_3 = 0.35\,m$, and joint angles $\theta_1 = 30°$, $\theta_2 = 40°$, $\theta_3 = -20°$:

Radial reach term: $a_2\cos\theta_2 + a_3\cos(\theta_2+\theta_3) = 0.4\cos(40°) + 0.35\cos(20°) = 0.4(0.766) + 0.35(0.940) = 0.306 + 0.329 = 0.635\,m$

$$x = \cos(30°)(0.635) = 0.866 \times 0.635 = 0.550\,m$$



$$y = \sin(30°)(0.635) = 0.5 \times 0.635 = 0.318\,m$$



$$z = 0.3 + 0.4\sin(40°) + 0.35\sin(20°) = 0.3 + 0.257 + 0.120 = 0.677\,m$$

End-effector position: $(0.550,\ 0.318,\ 0.677)\,m$ in the base frame.

### Orientation Representation

The upper-left $3\times3$ submatrix of ${}^{0}_{n}T$ gives the end-effector orientation as a rotation matrix, which can be converted to other representations as needed:

- **Euler angles** (e.g., ZYZ, ZYX): compact (3 parameters) but suffer from gimbal lock singularities at certain orientations.
- **Quaternions**: 4-parameter, singularity-free representation, commonly used in control and interpolation (e.g., SLERP for smooth orientation trajectories).
- **Axis-angle**: derived from the rotation matrix via the matrix logarithm, directly connects to the screw-theory/POE formulation.

### Computational and Practical Considerations

**Key Points**

- **Symbolic vs. numeric evaluation**: FK can be computed symbolically (useful for deriving closed-form Jacobians or verifying workspace equations) or numerically (standard in real-time robot control loops, evaluated at each control cycle from encoder-measured joint values).
- **Frame verification**: sanity-checking a derived FK model typically involves evaluating it at the robot's zero/home configuration and confirming the resulting transform matches the known physical home-pose geometry.
- **Redundant manipulators**: for $n > 6$ joint DOF in spatial applications (or $n > 3$ in planar), forward kinematics remains a straightforward direct computation despite the redundancy; it is inverse kinematics that becomes underdetermined (infinite solution sets) in the redundant case, not the forward map.
- **Numerical conditioning**: repeated matrix multiplication of many transforms in a long kinematic chain can accumulate floating-point error in software implementations over very long chains; [Inference] the practical significance of this accumulation depends on chain length and implementation precision and is generally negligible for typical industrial manipulators with 6-7 DOF.

### Related Topics

- The Denavit-Hartenberg parameter convention (frame assignment and parameter tabulation)
- Inverse kinematics: analytical (closed-form) and numerical (Jacobian-based iterative) solution methods
- Manipulator Jacobian derivation and its use in velocity kinematics and singularity analysis
- Workspace analysis: reachable and dexterous workspace boundary computation
- Product-of-exponentials formulation and Lie group/Lie algebra methods in robotics
- URDF/SDF robot description formats and their use in simulation-based FK verification