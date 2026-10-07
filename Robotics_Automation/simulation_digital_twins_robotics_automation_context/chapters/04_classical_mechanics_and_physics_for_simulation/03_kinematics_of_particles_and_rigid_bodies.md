## Kinematics of Particles and Rigid Bodies


### Kinematics vs. Dynamics

Kinematics describes the geometry of motion — position, velocity, and acceleration as functions of time — without reference to the forces or torques that cause that motion. This distinguishes it from dynamics, which relates motion to its causal forces (as in Newtonian or Lagrangian mechanics). Kinematics provides the mathematical vocabulary (position representations, velocity relationships, coordinate transformations) that dynamics formulations then populate with physical laws. In simulation and robotics, kinematic analysis is used independently of dynamics whenever only geometric relationships matter — for example, determining whether a robot arm can physically reach a target pose, irrespective of the torques required to get there.

### Particle Kinematics

A **particle** is treated as a point with no spatial extent, fully described by a position vector $\vec{r}(t)$ in a chosen reference frame. Velocity and acceleration are its time derivatives:

$$\vec{v}(t) = \frac{d\vec{r}}{dt}, \qquad \vec{a}(t) = \frac{d\vec{v}}{dt} = \frac{d^2\vec{r}}{dt^2}$$

**Key Points**

- Particle kinematics requires only 3 coordinates (in 3D space) to fully specify configuration, since orientation is undefined for a dimensionless point.
- Common coordinate representations include Cartesian $(x, y, z)$, cylindrical $(\rho, \phi, z)$, and spherical $(r, \theta, \phi)$, chosen based on the symmetry of the problem; the same physical motion looks different analytically depending on coordinate choice, though the underlying trajectory is identical.
- In simulation, tracking a rigid body's center of mass reduces to particle kinematics for the translational component, decoupled from the separate rotational (orientational) kinematics of the body.

### Rigid Body Configuration Space

A rigid body's full configuration requires six degrees of freedom: three translational (position of a reference point, typically the center of mass) and three rotational (orientation). The configuration space of a free rigid body is denoted $SE(3)$ (the Special Euclidean group in 3D), combining $\mathbb{R}^3$ (translation) with $SO(3)$ (the Special Orthogonal group, representing 3D rotations).

**Key Points**

- $SO(3)$ is a curved (non-Euclidean) manifold, not a flat vector space — this has direct practical consequences: naively averaging or linearly interpolating two orientations (e.g., two rotation matrices or Euler angle triples) does not generally produce a valid, physically meaningful intermediate orientation without using rotation-aware interpolation methods.
- Because $SO(3)$ has this non-Euclidean structure, rotation representations (Euler angles, rotation matrices, quaternions, axis-angle) each involve different tradeoffs in compactness, uniqueness, singularity behavior, and ease of composition — a central practical concern addressed by dedicated rotation-representation tooling in simulation engines.

### Rotation Representations

| Representation | Parameters | Singularities | Composition |
| --- | --- | --- | --- |
| Euler angles | 3 | Gimbal lock at specific orientations | Non-commutative, order-dependent |
| Rotation matrix | 9 (constrained, 3 independent) | None | Simple matrix multiplication |
| Axis-angle | 4 (axis + angle, or 3 as scaled vector) | None (though axis undefined at zero rotation) | Requires conversion for composition |
| Unit quaternion | 4 (constrained, 3 independent) | None (double-cover: $q$ and $-q$ represent the same rotation) | Quaternion multiplication |

**Key Points**

- **Gimbal lock** occurs when two of the three rotation axes in an Euler angle sequence become aligned, causing a loss of one effective rotational degree of freedom at that specific orientation — this is a structural property of the three-parameter Euler angle representation itself, not a numerical error, and it is unavoidable for any three-parameter minimal representation of $SO(3)$.
- Unit quaternions avoid gimbal lock and support numerically stable interpolation via **SLERP** (Spherical Linear Interpolation), making them the standard internal representation for orientation in most physics and animation engines, even when Euler angles are exposed at the user-facing API level for human readability.
- The quaternion double-cover property ($q$ and $-q$ representing identical rotations) requires care in interpolation and error-metric computation, since naively averaging quaternions without accounting for sign ambiguity can produce incorrect results.

### Angular Velocity and the Relationship to Orientation

**Angular velocity** $\vec{\omega}$ describes the instantaneous rate of rotation, related to the time derivative of orientation. For a rotation matrix $R(t)$, the relationship is:

$$\dot{R} = [\vec{\omega}]_\times R$$

Where $[\vec{\omega}]_\times$ is the skew-symmetric cross-product matrix of $\vec{\omega}$. For a unit quaternion $q(t)$, the equivalent relationship is:

$$\dot{q} = \frac{1}{2}\omega_q \otimes q$$

where $\omega_q = (0, \vec{\omega})$ is a pure quaternion formed from angular velocity, and $\otimes$ denotes quaternion multiplication.

**Key Points**

- Unlike linear velocity, which is simply the derivative of position in any representation, angular velocity is *not* the direct time derivative of any single minimal orientation parametrization (such as Euler angles) — it requires this indirect relationship via the skew-symmetric matrix or quaternion derivative formula, a frequent source of implementation errors when reasoning about rotational kinematics from first principles.
- Simulation engines integrate orientation forward in time using these relationships (e.g., updating a quaternion via its derivative, then re-normalizing to counteract floating-point drift away from the unit-norm constraint), rather than integrating Euler angles directly.

