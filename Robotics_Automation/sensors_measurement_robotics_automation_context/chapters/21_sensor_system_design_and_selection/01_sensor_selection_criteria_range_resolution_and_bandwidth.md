## Sensor Selection Criteria: Range, Resolution, and Bandwidth

### Overview

Sensor selection for a robotic or automation application is fundamentally an exercise in matching a sensor's specified performance envelope — its measurement range, resolution, and bandwidth — to the actual physical requirements of the task, rather than defaulting to "the most precise/fastest sensor available." These three specifications interact with each other and with cost, power, and physical constraints in ways that make sensor selection a genuine engineering tradeoff rather than a simple lookup, and a mismatch in any one dimension (a sensor that saturates within the expected operating range, one whose resolution is coarser than the required measurement precision, or one whose bandwidth cannot track the signal's actual rate of change) can silently undermine an otherwise well-designed system.

### Key Points

- **Range must cover the full expected operating envelope, with margin**: A sensor whose range barely covers nominal operating conditions will saturate or produce invalid readings during transients, edge cases, or off-nominal conditions that a margin-inclusive range selection would have accommodated.
- **Resolution and accuracy are distinct specifications**: Resolution is the smallest distinguishable change in measurement; accuracy is how close a measurement is to the true value. A sensor can have fine resolution but poor accuracy (e.g., due to uncompensated bias or nonlinearity), and conflating the two during selection is a common and consequential error.
- **Bandwidth must exceed the actual signal dynamics, with Nyquist margin**: A sensor's bandwidth (or, for a digitized sensor, its combination of analog bandwidth and sampling rate) must be sufficient to capture the fastest dynamics of genuine interest in the measured phenomenon — insufficient bandwidth doesn't just blur fast changes, it can introduce aliasing if not paired with appropriate anti-aliasing filtering.
- **These three specifications trade off against each other and against cost/power**: Higher resolution often requires more bits (cost, data bandwidth), wider range at fixed resolution reduces measurement precision (fewer discrete levels covering a larger span), and higher sensor bandwidth often increases noise susceptibility and power consumption — selection is a multi-dimensional optimization, not an independent maximization of each specification.
- **Task-derived requirements should drive selection, not sensor availability**: The disciplined approach starts from the physical quantities the task actually needs measured (what range of values, what precision, how fast they change) and searches for a sensor meeting those derived requirements — not starting from an available or familiar sensor and hoping its specifications happen to suffice.

### Range: Definition and Selection Considerations

**Range** is the span of physical values a sensor can validly measure, from its specified minimum to maximum. Selecting range involves:

$$\text{Required Range} = [\text{Expected Minimum} - \text{Margin}, \, \text{Expected Maximum} + \text{Margin}]$$

**Practical considerations:**

- **Transient and off-nominal excursions**: The expected *steady-state* operating range is often narrower than the range the sensor may actually see during startup transients, disturbances, or fault conditions — a range selection based only on nominal operation risks saturation exactly when accurate data matters most (during an anomaly).
- **Saturation behavior matters, not just the specified range**: What a sensor does when a measurement exceeds its range (clipping to a maximum value, wrapping, producing an undefined/fault output) affects how gracefully a system degrades under an out-of-range condition — this behavior should be understood, not assumed.
- **Range vs. resolution tradeoff at fixed bit-depth**: For a digitized sensor with a fixed number of output bits, selecting a wider range to provide margin directly reduces the resolution (smallest distinguishable step) achievable within that range — a genuine tradeoff, not merely a specification lookup, discussed further below.

**Example**: A force sensor for a robotic gripper expected to handle objects up to 50 N under normal operation, but which may experience brief contact-transient spikes to 80 N, should be selected with a range comfortably exceeding 80 N (e.g., a 100 N-rated sensor) — selecting a 50 N-rated sensor "sized to the task" would saturate or potentially damage the sensor during precisely the transient events most important to capture correctly.

### Resolution: Definition and Relationship to Accuracy

**Resolution** is the smallest change in the measured quantity that a sensor (or its digitizing chain) can distinguish. For a digital sensor with $N$-bit output over a range $R$:

$$\text{Resolution} = \frac{R}{2^N}$$

**Resolution vs. accuracy — a critical distinction:**

| Specification | What It Means | Example |
| --- | --- | --- |
| **Resolution** | Smallest distinguishable step size | A 12-bit sensor over 0–100°C has 100/4096 ≈ 0.024°C resolution |
| **Accuracy** | How close a reading is to true value | The same sensor might have ±2°C accuracy due to calibration/bias error, despite fine resolution |

A sensor can report changes as small as its resolution while still being systematically wrong by an amount much larger than that resolution — fine resolution says nothing about whether the sensor's absolute readings are correct. Selecting a sensor based on resolution specification alone, without considering its accuracy specification (and, where relevant, its calibration procedure), is a common selection error that produces a system whose data looks more precise than it actually is.

**Resolution requirement derivation**: The required resolution should be derived from the smallest physically or operationally meaningful distinction the application must detect — for example, a robotic arm's position sensor might need resolution fine enough to support the smallest commanded position increment the control system will ever issue, with some margin, rather than an arbitrarily fine resolution that exceeds any actual downstream use.

### Bandwidth: Definition and the Nyquist Relationship

**Bandwidth**, in a sensor context, describes how quickly the sensor can respond to changes in the measured quantity — either specified directly (e.g., a -3dB analog bandwidth in Hz) or implied by a maximum sampling/output rate for digital sensors.

**Nyquist-driven bandwidth requirement**: As established in DAQ architecture and real-time sampling discussions, a sensor's (or its digitizing system's) sampling rate must satisfy:

$$f_s > 2 f_{max}$$

where $f_{max}$ is the highest frequency component of genuine interest in the measured signal. This directly constrains sensor selection: a sensor whose maximum output rate is below $2 f_{max}$ cannot, by construction, capture the signal's actual dynamics regardless of its resolution or range specifications — no downstream processing can recover information the sensor never captured.

**Two distinct bandwidth-related failure modes:**

```mermaid
flowchart TD
    Q{"Sensor bandwidth/sample rate<br/>vs. signal dynamics"}
    Q -->|"Bandwidth too low,<br/>no anti-aliasing"| ALIAS["Aliasing:<br/>high-frequency content folds into<br/>apparent low-frequency artifacts"]
    Q -->|"Bandwidth too low,<br/>but genuinely bandlimited"| SLOW["Attenuation/lag:<br/>fast changes are smoothed/delayed,<br/>but not corrupted into false signal"]
    Q -->|"Bandwidth adequate,<br/>correct anti-aliasing"| GOOD["Faithful capture of<br/>signal dynamics"]
```

The aliasing failure mode is generally more insidious than simple attenuation/lag, since aliased signal content is indistinguishable from genuine low-frequency signal after the fact — a sensor/DAQ combination selected without accounting for the true frequency content of the measured phenomenon (and without an appropriate anti-aliasing filter ahead of any digitization) risks producing confidently wrong data rather than merely imprecise data.

### Interacting Tradeoffs: A Worked Example

Consider selecting a position sensor for a robotic joint requiring:

- Range: 0–180° of rotation, with margin to 0–200° for mechanical overtravel tolerance
- Resolution: fine enough to support 0.1° control precision
- Bandwidth: fast enough to track motion up to the joint's maximum commanded velocity

**Resolution requirement in bits**, given the 200° range and 0.1° required resolution:

$$2^N \geq \frac{200°}{0.1°} = 2000 \implies N \geq \lceil \log_2(2000) \rceil = 11 \text{ bits}$$

An 11-bit (or higher, for margin) encoder or equivalent position sensor is required to meet this resolution requirement across the selected range — note that had the range been selected without the overtravel margin (0–180° instead of 0–200°), a slightly lower bit-depth would nominally suffice for the same absolute resolution, illustrating the direct interaction between the range and resolution requirements derived above.

**Bandwidth requirement**, given a maximum joint angular velocity of, say, 300°/s and a desire to resolve position changes at the 0.1° resolution level without missing intermediate motion:

$$f_{s,min} > \frac{300°/s}{0.1°} = 3000 \text{ Hz (samples per second, minimum, before Nyquist margin)}$$

[Inference] This is a simplified illustrative calculation (treating the resolution-level position change as the "signal" to be captured) rather than a rigorous frequency-domain Nyquist analysis of the joint's true motion spectrum; a more rigorous approach would characterize the actual frequency content of expected joint motion profiles and apply the Nyquist criterion to that, typically requiring substantially higher sampling rates than this simplified position-per-resolution-step calculation alone would suggest.

### Sensor Specification Comparison Table Template

| Specification | Value Needed for This Application | Candidate Sensor A | Candidate Sensor B |
| --- | --- | --- | --- |
| Range | (task-derived, with margin) |  |  |
| Resolution | (task-derived from smallest meaningful distinction) |  |  |
| Accuracy | (task-derived from required correctness, distinct from resolution) |  |  |
| Bandwidth / sample rate | (task-derived from Nyquist requirement on true signal dynamics) |  |  |
| Interface | (compatibility with existing DAQ/bus architecture) |  |  |
| Cost / power / size | (system-level constraints) |  |  |

Populating a structured comparison of this form — explicitly separating task-derived requirements from each candidate sensor's actual specifications — surfaces mismatches (a candidate meeting resolution but falling short on bandwidth, for instance) far more reliably than an unstructured, ad hoc comparison of sensor datasheets.

### Range/Resolution/Bandwidth Interaction (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">Interacting Sensor Selection Criteria (svg_diagram)</text>
<circle cx="220" cy="140" r="90" fill="#2b6cb0" opacity="0.25" stroke="#2b6cb0" />
<text x="160" y="90" font-size="12" fill="#2b6cb0" font-weight="bold">Range</text>
<circle cx="380" cy="140" r="90" fill="#c05621" opacity="0.25" stroke="#c05621" />
<text x="450" y="90" font-size="12" fill="#c05621" font-weight="bold">Resolution</text>
<circle cx="300" cy="220" r="90" fill="#38a169" opacity="0.25" stroke="#38a169" />
<text x="300" y="270" text-anchor="middle" font-size="12" fill="#38a169" font-weight="bold">Bandwidth</text>

<text x="300" y="155" text-anchor="middle" font-size="10" font-weight="bold">Wider range at fixed</text>

<text x="300" y="167" text-anchor="middle" font-size="10" font-weight="bold">bit-depth = coarser resolution</text>

<text x="235" y="195" text-anchor="middle" font-size="9">Higher bandwidth</text>

<text x="235" y="207" text-anchor="middle" font-size="9">often needs faster,</text>

<text x="235" y="219" text-anchor="middle" font-size="9">noisier sampling</text>

</svg>

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Sensor readings clip or fault during transients/disturbances | Range selected to nominal operating conditions without margin for off-nominal excursions |
| System behaves as if more precise than it actually is; unexplained systematic offsets | Resolution specification used as a proxy for accuracy during selection, without accounting for bias/calibration error |
| Unexplained low-frequency artifacts in sensor data | Sensor/sampling bandwidth insufficient for actual signal dynamics, with aliasing rather than mere attenuation resulting |
| Control loop performance limited despite adequate actuator/algorithm design | Sensor bandwidth insufficient to track the control loop's required update rate, becoming the limiting factor in closed-loop performance |
| Selected sensor meets one specification well but the system still underperforms | Selection process optimized one specification (e.g., resolution) in isolation without jointly validating range and bandwidth against actual task requirements |

**Next Steps**

- Accuracy, Precision, and Calibration Error Budgets
- Sensor Datasheet Interpretation and Specification Verification
- Nyquist Sampling Theorem and Anti-Aliasing Filter Design
- Sensor Interface Compatibility with DAQ and Bus Architectures
- Cost, Power, and Physical Constraint Tradeoffs in Sensor Selection
- Task-Derived Requirements Analysis for Sensor System Design