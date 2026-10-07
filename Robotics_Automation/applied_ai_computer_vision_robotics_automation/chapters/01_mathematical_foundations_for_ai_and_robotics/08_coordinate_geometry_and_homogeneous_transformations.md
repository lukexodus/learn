## Coordinate Geometry and Homogeneous Transformations


### Coordinate Frames in Robotics and Vision

Robotic and vision systems track quantities (positions, orientations, sensor readings) relative to multiple **coordinate frames**: a world frame, a robot base frame, individual link frames, a camera frame, and an end-effector frame. Consistent transformation between these frames is foundational to nearly every downstream task — motion planning, sensor fusion, and rendering.

**Key Points**

- A **pose** describes both the position and orientation of one frame relative to another, jointly specifying where an object or sensor is and which way it is facing.
- **Rigid body transformations** preserve distances and angles between points (no stretching or shearing) and consist of exactly two components: rotation and translation.
- Consistent frame notation (e.g., $T^{world}_{camera}$ denoting the transform expressing the camera frame in world coordinates) is essential in practice, since transformation chains are only valid when composed in the correct order and direction.

### Rotation Representations

**Key Points**

- **Rotation matrices** ($3\times3$, orthogonal, $\det=+1$, forming the special orthogonal group $SO(3)$) represent orientation unambiguously and compose via simple matrix multiplication, but use 9 numbers to represent 3 degrees of freedom, requiring explicit orthogonality constraints to remain valid under numerical operations.
- **Euler angles** (roll-pitch-yaw or similar) use exactly 3 parameters but suffer from **gimbal lock** — a configuration where two rotation axes become aligned, causing a loss of one rotational degree of freedom and creating discontinuities/singularities in the representation.
- **Axis-angle representation** describes a rotation by a unit axis $\hat{n}$ and angle $\theta$; **Rodrigues' rotation formula** converts axis-angle to a rotation matrix:

$$R = I + \sin\theta\,[\hat n]_\times + (1-\cos\theta)[\hat n]_\times^2$$

where $[\hat n]_\times$ is the skew-symmetric cross-product matrix of $\hat n$.

- **Quaternions** $q = w + xi + yj + zk$ (unit norm) provide a singularity-free 4-parameter representation, are more numerically compact for interpolation (via SLERP, spherical linear interpolation) than rotation matrices, and avoid gimbal lock — the standard internal representation in most modern robotics middleware (e.g., ROS) and physics engines. Quaternion composition uses quaternion multiplication rather than matrix multiplication, and double-covers $SO(3)$ ($q$ and $-q$ represent the same rotation).

### Homogeneous Coordinates

**Homogeneous coordinates** append an extra dimension to represent points and vectors, allowing translation to be folded into a single linear (matrix) operation alongside rotation and scaling.

**Key Points**

