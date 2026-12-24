## Systematic Error, Random Error, and Error Propagation


### Overview

Every measurement deviates from the true value of the quantity being measured. This deviation, called **measurement error**, decomposes into two fundamentally different categories — systematic and random — each requiring a different mitigation strategy. **Error propagation** is the mathematical framework for determining how uncertainties in individual measured quantities combine when those quantities are used together in a computed result, which is essential whenever a robotic system derives a quantity (e.g., position, velocity, orientation) from multiple sensor inputs.

### Systematic Error

**Systematic error** (bias) is a consistent, repeatable deviation from the true value that occurs in the same direction and magnitude under the same conditions. It shifts the entire distribution of measurements away from the true value.

$$\text{Bias} = E[x_{measured}] - x_{true}$$

where $E[\cdot]$ denotes the expected value (mean over infinite repeated measurements).

**Common Sources**

- **Calibration error** — an uncorrected offset or scale-factor error in the sensor's transfer function.
- **Environmental sensitivity** — a temperature, humidity, or supply-voltage dependence not compensated in firmware.
- **Loading error** — the act of measurement altering the measured system (e.g., a low-input-impedance voltmeter loading down a high-impedance signal source).
- **Installation/alignment error** — a misaligned encoder axis, a mounting offset in an IMU, or a non-orthogonal sensor frame.
- **Aging and drift** — long-term, slowly varying bias shift in sensor characteristics over the device's service life.

**Key Points**

- Systematic error is, in principle, correctable once identified — through calibration against a traceable reference standard.
- Averaging repeated measurements does **not** reduce systematic error; it only reduces the effect of random error. A biased sensor read a thousand times still converges to the biased mean, not the true value.
- Systematic error is typically characterized and removed via a two-point (zero/span) or multi-point calibration procedure, producing correction coefficients applied in firmware or software.

### Random Error

**Random error** (noise) is the unpredictable, non-repeatable component of deviation that varies in magnitude and sign between successive measurements under nominally identical conditions. It is typically modeled as a zero-mean stochastic process.

$$x_{measured} = x_{true} + \varepsilon, \quad \varepsilon \sim \mathcal{N}(0, \sigma^2)$$

**Common Sources**

- **Thermal (Johnson-Nyquist) noise** in resistive and semiconductor sensing elements.
- **Quantization noise** from finite ADC resolution.
- **Electromagnetic interference (EMI)** coupled into signal wiring, especially relevant near motor drivers and switching power supplies in robotic platforms.
- **Mechanical vibration** coupling into sensor readings (notably in accelerometers and gyroscopes mounted on a moving robot chassis).
- **Shot noise** in optical and photonic sensors, arising from the discrete nature of photon/electron arrival.

**Key Points**

- Random error can be statistically suppressed by averaging $N$ independent samples: the standard error of the mean scales as $\sigma_{\bar{x}} = \sigma / \sqrt{N}$.
- Random error is characterized statistically (standard deviation, variance, noise spectral density) rather than corrected via a fixed offset, since its instantaneous value is unpredictable.
- In dynamic sensors like MEMS gyroscopes, random error is often specified as **noise density** (e.g., $\text{deg/s}/\sqrt{Hz}$) since it accumulates differently depending on bandwidth and integration time — this underlies **Allan variance** analysis used to characterize gyroscope bias instability and random walk.

### Comparative Summary

| Aspect | Systematic Error | Random Error |
| --- | --- | --- |
| Repeatability | Consistent, repeatable | Unpredictable, varies per sample |
| Effect on distribution | Shifts the mean | Widens the spread (variance) |
| Reduced by averaging? | No | Yes |
| Corrected by | Calibration | Statistical/filtering techniques |
| Typical sources | Miscalibration, drift, alignment | Thermal noise, EMI, quantization |
| Statistical descriptor | Bias, offset | Standard deviation, variance |

### Visualizing Error Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" font-family="sans-serif">
<text x="400" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Systematic vs. Random Error on a Measurement Distribution (svg_diagram)</text>

<line x1="60" y1="240" x2="740" y2="240" stroke="#374151" stroke-width="1.5" />
<text x="400" y="270" text-anchor="middle" font-size="12" fill="#374151">Measured Value</text>

<line x1="300" y1="60" x2="300" y2="240" stroke="#dc2626" stroke-width="2" stroke-dasharray="4,3" />
<text x="300" y="50" text-anchor="middle" font-size="12" fill="#dc2626">True Value</text>

<path d="M 420 240 Q 450 240 460 140 Q 470 60 480 140 Q 490 240 520 240 Z" fill="#3b82f6" fill-opacity="0.35" stroke="#3b82f6" stroke-width="1.5" />
<line x1="480" y1="240" x2="480" y2="60" stroke="#3b82f6" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="480" y="280" text-anchor="middle" font-size="11" fill="#3b82f6">Mean (biased)</text>

<path d="M 180 240 Q 220 240 260 200 Q 300 90 340 200 Q 380 240 420 240 Z" fill="#059669" fill-opacity="0.25" stroke="#059669" stroke-width="1.5" />

<rect x="560" y="90" width="14" height="14" fill="#3b82f6" fill-opacity="0.5" />
<text x="580" y="102" font-size="11" fill="#1a1a1a">Low random, high systematic (biased, tight)</text>
<rect x="560" y="115" width="14" height="14" fill="#059669" fill-opacity="0.4" />
<text x="580" y="127" font-size="11" fill="#1a1a1a">High random, low systematic (centered, wide)</text>
</svg>

