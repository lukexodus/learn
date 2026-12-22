## Moving Average and Low Pass Filtering


### Overview

**Digital filtering** of analog signals reduces the effect of electrical noise, vibration, turbulence, quantization, and mains interference on values that a PLC reads from analog input modules. Two of the most widely used filters in PLC programs are the **moving average** (also called a boxcar or finite impulse response averaging filter) and the **first-order low pass filter** (also called an exponential filter, exponentially weighted moving average, or PT1 element).

Both filters smooth a noisy signal by attenuating high-frequency content. The price is **lag**: the filtered value responds more slowly to real changes in the process. Filter design is therefore a trade-off between noise reduction and responsiveness.

**Key Points**

- Noise on a scaled process value can cause unstable displays, alarm chatter, erratic control outputs (particularly through the derivative term of a PID controller), and false totalizer increments.
- A **moving average** of $N$ samples reduces uncorrelated random noise by roughly a factor of $\sqrt{N}$ and has a fixed, finite memory.
- A **first-order low pass filter** needs only one stored value and one tuning parameter (time constant) and is simple to implement.
- Both filters add delay. The delay must be small compared to the dynamics of the process and the control loop that uses the value.
- Filters must be executed at a **fixed, known sample interval**. Running a filter in the main scan, where the cycle time varies, makes the effective time constant vary.
- Filtering does not correct systematic errors (offset, gain, nonlinearity). It reduces random fluctuation only.
- Many analog input modules provide built-in averaging or filtering. Verify the module configuration so that filtering is not unintentionally applied twice, or applied where it is not wanted.
- Module behavior, available filter settings, and update rates differ between products. Confirm them in the manufacturer documentation.

### Why Filtering Is Needed

| Noise source | Typical characteristic | Typical remedy |
| --- | --- | --- |
| Electromagnetic interference from drives and contactors | Broadband or switching-related spikes | Shielding, grounding, and filtering |
| Mains interference (50 or 60 Hz and harmonics) | Narrowband periodic | Module integration time or rejection setting, shielding |
| Process turbulence (flow, level in agitated tanks) | Low-frequency random fluctuation | Damping in the transmitter or digital filter |
| Pulsation (reciprocating pumps) | Periodic at the pump frequency | Averaging over an integer number of pulsation periods, mechanical damping |
| Quantization (ADC resolution) | Step-like jitter at low signal levels | Averaging, dither, or accept |
| Sensor noise | Random, often near-white | Averaging or low pass filtering |
| Ground loops and common-mode voltage | Offsets and slow variation | Correct wiring and isolation (not a filtering problem) |

**Important:** filtering should not be used to hide wiring, grounding, or shielding problems. Fix the physical cause first where practical, and use filtering for residual noise.

### Signal Chain and Placement

```mermaid
flowchart LR
    A[Sensor and transmitter] --> B[Analog input module<br/>ADC, integration time,<br/>optional module filter]
    B --> C[Raw count]
    C --> D[Validity check]
    D --> E[Scaling to engineering units]
    E --> F[Digital filter<br/>moving average or low pass]
    F --> G[Filtered process value]
    G --> H[Control, alarms, HMI, historian]
```

A commonly used order of operations is: validity check, scaling, (optional) linearization or square root extraction, clamping, filtering, then alarm evaluation. The correct order is application-dependent. For strongly nonlinear functions such as a square root near zero, filtering **before** the nonlinear step can reduce noise amplification, whereas filtering after is simpler and often adequate.

| Filter location | Advantages | Disadvantages |
| --- | --- | --- |
| Transmitter damping | Applies to the local indication and the output | Fixed in the field instrument, adds lag to every consumer, harder to audit |
| Module filter | Hardware-based, no program code, often tuned to reject mains | Module-specific, affects update rate, parameters in hardware configuration |
| PLC program filter | Transparent, testable, adjustable, can differ per consumer | Requires correct code and a fixed sample time |
| HMI or historian filter | Only affects display or logging | Control logic does not see the filtered value |

Recommended practice is to document where each analog value is filtered and to avoid stacking filters unintentionally, because the total lag is the sum of the lags.

### Frequency-Domain Concepts

A signal can be viewed as a sum of sinusoids at different frequencies. A **low pass filter** passes low frequencies (the useful process information) and attenuates high frequencies (noise).

