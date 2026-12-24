## Linearization and Model Reduction


### Overview

Real robotic and automation systems (manipulators, mobile robots, drives, process plants) are described by nonlinear, high-order dynamic models. Two complementary techniques make such models tractable for analysis and controller design:

- **Linearization** replaces a nonlinear model with a linear one that is valid in a neighborhood of an operating point or trajectory.
- **Model reduction** replaces a high-order model (linear or nonlinear) with a lower-order one that preserves the input-output behavior that matters for the application.

Together they form the standard pipeline: nonlinear physics-based model → linearized model around an operating condition → reduced-order model → controller synthesis → validation on the full nonlinear model.

**Key Points**

- Linearization is local. The approximation error grows with distance from the operating point.
- Model reduction is always relative to a criterion (frequency range, norm, physical states retained).
- Both introduce approximation error that must be validated on the original model. Behavior may vary with system, operating region, and numerical method.

---

### Part I: Linearization

#### 1. State-Space Formulation

A general nonlinear time-invariant system in state-space form:

$$\dot{x} = f(x, u), \qquad y = h(x, u)$$

where $x \in \mathbb{R}^n$ is the state, $u \in \mathbb{R}^m$ the input, $y \in \mathbb{R}^p$ the output, and $f, h$ are continuously differentiable functions.

#### 2. Equilibrium (Operating) Points

An equilibrium $(x_0, u_0)$ satisfies:

$$f(x_0, u_0) = 0$$

The output at equilibrium is $y_0 = h(x_0, u_0)$. Equilibria are found by solving the nonlinear algebraic equations (analytically, or numerically with Newton-type solvers).

**Example (pendulum):** For $\ddot{\theta} = -\frac{g}{l}\sin\theta - \frac{b}{ml^2}\dot\theta + \frac{1}{ml^2}\tau$, with $x = [\theta, \dot\theta]^T$ and $u = \tau$, equilibria at $u_0 = 0$ are $x_0 = [k\pi, 0]^T$. Even $k$ gives the stable (hanging) equilibrium and odd $k$ the unstable (inverted) one.

#### 3. Jacobian Linearization

Define deviation variables:

$$\delta x = x - x_0, \quad \delta u = u - u_0, \quad \delta y = y - y_0$$

Taylor-expanding $f$ and $h$ about $(x_0, u_0)$ and discarding terms of second order and higher gives:

$$\dot{\delta x} = A\,\delta x + B\,\delta u, \qquad \delta y = C\,\delta x + D\,\delta u$$

with Jacobian matrices evaluated at the operating point:

$$A = \left.\frac{\partial f}{\partial x}\right|_{(x_0,u_0)}, \quad B = \left.\frac{\partial f}{\partial u}\right|_{(x_0,u_0)}, \quad C = \left.\frac{\partial h}{\partial x}\right|_{(x_0,u_0)}, \quad D = \left.\frac{\partial h}{\partial u}\right|_{(x_0,u_0)}$$

The resulting model is linear time-invariant (LTI), so the full toolbox of transfer functions, pole placement, LQR, and frequency-domain analysis applies.

**Example (pendulum, continued):**

$$A = \begin{bmatrix} 0 & 1 \\ -\frac{g}{l}\cos\theta_0 & -\frac{b}{ml^2} \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ \frac{1}{ml^2} \end{bmatrix}$$

- At $\theta_0 = 0$: $A_{21} = -g/l$ and the eigenvalues have negative real parts when $b > 0$ (stable).
- At $\theta_0 = \pi$: $A_{21} = +g/l$, giving one positive real eigenvalue (unstable). This is the inverted pendulum used in balancing-robot control.

#### 4. Linearization Along a Trajectory (LTV)

For tracking a nominal trajectory $(x_r(t), u_r(t))$ satisfying $\dot{x}_r = f(x_r, u_r)$, linearization yields a linear time-varying (LTV) system:

$$\dot{\delta x} = A(t)\,\delta x + B(t)\,\delta u, \quad A(t) = \left.\frac{\partial f}{\partial x}\right|_{(x_r(t),u_r(t))}$$

