## Signal Filtering and Noise Reduction


### Overview

Every analog measurement a PLC receives is the sum of the **true process signal** and unwanted **noise**. A PLC analog input module converts the field signal into an integer raw count, and a scaling step maps that count to engineering units (EU). Noise passes through both stages unless it is removed. Uncontrolled noise causes jittery displays, nuisance alarms, unstable PID outputs, wear on actuators, and false trips.

Noise control is a **layered defense**, and each layer is cheaper and more effective when the previous layer has done its job:

1. **Signal and installation choices:** signal type, cabling, shielding, grounding, isolation, routing.
2. **Module-level filtering:** analog front-end filters and converter filter settings.
3. **Program-level (digital) filtering:** moving average, first-order low-pass, median, rate limiting, deadbands.

**Key Points**

- Filtering is a **trade-off**: stronger noise reduction always costs response speed (lag) or introduces other artifacts.
- The best noise reduction is **preventing noise from coupling into the signal** in the first place. Software filters cannot recover information lost to aliasing or saturation.
- A filter must match the **noise type** (random, periodic line pickup, impulsive spikes, drift). No single filter is best for all of them.
- Filters in the program must run at a **fixed, known sample interval** to behave predictably.

### Noise Fundamentals

#### Common Noise Sources

| Source | Character | Typical cause |
| --- | --- | --- |
| Thermal (Johnson) noise | Broadband, random | Resistors and amplifier inputs; inherent to electronics |
| Quantization noise | Random-like, bounded by the converter step | Finite converter resolution |
| Line-frequency pickup | Periodic at 50/60 Hz and harmonics | Nearby AC wiring, transformers, lighting |
| Variable-frequency drive (VFD) switching noise | High-frequency bursts, kHz range and above | PWM switching edges radiating and conducting into cables |
| Relay/contactor switching transients | Impulsive spikes | Inductive loads switching |
| Ground-loop currents | Low-frequency offsets and hum | Different ground potentials connected through signal cable shields or commons |
| Crosstalk | Correlated with adjacent channels | Poor cable separation, shared conductors |
| Process noise | Real fluctuations of the measured variable | Turbulence, sloshing, pulsation, vibration, boiling |
| Sensor noise | Random or drifting | Transducer limitations, contamination, aging |
| Aliasing artifacts | Fake low-frequency signals | High-frequency content sampled too slowly |

**Key Point:** Process noise (such as turbulent flow or a sloshing tank level) is a real property of the measured variable. It may be filtered for control purposes but not eliminated by better wiring.

#### Noise Coupling Mechanisms

| Mechanism | How it enters | Primary countermeasure |
| --- | --- | --- |
| Capacitive (electric field) coupling | Voltage variations on nearby conductors couple through stray capacitance | Shielding; distance |
| Inductive (magnetic field) coupling | Changing current in nearby cables induces voltage in signal loops | Twisted pairs (small loop area); distance; routing at right angles |
| Conductive (common-impedance) coupling | Shared return paths or ground impedance carry other circuits' currents | Isolation; proper grounding; separate returns |
| Radiated coupling | Radio-frequency fields picked up by cables acting as antennas | Shielded cable; ferrites; filtering; enclosure practices |

#### Signal-to-Noise Ratio

$$\text{SNR}_{dB} = 20\log_{10}\!\left(\frac{V_{signal,rms}}{V_{noise,rms}}\right)$$

Reducing the noise amplitude by a factor of 10 improves SNR by 20 dB.

#### Quantization Noise

For an ideal converter with step size $\text{LSB}$, the quantization error is approximately uniformly distributed with RMS value:

$$\sigma_q = \frac{\text{LSB}}{\sqrt{12}}$$

For a 12-bit converter on a 0–10 V span, $\text{LSB} \approx 2.44\ \text{mV}$ and $\sigma_q \approx 0.70\ \text{mV}$. This is a floor that better wiring cannot remove; only higher effective resolution (or averaging of noisy, dithered samples) lowers it.

#### Common-Mode Rejection

Differential inputs reject noise that appears equally on both conductors. The figure of merit is the **common-mode rejection ratio**:

$$\text{CMRR}_{dB} = 20\log_{10}\!\left(\frac{A_{diff}}{A_{cm}}\right)$$

