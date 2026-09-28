## Extended Kalman Filter


### Overview

The Extended Kalman Filter (EKF) is the most widely deployed nonlinear generalization of the Kalman filter, applying local linearization (via first-order Taylor expansion) to nonlinear process and measurement models so that the standard linear-Kalman-filter machinery can still be applied at each recursive step. It is the workhorse nonlinear estimator across robotics — used extensively in GPS/IMU fusion, visual-inertial odometry, and SLAM back-ends — precisely because most real robotic motion and sensor models (involving orientation, range-bearing geometry, or nonlinear kinematics) violate the linearity assumption of the standard Kalman filter.

### Nonlinear System Model

The EKF assumes a system of the general nonlinear form:

**Process model**: $x_k = f(x_{k-1}, u_k) + w_k, \quad w_k \sim \mathcal{N}(0, Q_k)$

**Measurement model**: $z_k = h(x_k) + v_k, \quad v_k \sim \mathcal{N}(0, R_k)$

where $f(\cdot)$ and $h(\cdot)$ are now general nonlinear functions rather than matrices, but the noise terms retain the same zero-mean Gaussian assumptions as the standard Kalman filter.

**Key Points**

- Because $f$ and $h$ are nonlinear, propagating a Gaussian distribution exactly through them no longer yields a Gaussian in general — the EKF's core approximation is to linearize $f$ and $h$ locally around the current best estimate at each time step, then treat the result *as if* it were the linear Kalman filter case.

### Linearization via Jacobians

At each step, the EKF computes the Jacobian matrices of $f$ and $h$ evaluated at the current estimate:

$$F_k = \left.\frac{\partial f}{\partial x}\right|_{\hat{x}_{k-1}, u_k}, \qquad H_k = \left.\frac{\partial h}{\partial x}\right|_{\hat{x}_k^-}$$

These locally linear approximations are then substituted into the standard Kalman filter covariance equations, while the *nonlinear* functions themselves (not their linearizations) are used to propagate the mean/state estimate.

**Key Points**

- This distinction matters: the **state/mean** is propagated using the true nonlinear $f(\cdot)$ and $h(\cdot)$ (preserving as much model fidelity as possible), while the **covariance** is propagated using the linearized Jacobians $F_k$, $H_k$ (since exact nonlinear covariance propagation is generally intractable in closed form) — this asymmetry is a defining structural feature of the EKF.

### The EKF Recursive Cycle

```mermaid
flowchart LR
    A["Posterior at k-1: x_hat(k-1), P(k-1)"] --> B[Prediction: propagate mean via nonlinear f, compute Jacobian F_k]
    B --> C["Prior at k: x_hat_minus(k), P_minus(k) via linearized covariance propagation"]
    D[Measurement z_k] --> E[Correction: compute innovation via nonlinear h, compute Jacobian H_k]
    C --> E
    E --> F["Posterior at k: x_hat(k), P(k)"]
    F -.next cycle.-> A
```

#### Prediction (Time Update)

$$\hat{x}_k^- = f(\hat{x}_{k-1}, u_k)$$



$$P_k^- = F_k P_{k-1} F_k^T + Q_k$$

#### Correction (Measurement Update)

$$y_k = z_k - h(\hat{x}_k^-)$$



$$S_k = H_k P_k^- H_k^T + R_k$$



$$K_k = P_k^- H_k^T S_k^{-1}$$



$$\hat{x}_k = \hat{x}_k^- + K_k y_k$$



$$P_k = (I - K_k H_k) P_k^-$$

**Key Points**

- These equations are structurally identical to the standard (linear) Kalman filter's correction step, with $F_k$ and $H_k$ now being the *Jacobians evaluated at the current estimate* rather than fixed, globally valid matrices — meaning they must be recomputed at every time step as the estimate changes, unlike the linear KF's constant $F$, $H$.
- The innovation $y_k = z_k - h(\hat{x}_k^-)$ uses the full nonlinear measurement function $h(\cdot)$, not its linearization — only the *covariance propagation* uses the linearized $H_k$.

### Practical Example: EKF for 2D Robot Localization with Range-Bearing Measurements

A common robotics scenario: a mobile robot with state $x = [p_x, p_y, \theta]^T$ (position and heading) observes a known landmark and measures range $r$ and bearing $\phi$ to it — a textbook nonlinear measurement model.

**Nonlinear measurement model**:

$$h(x) = \begin{bmatrix} \sqrt{(l_x - p_x)^2 + (l_y - p_y)^2} \\ \operatorname{atan2}(l_y - p_y,\, l_x - p_x) - \theta \end{bmatrix}$$

