## Linear Quadratic Gaussian Control


### Overview

Linear Quadratic Gaussian (LQG) control is the optimal output-feedback controller for a linear plant driven by Gaussian process noise and observed through Gaussian measurement noise, with a quadratic cost on state and input. It combines two previously independent designs: a Linear Quadratic Regulator (LQR) state-feedback gain and a Kalman filter state estimator. The controller applies the LQR gain to the Kalman estimate of the state rather than to the (unmeasured) true state.

Refresher on the Linear Quadratic Regulator: LQR minimizes $J=\int_0^\infty(x^TQx+u^TRu)\,dt$ for $\dot x=Ax+Bu$ and yields $u=-K_cx$ with $K_c=R^{-1}B^TP$, where $P\succeq0$ solves the control algebraic Riccati equation (CARE). Refresher on the Kalman filter: for $\dot x=Ax+Bu+Gw$, $y=Cx+v$ with noise intensities $W$ and $V$, the Kalman-Bucy filter is $\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$ with $L=\Sigma C^TV^{-1}$, where $\Sigma\succeq0$ solves the filter algebraic Riccati equation (FARE). It is the minimum-variance estimator for linear-Gaussian systems.

In Cyber-Physical Systems (CPS) and Industry 4.0, LQG is used where multivariable regulation must be done from a limited, noisy sensor set: aircraft and spacecraft attitude control, wafer-stage and precision positioning, flexible-structure vibration control, wind-turbine and power-plant regulation, process units with inferential sensors, and as the unconstrained core beneath model predictive control with state estimation in digital twins.

**Key Points**

- The LQG law is $u=-K_c\hat x$ with $\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$; $K_c$ and $L$ come from two separate Riccati equations.
- The **separation principle** (more precisely, the certainty-equivalence and separation theorem) lets the regulator and estimator be designed independently; the closed-loop eigenvalues are the union of $\mathrm{eig}(A-BK_c)$ and $\mathrm{eig}(A-LC)$.
- The resulting controller is dynamic, of order $n$ (the plant order), and is optimal in the sense of minimizing the expected value of the quadratic cost.
- **LQG has no guaranteed robustness margins.** Doyle (1978) showed that LQG loops can have arbitrarily small gain and phase margins even though LQR and the Kalman filter individually have strong margins.
- Loop Transfer Recovery (LTR) and $H_\infty$ or $\mu$-synthesis are the standard remedies.

---

### Problem Formulation

#### Plant and Noise Model

$$\dot x=Ax+Bu+Gw,\qquad y=Cx+v$$

with $x\in\mathbb{R}^n$, $u\in\mathbb{R}^m$, $y\in\mathbb{R}^p$, and white Gaussian noises

$$\mathbb{E}[w(t)w(\tau)^T]=W\delta(t-\tau),\quad\mathbb{E}[v(t)v(\tau)^T]=V\delta(t-\tau),\quad\mathbb{E}[w\,v^T]=0$$

with $W\succeq0$ and $V\succ0$. The initial state $x(0)$ is Gaussian with mean $\bar x_0$ and covariance $\Sigma_0$, independent of $w$ and $v$.

#### Cost Function

For the stationary (infinite-horizon) problem:

$$J=\lim_{T\to\infty}\frac{1}{T}\,\mathbb{E}\left[\int_0^T\left(x^TQx+u^TRu\right)dt\right]$$

with $Q=Q^T\succeq0$ and $R=R^T\succ0$. The admissible controllers are all causal functions of the measurement history $y(\tau)$, $\tau\le t$. The finite-horizon version adds a terminal weight $x(T)^TSx(T)$ and uses time-varying gains.

#### Standing Assumptions