A higher CMRR means better rejection of ground potential differences and common-mode pickup. CMRR typically degrades with frequency, and with unbalanced source or wiring impedances.

### Layer 1: Signal Selection and Installation Practice

#### Choose Robust Signals

- **4–20 mA current loops** are preferred for industrial noise environments: a current source is largely insensitive to induced voltage and cable resistance, and the live zero supports wire-break detection.
- **Voltage signals (0–10 V)** are more susceptible to induced noise and voltage drop; keep cable runs short and well shielded.
- **Low-level sensors** (thermocouples in the millivolt range, RTDs, strain-gauge bridges) are highly noise-sensitive. Use dedicated input modules, differential connection, and short, shielded, twisted cables. Consider transmitters that convert the signal to 4–20 mA near the sensor.
- **Digital transmission** (fieldbus or smart devices) moves conversion into the field device and removes the analog cable as a noise path, though device-internal noise still applies.

#### Cabling, Shielding, and Grounding

- Use **twisted-pair, shielded** cable for analog signals; twisting cancels induced magnetic pickup and the shield provides electrostatic protection.
- **Ground the shield at one end** (commonly at the PLC/panel end) to avoid ground-loop currents through the shield, unless the module or cable manufacturer specifies a different scheme. At radio frequencies, some installations use a capacitor at the far end so the shield is grounded for high frequencies only. Follow the vendor installation guide.
- Keep **shield continuity** through junction boxes and terminal blocks; do not use shield drain wires as signal conductors.
- Maintain a **single, low-impedance reference grounding scheme** in the panel. Avoid daisy-chained grounds through sensitive circuits.
- **Route analog cables separately** from power, motor, and VFD output cabling. Use separate ducts or trays, maintain the separation recommended in the vendor and standards guidance, and cross power cables at 90° when crossing is unavoidable.
- Use **shielded, properly terminated motor cables** and VFD line/load filters per the drive manufacturer's guidance; drives are among the strongest noise sources in industrial panels.
- Suppress inductive loads (relay coils, solenoids) with **flyback diodes, RC snubbers, or varistors** as appropriate to the load type.

#### Isolation

Galvanic isolation breaks conductive noise paths and ground loops.

- Use **isolated analog modules** (channel-to-channel or channel-to-backplane) or external **signal isolators/conditioners**.
- Isolators are particularly useful when the sensor is grounded at a remote location, or where different ground potentials exist between field devices and the panel.
- Isolation ratings, topology, and bandwidth vary by product; check the data sheet.

#### Unused Inputs and Terminations

Unconnected voltage inputs can float and pick up arbitrary noise. Follow the module manual: some require shorting or terminating unused channels, others recommend disabling them in configuration. Disabling unused channels also shortens the module's update cycle on many designs.

### Layer 2: Module-Level Filtering

Analog input modules often provide filtering before and inside the converter. Availability and terminology vary by vendor and module.

#### Typical Module Features

| Feature | Effect |
| --- | --- |
| Analog anti-aliasing low-pass filter | Removes high-frequency content before sampling |
| Selectable 50 Hz / 60 Hz rejection (notch-type response) | Strongly attenuates line-frequency pickup and often its harmonics |
| Selectable filter cutoff/update rate | Lower cutoff gives less noise but slower response |
| Built-in averaging (multiple samples per update) | Reduces random noise |
| Integrating converter behavior | Averaging over an integer number of line cycles rejects that frequency |

**Key Points**

- **Match the module's line-frequency rejection setting** to the local mains frequency (50 or 60 Hz).
- A slower filter setting increases the module update time. Verify that the resulting update rate suits the process dynamics.
- Sigma-delta converters include digital filtering inherently; the configured filter determines the trade-off between noise and update speed. [Inference] Exact rejection figures and settling times differ by converter and module design; consult the data sheet.

#### External Analog Filtering

A simple RC low-pass has cutoff frequency:

$$f_c = \frac{1}{2\pi RC}$$

For example, $R = 1\ \text{k}\Omega$ and $C = 1\ \mu\text{F}$ give $f_c \approx 159\ \text{Hz}$.

Caution for PLC inputs: adding resistance in series with a voltage input forms a divider with the input impedance and can introduce gain error, and additions on current inputs interact with the shunt resistor. Prefer the module's built-in filters or a purpose-built external signal conditioner over ad hoc components, unless the manufacturer supports the modification.

