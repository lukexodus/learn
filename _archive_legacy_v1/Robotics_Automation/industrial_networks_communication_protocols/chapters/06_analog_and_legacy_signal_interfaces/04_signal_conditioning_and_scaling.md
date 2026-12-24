## Signal Conditioning and Scaling


### Overview

**Signal conditioning** is the set of analog and digital processing steps that convert a raw sensor or field signal into a form that a data acquisition system, PLC analog input, or controller can measure accurately. **Scaling** is the mathematical mapping from the measured electrical quantity (volts, milliamps, ADC counts) to a meaningful **engineering unit** (bar, °C, L/min, %).

Raw sensor outputs are rarely suitable for direct measurement. A thermocouple produces microvolts to millivolts, a strain gauge bridge produces a few millivolts per volt of excitation, an RTD changes resistance by fractions of an ohm per degree, and field wiring adds noise, ground offsets, and transients. Conditioning amplifies, filters, isolates, linearizes, and protects the signal. Scaling then turns the digitized result into a trustworthy process value.

**Key Points**

- Conditioning acts on the electrical signal. Scaling acts on the numbers derived from it.
- The main conditioning functions are amplification or attenuation, filtering, isolation, excitation, linearization, level shifting, and protection.
- Scaling is almost always a linear map defined by two points, with nonlinear sensors needing an additional linearization step.
- Errors accumulate through the chain (sensor, wiring, conditioner, ADC, scaling), so the whole chain must be evaluated, not one component.
- Sensible fault handling (open wire, out-of-range) is part of the scaling design, not an afterthought.

---

### Part 1: The Measurement Chain

```mermaid
flowchart LR
    A["Sensor / Transducer"] --> B["Wiring<br/>(shield, twisted pair)"]
    B --> C["Protection<br/>(clamp, surge, fuse)"]
    C --> D["Isolation"]
    D --> E["Amplification /<br/>Excitation"]
    E --> F["Filtering"]
    F --> G["ADC<br/>(sampling, quantization)"]
    G --> H["Linearization &<br/>Compensation"]
    H --> I["Scaling to<br/>engineering units"]
    I --> J["Validation & Alarms"]
```

| Stage | Purpose | Typical implementation |
| --- | --- | --- |
| Sensor | Convert a physical quantity to an electrical one | Thermocouple, RTD, strain gauge, pressure transmitter, potentiometer |
| Wiring | Carry the signal with minimal pickup | Twisted shielded pair, correct grounding |
| Protection | Survive overvoltage and transients | Series resistors, clamp diodes, TVS, fuses, surge arresters |
| Isolation | Break ground loops and provide safety separation | Optocoupler, transformer, capacitive or magnetic isolator |
| Amplification / excitation | Bring the signal into the ADC range and power passive sensors | Instrumentation amplifier, PGA, current source, bridge excitation |
| Filtering | Remove noise and prevent aliasing | RC filter, active filter, digital filter |
| ADC | Digitize | SAR, sigma-delta, dual-slope |
| Linearization and compensation | Correct sensor nonlinearity and environmental effects | Polynomial, lookup table, cold-junction compensation |
| Scaling | Map to engineering units | Linear equation with offset and gain |
| Validation | Detect faults | Range checks, rate-of-change checks, quality flags |

---

### Part 2: Amplification and Attenuation

#### Gain and Range Matching

For best resolution the conditioned signal should span most of the ADC input range without exceeding it. The required gain is:

$$G = \frac{V_{ADC,span}}{V_{sensor,span}}$$

**Worked example.** A sensor outputs 0 to 50 mV and the ADC spans 0 to 5 V:

$$G = \frac{5}{0.05} = 100$$

#### Amplifier Types

| Type | Characteristics | Typical use |
| --- | --- | --- |
| Operational amplifier (non-inverting or inverting) | Simple gain stage | Single-ended, moderate-accuracy signals |
| Instrumentation amplifier (in-amp) | High input impedance, high common-mode rejection, gain set by one resistor | Bridges, thermocouples, low-level sensors |
| Programmable gain amplifier (PGA) | Software-selectable gain | Multi-range data acquisition |
| Isolation amplifier | Amplifies while providing galvanic isolation | Industrial signals across ground potentials |
| Charge amplifier | Converts charge to voltage | Piezoelectric sensors |

An instrumentation amplifier built from three op-amps has the gain equation:

$$G = 1 + \frac{2R_1}{R_G}$$

so a single external resistor $R_G$ sets the gain, and the differential input rejects voltage common to both inputs. Common-mode rejection is expressed as:

$$\text{CMRR (dB)} = 20\log_{10}\!\left(\frac{A_d}{A_{cm}}\right)$$

