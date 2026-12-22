## State Space Models


### Scope and Role in Robotic Systems

A state-space model describes a dynamic system as a set of first-order differential (or difference) equations in a vector of internal variables, the **state**. The state is the minimal memory needed to predict future behavior given future inputs. In robotics and automation, state-space models are the common language for:

- plant modeling (manipulators, mobile bases, multirotors, actuators with electrical and mechanical dynamics);
- multi-input multi-output (MIMO) control design (pole placement, LQR, MPC);
- state estimation (observers, Kalman filters);
- simulation, discretization and code generation for embedded controllers;
- system identification from measured input/output data.

Transfer functions describe only input/output behavior of a linear time-invariant (LTI) system at zero initial conditions. State-space models additionally expose internal dynamics, handle nonzero initial conditions, and scale naturally to MIMO and nonlinear systems.

**Key Points**

- The state $x$ summarizes the system's past; the model is $\dot x = f(x,u)$, $y = h(x,u)$ in general.
- For LTI systems the model reduces to four matrices $(A, B, C, D)$.
- The state representation of a given input/output behavior is not unique: any invertible change of coordinates yields an equivalent model.
- Controllability and observability determine whether the state can be steered and reconstructed.

### Fundamental Formulation

#### Continuous-Time Nonlinear Form

$$\dot x(t) = f\big(x(t), u(t), t\big), \qquad y(t) = h\big(x(t), u(t), t\big)$$

where $x \in \mathbb{R}^n$ is the state, $u \in \mathbb{R}^m$ the input, and $y \in \mathbb{R}^p$ the output.

#### Continuous-Time LTI Form

$$\dot x = A x + B u, \qquad y = C x + D u$$

| Matrix | Dimension | Name | Meaning |
| --- | --- | --- | --- |
| $A$ | $n \times n$ | System (dynamics) matrix | Internal dynamics; eigenvalues are the system poles |
| $B$ | $n \times m$ | Input matrix | How inputs drive the states |
| $C$ | $p \times n$ | Output (measurement) matrix | Which combinations of states are measured |
| $D$ | $p \times m$ | Feedthrough matrix | Direct input-to-output path (often zero) |

#### Discrete-Time LTI Form

$$x[k+1] = A_d\,x[k] + B_d\,u[k], \qquad y[k] = C_d\,x[k] + D_d\,u[k]$$

Digital controllers and estimators operate on this form, with $k$ indexing samples at period $T_s$.

#### Solution of the LTI State Equation

$$x(t) = e^{A(t-t_0)}x(t_0) + \int_{t_0}^{t} e^{A(t-\tau)}B\,u(\tau)\,d\tau$$

The matrix exponential $e^{At} = \sum_{k=0}^{\infty} \dfrac{(At)^k}{k!}$ is the **state transition matrix** $\Phi(t)$. The first term is the zero-input (free) response; the second is the zero-state (forced) response. The output is $y(t) = Cx(t) + Du(t)$.

**Transfer-function relation.** Taking the Laplace transform with zero initial state:

$$G(s) = C(sI - A)^{-1}B + D$$

The poles of $G(s)$ are a subset of the eigenvalues of $A$. Uncontrollable or unobservable modes cancel in $G(s)$ and are invisible from the input/output map, yet they remain in the state dynamics.

### Building State-Space Models

#### Choosing State Variables

Common physical choices:

- **Mechanical:** positions and velocities of each inertia (energy-storing element).
- **Electrical:** capacitor voltages and inductor currents.
- **Thermal/fluid:** temperatures, pressures, levels.

The number of states equals the number of independent energy-storing elements (for physical systems) or the order of the equivalent differential equation.

**Example (DC motor with current dynamics)**

Electrical: $L\dfrac{di}{dt} = v - R i - K_e\omega$. Mechanical: $J\dfrac{d\omega}{dt} = K_t i - b\omega - \tau_L$.

With state $x = [i,\ \omega]^T$, input $u = v$, disturbance $\tau_L$ treated as a second input, and output $y = \omega$:

$$A = \begin{bmatrix} -R/L & -K_e/L \\ K_t/J & -b/J \end{bmatrix},\quad B = \begin{bmatrix} 1/L & 0 \\ 0 & -1/J \end{bmatrix},\quad C = \begin{bmatrix} 0 & 1 \end{bmatrix},\quad D = \begin{bmatrix} 0 & 0 \end{bmatrix}$$

Adding the shaft angle $\theta$ as a third state ($\dot\theta = \omega$) yields a position-control model.

