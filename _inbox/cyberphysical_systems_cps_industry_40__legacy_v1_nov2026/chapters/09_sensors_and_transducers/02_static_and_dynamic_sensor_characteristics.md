## Static and Dynamic Sensor Characteristics


### Overview

A **sensor** converts a physical quantity (the *measurand*) into a usable signal, and a **transducer** more generally converts energy from one form to another. In Cyber-Physical Systems (CPS) and Industry 4.0, the quality of every downstream decision (closed-loop control, predictive maintenance, digital-twin synchronization) is bounded by how faithfully the sensor represents the measurand. That fidelity is described by two families of characteristics:

- **Static characteristics**: behavior when the measurand is constant or changes so slowly that transients are negligible. They describe the steady-state input-output relationship.
- **Dynamic characteristics**: behavior when the measurand changes with time. They describe how quickly and how faithfully the output tracks the input.

A sensor with excellent static specifications can still be unusable in a fast process if its dynamic response is slow, and a fast sensor can be useless if its static calibration is poor.

**Key Points**

- Static characteristics: transfer function, sensitivity, linearity, hysteresis, repeatability, resolution, threshold, dead band, offset, drift, saturation, range, and span.
- Dynamic characteristics: response time, time constant, rise time, settling time, overshoot, natural frequency, damping ratio, bandwidth, phase lag, and slew rate.
- Static behavior is captured by calibration curves; dynamic behavior is captured by differential equations, transfer functions, and frequency-response plots.
- Actual sensor behavior varies with temperature, installation, supply, and aging; datasheet values hold only under stated reference conditions.

---

### Terminology

| Term | Definition |
| --- | --- |
| Measurand | Physical quantity being measured |
| Input span | $x_{max} - x_{min}$ |
| Full-scale output (FSO) | Output difference between the upper and lower range limits |
| Transfer function | Relationship between input and output, $y = f(x)$ in the static case or $H(s) = Y(s)/X(s)$ in the dynamic case |
| Reference conditions | Environmental and supply conditions under which specifications are stated |

---

## Part I: Static Characteristics

### The Static Transfer Function

The static transfer function relates the steady-state output $y$ to the input $x$:

$$y = f(x)$$

An ideal linear sensor follows:

$$y = S\,x + y_0$$

where $S$ is the sensitivity and $y_0$ is the output at zero input (offset). Real sensors often follow a polynomial approximation:

$$y = a_0 + a_1 x + a_2 x^2 + \cdots + a_n x^n$$

Examples of inherently nonlinear transfer functions include thermistors (exponential), thermocouples (polynomial), and photodiodes (logarithmic over wide ranges).

### Sensitivity

**Sensitivity** is the slope of the transfer function:

$$S = \frac{dy}{dx}$$

For a linear sensor, $S = \Delta y / \Delta x$ is constant. For a nonlinear sensor, sensitivity varies across the range.

**Example**

A pressure transducer outputs 0.5 V at 0 bar and 4.5 V at 10 bar.

$$S = \frac{4.5 - 0.5}{10 - 0} = 0.4 \ \text{V/bar}$$

**Cross-sensitivity** describes unwanted response to a quantity other than the measurand, e.g., a strain gauge responding to temperature. Sensitivity to temperature is commonly specified as thermal zero shift and thermal span shift (%FS/°C).

### Range, Span, and Overrange

- **Range**: interval of the measurand over which specifications hold.
- **Span**: upper range value minus lower range value.
- **Overrange / proof limit**: maximum input applied without permanent change in performance.
- **Burst limit**: input at which physical damage occurs.
- **Turndown ratio**: ratio of maximum to minimum usable range, common for flow and pressure transmitters.

### Accuracy, Error, and Uncertainty

**Error** is the difference between indicated and true value:

$$e = x_m - x_t$$

Accuracy is commonly stated as a percentage of full scale (%FS) or of reading (%RD).

**Example**

A ±0.5 %FS sensor with a 0–200 °C range has an error bound of ±1.0 °C everywhere in its range. At a reading of 20 °C this is 5% of reading, whereas at 200 °C it is 0.5% of reading.

Total accuracy statements often bundle nonlinearity, hysteresis, and repeatability. Independent contributions can be combined by root-sum-square (RSS):

$$e_{total} = \sqrt{e_1^2 + e_2^2 + \cdots + e_n^2}$$

or conservatively by worst-case summation:

$$e_{total} = |e_1| + |e_2| + \cdots + |e_n|$$

