## Data-Driven Control


### Overview

**Data-driven control** designs or tunes a controller directly from measured input-output (or input-state) data, either bypassing an explicit parametric plant model or using the data as the model itself. It addresses a recurring Industry 4.0 problem: physical models of machines, processes, and robots are costly to derive, drift with wear, and differ between nominally identical units, while historian, SCADA, and edge platforms already log abundant operating data.

**Two design paradigms**

| Paradigm | Pipeline | Typical methods |
| --- | --- | --- |
| **Indirect** (identify, then design) | Data → model $\hat G$ → controller | Least squares, prediction-error methods (PEM), subspace identification, SINDy, DMD with control, Koopman models, Gaussian-process models |
| **Direct** (design from data) | Data → controller parameters | VRFT, IFT, data-driven LQR/LMI, DeePC, extremum seeking, model-free RL, iterative learning control |

**Key Points**

- "Direct" methods replace *model identification* with a *controller-parameter or trajectory-prediction* step, so errors are not propagated through an intermediate model.
- In the noise-free linear time-invariant (LTI) case with rich enough data, direct and indirect designs are mathematically equivalent; they differ under noise, nonlinearity, and finite data.
- Guarantees depend on assumptions about data richness (persistency of excitation), noise bounds, and the true system class; these must be checked, not assumed.
- Data-driven control complements, and does not replace, safety layers and constraint handling.

### Foundations

#### Behavioral View and Trajectory Library

In the behavioral approach, a system is the set $\mathcal{B}$ of all admissible input-output trajectories. For an LTI system $x_{k+1}=Ax_k+Bu_k$, $y_k=Cx_k+Du_k$ with state dimension $n$, input dimension $m$, and *lag* (observability index) $\ell$, any sufficiently long recorded trajectory generates *every* other trajectory through linear combinations of its time-shifted windows.

#### Hankel Matrix

For a signal $w = (w_0,\dots,w_{T-1})$ and depth $L$:

$$\mathcal{H}_L(w) = \begin{bmatrix} w_0 & w_1 & \cdots & w_{T-L} \\ w_1 & w_2 & \cdots & w_{T-L+1} \\ \vdots & & & \vdots \\ w_{L-1} & w_L & \cdots & w_{T-1} \end{bmatrix}\in\mathbb{R}^{Lm\times(T-L+1)}.$$

#### Persistency of Excitation

An input $u$ is **persistently exciting (PE) of order $L$** if $\mathcal{H}_L(u)$ has full row rank $Lm$. PE of order $L$ requires at least $T \ge (m+1)L-1$ samples.

#### Willems' Fundamental Lemma

If $(A,B)$ is controllable and the input data $u^d$ is PE of order $L+n$, then the columns of the stacked Hankel matrix

$$\begin{bmatrix}\mathcal{H}_L(u^d)\\ \mathcal{H}_L(y^d)\end{bmatrix}$$

span the *entire* set of length-$L$ trajectories of the system (the rank equals $Lm+n$). Hence a new length-$L$ trajectory $(u,y)$ is valid if and only if there exists $g$ with

$$\begin{bmatrix}\mathcal{H}_L(u^d)\\ \mathcal{H}_L(y^d)\end{bmatrix} g = \begin{bmatrix}u\\ y\end{bmatrix}.$$

This replaces the state-space model with a **non-parametric model**: the data matrices.

### Data-Driven State Feedback (Direct, LMI-Based)

Collect state data from an LTI system with unknown $(A,B)$:

$$X_0 = [x_0\ \cdots\ x_{T-1}],\quad X_1=[x_1\ \cdots\ x_T],\quad U_0 = [u_0\ \cdots\ u_{T-1}],\qquad X_1 = AX_0 + BU_0.$$

If $\begin{bmatrix}U_0\\X_0\end{bmatrix}$ has full row rank $m+n$, then for any $Q\in\mathbb{R}^{T\times n}$ satisfying $\begin{bmatrix}K\\ I\end{bmatrix}X_0Q = \begin{bmatrix}U_0\\X_0\end{bmatrix}Q$ with $K = U_0Q(X_0Q)^{-1}$:

$$A + BK = X_1 Q\,(X_0Q)^{-1}.$$