**Example (mass-spring-damper)**

For $m\ddot q + c\dot q + k q = F$, with $x = [q,\ \dot q]^T$:

$$A = \begin{bmatrix} 0 & 1 \\ -k/m & -c/m \end{bmatrix},\quad B = \begin{bmatrix} 0 \\ 1/m \end{bmatrix},\quad C = \begin{bmatrix} 1 & 0 \end{bmatrix},\quad D = 0$$

The eigenvalues satisfy $\lambda^2 + (c/m)\lambda + k/m = 0$, so $\omega_n = \sqrt{k/m}$ and $\zeta = c/(2\sqrt{km})$.

#### Canonical Forms from Transfer Functions

For $G(s) = \dfrac{b_{n-1}s^{n-1}+\dots+b_0}{s^n + a_{n-1}s^{n-1}+\dots+a_0}$ (strictly proper):

**Controllable canonical form**

$$A = \begin{bmatrix} 0 & 1 & \cdots & 0 \\ \vdots & & \ddots & \vdots \\ 0 & 0 & \cdots & 1 \\ -a_0 & -a_1 & \cdots & -a_{n-1} \end{bmatrix},\quad B = \begin{bmatrix} 0 \\ \vdots \\ 0 \\ 1 \end{bmatrix},\quad C = \begin{bmatrix} b_0 & b_1 & \cdots & b_{n-1} \end{bmatrix}$$

**Observable canonical form** is the transpose-dual: $A_o = A_c^T$, $B_o = C_c^T$, $C_o = B_c^T$.

**Modal (diagonal) form** applies when $A$ has distinct eigenvalues: $A = \operatorname{diag}(\lambda_1,\dots,\lambda_n)$, decoupling the modes.

Canonical forms are convenient for derivations and pole placement, but they can be numerically ill-conditioned for high order [Inference: conditioning depends on pole spread]. Prefer balanced or physically meaningful coordinates in implementation.

#### Nonlinear Robot Models

Rigid-body manipulators obey

$$M(q)\ddot q + C(q,\dot q)\dot q + g(q) = \tau$$

With $x = [q^T,\ \dot q^T]^T$:

$$\dot x = \begin{bmatrix} \dot q \\ M(q)^{-1}\big(\tau - C(q,\dot q)\dot q - g(q)\big) \end{bmatrix}$$

This is a control-affine nonlinear state-space model. Mobile robots, for example a unicycle with state $[x,\ y,\ \theta]^T$ and inputs $[v,\ \omega]^T$:

$$\dot x = v\cos\theta,\quad \dot y = v\sin\theta,\quad \dot\theta = \omega$$

### Linearization

Given $\dot x = f(x,u)$ and an equilibrium $(x_0, u_0)$ with $f(x_0,u_0) = 0$, define deviations $\delta x = x - x_0$, $\delta u = u - u_0$. The first-order Taylor expansion gives

$$\delta\dot x \approx A\,\delta x + B\,\delta u,\qquad A = \left.\frac{\partial f}{\partial x}\right|_{(x_0,u_0)},\quad B = \left.\frac{\partial f}{\partial u}\right|_{(x_0,u_0)}$$

and similarly $C = \partial h/\partial x$, $D = \partial h/\partial u$ at the operating point.

**Example (inverted pendulum on a cart, upright equilibrium)**

Linearized about $\theta = 0$ (uses a standard frictionless cart-pole with the pendulum modeled as a point mass $m$ on a massless rod of length $l$; cart mass $M$). With $x = [p,\ \dot p,\ \theta,\ \dot\theta]^T$ and input force $F$:

$$A = \begin{bmatrix} 0 & 1 & 0 & 0 \\ 0 & 0 & -\dfrac{mg}{M} & 0 \\ 0 & 0 & 0 & 1 \\ 0 & 0 & \dfrac{(M+m)g}{Ml} & 0 \end{bmatrix},\quad B = \begin{bmatrix} 0 \\ \dfrac{1}{M} \\ 0 \\ -\dfrac{1}{Ml} \end{bmatrix}$$

The positive real eigenvalue $\sqrt{(M+m)g/(Ml)}$ confirms open-loop instability. Sign conventions depend on how $\theta$ is defined (measured from vertical, direction of positive rotation), so verify against your own coordinate definitions.

Linearization is valid only near the operating point. Gain scheduling or nonlinear/linear-parameter-varying (LPV) methods extend it over wider regions.

### Stability and Modes

