## Kalman Filter Theory


### Overview

The Kalman filter is the optimal recursive state estimator for a linear dynamic system driven by Gaussian noise. It combines a model-based prediction with each new noisy measurement, weighting the two by their respective uncertainties. The result is the minimum-mean-square-error (MMSE) estimate of the state and a covariance matrix that quantifies the remaining uncertainty. It was introduced by R. E. Kalman in 1960 (discrete time) and extended with R. S. Bucy in 1961 (continuous time).

Refresher on the Luenberger observer: a Luenberger observer reconstructs the state with $\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$, where the gain $L$ is chosen by pole placement so that $A-LC$ is Hurwitz. It is deterministic and has no notion of noise statistics. The Kalman filter has the same structure, but its gain is computed from noise covariances so that estimation error variance is minimized.

Refresher on observability and detectability: $(A,C)$ is observable if $\mathrm{rank}[C;\ CA;\dots;CA^{n-1}]=n$; it is detectable if every unobservable mode is stable. Refresher on the LQR: the Linear Quadratic Regulator computes a state-feedback gain from an algebraic Riccati equation, and the Kalman filter gain comes from the dual Riccati equation.

In Cyber-Physical Systems (CPS) and Industry 4.0, Kalman filtering underpins sensor fusion (IMU, GNSS, encoders, vision), virtual sensing, battery state-of-charge estimation, target and object tracking, digital-twin state synchronization, predictive maintenance, and the estimator half of LQG control.

**Key Points**

- The filter alternates a **predict** step (propagate the model) and an **update** step (correct with a measurement).
- It is the MMSE estimator for linear-Gaussian systems; for non-Gaussian noise with known covariances it is the best *linear* unbiased estimator (BLUE).
- The Kalman gain $K_k$ balances trust in the model against trust in the measurement through $Q$ and $R$.
- The covariance recursion does not depend on the data, so it can be computed offline.
- Correct performance requires a good model and sensible noise covariances; mismatch causes bias, divergence, or overconfidence.

---

### Problem Formulation

#### Discrete-Time Model

$$x_{k+1}=F_kx_k+B_ku_k+G_kw_k,\qquad z_k=H_kx_k+v_k$$

where $x_k\in\mathbb{R}^n$ is the state, $u_k$ a known input, $z_k\in\mathbb{R}^p$ the measurement, $w_k$ the process noise, and $v_k$ the measurement noise. Standard assumptions:

- $w_k\sim\mathcal{N}(0,Q_k)$ and $v_k\sim\mathcal{N}(0,R_k)$, white, zero mean.
- $w_k$, $v_k$, and the initial state are mutually uncorrelated.
- $x_0\sim\mathcal{N}(\hat x_0,P_0)$.
- $R_k\succ0$ and $Q_k\succeq0$.

Notation used below: $F$ plays the role of the discretized system matrix (often written $A_d$), $H$ the output matrix (often $C$), and $\hat x_{k|j}$ denotes the estimate of $x_k$ given measurements up to time $j$, with error covariance $P_{k|j}$.

#### Estimation Objective

Find $\hat x_{k|k}=\mathbb{E}[x_k\mid z_{1:k}]$, which minimizes $\mathbb{E}\left[\lVert x_k-\hat x_{k|k}\rVert^2\right]$. For jointly Gaussian variables the conditional mean is a linear function of the data, so the optimum is linear, and the filter is recursive: only the previous estimate and covariance are needed.

---

### The Discrete-Time Kalman Filter

#### Predict Step (Time Update)

$$\hat x_{k|k-1}=F_{k-1}\hat x_{k-1|k-1}+B_{k-1}u_{k-1}$$



$$P_{k|k-1}=F_{k-1}P_{k-1|k-1}F_{k-1}^T+G_{k-1}Q_{k-1}G_{k-1}^T$$

Uncertainty grows during prediction by the amount of process noise injected.

#### Update Step (Measurement Update)

Innovation (measurement residual) and its covariance:

$$\nu_k=z_k-H_k\hat x_{k|k-1},\qquad S_k=H_kP_{k|k-1}H_k^T+R_k$$

Kalman gain:

$$K_k=P_{k|k-1}H_k^TS_k^{-1}$$

State and covariance correction:

$$\hat x_{k|k}=\hat x_{k|k-1}+K_k\nu_k$$



$$P_{k|k}=(I-K_kH_k)P_{k|k-1}$$

#### Joseph Form

