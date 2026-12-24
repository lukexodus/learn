## Newtonian Mechanics and Rigid Body Motion


### Foundational Laws

Newtonian mechanics models physical systems as point masses or rigid bodies obeying three axiomatic laws, forming the basis for the vast majority of real-time physics engines used in robotics simulation.

**Newton's First Law (Inertia)**: A body remains at rest or in uniform motion in a straight line unless acted upon by a net external force. This defines an inertial reference frame — one in which no fictitious forces are needed to explain observed motion.

**Newton's Second Law**: The net force on a body equals the rate of change of its momentum:

$$\vec{F} = \frac{d\vec{p}}{dt} = \frac{d(m\vec{v})}{dt}$$

For constant mass, this reduces to the familiar form:

$$\vec{F} = m\vec{a}$$

**Newton's Third Law**: For every action force exerted by body A on body B, an equal and opposite reaction force is exerted by body B on body A. This law underlies contact and collision resolution in physics engines, since it guarantees that impulses computed at a contact point are equal and opposite for the two colliding bodies.

### Point Mass vs. Rigid Body

A **point mass** (particle) has position but no orientation or spatial extent — all forces act through a single point, and rotational effects do not exist. A **rigid body** has finite spatial extent and a fixed, undeformable shape, meaning the distance between any two points within the body remains constant over time. Rigid bodies possess both translational and rotational degrees of freedom, requiring six coordinates in three dimensions to fully specify their state: three for position and three for orientation.

**Key Points**

- Simulating a rigid body strictly as a system of point masses connected by infinitely stiff constraints is theoretically possible but computationally impractical for real-time use; physics engines instead track aggregate quantities (mass, center of mass, inertia tensor) that summarize the body's mass distribution.
- The rigid body assumption breaks down for soft bodies, cloth, and deformable materials, which require separate simulation techniques (mass-spring systems, finite element methods) outside the scope of pure rigid body dynamics.

### Translational Dynamics

Translational motion of a rigid body's center of mass follows the same laws as a point mass, with total mass $m$ and the sum of all external forces $\vec{F}_{ext}$:

$$\vec{a}_{cm} = \frac{\vec{F}_{ext}}{m}$$

Numerical integration of this relationship over discrete timesteps $\Delta t$ is how physics engines advance simulation state. The simplest scheme, **explicit (semi-implicit) Euler integration**, updates velocity then position:

$$\vec{v}_{t+1} = \vec{v}_t + \vec{a}_t \Delta t$$



$$\vec{x}_{t+1} = \vec{x}_t + \vec{v}_{t+1} \Delta t$$

**Key Points**

- Semi-implicit Euler (using the *updated* velocity to advance position) is numerically more stable than fully explicit Euler (using the old velocity), and is the most common integration scheme in real-time engines due to its low computational cost and acceptable stability for typical timestep sizes.
- Smaller timesteps improve numerical accuracy and stability at the cost of computational throughput, creating a direct tradeoff between simulation fidelity and real-time performance. [Inference: the specific timestep threshold for stability is system-dependent, governed by stiffness of constraints and contact forces present]

### Rotational Dynamics

Rotational motion is governed by the rotational analog of Newton's Second Law, relating net torque $\vec{\tau}$ to the rate of change of angular momentum $\vec{L}$:

$$\vec{\tau} = \frac{d\vec{L}}{dt}$$

For a rigid body, angular momentum relates to angular velocity $\vec{\omega}$ through the **inertia tensor** $I$, a 3×3 symmetric matrix describing how mass is distributed relative to the rotation axes:

$$\vec{L} = I\vec{\omega}$$

Unlike scalar mass in translational dynamics, the inertia tensor's dependence on orientation makes rotational dynamics substantially more complex: as a body rotates, its inertia tensor expressed in world coordinates changes, even though the tensor expressed in the body's own local frame remains constant.

**Key Points**

- The inertia tensor is typically diagonalized into three **principal moments of inertia** along the body's **principal axes**, chosen so that off-diagonal products of inertia vanish — simplifying computation by allowing the tensor to be represented as three scalars in the body frame rather than a full matrix.
- Torque-free rotation of an asymmetric rigid body (unequal principal moments) produces non-intuitive motion, including the **tennis racket theorem** (intermediate axis theorem): rotation about the intermediate principal axis is unstable and tends to tumble, while rotation about the largest or smallest principal axis is stable. [Inference: this effect is a well-documented consequence of the equations but its practical relevance is specific to free-rotation scenarios without external torques, uncommon in typical ground-based robotics]
- Orientation is commonly represented using **quaternions** rather than Euler angles in simulation engines, since quaternions avoid gimbal lock (loss of a rotational degree of freedom at certain orientations) and compose more numerically stably under repeated integration.

### Equations of Motion Summary

