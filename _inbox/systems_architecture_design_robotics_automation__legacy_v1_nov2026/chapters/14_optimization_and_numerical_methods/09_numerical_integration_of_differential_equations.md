## Numerical Integration of Differential Equations


### Overview

**Numerical integration of differential equations** computes approximate solutions to ordinary differential equations (ODEs) and differential-algebraic equations (DAEs) by advancing the state through discrete time steps. Most models in robotics and automation, including rigid-body dynamics, vehicle and manipulator models, actuator and circuit dynamics, thermal and fluid processes, and estimator propagation equations, have no closed-form solution, so simulation, control design, and state estimation all rely on numerical integrators.

The standard initial value problem (IVP) is:

$$\dot{x}(t) = f(t, x(t)), \qquad x(t_0) = x_0$$

The goal is to produce a sequence $x_0, x_1, \dots, x_N$ with $x_n \approx x(t_n)$ while controlling error, cost, stability, and the preservation of important physical structure (energy, momentum, constraints, manifold membership).

**Key Points**

- Integrators differ in **order** (how fast error shrinks with step size), **stability region** (which step sizes remain bounded), **cost per step** (function evaluations), and **structure preservation**.
- **Explicit** methods are cheap per step but limited by stability on stiff systems; **implicit** methods cost more per step but permit large steps on stiff problems.
- **Adaptive step-size control** balances accuracy and cost automatically.
- Robotics adds special concerns: contact and discontinuities, rotation groups (SO(3), SE(3)), constraints, real-time budgets, and fixed-step control loops.

---

### Fundamentals

#### Existence, Uniqueness, and Conditioning

If $f$ is Lipschitz continuous in $x$, the IVP has a unique solution on some interval (Picard-Lindelöf theorem). The **Lipschitz constant** $L$ bounds how fast nearby solutions diverge, with $\|x(t) - y(t)\| \le e^{L(t-t_0)} \|x_0 - y_0\|$. A large $L$ means the problem is sensitive, and long-horizon accuracy degrades regardless of the method (chaotic systems are an extreme case).

#### Higher-Order Systems

Any higher-order ODE is converted to first-order form by adding derivative states. For example, a robot joint $M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau$ becomes:

$$\dot{q} = v, \qquad \dot{v} = M(q)^{-1}\big(\tau - C(q, v)v - g(q)\big)$$

with state $x = [q;\, v]$.

#### Local and Global Error

- **Local truncation error (LTE):** the error committed in a single step assuming the previous value is exact.
- **Global error:** the accumulated error at a fixed final time.

A method has **order $p$** if the LTE is $O(h^{p+1})$, and for a stable method the global error is $O(h^p)$. A method must be **consistent** (LTE per unit step tends to zero) and **zero-stable** to be **convergent** (Dahlquist equivalence theorem for linear multistep methods; analogous results hold for one-step methods).

---

### Stability Concepts

#### The Test Equation and Absolute Stability

Stability is analyzed on the linear test equation $\dot{x} = \lambda x$ with $\operatorname{Re}(\lambda) < 0$. A one-step method applied to it gives $x_{n+1} = R(z)\, x_n$ with $z = h\lambda$. The **stability function** $R(z)$ determines the **region of absolute stability**:

$$\mathcal{S} = \{ z \in \mathbb{C} : |R(z)| \le 1 \}$$

Examples:

| Method | $R(z)$ | Stability Region |
| --- | --- | --- |
| **Explicit Euler** | $1 + z$ | Disk of radius 1 centered at $-1$ |
| **Implicit (backward) Euler** | $\dfrac{1}{1 - z}$ | Exterior of the disk of radius 1 centered at $+1$ (contains the entire left half-plane) |
| **Trapezoidal / Crank-Nicolson** | $\dfrac{1 + z/2}{1 - z/2}$ | Exactly the left half-plane |
| **Classical RK4** | $1 + z + \dfrac{z^2}{2} + \dfrac{z^3}{6} + \dfrac{z^4}{24}$ | Bounded region reaching roughly $-2.78$ on the negative real axis |

#### A-Stability, L-Stability, and Stiffness

