## Discrete versus Continuous Collision Detection


### The Core Problem: Sampling Motion at Discrete Timesteps

Physics engines advance simulation state in discrete timesteps, computing a body's position at time $t$ and again at time $t + \Delta t$, without directly examining what occurred *between* those two instants. This creates an inherent risk: if a body moves fast enough, or the intervening geometry is thin enough, the body's position at $t$ and its position at $t+\Delta t$ may both be entirely clear of an obstacle, even though the body's continuous path *between* those two samples passed straight through it. This failure mode is commonly called the **tunneling problem**, and it is the central motivation for distinguishing discrete from continuous collision detection approaches.

### Discrete Collision Detection (DCD)

**Discrete Collision Detection** checks for intersection or overlap between bodies' geometry only at the exact timestep boundaries — evaluating whether any bodies overlap at time $t$, then again at time $t+\Delta t$, with no explicit consideration of the path taken between them.

```mermaid
flowchart LR
    A["Body position at time t (no overlap)"] --> B["Body moves during interval dt"]
    B --> C["Body position at time t+dt (no overlap)"]
    C -.->|"Fast-moving body may have passed straight through a thin obstacle mid-interval, undetected"| D["Tunneling: collision missed entirely"]
```

**Key Points**

- DCD is computationally cheaper than continuous methods, since it requires only a single geometric overlap test per pair of bodies per timestep, rather than any form of swept or interval-based computation across the timestep.
- Tunneling risk under DCD increases with higher relative velocity between bodies, smaller timesteps notwithstanding — a sufficiently fast projectile can tunnel through a sufficiently thin wall even at reasonably small timestep sizes, since the ratio of velocity to timestep to obstacle thickness is what determines whether tunneling occurs, not any one of those factors alone.
- Most general-purpose physics engines default to discrete collision detection for the majority of bodies in a scene, reserving continuous methods selectively for fast-moving or thin objects specifically at risk of tunneling, since applying continuous detection universally would impose unnecessary computational cost on the many bodies in a typical scene that move slowly enough for DCD to be entirely adequate. [Inference: the specific selective-application strategy and its exact criteria are engine-specific implementation choices rather than a universal standard]

### Continuous Collision Detection (CCD)

**Continuous Collision Detection** (also called swept collision detection) explicitly accounts for a body's motion *across* the timestep interval, computing whether a collision occurs at any point during $[t, t+\Delta t]$, not merely at the interval's endpoints.

**Key Points**