For the LTI system $\dot x = Ax$, stability is determined by the eigenvalues $\lambda_i$ of $A$:

| Condition | Result |
| --- | --- |
| All $\operatorname{Re}(\lambda_i) < 0$ | Asymptotically stable |
| Any $\operatorname{Re}(\lambda_i) > 0$ | Unstable |
| Some $\operatorname{Re}(\lambda_i) = 0$, none positive | Marginally stable if those eigenvalues are semisimple (no Jordan blocks); otherwise unstable |

For discrete-time systems, stability requires all eigenvalues of $A_d$ strictly inside the unit circle: $\lvert\lambda_i\rvert < 1$.

**Modal decomposition.** With right eigenvectors $v_i$ and left eigenvectors $w_i^T$ (normalized so $w_i^T v_j = \delta_{ij}$):

$$x(t) = \sum_{i=1}^{n} v_i\,e^{\lambda_i t}\,w_i^T x(0)$$

Each mode $e^{\lambda_i t}$ is excited according to the projection of the initial state onto $w_i$. Complex eigenvalue pairs $\lambda = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$ give oscillatory modes.

**Lyapunov stability.** $A$ is Hurwitz (all eigenvalues in the open left half-plane) if and only if for any $Q \succ 0$ the Lyapunov equation

$$A^T P + P A = -Q$$

has a unique solution $P \succ 0$. The function $V(x) = x^T P x$ then decreases along trajectories. For discrete time: $A_d^T P A_d - P = -Q$.

### Controllability and Observability

#### Controllability

The pair $(A, B)$ is controllable if the state can be driven from any initial value to any final value in finite time by some input.

$$\mathcal{C} = \begin{bmatrix} B & AB & A^2B & \cdots & A^{n-1}B \end{bmatrix}, \qquad \text{controllable} \iff \operatorname{rank}(\mathcal{C}) = n$$

**PBH test.** $(A,B)$ is controllable iff $\operatorname{rank}[\lambda I - A,\ B] = n$ for every eigenvalue $\lambda$ of $A$.

The **controllability Gramian** for a stable system,

$$W_c = \int_0^{\infty} e^{A\tau}BB^Te^{A^T\tau}\,d\tau,$$

solves $AW_c + W_cA^T + BB^T = 0$. Its small eigenvalues identify state directions that are hard to excite.

**Stabilizability** is the weaker condition that all uncontrollable modes are stable.

#### Observability

The pair $(A, C)$ is observable if the initial state can be uniquely determined from the input and output over a finite interval.

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix}, \qquad \text{observable} \iff \operatorname{rank}(\mathcal{O}) = n$$

**PBH test.** $(A,C)$ is observable iff $\operatorname{rank}\begin{bmatrix}\lambda I - A \\ C\end{bmatrix} = n$ for every eigenvalue $\lambda$.

The **observability Gramian** $W_o$ solves $A^TW_o + W_oA + C^TC = 0$. **Detectability** requires all unobservable modes to be stable.

**Duality.** $(A,B)$ is controllable iff $(A^T, B^T)$ is observable. Every controller-design result has an estimator-design counterpart.

**Numerical caution.** Rank tests on $\mathcal{C}$ and $\mathcal{O}$ are ill-conditioned for larger $n$ because the columns become nearly parallel. For high-order or badly scaled systems, use Gramian eigenvalues, singular values, or the staircase (Kalman decomposition) algorithm instead of a raw rank computation.

#### Kalman Decomposition

Any LTI system can be transformed into coordinates that separate four subsystems:

| Subsystem | Controllable | Observable | Appears in $G(s)$ |
| --- | --- | --- | --- |
| 1 | Yes | Yes | Yes |
| 2 | Yes | No | No |
| 3 | No | Yes | No |
| 4 | No | No | No |

The transfer function reflects only the controllable-and-observable part. This is the formal reason a state-space model can hide unstable internal dynamics that a transfer function conceals.

**Minimal realization.** A realization with the smallest possible $n$ is exactly one that is both controllable and observable. Its order equals the McMillan degree of $G(s)$.

### Similarity Transformations and Realizations

For an invertible $T$, define $x = T\tilde x$. Then

$$\tilde A = T^{-1}AT,\quad \tilde B = T^{-1}B,\quad \tilde C = CT,\quad \tilde D = D$$

Eigenvalues, transfer function, controllability and observability are invariant. The internal coordinates change.