- A method is **A-stable** if its stability region contains the whole left half-plane. Explicit methods cannot be A-stable. **Dahlquist's second barrier** states that A-stable linear multistep methods have order at most 2.
- A method is **L-stable** if it is A-stable and $R(z) \to 0$ as $z \to -\infty$, which damps very fast transients. Backward Euler is L-stable; the trapezoidal rule is A-stable but not L-stable (it can ring on stiff components).
- A problem is **stiff** when stability rather than accuracy limits the step size of explicit methods. A typical indicator is a large ratio between the fastest and slowest decaying modes of the Jacobian, or eigenvalues with large negative real parts. Examples include stiff contact models (penalty springs), fast motor electrical dynamics coupled with slow mechanics, and chemical or thermal processes with widely separated time scales.

---

### One-Step Methods

#### Explicit Euler

$$x_{n+1} = x_n + h\, f(t_n, x_n)$$

First order; one function evaluation per step. It is simple but inaccurate and, for oscillatory systems, adds energy (the numerical solution of an undamped oscillator spirals outward).

#### Implicit (Backward) Euler

$$x_{n+1} = x_n + h\, f(t_{n+1}, x_{n+1})$$

First order, L-stable. Each step requires solving a nonlinear equation. It adds artificial damping, which is acceptable for stiff decay but removes energy from oscillatory systems.

#### Explicit Runge-Kutta Methods

A general $s$-stage Runge-Kutta method is defined by a **Butcher tableau** $(A, b, c)$:

$$k_i = f\!\left(t_n + c_i h,\; x_n + h \sum_{j=1}^{s} a_{ij} k_j\right), \qquad x_{n+1} = x_n + h \sum_{i=1}^{s} b_i k_i$$

For explicit methods $A$ is strictly lower triangular. The **classical fourth-order Runge-Kutta (RK4)** method is:

$$\begin{aligned}
k_1 &= f(t_n, x_n) \\
k_2 &= f\!\left(t_n + \tfrac{h}{2},\; x_n + \tfrac{h}{2} k_1\right) \\
k_3 &= f\!\left(t_n + \tfrac{h}{2},\; x_n + \tfrac{h}{2} k_2\right) \\
k_4 &= f\!\left(t_n + h,\; x_n + h k_3\right) \\
x_{n+1} &= x_n + \tfrac{h}{6}\,(k_1 + 2k_2 + 2k_3 + k_4)
\end{aligned}$$

RK4 is fourth order with four function evaluations per step. The relationship between stages and attainable order is that explicit methods reach order $p$ with $s = p$ stages only up to $p = 4$, and higher orders need more stages than the order (for example order 5 needs at least 6 stages).

| Method | Order | Stages | Notes |
| --- | --- | --- | --- |
| **Euler** | 1 | 1 | Baseline |
| **Midpoint / Heun** | 2 | 2 | Simple second-order |
| **RK4** | 4 | 4 | Standard fixed-step workhorse |
| **Dormand-Prince (RK5(4))** | 5 (embedded 4) | 7 (FSAL, so effectively 6 evaluations per accepted step) | Basis of MATLAB `ode45` and SciPy `RK45` |
| **Bogacki-Shampine (RK3(2))** | 3 (embedded 2) | 4 (FSAL) | Basis of MATLAB `ode23` |
| **Verner / higher-order** | 6 to 9 | 8 to 16 | High-accuracy tolerances; used in astrodynamics |

#### Implicit Runge-Kutta Methods

When $A$ is not strictly lower triangular, the stages are coupled and require solving a nonlinear system. Important families:

- **Gauss-Legendre:** order $2s$, A-stable, **symplectic**, and time-symmetric.
- **Radau IIA:** order $2s - 1$, L-stable; SciPy's `Radau` (order 5) and the Radau5 code are stiff-solver standards.
- **SDIRK / ESDIRK (singly diagonally implicit):** each stage requires solving a system with the same matrix structure, reducing cost; L-stable variants are widely used for stiff problems.

---

### Linear Multistep Methods

Multistep methods reuse past values to reach higher order with one new function evaluation per step:

$$\sum_{j=0}^{k} \alpha_j\, x_{n+j} = h \sum_{j=0}^{k} \beta_j\, f_{n+j}$$

- **Adams-Bashforth** (explicit) and **Adams-Moulton** (implicit) methods are efficient for non-stiff problems, usually paired as **predictor-corrector** schemes (PECE).
- **Backward Differentiation Formulas (BDF)** are implicit and effective for stiff problems; orders 1 and 2 are A-stable, orders 3 to 6 are only $A(\alpha)$-stable with decreasing angle, and order above 6 is unstable. Variable-order, variable-step BDF forms the core of solvers such as CVODE (SUNDIALS), LSODA, and DASSL/IDA.

