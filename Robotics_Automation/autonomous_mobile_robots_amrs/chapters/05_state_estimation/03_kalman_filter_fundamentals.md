## Kalman Filter Fundamentals


### Overview

The Kalman filter is a recursive, optimal state estimation algorithm for linear dynamic systems with Gaussian-distributed noise. First introduced by Rudolf Kálmán in 1960, it computes the statistically optimal estimate of a system's hidden state by combining a predictive model of system dynamics with incoming noisy measurements, weighting each according to its relative uncertainty. For Autonomous Mobile Robots (AMRs), the Kalman filter (and its non-linear extensions) forms the mathematical backbone of most localization and sensor fusion systems, providing a principled way to merge information from multiple imperfect sensors into a single, continuously updated pose and velocity estimate.

### Problem Setting

The Kalman filter addresses the following estimation problem: given a system whose true internal state $x$ evolves over time according to some (possibly noisy) dynamics, and given a stream of noisy, indirect measurements $z$ related to that state, estimate the most likely current value of $x$ along with a quantified measure of confidence (uncertainty) in that estimate.

**Key Points**

- The filter maintains both a state estimate (a vector, e.g., position and velocity) and a covariance matrix representing the uncertainty of that estimate.
- It operates recursively: each new estimate depends only on the previous estimate and the newest measurement, not on the full history of past measurements — making it computationally efficient and suitable for real-time onboard AMR processing.
- Under the assumptions of linear dynamics, linear measurement models, and Gaussian noise, the Kalman filter is provably the optimal (minimum mean-squared-error) linear estimator.

### The Two-Step Recursive Cycle

The Kalman filter alternates between two steps at each timestep:

```mermaid
flowchart LR
    A["State Estimate<br/>at time k-1"] --> B["Prediction Step<br/>Apply motion model"]
    B --> C["Predicted State<br/>x_k^-, P_k^-"]
    D["New Sensor<br/>Measurement z_k"] --> E["Update Step<br/>Incorporate measurement"]
    C --> E
    E --> F["Corrected State<br/>x_k, P_k"]
    F -.next iteration.-> A
```

#### 1. Prediction (Time Update)

The filter propagates the previous state estimate forward in time using a known motion/process model, before any new measurement is incorporated:

$$x_k^- = A x_{k-1} + B u_{k-1}$$



$$P_k^- = A P_{k-1} A^T + Q$$

Where:

- $x_k^-$ is the *predicted* (a priori) state estimate
- $A$ is the state transition matrix describing how the state evolves without input
- $B u_{k-1}$ represents the effect of a known control input $u$ (e.g., commanded wheel velocities)
- $P_k^-$ is the predicted (a priori) error covariance
- $Q$ is the process noise covariance, representing uncertainty in the motion model itself

#### 2. Update (Measurement Update / Correction)

When a new measurement $z_k$ arrives, the filter corrects the predicted state by comparing the measurement to what the model expected to observe, weighted by relative confidence:

$$K_k = P_k^- H^T (H P_k^- H^T + R)^{-1}$$



$$x_k = x_k^- + K_k(z_k - H x_k^-)$$



$$P_k = (I - K_k H) P_k^-$$

Where:

- $H$ is the measurement matrix mapping the state space into the measurement space
- $R$ is the measurement noise covariance, representing sensor uncertainty
- $K_k$ is the Kalman gain, which determines how strongly the new measurement corrects the predicted state
- $(z_k - H x_k^-)$ is the innovation (or residual): the difference between the actual measurement and the predicted measurement

### Interpreting the Kalman Gain

**Key Points**

- The Kalman gain $K_k$ dynamically balances trust between the model's prediction and the incoming measurement at every timestep, based purely on their respective uncertainties.
- A large $K_k$ (approaching 1 in a scalar case) means the filter trusts the new measurement heavily and applies most of the correction directly — this occurs when measurement noise $R$ is small relative to prediction uncertainty $P_k^-$.
- A small $K_k$ (approaching 0) means the filter trusts its own prediction and largely ignores the new measurement — this occurs when $R$ is large (noisy sensor) relative to $P_k^-$.
- This adaptive weighting is what makes the Kalman filter powerful for sensor fusion: it automatically down-weights noisier sensors and up-weights more reliable ones, provided their respective noise covariances ($Q$ and $R$) are accurately characterized.

### Worked Example: 1D Position Tracking

Consider a simplified scalar case: estimating a robot's 1D position using only a noisy position sensor (no velocity state, no control input), where the true position is assumed constant between measurements.