- A 3D point $p = (x,y,z)$ is represented in homogeneous form as $\tilde p = (x,y,z,1)^T$; a 3D direction/vector (no fixed position) is represented as $(x,y,z,0)^T$ — the trailing $0$ ensures translation does not affect free vectors under transformation, which is the correct physical behavior (e.g., a velocity vector shouldn't be shifted by a change in frame origin).
- This representation converts **affine transformations** (rotation + translation, which are not linear in ordinary coordinates because of the added offset) into a single matrix multiplication in homogeneous coordinates — a critical simplification for chaining multiple transformations.
- In computer vision, homogeneous coordinates also naturally represent points at infinity (direction vectors with $w=0$) and are essential to projective geometry, where camera perspective projection is inherently a homogeneous, non-affine operation.

### The Homogeneous Transformation Matrix

A rigid body transformation combining rotation $R \in SO(3)$ and translation $t \in \mathbb{R}^3$ is packaged into a single $4\times4$ matrix:

$$T = \begin{bmatrix} R & t \\ 0^T & 1 \end{bmatrix} \in SE(3)$$

where $SE(3)$ (the Special Euclidean group) is the group of all valid rigid body transformations.

**Key Points**

- Applying $T$ to a homogeneous point: $\tilde p' = T\tilde p$ performs rotation and translation together: $p' = Rp + t$.
- **Composition**: transforming through multiple frames is simple matrix multiplication: $T^{world}_{ee} = T^{world}_{base} \, T^{base}_{link1} \, T^{link1}_{link2} \cdots T^{linkN}_{ee}$ — the mathematical basis of **forward kinematics**, computing an end-effector's world pose from a chain of joint transforms.
- **Inversion** of a homogeneous transform is not a generic $4\times4$ matrix inverse; it exploits the rigid structure directly: $T^{-1} = \begin{bmatrix} R^T & -R^Tt \\ 0^T & 1 \end{bmatrix}$, using the fact that $R^{-1}=R^T$ for orthogonal rotation matrices — significantly cheaper than general matrix inversion.
- Homogeneous transforms are the standard representation passed between coordinate frames in robot description formats (e.g., URDF joint definitions) and in SLAM pose graphs (where each node stores a pose and edges store relative transforms with associated uncertainty).

**Example**

If a camera is mounted with a known fixed offset relative to a robot's base ($T^{base}_{camera}$), and the robot's world pose is tracked as $T^{world}_{base}$, then any point $p_{camera}$ detected in the camera frame is expressed in world coordinates as:

$$p_{world} = T^{world}_{base}\, T^{base}_{camera}\, p_{camera}$$

### Camera Projection Geometry

**Key Points**

- The **pinhole camera model** projects a 3D point in the camera frame onto a 2D image plane via a perspective (non-affine) transformation, expressed in homogeneous coordinates as $\tilde p_{img} = K[R|t]\tilde p_{world}$, where $K$ is the intrinsic camera matrix (focal length, principal point) and $[R|t]$ is the extrinsic pose of the camera relative to the world.
- Perspective projection is not affine because it involves a division by the depth coordinate $z$ to obtain final pixel coordinates — homogeneous coordinates allow this projective transformation to still be expressed as a single matrix multiplication, with the division performed only at the final dehomogenization step ($x_{pixel} = \tilde x/\tilde w$).
- **Epipolar geometry** and the **fundamental/essential matrix** (relating corresponding points between two camera views) build directly on this homogeneous projective framework, forming the basis for stereo depth estimation and structure-from-motion.

### Screw Theory and Twists (Advanced Representation)

**Key Points**

- A **twist** $\xi \in \mathfrak{se}(3)$ represents instantaneous rigid body velocity (linear + angular) as a 6-vector, and relates to a homogeneous transform via the matrix exponential: $T = e^{[\xi]\theta}$, generalizing the axis-angle/Rodrigues relationship from rotations ($SO(3)$) to full rigid motions ($SE(3)$).
- This formulation underlies the **Product of Exponentials (PoE)** approach to forward kinematics, an alternative to Denavit-Hartenberg parameterization that some modern robotics libraries favor for its more direct geometric interpretability and avoidance of DH-specific frame assignment ambiguities.

### Diagram: Coordinate Frame Chain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<text x="260" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Coordinate Frame Chain (svg_diagram)</text>
<circle cx="60" cy="150" r="6" fill="#2166ac" />
<text x="60" y="175" text-anchor="middle" font-size="11" fill="#2166ac">World</text>
<line x1="66" y1="150" x2="170" y2="150" stroke="#333" stroke-width="2" marker-end="url(#af1)" />
<text x="118" y="140" text-anchor="middle" font-size="10" fill="#333">T_world_base</text>
<circle cx="180" cy="150" r="6" fill="#2b8a3e" />
<text x="180" y="175" text-anchor="middle" font-size="11" fill="#2b8a3e">Base</text>
<line x1="186" y1="150" x2="290" y2="150" stroke="#333" stroke-width="2" marker-end="url(#af1)" />
<text x="238" y="140" text-anchor="middle" font-size="10" fill="#333">T_base_link1</text>
<circle cx="300" cy="150" r="6" fill="#b2182b" />
<text x="300" y="175" text-anchor="middle" font-size="11" fill="#b2182b">Link1</text>
<line x1="306" y1="150" x2="410" y2="150" stroke="#333" stroke-width="2" marker-end="url(#af1)" />
<text x="358" y="140" text-anchor="middle" font-size="10" fill="#333">T_link1_ee</text>
<circle cx="420" cy="150" r="6" fill="#c07a00" />
<text x="420" y="175" text-anchor="middle" font-size="11" fill="#c07a00">End-effector</text>
<path d="M 60 160 Q 240 230 420 160" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#af1)" />
<text x="240" y="245" text-anchor="middle" font-size="11" fill="#666">T_world_ee = T_world_base * T_base_link1 * T_link1_ee</text>
</svg>

### Diagram: Rotation Representation Conversions

```mermaid
flowchart TD
    A["Rotation matrix R (SO(3))"] -->|axis-angle extraction| B["Axis-angle (n_hat, theta)"]
    B -->|Rodrigues formula| A
    A -->|conversion| C["Quaternion q (unit norm)"]
    C -->|quaternion to matrix| A
    A -->|conversion, gimbal-lock risk| D["Euler angles (roll, pitch, yaw)"]
    D -->|conversion| A
    C -->|SLERP interpolation| C
```

### Computational Considerations

- Rotation matrices can drift from orthogonality due to accumulated floating-point error across repeated compositions; periodic re-orthogonalization (e.g., via SVD projection onto the nearest orthogonal matrix, or quaternion re-normalization) is standard practice in long-running pose-tracking systems.
- Quaternion double-cover ($q$ and $-q$ representing the same rotation) requires care in interpolation and averaging algorithms to avoid selecting the "long way around" path; sign-consistency checks are a common practical fix.
- [Unverified] The specific rotation representation chosen by a given robotics library or middleware (matrices, quaternions, or Euler conventions) can vary in axis ordering and handedness convention, so representation mismatches at library or hardware-driver boundaries are a documented source of practical integration bugs.

**Related Topics**

- Forward and inverse kinematics via Denavit-Hartenberg and Product of Exponentials
- Quaternion algebra and SLERP interpolation
- Pinhole camera model and intrinsic/extrinsic calibration
- Epipolar geometry, the fundamental/essential matrix, and stereo vision
- Lie groups and Lie algebras ($SO(3)$, $SE(3)$) in robotics
- Pose-graph SLAM and relative transform uncertainty
- Extended Kalman Filter state representation for orientation estimation
- Screw theory and instantaneous rigid body velocity (twists)