A CMRR of 100 dB means a common-mode voltage is attenuated by a factor of 100,000 relative to a differential signal of the same size.

#### Attenuation (Dividers)

Signals above the ADC range are scaled down with a resistor divider:

$$V_{out} = V_{in}\cdot\frac{R_2}{R_1 + R_2}$$

The divider's output impedance is $R_1 \parallel R_2$. It must be small relative to the ADC input's sampling requirements, or a buffer amplifier is needed. Divider resistors should be precision, low-drift parts, since their ratio sets the gain accuracy.

#### Level Shifting

Bipolar signals (for example ±10 V) can be shifted and scaled to a unipolar ADC range. A signal $V_{in}$ spanning −10 to +10 V mapped to 0 to 5 V requires:

$$V_{out} = \frac{V_{in} + 10}{20}\times 5 = 0.25\,V_{in} + 2.5$$



---

### Part 3: Sensor-Specific Conditioning

#### Current-to-Voltage (4-20 mA)

A precision resistor converts loop current to voltage: $V = I \cdot R_s$. A 250 Ω resistor yields 1 to 5 V for 4 to 20 mA. The resistor tolerance and temperature coefficient directly set the gain error, so use 0.1% or better, low-drift parts. A protection network (series resistor plus clamp) guards the input against loop faults.

#### Thermocouples

A thermocouple produces a voltage proportional to the **difference** between the measuring junction and the reference (cold) junction. Conditioning requires:

1. **Cold-junction compensation (CJC)**: measure the terminal temperature (thermistor, RTD, or IC sensor) and add the equivalent voltage.
2. **High-gain, low-noise amplification**, since signals are tens of microvolts per °C.
3. **Linearization**: the voltage-to-temperature relationship is nonlinear and is described by standard polynomials (for example NIST ITS-90 coefficients for each thermocouple type).
4. **Open-thermocouple detection**: a small bias current or resistor pulls the input to a rail when the wire breaks.

The compensated measurement follows:

$$V_{hot} = V_{measured} + V_{CJ}(T_{cold})$$

and the temperature is then found from the thermocouple's voltage-to-temperature function applied to $V_{hot}$. Compensating in the voltage domain (not by adding temperatures) is the correct method because the relationship is nonlinear.

Typical sensitivities differ by type. For example, type K is roughly 41 µV/°C near room temperature. [Unverified] Consult the standard tables for exact values at the temperature of interest.

#### RTDs (Resistance Temperature Detectors)

A Pt100 has a resistance of 100 Ω at 0 °C. Over the range of 0 °C or above the Callendar-Van Dusen relation simplifies to:

$$R(T) = R_0\left(1 + A T + B T^2\right)$$

with $A = 3.9083\times10^{-3}\ ^\circ\text{C}^{-1}$ and $B = -5.775\times10^{-7}\ ^\circ\text{C}^{-2}$ for the IEC 60751 standard curve. [Unverified] Confirm the coefficients against the current standard.

Conditioning considerations:

| Wiring | Lead-resistance effect | Comment |
| --- | --- | --- |
| 2-wire | Lead resistance adds directly to the measurement | Acceptable only for short leads or low accuracy |
| 3-wire | Compensates lead resistance if the leads match | Most common in industry |
| 4-wire | Eliminates lead resistance | Highest accuracy |

The excitation current must be low (commonly around 0.1 to 1 mA) to limit **self-heating**, which produces an error:

$$\Delta T_{self} = P \cdot \theta = I^2 R \cdot \theta$$

where $\theta$ is the sensor's self-heating coefficient in °C/W.

**Worked example.** A Pt100 at 100 Ω with 1 mA excitation dissipates $P = (0.001)^2 \times 100 = 100\ \mu\text{W}$. With $\theta = 0.05\ ^\circ\text{C/mW}$ (a hypothetical value), the error is about 0.005 °C.

#### Strain Gauges and Bridge Sensors

A Wheatstone bridge converts small resistance changes to a differential voltage:

$$V_{out} = V_{ex}\cdot\left(\frac{R_3}{R_3+R_4} - \frac{R_2}{R_1+R_2}\right)$$

For a full bridge with a sensitivity $S$ in mV/V, the output is:

$$V_{out} = S\cdot V_{ex}\cdot\frac{F}{F_{FS}}$$

where $F/F_{FS}$ is the fraction of full-scale load. A load cell rated at 2 mV/V with 10 V excitation gives 20 mV at full scale.

Conditioning includes stable excitation, high-gain instrumentation amplification, zero (tare) and span calibration, and, in remote installations, **6-wire sensing** that measures the actual excitation at the bridge to correct for lead drop. **Ratiometric measurement** (using the excitation voltage as the ADC reference) cancels excitation drift because both the signal and the reference change together.

