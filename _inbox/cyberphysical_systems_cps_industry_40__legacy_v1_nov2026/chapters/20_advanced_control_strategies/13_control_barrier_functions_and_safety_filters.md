## Control Barrier Functions and Safety Filters


### Overview

A **control barrier function (CBF)** is a scalar function of the state whose sign encodes *safety* and whose derivative condition certifies that a controller exists which keeps the system inside a designated safe region forever. A **safety filter** is a runtime layer that sits between any *nominal* controller (a PID loop, an MPC, a human operator, a reinforcement-learning policy) and the actuators, and minimally modifies the nominal command only when that command would violate a CBF condition.

In Cyber-Physical Systems (CPS) and Industry 4.0 this separates two concerns that are hard to combine in one controller:

- **Performance**: tracking, throughput, energy, learned or heuristic behavior.
- **Safety**: collision avoidance, actuator and process limits, geofencing, human-robot separation.

**Key Points**

- Safety is formalized as **forward invariance** of a set $\mathcal{C}$: if the state starts in $\mathcal{C}$, it stays in $\mathcal{C}$ for all future time.
- A CBF turns this set-invariance requirement into a **linear inequality in the control input** at each state, which makes safety filtering a convex quadratic program (QP).
- The guarantee is *conditional* on model accuracy, actuator authority, solver feasibility, and sampling effects; each of these must be handled explicitly in a deployed design.
- Stability (reaching a goal) and safety are distinct properties; a filter ensures the second and does not by itself ensure the first.

### Foundations: Safety as Set Invariance

Consider a control-affine system

$$\dot x = f(x) + g(x)\,u, \qquad x \in \mathbb{R}^n, \quad u \in \mathbb{R}^m,$$

with $f$ and $g$ locally Lipschitz. Define the **safe set** as the zero-superlevel set of a continuously differentiable function $h:\mathbb{R}^n \to \mathbb{R}$:

$$\mathcal{C} = \{x : h(x) \ge 0\}, \qquad \partial\mathcal{C} = \{x : h(x) = 0\}, \qquad \mathrm{Int}(\mathcal{C}) = \{x : h(x) > 0\}.$$

**Nagumo's theorem (informal)**: a closed set is forward invariant for a vector field if, on its boundary, the vector field points tangent to or into the set. For $\dot x = F(x)$ this is $\nabla h(x)\cdot F(x) \ge 0$ whenever $h(x) = 0$ (under regularity assumptions such as $\nabla h \ne 0$ on $\partial\mathcal C$).

CBFs strengthen this boundary-only condition into a condition on a neighborhood, which gives robustness and a smooth, Lipschitz feedback law.

**Notation: Lie derivatives.**

$$L_f h(x) = \nabla h(x)^\top f(x), \qquad L_g h(x) = \nabla h(x)^\top g(x) \in \mathbb{R}^{1\times m}.$$

Then $\dot h = L_f h(x) + L_g h(x)\,u$.

An **extended class-$\mathcal{K}$ function** $\alpha$ is continuous, strictly increasing, defined on an interval containing zero, with $\alpha(0)=0$. A common choice is $\alpha(h) = \gamma h$, $\gamma > 0$.

### Control Barrier Function: Definition and Theorem

**Definition (zeroing CBF).** Let $\mathcal{C}$ be as above and $\mathcal{D} \supseteq \mathcal{C}$ an open set. The function $h$ is a CBF on $\mathcal{D}$ if there exists an extended class-$\mathcal{K}$ function $\alpha$ such that

$$\sup_{u \in U}\Big[\, L_f h(x) + L_g h(x)\,u \,\Big] \;\ge\; -\alpha\big(h(x)\big) \qquad \forall x \in \mathcal{D}.$$

**Theorem (safety).** If $h$ is a CBF on $\mathcal{D}$ and $\nabla h(x)\ne 0$ on $\partial\mathcal C$, then any locally Lipschitz controller $u = k(x)$ satisfying

$$L_f h(x) + L_g h(x)\,k(x) + \alpha\big(h(x)\big) \ge 0 \qquad \forall x\in \mathcal D$$

renders $\mathcal{C}$ forward invariant.

**Why it works.** The condition reads $\dot h \ge -\alpha(h)$. By a comparison argument, $h(x(t))$ cannot cross zero from above, because at $h=0$ the bound is $\dot h \ge 0$. Outside the set ($h<0$) the same inequality can permit $h$ to *increase* back toward zero only if $\alpha$ is defined for negative arguments, which gives **asymptotic recovery** of $\mathcal{C}$ for a CBF defined on a neighborhood.

