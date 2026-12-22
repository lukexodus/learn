## Gain Scheduling and Linear Parameter Varying Control


Gain scheduling and Linear Parameter Varying (LPV) control extend linear control design to systems whose dynamics change with the operating condition. A controller is designed for a family of linear models indexed by a measurable **scheduling variable** $\rho$ (for example payload, speed, temperature, or dynamic pressure). Its gains then adapt as $\rho$ changes. Classical gain scheduling does this heuristically by interpolating a set of local designs. LPV control gives the family a formal model class, $\dot x = A(\rho)x + B(\rho)u$, and synthesizes the scheduled controller with stability and performance guarantees, typically through linear matrix inequalities (LMIs).

### Overview and Motivation

Many industrial plants are linear at any fixed operating point, but the parameters of that linear model move with load, speed, configuration, or process state. A single fixed controller must either be conservative (detuned for the worst case) or accept performance loss away from its tuning point.

**Key Points**

- **Gain scheduling** switches or interpolates among local linear controllers according to a measured scheduling signal. It reuses well-understood linear design tools and runs cheaply on PLCs and drives.
- **LPV control** models the plant as a linear system whose matrices depend on $\rho(t)$. It provides systematic synthesis with guarantees for the whole parameter range, including bounds on how fast $\rho$ may vary.
- **Frozen-parameter stability does not imply time-varying stability.** Performance and stability claims for scheduled controllers must account for the *rate* of parameter variation.
- Scheduling variables should be measurable, ideally exogenous, and capture the dominant nonlinearity. Variables that depend on the plant state create "hidden coupling" effects.
- Typical CPS applications: robot and AGV payload changes, wind-turbine pitch control versus wind speed, engine and powertrain control, pH and other nonlinear-gain process loops, flight control versus Mach and altitude, and drives with varying inertia.

### Foundations

#### Equilibrium Families and Local Linearization

Consider a nonlinear plant $\dot x = f(x,u,\rho)$. For each constant value of $\rho$ there is an **equilibrium family** $(x_e(\rho), u_e(\rho))$ satisfying $f(x_e,u_e,\rho) = 0$. The local linear model about it uses the deviations $\delta x = x - x_e(\rho)$ and $\delta u = u - u_e(\rho)$:

$$\delta\dot x = A(\rho)\,\delta x + B(\rho)\,\delta u, \qquad A(\rho)=\frac{\partial f}{\partial x}\Big|_{(x_e,u_e,\rho)},\quad B(\rho)=\frac{\partial f}{\partial u}\Big|_{(x_e,u_e,\rho)}$$

A scheduled controller typically has the form $u = u_e(\rho) + K(\rho)\,(x - x_e(\rho))$. When $\rho$ changes with time, $x_e(\rho(t))$ moves as well, which adds a term proportional to $\partial x_e/\partial\rho \cdot \dot\rho$ that the frozen model ignores. This is one reason the design assumes $\rho$ varies slowly.

#### Choosing Scheduling Variables

| Criterion | Reason |
| --- | --- |
| Measurable or reliably estimated in real time | The controller must know $\rho$ at every sample |
| Captures the dominant plant variation | Otherwise residual nonlinearity is left unscheduled |
| Varies slowly relative to closed-loop dynamics | Frozen-parameter design remains valid |
| Preferably exogenous (payload, wind speed, ambient temperature) | Avoids feedback of the plant's own state through the scheduler |
| Low dimension (one or two variables) | Grid size and lookup tables grow exponentially with dimension |

#### LPV Models

An LPV system has the form

$$\dot x = A(\rho)\,x + B(\rho)\,u, \qquad y = C(\rho)\,x + D(\rho)\,u, \qquad \rho(t)\in\mathcal P,\ \ \dot\rho(t)\in\dot{\mathcal P}$$

where the parameter set $\mathcal P$ and rate set $\dot{\mathcal P}$ are known. The system is linear for any given trajectory $\rho(t)$, but the matrices change with time.