This is the basis of time-varying LQR, trajectory-tracking controllers for mobile robots, and the Extended Kalman Filter (EKF), where the Jacobians are re-evaluated at each estimate.

#### 5. Validity and Stability Implications

**Hartman-Grobman theorem:** if the Jacobian $A$ has no eigenvalues on the imaginary axis (a *hyperbolic* equilibrium), the nonlinear system is locally topologically equivalent to its linearization near $x_0$. Consequences:

| Linearization eigenvalues | Conclusion for nonlinear system |
| --- | --- |
| All $\mathrm{Re}(\lambda_i) < 0$ | Locally asymptotically stable |
| Any $\mathrm{Re}(\lambda_i) > 0$ | Unstable |
| Some $\mathrm{Re}(\lambda_i) = 0$, none positive | Inconclusive; higher-order terms decide |

The region of validity is not given by the linearization itself and must be estimated by simulation or Lyapunov analysis.

#### 6. Feedback Linearization (Contrast)

Jacobian linearization approximates the model. **Feedback linearization** instead cancels nonlinearities exactly through a state transformation and nonlinear feedback. For a robot manipulator:

$$M(q)\ddot{q} + C(q,\dot q)\dot q + g(q) = \tau$$

the computed-torque law

$$\tau = M(q)\,v + C(q,\dot q)\dot q + g(q)$$

yields $\ddot q = v$, a set of decoupled double integrators, provided the model parameters are accurate. It is exact but sensitive to model error, unlike Jacobian linearization, which is approximate but simple.

#### 7. Numerical Linearization

For models without symbolic Jacobians (simulation blocks, black-box plant code), use finite differences:

$$\frac{\partial f_i}{\partial x_j} \approx \frac{f_i(x_0 + \epsilon e_j, u_0) - f_i(x_0 - \epsilon e_j, u_0)}{2\epsilon}$$

Central differences are typically preferred for accuracy. The perturbation $\epsilon$ trades truncation error against round-off error; a common heuristic is on the order of $10^{-6}$ for double precision, scaled by state magnitude. Automatic differentiation avoids this trade-off where available.

**Example (Python, symbolic and numeric):**

```python
import numpy as np
import sympy as sp
from scipy.optimize import fsolve

# Symbolic Jacobian for a damped pendulum
th, om, tau = sp.symbols('theta omega tau')
g, l, m, b = 9.81, 1.0, 1.0, 0.1
f = sp.Matrix([om,
               -g/l*sp.sin(th) - b/(m*l**2)*om + tau/(m*l**2)])
x = sp.Matrix([th, om])
A_sym = f.jacobian(x)
B_sym = f.jacobian(sp.Matrix([tau]))

# Evaluate at the inverted equilibrium
subs = {th: np.pi, om: 0, tau: 0}
A = np.array(A_sym.subs(subs), dtype=float)
B = np.array(B_sym.subs(subs), dtype=float)
print(np.linalg.eigvals(A))   # one positive real eigenvalue -> unstable

# Generic numerical Jacobian
def num_jac(fun, x0, u0, eps=1e-6):
    n = len(x0)
    A = np.zeros((n, n))
    for j in range(n):
        dx = np.zeros(n); dx[j] = eps
        A[:, j] = (fun(x0 + dx, u0) - fun(x0 - dx, u0)) / (2*eps)
    return A
```

In MATLAB/Simulink the equivalents are `linearize`, `linmod`, and `findop`; in Python, `python-control` provides `linearize` for interconnected systems.

---

### Part II: Model Reduction

#### 1. Motivation

High-order models arise from finite-element discretization of flexible links, multi-body dynamics, power-electronic converters, and sensor/actuator dynamics. Reduction is used to:

- Lower computational cost for real-time control and estimation (for example, embedded MPC).
- Improve numerical conditioning of controller design.
- Reveal dominant dynamics.
- Enable faster simulation and hardware-in-the-loop testing.

#### 2. Problem Statement

