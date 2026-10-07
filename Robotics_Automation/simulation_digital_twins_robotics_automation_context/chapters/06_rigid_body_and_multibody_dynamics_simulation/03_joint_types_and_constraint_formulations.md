## Joint Types and Constraint Formulations

### Joints as Motion Restrictions

A **joint** is a mechanical connection between two rigid bodies that restricts their relative motion to a specific, limited subset of the full six relative degrees of freedom (three translational, three rotational) two entirely unconnected bodies would otherwise have. Formally, a joint imposes a set of **constraint equations** eliminating some number of these six relative degrees of freedom, and the specific pattern of which degrees of freedom remain free versus restricted defines the joint's **type**. This section catalogs the standard joint types used across robotics simulation and scene description formats (URDF, SDF, MJCF, USD, as covered earlier in this course) and how each is formulated mathematically for constraint-based or generalized-coordinate simulation.

### Standard Joint Type Catalog

| Joint Type | Degrees of Freedom Remaining | Motion Permitted |
| --- | --- | --- |
| Fixed (weld) | 0 | None — bodies move as a single rigid unit |
| Revolute (hinge) | 1 (rotational) | Rotation about a single fixed axis |
| Prismatic (slider) | 1 (translational) | Translation along a single fixed axis |
| Cylindrical | 2 (1 rotational + 1 translational) | Rotation and translation along the same axis, independently |
| Planar | 3 (2 translational + 1 rotational) | Translation within a plane plus rotation about the plane's normal |
| Spherical (ball) | 3 (rotational) | Free rotation about a common point, no translation |
| Universal | 2 (rotational) | Rotation about two non-parallel, typically perpendicular axes |
| Free (floating) | 6 (3 translational + 3 rotational) | Unrestricted relative motion — effectively no constraint |

**Key Points**

- A **fixed joint** imposes the maximum possible number of constraints (all six relative degrees of freedom eliminated), used to rigidly attach two links that should move as a single unit — in generalized-coordinate formulations, a fixed joint is often optimized away entirely by merging the two connected links into a single composite body during model preprocessing, rather than being simulated as an active zero-motion constraint, since maintaining an always-zero-motion constraint numerically is less efficient than simply combining the bodies' mass and inertia properties once at load time. [Inference: whether a given engine performs this specific fixed-joint optimization is implementation-specific, though it is a common practice]
- A **revolute joint** (the most common joint type in serial-chain manipulators and most robot arm designs) restricts motion to rotation about a single axis fixed relative to both connected bodies, directly corresponding to URDF's `type="revolute"` (bounded) or `type="continuous"` (unbounded rotation) joint types, and MJCF's `hinge` joint type, as introduced under scene description languages.
- A **prismatic joint** restricts motion to translation along a single fixed axis, used for linear actuators, sliding rail mechanisms, and telescoping mechanisms — corresponding directly to URDF's `type="prismatic"` and MJCF's `slide` joint type.
- A **spherical joint** (ball-and-socket) permits free rotation about a common point in any direction while eliminating all relative translation — mechanically analogous to a human shoulder or hip joint, though notably absent from core URDF's joint type list (URDF supports it only as an approximation via combined joints, or through extensions), while natively supported in MJCF and other more general formats. [Unverified: current URDF specification support for a native spherical joint type should be checked against the current specification version, since format specifications are periodically revised]
- A **free (floating) joint** imposes no constraint at all, granting the full six relative degrees of freedom — used to represent an entirely unconstrained body relative to a reference frame, such as a mobile robot's base relative to the world frame, or any object not rigidly or kinematically connected to anything else in the scene.

### Constraint Formulation at the Velocity Level

As introduced under constraint solvers, joint constraints are typically formulated at the velocity level for numerical solving, of the general form $J\dot{q} + b = 0$ (or $\geq 0$ for inequality constraints), where the constraint Jacobian $J$ encodes precisely which relative velocity components a given joint type restricts.

```mermaid
flowchart TD
    A["Two rigid bodies, 6 relative DOF each direction (12 total unconstrained)"] --> B["Joint imposes constraint equations"]
    B --> C["Revolute: 5 constraint equations (removes 5 of 6 relative DOF, leaves 1 rotational)"]
    B --> D["Prismatic: 5 constraint equations (removes 5 of 6, leaves 1 translational)"]
    B --> E["Spherical: 3 constraint equations (removes 3 translational, leaves 3 rotational)"]
    B --> F["Fixed: 6 constraint equations (removes all relative motion)"]
```

**Key Points**

