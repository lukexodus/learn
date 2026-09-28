## Jacobian Matrices and Velocity Kinematics


### Overview

The manipulator Jacobian is a matrix that linearly maps joint velocities to end-effector spatial velocity (linear and angular), forming the foundation of velocity kinematics, static force analysis (via its transpose), singularity detection, and numerical inverse kinematics methods. For a serial manipulator with joint velocity vector $\dot{\mathbf{q}} \in \mathbb{R}^n$, the Jacobian $J(\mathbf{q}) \in \mathbb{R}^{6 \times n}$ satisfies:

$$\begin{bmatrix} \mathbf{v} \\ \boldsymbol{\omega} \end{bmatrix} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

where $\mathbf{v}$ is the end-effector linear velocity and $\boldsymbol{\omega}$ is its angular velocity, both typically expressed in the base frame.

### Structure of the Jacobian

**Key Points**

The Jacobian is partitioned into a linear velocity block $J_v$ and an angular velocity block $J_\omega$, each $3 \times n$:

$$J(\mathbf{q}) = \begin{bmatrix} J_v \\ J_\omega \end{bmatrix}, \quad \mathbf{v} = J_v\dot{\mathbf{q}}, \quad \boldsymbol{\omega} = J_\omega\dot{\mathbf{q}}$$

Each column $i$ of the Jacobian corresponds to joint $i$'s individual contribution to end-effector velocity, and its form depends on the joint type:

**Revolute joint $i$:**

$$J_{v,i} = \mathbf{z}_{i-1} \times (\mathbf{p}_n - \mathbf{p}_{i-1}), \quad J_{\omega,i} = \mathbf{z}_{i-1}$$

**Prismatic joint $i$:**

$$J_{v,i} = \mathbf{z}_{i-1}, \quad J_{\omega,i} = \mathbf{0}$$

where $\mathbf{z}_{i-1}$ is the joint $i$ axis direction (expressed in the base frame) and $\mathbf{p}_{i-1}$, $\mathbf{p}_n$ are the origin of frame $i-1$ and the end-effector position, respectively — both directly available from the forward kinematics transforms already computed for each frame.

```mermaid
flowchart TD
    A["Joint i type?"] -->|Revolute| B["J_v,i = z(i-1) x (p_n - p(i-1))<br/>J_omega,i = z(i-1)"]
    A -->|Prismatic| C["J_v,i = z(i-1)<br/>J_omega,i = 0"]
```

### Derivation via Differentiation of Forward Kinematics

An alternative (equivalent) derivation differentiates the forward kinematics position vector directly with respect to each joint variable:

$$J_{v,i} = \frac{\partial \mathbf{p}_n(\mathbf{q})}{\partial q_i}$$

This "brute-force" symbolic differentiation approach matches the geometric (vector-product) construction above but can be more tedious for spatial manipulators; the geometric method is generally preferred in practice because it reuses quantities already available from the forward kinematics frame chain ($\mathbf{z}_{i-1}$ and $\mathbf{p}_{i-1}$ for every frame) without requiring explicit symbolic differentiation.

### Worked Example: Planar 2R Manipulator Jacobian

**Example**

For the planar 2-link RR manipulator (link lengths $a_1, a_2$, both joints revolute with axes along $z_0$, out of the plane), the end-effector position is:

$$x = a_1\cos\theta_1 + a_2\cos(\theta_1+\theta_2), \quad y = a_1\sin\theta_1 + a_2\sin(\theta_1+\theta_2)$$

Differentiating directly:

$$J_v = \begin{bmatrix} \dfrac{\partial x}{\partial \theta_1} & \dfrac{\partial x}{\partial \theta_2} \\[6pt] \dfrac{\partial y}{\partial \theta_1} & \dfrac{\partial y}{\partial \theta_2} \end{bmatrix} = \begin{bmatrix} -a_1\sin\theta_1 - a_2\sin(\theta_1+\theta_2) & -a_2\sin(\theta_1+\theta_2) \\ a_1\cos\theta_1 + a_2\cos(\theta_1+\theta_2) & a_2\cos(\theta_1+\theta_2) \end{bmatrix}$$

