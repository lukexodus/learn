## Fault Detection and Isolation Methods


### Overview

Fault Detection and Isolation (FDI) is the systematic process of determining that a fault has occurred within a sensor or sensing subsystem (detection) and identifying which specific component is responsible (isolation). FDI is the analytical layer that sits between raw fault modes — bias, drift, noise, and dropout, as characterized in Sensor Fault Modes — and the system-level response mechanisms described in Redundancy and Fault-Tolerant Sensor Architectures. This item surveys the principal algorithmic approaches used to perform detection and isolation in robotic sensing systems.

### FDI Pipeline Position

```mermaid
flowchart LR
    A[Raw sensor measurements] --> B[Fault Detection]
    B --> C{Anomaly present?}
    C -- No --> D[Pass to normal fusion/estimation]
    C -- Yes --> E[Fault Isolation]
    E --> F[Identify faulty sensor/component]
    F --> G[Fault Accommodation]
    G --> H[Reconfigured estimate or safe-state response]
```

Detection answers "is something wrong?"; isolation answers "what, specifically, is wrong?" A system can achieve detection without isolation (e.g., a simple dual-sensor comparator flags disagreement but cannot determine which of the two sensors is faulty), which is why isolation generally requires either additional redundancy or a system model.

### Threshold-Based Detection

The simplest FDI approach compares a sensor value or a derived residual against a fixed or adaptive threshold.

$$|r(t)| > \tau \implies \text{fault flagged}$$

where $r(t)$ is a residual (e.g., raw sensor value, rate of change, or difference from a reference) and $\tau$ is a detection threshold.

**Common threshold checks**:

- **Range checking**: Flag a measurement outside the sensor's physically plausible range (e.g., a temperature sensor reporting −200 °C in an ambient robotics application).
- **Rate-of-change limiting**: Flag a measurement that changes faster than physically plausible given known system dynamics (e.g., a position sensor reporting a jump inconsistent with maximum achievable velocity).
- **Stuck-value detection**: Flag a sensor reporting an identical value across many consecutive samples when genuine physical variation is expected — often indicative of dropout with stale-data misrepresentation.

**Tradeoffs**: Threshold-based detection is computationally inexpensive and easy to implement but is prone to a direct tradeoff between missed detections (threshold too loose) and false alarms (threshold too tight), and does not inherently provide isolation in a multi-sensor system.

### Model-Based (Analytical Redundancy) Detection

Model-based FDI compares actual sensor output against a value predicted from a system model, using the discrepancy (residual) as the fault indicator, rather than relying on a duplicate physical sensor.

$$r(t) = z(t) - h(\hat{x}(t))$$

where $z(t)$ is the measured value, $\hat{x}(t)$ is the estimated system state, and $h(\cdot)$ is the measurement model relating state to expected sensor output.

#### Kalman Filter Innovation Monitoring

In an Extended Kalman Filter (EKF) or similar Bayesian estimator, the innovation (measurement residual) sequence is inherently available at every update step and provides a natural, ongoing fault detection signal without additional computation beyond the filter itself.

$$\nu(t) = z(t) - H\hat{x}(t|t-1)$$

Under normal (fault-free) operation, the innovation sequence $\nu(t)$ should be approximately zero-mean and white (uncorrelated across time) with a covariance matching the filter's predicted innovation covariance $S(t)$. A statistically significant deviation from this expected behavior — measured via a normalized innovation squared test — indicates a likely fault.

$$\epsilon(t) = \nu(t)^T S(t)^{-1} \nu(t)$$

This normalized innovation squared value follows a chi-squared distribution under the fault-free hypothesis, allowing a statistically principled threshold to be set for fault detection (a technique often called the **normalized innovation squared (NIS) test** or **chi-squared test**).

#### Parity Space Methods

Parity space methods construct a set of linear combinations of sensor measurements (parity equations) that should equal zero under fault-free conditions, based purely on known system redundancy relationships rather than a full dynamic state estimator.

