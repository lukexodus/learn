## Soft Contact and Compliant Contact Models

### Overview

Hard-constraint contact solvers (Sequential Impulses, NGS) treat non-penetration as a rigid inequality constraint enforced as exactly as the solver's iteration budget allows. **Soft contact / compliant contact models** instead treat contact as a spring-like relationship with finite stiffness, allowing controlled interpenetration in exchange for smoother force profiles, better numerical conditioning, and more physically realistic behavior for genuinely deformable or compliant materials. This family spans from simple penalty methods to the compliance-based formulations used in modern differentiable and high-fidelity simulators (MuJoCo, Drake).

### Key Points

- Soft contact reframes non-penetration from a hard inequality constraint into a **finite-stiffness force law**, parameterized by stiffness $k$ and damping $c$, applied proportional to penetration depth.
- The core trade-off: higher stiffness $\to$ more rigid-like behavior but tighter, more expensive stability requirements on integration time step; lower stiffness $\to$ stable at larger time steps but visibly "squishy" or sinking contacts.
- Compliant contact models are the basis of MuJoCo's default contact solver and Drake's hydroelastic/point contact formulations, and are foundational in soft-body/deformable simulation (cloth, FEM tissue models) used in surgical and manipulation robotics.
- Unlike hard-constraint solvers where convergence is iteration-count dependent, penalty-based soft contact converges to the applied force law directly (no iterative constraint satisfaction needed for the normal direction), simplifying implementation at the cost of tunable, physically-non-obvious stiffness/damping parameters.

### Penalty-Based Contact (Spring-Damper Model)

The simplest compliant model applies a force proportional to penetration depth $\delta$ (positive when overlapping) along the contact normal, plus a damping term proportional to the closing velocity:

$$f_n = k \, \delta + c \, \dot{\delta}$$

with $f_n$ clamped to be non-negative (contacts only push):

$$f_n = \max\left(0,\; k\,\delta + c\,\dot{\delta}\right)$$

This is a direct analog of a damped spring inserted at the contact point. Key properties:

- **No iterative solve required** for the normal force itself — it's a direct function of current state, unlike Sequential Impulses' Gauss-Seidel iteration.
- **Stiffness $k$ trades off against integration stability**: for explicit or semi-implicit integrators, stability roughly requires $\Delta t < 2\sqrt{m/k}$ (the classic spring-mass stability bound), meaning very stiff contacts force very small time steps — the same fundamental tension that motivates implicit integration schemes in stiff-contact simulation.
- **Damping $c$ controls energy dissipation** at contact, both physically (inelastic collision behavior) and numerically (suppressing spurious oscillation from the spring term).

```mermaid
flowchart TD
    A["Detect penetration depth (delta) and closing velocity"] --> B["Compute spring force: k * delta"]
    A --> C["Compute damping force: c * delta_dot"]
    B --> D["Sum: f_n = k*delta + c*delta_dot"]
    C --> D
    D --> E{"f_n negative?"}
    E -- Yes --> F["Clamp to zero (contact cannot pull)"]
    E -- No --> G["Apply f_n along contact normal to both bodies"]
    F --> G
```

#### Critically-Damped Contact Tuning