Given a stable LTI system $G(s) = C(sI - A)^{-1}B + D$ of order $n$, find $G_r(s)$ of order $r \ll n$ such that an error measure $\|G - G_r\|$ is small. Common measures are the $\mathcal{H}_\infty$ norm (worst-case frequency-domain gain error) and the $\mathcal{H}_2$ norm (energy of the impulse-response error).

#### 3. Classical Approaches

**Dominant-pole (modal) truncation.** Transform to modal coordinates $A = V\Lambda V^{-1}$ and retain modes that are slow and strongly coupled to inputs and outputs. Fast, well-damped modes are dropped. This is simple and physically interpretable, but ranking by pole location alone can discard modes that matter (a fast mode may carry a large residue).

**Singular perturbation (residualization).** When states separate into slow $x_1$ and fast $x_2$:

$$\dot{x}_1 = A_{11}x_1 + A_{12}x_2 + B_1 u$$



$$\epsilon\,\dot{x}_2 = A_{21}x_1 + A_{22}x_2 + B_2 u$$

setting $\dot{x}_2 = 0$ (quasi-steady-state approximation) gives $x_2 = -A_{22}^{-1}(A_{21}x_1 + B_2 u)$, and substituting yields:

$$A_r = A_{11} - A_{12}A_{22}^{-1}A_{21}, \quad B_r = B_1 - A_{12}A_{22}^{-1}B_2$$

Residualization preserves the DC gain exactly, unlike plain truncation, which preserves high-frequency behavior. This property makes it attractive when steady-state accuracy matters (for example, servo positioning).

**Truncation versus residualization:**

| Method | Preserves | Typical use |
| --- | --- | --- |
| Truncation (drop states) | High-frequency gain ($D$ unchanged) | Bandwidth-focused analysis |
| Residualization (steady-state) | DC gain | Setpoint accuracy, regulation |

#### 4. Balanced Truncation

The most widely used systematic method for stable LTI systems.

**Gramians.** Controllability and observability Gramians solve the Lyapunov equations:

$$AW_c + W_cA^T + BB^T = 0, \qquad A^TW_o + W_oA + C^TC = 0$$

**Balancing.** A state transformation $T$ makes both Gramians equal and diagonal:

$$W_c = W_o = \Sigma = \mathrm{diag}(\sigma_1, \ldots, \sigma_n), \quad \sigma_1 \ge \sigma_2 \ge \cdots \ge \sigma_n > 0$$

The $\sigma_i$ are the **Hankel singular values**, the square roots of the eigenvalues of $W_cW_o$. They measure how much each state contributes to input-output energy transfer.

**Truncation.** Retain the first $r$ balanced states. The method preserves stability and has an a priori error bound:

$$\|G - G_r\|_\infty \le 2\sum_{i=r+1}^{n}\sigma_i$$

and a lower bound $\|G - G_r\|_\infty \ge \sigma_{r+1}$. The Hankel singular value plot therefore guides the choice of $r$: pick the order where the values drop off sharply.

**Square-root algorithm.** Numerically robust implementations avoid explicitly forming the balancing transformation on ill-conditioned systems by using Cholesky factors of the Gramians and an SVD.

**Example (Python):**

```python
import numpy as np
import control as ct

# Build a stable 10th-order random system for demonstration
np.random.seed(0)
sys = ct.rss(10, 1, 1)   # random stable SISO system

# Hankel singular values
hsv = ct.hsvd(sys)
print(hsv)

# Reduce to order 4 via balanced truncation
sys_r = ct.balred(sys, orders=4, method='truncate')

# Compare frequency responses
w = np.logspace(-2, 2, 400)
mag_full, _, _ = ct.frequency_response(sys, w)
mag_red, _, _ = ct.frequency_response(sys_r, w)
err = np.max(np.abs(mag_full - mag_red))
print("Max magnitude error:", err)
```

**Output** (illustrative, values differ per random system): a list of ten decreasing Hankel singular values, followed by a small maximum magnitude error when the trailing singular values are small.

Use `method='matchdc'` in `balred` for residualization-style DC-gain matching, and note that the available options depend on the library version.