RSS assumes independence; correlated errors can make RSS underestimate the total.

### Linearity (Nonlinearity)

**Nonlinearity** is the maximum deviation of the actual calibration curve from a reference straight line, usually expressed as a percentage of full-scale output:

$$NL_{\%FSO} = \frac{\Delta_{max}}{y_{FS}} \times 100\%$$

The reference line can be defined in several ways, and the reported value depends on the choice:

| Reference Line | Definition |
| --- | --- |
| **End-point** | Line joining the outputs at the range limits |
| **Best-fit (least squares)** | Line minimizing the sum of squared deviations |
| **Terminal-based** | Best-fit line constrained to pass through the end points' offsets |
| **Zero-based** | Best-fit line constrained to pass through the origin |

Always verify the datasheet's stated definition before comparing sensors.

### Hysteresis

**Hysteresis** is the difference in output at the same input value depending on whether the input is approaching from below (increasing) or above (decreasing). Sources include friction, elastic memory in mechanical elements, and magnetic domain effects.

$$H_{\%FSO} = \frac{\Delta_{h,max}}{y_{FS}} \times 100\%$$

```mermaid
flowchart LR
    A[Input increasing<br/>0 to FS] --> B[Upscale output curve]
    C[Input decreasing<br/>FS to 0] --> D[Downscale output curve]
    B --> E[Maximum vertical gap<br/>between curves at same input]
    D --> E
    E --> F[Hysteresis = gap / FSO x 100%]
```

### Repeatability and Reproducibility

- **Repeatability**: closeness of agreement of repeated measurements of the same input, same conditions, short time interval (same direction of approach).
- **Reproducibility**: closeness of agreement under changed conditions (different operator, time, location, or instrument).

Repeatability is typically quantified with the sample standard deviation:

$$s = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i - \bar{x})^2}$$

### Resolution, Threshold, and Dead Band

- **Resolution**: the smallest change in the measurand producing a detectable change in output.
- **Threshold**: the smallest input change from zero that produces a detectable output.
- **Dead band (dead zone)**: input range over which the output does not respond, commonly from friction or backlash.

For a digital signal chain with an $n$-bit ADC and span $V_{FS}$:

$$\text{LSB} = \frac{V_{FS}}{2^n}, \qquad \Delta x_{min} = \frac{\text{LSB}}{S}$$

Quantization error is bounded by ±½ LSB, with RMS value $\text{LSB}/\sqrt{12}$ for an ideal uniform quantizer.

### Zero (Offset) Error and Gain (Span) Error

| Error | Description | Effect on Transfer Function |
| --- | --- | --- |
| **Zero/offset error** | Non-zero output offset at zero input | Vertical shift |
| **Gain/span error** | Slope deviates from ideal | Rotation about the origin (or zero point) |
| **Combined** | Both present | Shift and rotation |

These two are systematic and correctable through two-point calibration.

### Drift, Stability, and Aging

**Drift** is a slow change in output at constant input over time.

- **Zero drift**: change of zero output.
- **Sensitivity (span) drift**: change of slope.
- **Thermal drift**: drift due to temperature, specified as a coefficient (e.g., %FS/°C).
- **Long-term stability**: change over months to years, usually specified per year and used to set the recalibration interval.

### Saturation

**Saturation** occurs when the output stops responding to further increase in the input beyond a limit, causing clipping. It may arise from the sensing element (e.g., magnetic saturation) or from the signal-conditioning electronics (amplifier rails, ADC full-scale).

### Noise

Noise is unwanted random fluctuation in the output. Common types:

- **Thermal (Johnson) noise**: $v_{n,rms} = \sqrt{4 k_B T R \,\Delta f}$
- **Shot noise**: arises from discrete charge carriers.
- **Flicker (1/f) noise**: dominates at low frequencies.
- **Quantization noise**: from the ADC.

Noise sets the practical lower bound of resolution regardless of ADC bit count.

### Summary Table of Static Characteristics

| Characteristic | Symbol / Metric | Typical Unit | Correctable by Calibration? |
| --- | --- | --- | --- |
| Sensitivity | $S$ | output/unit | Yes (gain) |
| Offset | $y_0$ | output | Yes |
| Nonlinearity | $NL$ | %FSO | Yes (multipoint/polynomial) |
| Hysteresis | $H$ | %FSO | Generally no |
| Repeatability | $s$ | measurand units | No |
| Resolution | $\Delta x_{min}$ | measurand units | No |
| Drift | rate | %FS/time | Only by recalibration |
| Thermal effects | TC | %FS/°C | Partially (compensation) |

