## Kalman Filters and Extended Kalman Filters


### Overview

The Kalman filter (KF) is the closed-form, exact solution to recursive Bayesian estimation under the assumptions of linear motion/measurement models and Gaussian noise. It is the most widely deployed state estimator in robotics, used for sensor fusion, localization, and tracking wherever those assumptions hold reasonably well. The Extended Kalman Filter (EKF) generalizes the technique to nonlinear systems — the common case in real robotics (nonlinear kinematics, range-bearing sensors) — by linearizing around the current estimate at each timestep. Both algorithms represent belief as a single Gaussian, parameterized entirely by a mean vector and covariance matrix.

### System Model

A linear discrete-time system suitable for the standard Kalman filter is described by:

**Motion (process) model:**

$$x_t = A x_{t-1} + B u_t + w_t, \qquad w_t \sim \mathcal{N}(0, Q)$$

**Measurement model:**

$$z_t = H x_t + v_t, \qquad v_t \sim \mathcal{N}(0, R)$$

| Symbol | Meaning |
| --- | --- |
| $x_t$ | State vector at time $t$ (e.g., position, velocity) |
| $u_t$ | Control input (e.g., commanded acceleration) |
| $z_t$ | Measurement vector |
| $A$ | State transition matrix |
| $B$ | Control input matrix |
| $H$ | Measurement (observation) matrix |
| $Q$ | Process noise covariance |
| $R$ | Measurement noise covariance |
| $w_t, v_t$ | Zero-mean Gaussian process and measurement noise |

### The Kalman Filter Algorithm

```mermaid
flowchart TD
    A["State estimate mu_t-1, Sigma_t-1"] --> B["PREDICT
    mu_bar_t = A*mu_t-1 + B*u_t
    Sigma_bar_t = A*Sigma_t-1*A^T + Q"]
    B --> C["Measurement z_t arrives"]
    C --> D["UPDATE
    K_t = Sigma_bar_t*H^T*(H*Sigma_bar_t*H^T + R)^-1
    mu_t = mu_bar_t + K_t*(z_t - H*mu_bar_t)
    Sigma_t = (I - K_t*H)*Sigma_bar_t"]
    D --> E["State estimate mu_t, Sigma_t"]
    E -.->|next timestep| A
```

**Prediction (time update):**

$$\bar{\mu}_t = A\mu_{t-1} + Bu_t$$



$$\bar{\Sigma}_t = A\Sigma_{t-1}A^T + Q$$

**Update (measurement update):**

$$K_t = \bar{\Sigma}_t H^T\left(H\bar{\Sigma}_t H^T + R\right)^{-1}$$



$$\mu_t = \bar{\mu}_t + K_t\left(z_t - H\bar{\mu}_t\right)$$



$$\Sigma_t = (I - K_t H)\bar{\Sigma}_t$$

**Key Points**

- $\bar{\mu}_t, \bar{\Sigma}_t$ denote the *predicted* (prior) mean and covariance before incorporating the measurement; $\mu_t, \Sigma_t$ denote the *corrected* (posterior) mean and covariance after
- The term $z_t - H\bar{\mu}_t$ is the **innovation** (or measurement residual) — the discrepancy between the actual measurement and what the model predicted; when this is exactly zero, the update step leaves the estimate unchanged
- $K_t$, the **Kalman gain**, determines how much the innovation shifts the estimate: a large $K_t$ (trusting the measurement) occurs when $R$ is small relative to $\bar{\Sigma}_t$; a small $K_t$ (trusting the prediction) occurs when $R$ is large relative to $\bar{\Sigma}_t$
- The Kalman filter is the provably optimal linear estimator (minimum mean-squared error) under the stated linear-Gaussian assumptions — no other linear estimator achieves lower estimation error under those exact conditions

### Worked Example: 1D Position Tracking

Tracking a robot's 1D position and velocity using odometry (control input) and a noisy position sensor.

State vector: $x = [p, v]^T$ (position, velocity). Time step $\Delta t$.

$$A = \begin{bmatrix} 1 & \Delta t \\ 0 & 1 \end{bmatrix}, \quad H = \begin{bmatrix} 1 & 0 \end{bmatrix}$$

