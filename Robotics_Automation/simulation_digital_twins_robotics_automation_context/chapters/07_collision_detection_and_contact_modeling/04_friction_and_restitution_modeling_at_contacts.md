## Friction and Restitution Modeling at Contacts

### Overview

Once a contact manifold (points, normal, penetration depth) is generated, the solver needs constitutive models for two tangential/normal phenomena beyond simple non-penetration: **friction**, which resists relative tangential sliding, and **restitution**, which governs how much normal-direction kinetic energy survives an impact. Both are approximations of complex microscopic surface physics, simplified into forms tractable for real-time constraint solvers.

### Key Points

- Friction is almost universally modeled via the **Coulomb friction model**, which bounds tangential force by a coefficient times normal force, not by an exact physical friction law.
- Restitution is governed by a scalar **coefficient of restitution (COR)**, $e \in [0, 1]$, applied via one of several combining models (Newton's, Poisson's, energetic), each with different physical fidelity and stability trade-offs.
- Friction and restitution constraints are coupled to the normal constraint's solved impulse magnitude, which is why solver iteration order and warm-starting quality directly affect friction/restitution accuracy.
- Real-time engines almost always trade physical exactness for solver stability — e.g., approximating an isotropic Coulomb cone with a pyramid, or applying restitution only above a velocity threshold to suppress jitter.

### Friction Modeling

#### Coulomb Friction Model

The classical Coulomb model states that the tangential friction force magnitude $f_t$ is bounded by the normal force $f_n$ scaled by a friction coefficient $\mu$:

$$|f_t| \le \mu f_n$$

with two regimes:

- **Static friction** ($\mu_s$): when relative tangential velocity is zero, friction force adjusts (up to $\mu_s f_n$) to resist any applied tangential force, ideally producing exactly zero relative sliding.
- **Kinetic friction** ($\mu_k$): once sliding begins, friction force is $\mu_k f_n$ directed opposite the sliding velocity, where typically $\mu_k \le \mu_s$ (though most real-time engines use a single $\mu$ for both, sacrificing the stick-slip distinction for solver simplicity).

In impulse-based solvers, this is expressed as a constraint on the tangential impulse $\lambda_t$ relative to the already-computed normal impulse $\lambda_n$:

$$|\lambda_t| \le \mu \, \lambda_n$$

This is a **friction cone** in 3D (tangential impulse can point in any direction within the tangent plane, bounded by a circle of radius $\mu \lambda_n$), commonly approximated as a **friction pyramid** — two orthogonal tangent directions $t_1, t_2$ each independently clamped to $|\lambda_{t_1}| \le \mu \lambda_n$ and $|\lambda_{t_2}| \le \mu \lambda_n$ — because decoupled per-axis clamping is far cheaper to solve than a true circular cone projection.

```mermaid
flowchart TD
    A["Contact normal impulse lambda_n solved"] --> B["Compute two tangent directions t1, t2 orthogonal to normal"]
    B --> C["Solve tangential impulse for each tangent axis independently"]
    C --> D{"abs(lambda_t) greater than mu * lambda_n?"}
    D -- Yes --> E["Clamp lambda_t to plus/minus mu * lambda_n (friction pyramid)"]
    D -- No --> F["Keep solved lambda_t (static friction regime)"]
    E --> G["Apply tangential impulse to both bodies"]
    F --> G
```

#### Sequential Impulses with Friction

In a Sequential Impulses (SI) solver, friction constraints are solved in the same Gauss-Seidel loop as normal constraints, but **after** the normal impulse for that iteration, since the friction bound depends on it:

```python
def solve_friction(A, B, point, tangent, lambda_n, mu, accumulated_t):
    rA = point - A.position
    rB = point - B.position
    rel_vel = (B.velocity + cross(B.angular_velocity, rB)) \
            - (A.velocity + cross(A.angular_velocity, rA))
    vt = dot(rel_vel, tangent)

    k = (1/A.mass + 1/B.mass
         + dot(tangent, cross(A.inv_inertia @ cross(rA, tangent), rA))
         + dot(tangent, cross(B.inv_inertia @ cross(rB, tangent), rB)))

    lambda_t = -vt / k

    # Clamp against friction pyramid using CURRENT normal impulse
    max_friction = mu * lambda_n
    new_accumulated = clamp(accumulated_t + lambda_t, -max_friction, max_friction)
    lambda_t = new_accumulated - accumulated_t   # delta to apply this iteration

    impulse = lambda_t * tangent
    A.apply_impulse(-impulse, rA)
    B.apply_impulse(impulse, rB)
    return new_accumulated
```

Because $\lambda_n$ changes across solver iterations (it's being simultaneously refined), the friction bound is effectively a moving target — this is one reason more solver iterations improve stacking/friction stability, and why **warm starting** (seeding both $\lambda_n$ and $\lambda_t$ from the previous frame's converged values) substantially improves convergence for resting friction scenarios like stacked boxes.

#### Anisotropic Friction

Some materials (wood grain, machined surfaces, treaded tires) have direction-dependent friction. This is modeled by using separate coefficients $\mu_{t_1} \ne \mu_{t_2}$ along the two tangent axes, with tangent directions aligned to the material's principal friction axes (e.g., aligned to a wheel's rolling direction vs. its lateral slip direction) rather than arbitrary/derived tangent vectors. This is standard in vehicle/tire simulation for robotics (differentiating rolling resistance from lateral slip).

#### Rolling and Spinning Friction

Beyond translational (sliding) friction, contacts can resist **rolling** (torque resisting angular velocity about an axis tangent to the contact) and **spinning** (torque resisting angular velocity about the contact normal). These are modeled as additional angular-only constraints analogous to the tangential friction constraint but acting on relative angular velocity rather than relative linear velocity, and are commonly included in wheeled-robot and manipulation simulation to prevent unphysical perpetual spinning of near-frictionless contact points (a known artifact of pure Coulomb sliding friction alone).

### Restitution Modeling

#### Coefficient of Restitution

The **coefficient of restitution (COR)**, $e \in [0, 1]$, characterizes the "bounciness" of a collision:

- $e = 0$: perfectly inelastic (bodies do not separate after collision; normal relative velocity becomes zero).
- $e = 1$: perfectly elastic (normal relative velocity magnitude is preserved, reversed in direction).
- $0 < e < 1$: partially elastic (typical real materials).

#### Newton's Restitution Model

The simplest and most common model in real-time engines, relating pre- and post-collision normal velocities directly:

$$v_n' = -e \, v_n$$

where $v_n$ is the relative normal velocity just before impact (negative, approaching) and $v_n'$ is the target relative normal velocity after impact (positive, separating). This is what's embedded in the Sequential Impulses target velocity term shown in contact resolution:

$$\lambda_n = \frac{-(1+e)\,v_n}{k}$$

**Known limitations**: Newton's model can inject energy in multi-contact scenarios (e.g., a box landing flat with multiple simultaneous contact points can bounce higher than physically expected, since each point's restitution is computed somewhat independently in a sequential solver) and produces physically implausible results for oblique impacts with friction, since it only considers the normal component.

#### Poisson's Restitution Model

An alternative formulation defines restitution as the ratio of impulse magnitudes during the **restitution phase** (post-maximum-compression, as the contact separates) to the **compression phase** (up to maximum deformation):

$$e = \frac{\int_{\text{restitution}} f_n \, dt}{\int_{\text{compression}} f_n \, dt}$$

This is more physically grounded (rooted in the actual impulse profile of a deformable contact) but requires tracking compression/restitution phases explicitly, which is impractical in typical single-step impulse solvers — Poisson's model is more common in specialized/offline high-fidelity contact simulations than in general-purpose real-time physics engines.