The closed-loop matrix is expressed purely in data. Stabilization reduces to a linear matrix inequality (LMI) in $Q$ (discrete time):

$$X_0Q = (X_0Q)^\top \succ 0,\qquad \begin{bmatrix} X_0Q & X_1Q \\ (X_1Q)^\top & X_0Q\end{bmatrix}\succ 0,\qquad K = U_0Q(X_0Q)^{-1}.$$

The second condition is a Schur-complement form of the Lyapunov inequality for $A+BK$. Variants minimize an $\mathcal{H}_2$ or LQR-type cost, and robust versions handle bounded noise using a matrix S-lemma, at the price of conservatism and more data.

### Data-Enabled Predictive Control (DeePC)

DeePC is a receding-horizon controller whose prediction model is the Hankel matrix. Partition the depth-$L$ matrices with $L = T_{\mathrm{ini}}+N$:

$$\mathcal{H}_L(u^d)=\begin{bmatrix}U_p\\U_f\end{bmatrix},\qquad \mathcal{H}_L(y^d)=\begin{bmatrix}Y_p\\Y_f\end{bmatrix},$$

with $U_p, Y_p$ having $T_{\mathrm{ini}}$ block rows (past, used to *implicitly estimate the state*) and $U_f,Y_f$ having $N$ block rows (future, the prediction horizon). Choose $T_{\mathrm{ini}}\ge \ell$ so that the initial condition is uniquely determined.

At each step, with the most recent $T_{\mathrm{ini}}$ measurements $(u_{\mathrm{ini}},y_{\mathrm{ini}})$:

$$\min_{g,u,y}\ \sum_{k=0}^{N-1}\Big(\|y_k-r_k\|_{Q}^2+\|u_k\|_R^2\Big)\quad\text{s.t.}\quad \begin{bmatrix}U_p\\Y_p\\U_f\\Y_f\end{bmatrix}g=\begin{bmatrix}u_{\mathrm{ini}}\\y_{\mathrm{ini}}\\u\\y\end{bmatrix},\quad u\in\mathcal{U},\ y\in\mathcal{Y}.$$

Apply $u_0$, shift the windows, and repeat.

**Equivalence.** For deterministic LTI systems with PE data and no terminal ingredients, DeePC is equivalent to model predictive control (MPC) with the true model.

**Regularization for noisy or nonlinear data.** With noisy Hankel matrices, the equality constraints cease to represent dynamics (the stacked matrix becomes full row rank, so *any* trajectory is "consistent" and the controller can predict impossible outputs). Standard remedies:

$$\min\ \text{cost} + \lambda_g\,\|g\|_p^2\ (\text{or }\|g\|_1) + \lambda_y\,\|\sigma_y\|_2^2,\qquad Y_pg = y_{\mathrm{ini}}+\sigma_y,$$

where $\sigma_y$ is a slack on the initial-output constraint. [Inference] Regularization strengths are problem-dependent and are commonly tuned by closed-loop validation; no universally optimal values exist.

| Aspect | Model-based MPC | DeePC |
| --- | --- | --- |
| Model | State-space / transfer function | Hankel matrices of raw data |
| State estimation | Observer/Kalman filter | Implicit via $(u_{\mathrm{ini}},y_{\mathrm{ini}})$ |
| Decision variables | $u$ (and $x$) | $g\in\mathbb{R}^{T-L+1}$, $u$, $y$ |
| Computation | Small QP | Larger QP (grows with data length $T$) |
| Noise handling | Estimator design | Regularization, slacks, data selection |

### Virtual Reference Feedback Tuning (VRFT)

VRFT tunes a fixed-structure controller $C(z;\theta)$, linear in $\theta$, from a **single open-loop (or closed-loop) experiment** $\{u,y\}$ so that the closed loop matches a reference model $M(z)$.

1. Choose the reference model $M(z)$ (desired closed-loop dynamics, with $M(1)=1$ for zero steady-state error).
2. Compute the **virtual reference** $r_v = M^{-1}y$ and **virtual error** $e_v = r_v - y$ (offline, non-causal filtering is allowed).
3. Choose a prefilter $F(z) = M(z)\big(1-M(z)\big)$ (a common choice that matches the model-reference criterion to first order).
4. Solve the least-squares problem