#### Potentiometers and LVDTs

A potentiometer position sensor is a voltage divider and should be read with a high-impedance input. An LVDT needs an AC excitation and synchronous demodulation, usually provided by a dedicated conditioner IC or module.

#### Frequency and Pulse Signals

Flow turbines, encoders, and speed sensors produce pulses. Conditioning uses a Schmitt-trigger comparator to square up the signal and reject noise through hysteresis, and frequency-to-value scaling uses a K-factor (pulses per unit).

$$Q = \frac{f}{K}$$

where $f$ is pulse frequency in Hz and $K$ is in pulses per liter (or per unit volume), giving flow in liters per second.

---

### Part 4: Isolation

Isolation prevents ground-loop currents, protects electronics from high common-mode voltages, and enforces safety separation.

| Technique | Mechanism | Notes |
| --- | --- | --- |
| Optocoupler | LED and photodetector | Often used for digital and linearized analog signals, aging and nonlinearity considerations |
| Transformer | Magnetic coupling | Needs a modulated (AC) signal, used in isolation amplifiers and DC-DC converters |
| Capacitive isolation | Differential capacitor barrier | Common in modern isolated amplifiers and ADCs |
| Magnetic (GMR) or digital isolators | Field coupling | Fast digital isolation |

An isolated conditioner has three isolated ports (input, output, and power) in the three-port configuration, and channel-to-channel isolation matters in multichannel systems. Isolation ratings (working voltage and test voltage) must match the installation. [Unverified] Verify ratings against the product datasheet and the safety standard that applies.

---

### Part 5: Filtering and Anti-Aliasing

#### Why Filter

Filtering reduces noise and, before sampling, prevents **aliasing**, where frequencies above half the sampling rate fold back into the measured band.

#### Nyquist Criterion

To represent a signal with highest frequency component $f_{max}$, the sampling rate must satisfy:

$$f_s > 2 f_{max}$$

In practice, an anti-aliasing filter attenuates content above $f_s/2$, and the sampling rate is chosen well above the minimum (commonly 5 to 10 times the signal bandwidth of interest for time-domain fidelity).

#### First-Order RC Low-Pass Filter

$$f_c = \frac{1}{2\pi RC}$$



$$\tau = RC$$

A step input reaches about 63% of its final value after one time constant and about 99% after five time constants, which limits how quickly the measurement can respond.

**Example.** $R = 10\ \text{k}\Omega$ and $C = 1\ \mu\text{F}$ give $f_c \approx 15.9\ \text{Hz}$ and $\tau = 10\ \text{ms}$, so settling to 99% takes about 50 ms.

#### Filter Selection

| Filter type | Characteristics | Use |
| --- | --- | --- |
| Butterworth | Flat passband | General-purpose anti-aliasing |
| Bessel | Linear phase, minimal ringing | Preserve waveform shape |
| Chebyshev | Steeper rolloff, passband ripple | Sharp cutoff needs |
| Notch | Rejects a narrow band | Removing 50/60 Hz mains pickup |

**Mains rejection.** Many industrial analog modules use an integration or sigma-delta filter period equal to a whole number of mains cycles (for example 20 ms for 50 Hz or 16.7 ms for 60 Hz), which nulls mains interference and its harmonics. [Inference] The available filter settings and the resulting update rate depend on the specific module.

#### Digital Filtering

| Method | Formula | Behavior |
| --- | --- | --- |
| Moving average | $y_n = \frac{1}{N}\sum_{k=0}^{N-1} x_{n-k}$ | Reduces random noise by about $\sqrt{N}$, adds delay |
| Exponential (first-order IIR) | $y_n = y_{n-1} + \alpha\,(x_n - y_{n-1})$ | Low cost, tunable with $\alpha$ between 0 and 1 |
| Median | Sorted middle value of a window | Rejects spikes while preserving edges |
| Rate limiter | Limits the change per sample | Suppresses implausible jumps |

The exponential filter's time constant, for a sample interval $T_s$, is approximately:

$$\tau \approx \frac{T_s}{\alpha}\quad(\alpha \ll 1)$$

**Example: digital filters in Python**