**Reciprocal vs. zeroing CBFs.** *Reciprocal* CBFs use a function $B(x)\to\infty$ at $\partial\mathcal{C}$ (for example $B = 1/h$) and are defined only on the interior; *zeroing* CBFs (above) stay bounded, are defined across the boundary, and are the more common modern formulation.

**Role of $\alpha$ (the "class-$\mathcal K$ gain").**

| Choice | Effect |
| --- | --- |
| Large $\gamma$ | Filter intervenes late (near the boundary), allows aggressive approach, demands high control authority |
| Small $\gamma$ | Filter intervenes early, smoother and more conservative approach |
| Nonlinear $\alpha$ | Shapes the approach profile; can be state- or time-dependent |

### The CBF-QP Safety Filter

Given a nominal command $u_{\mathrm{nom}}(x,t)$, the filter solves at every control tick

$$u^\star(x) = \arg\min_{u \in U}\ \tfrac12\,\|u - u_{\mathrm{nom}}\|_{W}^2 \quad \text{s.t.} \quad L_f h(x) + L_g h(x)\,u + \alpha\big(h(x)\big) \ge 0,$$

with $W \succ 0$ a weighting matrix expressing which actuators are cheap to deviate on.

**Closed-form solution for one constraint (no input bounds).** Let $a = L_g h(x)^\top \in \mathbb{R}^m$ and $s = a^\top u_{\mathrm{nom}} + L_f h(x) + \alpha(h(x))$ (with $W = I$). Then

$$u^\star = \begin{cases} u_{\mathrm{nom}}, & s \ge 0 \\[2pt] u_{\mathrm{nom}} - \dfrac{s}{\|a\|^2}\,a, & s < 0 \end{cases}$$

The filter is *transparent* when the nominal command is already safe and otherwise projects it onto the half-space of safe inputs. This is a Euclidean projection and is Lipschitz in $x$ wherever $a \ne 0$.

**Key Points**

- $L_g h(x) \ne 0$ is needed for the filter to have any authority; where $L_g h = 0$ and $L_f h + \alpha(h) < 0$, the QP is infeasible.
- Multiple constraints (several obstacles, several limits) require a general QP solver; feasibility then depends on the constraints being **compatible**.
- With input bounds $u\in U$, feasibility is no longer guaranteed by the CBF property alone: the CBF must be *control-admissible* (the supremum above is taken over $U$).

### CLF-CBF-QP: Combining Stability and Safety

A control Lyapunov function (CLF) $V$ with $L_fV + L_gV\,u \le -cV$ drives the state to a target. Combining both requirements:

$$\min_{u,\,\delta}\ \tfrac12\|u - u_{\mathrm{nom}}\|^2 + p\,\delta^2 \quad \text{s.t.}\quad \begin{cases} L_fV + L_gV\,u \le -cV + \delta & \text{(stability, softened)} \\ L_fh + L_gh\,u \ge -\alpha(h) & \text{(safety, hard)} \end{cases}$$

The slack $\delta$ is placed on the CLF constraint only, so **safety has priority over stability**. When both cannot hold, convergence is sacrificed, not safety.

**Deadlock (undesired equilibria).** With a smooth, globally defined stabilizing nominal law and an obstacle, the filtered closed loop typically has at least one equilibrium on the obstacle boundary: the nominal command points straight into the obstacle, the filter cancels exactly the normal component, and nothing remains tangentially. This is a topological consequence of avoiding an obstacle in a plane with a continuous feedback law, and it is observed in the numerical example below. Remedies include nominal planners that provide a detour, small asymmetric perturbations, rotational (vortex-like) terms in the nominal law, or switching to a different CBF family.

### High Relative Degree: HOCBF and Exponential CBF

If $L_g h \equiv 0$ (the input does not appear in $\dot h$), the basic CBF condition cannot constrain $u$. This happens for position limits on systems actuated through acceleration (relative degree 2). **Higher-order CBFs (HOCBF)** define a chain of functions:

$$\psi_0(x) = h(x), \qquad \psi_i(x) = \dot\psi_{i-1}(x) + \alpha_i\big(\psi_{i-1}(x)\big), \quad i = 1,\dots,r-1,$$

and require the last condition to be input-dependent and non-negative:

$$L_f^{\,r}h + L_gL_f^{\,r-1}h\,u + \text{(lower-order terms)} + \alpha_r\big(\psi_{r-1}\big) \ge 0.$$

