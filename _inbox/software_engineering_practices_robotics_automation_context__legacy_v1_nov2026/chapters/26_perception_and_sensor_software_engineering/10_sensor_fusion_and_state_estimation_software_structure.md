## Sensor Fusion and State Estimation Software Structure


Sensor fusion combines measurements from heterogeneous sensors (IMUs, wheel encoders, GNSS, LiDAR, cameras, radar) into a single estimate of a robot's state: pose, velocity, biases, and the uncertainty of each. State estimation is the mathematical core (Bayesian filtering or smoothing). The software structure is everything around that core: sensor adapters, timing, buffering, frame management, numerical safeguards, health monitoring, threading, and testing. Most real-world failures of fusion systems come from the software structure (timestamps, frames, queues, covariance handling) rather than from the filter equations.

**Key Points**

- A fusion system is a pipeline: sensor drivers, preprocessing, time synchronization and buffering, an estimator core (predict, gate, update), and outputs with diagnostics.
- The estimator core should be separated from sensor-specific code through well-defined interfaces (process model, measurement model, estimator).
- Time is a first-class concern: use measurement timestamps rather than arrival times, and handle out-of-order and delayed data explicitly.
- Covariances are part of the data contract. Wrong covariances produce overconfident or sluggish fusion even when the filter code is correct.
- Numerical hygiene (symmetric positive semi-definite covariances, manifold-aware rotations, angle wrapping) is mandatory for long-running systems.
- Outlier gating, health monitoring, and defined degraded modes separate a demo from a deployable system.
- Verify consistency statistically (NEES/NIS) and with replayed recorded data, not only with visual inspection.
- Behavior of specific libraries and parameter names varies by version. Always check the documentation of the version you deploy.

---

### Foundations of State Estimation

#### Problem Formulation

A robot has a hidden state $x_k$ (for example position, orientation, velocity, and sensor biases) that evolves in time and is observed only through noisy sensors.

Process (motion) model:

$$x_k = f(x_{k-1}, u_k) + w_k, \qquad w_k \sim \mathcal{N}(0, Q_k)$$

Measurement model:

$$z_k = h(x_k) + v_k, \qquad v_k \sim \mathcal{N}(0, R_k)$$

Here $u_k$ is a control or high-rate input (often IMU data), $Q_k$ is the process noise covariance, and $R_k$ is the measurement noise covariance.

#### Recursive Bayesian Filtering

The filter maintains a belief over the state and alternates two steps.

**Predict** (propagate through the process model):

$$\hat{x}_{k|k-1} = f(\hat{x}_{k-1|k-1}, u_k)$$



$$P_{k|k-1} = F_k P_{k-1|k-1} F_k^\top + Q_k, \qquad F_k = \left.\frac{\partial f}{\partial x}\right|_{\hat{x}_{k-1|k-1}}$$

**Update** (correct with a measurement):

$$y_k = z_k - h(\hat{x}_{k|k-1}), \qquad S_k = H_k P_{k|k-1} H_k^\top + R_k$$



$$K_k = P_{k|k-1} H_k^\top S_k^{-1}$$



$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k y_k$$



$$P_{k|k} = (I - K_k H_k) P_{k|k-1} (I - K_k H_k)^\top + K_k R_k K_k^\top$$

The last line is the Joseph form, which keeps $P$ symmetric and positive semi-definite far better than the short form $(I-KH)P$ under finite-precision arithmetic. Here $y_k$ is the **innovation** (residual) and $S_k$ is the **innovation covariance**. Both are central to gating and diagnostics.

#### Smoothing and Optimization Formulation

Instead of marginalizing past states, a factor-graph (smoothing) estimator solves a maximum a posteriori problem over a window or history of states $X$:

$$X^* = \arg\min_X \sum_i \left\| h_i(X_i) - z_i \right\|^2_{\Sigma_i}$$

Each sensor measurement becomes a *factor* (a residual weighted by its covariance $\Sigma_i$). Smoothers can relinearize past states, which gives better accuracy under strong nonlinearity or delayed loop closures, at higher computational and architectural cost.

#### Fusing Independent Estimates

If two estimates of the same quantity, $(\hat{x}_1, P_1)$ and $(\hat{x}_2, P_2)$, are *independent*, the information-form fusion is:

$$P^{-1} = P_1^{-1} + P_2^{-1}, \qquad P^{-1}\hat{x} = P_1^{-1}\hat{x}_1 + P_2^{-1}\hat{x}_2$$

If the cross-correlation is unknown (a common situation when fusing the outputs of other filters), this formula becomes overconfident. Covariance Intersection is a conservative alternative:

$$P^{-1} = \omega P_1^{-1} + (1-\omega) P_2^{-1}, \qquad \omega \in [0,1]$$



---

### Estimator Families and Selection

| Estimator | Idea | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Complementary filter | Frequency-domain blending (e.g., gyro high-pass plus accelerometer low-pass) | Trivial, cheap, robust | No covariance, no principled multi-sensor fusion | Attitude on microcontrollers |
| Kalman Filter (KF) | Optimal for linear-Gaussian systems | Cheap, well understood | Requires linear models | Linear tracking, 1D/2D fusion |
| Extended Kalman Filter (EKF) | Linearizes $f$ and $h$ via Jacobians | Widely used, efficient | Linearization error, Jacobian derivation effort | Wheel/IMU/GNSS localization |
| Error-State KF (ESKF) | Filters a small error around a nominal state | Good handling of rotations, small-angle linearization is accurate | More bookkeeping (injection and reset) | IMU-driven inertial navigation |
| Unscented KF (UKF) | Propagates sigma points, no Jacobians | Better under strong nonlinearity | Higher cost, tuning parameters | Strongly nonlinear models |
| Iterated EKF (IEKF) | Relinearizes the update step | Better accuracy for strongly nonlinear measurements | More computation per update | LiDAR-inertial odometry |
| MSCKF | Keeps a sliding window of poses, marginalizes landmarks | Efficient visual-inertial odometry | Complex implementation | Visual-inertial navigation |
| Particle filter | Samples the belief | Handles multimodal beliefs | Cost grows with state dimension | Global localization, kidnapped robot |
| Factor graph / smoother | Nonlinear least squares over states | Highest accuracy, flexible factors | Heavier compute, incremental solvers add complexity | SLAM, offline or fixed-lag fusion |

**Selection heuristics:**

- Start with an EKF or ESKF for fixed-structure localization with IMU, odometry, and GNSS.
- Use a factor graph when loop closures, delayed absolute measurements, or sensor calibration states must be re-optimized.
- Use particle filters when the belief is genuinely multimodal.
- Prefer the simplest estimator whose consistency you can verify.

