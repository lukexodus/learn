## The Kalman Filter


### Overview

The Kalman filter is an optimal recursive estimator for linear dynamic systems with Gaussian noise, producing a minimum-mean-squared-error estimate of a system's state by alternating between predicting the state forward via a motion/process model and correcting that prediction using noisy observations. It is the single most widely used state-estimation algorithm in robotics, underlying applications ranging from simple sensor smoothing to full inertial navigation and SLAM back-ends. As established in the general Bayesian estimation framework, the Kalman filter is the closed-form Gaussian solution to the recursive Bayes filter under linear-Gaussian assumptions.

### System Model

The Kalman filter assumes a discrete-time linear system:

**Process (motion) model**:

$$x_k = F_k x_{k-1} + B_k u_k + w_k, \quad w_k \sim \mathcal{N}(0, Q_k)$$

**Measurement model**:

$$z_k = H_k x_k + v_k, \quad v_k \sim \mathcal{N}(0, R_k)$$

**Terminology**

- $x_k$ — state vector at time $k$ (e.g., position, velocity)
- $F_k$ — state transition matrix, modeling how the state evolves absent control input/noise
- $B_k u_k$ — control input term (e.g., commanded acceleration), optional
- $w_k$ — process noise, Gaussian with covariance $Q_k$, representing unmodeled dynamics/disturbances
- $H_k$ — measurement matrix, mapping state space to observation space
- $v_k$ — measurement noise, Gaussian with covariance $R_k$, representing sensor imprecision

**Key Points**

- Both noise terms are assumed zero-mean, white (uncorrelated across time), and Gaussian — deviations from these assumptions (biased noise, non-Gaussian outliers, time-correlated noise) degrade the filter's optimality guarantee, though the filter often remains a reasonably effective approximate estimator in mildly violated cases. [Inference: degree of degradation is problem-specific.]
- $Q_k$ and $R_k$ are design/tuning parameters representing trust in the process model versus trust in the sensor; their relative magnitudes directly determine how the filter balances prediction against measurement in the correction step.

### The Two-Step Recursive Cycle

```mermaid
flowchart LR
    A["Posterior at k-1: x_hat(k-1), P(k-1)"] --> B[Prediction Step]
    B --> C["Prior at k: x_hat_minus(k), P_minus(k)"]
    D[Measurement z_k] --> E[Correction Step]
    C --> E
    E --> F["Posterior at k: x_hat(k), P(k)"]
    F -.next cycle.-> A
```

#### Prediction (Time Update)

$$\hat{x}_k^- = F_k \hat{x}_{k-1} + B_k u_k$$



$$P_k^- = F_k P_{k-1} F_k^T + Q_k$$

**Key Points**

- $\hat{x}_k^-$ is the *a priori* (predicted, pre-measurement) state estimate; $P_k^-$ is the corresponding *a priori* error covariance.
- The covariance prediction shows that uncertainty always *grows* during prediction (absent negative process noise, which is disallowed since $Q_k$ is positive semi-definite) — this reflects the intuitive fact that projecting a belief forward in time without new information can only maintain or increase uncertainty, never reduce it.

#### Correction (Measurement Update)

**Innovation (residual)**:

$$y_k = z_k - H_k \hat{x}_k^-$$

**Innovation covariance**:

$$S_k = H_k P_k^- H_k^T + R_k$$

**Kalman gain**:

$$K_k = P_k^- H_k^T S_k^{-1}$$

**State update**:

$$\hat{x}_k = \hat{x}_k^- + K_k y_k$$

**Covariance update**:

$$P_k = (I - K_k H_k) P_k^-$$

**Key Points**