- The **cutoff frequency** $f_c$ is the frequency at which the filter's output amplitude falls to $1/\sqrt{2}$ (about 70.7 percent, or $-3$ dB) of the input amplitude.
- The **sampling frequency** $f_s = 1/T_s$ determines the highest frequency the sampled signal can represent. By the Nyquist criterion, frequency content above $f_s/2$ cannot be represented correctly and **aliases** into lower frequencies.
- A digital filter cannot remove aliasing after sampling. Anti-aliasing must be provided before or inside the ADC (for example by the module's integration time or hardware filter).

[Inference] Because PLC program filters operate on already-sampled data, a mains-frequency component that aliased in the ADC stage cannot be reliably removed by the program filter. Use the module's rejection settings for that purpose.

### First-Order Low Pass Filter (Exponential Filter, PT1)

#### Continuous-Time Model

The continuous first-order low pass filter with time constant $\tau$ obeys:

$$\tau\,\frac{dy}{dt} + y = x$$

where $x$ is the input and $y$ is the output. Its transfer function is:

$$G(s) = \frac{1}{\tau s + 1}$$

The cutoff frequency is:

$$f_c = \frac{1}{2\pi\tau}$$

The amplitude response at frequency $f$ is:

$$|G(f)| = \frac{1}{\sqrt{1 + (2\pi f \tau)^2}}$$

#### Discrete-Time Form

Using backward Euler discretization with sample time $T_s$:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1})$$



$$\alpha = \frac{T_s}{\tau + T_s}$$

Equivalent forms:

$$y_k = \alpha\,x_k + (1 - \alpha)\,y_{k-1}$$

The parameter $\alpha$ lies between 0 and 1. A small $\alpha$ gives heavy smoothing and a large lag. $\alpha = 1$ passes the input unchanged.

An alternative, exact-for-constant-input discretization (zero-order hold) is:

$$\alpha = 1 - e^{-T_s/\tau}$$

For $T_s \ll \tau$ the two expressions give nearly the same result. [Inference] The exact form is preferable when $T_s$ is not small compared with $\tau$.

#### Step Response

For a step change of size $\Delta$ at the input, the continuous filter output is:

$$y(t) = \Delta\left(1 - e^{-t/\tau}\right)$$

| Elapsed time | Fraction of step reached |
| --- | --- |
| $1\tau$ | 63.2 % |
| $2\tau$ | 86.5 % |
| $3\tau$ | 95.0 % |
| $4\tau$ | 98.2 % |
| $5\tau$ | 99.3 % |

A common rule of thumb is that the output settles to within about 1 percent after $4.6\,\tau$ and within about 0.7 percent after $5\,\tau$.

For the discrete filter, the number of samples to reach a fraction $p$ of a step is approximately:

$$n \approx \frac{\ln(1 - p)}{\ln(1 - \alpha)}$$

#### Worked Example

**Example**

A pressure signal is sampled every $T_s = 100$ ms. A filter time constant of $\tau = 1.0$ s is chosen.

$$\alpha = \frac{0.1}{1.0 + 0.1} = 0.0909$$

If the filtered value is currently 5.00 bar and the new sample is 5.20 bar:

$$y_k = 5.00 + 0.0909 \times (5.20 - 5.00) = 5.0182\ \text{bar}$$

**Output**

For a step from 5.00 to 6.00 bar at $t = 0$, the filtered output approaches 6.00 bar as follows (using the discrete form with $\alpha = 0.0909$):

| Sample $k$ | Time (s) | Filtered value (bar) |
| --- | --- | --- |
| 0 | 0.0 | 5.000 |
| 1 | 0.1 | 5.091 |
| 5 | 0.5 | 5.376 |
| 10 | 1.0 | 5.614 |
| 20 | 2.0 | 5.850 |
| 30 | 3.0 | 5.938 |

[Inference] Values are rounded and computed from the discrete recursion for illustration. At $t = \tau$ the discrete output is close to, but not exactly, the continuous value of 63.2 percent, because of the discretization.

#### Properties

| Property | Value |
| --- | --- |
| Memory | One stored value ($y_{k-1}$) |
| Parameters | Time constant $\tau$ (or $\alpha$) |
| Computation | One multiplication and two additions per sample |
| Response to a step | Exponential approach, no overshoot |
| Phase lag | Increases with frequency, up to $-90°$ |
| Initial condition | Should be initialized to the first sample to avoid a start-up transient |

### Moving Average Filter

#### Definition

A **simple moving average (SMA)** of window length $N$ outputs the arithmetic mean of the most recent $N$ samples:

$$y_k = \frac{1}{N}\sum_{i=0}^{N-1} x_{k-i}$$

#### Recursive (Running Sum) Form

Recomputing the full sum every sample is inefficient for large $N$. A running sum updates in constant time:

$$S_k = S_{k-1} + x_k - x_{k-N}$$



$$y_k = \frac{S_k}{N}$$

Floating-point rounding errors can accumulate in the running sum over long runtimes. [Inference] A common remedy is to recompute the sum from the buffer periodically (for example once per full buffer cycle), or to use an integer accumulator when the inputs are integer counts.

