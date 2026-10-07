## Linear Algebra: Vectors, Matrices, Transformations


### Overview

Linear algebra provides the mathematical language for representing position, orientation, and motion in robotics and simulation. Every rigid-body pose, every coordinate frame transformation, every sensor reading projected into world coordinates, and every joint-space-to-task-space mapping in a robot manipulator relies on vectors, matrices, and the linear transformations they encode. This section covers the core constructs used throughout robotics: vector spaces and operations, matrix representations of linear maps, and the specific transformation matrices used to represent rotation, translation, and scaling in both 2D and 3D.

### Vectors

**Definition**: A vector is an ordered tuple of numbers representing a quantity with both magnitude and direction (e.g., position, velocity, force) within an $n$-dimensional space.

**Key Points**:

- A 3D position vector is written $\mathbf{v} = [v_x, v_y, v_z]^T$, representing displacement along three orthogonal axes.
- **Vector addition** and **scalar multiplication** are the two fundamental operations defining a vector space; a linear combination of vectors is any sum of scalar multiples of those vectors.
- The **dot product** (inner product) of two vectors, $\mathbf{a} \cdot \mathbf{b} = \sum_i a_i b_i$, produces a scalar and is used to compute projections, angles between vectors, and work/energy quantities in dynamics.
- The **cross product**, defined only in 3D (and analogously in 7D), $\mathbf{a} \times \mathbf{b}$, produces a vector orthogonal to both inputs and is fundamental to computing angular velocity, torque, and surface normals.
- The **norm** (magnitude) of a vector, $\|\mathbf{v}\| = \sqrt{\mathbf{v} \cdot \mathbf{v}}$, gives its length; a **unit vector** has norm 1 and is used to represent pure direction (e.g., a joint's rotation axis).

**Example**: A robot end-effector's linear velocity vector $\mathbf{v} = [0.2, 0.0, -0.1]^T$ m/s indicates motion of 0.2 m/s along the x-axis and -0.1 m/s along the z-axis, with zero motion along y.

### Matrices

**Definition**: A matrix is a rectangular array of numbers representing a linear transformation between vector spaces; an $m \times n$ matrix maps vectors in $\mathbb{R}^n$ to vectors in $\mathbb{R}^m$.

**Key Points**:

- **Matrix-vector multiplication**, $\mathbf{y} = A\mathbf{x}$, applies the linear transformation encoded by $A$ to the vector $\mathbf{x}$.
- **Matrix-matrix multiplication** composes transformations: applying transformation $B$ followed by transformation $A$ to a vector $\mathbf{x}$ is equivalent to applying the single combined matrix $AB$ to $\mathbf{x}$ — but matrix multiplication is **not commutative** in general ($AB \neq BA$), a property with direct physical significance for the order in which rotations are applied.
- The **identity matrix** $I$ leaves any vector unchanged: $I\mathbf{x} = \mathbf{x}$.
- The **inverse** of a matrix $A^{-1}$, when it exists, satisfies $A^{-1}A = I$, and is used to "undo" a transformation — critical for converting between coordinate frames in both directions.
- The **transpose** $A^T$ swaps rows and columns; for rotation matrices specifically, the transpose equals the inverse ($R^T = R^{-1}$), a property that makes inverting a pure rotation computationally trivial.
- The **determinant** of a matrix indicates whether the transformation preserves, reverses, or collapses volume/orientation; a rotation matrix always has determinant $+1$, while a reflection has determinant $-1$.

### Homogeneous Transformations

**Definition**: To represent both rotation and translation in a single matrix operation — essential for chaining coordinate frame transformations in robotics — position vectors are extended to **homogeneous coordinates**, and rotation/translation are combined into a single $4 \times 4$ (for 3D) **homogeneous transformation matrix**.

**Key Points**:

- A 3D point $[x, y, z]^T$ is represented in homogeneous coordinates as $[x, y, z, 1]^T$.
- The homogeneous transformation matrix has the block structure:

$$T = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^T & 1 \end{bmatrix}$$

where $R$ is a $3\times3$ rotation matrix and $\mathbf{p}$ is a $3\times1$ translation vector.

- Applying $T$ to a homogeneous point performs rotation and translation in one matrix-vector multiplication: $\mathbf{p}' = T\mathbf{p}$.
- Chaining coordinate frame transformations (e.g., from a robot's base frame to its end-effector frame through several joint frames) is accomplished by simply multiplying the individual homogeneous transformation matrices in sequence: $T_{base \to ee} = T_1 T_2 \cdots T_n$.
- This chaining property is the mathematical foundation of **forward kinematics** for serial-link robot manipulators, where each $T_i$ represents the transformation contributed by joint $i$.

### Rotation Representations

**Key Points**:

- **Rotation matrices** ($3\times3$, orthogonal, determinant $+1$) are the most direct representation but are redundant (9 numbers to represent 3 degrees of freedom) and can be computationally expensive to interpolate smoothly.
- **Euler angles** (e.g., roll-pitch-yaw) represent orientation as three sequential rotations about coordinate axes; they are intuitive but suffer from **gimbal lock** — a configuration where two rotation axes align, causing a loss of one rotational degree of freedom.
- **Quaternions** represent orientation using four numbers (one scalar, three vector components) and avoid gimbal lock while supporting smooth interpolation (via SLERP — spherical linear interpolation); they are widely used in robotics and simulation for their numerical stability and compactness, though the relationship between quaternion components and intuitive rotation angles is less direct than Euler angles. [Inference — general characterization; specific implementation trade-offs vary by library and application]
- **Axis-angle representation** describes a rotation as a single rotation angle about a specified unit-vector axis, directly connected to quaternions via the exponential map and commonly used to specify joint rotation axes in robot kinematic descriptions.

### Illustration: Coordinate Frame Chaining (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Homogeneous Transform Chaining (svg_diagram)</text>
<rect x="40" y="80" width="140" height="60" rx="8" fill="#eef3ff" stroke="#3b5bdb" stroke-width="2" />
<text x="110" y="115" text-anchor="middle" font-size="13" fill="#1a1a1a">Base Frame</text>
<line x1="180" y1="110" x2="260" y2="110" stroke="#3b5bdb" stroke-width="2" marker-end="url(#ar)" />
<text x="220" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">T₁</text>
<rect x="260" y="80" width="140" height="60" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
<text x="330" y="115" text-anchor="middle" font-size="13" fill="#1a1a1a">Joint 1 Frame</text>
<line x1="400" y1="110" x2="480" y2="110" stroke="#e8590c" stroke-width="2" marker-end="url(#ar)" />
<text x="440" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">T₂</text>
<rect x="480" y="80" width="140" height="60" rx="8" fill="#e6fff2" stroke="#0ca678" stroke-width="2" />
<text x="550" y="115" text-anchor="middle" font-size="13" fill="#1a1a1a">Joint 2 Frame</text>
<line x1="620" y1="110" x2="700" y2="110" stroke="#0ca678" stroke-width="2" marker-end="url(#ar)" />
<text x="660" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">T₃</text>
<rect x="620" y="180" width="140" height="60" rx="8" fill="#f3e8ff" stroke="#7048e8" stroke-width="2" />
<text x="690" y="215" text-anchor="middle" font-size="13" fill="#1a1a1a">End-Effector</text>
<line x1="700" y1="140" x2="690" y2="180" stroke="#7048e8" stroke-width="2" marker-end="url(#ar)" />

<text x="400" y="270" text-anchor="middle" font-size="13" fill="`#1a1a1a`">T_base→ee = T₁ · T₂ · T₃</text>

</svg>

### Practical Example: 2D Rotation Matrix

A rotation by angle $\theta$ about the origin in 2D is represented by:

$$R(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}$$

Applying $R(90°)$ to the point $[1, 0]^T$ yields $[\cos 90°, \sin 90°]^T = [0, 1]^T$ — correctly rotating the point a quarter-turn counterclockwise. This 2D construction generalizes directly to the $3\times3$ rotation matrices used for 3D robot orientation (e.g., rotation about the x, y, or z axis individually, which can then be composed via matrix multiplication to represent an arbitrary orientation).

### Relevance to Simulation and Digital Twins

- **Scene graph transformations**: Simulation engines represent every object's pose in a scene as a homogeneous transformation relative to its parent in a scene hierarchy, using exactly the matrix-chaining principle described above to compute each object's world-frame pose.
- **Sensor-to-world projection**: Converting a simulated camera or LIDAR sensor's local detections into world coordinates (or vice versa) is a direct application of homogeneous transformation matrices.
- **Physics engine state representation**: Rigid-body solvers internally represent each body's pose using a combination of position vectors and orientation representations (commonly quaternions, for the numerical-stability reasons noted above), updating these via the equations of motion at each simulation timestep. [Inference]

### Related Topics

- Forward and inverse kinematics for serial manipulators
- Denavit-Hartenberg parameterization
- Quaternion algebra and SLERP interpolation
- Rigid-body dynamics and the equations of motion
- Coordinate frame conventions in robotics middleware (e.g., ROS TF)
- Jacobian matrices and differential kinematics