| LPV model class | Structure | Use |
| --- | --- | --- |
| Affine | $A(\rho) = A_0 + \sum_i \rho_i A_i$ | Simple parameter dependence |
| Polytopic | $A(\rho) = \sum_i \alpha_i(\rho) A_i,\ \alpha_i\ge 0,\ \sum\alpha_i=1$ | Vertex-based LMI conditions |
| Linear fractional transformation (LFT) | $\mathcal F_u(M,\Delta(\rho))$ with $\Delta = \mathrm{diag}(\rho_i I)$ | Rational parameter dependence |
| Grid-based | Matrices stored at grid points | Arbitrary dependence, gridded LMIs |
| Quasi-LPV | $\rho$ is a function of the state | Embeds nonlinear systems |

**Quasi-LPV embedding example.** For a pendulum-type joint $J\ddot q + b\dot q + mgl\sin q = \tau$, write $\sin q = \mathrm{sinc}(q)\cdot q$ and define $\rho = \mathrm{sinc}(q) = \sin q/q$. Then

$$\dot x = \begin{bmatrix} 0 & 1 \\ -\dfrac{mgl\,\rho}{J} & -\dfrac{b}{J}\end{bmatrix} x + \begin{bmatrix}0\\ 1/J\end{bmatrix}\tau$$

For $\lvert q\rvert \le \pi$ we have $\rho\in[0,1]$, a two-vertex polytope with a constant $B$ matrix. Because $\rho$ depends on the state, the LPV guarantees apply as long as the true trajectory satisfies the assumed bounds on $\rho$ and $\dot\rho = \frac{d\,\mathrm{sinc}(q)}{dq}\dot q$.

### Classical Gain Scheduling

#### Design Procedure