### Error Propagation: General Formula

When a computed quantity $f$ is a function of several independently measured input variables $x_1, x_2, \ldots, x_n$, each with associated uncertainty $\sigma_{x_i}$, the propagated uncertainty in $f$ — assuming the errors are independent and uncorrelated, and that $f$ is well-approximated as linear over the range of the uncertainties — is given by the first-order Taylor expansion:

$$\sigma_f = \sqrt{\sum_{i=1}^{n} \left(\frac{\partial f}{\partial x_i}\right)^2 \sigma_{x_i}^2}$$

### Special-Case Propagation Rules

**Addition/Subtraction** — for $f = x_1 \pm x_2$:

$$\sigma_f = \sqrt{\sigma_{x_1}^2 + \sigma_{x_2}^2}$$

**Multiplication/Division** — for $f = x_1 x_2$ or $f = x_1 / x_2$, using relative (fractional) uncertainty:

$$\frac{\sigma_f}{|f|} = \sqrt{\left(\frac{\sigma_{x_1}}{x_1}\right)^2 + \left(\frac{\sigma_{x_2}}{x_2}\right)^2}$$

**Power Function** — for $f = x^n$:

$$\frac{\sigma_f}{|f|} = |n| \frac{\sigma_x}{|x|}$$

**Key Points**

- These formulas assume the input errors are statistically independent (uncorrelated). If inputs share a common error source (e.g., two sensors sharing the same reference voltage), a covariance term must be added, which can increase or decrease the combined uncertainty depending on correlation sign.
- Absolute uncertainties add in quadrature (root-sum-square), not linearly, when combining independent random errors — this reflects the statistical unlikelihood of all component errors reaching their worst case simultaneously.
- For worst-case (rather than statistical) error bounds — appropriate for systematic errors, which do not average toward zero — the linear (arithmetic) sum of maximum individual errors is the conservative approach, since worst-case systematic errors can, in principle, all align in the same direction.

### Worked Example: Propagating Error Through Odometry

A differential-drive robot computes linear velocity from two wheel encoder readings:

$$v = \frac{v_L + v_R}{2}$$

Given $v_L = 0.50\ m/s \pm 0.01\ m/s$ and $v_R = 0.52\ m/s \pm 0.015\ m/s$ (independent random errors):

$$\sigma_v = \frac{1}{2}\sqrt{\sigma_{v_L}^2 + \sigma_{v_R}^2} = \frac{1}{2}\sqrt{(0.01)^2 + (0.015)^2} = \frac{1}{2}\sqrt{0.000325} \approx 0.0090\ m/s$$



$$v = 0.51 \pm 0.009\ m/s$$

**Conclusion**

Note that the combined uncertainty ($0.009\ m/s$) is smaller than either individual wheel's uncertainty contribution added linearly ($0.0125\ m/s$ average), illustrating the variance-reduction effect of combining independent random errors. This effect does **not** apply to any shared systematic error in both encoders (e.g., an identical wheel-radius calibration error common to both wheels), which would propagate directly into $v$ without cancellation and must be tracked and corrected separately.

### Error Accumulation in Sequential/Integrated Measurements

A distinct and critical case for robotics is **error accumulation over time**, as in dead-reckoning position estimates integrated from velocity or acceleration measurements. Because each timestep's error is correlated through the integration process (not simply averaged independent samples), random errors in velocity/acceleration measurements accumulate in position/velocity estimates following a random-walk process, where uncertainty in the integrated quantity grows with the square root of elapsed time (or number of integration steps) rather than remaining bounded — this is the mathematical basis for IMU drift and the motivation for periodic correction via absolute-reference sensors (GPS, visual odometry, landmark relocalization) in sensor fusion architectures.

```mermaid
flowchart TD
    A["Raw Sensor Measurement<br/>x_measured = x_true + bias + noise"] --> B{"Error Type?"}
    B -->|Systematic| C["Calibration<br/>Zero/Span/Multi-point correction"]
    B -->|Random| D["Statistical Treatment<br/>Averaging, Filtering, Allan Variance"]
    C --> E["Corrected Measurement"]
    D --> E
    E --> F["Used in Computed Quantity<br/>(e.g., odometry, sensor fusion)"]
    F --> G["Error Propagation Analysis<br/>sigma_f from partial derivatives"]
    G --> H["Reported Uncertainty<br/>on Final Result"]
```

### Common Pitfalls

- Treating all error as random and attempting to "average away" a systematic bias, which never converges to the true value.
- Applying independent-error propagation formulas (root-sum-square) to inputs that share a common error source, understating the true combined uncertainty.
- Ignoring random-walk growth in integrated/dead-reckoned estimates, leading to overconfident position estimates in the absence of periodic re-anchoring to an absolute reference.
- Reporting a single combined "error" figure without distinguishing whether it represents a $1\sigma$, $2\sigma$, or worst-case bound — a common source of ambiguity when comparing datasheet specifications across manufacturers. [Inference] the specific confidence interval convention used often needs to be confirmed against each individual datasheet's definitions section, as manufacturers are not fully consistent in this regard.

### Related Topics

- Measurement Uncertainty Quantification (Type A and Type B, per GUM)
- Sensor Calibration Techniques (Zero/Span, Multi-Point, Linearization)
- Allan Variance Analysis for Gyroscope/IMU Noise Characterization
- Sensor Fusion and Kalman Filtering for Error Correction
- Signal-to-Noise Ratio and Noise Density Specifications
- Dead Reckoning and Drift Correction in Mobile Robot Odometry