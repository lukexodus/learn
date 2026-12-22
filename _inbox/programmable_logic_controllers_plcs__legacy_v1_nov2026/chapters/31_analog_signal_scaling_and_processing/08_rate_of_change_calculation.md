## Rate of Change Calculation


### Overview

**Rate of change (ROC) calculation** is the process of computing how fast an analog process value is changing with time, expressed as engineering units per unit time (for example bar/s, °C/min, or %/s). In a PLC the rate is derived numerically from sampled values, because the program only sees discrete samples taken at the scan or task interval.

Rate of change is used for early warning (a temperature rising abnormally fast), fault detection (a physically impossible jump caused by a loose wire), process monitoring (ramp rate limits on furnaces and reactors), derivative control action, flow-from-level calculations, and diagnostics.

The central difficulty is that **differentiation amplifies noise**. A noisy signal that looks acceptable on a display can produce a wildly fluctuating computed rate. Practical ROC calculation therefore combines a differencing method with filtering, a defined time base, validity checks, and deadband.

**Key Points**

- The rate is an approximation of the derivative $\dfrac{dx}{dt}$ obtained from sampled data.
- The simplest estimator is the **backward difference** over one sample, which is also the noisiest.
- Computing the difference over a **longer window** (for example over $N$ samples, or over a fixed time such as 10 s) reduces noise at the cost of delay and slower response.
- The result depends directly on the **time base**. A variable scan time, if ignored, produces a rate that varies with program load.
- Quantization of the input sets a **minimum resolvable rate**, which can be much coarser than expected for short windows.
- Filtering the input, filtering the output rate, or both is almost always required.
- Rate units must be defined explicitly and consistently (per second, per minute, per hour).
- Platform behavior, such as built-in derivative instructions, timer resolution, and system-time access, differs between vendors. Confirm details in the documentation for the specific platform.

### Mathematical Foundations

#### Definition

The instantaneous rate of change of a process value $x(t)$ is:

$$r(t) = \frac{dx}{dt} = \lim_{\Delta t \to 0}\frac{x(t + \Delta t) - x(t)}{\Delta t}$$

A PLC samples $x$ at discrete instants $t_k$, so only approximations are possible.

#### Backward (First-Order) Difference

$$r_k = \frac{x_k - x_{k-1}}{T_s}$$

where $T_s$ is the sample interval. This uses only the current and previous samples.

#### Difference Over a Window (Two-Point Estimator)

$$r_k = \frac{x_k - x_{k-N}}{N\,T_s}$$

The longer the window $N\,T_s$, the lower the noise in the estimate and the greater the delay.

#### Central Difference

$$r_k = \frac{x_{k+1} - x_{k-1}}{2\,T_s}$$

This has lower bias for smooth signals but requires a future sample, so it is not usable in real time. It applies to offline analysis of recorded data.

#### Least-Squares Slope (Linear Regression Over a Window)

Fit a straight line to the last $N$ samples. With sample times $t_i$ and values $x_i$, the slope is:

$$r = \frac{N\sum t_i x_i - \sum t_i \sum x_i}{N\sum t_i^2 - \left(\sum t_i\right)^2}$$

For uniformly spaced samples, centering the time axis at the window middle simplifies the formula to:

$$r = \frac{\sum_{i}(t_i - \bar t)\,x_i}{\sum_{i}(t_i - \bar t)^2}, \qquad \bar t = \frac{1}{N}\sum t_i$$

This estimator uses all samples in the window and gives noticeably lower noise than the two-point estimator for the same window length, at higher computation cost.

#### Filtered Derivative

A first-order filter applied to the raw difference gives:

$$\hat r_k = \hat r_{k-1} + \alpha\,(r_k - \hat r_{k-1}), \qquad \alpha = \frac{T_s}{\tau + T_s}$$

where $\tau$ is the filter time constant. This is equivalent to a "dirty derivative" in continuous time:

$$G(s) = \frac{s}{\tau s + 1}$$

which approximates differentiation at low frequencies and limits the high-frequency gain to $1/\tau$.

### Noise Amplification

For white noise of standard deviation $\sigma$ on each sample, the standard deviation of the one-sample backward difference rate is:

$$\sigma_r = \frac{\sqrt{2}\,\sigma}{T_s}$$

The noise in the rate grows as the sample time shrinks.

**Example**

A pressure signal has noise $\sigma = 0.005$ bar. With $T_s = 0.1$ s:

$$\sigma_r = \frac{\sqrt{2} \times 0.005}{0.1} = 0.0707\ \text{bar/s}$$

If the true process rate is only 0.01 bar/s, the computed rate is dominated by noise.

For the window two-point estimator with window $N\,T_s$:

$$\sigma_r = \frac{\sqrt{2}\,\sigma}{N\,T_s}$$

With $N = 50$ ($5$ s window):