Multistep methods need startup values from a one-step method, and changing step size requires interpolation or variable-coefficient formulations. They handle discontinuities less gracefully than one-step methods, because discontinuities invalidate the history.

---

### Adaptive Step-Size Control

**Embedded Runge-Kutta pairs** compute two approximations of different orders ($p$ and $p-1$) from the same stages, giving a cheap error estimate:

$$\text{err}_n = \| x_{n+1} - \hat{x}_{n+1} \|$$

With tolerances $\text{atol}$ and $\text{rtol}$, the scaled error is:

$$E = \left\| \frac{x_{n+1} - \hat{x}_{n+1}}{\text{atol} + \text{rtol} \cdot \max(|x_n|, |x_{n+1}|)} \right\|$$

The step is accepted if $E \le 1$. The next step size uses:

$$h_{\text{new}} = h \cdot \min\!\left( \rho_{\max},\; \max\!\left( \rho_{\min},\; \rho \cdot E^{-1/(q+1)} \right) \right)$$

where $q$ is the order of the lower-order estimate (conventions vary by implementation), $\rho \approx 0.8$ to $0.9$ is a safety factor, and $\rho_{\min}, \rho_{\max}$ limit step-size changes. Modern controllers also use PI (proportional-integral) step-size control to reduce step-size oscillation.

```mermaid
flowchart TD
    A[Start step with size h] --> B[Compute stages and both solution estimates]
    B --> C[Compute scaled error E]
    C --> D{E <= 1?}
    D -- Yes --> E[Accept step: advance t and x]
    D -- No --> F[Reject step]
    E --> G[Compute new h from E and order]
    F --> G
    G --> H{End time reached?}
    H -- No --> A
    H -- Yes --> I[Return solution]
```

**Local extrapolation:** most implementations advance with the higher-order estimate even though the error estimate is for the lower-order one.

**Dense output** provides continuous interpolants (for example Hermite or method-specific polynomials) so that the solution can be evaluated at arbitrary times, and so that events can be located without shrinking steps.

---

### Stiff Problems and Implicit Solves

An implicit step requires solving

$$G(x_{n+1}) = x_{n+1} - x_n - h\, f(t_{n+1}, x_{n+1}) = 0$$

Options:

- **Fixed-point (functional) iteration** converges only if $h L < 1$ approximately, which defeats the purpose for stiff systems.
- **Newton iteration** uses the iteration matrix $I - h J$, where $J = \partial f / \partial x$. Solvers typically reuse an old Jacobian and factorization across several steps (modified Newton), recomputing when convergence slows.
- **Newton-Krylov (matrix-free)** methods, such as GMRES with Jacobian-vector products by finite difference, suit large systems where forming $J$ is expensive.

Additional methods for stiffness:

- **Rosenbrock (linearly implicit) methods** perform a fixed number of linear solves per step without iterating Newton to convergence, and are competitive for moderately stiff, low-dimension problems.
- **Exponential integrators** treat the linear stiff part exactly via matrix exponentials (or $\varphi$-functions) and integrate the nonlinear remainder explicitly.
- **IMEX (implicit-explicit) schemes** split $f = f_{\text{stiff}} + f_{\text{nonstiff}}$, treating the first implicitly and the second explicitly.

---

### Worked Example: Comparing Integrators

**Example**

Integrate the test problem $\dot{x} = -50 (x - \cos t)$, $x(0) = 0$, a moderately stiff system, and the undamped harmonic oscillator $\ddot{q} = -q$ to compare accuracy, stability, and energy behavior.

