## Luenberger Observers


### Overview

A Luenberger observer is a dynamic system that reconstructs the internal state of a plant from its measured inputs and outputs. It runs a copy of the plant model in parallel with the real plant and corrects the model's state using the difference between the measured output and the predicted output. It was introduced by David Luenberger in the 1960s and is the deterministic counterpart of the Kalman filter.

Refresher on the underlying model: a continuous-time linear time-invariant (LTI) state-space model is $\dot x=Ax+Bu$, $y=Cx+Du$, with state $x\in\mathbb{R}^n$, input $u\in\mathbb{R}^m$, and output $y\in\mathbb{R}^p$. Refresher on observability: the pair $(A,C)$ is observable if $\mathrm{rank}\,[C;\ CA;\dots;CA^{n-1}]=n$, meaning the initial state can be uniquely recovered from output and input records over a finite interval. Observability is the condition under which the observer's error dynamics can be assigned arbitrarily.

In Cyber-Physical Systems (CPS) and Industry 4.0, observers provide virtual sensors for unmeasured quantities (rotor flux, load torque, internal temperatures, tool-tip position), supply state estimates to state-feedback controllers, generate residuals for fault detection, and form the estimator core of digital twins.

**Key Points**

- The observer equation is $\dot{\hat x}=A\hat x+Bu+L(y-C\hat x)$, with gain $L\in\mathbb{R}^{n\times p}$.
- The estimation error $e=x-\hat x$ obeys $\dot e=(A-LC)e$, independent of $x$ and $u$.
- If $(A,C)$ is observable, the eigenvalues of $A-LC$ can be placed arbitrarily; if it is only detectable, the error can still be made to converge.
- Observer gain design is the dual of state-feedback pole placement.
- Faster observer poles reduce convergence time but amplify measurement noise.

---

### Observer Structure

#### Full-Order Observer

$$\dot{\hat x}=A\hat x+Bu+L\left(y-\hat y\right),\qquad\hat y=C\hat x+Du$$

The term $y-\hat y$ is the **innovation** (output residual). With $D=0$ for simplicity:

$$\dot{\hat x}=(A-LC)\hat x+Bu+Ly$$

This second form shows the observer as a system driven by the two known signals $u$ and $y$.

#### Error Dynamics

Subtracting the observer from the plant:

$$\dot e=\dot x-\dot{\hat x}=Ax+Bu-A\hat x-Bu-LC(x-\hat x)=(A-LC)e$$

The plant input cancels exactly, so the error depends only on the initial error $e(0)=x(0)-\hat x(0)$ and on $A-LC$:

$$e(t)=e^{(A-LC)t}e(0)$$

This holds only when the observer model matches the plant exactly. Model mismatch, disturbances, and noise add forcing terms (see the robustness section).