#### Delay and Response

An $N$-sample moving average has a **group delay** of:

$$\text{delay} = \frac{N - 1}{2}\,T_s$$

For a step input, the output ramps linearly from the old value to the new value over $N$ samples and then holds, with a total settling time of $N\,T_s$. There is no overshoot.

An equivalent first-order time constant that gives a similar smoothing of slowly varying signals is roughly:

$$\tau_{eq} \approx \frac{(N - 1)}{2}\,T_s$$

[Inference] This is an approximate equivalence for noise-smoothing comparisons only. The step responses differ in shape (linear ramp versus exponential).

#### Frequency Response

The amplitude response of an $N$-point moving average is:

$$|H(f)| = \left|\frac{\sin(\pi f N T_s)}{N\,\sin(\pi f T_s)}\right|$$

It has **nulls** (complete rejection) at frequencies:

$$f = \frac{k}{N\,T_s}, \qquad k = 1, 2, 3, \dots$$

This is a major practical advantage. If the window length covers an **integer number of periods** of a periodic disturbance, that disturbance is completely removed. For example, to reject 50 Hz interference, a window of $N\,T_s = 20$ ms (or a multiple of it) produces a null at 50 Hz. For 60 Hz the window should be a multiple of about 16.67 ms.

The sidelobes above the first null are relatively high (the attenuation outside the passband is modest and does not decrease monotonically), so the moving average is less effective than a low pass filter at suppressing broadband high-frequency noise in some cases. [Inference] The comparison depends on the chosen $N$ and $\tau$.

#### Noise Reduction

For uncorrelated (white) noise with standard deviation $\sigma$, averaging $N$ independent samples reduces the standard deviation of the output to:

$$\sigma_y = \frac{\sigma}{\sqrt{N}}$$

**Example**

A signal has random noise with $\sigma = 0.05$ bar. A 16-sample moving average gives:

$$\sigma_y = \frac{0.05}{\sqrt{16}} = 0.0125\ \text{bar}$$

The improvement assumes successive samples are uncorrelated. If the noise is slow (strongly correlated between samples), the reduction is smaller. [Inference] Real signals often contain both white and correlated noise components.

For the first-order filter with $\alpha$ the noise reduction for white noise is:

$$\frac{\sigma_y}{\sigma} = \sqrt{\frac{\alpha}{2 - \alpha}}$$

Setting this equal to the moving-average value gives an approximate equivalent smoothing:

$$\alpha \approx \frac{2}{N + 1}$$

**Example**

For $N = 16$, $\alpha \approx 2/17 = 0.118$. At $T_s = 100$ ms the corresponding time constant is $\tau = T_s(1 - \alpha)/\alpha \approx 0.75$ s.

#### Worked Example: Moving Average

**Example**

A 5-sample moving average of a level signal in percent. The latest five samples are 50.2, 49.8, 50.4, 49.9, 50.2.

$$y = \frac{50.2 + 49.8 + 50.4 + 49.9 + 50.2}{5} = \frac{250.5}{5} = 50.10\ \%$$

When the next sample 50.6 arrives, the oldest sample (50.2) is dropped:

$$S = 250.5 + 50.6 - 50.2 = 250.9, \qquad y = \frac{250.9}{5} = 50.18\ \%$$

### Comparison: Moving Average Versus First-Order Low Pass

| Aspect | Moving average (SMA) | First-order low pass (PT1) |
| --- | --- | --- |
| Stored data | $N$ samples plus a running sum | One value |
| Memory use | Grows with $N$ | Constant |
| Parameter | Window length $N$ | Time constant $\tau$ (or $\alpha$) |
| Step response | Linear ramp, settles exactly in $N\,T_s$ | Exponential, theoretically never fully settles |
| Overshoot | None | None |
| Delay | About $(N-1)T_s/2$ | About $\tau$ for slow signals |
| Periodic disturbance rejection | Complete at multiples of $1/(N T_s)$ | Gradual attenuation only |
| Spike influence | A single outlier affects the output for $N$ samples, then drops out completely | A single outlier decays exponentially and never fully disappears |
| Tuning | Integer steps | Continuous |
| Implementation complexity | Moderate (circular buffer) | Very low |
| Typical use | Pulsation or mains rejection, display smoothing, short buffers | General damping, loop signals, noisy transmitters |