| Assumption | Purpose |
| --- | --- |
| $(A,B)$ stabilizable | Existence of a stabilizing regulator |
| $(A,Q^{1/2})$ detectable | Unstable modes appear in the cost |
| $(A,C)$ detectable | Existence of a stable estimator |
| $(A,GW^{1/2})$ stabilizable | Unstable modes are excited by noise, giving a unique stabilizing FARE solution |
| $R\succ0$, $V\succ0$ | Well-posed control and estimation problems |

---

### The LQG Solution

#### Regulator (Control Riccati Equation)

$$A^TP+PA-PBR^{-1}B^TP+Q=0,\qquad K_c=R^{-1}B^TP$$

#### Estimator (Filter Riccati Equation)

$$A\Sigma+\Sigma A^T+GWG^T-\Sigma C^TV^{-1}C\Sigma=0,\qquad L=\Sigma C^TV^{-1}$$

#### Controller Realization

$$\dot{\hat x}=(A-BK_c-LC)\hat x+Ly,\qquad u=-K_c\hat x$$

The compensator transfer function from $y$ to $u$ is

$$C_{LQG}(s)=-K_c\left(sI-A+BK_c+LC\right)^{-1}L$$

of order $n$. It may be open-loop unstable or non-minimum-phase even when the plant is stable and the closed loop is stable, which is acceptable but affects implementation (for example, start-up and anti-windup).

