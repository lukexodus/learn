## Screw Theory and the Instantaneous Screw Axis


### Overview

Screw theory is a mathematical framework for describing the most general rigid-body motion in three-dimensional space as a single combined rotation about, and translation along, one unique axis — the screw axis — rather than as separate rotational and translational components. Every instantaneous rigid-body velocity state, and every static force-and-moment system (wrench), can be represented as a screw, unifying kinematic and static analysis of spatial mechanisms under a single algebraic structure.

**Key Points**

- Chasles' theorem establishes that any general spatial displacement of a rigid body is equivalent to a rotation about some unique axis combined with a translation parallel to that same axis
- The instantaneous screw axis (ISA), also called the twist axis, is the spatial generalization of the instantaneous center of rotation used in planar mechanism analysis
- Screw theory provides a unified representation for both velocity states (twists) and force/moment systems (wrenches), enabling reciprocal-screw methods for combined kinematic and static analysis of spatial mechanisms

### Chasles' Theorem and the Screw Displacement

**Chasles' theorem** states that any rigid-body displacement in three-dimensional space, however complex, can be produced by a rotation of some angle $\theta$ about a specific line in space (the screw axis) combined with a translation $d$ along that same line. This is a direct spatial generalization of the planar result that any planar rigid-body displacement is equivalent to a single rotation about some point (the finite center of rotation).

The ratio of translation to rotation along the screw axis defines the **pitch** of the screw:

$$p = \frac{d}{\theta}$$