| Quantity | Translational | Rotational |
| --- | --- | --- |
| Position/Orientation | $\vec{x}$ | Quaternion $q$ or rotation matrix $R$ |
| Velocity | $\vec{v}$ | Angular velocity $\vec{\omega}$ |
| Inertia | Scalar mass $m$ | Inertia tensor $I$ |
| Momentum | $\vec{p} = m\vec{v}$ | $\vec{L} = I\vec{\omega}$ |
| Force/Torque | $\vec{F}$ | $\vec{\tau}$ |
| Equation of motion | $\vec{F} = m\vec{a}$ | $\vec{\tau} = I\dot{\vec{\omega}} + \vec{\omega} \times (I\vec{\omega})$ |

The rotational equation of motion above is the **Euler rotation equation**, which includes the gyroscopic cross-product term $\vec{\omega} \times (I\vec{\omega})$ accounting for the changing orientation of the inertia tensor in the world frame — this term vanishes only for spherically symmetric bodies (equal principal moments) or when angular velocity is aligned with a principal axis.

### Center of Mass and Composite Bodies

For a rigid body composed of discrete point masses $m_i$ at positions $\vec{r}_i$, the center of mass is:

$$\vec{r}_{cm} = \frac{\sum_i m_i \vec{r}_i}{\sum_i m_i}$$

For continuous mass distributions, the sum becomes a volume integral weighted by density. Robotics simulation frameworks typically require center-of-mass and inertia tensor specification per link (as seen in URDF's `<inertial>` element), either computed automatically from mesh geometry and assumed uniform density, or specified manually for accuracy when mass distribution is non-uniform (e.g., motors concentrated at joint locations).

**Example**

A robot forearm link modeled as a uniform solid cylinder of mass $m$, radius $r$, and length $l$, rotating about its long axis, has a principal moment of inertia $I_{axial} = \frac{1}{2}mr^2$ about that axis, and $I_{perpendicular} = \frac{1}{12}m(3r^2 + l^2)$ about axes perpendicular to it through the center of mass. Simulation engines use such closed-form expressions for standard collision primitives (cylinders, boxes, spheres, capsules) to compute inertia tensors automatically, falling back to numerical mesh-based integration for arbitrary geometry.

### Constraints and Multi-Body Systems

Robotic mechanisms are rarely single free rigid bodies; they are **articulated multi-body systems** connected by joints that restrict relative motion (revolute, prismatic, spherical, etc.). Two dominant simulation approaches exist:

- **Maximal coordinates (Newton-Euler with constraints)**: Each rigid body retains a full six degrees of freedom, and joints are enforced as explicit constraint equations solved alongside the equations of motion (e.g., via Lagrange multipliers or penalty forces). This approach is conceptually simple to extend to arbitrary topologies, including closed loops, but requires constraint-solving overhead each timestep.
- **Reduced/generalized coordinates (Featherstone's Articulated Body Algorithm)**: The system is parametrized directly by joint angles, eliminating constraint violation by construction for tree-structured mechanisms. This is generally more computationally efficient for serial-chain robots (e.g., robotic arms) but requires more specialized algorithms to handle closed kinematic loops.

```mermaid
flowchart TD
    A["Multi-Body System"] --> B["Maximal Coordinates"]
    A --> C["Generalized Coordinates"]
    B --> D["Newton-Euler + Constraint Solver (Lagrange multipliers)"]
    C --> E["Featherstone Articulated Body Algorithm (ABA)"]
    D --> F["Flexible topology, higher per-step cost"]
    E --> G["Efficient for tree-structured chains, complex for closed loops"]
```

**Key Points**

- MuJoCo and most modern robotics-focused engines favor generalized-coordinate formulations for articulated robots due to their efficiency and natural handling of joint limits, while general-purpose game engines (Bullet, PhysX in some modes) more commonly use maximal-coordinate constraint solving for flexibility across arbitrary object interactions. [Inference: this is a general ecosystem tendency rather than a strict rule, since most engines support hybrid or configurable approaches]
- Constraint drift — the gradual numerical violation of joint constraints over many timesteps due to floating-point integration error — is a practical concern in maximal-coordinate solvers, typically mitigated through constraint stabilization techniques (e.g., Baumgarte stabilization) or periodic position correction.

### Energy and Momentum Conservation as Validation Tools

For an isolated system with no external forces or torques and no energy-dissipating contacts, total mechanical energy (kinetic + potential) and total linear and angular momentum are conserved. Simulation engineers frequently use these conservation properties as sanity checks: a rigid body simulation exhibiting spontaneous energy gain (rather than the expected slight dissipation from numerical damping) typically indicates an integration instability or a modeling error, since real dissipative effects (friction, inelastic collisions) should only remove energy, never add it. [Inference: apparent energy gain could also stem from an intentional energy-injecting model such as an actuator, so this diagnostic assumes no active power sources are present in the isolated subsystem being checked]

**Related Topics**

- Lagrangian and Hamiltonian mechanics formulations
- Collision detection and contact resolution (impulse-based methods)
- Featherstone's Articulated Body Algorithm in depth
- Quaternion algebra and rotation representations
- Numerical integration schemes: Verlet, Runge-Kutta, implicit integrators
- Friction models: Coulomb friction, stick-slip dynamics