$$\sigma_r = \frac{\sqrt{2} \times 0.005}{5} = 0.00141\ \text{bar/s}$$

The window method reduced the noise by a factor of $N$ relative to the one-sample difference, but the estimate now describes the average rate over the last 5 s and responds about half a window late. [Inference] The delay for a ramp is approximately half the window length.

For a least-squares slope over $N$ uniformly spaced white-noise samples, the standard deviation of the slope is:

$$\sigma_r = \frac{\sigma\,\sqrt{12}}{T_s\,\sqrt{N\,(N^2 - 1)}}$$

For large $N$ this falls roughly as $N^{-3/2}$, which is why regression is more noise-efficient than the two-point difference.

```mermaid
flowchart TD
    A[Noisy sampled signal] --> B[Differencing amplifies noise<br/>sigma_r = sqrt 2 sigma / Ts]
    B --> C{Mitigation}
    C --> D[Pre-filter the signal]
    C --> E[Longer difference window]
    C --> F[Least-squares slope]
    C --> G[Post-filter the rate]
    C --> H[Deadband on the rate]
    D --> I[Usable rate estimate]
    E --> I
    F --> I
    G --> I
    H --> I
```

### Resolution and Quantization Limits

The input has finite resolution $q$ (the change in engineering units per count). The smallest nonzero rate that a one-sample difference can report is:

$$r_{min} = \frac{q}{T_s}$$

and for a window of $N$ samples:

$$r_{min} = \frac{q}{N\,T_s}$$

**Example**

A 0 to 10 bar transmitter scaled over 0 to 27648 counts has $q = 10/27648 = 0.000362$ bar per count. With $T_s = 0.1$ s:

$$r_{min,\,1\text{-sample}} = \frac{0.000362}{0.1} = 0.00362\ \text{bar/s}$$

For a 30 s window:

$$r_{min,\,30\text{ s}} = \frac{0.000362}{30} = 0.0000121\ \text{bar/s}$$

This shows why slow processes (tank temperatures, slow level changes) need long windows to produce meaningful rates. [Inference] The module's effective resolution is often lower than the nominal count resolution because of noise and internal filtering, so the practical limit is larger than the formula suggests.

### Time Base

Rate calculation is only correct if $T_s$ in the formula equals the **actual** time between the two samples used.

| Time-base approach | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Fixed cyclic task | Block runs in a time-driven task with a fixed period | $T_s$ is exact and constant | Requires a suitable task configuration |
| Measured elapsed time | Read a system clock or a free-running timer each call, compute $\Delta t$ | Correct even with variable cycle time | Depends on timer resolution and access method |
| Assumed constant scan time | Use the nominal cycle time as $T_s$ | Simplest | Wrong when cycle time varies |
| Fixed-interval sampling by timer | A timer triggers a sample every $T$ seconds in the main scan | Simple and independent of scan time | Actual interval is quantized to the scan cycle, so $T$ must be much larger than the scan time |

The recommended approach is to execute the calculation in a cyclic interrupt task and use the configured period. When the main scan must be used, measure the actual elapsed time.

**Updates faster than the data source:** if the value comes from a source that updates slower than the program executes (a slow analog module, a network value, a transmitter publishing every second), repeated executions see the same value, producing a difference of zero followed by a large spike when the new value arrives. Compute the rate **only when a new value arrives**, using the elapsed time since the previous new value.

```mermaid
flowchart TD
    A[Execute block] --> B{New sample available?}
    B -- No --> C[Hold previous rate output]
    B -- Yes --> D[Measure elapsed time dt<br/>since last accepted sample]
    D --> E{dt valid and greater than zero?}
    E -- No --> F[Flag timing fault, hold output]
    E -- Yes --> G[Compute rate = dx / dt]
    G --> H[Filter and apply deadband]
    H --> I[Publish rate and quality]
```

### Choosing a Method

| Method | Noise | Delay | Computation | Memory | Typical use |
| --- | --- | --- | --- | --- | --- |
| One-sample backward difference | Highest | Smallest | Trivial | One value | Fast signals with very low noise, internal use before filtering |
| Filtered backward difference (dirty derivative) | Moderate, tunable | Tunable via $\tau$ | Very low | Two values | General purpose, PID derivative path |
| Window two-point difference | Low | About half the window | Low | Circular buffer of $N$ samples | Ramp-rate alarms, slow processes |
| Least-squares slope | Lowest for the window length | About half the window | Moderate | Circular buffer plus sums | High-quality trending, slow noisy signals |
| Decimated difference (sample every $T$) | Low | Up to $T$ | Low | One value plus timer | Per-minute rates on slow variables |

**Guidance**

- Prefer the **filtered backward difference** when a fast, simple, continuous estimate is needed.
- Prefer the **window method** or **least-squares slope** for alarm purposes on slow signals, where the response time is in seconds to minutes.
- Choose the window so that it spans a time over which the true rate is approximately constant, but long enough that the rate signal exceeds the noise floor.

