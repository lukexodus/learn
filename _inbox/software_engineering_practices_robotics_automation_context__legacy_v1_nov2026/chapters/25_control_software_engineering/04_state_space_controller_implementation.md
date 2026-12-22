## State Space Controller Implementation


### Overview

A **state-space model** describes a system with a vector of internal states $x$, inputs $u$ and outputs $y$. In continuous time:

$$\dot{x}(t) = A\,x(t) + B\,u(t), \qquad y(t) = C\,x(t) + D\,u(t)$$

A **state-space controller** computes $u$ from an estimate of the whole state vector, typically as $u = -K\hat{x}$ (full-state feedback). An **observer** or **Kalman filter** supplies the estimate $\hat{x}$ from the measured outputs. Extra states are added for integral action, disturbance estimation or delays.

The theory (pole placement, LQR, Kalman filtering) is usually done offline. Implementation is about turning that design into software that runs reliably on a robot. This topic covers:

- Discretization of the model.
- Gain computation.
- Reference tracking and integral action.
- The runtime estimator and control loop.
- Handling of actuator saturation, delays, sensor dropouts and numerical limits.
- Code structure for real-time systems.
- Validation.

**Key Points**

- Design offline in double precision, discretize with an exact zero-order hold (ZOH), and run only small matrix–vector products online.
- The controller and the estimator are a single coupled system. Feeding the estimator the saturated (applied) command rather than the requested command is the most important saturation rule for observer-based controllers.
- Integral action is added by augmenting the state with $\xi_{k+1} = \xi_k + T_s(r_k - y_k)$, or by estimating a constant disturbance as an extra observer state.
- The separation principle holds only for an exact, linear, unsaturated system. Verify the real closed loop with saturation, delay, noise and model mismatch in simulation, then on hardware.
- Check stability again after casting gains to the deployed numeric type, and after any change of sample time.

---

### Model Forms and Notation

#### Continuous and Discrete Models

For a sample period $T_s$ and zero-order-hold input, the exact discrete model is

$$x_{k+1} = A_d\,x_k + B_d\,u_k, \qquad y_k = C\,x_k + D\,u_k$$

| Symbol | Meaning | Typical dimension |
| --- | --- | --- |
| $x$ | State vector (positions, velocities, currents, biases) | $n$ |
| $u$ | Control input (torque, voltage, current command) | $m$ |
| $y$ | Measured output | $p$ |
| $A_d, B_d$ | Discretized system and input matrices | $n \times n$, $n \times m$ |
| $K$ | State-feedback gain | $m \times n$ |
| $L$ | Observer or Kalman gain | $n \times p$ |
| $\hat{x}$ | State estimate | $n$ |
| $\xi$ | Integrator (error accumulation) state | $p$ |
| $x_{ref}, u_{ff}$ | Reference state and feedforward input | $n$, $m$ |

#### Controller Structures

| Structure | Control law | Use when |
| --- | --- | --- |
| Regulator | $u = -K\hat{x}$ | Drive the state to zero (balancing, stabilization) |
| Tracker with state reference | $u = u_{ff} - K(\hat{x} - x_{ref})$ | A trajectory provides $x_{ref}$ and $u_{ff}$ |
| Tracker with integral action | $u = -K_x(\hat{x} - x_{ref}) - K_i\xi$ | Constant disturbances or model mismatch must be rejected |
| Disturbance-observer form | $u = -K\hat{x} - \hat{d}$ with $\hat{d}$ estimated | Offset-free tracking without a separate integrator |

---

### Pre-Implementation Checks

| Check | Test | Why it matters |
| --- | --- | --- |
| Controllability | Rank of $[B,\; AB,\; \dots,\; A^{n-1}B]$ equals $n$ | State feedback can place all poles only if the pair $(A,B)$ is controllable |
| Observability | Rank of $[C;\; CA;\; \dots;\; CA^{n-1}]$ equals $n$ | The state can be reconstructed only if $(A,C)$ is observable |
| Numerical conditioning | Inspect singular values or Gramians, not only the rank | Rank tests are fragile; nearly uncontrollable modes need huge gains |
| State scaling | Normalize states and inputs to comparable magnitudes | Riccati solvers and weighting matrices behave better; Bryson's rule is easier to apply |
| Model validation | Compare simulated and measured step or chirp responses | Errors in $A$ and $B$ directly degrade both controller and estimator |
| Sensor/actuator limits | Record ranges, noise levels, rate limits, delays | These feed $R_v$, saturation limits and delay modeling |

---

### Discretization

#### Exact Zero-Order Hold

The exact discretization of a plant driven by a held input is

$$A_d = e^{A T_s}, \qquad B_d = \int_0^{T_s} e^{A\tau}\,d\tau\;B$$

Both matrices come from one matrix exponential of an augmented matrix:

$$\exp\!\left(\begin{bmatrix} A & B \\ 0 & 0 \end{bmatrix} T_s\right) = \begin{bmatrix} A_d & B_d \\ 0 & I \end{bmatrix}$$

This formula avoids inverting $A$, which may be singular for plants with integrators.

#### Approximations

| Method | Formula | Notes |
| --- | --- | --- |
| Forward Euler | $A_d \approx I + A T_s,\; B_d \approx B T_s$ | Valid only when $\lVert A\rVert T_s \ll 1$; can destabilize fast stable modes |
| Backward Euler | $A_d = (I - A T_s)^{-1},\; B_d = (I - A T_s)^{-1} B T_s$ | Stable for stable $A$; adds artificial damping |
| Tustin (bilinear) | $A_d = (I - \tfrac{T_s}{2}A)^{-1}(I + \tfrac{T_s}{2}A)$ | Preserves stability; warps frequency; changes the meaning of $C$, $D$ if states are transformed |
| ZOH (exact) | Matrix exponential above | Preferred for plant models driven by a DAC, PWM or torque-command hold |

**Sample-time notes**

- Redo the discretization if the control rate changes, for example when a real-time scheduler delivers a different update rate than the design assumed.
- A common guideline is to sample at least about 10 times faster than the desired closed-loop bandwidth. Many robotics loops use more, so confirm with simulation.
- Design on the discretized model (discrete LQR via the discrete algebraic Riccati equation) rather than discretizing a continuous-time gain. This accounts for ZOH effects directly.

#### Delay Augmentation

If the command computed at step $k$ takes effect one sample later, define $z_k = [x_k;\; u_{k-1}]$:

$$z_{k+1} = \begin{bmatrix} A_d & B_d \\ 0 & 0 \end{bmatrix} z_k + \begin{bmatrix} 0 \\ I \end{bmatrix} u_k$$

Design the gains and the observer on this augmented system. An alternative is to **predict ahead**: compute $u_k$ from $\hat{x}_{k+1|k} = A_d\hat{x}_k + B_d u_{k-1}$.

---

### Gain Design

#### Pole Placement

Choose desired closed-loop poles and solve for $K$ such that the eigenvalues of $A_d - B_dK$ match them.

- Use numerically robust algorithms (for example the Kautsky–Nichols–Van Dooren method in `scipy.signal.place_poles`). Avoid Ackermann's formula for systems of order beyond a handful because it is ill-conditioned.
- Discrete poles map from continuous ones by $z = e^{sT_s}$.
- Very aggressive poles require large gains, which amplify noise and saturate the actuator.

#### Linear-Quadratic Regulator (LQR)

LQR minimizes

$$J = \sum_{k=0}^{\infty} \left( x_k^{T} Q\, x_k + u_k^{T} R\, u_k \right)$$

The optimal gain is

$$K = \left(R + B_d^{T} P B_d\right)^{-1} B_d^{T} P A_d$$

where $P$ solves the discrete algebraic Riccati equation:

$$P = A_d^{T} P A_d - A_d^{T} P B_d \left(R + B_d^{T} P B_d\right)^{-1} B_d^{T} P A_d + Q$$

