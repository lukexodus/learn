## Coordinate Frames and Rigid Transformations


### Overview

Robot kinematics fundamentally depends on representing the position and orientation of rigid bodies (links, sensors, end-effectors) and transforming these representations between different reference frames. A rigid transformation preserves distances and angles between all points of a body, consisting only of rotation and translation (no scaling or shearing).

### Coordinate Frames

**Key Points**

- A coordinate frame is defined by an origin point and a set of orthonormal basis vectors (typically right-handed: $\hat{x}, \hat{y}, \hat{z}$)
- Robotic systems maintain multiple frames simultaneously: world/global frame, robot base frame, individual link frames, sensor frames, end-effector frame
- Every measurement or command is meaningless without specifying the frame in which it is expressed; a position "(1, 0, 0)" has entirely different physical meaning depending on whether it is expressed in the world frame or the end-effector frame

**Common Frame Conventions**

- **World frame**: fixed, global reference, typically origin at a known point in the environment
- **Base frame**: attached to the robot's fixed base, related to the world frame by a (possibly time-varying, for mobile robots) transformation
- **Link frames**: one per rigid link in a kinematic chain, following conventions such as Denavit-Hartenberg (DH) parameters
- **Tool/end-effector frame**: attached to the functional tip of the robot (gripper, welding torch), the frame in which task-space commands are typically specified

### Representing Orientation

#### Rotation Matrices

A rotation matrix $R \in SO(3)$ (Special Orthogonal group) maps vectors from one frame to another:

$$R \in SO(3): R^TR = I, \det(R) = 1$$

- **Key Points**: 9 elements but only 3 degrees of freedom (the orthonormality constraints remove 6 DOF); numerically stable for composition but redundant in representation
- Elementary rotations about principal axes:

$$R_z(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}$$

- Composition of rotations is via matrix multiplication, and **order matters** (rotations do not commute): $R_1 R_2 \neq R_2 R_1$ in general

#### Euler Angles

- Represents orientation as three sequential rotations about specified axes (e.g., roll-pitch-yaw, or ZYX Euler angles)
- **Key Points**: minimal (3-parameter) and intuitive representation, but suffers from **gimbal lock** — a singularity where two rotation axes become aligned, causing loss of one rotational degree of freedom and numerical instability in angle extraction
- Convention-dependent: "roll-pitch-yaw" can mean different axis orders (XYZ, ZYX, etc.) across different libraries/textbooks, a common source of integration bugs when combining components from different sources

#### Quaternions

Represents orientation as a unit quaternion $q = w + xi + yj + zk$, $\|q\| = 1$:

$$q = \cos\left(\frac{\theta}{2}\right) + \sin\left(\frac{\theta}{2}\right)(u_x i + u_y j + u_z k)$$

where $\theta$ is rotation angle and $u$ is the unit rotation axis.

- **Key Points**: 4-parameter representation (with 1 constraint, so 3 effective DOF), no gimbal lock, computationally efficient composition (quaternion multiplication) and smooth interpolation via SLERP (spherical linear interpolation)
- **Double cover property**: $q$ and $-q$ represent the identical rotation, which requires care in comparison/averaging operations (naively averaging quaternions near this discontinuity produces incorrect results without sign-alignment)
- Standard representation in most modern robotics middleware (e.g., ROS) and sensor fusion filters (e.g., IMU orientation estimation)

### Rigid Transformations (SE(3))

A full rigid transformation combines rotation and translation, represented as a homogeneous transformation matrix:

$$T = \begin{bmatrix} R & p \\ 0_{1\times3} & 1 \end{bmatrix} \in SE(3)$$

where $R \in SO(3)$ is rotation and $p \in \mathbb{R}^3$ is translation.

**Key Points**

- $SE(3)$ (Special Euclidean group) has 6 degrees of freedom: 3 rotational, 3 translational
- Homogeneous coordinates allow both rotation and translation to be applied via a single matrix multiplication: a point $x$ in frame B, expressed in frame A, is $x_A = T_{AB} \, x_B$ (using homogeneous point $[x, y, z, 1]^T$)
- Transformation composition chains via matrix multiplication: $T_{AC} = T_{AB} \, T_{BC}$
- Inverse transformation has closed form (avoiding general matrix inversion):