$$\hat\theta = \arg\min_\theta\ \sum_k\big(F u_k - C(z;\theta)\,F e_{v,k}\big)^2.$$

For $C(z;\theta)=\theta^\top\beta(z)$ this is a linear regression. If a controller in the class achieves perfect matching ($C^\star=\dfrac{M}{G(1-M)}$) and data are noise-free, VRFT recovers it exactly. With measurement noise, the estimate is biased unless instrumental variables are used.

### Other Data-Driven Families

| Method | Idea | Typical use |
| --- | --- | --- |
| **Iterative Feedback Tuning (IFT)** | Estimate the gradient of a closed-loop cost from dedicated experiments, then descend on controller parameters | PID tuning on repeatable processes |
| **Iterative Learning Control (ILC)** | Update the feedforward input trial-to-trial using the previous trial's error, $u_{j+1}=Q\,(u_j + L\,e_j)$ | Repetitive tasks (pick-and-place, wafer stages, printing) |
| **Extremum seeking** | Perturb parameters and demodulate the response to climb a performance map | Online optimization of steady-state performance |
| **SINDy / DMDc / Koopman** | Sparse regression or spectral methods to learn dynamics from data | Interpretable nonlinear models, MPC surrogates |
| **Gaussian-process (GP) models** | Bayesian regression gives predictions with calibrated uncertainty | Safe learning, residual-dynamics modeling |
| **Bayesian optimization of gains** | Sample-efficient search over controller parameters with safety constraints | Tuning on physical hardware |
| **Reinforcement learning (model-free)** | Learn a policy from interaction | Complex or poorly modeled processes, with safety layers |
| **Neural network controllers / surrogates** | Learned approximators of policy or dynamics | Fast online inference, [Inference] limited formal guarantees |

### Diagrams

```mermaid
flowchart TD
    D[Measured data: u, y, optionally x] --> I{Use an explicit model?}
    I -- Yes, indirect --> SID["System identification: LS / PEM / subspace / SINDy / GP"]
    SID --> MBC["Model-based design: LQR / MPC / H-infinity"]
    I -- No, direct --> DIR{Which direct method?}
    DIR --> VR["VRFT / IFT: tune controller parameters"]
    DIR --> LMI["LMI data-driven state feedback"]
    DIR --> DPC["DeePC: Hankel-matrix predictive control"]
    DIR --> RL["Model-free RL / ILC / extremum seeking"]
    MBC --> C[Controller]
    VR --> C
    LMI --> C
    DPC --> C
    RL --> C
    C --> SAFE[Safety filter and constraint layer]
    SAFE --> PLANT[Physical plant]
    PLANT --> D
```