**Choosing $Q$ and $R$ (Bryson's rule):**

$$Q_{ii} = \frac{1}{x_{i,\max}^{2}}, \qquad R_{jj} = \frac{1}{u_{j,\max}^{2}}$$

where $x_{i,\max}$ is the largest acceptable deviation of state $i$ and $u_{j,\max}$ is the actuator limit. Then adjust by simulation. This is a starting heuristic, not an optimality guarantee.

#### Observer and Kalman Gain

For a Luenberger observer, place the eigenvalues of the estimator error dynamics. A common heuristic is to make the estimator several times faster than the controller, but more speed increases noise sensitivity.

For a steady-state **Kalman filter**, with process-noise covariance $Q_w$ and measurement-noise covariance $R_v$, solve the dual Riccati equation for the prior covariance $P^-$:

$$P^{-} = A_d P^{-} A_d^{T} - A_d P^{-} C^{T}\left(C P^{-} C^{T} + R_v\right)^{-1} C P^{-} A_d^{T} + Q_w$$

The gain for the **current estimator** is

$$L_c = P^{-} C^{T}\left(C P^{-} C^{T} + R_v\right)^{-1}$$

and the gain for the **predictor form** is $L_p = A_d L_c$.

**Separation principle.** For an exact, linear, unsaturated system, the closed-loop poles are the union of the controller poles and the estimator poles. This allows independent design, but it does not guarantee robustness margins for the combined LQG loop.

---

### Reference Tracking

#### State Reference and Feedforward

When a trajectory generator provides a reference state $x_{ref}$ and the corresponding steady input $u_{ff}$:

$$u_k = u_{ff,k} - K\,(\hat{x}_k - x_{ref,k})$$

For a plant whose equilibrium needs no steady input (for example a pure position servo with no load), $u_{ff} = 0$ and $x_{ref} = [r,\; 0]^T$.

#### Integral Action by State Augmentation

Add an integrator state of the tracking error:

$$\xi_{k+1} = \xi_k + T_s\,(r_k - y_k)$$

The augmented model, with $r$ treated as an exogenous input, is

$$\begin{bmatrix} x \\ \xi \end{bmatrix}_{k+1} = \begin{bmatrix} A_d & 0 \\ -T_s C & 1 \end{bmatrix}\begin{bmatrix} x \\ \xi \end{bmatrix}_k + \begin{bmatrix} B_d \\ 0 \end{bmatrix} u_k + \begin{bmatrix} 0 \\ T_s \end{bmatrix} r_k$$

Design $K_a = [K_x \;\; K_i]$ by LQR on the augmented $(A_a, B_a)$ pair. The control law is

$$u_k = -K_x\,(\hat{x}_k - x_{ref}) - K_i\,\xi_k$$

**Sign convention.** With this augmentation, $K_i$ often comes out negative, so $-K_i\xi$ is a *positive* feedback of $\xi$ onto the command. This is correct for this convention. Implement the signs exactly as derived and test the sign of integral action in simulation.

#### Disturbance Estimation as an Alternative

Augment the observer (not the controller) with a constant-disturbance state $d$ and subtract $\hat{d}$ from the command. This gives offset-free tracking and provides a direct estimate of the load that can be logged, thresholded or used as a collision indicator. Disturbance-state observers need $(A, C)$ to remain observable after augmentation.

---

### State Estimation Implementation

#### Estimator Forms

| Form | Equations | Characteristics |
| --- | --- | --- |
| **Predictor** | $\hat{x}_{k+1} = A_d\hat{x}_k + B_d u_k + L_p\,(y_k - C\hat{x}_k)$ | $u_k$ is computed from $\hat{x}_k$ that has not seen $y_k$; naturally tolerant of compute delay; error dynamics $A_d - L_pC$ |
| **Current estimator** | $\hat{x}_k = \bar{x}_k + L_c\,(y_k - C\bar{x}_k)$, then $\bar{x}_{k+1} = A_d\hat{x}_k + B_d u_k$ | Uses $y_k$ in the same cycle; better accuracy; error dynamics $(I - L_cC)A_d$ |

The current estimator can be written in an order that makes the saturation rule explicit:

1. **Measurement update:** $\hat{x}_k = \bar{x}_k + L_c\,(y_k - C\bar{x}_k)$.
2. **Control law:** $v_k = -K_x(\hat{x}_k - x_{ref}) - K_i\xi_k$.
3. **Saturation:** $u_k = \text{sat}(v_k)$.
4. **Time update using the applied command:** $\bar{x}_{k+1} = A_d\hat{x}_k + B_d u_k$.

#### Feeding the Observer the Applied Command

If step 4 used the *requested* command $v_k$ instead of the saturated $u_k$, the model would predict motion the actuator never produced. The estimate would drift from reality during saturation, and the state feedback would respond to a wrong state. Use the saturated (or, better, the measured/modeled applied) command, including rate limits and actuator dynamics where significant.

#### Practical Estimator Concerns

| Concern | Guidance |
| --- | --- |
| Initialization | Set $\bar{x}_0$ from the first valid sensor reading (for example measured position, zero velocity), not zeros, to avoid a start-up transient |
| Sensor dropout | If a sample is missing or invalid, skip the measurement update and propagate the model; flag long outages and degrade to a safe mode |
| Multi-rate sensors | Run the time update every cycle; run the measurement update only when a new sample arrives (use a different gain or a time-varying filter if sample intervals vary) |
| Delayed or out-of-order measurements | Keep a short history of states and inputs and re-propagate, or fold the delay into the model |
| Outlier rejection | Gate the innovation $y_k - C\bar{x}_k$ against a threshold based on its expected variance before applying the update |
| Time-varying Kalman filter | Update the covariance in Joseph form and re-symmetrize $P$ each cycle to prevent loss of positive definiteness |
| Steady-state vs. time-varying gain | A fixed gain is cheap and predictable; use time-varying gains only when noise statistics or sample timing change significantly |

---

### Saturation and Anti-Windup for State Feedback

Saturation can break a linear state-feedback loop in two ways: the integrator accumulates error the actuator cannot act on (windup), and the estimator is fed a command that was not applied.

**Rules**

1. Feed the estimator the *applied* command.
2. Protect the integrator state with conditional integration or back-calculation.
3. Keep the reference reachable: shape or rate-limit references so that saturation is the exception.

#### Conditional Integration

Skip the integrator update when the command is saturated and the integrator contribution would push further into saturation. With integrator contribution $-K_i\xi$ to $v$, the contribution grows when $-K_i\,e > 0$:

$$\text{skip if } \left(v > u_{max} \text{ and } -K_i e > 0\right) \text{ or } \left(v < u_{min} \text{ and } -K_i e < 0\right)$$

#### Back-Calculation

Add a tracking term so that the integrator's contribution drives $v$ toward the applied $u$:

$$\xi_{k+1} = \xi_k + T_s\left(e_k - \frac{K_t}{K_i}\,(u_k - v_k)\right)$$

The tracking gain $K_t$ must be chosen relative to the *effective integral time* of the loop. If the position channel has effective gains $K_p^{eff}$ and $K_i^{eff}$, then $T_i^{eff} = K_p^{eff}/K_i^{eff}$, and a first guess is $K_t \approx 1/T_i^{eff}$ or smaller. A large $K_t$ makes the integrator absorb saturation caused by the proportional/state-feedback terms, which then causes undershoot and slow recovery (see the sweep in the worked example below).

#### Beyond Clamping

For hard state or input constraints, anti-windup is a patch. Model predictive control or a constrained optimal-control formulation handles constraints explicitly at a higher computational cost.

---

### Runtime Architecture

#### Execution Sequence

```mermaid
flowchart TD
    A["Timer tick at fixed rate Ts"] --> B["Latch sensor sample y_k and validity flag"]
    B --> C["Measurement update: x_hat = x_bar + Lc*(y - C*x_bar)"]
    C --> D["Control law: v = -Kx*(x_hat - x_ref) - Ki*xi"]
    D --> E["Saturate: u = sat(v)"]
    E --> F["Write u to actuator"]
    E --> G["Integrator update with anti-windup using v and u"]
    E --> H["Time update: x_bar = Ad*x_hat + Bd*u (applied command)"]
    G --> I["Publish diagnostics (innovation, saturation flag)"]
    H --> I
```

#### Offline Design to Online Execution

```mermaid
flowchart LR
    M["Plant model A, B, C"] --> CK["Check controllability and observability"]
    CK --> DS["Discretize with ZOH at the deployed Ts"]
    DS --> LQ["Solve DARE: LQR gains Kx, Ki"]
    DS --> KF["Solve filter DARE: gain Lc"]
    LQ --> SIM["Simulate with noise, saturation, delay, mismatch"]
    KF --> SIM
    SIM --> EX["Cast gains to deployed type and re-check poles"]
    EX --> RT["Embed matrices in real-time controller"]
    RT --> HIL["Hardware-in-the-loop and on-robot tests"]
```

#### Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 360" width="830" height="360" font-family="sans-serif" font-size="12">
<title>State-Feedback Controller with Observer, Integral Action and Saturation (svg_diagram)</title>
<text x="415" y="18" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">State-Feedback Controller with Observer, Integral Action and Saturation (svg_diagram)</text>

<text x="8" y="82" fill="currentColor">r</text>

<line x1="20" y1="90" x2="42" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />

<circle cx="60" cy="90" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="60" y="94" text-anchor="middle" fill="currentColor">Σ</text>

<text x="30" y="80" fill="currentColor">+</text>

<text x="68" y="68" fill="currentColor">−</text>

<line x1="76" y1="90" x2="110" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="88" y="82" fill="currentColor">e</text>
<rect x="112" y="65" width="140" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="182" y="86" text-anchor="middle" fill="currentColor">Integrator</text>
<text x="182" y="102" text-anchor="middle" fill="currentColor">ξ ← ξ + Ts·e</text>
<line x1="252" y1="90" x2="300" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="270" y="82" fill="currentColor">ξ</text>
<rect x="302" y="70" width="70" height="40" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="337" y="95" text-anchor="middle" fill="currentColor">−Ki</text>
<line x1="372" y1="90" x2="422" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<circle cx="440" cy="90" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="440" y="94" text-anchor="middle" fill="currentColor">Σ</text>
<line x1="456" y1="90" x2="520" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="484" y="82" fill="currentColor">v</text>
<rect x="522" y="65" width="110" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="577" y="86" text-anchor="middle" fill="currentColor">sat(v)</text>
<text x="577" y="102" text-anchor="middle" fill="currentColor">[u_min, u_max]</text>
<line x1="632" y1="90" x2="700" y2="90" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<circle cx="660" cy="90" r="3" fill="currentColor" />
<text x="640" y="82" fill="currentColor">u</text>
<rect x="702" y="65" width="100" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="752" y="86" text-anchor="middle" fill="currentColor">Plant</text>
<text x="752" y="102" text-anchor="middle" fill="currentColor">x⁺ = Ax + Bu</text>
<line x1="802" y1="90" x2="812" y2="90" stroke="currentColor" stroke-width="1.5" />
<circle cx="812" cy="90" r="3" fill="currentColor" />
<line x1="812" y1="90" x2="812" y2="44" stroke="currentColor" stroke-width="1.5" />
<line x1="812" y1="44" x2="60" y2="44" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="44" x2="60" y2="72" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="600" y="38" fill="currentColor">y</text>
<line x1="812" y1="90" x2="812" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="812" y1="330" x2="370" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="370" y1="330" x2="370" y2="282" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="700" y="324" fill="currentColor">y</text>
<line x1="660" y1="90" x2="660" y2="245" stroke="currentColor" stroke-width="1.5" />
<line x1="660" y1="245" x2="492" y2="245" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="668" y="238" fill="currentColor">applied u (saturated)</text>
<rect x="250" y="210" width="240" height="70" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="370" y="230" text-anchor="middle" fill="currentColor">Observer (current estimator)</text>
<text x="370" y="249" text-anchor="middle" fill="currentColor">x̄⁺ = Ad·x̂ + Bd·u</text>
<text x="370" y="267" text-anchor="middle" fill="currentColor">x̂ = x̄ + Lc·(y − C·x̄)</text>
<line x1="440" y1="210" x2="440" y2="187" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
<text x="450" y="204" fill="currentColor">x̂</text>
<rect x="405" y="152" width="70" height="35" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="440" y="175" text-anchor="middle" fill="currentColor">−Kx</text>
<text x="484" y="172" font-size="11" fill="currentColor">acts on (x̂ − x_ref)</text>
<line x1="440" y1="152" x2="440" y2="108" stroke="currentColor" stroke-width="1.5" marker-end="url(#ssarr)" />
</svg>

---

### Numerical and Real-Time Considerations

| Topic | Guidance |
| --- | --- |
| **Precision** | Solve Riccati equations and discretize in double precision offline. Deployed `float32` is often adequate for small systems, but re-check the closed-loop eigenvalues using the *rounded* gains and matrices. Keep the integrator and covariance in higher precision if increments become tiny relative to the state |
| **Online cost** | One estimator step costs about $O(n^2)$ multiply-adds (the product $A_d\hat{x}$) plus $O(n)$ for gains. Exploit structure (sparse or block-diagonal matrices, integrator chains) for larger $n$ |
| **No online inversions** | Precompute everything that depends only on fixed matrices (gains, discretized matrices). Do not solve Riccati equations or invert matrices in the control thread |
| **Memory** | Use fixed-size matrices and preallocated buffers; avoid heap allocation, exceptions and unbounded logging in the real-time path |
| **Fixed-point** | Choose Q-formats from state ranges, size accumulators to avoid overflow, and use saturating arithmetic. Re-verify stability with the quantized coefficients |
| **Covariance upkeep (time-varying filters)** | Use Joseph form updates, re-symmetrize $P$, floor the diagonal, and detect divergence (NaN or large innovations) |
| **Timing** | Sample sensors at a consistent phase of the cycle; measure worst-case execution time; budget latency between sampling and actuation and compensate if it exceeds a fraction of $T_s$ |
| **Fault handling** | Check for NaN/Inf at inputs and outputs; on sensor failure, hold the model or command a safe stop; reset estimator and integrator on mode changes |
| **Mode switching and gain scheduling** | When switching gain sets, keep the estimator state continuous, initialize $\xi$ so that the command is continuous (bumpless), and interpolate gains between operating points only if stability has been checked across the interpolation |
| **Parameter changes at runtime** | Rediscretize when $T_s$ or the model changes, and apply the new matrices atomically between control cycles |

---

### Reference Implementations

#### Python: Offline Design and Runtime Class

```python
import numpy as np
from scipy.linalg import expm, solve_discrete_are


def zoh(A, B, Ts):
    """Exact zero-order-hold discretization via an augmented matrix exponential."""
    n, m = A.shape[0], B.shape[1]
    M = np.zeros((n + m, n + m))
    M[:n, :n] = A
    M[:n, n:] = B
    E = expm(M * Ts)
    return E[:n, :n], E[:n, n:]


def design_lqr_integral(Ad, Bd, C, Ts, Q, R):
    """Discrete LQR on the augmented model [x; xi], xi+ = xi + Ts*(r - y)."""
    n = Ad.shape[0]
    Aa = np.block([[Ad, np.zeros((n, 1))], [-Ts * C, np.ones((1, 1))]])
    Ba = np.vstack([Bd, np.zeros((1, 1))])
    P = solve_discrete_are(Aa, Ba, Q, R)
    K = np.linalg.solve(R + Ba.T @ P @ Ba, Ba.T @ P @ Aa)
    return K[:, :n], K[:, n:].item()          # Kx (1 x n), Ki (scalar)


def design_kalman_current(Ad, C, Qw, Rv):
    """Steady-state Kalman gain for the current-estimator form."""
    Pp = solve_discrete_are(Ad.T, C.T, Qw, Rv)    # prior covariance
    return Pp @ C.T @ np.linalg.inv(C @ Pp @ C.T + Rv)


class StateSpaceController:
    """Observer-based state feedback with integral action and anti-windup.

    aw: "conditional" or "backcalc" (backcalc needs kt > 0 and Ki != 0).
    """

    def __init__(self, Ad, Bd, C, Kx, Ki, Lc, ts, u_min, u_max,
                 aw="conditional", kt=0.0):
        self.Ad, self.Bd, self.C = Ad, Bd, C
        self.Kx, self.Ki, self.Lc = Kx, Ki, Lc
        self.ts, self.u_min, self.u_max = ts, u_min, u_max
        self.aw, self.kt = aw, kt
        self.reset()

    def reset(self, x0=None, xi0=0.0):
        n = self.Ad.shape[0]
        self.x_bar = np.zeros((n, 1)) if x0 is None else x0.reshape(n, 1).copy()
        self.xi = xi0

    def step(self, y, x_ref, y_ref, y_valid=True):
        # 1) measurement update (skipped on invalid samples)
        x_hat = self.x_bar.copy()
        if y_valid:
            x_hat += self.Lc @ (np.array([[y]]) - self.C @ self.x_bar)
        # 2) control law
        v = (-self.Kx @ (x_hat - x_ref)).item() - self.Ki * self.xi
        # 3) saturation
        u = min(max(v, self.u_min), self.u_max)
        # 4) integrator with anti-windup
        e = (y_ref - y) if y_valid else 0.0
        if self.aw == "backcalc":
            self.xi += self.ts * (e - self.kt * (u - v) / self.Ki)
        else:
            s = -self.Ki * e                       # sign of integrator's push on v
            winding = (v > self.u_max and s > 0.0) or (v < self.u_min and s < 0.0)
            if not winding:
                self.xi += self.ts * e
        # 5) time update with the APPLIED command
        self.x_bar = self.Ad @ x_hat + self.Bd * u
        return u, x_hat
```

#### C++17: Real-Time Runtime with Eigen Fixed-Size Types

```cpp
#include <Eigen/Dense>
#include <algorithm>
#include <cmath>

template <int N>
class StateFeedbackController {
 public:
  using Vec    = Eigen::Matrix<double, N, 1>;
  using Mat    = Eigen::Matrix<double, N, N>;
  using RowVec = Eigen::Matrix<double, 1, N>;

  struct Params {
    Mat    Ad;
    Vec    Bd;
    RowVec C;
    RowVec Kx;
    Vec    Lc;
    double Ki{0.0};
    double ts{0.005};
    double u_min{-1.0}, u_max{1.0};
    double kt{0.0};              // > 0 selects back-calculation (requires Ki != 0)
  };

  explicit StateFeedbackController(const Params& p) : p_(p) { x_bar_.setZero(); }

  void reset(const Vec& x0, double xi0 = 0.0) { x_bar_ = x0; xi_ = xi0; }

  // y_valid=false skips the measurement update (sensor dropout).
  double update(double y, bool y_valid, const Vec& x_ref, double y_ref) {
    Vec x_hat = x_bar_;
    if (y_valid && std::isfinite(y)) {
      x_hat += p_.Lc * (y - p_.C.dot(x_bar_));              // measurement update
    } else {
      y_valid = false;
    }

    const double v = -p_.Kx.dot(x_hat - x_ref) - p_.Ki * xi_;  // control law
    const double u = std::clamp(v, p_.u_min, p_.u_max);        // saturation

    const double e = y_valid ? (y_ref - y) : 0.0;
    if (p_.kt > 0.0) {
      xi_ += p_.ts * (e - p_.kt * (u - v) / p_.Ki);            // back-calculation
    } else {
      const double s = -p_.Ki * e;
      const bool winding = (v > p_.u_max && s > 0.0) || (v < p_.u_min && s < 0.0);
      if (!winding) xi_ += p_.ts * e;                          // conditional integration
    }

    x_bar_ = p_.Ad * x_hat + p_.Bd * u;                        // time update, applied u
    return u;
  }

 private:
  Params p_;
  Vec    x_bar_;
  double xi_{0.0};
};
```

Notes on the C++ version:

- Fixed-size Eigen types avoid heap allocation for small $N$. Compile with C++17 so that over-aligned types are handled by `new`.
- Load matrices from parameters at configuration time, never inside the control loop.
- Add a flag or counter for consecutive invalid samples to trigger a degraded or safe mode.

---

### Worked Example: Servo with Observer, Integral Action and Saturation

**Example**

A normalized position servo has states $x = [\theta,\; \omega]^T$ (angle in rad, velocity in rad/s) and a normalized command $u \in [-1, 1]$:

$$A = \begin{bmatrix} 0 & 1 \\ 0 & -5 \end{bmatrix}, \quad B = \begin{bmatrix} 0 \\ 50 \end{bmatrix}, \quad C = \begin{bmatrix} 1 & 0 \end{bmatrix}$$

Only the angle is measured (noise standard deviation 0.002 rad). The sample period is $T_s = 5\ \text{ms}$.

- **Design weights:** $Q = \text{diag}(1/0.02^2,\; 1/2^2,\; 1/0.05^2)$, $R = 1$ (Bryson's rule, with the third entry weighting $\xi$).
- **Kalman design:** $Q_w = 0.5^2\,B_dB_d^T$, $R_v = 0.002^2$, current-estimator form.
- **Scenario:** step reference $r = 3$ rad at $t = 0$; an input-equivalent load step of $0.4$ at $t = 2.5\ \text{s}$; true plant input gain 15% higher than the model (mismatch); 5 s simulation, with the true plant discretized by the same ZOH.
- **Variants compared:** (a) observer fed the requested command $v$, integrator unprotected; (b) observer fed the applied command $u$, integrator unprotected; (c) applied command plus conditional integration; (d) applied command plus back-calculation with $K_t = 0.4$.

Design step (from the Python helpers above):

```python
import numpy as np

a, b, Ts = 5.0, 50.0, 0.005
Ac = np.array([[0.0, 1.0], [0.0, -a]])
Bc = np.array([[0.0], [b]])
C  = np.array([[1.0, 0.0]])

Ad, Bd = zoh(Ac, Bc, Ts)
Q = np.diag([1 / 0.02**2, 1 / 2.0**2, 1 / 0.05**2])
R = np.array([[1.0]])
Kx, Ki = design_lqr_integral(Ad, Bd, C, Ts, Q, R)

Rv = np.array([[0.002**2]])
Qw = 0.5**2 * (Bd @ Bd.T)
Lc = design_kalman_current(Ad, C, Qw, Rv)
```

**Output**

Design results from running the design code:

| Quantity | Value |
| --- | --- |
| Controllability / observability rank | 2 / 2 |
| $A_d$ | $\begin{bmatrix}1 & 0.004938\\0 & 0.97531\end{bmatrix}$ |
| $B_d$ | $[0.000620,\; 0.246901]^T$ |
| $K_a = [K_x\; K_i]$ | $[42.515,\; 1.278,\; -16.770]$ |
| Closed-loop poles (z) | $0.8177 \pm 0.1362j,\; 0.998$ |
| Kalman gain $L_c$ | $[0.5328,\; 40.058]^T$ |
| Observer poles (z) | $0.6224 \pm 0.2615j$ |

The slow closed-loop pole at $z = 0.998$ corresponds to a time constant of $-T_s/\ln(0.998) \approx 2.5\ \text{s}$. This matches the effective integral time $T_i^{eff} = K_p^{eff}/K_i^{eff} = 42.5/16.8 \approx 2.5\ \text{s}$, which is why $K_t \approx 0.4\ \text{s}^{-1}$ is the natural scale for back-calculation in this loop.

Closed-loop results (single seeded run; the metrics depend on the plant, limits and noise realization):

| Variant | Overshoot | 2% settling (before load step) | Peak $\lvert\theta - r\rvert$ after load step (rad) | Max $\lvert\xi\rvert$ | RMS error of $\hat\omega$ (rad/s) | Fraction of samples saturated |
| --- | --- | --- | --- | --- | --- | --- |
| (a) Observer fed $v$, no integrator protection | 20.15% | not settled | 0.1343 | 0.8173 | 7.406 | 13.6% |
| (b) Observer fed $u$, no integrator protection | 20.80% | not settled | 0.1335 | 0.8173 | 0.2314 | 14.3% |
| (c) Applied $u$ + conditional integration | 9.48% | 0.630 s | 0.0165 | 0.0269 | 0.2298 | 13.3% |
| (d) Applied $u$ + back-calculation, $K_t = 0.4$ | 10.60% | 0.645 s | 0.0122 | 0.0879 | 0.2302 | 13.4% |

Observations:

- Feeding the observer the requested rather than the applied command inflated the velocity-estimate error from about 0.23 rad/s to about 7.4 rad/s (variants a vs. b).
- An unprotected integrator wound up (max $\lvert\xi\rvert$ near 0.82 compared with about 0.03 when protected) and produced about 20% overshoot and a large post-load deviation.
- Both anti-windup methods gave a similar, much better response. Remaining overshoot is attributable to saturation of the proportional/state-feedback part of the command, which anti-windup on the integrator alone does not remove.

Sweep of the back-calculation gain in the same scenario:

| $K_t$ (1/s) | Overshoot before load step | Peak $\lvert\theta - r\rvert$ after load step (rad) | Max $\lvert\xi\rvert$ |
| --- | --- | --- | --- |
| 0.4 | +10.6% | 0.0122 | 0.088 |
| 1 | −1.5% (reference not reached) | 0.1411 | 0.822 |
| 2 | −10.1% (reference not reached) | 0.3090 | 1.904 |
| 5 | −19.5% (reference not reached) | 0.5857 | 3.731 |
| 20 | −31.5% (reference not reached) | 0.9435 | 6.138 |

A tracking gain much larger than $1/T_i^{eff}$ makes the integrator cancel the saturation caused by the large state-feedback terms. It then holds a large negative value, so the output stays below the reference and recovers slowly. Tune $K_t$ against the loop's effective integral time and validate it by simulation.

---

### Integration with ROS 2 and ros2_control

A state-space controller maps naturally onto the controller structure used by `ros2_control`:

| Aspect | Guidance |
| --- | --- |
| Interfaces | Read position (and velocity, if available) state interfaces; write the effort, voltage or current command interface. Declare them in the controller's interface-configuration methods |
| Lifecycle | Load the matrices and discretize in configuration; reset the estimator from the current measured state in activation to avoid a command bump; zero or hold the command in deactivation |
| Update period | The update callback receives the elapsed period. If the controller manager's update rate differs from the design $T_s$, rediscretize at configuration time from the continuous model and the actual rate, or refuse to start |
| Parameters | Pass matrices as flattened row-major arrays with dimension parameters; validate sizes and finite values at configuration time |
| Real-time safety | Preallocate matrices; exchange references and diagnostics through real-time-safe buffers or publishers; avoid allocation and blocking calls in the update path |
| Cascading | Expose reference interfaces if the controller is chained with an outer loop, and propagate saturation status outward so that the outer integrator does not wind up |

[Unverified] Exact base-class method names, signatures and chaining APIs have changed between ros2_control releases. Confirm them against the documentation for the distribution you deploy.

---

### Validation and Testing Checklist

1. **Model tests.** Verify discretization against a high-resolution numerical integration of the continuous model. Verify controllability and observability numerically.
2. **Offline closed-loop analysis.** Compute eigenvalues of controller and estimator error dynamics; compute loop gain and phase and delay margins for the real (delayed) loop.
3. **Quantization check.** Cast all matrices to the deployed numeric type and recompute eigenvalues.
4. **Simulation with realism.** Include measurement noise, quantization, actuator saturation and rate limits, computation delay, and parameter mismatch of ±10–30% (typical range; adjust to the plant).
5. **Software-in-the-loop equivalence.** Run the deployed code and the reference simulation on the same input log; compare outputs within a tolerance.
6. **Saturation tests.** Command references that force prolonged saturation in both directions; compare variants with and without anti-windup and with the observer fed requested vs. applied commands.
7. **Disturbance tests.** Apply load steps and verify zero steady-state error and bounded transients.
8. **Fault tests.** Drop sensor samples, inject outliers and NaN values, and verify graceful degradation.
9. **Timing tests.** Measure execution time and jitter on the target; test with CPU load; confirm there is no allocation in the loop.
10. **Mode-transition tests.** Enable, disable and switch gain sets while checking command continuity.

---

### Common Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Observer driven by requested rather than applied command | Large estimate errors during saturation; erratic state feedback | Update the model with the saturated (or measured) command |
| Unprotected integrator | Overshoot and slow recovery after saturation | Conditional integration or back-calculation with a scaled $K_t$ |
| $K_t$ far above $1/T_i^{eff}$ | Undershoot, slow convergence, large negative integrator state | Reduce $K_t$; verify by simulation |
| Gains designed in continuous time but sample rate is slow | Reduced margins or instability | Design on the discretized model; check poles in the $z$-plane |
| Forward Euler discretization of fast dynamics | Divergence or oscillation | Use exact ZOH |
| Ignoring computation or sensor delay | Reduced phase margin, oscillation | Augment the model with delay or predict ahead |
| Estimator started from zeros | Start-up transient or command bump | Initialize from the first valid measurement |
| Stability checked only in `double` | Instability or limit cycles after deployment in `float32` or fixed-point | Re-verify with the deployed numeric type |
| Sign error in integral action | Positive feedback runaway | Derive the sign from the augmented model; test with a small step |
| Sample time mismatch with scheduler | Closed-loop response differs from design | Rediscretize from the actual period or reject mismatched rates |

---

**Conclusion**

Implementing a state-space controller means treating the controller, estimator, integrator and actuator limits as one system. Design the gains offline from an exact discrete model. Run only precomputed matrix–vector products in the real-time loop, feed the estimator and the integrator the command that was actually applied, and re-verify stability in the deployed numeric type and at the real sample rate. Simulation with noise, saturation, delay and mismatch, followed by hardware testing, then confirms that the implemented loop behaves as the design predicted.

**Related Topics**

- Linear-quadratic-Gaussian (LQG) control and robustness limits
- Loop transfer recovery and robust state-feedback design
- Extended and unscented Kalman filters for nonlinear robot dynamics
- Gain scheduling and linear parameter-varying control
- Model predictive control with explicit input and state constraints
- Disturbance observers and extended state observers
- Delay compensation and Smith predictors
- Multi-rate and asynchronous sensor fusion
- Fixed-point arithmetic and code generation for embedded control
- Real-time scheduling, WCET analysis and jitter management
- ros2_control controller chaining and real-time-safe messaging
- System identification for obtaining and validating state-space models