### Units and Time Scaling

Rates are commonly shown per minute or per hour even when computed per second. The conversion is a multiplication:

$$r_{/\text{min}} = 60\,r_{/\text{s}}, \qquad r_{/\text{h}} = 3600\,r_{/\text{s}}$$

| Computed in | Desired | Multiply by |
| --- | --- | --- |
| per second | per minute | 60 |
| per second | per hour | 3600 |
| per minute | per second | 1/60 |
| per minute | per hour | 60 |

**Example**

A furnace temperature moves from 500.0 °C to 503.0 °C over a 30 s window.

$$r = \frac{503.0 - 500.0}{30} = 0.1\ °C/\text{s} = 6.0\ °C/\text{min}$$

### Worked Examples

#### Example 1: Backward Difference

**Example**

Samples every $T_s = 0.5$ s: 20.00, 20.02, 20.07, 20.15 °C.

| $k$ | $x_k$ (°C) | $r_k = (x_k - x_{k-1})/T_s$ (°C/s) |
| --- | --- | --- |
| 0 | 20.00 | not available |
| 1 | 20.02 | 0.04 |
| 2 | 20.07 | 0.10 |
| 3 | 20.15 | 0.16 |

#### Example 2: Window Difference

**Example**

Level samples every $T_s = 1$ s. The value 10 samples ago was 40.0 percent, and the current value is 41.5 percent.

$$r = \frac{41.5 - 40.0}{10 \times 1} = 0.15\ \%/\text{s} = 9.0\ \%/\text{min}$$

#### Example 3: Filtered Derivative

**Example**

Samples every $T_s = 0.1$ s with filter time constant $\tau = 1.0$ s, so $\alpha = 0.1/1.1 = 0.0909$. The previous filtered rate is 0.20 bar/s and the new raw difference is 0.50 bar/s.

$$\hat r_k = 0.20 + 0.0909 \times (0.50 - 0.20) = 0.2273\ \text{bar/s}$$

#### Example 4: Least-Squares Slope

**Example**

Five samples at times 0, 1, 2, 3, 4 s with values 10.0, 10.4, 10.9, 11.2, 11.8. Time mean is 2.0 and value mean is 10.86. Using the centered form:

$$\sum (t_i - \bar t)\,x_i = (-2)(10.0) + (-1)(10.4) + (0)(10.9) + (1)(11.2) + (2)(11.8) = 4.4$$



$$\sum (t_i - \bar t)^2 = 4 + 1 + 0 + 1 + 4 = 10$$



$$r = \frac{4.4}{10} = 0.44\ \text{units/s}$$

A simple two-point difference over the same window gives $(11.8 - 10.0)/4 = 0.45$ units/s. The regression value uses all five points and is less sensitive to an error in either end sample.

### Implementation in IEC 61131-3

#### Window Difference Using a Circular Buffer

**Example**

```iecst
FUNCTION_BLOCK FB_RateWindow
VAR_INPUT
    xIn      : REAL;              // Process value, engineering units
    newData  : BOOL := TRUE;      // TRUE when xIn is a new sample
    tsSec    : REAL := 1.0;       // Sample interval in seconds
    nWindow  : INT  := 10;        // Window length in samples (1..100)
    valid    : BOOL := TRUE;
    reset    : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    ratePerSec : REAL;            // Engineering units per second
    ratePerMin : REAL;            // Engineering units per minute
    ready      : BOOL;            // TRUE when the window is filled
    cfgError   : BOOL;
END_VAR
VAR
    buf    : ARRAY[0..100] OF REAL;   // Needs N+1 stored points for an N-sample difference
    idx    : INT;
    count  : INT;
    n      : INT;
    oldest : INT;
    i      : INT;
END_VAR

cfgError := (tsSec <= 0.0) OR (nWindow < 1) OR (nWindow > 100);
n := nWindow;
IF n < 1   THEN n := 1;   END_IF;
IF n > 100 THEN n := 100; END_IF;

IF reset OR cfgError THEN
    idx := 0; count := 0; ready := FALSE;
    ratePerSec := 0.0; ratePerMin := 0.0;
ELSIF valid AND newData THEN
    buf[idx] := xIn;
    idx := idx + 1;
    IF idx > n THEN idx := 0; END_IF;     // Buffer holds n + 1 points (0..n)
    IF count < n + 1 THEN count := count + 1; END_IF;

    IF count >= n + 1 THEN
        // idx now points to the oldest sample (the next one to be overwritten)
        oldest := idx;
        ready  := TRUE;
        ratePerSec := (xIn - buf[oldest]) / (INT_TO_REAL(n) * tsSec);
        ratePerMin := ratePerSec * 60.0;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- An $N$-sample difference needs $N + 1$ stored points, which is why the buffer index wraps at `n` and the buffer has elements `0..n`.
- The rate is not valid until the buffer is filled. Use `ready` before using the output.
- If `nWindow` changes while running, call `reset`, because the stored points and index no longer match.
- Invalid samples are skipped here. A long run of invalid samples makes the window span more time than $N\,T_s$. [Inference] For strict timing, reset the block after a fault.
- `tsSec` must equal the real interval between executed samples with `newData` TRUE.

#### Filtered Derivative With Measured Time Step

**Example**

```iecst
FUNCTION_BLOCK FB_RateFiltered
VAR_INPUT
    xIn     : REAL;
    dtSec   : REAL;               // Elapsed time since previous call, seconds
    tauSec  : REAL := 1.0;        // Rate filter time constant, seconds (0 = no filter)
    valid   : BOOL := TRUE;
    reset   : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    ratePerSec : REAL;
    cfgError   : BOOL;