```mermaid
flowchart TD
    A[Need to filter an analog signal] --> B{Is there a periodic disturbance<br/>with a known period?}
    B -- Yes --> C[Moving average with window<br/>equal to an integer number of periods]
    B -- No --> D{Is memory or code simplicity critical?}
    D -- Yes --> E[First-order low pass]
    D -- No --> F{Are occasional large spikes expected?}
    F -- Yes --> G[Consider median or rate-limit filter<br/>before averaging]
    F -- No --> H[First-order low pass<br/>or moving average per preference]
    C --> I[Verify lag against process and loop dynamics]
    E --> I
    G --> I
    H --> I
```

### Selecting Filter Parameters

#### Principle

Choose the **smallest** amount of filtering that gives acceptable noise reduction. Compare the added lag against:

- The dominant time constant or response time of the process.
- The control loop's closed-loop response and sample time.
- Alarm response time requirements (for example a safety-related limit with a maximum reaction time).
- The operator's perception requirements for the display.

#### Rule-of-Thumb Guidelines

| Consideration | Guideline |
| --- | --- |
| Control loop signal | Filter time constant should be much smaller than the process time constant, often a small fraction of it. [Inference] A common starting point is no more than about one tenth, to be validated for the loop. |
| Display only | Larger smoothing is acceptable, since it does not affect control. A separate display filter avoids slowing the control signal. |
| Alarm signal | Keep the lag within the allowed alarm reaction time. Consider deadband and on-delay timers instead of heavy filtering. |
| Totalizer input | Light filtering or none. Filtering does not change the integral of a constant flow, but it can change results near cutoffs and thresholds. |
| Safety-related function | Document filtering as part of the response-time budget. Safety instrumented functions generally require a defined, verified response time. |

#### Choosing $\alpha$ From a Desired Cutoff

To obtain a given cutoff frequency $f_c$ at sample time $T_s$:

$$\tau = \frac{1}{2\pi f_c}, \qquad \alpha = \frac{T_s}{\tau + T_s}$$

**Example**

Desired cutoff $f_c = 0.5$ Hz at $T_s = 50$ ms:

$$\tau = \frac{1}{2\pi \times 0.5} = 0.318\ \text{s}, \qquad \alpha = \frac{0.05}{0.318 + 0.05} = 0.136$$

#### Choosing $N$ to Reject a Periodic Disturbance

To reject a disturbance of frequency $f_d$ with a moving average at sample time $T_s$:

$$N = \frac{1}{f_d\,T_s}$$

and $N$ must be an integer.

**Example**

Reject a 50 Hz disturbance at $T_s = 2$ ms:

$$N = \frac{1}{50 \times 0.002} = 10$$

If $N$ is not an integer for the chosen $T_s$, adjust $T_s$ or use a window that is an integer multiple of the period as closely as the sample time allows. [Inference] A non-integer window leaves some residual of the disturbance.

### Sampling and Execution Considerations

The discrete formulas assume a **constant sample interval** $T_s$.

- **Cyclic interrupt task (recommended):** execute the filter in a time-driven task with a fixed period. The sample time is then exact and deterministic.
- **Main scan with variable cycle time:** if the filter runs in the main cycle, either measure the actual elapsed time and recompute $\alpha$ each call, or accept that the effective time constant varies with the scan time.
- **Slower-than-scan filtering:** if the signal source updates slower than the scan (for example a module with a conversion time of tens of milliseconds, or a networked value), execute the filter only when a new value arrives. Filtering the same stale value repeatedly effectively shortens the filter's time constant relative to the intended one.
- **Module update rate:** the analog module's conversion time and the number of enabled channels determine how often a new raw value is available. [Unverified] Update times vary by module and configuration. Consult the data sheet.

If the actual elapsed time between executions is $\Delta t$, a variable-step first-order filter uses:

$$\alpha = 1 - e^{-\Delta t/\tau}$$

This keeps the time constant correct regardless of timing variations.

### Implementation in IEC 61131-3

#### First-Order Low Pass Filter Function Block

**Example**

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    xIn      : REAL;            // Input value (engineering units)
    tauSec   : REAL := 1.0;     // Time constant in seconds (0 = bypass)
    tsSec    : REAL := 0.1;     // Sample time in seconds (execution interval)
    enable   : BOOL := TRUE;
    reset    : BOOL := FALSE;   // Re-initialize output to input
    hold     : BOOL := FALSE;   // Freeze output (for example when signal is invalid)
END_VAR
VAR_OUTPUT
    yOut     : REAL;
END_VAR
VAR
    alpha       : REAL;
    initialized : BOOL;
END_VAR

IF NOT enable OR tauSec <= 0.0 OR tsSec <= 0.0 THEN
    yOut := xIn;                 // Bypass
    initialized := FALSE;
ELSIF reset OR NOT initialized THEN
    yOut := xIn;                 // Initialize to avoid start-up transient
    initialized := TRUE;