```mermaid
flowchart LR
    DB[(Offline data: Hankel matrices Up, Uf, Yp, Yf)] --> QP
    PAST["Last Tini samples: u_ini, y_ini"] --> QP["DeePC QP: solve for g, u, y"]
    REF[Reference r, constraints] --> QP
    QP -->|"u_0 only"| PLANT[Plant]
    PLANT -->|"measure y"| PAST
    QP -. "optional: refresh data window" .-> DB
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>Hankel Matrix Construction (svg_diagram)</title>
<text x="320" y="20" text-anchor="middle" font-weight="bold">Hankel Matrix Construction (svg_diagram)</text>
<text x="30" y="55" fill="#444">Recorded signal w (length T):</text>
<g stroke="#333" fill="#eef3fb">
<rect x="30" y="65" width="40" height="28" /><rect x="70" y="65" width="40" height="28" /><rect x="110" y="65" width="40" height="28" />
<rect x="150" y="65" width="40" height="28" /><rect x="190" y="65" width="40" height="28" /><rect x="230" y="65" width="40" height="28" />
<rect x="270" y="65" width="40" height="28" /><rect x="310" y="65" width="40" height="28" /><rect x="350" y="65" width="40" height="28" />
</g>
<g text-anchor="middle" fill="#222">
<text x="50" y="84">w0</text><text x="90" y="84">w1</text><text x="130" y="84">w2</text><text x="170" y="84">w3</text>
<text x="210" y="84">w4</text><text x="250" y="84">w5</text><text x="290" y="84">w6</text><text x="330" y="84">w7</text><text x="370" y="84">w8</text>
</g>
<rect x="30" y="62" width="120" height="34" fill="none" stroke="#d62728" stroke-width="2.5" />
<rect x="70" y="62" width="120" height="34" fill="none" stroke="#2ca02c" stroke-width="2.5" stroke-dasharray="5,3" />
<text x="30" y="118" fill="#d62728">window 1: [w0 w1 w2] (column 1)</text>
<text x="30" y="136" fill="#2ca02c">window 2: [w1 w2 w3] (column 2)</text>
<text x="30" y="154" fill="#444">sliding the window by one sample produces the next column (depth L = 3 shown)</text>
<text x="420" y="55" fill="#444">Hankel matrix H_3(w):</text>
<g stroke="#333" fill="#fff7e6">
<rect x="420" y="65" width="36" height="28" /><rect x="456" y="65" width="36" height="28" /><rect x="492" y="65" width="36" height="28" /><rect x="528" y="65" width="36" height="28" />
<rect x="420" y="93" width="36" height="28" /><rect x="456" y="93" width="36" height="28" /><rect x="492" y="93" width="36" height="28" /><rect x="528" y="93" width="36" height="28" />
<rect x="420" y="121" width="36" height="28" /><rect x="456" y="121" width="36" height="28" /><rect x="492" y="121" width="36" height="28" /><rect x="528" y="121" width="36" height="28" />
</g>
<g text-anchor="middle" fill="#222">
<text x="438" y="84">w0</text><text x="474" y="84">w1</text><text x="510" y="84">w2</text><text x="546" y="84">...</text>
<text x="438" y="112">w1</text><text x="474" y="112">w2</text><text x="510" y="112">w3</text><text x="546" y="112">...</text>
<text x="438" y="140">w2</text><text x="474" y="140">w3</text><text x="510" y="140">w4</text><text x="546" y="140">...</text>
</g>
<text x="320" y="200" text-anchor="middle" fill="#444">Constant anti-diagonals: entry (i,j) = w_(i+j).</text>
<text x="320" y="220" text-anchor="middle" fill="#444">Top Tini rows form the "past" blocks (Up, Yp); remaining N rows form the "future" blocks (Uf, Yf).</text>
<text x="320" y="245" text-anchor="middle" fill="#888">Schematic illustration only.</text>
</svg>

### Implementation Example (Python)

Five demonstrations on a sampled double integrator ($\Delta t=0.1$, output $y$ = position, plant treated as unknown by the data-driven designs):

1. **Fundamental lemma**: rank of the stacked Hankel matrix and data-only trajectory prediction.
2. **Data-driven LMI**: stabilizing state feedback for an *unstable* plant from 10 samples, without identifying $(A,B)$.
3. **DeePC versus MPC**: noise-free equivalence with input saturation $|u|\le2$.
4. **DeePC under noise**: unregularized versus regularized DeePC over 10 random seeds.
5. **VRFT**: PI gains from one open-loop experiment, noise-free and with measurement noise.

Requires `numpy`, `scipy`, and `cvxpy` (with the OSQP and Clarabel solvers).

**Example**

```python
import numpy as np, cvxpy as cp
from scipy.signal import lfilter

# Unknown-to-the-controller plant: sampled double integrator, measured output y = position
dt = 0.1
A = np.array([[1, dt], [0, 1]]); B = np.array([[0.5*dt**2], [dt]]); C = np.array([[1.0, 0.0]])
n, Tini, N = 2, 2, 10; L = Tini + N

def simulate(u, x0, noise=0.0, rng=None):
    x = x0.copy(); y = []
    for uk in u:
        y.append(float((C @ x)[0]) + (noise * rng.standard_normal() if noise > 0 else 0.0))
        x = A @ x + B[:, 0] * uk
    return np.array(y)

def hankel(w, L):
    T = len(w); return np.array([w[i:T - L + 1 + i] for i in range(L)])

def build_data(T, noise, seed):
    rng = np.random.default_rng(seed)
    ud = rng.uniform(-1, 1, T); yd = simulate(ud, rng.standard_normal(2), noise, rng)
    Hu, Hy = hankel(ud, L), hankel(yd, L)
    return Hu[:Tini], Hu[Tini:], Hy[:Tini], Hy[Tini:]          # Up, Uf, Yp, Yf