$$p(t) = W \cdot z(t)$$

where $W$ is a parity matrix designed such that $p(t) \approx 0$ when all sensors are fault-free, and specific elements or patterns in $p(t)$ deviate in characteristic ways depending on which sensor has failed — enabling isolation, not just detection, when the parity relationships are structured appropriately (structured residuals).

### Statistical and Signal-Processing-Based Detection

- **Sequential Probability Ratio Test (SPRT)**: A statistical hypothesis-testing approach that accumulates evidence over time to decide between a "fault-free" and "faulty" hypothesis, generally providing faster detection of small, persistent faults than a simple fixed-threshold test while controlling false-alarm and missed-detection probabilities explicitly.
- **Allan variance analysis**: Used primarily for inertial sensor characterization, decomposing noise into components (angle random walk, bias instability, rate random walk) across different averaging times, which can reveal a developing drift fault by comparing an in-service Allan variance curve against the sensor's factory-characterized baseline.
- **Spectral (frequency-domain) analysis**: Monitoring the power spectral density of a sensor signal can reveal fault signatures with characteristic frequency content — for example, a bearing wear fault in a mechanical sensor assembly, or EMI-correlated noise appearing at a switching frequency associated with a nearby motor driver (see EMI and EMC Considerations in Sensor Placement).
- **Wavelet-based transient detection**: [Inference] Wavelet decomposition is sometimes used to detect short-duration transient faults (e.g., a brief connector glitch) that a simple variance-based statistical test may average out and fail to flag; this approach is more common in research and advanced diagnostic systems than in standard production FDI pipelines.

### Voting-Based Isolation (Physical Redundancy)

As introduced in Redundancy and Fault-Tolerant Sensor Architectures, physical redundancy enables isolation directly through comparison across multiple like sensors:

- **Two sensors**: Detection only — disagreement is flagged, but the faulty unit cannot be identified from the comparison alone.
- **Three or more sensors (majority voting)**: Isolation becomes possible — a sensor whose output disagrees with the majority is identified as the likely faulty unit, using median or averaging-based voting logic.

$$\text{faulty}_i = \left( |z_i - \text{median}(z_1, \dots, z_n)| > \tau \right)$$

This isolation capability is a key reason triplex (three-or-more) redundancy is required for fail-operational behavior after a single fault, as opposed to dual redundancy, which supports only fail-safe detection.

### Observer-Based Detection (Dedicated and Generalized Observer Schemes)

Observer-based FDI constructs one or more state observers (e.g., Luenberger observers or Kalman filters), each designed to be sensitive to a specific subset of possible sensor faults while being insensitive (decoupled) from others.

- **Dedicated Observer Scheme (DOS)**: One observer is designed per sensor, using only that sensor's measurement; a large residual on observer $i$ implicates sensor $i$.
- **Generalized Observer Scheme (GOS)**: Each observer uses all sensors *except* one; a fault in the excluded sensor does not affect that observer's residual, so the pattern of which observer remains "clean" identifies the faulty sensor by elimination.

[Inference] Observer-based schemes are more commonly applied in systems with well-characterized, relatively low-order dynamic models (e.g., certain aerospace and process-control applications) than in highly nonlinear or poorly modeled robotic systems, where model-based residuals can themselves be corrupted by model mismatch rather than genuine sensor fault, complicating reliable isolation.

### FDI Method Comparison

| Method | Detection Capability | Isolation Capability | Requires Redundant Hardware? | Computational Cost |
| --- | --- | --- | --- | --- |
| Threshold/range checking | Yes (coarse) | No | No | Very low |
| Kalman filter innovation monitoring | Yes (statistically principled) | Limited (single-sensor systems) | No | Moderate (filter already running) |
| Parity space | Yes | Yes, if structured residuals used | Sometimes (can use analytical redundancy) | Moderate |
| Dual-sensor comparator | Yes | No | Yes (2 units minimum) | Very low |
| Triplex voting | Yes | Yes | Yes (3 units minimum) | Low |
| Observer-based (DOS/GOS) | Yes | Yes | No (model-based) | Moderate–high |
| SPRT | Yes (statistically optimized) | Depends on implementation | No | Low–moderate |