- State transition: $A = 1$ (position doesn't change in the model)
- Measurement model: $H = 1$ (sensor measures position directly)
- Process noise: $Q = 0.01$ (small uncertainty in the constant-position assumption)
- Measurement noise: $R = 0.5$ (sensor noise variance)

Starting with initial estimate $x_0 = 0$, $P_0 = 1$, and receiving a first measurement $z_1 = 2.1$:

**Prediction:**

$$x_1^- = 1 \times 0 = 0, \quad P_1^- = 1 \times 1 \times 1 + 0.01 = 1.01$$

**Update:**

$$K_1 = \frac{1.01}{1.01 + 0.5} = 0.669$$



$$x_1 = 0 + 0.669 \times (2.1 - 0) = 1.405$$



$$P_1 = (1 - 0.669) \times 1.01 = 0.334$$

Note how the updated covariance $P_1 = 0.334$ is smaller than the predicted covariance $P_1^- = 1.01$: incorporating the measurement has reduced uncertainty. As this process repeats over subsequent measurements, $P_k$ typically converges toward a steady-state value determined by the ratio of $Q$ to $R$.

### Assumptions and Limitations

**Key Points**

- **Linearity**: the standard Kalman filter requires both the state transition function and the measurement function to be linear (expressible as matrix multiplication). Most real robot motion models (e.g., differential-drive kinematics involving trigonometric functions of heading) are non-linear, which is why AMR applications typically use the Extended Kalman Filter (EKF) or Unscented Kalman Filter (UKF) rather than the vanilla linear Kalman filter.
- **Gaussian noise assumption**: the filter assumes both process and measurement noise are zero-mean and Gaussian-distributed. Non-Gaussian noise (e.g., outliers, multi-modal uncertainty) can degrade filter performance or require alternative approaches such as particle filters.
- **Known noise covariances**: the filter's optimality guarantee depends on $Q$ and $R$ being accurately known; poorly characterized noise covariances (see sensor noise characterization) directly degrade estimation quality even though the filter's mechanics remain mathematically correct.
- **Unimodal state representation**: the filter represents the entire state distribution as a single Gaussian (one mean, one covariance), meaning it cannot represent genuinely ambiguous or multi-hypothesis situations (e.g., "the robot could be in room A or room B") — this is a key motivation for particle filters in global localization problems.

### Extension to Non-Linear Systems: EKF

Since most real robot systems involve non-linear motion or measurement models, the Extended Kalman Filter (EKF) approximates the standard Kalman filter equations by linearizing the non-linear functions $f(x, u)$ and $h(x)$ around the current state estimate at each timestep, using their Jacobian matrices $F$ and $H$ in place of the constant matrices $A$ and $H$ used above:

$$x_k^- = f(x_{k-1}, u_{k-1})$$



$$P_k^- = F P_{k-1} F^T + Q$$

The update step follows the same structural form as the standard Kalman filter, but with $H$ now representing the Jacobian of the (possibly non-linear) measurement function evaluated at the current predicted state. This linearization introduces approximation error that can degrade performance for strongly non-linear systems or large timesteps — a key motivation for the Unscented Kalman Filter (UKF) in cases where linearization error becomes significant.

### Why the Kalman Filter Matters for AMRs

The recursive predict-update structure of the Kalman filter directly underlies:

- **State estimation / localization**: fusing wheel odometry, IMU, and GNSS into a single pose estimate (commonly via EKF, e.g., ROS's `robot_localization` package).
- **SLAM back-ends**: early SLAM formulations (EKF-SLAM) directly extended the Kalman filter's state vector to include both robot pose and landmark positions.
- **Object tracking**: tracking the position and velocity of dynamically moving obstacles detected by LiDAR or camera-based perception, where the Kalman filter's prediction step naturally provides a next-frame position estimate even between detections.

### Common Pitfalls

- **Mis-tuned $Q$ and $R$**: setting $Q$ too small relative to actual process uncertainty makes the filter overconfident in its predictions, causing it to under-react to genuine state changes; setting $R$ too small makes the filter overly sensitive to sensor noise, producing jittery estimates.
- **Incorrect Jacobian computation (in EKF)**: an error in the analytically derived Jacobian matrices $F$ or $H$ is a common and subtle implementation bug that can cause filter divergence without an obvious symptom pointing directly to the root cause.
- **Neglecting cross-correlations**: treating multiple state dimensions (e.g., $x$ position and heading) as independent when they are in fact correlated (as established in dead-reckoning error propagation) leads to an inconsistent, overconfident covariance estimate.
- **Filter initialization**: starting with a poorly chosen initial covariance $P_0$ (either far too small or far too large relative to actual initial uncertainty) can cause slow convergence or transient instability in early filter operation.
- [Inference] The severity of these pitfalls in a given deployment depends on the specific system dynamics and operating conditions, so validation against ground truth is generally recommended before relying on filter output for safety-critical navigation decisions.

**Related Topics**

- Extended Kalman Filter (EKF) and Unscented Kalman Filter (UKF)
- Particle filters and Monte Carlo Localization (MCL)
- Sensor fusion principles
- Sensor noise characterization
- EKF-SLAM and factor graph-based SLAM
- Odometry-based pose estimation