### Velocity of a Point on a Rigid Body

For a rigid body rotating with angular velocity $\vec{\omega}$ about a reference point (commonly the center of mass) moving with velocity $\vec{v}_{cm}$, the velocity of any other point $P$ on the body at position $\vec{r}_{P/cm}$ relative to that reference point is:

$$\vec{v}_P = \vec{v}_{cm} + \vec{\omega} \times \vec{r}_{P/cm}$$

**Example**

A robot's end-effector located a fixed distance from the wrist joint's rotation axis experiences a velocity contribution both from the wrist's translational motion and from the wrist's angular velocity crossed with the offset vector to the end-effector — this relationship is the kinematic basis for computing end-effector velocity from joint velocities via the manipulator Jacobian, since the Jacobian essentially assembles this rigid-body velocity relationship across the full kinematic chain.

**Key Points**

- This equation shows that even points on a rigid body with zero net translational velocity of the reference point can have nonzero velocity, purely from rotation — a common source of confusion when reasoning informally about "is this body moving."
- The analogous relationship for acceleration includes an additional centripetal-type term: $\vec{a}_P = \vec{a}_{cm} + \dot{\vec{\omega}} \times \vec{r}_{P/cm} + \vec{\omega} \times (\vec{\omega} \times \vec{r}_{P/cm})$, where the final term represents centripetal acceleration directed toward the rotation axis.

### Forward and Inverse Kinematics for Articulated Chains

For a serial-chain manipulator with joint angles $q = (q_1, \ldots, q_n)$, **forward kinematics** computes the end-effector pose (position and orientation) as a function of joint angles:

$$T_{end} = T_1(q_1) T_2(q_2) \cdots T_n(q_n)$$

Where each $T_i(q_i)$ is a homogeneous transformation matrix (a $4\times4$ matrix combining rotation and translation) parametrized by that joint's variable, commonly derived using **Denavit-Hartenberg (DH) parameters** — a standardized four-parameter convention for describing the relative transform between consecutive joint frames.

**Inverse kinematics** solves the reverse problem: given a desired end-effector pose, find joint angles $q$ that achieve it. Unlike forward kinematics, which is a straightforward function evaluation, inverse kinematics is generally **non-unique** (multiple joint configurations can produce the same end-effector pose — e.g., "elbow up" vs. "elbow down" configurations) and may have no solution at all if the target pose lies outside the manipulator's reachable workspace.

```mermaid
flowchart LR
    A["Joint Angles q"] -->|Forward Kinematics: direct evaluation| B["End-Effector Pose (position + orientation)"]
    B -->|Inverse Kinematics: generally non-unique, may be unsolvable| A
```

**Key Points**

- Inverse kinematics solutions are computed either analytically (closed-form, possible for manipulators with specific geometric structure, such as a spherical wrist) or numerically (iterative methods such as Jacobian-based gradient descent, e.g., the Jacobian transpose or pseudoinverse methods), with numerical methods being the general-purpose fallback when no closed-form solution exists. [Inference: the availability of a closed-form solution is manipulator-geometry-specific and cannot be assumed in general]
- The **manipulator Jacobian** $J(q)$ relates joint velocities to end-effector velocity: $\dot{x}_{end} = J(q)\dot{q}$, and is central to both velocity-level inverse kinematics and the force/torque relationships used in dynamics (via its transpose relating end-effector forces to joint torques).
- Configurations where the Jacobian loses rank are termed **kinematic singularities** — at these configurations, certain end-effector velocity directions become unachievable regardless of joint velocity magnitude, and numerical inverse kinematics solvers relying on Jacobian inversion become numerically ill-conditioned near such configurations.

### Reference Frames and Coordinate Transformations

Robotics and simulation systems routinely work with multiple simultaneous reference frames (world frame, individual link frames, sensor frames, camera frames), requiring consistent transformation between them.

**Key Points**

- A **homogeneous transformation matrix** compactly represents both rotation and translation between two frames as a single $4 \times 4$ matrix, enabling transformations to be composed via simple matrix multiplication rather than separately tracking rotation and translation operations.
- ROS's **TF (transform) library** maintains a tree of coordinate frame relationships over time, allowing any two frames in the tree to be related by composing the chain of transforms between them — a practical software infrastructure directly built on the coordinate-transformation kinematics described here.
- Careful distinction between a **world-fixed (inertial) frame** and a **body-fixed frame** (attached to and moving with the rigid body) is essential: angular velocity, for instance, may be expressed in either frame, and the two representations differ by a rotation, a frequent source of sign or convention errors when implementing or debugging kinematic code.

**Related Topics**

- Denavit-Hartenberg parameters and manipulator Jacobians in depth
- Numerical inverse kinematics algorithms (Jacobian pseudoinverse, damped least squares)
- Quaternion algebra, SLERP, and rotation interpolation
- Screw theory and twists/wrenches representation
- Forward/inverse dynamics and their relation to kinematic chains
- Singularity analysis and manipulability measures