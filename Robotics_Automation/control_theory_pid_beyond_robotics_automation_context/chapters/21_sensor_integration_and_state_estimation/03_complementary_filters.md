## Complementary Filters

### Overview

The complementary filter is a lightweight sensor fusion technique that combines two (or occasionally more) measurements of the same physical quantity by exploiting the fact that their errors dominate in different, complementary frequency bands — most classically fusing a gyroscope's high-frequency-accurate but drift-prone rate integration with an accelerometer's or magnetometer's low-frequency-accurate but noisy absolute reference. Introduced generally as a simplified special case of Kalman-filter-style fusion, this entry treats the complementary filter as a subject in its own right: its frequency-domain derivation, both fixed-gain and alternative formulations, tuning considerations, and its precise relationship to (and limitations relative to) the Kalman filter.

### Key Points

- **Frequency-domain complementarity is the core principle**: Two sensors are fusible via a complementary filter specifically when one is accurate at high frequencies and inaccurate (or unavailable) at low frequencies, and the other has exactly the opposite characteristic — the filter applies a high-pass filter to the first and a low-pass filter (of matching, complementary shape) to the second.
- **No explicit covariance propagation**: Unlike a Kalman filter, a standard complementary filter does not maintain or propagate an uncertainty estimate; its gain(s) are fixed (or simply structured), tuned once based on expected noise/drift characteristics rather than adapted online from measurement statistics.
- **Two mathematically equivalent formulations exist**: A direct-form (weighted-average) complementary filter and a frequency-domain (filter-pair) complementary filter produce identical results when properly matched, offering different implementation conveniences depending on context.

### Frequency-Domain Derivation

Given two independent measurements of the same quantity $\theta$: $\theta_1(t)$ (accurate at high frequency, e.g., gyroscope-integrated angle) and $\theta_2(t)$ (accurate at low frequency, e.g., accelerometer-derived angle), the complementary filter combines them as:

$$\hat\theta(s) = H(s)\,\Theta_1(s) + (1-H(s))\,\Theta_2(s)$$

where $H(s)$ is a high-pass filter transfer function (applied to the high-frequency-trusted signal) and $(1-H(s))$ is the complementary low-pass filter applied to the low-frequency-trusted signal — by construction, these two transfer functions sum to exactly 1 at every frequency, hence the name "complementary."

**Key characteristics:**

- A common simple choice is a first-order complementary pair: $H(s) = \frac{s}{s+\omega_c}$ (high-pass) and $1-H(s) = \frac{\omega_c}{s+\omega_c}$ (low-pass), where $\omega_c$ is the crossover frequency separating the region where each sensor is trusted.
- Because the two filters sum to unity at all frequencies, the combined estimate $\hat\theta$ tracks the true signal accurately across the *entire* frequency spectrum — each sensor contributes exactly where it is most reliable, and the transition between them is smooth rather than abrupt.
- **[Inference]** Higher-order complementary filter pairs (second-order or higher crossover shaping) can provide sharper frequency separation between the two trust regions, at the cost of additional tuning parameters and, for discrete implementation, additional filter states — a trade-off generally only pursued when the simple first-order crossover proves inadequate for the specific sensor pair's noise characteristics.

### Discrete-Time Direct-Form Implementation

The most common practical implementation, particularly for embedded/real-time attitude estimation, uses the direct weighted-average recursive form:

$$\hat\theta_k = \alpha\left(\hat\theta_{k-1} + \dot\theta_{gyro,k}\,\Delta t\right) + (1-\alpha)\,\theta_{accel,k}$$

**Key characteristics:**

- This form is mathematically equivalent to the frequency-domain first-order pair above, with the relationship between $\alpha$ and crossover frequency $\omega_c$ given approximately by $\alpha \approx \frac{\tau}{\tau + \Delta t}$, where $\tau = 1/\omega_c$ is the filter's characteristic time constant.
- Its computational simplicity — a single multiply-accumulate per axis, no matrix operations — makes it attractive for resource-constrained embedded systems (e.g., low-cost flight controller firmware, simple IMU modules) where a full Kalman filter's covariance matrix propagation would be computationally disproportionate to the problem's actual complexity.
- The gain $\alpha$ is typically chosen once, offline, based on known or estimated gyroscope bias drift characteristics and accelerometer noise level, rather than adapted online — a key structural difference from the Kalman filter's measurement-driven, continuously recomputed gain.