```mermaid
flowchart TD
    A["Identify scheduling variable rho and its range"] --> B["Choose operating points covering the range"]
    B --> C["Linearize or identify local plant models G(rho_i)"]
    C --> D["Design a local controller K_i for each model with a common structure and spec"]
    D --> E["Interpolate or switch: K(rho) from the K_i"]
    E --> F["Check frozen-parameter performance across a fine grid"]
    F --> G["Nonlinear simulation with realistic rho(t) and rate"]
    G --> H{"Specs met including worst-case rate?"}
    H -- "No" --> I["Refine grid, slow the scheduling, or move to LPV synthesis"]
    I --> D
    H -- "Yes" --> J["Implement as lookup tables, validate with hardware in the loop"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 280" width="620" height="280" role="img">
<title>Gain-scheduled control architecture (svg_diagram)</title>
<text x="310" y="18" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Gain-Scheduled Control Architecture (svg_diagram)</text>
<rect x="160" y="40" width="170" height="45" rx="6" fill="none" stroke="#2a7ae2" stroke-width="2" />
<text x="245" y="60" text-anchor="middle" font-size="12" fill="currentColor">Scheduler</text>
<text x="245" y="76" text-anchor="middle" font-size="11" fill="currentColor">lookup + interpolation</text>
<rect x="420" y="40" width="170" height="45" rx="6" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="505" y="60" text-anchor="middle" font-size="12" fill="currentColor">Scheduling signal ρ(t)</text>
<text x="505" y="76" text-anchor="middle" font-size="11" fill="currentColor">measured or estimated</text>
<rect x="170" y="130" width="150" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="245" y="156" text-anchor="middle" font-size="12" fill="currentColor">Controller K(ρ)</text>
<text x="245" y="173" text-anchor="middle" font-size="11" fill="currentColor">gains vary with ρ</text>
<rect x="380" y="130" width="130" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="445" y="156" text-anchor="middle" font-size="12" fill="currentColor">Plant</text>
<text x="445" y="173" text-anchor="middle" font-size="11" fill="currentColor">G(ρ)</text>
<circle cx="90" cy="160" r="12" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="84" y="164" font-size="12" fill="currentColor">+</text>
<text x="96" y="182" font-size="12" fill="currentColor">−</text>
<line x1="10" y1="160" x2="76" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<text x="10" y="150" font-size="11" fill="currentColor">r</text>
<line x1="102" y1="160" x2="168" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<line x1="320" y1="160" x2="378" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<line x1="510" y1="160" x2="600" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<text x="590" y="150" font-size="11" fill="currentColor">y</text>
<path d="M550,160 L550,245 L90,245 L90,174" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<line x1="245" y1="85" x2="245" y2="128" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<text x="255" y="112" font-size="11" fill="currentColor">K(ρ)</text>
<line x1="420" y1="62" x2="332" y2="62" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsarr)" />
<line x1="460" y1="128" x2="460" y2="87" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#gsarr)" />
<text x="470" y="112" font-size="10" fill="currentColor">plant variable (if endogenous)</text>
<text x="320" y="268" text-anchor="middle" font-size="11" fill="currentColor">Outer feedback loop unchanged; only the gains are modulated by ρ</text>
</svg>

#### Interpolation Strategies

| Method | Description | Notes |
| --- | --- | --- |
| Gain interpolation | $K(\rho) = \sum_i w_i(\rho)K_i$ | Natural for static state feedback or PID gains in a common structure |
| Controller-matrix interpolation | Interpolate $(A_c,B_c,C_c,D_c)$ | Valid only if all local controllers are in a consistent state realization (for example observer or canonical form) |
| Output blending | $u = \sum_i w_i(\rho)\,u_i$ with local controllers run in parallel | Avoids realization issues but costs computation |
| Switching with hysteresis | Select the controller by region | Simple, but needs bumpless transfer |
| Takagi–Sugeno / fuzzy | Membership-weighted local controllers | Smooth blending, analysis via LMIs |
| Fitted functions | Polynomial or spline fits of gains versus $\rho$ | Compact; risk of poor extrapolation outside the grid |

Interpolating the gains of dynamic controllers designed independently in different coordinates can produce a blended controller with no relation to either design. State-space consistency is the main practical trap here.

#### Implementation Notes

- Store gains in lookup tables with linear or spline interpolation. Clamp $\rho$ to the validated range and rate-limit it.
- **Incremental (velocity-form) PI** reduces bumps when gains change:

$$u_k = u_{k-1} + K_p(\rho_k)\,(e_k - e_{k-1}) + K_i(\rho_k)\,T_s\,e_k$$

- Use anti-windup (back-calculation or conditional integration) and keep integrator states consistent across gain changes.
- Add hysteresis or a minimum dwell time when switching between local controllers.
- Filter noisy scheduling signals before they enter the lookup. An unfiltered noisy $\rho$ injects noise into the gains themselves.

#### Worked Example: Scheduled PD for a Payload-Dependent Joint

**Example**

A joint with payload mass $m$ has inertia $J(m) = J_0 + r^2 m$:

$$J(m)\,\ddot\theta + b\,\dot\theta = \tau, \qquad J_0 = 1,\ r^2 = 0.5,\ b = 0.5$$

The payload $m\in[0,6]$ is measured, so $J\in[1,4]$ kg·m². The PD law is $\tau = K_p(1-\theta) - K_d\dot\theta$ for a unit step. Matching the closed-loop polynomial $J(s^2 + 2\zeta\omega_n s + \omega_n^2)$ with $\omega_n = 6$ rad/s and $\zeta = 1$ gives the scheduled gains

$$K_p(m) = J(m)\,\omega_n^2, \qquad K_d(m) = 2\zeta\omega_n J(m) - b$$

The fixed controller uses the same formulas at the mid-range inertia $J_{nom} = 2$ ($K_p = 72$, $K_d = 23.5$). Three scenarios are run: $m = 0$, $m = 6$, and a payload ramp from 0 to 6 between $t = 0.3$ s and $1.3$ s. The simulation uses RK4 at 1 ms and ignores the $\dot J\dot\theta$ momentum term during the ramp. Torque saturation is not modeled.

```python
import numpy as np