---

### Fusion Topologies

| Topology | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Centralized (single filter) | All raw or preprocessed measurements feed one estimator | Statistically optimal, no correlation issues | Single point of failure, tightly coupled code |
| Loosely coupled | Sensor-level subsystems (e.g., GNSS receiver, visual odometry) output pose/velocity, which the filter fuses | Modular, reusable black boxes | Hidden correlations, information loss, upstream covariance often unreliable |
| Tightly coupled | Raw observations (pseudoranges, feature tracks, point-to-plane residuals) enter the estimator directly | Better accuracy and robustness with few observations | Complex, sensor-specific models |
| Cascaded / hierarchical | Output of one estimator feeds another | Layered responsibilities | Double-counting of information, correlated errors |
| Decentralized / federated | Local filters plus a master fusion node | Fault isolation | Needs Covariance Intersection or careful bookkeeping |
| Dual-estimator (odom and map) | A smooth, continuous local estimator and a globally corrected estimator | Continuous control input plus global consistency | Must publish the correction as a frame transform |

A widely used robotics pattern combines a locally smooth filter (IMU plus wheel odometry, no jumps) with a global correction. The global estimator's result is published as the transform between the `map` and `odom` frames, so controllers consume the continuous local estimate without discontinuities.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 420" width="100%" role="img">
<title>Sensor Fusion Pipeline Architecture (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="420" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Sensor Fusion Pipeline Architecture (svg_diagram)</text>
<rect x="20" y="70" width="150" height="45" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="95" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">IMU</text>
<rect x="20" y="130" width="150" height="45" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="95" y="158" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Wheel Encoders</text>
<rect x="20" y="190" width="150" height="45" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="95" y="218" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">GNSS</text>
<rect x="20" y="250" width="150" height="45" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="95" y="278" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">LiDAR / Camera</text>
<line x1="170" y1="92" x2="198" y2="92" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="170" y1="152" x2="198" y2="152" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="170" y1="212" x2="198" y2="212" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="170" y1="272" x2="198" y2="272" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="200" y="60" width="160" height="245" rx="8" fill="#fff4e5" stroke="#333333" />
<text x="280" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Drivers &amp;</text>
<text x="280" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Preprocessing</text>
<text x="280" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">validate / reject NaN</text>
<text x="280" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">convert units</text>
<text x="280" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">stamp (sensor time)</text>
<text x="280" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">transform to frame</text>
<text x="280" y="227" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">build covariance R</text>
<line x1="360" y1="182" x2="388" y2="182" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="390" y="60" width="160" height="245" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="470" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Time Sync &amp;</text>
<text x="470" y="102" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Reorder Buffer</text>
<text x="470" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">per-sensor queues</text>
<text x="470" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">jitter window</text>
<text x="470" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">sort by timestamp</text>
<text x="470" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">drop stale data</text>
<line x1="550" y1="182" x2="578" y2="182" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="580" y="60" width="200" height="245" rx="8" fill="#fde7e9" stroke="#333333" />
<text x="680" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Estimator Core</text>
<text x="680" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">1. Predict (process model)</text>
<text x="680" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2. Innovation gating</text>
<text x="680" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">3. Update (EKF/UKF/graph)</text>
<text x="680" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">4. State + covariance</text>
<text x="680" y="216" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">history (rewind/replay)</text>
<line x1="780" y1="182" x2="808" y2="182" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="810" y="60" width="170" height="245" rx="8" fill="#f3e8fd" stroke="#333333" />
<text x="895" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Outputs</text>
<text x="895" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Odometry + covariance</text>
<text x="895" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TF (odom to base)</text>
<text x="895" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">State at query time</text>
<text x="895" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Status flags</text>
<rect x="200" y="335" width="780" height="50" rx="8" fill="#f1f3f4" stroke="#333333" stroke-dasharray="6,4" />
<text x="590" y="357" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Diagnostics &amp; Health Monitor</text>
<text x="590" y="375" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">NIS per sensor, rejection counts, sensor timeouts, latency, covariance bounds</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Should Not |
| --- | --- | --- |
| Drivers / adapters | Convert vendor or middleware messages to a canonical `Measurement` (units, frame ID, timestamp, covariance) | Contain filter logic |
| Preprocessing | Validation, bias or scale correction, downsampling, deskewing, feature extraction | Silently fix wrong covariances |
| Time sync and buffering | Ordering, jitter absorption, staleness checks | Use arrival time as measurement time |
| Estimator core | Predict, gate, update, state history | Know about ROS messages or sensor vendors |
| Output layer | Publish state, TF, covariance, status; forward-predict to query times | Mutate estimator state |
| Supervision | Detect degraded or faulted conditions, trigger resets | Be bypassed by the estimator on error |

#### Design Patterns Used

| Pattern | Where |
| --- | --- |
| Adapter | Raw sensor message to canonical `Measurement` |
| Strategy | Interchangeable `MeasurementModel` and `ProcessModel` implementations |
| Registry / Factory | Create sensor models from configuration |
| Pipeline | Driver, preprocessing, buffer, estimator, output |
| State machine | Estimator lifecycle (initializing, nominal, degraded, faulted) |
| Command log / event sourcing | Measurement log for rewind and replay |
| Observer / publish-subscribe | Distribute estimates to consumers |

---

### Core Abstractions and Interfaces

The following C++ sketch (Eigen-based) separates the estimator from sensor-specific code. It is an illustrative design, not a library API.

```cpp
#pragma once
#include <Eigen/Dense>
#include <string>

namespace fusion {

using Time = double;  // seconds on a common, synchronized clock

struct State {
  Time stamp{0.0};
  Eigen::VectorXd x;   // mean
  Eigen::MatrixXd P;   // covariance
};

// Canonical measurement produced by sensor adapters.
struct Measurement {
  std::string sensor_id;   // key into the measurement-model registry
  Time stamp{0.0};         // time of validity of the measurement
  Eigen::VectorXd z;       // measurement vector
  Eigen::MatrixXd R;       // measurement covariance (same frame/units as z)
};

// Maps a state to the predicted measurement and provides its Jacobian.
class MeasurementModel {
 public:
  virtual ~MeasurementModel() = default;
  virtual int dim() const = 0;
  virtual Eigen::VectorXd h(const Eigen::VectorXd& x) const = 0;
  virtual Eigen::MatrixXd jacobian(const Eigen::VectorXd& x) const = 0;
  // Override for angular components (wrap to [-pi, pi]) or manifold residuals.
  virtual Eigen::VectorXd residual(const Eigen::VectorXd& z,
                                   const Eigen::VectorXd& zhat) const {
    return z - zhat;
  }
};

struct UpdateResult {
  bool accepted;
  double mahalanobis_sq;  // d^2 = y^T S^-1 y, for gating and NIS diagnostics
};

class Estimator {
 public:
  virtual ~Estimator() = default;
  virtual void initialize(const State& s0) = 0;
  virtual void predictTo(Time t) = 0;   // uses internally stored process inputs
  virtual UpdateResult update(const Measurement& m,
                              const MeasurementModel& model) = 0;
  virtual const State& state() const = 0;
  virtual void restore(const State& s) = 0;  // for rewind/replay
};

}  // namespace fusion
```

**Example: a sensor model plugin (GNSS position in a local ENU frame)**

```cpp
class GnssPositionModel : public fusion::MeasurementModel {
 public:
  // State layout assumed: [px, py, pz, vx, vy, vz, ...]
  int dim() const override { return 3; }

  Eigen::VectorXd h(const Eigen::VectorXd& x) const override {
    return x.head<3>();
  }

  Eigen::MatrixXd jacobian(const Eigen::VectorXd& x) const override {
    Eigen::MatrixXd H = Eigen::MatrixXd::Zero(3, x.size());
    H.leftCols<3>().setIdentity();
    return H;
  }
};
```

Models are stored in a registry keyed by `sensor_id` and populated from configuration. Adding a sensor then requires only a new model class and a configuration entry, with no change to the estimator.

---

### Measurement Lifecycle

```mermaid
flowchart TD
    A["Measurement arrives (sensor_id, stamp, z, R)"] --> B{"Valid? finite values, known frame, R is PSD"}
    B -- no --> X1["Drop and increment diagnostics counter"]
    B -- yes --> C{"Stamp older than history horizon?"}
    C -- yes --> X2["Drop as stale"]
    C -- no --> D{"Stamp older than filter time?"}
    D -- yes --> E["Rewind to snapshot before stamp"]
    D -- no --> F["Predict to stamp"]
    E --> F2["Insert into sorted measurement log"]
    F2 --> F
    F --> G["Compute innovation y and covariance S"]
    G --> H{"Mahalanobis d2 below chi-square threshold?"}
    H -- no --> X3["Reject as outlier, record d2"]
    H -- yes --> I["Kalman update (Joseph form)"]
    I --> J["Store snapshot, replay later measurements if rewound"]
    J --> K["Publish state and covariance"]
```

---

### Time Management

Timing errors are among the most common and most damaging fusion faults. A 20 ms timestamp error on a robot moving at 2 m/s equals 4 cm of position error before any filtering.

#### Timestamp Rules

- Always stamp data with the time of **measurement validity** (sensor time), never with the time the message was received.
- Use a monotonic clock for scheduling and a synchronized wall or sensor clock for stamping. Mixing them silently is a common bug.
- Where hardware allows, use hardware triggering or PTP/chrony synchronization between computers and sensors.
- Estimate and store a per-sensor time offset (software-calibrated) when hardware synchronization is unavailable.
- In simulation or replay, use simulated time everywhere. Never call the wall clock inside estimator code.

#### Categories of Timing Problems

| Problem | Symptom | Handling |
| --- | --- | --- |
| Latency (constant delay) | Consistent lag in corrections | Stamp at acquisition, or apply a calibrated offset |
| Jitter | Randomly delayed delivery | Reorder buffer with a small time window |
| Out-of-order arrival | Measurement older than filter time | Rewind and replay, or discard beyond a horizon |
| Clock drift | Slowly growing offset | Periodic offset estimation or clock synchronization |
| Duplicate or stuck timestamps | Zero-dt predictions, frozen data | Validate monotonicity, flag stuck sensors |
| Rate mismatch | High-rate IMU and low-rate GNSS | Predict at IMU rate, update asynchronously |

#### Strategies for Late Measurements

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Discard | Ignore measurements older than the filter time | Simple, loses information |
| Reorder buffer | Hold data for a fixed delay and process in timestamp order | Adds constant output latency |
| Retrodiction (rewind and replay) | Restore the snapshot before the measurement's time, apply it, then replay later data | Accurate, costs memory and CPU proportional to the delay |
| Fixed-lag smoother | Keep a window of states in a factor graph | Highest accuracy, higher complexity |
| Stochastic cloning | Keep a clone of the state at a past time | Used in specific filters (e.g., delayed vision updates) |

#### Example: Rewind and Replay

```cpp
#include <map>
#include <memory>
#include <unordered_map>
#include <vector>
#include <cstdint>

namespace fusion {

struct Key {
  Time t;
  uint64_t seq;  // disambiguates equal timestamps
  bool operator<(const Key& o) const {
    return t < o.t || (t == o.t && seq < o.seq);
  }
};

class ReplayingFilter {
 public:
  ReplayingFilter(std::unique_ptr<Estimator> est,
                  std::unordered_map<std::string, std::unique_ptr<MeasurementModel>> models,
                  double horizon_s)
      : est_(std::move(est)), models_(std::move(models)), horizon_(horizon_s) {}

  void process(Measurement m) {
    const Key key{m.stamp, next_seq_++};

    // Too old: older than everything we can still rewind to.
    if (!log_.empty() && key.t < log_.begin()->first.t - horizon_) {
      ++dropped_stale_;
      return;
    }

    // Fast path: in-order measurement.
    if (log_.empty() || key.t >= log_.rbegin()->first.t) {
      applyAndRecord(key, std::move(m));
      return;
    }

    // Late measurement: rewind to the state just before the first later entry.
    auto first_later = log_.upper_bound(key);
    const State rewind_state = snapshots_.at(first_later->first);

    std::vector<std::pair<Key, Measurement>> replay(first_later, log_.end());
    for (const auto& p : replay) snapshots_.erase(p.first);
    log_.erase(first_later, log_.end());

    est_->restore(rewind_state);
    applyAndRecord(key, std::move(m));                 // insert the late measurement
    for (auto& p : replay) applyAndRecord(p.first, std::move(p.second));  // replay the rest
  }

  const State& state() const { return est_->state(); }

 private:
  void applyAndRecord(const Key& key, Measurement m) {
    snapshots_[key] = est_->state();   // state *before* this measurement
    est_->predictTo(m.stamp);
    est_->update(m, *models_.at(m.sensor_id));
    log_.emplace(key, std::move(m));
    prune(key.t - horizon_);
  }

  void prune(Time cutoff) {
    while (!log_.empty() && log_.begin()->first.t < cutoff) {
      snapshots_.erase(log_.begin()->first);
      log_.erase(log_.begin());
    }
  }

  std::unique_ptr<Estimator> est_;
  std::unordered_map<std::string, std::unique_ptr<MeasurementModel>> models_;
  std::map<Key, Measurement> log_;
  std::map<Key, State> snapshots_;
  double horizon_;
  uint64_t next_seq_{0};
  uint64_t dropped_stale_{0};
};

}  // namespace fusion
```

**Design notes for this approach:**

- High-rate process inputs (IMU samples used in `predictTo`) must also be logged with timestamps so the replay reproduces the same prediction. Treat them as log entries of a "prediction input" type.
- Replay cost scales with the number of measurements inside the delay window. Bound the horizon to keep the worst-case CPU time predictable.
- A correct implementation is *order-invariant*: processing the same set of measurements in any arrival order within the horizon should yield the same final state (up to floating-point tolerance). This is an excellent unit test.

#### Latency Compensation on Output

Controllers need the state *now*, but the filter state is valid at the time of the latest processed measurement. Provide an output interface that forward-predicts to a requested time using the latest state and the most recent high-rate input (for example, IMU integration). Keep this prediction out of the filter's internal state so that speculative extrapolation never contaminates the estimate.

---

### Coordinate Frames and Extrinsics

Every measurement is expressed in a sensor frame, while the state lives in a body or world frame. Frame handling errors (wrong sign, wrong axis convention, swapped transform direction) produce fusion results that look plausible but drift or diverge.

#### Frame Conventions

| Frame | Meaning | Property |
| --- | --- | --- |
| `map` | Globally consistent world frame | Can jump when global corrections arrive |
| `odom` | Locally smooth world frame | Continuous, drifts over time |
| `base_link` | Rigidly attached to the robot body | Moves with the robot |
| Sensor frames | `imu_link`, `lidar_link`, `camera_link`, ... | Fixed relative to `base_link` via extrinsics |

The commonly used convention (ROS REP-103/REP-105) is body axes x forward, y left, z up, with the transform chain `map → odom → base_link`. GNSS-based world frames are typically ENU (East-North-Up) for local planar work. Verify the convention of every external library, since some use NED or camera-optical axes.

#### Rules

1. Define a single canonical frame for the estimator state and convert all measurements into it in the adapter layer.
2. Transform covariances along with values. For a linear transform $z' = A z$, the covariance becomes $R' = A R A^\top$. For rigid transforms with rotation $R_{ab}$: $\Sigma_b = R_{ab}\,\Sigma_a\,R_{ab}^\top$.
3. Treat sensor extrinsics (position and orientation of each sensor relative to the body) as versioned configuration. Optionally estimate them online as part of the state.
4. Account for **lever arms**: a sensor not located at the body origin measures velocity/position affected by body rotation, so $v_{sensor} = v_{body} + \omega \times r$.
5. Query transforms at the *measurement timestamp*, not at the current time.
6. Never accept silent frame mismatches. Reject or flag measurements whose declared frame is unknown.

---

### State Representation and Manifolds

#### State Vector Design

A typical 3D inertial-aided state:

$$x = \left[\, p,\; v,\; q,\; b_a,\; b_g \,\right]$$

where $p$ is position, $v$ is velocity, $q$ is the orientation quaternion (or rotation matrix), and $b_a$, $b_g$ are accelerometer and gyroscope biases. Common extensions include gravity direction, sensor extrinsics, and time offsets.

Practical rules:

- Include only states that are observable from the available sensors. Unobservable states with weak priors drift or destabilize the covariance.
- Keep the state layout in one header or schema with named index constants, not magic numbers scattered across the code.
- Planar robots (ground vehicles) can use $[x, y, \theta, v, \omega]$ with a reduced model, which is more robust than a 15-state 3D filter forced into planar motion.

#### Rotations Are Not Vectors

Orientation lives on a manifold ($SO(3)$ or the unit quaternion). Adding an arbitrary vector to a quaternion or a Euler-angle triple breaks constraints (unit norm) or introduces singularities (gimbal lock). The standard remedy is the **error-state** formulation:

- Maintain a *nominal state* with the full-parameter rotation.
- Filter a minimal *error state* $\delta x$, whose rotation part $\delta\theta \in \mathbb{R}^3$ is small, so the linearization is accurate.
- After each update, *inject* the error into the nominal state and *reset* the error to zero:

$$q \leftarrow q \otimes \delta q(\delta\theta), \qquad P \leftarrow G\,P\,G^\top$$

where $G$ is the reset Jacobian (approximately identity with a small-angle correction on the rotation block).

For an IMU-driven ESKF with state $[\delta p, \delta v, \delta\theta, \delta b_a, \delta b_g]$, the continuous-time error dynamics are commonly written as:

$$\dot{\delta p} = \delta v$$



$$\dot{\delta v} = -R\,[a_m - b_a]_\times\,\delta\theta - R\,\delta b_a - R\,n_a$$



$$\dot{\delta\theta} = -[\omega_m - b_g]_\times\,\delta\theta - \delta b_g - n_g$$



$$\dot{\delta b_a} = n_{b_a}, \qquad \dot{\delta b_g} = n_{b_g}$$

where $[\cdot]_\times$ denotes the skew-symmetric matrix, $a_m$ and $\omega_m$ are the raw accelerometer and gyroscope readings, and $n_*$ are noise terms. Quaternion and frame conventions differ between references, so verify signs against the convention used in your implementation.

#### Angle Handling

- Wrap angular residuals to $[-\pi, \pi]$ **in the residual**, not in the state, when the state is a scalar yaw in a planar model: $y_\theta = \mathrm{wrap}(z_\theta - \hat{\theta})$.
- Wrap angular state components after each predict/update.
- Never average angles arithmetically across the wrap boundary. Use the circular mean or work with unit vectors.

---

### Noise Modeling

#### Process Noise Q

$Q$ encodes how much the true motion deviates from the model. It is the main tuning parameter and is frequently mis-specified.

- For a continuous white-noise-acceleration model (constant-velocity state $[p, v]$) with spectral density $q$, the discretized noise over interval $\Delta t$ is:

$$Q = q \begin{bmatrix} \dfrac{\Delta t^3}{3} & \dfrac{\Delta t^2}{2} \\[6pt] \dfrac{\Delta t^2}{2} & \Delta t \end{bmatrix}$$

- $Q$ must scale with $\Delta t$. A fixed $Q$ per step makes behavior depend on the update rate, which is a classic bug when the rate changes.
- For IMU-driven models, derive $Q$ from the IMU noise densities (angle random walk, velocity random walk) and bias random-walk parameters. Allan variance analysis of static IMU logs is the usual way to obtain them. A continuous-time white-noise density $\sigma_c$ converts to a discrete standard deviation as $\sigma_d = \sigma_c/\sqrt{\Delta t}$ for sampled measurement noise, and a bias random-walk density $\sigma_{bc}$ as $\sigma_{bd} = \sigma_{bc}\sqrt{\Delta t}$.

#### Measurement Noise R

- Start from datasheet or calibration values, then verify with data (compare innovation statistics to the predicted $S$).
- Use the sensor's own covariance output only if it has been validated. Receiver-reported GNSS accuracy and visual-odometry covariances are often optimistic.
- Inflate $R$ for degraded conditions (low satellite count, motion blur, wheel slip) using a documented rule rather than ad hoc constants.
- For correlated measurement noise (for example, from filtered or differentiated data), a diagonal $R$ is a modeling error. Either model the correlation or inflate $R$ conservatively.

#### Adaptive Techniques

| Technique | Idea | Caution |
| --- | --- | --- |
| Innovation-based $R$ inflation | Scale $R$ when NIS exceeds expectation | Can mask a sensor fault as noise |
| Multiple-model estimation | Run several motion or noise hypotheses | Higher compute |
| Covariance floor | Enforce a minimum variance to avoid overconfidence | Needs justification, not a patch for bad models |

---

### Numerical Robustness

| Issue | Consequence | Mitigation |
| --- | --- | --- |
| Asymmetric $P$ | Non-physical covariance, solver failures | Symmetrize: $P \leftarrow \tfrac{1}{2}(P + P^\top)$ after each step |
| Loss of positive semi-definiteness | Negative variances, divergence | Joseph form, square-root (Cholesky/UD) filters, eigenvalue checks in debug builds |
| Explicit matrix inverse | Poor conditioning, wasted cycles | Solve linear systems with Cholesky or LDLT, never `S.inverse()` in hot paths |
| Large dynamic range in $P$ | Ill-conditioned updates | Scale state components, avoid extreme initial covariances (like 1e12) |
| Overconfident covariance after many updates | Filter ignores new data (divergence) | Realistic $Q$, covariance floor, consistency monitoring |
| NaN/Inf propagation | Permanent corruption of the state | Validate inputs, check outputs, fault-and-reset policy |
| Float vs double | Rounding in long runs, especially in covariance | Use double for covariance and time; time as double seconds loses sub-microsecond precision at large epochs, so use a relative epoch or integer nanoseconds |

**Example: Cholesky-based gain without an explicit inverse (Eigen)**

```cpp
Eigen::MatrixXd S = H * P * H.transpose() + R;
Eigen::LDLT<Eigen::MatrixXd> ldlt(S);
Eigen::MatrixXd K = ldlt.solve(H * P).transpose();   // K = P H^T S^-1 (P and S symmetric)
Eigen::VectorXd y = model.residual(z, model.h(x));
double d2 = y.dot(ldlt.solve(y));                     // Mahalanobis distance squared
```

---

### Outlier Rejection and Fault Handling

#### Mahalanobis Gating

Under the filter's assumptions, the normalized innovation squared (NIS) follows a chi-square distribution with $m$ degrees of freedom ($m$ = measurement dimension):

$$d^2 = y^\top S^{-1} y \;\sim\; \chi^2_m$$

Reject a measurement when $d^2$ exceeds a threshold $\chi^2_{m,\alpha}$.

| $m$ | 95% | 99% |
| --- | --- | --- |
| 1 | 3.841 | 6.635 |
| 2 | 5.991 | 9.210 |
| 3 | 7.815 | 11.345 |
| 6 | 12.592 | 16.812 |

Gating considerations:

- A gate that is too tight rejects good data and can lock the filter into a wrong state, because it never accepts a correction (**filter lock-out**). Provide a re-acceptance policy, such as accepting after N consecutive rejections with inflated $R$, or triggering reinitialization.
- A gate that is too loose lets outliers corrupt the state.
- Gate per sensor and per measurement group (position and velocity separately where practical), and log every rejection with its $d^2$.

#### Estimator Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Uninitialized
    Uninitialized --> Initializing: first valid measurements
    Initializing --> Nominal: covariance below init threshold
    Nominal --> Degraded: sensor timeout or high rejection rate
    Degraded --> Nominal: sensors recovered
    Degraded --> Faulted: covariance bound exceeded or NaN detected
    Nominal --> Faulted: numerical failure
    Faulted --> Uninitialized: reset service or supervisor command
```

#### Degraded and Fault Behavior

| Condition | Detection | Response |
| --- | --- | --- |
| Sensor silent | No message within `sensor_timeout` | Stop using the sensor, let covariance grow, set a degraded flag |
| Stuck or frozen data | Identical values or timestamps over N samples | Mark invalid, alert |
| Persistent rejection | Rejection rate above threshold | Inflate $R$, then reinitialize or escalate |
| GNSS denial | Fix lost or poor accuracy | Continue with dead-reckoning, report growing uncertainty |
| Covariance exceeds limit | Position variance above application bound | Publish "estimate unreliable" so planners can stop or slow down |
| NaN/Inf or non-PSD covariance | Per-cycle invariants check | Fault state, reset to last good snapshot or reinitialize |

Downstream consumers must see the uncertainty and status. A controller that blindly trusts an estimate with a diverged covariance is a safety hazard.

---

### Concurrency and Real-Time Execution

#### Threading Model

The simplest robust design is a **single-writer estimator**:

1. Sensor callbacks (any thread) convert data to `Measurement` and push into a thread-safe queue (mutex-protected, or lock-free single-producer or multi-producer queues).
2. One estimator thread pops measurements, orders them, and runs predict, update, and snapshot logic. It is the only thread that mutates the state.
3. Outputs are published through an immutable snapshot (copy or atomic pointer swap). Readers never lock the estimator.

Benefits: no data races on the filter state, deterministic ordering, and straightforward replay.

#### Real-Time Guidelines

- Preallocate buffers and matrices. Prefer fixed-size Eigen types (`Eigen::Matrix<double,15,15>`) for known state sizes to avoid heap allocation in the loop.
- Avoid dynamic allocation, blocking I/O, and logging calls with heavy formatting in the estimation path.
- Bound worst-case time. Replay and graph optimization should have configurable limits (window size, iteration counts).
- Decide between event-driven processing (update on each measurement) and fixed-rate processing (a timer triggers predict and publish at, say, 50 Hz). Fixed-rate output is usually friendlier to downstream controllers.
- Pin priorities appropriately on real-time kernels if the platform requires deterministic latency. Measure rather than assume.

Typical update cost for a low-dimensional EKF is small relative to sensor I/O and message serialization overhead, but this is hardware- and implementation-dependent [Inference]. Profile on the target hardware.

---

### ROS 2 Integration

#### Node Structure

A fusion node typically contains subscribers (one per sensor topic), adapters, a queue, the estimator, a timer, and publishers (odometry, TF, diagnostics).

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup
from sensor_msgs.msg import Imu
from nav_msgs.msg import Odometry
from geometry_msgs.msg import PoseWithCovarianceStamped, TransformStamped
from tf2_ros import TransformBroadcaster


class FusionNode(Node):
    def __init__(self):
        super().__init__("fusion_node")
        self.declare_parameter("frequency", 50.0)
        self.declare_parameter("sensor_timeout", 0.2)

        # One callback group => callbacks never run concurrently,
        # so the estimator state needs no extra locking in this sketch.
        group = MutuallyExclusiveCallbackGroup()

        self.create_subscription(Imu, "imu/data", self.on_imu,
                                 qos_profile_sensor_data, callback_group=group)
        self.create_subscription(Odometry, "wheel/odometry", self.on_wheel,
                                 10, callback_group=group)
        self.create_subscription(PoseWithCovarianceStamped, "gnss/pose",
                                 self.on_gnss, 10, callback_group=group)

        self.odom_pub = self.create_publisher(Odometry, "odometry/filtered", 10)
        self.tf_broadcaster = TransformBroadcaster(self)

        period = 1.0 / self.get_parameter("frequency").value
        self.create_timer(period, self.step, callback_group=group)

        self.estimator = ...   # constructed from parameters (omitted)

    @staticmethod
    def stamp_to_sec(stamp):
        return stamp.sec + stamp.nanosec * 1e-9

    def on_imu(self, msg: Imu):
        t = self.stamp_to_sec(msg.header.stamp)      # measurement time, not receive time
        # convert to canonical form, transform to base frame, store as process input
        ...

    def on_wheel(self, msg: Odometry):
        ...  # adapter: build Measurement(z, R) from twist and its covariance

    def on_gnss(self, msg: PoseWithCovarianceStamped):
        ...  # adapter: validate covariance, transform to the world frame

    def step(self):
        ...  # drain queue in timestamp order, predict/update, then publish
```

Key practices:

- Use `qos_profile_sensor_data` (best-effort, small depth) for high-rate sensor streams, matching the publishers' QoS to avoid silent non-delivery.
- Use the message header stamp for measurement time. Validate it against the node clock and reject clearly invalid stamps.
- Publish both the odometry (with covariance) and the TF, and make the frame IDs configurable.
- Use `message_filters` or an explicit buffer when approximate time synchronization of multiple topics is needed.

#### Configuration Example with robot_localization

`robot_localization` is a widely used ROS package that provides an EKF node and a UKF node with a 15-dimensional state: position, orientation, linear velocity, angular velocity, and linear acceleration. Parameter names and defaults may differ between versions, so check the documentation for the version in use.

```yaml
ekf_filter_node:
  ros__parameters:
    frequency: 30.0
    sensor_timeout: 0.1
    two_d_mode: true
    publish_tf: true

    map_frame: map
    odom_frame: odom
    base_link_frame: base_link
    world_frame: odom

    # Wheel odometry: fuse x/y velocity and yaw rate
    odom0: /wheel/odometry
    # Order: x, y, z, roll, pitch, yaw,
    #        vx, vy, vz, vroll, vpitch, vyaw,
    #        ax, ay, az
    odom0_config: [false, false, false,
                   false, false, false,
                   true,  true,  false,
                   false, false, true,
                   false, false, false]
    odom0_differential: false
    odom0_queue_size: 10

    # IMU: fuse yaw, yaw rate, forward acceleration
    imu0: /imu/data
    imu0_config: [false, false, false,
                  false, false, true,
                  false, false, false,
                  false, false, true,
                  true,  false, false]
    imu0_remove_gravitational_acceleration: true
    imu0_queue_size: 10
```

The boolean arrays act as a per-sensor **observation mask**: only the selected components enter the update. Only fuse quantities that are meaningful and independently informative. Fusing both a pose and the derivative of that same pose from one sensor often double-counts information.

#### Dual-Estimator Layout

| Node | `world_frame` | Inputs | Published Transform |
| --- | --- | --- | --- |
| Local estimator | `odom` | IMU, wheel odometry | `odom → base_link` (continuous) |
| Global estimator | `map` | Same inputs plus GNSS or global pose | `map → odom` (may jump) |

GNSS conversion between latitude/longitude and the local Cartesian frame is handled by a dedicated component (for example, `navsat_transform_node` in `robot_localization`) so that the filter itself only sees metric poses.

---

### Complete Worked Example

The following self-contained Python program implements a small EKF for a planar robot with state $[x, y, \theta, v]$. It uses a gyroscope yaw rate as the process input, fuses wheel-speed and GNSS-position measurements asynchronously, applies Mahalanobis gating, uses the Joseph form, and reports NIS statistics.

```python
import numpy as np

CHI2_99 = {1: 6.635, 2: 9.210, 3: 11.345}


def wrap_angle(a):
    return (a + np.pi) % (2.0 * np.pi) - np.pi


class LinearMeasurement:
    """Measurement z = H x + v, v ~ N(0, R)."""

    def __init__(self, name, H, R, angular_rows=()):
        self.name = name
        self.H = np.atleast_2d(np.asarray(H, dtype=float))
        self.R = np.atleast_2d(np.asarray(R, dtype=float))
        self.angular_rows = tuple(angular_rows)

    def residual(self, z, x):
        y = np.atleast_1d(np.asarray(z, dtype=float)) - self.H @ x
        for i in self.angular_rows:
            y[i] = wrap_angle(y[i])
        return y


class UnicycleEKF:
    """State: [x, y, yaw, v]. Process input: gyro yaw rate (and optional accel)."""

    def __init__(self, x0, P0, sigma_omega, sigma_accel):
        self.x = np.asarray(x0, dtype=float).copy()
        self.P = np.asarray(P0, dtype=float).copy()
        self.t = 0.0
        self.sw = sigma_omega
        self.sa = sigma_accel

    def predict(self, t, omega, accel=0.0):
        dt = t - self.t
        if dt < 0.0:
            raise ValueError("Negative dt: measurement older than filter time")
        if dt == 0.0:
            return
        x, y, th, v = self.x
        c, s = np.cos(th), np.sin(th)

        self.x = np.array([x + v * c * dt,
                           y + v * s * dt,
                           wrap_angle(th + omega * dt),
                           v + accel * dt])

        F = np.array([[1.0, 0.0, -v * s * dt, c * dt],
                      [0.0, 1.0,  v * c * dt, s * dt],
                      [0.0, 0.0, 1.0,         0.0],
                      [0.0, 0.0, 0.0,         1.0]])

        # Input noise enters yaw (through omega*dt) and speed (through accel*dt).
        G = np.array([[0.0, 0.0],
                      [0.0, 0.0],
                      [dt,  0.0],
                      [0.0, dt]])
        Q = G @ np.diag([self.sw ** 2, self.sa ** 2]) @ G.T
        Q += np.diag([1e-4, 1e-4, 0.0, 0.0]) * dt   # small positional model error

        self.P = F @ self.P @ F.T + Q
        self.P = 0.5 * (self.P + self.P.T)
        self.t = t

    def update(self, z, model):
        z = np.atleast_1d(np.asarray(z, dtype=float))
        y = model.residual(z, self.x)
        H, R = model.H, model.R
        S = H @ self.P @ H.T + R
        d2 = float(y @ np.linalg.solve(S, y))
        if d2 > CHI2_99[len(y)]:
            return False, d2                       # gated out

        K = np.linalg.solve(S, H @ self.P).T       # K = P H^T S^-1
        self.x = self.x + K @ y
        self.x[2] = wrap_angle(self.x[2])
        I_KH = np.eye(4) - K @ H
        self.P = I_KH @ self.P @ I_KH.T + K @ R @ K.T   # Joseph form
        self.P = 0.5 * (self.P + self.P.T)
        return True, d2


def propagate_truth(s, omega, dt):
    x, y, th, v = s
    return np.array([x + v * np.cos(th) * dt,
                     y + v * np.sin(th) * dt,
                     wrap_angle(th + omega * dt),
                     v])


def main():
    rng = np.random.default_rng(42)
    dt_imu = 0.02                      # 50 Hz gyro / prediction rate
    steps = int(60.0 / dt_imu)

    true_state = np.array([0.0, 0.0, 0.0, 1.0])
    omega_true = 0.2

    gps = LinearMeasurement("gps", [[1, 0, 0, 0], [0, 1, 0, 0]],
                            np.diag([1.5 ** 2, 1.5 ** 2]))
    wheel = LinearMeasurement("wheel_speed", [[0, 0, 0, 1]], [[0.05 ** 2]])

    ekf = UnicycleEKF(x0=[0.0, 0.0, 0.0, 0.5],
                      P0=np.diag([4.0, 4.0, 0.1, 1.0]),
                      sigma_omega=0.01, sigma_accel=0.2)

    pos_err, nis_gps, rejected = [], [], 0
    for k in range(1, steps + 1):
        t = k * dt_imu
        true_state = propagate_truth(true_state, omega_true, dt_imu)

        gyro = omega_true + rng.normal(0.0, 0.01)
        ekf.predict(t, omega=gyro)

        if k % 5 == 0:                 # 10 Hz wheel speed
            ekf.update(true_state[3] + rng.normal(0.0, 0.05), wheel)

        if k % 50 == 0:                # 1 Hz GNSS
            z = true_state[:2] + rng.normal(0.0, 1.5, size=2)
            ok, d2 = ekf.update(z, gps)
            nis_gps.append(d2)
            rejected += (not ok)

        pos_err.append(np.linalg.norm(ekf.x[:2] - true_state[:2]))

    rmse = float(np.sqrt(np.mean(np.square(pos_err))))
    print(f"position RMSE        : {rmse:.3f} m")
    print(f"raw GNSS RMS error   : {np.sqrt(2) * 1.5:.3f} m (expected)")
    print(f"mean GNSS NIS        : {np.mean(nis_gps):.2f} (expected near 2 if consistent)")
    print(f"GNSS updates rejected: {rejected} of {len(nis_gps)}")


if __name__ == "__main__":
    main()
```

**Output**

The program prints four lines: the fused position RMSE, the expected raw-GNSS RMS error, the mean GNSS NIS, and the count of gated-out GNSS updates. With these settings, the fused position RMSE is expected to be clearly lower than the raw GNSS RMS error of about 2.12 m (the value $\sqrt{2}\times 1.5$), and the mean NIS is expected to be near 2, the dimension of the GNSS measurement. Exact values depend on the random seed, the initial transient, and tuning [Inference].

**What the example demonstrates:**

- Predict at the gyro rate, update asynchronously at each sensor's own rate.
- Sensor models separated from the estimator (only `LinearMeasurement` knows about a sensor).
- Gating via a chi-square threshold and a consistency check via NIS.
- Joseph-form covariance update and explicit symmetrization.

---

### Configuration Management

Treat configuration as part of the architecture:

| Configuration Item | Recommended Practice |
| --- | --- |
| Sensor list and masks | Declarative file (YAML) mapping topic to measurement model and observed state components |
| Noise parameters | Stored with provenance (datasheet, Allan variance run, date) |
| Extrinsics | Versioned calibration file with its own validation (rotation matrices orthonormal, translation magnitudes plausible) |
| Gating thresholds | Per-sensor, documented with the chosen confidence level |
| Frames | Explicit names, validated at startup against the available transform tree |
| Rates and timeouts | Per-sensor expected rate and timeout, used by the health monitor |

Validate the whole configuration at startup (non-empty covariance, finite values, consistent state indices) and fail fast with clear messages. A misconfigured mask or frame typically produces plausible but wrong output rather than a crash, so early validation is valuable.

```yaml
# Illustrative custom-estimator configuration schema
estimator:
  type: eskf
  state_frame: odom
  history_horizon_s: 0.5
sensors:
  - id: gnss
    topic: /gnss/pose
    model: position_enu
    observes: [px, py]
    gate_confidence: 0.99
    timeout_s: 2.0
    time_offset_s: 0.0
  - id: wheel
    topic: /wheel/odometry
    model: body_velocity
    observes: [vx, wz]
    gate_confidence: 0.99
    timeout_s: 0.2
```

---

### Observability and Diagnostics

#### Observability

A state is *observable* if the available measurements and motion are sufficient to determine it. Examples:

- Yaw is unobservable from an accelerometer and gyroscope alone (the gyroscope integrates drift). It needs a magnetometer, GNSS motion, a visual/LiDAR reference, or map matching.
- Absolute position is unobservable from IMU and wheel odometry alone (it drifts). It needs GNSS or map-based localization.
- Accelerometer bias may be weakly observable on a planar robot moving slowly.

Design consequences: unobservable states should grow in covariance, not be held artificially, and downstream consumers must know which components are trustworthy.

#### Runtime Metrics to Publish

| Metric | Purpose |
| --- | --- |
| Covariance diagonal (or position/yaw sigma) | Uncertainty visible to planners |
| NIS per sensor (moving average) | Consistency and sensor health |
| Acceptance/rejection counters | Gate tuning and fault detection |
| Update rate per sensor | Detect dropouts |
| End-to-end latency | Timing problems |
| Queue depth and dropped-message counts | Overload detection |
| Estimator lifecycle state | Supervisor and operator visibility |

Publish these as structured diagnostics (for example, ROS diagnostic messages) and log them to persistent storage with the raw input data so any incident can be replayed.

---

### Testing and Validation

#### Test Layers

| Layer | Examples |
| --- | --- |
| Unit tests | Jacobians against finite differences; angle wrapping at $\pm\pi$; $Q$ scales with $\Delta t$; Joseph update preserves symmetry |
| Property tests | After every step, $P$ is symmetric with non-negative eigenvalues; state is finite; order invariance of late-measurement handling |
| Simulation | Generate ground truth with realistic sensor models (noise, bias, latency, dropouts); inject faults |
| Statistical consistency | Monte Carlo runs: average NEES near the state dimension, average NIS near the measurement dimension |
| Replay (record-and-playback) | Feed recorded sensor logs through the estimator offline; compare against golden outputs or reference trajectories |
| Integration | Run with the full middleware stack, fault injection (stop a sensor, delay messages, corrupt timestamps) |
| Hardware-in-the-loop | Validate against an independent reference (motion capture, RTK GNSS, survey markers) |

#### Consistency Metrics

Given a ground-truth state $x_k$ in simulation or a reference system:

$$\text{NEES}_k = (x_k - \hat{x}_k)^\top P_k^{-1} (x_k - \hat{x}_k)$$

For an $n$-dimensional consistent estimator, NEES has expected value $n$. Averaged over $N$ independent runs, $N\cdot\overline{\text{NEES}}$ follows a $\chi^2_{Nn}$ distribution, which gives acceptance bounds. A mean NEES well above $n$ indicates overconfidence (optimistic $P$, too small $Q$ or $R$). A mean well below $n$ indicates conservatism (inflated noise, which degrades accuracy).

NIS ($d^2$ above) can be evaluated without ground truth and is therefore the primary field diagnostic.

#### Example: Jacobian Check

```python
def numerical_jacobian(f, x, eps=1e-6):
    fx = f(x)
    J = np.zeros((len(fx), len(x)))
    for i in range(len(x)):
        dx = np.zeros_like(x)
        dx[i] = eps
        J[:, i] = (f(x + dx) - f(x - dx)) / (2 * eps)
    return J

# Assert that the analytic F matches the numerical one within tolerance
# np.testing.assert_allclose(F_analytic, numerical_jacobian(f, x0), atol=1e-5)
```

#### Regression Strategy

- Keep a library of recorded scenarios (straight driving, tight turns, GNSS dropout, wheel slip, IMU saturation, startup, time jumps).
- Store reference metrics (RMSE, final drift, mean NIS) and fail CI on regression beyond a tolerance.
- Run replay deterministically: fixed random seeds, simulated time, single-threaded mode.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Using receive time as measurement time | Latency-dependent lag and drift | Use header or hardware timestamps |
| Fixed $Q$ regardless of $\Delta t$ | Rate-dependent behavior | Derive $Q(\Delta t)$ from continuous-time noise |
| Fusing both pose and its derivative from the same sensor | Double-counted information, overconfidence | Fuse one representation, or use differential mode appropriately |
| Trusting sensor-reported covariance blindly | Inconsistent filter | Validate with NIS, inflate where needed |
| Treating quaternions or Euler angles as ordinary vectors | Singularities, invalid rotations | Error-state or manifold operations |
| Angle residual not wrapped | Huge spurious innovation at $\pm\pi$ | Wrap residuals |
| Explicit inversion of $S$ | Numerical instability | Cholesky/LDLT solves |
| No gating | Single outlier corrupts state | Mahalanobis gating with logging |
| Gating with no recovery path | Filter lock-out after a bad period | Re-acceptance or reinitialization policy |
| Frame or extrinsic sign errors | Systematic drift that looks like noise | Static frame tests, logged known-motion experiments |
| Unbounded covariance growth ignored | Planner trusts a lost estimate | Publish status and enforce limits |
| Mutating the estimator from several threads | Races, nondeterminism | Single-writer design |
| Initializing with huge or zero covariance | Divergence or never-converging filter | Realistic prior from sensor accuracy |
| Hard-coded state indices | Silent breakage when the state changes | Central index definitions |
| Time jumps (NTP step, bag looping) | Negative $\Delta t$, state corruption | Detect, reset, or reject jumps explicitly |

---

**Conclusion**

A robust sensor-fusion system is more than a Kalman filter implementation. It is a layered software architecture in which sensor adapters produce canonical, timestamped, frame-consistent measurements with honest covariances; a buffering and timing layer handles latency, jitter, and out-of-order data; a numerically careful estimator core predicts, gates, and updates a well-chosen state; and supervision, diagnostics, and testing continuously check that the estimate remains consistent. Separating the estimator from sensor-specific code through process-model and measurement-model interfaces keeps the system extensible, and statistical consistency checks (NIS, NEES) together with deterministic replay make it verifiable.

**Related Topics**

- Extended, Unscented, and Error-State Kalman Filter derivations and Jacobian derivation techniques
- IMU preintegration and inertial navigation mechanization
- Factor graph optimization (GTSAM, Ceres) and fixed-lag smoothing
- Visual-inertial and LiDAR-inertial odometry architectures
- Sensor calibration (intrinsics, extrinsics, temporal offsets, Allan variance)
- Time synchronization (PTP, hardware triggering, clock offset estimation)
- GNSS integration (RTK, ENU conversion, integrity monitoring)
- Coordinate frame management with the ROS 2 TF2 library
- Multi-modal localization with particle filters and map matching
- Fault detection, isolation, and integrity monitoring for safety-critical estimation
- Real-time system design: lock-free queues, memory preallocation, scheduling
- Record-and-replay tooling and regression testing for perception stacks