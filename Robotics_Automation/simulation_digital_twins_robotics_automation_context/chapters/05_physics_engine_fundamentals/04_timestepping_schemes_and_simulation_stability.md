## Time-Stepping Schemes and Simulation Stability


### Numerical Integration as the Foundation of Simulated Time

A physics engine does not solve the continuous differential equations of motion analytically; it approximates their solution by advancing state forward in discrete steps of size $\Delta t$, using a **time-stepping scheme** (numerical integrator) to compute the next state from the current one. The choice of integration scheme directly determines the simulation's accuracy, computational cost, and — critically for real-time robotics simulation — its **numerical stability**: whether small errors introduced at each step remain bounded over time or grow uncontrollably, eventually producing visibly non-physical behavior (exploding velocities, objects flying apart, energy spontaneously appearing in the system).

### Explicit Euler Integration

The simplest integration scheme, **explicit (forward) Euler**, updates position and velocity using values computed at the *start* of the current timestep:

$$\vec{v}_{t+1} = \vec{v}_t + \vec{a}_t \Delta t$$



$$\vec{x}_{t+1} = \vec{x}_t + \vec{v}_t \Delta t$$

**Key Points**

- Explicit Euler is a first-order method (its local truncation error scales with $\Delta t^2$ per step, accumulating to a global error scaling with $\Delta t$), meaning halving the timestep roughly halves the accumulated error over a fixed simulated duration — a relatively coarse accuracy-to-cost tradeoff compared to higher-order methods.
- Explicit Euler is **conditionally stable at best and frequently unstable** for the stiff systems common in physics simulation (systems with strong restoring forces, such as tightly coupled springs or high-stiffness contact models): for a given system's stiffness, there exists a maximum stable timestep beyond which the numerical solution's error grows without bound rather than merely being inaccurate — this is a qualitatively different failure mode from simple imprecision, since the simulation becomes visibly divergent (exploding) rather than just slightly wrong.

### Semi-Implicit (Symplectic) Euler

**Semi-implicit Euler**, the most widely used integration scheme in real-time physics engines, modifies explicit Euler by using the *newly updated* velocity when computing the position update:

$$\vec{v}_{t+1} = \vec{v}_t + \vec{a}_t \Delta t$$



$$\vec{x}_{t+1} = \vec{x}_t + \vec{v}_{t+1} \Delta t$$

This single reordering — updating velocity first, then using that updated velocity for the position update — has a disproportionately large practical benefit relative to its implementation simplicity.

**Key Points**