- The **innovation** $y_k$ is the discrepancy between the actual measurement and what the model predicted the measurement would be — it represents the new information content of the measurement, and is a key diagnostic signal (large or statistically inconsistent innovations, checked against $S_k$, often indicate sensor faults or filter mistuning).
- The **Kalman gain** $K_k$ determines how much the state estimate is corrected per unit of innovation; it is automatically computed each step from the current uncertainty and noise covariances, and is precisely the inverse-variance weighting factor from the general redundant-sensor-fusion result, generalized to vector/matrix form.
- When $R_k$ is large relative to $P_k^-$ (sensor is noisy/untrusted relative to the current prediction confidence), $K_k$ approaches zero and the filter relies mostly on the prediction; when $R_k$ is small relative to $P_k^-$ (sensor is trusted, prediction is uncertain), $K_k$ approaches a value that weights the measurement heavily — the filter continuously and optimally arbitrates between prediction and measurement based on their relative current uncertainties.
- The covariance always *decreases* (or stays the same) during correction, since incorporating a measurement can only reduce or maintain uncertainty, never increase it (under the model's assumptions) — this complements the prediction step's uncertainty growth, together producing the characteristic "grow during prediction, shrink during correction" sawtooth pattern in $P_k$ over time for a filter in steady operation.

### Practical Example: 1D Constant-Velocity Position Tracking

```python
import numpy as np

class KalmanFilter1D:
    def __init__(self, dt, process_var, meas_var):
        self.dt = dt
        # State: [position, velocity]
        self.x = np.array([[0.0], [0.0]])
        self.P = np.eye(2) * 1.0  # initial uncertainty

        self.F = np.array([[1, dt],
                            [0, 1]])
        self.H = np.array([[1, 0]])  # only position is measured
        self.Q = process_var * np.array([[dt**4/4, dt**3/2],
                                          [dt**3/2, dt**2]])
        self.R = np.array([[meas_var]])

    def predict(self):
        self.x = self.F @ self.x
        self.P = self.F @ self.P @ self.F.T + self.Q
        return self.x

    def update(self, z):
        y = z - self.H @ self.x                        # innovation
        S = self.H @ self.P @ self.H.T + self.R          # innovation covariance
        K = self.P @ self.H.T @ np.linalg.inv(S)         # Kalman gain
        self.x = self.x + K @ y
        I = np.eye(self.P.shape[0])
        self.P = (I - K @ self.H) @ self.P
        return self.x

# Usage:
# kf = KalmanFilter1D(dt=0.1, process_var=0.01, meas_var=0.5)
# for measurement in position_readings:
#     kf.predict()
#     kf.update(np.array([[measurement]]))
```

**Key Points**

- The specific structure of `Q` here (derived from a constant-velocity model driven by piecewise-constant acceleration noise) is a standard textbook form; the correct $Q$ construction depends on the assumed noise-driving process and should match the actual system dynamics being modeled, not be treated as a universal template.
- Setting `process_var` too low relative to actual model mismatch causes the filter to over-trust its prediction and respond sluggishly to real state changes; setting it too high causes the filter to track measurement noise excessively — tuning $Q$ and $R$ (relative to each other) is the primary practical calibration task in deploying a Kalman filter.

### Extending Beyond Linear Systems

**Key Points**

- The (linear) Kalman filter requires $F_k$ and $H_k$ to be linear (matrix) functions of the state; most real robotic systems (e.g., nonlinear motion models involving orientation, or range-bearing sensor models) violate this assumption, motivating nonlinear extensions.
- The **Extended Kalman Filter (EKF)** linearizes nonlinear process/measurement functions $f(\cdot)$, $h(\cdot)$ via first-order Taylor expansion (Jacobians) around the current estimate at each step, then applies the standard linear Kalman equations using these local linearizations — the most widely deployed nonlinear variant in robotics (e.g., in many GPS/IMU fusion and visual-inertial odometry implementations) due to its relative simplicity and computational efficiency, despite linearization error that can degrade performance under strong nonlinearity or poor initial estimates.
- The **Unscented Kalman Filter (UKF)** avoids explicit Jacobian computation by propagating a deterministically chosen set of sigma points through the true nonlinear functions and reconstructing the mean/covariance from the transformed points, generally offering improved accuracy over the EKF for systems with significant nonlinearity, at moderately higher computational cost. [Inference: relative accuracy advantage is problem-dependent and not universal across all nonlinear system types.]
- The **Error-State Kalman Filter (ESKF)**, common in modern inertial navigation and visual-inertial odometry systems, estimates a small perturbation ("error state") around a separately propagated nominal state (often maintained via direct nonlinear integration), which keeps the estimated quantity closer to the small-perturbation regime where linearization is most accurate — a design pattern particularly favored for orientation estimation, where naive linearization of full quaternion/rotation states is more error-prone. [Unverified: specific ESKF formulations vary across implementations and literature; consult the specific reference framework being used before implementation.]

### Consistency and Divergence

**Key Points**

- A well-tuned Kalman filter is **consistent**: its reported covariance $P_k$ accurately reflects its true estimation error statistics — checkable in practice via the **Normalized Innovation Squared (NIS)** test, comparing $y_k^T S_k^{-1} y_k$ against a chi-squared distribution with degrees of freedom equal to the measurement dimension.
- **Filter divergence** occurs when the filter's estimate and reported covariance become inconsistent with reality — often caused by an inaccurate process model, incorrect/underestimated $Q$ or $R$, or accumulated linearization error (in EKF) — leading the filter to become overconfident and increasingly ignore genuinely informative measurements. Mitigation strategies include covariance inflation, adaptive noise estimation, and outlier rejection (e.g., innovation gating), the specific choice of which is implementation- and application-dependent. [Inference]

### Related Topics

- Bayesian Estimation Fundamentals and the Recursive Bayes Filter
- Extended and Unscented Kalman Filters for Nonlinear Systems
- Error-State Kalman Filters for Inertial Navigation
- Particle Filters for Non-Gaussian State Estimation
- Sensor Fusion Architectures for GPS/IMU Integration
- Observability and Consistency Analysis in State Estimators
- Graph-Based SLAM as an Alternative to Filtering Approaches