- The number of constraint equations a joint imposes equals $6 - (\text{joint's remaining degrees of freedom})$ for a maximal-coordinate (each-body-has-6-DOF) formulation — a revolute joint, permitting exactly 1 remaining relative degree of freedom, requires 5 constraint equations to eliminate the other 5, which is why maximal-coordinate physics engines (Bullet, ODE, PhysX, as covered under comparing physics engines) must solve a substantial number of simultaneous constraint equations even for a modestly-sized articulated robot, directly motivating the iterative constraint-solving techniques covered earlier in this chapter.
- In **generalized-coordinate** formulations (as covered under kinematics and the articulated body algorithm), joint constraints are instead satisfied *by construction* — a revolute joint's single remaining degree of freedom is represented directly as one scalar generalized coordinate (the joint angle), with no separate constraint equations needed at all, since any value of that one coordinate automatically produces a kinematically valid configuration — this is precisely the structural advantage of generalized coordinates discussed under Lagrangian mechanics, now made concrete in terms of joint type formulation.

### Joint Limits

Beyond restricting *which* relative motions are permitted, most practical robotic joints further restrict the *range* of the permitted motion — a revolute joint's rotation angle is typically bounded within some finite range (rather than permitting unlimited rotation, as URDF's `continuous` type would), and similarly for prismatic joint translation range.

**Key Points**

- Joint limits are formulated as additional **inequality constraints** (bounding the joint's generalized coordinate or its velocity within specified bounds), conceptually analogous to the inequality-constraint treatment of non-penetration contact constraints covered under constraint solvers — a joint limit is inactive (imposes no force) while the joint remains within its permitted range, and becomes active (imposing a restoring force or impulse) only when the joint reaches its boundary, exactly mirroring how a contact constraint is inactive until interpenetration is imminent.
- Joint limit enforcement in practice frequently uses a **soft limit** (spring-damper) formulation near the boundary rather than a perfectly rigid stop, both for numerical stability reasons (avoiding an abrupt, hard constraint activation) and to more realistically model physical joint stops, which typically have some compliance rather than being perfectly rigid — this directly parallels the compliant contact model formulation covered under material properties relevant to simulation.
- Velocity and effort (torque/force) limits are additional, separate constraint categories commonly specified alongside position limits (as seen in URDF's `<limit>` element, which specifies `lower`, `upper`, `velocity`, and `effort` attributes together) — these different limit types are enforced through different mechanisms (position limits as the inequality constraints described above, velocity and effort limits more commonly enforced directly within actuator/controller logic rather than as physics-engine-level joint constraints), though the specific enforcement point (physics engine versus higher-level control code) varies across simulation frameworks. [Inference: the precise division of responsibility between physics-engine-level and controller-level limit enforcement is implementation-specific and not governed by a single universal convention]

### Compound and Derived Joint Types

**Key Points**

- Some joint types are naturally expressible as a combination of simpler joint primitives — a **universal joint** (2 rotational degrees of freedom) can be modeled as two revolute joints connected by a massless intermediate link with perpendicular axes, and a **cylindrical joint** as a combined revolute-plus-prismatic pair sharing the same axis — this compositional approach is common when a target format or engine lacks a native primitive for the desired joint type, at the cost of introducing an extra (typically massless or negligible-mass) intermediate body purely for constraint-composition purposes.
- **Planar joints** (permitting motion within a 2D plane embedded in 3D space, common for modeling wheeled mobile robots' interaction with a flat ground plane, or general 2D-constrained mechanisms) similarly decompose into a combination of two prismatic joints (along two axes within the plane) plus one revolute joint (about the plane's normal axis).
- The choice of whether to use a native compound joint type (if the target format or engine provides one directly) versus manually composing simpler joint primitives affects both modeling convenience and, in some cases, numerical behavior — a native compound joint type is generally handled more efficiently and robustly by generalized-coordinate solvers (avoiding the extra massless intermediate body and its associated numerical considerations), while manual composition offers a portable fallback when the target format lacks the needed primitive. [Inference: the specific efficiency or robustness difference depends on the particular engine's internal handling of compound joints and massless intermediate bodies]

### Joint Formulation Differences Across Description Formats and Engines

**Example**

A robotic wrist requiring full spherical rotation (as found in many manipulator end-effector designs) illustrates how joint-type support varies practically across the ecosystem: authored natively in MJCF using its `ball` joint type, the same mechanism represented in core URDF might instead require three sequential revolute joints with mutually perpendicular, intersecting axes (a common workaround given URDF's lack of a native spherical joint type) — a modeling choice with real consequences, since three sequential revolute joints introduce two additional massless intermediate links and can suffer from a kinematic singularity (gimbal-lock-like behavior in the mechanism itself, distinct from but related to the orientation-representation gimbal lock discussed under kinematics) when two of the three axes become aligned, a failure mode a true spherical joint does not exhibit. This exact tradeoff is a concrete instance of the broader description-format and engine compatibility considerations introduced under scene description languages.

**Key Points**

- Because joint type support differs across URDF, SDF, MJCF, and USD's UsdPhysics schema (as covered under scene description languages), converting a robot model between formats sometimes requires exactly this kind of compound-joint decomposition or reconstruction, and verifying that the resulting composed joint behaves equivalently (including checking for introduced singularities, as in the spherical-joint example above) is a necessary validation step rather than a purely mechanical, risk-free conversion. [Inference: the specific validation burden depends on which joint types are involved in a given conversion and how closely the target format's available primitives match the source]

**Conclusion**

Joint types define the specific pattern of restricted and permitted relative motion between connected rigid bodies, formalized either as explicit constraint equations (in maximal-coordinate formulations) or built directly into the choice of generalized coordinates (in reduced-coordinate formulations) — with joint limits, compound joint composition, and cross-format compatibility all following directly from this same underlying constraint-based framework. Correctly selecting and formulating joint types is foundational to both physically accurate simulation and control, since every downstream computation in this chapter (forward/inverse dynamics, constraint solving, articulated body algorithms) operates on the specific degree-of-freedom structure a model's joint types define.

**Related Topics**

- Scene description languages: URDF, SDF, USD, MJCF (native joint type support per format)
- Constraint solvers and iterative methods (velocity-level constraint formulation)
- Articulated body algorithms for kinematic chains (generalized coordinates and joint DOF)
- Forward and inverse kinematics for articulated chains (kinematic singularities)
- Compliant contact and soft-limit modeling
- Actuator modeling and motor torque-speed characteristics