### Worked Example: Isolating a Faulty Wheel Encoder Using Analytical Redundancy

**Scenario**: A differential-drive mobile robot has wheel encoders on both wheels, an IMU, and a wheel-slip-aware kinematic model relating commanded wheel velocities to expected IMU angular rate.

**Detection**: The estimator compares the IMU-measured yaw rate against the yaw rate predicted from the two wheel encoders via the differential-drive kinematic model.

$$\dot{\theta}_{\text{predicted}} = \frac{v_R - v_L}{d}$$

where $v_R$, $v_L$ are right/left wheel velocities from encoders and $d$ is the wheel track width. A persistent, significant residual between $\dot{\theta}_{\text{predicted}}$ and $\dot{\theta}_{\text{IMU}}$ triggers fault detection.

**Isolation**: Because only two wheel encoders and one IMU contribute to this relationship, the residual alone cannot immediately isolate which of the three sensors is at fault. Isolation is achieved by cross-checking each wheel's encoder-derived linear velocity individually against expected values from commanded motor current/torque (a second analytical redundancy relationship) — a wheel encoder that disagrees with both the IMU-based check and the torque-based expectation is isolated as the likely faulty unit, while the IMU and the other encoder remain consistent with each other across both checks.

**Outcome**: [Inference] This layered analytical redundancy approach can achieve isolation without additional physical sensors, though its reliability depends on the accuracy of the kinematic and torque models used, and is generally less robust to simultaneous or model-violating faults than physical triplex redundancy.

### Design Considerations

- **False alarm vs. missed detection tradeoff**: Every threshold-based FDI method involves an explicit tradeoff, generally tunable via the detection threshold or statistical confidence level; the appropriate operating point depends on the relative cost of a false alarm (unnecessary safe-state transition) versus a missed detection (undetected fault propagating downstream).
- **Detection latency**: Statistical methods that accumulate evidence over time (e.g., SPRT) generally trade faster response to large faults for potentially slower response to small faults, compared to instantaneous threshold tests; this latency must be compatible with the system's required safety response time.
- **Model fidelity dependency**: Model-based methods (Kalman innovation, parity space, observer-based) are only as reliable as the underlying system model; significant model mismatch can produce residuals indistinguishable from genuine sensor faults, a limitation not shared by purely hardware-redundancy-based voting schemes.
- **Combining methods**: [Inference] Production robotic systems commonly combine multiple FDI layers — for example, threshold/range checking as a fast first-pass filter, combined with Kalman innovation monitoring for statistically subtle faults — rather than relying on a single method, though the specific combination is application- and risk-profile-dependent.

### Key Points

- Detection determines that a fault exists; isolation determines which component is responsible — a system can have one capability without the other.
- Threshold-based detection is computationally cheap but does not inherently provide isolation and requires explicit tuning of the false-alarm/missed-detection tradeoff.
- Model-based (analytical redundancy) methods, including Kalman filter innovation monitoring and parity space methods, can detect and sometimes isolate faults without requiring duplicate physical sensors, but are limited by model fidelity.
- Physical redundancy with three or more sensors enables isolation through majority voting, which dual-sensor comparator architectures cannot achieve alone.
- Observer-based schemes (dedicated and generalized) provide structured isolation in well-modeled systems but are less robust in highly nonlinear or poorly characterized robotic dynamics.

**Next Steps**

- Extended Kalman Filter Design for Multi-Sensor State Estimation
- Chi-Squared and Sequential Probability Ratio Testing for Fault Detection
- Structured Residual Design in Parity Space Methods
- Fault Accommodation and System Reconfiguration Strategies
- Model Mismatch and Robustness Limitations in Model-Based FDI
- Case Studies in Aerospace and Automotive FDI System Design