# Plant: J(m) * theta'' + b * theta' = tau, with payload-dependent inertia J(m) = J0 + r2*m
J0, r2, b = 1.0, 0.5, 0.5
wn, zeta = 6.0, 1.0           # design bandwidth / damping (scheduled design)
J_nom = 2.0                   # inertia used to tune the FIXED controller
dt, T = 1e-3, 3.0

def J_of(m): return J0 + r2*m

def gains_scheduled(m):
    J = J_of(m)                                  # scheduling variable: measured payload mass m
    return J*wn**2, 2*zeta*wn*J - b              # Kp(m), Kd(m)

def gains_fixed(m):
    return J_nom*wn**2, 2*zeta*wn*J_nom - b

def payload(scn, t):
    if scn == "A: m = 0 (J = 1)": return 0.0
    if scn == "B: m = 6 (J = 4)": return 6.0
    return float(np.clip((t - 0.3)/1.0, 0.0, 1.0))*6.0     # C: payload picked up during the move

def run(gains, scn):
    th, w = 0.0, 0.0
    n = int(T/dt); out = np.zeros((n, 3))
    for k in range(n):
        t = k*dt; m = payload(scn, t)
        Kp, Kd = gains(m)
        tau = Kp*(1.0 - th) - Kd*w                # unit step in position reference at t = 0
        def f(th, w, tau): return w, (tau - b*w)/J_of(m)
        k1 = f(th, w, tau)
        k2 = f(th + 0.5*dt*k1[0], w + 0.5*dt*k1[1], tau)
        k3 = f(th + 0.5*dt*k2[0], w + 0.5*dt*k2[1], tau)
        k4 = f(th + dt*k3[0], w + dt*k3[1], tau)
        th += dt/6*(k1[0] + 2*k2[0] + 2*k3[0] + k4[0])
        w  += dt/6*(k1[1] + 2*k2[1] + 2*k3[1] + k4[1])
        out[k] = [t, th, tau]
    return out

def metrics(o):
    t, y, tau = o[:,0], o[:,1], o[:,2]
    os_ = max(0.0, (y.max() - 1.0)*100)
    outside = np.where(np.abs(y - 1.0) > 0.02)[0]
    ts = t[outside[-1]] if len(outside) else 0.0
    return os_, ts, np.abs(tau).max()

print(f"{'scenario':20s} {'controller':10s} {'overshoot %':>12s} {'2% settle [s]':>14s} {'peak |tau|':>11s}")
for scn in ("A: m = 0 (J = 1)", "B: m = 6 (J = 4)", "C: payload ramp"):
    for name, g in (("fixed", gains_fixed), ("scheduled", gains_scheduled)):
        os_, ts, pk = metrics(run(g, scn))
        print(f"{scn:20s} {name:10s} {os_:12.2f} {ts:14.3f} {pk:11.1f}")