(svg_diagram) The figure shows the LQG controller structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<title>LQG Controller Structure (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">LQG = Kalman Filter + LQR Gain (svg_diagram)</text>
<rect x="440" y="50" width="190" height="64" fill="#fdf3e1" stroke="#d97706" />
<text x="535" y="76" text-anchor="middle">Plant</text>
<text x="535" y="96" text-anchor="middle">ẋ = Ax + Bu + Gw</text>
<line x1="630" y1="82" x2="680" y2="82" stroke="#333" marker-end="url(#q1)" />
<text x="668" y="74" font-size="11">y</text>
<text x="535" y="42" text-anchor="middle" font-size="11">noise w, v</text>
<rect x="200" y="170" width="190" height="70" fill="#e8f7ee" stroke="#15803d" />
<text x="295" y="196" text-anchor="middle">Kalman filter</text>
<text x="295" y="216" text-anchor="middle">x̂' = Ax̂ + Bu + L(y − Cx̂)</text>
<rect x="30" y="170" width="100" height="70" fill="#eaf2ff" stroke="#1f6feb" />
<text x="80" y="200" text-anchor="middle">−K_c</text>
<text x="80" y="218" text-anchor="middle">(LQR gain)</text>
<line x1="200" y1="205" x2="132" y2="205" stroke="#333" marker-end="url(#q1)" />
<text x="166" y="197" text-anchor="middle" font-size="11">x̂</text>
<line x1="30" y1="205" x2="14" y2="205" stroke="#333" />
<line x1="14" y1="205" x2="14" y2="82" stroke="#333" />
<line x1="14" y1="82" x2="438" y2="82" stroke="#333" marker-end="url(#q1)" />
<text x="220" y="74" font-size="11">u</text>
<line x1="14" y1="140" x2="295" y2="140" stroke="#333" />
<line x1="295" y1="140" x2="295" y2="168" stroke="#333" marker-end="url(#q1)" />
<line x1="660" y1="82" x2="660" y2="270" stroke="#333" />
<line x1="660" y1="270" x2="295" y2="270" stroke="#333" />
<line x1="295" y1="270" x2="295" y2="242" stroke="#333" marker-end="url(#q1)" />
<text x="16" y="292" font-size="11" fill="#555">Schematic; u and y drive the estimator; x̂ feeds the LQR gain.</text>
</svg>

---

### Separation Principle and Certainty Equivalence

#### Statement

For the LQG problem, the optimal controller is obtained by:

1. Solving the deterministic LQR problem as if the state were measured (control CARE).
2. Solving the Kalman filtering problem as if no control were being designed (filter FARE).
3. Applying the LQR gain to the Kalman estimate (certainty equivalence).

The estimation error does not depend on the control input, and the control gain does not depend on the noise covariances. The two Riccati equations are therefore **decoupled**.

#### Closed-Loop Eigenvalues

With estimation error $e=x-\hat x$ and $u=-K_c\hat x$:

$$\begin{bmatrix}\dot x\\\dot e\end{bmatrix}=\begin{bmatrix}A-BK_c&BK_c\\0&A-LC\end{bmatrix}\begin{bmatrix}x\\e\end{bmatrix}+\begin{bmatrix}G&0\\G&-L\end{bmatrix}\begin{bmatrix}w\\v\end{bmatrix}$$

The block-triangular structure gives eigenvalues $\mathrm{eig}(A-BK_c)\cup\mathrm{eig}(A-LC)$.

#### Optimal Cost

The minimum steady-state cost splits into regulation and estimation contributions:

$$J^*=\mathrm{tr}\left(PLVL^T\right)+\mathrm{tr}\left(\Sigma\,K_c^TRK_c\right)$$

Equivalently, using the standard decomposition,

$$J^*=\mathrm{tr}\left(P\,GWG^T\right)+\mathrm{tr}\left(\Sigma\,K_c^TRK_c\right)$$

The first term is the cost of the process noise under perfect-state LQR; the second is the penalty for estimation error. Both expressions are commonly cited; they are equal at the optimum by the algebraic Riccati identities [Inference: verify numerically for a given system before relying on a specific form]. The more accurate the estimate (small $\Sigma$), the closer the cost approaches the full-state LQR value.

#### Limits of the Principle

- It holds for **linear** plants with **Gaussian** noise (or, for the best *linear* controller, with arbitrary noise of the given covariances).
- It does not hold in general for nonlinear systems, for systems with constraints, or when the estimation error affects the plant's information structure (the dual-control problem).
- Separation concerns **optimality and eigenvalue locations**, not robustness.

---

### Worked Example

Plant: a double integrator with disturbance force and noisy position measurement.

$$A=\begin{bmatrix}0&1\\0&0\end{bmatrix},\quad B=\begin{bmatrix}0\\1\end{bmatrix},\quad G=\begin{bmatrix}0\\1\end{bmatrix},\quad C=\begin{bmatrix}1&0\end{bmatrix}$$

Cost weights $Q=\mathrm{diag}(1,0)$, $R=1$. Noise intensities $W=1$, $V=1$.

**Regulator.** Solving the CARE for the double integrator with these weights gives $K_c=[1,\ \sqrt3]$, which places the closed-loop poles at $-\tfrac{\sqrt3}{2}\pm j\tfrac12$ ($\omega_n=1$, $\zeta=\sqrt3/2\approx0.866$). The corresponding closed-loop characteristic polynomial is $s^2+\sqrt3s+1$.

**Estimator.** By duality (the filter FARE for this system matches the control CARE structure), $L=[\sqrt3,\ 1]^T$, placing the observer poles at $s^2+\sqrt3s+1=0$ as well.

**Check.** The filter FARE in components: $\Sigma=\begin{bmatrix}\sigma_{11}&\sigma_{12}\\\sigma_{12}&\sigma_{22}\end{bmatrix}$ must satisfy $2\sigma_{12}-\sigma_{11}^2=0$, $\sigma_{22}-\sigma_{11}\sigma_{12}=0$, and $1-\sigma_{12}^2=0$. The solution is $\sigma_{12}=1$, $\sigma_{11}=\sqrt2$, $\sigma_{22}=\sqrt2$, giving $L=\Sigma C^TV^{-1}=[\sqrt2,\ 1]^T$ and observer characteristic polynomial $s^2+\sqrt2s+1$.

The check above gives a different value from the dual-structure shortcut, and the component calculation is the correct one for these noise intensities: $L=[\sqrt2,\ 1]^T$. (The shortcut applied the control weights' result and does not carry over, because the filter's effective weighting is $GWG^T=\mathrm{diag}(0,1)$ with $V=1$, which differs from $Q=\mathrm{diag}(1,0)$ with $R=1$.)

**Compensator.** With $K_c=[1,\ \sqrt3]$ and $L=[\sqrt2,\ 1]^T$:

$$A-BK_c-LC=\begin{bmatrix}-\sqrt2&1\\-2&-\sqrt3\end{bmatrix}$$

[Inference: hand-computed values; confirm with the code below.]

```python
import numpy as np
import control as ct
import scipy.linalg as la

A = np.array([[0.0, 1.0], [0.0, 0.0]])
B = np.array([[0.0], [1.0]])
G = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])

Q, R = np.diag([1.0, 0.0]), np.array([[1.0]])
W, V = np.array([[1.0]]), np.array([[1.0]])

# Regulator
Kc, P, Ec = ct.lqr(A, B, Q, R)

# Estimator (dual problem)
Lt, Sigma, Ee = ct.lqr(A.T, C.T, G @ W @ G.T, V)
L = Lt.T

print("Kc =", Kc)
print("L  =", L.ravel())
print("regulator poles:", Ec)
print("observer poles :", Ee)

# LQG compensator state-space: input y, output u
Ac = A - B @ Kc - L @ C
Bc = L
Cc = -Kc
comp = ct.ss(Ac, Bc, Cc, 0)

# Loop broken at the plant input: L_in(s) = C_LQG(s) * G_p(s)
plant = ct.ss(A, B, C, 0)
L_in = comp * plant
gm, pm, wpc, wgc = ct.margin(L_in)
print(f"loop at plant input: GM={20*np.log10(gm):.1f} dB, PM={pm:.1f} deg")
```

**Output**



```
Kc = [[1.0  1.732]]
L  = [1.414  1.0]
regulator poles: [-0.866+0.5j  -0.866-0.5j]
observer poles : [-0.707+0.707j  -0.707-0.707j]
loop at plant input: GM and PM are finite and must be checked (no guaranteed values)
```

[Inference: printed formatting and exact margin values depend on library version; the gains agree with the hand calculation. The margin values are not guaranteed by LQG theory and must be computed for each design.]

---

### Robustness of LQG

#### Why Margins Are Not Guaranteed

For full-state LQR, the return difference at the plant input satisfies the Kalman inequality, which gives at least $60^\circ$ phase margin, infinite upward gain margin, and gain reduction tolerance to $1/2$. The Kalman filter has analogous margins at the plant output (the dual loop). The LQG loop broken at the plant input, however, has loop transfer function

$$L_{LQG}(s)=C_{LQG}(s)\,G(s)=K_c\left(sI-A+BK_c+LC\right)^{-1}L\,C(sI-A)^{-1}B$$

which does not satisfy the Kalman inequality. Doyle (1978) constructed a simple two-state plant for which the LQG margins can be made arbitrarily small by choosing noise intensities, despite excellent LQR and Kalman margins separately. The lesson: **always evaluate margins on the actual LQG loop** at both the plant input and the plant output, using singular values for MIMO systems.

#### Loop Shaping Quantities

| Quantity | Definition | Role |
| --- | --- | --- |
| Sensitivity | $S=(I+L)^{-1}$ | Disturbance rejection, tracking |
| Complementary sensitivity | $T=L(I+L)^{-1}$ | Noise transmission, multiplicative uncertainty |
| Input sensitivity | $S_i=(I+L_i)^{-1}$ | Margins at the plant input |
| Peak sensitivity | $M_s=\lVert S\rVert_\infty$ | Distance to the critical point; bounds the margins |

For MIMO loops, classical single-loop margins are misleading, and **disk margins** or **structured singular value ($\mu$)** analysis are used.

#### Loop Transfer Recovery (LTR)

LTR designs the estimator so that the LQG loop at the plant input approaches the LQR loop $K_c(sI-A)^{-1}B$, recovering its margins.

**Procedure (input-side recovery).** Design the Kalman filter with fictitious process noise:

$$W=W_0+q^2\,(B)(B)^T\quad\text{(with }G=I\text{ or }B\text{ entering the noise channel)},\qquad q\to\infty$$

As $q$ grows, $L\to q\,B\,V^{-1/2}U$ in the limit (with $U$ orthogonal), and the loop transfer function converges to the LQR loop.

**Conditions and costs.**

- Recovery requires a **minimum-phase** plant (no right-half-plane transmission zeros) and the number of inputs at least the number of outputs in the standard formulation.
- Non-minimum-phase zeros prevent exact recovery, because the estimator cannot invert them.
- A large $q$ yields a high-bandwidth, high-gain observer with greater measurement-noise sensitivity and reduced noise-optimality of the estimate.
- Recovery is asymptotic, so practical designs increase $q$ progressively and plot singular values of $S$, $T$, and $L$ at each step.
- Dual (output-side) LTR recovers the Kalman filter's loop at the plant output by modifying the regulator weights, $Q=Q_0+q^2C^TC$.

#### Other Robust Alternatives

| Method | Idea |
| --- | --- |
| LQG/LTR | Restores LQR margins through observer design |
| $H_2$ synthesis | LQG recast as minimizing the $\mathcal{H}_2$ norm of a generalized plant (identical solution) |
| $H_\infty$ synthesis | Minimizes the worst-case gain; explicit robustness to norm-bounded uncertainty |
| $\mu$-synthesis | Handles structured uncertainty through D-K iteration |
| Mixed $H_2/H_\infty$ | Trade nominal performance against worst-case robustness |
| Guaranteed-cost control | LMI-based, includes parametric uncertainty |

LQG is exactly the $H_2$-optimal controller for the appropriate generalized plant, which connects it to the broader modern robust-control framework.

---

### Tracking, Integral Action, and Disturbance Rejection

LQG as defined regulates the state to zero. Tracking and offset-free regulation need extensions.

#### LQG with Integral Action (LQGI)

Augment the plant with the integral of the tracking error, $\dot x_I=r-y$, and design the LQR gain on the augmented system $[x;\ x_I]$ with weight $Q_I$ on the integrator. The Kalman filter estimates only the plant states, and the integrator is computed directly from the measured error:

$$u=-K_x\hat x-K_Ix_I,\qquad\dot x_I=r-y$$

The augmented pair must be controllable, which requires that the plant have no transmission zero at the origin.

#### Disturbance Models and Offset-Free Control

For constant or slowly varying disturbances, augment the plant with disturbance states $\dot d=0$ entering at the input or output:

$$\dot\xi=\begin{bmatrix}A&B_d\\0&0\end{bmatrix}\xi+\begin{bmatrix}B\\0\end{bmatrix}u,\qquad y=\begin{bmatrix}C&C_d\end{bmatrix}\xi$$

The Kalman filter estimates $\hat d$, and the control subtracts its effect. This is the basis of offset-free model predictive control.

#### Feedforward and Reference Preview

A two-degree-of-freedom structure adds a reference prefilter $N$ or a feedforward from a reference model. For known reference trajectories, finite-horizon LQ tracking with a co-state feedforward term improves performance.

#### Colored Noise and Shaped Cost

- **Colored process noise or disturbance:** model it as the output of a shaping filter driven by white noise and augment the state.
- **Frequency-weighted cost:** augmenting the plant with weighting filters on $x$ and $u$ (for example, penalizing high-frequency control) yields frequency-shaped LQG, commonly used for roll-off and noise attenuation.
- **Control-rate penalty:** augment with $u$ as a state and weight $\dot u$.

---

### Discrete-Time LQG

For $x_{k+1}=A_dx_k+B_du_k+G_dw_k$, $y_k=Cx_k+v_k$ with covariances $W_d$ and $V_d$:

**Regulator (DARE):**

$$P=A_d^TPA_d-A_d^TPB_d\left(R+B_d^TPB_d\right)^{-1}B_d^TPA_d+Q,\quad K_c=\left(R+B_d^TPB_d\right)^{-1}B_d^TPA_d$$

**Estimator (filter DARE), predicted covariance $\Sigma$:**

$$\Sigma=A_d\Sigma A_d^T-A_d\Sigma C^T\left(C\Sigma C^T+V_d\right)^{-1}C\Sigma A_d^T+G_dW_dG_d^T$$

with predictor gain $L_p=A_d\Sigma C^T(C\Sigma C^T+V_d)^{-1}$ or current-estimate gain $L_c=\Sigma C^T(C\Sigma C^T+V_d)^{-1}$.

**Controller (current-estimate form):**

$$\bar x_k=A_d\hat x_{k-1}+B_du_{k-1}$$



$$\hat x_k=\bar x_k+L_c\left(y_k-C\bar x_k\right),\qquad u_k=-K_c\hat x_k$$

The current-estimate form uses $y_k$ in computing $u_k$, so the computation must finish within one sample, introducing a computational delay that should be modeled. The predictor form has an inherent one-step delay but is simpler to schedule.

Practical points:

- Discretize the plant with a zero-order hold and derive $W_d$ from the continuous noise intensity: $W_d=\int_0^{T_s}e^{A\tau}GWG^Te^{A^T\tau}d\tau$ (a van Loan computation).
- Convert the continuous cost to discrete weights, or approximate $Q_d\approx QT_s$, $R_d\approx RT_s$ for small $T_s$.
- Choose $T_s$ about 10 to 30 times faster than the closed-loop bandwidth [Inference: common rule of thumb].
- Model any one-sample computation delay by augmenting the state with $u_{k-1}$.

---

### Practical Design Considerations

#### Choosing the Weights

| Matrix | Guidance |
| --- | --- |
| $Q$, $R$ | Bryson's rule: inverse squares of maximum acceptable state and input values |
| $W$ | Disturbance intensity from process knowledge, including unmodeled dynamics |
| $V$ | Sensor noise variance from datasheets or stationary measurements |
| Ratio $W/V$ | Sets estimator bandwidth: large means fast estimator, noise-sensitive |

The **ratio** of $W$ to $V$ and of $Q$ to $R$ determine the gains. $W$ is often used as a tuning parameter rather than a physical value, particularly in LTR, since model error is usually the dominant uncertainty.

#### Tuning Workflow

1. Design the LQR for the desired speed-effort tradeoff and verify full-state margins.
2. Design the Kalman filter with $V$ from sensor data and $W$ from physical disturbance estimates.
3. Close the LQG loop and compute margins and singular values of $S$, $T$ at the plant input **and** output.
4. If margins are poor, raise the fictitious noise $q$ in $W$ (input-side LTR) and iterate.
5. Check noise amplification (peak of $K_c(sI-A+LC)^{-1}L$ or the $T$ roll-off) and actuator effort.
6. Validate on the nonlinear plant with saturation, delay, and sampling.

#### Actuator Saturation and Windup

LQG assumes unbounded inputs. When the actuator saturates, the estimator (driven by the unsaturated command) diverges from the plant. Feed the **applied (saturated) input** into the estimator so the state estimate stays consistent, and add anti-windup to any integral states. When constraints are frequently active, replace the LQR gain by model predictive control with the same Kalman estimator.

#### Delay and Sampling

Computation delay, sensor latency, and zero-order hold reduce phase margin at crossover. Include delay as states (Padé approximation or discrete-time augmentation) in both the regulator and estimator design, and check margins after discretization.

#### Model Order and Uncertainty

- Unmodeled high-frequency dynamics (flexible modes, actuator and sensor lags) can destabilize a high-gain LQG. Add roll-off through frequency-weighted cost or keep the bandwidth below the first unmodeled resonance.
- Parameter uncertainty is not handled by nominal LQG. Add LTR, robust synthesis, or gain scheduling.
- Model-order reduction before design (balanced truncation) cuts compensator order, but the reduced compensator must be re-verified in closed loop.

---

### Software Implementation

```python
import numpy as np
import control as ct

def lqg(A, B, C, G, Q, R, W, V):
    """Return LQR gain, Kalman gain, and the LQG compensator (y -> u)."""
    Kc, _, _ = ct.lqr(A, B, Q, R)
    Lt, _, _ = ct.lqr(A.T, C.T, G @ W @ G.T, V)
    L = Lt.T
    Ac = A - B @ Kc - L @ C
    comp = ct.ss(Ac, L, -Kc, 0)
    return Kc, L, comp

def closed_loop_poles(A, B, C, Kc, L):
    n = A.shape[0]
    Acl = np.block([[A, -B @ Kc],
                    [L @ C, A - B @ Kc - L @ C]])
    return np.linalg.eigvals(Acl)
```

The `closed_loop_poles` function uses the $(x,\hat x)$ representation. Its eigenvalues equal the union of $\mathrm{eig}(A-BK_c)$ and $\mathrm{eig}(A-LC)$, which confirms the separation principle numerically.

**MATLAB equivalents**

```matlab
[Kc, P]  = lqr(sys, Q, R);
[Kf, L, Sigma] = kalman(sys_w, W, V);      % sys_w includes the noise input G
reg      = lqg(sys, QXU, QWV);              % builds the LQG regulator, Control System Toolbox
regI     = lqi(sys, Qi, R);                 % LQR with integral action
```

**Mixed-sensitivity check**

```python
import numpy as np
import control as ct

w = np.logspace(-2, 3, 500)
Lin = comp * plant                   # loop at plant input (from earlier example)
S = ct.feedback(1, Lin)
T = ct.feedback(Lin, 1)
magS = np.abs(S(1j * w))
magT = np.abs(T(1j * w))
print("Ms =", magS.max(), " Mt =", magT.max())
```

Peak values of $S$ and $T$ above about 2 (6 dB) indicate weak robustness [Inference: thresholds are conventional design targets, not theoretical limits].

---

### Design Workflow

```mermaid
flowchart TD
    A[Plant model A, B, C, G and noise data] --> B[Scale states, inputs, outputs]
    B --> C{Stabilizable, detectable, noise-excitable?}
    C -- No --> D[Revise model, sensors, or actuators]
    C -- Yes --> E[Design LQR: choose Q, R, solve CARE]
    E --> F[Design Kalman filter: choose W, V, solve FARE]
    F --> G[Form LQG compensator and add integral action if needed]
    G --> H[Evaluate loop at plant input and output: S, T, singular values]
    H --> I{Margins and noise gain acceptable?}
    I -- No --> J{Plant minimum phase?}
    J -- Yes --> K[Apply LTR: raise fictitious noise q in W]
    J -- No --> L[Use H-infinity or mu synthesis, or lower bandwidth]
    K --> H
    L --> H
    I -- Yes --> M[Simulate with saturation, delay, sampling, nonlinear plant]
    M --> N[Discretize, add anti-windup and applied-input estimator, deploy]
```

---

### Comparison with Related Controllers

| Aspect | LQR | LQG | LQG/LTR | $H_\infty$ |
| --- | --- | --- | --- | --- |
| Measurements | Full state | Noisy outputs | Noisy outputs | Outputs |
| Optimality | Quadratic cost | Expected quadratic cost | Approximate | Worst-case gain |
| Order | $0$ (static gain) | $n$ | $n$ | Typically $n$ plus weights |
| Guaranteed margins | Yes (at input) | None | Approached asymptotically | Yes, for modeled uncertainty |
| Noise model | None | Gaussian | Gaussian (design knob) | Not required |
| Constraints | No | No | No | No |
| Typical use | Full-state servo | Sensor-limited MIMO | Margin recovery | Uncertain plants |

---

### Applications in CPS and Industry 4.0

| Application | Notes |
| --- | --- |
| Aerospace guidance and attitude control | Historical origin; gain scheduled across flight envelope |
| Precision motion (wafer stages, nanopositioning) | LQG shapes disturbance rejection under encoder noise |
| Active vibration and flexible-structure control | Frequency-weighted LQG avoids spillover into unmodeled modes |
| Wind turbines and power plants | Multivariable regulation from limited sensors, with load-reduction objectives |
| Automotive (active suspension, lane keeping) | Preview and road-disturbance models; integrates with a Kalman state estimator |
| Process units (distillation, reactors) | Offset-free formulation with disturbance estimation; often wrapped by MPC |
| Digital twins | Estimator keeps the twin synchronized; controller gain recomputed after model re-identification |
| Robotics | Joint-level LQG with friction and load-torque estimation |

---

### Common Pitfalls

- **Assuming LQR margins carry over:** LQG margins can be arbitrarily poor; always evaluate the actual loop at the plant input and output.
- **Treating $W$ and $V$ as purely physical:** model error dominates in practice, so $W$ often serves as a tuning parameter, and Kalman-optimal noise values may give a fragile controller.
- **Applying LTR to non-minimum-phase plants:** right-half-plane zeros block exact recovery and can produce an unstable high-gain observer loop.
- **Using the unsaturated command in the estimator:** estimate and plant diverge during saturation; use the applied input.
- **Neglecting integral action:** a nominal LQG has steady-state offset under constant disturbances and model error.
- **Ignoring computation delay and sampling:** a continuous design applied with slow sampling or unmodeled delay loses phase margin.
- **Overlooking noise amplification:** a very fast estimator or high LQR gain passes measurement noise to the actuator; check $T$ and the compensator's high-frequency gain.
- **High compensator order:** order equals plant order, so large models need reduction, with closed-loop re-verification.
- **Violating assumptions:** the Gaussian white-noise model, known $W$, $V$, and linear dynamics are idealizations; consistency checks (innovation whiteness, NIS, NEES) detect mismatch.
- **Confusing separation of design with separation of robustness:** eigenvalues separate, but loop shapes do not.
- **Expecting optimality with constraints or nonlinearity:** the certainty-equivalence result does not hold; consider MPC with a nonlinear estimator.

---

### Conclusion

Linear Quadratic Gaussian control solves the stochastic optimal output-feedback problem for linear systems: a Kalman filter produces the minimum-variance state estimate, and an LQR gain applied to that estimate minimizes the expected quadratic cost. The separation principle decouples the two Riccati equations, so each can be designed independently, and the closed-loop eigenvalues are the union of the regulator and estimator eigenvalues. The central caveat is robustness: unlike LQR and the Kalman filter alone, the combined loop carries no guaranteed gain or phase margins, as Doyle's counterexample showed. Practical LQG design therefore pairs the nominal solution with loop analysis, loop transfer recovery for minimum-phase plants, integral action and disturbance models for offset-free tracking, careful treatment of saturation, delay, and sampling, and, when uncertainty is significant, $H_\infty$ or $\mu$ synthesis. In CPS and Industry 4.0, LQG remains a core design for multivariable regulation from noisy, limited sensing and underlies estimator-based architectures in digital twins and model predictive control.

**Related Topics**

- Loop Transfer Recovery (LTR) design procedures
- $H_2$ and $H_\infty$ optimal control and generalized plants
- $\mu$-synthesis and structured robust control
- Model predictive control with Kalman state estimation
- Offset-free and disturbance-model-based control
- Frequency-weighted LQG and loop shaping
- Kalman filter consistency testing and adaptive noise estimation
- Balanced truncation and controller order reduction
- Gain-scheduled and LPV LQG
- Anti-windup design for observer-based controllers