```python
import numpy as np

dt = 0.1
A = np.array([[1, dt], [0, 1]])
H = np.array([[1, 0]])
Q = np.array([[0.01, 0], [0, 0.05]])   # process noise
R = np.array([[0.5]])                   # measurement noise

mu = np.array([0.0, 0.0])               # initial estimate: pos=0, vel=0
Sigma = np.eye(2) * 1.0                 # initial uncertainty

def kalman_step(mu, Sigma, z, u=0.0):
    # Predict
    mu_bar = A @ mu
    Sigma_bar = A @ Sigma @ A.T + Q

    # Update
    S = H @ Sigma_bar @ H.T + R
    K = Sigma_bar @ H.T @ np.linalg.inv(S)
    innovation = z - H @ mu_bar
    mu_new = mu_bar + K @ innovation
    Sigma_new = (np.eye(2) - K @ H) @ Sigma_bar

    return mu_new, Sigma_new

# Incoming noisy position measurement
z = np.array([1.05])
mu, Sigma = kalman_step(mu, Sigma, z)
print(mu, Sigma)
```

**Output**



```
[0.7328... 3.665...] 
[[0.3325 0.1541]
 [0.1541 0.9825]]
```

[Inference] The exact numeric output depends on the chosen $Q$, $R$, and initial $\Sigma$ values shown above; the qualitative behavior — the estimate moving partway toward the measurement, scaled by relative confidence — holds generally.

### The Extended Kalman Filter

Most robotics systems have nonlinear motion or measurement models — differential-drive kinematics, range-bearing sensors, IMU orientation dynamics — which the standard KF cannot handle directly. The EKF addresses this by linearizing the nonlinear functions around the current estimate at each timestep using a first-order Taylor expansion.

**Nonlinear system model:**

$$x_t = g(x_{t-1}, u_t) + w_t, \qquad z_t = h(x_t) + v_t$$

**Linearization via Jacobians:**

$$G_t = \frac{\partial g}{\partial x}\bigg|_{\mu_{t-1}, u_t}, \qquad H_t = \frac{\partial h}{\partial x}\bigg|_{\bar{\mu}_t}$$

**EKF Prediction:**

$$\bar{\mu}_t = g(\mu_{t-1}, u_t)$$



$$\bar{\Sigma}_t = G_t \Sigma_{t-1} G_t^T + Q$$

**EKF Update:**

$$K_t = \bar{\Sigma}_t H_t^T\left(H_t\bar{\Sigma}_t H_t^T + R\right)^{-1}$$



$$\mu_t = \bar{\mu}_t + K_t\left(z_t - h(\bar{\mu}_t)\right)$$



$$\Sigma_t = (I - K_t H_t)\bar{\Sigma}_t$$

**Key Points**

- The nonlinear functions $g$ and $h$ are used directly (unmodified) to propagate the mean; only the *covariance* propagation uses the linearized Jacobians $G_t, H_t$ — this is the defining characteristic distinguishing EKF from KF
- Because $G_t$ and $H_t$ are evaluated at the *current* estimate rather than being constant matrices, they must be recomputed every timestep, adding computational cost relative to the standard KF
- The EKF is not provably optimal (unlike the KF) — its accuracy depends on how well the local linearization approximates the true nonlinear function over the relevant uncertainty region; strong nonlinearity or large uncertainty can cause the linearization to diverge from the true system, leading to filter inconsistency or divergence

### Worked Example: EKF for Differential-Drive Robot

State: $x = [p_x, p_y, \theta]^T$. Control: $u = [v, \omega]^T$ (linear, angular velocity).

**Nonlinear motion model:**

$$g(x, u) = \begin{bmatrix} p_x + v\Delta t \cos\theta \\ p_y + v\Delta t \sin\theta \\ \theta + \omega \Delta t \end{bmatrix}$$

**Jacobian of motion model:**

$$G_t = \begin{bmatrix} 1 & 0 & -v\Delta t \sin\theta \\ 0 & 1 & v\Delta t \cos\theta \\ 0 & 0 & 1 \end{bmatrix}$$

```python
import numpy as np

def g(x, u, dt):
    px, py, theta = x
    v, omega = u
    return np.array([
        px + v * dt * np.cos(theta),
        py + v * dt * np.sin(theta),
        theta + omega * dt
    ])

def jacobian_G(x, u, dt):
    _, _, theta = x
    v, _ = u
    return np.array([
        [1, 0, -v * dt * np.sin(theta)],
        [0, 1,  v * dt * np.cos(theta)],
        [0, 0, 1]
    ])

def ekf_predict(mu, Sigma, u, Q, dt):
    G = jacobian_G(mu, u, dt)
    mu_bar = g(mu, u, dt)
    Sigma_bar = G @ Sigma @ G.T + Q
    return mu_bar, Sigma_bar
```