### Sampling and Aliasing

A sampled system can only represent frequencies below the **Nyquist frequency**, half the sampling rate. To avoid ambiguity:

$$f_s > 2 f_{max}$$

Components above $f_s/2$ **fold back** into the measured band as false low-frequency signals (aliasing). Once aliased, the error cannot be removed by later digital filtering, because it looks like real low-frequency signal.

**Practical implications for PLCs:**

- The effective sampling interval is set by the module conversion cycle and the program's execution interval, not only by the converter chip.
- Fast disturbances (vibration, PWM ripple, pulsation) require an **analog filter before the converter**, a faster module, or a sampling rate high enough to capture them.
- Slowly varying process variables (temperature, level) rarely suffer from aliasing of the process itself, but can alias noise from drives and switching.

### Layer 3: Digital Filtering in the Program

#### Prerequisites for Reliable Program Filters

- Run filters in a **periodic (cyclic) task** with a fixed interval $T_s$. If the filter runs in a free-running scan whose duration varies, the effective time constant varies with it.
- Use **floating-point (`REAL`) arithmetic** for filter states so that small increments are not lost to truncation.
- **Initialize** the filter state with the first valid sample so startup does not produce a long transient from zero.
- **Freeze or reset** the filter when the input is faulted (wire break, out of range) so bad data does not pollute the state.

#### Filter Selection Guide

| Noise type | Recommended technique | Notes |
| --- | --- | --- |
| Random broadband noise | First-order low-pass (exponential filter) or moving average | Simple, effective; adds lag |
| 50/60 Hz pickup | Module line-rejection setting; moving average with window equal to a whole number of line periods | Averaging over whole cycles nulls the frequency |
| Isolated spikes / impulses | Median filter, spike rejection with persistence | Linear filters smear spikes rather than remove them |
| Sudden implausible jumps | Rate-of-change (slew) limiter | Limits physically impossible step changes |
| Small jitter around a steady value | Deadband / exception reporting on the output | Reduces display and logging chatter; does not reduce control noise |
| Noise on a derivative term | Filtered derivative in the PID | Prevents derivative kick and noise amplification |
| Narrowband interference at a known frequency | Notch filter (second-order/biquad) | More complex; needs a well-known frequency and fixed $T_s$ |

### First-Order Low-Pass (Exponential Moving Average)

#### Definition

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad 0 < \alpha \le 1$$

This is equivalent to $y_k = \alpha x_k + (1-\alpha)\,y_{k-1}$. It needs only one stored value and one multiply, making it the workhorse PLC filter.

#### Relation to Time Constant

For a desired filter time constant $\tau$ and sample interval $T_s$:

$$\alpha = \frac{T_s}{\tau + T_s} \qquad \text{(common approximation)}$$



$$\alpha = 1 - e^{-T_s/\tau} \qquad \text{(exact match to a continuous first-order response)}$$

For $T_s \ll \tau$, both give $\alpha \approx T_s/\tau$.

#### Frequency and Step Response

The continuous first-order low-pass has -3 dB cutoff:

$$f_c = \frac{1}{2\pi\tau}$$

and magnitude response:

$$|H(f)| = \frac{1}{\sqrt{1 + (2\pi f \tau)^2}}$$

The step response reaches about 63.2 % of the final change after $\tau$, and about 95 % after $3\tau$.

#### Noise Reduction for White Noise

For uncorrelated (white) noise, the output variance relative to the input variance is:

$$\frac{\sigma_{out}^2}{\sigma_{in}^2} = \frac{\alpha}{2 - \alpha}$$