#### 5. Krylov Subspace and Moment Matching

For very large systems (thousands to millions of states) where Gramian computation is infeasible, moment-matching methods project onto a Krylov subspace:

$$\mathcal{K}_r(( A - s_0 I)^{-1}, (A - s_0I)^{-1}B)$$

The reduced model matches the first $r$ moments of the transfer function about the expansion point $s_0$. Arnoldi and Lanczos iterations construct the basis efficiently using sparse solves. Advantages are scalability; disadvantages are that stability preservation is not guaranteed in general and error bounds are weaker than for balanced truncation. Iterative rational Krylov (IRKA) selects expansion points to minimize the $\mathcal{H}_2$ error locally.

#### 6. Proper Orthogonal Decomposition (POD) for Nonlinear Models

For nonlinear or PDE-derived models (flexible links, fluid-structure interaction):

1. Simulate the full model and collect snapshots $X = [x(t_1), \ldots, x(t_N)]$.
2. Compute the SVD $X = U\Sigma V^T$.
3. Retain the first $r$ left singular vectors $U_r$ as a basis, with $x \approx U_r z$.
4. Project the dynamics (Galerkin projection): $\dot{z} = U_r^T f(U_r z, u)$.

Projected nonlinear terms still cost $O(n)$ to evaluate unless hyper-reduction (for example, DEIM, the Discrete Empirical Interpolation Method) is applied. POD quality depends on the snapshot set covering the operating regime, so behavior outside sampled conditions may degrade.

#### 7. Reduction of Mechanical Systems

**Guyan (static) reduction** condenses "slave" degrees of freedom onto "master" ones, assuming inertia of slaves is negligible:

$$K_{ss}x_s + K_{sm}x_m = 0 \Rightarrow x_s = -K_{ss}^{-1}K_{sm}x_m$$

**Craig-Bampton component mode synthesis** retains boundary (interface) degrees of freedom exactly and represents interior dynamics with a small set of fixed-interface modes plus static constraint modes. It is common for flexible robot links and multi-body assemblies because it keeps interfaces intact for coupling with other components.

#### 8. Model Reduction in Control Design

- **Plant reduction:** design the controller on $G_r$, then verify on $G$. Robust stability of the full loop is checked with the error bound treated as multiplicative or additive uncertainty.
- **Controller reduction:** high-order controllers from $\mathcal{H}_\infty$ or LQG synthesis are reduced for implementation, and the closed loop is re-verified.
- **Frequency-weighted reduction** emphasizes accuracy around the desired crossover frequency rather than uniformly across all frequencies.

**Small-gain check for additive error.** If the reduction error is bounded by $\|G - G_r\|_\infty \le \delta$, a controller $K$ that stabilizes $G_r$ also stabilizes $G$ if:

$$\|K(I + G_rK)^{-1}\|_\infty \cdot \delta < 1$$



---

### Part III: Combined Workflow

The two techniques are typically chained.

```mermaid
flowchart TD
    A[First-principles nonlinear model f, h] --> B[Find equilibrium or nominal trajectory]
    B --> C[Jacobian linearization: A, B, C, D]
    C --> D{Stable and controllable/observable?}
    D -- No --> E[Use stabilizing feedback or minimal realization first]
    E --> C
    D -- Yes --> F[Compute Hankel singular values]
    F --> G[Choose reduced order r]
    G --> H[Balanced truncation or Krylov reduction]
    H --> I[Controller design on reduced model]
    I --> J[Validate on full nonlinear model]
    J --> K{Performance and robustness OK?}
    K -- No --> L[Increase r or widen operating region with gain scheduling]
    L --> G
    K -- Yes --> M[Deploy]
```

#### Gain Scheduling and Multiple Models

A single linearization covers only a neighborhood. For wide operating ranges, compute linearizations at a grid of operating points, design a local controller for each, and interpolate (schedule) gains as a function of a scheduling variable (for example, arm configuration, speed, or payload). Reduced-order models at each point keep the family compact. Linear parameter-varying (LPV) models formalize this idea.

---