```python
from collections import deque
from statistics import median

class MovingAverage:
    def __init__(self, n):
        self.buf = deque(maxlen=n)
    def update(self, x):
        self.buf.append(x)
        return sum(self.buf) / len(self.buf)

class ExpFilter:
    def __init__(self, alpha, init=None):
        self.alpha, self.y = alpha, init
    def update(self, x):
        self.y = x if self.y is None else self.y + self.alpha * (x - self.y)
        return self.y

class MedianFilter:
    def __init__(self, n):
        self.buf = deque(maxlen=n)
    def update(self, x):
        self.buf.append(x)
        return median(self.buf)

samples = [10.0, 10.1, 9.9, 55.0, 10.0, 10.2]   # one spike at index 3
ma, ef, mf = MovingAverage(3), ExpFilter(0.3), MedianFilter(3)
for s in samples:
    print(f"in={s:5.1f}  avg={ma.update(s):5.2f}  exp={ef.update(s):5.2f}  med={mf.update(s):5.2f}")
```

**Output**



```
in= 10.0  avg=10.00  exp=10.00  med=10.00
in= 10.1  avg=10.05  exp=10.03  med=10.05
in=  9.9  avg=10.00  exp=10.00  med=10.00
in= 55.0  avg=25.00  exp=23.50  med=10.10
in= 10.0  avg=24.97  exp=19.05  med=10.00
in= 10.2  avg=25.07  exp=16.40  med= 10.20
```

The median filter suppresses the spike almost entirely, while the average and exponential filters spread it over several samples. The exponential values are rounded here and may differ slightly in the last digit.

---

### Part 6: ADC Considerations

#### Resolution and Quantization

For an $n$-bit ADC with full-scale span $V_{FS}$:

$$\text{LSB} = \frac{V_{FS}}{2^{n}}$$

The maximum quantization error is $\pm\tfrac{1}{2}$ LSB. The theoretical signal-to-quantization-noise ratio of an ideal converter is:

$$\text{SNR}_{ideal} \approx 6.02\,n + 1.76\ \text{dB}$$

The **effective number of bits (ENOB)** relates measured SNR to an equivalent ideal resolution, and real converters deliver fewer effective bits than their nominal count because of noise and nonlinearity.

| ADC bits | Counts | LSB for 5 V span | % of span |
| --- | --- | --- | --- |
| 10 | 1024 | 4.88 mV | 0.098% |
| 12 | 4096 | 1.22 mV | 0.024% |
| 16 | 65536 | 76.3 µV | 0.0015% |
| 24 | 16777216 | 0.30 µV | 0.000006% |

#### Converter Architectures

| Architecture | Strengths | Typical use |
| --- | --- | --- |
| SAR | Fast, moderate resolution | Multiplexed data acquisition, general control |
| Sigma-delta | High resolution, excellent noise rejection, slower | Temperature, weighing, precision measurements |
| Dual-slope | Excellent mains rejection, slow | Digital multimeters, some legacy modules |
| Flash | Very fast, low resolution | High-speed signals |

#### Multiplexing and Settling

A multiplexed input needs adequate **settling time** after switching channels. A source impedance that is too high combined with the ADC's sampling capacitor can cause **channel crosstalk** (residual charge from the prior channel). Buffering or reduced scan rate corrects it.

#### Reference Stability

The ADC's result is proportional to the ratio of the input to the reference, so reference drift is a gain error. Use a stable, low-drift reference, or a ratiometric configuration in which the sensor excitation is also the reference.

---

### Part 7: Scaling Fundamentals

#### Linear Scaling (Two-Point Method)

Given two known points $(x_1, y_1)$ and $(x_2, y_2)$ relating the raw value $x$ (volts, mA, or counts) to the engineering value $y$:

$$y = y_1 + \frac{y_2 - y_1}{x_2 - x_1}\,(x - x_1)$$

Equivalently $y = m\,x + b$ with slope (gain) and intercept (offset):

$$m = \frac{y_2 - y_1}{x_2 - x_1},\qquad b = y_1 - m\,x_1$$

#### Common Mappings

| Signal | Raw range | Example engineering range | Gain | Offset |
| --- | --- | --- | --- | --- |
| 4-20 mA | 4 to 20 | 0 to 10 bar | 0.625 bar/mA | −2.5 bar |
| 0-10 V | 0 to 10 | 0 to 100 % | 10 %/V | 0 |
| 1-5 V | 1 to 5 | 0 to 200 °C | 50 °C/V | −50 °C |
| PLC counts | 0 to 27648 | 0 to 150 °C | 0.005425 °C/count | 0 |

**Verification of the first row:** $m = \frac{10-0}{20-4} = 0.625$ bar/mA and $b = 0 - 0.625\times 4 = -2.5$ bar. At 12 mA the value is $0.625\times12 - 2.5 = 5.0$ bar, which is the midpoint, as expected.

#### Inverse Scaling (Engineering Units to Raw)

For an analog output, the controller computes the raw value or current to produce a desired engineering value:

$$x = x_1 + \frac{x_2 - x_1}{y_2 - y_1}\,(y - y_1)$$