where $(l_x, l_y)$ is the known landmark position.

```python
import numpy as np

def range_bearing_measurement(state, landmark):
    px, py, theta = state
    lx, ly = landmark
    dx, dy = lx - px, ly - py
    r = np.sqrt(dx**2 + dy**2)
    bearing = np.arctan2(dy, dx) - theta
    return np.array([r, bearing])

def range_bearing_jacobian(state, landmark):
    px, py, theta = state
    lx, ly = landmark
    dx, dy = lx - px, ly - py
    q = dx**2 + dy**2
    r = np.sqrt(q)
    # H = d h / d [px, py, theta]
    H = np.array([
        [-dx / r,      -dy / r,      0],
        [ dy / q,      -dx / q,     -1]
    ])
    return H
```

**Key Points**

- This range-bearing model is nonlinear in the state due to the square root (range) and `atan2` (bearing) operations — a linear Kalman filter cannot handle it directly, which is precisely the motivating case for the EKF (and this exact model is a standard textbook example in EKF-based localization and SLAM derivations).
- The bearing component of the innovation $y_k$ requires **angle wrapping** (normalizing the difference to the range $[-\pi, \pi]$) before use in the correction step — a common practical pitfall specific to EKFs involving angular measurements, since a naive subtraction can produce a spurious large innovation near the $\pm\pi$ wraparound discontinuity.

### Limitations and Failure Modes

**Key Points**

- **Linearization error**: The first-order Taylor approximation is only accurate in a neighborhood of the linearization point; when the true nonlinear function is highly curved (strongly nonlinear) over the range of the current uncertainty, or when the current state estimate is far from the true state, linearization error can be substantial, biasing the estimate and causing the filter's reported covariance to understate true uncertainty.
- **Filter divergence**: Compounding linearization error over many steps — particularly from a poor initial estimate or during rapid, highly nonlinear maneuvers — can cause the EKF to become overconfident (covariance too small relative to actual error) and progressively diverge from the true state, since an overconfident filter increasingly discounts new measurements that disagree with its (wrong) estimate. This is a well-documented practical failure mode motivating consistency checks (e.g., NIS testing) and covariance inflation/tuning in deployed systems. [Inference: specific divergence conditions are system- and tuning-dependent.]
- **No closed-form optimality guarantee**: Unlike the linear Kalman filter (which is provably the minimum-mean-squared-error linear estimator under its assumptions), the EKF has no general optimality guarantee — it is a heuristic approximation, and its performance depends heavily on how well local linearization approximates the true system behavior for the specific problem at hand.
- **Jacobian derivation burden**: Requiring analytic (or at least numerically differentiable) Jacobians of $f$ and $h$ adds implementation complexity and a source of bugs (incorrect Jacobian derivation is a common practical error), which partly motivates the Unscented Kalman Filter as a derivative-free alternative.

### EKF vs. UKF vs. Particle Filter: Positioning Within the Nonlinear Estimation Landscape

**Key Points**

- The **Unscented Kalman Filter (UKF)** avoids explicit Jacobian computation by propagating a deterministic set of sigma points through the *true* nonlinear functions, generally capturing second-order (and sometimes higher) statistics more accurately than the EKF's first-order linearization, at moderately higher per-step computational cost — often preferred over the EKF when nonlinearity is strong enough that first-order linearization error becomes problematic. [Inference: relative benefit is problem-dependent and not universal.]
- The **particle filter** further generalizes to arbitrary (non-Gaussian, multimodal) belief representations at substantially higher computational cost, typically reserved for problems where the EKF/UKF's fundamental Gaussian-belief assumption is inadequate (e.g., global localization with multiple hypotheses).
- Despite its known limitations, the EKF remains extremely widely deployed in production robotic systems due to its computational efficiency, mature tooling/library support, and adequate performance for many real-world systems where nonlinearity, while present, is not severe enough to cause practically significant linearization error over typical operating conditions. [Inference: "extremely widely deployed" reflects general industry/robotics community practice; specific adoption figures are not verifiable without direct survey data.]

### Related Topics

- The (Linear) Kalman Filter and Its Assumptions
- Unscented Kalman Filter and Sigma-Point Transformation
- Error-State Kalman Filters for Inertial Navigation
- EKF-Based Simultaneous Localization and Mapping (EKF-SLAM)
- Particle Filters for Non-Gaussian and Multimodal Estimation
- Jacobian Computation and Automatic Differentiation for Estimation
- Filter Consistency, NIS Testing, and Divergence Diagnostics