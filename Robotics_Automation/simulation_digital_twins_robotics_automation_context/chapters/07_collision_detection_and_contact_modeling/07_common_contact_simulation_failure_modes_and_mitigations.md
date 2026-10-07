## Common Contact Simulation Failure Modes and Mitigations


### Overview

Contact simulation is one of the most failure-prone subsystems in rigid-body and robotics physics simulation because it sits at the intersection of discrete-time integration, discontinuous forces (contacts switch on/off), and iterative numerical solvers that trade exactness for real-time performance. This item surveys the recurring, well-documented failure modes across broad-phase, narrow-phase, contact generation, and solving stages, alongside the standard mitigations used in production physics engines (Bullet, PhysX, MuJoCo, Rapier) and robotics simulators.

### Key Points

- Most contact simulation failures fall into a few root-cause categories: **discrete time-stepping gaps** (tunneling), **solver non-convergence/instability** (jitter, explosion), **numerical drift** (sinking, energy gain), and **geometric degeneracy** (ill-conditioned contact normals).
- Nearly every mitigation trades one resource for another: smaller time steps cost more compute, more solver iterations cost more compute, softer contacts cost accuracy, tighter tolerances cost stability margin — there is no universally "correct" fixed setting, only workload-appropriate tuning.
- Failure modes compound: e.g., tunneling through a thin wall can trigger a subsequent deep-penetration event that itself causes solver instability, so root-causing a visible failure (an object "exploding") often requires checking upstream stages (was the deep penetration itself caused by tunneling?).

### Tunneling (Missed Collisions)

**Symptom**: a fast-moving or thin object passes through another object entirely between simulation steps, with no collision ever detected.

**Root cause**: discrete-time simulation checks collision at discrete states $q_t, q_{t+1}$; if the object's swept path between them never overlaps at either sampled instant despite crossing through the obstacle in between, no collision is registered. This is most severe for high-velocity objects (bullets, fast-spinning wheels) and thin obstacles (walls, thin sheets) where the swept distance per step exceeds the obstacle's thickness.

$$\text{tunneling risk} \propto \frac{v \cdot \Delta t}{\text{obstacle thickness}}$$

**Mitigations**:

- **Continuous Collision Detection (CCD)**: conservative advancement or swept-shape queries compute the time of impact (TOI) within a step rather than only checking step-boundary states, then clamp the step to that TOI. Most production engines apply CCD selectively (only to designated "fast" objects) since it's substantially more expensive than discrete checking.
- **Sub-stepping**: reduce the effective $\Delta t$ for fast-moving bodies specifically, either globally (expensive) or adaptively (sub-step only when velocity exceeds a threshold relative to object/obstacle size).
- **Speculative contacts**: predict likely contacts slightly ahead of actual penetration using projected trajectories, generating contact constraints before deep penetration occurs — used in some modern solvers (e.g., Box2D's speculative margin, PhysX's contact offset) as a cheaper alternative to full CCD for moderate-speed cases.
- **Minimum obstacle thickness / velocity clamping**: as a blunt practical fallback, capping maximum per-step object velocity or enforcing a minimum wall thickness relative to expected velocities in the scene design itself.

```mermaid
flowchart TD
    A["Fast-moving thin object, large per-step displacement"] --> B{"Discrete check at step boundaries only?"}
    B -- Yes --> C["Object may pass through obstacle undetected: TUNNELING"]
    B -- No, CCD enabled --> D["Compute time-of-impact within step (conservative advancement)"]
    D --> E["Clamp integration to TOI, resolve contact at correct sub-step time"]
    C --> F["Mitigation: sub-stepping, speculative contacts, or velocity/geometry constraints"]
```

### Jitter (Micro-Bouncing / Vibration at Rest)

**Symptom**: an object that should be perfectly at rest (e.g., a box on a floor) visibly vibrates, buzzes, or slowly oscillates instead of settling.

**Root causes** (often compounding):