**Output**: For $a_1 = 0.5\,m$, $a_2 = 0.4\,m$, $\theta_1 = 30°$, $\theta_2 = 45°$ (so $\theta_1+\theta_2 = 75°$):

$$J_v = \begin{bmatrix} -0.5\sin30° - 0.4\sin75° & -0.4\sin75° \\ 0.5\cos30° + 0.4\cos75° & 0.4\cos75° \end{bmatrix} = \begin{bmatrix} -0.25 - 0.386 & -0.386 \\ 0.433+0.104 & 0.104 \end{bmatrix} = \begin{bmatrix} -0.636 & -0.386 \\ 0.537 & 0.104 \end{bmatrix}$$

If $\dot\theta_1 = 0.2\,rad/s$ and $\dot\theta_2 = 0.1\,rad/s$, the end-effector velocity is:

$$\begin{bmatrix}\dot x \\ \dot y\end{bmatrix} = J_v\begin{bmatrix}0.2\\0.1\end{bmatrix} = \begin{bmatrix}-0.636(0.2)-0.386(0.1)\\0.537(0.2)+0.104(0.1)\end{bmatrix} = \begin{bmatrix}-0.166\\0.117\end{bmatrix}\,m/s$$

### Singularities

**Key Points**

A kinematic singularity occurs at configurations where the Jacobian loses rank (i.e., $\det(J) = 0$ for a square Jacobian, or $J$ loses full row rank generally). At a singularity:

- The manipulator loses the ability to generate end-effector velocity in at least one direction in task space, regardless of joint velocity magnitude.
- Small end-effector velocity demands near a singularity require disproportionately (in the limit, infinitely) large joint velocities, since $\dot{\mathbf{q}} = J^{-1}\mathbf{v}$ (or $J^+\mathbf{v}$) becomes ill-conditioned.
- Singularities are classified as: **boundary singularities** (occurring at the edge of the reachable workspace, e.g., arm fully outstretched) and **interior singularities** (occurring within the workspace, e.g., wrist singularity where wrist joint axes become collinear, or elbow singularity where the elbow is fully extended along the line from shoulder to wrist).

For the planar 2R example above, $\det(J_v) = a_1 a_2 \sin\theta_2$; the manipulator is singular whenever $\theta_2 = 0°$ or $\theta_2 = 180°$ (arm fully extended or fully folded), matching the physical intuition that the arm cannot move radially outward/inward at these configurations without infinite joint velocity.

### Static Force Analysis: The Jacobian Transpose

By the principle of virtual work, the Jacobian transpose relates end-effector force/torque (wrench) $\mathcal{F} = [\mathbf{f}, \boldsymbol{\tau}]^T$ to the equivalent joint torques $\boldsymbol{\tau}_{joint}$ required to statically balance that wrench:

$$\boldsymbol{\tau}_{joint} = J^T(\mathbf{q})\,\mathcal{F}$$

This relationship is used in impedance/force control, gravity compensation, and analyzing joint torque requirements for a specified end-effector force output, without needing a separate dynamic force-transmission derivation. Notably, configurations that are singular for velocity mapping (where $J$ loses rank) correspond to directions in which the manipulator can support external force/torque without any joint torque being required — the manipulator becomes "kinematically locked" against forces in that direction.

### The Manipulability Ellipsoid and Manipulability Measure

The **velocity manipulability ellipsoid** describes the set of achievable end-effector velocities for a unit-norm joint velocity vector ($\|\dot{\mathbf{q}}\| = 1$), visualized as the ellipsoid $\mathbf{v}^T(JJ^T)^{-1}\mathbf{v} = 1$ in task space. The ellipsoid's principal axes are aligned with the eigenvectors of $JJ^T$, and axis lengths are the square roots of the corresponding eigenvalues (equivalently, the singular values of $J$).