**Example (double integrator, position limit).** For $\dot p = v$, $\dot v = a$, $h = p_{\max} - p$, $\alpha_1 = \alpha_1\cdot(\,\cdot\,)$, $\alpha_2 = \alpha_2\cdot(\,\cdot\,)$ linear:

$$\psi_1 = -v + \alpha_1(p_{\max}-p), \qquad \dot\psi_1 + \alpha_2\psi_1 \ge 0 \;\Longleftrightarrow\; a \le -(\alpha_1+\alpha_2)\,v + \alpha_1\alpha_2\,(p_{\max}-p).$$

**Exponential CBF (ECBF)** is the linear special case in which the chain is a pole-placement condition on the derivatives of $h$, with the characteristic polynomial having real negative roots.

### Robustness: Disturbances, Sampling, and Model Error

**Additive bounded disturbance.** For $\dot x = f + g u + d$ with $\|d\|\le \bar d$, a worst-case (input-to-state-safe-style) condition is

$$L_f h(x) + L_g h(x)\,u - \|\nabla h(x)\|\,\bar d + \alpha\big(h(x)\big) \ge 0.$$

It is conservative but gives a guarantee for every admissible $d$.

**Sampled-data implementation.** A real controller holds $u$ constant over a period $T_s$ (zero-order hold). The continuous-time inequality is enforced only at sampling instants, so $h$ can dip below zero *between* samples. Standard remedies:

- Tighten the constraint with a margin $\epsilon \approx \mathrm{Lip}\cdot T_s$ that bounds the change of $\dot h + \alpha(h)$ over one period.
- Use a **discrete-time CBF**: $h\big(x_{k+1}\big) - h(x_k) \ge -\gamma\,h(x_k)$ with $0<\gamma\le 1$, evaluated on the discretized model.
- Inflate the safe set (a buffer layer around obstacles or limits).

**Model uncertainty.** Practical approaches include robust CBFs (bounds on parameter error), adaptive CBFs (online parameter estimation), and learned error models (Gaussian processes or neural networks) whose confidence bounds are folded into the constraint. [Inference] Guarantees from learned components depend on the validity of the assumed error bound, which is hard to certify for out-of-distribution states.

### Constructing a Barrier Function

| Method | Idea | Notes |
| --- | --- | --- |
| Signed distance / geometric | $h$ = distance to obstacle minus radius, or $r^2 - \|x-c\|^2$ form | Simple, common for collision avoidance |
| Physical limit | $h = x_{\max} - x$ for pressure, temperature, joint angle | Often relative degree $\ge 2$ |
| Speed-dependent separation | $h = D - T_h v - d_0$ (headway, braking distance) | Models stopping distance |
| Sum-of-squares / LMI | Polynomial $h$ found via convex programming | Scales poorly with state dimension |
| Hamilton-Jacobi reachability | Value function whose zero level set bounds the *maximal* safe set | Exact but costly in high dimension |
| Learned CBF | Neural network trained on safe/unsafe data | Needs verification of the CBF condition |

A *valid* CBF requires the safe-input set at every point of $\mathcal{D}$ to be non-empty. A natural geometric $h$ is often **not** a valid CBF for systems with limited control authority (for example, a fast vehicle with bounded braking approaching a wall); a *safe* set must then be shrunk to the **controlled-invariant** subset where stopping is still possible.

### Alternatives and Complements

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| CBF-QP filter | Instantaneous inequality, convex QP | Cheap, myopic (no lookahead), deadlock-prone |
| MPC-based (predictive) safety filter | Solve a finite-horizon problem that tracks $u_{\mathrm{nom}}$ with safety constraints and a terminal safe set | Lookahead, more compute |
| Hamilton-Jacobi reachability filter | Switch to a safe control when the state nears the unsafe-reachable boundary | Exact, limited to low dimension |
| Simplex / runtime assurance (RTA) | Monitor + switch to a verified backup controller | Simple to certify, can be abrupt |
| Shielding (discrete) | Automaton-based action masking | Suited to discrete-event systems |

### Architecture Diagrams

```mermaid
flowchart LR
    R[Reference / Planner] --> NC[Nominal Controller: PID / MPC / RL policy]
    NC -->|u_nom| SF[Safety Filter: CBF-QP]
    ST[State Estimate x] --> SF
    ST --> NC
    SF -->|u_star| ACT[Actuators]
    ACT --> PL[Plant]
    PL --> SEN[Sensors / State Estimator]
    SEN --> ST
    SF -. "h(x), slack, intervention flag" .-> MON[Monitoring / Logging / Digital Twin]
```

