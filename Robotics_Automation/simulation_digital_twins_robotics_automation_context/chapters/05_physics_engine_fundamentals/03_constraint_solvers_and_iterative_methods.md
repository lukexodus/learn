## Constraint Solvers and Iterative Methods


### The Constraint Satisfaction Problem in Physics Simulation

A physics engine must simultaneously satisfy many restrictions on body motion at every timestep: joints must maintain their prescribed relative motion (a revolute joint's two connected links must stay the specified distance apart despite forces trying to pull them apart), contacts must prevent interpenetration without allowing objects to stick together, and friction must oppose relative sliding within physically plausible bounds. Each of these restrictions can be expressed as a **constraint** — a mathematical condition the system's velocities or accelerations must satisfy — and a **constraint solver** is the algorithm responsible for computing forces or velocity corrections that satisfy all active constraints simultaneously, given that constraints frequently interact (a chain of connected bodies means correcting one joint can disturb another).

### Constraint Types

**Key Points**

- **Equality constraints** (bilateral constraints) restrict motion to an exact condition that must hold precisely — a revolute joint's connected points must remain exactly coincident, for example — and violation in either direction (too close or too far) is equally disallowed.
- **Inequality constraints** (unilateral constraints) restrict motion to one side of a boundary — a non-penetration contact constraint permits any separation distance greater than or equal to zero, but disallows negative separation (interpenetration), while allowing bodies to freely separate without restriction.
- Friction constraints are a special case: they are conditionally active, bounded inequality constraints whose limit depends on the currently computed normal force (the Coulomb friction cone), coupling the friction constraint's very existence and magnitude to the solution of the normal-force constraint at the same contact point — this coupling is a significant source of the numerical complexity in combined contact-and-friction solving.

### Formulating Constraints Mathematically

A constraint is typically expressed as a condition on relative velocity along a constraint direction (a Jacobian-based formulation), of the general form:

$$J\dot{q} + b = 0 \quad \text{(equality)} \qquad \text{or} \qquad J\dot{q} + b \geq 0 \quad \text{(inequality)}$$

Where $J$ is the constraint Jacobian (relating generalized velocities $\dot{q}$ to the constraint's rate of change) and $b$ is a bias term (often used for constraint stabilization, discussed below).

**Key Points**

- This velocity-level formulation is standard in most real-time physics engines because velocity constraints are linear in the unknowns (generalized velocities or impulses), making them tractable for the iterative numerical methods discussed below — formulating constraints at the acceleration or position level introduces additional complications this velocity-based approach avoids.
- Solving for the constraint forces or impulses that satisfy all such conditions simultaneously is fundamentally a **Linear Complementarity Problem (LCP)** for systems including inequality (contact) constraints, since a valid solution must satisfy either the inequality constraint exactly (contact force is zero, bodies are separating) or its complementary condition (bodies are in contact, force is non-negative) — but never a physically invalid combination such as negative contact force or simultaneous penetration and separation.

### Direct vs. Iterative Solution Methods

Solving the full constraint system exactly, as a single linear system (direct methods, such as Gaussian elimination or a full LCP solver like Lemke's algorithm), guarantees an exact solution but scales poorly with the number of constraints — computational cost grows rapidly as more contacts and joints are added, making direct methods impractical for real-time scenes with many simultaneous contacts (common in scenes with granular material, multi-object piles, or many-legged robots).

**Iterative methods** instead approximate the solution through repeated passes (iterations) over the constraint set, refining the solution incrementally each pass until it converges sufficiently close to satisfying all constraints, or until a fixed iteration budget is exhausted — trading exactness for a solution whose cost scales more gracefully with problem size and whose computation can be terminated early (accepting some residual constraint error) when real-time performance requires it.

```mermaid
flowchart TD
    A["Constraint System (joints, contacts, friction)"] --> B{"Solution Method"}
    B -->|"Direct (exact)"| C["Gaussian elimination / full LCP solve"]
    B -->|"Iterative (approximate)"| D["Repeated passes over constraints"]
    C --> E["Exact but computationally expensive at scale"]
    D --> F["Approximate, cost scales better, can terminate early under time budget"]
```

**Key Points**

- Real-time robotics and game physics engines overwhelmingly favor iterative methods specifically because real-time performance requirements make direct methods' poor scaling with constraint count impractical for scenes with more than a small number of simultaneous contacts. [Inference: the precise constraint-count threshold at which direct methods become impractical is hardware- and implementation-dependent rather than a fixed number]
- The tradeoff of iterative methods is that a fixed iteration budget may leave some constraint violation unresolved (visible as slight interpenetration, joint "give," or drift), particularly for large or highly coupled constraint systems — increasing iteration count improves accuracy at proportionally increased computational cost per timestep.

### Sequential Impulse / Projected Gauss-Seidel

The most widely used iterative technique in real-time physics engines is commonly termed **Sequential Impulse solving**, closely related to the numerical **Projected Gauss-Seidel (PGS)** method for solving LCPs. The algorithm processes each constraint one at a time within an iteration, computing and applying the impulse needed to satisfy that single constraint (holding all others fixed at their current values), then moves to the next constraint — repeating this full pass over all constraints multiple times, since satisfying one constraint can disturb others already processed earlier in the same pass.

**Example**

Consider three rigid bodies stacked vertically, each resting on the one below via a contact constraint. In a single Gauss-Seidel pass, the solver might first resolve the contact between the bottom two bodies (computing the impulse needed to prevent penetration there), then move to the contact between the top two bodies — but resolving that second contact can slightly disturb the velocity of the middle body in a way that reintroduces a small violation of the first (already-processed) contact. Multiple iterations of this process progressively reduce the residual violation across all contacts simultaneously, converging toward (though rarely reaching exactly, within a finite iteration budget) a fully consistent solution satisfying every constraint at once.

**Key Points**

- Sequential impulse methods are popular in real-time engines (Box2D, Bullet, and many game physics engines use variants of this approach) because each individual constraint solve step is computationally cheap and the overall method is straightforward to implement and parallelize across constraint types, even though convergence is only approximate within a practical iteration count.
- Convergence quality depends on constraint ordering and problem structure — deeply stacked or highly coupled constraint chains (e.g., a tall stack of boxes, or a robot with many rigidly connected links) generally require more iterations to converge to an acceptably low residual error than loosely coupled, independent contacts, since information about a correction at one end of a chain must propagate through multiple iterations to reach the other end. [Inference: exact iteration requirements for acceptable convergence are scene- and tolerance-dependent rather than governed by a fixed formula]

### Constraint Stabilization: Baumgarte and Post-Stabilization

Because iterative solvers operate on velocity-level constraints and terminate after a finite number of iterations, small position-level constraint errors (joints slightly separating, contacts slightly interpenetrating) tend to accumulate over many timesteps — a phenomenon generally called **constraint drift**. Two common families of technique address this:

- **Baumgarte stabilization**: Introduces a small bias velocity term (the $b$ term in the constraint equation above) proportional to the current position-level constraint error, effectively adding a corrective "push back toward the constraint surface" directly within the velocity-level solve — computationally simple, since it requires no separate solve step, but can introduce additional energy into the system if the bias term is too aggressive, and tuning the bias magnitude involves a tradeoff between correction speed and added artificial energy/instability.
- **Post-stabilization (position correction)**: Performs a separate position-level correction pass after the velocity-level constraint solve, directly adjusting body positions to reduce constraint error without affecting velocities — generally considered a more physically clean solution than Baumgarte's bias-velocity approach, at the cost of an additional solve step each timestep. [Inference: the relative practical superiority of post-stabilization over Baumgarte depends on the specific implementation and tuning of each, and both remain in active use across different engines]

**Key Points**

- Neither stabilization technique addresses the more fundamental accuracy limitation of a finite-iteration solver — both are specifically aimed at preventing long-term drift accumulation rather than improving per-timestep constraint accuracy directly, and a scene fundamentally under-resourced in solver iterations for its complexity will still exhibit visible constraint violation even with stabilization active.

### Warm-Starting

**Warm-starting** is a widely used optimization where the constraint impulses computed and applied in the *previous* timestep are used as the initial guess for the current timestep's iterative solve, rather than starting each solve from zero. Since the solution to a physically continuous system tends to change only gradually between adjacent timesteps under typical conditions, this initial guess is usually already close to the correct solution, allowing the iterative method to converge in fewer iterations than starting from an uninformed initial guess.

**Key Points**

- Warm-starting is standard practice in essentially all modern real-time iterative constraint solvers, since the convergence-speed benefit is substantial and the implementation cost (retaining and reapplying the previous step's impulse values) is comparatively minor. [Inference: while very widely adopted, whether any specific engine implements warm-starting by default should be verified against that engine's documentation if precise behavior matters for a given application]
- Warm-starting is most effective when the constraint set between consecutive timesteps is largely unchanged (the same bodies remain in contact, the same joints remain active) — scenarios with rapidly changing contact sets (objects frequently making and breaking contact, such as granular material or fast-tumbling debris) benefit less, since the previous timestep's impulse values are a less reliable predictor of the current step's solution in such cases. [Inference: the precise degree of benefit reduction depends on how rapidly the contact set actually changes in a given scenario]

### Solver Choice and Engine-Specific Approaches

**Key Points**

- Different physics engines adopt different specific iterative solver formulations beyond basic sequential impulse/PGS: some use variants incorporating block-based or direct sub-solves for tightly coupled groups of constraints (a hybrid approach balancing iterative scalability with improved local accuracy), while others (such as MuJoCo) favor smooth, differentiable formulations of contact resolution that avoid hard complementarity conditions altogether in favor of a continuously differentiable optimization, reflecting a different underlying philosophy about the tradeoff between exact contact behavior and numerical/optimization smoothness. [Unverified: the precise solver architecture and terminology used by any specific current engine version should be confirmed against that engine's own technical documentation, since solver implementations are periodically revised and engine-specific terminology varies]
- Iteration count is typically an exposed, user-tunable parameter in most engines, allowing developers to directly trade off simulation accuracy (fewer visible constraint violations, more stable stacking and joint behavior) against per-timestep computational cost — an important practical tuning parameter when a scene exhibits visible instability, unexpected joint "give," or objects failing to rest stably.

**Conclusion**

Constraint solving is the computational core connecting a physics engine's abstract description of joints, contacts, and friction to the actual forces and velocity corrections applied each timestep. Real-time robotics simulation almost universally relies on iterative methods — most commonly sequential impulse/Projected Gauss-Seidel approaches, augmented with warm-starting for faster convergence and stabilization techniques to control long-term drift — accepting approximate rather than exact constraint satisfaction as the necessary tradeoff for scaling to complex scenes within a real-time computational budget.

**Related Topics**

- Linear Complementarity Problems (LCP) and their formulation for contact
- Baumgarte stabilization versus post-stabilization position correction
- Warm-starting and solver convergence acceleration techniques
- Friction cone constraints and their coupling to normal force solving
- MuJoCo's smooth/differentiable contact formulation as an alternative approach
- Articulated Body Algorithm versus maximal-coordinate constraint solving