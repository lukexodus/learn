## Kinematics and Dynamics Libraries (Pinocchio, KDL, Drake)


Kinematics and dynamics libraries implement the rigid-body mathematics that robot software depends on. **Kinematics** maps joint coordinates to the poses and velocities of links, tools, and sensors (forward kinematics, Jacobians) and inverts that map (inverse kinematics). **Dynamics** maps motions to generalized forces and back: inverse dynamics (torques needed for a motion), forward dynamics (accelerations produced by torques), and the mass matrix, bias, and gravity terms that model-based controllers use. Writing these from scratch is error-prone because of frame conventions, spatial algebra, manifold-valued rotations, singularities, and numerical conditioning, so most systems build on a library.

This item compares three widely used C++ libraries with Python bindings:

- **Pinocchio**: a fast rigid-body dynamics library built on spatial algebra, with analytical derivatives, floating-base and Lie-group support, and automatic-differentiation compatibility.
- **KDL (Kinematics and Dynamics Library, from the Orocos project)**: a mature serial-chain and tree library that is the default dependency of much of the ROS ecosystem.
- **Drake**: a model-based design toolbox whose `MultibodyPlant` is a multibody dynamics engine integrated with geometry, contact, a systems framework, and mathematical optimization.

**Key Points**

- All three solve the same core problems but differ in scope. Pinocchio is a focused, high-performance algorithm library. KDL is a small, stable library for chains and trees. Drake is a broad framework in which dynamics is one component.
- Configuration (`q`) and velocity (`v`) dimensions differ whenever a floating base, spherical joint, or unbounded revolute joint is present. Libraries expose manifold operations (`integrate`, `difference`) for this reason, and adding vectors to `q` directly is a bug.
- Conventions differ between libraries and are the main source of integration bugs: spatial vector ordering, quaternion ordering, Jacobian reference frame, floating-base velocity frame, and the sign of the gravity term.
- Prefer a numerical IK method with damping, joint-limit handling, and a failure report over bare pseudo-inversion. Analytical IK is faster but exists only for specific kinematic structures.
- Keep the library behind a thin adapter interface (pose, Jacobian, mass matrix, bias, gravity) so the rest of the stack does not depend on library types, and test the adapter against finite differences and against other backends.
- Joint-name-to-index mapping is mandatory. Never assume that the order of `/joint_states` messages matches the library's internal ordering.
- Model data (inertia, COM, limits) usually limits accuracy more than the algorithms do. Validate inertial parameters before trusting model-based control.
- Library APIs, defaults, and package names change between versions. The code in this document is illustrative, so verify signatures against the documentation of the exact version you deploy.

---

### Foundations

#### Kinematic Trees and Robot Descriptions

A robot is modeled as a tree of rigid bodies (links) connected by joints. A robot description file such as **URDF** (Unified Robot Description Format, an XML format listing links, joints, inertial properties, limits, and geometry), SDFormat, or MJCF provides the tree. Each joint contributes a configuration coordinate (or several) and a velocity coordinate (or several).

#### Configuration and Velocity Spaces

| Symbol | Meaning |
| --- | --- |
| $q\in\mathcal{Q}$ | Configuration, dimension $n_q$. A manifold when rotations are present |
| $v\in\mathbb{R}^{n_v}$ | Generalized velocity (tangent space), dimension $n_v$ |
| $\dot q$ | Time derivative of $q$. Equals $v$ only when $n_q=n_v$ and the parametrization is a plain vector |

Examples where $n_q\neq n_v$: a floating base has $n_q=7$ (position plus quaternion) and $n_v=6$. A spherical joint has $n_q=4$ and $n_v=3$. An unbounded (continuous) revolute joint is stored by some libraries as $(\cos\theta,\sin\theta)$ with $n_q=2$ and $n_v=1$. Integrating a velocity is therefore a manifold operation:

$$q^{+}=q\oplus(v\,\Delta t)$$

#### Forward Kinematics

For a serial chain, the pose of the end frame relative to the base is the product of per-joint transforms:

$$T_{0}^{n}(q)=\prod_{i=1}^{n}T_{i-1}^{i}(q_i)$$

where each $T\in SE(3)$ is a rigid transform (rotation plus translation). Tree algorithms evaluate this once per joint in topological order, so cost is linear in the number of joints.

#### Spatial Vectors

A **twist** (spatial velocity) combines linear and angular velocity, and a **wrench** (spatial force) combines force and moment. With the ordering $\nu=[v;\omega]$ (linear first), a twist transforms from frame $B$ to frame $A$ with pose $T_{AB}=(R,p)$ through the adjoint:

$$\nu_A=\begin{bmatrix}R&[p]_\times R\\0&R\end{bmatrix}\nu_B$$

where $[p]_\times$ is the skew-symmetric matrix of $p$. Libraries that order twists as $[\omega;v]$ use a block-permuted version of the same matrix.

#### Jacobians and Reference Frames

The geometric Jacobian relates joint velocity to the spatial velocity of a frame:

$$\nu(q,v)=J(q)\,v,\qquad \dot\nu=J(q)\,\dot v+\dot J(q,v)\,v$$

The numerical content of $J$ depends on **which frame the velocity is expressed in and which point it refers to**:

| Choice | Meaning | Typical use |
| --- | --- | --- |
| Local (body) | Twist of the frame expressed in the frame's own axes | Body-fixed tasks, wrench transforms |
| World (spatial) | Twist expressed in world axes, referring to the velocity of the point coincident with the world origin | Spatial algebra, momentum |
| Local-world-aligned | Velocity of the frame origin expressed in world axes | Most task-space control and IK |

Confusing these gives results that look plausible but are wrong whenever the frame is rotated.

#### Equations of Motion

With generalized velocity $v$, mass matrix $M(q)$, Coriolis/centrifugal matrix $C(q,v)$, gravity vector $g(q)$, joint torques $\tau$, and contact Jacobian $J_c$ with contact forces $\lambda$:

$$M(q)\,\dot v+C(q,v)\,v+g(q)=\tau+J_c^\top\lambda$$

The "non-linear effects" term is $h(q,v)=C(q,v)v+g(q)$, which is the torque required for zero acceleration. Drake writes gravity on the right-hand side as a generalized force $\tau_g(q)$, so $g(q)=-\tau_g(q)$. This sign difference matters when moving formulas or code between libraries.

For a floating-base robot, the first six rows of the equation express the unactuated base:

$$M_{b}(q)\dot v+h_b(q,v)=J_{c,b}^\top\lambda$$

#### Constrained (Contact) Dynamics

For rigid contacts with constraint $J_c\dot v+\dot J_c v=0$, forward dynamics solves a KKT (Karush–Kuhn–Tucker) system:

$$\begin{bmatrix}M&J_c^\top\\J_c&0\end{bmatrix}\begin{bmatrix}\dot v\\-\lambda\end{bmatrix}=\begin{bmatrix}\tau-h\\-\dot J_c v\end{bmatrix}$$

Libraries differ in how they solve this (direct factorization, proximal methods, or convex contact solvers) and how they handle friction, so the results for contact-rich scenarios are not interchangeable.

#### Core Rigid-Body Algorithms

The Featherstone-style algorithms operate on the kinematic tree. With $\lambda(i)$ the parent of body $i$, joint motion subspace $S_i$, spatial inertia $I_i$, and gravity handled as a fictitious base acceleration $a_0=-g$, the Recursive Newton–Euler Algorithm (RNEA) is:

$$v_i={}^{i}X_{\lambda(i)}v_{\lambda(i)}+S_i\dot q_i$$



$$a_i={}^{i}X_{\lambda(i)}a_{\lambda(i)}+S_i\ddot q_i+v_i\times S_i\dot q_i$$



$$f_i=I_ia_i+v_i\times^{*}I_iv_i,\qquad f_{\lambda(i)}\mathrel{+}={}^{\lambda(i)}X^{*}_{i}f_i,\qquad \tau_i=S_i^\top f_i$$

| Algorithm | Computes | Typical complexity ($n$ joints, tree depth $d$) |
| --- | --- | --- |
| RNEA | Inverse dynamics $\tau(q,v,a)$ | $O(n)$ |
| ABA (Articulated Body Algorithm) | Forward dynamics $a(q,v,\tau)$ | $O(n)$ |
| CRBA (Composite Rigid Body Algorithm) | Mass matrix $M(q)$ | $O(nd)$ |
| Cholesky of $M$ | Solving for $\dot v$ via $M^{-1}$ | $O(n^3)$ dense, less with branch-induced sparsity |
| Jacobian computation | $J(q)$ for a frame | $O(n)$ per frame |

---

### Shared Test Robot

All examples in this document use one planar three-link arm so that results can be compared across libraries. All joint axes are along $y$, so the arm moves in the $x$–$z$ plane under gravity along $-z$. Save the following as `planar3r.urdf`.

```xml
<?xml version="1.0"?>
<robot name="planar3r">
  <link name="base"/>

  <link name="l1">
    <inertial>
      <origin xyz="0.25 0 0" rpy="0 0 0"/>
      <mass value="2.0"/>
      <inertia ixx="0.001" ixy="0" ixz="0" iyy="0.04" iyz="0" izz="0.04"/>
    </inertial>
  </link>
  <link name="l2">
    <inertial>
      <origin xyz="0.2 0 0" rpy="0 0 0"/>
      <mass value="1.5"/>
      <inertia ixx="0.001" ixy="0" ixz="0" iyy="0.02" iyz="0" izz="0.02"/>
    </inertial>
  </link>
  <link name="l3">
    <inertial>
      <origin xyz="0.15 0 0" rpy="0 0 0"/>
      <mass value="1.0"/>
      <inertia ixx="0.0005" ixy="0" ixz="0" iyy="0.0075" iyz="0" izz="0.0075"/>
    </inertial>
  </link>
  <link name="tip"/>

  <joint name="j1" type="revolute">
    <parent link="base"/><child link="l1"/>
    <origin xyz="0 0 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-3.14" upper="3.14" effort="50" velocity="3"/>
  </joint>
  <joint name="j2" type="revolute">
    <parent link="l1"/><child link="l2"/>
    <origin xyz="0.5 0 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-3.14" upper="3.14" effort="50" velocity="3"/>
  </joint>
  <joint name="j3" type="revolute">
    <parent link="l2"/><child link="l3"/>
    <origin xyz="0.4 0 0" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="-3.14" upper="3.14" effort="50" velocity="3"/>
  </joint>
  <joint name="tip_fixed" type="fixed">
    <parent link="l3"/><child link="tip"/>
    <origin xyz="0.3 0 0" rpy="0 0 0"/>
  </joint>
</robot>
```