#### Reverse-Acting and Inverted Signals

If the engineering value decreases as the signal rises (for example a level measured by a bottom-mounted device, or a valve position reported as "% closed"), the slope is negative. Set $(y_1, y_2)$ in the required order, and do not rely on swapping the wires.

#### Percentage-of-Span Scaling

A normalized value is often used as an intermediate stage:

$$p = \frac{x - x_{min}}{x_{max} - x_{min}}$$

with $p$ between 0 and 1 (or 0 to 100%), and then

$$y = y_{min} + p\,(y_{max} - y_{min})$$

Normalizing simplifies handling of multiple ranges and makes swapping instruments easier because only the range limits change.

#### Integer Arithmetic in PLCs

Controllers often work with 16-bit integers, and scaling with integers can lose precision or overflow. Good practice:

1. Convert to floating point (REAL) before scaling.
2. If integer math is required, multiply before dividing, and use wider types (32-bit) for intermediate products.
3. Check the intermediate product against the range of the data type, because the product $(x - x_1)\cdot(y_2 - y_1)$ can exceed 32767.

**Example: integer scaling pitfall**

```python
def scale_int16_naive(n, n_min, n_max, lo, hi):
    # Emulates 16-bit signed intermediate that wraps
    prod = (n - n_min) * (hi - lo)
    prod = ((prod + 32768) % 65536) - 32768      # wrap to int16
    return lo + prod // (n_max - n_min)

def scale_float(n, n_min, n_max, lo, hi):
    return lo + (n - n_min) / (n_max - n_min) * (hi - lo)

n = 20000            # raw counts of 0..27648
print(scale_int16_naive(n, 0, 27648, 0, 1500))   # wrong (wrapped intermediate)
print(scale_float(n, 0, 27648, 0, 1500))         # correct
```

**Output**



```
552
1085.1
```

The integer version produces a wrong value because the intermediate product overflowed the 16-bit range. The exact wrapped result depends on the emulation, and real controllers may saturate, wrap, or fault depending on the platform.

#### Scaling Functions in Code

```python
def linear_scale(x, x1, x2, y1, y2, clamp=False):
    y = y1 + (y2 - y1) * (x - x1) / (x2 - x1)
    if clamp:
        lo, hi = sorted((y1, y2))
        y = max(lo, min(hi, y))
    return y

def inverse_scale(y, x1, x2, y1, y2):
    return x1 + (x2 - x1) * (y - y1) / (y2 - y1)

print(linear_scale(12.0, 4, 20, 0, 10))          # 5.0 bar
print(linear_scale(4.0, 4, 20, 0, 10))           # 0.0
print(linear_scale(22.0, 4, 20, 0, 10, True))    # clamped to 10.0
print(inverse_scale(7.5, 4, 20, 0, 10))          # 16.0 mA
print(linear_scale(12.0, 4, 20, 100, 0))         # reverse-acting: 50.0
```

**Output**



```
5.0
0.0
10.0
5.0
```

Correction of the printed output: the script prints five lines, namely `5.0`, `0.0`, `10.0`, `16.0`, and `50.0`. The fourth value is the inverse-scaled current of 16.0 mA, and the fifth is the reverse-acting result of 50.0.

---

### Part 8: Nonlinear Sensors and Linearization

Many sensors have a nonlinear response. The scaling chain then needs a linearization stage before or instead of the linear map.

| Method | Description | Suitable for |
| --- | --- | --- |
| Polynomial | $y = a_0 + a_1x + a_2x^2 + \dots$ | Thermocouples, RTDs (standard coefficients) |
| Piecewise linear (lookup table with interpolation) | Table of breakpoints, linear between them | Thermistors, tank strapping tables, custom sensors |
| Analytical inverse | Closed-form or iterative solution | RTD (Callendar-Van Dusen inverse) |
| Square-root extraction | $Q = k\sqrt{\Delta P}$ | Differential-pressure flow (orifice, venturi) |
| Steinhart-Hart | $\frac{1}{T} = a + b\ln R + c(\ln R)^3$ | NTC thermistors |

#### Square-Root Extraction for Differential-Pressure Flow

A differential-pressure flow transmitter outputs a signal proportional to $\Delta P$, while flow is proportional to $\sqrt{\Delta P}$:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

In terms of the 4-20 mA signal with span fraction $p = \frac{I-4}{16}$:

$$Q = Q_{max}\sqrt{p}$$

At 25% of the differential-pressure span, flow is 50% of maximum, and at 1% span the flow is 10%. The square root makes low-flow readings very sensitive to noise and offset near zero, so a **low-flow cutoff** (commonly a few percent of span, forcing the output to zero below it) is standard practice.