```python
import numpy as np
from scipy.integrate import solve_ivp

# ---- Fixed-step integrators -------------------------------------------------
def euler_step(f, t, x, h):
    return x + h * f(t, x)

def rk4_step(f, t, x, h):
    k1 = f(t, x)
    k2 = f(t + h / 2, x + h / 2 * k1)
    k3 = f(t + h / 2, x + h / 2 * k2)
    k4 = f(t + h, x + h * k3)
    return x + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)

def integrate(step, f, x0, t0, t1, h):
    n = int(round((t1 - t0) / h))
    x, t = np.array(x0, float), t0
    traj = [x.copy()]
    for _ in range(n):
        x = step(f, t, x, h)
        t += h
        traj.append(x.copy())
    return np.array(traj)

# ---- Harmonic oscillator: energy behavior -----------------------------------
osc = lambda t, x: np.array([x[1], -x[0]])
x0, T, h = [1.0, 0.0], 50.0, 0.05

for name, step in [("Euler", euler_step), ("RK4", rk4_step)]:
    traj = integrate(step, osc, x0, 0.0, T, h)
    energy = 0.5 * (traj[:, 0] ** 2 + traj[:, 1] ** 2)
    print(f"{name:6s} final energy = {energy[-1]:.6f} (exact 0.500000)")

# ---- Stiff problem: explicit vs. implicit solver ----------------------------
stiff = lambda t, x: -50.0 * (x - np.cos(t))
for method in ["RK45", "Radau", "BDF"]:
    sol = solve_ivp(stiff, (0, 10), [0.0], method=method,
                    rtol=1e-6, atol=1e-9)
    print(f"{method:6s} steps = {sol.t.size - 1:4d}, "
          f"f-evals = {sol.nfev:5d}, final x = {sol.y[0, -1]:.6f}")
```

**Output** (approximate; exact values depend on library version)

```plaintext
Euler  final energy ≈ 6 to 12 (energy grows without bound)
RK4    final energy ≈ 0.4999 to 0.5000 (slight dissipation, error much smaller)
RK45   more steps and function evaluations on the stiff problem
Radau  fewer steps and evaluations on the stiff problem
BDF    fewer steps and evaluations on the stiff problem
```

Explicit Euler amplifies the oscillator's energy by a factor $(1 + h^2)$ per step, so over $n$ steps the energy grows roughly as $(1 + h^2)^n$. On the stiff problem, explicit RK45 must keep its step small for stability even after the transient has died, while implicit solvers take much larger steps.

---

### Geometric and Structure-Preserving Integration

For long-time simulation, matching physical invariants can matter more than minimizing pointwise error.

#### Symplectic Integrators

For Hamiltonian systems $\dot{q} = \partial H / \partial p$, $\dot{p} = -\partial H / \partial q$, a **symplectic** integrator preserves the symplectic two-form. In practice it conserves a **modified Hamiltonian** close to the true one, giving bounded energy error over exponentially long times for small steps (backward error analysis), instead of drifting.

**Symplectic (semi-implicit) Euler:**

$$p_{n+1} = p_n - h\, \nabla_q H(q_n, p_n), \qquad q_{n+1} = q_n + h\, \nabla_p H(q_n, p_{n+1})$$

**Störmer-Verlet (leapfrog)**, second order, time-reversible, for separable $H = T(p) + V(q)$:

$$p_{n+1/2} = p_n - \tfrac{h}{2} \nabla V(q_n), \quad q_{n+1} = q_n + h\, \nabla T(p_{n+1/2}), \quad p_{n+1} = p_{n+1/2} - \tfrac{h}{2} \nabla V(q_{n+1})$$

Fixed-step symplectic methods lose the symplectic property when combined with naive adaptive step-size control, so variable-step use requires special constructions (for example reversible or Hamiltonian-rescaling approaches). Symplectic methods conserve the structure only for Hamiltonian systems; dissipative or actuated robot models (friction, control torques) are not Hamiltonian in the standard sense, so the benefit is partial there.

#### Variational Integrators

**Variational (discrete mechanics) integrators** discretize the action principle rather than the equations of motion, yielding methods that are symplectic and preserve discrete momentum maps associated with symmetries. They are used in rigid-body and multibody simulation.

#### Integration on Lie Groups

Attitude and pose evolve on manifolds. Integrating a rotation matrix with Euler or RK4 in ambient matrix space breaks orthogonality: $R^\top R \ne I$ drifts. Options:

- **Exponential-map update:** for $\dot{R} = R\,[\omega]_\times$,

$$R_{n+1} = R_n \exp\big(h\,[\omega]_\times\big)$$

where $\exp$ of a skew-symmetric matrix is computed in closed form by the **Rodrigues formula**:

$$\exp([\omega]_\times) = I + \frac{\sin\theta}{\theta}[\omega]_\times + \frac{1 - \cos\theta}{\theta^2}[\omega]_\times^2, \qquad \theta = \|\omega\|$$

- **Quaternion integration** with renormalization after each step.
- **Runge-Kutta-Munthe-Kaas (RKMK)** and **Crouch-Grossman** methods generalize Runge-Kutta schemes to Lie groups while staying on the manifold.
- **Projection methods** integrate in ambient space and project back onto the manifold (for example via polar decomposition or SVD for rotations).