END_VAR
VAR
    xPrev       : REAL;
    initialized : BOOL;
    rawRate     : REAL;
    alpha       : REAL;
END_VAR

cfgError := dtSec <= 0.0;

IF reset OR NOT initialized THEN
    xPrev := xIn;
    ratePerSec := 0.0;
    initialized := TRUE;
ELSIF valid AND NOT cfgError THEN
    rawRate := (xIn - xPrev) / dtSec;
    xPrev := xIn;

    IF tauSec > 0.0 THEN
        alpha := dtSec / (tauSec + dtSec);
        ratePerSec := ratePerSec + alpha * (rawRate - ratePerSec);
    ELSE
        ratePerSec := rawRate;
    END_IF;
END_IF;
// When the input is invalid, xPrev and the output are held. Re-initialize on recovery.
END_FUNCTION_BLOCK
```

Design notes:

- Supply `dtSec` from a fixed task period or from a measured elapsed time (for example the difference between two readings of a system clock). Obtaining a high-resolution elapsed time depends on the platform. [Unverified] Available system-time functions and their resolution vary by vendor.
- On recovery from an invalid state, call `reset` so the first difference does not span the gap.
- Initialization sets the rate to zero, which gives a clean start but means the output needs about $3\tau$ to converge to a sustained true rate.

#### Least-Squares Slope With a Running Window

**Example**

```iecst
FUNCTION_BLOCK FB_RateRegression
VAR_INPUT
    xIn      : REAL;
    newData  : BOOL := TRUE;
    tsSec    : REAL := 1.0;
    nWindow  : INT  := 20;          // 3..100
    valid    : BOOL := TRUE;
    reset    : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    ratePerSec : REAL;
    ready      : BOOL;
    cfgError   : BOOL;
END_VAR
VAR
    buf   : ARRAY[0..99] OF REAL;
    idx   : INT;                    // Next write position
    count : INT;
    n     : INT;
    i     : INT;
    pos   : INT;
    tc    : REAL;                   // Centered time of a sample
    num   : REAL;
    den   : REAL;
    mid   : REAL;
END_VAR

cfgError := (tsSec <= 0.0) OR (nWindow < 3) OR (nWindow > 100);
n := nWindow;
IF n < 3   THEN n := 3;   END_IF;
IF n > 100 THEN n := 100; END_IF;

IF reset OR cfgError THEN
    idx := 0; count := 0; ready := FALSE; ratePerSec := 0.0;
ELSIF valid AND newData THEN
    buf[idx] := xIn;
    idx := idx + 1;
    IF idx >= n THEN idx := 0; END_IF;
    IF count < n THEN count := count + 1; END_IF;

    IF count >= n THEN
        ready := TRUE;
        mid := (INT_TO_REAL(n) - 1.0) / 2.0;
        num := 0.0;
        den := 0.0;
        // Oldest sample is at idx (next to overwrite); iterate oldest to newest
        FOR i := 0 TO n - 1 DO
            pos := idx + i;
            IF pos >= n THEN pos := pos - n; END_IF;
            tc  := (INT_TO_REAL(i) - mid) * tsSec;
            num := num + tc * buf[pos];
            den := den + tc * tc;
        END_FOR;
        IF den > 1.0E-12 THEN
            ratePerSec := num / den;
        END_IF;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- The loop over `n` samples executes each time a new sample arrives. For large windows or fast tasks, this costs scan time. Consider executing it at a slower decimated rate, or maintaining running sums. [Inference] Running-sum forms are more efficient but accumulate rounding error and need periodic recomputation.
- Because the time values are centered, the formula needs no stored timestamps for uniformly spaced samples.
- Platform loop and array behavior should be checked for cycle-time impact.

#### Decimated Rate (Per-Minute Rate From a Timer)

**Example**

```iecst
// Evaluate the rate once every 60 seconds using a timer-driven sample
tSample(IN := NOT tSample.Q, PT := T#60s);

IF tSample.Q AND firstDone THEN
    ratePerMin := xIn - xAtLastSample;     // Change over exactly one minute
END_IF;
IF tSample.Q THEN
    xAtLastSample := xIn;
    firstDone := TRUE;
END_IF;
```