```mermaid
flowchart TD
    A[Start of control tick] --> B[Read state estimate x]
    B --> C[Compute u_nom]
    C --> D["Evaluate h(x), L_f h, L_g h"]
    D --> E{"L_f h + L_g h u_nom + alpha(h) >= 0 ?"}
    E -- Yes --> F[Apply u_nom unchanged]
    E -- No --> G[Solve CBF-QP]
    G --> H{Feasible?}
    H -- Yes --> I[Apply u_star]
    H -- No --> J[Fallback: safe stop / backup controller]
    F --> K[Log h, intervention = 0]
    I --> L[Log h, intervention = 1]
    J --> M[Raise fault event]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>CBF Safety Filter Geometry (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">CBF Safety Filter Geometry (svg_diagram)</text>
<rect x="20" y="40" width="600" height="240" fill="#eef7ee" stroke="#2ca02c" stroke-dasharray="6,4" />
<text x="30" y="58" fill="#2ca02c">Safe set C: h(x) &gt;= 0</text>
<circle cx="470" cy="160" r="70" fill="#fbe9e9" stroke="#d62728" stroke-width="2" />
<text x="470" y="164" text-anchor="middle" fill="#d62728">Unsafe: h &lt; 0</text>
<text x="470" y="244" text-anchor="middle" fill="#d62728">boundary h = 0</text>
<circle cx="330" cy="160" r="5" fill="#333" />
<text x="318" y="182" fill="#333">x</text>
<line x1="330" y1="160" x2="400" y2="160" stroke="#d62728" stroke-width="2.5" marker-end="url(#arrR)" />
<text x="338" y="150" fill="#d62728">u_nom</text>
<line x1="330" y1="160" x2="395" y2="118" stroke="#2ca02c" stroke-width="2.5" marker-end="url(#arrG)" />
<text x="372" y="106" fill="#2ca02c">u* (filtered)</text>
<line x1="330" y1="160" x2="290" y2="160" stroke="#1f77b4" stroke-width="2" marker-end="url(#arrB)" />
<text x="236" y="150" fill="#1f77b4">grad h (normal)</text>
<text x="30" y="270" fill="#444">Schematic: filter removes the component of u_nom that violates grad h . u + alpha(h) &gt;= 0.</text>
</svg>

### Implementation Example (Python)

Two demonstrations follow. **Demo 1** is a 2-D single integrator ($\dot x = u$) with a circular obstacle, $h(x) = \|x - c\|^2 - r^2$, $L_fh = 0$, $L_gh = 2(x-c)^\top$, $\alpha(h)=\gamma h$, filtered by the closed-form projection. **Demo 2** is a double integrator with a position limit enforced by the HOCBF bound derived above. Both use Euler integration at $\Delta t = 1$ ms.

**Example**

```python
import numpy as np

# ---------- Demo 1: 2-D single integrator, circular obstacle, closed-form CBF-QP ----------
def run_obstacle(c, r=0.5, gamma=2.0, k=1.0, dt=1e-3, T=20.0, filtered=True):
    xg = np.array([4.0, 0.0]); x = np.array([0.0, 0.0])
    hmin, active, reach_t = np.inf, 0, None
    for i in range(int(T / dt)):
        u = -k * (x - xg)                      # nominal go-to-goal law
        h = (x - c) @ (x - c) - r**2           # CBF candidate
        a = 2.0 * (x - c)                      # L_g h  (L_f h = 0)
        s = a @ u + gamma * h                  # constraint slack: a'u + alpha(h) >= 0
        if filtered and s < 0:                 # closed-form solution of the single-constraint QP
            u = u - (s / (a @ a)) * a; active += 1
        hmin = min(hmin, h)
        x = x + dt * u
        if reach_t is None and np.linalg.norm(x - xg) < 0.05:
            reach_t = (i + 1) * dt
    return hmin, np.linalg.norm(x - xg), active * dt, reach_t

print("Demo 1: obstacle avoidance (r=0.5, gamma=2.0, k=1.0)")
for name, c in [("offset obstacle c=(2,0.05)", np.array([2.0, 0.05])),
                ("on-axis obstacle c=(2,0)", np.array([2.0, 0.0]))]:
    for filt in (False, True):
        hmin, dgoal, tact, treach = run_obstacle(c, filtered=filt)
        print(f"{name:28s} filter={str(filt):5s} min_h={hmin:+.4f} dist_to_goal_end={dgoal:.4f} "
              f"t_filter_active={tact:.2f}s t_reach(0.05)={treach}")