**Yoshikawa's manipulability measure** provides a scalar index of how far a configuration is from singularity:

$$w = \sqrt{\det(JJ^T)}$$

For a square Jacobian, this reduces to $w = |\det(J)|$. $w = 0$ exactly at a singularity, and larger values indicate configurations with more uniform, unconstrained velocity capability in all task-space directions — this measure is commonly used as an optimization objective in trajectory planning to keep the manipulator away from singular configurations.

```mermaid
flowchart LR
    A["Joint velocity q_dot<br/>unit sphere in joint space"] -- "Linear map J" --> B["Velocity manipulability<br/>ellipsoid in task space"]
    B --> C["Principal axes = singular<br/>values of J (sqrt of JJ^T eigenvalues)"]
```

### Analytical Jacobian vs. Geometric Jacobian

**Key Points**

- The **geometric Jacobian** (described above) directly relates joint velocities to end-effector linear and angular velocity ($\mathbf{v}, \boldsymbol\omega$) and is the form derived from the vector-product construction.
- The **analytical Jacobian** relates joint velocities to the time derivative of a specific orientation parameterization (e.g., Euler angles $\dot{\boldsymbol\phi}$ rather than angular velocity $\boldsymbol\omega$ directly): $\dot{\mathbf{x}} = J_A(\mathbf{q})\dot{\mathbf{q}}$, where $\mathbf{x}$ includes position and an Euler-angle (or other minimal) orientation representation.
- The two are related by a transformation matrix $B(\boldsymbol\phi)$ that maps angular velocity to the chosen orientation parameterization's rate: $J_A = \begin{bmatrix} I & 0 \\ 0 & B^{-1}(\boldsymbol\phi) \end{bmatrix} J$. The analytical Jacobian introduces additional "representational singularities" (e.g., gimbal lock in the Euler-angle parameterization) beyond the manipulator's true kinematic singularities, since $B(\boldsymbol\phi)$ itself can become singular even when the geometric Jacobian $J$ remains full rank.

### Numerical Inverse Kinematics via the Jacobian

The Jacobian is the core computational element of iterative numerical IK (covered in depth under inverse kinematics solution methods): given a pose error $\Delta\mathbf{x}$, the joint update is computed via the Jacobian inverse (square, non-redundant case), Moore-Penrose pseudoinverse (redundant case), or damped least-squares (near-singular case):

$$\Delta\mathbf{q} = J^{+}\,\Delta\mathbf{x}, \quad J^{+} = J^T(JJ^T + \lambda^2I)^{-1}$$

with $\lambda = 0$ recovering the standard pseudoinverse and $\lambda > 0$ providing the damped least-squares regularization needed for robust behavior near singular configurations.

### Redundancy Resolution and the Null Space

For redundant manipulators ($n > 6$ spatial DOF), the Jacobian pseudoinverse solution can be augmented with a null-space term that achieves a secondary objective without affecting the primary end-effector task:

$$\dot{\mathbf{q}} = J^{+}\dot{\mathbf{x}}_{desired} + (I - J^{+}J)\,\dot{\mathbf{q}}_0$$

where $(I - J^+J)$ projects an arbitrary joint velocity $\dot{\mathbf{q}}_0$ into the null space of $J$ (motions that produce zero end-effector velocity), commonly chosen via gradient descent on a secondary cost function such as joint-limit avoidance, obstacle avoidance, or manipulability maximization.

### Related Topics

- Forward kinematics of serial manipulators
- Inverse kinematics solution methods (Jacobian-based numerical approaches)
- Singularity analysis and manipulability optimization in trajectory planning
- Redundancy resolution and null-space control for redundant manipulators
- Manipulator dynamics: the relationship between the Jacobian and joint torque/force transmission
- Screw theory and the spatial Jacobian in the product-of-exponentials formulation