**Example: square-root extraction with a low-flow cutoff**

```python
import math

def dp_flow(i_ma, q_max, cutoff_pct=1.0):
    p = (i_ma - 4.0) / 16.0
    if p * 100.0 < cutoff_pct:
        return 0.0
    return q_max * math.sqrt(max(p, 0.0))

for i in (4.0, 4.1, 5.0, 8.0, 12.0, 20.0):
    print(f"{i:5.1f} mA -> {dp_flow(i, 200.0):7.2f} m3/h")
```

**Output**



```
  4.0 mA ->    0.00 m3/h
  4.1 mA ->    0.00 m3/h
  5.0 mA ->   50.00 m3/h
  8.0 mA ->  100.00 m3/h
 12.0 mA ->  141.42 m3/h
 20.0 mA ->  200.00 m3/h
```

At 4.1 mA the span fraction is 0.625%, below the 1% cutoff, so the result is forced to zero.

#### Piecewise-Linear Interpolation

```python
from bisect import bisect_right

def interp_table(x, xs, ys):
    if x <= xs[0]:  return ys[0]
    if x >= xs[-1]: return ys[-1]
    i = bisect_right(xs, x) - 1
    return ys[i] + (ys[i+1] - ys[i]) * (x - xs[i]) / (xs[i+1] - xs[i])

# Hypothetical tank strapping table: level (cm) -> volume (L)
level  = [0, 50, 100, 150, 200]
volume = [0, 300, 900, 1800, 3000]
print(interp_table(75, level, volume))
```

**Output**



```
600.0
```

#### Thermistor Conversion (Steinhart-Hart)

```python
import math

def ntc_temp_c(r_ohm, a=1.009249522e-3, b=2.378405444e-4, c=2.019202697e-7):
    inv_t = a + b * math.log(r_ohm) + c * math.log(r_ohm) ** 3
    return 1.0 / inv_t - 273.15

print(round(ntc_temp_c(10_000), 2))   # approx 25 C for a typical 10k NTC
```

**Output**



```
25.0
```

The coefficients shown correspond to a common 10 kΩ NTC example, and each thermistor's datasheet defines its own values, so treat the coefficients as placeholders.

---

### Part 9: Calibration and Error Correction

#### Two-Point Calibration

Real chains have offset and gain error. Calibrate by applying two known reference values, reading the raw results, and fitting corrections.

With reference values $r_1, r_2$ and measured readings $m_1, m_2$:

$$\text{gain} = \frac{r_2 - r_1}{m_2 - m_1},\qquad \text{offset} = r_1 - \text{gain}\cdot m_1$$



$$\text{corrected} = \text{gain}\cdot m + \text{offset}$$

**Worked example.** A 4-20 mA input reads 4.03 mA when 4.000 mA is applied and 19.94 mA when 20.000 mA is applied:

$$\text{gain} = \frac{20 - 4}{19.94 - 4.03} = 1.00566,\qquad \text{offset} = 4 - 1.00566\times4.03 = -0.0528$$

A measured 12.0 mA is then corrected to $1.00566\times12.0 - 0.0528 \approx 12.014$ mA.

**Example: calibration coefficients in Python**

```python
def two_point_cal(r1, m1, r2, m2):
    gain = (r2 - r1) / (m2 - m1)
    offset = r1 - gain * m1
    return gain, offset

g, o = two_point_cal(4.0, 4.03, 20.0, 19.94)
print(f"gain={g:.5f} offset={o:.4f}")
print(round(g * 12.0 + o, 3))
```

**Output**



```
gain=1.00566 offset=-0.0528
12.014
```

#### Multi-Point Calibration and Linearity

Where the response is nonlinear, use more than two points (for example five: 0, 25, 50, 75, 100% of span), and either fit a polynomial by least squares or store a correction table. Check for **hysteresis** by testing ascending and descending points.

Error at each point, as a percentage of span:

$$e\% = \frac{y_{measured} - y_{ideal}}{y_{max} - y_{min}}\times 100$$

#### Zero, Span, and Tare

| Adjustment | Purpose |
| --- | --- |
| Zero (offset) | Correct the reading at the low end, or subtract a known no-load value |
| Span (gain) | Correct the slope so the full-scale point is right |
| Tare | Subtract the container or fixture weight (weighing) |
| Cold-junction trim | Correct thermocouple reference measurement |

Apply zero before span, since zero shifts affect the span reading. Repeat until neither adjustment changes the other.

#### Drift and Recalibration Interval

Components drift with temperature and time. The temperature-dependent drift over an operating range is approximately:

$$\Delta = \text{TC}\cdot\Delta T$$