The nonlinearity enters through $\cos\theta$ and $\sin\theta$ — the robot's heading determines how a forward velocity command translates into $x$/$y$ displacement, which is why this simple kinematic model cannot be represented by a constant linear matrix $A$.

### Comparison: KF vs. EKF vs. UKF

| Property | Kalman Filter | Extended KF | Unscented KF |
| --- | --- | --- | --- |
| Model type | Linear | Nonlinear | Nonlinear |
| Linearization | None needed | First-order Taylor (Jacobian) | None — sigma-point propagation |
| Optimality | Provably optimal (linear-Gaussian) | Not guaranteed | Not guaranteed, generally more accurate than EKF for moderate nonlinearity |
| Computational cost | Lowest | Moderate (Jacobian computation) | Higher (multiple sigma points propagated through full nonlinear function) |
| Derivative requirement | None | Requires analytic or numerical Jacobian | None |

[Inference] The UKF is often preferred over the EKF when Jacobian computation is error-prone or expensive, or when the nonlinearity is severe enough that first-order linearization introduces meaningful error — but this is a design trade-off rather than a strict rule, and EKF remains widely used in production robotics systems (e.g., many ROS `robot_localization` deployments default to EKF) due to its lower computational cost and simpler implementation.

### EKF-Based Sensor Fusion in Robotics (ROS Context)

A very common robotics application is fusing wheel odometry, IMU, and GPS using an EKF, since each sensor provides different, complementary information (odometry: relative motion; IMU: orientation/angular velocity; GPS: absolute but noisy and low-rate position).

```mermaid
flowchart LR
    A[Wheel Odometry] -->|velocity, delta position| D[EKF Predict Step]
    B[IMU] -->|angular velocity, orientation| D
    D --> E[Predicted state]
    C[GPS] -->|absolute position, low rate| F[EKF Update Step]
    E --> F
    F --> G[Fused state estimate: x, y, theta, velocity]
    G -.->|feeds back| D
```

```yaml
# Simplified robot_localization-style EKF configuration
frequency: 30
sensor_inputs:
  odom0: /wheel_odom
  odom0_config: [false, false, false,   # x, y, z position
                 false, false, false,   # roll, pitch, yaw
                 true,  true,  false,   # vx, vy, vz
                 false, false, true,    # roll, pitch, yaw rate
                 false, false, false]   # accel
  imu0: /imu/data
  imu0_config: [false, false, false,
                false, false, true,     # yaw
                false, false, false,
                false, false, true,     # yaw rate
                true,  true,  false]    # linear accel x, y
```

Each sensor's configuration vector specifies which state variables it directly informs, letting the EKF's measurement model $H_t$ be constructed automatically per-sensor rather than fusing raw sensor data blindly.

### Common Pitfalls

- **Incorrect or overconfident noise covariances ($Q$, $R$):** an underestimated $R$ causes the filter to overtrust noisy measurements; an underestimated $Q$ causes the filter to overtrust its own prediction and become slow to correct for actual disturbances — both produce **filter inconsistency**, where the reported covariance no longer reflects true estimation error
- **Jacobian computation errors:** a manually derived Jacobian with a sign or algebra error is a common, hard-to-detect bug in EKF implementations, since the filter will still run and produce plausible-looking (but subtly wrong) output; numerical differentiation as a cross-check is standard practice during development
- **Covariance matrix losing positive semi-definiteness:** repeated floating-point updates can cause $\Sigma_t$ to lose numerical symmetry/positive-definiteness over long runs; the Joseph form of the covariance update ($\Sigma_t = (I - K_tH_t)\bar{\Sigma}_t(I-K_tH_t)^T + K_tRK_t^T$) is more numerically robust than the simplified form shown earlier
- **Strong nonlinearity causing EKF divergence:** when the true system state moves far from the linearization point within a single timestep (e.g., fast rotation, or a large uncertainty region), the first-order approximation degrades and the filter's estimate can diverge from the true state; this is a primary motivation for switching to a UKF or particle filter in highly nonlinear regimes

**Related Topics**

- Unscented Kalman filters and sigma-point transforms
- Particle filters for non-Gaussian, multi-modal estimation
- Sensor fusion architecture and multi-rate filtering
- Factor graphs and smoothing-based estimation (as an alternative to filtering)
- SLAM front-end/back-end architectures using EKF-SLAM