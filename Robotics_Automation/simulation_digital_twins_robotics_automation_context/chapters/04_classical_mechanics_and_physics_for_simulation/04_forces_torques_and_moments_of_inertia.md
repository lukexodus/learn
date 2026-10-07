## Forces, Torques, and Moments of Inertia


### Forces: The Cause of Translational Motion Change

A **force** is a vector quantity representing an interaction that, when unopposed, changes a body's momentum. In rigid body simulation, forces arise from several distinct sources that must each be modeled and summed to determine net motion:

- **Gravitational force**: $\vec{F}_g = m\vec{g}$, acting at the center of mass, uniform for all bodies in a typical simulation (constant $\vec{g}$, ignoring gravitational variation with altitude or position, which is a reasonable approximation for terrestrial robotics simulation scales).
- **Contact/normal forces**: Arise when two rigid bodies' surfaces touch, preventing interpenetration. These are computed by the collision resolution stage of a physics engine, typically as impulses applied at contact points.
- **Friction forces**: Tangential forces at contact points opposing relative sliding motion, discussed further below.
- **Applied/actuator forces**: External forces from motors, thrusters, or user-applied inputs, explicitly specified by the simulated system's control logic.
- **Constraint forces**: Forces (or torques) that enforce joint restrictions (e.g., the force keeping a revolute joint's two connected links a fixed distance apart), computed by the constraint solver rather than specified directly.

**Key Points**

- Net force determines only the acceleration of the center of mass; it says nothing about rotational motion. A force applied off-center of a rigid body produces rotation as well as translation — the same force magnitude produces entirely different overall motion depending on its point of application, since only forces applied through the center of mass produce pure translation with no accompanying rotation.

### Torque: The Rotational Analog of Force

**Torque** (or moment of force) $\vec{\tau}$ measures a force's tendency to produce rotation about a reference point, defined as the cross product of the position vector from the reference point to the point of force application, and the force itself:

$$\vec{\tau} = \vec{r} \times \vec{F}$$

**Key Points**

- Torque magnitude depends on both the force magnitude and the **moment arm** — the perpendicular distance from the rotation axis to the line of action of the force. A large force applied very close to the rotation axis (small moment arm) can produce less torque than a small force applied far from the axis (large moment arm), which is the operating principle behind mechanical advantage in levers and gear reductions.
- Torque is reference-point-dependent: the same force produces different torque values depending on which point the torque is computed about, unless the net force is zero (in which case the net torque is the same about any reference point — a special case relevant to analyzing force couples).
- When multiple forces act on a rigid body, net torque about the center of mass, combined with net force, fully determines the body's motion: net force governs translational acceleration of the center of mass, and net torque about the center of mass governs angular acceleration, as related through the inertia tensor (Euler's rotation equation, covered under rotational dynamics).

### Moment of Inertia: Rotational Inertia

**Moment of inertia** quantifies a rigid body's resistance to angular acceleration about a given axis, playing the rotational role analogous to mass in translational dynamics. For a system of discrete point masses $m_i$ at perpendicular distance $r_i$ from a rotation axis:

$$I = \sum_i m_i r_i^2$$

For continuous mass distributions, this generalizes to a volume integral over the density field $\rho(\vec{r})$:

$$I = \int r_\perp^2 \, \rho(\vec{r}) \, dV$$

Where $r_\perp$ is the perpendicular distance from each mass element to the rotation axis.

**Key Points**

- Moment of inertia depends on both the total mass and, critically, on how that mass is distributed relative to the rotation axis — mass concentrated far from the axis contributes far more to $I$ than the same mass located near the axis, due to the squared distance dependence. This is why a robot link with the same total mass can have very different rotational dynamics depending on whether its mass is concentrated near the joint or at the distal end.
- Because moment of inertia depends on the choice of axis, a single scalar value is insufficient to describe a general 3D rigid body's rotational inertia about arbitrary axes — this motivates the full inertia tensor formulation.

### The Inertia Tensor

For general 3D rotation, rotational inertia is represented not by a scalar but by the **inertia tensor** $I$, a symmetric $3\times3$ matrix:

$$I = \begin{pmatrix} I_{xx} & -I_{xy} & -I_{xz} \\ -I_{xy} & I_{yy} & -I_{yz} \\ -I_{xz} & -I_{yz} & I_{zz} \end{pmatrix}$$

The diagonal terms ($I_{xx}$, $I_{yy}$, $I_{zz}$) are **moments of inertia** about each coordinate axis; the off-diagonal terms are **products of inertia**, capturing coupling between rotation about one axis and angular momentum along another, arising when mass distribution is not symmetric relative to the coordinate axes.

**Key Points**

- Any symmetric inertia tensor can be diagonalized by choosing an appropriate rotated coordinate frame — the resulting basis vectors are the **principal axes**, and the corresponding diagonal entries are the **principal moments of inertia**. In this frame, products of inertia vanish, simplifying rotational dynamics computation.
- For bodies with geometric and mass-distribution symmetry (spheres, cylinders about their axis of symmetry), the principal axes align with obvious geometric symmetry axes, and principal moments have simple closed-form expressions — this is why simulation engines can compute inertia tensors for standard collision primitives (box, sphere, cylinder, capsule) analytically rather than through numerical integration.