Because the timer is evaluated in the scan, the true interval is $60\ \text{s}$ plus up to one scan time of jitter. For a 60 s interval and a 10 ms scan, the error is negligible. [Inference] For short intervals comparable to the scan time, measure the elapsed time instead.

#### Built-In and Library Instructions

Many platforms provide derivative or rate-of-change instructions.

| Platform | Typical instruction (orientation only) |
| --- | --- |
| Siemens TIA Portal | `DERIV` (differentiation function block in some versions or libraries), or user logic |
| Rockwell Studio 5000 | `DERV` (derivative) instruction, with scaling in time units |
| CODESYS | `DERIVATIVE` function block in the utility library |
| Omron, Mitsubishi | Derivative or differential instructions, series-dependent |

[Unverified] Instruction names, time units, filter behavior, and update conditions vary across vendors and versions. Confirm in the documentation and test the step and ramp response before relying on a block.

### Rate Limiting and Rate-of-Change Alarms

#### Rate-of-Change Alarm

A ROC alarm trips when the magnitude (or signed value) of the rate exceeds a limit, usually with hysteresis and an on-delay:

$$\text{alarm} = \text{Hyst}\big(|\hat r|,\ r_{on},\ r_{off}\big)\ \text{with on-delay } t_{on}$$

Common applications:

- **Rapid temperature rise** indicating a runaway reaction or loss of cooling.
- **Rapid pressure drop** indicating a leak or line break.
- **Rapid level fall** in a tank indicating a leak or an open drain.
- **Rate-based fault detection** where a sensor reading changes faster than physically possible.

```mermaid
flowchart LR
    A[Process value] --> B[Pre-filter]
    B --> C[Rate calculation<br/>window or filtered difference]
    C --> D[Absolute value or signed comparison]
    D --> E[Hysteresis comparator<br/>r_on and r_off]
    E --> F[On-delay timer]
    F --> G[ROC alarm]
```

**Design considerations**

| Consideration | Guidance |
| --- | --- |
| Direction | Decide whether rising, falling, or both directions matter, and use signed rates when direction matters |
| Window length | Long enough to reject noise, short enough to meet the alarm reaction time |
| Threshold | Set from the maximum credible normal rate plus margin, validated with recorded process data |
| Hysteresis and delay | Prevent chatter and short transients from alarming |
| Detection time | The rate needs about half a window to appear after a ramp starts, plus any filter lag. Include this in the alarm response analysis. |
| Start-up and mode changes | Normal transients (batch heating, pump start) can legitimately produce high rates. Suppress or switch limits by operating mode. |

#### Rate Limiter (Slew-Rate Limiter)

A **rate limiter** constrains how quickly a value may change. It limits the *output* rather than reporting a rate. For a maximum allowed rate $r_{max}$:

$$\Delta_{max} = r_{max}\,T_s$$



$$y_k = y_{k-1} + \text{LIMIT}\big(-\Delta_{max},\ x_k - y_{k-1},\ +\Delta_{max}\big)$$

**Example**

A setpoint ramp for a furnace is limited to 5 °C/min. At $T_s = 1$ s, $\Delta_{max} = 5/60 = 0.0833$ °C per sample. A setpoint step from 400 °C to 450 °C therefore takes about $50/5 = 10$ min to be fully applied.

Uses:

- **Setpoint ramping** to protect equipment from thermal or mechanical stress.
- **Output slew limiting** for valves and drives (separate limits for rising and falling directions are common).
- **Input plausibility filtering** to reject physically impossible jumps.

**Example Implementation**