**Balanced realization.** Choose $T$ such that $W_c = W_o = \operatorname{diag}(\sigma_1,\dots,\sigma_n)$ where $\sigma_i$ are the Hankel singular values. States with small $\sigma_i$ contribute little to input/output behavior and are candidates for truncation (balanced model reduction). Balanced truncation preserves stability and provides an a priori error bound:

$$\lVert G - G_r\rVert_\infty \le 2\sum_{i=r+1}^{n}\sigma_i$$

### Discretization

Digital implementations require $(A_d, B_d)$ from $(A, B)$ at sampling period $T_s$.

#### Zero-Order Hold (ZOH)

Assuming the input is piecewise constant between samples:

$$A_d = e^{AT_s},\qquad B_d = \int_0^{T_s} e^{A\tau}\,d\tau\;B$$

When $A$ is invertible, $B_d = A^{-1}(A_d - I)B$. In general, compute both from a single augmented matrix exponential:

$$\exp\!\left(\begin{bmatrix} A & B \\ 0 & 0\end{bmatrix}T_s\right) = \begin{bmatrix} A_d & B_d \\ 0 & I\end{bmatrix}$$

This form is valid even when $A$ is singular, such as in the presence of integrator states. $C_d = C$, $D_d = D$.

#### Other Methods

| Method | Mapping | Properties |
| --- | --- | --- |
| Forward Euler | $A_d = I + AT_s$, $B_d = BT_s$ | Simple; can destabilize a stable system if $T_s$ is too large |
| Backward Euler | $A_d = (I - AT_s)^{-1}$, $B_d = A_d B T_s$ | Preserves stability; adds numerical damping |
| Tustin (bilinear) | $A_d = (I - \tfrac{T_s}{2}A)^{-1}(I + \tfrac{T_s}{2}A)$ | Maps left half-plane to unit disk; frequency warping |
| First-order hold | Assumes linearly interpolated input | More accurate for smooth inputs |

**Eigenvalue mapping.** Under ZOH, each continuous eigenvalue $\lambda_i$ maps to $z_i = e^{\lambda_i T_s}$. The sampling period must be short relative to the fastest dynamics of interest.

**Example (mass-spring-damper, discretization)**

```python
import numpy as np
from scipy.linalg import expm
from scipy import signal

m, c, k = 1.0, 0.4, 25.0
A = np.array([[0.0, 1.0], [-k/m, -c/m]])
B = np.array([[0.0], [1.0/m]])
C = np.array([[1.0, 0.0]])
D = np.array([[0.0]])
Ts = 0.01

# ZOH via augmented matrix exponential
n, mm = A.shape[0], B.shape[1]
M = np.zeros((n + mm, n + mm))
M[:n, :n] = A
M[:n, n:] = B
E = expm(M * Ts)
Ad, Bd = E[:n, :n], E[:n, n:]

# Cross-check with SciPy
Ad2, Bd2, Cd2, Dd2, _ = signal.cont2discrete((A, B, C, D), Ts, method="zoh")
print(np.allclose(Ad, Ad2), np.allclose(Bd, Bd2))

# Eigenvalue mapping check: z = exp(lambda * Ts)
lam = np.linalg.eigvals(A)
print(np.allclose(np.sort_complex(np.exp(lam * Ts)),
                  np.sort_complex(np.linalg.eigvals(Ad))))
```

**Output**

```text
True True
True
```

### Feedback Control in State Space

#### State Feedback and Pole Placement

With full-state feedback $u = -Kx + N r$, the closed loop is

$$\dot x = (A - BK)x + BNr$$

If $(A,B)$ is controllable, the eigenvalues of $A - BK$ can be placed arbitrarily (for real-symmetric pole sets) by choosing $K$. Ackermann's formula (single-input):

$$K = \begin{bmatrix}0 & \cdots & 0 & 1\end{bmatrix}\mathcal{C}^{-1}\,\phi_d(A)$$

where $\phi_d$ is the desired characteristic polynomial. Ackermann's formula is numerically fragile for larger $n$. Robust methods such as the Kautsky–Nichols–Van Dooren algorithm (`scipy.signal.place_poles`) are preferred.

Aggressive pole placement demands large gains and control effort, and amplifies noise and unmodeled dynamics. Place poles with actuator limits and sensor noise in view.

**Reference tracking.** For $y \to r$ at DC with $D=0$, the feedforward gain is

$$N = -\big[C(A - BK)^{-1}B\big]^{-1}$$

This depends on exact model knowledge. For robustness to model error and constant disturbances, add integral action by augmenting the state with $\dot x_I = r - y$ and designing $K$ for the augmented system.

