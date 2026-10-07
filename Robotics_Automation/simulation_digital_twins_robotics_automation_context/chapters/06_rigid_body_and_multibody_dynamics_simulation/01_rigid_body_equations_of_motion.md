## Rigid Body Equations of Motion


### The Complete State Description of a Rigid Body

A rigid body's full dynamic state at any instant consists of six independent quantities describing position/orientation and their rates of change: position $\vec{x} \in \mathbb{R}^3$, orientation (as a rotation matrix $R \in SO(3)$ or unit quaternion $q$), linear velocity $\vec{v}$, and angular velocity $\vec{\omega}$. The rigid body equations of motion describe how this complete state evolves forward in time under applied forces and torques, synthesizing the translational dynamics (Newton's second law) and rotational dynamics (Euler's rotation equation) introduced separately under Newtonian mechanics into the coupled system a physics engine must actually integrate at every timestep.

### The Full Coupled System

The complete rigid body equations of motion, expressed as a first-order system suitable for numerical integration, consist of four coupled differential equations:

$$\dot{\vec{x}} = \vec{v}$$



$$\dot{\vec{v}} = \frac{1}{m}\vec{F}_{ext}$$



$$\dot{R} = [\vec{\omega}]_\times R \quad \text{(or equivalently } \dot{q} = \tfrac{1}{2}\omega_q \otimes q \text{ for quaternions)}$$



$$I\dot{\vec{\omega}} = \vec{\tau}_{ext} - \vec{\omega} \times (I\vec{\omega})$$

**Key Points**

- The first two equations (translational) are decoupled from orientation entirely — center-of-mass motion depends only on net external force and total mass, exactly as for a point mass, as established under kinematics of particles and rigid bodies.
- The last two equations (rotational) are coupled to each other but not to position or linear velocity for a free rigid body with no orientation-dependent forces — however, in practice, applied forces (contact forces at specific points, aerodynamic drag) frequently *do* depend on orientation and position, reintroducing coupling between all four equations through the force and torque terms themselves rather than through the equations' own structure.
- The rotational equation's right-hand side gyroscopic term $\vec{\omega} \times (I\vec{\omega})$ is precisely the source of the non-intuitive torque-free rotational behavior (including the tennis racket theorem) discussed under Newtonian mechanics and rigid body motion — this term is what makes rotational dynamics qualitatively more complex to integrate than translational dynamics, since it introduces a nonlinear coupling between angular velocity components even in the complete absence of external torque.

### State Representation Choices and Their Integration Implications

```mermaid
flowchart TD
    A["Rigid Body State"] --> B["Position x (R3)"]
    A --> C["Orientation (SO(3))"]
    A --> D["Linear velocity v (R3)"]
    A --> E["Angular velocity omega (R3)"]
    C --> F["Rotation Matrix (9 params, 6 constraints)"]
    C --> G["Unit Quaternion (4 params, 1 constraint)"]
    C --> H["Euler Angles (3 params, gimbal lock risk)"]
```

**Key Points**

- Unit quaternions are the dominant orientation representation for numerical integration in practice (as introduced under kinematics), since they avoid gimbal lock and their integration update ($\dot{q} = \tfrac{1}{2}\omega_q \otimes q$) is computationally cheap — but this integration step, performed via standard numerical schemes, gradually drifts the quaternion away from strict unit norm due to accumulated floating-point error, requiring periodic re-normalization ($q \leftarrow q/|q|$) as a standard, necessary correction step in any practical rigid body integrator.
- Rotation matrices, if used directly for integration, suffer an analogous drift away from orthogonality (the constraint $R^TR = I$ defining a valid rotation matrix), requiring periodic re-orthogonalization (for example, via Gram-Schmidt or a polar decomposition) — this is a direct structural consequence of $SO(3)$'s curved, non-Euclidean manifold structure (as established under kinematics), meaning any minimal-coordinate or matrix numerical integration scheme applied naively will eventually drift off the manifold and requires an explicit projection step back onto it.
- Angular velocity itself is typically expressed in one of two reference frames — the **world (inertial) frame** or the **body-fixed frame** — and the choice affects the specific form of the inertia tensor used: expressing the equation in the body frame keeps the inertia tensor $I$ constant (since it is defined relative to the body's own principal axes), while expressing it in the world frame requires the time-varying, rotated inertia tensor $R I_{body} R^T$ — the body-frame formulation is generally preferred computationally for exactly this reason, avoiding the need to recompute a rotated inertia tensor at every timestep.

### Deriving the Rigid Body Equations from Newton-Euler Principles

The rigid body equations of motion are frequently termed the **Newton-Euler equations**, reflecting their direct derivation from combining Newton's second law (translational) with Euler's rotation equation (rotational), as opposed to being derived via the Lagrangian route covered under Lagrangian and Hamiltonian formulations — both derivations produce equivalent physical predictions, but the Newton-Euler formulation is generally the more direct and computationally convenient route for a single free (or externally forced) rigid body, since it works directly with physically intuitive force and torque quantities rather than requiring a scalar energy function and its derivatives.

**Key Points**

- For a single, unconstrained rigid body (no joints connecting it to other bodies), the Newton-Euler formulation above is both necessary and sufficient — no additional constraint-handling machinery is required, and this exact system is what a physics engine integrates for any freely-moving body (a thrown object, a satellite, an unconstrained falling rigid body) between contact events.
- For articulated multi-body systems (robot arms, legged robots), the same Newton-Euler equations apply to *each individual link*, but must be combined with explicit joint constraint equations (as covered under constraint solvers) or reformulated in generalized coordinates (as covered under Lagrangian mechanics and forward/inverse dynamics) to correctly account for the forces and torques transmitted between connected links — this is precisely the distinction between maximal-coordinate and generalized-coordinate multi-body simulation approaches introduced under kinematics and revisited across physics engine comparisons.

### Numerical Integration of the Rigid Body System

**Example**

Applying semi-implicit Euler integration (as covered under time-stepping schemes) to the full rigid body system for one timestep $\Delta t$: first compute net force $\vec{F}_{ext}$ and torque $\vec{\tau}_{ext}$ from all applied forces (gravity, contact, actuator, constraint forces resolved by the constraint solver); update linear velocity $\vec{v}_{t+1} = \vec{v}_t + (\vec{F}_{ext}/m)\Delta t$ and angular velocity $\vec{\omega}_{t+1} = \vec{\omega}_t + I^{-1}(\vec{\tau}_{ext} - \vec{\omega}_t \times (I\vec{\omega}_t))\Delta t$ (using the current, pre-update angular velocity in the gyroscopic term, a common simplification); then update position $\vec{x}_{t+1} = \vec{x}_t + \vec{v}_{t+1}\Delta t$ and orientation via the quaternion derivative using the newly updated $\vec{\omega}_{t+1}$, followed by re-normalizing the resulting quaternion. This sequence — force accumulation, velocity update, position/orientation update, re-normalization — is the standard per-body integration pattern underlying most real-time rigid body physics engines. [Inference: the precise handling of the gyroscopic term (whether it uses the pre- or post-update angular velocity, or a more sophisticated implicit treatment) varies by engine implementation and affects numerical stability for high angular velocities, but the overall structural pattern described here is broadly representative]

**Key Points**

- The gyroscopic term's explicit (using old $\vec{\omega}$) versus implicit (solving for new $\vec{\omega}$ self-consistently) treatment affects numerical stability specifically for rapidly rotating or highly asymmetric bodies (per the tennis racket theorem's instability implications) — an explicit treatment is cheaper per step but can become unstable at high angular velocities or with highly aspherical inertia tensors, motivating more sophisticated implicit or semi-implicit treatments of just this rotational term in some engines. [Inference: the specific stability threshold and whether a given engine uses explicit or implicit treatment of this term is implementation-specific]
- Mass and inertia tensor properties (as covered under forces, torques, and moments of inertia) enter this system as fixed per-body parameters — $m$ and $I$ (in the body frame) — that must be correctly specified (whether via analytical formulas for standard primitives, or computed from mesh geometry) for the equations of motion to produce physically meaningful results, directly connecting this topic back to the material property and inertia computation foundations established earlier in this course.

### Center of Mass Offset and Reference Point Considerations

**Key Points**

- The equations above are conventionally formulated with the reference point at the body's **center of mass**, which is the specific choice that decouples the translational equation from any rotational coupling term — formulating the same equations about a different reference point (an arbitrary fixed point, or a joint location rather than the center of mass) introduces additional cross-coupling terms between translational and rotational motion, which is precisely why simulation engines and description formats (URDF's `<inertial>` origin, for instance) specifically require or strongly encourage specifying inertial properties relative to the center of mass.
- When forces are applied at a point other than the center of mass (a contact point, an off-center thrust, a grasping force), the standard practice is to explicitly compute the equivalent net force at the center of mass plus the corresponding torque about the center of mass (via $\vec{\tau} = \vec{r} \times \vec{F}$, as covered under forces and torques) before substituting into the equations of motion above — this decomposition step is what allows the center-of-mass-referenced equations to correctly account for forces applied anywhere on the body's surface or structure.

**Related Topics**

- Newtonian mechanics and rigid body motion
- Forward and inverse dynamics for articulated systems
- Time-stepping schemes and simulation stability
- Constraint solvers and iterative methods
- Quaternion normalization and orientation drift correction
- Forces, torques, and moments of inertia