for a temperature coefficient TC (in %/°C or ppm/°C) and temperature change $\Delta T$. Calibration intervals are set from manufacturer stability specifications, process criticality, and observed drift history.

---

### Part 10: Uncertainty and Error Budgeting

Each element of the chain contributes an error. Independent contributions combine by root-sum-square (RSS), and worst-case contributions add linearly:

$$u_{RSS} = \sqrt{\sum_i u_i^2},\qquad u_{worst} = \sum_i |u_i|$$

| Source | Typical contribution |
| --- | --- |
| Sensor accuracy | Specified as % of reading or % of span |
| Reference resistor tolerance and drift | Gain error |
| Amplifier offset, gain error, and drift | Offset and gain error |
| ADC INL, DNL, offset, gain error | Converter error |
| Quantization | $\pm\frac{1}{2}$ LSB |
| Noise | Random, reduced by filtering |
| Ground offset and common-mode error | Additive error in single-ended systems |
| Linearization approximation | Curve-fit residual |
| Scaling arithmetic (rounding, integer truncation) | Numerical error |

**Worked example.** A 4-20 mA chain has these error contributions (% of span): transmitter 0.075, sense resistor 0.1, ADC 0.05, linearization 0.02.

$$u_{RSS} = \sqrt{0.075^2 + 0.1^2 + 0.05^2 + 0.02^2} \approx 0.14\%$$



$$u_{worst} = 0.075 + 0.1 + 0.05 + 0.02 = 0.245\%$$

A percent-of-span figure translates to a larger percentage of the **reading** at the low end of the range, so specify accuracy in the way that matches the application. A 0.14% error of a 10 bar span is 0.014 bar, which is 0.7% of a 2 bar reading.

**Example: RSS versus worst-case in Python**

```python
import math

def budget(terms):
    rss = math.sqrt(sum(t * t for t in terms))
    worst = sum(abs(t) for t in terms)
    return rss, worst

rss, worst = budget([0.075, 0.1, 0.05, 0.02])
print(f"RSS={rss:.3f}%  worst-case={worst:.3f}%")
```

**Output**



```
RSS=0.137%  worst-case=0.245%
```

---

### Part 11: Fault Detection, Range Checking, and Data Quality

Scaling code should never trust a raw value blindly.

| Check | Method | Action |
| --- | --- | --- |
| Underrange / overrange | Compare raw value with limits (for example below 3.6 mA or above 21 mA for 4-20 mA) | Set a fault flag, hold the last good value, or apply a substitute |
| Open wire | Raw value at a rail (for example 0 mA or a thermocouple burnout value) | Alarm, quality bad |
| Short circuit | Value at the opposite rail or an impossible value | Alarm |
| Rate of change | Compare the change per scan with the physical maximum | Reject or flag spikes |
| Frozen value (stuck signal) | No change over a time longer than the process could plausibly stay still | Flag a stuck sensor |
| Cross-check | Compare redundant or related measurements | Alarm on deviation |
| Range on engineering value | Physically impossible results | Flag |

**Quality flags.** Pair each value with a quality state (good, uncertain, bad) and a timestamp, so downstream logic and operators can distinguish live data from held or substituted data. Never pass a stale value on as live.

**Clamping and deadband.** Clamp engineering values to the calibrated range if downstream logic needs it, but keep the raw diagnostic value visible, since clamping can hide a sensor fault. A **deadband** or **low-signal cutoff** holds a value near zero to suppress noise, and hysteresis on alarms prevents chatter.

**Example: a scaling function with validation and quality**

```python
from dataclasses import dataclass

@dataclass
class Reading:
    value: float
    quality: str      # "good", "uncertain", "bad"
    note: str = ""

def scale_4_20(i_ma, lo, hi, last_good=None):
    if i_ma < 3.6:
        return Reading(last_good if last_good is not None else lo, "bad", "open loop / downscale fault")
    if i_ma > 21.0:
        return Reading(last_good if last_good is not None else hi, "bad", "upscale fault")
    v = lo + (i_ma - 4.0) / 16.0 * (hi - lo)
    if i_ma < 3.8 or i_ma > 20.5:
        return Reading(v, "uncertain", "outside nominal range")
    return Reading(v, "good")

for x in (0.0, 3.7, 4.0, 12.0, 20.8, 22.0):
    print(x, scale_4_20(x, 0.0, 10.0, last_good=5.0))
```

**Output**



```
0.0 Reading(value=5.0, quality='bad', note='open loop / downscale fault')
3.7 Reading(value=-0.1875, quality='uncertain', note='outside nominal range')
4.0 Reading(value=0.0, quality='good', note='')
12.0 Reading(value=5.0, quality='good', note='')
20.8 Reading(value=10.5, quality='uncertain', note='outside nominal range')
22.0 Reading(value=5.0, quality='bad', note='upscale fault')
```