```

**Output**

| Scenario | Controller | Overshoot (%) | 2% settling time (s) | Peak $\lvert\tau\rvert$ (N·m) |
| --- | --- | --- | --- | --- |
| A: $m=0$ ($J=1$) | fixed | 0.00 | 1.165 | 72.0 |
| A: $m=0$ ($J=1$) | scheduled | 0.00 | 0.971 | 36.0 |
| B: $m=6$ ($J=4$) | fixed | 4.32 | 1.402 | 72.0 |
| B: $m=6$ ($J=4$) | scheduled | 0.00 | 0.971 | 144.0 |
| C: payload ramp | fixed | 0.37 | 0.982 | 72.0 |
| C: payload ramp | scheduled | 0.00 | 0.971 | 36.0 |

**Interpretation**

- With fixed gains, the light joint is overdamped ($\zeta \approx 1.41$, slower) and the heavy joint is underdamped ($\zeta \approx 0.71$, 4.3% overshoot, 1.40 s settling).
- The scheduled controller gives the same critically damped response in every scenario, with a 2% settling time of about 0.97 s.
- The price is control effort: peak torque scales with $J$ (36 to 144 N·m for the same step). With actuator limits, the bandwidth itself should also be scheduled ($\omega_n$ lowered at high payload), or the reference shaped.
- In scenario C the scheduled controller tracks the changing payload because $m$ is measured. A lag or error in the payload estimate would degrade this. These numbers depend on the model, step size, and the omitted $\dot J$ term.

### Stability Considerations

#### The Frozen-Parameter Pitfall

Designing a stable controller at each fixed $\rho$ does not guarantee stability when $\rho$ varies. A classical counterexample is

$$\dot x = A(t)\,x, \qquad A(t) = \begin{bmatrix} -1 + \alpha\cos^2 t & 1 - \alpha\sin t\cos t \\ -1 - \alpha\sin t\cos t & -1 + \alpha\sin^2 t \end{bmatrix}$$

For $\alpha = 1.5$ the eigenvalues of $A(t)$ have real part $(\alpha-2)/2 = -0.25$ for every $t$ (every frozen system is stable). Nevertheless, the exact solution is

$$x(t) = e^{(\alpha-1)t}\begin{bmatrix}\cos t \\ -\sin t\end{bmatrix}$$

which grows like $e^{0.5t}$. A numerical check gave $\max \mathrm{Re}\,\lambda(A(t)) = -0.2500$ over a full period and $\lVert x(10)\rVert = 148.41 = e^{5}$ from $x(0) = (1, 0)$.

#### Slow-Variation Conditions

For $\dot x = A(\rho(t))x$ with each frozen $A(\rho)$ uniformly Hurwitz (all eigenvalues in the open left half-plane) and $A$ smooth and bounded, there exists a threshold $\delta > 0$ such that $\lVert\dot A(t)\rVert < \delta$ guarantees stability of the time-varying system. The threshold is system-dependent and can be small. The theorem justifies scheduling on slowly varying signals but gives no assurance for fast variation. The LPV analysis below makes the dependence on $\dot\rho$ explicit.

#### Hidden Coupling

If $\rho$ is computed from the plant state (for example scheduling on the controlled output), the interaction between the scheduler and the plant dynamics adds terms that the frozen linearization omits. The standard cautions are to prefer exogenous variables, to bound $\dot\rho$ using the plant limits, and to verify with nonlinear simulation.

### LPV Control

#### Quadratic Stability and Parameter-Dependent Lyapunov Functions

An LPV system is **quadratically stable** if one $P = P^T > 0$ satisfies

$$A(\rho)^T P + P\,A(\rho) < 0 \quad \text{for all } \rho\in\mathcal P$$

This guarantees stability under arbitrarily fast parameter variation but can be conservative. For a polytopic $A(\rho) = \sum_i \alpha_i A_i$, it suffices to check the vertices $A_i$ (the inequality is convex in $A$). A less conservative **parameter-dependent Lyapunov function** $V = x^T P(\rho) x$ requires

$$A(\rho)^T P(\rho) + P(\rho)\,A(\rho) + \dot P < 0, \qquad \dot P = \sum_k \frac{\partial P}{\partial\rho_k}\,\dot\rho_k$$

so bounds on $\dot\rho$ enter the conditions.

#### Induced $\mathcal L_2$ Performance

For $\dot x = A(\rho)x + B(\rho)w$, $z = C(\rho)x + D(\rho)w$, the induced $\mathcal L_2$ gain from $w$ to $z$ is below $\gamma$ if there is $P(\rho) > 0$ with

$$\begin{bmatrix} A^TP + PA + \dot P & PB & C^T \\ B^TP & -\gamma I & D^T \\ C & D & -\gamma I \end{bmatrix} < 0$$

holding for all admissible $(\rho,\dot\rho)$. This LPV bounded real lemma underlies $\mathcal H_\infty$-style LPV synthesis.

#### State-Feedback Synthesis

For the closed loop $A_{cl} = A(\rho) + B(\rho)K(\rho)$ with $Q = P^{-1}$ and $Y = KQ$, the Lyapunov condition becomes

$$A(\rho)Q + QA(\rho)^T + B(\rho)Y + Y^TB(\rho)^T - \dot Q < 0, \qquad K(\rho) = Y(\rho)\,Q(\rho)^{-1}$$

For a polytopic plant with **constant** $B$, using a common $Q$ and one $Y_i$ per vertex gives the vertex LMIs

$$A_iQ + QA_i^T + BY_i + Y_i^TB^T < 0, \qquad K(\rho) = \Big(\sum_i \alpha_i(\rho)\,Y_i\Big)Q^{-1}$$

The scheduled gain is then the same convex combination as the plant. If $B$ depends on $\rho$, the closed-loop matrix is no longer affine in the $\alpha_i$ and the vertex LMIs are not sufficient. Standard remedies are an input pre-filter that makes $B$ constant, or a parameter-dependent formulation.

#### Dynamic Output-Feedback Synthesis

When the full state is unavailable, scheduled $\mathcal H_\infty$ synthesis produces a dynamic controller $K(\rho)$ whose matrices depend on $\rho$. Three formulations are common:

| Formulation | Parameter dependence | Characteristics |
| --- | --- | --- |
| Polytopic | Vertices of $\mathcal P$ | Controller is a convex combination of vertex controllers; tractable LMIs |
| LFT-based | $\Delta(\rho)=\mathrm{diag}(\rho_iI)$, scaling matrices | Handles rational dependence; arbitrary rate-bounded or unbounded variation |
| Grid-based | LMIs on a $\rho$ grid with basis functions for $P(\rho)$ | Flexible and less conservative; rate bounds easily included |

Controllers are evaluated online by interpolation, so implementation resembles classical gain scheduling with certified gains. Toolboxes for LPV and gain-scheduled tuning exist in commercial and academic form, for example MATLAB's tunable gain surfaces and the LPVTools toolbox.

#### Quadratic LMI Template

The template below sets up the vertex LMIs for a mass-spring-damper whose stiffness $k\in[2,10]$ is the scheduling parameter (constant $B$). It is a sketch of the formulation.

```python
import numpy as np, cvxpy as cp