#### Energetic (Stronge's) Restitution Model

Defined via the ratio of *energy* released during restitution to energy absorbed during compression rather than a velocity or impulse ratio. This model correctly handles more complex cases (notably: it avoids Newton's model's known problem of gaining energy in oblique or frictional impacts) but is computationally heavier and is primarily used in research-grade or high-fidelity mechanical simulation rather than mainstream game/robotics physics engines. [Inference] Given its complexity, adoption in mainstream real-time engines is limited; most production physics engines (PhysX, Bullet, MuJoCo, Rapier) default to Newton's model with engine-specific stabilization heuristics layered on top.

#### Restitution Threshold (Jitter Suppression)

A near-universal practical addition: restitution is only applied when the incoming normal velocity exceeds a small threshold $v_{\text{thresh}}$ (e.g., a few cm/s). Below threshold, $e$ is effectively treated as 0. Without this, a resting object subject to small numerical velocity noise each step would perpetually "micro-bounce," since even negligible closing velocity would trigger a restitution response — a common source of visible jitter in naive implementations.

$$e_{\text{effective}} = \begin{cases} e & |v_n| > v_{\text{thresh}} \\ 0 & |v_n| \le v_{\text{thresh}} \end{cases}$$

#### Restitution Combining Rules (Two-Body Interaction)

When two bodies each have a material-defined restitution/friction coefficient, engines need a rule to combine them into one effective contact value. Common choices, all heuristic rather than derived from first principles:

| Combining Rule | Formula | Notes |
| --- | --- | --- |
| Average | $(e_A + e_B)/2$ | Simple, symmetric |
| Minimum | $\min(e_A, e_B)$ | Common default (Bullet, PhysX) — conservative, avoids surprising energy gain |
| Multiply | $e_A \cdot e_B$ | Used for friction coefficients in some engines |
| Maximum | $\max(e_A, e_B)$ | Rare; can cause energy-gain artifacts |

[Unverified] The specific default combining rule differs across engine versions and configuration; the minimum-value default is common but should be confirmed against the target engine's current documentation rather than assumed universal.

### Interaction Between Friction and Restitution

Friction and restitution are not fully independent at oblique impact angles: a bouncing ball with spin (e.g., a robotic gripper dropping a spinning object) transfers angular momentum into linear velocity via friction impulse at the moment of restitution-driven separation. Naive sequential solvers that resolve normal restitution and tangential friction as separate, only loosely-coupled constraint rows can produce visibly incorrect spin-to-bounce coupling; higher-fidelity solvers address this by tightly coupling the friction cone constraint to the same-iteration normal impulse rather than a stale previous-iteration value, and by using more solver iterations specifically for high-restitution, high-spin contact events.

### Comparison Summary

| Aspect | Coulomb Friction | Newton Restitution | Poisson/Energetic Restitution |
| --- | --- | --- | --- |
| Physical basis | Empirical bound on tangential force | Velocity ratio | Impulse/energy ratio over compression-restitution phases |
| Real-time solver fit | Excellent (native to impulse solvers as an inequality constraint) | Excellent (single scalar in impulse formula) | Poor (requires phase tracking) |
| Known artifact | Perpetual spin at near-zero friction; stick-slip discontinuity | Energy gain in multi-contact/oblique impacts | Rarely used outside offline/research contexts |
| Typical engines | All major real-time engines | Bullet, PhysX, MuJoCo, Rapier (default) | Specialized research simulators |

### Related Topics

- Contact point generation and manifold construction (GJK/EPA, SAT clipping)
- Sequential Impulses solver architecture and warm starting
- Soft-contact / penalty-based force models as an alternative to hard constraints
- Tire and wheel friction models (Pacejka "Magic Formula") for vehicle simulation
- Stick-slip dynamics and its numerical treatment in real-time solvers
- Material property databases and per-surface coefficient assignment in digital twin asset pipelines