```iecst
FUNCTION_BLOCK FB_RateLimiter
VAR_INPUT
    xIn        : REAL;
    riseMaxSec : REAL := 1.0;     // Maximum rising rate, units per second
    fallMaxSec : REAL := 1.0;     // Maximum falling rate magnitude, units per second
    dtSec      : REAL;            // Elapsed time since previous call
    reset      : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    yOut       : REAL;
    limited    : BOOL;            // TRUE while the limiter is restricting the change
END_VAR
VAR
    initialized : BOOL;
    diff        : REAL;
    up          : REAL;
    down        : REAL;
END_VAR

IF reset OR NOT initialized OR dtSec <= 0.0 THEN
    IF reset OR NOT initialized THEN
        yOut := xIn;
        initialized := TRUE;
    END_IF;
    limited := FALSE;
ELSE
    up   := ABS(riseMaxSec) * dtSec;
    down := ABS(fallMaxSec) * dtSec;
    diff := xIn - yOut;

    IF diff > up THEN
        yOut := yOut + up;   limited := TRUE;
    ELSIF diff < -down THEN
        yOut := yOut - down; limited := TRUE;
    ELSE
        yOut := xIn;         limited := FALSE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Design note: when a rate limiter is used for plausibility filtering of an *input*, a persistent genuine step (for example a real process change faster than the limit, or a sensor replacement) will make the output follow slowly. Pair it with a "limiter active too long" diagnostic and a defined fault strategy so the control logic does not run on a stale value for an extended period.

### Rate of Change in Related Calculations

#### Flow From Level Change

For a tank with constant cross-sectional area $A$, the net volumetric flow into the tank is:

$$Q_{net} = A\,\frac{dh}{dt}$$

**Example**

A vertical tank with $A = 4.0\ \text{m}^2$ has level rising at $0.5\ \text{mm/s} = 0.0005\ \text{m/s}$:

$$Q_{net} = 4.0 \times 0.0005 = 0.002\ \text{m}^3/\text{s} = 7.2\ \text{m}^3/\text{h}$$

If the outflow $Q_{out}$ is known (for example from a flow meter), the inflow is $Q_{in} = Q_{net} + Q_{out}$. Because the level signal is noisy and the rate is small, a long window or regression is required. [Inference] Sloshing, agitation, and non-constant cross-section (dished heads) add error.

#### Heating and Cooling Rates

The temperature rate gives a measure of thermal power into a body of mass $m$ and specific heat $c_p$:

$$P \approx m\,c_p\,\frac{dT}{dt}$$

This is an idealized estimate that ignores losses. [Inference] Real systems include heat loss and non-uniform temperature, so the result is approximate.

#### Derivative Term in PID Control

In a PID controller the derivative action responds to the rate of change. Best practice implementations apply the derivative to the **process variable** (rather than the error) to avoid a spike on setpoint changes, and use a filtered derivative:

$$D(s) = \frac{K_p\,T_d\,s}{\dfrac{T_d}{N_d}\,s + 1}\,PV(s)$$

where $T_d$ is the derivative time and $N_d$ is the derivative filter coefficient, typically in the range of several to tens. [Unverified] Defaults and permitted ranges depend on the controller implementation.

#### Acceleration (Second Derivative)

Acceleration is the rate of change of the rate. Computing it by differencing the rate amplifies noise further, so it needs strong filtering. A common approach is to compute the rate with a regression estimator and then apply a second windowed difference on the filtered rate.

#### Counter and Encoder Speed

Speed from an incremental encoder or pulse counter is a rate of change of position (counts). For a count $c_k$ at sample $k$:

$$\omega_k = \frac{c_k - c_{k-1}}{T_s}\quad \text{(counts/s)}$$

At low speed the resolution limit $1/T_s$ counts/s is coarse. A common alternative at low speed is to **measure the time between pulses** instead of counting pulses in a fixed time. [Inference] Many platforms provide dedicated high-speed counter or measurement-mode instructions, and counter rollover must be handled when differencing.

**Handling counter rollover**

For an unsigned 16-bit counter, the difference modulo $2^{16}$ gives the correct change across a single rollover:

$$\Delta c = (c_k - c_{k-1})\ \bmod\ 2^{16}$$

```iecst
// UINT arithmetic wraps modulo 65536 on typical platforms
deltaCount := cNow - cPrev;     // Both UINT; result is correct across rollover
cPrev := cNow;
```

[Unverified] Overflow and wrap behavior of integer arithmetic differs between platforms. Check the documentation, and test across the rollover point.

### Handling Faults, Start-Up, and Special Conditions

| Condition | Risk | Recommended handling |
| --- | --- | --- |
| Start-up | No previous sample, rate undefined | Output zero or hold, set `ready` FALSE until enough samples exist |
| Wire break or invalid sample | Huge false rate when the value jumps to a fault value | Skip invalid samples, hold the rate, reset the block on recovery |
| Return to valid | First difference spans the gap | Re-initialize the previous sample before computing |
| Step change in the process | Large spike in the one-sample rate | Filter, or limit the output to a plausible range |
| Setpoint or mode change affecting the PV abruptly | Transient rate that is not a fault | Suppress ROC alarms for a defined time |
| Variable scan time | Incorrect rate | Use a fixed task or measured elapsed time |
| Repeated stale data | Zero rate then spike | Compute only on new data |
| Time base discontinuity (clock adjustment, CPU stop and start) | Negative or huge $\Delta t$ | Validate $\Delta t$ against limits and reset on anomaly |
| Counter rollover | Wrong large negative rate | Use modular difference and test rollover |
| Parameter change while running | Buffer mismatch | Reset the block when window length changes |
| Saturated or clamped input | Rate becomes zero or distorted | Use unclamped values for rate where appropriate |

```mermaid
flowchart TD
    A[New sample] --> B{Sample valid and quality good?}
    B -- No --> C[Hold rate, set rate quality bad<br/>flag for re-initialization]
    B -- Yes --> D{Re-initialization pending or first sample?}
    D -- Yes --> E[Store sample as previous<br/>rate not ready]
    D -- No --> F{dt within expected limits?}
    F -- No --> G[Timing fault, reset block]
    F -- Yes --> H[Compute rate estimate]
    H --> I[Optional filter and deadband]
    I --> J[Publish rate with quality good]