### Relationship to the Kalman Filter

**Key characteristics:**

- The complementary filter can be shown to be mathematically equivalent to a steady-state (constant-gain) Kalman filter for this specific two-sensor, single-state (or simple multi-state) problem, under the assumption of stationary (time-invariant) noise statistics — the fixed complementary gain $\alpha$ corresponds to the Kalman gain the filter would converge to at steady state given constant process and measurement noise covariances.
- The key practical difference is that the Kalman filter derives its (potentially time-varying) gain explicitly from the process and measurement noise covariance matrices, and can adapt this gain if, for example, one sensor's noise characteristics change during operation (e.g., accelerometer noise increasing during high-vibration flight); a standard complementary filter's fixed gain cannot adapt to such changes without manual retuning or an added ad hoc adaptive mechanism.
- **[Inference]** In practice, this means the complementary filter is well-suited to problems where noise characteristics are reasonably stationary and known in advance, while a Kalman filter's added complexity becomes more clearly justified when noise conditions vary significantly during operation or when more than a simple two-sensor pairing must be fused into a coupled multi-state estimate.

### Common Application: Attitude Estimation from Gyroscope and Accelerometer/Magnetometer

**Roll/pitch estimation**: Gyroscope-integrated roll/pitch angle is complementary-filtered against accelerometer-derived roll/pitch (computed from the direction of the measured gravity vector when the vehicle is not undergoing significant linear acceleration).

**Yaw estimation**: Gyroscope-integrated yaw is similarly complementary-filtered against magnetometer-derived heading (computed from the measured direction of Earth's magnetic field), since accelerometers provide no information about yaw/heading (gravity has no horizontal component to distinguish heading).

**Key characteristics:**

- **[Inference]** A significant practical caveat for accelerometer-based tilt estimation is that the accelerometer measures the *sum* of gravity and any linear acceleration the vehicle is experiencing; during sustained linear acceleration (aggressive maneuvering), the accelerometer-derived "tilt" estimate becomes corrupted by this additional acceleration component, meaning the complementary filter's low-frequency correction can itself introduce error during such maneuvers — some implementations add acceleration-magnitude gating (reducing $\alpha$'s complementary weight toward the accelerometer when total measured acceleration deviates significantly from $1g$) to mitigate this.
- Magnetometer-based heading correction is similarly susceptible to corruption from nearby ferrous materials or electromagnetic interference (e.g., motor current), a distinct but analogous practical limitation to the accelerometer's linear-acceleration sensitivity.

### Comparative Summary

| Aspect | Complementary Filter | Kalman Filter |
| --- | --- | --- |
| Gain computation | Fixed, tuned offline | Computed online from covariance propagation |
| Adapts to changing noise conditions | No (without manual/ad hoc extension) | Yes, inherently |
| Computational cost | Very low | Moderate (matrix operations) |
| Number of sensors/states handled cleanly | Typically 2 sensors, simple state | Arbitrary, including coupled multi-state systems |
| Uncertainty quantification | None (no covariance output) | Explicit (covariance matrix) |
| Typical implementation context | Embedded/resource-constrained, simple attitude estimation | General-purpose state estimation, more complex sensor suites |

### Worked Example: Crossover Frequency and Gain Relationship

For a desired crossover time constant $\tau = 1\,\text{s}$ (trusting the gyroscope for disturbances/changes faster than about 1 second, and the accelerometer for slower drift), operating at a sample rate giving $\Delta t = 0.005\,\text{s}$ (200 Hz):

$$\alpha \approx \frac{\tau}{\tau + \Delta t} = \frac{1}{1+0.005} \approx 0.995$$

Compare this to a much shorter desired time constant $\tau = 0.1\,\text{s}$ (trusting the accelerometer more quickly, appropriate if gyroscope bias drift is known to be relatively fast):

$$\alpha \approx \frac{0.1}{0.1+0.005} \approx 0.952$$

The shorter time constant produces a noticeably lower $\alpha$ (more weight on the accelerometer at each step), illustrating the direct trade-off: faster correction of gyroscope drift comes at the cost of greater susceptibility to accelerometer noise and transient linear-acceleration corruption in the final estimate.

### Diagram: Complementary Filter Signal Flow