# ===== Demo 1: Willems' fundamental lemma =====
rng = np.random.default_rng(0)
T = 60; ud = rng.uniform(-1, 1, T); yd = simulate(ud, rng.standard_normal(2))
Hu, Hy = hankel(ud, L), hankel(yd, L)
print("Demo 1: fundamental lemma")
print("  rank H_{L+n}(u) =", np.linalg.matrix_rank(hankel(ud, L + n)), "(PE order L+n =", L + n, ")")
print("  rank [H_L(u); H_L(y)] =", np.linalg.matrix_rank(np.vstack([Hu, Hy])), "(expected L*m + n =", L + n, ")")
un = rng.uniform(-1, 1, L); yn = simulate(un, rng.standard_normal(2))      # a NEW trajectory of the same system
Up, Uf, Yp, Yf = Hu[:Tini], Hu[Tini:], Hy[:Tini], Hy[Tini:]
g = np.linalg.lstsq(np.vstack([Up, Uf, Yp]), np.r_[un[:Tini], un[Tini:], yn[:Tini]], rcond=None)[0]
print(f"  max |y_future predicted from data - true| = {np.abs(Yf @ g - yn[Tini:]).max():.2e}")

# ===== Demo 2: data-driven stabilizing state feedback via LMI (no model identification) =====
Au = np.array([[1.2, 0.3], [0.0, 0.9]]); Bu = np.array([[0.0], [1.0]])    # unstable, unknown to the designer
rng = np.random.default_rng(1); Td = 10
U0 = rng.uniform(-1, 1, (1, Td)); X = np.zeros((2, Td + 1)); X[:, 0] = rng.standard_normal(2)
for k in range(Td): X[:, k + 1] = Au @ X[:, k] + Bu[:, 0] * U0[0, k]
X0, X1 = X[:, :Td], X[:, 1:]
Q = cp.Variable((Td, 2)); P = X0 @ Q
M = cp.bmat([[P, X1 @ Q], [(X1 @ Q).T, P]])
cp.Problem(cp.Minimize(0), [P == P.T, P >> np.eye(2), M >> 1e-3 * np.eye(4)]).solve(solver=cp.CLARABEL)
Kdd = U0 @ Q.value @ np.linalg.inv(X0 @ Q.value)
print("\nDemo 2: data-driven LMI state feedback from", Td, "samples")
print("  rank [U0;X0] =", np.linalg.matrix_rank(np.vstack([U0, X0])), " open-loop spectral radius =",
      round(max(abs(np.linalg.eigvals(Au))), 4))
print("  K =", np.round(Kdd, 4).ravel(), " closed-loop spectral radius (true plant) =",
      round(max(abs(np.linalg.eigvals(Au + Bu @ Kdd))), 4))

# ===== Demo 3 & 4: DeePC vs model-based MPC =====
class DeePC:
    def __init__(self, data, r=1.0, umax=2.0, Qw=1.0, Rw=0.1, lam_g=0.0, lam_y=None):
        Up, Uf, Yp, Yf = data
        self.g = cp.Variable(Up.shape[1]); self.u = cp.Variable(N); self.y = cp.Variable(N)
        self.uini = cp.Parameter(Tini); self.yini = cp.Parameter(Tini)
        cons = [Up @ self.g == self.uini, Uf @ self.g == self.u, Yf @ self.g == self.y, cp.abs(self.u) <= umax]
        obj = Qw * cp.sum_squares(self.y - r) + Rw * cp.sum_squares(self.u)
        if lam_y is None: cons.append(Yp @ self.g == self.yini)
        else:
            s = cp.Variable(Tini); cons.append(Yp @ self.g == self.yini + s); obj += lam_y * cp.sum_squares(s)
        if lam_g > 0: obj += lam_g * cp.sum_squares(self.g)
        self.prob = cp.Problem(cp.Minimize(obj), cons)
    def act(self, uini, yini):
        self.uini.value, self.yini.value = uini, yini
        self.prob.solve(solver=cp.OSQP, eps_abs=1e-9, eps_rel=1e-9, max_iter=200000)
        return float(self.u.value[0])