```

### Deadband on the Rate

A deadband on the computed rate suppresses small values caused by noise or quantization, so that a stationary process displays a rate of exactly zero:

$$\hat r_{out} = \begin{cases} 0 & |\hat r| < r_{db} \\ \hat r & \text{otherwise} \end{cases}$$

The deadband should be larger than the noise floor of the rate, which can be estimated from a recording taken with the process held steady:

$$r_{db} \approx 3\,\sigma_r$$

[Inference] A threshold of about three standard deviations of the steady-state rate noise is a common starting point and must be validated on recorded data. For alarm use, prefer hysteresis and on-delay on the rate instead of a zeroing deadband, so the alarm logic sees continuous values.

### Placement in the Signal Path

```mermaid
flowchart LR
    A[Raw count] --> B[Validity check]
    B --> C[Scaling to engineering units]
    C --> D[Noise filter<br/>optional pre-filter]
    D --> E[Process value]
    E --> F[Rate calculation]
    F --> G[Rate filter and deadband]
    G --> H[ROC alarms, trends, diagnostics, calculations]
    E --> I[Control, alarms, HMI]
```

Guidelines:

- Compute the rate from the **scaled engineering value**, so the units of the rate are meaningful.
- If the signal is already heavily filtered for display, compute the rate from a **lightly filtered or separate copy**, since additional lag in the input delays the rate even more.
- Choose where noise reduction happens (input filter, window length, rate filter) deliberately, and avoid stacking filters unintentionally, since delays add.
- Do not compute rates from values that have passed through a deadband or reporting threshold, as the stair-step values give distorted rates.

### Commissioning and Verification Procedure

1. Define the purpose of the rate calculation (alarm, display, control, calculation), the required units, and the allowed detection delay.
2. Record the unfiltered process value with the process steady, using a trace tool at a known sample rate, and determine the noise amplitude $\sigma$ and the quantization step $q$.
3. Choose the method and parameters (window length or filter time constant) from the noise, the minimum rate that must be detected, and the delay budget.
4. Implement the block in a fixed-interval task, or with a measured elapsed time, and with initialization and fault handling.
5. Verify the **steady-state output**: with the process steady, the rate should be near zero within the specified noise level.
6. Verify with a **ramp test**: apply a known rate (using a simulator, signal generator, or a controlled process change) and compare the computed rate and its delay with the expected values.
7. Verify with a **step test** and a **spike test** to confirm the response and the spike handling.
8. Test fault behavior: wire break, recovery, start-up, parameter change, and counter rollover where applicable.
9. Verify alarm thresholds, hysteresis, and on-delay with recorded or simulated profiles of normal and abnormal events.
10. Record the method, parameters, sample time, delay, and test results in the loop documentation.

**Example: Verification Record**

Method: window difference, $N = 30$ samples, $T_s = 1$ s. Signal: temperature in °C.

| Test | Input | Expected | Measured | Result |
| --- | --- | --- | --- | --- |
| Steady signal | Constant 100.0 °C with noise | Rate near 0 °C/s | $\pm 0.003$ °C/s | Pass |
| Ramp 0.1 °C/s | Simulated ramp | 0.1 °C/s after window filled | 0.100 °C/s | Pass |
| Ramp detection delay | Start of ramp | About 15 s to reach half of final value | 15 s | Pass |
| Step of +1 °C | Step input | Plateau of $1/30 = 0.033$ °C/s lasting 30 s | As expected | Pass |
| Single-sample spike of +5 °C | Spike | Plateau of $5/30 = 0.167$ °C/s for 30 s, twice (rise then fall) | As expected | Pass |
| Wire break and recovery | Invalid then valid | Rate held, then re-initialized | As expected | Pass |

[Inference] Values are idealized for illustration. Acceptance criteria are defined by the project.

### Simulation and Automated Testing

In a simulator or on a test CPU, drive the input with generated test signals and record the output with a trace tool.

| Test | Input | Expected output | Purpose |
| --- | --- | --- | --- |
| Constant | Fixed value | Zero rate | Offset-free behavior |
| Linear ramp | $x = x_0 + r t$ | Output converges to $r$ | Accuracy and delay |
| Step | Instant change $\Delta$ | Window method: plateau $\Delta/(N T_s)$ for $N$ samples. Filtered difference: decaying pulse | Response shape |
| Single spike | One-sample excursion | Two pulses of opposite sign, or a plateau pair, depending on the method | Outlier sensitivity |
| Sine wave | $x = A\sin(2\pi f t)$ | Amplitude near $2\pi f A$ at low frequency | Frequency response check |
| White noise on constant | Known $\sigma$ | Rate standard deviation near formula prediction | Noise model verification |
| Variable scan time | Task jitter or varying cycle | Same rate if elapsed time is used | Time base robustness |
| Stale data | Repeated identical values then update | No spike if computing only on new data | Update handling |
| Invalid sample | Quality bad for several samples | Rate held, reset on recovery | Fault handling |
| Window length change | Change `nWindow` | Reset and refill | Parameter-change safety |
| Counter rollover | Count passing the maximum | Correct change across rollover | Rollover handling |
| Rate limiter | Step in input | Output ramps at the limit | Limiter verification |

Because simulator task timing can differ from the real controller, repeat timing-dependent tests on the real controller in the actual task. [Inference] The degree of difference depends on the simulator and host load.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Rate output is extremely noisy | One-sample difference on a noisy signal | Use a longer window, regression, or add filtering |
| Rate shows zero then large spikes | Slow data source sampled by a faster program | Compute only when new data arrives, using the real interval |
| Rate value changes with program load | Fixed $T_s$ assumed with a variable scan time | Use a cyclic task or measured elapsed time |
| Rate off by a constant factor | Unit mismatch (per second versus per minute) | Check time scaling and the units on display |
| Rate permanently reads zero at slow ramps | Window too short for the resolution | Lengthen the window, check $q/(N T_s)$ against the expected rate |
| Rate reacts too slowly | Window or filter too long, stacked filters | Reduce window or $\tau$, review all filter stages |
| False alarms at start-up or mode changes | Normal transients exceed the limit | Mode-dependent limits or temporary suppression |
| Huge rate after a sensor fault clears | First difference spans the fault gap | Reset the block on recovery |
| Negative or enormous rate at counter rollover | Plain subtraction across rollover | Use modular (unsigned) difference |
| Alarm triggers late | Window delay and filter lag added to the alarm path | Include the delays in the response analysis, shorten as needed |
| Rate of a clamped or limited value is wrong | Rate computed after clamping or after a rate limiter | Compute from an appropriate unlimited signal |
| Rate flickers around zero on display | No deadband on a stationary signal | Add a deadband sized from measured noise |
| Rate does not match offline calculation | Different window definition or time base | Align the definition ($N$ samples versus $N+1$ points) and the interval |
| Value stuck after parameter change | Buffer index and length mismatch | Reset when parameters change |
| Rate block fails after CPU stop and start | Large $\Delta t$ treated as valid | Validate $\Delta t$ and reset on anomaly |

### Best Practices Checklist

1. Define the purpose, units, required minimum rate, and permitted delay before choosing a method.
2. Measure the noise and quantization of the signal, and choose the method and window from those measurements.
3. Prefer a window difference, regression slope, or filtered derivative over a one-sample difference for any signal with noise.
4. Execute in a fixed-interval task, or use a measured elapsed time, and compute only when new data arrives.
5. Compute the rate from the scaled engineering value, and state the unit and time base explicitly.
6. Initialize on start-up, reset on recovery from faults and on parameter changes, and do not publish a rate until the window is filled.
7. Validate $\Delta t$ and the input quality before calculating, and hold the output with a quality flag on faults.
8. Add a deadband sized from the measured rate noise when a stationary display is required.
9. For alarms, use hysteresis and on-delay on the rate, set thresholds from recorded normal behavior, and suppress or adapt during known transients.
10. Include the window delay and filter lag in the alarm response time analysis.
11. Handle counter rollover with modular arithmetic and test across the rollover point.
12. Verify with steady, ramp, step, spike, and fault tests, record the results, and re-verify after any change to the task period, parameters, or upstream filtering.

### Conclusion

Rate of change calculation turns sampled analog values into a measure of how quickly a process is moving, which supports alarming, diagnostics, control, and derived calculations. Because differentiation amplifies noise and quantization, reliable results come from a deliberate combination of a suitable estimator (filtered difference, windowed difference, or least-squares slope), a correct and well-defined time base, appropriate filtering and deadband, and careful handling of invalid data, start-up, and timing anomalies. The window length or filter constant sets the balance between noise rejection and detection delay, and it must be chosen against the smallest rate that must be detected and the longest delay that can be tolerated. Verification with ramp, step, spike, and fault tests confirms that the implemented block behaves as designed on the real controller.

### Related Topics

**Related Topics**

- Moving average and low pass filtering
- Deadband and hysteresis
- Analog alarm design (rate-of-change alarms, on-delay, and priorities)
- PID derivative action, derivative filtering, and setpoint ramping
- Rate limiters, slew limiting, and setpoint ramp generators
- Sampling theory, aliasing, and the Nyquist criterion
- Cyclic interrupt tasks and deterministic execution
- Linear regression and curve fitting for process data
- High-speed counters, encoder speed measurement, and rollover handling
- Level-to-flow calculations and mass balance
- Plausibility checks and sensor fault detection
- Time and clock functions in PLC programs