A common design heuristic sets $c$ relative to $k$ to achieve critical damping (no oscillatory bounce from the penalty spring itself, distinct from the material's actual restitution):

$$c = 2\sqrt{k \, m_{\text{eff}}}$$

where $m_{\text{eff}}$ is the effective mass at the contact (reduced mass of the two colliding bodies along the normal direction). Under-damped settings ($c$ too low relative to $k$) produce visible jitter/buzzing at rest; over-damped settings feel sluggish or "sticky" at contact.

### Compliant Contact in Constraint-Based Solvers

Rather than applying penalty forces outside the constraint solver, many modern engines embed **compliance directly into the constraint formulation** itself — softening the constraint rather than replacing it with an ad hoc spring. This preserves the solver's iterative structure (and its compatibility with friction, joints, and other constraints in the same linear system) while allowing controlled softness.

#### Constraint Force Mixing (CFM) and Error Reduction Parameter (ERP)

Originating in ODE (Open Dynamics Engine) and still influential terminology, this formulation modifies the standard constraint equation $J v = 0$ (rigid, hard constraint) to:

$$J v + \text{CFM} \cdot \lambda = \text{ERP} \cdot \frac{\delta}{\Delta t}$$

- **CFM** (Constraint Force Mixing) softens the constraint by allowing a small violation proportional to the constraint force $\lambda$ itself — effectively adding compliance. $\text{CFM} = 0$ recovers a perfectly rigid constraint.
- **ERP** (Error Reduction Parameter, $\in [0,1]$) controls what fraction of positional error (penetration) is corrected per step — this is the same role Baumgarte's $\beta$ plays in the earlier contact resolution formulation, unified here into the constraint definition.

This CFM/ERP pair is mathematically equivalent to an implicit spring-damper: CFM behaves like inverse stiffness, ERP behaves like a damping/correction-rate parameter, but expressed in a form directly pluggable into the same linear complementarity problem (LCP) or sequential-impulse solver used for hard constraints, joints, and friction.

#### MuJoCo's Soft Contact Model

MuJoCo (widely used in robotics/RL research and increasingly production robotics simulation) uses a constraint formulation where contact normal constraints are parameterized directly by physically-interpretable **stiffness and damping**, exposed per-geom as `solref` and `solimp` parameters:

- `solref = (timeconst, dampratio)`: specifies the constraint's response as a virtual spring-damper characterized by a time constant (roughly, how fast penetration is corrected) and a damping ratio (1.0 = critically damped), rather than raw $k$, $c$ values — this reparameterization makes tuning far more intuitive since time constants and damping ratios map to intuitive physical behavior.
- `solimp`: controls how constraint impedance scales with penetration depth, enabling a soft-then-hard response curve (nearly compliant at shallow penetration, stiffening as penetration increases) — this is what allows MuJoCo to remain numerically stable at large simulation time steps (a key requirement for reinforcement learning throughput) while still producing visually/physically plausible rigid-like contact at typical penetration depths.

[Unverified] Exact parameter semantics and default values for `solref`/`solimp` are version-dependent; consult MuJoCo's current modeling documentation for authoritative defaults before deploying tuned values across engine versions.

### Hydroelastic Contact (Drake)

A more geometrically sophisticated compliant model, developed primarily for robotic manipulation research (Drake, from MIT/TRI), replaces point-contact-with-penetration-depth with a **pressure field** defined over each body's compliant volume. Instead of a single penetration scalar, two overlapping bodies generate a contact pressure distribution over the intersection of their pressure fields, integrated to produce a spatially distributed force and torque rather than a small set of discrete points.

- **Rigid-compliant hydroelastic**: one body treated as perfectly rigid, the other compliant — commonly used for a rigid gripper contacting a soft/compliant object.
- **Compliant-compliant hydroelastic**: both bodies have pressure fields; the contact patch is computed from the *intersection of pressure fields*, better modeling area-contact scenarios (a box resting flat on a table) than point/manifold-based methods, since the underlying geometry naturally yields a continuous patch of contact and force rather than an ad hoc 3-4 point manifold requiring separate stability heuristics.
- This model is particularly relevant to robotic **grasping and manipulation simulation**, where contact area and pressure distribution (not just a normal force at a few points) meaningfully affects grip stability predictions.

[Inference] Given hydroelastic contact's computational cost relative to point-contact models, its practical use tends to concentrate in manipulation-focused or offline-analysis simulation rather than large-scale multi-body scenes with many simultaneous contacts, though this trade-off is workload-dependent and worth validating for a specific use case.

### Soft-Body and FEM-Adjacent Contact

For genuinely deformable bodies (cloth, soft tissue, deformable grippers), contact is often resolved as part of a broader deformable-body simulation rather than a distinct rigid-body contact module:

- **Penalty-based collision response** against deforming mesh vertices, similar in spirit to the spring-damper model above but applied per-vertex/per-node rather than per-rigid-contact-point.
- **Position Based Dynamics (PBD) / XPBD**: reformulates contact as a positional constraint solved via direct position projection rather than force/impulse, naturally handling both rigid contact and deformable material within the same constraint-projection loop — common in real-time cloth and soft-body engines (NVIDIA FleX/PhysX cloth, Unity's cloth solver) due to its unconditional stability regardless of stiffness.
- **FEM-based contact**: for high-fidelity deformable simulation (surgical robotics, tissue interaction), contact forces couple directly into the finite element stiffness matrix, typically requiring implicit time integration for stability given the very stiff local material response near contact boundaries.

### Comparison: Rigid Impulse vs. Compliant/Soft Contact

| Aspect | Rigid (Sequential Impulses / NGS) | Penalty/Spring-Damper | Compliant Constraint (CFM/ERP, MuJoCo) | Hydroelastic |
| --- | --- | --- | --- | --- |
| Penetration | Corrected toward zero, not eliminated by force law itself | Allowed, proportional to stiffness | Allowed, tunable via impedance curve | Allowed, resolved via pressure field |
| Force computation | Iterative (Gauss-Seidel) | Direct/explicit | Iterative, but softened | Integrated over contact patch |
| Numerical stiffness sensitivity | Low (constraint is exactly enforced up to iteration budget) | High (explicit stiff spring can destabilize integrator) | Low-moderate (reparameterized for stability) | Moderate (patch integration cost) |
| Best fit | General rigid-body scenes, stacking, robotics with rigid links | Simple/cheap approximate contact, teaching/prototyping | RL/robotics simulation needing large time steps | Manipulation/grasping fidelity studies |
| Physical realism for actually-compliant materials | Poor (rigid assumption) | Moderate | Good | High |

### Example: Explicit Penalty Contact Step

```python
def soft_contact_force(penetration, closing_velocity, k, c):
    if penetration <= 0:
        return 0.0  # no contact
    f_n = k * penetration + c * closing_velocity
    return max(0.0, f_n)

def critically_damped_c(k, effective_mass):
    return 2.0 * math.sqrt(k * effective_mass)

# Per-step integration (semi-implicit Euler)
for contact in active_contacts:
    delta = contact.penetration_depth()
    delta_dot = contact.closing_velocity()
    c = critically_damped_c(contact.stiffness, contact.effective_mass)
    f_n = soft_contact_force(delta, delta_dot, contact.stiffness, c)
    apply_force_along_normal(contact.body_a, contact.body_b, contact.normal, f_n)
```

[Inference] The stability bound $\Delta t < 2\sqrt{m/k}$ assumes an explicit or semi-implicit integrator; implicit integration schemes relax this bound substantially but require solving a (typically sparse) linear system per step, a cost/complexity trade-off that should be weighed against the target simulation's stiffness and time-step requirements.

### Related Topics

- Implicit integration schemes for stiff contact dynamics (backward Euler, implicit midpoint)
- Position Based Dynamics (PBD) and XPBD for deformable-body contact
- Contact point generation and penetration resolution (hard-constraint counterpart)
- Finite Element Method (FEM) contact coupling for surgical/tissue simulation
- Differentiable contact models for gradient-based policy learning
- Grasp stability metrics under distributed pressure-field contact (hydroelastic)