class MPC:                                                   # uses the TRUE model and the TRUE state
    def __init__(self, r=1.0, umax=2.0, Qw=1.0, Rw=0.1):
        self.x = cp.Variable((2, N + 1)); self.u = cp.Variable(N); self.x0 = cp.Parameter(2)
        cons = [self.x[:, 0] == self.x0, cp.abs(self.u) <= umax]
        for k in range(N): cons.append(self.x[:, k + 1] == A @ self.x[:, k] + B[:, 0] * self.u[k])
        obj = sum(Qw * cp.square(C @ self.x[:, k] - r)[0] + Rw * cp.square(self.u[k]) for k in range(N))
        self.prob = cp.Problem(cp.Minimize(obj), cons)
    def act(self, x0):
        self.x0.value = x0
        self.prob.solve(solver=cp.OSQP, eps_abs=1e-9, eps_rel=1e-9, max_iter=200000)
        return float(self.u.value[0])

def closed_loop(ctrl, kind, K=60, noise=0.0, seed=0, r=1.0, Qw=1.0, Rw=0.1, mpc_ref=None):
    rng = np.random.default_rng(1000 + seed)
    x = np.zeros(2); uini = np.zeros(Tini); yini = np.zeros(Tini); J = 0.0; maxdiff = 0.0
    for k in range(K):
        if kind == "deepc":
            u = ctrl.act(uini, yini)
            if mpc_ref is not None: maxdiff = max(maxdiff, abs(u - mpc_ref.act(x)))
        else:
            u = ctrl.act(x)
        J += Qw * (float((C @ x)[0]) - r) ** 2 + Rw * u ** 2
        ym = float((C @ x)[0]) + (noise * rng.standard_normal() if noise > 0 else 0.0)
        uini = np.r_[uini[1:], u]; yini = np.r_[yini[1:], ym]
        x = A @ x + B[:, 0] * u
    return J, maxdiff

mpc = MPC()
J_d, diff = closed_loop(DeePC(build_data(60, 0.0, 0)), "deepc", mpc_ref=mpc)
J_m, _ = closed_loop(mpc, "mpc")
print("\nDemo 3: noise-free DeePC vs MPC with true model (T=60 samples, N=10, |u|<=2, ref=1)")
print(f"  cost DeePC = {J_d:.6f}, cost MPC = {J_m:.6f}, max |u_DeePC - u_MPC| = {diff:.2e}")

noise = 0.02; res = {"unregularized DeePC": [], "regularized DeePC": [], "MPC (true state)": []}
for seed in range(10):
    d = build_data(60, noise, seed)
    res["unregularized DeePC"].append(closed_loop(DeePC(d), "deepc", noise=noise, seed=seed)[0])
    res["regularized DeePC"].append(closed_loop(DeePC(d, lam_g=10, lam_y=1e4), "deepc", noise=noise, seed=seed)[0])
    res["MPC (true state)"].append(closed_loop(mpc, "mpc", noise=noise, seed=seed)[0])
print(f"\nDemo 4: output noise std {noise}, 10 seeds, closed-loop cost J over 60 steps (lower is better)")
for k, v in res.items(): print(f"  {k:22s} mean = {np.mean(v):7.2f}  std = {np.std(v):6.2f}")
print("  (J = 60 corresponds to never leaving y = 0)")

# ===== Demo 5: VRFT for a PI controller from one open-loop experiment =====
a = 0.7                                                    # reference model M(z) = (1-a)/(z-a)
def vrft(noise, seed=5, Tv=500):
    rng = np.random.default_rng(seed); u = rng.choice([-1.0, 1.0], Tv); y = np.zeros(Tv + 1)
    for k in range(Tv): y[k + 1] = 0.9 * y[k] + 0.1 * u[k]          # plant G = 0.1/(z-0.9), unknown to designer
    y = y + noise * rng.standard_normal(Tv + 1)
    rv = (y[1:] - a * y[:-1]) / (1 - a); ev = rv - y[:-1]            # virtual reference and virtual error
    bL, aL = [0, (1 - a), -(1 - a)], [1, -2 * a, a * a]               # prefilter L = M (1 - M)
    eL, uL = lfilter(bL, aL, ev), lfilter(bL, aL, u)
    iL = lfilter([1], [1, -1], eL)                                    # PI regressors: e and its running sum
    return np.linalg.lstsq(np.c_[eL, iL], uL, rcond=None)[0]