ELSIF NOT hold THEN
    alpha := tsSec / (tauSec + tsSec);
    yOut := yOut + alpha * (xIn - yOut);
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- The block must be called once per sample interval, at the interval specified by `tsSec`.
- Initialization to the first input avoids a long ramp from zero at start-up or after re-enabling.
- Provide a `hold` input so that invalid or faulted samples (for example wire break) do not pollute the filter state. Pair with a quality flag and fault strategy.
- Time inputs are given as `REAL` seconds to avoid platform-dependent `TIME` conversions. [Unverified] `TIME` to `REAL` conversion functions and their units vary between platforms.
- Many platforms provide a built-in PT1 or `LAG` function block. Confirm the instruction name, parameter definitions, and discretization method in the documentation, and test its step response.

#### Moving Average Function Block (Circular Buffer)

**Example**

```iecst
FUNCTION_BLOCK FB_MovingAverage
VAR_INPUT
    xIn     : REAL;
    nWindow : INT := 10;         // Active window length, 1..100
    enable  : BOOL := TRUE;
    reset   : BOOL := FALSE;
    hold    : BOOL := FALSE;     // Do not accept new samples
END_VAR
VAR_OUTPUT
    yOut    : REAL;
    filled  : BOOL;              // TRUE once the window has been filled
END_VAR
VAR
    buf       : ARRAY[0..99] OF REAL;
    idx       : INT;
    count     : INT;
    sum       : REAL;
    n         : INT;
    i         : INT;
    recompCnt : INT;
END_VAR

// Limit window length to the array size
n := nWindow;
IF n < 1   THEN n := 1;   END_IF;
IF n > 100 THEN n := 100; END_IF;

IF NOT enable THEN
    yOut := xIn;
    count := 0; idx := 0; sum := 0.0; recompCnt := 0;
    filled := FALSE;
ELSE
    IF reset THEN
        FOR i := 0 TO 99 DO buf[i] := xIn; END_FOR;
        sum := xIn * INT_TO_REAL(n);
        count := n; idx := 0; recompCnt := 0;
    ELSIF NOT hold THEN
        IF count < n THEN
            // Window filling phase
            buf[idx] := xIn;
            sum := sum + xIn;
            count := count + 1;
        ELSE
            // Replace the oldest sample
            sum := sum - buf[idx] + xIn;
            buf[idx] := xIn;
        END_IF;

        idx := idx + 1;
        IF idx >= n THEN idx := 0; END_IF;

        // Periodic exact recomputation to remove accumulated rounding error
        recompCnt := recompCnt + 1;
        IF recompCnt >= 1000 AND count >= n THEN
            sum := 0.0;
            FOR i := 0 TO n - 1 DO sum := sum + buf[i]; END_FOR;
            recompCnt := 0;
        END_IF;
    END_IF;

    IF count > 0 THEN
        yOut := sum / INT_TO_REAL(count);
    ELSE
        yOut := xIn;
    END_IF;
    filled := count >= n;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- The output during the filling phase is the average of the samples collected so far, which avoids a start-up ramp from zero.
- If `nWindow` is changed while running, the buffer contents and `idx` no longer correspond to the new window length. Apply a `reset` when the window length changes, or restrict changes to when the filter is idle.
- The periodic recomputation uses a loop over `n` elements once per 1000 samples. Its scan-time cost is small for modest `n`, but on very small controllers it should be spread across scans. [Inference] The impact depends on the CPU and the value of `n`.
- Array size, loop behavior, and the cost of `FOR` loops depend on the platform. Check the documentation and cycle-time impact.
- For integer raw counts, filtering counts in a `DINT` accumulator avoids floating-point accumulation error. Divide at the end.

#### Using the Filters Together With Scaling

**Example**

```iecst
// Executed in a cyclic interrupt task at Ts = 100 ms
scaled := FC_ScaleLinear(
    rawIn  := INT_TO_REAL(PT101_Raw),
    rawMin := 0.0, rawMax := 27648.0,
    euMin  := 0.0, euMax  := 10.0);

fbLP(xIn    := scaled,
     tauSec := 1.0,
     tsSec  := 0.1,
     hold   := NOT PT101_Valid);