### Standard Inertia Tensor Formulas for Common Primitives

| Shape | Axis | Moment of Inertia |
| --- | --- | --- |
| Solid sphere (radius $r$) | Any axis through center | $\frac{2}{5}mr^2$ |
| Solid cylinder (radius $r$, length $l$) | Symmetry (long) axis | $\frac{1}{2}mr^2$ |
| Solid cylinder (radius $r$, length $l$) | Perpendicular, through center | $\frac{1}{12}m(3r^2 + l^2)$ |
| Rectangular box ($a \times b \times c$) | Axis through center, perpendicular to $a,b$ face | $\frac{1}{12}m(a^2 + b^2)$ |
| Thin rod (length $l$) | Perpendicular, through center | $\frac{1}{12}ml^2$ |
| Thin rod (length $l$) | Perpendicular, through end | $\frac{1}{3}ml^2$ |

**Key Points**

- These closed-form expressions are what allow URDF, SDF, MJCF, and USD-based physics descriptions to either specify inertia directly or have it computed automatically when collision geometry is one of these standard primitives, avoiding the need for numerical mesh integration in the common case.

### The Parallel Axis Theorem

When the moment of inertia about the center of mass is known, the moment of inertia about any parallel axis at perpendicular distance $d$ from the center of mass can be computed without re-deriving the integral:

$$I_{parallel} = I_{cm} + md^2$$

**Example**

A robot link's motor housing, modeled as a solid cylinder, has its rotation axis at one end (the joint) rather than through its center of mass. Rather than recomputing the integral for this off-center axis, the parallel axis theorem allows direct combination of the known center-of-mass moment of inertia ($\frac{1}{2}mr^2$ for rotation about the symmetry axis, unaffected by this particular offset since the offset here is along that same axis) with the $md^2$ correction term for any perpendicular-axis offset — this technique is exactly how simulation engines compute composite inertia tensors for multi-part rigid bodies, offsetting each part's local inertia tensor to a common reference point before summing.

**Key Points**

- This theorem is essential for computing the total inertia tensor of a composite rigid body (a link built from multiple sub-shapes, or an assembly of parts) by shifting each component's inertia tensor to a common reference frame (typically the composite body's overall center of mass) before summing — a standard step in automatic inertia computation from CAD or mesh geometry.

### Impulse and Angular Impulse

For collision and contact resolution, physics engines commonly reason in terms of **impulse** (the time-integral of force) rather than instantaneous force, since collisions involve very large forces over very short durations that are numerically difficult to resolve at typical simulation timesteps:

$$\vec{J} = \int \vec{F} \, dt = \Delta \vec{p} = m\Delta \vec{v}$$

The rotational analog, **angular impulse**, produces a change in angular momentum:

$$\vec{J}_\tau = \int \vec{\tau} \, dt = \Delta \vec{L} = I\Delta\vec{\omega}$$

**Key Points**

- Impulse-based collision resolution computes a single instantaneous velocity change (both linear and angular) at the moment of contact, rather than attempting to numerically integrate through the extremely brief, extremely large contact forces directly — this is the standard approach in real-time physics engines for handling rigid body collisions.

### Friction as a Special Force Category

Friction forces oppose relative tangential motion (or tendency toward motion) at a contact point, and are conventionally modeled via the **Coulomb friction model**:

$$|F_{friction}| \leq \mu N$$

Where $N$ is the normal (contact) force magnitude and $\mu$ is the coefficient of friction (distinct static $\mu_s$ and kinetic $\mu_k$ coefficients are commonly used, with $\mu_s \geq \mu_k$ reflecting the empirical observation that overcoming static friction typically requires more force than sustaining sliding motion).

```mermaid
flowchart TD
    A["Contact Detected"] --> B["Compute Normal Force N (prevents interpenetration)"]
    B --> C{"Relative tangential velocity present?"}
    C -->|No, static| D["Static friction: opposes applied tangential force, up to mu_s * N"]
    C -->|Yes, sliding| E["Kinetic friction: opposes sliding direction, magnitude mu_k * N"]
```

**Key Points**

- The Coulomb model is a simplification; real friction phenomena include effects such as stick-slip transitions and velocity-dependent friction coefficients that the basic Coulomb model does not capture, and simulation engines vary in how closely they approximate these secondary effects. [Inference: the practical significance of these secondary effects depends on the specific application's sensitivity to friction fidelity, such as precision grasping versus general locomotion]
- Friction coefficients are configured per material pair (not per single material) in most physics engines, since friction is fundamentally an interaction property between two contacting surfaces rather than a property of either surface in isolation.

**Related Topics**

- Impulse-based collision and contact resolution algorithms
- Coulomb friction implementation details and stick-slip modeling
- Composite Rigid Body Algorithm for inertia computation in articulated systems
- Parallel and perpendicular axis theorems in depth
- Actuator modeling: motor torque-speed curves and gear reduction
- Center of mass and inertia estimation from CAD/mesh geometry