def step_dev(th, steps=40):
    y = ym = integ = 0.0; dev = 0.0
    for k in range(steps):
        e = 1.0 - y; integ += e; u = th[0] * e + th[1] * integ
        y, ym = 0.9 * y + 0.1 * u, a * ym + (1 - a) * 1.0
        dev = max(dev, abs(y - ym))
    return dev
print("\nDemo 5: VRFT (ideal PI gains for this plant/model: [2.7, 0.3])")
for nz in (0.0, 0.01):
    th = vrft(nz); print(f"  meas. noise {nz:4.2f}: theta = {np.round(th, 4)}, max |y - y_model| on step = {step_dev(th):.2e}")
```

**Output**

```text
Demo 1: fundamental lemma
  rank H_{L+n}(u) = 14 (PE order L+n = 14 )
  rank [H_L(u); H_L(y)] = 14 (expected L*m + n = 14 )
  max |y_future predicted from data - true| = 4.22e-15

Demo 2: data-driven LMI state feedback from 10 samples
  rank [U0;X0] = 3  open-loop spectral radius = 1.2
  K = [-1.0746 -1.1187]  closed-loop spectral radius (true plant) = 0.9159

Demo 3: noise-free DeePC vs MPC with true model (T=60 samples, N=10, |u|<=2, ref=1)
  cost DeePC = 9.012970, cost MPC = 9.012971, max |u_DeePC - u_MPC| = 4.57e-05

Demo 4: output noise std 0.02, 10 seeds, closed-loop cost J over 60 steps (lower is better)
  unregularized DeePC    mean =   60.00  std =   0.00
  regularized DeePC      mean =   26.08  std =   7.34
  MPC (true state)       mean =    9.01  std =   0.00
  (J = 60 corresponds to never leaving y = 0)

Demo 5: VRFT (ideal PI gains for this plant/model: [2.7, 0.3])
  meas. noise 0.00: theta = [2.7 0.3], max |y - y_model| on step = 2.22e-16
  meas. noise 0.01: theta = [2.6723 0.3012], max |y - y_model| on step = 3.34e-03