An exponential filter is statistically comparable to an averaging window of about $N_{eq} = \frac{2-\alpha}{\alpha}$ samples.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, sans-serif" font-size="12">
<title>Noisy Step and First-Order Filter Response (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Noisy Step and First-Order Filter Response (svg_diagram)</text>
<line x1="90" y1="300" x2="700" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="300" x2="90" y2="50" stroke="#333" stroke-width="1.5" />
<text x="395" y="330" text-anchor="middle">Time</text>
<text x="30" y="175" text-anchor="middle" transform="rotate(-90 30 175)">Measured value</text>
<polyline fill="none" stroke="#c0c0c0" stroke-width="1.5" points="90,252 105,244 120,257 135,248 150,255 165,243 180,251 195,258 210,246 225,253 240,242 255,256 270,249 285,254 300,247 315,131 330,122 345,138 360,126 375,135 390,124 405,133 420,140 435,127 450,134 465,123 480,136 495,129 510,141 525,125 540,132 555,138 570,127 585,134 600,122 615,137 630,130 645,126 660,139 675,131 690,128" />
<polyline fill="none" stroke="#1a5fb4" stroke-width="2.5" points="90,250 300,250 330,216 360,192 390,174 420,162 450,153 480,146 510,142 540,138 570,136 600,134 630,133 660,132 690,132" />
<line x1="390" y1="300" x2="390" y2="174" stroke="#888" stroke-dasharray="5,4" />
<text x="392" y="292" fill="#555">t = step + tau (about 63 % of change)</text>
<line x1="300" y1="300" x2="300" y2="60" stroke="#888" stroke-dasharray="3,3" />
<text x="304" y="72" fill="#555">Process step</text>
<line x1="480" y1="90" x2="510" y2="90" stroke="#c0c0c0" stroke-width="2" />
<text x="516" y="94">Raw (noisy)</text>
<line x1="480" y1="110" x2="510" y2="110" stroke="#1a5fb4" stroke-width="3" />
<text x="516" y="114">Filtered (lag, less noise)</text>
</svg>

**Example: Design a filter for a pressure signal**

Given $T_s = 100\ \text{ms}$ and a desired $\tau = 1.0\ \text{s}$:

$$\alpha = \frac{0.1}{1.0 + 0.1} \approx 0.0909$$

- Cutoff frequency: $f_c = \frac{1}{2\pi \times 1.0} \approx 0.159\ \text{Hz}$
- Noise standard deviation ratio: $\sqrt{\frac{0.0909}{1.9091}} \approx 0.218$, so about a 78 % reduction of white-noise standard deviation
- Equivalent averaging window: $N_{eq} = \frac{1.9091}{0.0909} \approx 21$ samples
- Response to a step: about 95 % settled after roughly 3 s

**Output:** The signal is smoother by about a factor of 4.6 in noise amplitude, at the cost of about 3 s to settle after a real step change.

### Moving Average

#### Definition

$$y_k = \frac{1}{N}\sum_{i=0}^{N-1} x_{k-i}$$

**Properties:**

- For uncorrelated noise, the standard deviation is reduced by $\frac{1}{\sqrt{N}}$.
- The average delay is $\frac{N-1}{2}$ samples (linear phase, constant group delay).
- The step response is a linear ramp that fully settles after $N$ samples, unlike the exponential filter, which approaches its final value asymptotically.
- The magnitude response has **nulls** at frequencies $f = \frac{k}{N T_s}$ for integer $k \ge 1$.

#### Rejecting Line-Frequency Pickup

Choose the window duration $N T_s$ as an **integer multiple of the line period** so that the averaging window spans whole cycles and the line frequency cancels:

$$N T_s = \frac{k}{f_{line}}$$

For $f_{line} = 50\ \text{Hz}$ (period 20 ms) and $T_s = 10\ \text{ms}$, $N = 2$ gives one full cycle; for $f_{line} = 60\ \text{Hz}$ (about 16.67 ms) and $T_s = 1.667\ \text{ms}$, $N = 10$ spans one cycle. The alignment is only as good as the accuracy of the sample interval and of the actual mains frequency.

#### Running-Sum Implementation

$$S_k = S_{k-1} + x_k - x_{k-N}, \qquad y_k = \frac{S_k}{N}$$

The running sum uses constant computation per sample, but with floating-point values the accumulated rounding error can drift. Recompute the sum from the buffer periodically or use integer accumulation where possible.

#### Comparison of Linear Filters

| Property | Exponential (first-order) | Moving average |
| --- | --- | --- |
| Memory required | One value | $N$ values |
| Computation | One multiply-add | Running sum or $N$ additions |
| Step response | Exponential, never fully finished | Linear ramp, settles in $N$ samples |
| Line-frequency nulls | No (gradual roll-off) | Yes, when window fits whole cycles |
| Warm-up | Immediate (after initialization) | Needs $N$ samples to fill the buffer |
| Tuning | Single parameter $\tau$ | Single parameter $N$ |

### Median Filter

A median filter outputs the middle value of a sliding window of samples. It **removes isolated spikes** without smearing them into neighboring samples, and preserves step edges better than a linear filter of similar smoothing strength.

Properties:

- A window of $M$ samples (odd) rejects up to $\frac{M-1}{2}$ consecutive outliers.
- Adds a delay of roughly $\frac{M-1}{2}$ samples.
- Provides little reduction of random broadband noise on its own; it is often followed by a low-pass stage.

**Structured Text: median of three samples**

```iecst
FUNCTION_BLOCK FB_Median3
VAR_INPUT
    X      : REAL;
    Reset  : BOOL;
END_VAR
VAR_OUTPUT
    Y      : REAL;
END_VAR
VAR
    a, b, c : REAL;       // a = oldest, c = newest
    Primed  : BOOL;
END_VAR

IF NOT Primed OR Reset THEN
    a := X; b := X; c := X;
    Primed := TRUE;
ELSE
    a := b; b := c; c := X;
END_IF;

IF a <= b THEN
    IF b <= c THEN
        Y := b;
    ELSIF a <= c THEN
        Y := c;
    ELSE
        Y := a;
    END_IF;
ELSE
    IF a <= c THEN
        Y := a;
    ELSIF b <= c THEN
        Y := c;
    ELSE
        Y := b;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

### Exponential Filter Implementation

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    X      : REAL;              // input (raw or scaled)
    Ts     : REAL := 0.1;       // execution interval in seconds (must match task period)
    Tau    : REAL := 1.0;       // filter time constant in seconds; <= 0 disables filtering
    Hold   : BOOL;              // TRUE: freeze state (e.g., input faulted)
    Reset  : BOOL;              // TRUE: re-initialize to current input
END_VAR
VAR_OUTPUT
    Y      : REAL;
END_VAR
VAR
    Alpha  : REAL;
    Primed : BOOL;
END_VAR

IF (Tau <= 0.0) OR (Ts <= 0.0) THEN
    Alpha := 1.0;
ELSE
    Alpha := Ts / (Tau + Ts);
END_IF;

IF (NOT Primed) OR Reset THEN
    Y := X;
    Primed := TRUE;
ELSIF NOT Hold THEN
    Y := Y + Alpha * (X - Y);
END_IF;
END_FUNCTION_BLOCK
```

### Moving Average Implementation

```iecst
FUNCTION_BLOCK FB_MovAvg
VAR_INPUT
    X      : REAL;
    Reset  : BOOL;
END_VAR
VAR_OUTPUT
    Y      : REAL;
END_VAR
VAR CONSTANT
    N : INT := 10;
END_VAR
VAR
    Buf    : ARRAY[0..9] OF REAL;
    Idx    : INT;
    Count  : INT;
    Sum    : REAL;
    i      : INT;
END_VAR

IF Reset THEN
    Count := 0;
    Idx   := 0;
END_IF;

Buf[Idx] := X;
Idx := Idx + 1;
IF Idx >= N THEN Idx := 0; END_IF;
IF Count < N THEN Count := Count + 1; END_IF;

// Recompute the sum each time to avoid accumulated floating-point drift (N is small)
Sum := 0.0;
FOR i := 0 TO Count - 1 DO
    Sum := Sum + Buf[i];
END_FOR;

Y := Sum / INT_TO_REAL(Count);   // averages only the valid samples during warm-up
END_FUNCTION_BLOCK
```

Array size must match the constant `N`. Recomputing the sum from the buffer costs $N$ additions per execution but avoids drift; when only positions filled so far are used, warm-up averages over the valid samples.

### Rate-of-Change (Slew) Limiter

Limits how fast the filtered value may move per execution, rejecting physically implausible jumps while still following genuine changes.

$$y_k = y_{k-1} + \text{clamp}\big(x_k - y_{k-1},\ -R\,T_s,\ +R\,T_s\big)$$

where $R$ is the maximum allowed rate of change in EU per second.

```iecst
FUNCTION_BLOCK FB_SlewLimit
VAR_INPUT
    X       : REAL;
    MaxRate : REAL := 10.0;   // EU per second
    Ts      : REAL := 0.1;
    Reset   : BOOL;
END_VAR
VAR_OUTPUT
    Y       : REAL;
END_VAR
VAR
    Primed  : BOOL;
    Step    : REAL;
END_VAR

IF (NOT Primed) OR Reset THEN
    Y := X;
    Primed := TRUE;
ELSE
    Step := MaxRate * Ts;
    Y := Y + LIMIT(MN := -Step, IN := X - Y, MX := Step);
END_IF;
END_FUNCTION_BLOCK
```

**Caution:** If the limit is set tighter than the real process can change, the output lags reality and can mask genuine fast events (for example a real pressure surge). Set the limit from the physical maximum rate of the process, and keep unlimited copies of the value for safety or alarm functions.

### Spike Rejection with Persistence

A single outlier is treated as noise, while a jump that persists for several consecutive samples is accepted as real.

```iecst
FUNCTION_BLOCK FB_SpikeReject
VAR_INPUT
    X        : REAL;
    Thresh   : REAL := 20.0;   // deviation from last accepted value regarded as suspicious (EU)
    Persist  : INT  := 3;      // consecutive suspicious samples needed to accept the new level
END_VAR
VAR_OUTPUT
    Y        : REAL;
    Rejected : BOOL;
END_VAR
VAR
    Primed   : BOOL;
    Cnt      : INT;
END_VAR

IF NOT Primed THEN
    Y := X;
    Primed := TRUE;
    Cnt := 0;
ELSIF ABS(X - Y) > Thresh THEN
    Cnt := Cnt + 1;
    IF Cnt >= Persist THEN
        Y := X;             // sustained change: accept
        Cnt := 0;
        Rejected := FALSE;
    ELSE
        Rejected := TRUE;   // hold last accepted value
    END_IF;
ELSE
    Y := X;
    Cnt := 0;
    Rejected := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

### Combining Filters: A Practical Chain

A typical robust processing chain for a noisy process variable applies stages in this order:

```mermaid
flowchart LR
    A[Raw count] --> B[Range and fault check on raw value]
    B --> C[Scale to engineering units]
    C --> D[Spike removal: median or persistence]
    D --> E[Low-pass or moving average]
    E --> F[Optional slew limit]
    F --> G[Filtered PV to PID and control logic]
    C --> H[Lightly filtered or raw copy for alarms and safety]
    E --> I[Display copy with deadband for HMI and logging]
```

**Ordering rationale:**

1. **Fault checks on the raw value** first, so a wire break is detected immediately and not smoothed away.
2. **Spike removal before low-pass filtering**, because a linear filter spreads a spike over many samples, while a median or persistence check discards it cleanly.
3. **Low-pass or averaging** to reduce the remaining random noise.
4. **Deadband only on display or logging copies**, not on the control value (a deadband in the loop input creates a limit-cycle-prone dead zone).
5. Keep **separate outputs** for control, alarming, and display when their needs differ.

For non-linear stages (such as square-root extraction on a differential-pressure flow signal), filter the linear signal **before** the non-linear function to limit noise amplification, especially near low signal levels.

**Example: Chain implementation**

```iecst
// Executed in a fixed 100 ms cyclic task
ScaleIn(RawIn := AI_Raw, EUMin := 0.0, EUMax := 250.0);          // engineering units + Fault flag
Med(X := ScaleIn.EUOut, Reset := FALSE);                          // spike removal
LP(X := Med.Y, Ts := 0.1, Tau := 1.0, Hold := ScaleIn.Fault);     // low-pass, frozen on fault

PV_Control := LP.Y;                // to PID
PV_Alarm   := ScaleIn.EUOut;       // fast, lightly processed value for alarm logic
```

`ScaleIn`, `Med`, and `LP` are function block instances of scaling, median, and low-pass blocks like those shown above.

### Deadband (Exception Reporting)

A deadband updates a published value only when the input has moved by more than a set amount:

```iecst
IF ABS(X - Published) >= Deadband THEN
    Published := X;
END_IF;
```

Uses:

- Reducing HMI flicker, historian storage, and communication traffic.
- Suppressing tiny alarm chatter (combine with an alarm hysteresis).

Deadband does **not** reduce noise in the value used for control, and applying it to a controller's input can degrade control precision.

### Filtering in PID Control

- **Derivative term:** The derivative amplifies high-frequency noise. Most PID implementations include a **derivative filter** with a time constant related to the derivative time (commonly expressed as a filter factor); use it and tune it rather than disabling filtering.
- **Setpoint versus process variable:** Filter the **process variable**, not the setpoint, unless a setpoint ramp or filter is intended for smooth transitions.
- **Loop lag:** A filter adds phase lag inside the control loop and effectively increases dead time. A commonly used rule of thumb keeps the filter time constant well below the dominant process time constant (for example, a small fraction such as one-tenth or less), but this is application-dependent and should be verified during tuning.
- **Output noise:** Noise on the PV appears at the controller output through proportional gain; excessive output chatter wears valves and actuators and may also indicate the need for filtering or a lower gain.

### Notch and Higher-Order Filters

For narrowband interference at a known frequency (for example a specific vibration or resonance), a **second-order (biquad) notch** filter can be used:

$$y_k = b_0 x_k + b_1 x_{k-1} + b_2 x_{k-2} - a_1 y_{k-1} - a_2 y_{k-2}$$

- Coefficients depend on the notch frequency, bandwidth, and the sample interval $T_s$; they must be recalculated if $T_s$ changes.
- The notch frequency must be below the Nyquist frequency, and sample timing should be stable.
- Higher-order low-pass filters (for example Butterworth sections) give a sharper roll-off than first-order filters, at the cost of more computation, more states, and potentially more lag near the cutoff.

Advanced estimation methods such as **Kalman filters** combine a process model with measurements to estimate states optimally, and are used where model information is available and simple filters lag too much. They are less common in standard PLC programming and are typically found in motion, drive, or advanced-control contexts.

### Timing and Execution Considerations

```mermaid
sequenceDiagram
    participant Field as Field Signal plus Noise
    participant Mod as Module Filter and Converter
    participant Task as Fixed-Interval Program Task
    participant Ctl as PID and Logic
    Field->>Mod: Analog signal
    loop Every module update
        Mod->>Mod: Hardware filter, convert, update input buffer
    end
    loop Every task interval Ts
        Task->>Mod: Read latest raw count
        Task->>Task: Fault check, scale, spike removal
        Task->>Task: Low-pass or moving-average update
        Task->>Ctl: Publish filtered PV
    end
```

**Key Points**

- The filter sees only what the module delivers. If the module updates slower than the program task, the program filter runs on repeated values, and its effective smoothing differs from the design assumption.
- Total lag is the sum of module filter lag, module update delay, program filter lag, and task scheduling delay. Add these when estimating the effect on loop stability and alarm response.
- Execute filter blocks inside a **periodic task** with a known interval and pass that interval to the filter to compute coefficients.

### Verification and Commissioning

1. **Baseline noise measurement:** With the process steady, log the unfiltered value for a period and compute its standard deviation and peak-to-peak.
2. **Identify the noise type:** Look at the time trace. Regular oscillation at mains frequency points to line pickup, sharp isolated spikes point to switching transients, and random fuzz points to broadband noise. Correlate with equipment events (VFD starts, contactor operations).
3. **Fix the installation first:** Inspect shielding, grounding, routing, and terminations before increasing software filtering.
4. **Set module filter and line-frequency rejection.**
5. **Add the minimum program filtering** that meets the noise target.
6. **Step test:** Apply a known step (or make a real setpoint change) and measure the filtered response time against the requirement.
7. **Re-measure noise** after filtering and compare with the target.
8. **Record** the filter parameters ($\tau$, $N$, limits), the task interval, and the rationale for later maintenance.

**Example: Verification table**

| Measurement | Before filtering | After filtering | Requirement |
| --- | --- | --- | --- |
| Standard deviation (EU) | 0.80 | 0.17 | Below 0.25 |
| Peak-to-peak (EU) | 4.1 | 0.9 | Below 1.5 |
| 95 % step response time (s) | 0.1 | 3.1 | Below 5 |

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Periodic hum in the value at mains frequency | Line pickup, ground loop, wrong line-rejection setting | Set module 50/60 Hz rejection correctly; check shield grounding; use averaging over whole line cycles |
| Sharp random spikes | Switching transients, loose terminals, EMI from contactors or drives | Fix terminations and suppression at the source; add median or persistence rejection |
| Noise appears when a drive runs | VFD switching noise coupling into cabling | Separate routing; use drive filters and proper shielded motor cables; use isolators |
| Readings drift or offset changes with other equipment | Ground potential differences, ground loop | Use isolation; correct shield and reference grounding |
| Value sluggish and overshoots in control loop | Filter time constant too large, adding lag | Reduce $\tau$; move filtering to the module where lag is smaller; retune PID |
| Filtered value starts at zero and slowly rises after startup | Filter state not initialized to first sample | Initialize the state at first execution or after a reset |
| Filter behavior changes with program load | Filter runs in a variable-time scan | Move to a fixed-interval cyclic task; pass the true $T_s$ |
| Output stuck after a fault clears | Filter state held or slew limit too tight | Reset the filter on fault recovery; review limit settings |
| Rapid real changes are missed or delayed | Excessive filtering or aggressive slew limit | Relax the filter; keep a fast unfiltered copy for alarms and safety |
| Alarm chatter around the limit | Noise crossing the threshold repeatedly | Add alarm hysteresis and on-delay; filter the alarm signal lightly |
| Low-level signal too noisy even after software filtering | Sensor or cabling unsuitable for the environment | Use a local transmitter, isolators, differential shielded wiring |

### Design Best Practices

- **Fix noise at the source and the wiring first**; use software filtering as a final refinement.
- Use **differential, isolated, current-loop** connections in noisy plants.
- Match the module's **line-frequency rejection** to the local supply frequency.
- Use the **lowest filtering** that meets the noise requirement, because every filter adds lag.
- Use **median or persistence filtering for spikes** and **low-pass or averaging for random noise**.
- Execute filters in a **fixed-interval task**, and compute coefficients from the actual $T_s$.
- **Initialize, freeze, and reset** filter states deliberately around faults and startup.
- Maintain **separate signal paths** for control, alarming/safety, and display.
- Keep filter constants as **named configuration parameters**, not literals scattered through logic.
- **Document** filter settings and re-verify them after changes to sensors, wiring, module settings, or task intervals.
- For safety functions, do not rely on standard program filtering to satisfy integrity requirements; follow the applicable functional-safety design rules and use appropriately rated hardware.

### Common Pitfalls

- Trying to fix an installation problem (missing shield, ground loop) purely with heavy software filtering.
- Applying a linear low-pass to spikes and smearing them across many samples instead of removing them.
- Running an exponential filter in a scan with variable cycle time, causing an unpredictable effective time constant.
- Filtering before fault detection, hiding wire breaks and saturation.
- Putting a deadband on the PID input signal.
- Leaving line-frequency rejection at the wrong setting (50 Hz versus 60 Hz).
- Forgetting the added lag when tuning a PID loop or setting alarm delay times.
- Applying square-root or other non-linear functions before filtering, amplifying noise near the low end of range.
- Grounding the cable shield at both ends without considering ground-loop currents.
- Assuming a longer averaging window is always better without checking the response-time requirement.
- Using integer arithmetic for filter states, causing the filter to stall when small differences round to zero.

### Conclusion

Effective noise reduction combines prevention and processing. Choose robust signal types, install and ground cabling correctly, use isolation where ground potentials differ, and configure the module's filters for the local line frequency. Then add only as much program filtering as needed, using the right tool for the noise type: a median or persistence check for spikes, an exponential filter or moving average for random noise, whole-cycle averaging for line pickup, and slew limits or deadbands where appropriate. Because every filter trades noise for lag, verify the result with measured noise statistics and step-response tests, and keep unfiltered or lightly filtered copies of the signal for alarm and safety functions.

**Related Topics**

- Grounding, shielding, and EMC practices for instrumentation
- Signal isolators and analog signal conditioners
- Analog input module configuration and diagnostics
- Aliasing, sampling theory, and anti-aliasing design
- PID control tuning and derivative filtering
- Alarm management: hysteresis, on-delay, and deadbands
- Second-order filters, notch filters, and biquad design
- Kalman filtering and state estimation
- VFD installation and EMC guidelines
- High-speed and isochronous analog acquisition