- The most common CCD technique is **conservative advancement** or **time-of-impact (TOI) computation**: rather than testing only the start and end positions, the algorithm computes the earliest time within the interval at which two bodies' geometries first come into contact, then advances the simulation only up to that time-of-impact point before resolving the collision — preventing any interpenetration or tunneling within the step.
- A simpler, less general CCD approximation is **swept volume** testing: constructing a bounding shape that encloses the entire path a body's geometry sweeps through during the timestep (e.g., a capsule connecting a sphere's start and end positions), then testing this swept volume against other geometry for overlap — computationally cheaper than full time-of-impact computation, but can produce false positives (an obstacle overlapping the swept volume without the body's actual continuous path ever intersecting it), requiring downstream logic to filter such cases. [Inference: the specific false-positive rate depends on geometry shapes and relative motion, and the practical significance of this imprecision varies by application]
- CCD is substantially more computationally expensive per collision check than DCD, since it must solve for a time-of-impact value (often iteratively) or construct and test more complex swept geometry, rather than a single static overlap test — this cost is the primary reason CCD is not applied universally by default in most engines.

### Comparative Summary

| Aspect | Discrete Collision Detection | Continuous Collision Detection |
| --- | --- | --- |
| What is tested | Overlap at timestep endpoints only | Overlap across the entire timestep interval |
| Tunneling risk | Present for fast-moving or thin objects | Eliminated (or substantially reduced) by design |
| Computational cost | Low (single overlap test per pair) | Higher (time-of-impact solving or swept-volume construction) |
| Typical default use | Most bodies in a scene | Selectively applied to fast/thin/critical objects |
| Common techniques | Bounding volume hierarchies, GJK/SAT overlap tests | Conservative advancement, swept volumes, time-of-impact solvers |

### When Tunneling Becomes a Practical Concern

**Example**

A simulated projectile (e.g., a small fast-moving object in a ballistics or high-speed manipulation scenario) traveling at high velocity relative to a thin target wall represents a canonical tunneling risk case: at a typical simulation timestep, the projectile's discrete start and end positions for that step may lie entirely on opposite sides of the wall, with the wall's thickness smaller than the distance the projectile travels in a single timestep — under pure DCD, this collision would be missed entirely, and the projectile would appear to pass through solid geometry. Enabling CCD specifically for this fast-moving body (while leaving slower-moving scene objects on standard DCD) resolves the issue without imposing continuous-detection overhead on the entire scene.

**Key Points**

- A useful practical heuristic for tunneling risk is comparing a body's per-timestep displacement to its own characteristic size (or the thickness of nearby thin geometry): when displacement per step approaches or exceeds the smallest relevant dimension of the body or obstacle, tunneling risk becomes significant and CCD (or a smaller timestep) should be considered. [Inference: this is a general heuristic rather than a precise universal formula, since exact tunneling conditions depend on the specific geometry and collision detection tolerances of the engine in question]
- Robotics simulation scenarios where CCD is particularly relevant include fast-moving end-effectors during high-speed pick-and-place operations, thin-walled or paper-thin collision geometry (packaging, thin structural elements), and any scenario involving projectiles or ballistic motion — by contrast, typical slow-moving mobile robot navigation or quasi-static manipulation tasks are generally adequately served by discrete detection alone. [Inference: these are general tendencies based on relative velocity and geometry scale, not a definitive list, and specific scenarios should be evaluated against the heuristic above]

### Alternatives and Mitigations Short of Full CCD

**Key Points**

- **Reducing the timestep** for the entire simulation is the simplest mitigation for tunneling, since smaller $\Delta t$ directly reduces per-step displacement — but this increases overall computational cost proportionally across the *entire* simulation, making it a blunter and often less efficient tool than selectively applying CCD only to at-risk bodies.
- **Thickening thin collision geometry** artificially (giving a thin wall a small amount of extra collision-geometry thickness beyond its visual representation) is a common practical workaround that avoids CCD's computational cost entirely, at the expense of a small, usually visually imperceptible inaccuracy in collision geometry — a common pattern in real-time engines prioritizing performance over exact geometric fidelity for thin static obstacles.
- **Speculative contacts** (used by some engines, e.g., Bullet's speculative contact margin) predict likely contacts slightly ahead of the current timestep based on current velocity, applying a preemptive contact response before full interpenetration occurs — a middle-ground approach that reduces tunneling risk with lower overhead than full time-of-impact CCD, at some cost in exactness compared to true continuous detection. [Unverified: exact current implementation details and terminology for this technique should be confirmed against the specific target engine's current documentation, since implementations and naming vary across engines and versions]

**Conclusion**

Discrete collision detection is the computationally efficient default suitable for the majority of objects and scenarios in a robotics simulation, but it carries an inherent tunneling risk for fast-moving or thin-geometry cases that continuous collision detection is specifically designed to eliminate at a meaningfully higher computational cost. Practical simulation pipelines typically apply CCD selectively — to the specific bodies at genuine tunneling risk — rather than uniformly, balancing numerical correctness against real-time performance constraints.

**Related Topics**

- Broad-phase and narrow-phase collision detection algorithms
- Time-of-impact (TOI) solvers and conservative advancement
- Bounding volume hierarchies (BVH) and spatial partitioning
- Fixed timestep selection and numerical stability tradeoffs
- Speculative contact margins and predictive collision response
- GJK and SAT algorithms for convex shape overlap testing