#### Linear Quadratic Regulator (LQR)

LQR minimizes

$$J = \int_0^{\infty}\big(x^TQx + u^TRu\big)\,dt,\qquad Q \succeq 0,\ R \succ 0$$

The optimal law is $u = -Kx$ with $K = R^{-1}B^TP$, where $P \succeq 0$ solves the continuous algebraic Riccati equation (CARE):

$$A^TP + PA - PBR^{-1}B^TP + Q = 0$$

Existence of a stabilizing solution requires $(A,B)$ stabilizable and $(Q^{1/2}, A)$ detectable. LQR gives guaranteed stability margins for the full-state-feedback loop (at least infinite gain margin upward, 50% gain reduction, and 60° phase margin for the single-input case). These guarantees do not carry over once an observer is added [Inference: see LQG robustness loss].

The discrete counterpart solves the discrete algebraic Riccati equation (DARE):

$$P = A_d^TPA_d - A_d^TPB_d\big(R + B_d^TPB_d\big)^{-1}B_d^TPA_d + Q,\quad K = \big(R + B_d^TPB_d\big)^{-1}B_d^TPA_d$$

Common starting point for tuning: Bryson's rule, $Q_{ii} = 1/(\text{max acceptable } x_i)^2$ and $R_{jj} = 1/(\text{max acceptable } u_j)^2$.

#### Observers

When the full state is not measured, a Luenberger observer reconstructs it:

$$\dot{\hat x} = A\hat x + Bu + L(y - C\hat x)$$

The estimation error $e = x - \hat x$ obeys $\dot e = (A - LC)e$. If $(A,C)$ is observable, the observer poles can be placed arbitrarily. A typical practice is to place observer poles 2 to 10 times faster than the controller poles, balancing convergence speed against noise amplification [Inference: the ratio is a rule of thumb, not a guarantee].

**Separation principle.** For LTI systems, the controller gain $K$ and observer gain $L$ can be designed independently. The closed-loop eigenvalues are the union of the eigenvalues of $A-BK$ and $A-LC$:

$$\det\!\big(sI - A_{cl}\big) = \det(sI - A + BK)\;\det(sI - A + LC)$$

when the control law uses $u = -K\hat x$. Separation guarantees nominal stability only; robustness to model error can be poor.

#### Kalman Filter (Steady-State View)

For $\dot x = Ax + Bu + w$, $y = Cx + v$ with process noise covariance $W$ and measurement noise covariance $V$ (both zero-mean, white, uncorrelated), the optimal steady-state observer gain is $L = PC^TV^{-1}$ where $P$ solves the filter Riccati equation:

$$AP + PA^T - PC^TV^{-1}CP + W = 0$$

This is the dual of LQR. The full time-varying discrete Kalman filter uses prediction and update steps:

$$\hat x_{k|k-1} = A_d\hat x_{k-1|k-1} + B_du_{k-1},\qquad P_{k|k-1} = A_dP_{k-1|k-1}A_d^T + W_d$$



$$K_k = P_{k|k-1}C^T\big(CP_{k|k-1}C^T + V_d\big)^{-1},\quad \hat x_{k|k} = \hat x_{k|k-1} + K_k\big(y_k - C\hat x_{k|k-1}\big)$$



$$P_{k|k} = (I - K_kC)P_{k|k-1}$$

In practice, use the Joseph form $P_{k|k} = (I-K_kC)P_{k|k-1}(I-K_kC)^T + K_kV_dK_k^T$ to preserve symmetry and positive-semidefiniteness. Combining LQR with a Kalman filter gives LQG control.

**Example (LQR and observer on the discretized mass-spring-damper)**