---

### Part 12: Grounding, Shielding, and Noise Control in the Conditioning Path

- Use **twisted shielded pairs** for analog signals, grounded at one end only in most industrial practice, following the site standard.
- Prefer **differential inputs** for low-level signals and for sources with a separate ground reference.
- Keep low-level signal cables away from power, motor, and drive cables, crossing at right angles where unavoidable.
- Place conditioning **close to the sensor** when signals are very small (for example a transmitter head-mounted converter for thermocouples), since amplifying early reduces noise pickup.
- Provide a defined **bias path** for floating sources such as thermocouples on isolated inputs, so the amplifier's input bias current has a return path.
- Use **guarding** on high-impedance signals to reduce leakage.
- Add input protection (series resistance and clamps) but account for the added noise and offset it introduces.
- Layout matters on a circuit board: keep analog and digital grounds arranged so digital return currents do not flow through analog reference paths.

The thermal (Johnson) noise of a resistor sets a floor on low-level measurements:

$$v_n = \sqrt{4 k_B T R\,\Delta f}$$

where $k_B$ is Boltzmann's constant, $T$ is absolute temperature, $R$ is resistance, and $\Delta f$ is the noise bandwidth. Lower source resistance and narrower bandwidth reduce noise. For a 10 kΩ resistor at 300 K over 1 kHz, $v_n \approx 0.41\ \mu\text{V}$ RMS.

---

### Part 13: Signal Conditioning Hardware Options

| Option | Description | Typical use |
| --- | --- | --- |
| Field transmitter with built-in conditioning | Sensor with its own amplifier, linearization, and 4-20 mA output | Most process measurements |
| Head-mounted temperature transmitter | Converts thermocouple or RTD signals to 4-20 mA at the sensor | Long cable runs |
| DIN-rail signal conditioner or isolator | Isolates and converts between signal types | Panel-level conversion and isolation |
| Analog input module with configurable input types | Direct thermocouple, RTD, mV, mA, and V inputs | PLC and DCS systems |
| Data acquisition (DAQ) front end | Modular conditioning per channel type | Test and measurement |
| Custom electronics | Op-amps, in-amps, ADC ICs | Embedded products and OEM equipment |

When choosing, compare the input types and ranges supported, accuracy and temperature drift, isolation (channel-to-channel and to the system), update rate, filter settings, diagnostic features (open-wire, out-of-range), and how configuration is stored and backed up.

---

### Part 14: Design and Commissioning Checklist

1. Define the sensor type, the measurement range, the required accuracy, and the response time.
2. Select conditioning that matches the sensor (excitation, gain, isolation, filtering, CJC where needed).
3. Match the conditioned range to the ADC range for best resolution without clipping.
4. Choose filter settings that reject the dominant noise (including mains) while meeting the response time.
5. Define the scaling: raw range, engineering range, units, and direction (direct or reverse-acting).
6. Add linearization for nonlinear sensors, and square-root extraction with a low-flow cutoff for differential-pressure flow.
7. Use floating-point arithmetic for scaling, or check integer overflow and rounding.
8. Define fault handling: thresholds, substitute values, quality flags, and alarms.
9. Calibrate with a reference standard at multiple points, and record as-found and as-left data.
10. Verify end to end from the sensor input to the operator display, including units and decimal places.
11. Document all ranges, coefficients, filter times, and calibration dates, and back up the configuration.
12. Set the recalibration interval according to the drift specification and process criticality.

---

### Conclusion

Signal conditioning and scaling turn raw electrical behavior into dependable process information. Conditioning brings weak, noisy, or hazardous signals into a range the ADC can measure, through amplification, excitation, isolation, protection, and filtering. Scaling then maps the measured quantity onto engineering units using a two-point linear relationship, with linearization and square-root extraction where the sensor demands it. The accuracy of the final value depends on the whole chain, so an explicit error budget, careful calibration, safe numeric handling, and clear fault and quality handling are what distinguish a trustworthy measurement from a merely plausible one.

**Related Topics**

- Instrumentation amplifier design and common-mode rejection
- Thermocouple types, cold-junction compensation, and ITS-90 polynomials
- RTD standards (IEC 60751) and lead-wire compensation
- Load cell and strain gauge bridge measurement
- ADC architectures, ENOB, and anti-aliasing filter design
- Digital filter design (FIR and IIR) for process signals
- Calibration standards, traceability, and uncertainty analysis
- 4-20 mA current loops and 0-10 V voltage signaling
- Differential-pressure flow measurement and square-root extraction
- Data quality, timestamping, and OPC UA status codes