```python
import numpy as np

def hat(w):
    return np.array([[0, -w[2], w[1]],
                     [w[2], 0, -w[0]],
                     [-w[1], w[0], 0]])

def so3_exp(w):
    th = np.linalg.norm(w)
    K = hat(w)
    if th < 1e-8:
        return np.eye(3) + K + 0.5 * K @ K   # small-angle series
    return np.eye(3) + (np.sin(th) / th) * K + ((1 - np.cos(th)) / th**2) * K @ K

w = np.array([0.3, -0.2, 0.5])  # constant body angular velocity
h, steps = 0.01, 5000

R_exp = np.eye(3)
R_euler = np.eye(3)
for _ in range(steps):
    R_exp = R_exp @ so3_exp(h * w)           # stays on SO(3)
    R_euler = R_euler + h * R_euler @ hat(w) # leaves SO(3)

err = lambda R: np.linalg.norm(R.T @ R - np.eye(3))
print("Orthogonality error (exp map):", err(R_exp))
print("Orthogonality error (Euler)  :", err(R_euler))
```

**Output** (approximate)

```plaintext
Orthogonality error (exp map): on the order of 1e-15 (round-off level)
Orthogonality error (Euler)  : on the order of 1e-1 to 1e0 (grows steadily)
```

---

### Differential-Algebraic Equations and Constraints

Constrained multibody systems and closed kinematic chains lead to **DAEs**:

$$M(q)\ddot{q} = f(q, \dot{q}, u) - G(q)^\top \lambda, \qquad g(q) = 0$$

with constraint Jacobian $G = \partial g / \partial q$. The **differentiation index** (the number of times the constraints must be differentiated to obtain an ODE) is 3 for this position-level formulation. Direct index-3 integration is numerically difficult. Common treatments:

- **Index reduction** by differentiating the constraint to velocity level ($G\dot{q} = 0$) or acceleration level ($G\ddot{q} + \dot{G}\dot{q} = 0$), giving a linear system for $(\ddot{q}, \lambda)$:

# $$ \begin{bmatrix} M & G^\top \ G & 0 \end{bmatrix} \begin{bmatrix} \ddot{q} \ \lambda \end{bmatrix}

\begin{bmatrix} f \ -\dot{G}\dot{q} \end{bmatrix}

$$

Pure acceleration-level integration lets position constraints **drift** as numerical error accumulates.

- **Baumgarte stabilization** adds feedback terms $\ddot{g} + 2\alpha \dot{g} + \beta^2 g = 0$ to damp drift, though the gains $\alpha, \beta$ require tuning and interact with step size.
- **Coordinate projection** integrates and then projects $(q, \dot{q})$ back onto the constraint manifold.
- **Minimal coordinates / null-space parameterization** eliminates constraints altogether where possible.
- **Direct DAE solvers** (for example BDF-based DASSL/IDA, Radau5 for index-1/2/3 problems in suitable formulations, and the SHAKE/RATTLE schemes for constrained Hamiltonian systems).

---

### Discontinuities, Events, and Contact

Robotics models commonly contain non-smooth events: contact making and breaking, Coulomb friction stick-slip, saturations, mode switches, and controller logic. High-order methods assume smooth right-hand sides, so a discontinuity inside a step reduces the local error to low order and can trigger repeated step rejection.

Practices:

- **Event detection (zero-crossing):** define an event function $e(t, x)$, detect a sign change over a step, locate the root with the dense-output interpolant (bisection or Brent's method), stop or restart at the event, apply the state reset (for example an impact map), and continue.
- **Restart after events** with a fresh startup for multistep methods, and a new initial step guess.
- **Regularization:** replace sharp discontinuities (for example $\text{sign}(v)$) by smooth approximations such as $\tanh(v/\epsilon)$. This yields a stiff but smooth problem whose stiffness grows as $\epsilon \to 0$.
- **Time-stepping schemes for non-smooth mechanics:** treat contact as complementarity conditions and solve a linear or nonlinear complementarity problem (LCP/NCP) at each step; such **time-stepping** schemes (Moreau-Jean and related) do not track individual events and are common in physics engines. They trade event-accurate resolution for robustness with many simultaneous contacts.
- **Simulation engines** commonly use fixed small steps with semi-implicit updates, accepting first- or second-order accuracy in exchange for robustness and predictable real-time cost.

```python
import numpy as np
from scipy.integrate import solve_ivp

# Bouncing ball with restitution: event detection and state reset
g, e = 9.81, 0.8
f = lambda t, x: [x[1], -g]
hit = lambda t, x: x[0]          # zero crossing = ground contact
hit.terminal = True
hit.direction = -1

t, x = 0.0, [1.0, 0.0]
times, heights = [], []
for _ in range(6):
    sol = solve_ivp(f, (t, t + 5), x, events=hit, rtol=1e-9, atol=1e-12,
                    dense_output=True)
    ts = np.linspace(sol.t[0], sol.t[-1], 50)
    times.append(ts); heights.append(sol.sol(ts)[0])
    t = sol.t[-1]
    x = [0.0, -e * sol.y[1, -1]]   # impact map: reverse and damp velocity
    print(f"impact at t = {t:.4f}, pre-impact speed = {-sol.y[1, -1]:.4f}")
```

**Output** (approximate)

```plaintext
impact at t ≈ 0.4515, pre-impact speed ≈ 4.43
impact at t ≈ 1.2..., pre-impact speed ≈ 3.5...
(each successive impact speed is about 0.8 times the previous one)
```

Repeated impacts accumulate infinitely often in finite time (**Zeno behavior**); simulations need a minimum-time or velocity threshold to stop the event loop.

---

### Fixed-Step Integration for Real-Time Control

Embedded controllers, hardware-in-the-loop simulators, and model predictive controllers typically need **deterministic execution time**, which argues for fixed-step methods with a known cost.

- **Controller and integrator step coupling:** with a zero-order-hold input, integrate the plant across each control interval using constant $u$. Applying RK4 within a sampling period, with sub-steps if needed, gives an accurate discrete model $x_{k+1} = F(x_k, u_k)$.
- **Discretization for MPC:** direct methods use integrators (RK4 is the common default; implicit or collocation schemes for stiff systems) inside the optimization. Integrator accuracy affects the fidelity of predictions, and derivative availability (automatic differentiation, sensitivity propagation) affects solve time.
- **Exact discretization of linear systems:** for $\dot{x} = A x + B u$ with piecewise-constant $u$,

$$x_{k+1} = e^{A h} x_k + \left(\int_0^h e^{A s}\, ds\right) B\, u_k$$

computed through the matrix exponential of an augmented matrix.

```python
import numpy as np
from scipy.linalg import expm

def zoh(A, B, h):
    n, m = A.shape[0], B.shape[1]
    M = np.zeros((n + m, n + m))
    M[:n, :n], M[:n, n:] = A, B
    Md = expm(M * h)
    return Md[:n, :n], Md[:n, n:]   # Ad, Bd

A = np.array([[0.0, 1.0], [0.0, -0.5]])
B = np.array([[0.0], [1.0]])
Ad, Bd = zoh(A, B, 0.02)
print(Ad, Bd, sep="\n")
```

**Output** (approximate)

```plaintext
Ad ≈ [[1.0, 0.0199], [0.0, 0.9900]]
Bd ≈ [[0.0002], [0.0199]]
```

- **Sensitivity propagation:** gradient-based optimization needs derivatives of the trajectory with respect to initial state and controls. Options are forward-mode automatic differentiation through the integrator, integrating variational (sensitivity) equations alongside the state, or adjoint methods for many parameters with few outputs. **Internal numerical differentiation (IND)** differentiates the discrete integrator itself, so the gradient is exactly consistent with the discrete model (the "discretize, then optimize" approach).
- **Time budgeting:** choose fixed step counts per interval from a stability and accuracy analysis, and verify the worst-case execution time on the target hardware.

---

### State Estimation and Stochastic Differential Equations

Estimators propagate means and covariances through continuous dynamics. For an Extended Kalman Filter, the covariance follows the Riccati-type ODE $\dot{P} = F P + P F^\top + Q$, which can be integrated together with the state, or discretized via the matrix-exponential (Van Loan) method. Numerical integration of the covariance should preserve symmetry and positive semidefiniteness, and square-root or Joseph-form variants help.

For **stochastic differential equations** $dx = f(x)\,dt + g(x)\,dW$, ordinary ODE solvers are not valid because the noise has infinite variation. Standard schemes:

| Scheme | Update | Strong Order | Weak Order |
| --- | --- | --- | --- |
| **Euler-Maruyama** | $x_{n+1} = x_n + f(x_n)h + g(x_n)\,\Delta W_n$, $\Delta W_n \sim \mathcal{N}(0, h)$ | 0.5 | 1.0 |
| **Milstein** | Euler-Maruyama plus $\tfrac12 g\, g'\,(\Delta W_n^2 - h)$ (scalar noise) | 1.0 | 1.0 |
| **Stochastic RK** | Runge-Kutta-type schemes for SDEs | Up to 1.5 (special cases) | Higher |

Strong order concerns pathwise error, and weak order concerns error in expectations (moments), which is often sufficient for Monte Carlo estimation.

---

### Error Analysis and Verification

- **Convergence test:** integrate with step sizes $h$, $h/2$, $h/4$ and estimate the observed order $p$ from

$$p \approx \log_2\!\left(\frac{\|x_h - x_{h/2}\|}{\|x_{h/2} - x_{h/4}\|}\right)$$

A mismatch with the theoretical order signals bugs, non-smoothness, or a step size outside the asymptotic regime.

- **Compare against a reference solution:** a high-accuracy adaptive solve with tight tolerances, or an analytical solution for a linear model.
- **Monitor invariants:** energy, momentum, constraint residuals, and $R^\top R - I$ where applicable.
- **Round-off:** very small steps eventually increase error because round-off accumulates as $O(\epsilon_{\text{mach}} / h)$. Total error therefore has an optimal step size; compensated (Kahan) summation for time accumulation helps for long runs.
- **Global error control:** local tolerances do not directly bound global error. Tightening tolerance by a factor generally reduces global error, but the proportionality is problem-dependent, so verify empirically. [Inference: rule-of-thumb factors between tolerance and global error should be validated per problem.]
- **Tolerance guidance:** set `atol` according to the scale of each state component (for example radians versus meters versus rad/s), since a single scalar `atol` can starve small-magnitude states of accuracy.

---

### Method Selection Guide

```mermaid
flowchart TD
    A[Problem type] --> B{Stochastic noise?}
    B -- Yes --> C[SDE schemes: Euler-Maruyama, Milstein, stochastic RK]
    B -- No --> D{Hamiltonian or long-time conservative?}
    D -- Yes --> E[Symplectic or variational integrators; fixed step]
    D -- No --> F{Constraints or rotations?}
    F -- Constraints --> G[DAE solver, index reduction with stabilization, or projection]
    F -- Rotations --> H[Lie-group integrators or exponential map]
    F -- Neither --> I{Stiff?}
    I -- Yes --> J{Large system?}
    J -- Yes --> K[BDF or Radau with Newton-Krylov and sparse Jacobians]
    J -- No --> L[Radau, ESDIRK, Rosenbrock, or BDF]
    I -- No --> M{Real-time fixed cost?}
    M -- Yes --> N[Fixed-step RK4 or lower-order explicit]
    M -- No --> O[Adaptive RK45 / Dormand-Prince or higher order]
```

| Situation | Recommended Approach |
| --- | --- |
| Smooth, non-stiff, moderate accuracy | Adaptive Dormand-Prince RK5(4) |
| High accuracy, non-stiff | High-order explicit RK (for example DOP853) |
| Stiff, small to moderate size | Radau, BDF, Rosenbrock, or ESDIRK |
| Stiff, large sparse | BDF with Krylov linear solvers (CVODE) |
| Conservative long-time simulation | Störmer-Verlet or higher-order symplectic |
| Rigid-body attitude | Exponential-map or Lie-group integrator |
| Constrained multibody | DAE solver or index-reduced ODE with stabilization or projection |
| Many contacts, real-time | Fixed-step semi-implicit or time-stepping LCP scheme |
| MPC prediction model | Fixed-step RK4, or collocation for stiff dynamics |
| Stochastic dynamics | Euler-Maruyama or Milstein with multiple paths |

---

### Implementation Guidelines

- **Nondimensionalize or scale** states so components have comparable magnitude, which improves both tolerance control and conditioning of implicit solves.
- **Supply Jacobians** analytically or by automatic differentiation to implicit solvers; finite-difference Jacobians cost extra function evaluations and reduce robustness.
- **Exploit sparsity** in Jacobians for large systems (for example multi-link chains or spatial discretizations of PDEs).
- **Keep the right-hand side smooth and pure:** avoid internal branching, hidden state, or randomness inside $f$, since adaptive solvers may evaluate $f$ at rejected trial points and in non-monotonic order.
- **Handle discontinuities with events** rather than relying on tolerance to force tiny steps through them.
- **Choose step sizes from time scales:** as a starting point, keep $h$ well below the fastest dynamics of interest (roughly one-tenth or less of the shortest relevant period for explicit methods; verify via convergence tests).
- **Use consistent integrators in the estimator, planner, and simulator** where possible, and document the discrete model the controller assumes.
- **Log solver statistics** (steps, rejections, function evaluations, Jacobian evaluations) to diagnose stiffness or event trouble.

**Common pitfalls**

- Using explicit Euler for oscillatory systems and observing spurious energy growth.
- Using explicit methods on stiff systems and seeing step sizes collapse or blow-up.
- Normalizing quaternions only at the end of a long simulation rather than each step.
- Letting constraint drift accumulate in acceleration-level multibody integration.
- Integrating across contact discontinuities without event handling.
- Applying a symplectic integrator with adaptive step size and expecting the energy-conservation benefit.
- Treating `rtol` and `atol` as accuracy guarantees for the final answer instead of local control parameters.
- Assuming a solver's behavior is identical across library versions or platforms; step-size heuristics and defaults vary.

---

### Tools and Libraries

| Tool | Description |
| --- | --- |
| **SciPy `solve_ivp`** | Python interface to RK23, RK45, DOP853, Radau, BDF, LSODA, with events and dense output |
| **scipy.integrate.odeint** | Legacy LSODA wrapper |
| **SUNDIALS (CVODE, IDA, ARKODE)** | Production-grade C libraries for stiff/non-stiff ODEs, DAEs, and sensitivities |
| **DifferentialEquations.jl** | Comprehensive Julia suite: ODE, SDE, DAE, DDE, event handling, symplectic methods |
| **MATLAB `ode45`, `ode15s`, `ode23t`** | Standard adaptive solvers, including stiff and DAE variants |
| **CasADi** | Integrators (RK, collocation, CVODES/IDAS) with automatic differentiation for optimal control |
| **acados** | Embedded integrators (ERK, IRK, GNSF) with sensitivity propagation for real-time MPC |
| **Drake** | Multibody simulation with integrators, contact solvers, and Lie-group-aware state handling |
| **MuJoCo, Bullet, DART** | Physics engines using fixed-step semi-implicit or complementarity-based schemes |
| **Assimulo** | Python wrapper over SUNDIALS and other solvers with event support |
| **Modelica tools (OpenModelica, Dymola)** | Equation-based modeling with DAE solvers and index reduction |

Available features and interfaces may differ across versions.

---

### Conclusion

Numerical integration converts continuous-time models into computable trajectories, and choosing the integrator is a design decision that affects accuracy, stability, cost, and physical fidelity. Order and adaptivity govern accuracy per cost; stability regions and implicitness govern stiff behavior; symplectic, variational, and Lie-group methods preserve the geometric structure that matters in long simulations of mechanical systems; DAE techniques and event handling cover constraints and contact. In real-time robotics, fixed-step methods with verified execution time and consistent discrete models across simulation, estimation, and control provide predictability, while adaptive and implicit solvers serve offline simulation, planning, and analysis.

**Key Points**

- Order determines convergence rate; stability region determines admissible step size; stiffness makes stability the binding constraint.
- Explicit Runge-Kutta suits non-stiff smooth problems; BDF, Radau, and Rosenbrock suit stiff ones.
- Symplectic and Lie-group integrators preserve invariants that generic methods drift away from.
- Constraints, contact events, and stochastic terms each need dedicated treatment rather than a generic ODE solver.
- Verify with convergence tests, invariant monitoring, and reference solutions.

**Related Topics**

- Runge-Kutta Methods and Butcher Tableaux
- Stiff Systems and Implicit Solvers
- Symplectic and Variational Integrators
- Lie Group Integrators and Attitude Propagation
- Differential-Algebraic Equations and Constraint Stabilization
- Event Detection and Hybrid Systems Simulation
- Contact Dynamics and Complementarity Time-Stepping
- Sensitivity Analysis and Automatic Differentiation through Integrators
- Direct Collocation and Multiple Shooting
- Stochastic Differential Equations and Numerical Schemes
- Discretization of Continuous-Time Control Systems