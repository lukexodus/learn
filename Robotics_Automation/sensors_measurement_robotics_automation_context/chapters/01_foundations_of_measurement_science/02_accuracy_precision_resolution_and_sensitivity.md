## Accuracy, Precision, Resolution, and Sensitivity


### Overview

Accuracy, precision, resolution, and sensitivity are four distinct — and frequently conflated — performance metrics used to characterize sensors and measurement instruments. Each describes a different aspect of how a measured value relates to the true physical quantity, and each has direct, separate implications for sensor selection, calibration strategy, and control-system design in robotics and automation.

### Accuracy

**Accuracy** is the closeness of agreement between a measured value and the true (or accepted reference) value of the quantity being measured. It is typically quantified as the maximum deviation, expressed either as an absolute value (e.g., $\pm 0.5\ ^\circ C$) or as a percentage of full scale (e.g., $\pm 1\%\ FS$).

$$\text{Error} = x_{measured} - x_{true}$$

**Key Points**

- Accuracy is bounded by systematic error (bias) — the component of error that is repeatable and correctable through calibration.
- A sensor can be highly precise yet inaccurate if it consistently reads a value offset from the true value (a calibration or bias error).
- Accuracy specifications on datasheets are usually stated under specific reference conditions (e.g., $25\ ^\circ C$, at a stated supply voltage) and often degrade outside that envelope — a temperature coefficient of error term is frequently supplied separately.

### Precision (Repeatability)

**Precision** describes the closeness of agreement among repeated measurements of the same quantity under unchanged conditions. It reflects the magnitude of random error (noise) rather than systematic bias.

$$\sigma = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i - \bar{x})^2}$$

where $\sigma$ is the sample standard deviation of $N$ repeated readings $x_i$ about their mean $\bar{x}$. Precision is commonly reported as this standard deviation, or as a repeatability specification (e.g., $\pm 0.02\ mm$ repeatability on a linear encoder).

**Key Points**

- High precision with low accuracy is a classic failure mode: tightly clustered readings offset from the true value.
- Precision can often be statistically improved by averaging multiple samples (reducing the standard error of the mean, $\sigma_{\bar{x}} = \sigma/\sqrt{N}$), whereas accuracy (bias) generally cannot be improved this way without calibration.
- **Reproducibility** is a related but distinct term: agreement between measurements taken under changed conditions (different operator, instrument, time, or environment), as opposed to repeatability under identical conditions.

### Visualizing Accuracy vs. Precision

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" font-family="sans-serif">
<text x="400" y="24" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Accuracy vs. Precision (svg_diagram)</text>

<g>
<rect x="20" y="45" width="170" height="170" fill="none" stroke="#374151" stroke-width="1.5" />
<circle cx="105" cy="130" r="60" fill="none" stroke="#d1d5db" stroke-width="1" />
<circle cx="105" cy="130" r="4" fill="#dc2626" />
<g fill="#059669">
<circle cx="103" cy="128" r="3" />
<circle cx="107" cy="131" r="3" />
<circle cx="104" cy="133" r="3" />
<circle cx="106" cy="127" r="3" />
<circle cx="102" cy="131" r="3" />
</g>
<text x="105" y="228" text-anchor="middle" font-size="11" fill="#1a1a1a">High Accuracy,</text>
<text x="105" y="242" text-anchor="middle" font-size="11" fill="#1a1a1a">High Precision</text>
</g>

<g>
<rect x="215" y="45" width="170" height="170" fill="none" stroke="#374151" stroke-width="1.5" />
<circle cx="300" cy="130" r="60" fill="none" stroke="#d1d5db" stroke-width="1" />
<circle cx="300" cy="130" r="4" fill="#dc2626" />
<g fill="#059669">
<circle cx="345" cy="95" r="3" />
<circle cx="349" cy="98" r="3" />
<circle cx="346" cy="100" r="3" />
<circle cx="348" cy="94" r="3" />
<circle cx="344" cy="97" r="3" />
</g>
<text x="300" y="228" text-anchor="middle" font-size="11" fill="#1a1a1a">Low Accuracy,</text>
<text x="300" y="242" text-anchor="middle" font-size="11" fill="#1a1a1a">High Precision</text>
</g>