- Restitution being applied to negligible numerical noise in closing velocity (addressed by the restitution velocity threshold discussed under friction/restitution modeling).
- Baumgarte position-correction bias injecting a small real velocity every step to fix penetration, which itself becomes a new (tiny) closing velocity next step, creating a feedback oscillation if $\beta$ is too aggressive.
- Insufficient solver iterations causing the contact manifold's impulses to not fully converge each step, leaving small residual velocity that manifests as jitter over many frames.
- Contact manifold instability — if the 3-4 contact points selected for a manifold change identity or position slightly frame to frame (a matching/persistence failure), the resulting slightly different constraint geometry can produce visible high-frequency motion.

**Mitigations**:

- Restitution threshold (only apply restitution above a minimum closing velocity).
- Split-impulse / NGS position correction instead of Baumgarte bias, removing the feedback loop between position correction and velocity.
- Increased solver iteration count, or a more capable solver (block solvers, direct LCP solving for small contact islands) for scenarios needing tighter convergence (e.g., precise stacking in a digital twin QA scenario).
- **Sleeping / deactivation**: when a body's velocity remains below a threshold for a sustained duration, it's marked "asleep" and excluded from active integration/solving entirely until disturbed — this doesn't fix the underlying numerical jitter but prevents it from being visible or wasting compute once a body has effectively settled.
- Contact manifold persistence/warm-starting (discussed under contact point generation) to stabilize which points are used frame to frame.

### Sinking / Interpenetration Drift

**Symptom**: objects gradually sink into each other or into the ground over many frames rather than resting exactly at the surface.

**Root cause**: velocity-only constraint resolution prevents *further* penetration but does nothing to correct *existing* penetration; without an explicit positional correction mechanism, small residual penetration (from solver non-convergence, discrete time stepping, or accumulated floating-point error) is never removed and can compound over time, especially under sustained load (e.g., a stack of boxes).

**Mitigations**:

- **Baumgarte stabilization** or **split-impulse/NGS** (as discussed in penetration resolution) — some explicit positional correction mechanism is close to mandatory for any long-running rigid-body simulation with resting contact.
- **Slop tolerance**: intentionally allowing a small fixed penetration (e.g., a few millimeters) below which no correction is applied, trading a barely-visible fixed offset for the elimination of correction-induced jitter at that scale.
- Adequate solver iteration count under high load (a tall stack has more coupled constraints and needs proportionally more iterations to converge without residual sinking).

### Solver Instability / Explosion

**Symptom**: bodies suddenly gain enormous, unphysical velocity ("exploding" apart) often after a deep-penetration event or a degenerate contact configuration.

**Root causes**:

- **Deep penetration** at contact discovery (often itself caused by tunneling, or an object spawned overlapping another) combined with aggressive position-correction bias, which computes a large corrective velocity proportional to the (large) penetration depth — Baumgarte's bias term is proportional to penetration, so very deep penetration produces a very large injected velocity.
- **Ill-conditioned contact normals**: near-degenerate geometry (e.g., two nearly-parallel faces, or a contact normal computed from a nearly-zero-length edge cross product in SAT) can produce a normal direction that is numerically unstable or discontinuous between frames, causing the solver to correct in a rapidly changing, inconsistent direction.
- **Mass ratio extremes**: a very light object in contact with a very heavy/fixed object can produce poorly conditioned constraint equations (in the sequential impulse formula, the denominator $k$ involves inverse masses; extreme ratios can amplify numerical error).
- **High stiffness in penalty-based/soft contact** exceeding the integrator's stability bound (as discussed under soft contact modeling) — this is a distinct root cause specific to compliant contact models rather than hard-constraint solvers.

**Mitigations**:

- **Clamping maximum correction velocity/bias**: capping the Baumgarte bias term or split-impulse correction to a maximum magnitude per step, preventing a single deep-penetration event from injecting unbounded velocity.
- **Split-impulse/NGS** generally, since decoupling position correction from the velocity solve avoids position-error-driven velocity injection entirely.
- **Penetration depth clamping at contact generation**: capping the reported penetration depth passed to the solver (even if true geometric penetration is deeper), a blunt but effective safety valve.
- **Robust normal computation**: falling back to previous-frame normal direction or a stabilized computation when the current frame's SAT/EPA result is near-degenerate (e.g., near-zero cross product magnitude), rather than using a noisy raw result.
- **Regularization in the solver's linear system** (analogous to CFM in the compliant-constraint formulation) — a small amount of allowed constraint compliance improves numerical conditioning at the cost of trivial softness.