- Despite remaining a first-order method with the same formal accuracy order as explicit Euler, semi-implicit Euler is **symplectic** — it approximately preserves the geometric (phase-space volume) structure of Hamiltonian dynamics, giving it dramatically better long-term energy behavior: rather than systematically gaining or losing energy over many timesteps (as explicit Euler does for oscillatory systems), semi-implicit Euler's energy error tends to oscillate within a bounded range without long-term drift.
- This favorable stability property, combined with its near-identical computational cost to explicit Euler (essentially free to obtain — no additional force evaluations or matrix solves are required), makes semi-implicit Euler the default or near-default integration scheme in the large majority of real-time physics engines used for robotics and game simulation. [Inference: while extremely widely adopted as a default, the exact default integrator in any specific current engine version should be confirmed against that engine's documentation]

### Implicit (Backward) Euler

**Implicit Euler** computes the update using force/acceleration values evaluated at the *end* of the timestep (the new, not-yet-known state), requiring the solution of an implicit equation (typically via Newton's method or a linear solve) rather than a direct explicit formula:

$$\vec{v}_{t+1} = \vec{v}_t + \vec{a}(\vec{x}_{t+1}, \vec{v}_{t+1}) \Delta t$$

**Key Points**

- Implicit methods are **unconditionally stable** for many common system types (notably linear damped oscillators), meaning the timestep size can be increased without triggering the exploding-solution instability explicit methods exhibit — this stability comes at the cost of solving a (generally nonlinear) system of equations at every timestep, substantially more expensive per step than explicit or semi-implicit methods.
- Implicit methods introduce **numerical damping** — energy is artificially removed from the system at a rate that increases with timestep size, meaning an implicitly-integrated simulation can appear artificially "sluggish" or over-damped at large timesteps even though it will not become numerically unstable, a different tradeoff profile than the "unstable but not falsely damped" character of explicit methods. [Inference: the exact degree of numerical damping is scheme- and timestep-dependent, and some more sophisticated implicit variants are designed to minimize this effect]
- Implicit integration is more commonly employed in scenarios prioritizing stability at large timesteps over strict real-time performance — such as offline or batch simulation, cloth and soft-body simulation (frequently stiff systems where explicit methods would require impractically small timesteps), and some robotics contexts requiring guaranteed stability over raw speed. [Inference: this represents a general tendency in engine design choices rather than a strict rule, since some real-time engines do incorporate implicit or semi-implicit solvers for specific subsystems]

### Higher-Order Methods: Runge-Kutta

**Runge-Kutta methods** (most commonly the fourth-order variant, RK4) achieve higher accuracy per step by evaluating the system's derivatives at multiple intermediate points within each timestep and combining them in a weighted average, rather than using only the derivative at the timestep's start (as in Euler methods).

**Key Points**

- RK4's fourth-order accuracy (global error scaling with $\Delta t^4$) allows substantially larger timesteps for a given accuracy target compared to first-order Euler methods, but each step requires four derivative (force) evaluations rather than one, meaning the per-step cost is higher even though fewer steps may be needed overall for a given accuracy target — the net computational benefit depends on the specific system and desired accuracy. [Inference: whether RK4's larger permissible timestep sufficiently offsets its higher per-step cost to yield a net performance win is system- and accuracy-target-dependent, not universally true]
- RK4 and similar higher-order explicit methods are **not symplectic** and do not inherently solve the stiff-system instability that plagues explicit Euler — they extend the *stable range* of timesteps somewhat compared to Euler methods, but remain conditionally stable rather than unconditionally stable, and can still diverge for sufficiently stiff systems or large timesteps.
- Higher-order methods are comparatively less common as the primary integrator in real-time rigid-body physics engines (where semi-implicit Euler's low cost and adequate stability dominate), but are more frequently used in offline scientific simulation, trajectory optimization, and contexts where high positional accuracy over long integration horizons matters more than per-step computational cost. [Inference: this reflects a general tendency in engine design rather than a strict rule, and specific engines may offer higher-order integrators as configurable options]

### Comparative Summary

| Scheme | Order | Stability | Per-step Cost | Energy Behavior | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Explicit Euler | 1st | Conditionally stable, often poor for stiff systems | Very low | Systematic drift (gain or loss) | Rarely used alone in production engines |
| Semi-implicit (symplectic) Euler | 1st | Conditionally stable, better than explicit for oscillatory systems | Very low | Bounded oscillation, no long-term drift | Dominant default in real-time physics engines |
| Implicit (backward) Euler | 1st | Unconditionally stable (for many systems) | High (requires solving implicit equations) | Artificial damping, increases with timestep | Stiff systems, cloth/soft-body, offline simulation |
| Runge-Kutta (RK4) | 4th | Extended conditional stability, not unconditional | Moderate-high (multiple evaluations per step) | Not symplectic, no long-term energy guarantee | Offline/scientific simulation, trajectory optimization |

### Timestep Selection and the Stability-Performance Tradeoff

```mermaid
flowchart TD
    A["Choose Timestep dt"] --> B{"Too large for chosen integrator/system stiffness?"}
    B -->|Yes| C["Numerical instability: exploding velocities, visible divergence"]
    B -->|No, but still large| D["Reduced accuracy: visible artifacts (tunneling risk, soft joints, energy drift)"]
    B -->|Small enough| E["Stable, sufficiently accurate simulation"]
    E --> F["Increased computational cost (more steps per unit simulated time)"]
```

**Key Points**

- Timestep selection in practice balances several simultaneously relevant concerns: numerical stability of the chosen integrator for the system's stiffness, tunneling risk (as covered under discrete versus continuous collision detection, since faster relative motion per step increases tunneling likelihood), and overall computational budget for real-time performance — a single "correct" timestep does not exist independent of these tradeoffs, only a timestep appropriate for the given system, integrator, and performance requirement combination.
- A common practical pattern in robotics simulation is running the physics/dynamics integration loop at a smaller, fixed timestep (e.g., 1–5ms) than the control loop or rendering update rate (which may run at 20–50ms), performing multiple physics sub-steps per outer control/render step — this decouples the numerical stability requirements of contact and constraint solving from the update rate needs of control logic or visualization. [Inference: specific timestep values are illustrative and vary substantially by application; the decoupling pattern itself is common but not universal]

### Stiffness and Its Practical Implications for Robotics Simulation

**Key Points**

- A system is considered **numerically stiff** when it contains widely varying timescales — for instance, a very stiff contact spring-damper model (as covered under material properties and compliant contact) responds on a much faster timescale than the gross rigid-body motion of the overall scene, and this fast timescale is what constrains the maximum stable explicit timestep, even though the "interesting" motion being simulated (a robot walking, an arm reaching) occurs on a much slower timescale.
- This is precisely why contact stiffness parameters and integrator choice are coupled concerns in practice: increasing contact stiffness for a more "rigid-feeling" simulated contact directly tightens the maximum stable timestep for explicit or semi-implicit integrators, creating a direct engineering tradeoff between contact realism and either computational cost (smaller timestep) or the need to switch to a more expensive, unconditionally stable implicit scheme.

**Conclusion**

The time-stepping scheme is not an interchangeable implementation detail but a foundational design choice shaping a simulation's stability envelope, accuracy, and computational profile. Semi-implicit Euler's favorable balance of low cost and bounded energy behavior explains its dominance in real-time robotics and game physics engines, while implicit and higher-order methods trade increased per-step cost for stability or accuracy properties valuable in stiffer systems or offline/scientific contexts — understanding which tradeoff a given engine has made is essential when diagnosing unexpected instability or artifacts in simulated dynamics.

**Related Topics**

- Symplectic integration and Hamiltonian mechanics connections
- Stiff systems and implicit solver requirements
- Discrete versus continuous collision detection and tunneling risk
- Constraint solvers and their interaction with timestep size
- Sub-stepping strategies for decoupling physics and control/render rates
- Numerical damping and its effect on perceived simulation realism