<g>
<rect x="410" y="45" width="170" height="170" fill="none" stroke="#374151" stroke-width="1.5" />
<circle cx="495" cy="130" r="60" fill="none" stroke="#d1d5db" stroke-width="1" />
<circle cx="495" cy="130" r="4" fill="#dc2626" />
<g fill="#059669">
<circle cx="480" cy="115" r="3" />
<circle cx="515" cy="140" r="3" />
<circle cx="490" cy="155" r="3" />
<circle cx="510" cy="105" r="3" />
<circle cx="475" cy="140" r="3" />
</g>
<text x="495" y="228" text-anchor="middle" font-size="11" fill="#1a1a1a">High Accuracy,</text>
<text x="495" y="242" text-anchor="middle" font-size="11" fill="#1a1a1a">Low Precision</text>
</g>

<g>
<rect x="605" y="45" width="170" height="170" fill="none" stroke="#374151" stroke-width="1.5" />
<circle cx="690" cy="130" r="60" fill="none" stroke="#d1d5db" stroke-width="1" />
<circle cx="690" cy="130" r="4" fill="#dc2626" />
<g fill="#059669">
<circle cx="720" cy="90" r="3" />
<circle cx="650" cy="160" r="3" />
<circle cx="710" cy="170" r="3" />
<circle cx="660" cy="95" r="3" />
<circle cx="730" cy="150" r="3" />
</g>
<text x="690" y="228" text-anchor="middle" font-size="11" fill="#1a1a1a">Low Accuracy,</text>
<text x="690" y="242" text-anchor="middle" font-size="11" fill="#1a1a1a">Low Precision</text>
</g>
</svg>

*Red dot = true value; green dots = repeated measurements. Clustering reflects precision; offset of the cluster centroid from the red dot reflects accuracy.*

### Resolution

**Resolution** is the smallest change in the input quantity that produces a detectable change in the sensor's output. It defines the granularity of measurement, independent of whether that measurement is accurate.

For a digital sensor with an analog-to-digital converter (ADC), resolution is a function of bit depth and full-scale range:

$$\text{Resolution} = \frac{V_{FS}}{2^n}$$

where $V_{FS}$ is the full-scale input range and $n$ is the ADC bit depth.

**Example**

A 12-bit ADC digitizing a $0$–$3.3\ V$ signal:

$$\text{Resolution} = \frac{3.3\ V}{2^{12}} = \frac{3.3}{4096} \approx 805.7\ \mu V/\text{count}$$

If this ADC is connected to a temperature sensor with a $10\ mV/^\circ C$ transfer function, the effective temperature resolution is:

$$\frac{805.7\ \mu V}{10\ mV/^\circ C} \approx 0.0806\ ^\circ C \text{ per count}$$

**Key Points**

- Resolution is a property of the measurement system (sensor + signal chain + ADC), not the sensor element alone.
- Higher resolution does not imply higher accuracy — a 16-bit ADC digitizing a noisy, unstable analog signal can have far worse effective (noise-free) resolution than its bit depth suggests, because least-significant bits become buried in noise. Datasheets often distinguish **nominal resolution** (bit-depth-derived) from **effective resolution** (noise-limited).
- In robotics, encoder resolution (counts per revolution, CPR) directly bounds the achievable position-control precision of a joint or wheel.

### Sensitivity

**Sensitivity** is the ratio of change in a sensor's output to the corresponding change in the input quantity — the slope of the sensor's transfer function (calibration curve).

$$S = \frac{\Delta \text{Output}}{\Delta \text{Input}} = \frac{dy}{dx}$$

**Example**

A strain gauge load cell with a rated output of $2\ mV/V$ at full-scale load of $500\ kg$, excited at $10\ V$:

$$\text{Full-scale output} = 2\ mV/V \times 10\ V = 20\ mV \text{ at } 500\ kg$$