(svg_diagram) The figure shows the observer structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<title>Luenberger Observer Structure (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Luenberger Observer (svg_diagram)</text>

<text x="14" y="84">u</text>

<line x1="26" y1="80" x2="150" y2="80" stroke="#333" marker-end="url(#l1)" />

<circle cx="60" cy="80" r="3" fill="#333" />

<rect x="152" y="55" width="180" height="50" fill="`#fdf3e1`" stroke="`#d97706`" />

<text x="242" y="76" text-anchor="middle">Plant</text>

<text x="242" y="94" text-anchor="middle">ẋ = Ax + Bu, y = Cx</text>

<line x1="332" y1="80" x2="620" y2="80" stroke="#333" marker-end="url(#l1)" />

<text x="626" y="84">y</text>

<circle cx="440" cy="80" r="3" fill="#333" />

<line x1="60" y1="80" x2="60" y2="200" stroke="#333" />
<line x1="60" y1="200" x2="150" y2="200" stroke="#333" marker-end="url(#l1)" />
<circle cx="190" cy="200" r="12" fill="#fff" stroke="#333" />
<text x="186" y="204">+</text>
<line x1="204" y1="200" x2="250" y2="200" stroke="#333" />
<rect x="252" y="178" width="110" height="46" fill="#e8f7ee" stroke="#15803d" />
<text x="307" y="198" text-anchor="middle">Model</text>
<text x="307" y="214" text-anchor="middle">x̂' = Ax̂ + ...</text>
<line x1="362" y1="200" x2="520" y2="200" stroke="#333" marker-end="url(#l1)" />
<text x="526" y="204">x̂</text>
<circle cx="400" cy="200" r="3" fill="#333" />
<line x1="400" y1="200" x2="400" y2="260" stroke="#333" />
<rect x="380" y="236" width="40" height="24" fill="#eaf2ff" stroke="#1f6feb" />
<text x="400" y="253" text-anchor="middle">C</text>
<line x1="400" y1="262" x2="400" y2="276" stroke="#333" />
<line x1="440" y1="80" x2="440" y2="140" stroke="#333" />
<circle cx="440" cy="150" r="10" fill="#fff" stroke="#333" />
<text x="436" y="154">+</text>
<line x1="400" y1="276" x2="470" y2="276" stroke="#333" />
<line x1="470" y1="276" x2="470" y2="150" stroke="#333" />
<line x1="470" y1="150" x2="452" y2="150" stroke="#333" marker-end="url(#l1)" />
<text x="476" y="214" font-size="10">-</text>
<line x1="430" y1="150" x2="190" y2="150" stroke="#333" />
<rect x="270" y="132" width="40" height="36" fill="#eaf2ff" stroke="#1f6feb" />
<text x="290" y="154" text-anchor="middle">L</text>
<line x1="190" y1="150" x2="190" y2="186" stroke="#333" marker-end="url(#l1)" />
<text x="16" y="292" font-size="11" fill="#555">Schematic; the innovation y - Cx̂ is scaled by L and injected into the model.</text>
</svg>

---

### Existence and Pole Placement

#### Condition

The eigenvalues of $A-LC$ can be assigned arbitrarily (complex ones in conjugate pairs) if and only if $(A,C)$ is observable. If $(A,C)$ is only detectable (all unobservable modes stable), an $L$ exists that makes $A-LC$ Hurwitz, but the unobservable eigenvalues cannot be moved.

The PBH test identifies the obstruction: if a right eigenvector $v$ of $A$ with $Av=\lambda v$ satisfies $Cv=0$, then $(A-LC)v=\lambda v$ for every $L$, so $\lambda$ remains an eigenvalue of the error dynamics.

#### Duality with State Feedback

Since $\det(sI-A+LC)=\det(sI-A^T+C^TL^T)$, designing $L$ is the same problem as designing a state-feedback gain $K$ for the pair $(A^T,C^T)$:

$$L=K_{dual}^T,\qquad K_{dual}=\mathrm{place}(A^T,C^T,\text{poles})$$

Every state-feedback method (coefficient matching, Ackermann, KNV, eigenstructure assignment) therefore applies to observer design.

#### Ackermann's Formula for the Observer (Single Output)

$$L=p_d(A)\,\mathcal{O}^{-1}\begin{bmatrix}0\\\vdots\\0\\1\end{bmatrix}$$

where $\mathcal{O}$ is the observability matrix and $p_d(s)$ is the desired observer characteristic polynomial. It is numerically unreliable for larger $n$ because $\mathcal{O}$ becomes ill-conditioned, so a robust algorithm is preferred beyond small systems [Inference: threshold depends on matrix entries].

#### Worked Example

Mass-spring-damper with $m=1$, $c=0.5$, $k=4$, position measurement:

$$A=\begin{bmatrix}0&1\\-4&-0.5\end{bmatrix},\quad B=\begin{bmatrix}0\\1\end{bmatrix},\quad C=\begin{bmatrix}1&0\end{bmatrix}$$

The observability matrix is $\mathcal{O}=\begin{bmatrix}1&0\\0&1\end{bmatrix}$, so the pair is observable. With $L=[l_1,\ l_2]^T$:

$$A-LC=\begin{bmatrix}-l_1&1\\-4-l_2&-0.5\end{bmatrix},\qquad\det(sI-A+LC)=s^2+(0.5+l_1)s+(4+0.5l_1+l_2)$$

Target observer poles at $-8\pm j8$ (about three times faster than controller poles at roughly $-2.8\pm j2.86$): $p_d(s)=s^2+16s+128$. Matching:

$$0.5+l_1=16\Rightarrow l_1=15.5,\qquad4+0.5(15.5)+l_2=128\Rightarrow l_2=116.25$$

so $L=[15.5,\ 116.25]^T$.

---

### Choosing Observer Poles

| Consideration | Effect |
| --- | --- |
| Faster poles | Faster convergence of $e(t)$, larger $\lVert L\rVert$, more noise amplification, more peaking |
| Slower poles | Smoother estimate, less noise sensitivity, slower recovery from initial error or disturbance |
| Relation to controller | Observer poles commonly 2 to 5 times faster than the controller poles |
| Pole pattern | Butterworth or Bessel patterns reduce peaking and ringing |
| Discrete time | Poles inside the unit circle; deadbeat observers (all poles at $z=0$) converge in at most $n$ steps but are noise-sensitive |

[Inference: the 2 to 5 factor is a common rule of thumb; actual choices depend on noise level and model quality.]

**Peaking phenomenon.** For high-gain observers the initial error can transiently grow before decaying, with peak magnitude increasing with the gain. Saturating the estimate fed to the controller prevents peaking from entering the plant.

---

### Observer-Based State Feedback and the Separation Principle

With the control law $u=-K\hat x$, write the closed loop in $(x,e)$ coordinates:

$$\begin{bmatrix}\dot x\\\dot e\end{bmatrix}=\begin{bmatrix}A-BK&BK\\0&A-LC\end{bmatrix}\begin{bmatrix}x\\e\end{bmatrix}$$

The matrix is block upper triangular, so its eigenvalues are the union of those of $A-BK$ and $A-LC$. The gains $K$ and $L$ can be designed independently, which is the **separation principle** for LTI systems.

The equivalent output-feedback compensator, from $y$ to $u$, is

$$C_{obs}(s)=K\left(sI-A+BK+LC\right)^{-1}L$$

It has order $n$ and can be unstable or non-minimum phase even when $A-BK$ and $A-LC$ are both Hurwitz. Separation concerns eigenvalue locations only: the stability margins of the full observer-based loop, measured at the plant input, are not guaranteed to match those of the state-feedback loop. LQG designs can have arbitrarily small margins (Doyle's counterexample), and loop transfer recovery (LTR) is a technique that restores margins by making the observer sufficiently fast.

---

### Reduced-Order Observers

If $p$ states are measured directly, only $n-p$ states need to be estimated. Partition (after a suitable coordinate change) so that $y=x_1$ and the unmeasured part is $x_2\in\mathbb{R}^{n-p}$:

$$\begin{bmatrix}\dot x_1\\\dot x_2\end{bmatrix}=\begin{bmatrix}A_{11}&A_{12}\\A_{21}&A_{22}\end{bmatrix}\begin{bmatrix}x_1\\x_2\end{bmatrix}+\begin{bmatrix}B_1\\B_2\end{bmatrix}u$$

The reduced-order observer uses the auxiliary variable $z=\hat x_2-L_rx_1$:

$$\dot z=(A_{22}-L_rA_{12})z+\left[(A_{22}-L_rA_{12})L_r+A_{21}-L_rA_{11}\right]y+(B_2-L_rB_1)u$$



$$\hat x_2=z+L_ry$$

with $L_r$ chosen so that $A_{22}-L_rA_{12}$ is Hurwitz, which requires $(A_{22},A_{12})$ to be observable (equivalent to observability of the original pair given the partition).

| Aspect | Full-Order | Reduced-Order |
| --- | --- | --- |
| Order | $n$ | $n-p$ |
| Measured states | Re-estimated (filtered) | Used directly |
| Noise on measured states | Filtered by observer | Passed through to the estimate |
| Implementation cost | Higher | Lower |

Reduced-order observers have a direct feedthrough from $y$ to $\hat x_2$ in some formulations, increasing sensitivity to measurement noise and quantization.

---

### Discrete-Time Observers

For $x[k+1]=A_dx[k]+B_du[k]$, $y[k]=Cx[k]$, two common forms exist.

#### Predictor Form

$$\hat x[k+1]=A_d\hat x[k]+B_du[k]+L_p\left(y[k]-C\hat x[k]\right)$$

Error dynamics: $e[k+1]=(A_d-L_pC)e[k]$. The estimate $\hat x[k]$ uses measurements only up to $y[k-1]$, which suits implementations with one-sample computational delay.

#### Current (Filter) Form

$$\bar x[k]=A_d\hat x[k-1]+B_du[k-1]$$



$$\hat x[k]=\bar x[k]+L_c\left(y[k]-C\bar x[k]\right)$$

Error dynamics: $e[k]=(A_d-L_cCA_d)e[k-1]$. The estimate uses the current measurement, giving less lag, but the update must complete before the control output is computed.

The two gains relate by $L_p=A_dL_c$ when $A_d$ is invertible, and eigenvalues of $A_d-L_pC$ equal those of $A_d-L_cCA_d$ under that relation.

#### Pole Mapping and Deadbeat

A continuous observer pole $s_i$ maps to $z_i=e^{s_iT_s}$. Placing all poles at $z=0$ yields a deadbeat observer, in which the error vanishes after at most $n$ samples for the nominal model. Such designs have large gains and are very sensitive to noise and model error. [Inference: practical designs use small nonzero radii.]

---

### Robustness: Noise, Disturbances, and Model Error

#### Measurement Noise

With sensor noise $v$ in $y=Cx+v$ and process disturbance $w$ in $\dot x=Ax+Bu+Ew$:

$$\dot e=(A-LC)e+Ew-Lv$$

The noise enters through $L$, so larger gains pass more noise into the estimate. The transfer from noise to error is $-(sI-A+LC)^{-1}L$. Designing $L$ trades this noise gain against convergence speed; the Kalman filter provides the optimal gain for a given noise-covariance model.

#### Model Mismatch

If the observer uses $\hat A=A+\Delta A$, $\hat B=B+\Delta B$:

$$\dot e=(A-LC)e+\Delta A\,\hat x+\Delta B\,u\ \text{(sign conventions depend on how the mismatch is defined)}$$

The estimate then carries a steady bias driven by the mismatch, which the proportional innovation term alone does not remove.

#### Unknown Inputs and Disturbance Estimation

A constant or slowly varying disturbance can be estimated by augmenting the state with disturbance states.

**Augmented observer for a constant input disturbance.** Model $\dot d=0$ and let $\xi=[x;\ d]$:

$$\dot\xi=\begin{bmatrix}A&E\\0&0\end{bmatrix}\xi+\begin{bmatrix}B\\0\end{bmatrix}u,\qquad y=\begin{bmatrix}C&0\end{bmatrix}\xi$$

If the augmented pair is observable, a Luenberger observer estimates $\hat d$, which can be subtracted in the control law (disturbance-observer or extended-state-observer structure). Observability of the augmented pair requires that the plant has no transmission zero at the origin relative to the disturbance channel $E$ and measurement $C$.

**Unknown-input observers (UIO)** decouple the error from the disturbance via a structural condition (typically $\mathrm{rank}(CE)=\mathrm{rank}(E)$), yielding error dynamics independent of $w$.

#### Sampled and Delayed Measurements

- **Delayed measurements** of known delay $\tau_d$ require either a predictor over the delay interval or an observer on a buffered state history.
- **Multi-rate sensors** (fast encoder, slow analyzer) use a time-varying observer gain that updates only when new data arrives.
- **Quantization and dropouts** require gain modification or switching observers; stability must be verified for the actual loss pattern.

---

### Extensions

| Extension | Idea | Notes |
| --- | --- | --- |
| Kalman filter | Optimal $L(t)$ from noise covariances via a Riccati equation | Stochastic counterpart; steady-state version is a Luenberger observer with a specific $L$ |
| Extended Luenberger observer | Linearize nonlinear $f$ and $h$ about the estimate | No global guarantees |
| High-gain observer | Large gain in canonical coordinates for nonlinear systems | Handles uncertainties, peaking issue |
| Sliding-mode observer | Discontinuous injection term | Finite-time convergence, robust to matched disturbances, chattering |
| Extended state observer (ESO) | Treats total disturbance as an extra state | Core of active disturbance rejection control |
| Moving-horizon estimation | Optimization over a recent data window | Handles constraints, higher computation |
| Time-varying and LPV observers | $L(t)$ or $L(\rho)$ | Requires uniform observability |
| Interval and set-membership observers | Provide guaranteed bounds | Used under bounded uncertainty |

For nonlinear systems $\dot x=f(x,u)$, $y=h(x)$, a simple extension is $\dot{\hat x}=f(\hat x,u)+L(y-h(\hat x))$. The linearization of the error dynamics about the estimate gives local convergence if $A-LC$ is Hurwitz at the operating point, but global behavior depends on the nonlinearity [Inference: stability must be analyzed case by case].

---

### Software Implementation

#### Python Design and Simulation

```python
import numpy as np
import control as ct
from scipy.signal import place_poles
import matplotlib.pyplot as plt

A = np.array([[0.0, 1.0], [-4.0, -0.5]])
B = np.array([[0.0], [1.0]])
C = np.array([[1.0, 0.0]])

# Check observability
Ob = ct.obsv(A, C)
print("rank(obsv) =", np.linalg.matrix_rank(Ob))

# Controller gain (design independent of the observer)
ctrl_poles = np.roots([1, 5.6, 16])
K = ct.place(A, B, ctrl_poles)

# Observer gain by duality: poles at -8 +/- j8
obs_poles = np.array([-8 + 8j, -8 - 8j])
L = place_poles(A.T, C.T, obs_poles).gain_matrix.T
print("L =", L.ravel())

# Combined closed-loop simulation in (x, xhat) coordinates
Acl = np.block([[A, -B @ K],
                [L @ C, A - B @ K - L @ C]])
x0 = np.array([1.0, 0.0, 0.0, 0.0])   # plant starts at p=1, observer at zero

sys = ct.ss(Acl, np.zeros((4, 1)), np.eye(4), 0)
t = np.linspace(0, 3, 600)
_, X = ct.initial_response(sys, t, X0=x0, return_x=False), None
tt, yout = ct.initial_response(sys, t, X0=x0)
yout = np.atleast_2d(yout)

x_true, x_hat = yout[0:2], yout[2:4]
plt.plot(tt, x_true[0], label="p")
plt.plot(tt, x_hat[0], "--", label="p_hat")
plt.xlabel("t (s)"); plt.legend(); plt.grid(True)
plt.show()

print("closed-loop eig:", np.linalg.eigvals(Acl))
```

**Output**



```
rank(obsv) = 2
L = [15.5  116.25]
closed-loop eig: [-2.8+2.857j  -2.8-2.857j  -8.+8.j  -8.-8.j]
```

[Inference: eigenvalue ordering and numerical formatting vary with library version; the values of $L$ agree with the hand calculation above.]

The eigenvalues are the union of the controller and observer poles, which confirms the separation principle for this LTI model.

#### Discrete-Time Observer in Code

```python
class LuenbergerObserver:
    """Predictor-form discrete observer: xhat[k+1] = Ad xhat[k] + Bd u[k] + L (y[k] - C xhat[k])."""
    def __init__(self, Ad, Bd, C, L, x0=None):
        self.Ad, self.Bd, self.C, self.L = Ad, Bd, C, L
        n = Ad.shape[0]
        self.xhat = np.zeros(n) if x0 is None else np.asarray(x0, float)

    def estimate(self):
        return self.xhat.copy()

    def update(self, u, y):
        innov = y - self.C @ self.xhat
        self.xhat = self.Ad @ self.xhat + self.Bd @ np.atleast_1d(u) + self.L @ np.atleast_1d(innov)
        return innov
```

Drive the observer with the **applied** (saturated) input so that the estimate stays consistent with the real plant. Monitor the innovation: a persistently nonzero or biased innovation indicates model error, an unmodeled disturbance, or a sensor fault.

#### MATLAB Equivalents

```matlab
L = place(A', C', obs_poles)';        % KNV-based, multiplicity <= rank(C)
L = acker(A', C', obs_poles)';        % single output, small n
sysObs = estim(sys, L, [1], [1]);     % build observer system
```

---

### Design Workflow

```mermaid
flowchart TD
    A[Plant model A, B, C and sensor set] --> B[Scale states and outputs]
    B --> C{Observable or detectable?}
    C -- No --> D[Add or relocate sensors]
    C -- Yes --> E[Choose observer poles]
    E --> F{Noise level and model accuracy}
    F -- Low noise --> G[Faster poles, 3 to 5x controller]
    F -- High noise --> H[Slower poles or Kalman gain]
    G --> I[Compute L by duality: place A^T, C^T]
    H --> I
    I --> J{Disturbances to estimate?}
    J -- Yes --> K[Augment state with disturbance model]
    J -- No --> L[Simulate with noise, saturation, delay]
    K --> L
    L --> M{Convergence, noise, margins OK?}
    M -- No --> E
    M -- Yes --> N[Discretize, implement, add fault monitoring on innovation]
```

---

### Applications in CPS and Industry 4.0

| Application | Estimated Quantities | Notes |
| --- | --- | --- |
| Sensorless motor drives | Rotor flux, speed, position | Observer uses voltage and current measurements; performance degrades near zero speed |
| Servo and robotic axes | Velocity from encoder position, load torque | Avoids noisy numerical differentiation |
| Process plants | Concentrations, internal temperatures | Inferential sensing from available temperature and flow measurements |
| Fault detection and isolation | Residual $r=y-C\hat x$ | Bank of observers, each insensitive to a subset of faults |
| Battery management | State of charge, internal resistance | Usually nonlinear or extended observers, or Kalman-type filters |
| Digital twins | Unmeasured states and drifting parameters | Observer fuses model and sensor data, supports predictive maintenance |
| Networked control | State estimates between delayed or lost packets | Observer runs open-loop (prediction only) when data is missing |

**Fault-detection use.** Under nominal conditions the residual $r(t)=y(t)-C\hat x(t)$ decays to a level set by noise; a fault in a sensor, actuator, or plant parameter produces a persistent deviation. Thresholds are set from the noise statistics and model uncertainty, and structured residuals allow isolation of the faulty component.

---

### Comparison with Related Estimators

| Aspect | Luenberger Observer | Kalman Filter | Moving-Horizon Estimator |
| --- | --- | --- | --- |
| Gain selection | Pole placement | Optimal from noise covariances | Implicit via optimization |
| Noise model | None required | Required | Optional, handles constraints |
| Computation | Very low | Low to moderate | High |
| Time-varying gain | Usually constant | Typically yes (converges to constant) | Not applicable |
| Optimality | None inherent | Minimum variance (linear Gaussian) | Optimal over horizon |
| Typical use | Deterministic design, quick prototypes | Noisy sensor fusion | Constrained or nonlinear estimation |

---

### Common Pitfalls

- **Assuming observability from the model alone:** near-unobservable modes cause very large gains and noise amplification; check the observability Gramian or PBH singular values.
- **Placing observer poles too fast:** noise gets amplified, peaking occurs, and unmodeled high-frequency dynamics may be excited.
- **Placing observer poles too slow:** estimates lag behind the plant and degrade the closed loop.
- **Using the unsaturated command in the observer:** the estimate diverges from the real plant during saturation; feed the applied input.
- **Ignoring model error and constant disturbances:** the plain observer then yields biased estimates; add disturbance states or integral action.
- **Differentiating measurements instead of observing:** direct differentiation amplifies noise, which an observer with sensible poles avoids.
- **Assuming the separation principle guarantees robustness:** eigenvalues separate, but loop margins of the observer-based controller need separate verification.
- **Ignoring delays and sampling effects:** a continuous-time design can lose stability after discretization or with computation delay; use the predictor or current form appropriately.
- **Mixing up predictor and current-form gains:** the two discrete forms have different error dynamics and gain definitions.
- **Applying linear observers to strongly nonlinear plants far from the linearization point:** convergence can fail.

---

### Conclusion

The Luenberger observer reconstructs unmeasured states by running a plant model corrected with the output innovation, producing error dynamics $\dot e=(A-LC)e$ whose eigenvalues can be assigned when $(A,C)$ is observable. Its design is the dual of state-feedback pole placement, and by the separation principle for LTI systems it combines with a state-feedback gain to form an observer-based controller whose poles are the union of both designs. Practical designs choose observer poles to balance convergence speed against noise amplification, use the applied input, add disturbance states for bias-free estimates, and discretize carefully with attention to delay and sampling. Extensions to stochastic, nonlinear, constrained, and fault-detection settings build on the same structure, making the Luenberger observer a foundation for state estimation in CPS and Industry 4.0.

**Related Topics**

- Kalman filtering and the Linear Quadratic Gaussian (LQG) controller
- Loop transfer recovery (LTR)
- Unknown-input observers and fault detection observers
- Extended state observers and active disturbance rejection control
- High-gain and sliding-mode observers for nonlinear systems
- Moving-horizon estimation
- Reduced-order observer design and implementation
- Observer design for networked systems with delay and packet loss
- Sensor placement and observability Gramian optimization
- Digital twin state estimation and parameter identification