```

**Key Points (interpretation)**

- **Demo 1**: the stacked Hankel matrix has rank $Lm+n=14$, as the lemma predicts, and a *new* trajectory's future output is predicted from raw data to machine precision, with no identified model.
- **Demo 2**: ten noise-free samples (rank condition $m+n=3$ satisfied) yield a gain that moves the closed-loop spectral radius of the true plant from 1.2 (unstable) to about 0.916 (stable), without estimating $(A,B)$.
- **Demo 3**: noise-free DeePC reproduces the MPC with the true model (cost agreement to six decimals; the input difference of about $5\times10^{-5}$ reflects QP solver tolerance), including under input saturation.
- **Demo 4**: with noisy data, **unregularized DeePC collapses**: the cost is exactly 60, meaning the output never leaves zero. The noisy Hankel matrix no longer constrains the dynamics, so the optimizer predicts that the reference is reached with zero input, and it applies zero input. Regularization ($\lambda_g=10$, $\lambda_y=10^4$, chosen from a coarse manual sweep, not a systematic optimization) restores tracking at an average cost of about 26. The MPC row uses the *true noise-free state* and is therefore an optimistic bound, not a like-for-like competitor; the remaining gap reflects measurement noise and finite data.
- **Demo 5**: noise-free VRFT recovers the exact PI gains $[2.7,\ 0.3]$ and matches the reference model; with output noise of 0.01 the gains are slightly biased, but the closed-loop step response stays within about 0.003 of the reference model.
- Values depend on the plant, data length, seeds, and tuning. The solver may emit a numerical "solution may be inaccurate" warning at the tight OSQP tolerances used; the reported differences stay at the $10^{-5}$ level.

### Industry 4.0 and CPS Applications

| Application | Data source | Data-driven approach |
| --- | --- | --- |
| PID/PI retuning on legacy loops | Historian logs, step tests | VRFT, IFT, Bayesian optimization |
| CNC / servo axes | Encoder and current logs | DeePC, ILC, GP residual models |
| Repetitive pick-and-place, printing, wafer stages | Per-trial error | Iterative learning control |
| HVAC and building energy | Sensor streams, weather | DeePC, subspace + MPC |
| Chemical/batch process units | Operating data across batches | Subspace identification, DMDc, data-driven MPC |
| Power electronics, microgrids | High-rate measurements | Data-driven LQR/LMI, DeePC |
| AGV and robot fleets | Fleet telemetry | GP/neural dynamics, safe RL |
| Predictive maintenance coupling | Condition-monitoring features | Model-update triggers for retuning |

**Deployment considerations**

- **Data quality and excitation**: design experiments (PRBS, multisine, chirp) within safe operating limits; verify PE order via Hankel rank; log operating-point metadata.
- **Closed-loop data**: data gathered under feedback is correlated with noise; use instrumental variables or open-loop excitation where allowed.
- **Computation**: DeePC's QP size grows with the number of data columns; use data selection, offline low-rank approximation, or move the solve to an edge node.
- **Adaptivity**: refresh Hankel windows or retrain when drift is detected, and retain a validated fallback controller.
- **Safety**: combine with a barrier-function safety filter or MPC constraints; learned or data-based models do not provide safety guarantees by themselves.
- **Provenance**: keep versioned datasets and experiment records; data-driven controllers inherit the quality of their data pipeline.

### Design Procedure

1. **Define the objective and constraints** (tracking, energy, limits, safety).
2. **Check system assumptions**: approximate linearity near the operating point, time invariance, controllability, adequate sampling.
3. **Design the experiment**: excitation signal, duration, noise-averaging, safety limits.
4. **Choose a method**: VRFT/IFT (fixed structure), LMI state feedback (full state), DeePC (constraints, output feedback), ILC (repetition), identification plus MPC (large systems).
5. **Validate offline**: held-out data, prediction error, closed-loop simulation.
6. **Tune regularization and horizon** (DeePC), reference model and prefilter (VRFT).
7. **Commission with guards**: conservative initial limits, rate limiting, fallback controller.
8. **Monitor and re-learn**: track performance metrics and trigger data refresh upon drift.

### Common Pitfalls

- **Insufficient excitation**: rank-deficient Hankel or data matrices invalidate the lemma and the LMI conditions.
- **Noisy Hankel matrices without regularization**: spurious trajectories make the predictor meaningless (see Demo 4).
- **Treating nonlinear plants as LTI**: fundamental-lemma guarantees hold for LTI systems; nonlinear behavior needs local data windows, regularization, or nonlinear models.
- **Choosing $T_{\mathrm{ini}}$ too small**: the implicit state is then not unique.
- **Biased VRFT under noise**: use instrumental variables or accept bias.
- **Reference-model mismatch** (VRFT): a model the plant cannot realize (for example faster than its bandwidth) produces large gains and poor robustness.
- **Over-reliance on raw data volume**: more data increases QP size without improving conditioning if excitation is poor.
- **Missing constraints and safety logic**: the data-driven layer needs the same interlocks as any controller.

**Conclusion**

Data-driven control substitutes measurements for first-principles models, either by identifying a model and designing against it (indirect) or by deriving controllers and predictions straight from data (direct). Willems' fundamental lemma makes trajectory data a complete non-parametric LTI model, enabling data-driven LMIs and DeePC, which matched model-based MPC exactly in the noise-free example. Noise, nonlinearity, and finite data break the exact equivalence; regularization, careful experiment design, and safety layers become essential, as shown by the collapse of unregularized DeePC and the biased VRFT gains under measurement noise. In practice, success depends on data quality, validation, and monitoring more than on the choice of algorithm.

**Related Topics**

- Subspace identification (N4SID, MOESP) and prediction-error methods
- Robust data-driven control with bounded noise (matrix S-lemma, set-membership)
- DeePC regularization theory (distributional robustness, $\ell_1$ and projection-based variants)
- Nonlinear data-driven control: Koopman operator, SINDy with control, kernel and GP-based MPC
- Iterative learning control and repetitive control
- Bayesian optimization and safe learning for controller tuning
- Reinforcement learning with safety filters and constrained policy optimization
- Data-driven fault detection and adaptive retuning for predictive maintenance
- Experiment design and persistency of excitation in closed loop
- Digital-twin-assisted data-driven control and sim-to-real transfer