### Ghost/Phantom Collisions and Missed-Exit Events

**Symptom**: a collision is reported (or a contact remains active) after the two objects have clearly visually separated, or conversely, a genuine separation event fails to clear a stale contact.

**Root cause**: broad-phase fattened-AABB margins (used to avoid excessive tree reinsertion, discussed under bounding volume hierarchies) can report a candidate pair as overlapping even when the true, tight geometry has separated, if narrow-phase isn't re-run promptly or if manifold persistence logic has a stale matching bug. Additionally, self-collision ACM misconfiguration (discussed under self-collision handling) can produce persistent phantom self-contacts at a joint if the exclusion matrix is incomplete or incorrectly generated.

**Mitigations**:

- Ensuring narrow-phase re-evaluation happens every step for any broad-phase candidate pair, rather than trusting stale manifold data beyond its margin.
- Explicit contact point lifetime/expiry logic (drop a persisted point once true separation exceeds a small threshold, as discussed under manifold persistence).
- Correct, validated ACM generation and periodic re-validation when robot collision geometry changes (self-collision-specific case).

### Stacking Instability

**Symptom**: a stack of boxes (or similarly layered rigid bodies) that should be statically stable instead slowly topples, slides, or vibrates apart over time — a composite failure mode drawing on several of the above.

**Root causes**: this is essentially a stress test that exposes friction-cone approximation error, insufficient solver iterations for the coupled multi-body constraint system, and any residual jitter/sinking simultaneously — each layer's contact error compounds up the stack.

**Mitigations**:

- Warm-starting (essential for stack convergence at reasonable iteration counts — without it, each frame effectively resolves the stack from scratch).
- Increased iteration count specifically scaled to stack height/constraint graph size (some engines adaptively increase iterations for larger connected constraint islands).
- Friction pyramid alignment tuned to the dominant sliding directions in the scene, or a full friction cone solve for cases where pyramid approximation error is visibly significant.
- In problematic cases, engines sometimes special-case "resting contact" detection to apply additional stabilization (e.g., MuJoCo's/Bullet's use of position-based correction passes specifically weighted toward long-duration static contact islands).

### Summary Table

| Failure Mode | Primary Root Cause | Primary Mitigation |
| --- | --- | --- |
| Tunneling | Discrete time-stepping gap vs. high velocity/thin geometry | Continuous collision detection, sub-stepping |
| Jitter | Restitution noise, Baumgarte feedback, manifold instability | Restitution threshold, split-impulse/NGS, warm-starting, sleeping |
| Sinking | No positional correction mechanism | Baumgarte/NGS position correction, slop tolerance |
| Solver explosion | Deep penetration + aggressive bias, degenerate normals, extreme mass ratios | Bias clamping, split-impulse, robust normal computation, regularization |
| Ghost/phantom collision | Stale broad-phase margin or manifold persistence bug; ACM misconfiguration | Prompt narrow-phase re-check, point lifetime expiry, ACM validation |
| Stacking instability | Compounded friction/iteration/jitter error across coupled bodies | Warm-starting, adaptive iteration scaling, friction cone accuracy |

### Diagnostic Approach

```mermaid
flowchart TD
    A["Observed anomaly in simulation"] --> B{"Object passed through geometry entirely?"}
    B -- Yes --> C["Investigate tunneling: check velocity vs geometry thickness, CCD status"]
    B -- No --> D{"Sudden large velocity spike?"}
    D -- Yes --> E["Investigate solver explosion: check penetration depth at contact start, normal stability, mass ratios"]
    D -- No --> F{"Vibration/buzzing at apparent rest?"}
    F -- Yes --> G["Investigate jitter: restitution threshold, Baumgarte beta, iteration count"]
    F -- No --> H{"Gradual sinking over many frames?"}
    H -- Yes --> I["Investigate drift: confirm positional correction mechanism is active"]
    H -- No --> J["Investigate contact persistence / ACM configuration for stale or phantom contacts"]
```

### Related Topics

- Continuous collision detection and conservative advancement
- Contact point generation and penetration resolution
- Friction and restitution modeling at contacts
- Soft contact and compliant contact models
- Self-collision handling for articulated robots
- Solver architecture: Sequential Impulses vs. direct LCP methods for small constraint islands