### Practical Example: Flexible-Joint Robot Axis

A single-axis robot with a flexible transmission has motor angle $\theta_m$, link angle $\theta_l$, and torsional stiffness $k$:

$$J_m\ddot\theta_m + b_m\dot\theta_m + k(\theta_m - \theta_l) = \tau$$



$$J_l\ddot\theta_l + b_l\dot\theta_l + mgd\sin\theta_l - k(\theta_m - \theta_l) = 0$$

1. **Linearize** at $\theta_l = \theta_{l0}$ (replace $\sin\theta_l$ by $\sin\theta_{l0} + \cos\theta_{l0}(\theta_l - \theta_{l0})$). This gives a 4th-order LTI model.
2. **Inspect** the Hankel singular values. If the torsional mode is lightly excited within the control bandwidth (stiff transmission), the last two values are small.
3. **Reduce** to a 2nd-order rigid-body model via residualization (setting the fast elastic dynamics to quasi-steady state), which preserves DC gain.
4. **Design** a PD/PID controller on the reduced model.
5. **Validate** on the 4th-order and full nonlinear models, checking for excitation of the elastic mode. If the resonance destabilizes the loop, add a notch filter or retain the elastic states (r = 4).

[Inference] The stiffness threshold at which the rigid-body reduction becomes unsafe depends on the ratio of the resonance frequency to closed-loop bandwidth; a common rule of thumb is a separation of roughly a decade, but this should be verified per system.

---

### Common Pitfalls

- **Linearizing at a non-equilibrium point** without accounting for the residual drift term $f(x_0,u_0) \neq 0$; the affine term must be retained.
- **Ignoring the validity region**, especially for unstable equilibria such as inverted pendulums, where the linear model diverges quickly.
- **Applying balanced truncation to unstable systems** directly; first separate the stable and unstable parts (the unstable part is retained) or use coprime-factor balancing.
- **Reducing uncontrollable or unobservable states carelessly**; near-zero Hankel singular values indicate near-nonminimal realizations that can be dropped safely, but small values are not proof of irrelevance for feedback design.
- **Poor scaling of states** distorts Gramians and singular values; normalize states to comparable units before reduction.
- **Trusting the reduced model outside its design range**, such as unmodeled resonances beyond the retained bandwidth.
- **Finite-difference step size** too small (round-off) or too large (truncation error) in numerical Jacobians.

---

### Summary Comparison

| Technique | Domain | Preserves | Error bound | Scales to large $n$ |
| --- | --- | --- | --- | --- |
| Jacobian linearization | Nonlinear → LTI | Local dynamics | None (local) | Yes |
| Modal truncation | LTI | Selected modes | Limited | Moderate |
| Residualization | LTI | DC gain | Limited | Moderate |
| Balanced truncation | Stable LTI | Stability, energy | A priori $\mathcal{H}_\infty$ | Moderate (dense Gramians) |
| Krylov / IRKA | LTI | Moments / $\mathcal{H}_2$ locally | Weaker | Excellent |
| POD + DEIM | Nonlinear | Snapshot-dominant behavior | Data-dependent | Good |
| Craig-Bampton | Structural | Interface DOFs | Mode-truncation based | Good |

**Conclusion**

Linearization converts a nonlinear robotic model into an LTI form suited to classical and modern control design, while model reduction cuts that model to the order its input-output behavior actually requires. The critical engineering discipline is validation: every linearized or reduced model should be checked against the original nonlinear model across the intended operating envelope, with robustness margins chosen to absorb the approximation error.

**Related Topics**

- Controllability, observability, and minimal realizations
- Lyapunov stability and region-of-attraction estimation
- Gain scheduling and linear parameter-varying (LPV) control
- Extended and Unscented Kalman Filters
- Feedback linearization and computed-torque control
- $\mathcal{H}_\infty$ and $\mathcal{H}_2$ robust control synthesis
- Model predictive control on reduced-order models
- System identification for grey-box and black-box reduced models
- Koopman operator and data-driven linear embeddings
- Hyper-reduction (DEIM) for real-time nonlinear models