```mermaid
flowchart TD
    A[Gyroscope angular rate] --> B[Integrate: theta_gyro]
    B --> C[High-pass filter H_s]
    D[Accelerometer / magnetometer] --> E[Compute theta_accel or theta_mag]
    E --> F[Low-pass filter 1 minus H_s]
    C --> G[Sum: combined estimate theta_hat]
    F --> G
    G --> H[Fused attitude estimate]
    G -.fed back as previous estimate.-> B
```

### Diagram: Direct-Form vs Frequency-Domain Equivalence (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340">
<text x="310" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Two Equivalent Complementary Filter Forms (svg_diagram)</text>
<rect x="40" y="60" width="230" height="110" rx="6" fill="#e8f0fe" stroke="#3b5fc0" stroke-width="1.5" />
<text x="155" y="85" font-size="12" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Direct (weighted-average) form</text>
<text x="155" y="110" font-size="11" text-anchor="middle" fill="#1a1a1a">theta_hat_k = alpha(theta_hat_k-1</text>
<text x="155" y="128" font-size="11" text-anchor="middle" fill="#1a1a1a">+ gyro*dt) + (1-alpha)*theta_accel</text>
<text x="155" y="150" font-size="10" text-anchor="middle" fill="#666">Common in embedded firmware</text>
<rect x="350" y="60" width="230" height="110" rx="6" fill="#fef3e0" stroke="#c08a3b" stroke-width="1.5" />
<text x="465" y="85" font-size="12" text-anchor="middle" fill="#1a1a1a" font-weight="bold">Frequency-domain form</text>
<text x="465" y="110" font-size="11" text-anchor="middle" fill="#1a1a1a">theta_hat(s) = H(s)*Theta1(s)</text>
<text x="465" y="128" font-size="11" text-anchor="middle" fill="#1a1a1a">+ (1-H(s))*Theta2(s)</text>
<text x="465" y="150" font-size="10" text-anchor="middle" fill="#666">Common in analysis/design</text>
<line x1="270" y1="115" x2="350" y2="115" stroke="#3b8a4a" stroke-width="2" marker-end="url(#arrowB)" marker-start="url(#arrowB)" />
<text x="280" y="105" font-size="10" fill="#3b8a4a">mathematically equivalent</text>

<text x="60" y="230" font-size="12" fill="`#1a1a1a`">alpha relates to crossover time constant tau via:</text>

<text x="60" y="250" font-size="12" fill="`#1a1a1a`">alpha = tau / (tau + delta_t)</text>

</svg>

### Common Pitfalls

- **Using a fixed complementary gain under highly non-stationary noise conditions**: If a sensor's noise or drift characteristics change substantially during operation (e.g., accelerometer corrupted during aggressive maneuvers, or gyroscope bias drift changing with temperature), a fixed-gain complementary filter cannot adapt, unlike a properly tuned Kalman filter — extended operation under such conditions can produce degraded or misleading estimates without any explicit warning (since the filter provides no uncertainty output).
- **Ignoring linear-acceleration corruption of accelerometer-based tilt estimates**: Treating the accelerometer as a pure gravity-direction sensor without accounting for genuine vehicle acceleration leads to systematically incorrect tilt corrections precisely during the maneuvers where accurate attitude estimation matters most.
- **Attempting to extend a simple two-sensor complementary filter to complex multi-sensor, coupled multi-state problems**: The clean frequency-domain complementarity argument becomes difficult to generalize rigorously beyond simple pairings; such extensions generally indicate a proper Kalman filter (or equivalent) formulation would be more appropriate and more principled.
- **Confusing the complementary filter's simplicity with equivalence to "no fusion needed"**: Even though the complementary filter has no explicit covariance machinery, it is still performing genuine sensor fusion (frequency-domain-optimal, given its steady-state-Kalman-equivalent derivation) — treating it as a mere ad hoc heuristic undersells its principled mathematical basis for the stationary-noise case it is designed for.

**Next Steps**

- Kalman filter derivation and its steady-state relationship to fixed-gain filters
- IMU-based attitude estimation architectures more broadly (including full AHRS designs)
- Magnetometer calibration and interference compensation techniques
- Adaptive complementary filter variants (acceleration-magnitude gating, variable gain)
- Extended and Unscented Kalman Filter formulations for attitude (quaternion-based)
- Sensor noise characterization methods informing complementary filter gain selection