### Static Calibration Procedure

A static calibration applies known reference inputs and records outputs.

1. Stabilize the sensor at reference conditions.
2. Apply reference inputs at multiple points across the range (commonly 5 to 11 points), ascending and then descending.
3. Repeat the cycle several times.
4. Fit a curve and compute sensitivity, nonlinearity, hysteresis, and repeatability.
5. Document the reference standard's uncertainty and traceability.

**Example**

```python
import numpy as np

# Reference inputs (bar) and sensor outputs (V): up-scale and down-scale runs
x = np.array([0, 2, 4, 6, 8, 10], dtype=float)
y_up   = np.array([0.502, 1.312, 2.121, 2.925, 3.722, 4.505])
y_down = np.array([0.510, 1.325, 2.134, 2.935, 3.729, 4.505])

# Least-squares (best-fit) line on the mean response
y_mean = (y_up + y_down) / 2
S, y0 = np.polyfit(x, y_mean, 1)
y_fit = S * x + y0

# Full-scale output using end points of the mean response
y_fs = y_mean[-1] - y_mean[0]

# Nonlinearity (%FSO) relative to best-fit line
nl = np.max(np.abs(y_mean - y_fit)) / y_fs * 100

# Hysteresis (%FSO)
h = np.max(np.abs(y_up - y_down)) / y_fs * 100

print(f"Sensitivity S = {S:.4f} V/bar, offset = {y0:.4f} V")
print(f"Nonlinearity  = {nl:.3f} %FSO")
print(f"Hysteresis    = {h:.3f} %FSO")
```

**Output**

The script prints the fitted sensitivity (about 0.40 V/bar), the offset (about 0.51 V), and small values for nonlinearity and hysteresis (each well below 0.5 %FSO for this dataset). Exact values depend on floating-point and library versions.

---

## Part II: Dynamic Characteristics

### Why Dynamics Matter

Static specifications assume the output has fully settled. In a real plant, the measurand varies: temperatures ramp, pressures pulse, vibrations oscillate. The sensor's output then lags, attenuates, or distorts the true signal. The resulting **dynamic error** can exceed static error in fast processes.

### Sensor Dynamic Models

Most sensors are modeled as linear time-invariant (LTI) systems described by an ordinary differential equation:

$$a_n \frac{d^n y}{dt^n} + \cdots + a_1 \frac{dy}{dt} + a_0 y = b_0 x(t)$$

Taking the Laplace transform gives the transfer function:

$$H(s) = \frac{Y(s)}{X(s)}$$

Sensors are classified by order: zero-order, first-order, second-order, and (less commonly) higher-order or time-delay systems.

### Zero-Order Sensors

The output follows the input instantaneously and proportionally:

$$y(t) = S\,x(t)$$

Examples: an ideal potentiometer or resistive divider at low frequencies. No dynamic error is present within the model, although every real device has some lag outside the modeled bandwidth.

### First-Order Sensors

A first-order sensor obeys:

$$\tau \frac{dy}{dt} + y = S\,x(t)$$

with transfer function:

$$H(s) = \frac{S}{\tau s + 1}$$

where $\tau$ is the **time constant**. Typical examples: thermocouples and RTDs in thermowells, thermistors, RC-filtered inputs, and some humidity sensors.

#### Step Response

For a step input of magnitude $X_0$ starting from zero:

$$y(t) = S X_0\left(1 - e^{-t/\tau}\right)$$

| Time | Fraction of Final Value |
| --- | --- |
| $t = \tau$ | 63.2% |
| $t = 2\tau$ | 86.5% |
| $t = 3\tau$ | 95.0% |
| $t = 4\tau$ | 98.2% |
| $t = 5\tau$ | 99.3% |

Derived timing metrics:

- **Rise time (10% to 90%)**: $t_r \approx 2.2\,\tau$
- **Settling time (2% band)**: $t_s \approx 3.9\,\tau$ (commonly approximated as $4\tau$)

#### Frequency Response

For sinusoidal input at angular frequency $\omega$:

$$|H(j\omega)| = \frac{S}{\sqrt{1 + (\omega\tau)^2}}, \qquad \phi(\omega) = -\arctan(\omega\tau)$$

The **−3 dB bandwidth** (half-power point) is:

$$f_{-3dB} = \frac{1}{2\pi\tau}$$

**Example**

A thermocouple in a thermowell has $\tau = 5$ s. Its −3 dB bandwidth is $1/(2\pi \cdot 5) \approx 0.032$ Hz. A temperature oscillation with a period of 10 s ($f = 0.1$ Hz) yields:

$$\frac{|H|}{S} = \frac{1}{\sqrt{1 + (2\pi \cdot 0.1 \cdot 5)^2}} \approx 0.303$$

The sensor reports only about 30% of the true oscillation amplitude, with a phase lag of $\arctan(3.14) \approx 72°$.

#### Ramp Response and Lag Error

For a ramp input $x(t) = R\,t$ (rate $R$), the steady-state output lags the input by a constant time $\tau$, producing a steady-state error:

$$e_{ss} = R\,\tau$$

This is a frequent source of error in heating or cooling transients.

### Second-Order Sensors

A second-order sensor is described by:

$$\frac{1}{\omega_n^2}\frac{d^2 y}{dt^2} + \frac{2\zeta}{\omega_n}\frac{dy}{dt} + y = S\,x(t)$$

with transfer function:

$$H(s) = \frac{S\,\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$$

where $\omega_n$ is the **undamped natural frequency** and $\zeta$ is the **damping ratio**. Typical examples: accelerometers (seismic mass-spring-damper), pressure sensors with fluid-filled lines, force sensors, and microphones.

#### Damping Regimes

| Damping Ratio | Regime | Step Response |
| --- | --- | --- |
| $\zeta = 0$ | Undamped | Sustained oscillation at $\omega_n$ |
| $0 < \zeta < 1$ | Underdamped | Oscillatory, decaying, overshoot |
| $\zeta = 1$ | Critically damped | Fastest response without overshoot |
| $\zeta > 1$ | Overdamped | Slow, non-oscillatory |

For the underdamped case, the damped natural frequency and overshoot are:

$$\omega_d = \omega_n\sqrt{1 - \zeta^2}$$



$$M_p = \exp\left(\frac{-\pi\zeta}{\sqrt{1-\zeta^2}}\right) \times 100\%$$

Approximate 2% settling time for underdamped systems:

$$t_s \approx \frac{4}{\zeta\,\omega_n}$$

The peak time is:

$$t_p = \frac{\pi}{\omega_d}$$

**Example**

An accelerometer has $\zeta = 0.7$. Then:

$$M_p = \exp\left(\frac{-\pi \cdot 0.7}{\sqrt{1-0.49}}\right) \approx 4.6\%$$

A damping ratio near 0.7 is widely used in instrument design because it gives a flat amplitude response over the widest bandwidth with modest overshoot (a commonly cited design guideline).

#### Frequency Response

$$|H(j\omega)| = \frac{S}{\sqrt{\left(1 - r^2\right)^2 + (2\zeta r)^2}}, \qquad r = \frac{\omega}{\omega_n}$$



$$\phi(\omega) = -\arctan\left(\frac{2\zeta r}{1 - r^2}\right)$$

For lightly damped sensors, a **resonance peak** appears near $\omega_n$; the usable bandwidth is generally restricted to a fraction of $\omega_n$ (often stated as roughly 20 to 30% for lightly damped devices, depending on the permitted amplitude error).

```mermaid
flowchart TD
    A[Sensor Dynamic Model] --> B{Order}
    B --> C[Zero-order<br/>Instantaneous, y = S x]
    B --> D[First-order<br/>Parameter: tau]
    B --> E[Second-order<br/>Parameters: wn, zeta]
    D --> D1[No overshoot<br/>Exponential approach]
    E --> E1{Damping ratio zeta}
    E1 --> E2[zeta less than 1<br/>Overshoot and ringing]
    E1 --> E3[zeta equal 1<br/>Critical damping]
    E1 --> E4[zeta greater than 1<br/>Sluggish]
```

### Time-Delay (Dead-Time) Behavior

Some sensing arrangements exhibit pure transport delay $T_d$ (e.g., a sample line carrying gas to an analyzer, or a long impulse line):

$$H(s) = S\,e^{-sT_d}$$

Dead time reduces phase margin in feedback loops and is difficult to compensate, so it is a major concern in control design.

### Summary of Dynamic Parameters

| Parameter | Definition | Applies To |
| --- | --- | --- |
| Time constant $\tau$ | Time to reach 63.2% of final step value | First-order |
| Rise time $t_r$ | Time from 10% to 90% of final value | 1st and 2nd order |
| Settling time $t_s$ | Time to remain within a tolerance band (e.g., 2%) | 1st and 2nd order |
| Overshoot $M_p$ | Peak exceedance above final value | Underdamped 2nd order |
| Natural frequency $\omega_n$ | Undamped oscillation frequency | 2nd order |
| Damping ratio $\zeta$ | Measure of energy dissipation | 2nd order |
| Bandwidth | Frequency range with amplitude within tolerance (often −3 dB) | All |
| Phase lag | Angular delay between input and output sinusoid | All |
| Slew rate | Maximum rate of change of output | Electronics in signal chain |
| Dead time $T_d$ | Pure transport delay | Delay systems |

### Simulating Dynamic Response

**Example**

```python
import numpy as np
import matplotlib.pyplot as plt
from scipy import signal

# First-order sensor: tau = 2 s, S = 1
tau = 2.0
sys1 = signal.TransferFunction([1.0], [tau, 1.0])

# Second-order sensor: wn = 2*pi*50 rad/s, zeta = 0.7
wn = 2 * np.pi * 50
zeta = 0.7
sys2 = signal.TransferFunction([wn**2], [1.0, 2 * zeta * wn, wn**2])

t1, y1 = signal.step(sys1, T=np.linspace(0, 12, 500))
t2, y2 = signal.step(sys2, T=np.linspace(0, 0.06, 1000))

fig, ax = plt.subplots(1, 2, figsize=(10, 3.5))
ax[0].plot(t1, y1); ax[0].axhline(0.632, ls="--"); ax[0].set_title("First-order step")
ax[1].plot(t2, y2); ax[1].set_title("Second-order step (zeta = 0.7)")
for a in ax:
    a.set_xlabel("Time (s)"); a.grid(True)
plt.tight_layout()
plt.show()

# Frequency response (Bode) of the first-order sensor
w, mag, phase = signal.bode(sys1)
f_3db = 1 / (2 * np.pi * tau)
print(f"-3 dB bandwidth = {f_3db:.4f} Hz")
```

**Output**

The first plot shows the first-order curve crossing the dashed 63.2% line near $t = 2$ s. The second plot shows a small overshoot (about 4.6%) followed by rapid settling. The printed bandwidth is approximately 0.0796 Hz. Plot appearance depends on the plotting backend.

### Measuring Dynamic Characteristics Experimentally

| Test | Method | Parameters Extracted |
| --- | --- | --- |
| **Step test** | Apply a sudden input change (e.g., plunge a temperature probe into a bath) | $\tau$, $t_r$, $t_s$, $M_p$, $\zeta$, $\omega_d$ |
| **Frequency sweep** | Apply sinusoidal inputs across frequencies and record amplitude and phase | Bandwidth, resonance, phase lag |
| **Impulse / shock test** | Apply a brief pulse (e.g., hammer strike for accelerometers) | $\omega_n$, $\zeta$ |
| **Random / chirp excitation** | Broadband input with spectral analysis | Full transfer function estimate |

For step tests of first-order devices, a practical estimate is to fit $\ln(1 - y/y_\infty)$ versus $t$; the slope is $-1/\tau$.

### Dynamic Error and Compensation

- **Amplitude error** from attenuation near or above the bandwidth.
- **Phase error** (time lag), harmful in feedback control and in time-synchronized multi-sensor fusion.
- **Distortion** of non-sinusoidal signals when different harmonics experience different gain and phase.

Compensation strategies:

- **Choose faster hardware**: thinner thermowell, exposed-junction thermocouple, higher-frequency accelerometer.
- **Inverse filtering / lead compensation**: apply a digital filter approximating $1/H(s)$ over a limited band. Noise amplification is a risk, so band-limit the compensator.
- **Model-based estimation**: Kalman filters or observers that incorporate the sensor's dynamic model.
- **Time stamping and alignment**: correct for known delays before fusing multiple sensors.

**Example: Digital lead compensation of a first-order sensor**

For a first-order sensor with time constant $\tau$, a discrete-time estimate of the measurand from sensor output $y[k]$ sampled at period $T_s$ can be written using a backward difference:

$$\hat{x}[k] = y[k] + \tau\,\frac{y[k] - y[k-1]}{T_s}$$

This recovers the input under the ideal first-order assumption but amplifies noise, so it is typically paired with a low-pass filter.

---

## Interaction of Static and Dynamic Effects in CPS

### Signal Chain View

```mermaid
flowchart LR
    A[Measurand x t] --> B[Sensing element<br/>Static: S, NL, H<br/>Dynamic: tau or wn, zeta]
    B --> C[Signal conditioning<br/>Gain, offset, filter bandwidth]
    C --> D[ADC<br/>Resolution, sampling rate, anti-alias filter]
    D --> E[Digital processing<br/>Calibration, compensation]
    E --> F[Fieldbus / IIoT gateway<br/>Latency, jitter]
    F --> G[Controller / Edge / Digital twin]
```

The effective dynamic behavior is the **cascade** of the sensor, conditioning filter, anti-aliasing filter, sampling, and communication latency. For cascaded first-order stages with time constants $\tau_1, \tau_2, \ldots$, a rough estimate of the overall response time is often computed as an RSS combination (an approximation whose validity depends on the stage dynamics):

$$t_{r,total} \approx \sqrt{t_{r,1}^2 + t_{r,2}^2 + \cdots}$$

### Sampling Considerations

- The Nyquist criterion requires $f_s > 2 f_{max}$ for the signal content of interest.
- An **anti-aliasing filter** must attenuate content above $f_s/2$; its own dynamics contribute phase lag.
- In practice, sample at several times the highest frequency of interest (a commonly cited guideline is 5 to 10 times) to preserve waveform shape and simplify filtering.

### Sensor Selection Example

A press-line monitoring application must detect impact events with a rise time of about 1 ms using a piezoelectric accelerometer.

- **Static**: adequate range for expected peak acceleration with headroom before saturation; acceptable sensitivity for the required resolution.
- **Dynamic**: resonant frequency well above the highest frequency of interest. A common rule of thumb is a natural frequency at least 3 to 5 times the highest frequency component, which limits amplitude error near the top of the band.
- **Signal chain**: ADC sample rate at least 10 kHz or higher, and a conditioning bandwidth that does not slow the 1 ms event.

### Industry 4.0 Relevance

- **Closed-loop control**: dynamic lag reduces phase margin and can destabilize a loop; quantization and dead band can cause limit cycling.
- **Predictive maintenance**: the sensor's bandwidth must cover fault-signature frequencies (e.g., bearing defect frequencies), and static drift must be distinguished from genuine degradation.
- **Digital twins**: the twin should model or compensate the sensor's static and dynamic characteristics, otherwise measurement artifacts are misinterpreted as process behavior.
- **Sensor fusion**: heterogeneous sensors have different bandwidths and delays; alignment and weighting by uncertainty are required.
- **Smart sensors**: IEEE 1451-style transducer electronic data sheets (TEDS) and IO-Link devices can carry calibration coefficients and metadata, enabling automatic static correction.

---

## Common Pitfalls

- Assuming datasheet accuracy applies to dynamic conditions; it typically describes static performance only.
- Ignoring thermowell or housing lag when specifying temperature response time.
- Comparing nonlinearity figures from different reference-line definitions.
- Selecting a resonant-type sensor (e.g., accelerometer) with too little frequency margin over the signal band.
- Quoting response time without stating the step size, medium, and flow velocity; these strongly affect measured values (for example, T90 in moving water versus still air).
- Treating a sensor as first-order when it has second-order or delay behavior.
- Compensating dynamics with an inverse filter without limiting noise amplification.
- Neglecting drift and recalibration intervals in long-lived CPS deployments.

**Conclusion**

Static characteristics describe how correctly a sensor maps a steady measurand to an output, encompassing sensitivity, linearity, hysteresis, repeatability, resolution, offset, drift, and range. Dynamic characteristics describe how well the sensor tracks a changing measurand, encompassing time constant, damping, natural frequency, bandwidth, phase lag, and dead time. Both must be evaluated against process requirements, and both interact with the rest of the signal chain (conditioning, sampling, communication) to determine the true quality of information delivered to a CPS.

**Related Topics**

- Measurement accuracy, precision, resolution, and range
- Sensor calibration and traceability
- Sensor linearization and temperature compensation
- Signal conditioning: amplification, filtering, and isolation
- Anti-aliasing and sampling theory
- Frequency-response analysis and Bode plots
- Kalman filtering and multi-sensor data fusion
- Sensor noise models and noise reduction
- Smart sensors, IEEE 1451, and IO-Link
- Thermal sensor dynamics: thermowell and probe response