```python
import numpy as np
from scipy import linalg, signal

m, c, k = 1.0, 0.4, 25.0
A = np.array([[0.0, 1.0], [-k/m, -c/m]])
B = np.array([[0.0], [1.0/m]])
C = np.array([[1.0, 0.0]])
Ts = 0.01

Ad, Bd, Cd, _, _ = signal.cont2discrete((A, B, C, np.zeros((1, 1))), Ts, method="zoh")

# Controllability / observability
Ctrb = np.hstack([Bd, Ad @ Bd])
Obsv = np.vstack([Cd, Cd @ Ad])
print("rank ctrb:", np.linalg.matrix_rank(Ctrb),
      " rank obsv:", np.linalg.matrix_rank(Obsv))

# Discrete LQR
Q = np.diag([10.0, 1.0])
R = np.array([[0.1]])
P = linalg.solve_discrete_are(Ad, Bd, Q, R)
K = np.linalg.solve(R + Bd.T @ P @ Bd, Bd.T @ P @ Ad)
print("closed-loop |eig|:", np.abs(np.linalg.eigvals(Ad - Bd @ K)))

# Steady-state Kalman gain (dual DARE)
W = np.diag([1e-4, 1e-2])   # process noise covariance
V = np.array([[1e-3]])      # measurement noise covariance
Pf = linalg.solve_discrete_are(Ad.T, Cd.T, W, V)
Lk = Pf @ Cd.T @ np.linalg.inv(Cd @ Pf @ Cd.T + V)   # predictor-form correction gain

# Simulate: plant + estimator + LQR on estimate
rng = np.random.default_rng(0)
x = np.array([[1.0], [0.0]])
xh = np.zeros((2, 1))
for _ in range(500):
    u = -K @ xh
    y = Cd @ x + rng.normal(0, np.sqrt(V[0, 0]))
    x = Ad @ x + Bd @ u + rng.multivariate_normal([0, 0], W).reshape(2, 1)
    xp = Ad @ xh + Bd @ u                     # predict
    xh = xp + Lk @ (y - Cd @ xp)              # update
print("final true state:", x.ravel(), " final estimate:", xh.ravel())
```

**Output**

```text
rank ctrb: 2  rank obsv: 2
closed-loop |eig|: [<1, <1]   (both strictly inside the unit circle)
final true state: near zero (noise-limited)
final estimate:   near zero (noise-limited)
```

Exact numbers vary with the noise realization and library version.

### Simulation and Numerical Integration

For nonlinear or time-varying models, simulate $\dot x = f(x,u,t)$ numerically.

| Integrator | Order | Use |
| --- | --- | --- |
| Forward Euler | 1 | Debugging only; poor accuracy and stability |
| RK4 (fixed step) | 4 | Standard for real-time and hardware-in-the-loop simulation |
| Dormand–Prince (RK45), adaptive | 4(5) | General offline simulation of non-stiff systems |
| BDF / Radau (implicit) | variable | Stiff systems (large spread of time constants, e.g. electrical vs. mechanical) |

The RK4 step is

$$k_1 = f(x_n,u_n),\quad k_2 = f\!\left(x_n + \tfrac{h}{2}k_1,u_n\right),\quad k_3 = f\!\left(x_n + \tfrac{h}{2}k_2,u_n\right),\quad k_4 = f(x_n + hk_3,u_n)$$



$$x_{n+1} = x_n + \tfrac{h}{6}\big(k_1 + 2k_2 + 2k_3 + k_4\big)$$

with input held constant over the step. Choose the step size $h$ relative to the fastest eigenvalue: an explicit method needs $h\lvert\lambda_{max}\rvert$ within its stability region (for RK4 on the negative real axis, roughly $h\lvert\lambda\rvert \lesssim 2.78$).

**Example (nonlinear pendulum, SciPy)**

```python
import numpy as np
from scipy.integrate import solve_ivp

g, l, b = 9.81, 1.0, 0.1

def f(t, x, u=0.0):
    th, om = x
    return [om, -(g/l)*np.sin(th) - b*om + u]

sol = solve_ivp(f, (0.0, 10.0), [np.pi/3, 0.0],
                method="RK45", rtol=1e-8, atol=1e-10, dense_output=True)
print(sol.y[:, -1])
```

### Model Analysis Tools

```python
import numpy as np
import control as ct   # python-control

A = np.array([[0, 1], [-25, -0.4]])
B = np.array([[0], [1]])
C = np.array([[1, 0]])
D = np.array([[0]])

sys = ct.ss(A, B, C, D)
print(ct.poles(sys))                 # eigenvalues of A
print(ct.tf(sys))                    # transfer function
print(ct.ctrb(A, B).shape, ct.obsv(A, C).shape)
K, S, E = ct.lqr(sys, np.diag([10, 1]), np.array([[0.1]]))
t, y = ct.step_response(ct.ss(A - B @ K, B, C, D))
```

Equivalent functionality exists in MATLAB/Control System Toolbox (`ss`, `ctrb`, `obsv`, `lqr`, `place`, `balreal`, `c2d`) and in Julia's ControlSystems.jl. Function names and return conventions vary by library version, so consult the installed documentation.

### Extensions

#### Time-Varying and LPV Models

