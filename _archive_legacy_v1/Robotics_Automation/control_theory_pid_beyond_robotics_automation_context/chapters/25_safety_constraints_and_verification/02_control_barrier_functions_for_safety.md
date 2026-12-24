## Control Barrier Functions for Safety

### Overview

Control Barrier Functions (CBFs) are a mathematical tool for formally guaranteeing that a control system's state remains within a specified safe set for all time, given appropriate control input selection. Distinct from Lyapunov functions (which certify convergence toward a goal state), CBFs certify **forward invariance** of a safe region — a formal safety guarantee applicable to any nominal controller design, providing a rigorous foundation for safety-critical control system verification.

### Safe Sets and Barrier Functions

A safe set $\mathcal{C}$ is defined as the superlevel set of a continuously differentiable function $h: \mathbb{R}^n \to \mathbb{R}$:

$$\mathcal{C} = \{x \in \mathbb{R}^n : h(x) \geq 0\}$$



$$\partial\mathcal{C} = \{x \in \mathbb{R}^n : h(x) = 0\} \quad \text{(boundary)}$$



$$\text{Int}(\mathcal{C}) = \{x \in \mathbb{R}^n : h(x) > 0\} \quad \text{(interior)}$$

```mermaid
flowchart TD
    A["State Space"] --> B["h(x) > 0: Interior of Safe Set"]
    A --> C["h(x) = 0: Boundary of Safe Set"]
    A --> D["h(x) < 0: Unsafe Region"]
```

**Key Points:**

- Typical safety specifications translate naturally into this form: obstacle avoidance ($h(x)$ = distance to obstacle minus safety margin), velocity limits ($h(x)$ = maximum velocity minus current speed), or joint/state limits ($h(x)$ = distance from current state to the limit boundary)
- The choice of $h(x)$ is a design decision — a given safe set can potentially be represented by multiple different valid barrier function candidates, and not every function whose zero-superlevel-set matches the desired safe set will satisfy the CBF conditions needed for a formal guarantee (see below)

### Formal CBF Definition

For a control-affine system $\dot{x} = f(x) + g(x)u$, the function $h(x)$ is a valid **Control Barrier Function** for the safe set $\mathcal{C}$ if there exists a class-$\mathcal{K}$ function $\alpha$ (a function satisfying $\alpha(0)=0$ and strictly increasing) such that, for all $x \in \mathcal{C}$:

$$\sup_{u \in U} \left[ \nabla h(x) \cdot (f(x) + g(x)u) \right] \geq -\alpha(h(x))$$

**Key Points:**

- This condition requires that, at every state in the safe set, *at least one* admissible control input exists that satisfies the inequality — it is a condition about the existence of a safe action, not a specification of which action to take
- The right-hand side $-\alpha(h(x))$ becomes more restrictive (closer to zero, then negative) as $h(x) \to 0$ (approaching the boundary), meaning the required rate of change of $h$ becomes less permissive of decrease as the system nears the safe set's edge — this is what prevents the system from being pushed across the boundary
- Deep within the safe set (large positive $h(x)$), the constraint is comparatively loose, allowing $h$ to decrease somewhat (the system can move toward the boundary) without immediately triggering restrictive behavior — this is what allows the safety mechanism to be minimally invasive when far from danger

### Forward Invariance Guarantee