$$T^{-1} = \begin{bmatrix} R^T & -R^Tp \\ 0 & 1 \end{bmatrix}$$

### Frame Transformation Chain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.tf { font-family: sans-serif; font-size: 12px; fill: #b8860b; font-style: italic; }
\</style\>
<rect class="node" x="20" y="100" width="140" height="50" />
<text class="label" x="90" y="130" text-anchor="middle">World Frame</text>
<rect class="node" x="240" y="100" width="140" height="50" />
<text class="label" x="310" y="130" text-anchor="middle">Base Frame</text>
<rect class="node" x="460" y="100" width="140" height="50" />
<text class="label" x="530" y="130" text-anchor="middle">Link N Frame</text>
<rect class="node" x="640" y="20" width="140" height="50" />
<text class="label" x="710" y="50" text-anchor="middle">Tool Frame</text>
<line x1="160" y1="125" x2="240" y2="125" stroke="#555" stroke-width="1.5" marker-end="url(#a2)" />
<text class="tf" x="170" y="115">T_base_world</text>
<line x1="380" y1="125" x2="460" y2="125" stroke="#555" stroke-width="1.5" marker-end="url(#a2)" />
<text class="tf" x="390" y="115">T_link_base</text>
<line x1="600" y1="115" x2="640" y2="65" stroke="#555" stroke-width="1.5" marker-end="url(#a2)" />
<text class="tf" x="610" y="90">T_tool_link</text>
<rect class="node" x="240" y="190" width="480" height="45" fill="#fdeecd" stroke="#b8860b" />
<text class="label" x="480" y="217" text-anchor="middle">T_tool_world = T_base_world · T_link_base · T_tool_link</text>
</svg>

### Transformation Composition Flow

```mermaid
flowchart LR
    A[Point in Tool Frame] -->|apply T_link_tool| B[Point in Link Frame]
    B -->|apply T_base_link| C[Point in Base Frame]
    C -->|apply T_world_base| D[Point in World Frame]
    D --> E[Global position/orientation known]
```

### Practical Considerations

- **Representation choice**: use quaternions for internal state representation and interpolation (avoids gimbal lock), Euler angles for human-readable I/O (debugging, UI display), rotation matrices for direct vector transformation in performance-critical inner loops
- **Numerical drift**: repeated composition of rotation matrices accumulates floating-point error that can violate orthonormality ($R^TR \neq I$) over many operations; periodic re-orthonormalization (e.g., via SVD or Gram-Schmidt) or working natively in quaternion space (renormalizing $\|q\|=1$) mitigates this
- **Frame convention consistency**: whether a transform represents "frame B expressed in frame A" versus "the transform that moves frame A to frame B" is a common source of sign/direction errors; explicit naming conventions (e.g., $T_{A}^{B}$ meaning "B relative to A") should be enforced consistently across a codebase

### Example

For a 6-DOF robotic arm computing the end-effector's world-frame pose from joint encoder readings:

1. Each joint contributes a transformation $T_i$ from link $i-1$ to link $i$, parameterized by the joint angle $\theta_i$ (typically via DH parameters)
2. The forward kinematics chain is $T_{world}^{tool} = T_{world}^{base} \cdot T_1 \cdot T_2 \cdots T_6 \cdot T_{tool}^{link6}$
3. Given joint angles from encoders, each $T_i(\theta_i)$ is computed and the matrices are multiplied left-to-right to yield the final end-effector pose in world coordinates

### Conclusion

Coordinate frames and rigid transformations provide the mathematical foundation for every kinematic computation in robotics — forward/inverse kinematics, sensor fusion, motion planning, and control all depend on correctly composing and inverting $SE(3)$ transformations between frames. Representation choice (rotation matrix, Euler angles, quaternion) is a practical engineering tradeoff between interpretability, numerical stability, and computational efficiency rather than a purely theoretical one.

### Related Topics

- Denavit-Hartenberg (DH) parameters and forward kinematics
- Forward and inverse kinematics solving methods
- Screw theory and twist/wrench representations
- Lie group and Lie algebra formulations ($\mathfrak{se}(3)$) for robotics
- ROS `tf2` transformation library
- Jacobians and differential kinematics
- Sensor extrinsic calibration (frame alignment between sensors)