$\dot x = A(t)x + B(t)u$ has solution via the state transition matrix $\Phi(t,t_0)$ satisfying $\partial\Phi/\partial t = A(t)\Phi$, but $\Phi \ne e^{\int A}$ in general (the matrices $A(t_1)$ and $A(t_2)$ need not commute). Linear parameter-varying (LPV) models let $A$, $B$ depend on a measurable scheduling parameter $\rho(t)$ (for example velocity or payload), supporting gain-scheduled controller synthesis.

#### Descriptor and Constrained Systems

Multibody systems with kinematic constraints yield differential-algebraic equations $E\dot x = Ax + Bu$ with singular $E$. These require index reduction or DAE solvers, not the standard ODE integrators.

#### Stochastic State-Space Models

$$x_{k+1} = A x_k + B u_k + w_k,\quad y_k = C x_k + D u_k + v_k$$

with $w_k \sim \mathcal{N}(0, W)$, $v_k \sim \mathcal{N}(0, V)$. This is the model class assumed by the Kalman filter. Non-Gaussian, strongly nonlinear cases are handled by the extended, unscented, or particle filters.

#### Delays

Pure input delay $\tau$ makes the system infinite-dimensional. Practical treatments: augment the state with a delay line of $\lceil \tau/T_s\rceil$ samples (discrete time), use a Padé approximation $e^{-s\tau} \approx \dfrac{1 - s\tau/2}{1 + s\tau/2}$, or design a Smith predictor. A Padé approximation adds a right-half-plane zero, which limits achievable bandwidth.

#### Model Predictive Control

Predict $x[k+j]$ over a horizon $N$ using $x[k+1] = A_dx[k] + B_du[k]$, and solve

$$\min_{u_0,\dots,u_{N-1}}\ \sum_{j=0}^{N-1}\big(x_j^TQx_j + u_j^TRu_j\big) + x_N^TP_fx_N \quad\text{s.t.}\quad x_{j+1}=A_dx_j+B_du_j,\ \ x_j \in \mathcal{X},\ u_j \in \mathcal{U}$$

MPC is a receding-horizon strategy that natively handles MIMO dynamics and state/input constraints, relying on an accurate state-space model.

### System Identification

When first-principles modeling is impractical, estimate $(A,B,C,D)$ from data.

| Method | Idea | Notes |
| --- | --- | --- |
| Prediction error method (PEM) | Minimize output prediction error over parameters | Flexible; nonconvex, needs good initialization |
| Subspace identification (N4SID, MOESP) | Estimate the state sequence via SVD of Hankel-structured data matrices | Non-iterative; good for MIMO; order chosen from singular-value gap |
| Eigensystem Realization Algorithm (ERA) | Build a Hankel matrix from impulse-response (Markov) parameters and factor by SVD | Standard for structural and flexible-body modal models |
| SINDy / neural state-space models | Regression on candidate nonlinear terms or learned $f_\theta(x,u)$ | Data-hungry; validate on held-out trajectories |

**Excitation.** Inputs must be persistently exciting (chirp, PRBS, multisine) across the frequency band of interest. Validate with data not used in fitting, and check residual whiteness. Sensor delays, quantization, and actuator saturation bias identified models if unmodeled.

### Implementation Workflow

```mermaid
flowchart TD
    A["Physical system and requirements"] --> B["Choose states, inputs, outputs"]
    B --> C["Derive nonlinear model f(x,u), h(x,u)"]
    C --> D["Linearize at operating point(s)"]
    D --> E["Check stability, controllability, observability"]
    E --> F{"Minimal and well-conditioned?"}
    F -- No --> G["Rescale, balance, or reduce order"]
    G --> E
    F -- Yes --> H["Discretize at Ts (ZOH or Tustin)"]
    H --> I["Design controller K and estimator L"]
    I --> J["Simulate on nonlinear plant"]
    J --> K["Add delays, noise, saturation, quantization"]
    K --> L{"Meets specs and margins?"}
    L -- No --> I
    L -- Yes --> M["Deploy: fixed-step code, verify timing"]
```

**Practical guidance**

- **Scaling.** Normalize states to comparable magnitudes (for example radians vs. millimeters). Badly scaled $A$ hurts eigenvalue computation, Gramians and Riccati solutions.
- **Verify the linearization.** Compare the linear model's step response to the nonlinear simulation near the operating point.
- **Sample time.** Pick $T_s$ roughly 10 to 30 times faster than the closed-loop bandwidth as a common starting range [Inference: application-dependent], and check that estimator dynamics and computation fit inside it.
- **Actuator limits.** State-feedback designs assume linear actuation. Add anti-windup or use constrained methods (MPC) when saturation is active.
- **Unmodeled dynamics.** Check robustness with singular-value plots, or perturb parameters ±20% and re-simulate.
- **Real-time code.** Precompute $K$, $L$, and discretized matrices offline. Use fixed-size arrays, avoid dynamic allocation, and fix the update order (read sensors, estimate, compute control, write actuators).