The arm has 3 degrees of freedom and a reach of 1.2 m to the tip frame. Positive rotation about $+y$ rotates $+x$ toward $-z$. Fixed joints become frames (Pinocchio, KDL) or welded bodies (Drake).

---

### Reference Architecture for Kinematics Services

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 440" width="100%" role="img">
<title>Kinematics and Dynamics Service Architecture (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="440" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Kinematics and Dynamics Service Architecture (svg_diagram)</text>
<rect x="20" y="60" width="170" height="240" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="105" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot Description</text>
<text x="105" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">URDF / SDF / MJCF</text>
<text x="105" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">links, joints, limits</text>
<text x="105" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">mass, COM, inertia</text>
<text x="105" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">named frames</text>
<text x="105" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">versioned with calibration</text>
<line x1="190" y1="180" x2="218" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#kd_arrow)" />
<rect x="220" y="60" width="170" height="240" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="305" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Loader and Validator</text>
<text x="305" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">parse and build model</text>
<text x="305" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">check inertia validity</text>
<text x="305" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">joint name to index map</text>
<text x="305" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">base: fixed or floating</text>
<text x="305" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">limits and units check</text>
<line x1="390" y1="180" x2="418" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#kd_arrow)" />
<rect x="420" y="60" width="190" height="240" rx="8" fill="#fff4e5" stroke="#333333" />
<text x="515" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Backend Adapter</text>
<text x="515" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">interface: pose, jacobian,</text>
<text x="515" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">mass, bias, gravity</text>
<rect x="440" y="152" width="150" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="515" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Pinocchio backend</text>
<rect x="440" y="188" width="150" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="515" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">KDL backend</text>
<rect x="440" y="224" width="150" height="30" rx="4" fill="#ffffff" stroke="#333333" />
<text x="515" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Drake backend</text>
<text x="515" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">convention conversion here</text>
<line x1="610" y1="180" x2="638" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#kd_arrow)" />
<rect x="640" y="60" width="170" height="240" rx="8" fill="#fde7e9" stroke="#333333" />
<text x="725" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Services</text>
<text x="725" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">forward kinematics</text>
<text x="725" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Jacobians</text>
<text x="725" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">inverse kinematics</text>
<text x="725" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">inverse dynamics</text>
<text x="725" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">forward dynamics</text>
<line x1="810" y1="180" x2="838" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#kd_arrow)" />
<rect x="840" y="60" width="140" height="240" rx="8" fill="#f3e8fd" stroke="#333333" />
<text x="910" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Consumers</text>
<text x="910" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">motion planner</text>
<text x="910" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">torque controller</text>
<text x="910" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">state estimator</text>
<text x="910" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">visualization</text>
<text x="910" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">teleoperation</text>
<rect x="20" y="335" width="960" height="70" rx="8" fill="#f1f3f4" stroke="#333333" stroke-dasharray="6,4" />
<text x="500" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Cross-Cutting Concerns</text>
<text x="500" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">frame and unit conventions | one workspace per thread | finite-difference and cross-backend tests</text>
<text x="500" y="397" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">model versioning | singularity and failure reporting | latency measurement</text>
</svg>

---

### Library Landscape

| Property | Pinocchio | KDL | Drake |
| --- | --- | --- | --- |
| Origin and maintainers | LAAS-CNRS and Inria, with a community of contributors | Orocos project community | Toyota Research Institute, MIT, and contributors |
| Primary language and bindings | C++ (Eigen), Python bindings (Boost.Python/eigenpy) | C++, PyKDL bindings | C++, `pydrake` Python bindings |
| License (verify for your version) | BSD-2-Clause | LGPL | BSD-3-Clause |
| Scope | Rigid-body kinematics, dynamics, derivatives, centroidal, constraints, geometry queries | Chains and trees: FK, Jacobians, IK solvers, dynamics (RNE, composite inertia, Vereshchagin) | Multibody dynamics, geometry and contact, systems framework, optimization, planning tools, simulation |
| Model structure | `Model` (constant) plus `Data` (workspace) | `Chain` / `Tree` plus solver objects | `MultibodyPlant` (model) plus `Context` (state, parameters, cache) |
| Floating base | Native (free-flyer root joint) | Not in chains. Tree root is fixed, so floating base is handled externally | Native (free bodies, quaternion floating joints) |
| Closed loops | Constraint models (loop closure via constraints) | Not supported | Constraints (distance, ball, weld) in supported solvers |
| Analytical derivatives | Yes (RNEA, ABA, kinematics) | No | Via automatic differentiation of the plant, and some analytical terms |
| Automatic differentiation / symbolic | Templated scalar. CasADi, CppAD, and code-generation paths | None | `AutoDiffXd` and symbolic scalar types |
| Contact | Constraint dynamics, impulse dynamics, proximal solvers | None | Point contact, hydroelastic contact, several solvers (continuous and discrete) |
| Collision/geometry | Geometry model with FCL-family collision library | None | `SceneGraph` with proximity, penetration, distance, and rendering queries |
| Built-in IK | No (provide your own, or use ecosystem tools) | Several (pseudo-inverse, weighted DLS, Newton–Raphson with joint limits, Levenberg–Marquardt) | `InverseKinematics` as a nonlinear program, plus differential IK utilities |
| ROS role | Packaged for ROS 2, used by whole-body controllers and optimal control libraries | Default in `kdl_parser`, `robot_state_publisher`, and MoveIt's default IK plugin | Separate bridging projects exist. Not a ROS dependency by default |
| Typical user | Humanoid, legged, whole-body control, trajectory optimization | Arm kinematics in ROS stacks, lightweight use | Research, simulation, verification, contact-rich manipulation, optimization-based design |

**Other libraries and tools** you may meet in the same space (non-exhaustive, check current status): RBDL (Rigid Body Dynamics Library), MuJoCo (simulator with kinematics and dynamics functions), Robotics Toolbox for Python, IKFast and OPW-style analytical IK generators, TRAC-IK and other IK plugins that build on KDL data structures, Crocoddyl and TSID (built on Pinocchio), and Pink (Python differential-IK library built on Pinocchio).

---

### Pinocchio

#### Installation

| Route | Notes |
| --- | --- |
| PyPI | `pip install pin` (the PyPI package is named `pin`, the import is `pinocchio`) |
| conda-forge | `conda install -c conda-forge pinocchio` |
| ROS 2 binary | A `pinocchio` package is available for several ROS 2 distributions (package name pattern: `ros-<distro>-pinocchio`) |
| From source | CMake, Eigen, Boost, urdfdom, eigenpy for Python. Optional dependencies for collision, CasADi, and code generation |

CMake usage: `find_package(pinocchio REQUIRED)` then `target_link_libraries(my_target pinocchio::pinocchio)`. Package names, optional features, and supported distributions vary by release.

#### Design

Pinocchio separates **`Model`** (constant description of the kinematic tree: joints, inertias, placements, limits, frames) from **`Data`** (all mutable results and scratch memory). A `Model` can be shared across threads, and each thread needs its own `Data`. Algorithms are free functions that take `(model, data, ...)`, fill fields of `data`, and often return references to them.

Key consequences:

- Results such as `data.oMi` (joint placements), `data.oMf` (frame placements), `data.M`, `data.J`, `data.dtau_dq` are stored in `data` and are valid until the next algorithm overwrites them.
- Python functions may return arrays that **view** `data` memory. Copy them (`.copy()`) before calling another algorithm if you need to keep them.
- Frames (operational points, sensors, body frames) are attached to joints with a fixed placement. Frame placements are updated by an explicit call such as `updateFramePlacements`, and are not free by-products of forward kinematics.

#### Building Models

| Method | Python | Notes |
| --- | --- | --- |
| URDF file | `pin.buildModelFromUrdf(path)` | Optional root joint argument for a floating base |
| URDF string | `pin.buildModelFromXML(xml)` | Useful with the `robot_description` parameter |
| MJCF / SDF | Dedicated parsers exist | Feature coverage varies by version |
| Programmatic | `model.addJoint(...)`, `model.appendBodyToJoint(...)`, `model.addFrame(...)` | Frame constructor signatures changed across major versions, so check yours |
| Floating base | `pin.buildModelFromUrdf(path, pin.JointModelFreeFlyer())` | Adds a 7-dimensional `q` block and 6-dimensional `v` block |

URDF `continuous` joints become unbounded revolute joints with a two-component `(cos, sin)` configuration representation, so `model.nq` can exceed `model.nv`.

#### Configuration-Space Operations

| Function | Purpose |
| --- | --- |
| `neutral(model)` | Neutral configuration (identity rotations, zero joint values) |
| `randomConfiguration(model)` | Random configuration within limits (finite limits required) |
| `integrate(model, q, v)` | $q\oplus v$, the manifold-correct update |
| `difference(model, q0, q1)` | Tangent vector $v$ with $q_0\oplus v=q_1$ |
| `interpolate(model, q0, q1, alpha)` | Geodesic interpolation |
| `normalize(model, q)` | Re-normalize quaternions and unit-circle components |
| `squaredDistance`, `distance` | Metric on the configuration manifold |
| `log6`, `exp6`, `Jlog6` | $SE(3)$ logarithm, exponential, and logarithm Jacobian |

A floating-base `q` is stored as `[x, y, z, qx, qy, qz, qw]` (quaternion in $x,y,z,w$ coefficient order), while the Pinocchio `Quaternion` constructor takes `(w, x, y, z)`. Floating-base velocity is expressed in the body (local) frame.

#### Main Algorithms

| Function | Computes | Result location |
| --- | --- | --- |
| `forwardKinematics(model, data, q[, v[, a]])` | Joint placements, optionally velocities and accelerations | `data.oMi`, `data.v`, `data.a` |
| `updateFramePlacements`, `framesForwardKinematics` | Frame placements | `data.oMf` |
| `computeJointJacobians(model, data, q)` | All joint Jacobians | `data.J` |
| `getFrameJacobian(model, data, frame_id, rf)` | Frame Jacobian in reference frame `rf` | returned |
| `computeFrameJacobian(model, data, q, frame_id, rf)` | Same, computed from `q` | returned |
| `computeJointJacobiansTimeVariation`, `getFrameJacobianTimeVariation` | $\dot J$ | returned |
| `rnea(model, data, q, v, a[, fext])` | Inverse dynamics | `data.tau` |
| `aba(model, data, q, v, tau[, fext])` | Forward dynamics | `data.ddq` |
| `crba(model, data, q)` | Mass matrix (**upper triangle only**) | `data.M` |
| `nonLinearEffects(model, data, q, v)` | $h(q,v)$ | `data.nle` |
| `computeGeneralizedGravity(model, data, q)` | $g(q)$ | `data.g` |
| `computeCoriolisMatrix(model, data, q, v)` | $C(q,v)$ | `data.C` |
| `computeMinverse(model, data, q)` | $M^{-1}$ without forming a dense inverse | `data.Minv` |
| `computeAllTerms(model, data, q, v)` | Mass matrix, bias, Jacobians, energies, and more in one pass | `data.*` |
| `centerOfMass`, `jacobianCenterOfMass` | COM position and Jacobian | `data.com`, `data.Jcom` |
| `computeCentroidalMomentum`, `ccrba` | Centroidal momentum and matrix | `data.hg`, `data.Ag` |
| `computeKineticEnergy`, `computePotentialEnergy` | Energies | `data.kinetic_energy`, `data.potential_energy` |
| `computeRNEADerivatives`, `computeABADerivatives`, `computeForwardKinematicsDerivatives` | Analytical derivatives | `data.dtau_dq`, `data.dtau_dv`, `data.ddq_dq`, ... |

`crba` fills only the upper triangle of `data.M`. Symmetrize it before using it as a full matrix. Function signatures, output fields, and return conventions may change across versions.

#### Reference Frames for Jacobians

| `pin.ReferenceFrame` value | Meaning |
| --- | --- |
| `LOCAL` | Spatial velocity of the frame expressed in the frame's own axes |
| `WORLD` | Spatial velocity expressed in world axes (velocity field at the world origin) |
| `LOCAL_WORLD_ALIGNED` | Velocity of the frame origin expressed in world axes |

Spatial vectors in Pinocchio are ordered **linear first, angular second**, so rows `0:3` of a Jacobian are linear and rows `3:6` are angular.

#### Analytical Derivatives

Differentiating dynamics is central to trajectory optimization, model predictive control, and system identification. Pinocchio provides analytical derivatives of RNEA, ABA, and kinematics with a cost comparable to a small multiple of the base algorithm, which is typically much faster and more accurate than finite differences [Inference]. For a given point $(q,v,a)$:

$$\frac{\partial\tau}{\partial q},\quad\frac{\partial\tau}{\partial v},\quad\frac{\partial\tau}{\partial a}=M(q)$$

For manifold configurations (floating base), derivatives are taken with respect to the tangent space (the dimension of `v`), consistent with `integrate`.

#### Constraints, Contacts, and Centroidal Dynamics

Pinocchio supports kinematic constraints (contact points, loop closures) through constraint model objects and offers constrained forward dynamics, impulse dynamics, and Lagrangian-based solvers. The API for constraint models, solvers, and friction handling has changed across the 3.x series, so consult the documentation of your version. Centroidal quantities (centroidal momentum $h_g=A_g(q)v$ and its derivatives) are available for whole-body control of legged robots.

#### Collision and Geometry

A separate `GeometryModel` and `GeometryData` hold collision and visual shapes, built with `buildGeomFromUrdf`. Collision pairs, distance computation, and per-pair results rely on a collision library from the FCL family (hpp-fcl, now developed under the name Coal). Geometry is optional, and the dynamics algorithms do not depend on it.

#### Scalar Types, Automatic Differentiation, and Code Generation

Pinocchio's C++ algorithms are templated on the scalar type. Combined with CasADi (symbolic graphs), CppAD, or CppADCodeGen, this lets you generate derivative functions or embed kinematics into optimization problems:

```python
import casadi as ca
import numpy as np
import pinocchio as pin
from pinocchio import casadi as cpin

model = pin.buildModelFromXML(open("planar3r.urdf").read())
fid = model.getFrameId("tip")

cmodel = cpin.Model(model)
cdata = cmodel.createData()

q_sym = ca.SX.sym("q", model.nq)
cpin.framesForwardKinematics(cmodel, cdata, q_sym)
p_sym = cdata.oMf[fid].translation

fk_fun = ca.Function("fk", [q_sym], [p_sym])
jac_fun = ca.Function("jac", [q_sym], [ca.jacobian(p_sym, q_sym)])

q0 = np.array([0.2, -0.4, 0.3])
print(fk_fun(q0))        # tip position as a CasADi DM
print(jac_fun(q0))       # 3 x 3 position Jacobian
```

The resulting `ca.Function` objects can be used inside optimal-control formulations, called from C code via CasADi code generation, or evaluated for verification.

#### Python Walkthrough

**Example**

```python
import numpy as np
import pinocchio as pin

model = pin.buildModelFromXML(open("planar3r.urdf").read())
data = model.createData()
tip = model.getFrameId("tip")
print(model.nq, model.nv, list(model.names))

# ---------- Kinematics ----------
q = np.array([0.3, -0.5, 0.4])
pin.forwardKinematics(model, data, q)
pin.updateFramePlacements(model, data)
print("tip position:", data.oMf[tip].translation)

# ---------- Jacobian (frame origin velocity in world axes) ----------
pin.computeJointJacobians(model, data, q)
J = pin.getFrameJacobian(model, data, tip, pin.ReferenceFrame.LOCAL_WORLD_ALIGNED)
print("J shape:", J.shape)           # (6, 3): rows 0:3 linear, 3:6 angular


# ---------- Damped least-squares position IK in the x-z plane ----------
def ik_position(model, data, frame_id, target_xz, q0,
                iters=200, tol=1e-6, lam=1e-3, max_step=0.3):
    q = q0.copy()
    for k in range(iters):
        pin.computeJointJacobians(model, data, q)
        pin.updateFramePlacements(model, data)
        p = data.oMf[frame_id].translation
        e = target_xz - p[[0, 2]]                      # task error (x, z)
        if np.linalg.norm(e) < tol:
            return q, True, k
        Jf = pin.getFrameJacobian(model, data, frame_id,
                                  pin.ReferenceFrame.LOCAL_WORLD_ALIGNED)[[0, 2], :]
        dq = Jf.T @ np.linalg.solve(Jf @ Jf.T + lam**2 * np.eye(2), e)
        n = np.linalg.norm(dq)
        if n > max_step:
            dq *= max_step / n                         # step clipping
        q = pin.integrate(model, q, dq)                # manifold-correct update
        q = np.clip(q, model.lowerPositionLimit, model.upperPositionLimit)
    return q, False, iters


target = np.array([0.6, 0.5])
q_sol, ok, n_it = ik_position(model, data, tip, target, np.array([0.1, 0.1, 0.1]))
pin.forwardKinematics(model, data, q_sol)
pin.updateFramePlacements(model, data)
print("IK success:", ok, "iterations:", n_it,
      "final tip xz:", data.oMf[tip].translation[[0, 2]])

# ---------- Dynamics consistency ----------
rng = np.random.default_rng(0)
q = pin.randomConfiguration(model)
v = rng.normal(size=model.nv)
a = rng.normal(size=model.nv)

tau = pin.rnea(model, data, q, v, a).copy()
M = pin.crba(model, data, q)
M = np.triu(M) + np.triu(M, 1).T                       # fill lower triangle
nle = pin.nonLinearEffects(model, data, q, v).copy()
print("RNEA == M a + h :", np.allclose(tau, M @ a + nle))

a_back = pin.aba(model, data, q, v, tau).copy()
print("ABA inverts RNEA:", np.allclose(a_back, a))

g = pin.computeGeneralizedGravity(model, data, q).copy()
print("gravity torque:", g)

# ---------- Analytical derivative vs finite differences ----------
pin.computeRNEADerivatives(model, data, q, v, a)
dtau_dq = data.dtau_dq.copy()
eps = 1e-6
fd = np.zeros((model.nv, model.nv))
for i in range(model.nv):
    dq = np.zeros(model.nv)
    dq[i] = eps
    tp = pin.rnea(model, data, pin.integrate(model, q, dq), v, a).copy()
    tm = pin.rnea(model, data, pin.integrate(model, q, -dq), v, a).copy()
    fd[:, i] = (tp - tm) / (2 * eps)
print("max |dtau/dq analytical - FD|:", np.abs(fd - dtau_dq).max())
```

**Output**

The program prints the model dimensions (`3 3`) and the joint names (`universe`, `j1`, `j2`, `j3`), the tip position at the chosen configuration, the shape of the Jacobian, the IK result, and several consistency checks. For a reachable target such as $(0.6, 0.5)$, the IK should report success after a modest number of iterations with a final tip position matching the target within the tolerance. `RNEA == M a + h` and `ABA inverts RNEA` should both print `True`. The analytical-versus-finite-difference derivative error is expected to be small (on the order of $10^{-7}$ to $10^{-9}$ with this step size) [Inference]. Exact values depend on the version and floating-point behavior.

**What the example demonstrates:**

- Model loading from a string, frame lookup, and the separation of `Model` and `Data`.
- Frame Jacobians in a chosen reference frame, and selecting task rows for a planar task.
- A damped least-squares IK loop with step clipping, manifold-correct integration, and limit clamping.
- Verification of algorithm identities (RNEA, CRBA, ABA) and analytical derivatives.

#### C++ Example

```cpp
#include <iostream>
#include <pinocchio/parsers/urdf.hpp>
#include <pinocchio/algorithm/joint-configuration.hpp>
#include <pinocchio/algorithm/kinematics.hpp>
#include <pinocchio/algorithm/frames.hpp>
#include <pinocchio/algorithm/jacobian.hpp>
#include <pinocchio/algorithm/rnea.hpp>
#include <pinocchio/algorithm/crba.hpp>
#include <pinocchio/algorithm/aba.hpp>

int main(int argc, char** argv) {
  namespace pin = pinocchio;
  if (argc < 2) { std::cerr << "usage: demo robot.urdf\n"; return 1; }

  pin::Model model;
  pin::urdf::buildModel(argv[1], model);
  pin::Data data(model);                       // preallocate once, reuse every cycle

  Eigen::VectorXd q = pin::neutral(model);
  Eigen::VectorXd v = Eigen::VectorXd::Zero(model.nv);
  Eigen::VectorXd a = Eigen::VectorXd::Zero(model.nv);
  q.setConstant(0.3);

  const pin::FrameIndex tip = model.getFrameId("tip");

  pin::forwardKinematics(model, data, q);
  pin::updateFramePlacements(model, data);
  std::cout << "tip: " << data.oMf[tip].translation().transpose() << "\n";

  pin::computeJointJacobians(model, data, q);
  Eigen::MatrixXd J = Eigen::MatrixXd::Zero(6, model.nv);   // preallocated output
  pin::getFrameJacobian(model, data, tip, pin::LOCAL_WORLD_ALIGNED, J);

  const Eigen::VectorXd& tau = pin::rnea(model, data, q, v, a);   // gravity torque (v = a = 0)
  std::cout << "static torque: " << tau.transpose() << "\n";

  pin::crba(model, data, q);
  data.M.triangularView<Eigen::StrictlyLower>() =
      data.M.transpose().triangularView<Eigen::StrictlyLower>();
  std::cout << "M:\n" << data.M << "\n";

  const Eigen::VectorXd& ddq = pin::aba(model, data, q, v, tau);
  std::cout << "ddq (expect ~0): " << ddq.transpose() << "\n";
  return 0;
}
```

For real-time use, construct `Model` and `Data` outside the control loop, pass preallocated outputs, build with optimization flags (`-DCMAKE_BUILD_TYPE=Release`), and consider fixed-size Eigen types where dimensions are known at compile time.

#### Ecosystem

Several libraries layer on Pinocchio, including optimal-control (Crocoddyl), task-space inverse dynamics (TSID), and differential-IK frameworks. They share its conventions, so they are natural choices when you already use it. Verify their maintenance status and version compatibility before adopting them.

---

### KDL

#### Installation

| Route | Notes |
| --- | --- |
| Distribution packages | `liborocos-kdl-dev` and `python3-pykdl` on Debian/Ubuntu-style systems |
| ROS 2 | `orocos_kdl_vendor`, `python_orocos_kdl_vendor`, and `kdl_parser` / `kdl_parser_py` packages, varying by distribution |
| From source | CMake, Eigen. Python bindings built with sip or pybind |

Package names differ between distributions and ROS releases.

#### Data Structures

| Class | Role |
| --- | --- |
| `Vector`, `Rotation`, `Frame` | 3D vector, rotation matrix, rigid transform |
| `Twist`, `Wrench` | Spatial velocity and force, ordered as linear (`vel`) then angular (`rot`) |
| `RotationalInertia`, `RigidBodyInertia` | Inertia, with `RigidBodyInertia(m, cog, I_cog)` taking inertia about the center of gravity |
| `Joint` | Joint type (`RotX/Y/Z`, `RotAxis`, `TransX/Y/Z`, `TransAxis`, `None` for fixed), plus optional scale, offset, inertia, damping, and stiffness |
| `Segment` | A joint followed by a tip transform, with an inertia |
| `Chain` | Ordered list of segments (serial kinematic chain) |
| `Tree` | Tree of segments with a fixed root |
| `JntArray`, `JntSpaceInertiaMatrix`, `Jacobian` | Joint vectors, mass matrix, geometric Jacobian |

**Segment semantics.** A KDL segment applies its joint motion first, then the fixed tip transform `f_tip`. The pose of the segment is `joint.pose(q) * f_tip`. The segment's inertia is expressed in the segment's tip frame. URDF-to-KDL converters (`kdl_parser`) account for this by mapping each child link of a URDF joint to one segment, so manual construction of chains with inertia requires care.

**Jacobian convention.** The KDL `Jacobian` is expressed in the base frame with the reference point at the chain's tip, and rows 0 to 2 are linear and 3 to 5 angular. `changeRefPoint` and `changeBase` transform it.

#### Solvers

| Category | Solver | Notes |
| --- | --- | --- |
| Forward kinematics | `ChainFkSolverPos_recursive`, `ChainFkSolverVel_recursive`, `TreeFkSolverPos_recursive` | Position and velocity |
| Jacobian | `ChainJntToJacSolver`, `TreeJntToJacSolver`, `ChainJntToJacDotSolver` | Geometric Jacobian and its time derivative |
| Velocity IK | `ChainIkSolverVel_pinv`, `_pinv_givens`, `_pinv_nso`, `_wdls` | Pseudo-inverse, nullspace optimization, weighted damped least squares |
| Position IK | `ChainIkSolverPos_NR`, `ChainIkSolverPos_NR_JL`, `ChainIkSolverPos_LMA` | Newton–Raphson (optionally with joint-limit clamping), Levenberg–Marquardt |
| Inverse dynamics | `ChainIdSolver_RNE`, `TreeIdSolver_RNE` | Recursive Newton–Euler |
| Dynamics parameters | `ChainDynParam` | Mass matrix, Coriolis vector, gravity vector |
| Forward dynamics | `ChainFdSolver_RNE`, `ChainFdSolver_Vereshchagin`... | Vereshchagin handles Cartesian constraints via hybrid dynamics |

Solver objects hold internal workspace, so a solver instance is **not safe to call concurrently** from several threads. Use one instance per thread.

#### C++ Example

```cpp
#include <iostream>
#include <kdl/chain.hpp>
#include <kdl/chainfksolverpos_recursive.hpp>
#include <kdl/chainjnttojacsolver.hpp>
#include <kdl/chainiksolverpos_lma.hpp>
#include <kdl/chaindynparam.hpp>
#include <kdl/chainidsolver_recursive_newton_euler.hpp>
#include <kdl_parser/kdl_parser.hpp>     // ROS 2 package; header path may differ by distro

int main(int, char**) {
  std::string urdf_xml = /* contents of planar3r.urdf */ "";
  KDL::Tree tree;
  if (!kdl_parser::treeFromString(urdf_xml, tree)) return 1;

  KDL::Chain chain;
  if (!tree.getChain("base", "tip", chain)) return 1;
  const unsigned n = chain.getNrOfJoints();      // 3 movable joints
  const unsigned m = chain.getNrOfSegments();    // 4 segments (includes the fixed tip segment)

  KDL::JntArray q(n), qd(n), qdd(n);
  for (unsigned i = 0; i < n; ++i) { q(i) = 0.3; qd(i) = 0.0; qdd(i) = 0.0; }

  KDL::ChainFkSolverPos_recursive fk(chain);
  KDL::Frame pose;
  fk.JntToCart(q, pose);
  std::cout << "tip: " << pose.p.x() << " " << pose.p.y() << " " << pose.p.z() << "\n";

  KDL::ChainJntToJacSolver jac_solver(chain);
  KDL::Jacobian J(n);
  jac_solver.JntToJac(q, J);

  KDL::ChainDynParam dyn(chain, KDL::Vector(0.0, 0.0, -9.81));
  KDL::JntSpaceInertiaMatrix H(n);
  KDL::JntArray G(n), C(n);
  dyn.JntToMass(q, H);
  dyn.JntToGravity(q, G);
  dyn.JntToCoriolis(q, qd, C);

  KDL::ChainIdSolver_RNE id(chain, KDL::Vector(0.0, 0.0, -9.81));
  KDL::Wrenches f_ext(m, KDL::Wrench::Zero());   // one wrench per SEGMENT
  KDL::JntArray tau(n);
  int rc = id.CartToJnt(q, qd, qdd, f_ext, tau);
  if (rc < 0) std::cerr << "RNE error " << rc << "\n";

  // Position-only IK for a 3-DoF chain: zero weights disable orientation.
  Eigen::Matrix<double, 6, 1> L;
  L << 1, 1, 1, 0, 0, 0;
  KDL::ChainIkSolverPos_LMA ik(chain, L, 1e-5, 500, 1e-15);

  KDL::Frame target(KDL::Rotation::Identity(), KDL::Vector(0.6, 0.0, -0.5));
  KDL::JntArray q_init(n), q_out(n);
  for (unsigned i = 0; i < n; ++i) q_init(i) = 0.1;
  int status = ik.CartToJnt(q_init, target, q_out);
  std::cout << "IK status " << status << ", q = ";
  for (unsigned i = 0; i < n; ++i) std::cout << q_out(i) << " ";
  std::cout << "\n";
  return 0;
}
```

Notes on this example:

- A 3-DoF chain cannot satisfy a full 6D pose target. `ChainIkSolverPos_NR` and `_NR_JL` use all six task dimensions, so they would not converge on orientation. The LMA solver's weight vector `L` masks task dimensions.
- The external-wrench vector of the inverse dynamics solver has one entry per **segment**, including fixed segments.
- IK solvers return an integer status. Negative values are errors, and the meaning of positive values (such as degraded or non-converged results) is solver- and version-specific, so always check them.
- The target above was chosen so that $x=0.6$, $z=-0.5$ is within the reach of the arm in the $x$–$z$ plane.

#### PyKDL Basics

```python
import PyKDL as kdl
from kdl_parser_py.urdf import treeFromString   # ROS package providing URDF-to-KDL conversion

ok, tree = treeFromString(open("planar3r.urdf").read())
chain = tree.getChain("base", "tip")
n = chain.getNrOfJoints()

q = kdl.JntArray(n)
for i, val in enumerate([0.3, -0.5, 0.4]):
    q[i] = val

fk = kdl.ChainFkSolverPos_recursive(chain)
frame = kdl.Frame()
fk.JntToCart(q, frame)
print([frame.p[i] for i in range(3)])
```

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Small, stable, widely deployed, few dependencies | Serial chains and trees with fixed roots only. No floating base, no closed loops |
| Used by common ROS tooling, so it is often already present | No analytical derivatives and no automatic-differentiation support |
| Simple object model, easy to wrap | Generic IK solvers are less robust than specialized ones (local minima, limited restarts), and many deployments use enhanced IK plugins that build on KDL |
| Chain and tree dynamics available (mass matrix, gravity, RNE) | Lower performance for large trees or high-rate whole-body control than modern spatial-algebra libraries [Inference] |
| Cartesian-constraint dynamics (Vereshchagin) | Segment/joint semantics and inertia frames are easy to get wrong when building chains by hand |

---

### Drake

#### Installation

| Route | Notes |
| --- | --- |
| PyPI | `pip install drake` (platform and Python-version support varies by release) |
| Binary releases and package repositories | Available for common Linux distributions and macOS |
| Docker images | Convenient for reproducible environments |
| From source | Bazel or CMake-driven builds for developers |

CMake usage: `find_package(drake CONFIG REQUIRED)` and link `drake::drake`. Drake releases frequently, and deprecated APIs are removed on a published schedule, so pin versions.

#### Architecture

| Concept | Role |
| --- | --- |
| `MultibodyPlant` | The multibody model. It is **stateless with respect to simulation state** |
| `Context` | Holds time, state, parameters, and a cache of computed values for a particular system. Algorithms take a context as input |
| `SceneGraph` | Geometry engine for collision, distance, and rendering queries |
| `DiagramBuilder`, `Diagram`, `Simulator` | Systems framework for connecting plants, controllers, and sensors, and for simulating |
| Scalar types | `double`, `AutoDiffXd` (automatic differentiation), `symbolic::Expression` |
| `MathematicalProgram`, solvers | Optimization front end and backends, used by IK and trajectory optimization |
| Model directives, `Parser` | Load URDF, SDFormat, and other formats into plants, with model instances |

Because the plant is separate from the context, the same plant can be evaluated at many states using many contexts, and values are cached inside the context, which makes repeated queries at the same state cheap [Inference].

#### Main Plant Queries

| Function | Computes |
| --- | --- |
| `SetPositions`, `SetVelocities`, `GetPositions`, `GetVelocities` | State in a context |
| `CalcRelativeTransform(ctx, frame_A, frame_B)` | Pose of frame B in frame A |
| `CalcPointsPositions` | Positions of points fixed in a frame |
| `CalcJacobianSpatialVelocity(ctx, wrt, frame_B, p_BoBp_B, frame_A, frame_E)` | Spatial-velocity Jacobian ordered **angular first, then translational** |
| `CalcJacobianTranslationalVelocity`, `CalcJacobianAngularVelocity` | Translational and angular parts separately |
| `CalcBiasSpatialAcceleration` | The $\dot J v$ term as a spatial acceleration |
| `CalcMassMatrix` | $M(q)$ |
| `CalcBiasTerm` | $C(q,v)v$ |
| `CalcGravityGeneralizedForces` | $\tau_g(q)$, equal to $-g(q)$ in the convention of the equation of motion used above |
| `CalcInverseDynamics(ctx, vdot, external_forces)` | Generalized forces needed for a given acceleration, accounting for gravity |
| `CalcCenterOfMassPositionInWorld`, `CalcSpatialMomentumInWorldAboutPoint` | COM and momentum |
| `MakeActuationMatrix` | Actuation map $B$ in $M\dot v+Cv=\tau_g+B u+\dots$ |
| `CalcTimeDerivatives` | Full continuous-time state derivative |

The equation of motion in Drake is:

$$M(q)\dot v+C(q,v)v=\tau_g(q)+\tau_{app}+\sum_i J_i^\top F_i$$

so inverse dynamics returns $\tau=M\dot v+Cv-\tau_g-\tau_{app}-\dots$.

#### Python Example

**Example**

```python
import numpy as np
from pydrake.multibody.plant import MultibodyPlant
from pydrake.multibody.parsing import Parser
from pydrake.multibody.tree import JacobianWrtVariable, MultibodyForces  # import location may vary by version
from pydrake.multibody.inverse_kinematics import InverseKinematics
from pydrake.solvers import Solve

# ---------- Build the plant ----------
plant = MultibodyPlant(time_step=0.0)                 # continuous-time plant
Parser(plant).AddModelsFromString(open("planar3r.urdf").read(), "urdf")
plant.WeldFrames(plant.world_frame(), plant.GetFrameByName("base"))   # fix the root to the world
plant.Finalize()
ctx = plant.CreateDefaultContext()
tip = plant.GetFrameByName("tip")
print(plant.num_positions(), plant.num_velocities())  # 3 3

# ---------- Kinematics ----------
q = np.array([0.3, -0.5, 0.4])
plant.SetPositions(ctx, q)
X_WT = plant.CalcRelativeTransform(ctx, plant.world_frame(), tip)
print("tip position:", X_WT.translation())

Js = plant.CalcJacobianSpatialVelocity(
    ctx, JacobianWrtVariable.kV, tip, np.zeros(3),
    plant.world_frame(), plant.world_frame())
print("Jacobian shape:", Js.shape, "(rows 0:3 angular, 3:6 translational)")
J_lin = Js[3:, :]

# ---------- Dynamics ----------
v = np.array([0.1, -0.2, 0.3])
a = np.array([0.5, 0.0, -0.5])
plant.SetVelocities(ctx, v)
M = plant.CalcMassMatrix(ctx)
Cv = plant.CalcBiasTerm(ctx)
tau_g = plant.CalcGravityGeneralizedForces(ctx)
tau_id = plant.CalcInverseDynamics(ctx, a, MultibodyForces(plant))
print("ID == M a + Cv - tau_g:", np.allclose(tau_id, M @ a + Cv - tau_g))

# ---------- Optimization-based IK ----------
ik = InverseKinematics(plant, plant.CreateDefaultContext())
target = np.array([0.6, 0.0, 0.5])
tol = 1e-4
ik.AddPositionConstraint(tip, np.zeros(3), plant.world_frame(),
                         target - tol, target + tol)
prog = ik.get_mutable_prog()
prog.SetInitialGuess(ik.q(), np.array([0.1, 0.1, 0.1]))
result = Solve(prog)
print("IK success:", result.is_success())
if result.is_success():
    q_sol = result.GetSolution(ik.q())
    plant.SetPositions(ctx, q_sol)
    print("tip at solution:", plant.CalcRelativeTransform(ctx, plant.world_frame(), tip).translation())
```

**Output**

The program prints `3 3` for the number of positions and velocities, the tip position, the Jacobian shape `(6, 3)`, and a dynamics consistency check that should print `True`. The IK call poses the problem as a nonlinear program with joint limits enforced automatically and a position constraint on the tip. It should report success for the reachable target if a suitable nonlinear solver is available in your installation. Solver availability depends on how Drake was built or installed. The tip position at the solution should match the target to within the tolerance.

**What the example demonstrates:**

- Plant and context separation, and welding the root body to the world to remove the free base.
- Drake's angular-first Jacobian ordering and the need to reorder when other libraries expect linear-first.
- The sign convention of `CalcGravityGeneralizedForces` and the inverse dynamics identity.
- IK as constraint-based optimization rather than an iterative velocity-level loop.

#### Automatic Differentiation

Plants can be converted to an `AutoDiffXd` scalar type so that kinematic or dynamic quantities carry gradients with respect to the inputs:

```python
from pydrake.autodiffutils import InitializeAutoDiff, ExtractGradient

plant_ad = plant.ToAutoDiffXd()          # availability of scalar conversion may vary by version
ctx_ad = plant_ad.CreateDefaultContext()
plant_ad.SetPositions(ctx_ad, InitializeAutoDiff(q))
X = plant_ad.CalcRelativeTransform(ctx_ad, plant_ad.world_frame(),
                                   plant_ad.GetFrameByName("tip"))
dp_dq = ExtractGradient(X.translation())          # 3 x 3 gradient of position w.r.t. q
```

Gradients obtained this way feed Drake's nonlinear-program constraints automatically. Automatic differentiation is convenient and exact up to floating point, but it typically costs more per evaluation than the hand-derived analytical derivatives of a dedicated library [Inference].

#### Systems Framework: Simulation with a Controller

The plant can be placed in a diagram with a `SceneGraph`, controllers, and visualizers. The following sketch is illustrative, and constructor arguments and port names vary between Drake versions:

```python
from pydrake.systems.framework import DiagramBuilder
from pydrake.multibody.plant import AddMultibodyPlantSceneGraph
from pydrake.systems.controllers import InverseDynamicsController
from pydrake.systems.analysis import Simulator

builder = DiagramBuilder()
plant, scene_graph = AddMultibodyPlantSceneGraph(builder, time_step=1e-3)
Parser(plant).AddModelsFromString(urdf_text, "urdf")
plant.WeldFrames(plant.world_frame(), plant.GetFrameByName("base"))
for name in ("j1", "j2", "j3"):                       # URDF without transmissions has no actuators
    plant.AddJointActuator("act_" + name, plant.GetJointByName(name))
plant.Finalize()

# The controller uses its own model of the robot.
controller_plant = MultibodyPlant(time_step=0.0)
Parser(controller_plant).AddModelsFromString(urdf_text, "urdf")
controller_plant.WeldFrames(controller_plant.world_frame(),
                            controller_plant.GetFrameByName("base"))
for name in ("j1", "j2", "j3"):
    controller_plant.AddJointActuator("act_" + name, controller_plant.GetJointByName(name))
controller_plant.Finalize()

ctrl = builder.AddSystem(InverseDynamicsController(
    controller_plant, kp=[100.0] * 3, ki=[0.0] * 3, kd=[20.0] * 3,
    has_reference_acceleration=False))
builder.Connect(plant.get_state_output_port(), ctrl.get_input_port_estimated_state())
builder.Connect(ctrl.get_output_port_control(), plant.get_actuation_input_port())
```

The diagram approach gives deterministic, context-based simulation of closed-loop behavior and is a strong way to test a controller against the same model it uses.

#### C++ Sketch

```cpp
#include "drake/multibody/parsing/parser.h"
#include "drake/multibody/plant/multibody_plant.h"

using drake::multibody::MultibodyPlant;
using drake::multibody::Parser;

MultibodyPlant<double> plant(0.0);
Parser(&plant).AddModelsFromString(urdf_text, "urdf");   // API names differ across versions
plant.WeldFrames(plant.world_frame(), plant.GetFrameByName("base"));
plant.Finalize();

auto context = plant.CreateDefaultContext();
plant.SetPositions(context.get(), q);
const Eigen::MatrixXd M = plant.CalcMassMatrix(*context);   // some versions use an output argument
```

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Single framework for modeling, simulation, contact, optimization, and planning | Larger dependency and learning surface than a kinematics-only library |
| Rich contact modeling and multiple solver options | Contact results depend on model and solver choices, so validate against your hardware |
| Context-based caching and clean separation of model and state | Bindings and C++ APIs evolve quickly, with deprecations on a published schedule |
| Strong optimization integration (IK, trajectory optimization, region-based planning tools) | Real-time use in tight control loops needs care about allocation and cache behavior |
| Autodiff and symbolic support for the same model | Scalar-type conversion and some features have version-dependent availability |

---

### Convention Differences

| Item | Pinocchio | KDL | Drake |
| --- | --- | --- | --- |
| Spatial vector order | linear, angular | linear (`vel`), angular (`rot`) | **angular, translational** |
| Quaternion in `q` (floating base) | `[x, y, z, qx, qy, qz, qw]` coefficient order | Not applicable. `Rotation::GetQuaternion` returns `(x, y, z, w)` | Quaternion `(w, x, y, z)` first, then position |
| Floating-base velocity | Body (local) frame | Not applicable | Expressed in the parent frame for the quaternion floating joint (verify in the documentation of your version) |
| Gravity term sign | $g(q)$ on the left-hand side (torque to hold against gravity) | `JntToGravity` returns the compensation torque | $\tau_g(q)$ on the right-hand side, so $g=-\tau_g$ |
| Default Jacobian reference | Selected by `ReferenceFrame` argument | Base frame axes, reference point at the tip | Selected by `frame_A`, `frame_E` and point arguments |
| Inertia specification | Mass, COM offset, rotational inertia about the COM | `RigidBodyInertia(m, cog, I_cog)` in the segment tip frame | `SpatialInertia` about the body origin, expressed in the body frame, with helper constructors from mass, COM, and unit inertia |
| Mass matrix storage | Upper triangle only after `crba` | Full `JntSpaceInertiaMatrix` | Full symmetric matrix |
| Joint ordering | Depth-first order of the tree as parsed from the description | Segment order along the chain | Order of joint creation within model instances |
| Continuous joints | May be a two-component $(\cos\theta,\sin\theta)$ representation | Plain scalar | Plain scalar by default |
| Root of the model | Universe joint. Fixed or free by construction | Fixed root | Root body is free unless welded |

Other pitfalls: URDF `rpy` is fixed-axis roll–pitch–yaw (rotation $R_z(\text{yaw})R_y(\text{pitch})R_x(\text{roll})$), and each library has its own RPY helper with its own argument order. Rotational inertia in URDF is about the COM and expressed in the inertial frame, so conversion into a library's internal convention can silently go wrong when you build inertias by hand.

---

### Inverse Kinematics Design

#### Problem Statement

Given a target pose or position for a frame, find joint values satisfying it, usually within limits and close to a reference configuration. Solutions may not exist (outside the workspace), may not be unique (redundancy and elbow/branch choices), and may be sensitive near singularities.

#### Pose Error on SE(3)

For the current frame pose $T_c$ and target pose $T_d$, a convenient error expressed in the current frame is:

$$e=\log_6\!\big(T_c^{-1}T_d\big)\in\mathbb{R}^6$$

Using the local-frame Jacobian $J_{loc}$, the Newton step is $\Delta q=J_{loc}^{\dagger}e$. A more exact step multiplies by the Jacobian of the logarithm; near convergence this factor approaches the identity and is often ignored.

#### Damped Least Squares

Plain pseudo-inversion explodes near singularities. Damped least squares (Levenberg–Marquardt) trades accuracy for stability:

$$\Delta q=J^\top\big(JJ^\top+\lambda^2I\big)^{-1}e$$

The damping $\lambda$ can be fixed or scaled with the manipulability measure $w=\sqrt{\det(JJ^\top)}$, which goes to zero at singularities. A weighted version uses a task weight matrix $W_e$ and joint weight matrix $W_q$:

$$\Delta q=W_q^{-1}J^\top\big(JW_q^{-1}J^\top+\lambda^2W_e^{-1}\big)^{-1}e$$

#### Redundancy and Task Priorities

For redundant arms, the nullspace of $J$ can be used for secondary goals (posture, joint-limit avoidance):

$$\Delta q=J_1^{\dagger}e_1+\big(I-J_1^{\dagger}J_1\big)\Delta q_{0}$$

Strict task priorities generalize this:

$$\Delta q=J_1^{\dagger}e_1+\big(J_2(I-J_1^{\dagger}J_1)\big)^{\dagger}\big(e_2-J_2J_1^{\dagger}e_1\big)$$

#### Constrained Differential IK as a QP

A robust formulation solves a small quadratic program at each control step, with velocity and position limits as inequality constraints:

$$\min_{v}\;\tfrac12\|Jv-v^{*}\|_W^2+\tfrac{\lambda}{2}\|v\|^2\quad\text{s.t.}\quad \max\!\Big(v_{min},\tfrac{q_{min}-q}{\Delta t}\Big)\le v\le\min\!\Big(v_{max},\tfrac{q_{max}-q}{\Delta t}\Big)$$

where $v^{*}=K\,e$ is the commanded task velocity. This is the approach taken by differential-IK tools built on Pinocchio and by Drake's differential-IK utilities. It handles limits explicitly instead of clamping afterward (which can cause stalls).

#### Algorithm Skeleton

```mermaid
flowchart TD
    A["Start: initial q, target, tolerance, iteration limit"] --> B["Forward kinematics at q"]
    B --> C["Compute task error e (SE3 log or position difference)"]
    C --> D{"norm of e below tolerance?"}
    D -- yes --> S["Success: return q"]
    D -- no --> E{"Iteration limit reached?"}
    E -- yes --> X["Failure: return best q and residual error"]
    E -- no --> F["Compute Jacobian J at q in the chosen reference frame"]
    F --> G["Damped least squares step dq"]
    G --> H["Clip step norm, integrate on manifold, clamp to joint limits"]
    H --> B
```

#### Practical Rules

| Rule | Reason |
| --- | --- |
| Always return a status (converged, singular, limit-blocked, iteration limit) and the residual | Callers must distinguish success from best effort |
| Use random restarts or multiple seeds for global IK, and seed with the previous solution for tracking | Local methods converge to local solutions only |
| Select the solution closest to the current configuration for continuous motion | Avoids joint flips between control cycles |
| Respect joint limits inside the solver, not only after | Clamping after the fact can freeze progress |
| Check that the target is within the workspace before spending iterations | Gives faster failure and clearer diagnostics |
| Match reference frames between the error and the Jacobian | A mismatch gives plausible-looking but wrong steps |
| Consider analytic IK for common 6-DoF arm geometries | Closed-form solutions give all branches in microseconds, but only for specific structures (for example spherical wrists) |
| Verify the result with forward kinematics and independent collision/limit checks | Defense in depth |

---

### Model-Based Control Patterns

Model-based controllers consume the dynamics terms directly.

**Gravity compensation.** Command $\tau=g(q)$ (Pinocchio and KDL conventions) or $\tau=-\tau_g(q)$ (Drake). A static test of $\tau(q,0,0)$ is the easiest way to check the sign and the inertial parameters.

**Computed-torque (inverse dynamics) control.** With tracking error $e=q_d-q$:

$$\tau=M(q)\big(\ddot q_d+K_d\dot e+K_pe\big)+h(q,\dot q)$$

Under a perfect model, this makes the error dynamics $\ddot e+K_d\dot e+K_pe=0$. A common gain choice for critical damping is $K_d=2\sqrt{K_p}$, applied per joint.

```python
def computed_torque(model, data, q, v, q_d, v_d, a_d, kp, kd):
    e = pin.difference(model, q, q_d)           # q_d - q on the tangent space
    de = v_d - v
    a_cmd = a_d + kp * e + kd * de
    return pin.rnea(model, data, q, v, a_cmd).copy()
```

**Operational-space (task-space) control.** With task Jacobian $J$, the task-space inertia is:

$$\Lambda=\big(JM^{-1}J^\top\big)^{-1}$$

and a task-space command $\ddot x^{*}$ maps to joint torques via:

$$\tau=J^\top\Lambda\big(\ddot x^{*}-\dot Jv\big)+J^\top\bar\mu+g(q),\qquad \bar\mu=\Lambda J M^{-1}C v - \Lambda\dot J v \ \text{(model-dependent form)}$$

The exact decomposition varies by reference, so verify it against the source you use. $\Lambda$ becomes ill-conditioned near singularities, so apply damping or regularization when inverting.

**Floating-base whole-body control.** Legged robots add contact constraints, a friction cone, and centroidal dynamics. Typical formulations solve a QP per control cycle combining dynamics, contact, and task objectives, using $M$, $h$, and Jacobians (and their time derivatives) from the dynamics library.

**Practical effects not captured by rigid-body models.** Rotor inertia and gear ratio (reflected inertia), joint friction, damping, elasticity, actuator saturation, and delays. Pinocchio models rotor inertia and gear ratios, Drake supports joint damping and actuator rotor inertia with version-dependent features, and KDL has limited support. Neglecting these can dominate tracking error on geared joints.

---

### Performance and Real-Time Considerations

| Topic | Guidance |
| --- | --- |
| Build configuration | Use optimized builds (release mode, vectorization flags). Debug builds can be dramatically slower |
| Allocation | Preallocate models, data, contexts, and output buffers outside the control loop. Avoid per-cycle dynamic allocation of matrices |
| Data reuse | Compute once and share: `computeAllTerms` (Pinocchio) or cached evaluations in a Drake context avoid repeated traversals |
| Fixed-size types | Where the number of joints is known, fixed-size Eigen types can remove heap use and improve speed |
| Python overhead | Per-call overhead of Python bindings is small but non-zero. Move inner loops (IK iterations, trajectory rollouts) into C++ or into compiled graphs (CasADi) for high rates |
| Thread safety | Pinocchio: share `Model`, one `Data` per thread. Drake: one `Context` per thread, with const plant methods safe under separate contexts. KDL: one solver instance per thread |
| Latency determinism | None of these libraries is designed to guarantee hard real-time behavior by itself. Measure worst-case execution time on the target, pin threads, and avoid allocation and logging in the loop |
| Complexity | RNEA and ABA scale linearly with joints, CRBA with joints times depth. Large mass-matrix solves scale cubically |
| Derivative computation | Analytical derivatives are usually much cheaper than finite differences, and autodiff costs more than analytical derivatives but less development effort [Inference] |

Performance numbers vary widely with hardware, compiler, robot size, and which quantities are requested. Measure on your target rather than relying on published figures.

---

### ROS 2 Integration

**Joint-name mapping.** `sensor_msgs/JointState` carries names and positions in publisher-defined order. Libraries use their own internal order. Build the mapping once at startup and fail loudly on missing names. Handle two-component joint representations explicitly:

```python
import numpy as np
import pinocchio as pin

def q_from_joint_state(model, msg):
    q = pin.neutral(model)
    name_to_pos = dict(zip(msg.name, msg.position))
    for jid in range(1, model.njoints):                 # joint 0 is the universe
        name = model.names[jid]
        j = model.joints[jid]
        if name not in name_to_pos:
            raise KeyError(f"joint {name} missing from JointState")
        pos = name_to_pos[name]
        if j.nq == 1:
            q[j.idx_q] = pos
        elif j.nq == 2:                                  # unbounded revolute: (cos, sin)
            q[j.idx_q] = np.cos(pos)
            q[j.idx_q + 1] = np.sin(pos)
        else:
            raise NotImplementedError(f"joint {name} (nq={j.nq}) not handled")
    return q
```

**Typical node structure.**

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState
from geometry_msgs.msg import PointStamped
import pinocchio as pin

class FkNode(Node):
    def __init__(self):
        super().__init__("fk_node")
        self.declare_parameter("robot_description", "")
        self.declare_parameter("tip_frame", "tip")
        xml = self.get_parameter("robot_description").value
        self.model = pin.buildModelFromXML(xml)
        self.data = self.model.createData()        # single-threaded callbacks: one Data is enough
        self.tip = self.model.getFrameId(self.get_parameter("tip_frame").value)
        self.pub = self.create_publisher(PointStamped, "tip_position", 10)
        self.create_subscription(JointState, "joint_states", self.on_js, 10)

    def on_js(self, msg):
        q = q_from_joint_state(self.model, msg)
        pin.forwardKinematics(self.model, self.data, q)
        pin.updateFramePlacements(self.model, self.data)
        p = self.data.oMf[self.tip].translation
        out = PointStamped()
        out.header = msg.header
        out.point.x, out.point.y, out.point.z = map(float, p)
        self.pub.publish(out)
```

| Integration Point | Notes |
| --- | --- |
| `robot_description` | The URDF string is typically a parameter of `robot_state_publisher`. Nodes needing the model load it from the same source so all components share one model version |
| TF | `robot_state_publisher` uses KDL to publish link transforms from joint states. Do not publish duplicate transforms from custom nodes without coordination |
| MoveIt | Uses a kinematics plugin interface. The default plugin uses KDL, and alternative plugins exist. Check which plugin your configuration loads |
| `ros2_control` | Controllers that need dynamics typically link a dynamics library directly. Preallocate in `on_configure` and avoid allocation in `update` |
| Drake and ROS | Separate bridging projects exist for connecting Drake systems to ROS 2 topics. Evaluate their maintenance status for your distribution |
| Message time | Use the stamp of joint-state messages for time-consistent kinematics when transforming sensor data |

---

### Testing and Validation

#### Test Layers

| Test | What it catches |
| --- | --- |
| Finite-difference Jacobian check | Wrong Jacobian reference frame, wrong ordering, wrong point |
| Round trip: FK of IK solution matches target | IK errors and tolerance issues |
| Mass matrix symmetry and positive definiteness | Invalid inertias, unit errors |
| `RNEA(q,v,a) == M a + h` and `ABA(RNEA(a)) == a` | Algorithm usage errors |
| Static gravity test: torque at $(v,a)=0$ equals independent hand computation | Gravity sign, inertial parameters |
| Energy check: $\frac{d}{dt}(T+V)=\tau^\top v$ for frictionless motion | Inconsistent dynamics terms |
| Skew-symmetry: $\dot M-2C$ skew-symmetric (when using a Coriolis matrix) | Incorrect Coriolis matrix |
| Cross-backend comparison on the same model | Library or conversion differences |
| Limit and singularity scenarios | IK stability and failure reporting |
| Randomized configurations within limits | Coverage beyond hand-picked poses |

#### Cross-Backend Consistency Script

The following script wraps the three libraries behind one adapter interface and compares forward kinematics, the Jacobian, the mass matrix, and gravity torque on the shared test robot. Backends that are not installed are skipped. KDL needs `PyKDL` and the ROS `kdl_parser_py` package, and Drake needs `pydrake`.

**Example**

```python
import numpy as np

URDF = open("planar3r.urdf").read()


class PinocchioBackend:
    name = "Pinocchio"

    def __init__(self, urdf):
        import pinocchio as pin
        self.pin = pin
        self.model = pin.buildModelFromXML(urdf)
        self.data = self.model.createData()
        self.fid = self.model.getFrameId("tip")

    def tip_position(self, q):
        self.pin.forwardKinematics(self.model, self.data, q)
        self.pin.updateFramePlacements(self.model, self.data)
        return self.data.oMf[self.fid].translation.copy()

    def jacobian_world(self, q):                       # [linear; angular], world axes, tip origin
        self.pin.computeJointJacobians(self.model, self.data, q)
        self.pin.updateFramePlacements(self.model, self.data)
        return np.array(self.pin.getFrameJacobian(
            self.model, self.data, self.fid, self.pin.ReferenceFrame.LOCAL_WORLD_ALIGNED))

    def mass_matrix(self, q):
        M = self.pin.crba(self.model, self.data, q)
        return np.triu(M) + np.triu(M, 1).T

    def gravity(self, q):                              # torque that holds against gravity
        return np.array(self.pin.computeGeneralizedGravity(self.model, self.data, q))


class KdlBackend:
    name = "KDL"

    def __init__(self, urdf):
        import PyKDL as kdl
        from kdl_parser_py.urdf import treeFromString
        ok, tree = treeFromString(urdf)
        if not ok:
            raise RuntimeError("KDL could not parse the URDF")
        self.kdl = kdl
        self.chain = tree.getChain("base", "tip")
        self.n = self.chain.getNrOfJoints()
        self.fk = kdl.ChainFkSolverPos_recursive(self.chain)
        self.jac = kdl.ChainJntToJacSolver(self.chain)
        self.dyn = kdl.ChainDynParam(self.chain, kdl.Vector(0.0, 0.0, -9.81))

    def _q(self, q):
        arr = self.kdl.JntArray(self.n)
        for i in range(self.n):
            arr[i] = float(q[i])
        return arr

    def tip_position(self, q):
        f = self.kdl.Frame()
        self.fk.JntToCart(self._q(q), f)
        return np.array([f.p[0], f.p[1], f.p[2]])

    def jacobian_world(self, q):
        J = self.kdl.Jacobian(self.n)
        self.jac.JntToJac(self._q(q), J)
        return np.array([[J[r, c] for c in range(self.n)] for r in range(6)])

    def mass_matrix(self, q):
        H = self.kdl.JntSpaceInertiaMatrix(self.n)
        self.dyn.JntToMass(self._q(q), H)
        return np.array([[H[r, c] for c in range(self.n)] for r in range(self.n)])

    def gravity(self, q):
        G = self.kdl.JntArray(self.n)
        self.dyn.JntToGravity(self._q(q), G)
        return np.array([G[i] for i in range(self.n)])


class DrakeBackend:
    name = "Drake"

    def __init__(self, urdf):
        from pydrake.multibody.plant import MultibodyPlant
        from pydrake.multibody.parsing import Parser
        from pydrake.multibody.tree import JacobianWrtVariable
        self.JW = JacobianWrtVariable
        self.plant = MultibodyPlant(time_step=0.0)
        Parser(self.plant).AddModelsFromString(urdf, "urdf")
        self.plant.WeldFrames(self.plant.world_frame(), self.plant.GetFrameByName("base"))
        self.plant.Finalize()
        self.ctx = self.plant.CreateDefaultContext()
        self.tip = self.plant.GetFrameByName("tip")

    def _set(self, q):
        self.plant.SetPositions(self.ctx, np.asarray(q, dtype=float))

    def tip_position(self, q):
        self._set(q)
        X = self.plant.CalcRelativeTransform(self.ctx, self.plant.world_frame(), self.tip)
        return np.array(X.translation())

    def jacobian_world(self, q):                       # reorder Drake [angular; linear] to [linear; angular]
        self._set(q)
        Js = self.plant.CalcJacobianSpatialVelocity(
            self.ctx, self.JW.kV, self.tip, np.zeros(3),
            self.plant.world_frame(), self.plant.world_frame())
        return np.vstack([Js[3:, :], Js[:3, :]])

    def mass_matrix(self, q):
        self._set(q)
        return np.array(self.plant.CalcMassMatrix(self.ctx))

    def gravity(self, q):                              # Drake returns tau_g, so negate
        self._set(q)
        return -np.array(self.plant.CalcGravityGeneralizedForces(self.ctx))


def fd_jacobian(backend, q, eps=1e-6):
    cols = []
    for i in range(len(q)):
        dq = np.zeros_like(q)
        dq[i] = eps
        cols.append((backend.tip_position(q + dq) - backend.tip_position(q - dq)) / (2 * eps))
    return np.column_stack(cols)


def main():
    backends = []
    for cls in (PinocchioBackend, KdlBackend, DrakeBackend):
        try:
            backends.append(cls(URDF))
        except Exception as exc:                       # missing package, parse failure, ...
            print(f"[skip] {cls.name}: {type(exc).__name__}: {exc}")
    if not backends:
        print("No backend available.")
        return
    print("Backends:", [b.name for b in backends])

    ref = backends[0]
    keys = ("fd_jac", "pos", "jac", "mass", "grav")
    worst = {b.name: dict.fromkeys(keys, 0.0) for b in backends}
    spd = {b.name: True for b in backends}

    rng = np.random.default_rng(0)
    for _ in range(100):
        q = rng.uniform(-2.0, 2.0, 3)
        p_r, J_r, M_r, g_r = (ref.tip_position(q), ref.jacobian_world(q),
                              ref.mass_matrix(q), ref.gravity(q))
        for b in backends:
            p, J, M, g = b.tip_position(q), b.jacobian_world(q), b.mass_matrix(q), b.gravity(q)
            w = worst[b.name]
            w["fd_jac"] = max(w["fd_jac"], np.abs(fd_jacobian(b, q) - J[:3]).max())
            w["pos"] = max(w["pos"], np.abs(p - p_r).max())
            w["jac"] = max(w["jac"], np.abs(J - J_r).max())
            w["mass"] = max(w["mass"], np.abs(M - M_r).max())
            w["grav"] = max(w["grav"], np.abs(g - g_r).max())
            spd[b.name] &= bool(np.allclose(M, M.T, atol=1e-10)
                                and np.all(np.linalg.eigvalsh(M) > 0))

    print(f"\nWorst-case errors over 100 random configurations (reference: {ref.name})")
    print(f"{'backend':<10} {'FD-vs-J':>10} {'pos':>10} {'jac':>10} {'mass':>10} {'grav':>10}  M SPD")
    for b in backends:
        w = worst[b.name]
        print(f"{b.name:<10} {w['fd_jac']:10.2e} {w['pos']:10.2e} {w['jac']:10.2e} "
              f"{w['mass']:10.2e} {w['grav']:10.2e}  {spd[b.name]}")


if __name__ == "__main__":
    main()
```

**Output**

The script prints the list of backends that loaded, then a table of worst-case discrepancies over 100 random configurations. If all backends parse the model identically, the finite-difference Jacobian error should be small (roughly $10^{-8}$ to $10^{-10}$, set mainly by the step size) and the cross-backend differences in position, Jacobian, mass matrix, and gravity torque should be near floating-point round-off, roughly $10^{-12}$ or smaller [Inference]. Every backend should report a symmetric positive-definite mass matrix. The first backend in the list is the reference, so its own differences are zero by construction.

A discrepancy that is a clean sign flip usually indicates a convention difference (for example the gravity sign) rather than a numerical problem. Large differences in the mass matrix usually trace back to inertial-parameter conventions during parsing, and Jacobian differences usually trace back to reference frame or row ordering.

**What the example demonstrates:**

- An adapter interface that hides library conventions (row order, gravity sign, symmetric storage).
- Consistency testing that catches convention mismatches before they reach a controller.
- Using finite differences as an independent check on each backend's Jacobian.

---

### Library Selection

```mermaid
flowchart TD
    A["Need kinematics or dynamics in a robot software stack"] --> B{"Need simulation, contact modeling, and optimization in one toolbox?"}
    B -- yes --> D["Drake"]
    B -- no --> C{"Need floating base, analytical derivatives, whole-body control, or high-rate dynamics?"}
    C -- yes --> P["Pinocchio"]
    C -- no --> E{"Serial arm with ROS tooling and few dependencies?"}
    E -- yes --> K["KDL, or an IK plugin built on KDL data structures"]
    E -- no --> F{"Is an existing library already embedded in the stack?"}
    F -- yes --> G["Keep it behind an adapter and add tests; migrate only if requirements demand"]
    F -- no --> P2["Prototype with Pinocchio or Drake, then choose by measured needs"]
```

| Scenario | Reasonable Choice | Rationale |
| --- | --- | --- |
| Industrial arm integrated with ROS 2 and MoveIt | KDL (default plugin) or an alternative IK plugin | Already integrated, and adequate for serial-chain kinematics |
| Humanoid or legged robot, whole-body control | Pinocchio | Floating base, centroidal dynamics, analytical derivatives, performance |
| Trajectory optimization or MPC needing derivatives | Pinocchio, with CasADi or an optimal-control library | Analytical derivatives and symbolic graph support |
| Contact-rich manipulation research and simulation | Drake | Contact models, geometry, and optimization in one framework |
| Controller design with simulated verification against the same model | Drake | Diagram-based closed-loop simulation |
| Verification via symbolic or autodiff of the same model | Drake or Pinocchio with CasADi | Both support differentiable scalar types |
| Minimal-dependency embedded kinematics | KDL or Pinocchio (C++ only) | Small footprint. Check licensing (LGPL vs BSD) against product constraints |
| Mixed team with multiple libraries | Adapter interface plus cross-backend tests | Limits lock-in and catches convention drift |

These are heuristics, not rules. Evaluate candidates on your own robot with your own latency, accuracy, and maintenance requirements.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Assuming `JointState` order matches the library's order | Wrong joints commanded or read | Build an explicit name-to-index map and fail on missing names |
| Adding vectors to `q` directly with a floating base or spherical joints | Invalid quaternions, drift | Use `integrate`/`difference` (Pinocchio) or the equivalent manifold operations |
| Mixing `nq` and `nv` | Dimension mismatch, silent misindexing | Track both explicitly, especially with continuous joints |
| Using the wrong Jacobian reference frame | Plausible-looking but incorrect velocities and IK steps | Name the frame in every API call and test with a rotated pose |
| Row order mismatch between libraries | Linear and angular parts swapped | Convert at the adapter boundary and test against finite differences |
| Using only the upper triangle of `crba` output | Wrong mass matrix | Symmetrize before use |
| Holding views into `Data` across algorithm calls | Values overwritten unexpectedly | Copy results you need to keep |
| Gravity sign confusion between libraries | Controller adds gravity instead of cancelling it | Run a static-torque test and normalize signs in the adapter |
| Forgetting to weld or fix the root | Spurious floating degrees of freedom | Weld the root to the world in Drake, or choose root joint type explicitly in Pinocchio |
| Applying inertia conventions incorrectly when building models by hand | Wrong mass matrix | Prefer parsing validated descriptions. Check inertia positive definiteness and triangle inequalities |
| Unvalidated inertial parameters from CAD | Poor model-based control performance | Validate against identification experiments |
| Ignoring rotor inertia, friction, and gear ratios | Large torque errors on geared joints | Model them or add identification and feedforward terms |
| Using bare pseudo-inverse IK near singularities | Huge joint steps | Damped least squares, step clipping, limit-aware QP |
| Not reporting IK failure | Downstream uses a wrong configuration | Return status, residual, and iteration count |
| Sharing mutable workspaces across threads (`Data`, solvers, `Context`) | Data races, corrupted results | One workspace per thread. Share only the constant model |
| Allocation in the control loop | Latency spikes | Preallocate, reuse outputs, measure worst case |
| Using finite differences for dynamics derivatives where analytical ones exist | Slow and noisy | Use analytical derivatives or autodiff |
| Not pinning library versions | API breakage or subtle behavior changes | Pin versions and run adapter tests in CI |
| Inertia expressed in the wrong frame in KDL segments | Wrong dynamics for hand-built chains | Prefer the URDF converter, and validate with a static test |
| Treating contact simulation results as ground truth | Sim-to-real gaps | Validate against hardware measurements |

---

**Conclusion**

Pinocchio, KDL, and Drake provide the same core capabilities (forward kinematics, Jacobians, mass matrix, bias and gravity terms, inverse and forward dynamics) with different design priorities. Pinocchio favors performance, analytical derivatives, and floating-base whole-body use. KDL offers a compact, stable chain and tree toolkit embedded in the ROS ecosystem. Drake offers a broad modeling, simulation, and optimization framework in which dynamics is one part. The software-engineering work lies in what surrounds them: explicit conventions (spatial ordering, quaternion order, Jacobian frame, gravity sign), a joint-name mapping layer, a thin adapter interface with cross-backend and finite-difference tests, robust IK with damping, limits, and failure reporting, model-parameter validation, and per-thread workspaces with preallocation for real-time use. Choose the library from measured requirements (derivatives, floating base, contact, ROS integration, licensing), and keep the choice reversible behind an adapter.

**Related Topics**

- URDF/SDF authoring, inertial parameter validation, and xacro-based model generation
- Analytical inverse kinematics (IKFast, OPW-style solvers) and IK plugin comparison in MoveIt
- Trajectory optimization and model predictive control with analytical derivatives (Crocoddyl, CasADi)
- Whole-body control and task-space inverse dynamics for legged robots
- Rigid-body contact models, constrained dynamics solvers, and friction cone handling
- Dynamic parameter identification and rotor/friction modeling
- Collision checking and distance queries (FCL/Coal, Drake SceneGraph)
- Differential IK and QP-based control with joint-limit and velocity constraints
- Lie groups on SO(3) and SE(3) for robotics, and manifold-aware optimization
- Real-time software design: preallocation, lock-free patterns, and scheduling for control loops
- ros2_control controller design and hardware-interface integration
- Simulation-based verification and sim-to-real validation of model-based controllers