m, c = 1.0, 0.4
k_lo, k_hi = 2.0, 10.0
def A_of(k): return np.array([[0.0, 1.0], [-k/m, -c/m]])
B = np.array([[0.0], [1.0/m]])
verts = [A_of(k_lo), A_of(k_hi)]
n = 2

Q = cp.Variable((n, n), symmetric=True)
Y = [cp.Variable((1, n)) for _ in verts]
eps, alpha = 1e-6, 0.5                 # alpha enforces a minimum decay rate
cons = [Q >> eps*np.eye(n)]
for Ai, Yi in zip(verts, Y):
    M = Ai@Q + Q@Ai.T + B@Yi + Yi.T@B.T
    cons.append(M << -2*alpha*Q)

cp.Problem(cp.Minimize(0), cons).solve()
Qv = Q.value
K_v = [yi.value @ np.linalg.inv(Qv) for yi in Y]

def K_of(k):                           # scheduled gain, linear in the stiffness
    lam = (k - k_lo)/(k_hi - k_lo)
    return (1 - lam)*K_v[0] + lam*K_v[1]
```

[Unverified] This template was not executed in this environment (the optimization package was not installed), and solver behavior and tolerances vary. Check feasibility and closed-loop eigenvalues over a fine $k$ grid before relying on the gains.

#### LPV Modeling Pipeline

1. Derive the nonlinear model and select candidate scheduling variables.
2. Obtain the LPV model by Jacobian linearization over a grid, by quasi-LPV embedding, or by identification. Identification can be **local** (frozen-$\rho$ experiments, then interpolation) or **global** (one experiment with $\rho$ varying, fitting the parameter-dependent model).
3. Reduce the parameter dependence (affine or low-order polynomial) to keep the LMIs tractable.
4. Specify parameter and rate bounds from physical limits.
5. Synthesize, then verify with nonlinear simulation and hardware-in-the-loop.

### Comparison of Related Approaches

| Aspect | Gain scheduling | LPV control | Robust control | Adaptive control |
| --- | --- | --- | --- | --- |
| Handles | Known, measurable variation | Known, measurable variation | Bounded unknown uncertainty | Unknown or drifting parameters |
| Uses online measurement of $\rho$ | Yes | Yes | No | Estimates parameters online |
| Guarantees | Local, heuristic | Certified over $\mathcal P$ and rate set | Certified over uncertainty set | Convergence under conditions |
| Conservatism | Not applicable | Depends on Lyapunov structure | Often high for large sets | Depends on excitation |
| Computation (design) | Low | LMI solve | LMI or $\mu$-synthesis | Low to moderate |
| Computation (online) | Lookup | Interpolation | Fixed gains | Estimation plus control law |

Hybrids are common: a scheduled nominal controller with a robust or adaptive outer layer for the residual uncertainty.

### CPS and Industry 4.0 Patterns

- **Payload and configuration changes** in robots, AGVs, and cranes: payload from load cells or the manufacturing execution system feeds the scheduler.
- **Wind turbines**: pitch-controller gains scheduled on wind speed or rotor speed, because aerodynamic sensitivity changes strongly with operating point.
- **Process loops** with strongly nonlinear gain (pH, heat exchangers): schedule on the process variable or a feed-composition estimate.
- **Drives**: schedule speed-loop gains on measured or estimated inertia, DC-link voltage, or speed region (field weakening).
- **Digital twins** can supply an estimated $\rho$ that is hard to measure, such as tool wear or battery state of charge. The estimate's delay and error then become part of the loop.
- **Integrity of $\rho$** matters in networked systems: scheduling signals delivered over a fieldbus should be validated (range, rate, plausibility), because a corrupted $\rho$ changes the controller gains directly. [Inference] A fallback to a conservative fixed controller on invalid $\rho$ is a common design choice.

### Tuning and Validation Checklist

1. Verify local stability margins at every grid point and at intermediate points.
2. Check smoothness of every gain versus $\rho$; avoid steep gradients between grid nodes.
3. Simulate worst-case $\rho(t)$: maximum rate, steps, and sensor noise on $\rho$.
4. Test transitions: bumpless transfer, anti-windup consistency, and saturation.
5. Include actuator and sensor dynamics and delays in the validation model.
6. Test degraded modes: lost, stale, or out-of-range scheduling signals.
7. For LPV designs, confirm that the assumed parameter and rate sets cover real operation.

### Common Pitfalls

- Relying on frozen-parameter stability alone while $\rho$ moves quickly.
- Scheduling on a variable that depends strongly on the controlled state without checking hidden coupling.
- Interpolating dynamic controllers designed in incompatible coordinates.
- Too coarse a grid, so interpolated gains between nodes perform worse than at the nodes.
- Ignoring actuator limits when scheduling for constant bandwidth (as the torque scaling above shows).
- Applying vertex-LMI gain interpolation when $B$ varies with $\rho$.
- Specifying unrealistically wide rate bounds, which makes LPV synthesis conservative or infeasible.

**Conclusion**

Gain scheduling and LPV control let a single controller structure serve a plant whose dynamics change with a measurable operating variable. Classical scheduling is simple to implement and works well when the scheduling signal varies slowly. The simulation shows constant damping across a 4:1 inertia range at the cost of proportionally larger torque. LPV control supplies the missing theory: parameter-dependent Lyapunov functions, explicit rate bounds, and LMI-based synthesis. The frozen-parameter counterexample is the reminder that gain scheduling without such analysis can fail even when every local design is stable. In CPS deployments, the quality and integrity of the scheduling signal is as important as the controller design.

**Related Topics**

- Linear Matrix Inequalities and Convex Optimization for Control
- $\mathcal H_\infty$ and $\mu$-Synthesis Robust Control
- Takagi–Sugeno Fuzzy Modeling and Control
- LPV System Identification
- Model Reference Adaptive Control
- Switched Systems and Dwell-Time Stability
- Velocity-Based Linearization
- Bumpless Transfer and Anti-Windup Design
- Linear Parameter Varying Model Predictive Control
- Wind Turbine Pitch and Torque Control