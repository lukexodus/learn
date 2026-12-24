## Friction Models: Coulomb, Viscous, and Stiction


### The Role of Friction Models in Simulation

Friction is a tangential resistive force arising at contact interfaces between surfaces in relative motion or tending toward relative motion. Unlike gravitational or elastic forces, friction has no single universally accepted closed-form physical law derived from first principles; instead, simulation and control engineering rely on a family of empirical and semi-empirical models, each capturing different aspects of observed frictional behavior at different levels of fidelity and computational cost. Correct friction model selection matters substantially for robotics simulation, since friction governs grasping stability, locomotion ground contact, joint actuator behavior, and sim-to-real transfer fidelity — an oversimplified friction model can produce simulated behavior that diverges significantly from physical hardware. [Inference: the degree of divergence depends on how friction-sensitive the specific task is, being more pronounced for precision manipulation than for coarse locomotion, for example]

### Coulomb Friction

The **Coulomb friction model** (also called dry friction or kinetic friction) is the most widely used baseline model, asserting that friction force magnitude is proportional to normal force and independent of contact area or sliding speed:

$$F_{friction} = -\mu N \cdot \text{sign}(v_{rel})$$

Where $N$ is the normal contact force, $\mu$ is the coefficient of friction, and $v_{rel}$ is the relative sliding velocity between the two surfaces at the contact point.

**Key Points**

- The model distinguishes between **static friction** ($\mu_s$), which resists the *onset* of relative motion up to a maximum threshold force, and **kinetic friction** ($\mu_k$), which opposes motion once sliding has begun. Empirically, $\mu_s \geq \mu_k$ in most material pairs, meaning more force is generally required to initiate sliding than to sustain it.
- The discontinuity at $v_{rel} = 0$ (the `sign` function is undefined exactly at zero velocity) is a significant numerical challenge: naive implementation can cause simulation instability or infinite-frequency chattering as the solver oscillates around the zero-velocity point, since the friction force direction flips instantaneously.
- Coulomb friction is **velocity-independent** in magnitude — this is a simplifying assumption; real sliding friction typically shows some velocity dependence, which the Coulomb model omits by design in favor of tractability.

### Viscous Friction

**Viscous friction** models resistance proportional to relative velocity, characteristic of friction dominated by a lubricating fluid layer between surfaces (e.g., lubricated bearings, fluid damping):

$$F_{friction} = -b \cdot v_{rel}$$

Where $b$ is the viscous friction (damping) coefficient.

**Key Points**

- Unlike Coulomb friction, viscous friction is a continuous, smooth function of velocity, passing through zero at zero relative velocity — this makes it numerically well-behaved and easy to integrate, without the discontinuity issues Coulomb friction introduces.
- Viscous friction alone does not capture the phenomenon of static friction (resistance to motion onset from rest), since it produces zero resistive force at exactly zero velocity — a body at rest under viscous friction alone experiences no friction force at all, which is physically inaccurate for dry contact interfaces.
- Viscous damping terms are commonly included in actuator/joint models (representing bearing friction, motor winding losses) even when Coulomb friction is the dominant term for the associated ground-contact or gripping surface, since these are physically distinct friction sources within the same mechanical system.

### Combined Coulomb-Viscous Model

Many practical friction models combine both terms to capture a more complete velocity-dependent friction profile:

$$F_{friction} = -\left(\mu_k N \cdot \text{sign}(v_{rel}) + b \cdot v_{rel}\right)$$

This produces a friction-force-versus-velocity curve with a step discontinuity at zero velocity (from the Coulomb term) followed by a linearly increasing resistive force as velocity increases (from the viscous term) — a common simplified model for motor and joint friction in robot actuator dynamics.

```mermaid
graph LR
    A["Relative Velocity v_rel"] --> B{"v_rel = 0?"}
    B -->|Yes, at rest| C["Static friction regime: resists motion onset up to mu_s * N"]
    B -->|No, sliding| D["Kinetic + Viscous: F = mu_k*N*sign(v) + b*v"]
    C -->|Applied force exceeds mu_s*N| D
```

### Stiction (Static Friction) and the Stribeck Effect

**Stiction** (a portmanteau of "static friction") refers specifically to the resistive force preventing motion onset from a resting state, and the associated phenomenon where friction force required to *initiate* motion often exceeds the force required to *sustain* it once moving. This produces characteristic "sticky," jerky motion in mechanical systems when a body alternates between sticking (at rest, held by static friction) and slipping (once applied force exceeds the static threshold) — known as **stick-slip behavior**.

The **Stribeck effect** is a more detailed empirical refinement observed in lubricated contacts, describing a friction-velocity curve that does not simply jump from static to kinetic friction, but instead shows friction force *decreasing* as sliding velocity increases from zero through a low-velocity regime (the Stribeck region), before viscous effects dominate and friction increases again at higher velocities:

$$F_{friction}(v_{rel}) = \left[\mu_k N + (\mu_s N - \mu_k N)e^{-|v_{rel}/v_s|^\delta}\right]\text{sign}(v_{rel}) + b \cdot v_{rel}$$

Where $v_s$ is the **Stribeck velocity** (characteristic velocity scale of the transition) and $\delta$ is an empirical shape parameter.

**Key Points**

- The Stribeck curve's characteristic shape — friction decreasing then increasing with velocity — explains why stick-slip oscillation occurs in many mechanical systems: a region of *negative* effective damping (friction decreasing as velocity increases) exists at low sliding speeds, which can destabilize otherwise well-damped motion and produce self-sustained oscillation, familiar as noises like a squeaking door hinge or chalk squeal.
- This model requires several empirically fitted parameters ($\mu_s$, $\mu_k$, $v_s$, $\delta$, $b$) rather than the single coefficient of basic Coulomb friction, trading model simplicity for improved fidelity to observed low-velocity friction behavior. [Inference: whether this added fidelity is worth the parameter-fitting effort depends on whether the target application is sensitive to low-velocity stick-slip dynamics, such as precision positioning stages, versus applications where this regime is negligible]

### Numerical Handling of Friction Discontinuities in Simulation

Because the Coulomb and stiction friction models are discontinuous or near-discontinuous functions of velocity, real-time physics engines employ several practical strategies to avoid numerical instability:

- **Regularized (smoothed) friction models**: Replace the discontinuous `sign` function with a continuous approximation (e.g., $\tanh(v_{rel}/\epsilon)$ for small $\epsilon$), trading a small amount of physical accuracy near zero velocity for substantially improved numerical stability and integration step-size tolerance.
- **Linear Complementarity Problem (LCP) formulations**: Frame friction (and normal contact) as a complementarity condition solved simultaneously with the rest of the constraint system at each timestep, a common approach in engines such as Bullet and ODE, correctly handling the static/kinetic transition without ad-hoc smoothing at the cost of solving a more complex numerical problem each step.
- **Friction cone approximation**: In 3D, the true friction constraint (resultant tangential force within a circular cone of half-angle $\arctan\mu$ around the normal direction) is frequently approximated by a **polygonal (pyramidal) friction cone** for computational efficiency, trading a small amount of directional accuracy for a linear (rather than nonlinear/conic) constraint formulation solvable by faster linear solvers.

**Key Points**

- The choice between these numerical strategies is typically embedded in the simulation engine itself rather than user-configurable at a physical-parameter level, though the engine's approach materially affects how accurately stick-slip and low-velocity friction phenomena are reproduced. [Inference: the exact tradeoffs and configurability vary by specific engine and version, so consulting the target engine's documentation is necessary for precise behavior]
- MuJoCo's contact model, for instance, uses a smooth, regularized formulation by design as part of its broader emphasis on differentiable, numerically stable contact dynamics — a deliberate design choice distinguishing it from LCP-based engines. [Unverified: exact implementation details of any specific engine's current contact solver should be checked against that engine's current documentation, since solver implementations are periodically revised]

### Practical Implications for Robotics Simulation

**Example**

A simulated robotic gripper attempting to hold a small object relies heavily on accurate static friction (stiction) modeling: if the simulation's friction model transitions too abruptly or with an unrealistically low static-to-kinetic friction ratio, the object may appear to slip prematurely under grasping forces that would hold it securely in the corresponding physical setup — directly undermining the validity of grasp-planning or manipulation policies trained or tested in that simulation. Conversely, a legged robot's foot-ground contact primarily concerns kinetic sliding friction during slip recovery and the transition between stance and swing phases, where Stribeck-region low-velocity effects are comparatively less critical to overall gait stability. [Inference: the relative importance of each friction regime is task- and contact-scenario-specific, and both examples represent general tendencies rather than universal rules]

**Conclusion**

No single friction model is universally correct for simulation purposes: Coulomb friction offers computational simplicity at the cost of a velocity discontinuity, viscous friction offers numerical smoothness but cannot represent static friction, and Stribeck-augmented models capture richer low-velocity stick-slip behavior at the cost of additional empirical parameters and computational complexity. Selecting an appropriate model — and understanding the numerical strategy the target simulation engine uses to implement it — is a necessary step in ensuring simulated contact and manipulation behavior meaningfully approximates physical reality for the task at hand.

**Related Topics**

- Linear Complementarity Problem (LCP) formulations for contact and friction
- Friction cone and polygonal approximation in constraint solvers
- Stick-slip dynamics and self-excited vibration
- Grasp stability analysis and friction cone-based grasp planning
- Actuator and joint friction identification/calibration
- Sim-to-real transfer and domain randomization of friction parameters