# ---------- Demo 2: double integrator, position limit p <= pmax, HOCBF (relative degree 2) ----------
def run_hocbf(a1=2.0, a2=2.0, pmax=10.0, pref=12.0, k1=4.0, k2=3.0, dt=1e-3, T=20.0, filtered=True):
    p, v = 0.0, 0.0; pm = -np.inf; active = 0
    for i in range(int(T / dt)):
        an = k1 * (pref - p) - k2 * v                          # nominal PD toward unsafe reference
        amax = -(a1 + a2) * v + a1 * a2 * (pmax - p)           # HOCBF upper bound on acceleration
        a = an
        if filtered and an > amax:
            a = amax; active += 1
        p, v = p + dt * v + 0.5 * dt**2 * a, v + dt * a
        pm = max(pm, p)
    return pm, p, v, active * dt

print("\nDemo 2: HOCBF position limit pmax=10 (alpha1=alpha2=2), nominal reference 12")
for filt in (False, True):
    pm, p, v, tact = run_hocbf(filtered=filt)
    print(f"filter={str(filt):5s} max_p={pm:.4f} final_p={p:.4f} final_v={v:+.2e} t_filter_active={tact:.2f}s")
```

**Output**

```text
Demo 1: obstacle avoidance (r=0.5, gamma=2.0, k=1.0)
offset obstacle c=(2,0.05)   filter=False min_h=-0.2475 dist_to_goal_end=0.0000 t_filter_active=0.00s t_reach(0.05)=4.38
offset obstacle c=(2,0.05)   filter=True  min_h=+0.0999 dist_to_goal_end=0.0000 t_filter_active=1.80s t_reach(0.05)=5.472
on-axis obstacle c=(2,0)     filter=False min_h=-0.2500 dist_to_goal_end=0.0000 t_filter_active=0.00s t_reach(0.05)=4.38
on-axis obstacle c=(2,0)     filter=True  min_h=+0.0000 dist_to_goal_end=2.5000 t_filter_active=20.00s t_reach(0.05)=None