The central theoretical result underpinning CBFs (rooted in Nagumo's theorem on invariant sets) is:

**If $h(x)$ is a valid CBF for $\mathcal{C}$, and the applied control input $u(t)$ satisfies the CBF condition for all time, then the safe set $\mathcal{C}$ is forward invariant** — meaning if the system starts in $\mathcal{C}$ (i.e., $h(x(0)) \geq 0$), it remains in $\mathcal{C}$ for all future time.

```mermaid
flowchart LR
    A["Initial State: h(x0) >= 0"] --> B["CBF Condition Satisfied for all t"]
    B --> C["Forward Invariance Guaranteed"]
    C --> D["h(x_t) >= 0 for all future t"]
```

**Key Points:**

- This is a formal mathematical guarantee, not a statistical/empirical tendency — a critical distinction from learning-based safety approaches (e.g., reward shaping in reinforcement learning) that lack such formal guarantees
- The guarantee's validity depends entirely on the accuracy of the dynamics model $f(x), g(x)$ used to evaluate the CBF condition; model mismatch between the assumed and true dynamics can invalidate the theoretical guarantee in practice (addressed by robust CBF extensions, below)

### Relative Degree and Higher-Order CBFs

**Key Points:**

- The basic CBF formulation above assumes the control input $u$ appears directly in $\dot{h}(x,u)$ — formally, that $h$ has **relative degree one** with respect to the system dynamics
- Many practical safety constraints have higher relative degree — for example, a position-based safety constraint (e.g., minimum distance to an obstacle) where the control input directly affects acceleration, not position or velocity directly, meaning $u$ does not appear until the second derivative of $h$
- **Higher-Order Control Barrier Functions (HOCBFs)** extend the basic framework to handle these cases, using a backstepping-style construction of nested barrier functions to eventually reach a condition where the control input appears explicitly
- [Unverified] The specific construction and tuning of HOCBFs for a given relative degree and system is mathematically more involved than the basic first-order case; details of the recursive construction and associated design parameters are treated more thoroughly in the specialized literature than can be fully captured here.

### CBF-QP: Combining Safety with Performance

In practice, CBFs are most commonly deployed as a minimally-invasive safety filter on top of a "nominal" controller (which may be designed for performance/tracking objectives without explicit safety consideration):

$$u^*(x) = \arg\min_{u \in U} \|u - u_{nom}(x)\|^2 \quad \text{subject to} \quad \nabla h(x)\cdot(f(x)+g(x)u) \geq -\alpha(h(x))$$

```mermaid
flowchart TD
    A[Nominal Controller - any design, e.g., PID, MPC, learned policy] --> B[Proposed Input u_nom]
    B --> C[Quadratic Program: minimize deviation from u_nom]
    D[CBF Constraint] --> C
    C --> E[Safe Control Input u*]
```

**Key Points:**

- Because the CBF constraint is affine (linear) in $u$ for control-affine dynamics, and the objective is quadratic, this optimization is a Quadratic Program (QP) — efficiently and reliably solvable in real time, making CBF-QP filtering practical for real-time control loops
- The resulting safety filter is "minimally invasive": it modifies the nominal controller's output only when and to the extent necessary to maintain the safety guarantee, preserving nominal performance whenever safety is not at risk
- This separation of concerns — a nominal controller optimized for performance, with a CBF filter formally ensuring safety — is a key practical advantage, allowing the nominal controller to be designed (or trained, in the case of learning-based methods) with less direct concern for worst-case safety, since the CBF layer provides that guarantee independently

### Multiple Simultaneous Constraints

**Key Points:**

- Real systems commonly have multiple simultaneous safety constraints (e.g., multiple obstacles, joint limits, velocity limits); each can, in principle, be encoded as a separate CBF constraint within the same QP
- Care is required because multiple CBF constraints are not always simultaneously satisfiable, particularly when constraints are in close proximity or actuator authority is limited — a phenomenon requiring specific analysis (e.g., verifying compatibility of the constraint set, or formulating constraint softening/prioritization schemes) rather than naive independent combination
- [Unverified] Formal composability results for multiple CBFs (conditions under which the intersection of multiple individually-valid CBF safe sets is itself forward invariant under the combined QP) are an active area of the CBF literature, with specific guarantees depending on the particular constraint structure.

### Robustness to Model Uncertainty

Since the theoretical safety guarantee relies on accurate dynamics $f(x), g(x)$, several extensions address the practical reality of model uncertainty:

**Robust CBFs**: Modify the CBF constraint to account for a bounded uncertainty/disturbance term, ensuring the safety guarantee holds even under worst-case bounded model error, at the cost of increased conservatism (the constraint becomes stricter to provide margin against the assumed uncertainty).

**Adaptive CBFs**: Incorporate online parameter estimation to reduce model uncertainty over time, potentially reducing conservatism as the estimated model improves during operation.

**Key Points:**

- [Unverified] The specific formulation and practical performance of robust and adaptive CBF variants depend on the assumed structure and bound of the uncertainty; these are active research areas with multiple competing formulations rather than a single standardized approach.

### CBFs vs. Other Safety Verification Approaches

| Aspect | Control Barrier Functions | Reachability Analysis | Model Predictive Control with Constraints |
| --- | --- | --- | --- |
| Guarantee type | Forward invariance (formal) | Formal, over a finite/infinite horizon | Formal, over the prediction horizon (finite) |
| Real-time computational cost | Low (QP-based filtering) | Often high (especially for high-dimensional systems) | Moderate-high (online optimization each step) |
| Applicable to learned/black-box nominal controllers | Yes, as a filter | Less directly (typically analyzes the closed-loop system) | Not directly a filter — MPC is itself the controller |
| Handles model uncertainty | Via robust/adaptive extensions | Via robust reachability variants | Via robust MPC formulations |

### Practical Example: CBF Constraint for Obstacle Avoidance

**Example:**

```python
# Simplified CBF for circular obstacle avoidance (2D single-integrator dynamics)
import numpy as np

def obstacle_avoidance_cbf(position, obstacle_position, safety_radius):
    """
    h(x) = ||position - obstacle_position||^2 - safety_radius^2
    Positive when outside the safety radius, zero at the boundary, negative inside.
    """
    diff = position - obstacle_position
    h = np.dot(diff, diff) - safety_radius**2
    grad_h = 2 * diff  # gradient of h with respect to position
    return h, grad_h

def cbf_qp_filter(nominal_velocity, position, obstacle_position, 
                    safety_radius, alpha_gain=1.0):
    from scipy.optimize import minimize
    
    h, grad_h = obstacle_avoidance_cbf(position, obstacle_position, safety_radius)
    
    # For single-integrator dynamics: xdot = u (velocity is directly the control input)
    def cbf_constraint(u):
        h_dot = grad_h @ u
        return h_dot + alpha_gain * h  # must be >= 0
    
    def objective(u):
        return np.sum((u - nominal_velocity)**2)
    
    constraints = {'type': 'ineq', 'fun': cbf_constraint}
    result = minimize(objective, nominal_velocity, constraints=constraints)
    return result.x
```

[Unverified] This pseudocode illustrates the conceptual CBF-QP structure for a simplified single-integrator system only; real robotic systems typically have higher relative degree dynamics (requiring HOCBF extensions), multiple simultaneous constraints, and actuator limits that must additionally be incorporated into the QP formulation, none of which are addressed in this simplified example.

### Common Pitfalls

- **Applying first-order CBF theory to higher relative-degree systems**: Directly applying the basic CBF formulation to a system where the control input does not appear in the first derivative of $h$ produces an invalid or nonsensical constraint; Higher-Order CBF constructions are required in such cases
- **Ignoring model uncertainty's effect on the guarantee**: Treating the CBF forward-invariance guarantee as absolute when the underlying dynamics model has known or suspected inaccuracy overstates the actual safety assurance achieved in practice
- **Naive combination of multiple constraints without compatibility analysis**: Simply stacking multiple CBF constraints into one QP without verifying their simultaneous satisfiability can produce an infeasible optimization at critical moments, precisely when safety enforcement matters most
- **Overly conservative or overly permissive class-K function tuning**: The choice of $\alpha$ significantly affects both how early/aggressively the filter intervenes and how much performance degradation results; poor tuning can undermine either safety margin or nominal task performance

### Related Topics

- Higher-Order Control Barrier Functions (HOCBFs) for higher relative-degree systems
- Robust and adaptive CBF formulations for model uncertainty
- Safety-aware learning-based control and CBFs as a filter for learned policies
- Reachability analysis as an alternative formal safety verification method
- Model Predictive Control with explicit safety constraints
- Lyapunov stability theory and its relationship to barrier function theory