$$S = \frac{20\ mV}{500\ kg} = 0.04\ mV/kg$$

**Key Points**

- For a linear sensor, sensitivity is constant across the operating range; for a nonlinear sensor, sensitivity varies with the operating point and is often specified at a stated reference point or as an average slope.
- High sensitivity amplifies small input changes into larger, more easily measured output changes, but also amplifies the effect of input-referred noise and can narrow the usable dynamic range before saturation.
- Sensitivity to the intended measurand should be distinguished from **cross-sensitivity** — unwanted sensitivity to a secondary parameter (e.g., a pressure sensor's output drifting with temperature).

### Comparative Summary

| Metric | Answers the question | Dominated by | Improved by |
| --- | --- | --- | --- |
| Accuracy | How close to the true value? | Systematic error (bias) | Calibration |
| Precision | How repeatable are readings? | Random error (noise) | Averaging, better shielding/isolation |
| Resolution | What is the smallest detectable change? | ADC bit depth, transducer granularity, noise floor | Higher-resolution ADC, oversampling, noise reduction |
| Sensitivity | How much output change per unit input? | Transducer physics, gain stage | Signal conditioning/amplification design |

### Interrelationships in a Sensor Signal Chain

```mermaid
flowchart TD
    A["Physical Input<br/>(true value)"] --> B["Transducer<br/>Sensitivity S = dOutput/dInput"]
    B --> C["Signal Conditioning<br/>(gain, filtering)"]
    C --> D["ADC<br/>Resolution = V_FS / 2^n"]
    D --> E["Digital Output"]
    E --> F{"Compare to<br/>true value"}
    F --> G["Accuracy = closeness<br/>of mean reading to truth"]
    F --> H["Precision = spread<br/>of repeated readings"]
```

### Worked Example: Combined Specification Interpretation

A rotary potentiometric angle sensor datasheet states:

- Full-scale range: $0$–$270^\circ$
- Output: $0$–$5\ V$
- Accuracy: $\pm 1\%\ FS$ (i.e., $\pm 2.7^\circ$)
- Repeatability: $\pm 0.1^\circ$
- Linked to a 10-bit ADC ($V_{FS} = 5\ V$)

Sensitivity: $S = 5\ V / 270^\circ \approx 18.5\ mV/^\circ$

ADC resolution: $5\ V / 2^{10} = 4.88\ mV/\text{count}$

Angular resolution: $4.88\ mV \div 18.5\ mV/^\circ \approx 0.264^\circ/\text{count}$

**Conclusion**

Although the ADC provides $0.264^\circ$ resolution and the sensor mechanism repeats to $\pm 0.1^\circ$, the overall system accuracy remains bounded by the dominant $\pm 2.7^\circ$ accuracy specification. In a control loop, this means the system can reliably *detect* angular changes as small as roughly a quarter of a degree and will *repeat* a given position within about a tenth of a degree, but cannot be trusted to report the *true* absolute angle to better than about $\pm 2.7^\circ$ without additional calibration against a reference standard. This is a canonical illustration of why resolution and precision figures cannot be substituted for an accuracy specification when absolute positioning correctness matters (e.g., in a robotic arm's absolute joint-angle feedback).

### Common Pitfalls

- Quoting a sensor's resolution as if it were its accuracy — a common marketing conflation, especially with high-bit-depth ADC-based sensors.
- Ignoring temperature or supply-voltage dependence of accuracy and sensitivity specs, which are usually characterized only at nominal reference conditions.
- Assuming precision (repeatability) implies accuracy, leading to uncalibrated systems that behave consistently but are consistently wrong.
- Neglecting cross-sensitivity terms, which can masquerade as measurement noise or drift in the primary channel.

### Related Topics

- Measurement Uncertainty and Error Propagation
- Sensor Calibration Techniques (Zero/Span, Multi-Point, Linearization)
- Systematic vs. Random Error Sources
- Analog-to-Digital Conversion and Quantization Error
- Signal-to-Noise Ratio and Noise Density in Sensor Datasheets
- Sensor Transfer Functions and Linearity/Nonlinearity Specifications