The simple covariance update is algebraically correct only for the optimal gain and is vulnerable to rounding error (loss of symmetry and positive definiteness). The Joseph form holds for any gain and preserves symmetry and positive semidefiniteness:

$$P_{k|k}=(I-K_kH_k)P_{k|k-1}(I-K_kH_k)^T+K_kR_kK_k^T$$

#### Interpretation of the Gain

For a scalar state observed directly ($H=1$) with prior variance $P^-$ and measurement variance $R$:

$$K=\frac{P^-}{P^-+R},\qquad\hat x^+=\hat x^-+K(z-\hat x^-),\qquad P^+=(1-K)P^-=\frac{P^-R}{P^-+R}$$

- If $R\gg P^-$ (noisy sensor), $K\to0$ and the filter trusts the model.
- If $R\ll P^-$ (accurate sensor), $K\to1$ and the filter trusts the measurement.
- $P^+<\min(P^-,R)$: fusion always reduces uncertainty.

(svg_diagram) The figure shows the predict-update cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="sans-serif" font-size="12">
<title>Kalman Filter Predict-Update Cycle (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Kalman Filter Cycle (svg_diagram)</text>
<rect x="40" y="60" width="240" height="90" fill="#e8f7ee" stroke="#15803d" />
<text x="160" y="84" text-anchor="middle" font-weight="bold">Predict</text>
<text x="160" y="106" text-anchor="middle">x̂⁻ = F x̂ + B u</text>
<text x="160" y="126" text-anchor="middle">P⁻ = F P Fᵀ + G Q Gᵀ</text>
<rect x="400" y="60" width="240" height="130" fill="#fdf3e1" stroke="#d97706" />
<text x="520" y="84" text-anchor="middle" font-weight="bold">Update</text>
<text x="520" y="106" text-anchor="middle">ν = z − H x̂⁻, S = H P⁻ Hᵀ + R</text>
<text x="520" y="128" text-anchor="middle">K = P⁻ Hᵀ S⁻¹</text>
<text x="520" y="150" text-anchor="middle">x̂ = x̂⁻ + K ν</text>
<text x="520" y="172" text-anchor="middle">P = (I − K H) P⁻</text>
<line x1="280" y1="105" x2="398" y2="105" stroke="#333" marker-end="url(#kf1)" />
<text x="340" y="97" text-anchor="middle" font-size="11">x̂⁻, P⁻</text>

<text x="520" y="40" text-anchor="middle" font-size="11">measurement z</text>

<line x1="520" y1="44" x2="520" y2="58" stroke="#333" marker-end="url(#kf1)" />

<line x1="520" y1="190" x2="520" y2="240" stroke="#333" />
<line x1="520" y1="240" x2="160" y2="240" stroke="#333" />
<line x1="160" y1="240" x2="160" y2="152" stroke="#333" marker-end="url(#kf1)" />
<text x="340" y="232" text-anchor="middle" font-size="11">x̂, P (next step k+1)</text>
<text x="16" y="270" font-size="11" fill="#555">Schematic; the loop repeats every sample.</text>
</svg>

---

### Derivation Outline

#### Gaussian Conditioning Approach

Let the prior be $x_k\mid z_{1:k-1}\sim\mathcal{N}(\hat x_{k|k-1},P_{k|k-1})$ and $z_k=Hx_k+v_k$. The joint distribution of $(x_k,z_k)$ is Gaussian with

$$\begin{bmatrix}x_k\\z_k\end{bmatrix}\sim\mathcal{N}\left(\begin{bmatrix}\hat x_{k|k-1}\\H\hat x_{k|k-1}\end{bmatrix},\begin{bmatrix}P^-&P^-H^T\\HP^-&HP^-H^T+R\end{bmatrix}\right)$$

The standard formula for the conditional of a Gaussian gives

$$\mathbb{E}[x_k\mid z_k]=\hat x_{k|k-1}+P^-H^T(HP^-H^T+R)^{-1}(z_k-H\hat x_{k|k-1})$$



$$\mathrm{Cov}[x_k\mid z_k]=P^--P^-H^T(HP^-H^T+R)^{-1}HP^-$$

which are exactly the update equations.

#### Optimal-Gain Derivation (Minimum Variance)

For an update of the form $\hat x^+=\hat x^-+K\nu$, the posterior covariance is the Joseph expression. Minimizing $\mathrm{tr}(P^+)$ with respect to $K$ and setting the derivative to zero:

$$-2P^-H^T+2K(HP^-H^T+R)=0\ \Rightarrow\ K=P^-H^TS^{-1}$$

The result does not require Gaussianity: among all linear unbiased estimators it minimizes the error covariance.

#### Orthogonality Principle

The optimal estimation error $x_k-\hat x_{k|k}$ is orthogonal to all past measurements, and the innovations $\nu_k$ form a zero-mean white sequence with covariance $S_k$. This whiteness is the basis of filter consistency tests.

---

### Continuous-Time Kalman-Bucy Filter

For $\dot x=Ax+Bu+Gw$, $y=Cx+v$ with $\mathbb{E}[w(t)w(\tau)^T]=Q\delta(t-\tau)$ and $\mathbb{E}[v(t)v(\tau)^T]=R\delta(t-\tau)$ (intensities, with $R\succ0$):

$$\dot{\hat x}=A\hat x+Bu+K(t)\left(y-C\hat x\right),\qquad K(t)=P(t)C^TR^{-1}$$



$$\dot P=AP+PA^T+GQG^T-PC^TR^{-1}CP$$

This is the **filter differential Riccati equation**, the time-reversed dual of the LQR Riccati equation. The substitution $A\to A^T$, $B\to C^T$, $Q_{LQR}\to GQG^T$, $R_{LQR}\to R$ maps one onto the other.

#### Steady-State Filter

If $(A,C)$ is detectable and $(A,GQ^{1/2})$ is stabilizable, $P(t)$ converges to a unique positive semidefinite solution of the **filter algebraic Riccati equation**:

$$AP+PA^T+GQG^T-PC^TR^{-1}CP=0$$

giving a constant gain $L=PC^TR^{-1}$. The resulting estimator is a Luenberger observer whose gain is the optimal one for the stated noise model, and $A-LC$ is Hurwitz. The discrete steady-state filter solves the discrete ARE:

$$P=FPF^T-FPH^T(HPH^T+R)^{-1}HPF^T+GQG^T$$

with steady-state predictor gain $K=PH^T(HPH^T+R)^{-1}$ (for $P$ the prior covariance).

#### Duality with LQR

| LQR | Kalman Filter |
| --- | --- |
| $(A,B)$ stabilizable | $(A,GQ^{1/2})$ stabilizable |
| $(A,Q^{1/2})$ detectable | $(A,C)$ detectable |
| $K=R^{-1}B^TP$ | $L=PC^TR^{-1}$ |
| Backward Riccati recursion | Forward Riccati recursion |
| Closed loop $A-BK$ | Error dynamics $A-LC$ |

---

### Worked Example: Constant-Velocity Tracking

Track a 1-D object with state $x=[p,\ v]^T$, sample period $T$, and noisy position measurements.

$$F=\begin{bmatrix}1&T\\0&1\end{bmatrix},\quad H=\begin{bmatrix}1&0\end{bmatrix},\quad Q=q\begin{bmatrix}T^3/3&T^2/2\\T^2/2&T\end{bmatrix},\quad R=\sigma_z^2$$

The $Q$ matrix corresponds to a continuous white-noise acceleration model with spectral density $q$.

**One-step numerical example.** $T=1$, $q=0.1$, $\sigma_z=1$, $\hat x_{0|0}=[0,\ 1]^T$, $P_{0|0}=\mathrm{diag}(1,\ 1)$, measurement $z_1=1.4$.

Predict:

$$\hat x_{1|0}=\begin{bmatrix}1\\1\end{bmatrix},\qquad P_{1|0}=FPF^T+Q$$



$$FPF^T=\begin{bmatrix}2&1\\1&1\end{bmatrix},\quad Q=\begin{bmatrix}0.0333&0.05\\0.05&0.1\end{bmatrix},\quad P_{1|0}=\begin{bmatrix}2.0333&1.05\\1.05&1.1\end{bmatrix}$$

Update:

$$S=2.0333+1=3.0333,\qquad K=\frac{1}{3.0333}\begin{bmatrix}2.0333\\1.05\end{bmatrix}=\begin{bmatrix}0.6703\\0.3462\end{bmatrix}$$



$$\nu=1.4-1=0.4,\qquad\hat x_{1|1}=\begin{bmatrix}1\\1\end{bmatrix}+0.4\begin{bmatrix}0.6703\\0.3462\end{bmatrix}=\begin{bmatrix}1.268\\1.138\end{bmatrix}$$



$$P_{1|1}=(I-KH)P_{1|0}=\begin{bmatrix}0.6703&0.3462\\0.3462&0.7366\end{bmatrix}\ \text{(approximate)}$$

The position variance dropped from $2.03$ to $0.67$, and the filter also revised the velocity estimate upward although only position was measured. [Inference: values are hand-computed and rounded; verify numerically.]

#### Python Implementation

```python
import numpy as np

class KalmanFilter:
    def __init__(self, F, H, Q, R, x0, P0, B=None):
        self.F, self.H, self.Q, self.R = F, H, Q, R
        self.B = B
        self.x, self.P = x0.astype(float), P0.astype(float)

    def predict(self, u=None):
        self.x = self.F @ self.x
        if self.B is not None and u is not None:
            self.x = self.x + self.B @ u
        self.P = self.F @ self.P @ self.F.T + self.Q
        return self.x, self.P

    def update(self, z):
        S = self.H @ self.P @ self.H.T + self.R
        K = np.linalg.solve(S.T, (self.P @ self.H.T).T).T   # P H^T S^-1
        nu = z - self.H @ self.x
        self.x = self.x + K @ nu
        I = np.eye(self.P.shape[0])
        IKH = I - K @ self.H
        self.P = IKH @ self.P @ IKH.T + K @ self.R @ K.T    # Joseph form
        return self.x, self.P, nu, S

# Simulation
rng = np.random.default_rng(0)
T, q, sz = 1.0, 0.1, 1.0
F = np.array([[1, T], [0, 1]])
H = np.array([[1.0, 0.0]])
Q = q * np.array([[T**3/3, T**2/2], [T**2/2, T]])
R = np.array([[sz**2]])

x_true = np.array([0.0, 1.0])
kf = KalmanFilter(F, H, Q, R, x0=np.array([0.0, 0.0]), P0=np.diag([10.0, 10.0]))

for k in range(50):
    x_true = F @ x_true + rng.multivariate_normal([0, 0], Q)
    z = H @ x_true + rng.normal(0, sz, size=1)
    kf.predict()
    kf.update(z)

print("true :", x_true)
print("est  :", kf.x)
print("std  :", np.sqrt(np.diag(kf.P)))
```

**Output**



```
true : [ ~50.x  ~1.0 ]    # approximate; depends on random seed
est  : close to truth within about 1 to 2 standard deviations
std  : approximately [0.5  0.1]
```

[Inference: printed numbers depend on the random seed and library version; the estimate should lie within a few reported standard deviations of the truth.]

---

### Properties

#### Optimality and Consistency

- **Optimality:** MMSE for linear-Gaussian systems; BLUE for linear systems with non-Gaussian noise of known covariances.
- **Unbiasedness:** the estimate is unbiased if the model and initial mean are correct.
- **Innovation whiteness:** $\nu_k$ is zero-mean, white, with covariance $S_k$ when the filter is matched.
- **Covariance independent of data:** $P_k$ depends only on $F,H,Q,R,P_0$, enabling offline analysis of achievable accuracy.

#### Stability and Convergence

Under uniform complete observability and controllability (with respect to the noise input) and bounded matrices, the filter is exponentially stable, and the effect of the initial condition $\hat x_0,P_0$ decays. For time-invariant models, if $(F,H)$ is detectable and $(F,GQ^{1/2})$ is stabilizable, $P_k$ converges to a unique steady-state solution regardless of $P_0\succeq0$.

#### Observability and Information Form

Uncertainty in unobservable directions does not shrink: if a mode is not observable, its covariance only grows (or stays bounded only if the mode is stable). The **information filter** propagates $Y=P^{-1}$ and $y=P^{-1}\hat x$:

$$Y^+=Y^-+H^TR^{-1}H,\qquad y^+=y^-+H^TR^{-1}z$$

Measurement updates become additive, which makes it convenient for multi-sensor fusion and for starting with no prior ($Y_0=0$). The prediction step is more involved in this form.

---

### Smoothing and Prediction

| Task | Estimate | Notes |
| --- | --- | --- |
| Filtering | $\hat x_{k\mid k}$ | Uses data up to $k$ |
| $m$-step prediction | $\hat x_{k+m\mid k}$ | Propagate the model $m$ steps without updates; $P$ grows |
| Fixed-interval smoothing | $\hat x_{k\mid N}$, $N>k$ | Uses all data; lower variance than filtering |
| Fixed-lag smoothing | $\hat x_{k-d\mid k}$ | Delay $d$ buys accuracy in near-real-time |

**Rauch-Tung-Striebel (RTS) smoother.** After a forward Kalman pass storing $\hat x_{k|k}$, $P_{k|k}$, $\hat x_{k+1|k}$, $P_{k+1|k}$, run backward:

$$J_k=P_{k|k}F^TP_{k+1|k}^{-1}$$



$$\hat x_{k|N}=\hat x_{k|k}+J_k\left(\hat x_{k+1|N}-\hat x_{k+1|k}\right)$$



$$P_{k|N}=P_{k|k}+J_k\left(P_{k+1|N}-P_{k+1|k}\right)J_k^T$$

Smoothing is for offline analysis, parameter identification (EM algorithm), and batch digital-twin calibration.

---

### Nonlinear Extensions

Real CPS plants are usually nonlinear: $x_{k+1}=f(x_k,u_k)+w_k$, $z_k=h(x_k)+v_k$.

| Filter | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Extended Kalman Filter (EKF) | Linearize $f,h$ about the current estimate using Jacobians $F_k=\partial f/\partial x$, $H_k=\partial h/\partial x$ | Cheap, widely deployed | Linearization error, possible divergence, Jacobians needed |
| Iterated EKF | Re-linearize the update about the improved estimate | Better for strongly nonlinear measurements | More computation |
| Unscented Kalman Filter (UKF) | Propagate deterministic sigma points through the nonlinearity | No Jacobians, second-order accurate for Gaussian mean | Heavier than EKF, tuning of spread parameters |
| Cubature Kalman Filter | Spherical-radial cubature points | Numerically robust for higher dimensions | Gaussian assumption |
| Ensemble Kalman Filter (EnKF) | Monte Carlo ensemble replaces the covariance | Scales to very high dimension (weather, large digital twins) | Sampling error, needs localization and inflation |
| Particle filter | Weighted samples approximate the full posterior | Handles multimodal and non-Gaussian cases | Cost grows with state dimension |
| Error-state (indirect) KF | Estimate small errors about a nominal trajectory | Standard in INS/GNSS and attitude estimation | Careful reset and attitude handling |

**EKF equations.**

$$\hat x_{k|k-1}=f(\hat x_{k-1|k-1},u_{k-1}),\qquad P_{k|k-1}=F_{k-1}P_{k-1|k-1}F_{k-1}^T+Q_{k-1}$$



$$K_k=P_{k|k-1}H_k^T\left(H_kP_{k|k-1}H_k^T+R_k\right)^{-1},\qquad\hat x_{k|k}=\hat x_{k|k-1}+K_k\left(z_k-h(\hat x_{k|k-1})\right)$$

with $F_{k-1}$ and $H_k$ evaluated at the latest estimates. Optimality and guaranteed convergence do not carry over to the EKF.

**UKF sigma points (scaled form).** For state dimension $n$ and parameters $\alpha,\beta,\kappa$ with $\lambda=\alpha^2(n+\kappa)-n$:

$$\chi_0=\hat x,\quad\chi_i=\hat x+\left[\sqrt{(n+\lambda)P}\right]_i,\quad\chi_{i+n}=\hat x-\left[\sqrt{(n+\lambda)P}\right]_i,\quad i=1,\dots,n$$

with weights $W_0^{(m)}=\lambda/(n+\lambda)$, $W_0^{(c)}=\lambda/(n+\lambda)+1-\alpha^2+\beta$, and $W_i=1/(2(n+\lambda))$ for $i\ge1$. Common choices are $\alpha\in[10^{-3},1]$, $\beta=2$ (optimal for Gaussian priors), $\kappa=0$ or $3-n$.

---

### Noise Covariance Tuning

The filter performs well only when $Q$ and $R$ are reasonable.

| Parameter | Source | Effect of Increasing |
| --- | --- | --- |
| $R$ | Sensor datasheet, calibration, stationary-data variance | Slower response to measurements, smoother output |
| $Q$ | Model uncertainty, unmodeled dynamics, disturbances | Faster tracking, noisier estimates |
| $P_0$ | Confidence in initial state | Larger $P_0$ means faster initial convergence |

**Techniques.**

1. **Measure $R$ directly:** record sensor output at rest and compute the sample covariance (watch for colored noise).
2. **Tune $Q$ by innovation statistics:** with a matched filter, the normalized innovation squared (NIS) $\epsilon_k=\nu_k^TS_k^{-1}\nu_k$ follows a chi-square distribution with $p$ degrees of freedom. Persistent excess suggests $Q$ or $R$ too small; persistent deficit suggests they are too large.
3. **Autocovariance least squares (ALS)** and **adaptive filtering (Mehra, Sage-Husa)** estimate $Q,R$ from innovation sequences.
4. **Maximum likelihood / EM:** treat $Q,R$ as parameters and maximize the data likelihood, using RTS smoother outputs in the E-step.
5. **Fading memory:** inflate the covariance by a factor $\alpha^2>1$ ($P^-=\alpha^2FPF^T+Q$) to forget old data when the model drifts.

Only the ratio of $Q$ to $R$ determines the steady-state gain for fixed structure, so scaling both by a common factor rescales $P$ but leaves $K$ unchanged.

---

### Consistency and Diagnostics

| Test | Statistic | Healthy Behavior |
| --- | --- | --- |
| NIS (single run) | $\nu_k^TS_k^{-1}\nu_k$ | Mean about $p$, within chi-square bounds |
| NEES (simulation, known truth) | $(x_k-\hat x_k)^TP_k^{-1}(x_k-\hat x_k)$ | Mean about $n$, within chi-square bounds |
| Innovation whiteness | Sample autocorrelation of $\nu_k$ | Within $\pm1.96/\sqrt N$ at nonzero lags |
| Innovation mean | Time average of $\nu_k$ | Near zero (nonzero implies bias or model error) |

If NEES is persistently above $n$, the filter is **overconfident** (covariance too small), which commonly precedes divergence.

#### Outlier Gating

Reject or down-weight a measurement when $\nu_k^TS_k^{-1}\nu_k>\gamma$ with $\gamma$ taken from the chi-square distribution (for example, 99% quantile). Robust variants use Huber or Student-$t$ likelihoods. Gating is essential with GNSS multipath, vision mismatches, and sensor glitches.

---

### Numerical Implementation

#### Square-Root and Factorized Filters

Propagate a Cholesky factor $P=SS^T$ (square-root filter) or $P=UDU^T$ (Bierman-Thornton $UD$ factorization). Benefits: guaranteed symmetry and positive semidefiniteness, effectively doubled numerical precision, and suitability for single-precision embedded targets.

#### Practical Rules

- Use the Joseph form or a square-root algorithm for covariance updates.
- Symmetrize: $P\leftarrow(P+P^T)/2$ after each step if using the simple form.
- Solve $K=PH^TS^{-1}$ by a linear solve (Cholesky of $S$), not by explicit inversion.
- Process independent scalar measurements sequentially to avoid matrix inversion and to handle asynchronous sensors.
- Scale states to comparable magnitudes to keep $P$ well conditioned.
- Bound or floor diagonal entries of $P$ to avoid numerical underflow in unobservable directions.

#### Computational Cost

For $n$ states and $p$ measurements the per-step cost is roughly $O(n^3+n^2p+np^2+p^3)$. For large $n$ (high-dimensional digital twins), use ensemble, reduced-order, or sparse information-form methods.

#### Library Usage

```python
import numpy as np
from filterpy.kalman import KalmanFilter  # one widely used library; others include pykalman, scipy-based code

kf = KalmanFilter(dim_x=2, dim_z=1)
kf.F = np.array([[1.0, 1.0], [0.0, 1.0]])
kf.H = np.array([[1.0, 0.0]])
kf.Q = np.array([[0.033, 0.05], [0.05, 0.1]])
kf.R = np.array([[1.0]])
kf.P *= 10.0
kf.x = np.array([[0.0], [0.0]])

for z in [1.1, 2.0, 2.9, 4.2, 5.0]:
    kf.predict()
    kf.update(z)
print(kf.x.ravel(), np.sqrt(np.diag(kf.P)))
```

[Inference: library APIs and attribute names change across versions; consult the documentation of the installed package.]

#### Steady-State Gain via DARE

```python
import numpy as np
import scipy.linalg as la

F = np.array([[1.0, 1.0], [0.0, 1.0]])
H = np.array([[1.0, 0.0]])
Q = np.array([[0.033, 0.05], [0.05, 0.1]])
R = np.array([[1.0]])

# Filter DARE is the control DARE with (A, B, Q, R) -> (F^T, H^T, Q, R)
P = la.solve_discrete_are(F.T, H.T, Q, R)       # prior (predicted) covariance
K = P @ H.T @ np.linalg.inv(H @ P @ H.T + R)
print("steady-state gain:", K.ravel())
print("closed-loop |eig(F - F K H)|:", np.abs(np.linalg.eigvals(F - F @ K @ H)))
```

The eigenvalues of $F(I-KH)$, the one-step predictor error dynamics, lie inside the unit circle for a detectable and stabilizable model.

---

### Common Variants and Related Estimators

| Variant | Purpose |
| --- | --- |
| Steady-state / constant-gain filter | Low-cost embedded implementation; equals an optimal Luenberger observer |
| Alpha-beta(-gamma) filter | Fixed-gain tracking filter, a steady-state KF for constant-velocity (acceleration) models |
| Complementary filter | Frequency-domain fusion (for example, gyro plus accelerometer); related to a steady-state KF |
| Information filter | Additive measurement fusion, distributed estimation |
| Covariance intersection | Fusion when cross-correlations are unknown |
| Interacting multiple model (IMM) | Bank of filters for maneuvering or mode-switching targets |
| Kalman-Bucy with colored noise | Augment the state with a shaping filter for correlated noise |
| Moving-horizon estimation (MHE) | Constrained optimization over a window; handles constraints and nonlinearity |
| Dual / joint state-parameter estimation | Augment the state with parameters (digital-twin identification) |

#### Colored Noise and Correlated Noise

- **Colored process noise:** model it as the output of a shaping filter driven by white noise, then augment the state.
- **Colored measurement noise:** augment the state with the noise state, or difference the measurements (which yields correlated white noise and requires a modified gain).
- **Correlated $w$ and $v$:** with $\mathbb{E}[w_kv_k^T]=N$, the gain becomes $K=(P^-H^T+GN)S^{-1}$ with $S=HP^-H^T+R+HGN+N^TG^TH^T$ [Inference: conventions for the cross term differ between references; verify against the model definition used].

---

### Kalman Filter in Control: LQG and Digital Twins

#### LQG Controller

Combining an LQR gain $K_{lqr}$ with a Kalman filter gain $L$ gives $u=-K_{lqr}\hat x$. The separation principle makes the closed-loop eigenvalues the union of $\mathrm{eig}(A-BK_{lqr})$ and $\mathrm{eig}(A-LC)$. The two designs can be done independently, but the guaranteed LQR margins at the plant input are not preserved; margins of the observer-based loop must be checked, and loop transfer recovery can restore them for minimum-phase plants.

#### Digital-Twin State Synchronization

A twin runs a model in parallel with the physical asset. The filter corrects the twin's states with sensor data, producing:

- Virtual sensors for unmeasured quantities.
- Residual signals $r_k=\nu_k$ for fault detection, where a sustained rise in normalized innovation flags a sensor, actuator, or plant fault.
- Parameter estimates (via state augmentation) for wear and drift tracking that feed predictive maintenance.

---

### Applications in CPS and Industry 4.0

| Application | State and Measurements | Notes |
| --- | --- | --- |
| INS/GNSS navigation | Position, velocity, attitude, IMU biases; GNSS fixes | Error-state EKF or UKF; outlier gating; lever-arm handling |
| Mobile robots and AGVs | Pose; wheel odometry, lidar, vision | EKF/UKF localization; SLAM adds landmarks to the state |
| Battery management | State of charge, polarization voltages | EKF or UKF on an equivalent-circuit model; sensitive to parameter drift |
| Motor drives and sensorless control | Rotor flux, speed, position | EKF on the machine model; relies on a good parameter set |
| Process plants | Concentrations, temperatures | Virtual analyzers; measurements arrive at different rates |
| Object tracking in smart factories | Position, velocity of parts or people | Constant-velocity or IMM models, data association |
| Power systems | Bus voltages and angles | Dynamic state estimation with PMU data |
| Predictive maintenance | Degradation states, parameters | Joint state-parameter estimation |

#### Multi-Rate and Asynchronous Sensors

Run the predict step at the fastest rate (or at each measurement timestamp with the appropriate $F(\Delta t)$ and $Q(\Delta t)$), and apply the update step whenever any sensor delivers data. Out-of-sequence or delayed measurements require buffering with re-prediction or specialized retrodiction methods.

---

### Design Workflow

```mermaid
flowchart TD
    A[Define estimation goals and sensors] --> B[Build process and measurement models]
    B --> C{Linear?}
    C -- Yes --> D[Linear KF]
    C -- No --> E{Strongly nonlinear or non-Gaussian?}
    E -- Mild --> F[EKF or UKF]
    E -- Strong --> G[Particle filter, EnKF, or MHE]
    D --> H[Check observability or detectability]
    F --> H
    G --> H
    H --> I{Observable?}
    I -- No --> J[Add sensors or reduce the state]
    I -- Yes --> K[Set Q, R, P0 from data and physics]
    K --> L[Simulate with Monte Carlo; check NEES and NIS]
    L --> M{Consistent and accurate?}
    M -- No --> N[Retune covariances or revise the model]
    N --> K
    M -- Yes --> O[Add gating, square-root form, timing and delay handling]
    O --> P[Deploy and monitor innovations online]
```

---

### Comparison with the Luenberger Observer

| Aspect | Luenberger Observer | Kalman Filter |
| --- | --- | --- |
| Gain design | Pole placement | Optimal from $Q$, $R$ via Riccati equation |
| Noise model | Not used | Explicit, central to the design |
| Gain | Constant | Time-varying (converges to constant for LTI) |
| Uncertainty quantification | None | Provides covariance $P$ |
| Optimality | None inherent | Minimum variance for linear-Gaussian |
| Tuning | Pole speed | $Q/R$ ratio |
| Typical use | Deterministic or low-noise estimation | Noisy sensor fusion, tracking |

---

### Common Pitfalls

- **Treating $Q$ and $R$ as free tuning knobs without physical grounding:** the result may be unstable-looking or overconfident; validate with NIS and NEES.
- **Overconfident covariance:** if $Q$ is too small, the gain collapses, the filter ignores data, and errors grow while $P$ stays small.
- **Ignoring unobservable states:** their uncertainty cannot shrink, and fusing data does not fix them.
- **Wrong noise assumptions:** colored, biased, or heavy-tailed noise breaks optimality; add shaping states, bias states, or robust updates.
- **Using the simple covariance update in single precision:** loss of positive definiteness leads to divergence; use Joseph or square-root forms.
- **Linearization failure in the EKF:** poor initialization or strong nonlinearity (for example, attitude and bearing-only problems) causes divergence; consider UKF, error-state formulations, or iterated updates.
- **Mishandling angles and manifolds:** wrap angle residuals into $(-\pi,\pi]$ and use proper quaternion or Lie-group error definitions.
- **Timestamp and latency errors:** applying a measurement at the wrong time biases the estimate; account for sensor delay.
- **No outlier handling:** a single bad measurement can throw the estimate off; gate with the innovation covariance.
- **Fixed $Q$ for varying operating conditions:** maneuvers or mode changes need adaptive or multiple-model approaches.
- **Mixing discretization conventions:** $Q_d$ must be derived consistently from the continuous noise intensity, not copied from $Q_c$.
- **Assuming the filter replaces model quality:** a Kalman filter on a badly wrong model produces confident but wrong estimates.

---

### Conclusion

The Kalman filter provides the optimal recursive solution to state estimation for linear systems with Gaussian noise, fusing a predicted state with each measurement according to their relative uncertainties and tracking the remaining uncertainty in a covariance matrix. Its gain follows from a Riccati equation dual to the one in LQR, and in steady state it becomes an optimal Luenberger observer. Practical success depends on sound models, carefully chosen noise covariances, numerically robust implementation (Joseph or square-root forms), consistency checks such as NIS and NEES, and outlier gating. Nonlinear plants call for the EKF, UKF, ensemble, or particle methods, and the same machinery supports smoothing, parameter estimation, fault detection, and LQG control. In CPS and Industry 4.0, the Kalman filter is the standard engine for sensor fusion, virtual sensing, and digital-twin synchronization.

**Related Topics**

- Extended, Unscented, and Ensemble Kalman filters
- Particle filtering and Bayesian estimation
- Rauch-Tung-Striebel and fixed-lag smoothing
- Linear Quadratic Gaussian (LQG) control and loop transfer recovery
- Interacting multiple model (IMM) estimation and data association
- Error-state Kalman filters for INS/GNSS and attitude estimation
- Noise covariance identification (ALS, EM, adaptive filtering)
- Moving-horizon estimation
- Distributed and consensus Kalman filtering for sensor networks
- Fault detection and isolation using innovation-based residuals