**Example (C, fixed-size state-feedback with observer step)**

```c
#include <stddef.h>

#define NX 2
#define NU 1
#define NY 1

typedef struct {
    float Ad[NX][NX], Bd[NX][NU], Cd[NY][NX];
    float K[NU][NX];     /* state-feedback gain      */
    float L[NX][NY];     /* observer correction gain */
    float xh[NX];        /* state estimate           */
} ctrl_t;

/* One control cycle: returns u in *u. y is the current measurement. */
void ctrl_step(ctrl_t *c, const float y[NY], float u[NU])
{
    /* u = -K * xh */
    for (size_t i = 0; i < NU; ++i) {
        float s = 0.0f;
        for (size_t j = 0; j < NX; ++j) s += c->K[i][j] * c->xh[j];
        u[i] = -s;
    }

    /* innovation: y - C * xh */
    float innov[NY];
    for (size_t i = 0; i < NY; ++i) {
        float s = 0.0f;
        for (size_t j = 0; j < NX; ++j) s += c->Cd[i][j] * c->xh[j];
        innov[i] = y[i] - s;
    }

    /* xh <- Ad*xh + Bd*u + L*innov (current-estimator form omitted for brevity;
       this is the predictor form, so L must be designed accordingly) */
    float xn[NX];
    for (size_t i = 0; i < NX; ++i) {
        float s = 0.0f;
        for (size_t j = 0; j < NX; ++j) s += c->Ad[i][j] * c->xh[j];
        for (size_t j = 0; j < NU; ++j) s += c->Bd[i][j] * u[j];
        for (size_t j = 0; j < NY; ++j) s += c->L[i][j] * innov[j];
        xn[i] = s;
    }
    for (size_t i = 0; i < NX; ++i) c->xh[i] = xn[i];
}
```

The predictor-form gain in this code differs from the update-form gain $L_k$ used in the Python example above. Match the form used at design time and in code, or the estimator dynamics will not be what was designed.

### Common Pitfalls

- Treating a transfer function as equivalent to the state model, and missing hidden unstable modes that are uncontrollable or unobservable.
- Linearizing about a point that is not an equilibrium (the affine term $f(x_0,u_0)\ne 0$ is then dropped silently).
- Discretizing with forward Euler at a step size where a stable plant becomes unstable.
- Using the rank of $\mathcal{C}$ or $\mathcal{O}$ as a numerical test for high-order or badly scaled systems.
- Placing poles very fast, producing enormous gains, saturation and noise amplification.
- Mixing predictor-form and update-form observer gains between design and code.
- Assuming LQR margins survive once an observer is added.
- Confusing state-space coordinates: matrices from one coordinate choice (for example canonical form) do not carry the physical meaning of the original states.
- Ignoring sensor delay and sample-time jitter in the discrete model.
- Applying a single linearization far from its operating point.

**Conclusion**

State-space models represent dynamics as first-order vector equations, giving one framework for modeling, analysis, control and estimation of MIMO and nonlinear robotic systems. The LTI quadruple $(A,B,C,D)$ supports eigenvalue-based stability analysis, Gramian-based controllability and observability tests, and model reduction through balanced realizations. Discretization by zero-order hold connects the continuous physical model to the digital controller. Pole placement, LQR, observers and Kalman filters all operate directly on this representation, and MPC and system identification extend it to constrained and data-driven settings. Effective practice combines a physically grounded model, verified linearizations, careful numerics, and validation against a nonlinear simulation with realistic delays, noise and actuator limits.

**Related Topics**

- Lyapunov theory for nonlinear systems and region-of-attraction estimation
- Feedback linearization and passivity-based control for manipulators
- Extended, unscented and error-state Kalman filters
- Model predictive control formulation and real-time QP solvers
- Balanced truncation and modal model reduction
- Subspace identification (N4SID, MOESP) and the Eigensystem Realization Algorithm
- Robust control: $H_\infty$ synthesis, $\mu$-analysis, singular-value loop shaping
- LPV modeling and gain scheduling
- Differential-algebraic models of constrained multibody systems
- Hybrid and switched system models for legged locomotion and contact