PT101_bar := fbLP.yOut;
```

`FC_ScaleLinear` stands for a linear scaling function as described in the topic on scaling raw counts to process values: it maps a raw count linearly onto the engineering range using two reference points.

### Advanced and Complementary Filters

#### Median Filter (Spike Rejection)

A **median filter** outputs the middle value of the last $N$ samples (typically $N = 3$, 5, or 7). It rejects isolated spikes completely and preserves step edges better than an average. It does not reduce Gaussian noise as effectively as an average.

**Example**

Samples: 10.1, 10.2, 25.0, 10.1, 10.2. Sorted: 10.1, 10.1, 10.2, 10.2, 25.0. The median is 10.2, whereas the mean would be 13.12.

A common combination is a median filter first (to remove spikes) followed by a low pass or moving average (to reduce residual noise).

#### Rate-of-Change Limiter (Slew Limiter)

A **rate limiter** restricts how fast the value may change per sample, to reject physically implausible jumps:

$$y_k = y_{k-1} + \text{LIMIT}\big(-\Delta_{max},\ x_k - y_{k-1},\ +\Delta_{max}\big)$$

where $\Delta_{max} = \dot{x}_{max}\,T_s$ is the largest credible change per sample. A permanent rate limit that is too tight makes the filter track real fast changes too slowly, and a persistent fault can lock the output away from the true value, so combine with a fault or timeout strategy.

#### Deadband (Hysteresis) on Display or Logging

A deadband updates the output only when the input moves by more than a defined threshold:

$$y_k = \begin{cases} x_k & |x_k - y_{k-1}| > \delta \\ y_{k-1} & \text{otherwise} \end{cases}$$

This reduces visible flicker and historian data volume but is not a smoothing filter, and it introduces a stair-step output.

#### Adaptive (Variable Time Constant) Filter

An adaptive filter uses a larger $\alpha$ (less smoothing) when the input moves by a large amount, so real changes pass quickly, and a smaller $\alpha$ when the change is small, so noise is suppressed:

$$\alpha_k = \begin{cases} \alpha_{fast} & |x_k - y_{k-1}| > \theta \\ \alpha_{slow} & \text{otherwise} \end{cases}$$

This improves the trade-off between noise and responsiveness for signals with infrequent large steps. [Inference] The threshold $\theta$ must be above the noise amplitude, or noise will repeatedly trigger the fast mode.

#### Second-Order and Higher Filters

Cascading two identical first-order stages gives a second-order low pass with steeper roll-off (about $-40$ dB per decade above the cutoff), at the cost of more lag and a different step response. Butterworth-type designs offer a flat passband. [Inference] Higher-order filters are less common in PLC programs and are typically implemented in dedicated function blocks or in drive and module firmware.

| Filter | Spike rejection | Noise reduction | Lag | Complexity |
| --- | --- | --- | --- | --- |
| First-order low pass | Poor | Good | Moderate | Very low |
| Moving average | Poor | Good | Moderate | Moderate |
| Median | Excellent | Moderate | Low | Moderate |
| Rate limiter | Good for implausible jumps | Low | Low | Low |
| Adaptive | Moderate | Good | Variable | Moderate |
| Cascaded first-order | Poor | Better roll-off | Higher | Low |

### Impact on Control Loops

Filtering the process variable inserts additional lag into the feedback path.

- The filter acts like an extra first-order lag in the loop. It reduces phase margin and may require a lower controller gain or a longer integral time to keep the loop stable. [Inference] The effect depends on the ratio of the filter time constant to the dominant process time constants.
- A filter that is slow relative to the process dynamics can cause sluggish disturbance rejection and limit-cycling.
- **Derivative action** amplifies noise, so PID implementations commonly include a derivative filter. A typical arrangement filters the derivative term with a time constant that is a fraction of the derivative time, for example $T_f = T_d / N_d$, where $N_d$ is a filter coefficient commonly in a range of several to tens. [Unverified] The default and permitted values depend on the controller implementation.
- If tuning was performed with one filter setting, changing the filter later changes loop behavior. Retune or verify after any change.
- Use a **separate, more heavily filtered copy** of the signal for the display and logging, and a lightly filtered copy for control.

### Behavior Under Fault and Special Conditions

| Condition | Risk | Recommended handling |
| --- | --- | --- |
| Start-up | Filter output starts at zero and ramps slowly | Initialize the filter state to the first valid sample |
| Wire break or invalid sample | Bad values contaminate the filter state | Use a `hold` input or exclude invalid samples, and raise a fault |
| Return to valid after fault | Stale filter state does not match the signal | Re-initialize (reset) the filter on recovery, or accept a controlled ramp |
| Mode change or setpoint step | Filter lag delays the displayed response | Consider bypassing or resetting the filter for known large changes |
| Large real step | Operator sees delayed response | Choose a tolerable time constant, or use an adaptive filter |
| Parameter change while running | Moving average buffer mismatch | Reset the filter when `N` changes |
| Task period change | Effective time constant changes | Parameterize by $T_s$ and recompute $\alpha$ |
| Alarm limit near the signal | Filter delay postpones the alarm | Include the filter lag in the alarm response analysis |

```mermaid
flowchart TD
    A[New sample] --> B{Sample valid?}
    B -- No --> C[Hold filter state<br/>raise fault, set quality bad]
    B -- Yes --> D{Filter initialized<br/>or recovering from fault?}
    D -- Yes --> E[Initialize output to sample]
    D -- No --> F[Update filter]
    E --> G[Publish value and quality]
    F --> G
    C --> H[Apply fault strategy<br/>hold last value, substitute, or trip]