- When $p = 0$: the motion is pure rotation about the axis (equivalent to a revolute joint's motion)
- When $p \to \infty$: the motion is pure translation (equivalent to a prismatic joint's motion), since an infinite pitch corresponds to translation without any accompanying rotation
- For finite nonzero $p$: the motion is a general helical (screw) motion, exactly matching the motion of a nut advancing along a screw thread of that pitch

### The Instantaneous Screw Axis (ISA)

While Chasles' theorem addresses finite displacements, mechanism velocity analysis is generally interested in the instantaneous motion state at a given configuration. The **instantaneous screw axis** is the unique line in space about which a rigid body's instantaneous velocity field can be represented as a pure rotation (angular velocity $\boldsymbol{\omega}$) combined with a translation along that same line (a sliding velocity component along the axis), with zero velocity component perpendicular to the axis at every point on the axis itself.

For a rigid body with angular velocity $\boldsymbol{\omega}$ and the linear velocity $\mathbf{v}_O$ of some reference point $O$, the ISA is the locus of points $\mathbf{r}$ satisfying:

$$\mathbf{v}(\mathbf{r}) = \mathbf{v}_O + \boldsymbol{\omega} \times (\mathbf{r} - \mathbf{r}_O)$$

The ISA is the line along which $\mathbf{v}(\mathbf{r})$ is parallel to $\boldsymbol{\omega}$ (i.e., purely axial, with no perpendicular component). This axis is the direct spatial generalization of the **instantaneous center of rotation (ICR)** used in planar kinematics: in planar motion, the ICR is a point where instantaneous velocity is zero; in spatial motion, the ISA is a line where instantaneous velocity is purely axial (parallel to the angular velocity vector), reducing to zero (a true instantaneous center) only in the special case of zero pitch confined to a plane.

**Pitch of the instantaneous motion**: the instantaneous pitch $h$ relates the axial (sliding) component of velocity along the ISA to the angular velocity magnitude:

$$h = \frac{\mathbf{v}_{axial} \cdot \hat{\boldsymbol{\omega}}}{|\boldsymbol{\omega}|}$$

### Twists: The Velocity Screw

A **twist** is the screw representation of a rigid body's instantaneous velocity state, combining angular velocity $\boldsymbol{\omega}$ and the linear velocity $\mathbf{v}_O$ of a reference point into a single six-component entity, typically written using Plücker-style coordinates:

$$\$ = (\boldsymbol{\omega}; \mathbf{v}_O)$$

For a joint with a single degree of freedom, the twist associated with that joint's motion is proportional to the **joint screw**, a fixed geometric screw determined entirely by the joint's axis location and its pitch:

- **Revolute joint**: pitch $h = 0$; the joint screw is $(\hat{\mathbf{s}}; \mathbf{r} \times \hat{\mathbf{s}})$, where $\hat{\mathbf{s}}$ is the unit vector along the joint axis and $\mathbf{r}$ is a position vector to any point on that axis
- **Prismatic joint**: pitch $h \to \infty$; the joint screw is $(\mathbf{0}; \hat{\mathbf{s}})$, representing pure translation with no associated rotation
- **Helical (screw) joint**: finite nonzero pitch $h$; the joint screw is $(\hat{\mathbf{s}}; \mathbf{r} \times \hat{\mathbf{s}} + h\hat{\mathbf{s}})$, combining rotation and proportional translation

The overall twist of the end-effector (or any output link) in a serial mechanism is obtained by summing the individual joint twists, each scaled by its joint rate $\dot{q}_i$, expressed in a common reference frame — this is the basis of the mechanism Jacobian used throughout spatial mechanism and robot velocity analysis.

### Wrenches: The Force-Moment Screw

Just as twists represent velocity states, **wrenches** represent general force-and-moment systems acting on a rigid body, also as a six-component screw combining a force $\mathbf{f}$ and a moment $\mathbf{m}_O$ about a reference point:

$$\$_W = (\mathbf{f}; \mathbf{m}_O)$$

Chasles' theorem has a static-mechanics counterpart (sometimes attributed to Poinsot): any system of forces and moments acting on a rigid body can be reduced to a single force acting along a unique line (the wrench axis) combined with a moment (couple) about that same line — exactly paralleling the kinematic screw structure. The pitch of a wrench is the ratio of the axial moment component to the force magnitude along the wrench axis.

### Reciprocal Screws

Two screws $\$_1$ and $\$_2$ are **reciprocal** if their combined virtual work (power) is zero:

$$\$_1 \circ \$_2 = \boldsymbol{\omega}_1 \cdot \mathbf{m}_2 + \mathbf{v}_1 \cdot \mathbf{f}_2 = 0$$

Reciprocal screw analysis is central to spatial mechanism constraint and mobility analysis: a joint's freedom (its twist) is reciprocal to any constraint wrench that the joint cannot resist, and conversely a joint transmits (resists) any wrench that is not reciprocal to its motion twists. This reciprocity relationship underlies modern screw-theory-based mobility criteria that correctly identify overconstrained mechanisms (see Classification of Spatial Mechanisms) by examining the rank of the combined constraint-wrench system, succeeding in cases where the naive Kutzbach–Grübler count fails.

### Relationship to Planar Mechanism Analysis

Screw theory subsumes planar mechanism kinematics as a special case:

- In pure planar motion, the angular velocity vector $\boldsymbol{\omega}$ is always perpendicular to the plane of motion, and the instantaneous screw axis degenerates to a line perpendicular to that plane, intersecting it at the familiar **instantaneous center of rotation**
- The zero-pitch condition ($h = 0$) always holds for planar motion, since there is no motion component along the (perpendicular) angular velocity direction — the ISA's intersection point with the plane behaves exactly as the classical planar ICR
- This connection allows planar mechanism techniques (such as the Aronhold–Kennedy theorem for locating instant centers in linkages) to be understood as a two-dimensional specialization of the general spatial screw framework

### Instantaneous Screw Axis Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Rigid Body Twist Decomposed onto the ISA (svg_diagram)</text>
<line x1="180" y1="280" x2="420" y2="60" stroke="black" stroke-width="2.5" />
<text x="430" y="55" font-family="sans-serif" font-size="12">Instantaneous Screw Axis (ISA)</text>
<ellipse cx="300" cy="170" rx="90" ry="30" fill="none" stroke="black" stroke-width="1" transform="rotate(-40 300 170)" />
<text x="230" y="230" font-family="sans-serif" font-size="11">Rigid body (schematic)</text>
<circle cx="300" cy="170" r="4" fill="black" />
<line x1="300" y1="170" x2="335" y2="100" stroke="black" stroke-width="2" marker-end="url(#om)" />
<text x="345" y="95" font-family="sans-serif" font-size="12">ω (angular velocity, along ISA)</text>
<line x1="300" y1="170" x2="270" y2="220" stroke="black" stroke-width="2" marker-end="url(#vp)" />
<text x="195" y="240" font-family="sans-serif" font-size="11">v (perpendicular component = ω × r, tangential)</text>
<line x1="300" y1="170" x2="325" y2="140" stroke="black" stroke-width="2" stroke-dasharray="3,2" marker-end="url(#va)" />
<text x="335" y="135" font-family="sans-serif" font-size="10">v_axial = pitch × ω</text>
</svg>

### Screw Theory Concept Hierarchy

```mermaid
flowchart TD
    A["Chasles Theorem: any spatial displacement = rotation + translation about a unique axis"] --> B["Finite displacement: screw axis with pitch p = d / theta"]
    A --> C["Instantaneous case: Instantaneous Screw Axis (ISA)"]
    C --> D["Twist: velocity screw (omega ; v_O), pitch h = axial velocity / omega magnitude"]
    D --> E["Joint screws: revolute (h=0), prismatic (h to infinity), helical (finite h)"]
    E --> F["Mechanism Jacobian: sum of scaled joint twists in common frame"]
    A --> G["Static analog (Poinsot): Wrench = (force ; moment), single force line plus couple"]
    D --> H["Reciprocal Screws: power = 0 between a twist and a wrench"]
    G --> H
    H --> I["Screw-theory mobility and overconstraint analysis"]
```

### Applications in Spatial Mechanism Analysis

- **Mechanism mobility and overconstraint detection**: reciprocal screw / constraint-wrench rank analysis correctly identifies the true mobility of overconstrained spatial mechanisms (Bennett, Bricard, and similar linkages) where the standard Kutzbach–Grübler count fails
- **Robot manipulator Jacobian construction**: the geometric Jacobian relating joint rates to end-effector twist is assembled directly from the joint screws expressed in a common frame, providing a coordinate-free, singularity-transparent method for velocity (and, via duality, static force) analysis
- **Singularity analysis**: manipulator singularities correspond to configurations where the set of joint twists becomes linearly dependent (rank-deficient), a condition naturally expressed and detected in screw coordinates
- **Compliant mechanism and parallel manipulator constraint synthesis**: reciprocal screw systems are used to systematically design the leg/chain architectures of parallel manipulators (such as Stewart-Gough-type platforms) to achieve a desired constraint or freedom pattern at the moving platform

[Inference] Screw theory is generally presented as the preferred unifying framework for spatial mechanism analysis, over piecemeal application of separate vector-loop and force-balance methods, specifically because it treats kinematics and statics with the same algebraic machinery (twists and wrenches under the reciprocal product); the degree to which this offers practical computational advantage versus more traditional homogeneous-transformation methods depends on the specific mechanism and analysis being performed, and is not a claim that one method strictly dominates the other in every case.

### Related Topics

- Classification of spatial mechanisms and the Kutzbach-Grübler criterion
- Denavit-Hartenberg parameters and homogeneous transformations
- Robot manipulator Jacobian and singularity analysis
- Overconstrained mechanism analysis (Bennett, Bricard, Myard linkages)
- Instantaneous center of rotation and the Aronhold-Kennedy theorem (planar case)
- Plücker coordinates for line and axis representation