Demo 2: HOCBF position limit pmax=10 (alpha1=alpha2=2), nominal reference 12
filter=False max_p=12.3403 final_p=12.0000 final_v=+3.35e-12 t_filter_active=0.00s
filter=True  max_p=10.0000 final_p=10.0000 final_v=+3.46e-13 t_filter_active=20.00s
```

**Key Points (interpretation)**

- **Unfiltered**, the nominal controller drives straight through the obstacle ($\min h \approx -0.25$) and overshoots the position limit (max $p \approx 12.34$).
- **Filtered, offset obstacle**: $h$ stays positive ($\min h \approx +0.10$), the robot slides around the obstacle and still reaches the goal, at a cost of about 1.1 s of extra travel time (5.47 s vs. 4.38 s); the filter is active for about 1.8 s.
- **Filtered, on-axis obstacle**: safety holds ($h \to 0$ at the boundary) but the robot **stalls** at distance 2.5 from the goal. This is the deadlock described above; the filter keeps the system safe and does not guarantee progress.
- **HOCBF**: the position never exceeds the limit (max $p$ is 10.0000 to four decimals) and converges to the limit smoothly with velocity approaching zero.
- Values depend on gains, $\gamma$, $\alpha_i$, integration step, and plant; the on-axis stall is sensitive to exact symmetry, and numerical noise or any lateral disturbance can break it.

### Industry 4.0 and CPS Applications

| Application | Example barrier $h(x)$ | Notes |
| --- | --- | --- |
| Collaborative robot (human-robot separation) | $h = d_{\mathrm{hr}} - d_{\mathrm{stop}}(v) $ | Aligns with speed-and-separation monitoring concepts in ISO/TS 15066 |
| AGV / AMR fleet collision avoidance | $h_{ij} = \|p_i - p_j\|^2 - d_{\min}^2$ per pair | Multiple constraints, decentralized or centralized QP |
| UAV / drone geofencing | $h = $ signed distance to the flight volume | Often relative degree 2 |
| Adaptive cruise control / platooning | $h = D - T_h v - d_0$ | Minimum headway with speed-dependent distance |
| Process control (reactor, boiler) | $h = T_{\max} - T$, $h = P_{\max} - P$ | Limits on states that respond slowly (high relative degree) |
| Learned/RL controller on shop floor | Any of the above | Filter provides a safety envelope around an unverified policy |
| Joint / torque limits in manipulators | $h = q_{\max} - q$ (HOCBF) | Combine with velocity limits |

**Deployment considerations**

- **Real-time execution**: a single-constraint filter has closed form (microseconds); multi-constraint QPs use embeddable solvers (for example OSQP with generated code, qpOASES) and need a worst-case execution time analysis.
- **Fixed-rate scheduling**: run the filter in the same task as the control loop (PLC scan cycle or real-time edge task) so that the sampled-data margin is well defined.
- **Fallback path**: when the QP is infeasible or the state estimate is invalid, command a certified backup (controlled stop, brake, torque off).
- **Observability**: log $h(x)$, the intervention flag, and the correction $\|u^\star - u_{\mathrm{nom}}\|$; the intervention rate is a useful KPI for tuning the nominal controller and for detecting model drift.
- **Digital twin**: replay logged states to evaluate alternative barrier functions and gains before deployment.
- **Certification**: a CBF guarantee is a mathematical argument conditional on the model and bounds; mapping it onto functional-safety requirements (for example IEC 61508 or ISO 13849 safety integrity or performance levels) requires separate hardware and software assurance. [Inference] A software CBF filter on a general-purpose platform is generally used as a complementary protection layer, not as a replacement for a certified safety function.

### Design Procedure

1. **Define safety** in terms of states: obstacles, limits, separation distances, process bounds.
2. **Choose $h(x)$** and compute its relative degree with respect to each input.
3. **Select the extended class-$\mathcal K$ function** $\alpha$ (or the HOCBF chain $\alpha_1,\dots,\alpha_r$).
4. **Check admissibility**: confirm that safe inputs exist within the actuator limits $U$ on the intended safe set (shrink $\mathcal C$ if not).
5. **Add robustness margins** for disturbances, estimation error, and sampling period.
6. **Formulate the QP** (objective weights $W$, constraint list, optional slacks on non-safety constraints only).
7. **Handle infeasibility** with a prioritized fallback and fault reporting.
8. **Address deadlock** at the planner level (waypoints, perturbations, or alternative nominal laws).
9. **Validate** in simulation with disturbances and delays, then with hardware-in-the-loop; confirm min $h$ across scenarios.
10. **Deploy and monitor** the intervention rate and the margin $\min h$ online.

### Common Pitfalls

- **Slack on the safety constraint**: relaxing the CBF inequality removes the guarantee; use slack only on performance objectives.
- **Relative-degree mismatch**: a first-order CBF on an acceleration-actuated system gives $L_gh = 0$ and an inactive constraint.
- **Ignoring input limits**: a CBF computed without actuator bounds can be infeasible exactly when it is needed most.
- **State estimation error**: the filter protects the *estimated* state; add margins reflecting estimator covariance.
- **Sampling between ticks**: with large $T_s$ or fast dynamics, intersample violations occur; use margins or discrete-time CBFs.
- **Conflicting constraints**: several barriers can be jointly infeasible (for example narrow corridors with multiple robots).
- **Overly conservative $\alpha$ or inflated sets**: the system becomes timid and throughput drops.
- **Non-smooth $h$** (for example a minimum over several obstacles): the Lipschitz and invariance arguments need care; smooth approximations such as log-sum-exp are common.

**Conclusion**

Control barrier functions convert a safety specification into a per-state linear constraint on the control input, and a CBF-QP safety filter enforces it with minimal deviation from any nominal controller, learned or classical. In the numerical examples the filter prevented both an obstacle penetration and a position-limit overshoot that the unfiltered controllers produced, while exposing the principal limitation of this class of method: safety is ensured and progress toward the goal is not (the on-axis stall). Real deployments depend on valid barrier construction, adequate actuator authority, sampled-data margins, state-estimation quality, and a deterministic fallback for infeasibility.

**Related Topics**

- Control Lyapunov functions and CLF-CBF quadratic programs
- Higher-order and exponential CBFs for high relative degree
- Discrete-time CBFs and sampled-data safety
- Robust, adaptive, and input-to-state-safe CBFs
- Learning-based CBFs and neural barrier certificates
- Hamilton-Jacobi reachability and viability kernels
- Predictive (MPC-based) safety filters and runtime assurance (Simplex)
- Multi-agent and decentralized CBFs for AGV and drone fleets
- Safety in reinforcement learning (shielding, safe exploration)
- Functional safety standards (IEC 61508, ISO 13849) and mapping of software safety filters to safety functions