```

### Resolution, Quantization, and Rounding Effects

- Filtering with `REAL` arithmetic can produce values with more decimal places than the measurement supports. Display with a precision consistent with the real accuracy, since filtering does not improve accuracy, only reduces random scatter.
- With a very small $\alpha$ and a `REAL` (32-bit) state, the increment $\alpha\,(x - y)$ can fall below the floating-point resolution at the current magnitude of $y$, causing the output to stall slightly short of the input. [Inference] This is more likely for large values and tiny $\alpha$, and can be mitigated by using `LREAL`, limiting the minimum $\alpha$, or filtering the deviation from a reference value.
- Integer implementations of the low pass filter can stall because of truncation. A common technique is to keep the state scaled up by a power of two (fixed-point), for example storing $y \times 2^{k}$ in a `DINT`, and using a shift or division by a power of two for the update.

**Example: Integer Fixed-Point Low Pass (Conceptual)**

```iecst
// State holds filtered count multiplied by 16 (fixed-point, 4 fractional bits)
// shiftN = 3 corresponds to alpha = 1/8
state := state + ((rawCount * 16) - state) / 8;
filteredCount := state / 16;
```

[Inference] Integer division truncation toward zero can cause a small bias, which is usually acceptable when enough fractional bits are used. Validate on the target platform.

### Commissioning and Verification Procedure

1. Identify the noise problem: record the unfiltered signal, determine its amplitude, character (random, periodic, spikes), and frequency content if possible, using a trace tool at a known sample rate.
2. Check the physical causes: shielding, grounding, wiring, and the module's own filter and integration-time settings.
3. Decide where filtering will occur (transmitter, module, program) and document it, avoiding unintended stacking.
4. Select the filter type and an initial parameter (time constant or window length) based on the process dynamics and the allowed lag.
5. Implement the filter in a fixed-interval task, with initialization and a hold input for invalid samples.
6. Apply a step input (using a simulator, calibrator, or a real process change) and measure the response time, confirming it meets the requirement.
7. Compare the noise amplitude before and after filtering (peak-to-peak or standard deviation) over a representative interval.
8. Test fault behavior: wire break, recovery, start-up, and parameter changes.
9. Verify the interaction with control loops and alarms, and retune or adjust alarm delays if necessary.
10. Record the filter type, parameters, sample time, and test results in the loop documentation.

**Example: Verification Record**

Filter: first-order low pass, $\tau = 1.0$ s, $T_s = 100$ ms. Signal: 0 to 10 bar pressure.

| Test | Expected | Measured | Result |
| --- | --- | --- | --- |
| Noise before filter (peak-to-peak) | Baseline recorded | 0.080 bar | Recorded |
| Noise after filter (peak-to-peak) | At least 4 times lower | 0.015 bar | Pass |
| 63 percent step response time | About 1.0 s | 1.05 s | Pass |
| Start-up value after power-up | Equals first sample | Equals first sample | Pass |
| Output during wire break | Held, fault raised | Held, fault raised | Pass |
| Recovery after wire break | Re-initialized to signal | Re-initialized | Pass |

[Inference] Values are idealized and illustrative. Acceptance criteria are defined by the project.

### Simulation and Automated Testing

In a simulator or on a test CPU, drive the filter input from a test signal generator (a step, a ramp, a sine wave with superimposed noise, and a single-sample spike) and record the output with a trace tool.

| Test | Input | Expected output | Purpose |
| --- | --- | --- | --- |
| Constant input | Fixed value | Output equals input after initialization | Initialization and unity DC gain |
| Step (low pass) | 0 to 1 | Output reaches about 0.632 near $t = \tau$ and about 0.95 near $3\tau$ | Time constant verification |
| Step (moving average) | 0 to 1 | Linear ramp completing in $N\,T_s$ | Window length verification |
| Spike | Single-sample jump | Low pass: decaying tail. Moving average: plateau lasting $N$ samples, then removal | Behavior comparison |
| Periodic disturbance at null frequency | Sine at $1/(N T_s)$ | Output amplitude near zero (moving average) | Null verification |
| Noise reduction | White noise, known $\sigma$ | Output standard deviation near $\sigma/\sqrt{N}$ (moving average) | Smoothing verification |
| Hold input TRUE | Changing input | Output frozen | Fault handling |
| Reset | Changing input | Output jumps to input | Reinitialization |
| Window change while running | Change `nWindow` | Defined behavior (reset required) | Parameter-change safety |
| Task period changed | Different $T_s$ | Same time constant if $\alpha$ recomputed | Timing robustness |

Because a simulator's task timing can differ from the real controller's, repeat timing-dependent tests (step response and time constant) on the real controller in the actual task. [Inference] The degree of difference depends on the simulator and host load.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Filtered signal is much slower than expected | Filter executed in a fast scan with $T_s$ parameter set too large, or filter stacked with module or transmitter damping | Check actual execution interval and all filter stages |
| Filtered signal is faster than expected | Filter called more often than assumed, or called repeatedly on stale data | Run in a fixed-interval task, or execute only on new data |
| Time constant varies with program load | Filter in the main scan with variable cycle time | Use a cyclic interrupt task or compute $\alpha$ from measured elapsed time |
| Output starts at zero and ramps after power-up | No initialization | Initialize state to the first valid sample |
| Output stuck slightly away from input | Floating-point resolution with tiny $\alpha$, or integer truncation | Use higher precision, fixed-point scaling, or limit minimum $\alpha$ |
| Moving average output jumps after changing window length | Buffer and index mismatch | Reset when `N` changes |
| Single spike corrupts the output for a long time | Spike passed through the average | Add a median or rate-limit stage before averaging |
| Periodic ripple remains after averaging | Window not an integer multiple of the disturbance period | Choose $N\,T_s$ equal to a multiple of the period |
| Control loop becomes sluggish or oscillatory after adding a filter | Added lag in the feedback path | Reduce filter time constant, retune the loop, or filter only the display copy |
| Alarm responds too late | Filter lag added to alarm path | Use a lighter filter or the unfiltered signal with deadband and delay |
| Noise still visible on the display | Noise is aliased or from wiring or grounding | Address the physical cause and module settings |
| Totalizer drifts at zero flow | Noise passes through nonlinear processing | Apply low-flow cutoff and filter before the nonlinear step |
| Filter output contains `NaN` or invalid values | Invalid input (division by zero or math fault upstream) entered the filter state | Validate inputs, hold on invalid data, and reset on recovery |
| Different values on PLC and HMI | Filter applied in both places with different parameters | Filter once at a defined location and share the result |

### Best Practices Checklist

1. Fix wiring, shielding, and grounding problems before relying on digital filtering.
2. Document every filter stage (transmitter, module, program, HMI) for each analog signal, and avoid unintended stacking.
3. Run filters in a fixed-interval task, and parameterize them with the sample time and a time constant in engineering time units.
4. Use the smallest amount of filtering that meets the noise requirement, and verify the lag against process, control, and alarm requirements.
5. Use a moving average with a window equal to an integer number of periods when a periodic disturbance is present.
6. Use a median or rate-limit stage ahead of an averaging filter when isolated spikes are expected.
7. Initialize filter state to the first valid sample, and reset it on recovery from a fault or on parameter changes.
8. Provide a hold or bypass input so that invalid samples do not contaminate the filter state.
9. Use separate copies of the signal for control, alarms, and display when their requirements differ.
10. Choose adequate numeric precision, and guard against stall effects in `REAL` or integer implementations.
11. Do not filter signals used by safety functions unless the lag is included in the verified response time.
12. Verify the step response and noise reduction with test signals, record the results, and re-verify after any change to the task period, filter parameters, module settings, or hardware.

### Conclusion

Moving average and first-order low pass filters are the two basic tools for suppressing random noise on analog values in PLC programs. The first-order filter is compact and continuously tunable, with an exponential response and a single stored value. The moving average offers a finite, predictable settling time and can null a periodic disturbance exactly when its window spans an integer number of periods. Both trade noise reduction for lag, so parameters must be chosen against the dynamics of the process, the control loop, and the alarm requirements. Reliable results depend on a fixed sample interval, correct initialization, fault-aware handling of invalid samples, awareness of filtering already performed by the transmitter and module, and verification of the step response and noise reduction with test signals.

### Related Topics

**Related Topics**

- Analog input module configuration (integration time, filtering, update rate)
- Linear scaling and engineering units
- Scaling raw counts to process values
- Square root extraction for flow
- Linearization of nonlinear sensors
- Median filtering and outlier rejection
- Rate-of-change limiting and plausibility checks
- Sampling theory, aliasing, and the Nyquist criterion
- PID derivative filtering and loop tuning with filtered process variables
- Cyclic interrupt tasks and deterministic execution
- Analog alarm design: deadband, hysteresis, and delay
- Noise, shielding, and grounding practices for analog signals