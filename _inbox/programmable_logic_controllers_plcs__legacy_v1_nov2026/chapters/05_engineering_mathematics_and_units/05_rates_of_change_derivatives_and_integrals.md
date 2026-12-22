## Rates of Change, Derivatives, and Integrals


### Overview

Calculus describes how quantities change (derivatives) and how changes accumulate (integrals). In a PLC, both operations run continuously on sampled data:

- A **derivative** answers "how fast is this signal changing?" (speed from position, flow-rate trend from level, temperature ramp rate, rate-of-rise alarms).
- An **integral** answers "how much has accumulated?" (position from velocity, volume from flow rate, energy from power, the I term of a PID loop).

A PLC does not evaluate continuous calculus. It scans in discrete cycles and samples inputs at discrete instants, so every derivative becomes a **finite difference** and every integral becomes a **running sum**. The quality of these numerical approximations depends on the sample period, scaling, noise, and numeric precision.

| Application | Calculus Operation |
| --- | --- |
| Speed from encoder position | Derivative of position |
| Acceleration limiting, jerk-limited motion | Derivative of velocity, derivative of acceleration |
| Totalizing flow into volume or mass | Integral of flow rate |
| Energy metering (kWh) | Integral of power |
| Tank level from net inflow | Integral of (inflow − outflow) divided by area |
| Rate-of-rise / rate-of-fall alarms | Derivative of temperature or pressure |
| PID derivative and integral terms | Derivative and integral of error |
| Ramp and soak profiles | Integral of a ramp-rate setpoint |
| Position from velocity command | Integral of velocity |
| Leak detection, trend analysis | Derivative of level or pressure |

**Key Points**

- The time step $\Delta t$ must be known and used explicitly. Using a nominal task period instead of the real elapsed time is a common source of error.
- Differentiation amplifies high-frequency noise. Integration accumulates offset and drift. Both need protective design.
- Units matter: derivative units are (signal units)/(time unit), and integral units are (signal units)×(time unit).

---

### Rates of Change

#### Average and Instantaneous Rate

The average rate of change of a quantity $y$ over an interval is:

$$\bar{r} = \frac{\Delta y}{\Delta t} = \frac{y_2 - y_1}{t_2 - t_1}$$

The instantaneous rate is the limit as the interval shrinks to zero:

$$\frac{dy}{dt} = \lim_{\Delta t \to 0}\frac{y(t+\Delta t) - y(t)}{\Delta t}$$

A PLC can only approximate the instantaneous rate by using a small, finite $\Delta t$ (one scan, or several scans).

#### Common Rates in Automation

| Quantity | Rate Form | Typical Units |
| --- | --- | --- |
| Position $x$ | Velocity $v = dx/dt$ | mm/s, m/min, deg/s |
| Velocity $v$ | Acceleration $a = dv/dt$ | mm/s², m/s² |
| Acceleration $a$ | Jerk $j = da/dt$ | mm/s³ |
| Volume $V$ | Flow rate $Q = dV/dt$ | L/min, m³/h |
| Temperature $T$ | Heating rate $dT/dt$ | °C/min |
| Pressure $P$ | Pressure rise rate $dP/dt$ | kPa/s |
| Energy $E$ | Power $P = dE/dt$ | kW |
| Charge $q$ | Current $I = dq/dt$ | A |
| Angle $\theta$ | Angular velocity $\omega = d\theta/dt$ | rad/s, RPM |

Unit conversion for angular velocity:

$$\omega\ [\text{rad/s}] = \frac{2\pi\cdot\text{RPM}}{60}$$



---

### Derivatives

#### Definition and Geometric Meaning

The derivative $f'(t)$ is the **slope of the tangent line** to the curve $f(t)$ at time $t$. Positive slope means the signal is rising, negative means falling, and zero means a momentary plateau (a peak, valley, or steady value).

#### Basic Derivative Rules

| Function | Derivative |
| --- | --- |
| Constant $c$ | $0$ |
| $t^n$ | $n\,t^{n-1}$ |
| $kt$ (linear ramp) | $k$ |
| $\sin(\omega t)$ | $\omega\cos(\omega t)$ |
| $\cos(\omega t)$ | $-\omega\sin(\omega t)$ |
| $e^{at}$ | $a\,e^{at}$ |
| $\ln t$ | $1/t$ |

Combination rules:

$$\frac{d}{dt}\big[f+g\big] = f'+g',\qquad \frac{d}{dt}\big[cf\big] = c\,f'$$



$$\frac{d}{dt}\big[fg\big] = f'g + fg',\qquad \frac{d}{dt}\big[f(g(t))\big] = f'(g(t))\,g'(t)$$

The chain rule appears whenever one conversion feeds another. For example, a tank with a level-dependent cross-section: $\frac{dV}{dt} = \frac{dV}{dh}\cdot\frac{dh}{dt}$.

#### Worked Analytical Examples

**Example 1: Velocity and acceleration from a position profile.** A carriage follows $x(t) = 5t^2 - 0.5t^3$ mm for $0 \le t \le 6$ s.

- $v(t) = 10t - 1.5t^2$
- $a(t) = 10 - 3t$
- At $t = 2$ s: $x = 20 - 4 = 16$ mm, $v = 20 - 6 = 14$ mm/s, $a = 10 - 6 = 4$ mm/s²
- Acceleration is zero at $t = 10/3 \approx 3.33$ s, which is the instant of maximum velocity: $v_{max} = 33.33 - 16.67 = 16.67$ mm/s

**Example 2: Heating rate from an exponential response.** A first-order process heats toward a final temperature: $T(t) = T_f - (T_f - T_0)e^{-t/\tau}$ with $T_0 = 20\,°C$, $T_f = 220\,°C$, $\tau = 100$ s.

$$\frac{dT}{dt} = \frac{T_f - T_0}{\tau}\,e^{-t/\tau}$$

- At $t = 0$: $\frac{200}{100} = 2.0\ °C/s$ (maximum heating rate)
- At $t = 100$ s: $2.0 \times e^{-1} = 0.736\ °C/s$
- The rate decays toward zero as the temperature approaches the setpoint.

A rate-of-rise alarm set at 1.5 °C/s would therefore trip only during the first ≈ 29 s ($t = -\tau\ln(0.75) = 28.8$ s).

#### Higher-Order Derivatives

Second derivative (curvature) and beyond:

$$\frac{d^2x}{dt^2} = a,\qquad \frac{d^3x}{dt^3} = j$$

Motion profiles are often specified by limits on velocity, acceleration, and jerk because each higher derivative corresponds to a mechanical stress: velocity to throughput, acceleration to inertial force ($F = ma$), jerk to shock and vibration.

#### Partial Derivatives and Sensitivity (Brief)

When a quantity depends on several variables, such as flow through an orifice depending on pressure drop and valve position, partial derivatives describe sensitivity to each variable separately. The **process gain** of a control loop is a derivative:

$$K_p = \frac{\partial\,PV}{\partial\,CO}$$

where $PV$ is the process variable and $CO$ is the controller output. A valve with a nonlinear characteristic has a gain that changes with operating point, which is why loops tuned at one flow can oscillate at another.

---

### Numerical Differentiation in a PLC

#### Backward Difference (Most Common)

With samples $y_k$ taken at times $t_k$:

$$\frac{dy}{dt}\bigg|_k \approx \frac{y_k - y_{k-1}}{\Delta t}$$

This uses only past data, so it is causal and can run in real time. It estimates the slope at roughly the midpoint between samples, which means it lags the true derivative by about half a sample.

#### Central Difference (Offline or Delayed Use)

$$\frac{dy}{dt}\bigg|_k \approx \frac{y_{k+1} - y_{k-1}}{2\Delta t}$$

More accurate (error scales with $\Delta t^2$ instead of $\Delta t$), but it needs a future sample. In a PLC it can be used on a buffered history that is evaluated one sample late.

#### Multi-Sample (Wider Window) Difference

Computing the slope over $N$ samples reduces noise at the cost of lag:

$$\frac{dy}{dt}\bigg|_k \approx \frac{y_k - y_{k-N}}{N\,\Delta t}$$

#### Noise Amplification

A noise component of amplitude $\epsilon$ in the signal produces derivative noise on the order of $\epsilon/\Delta t$. Example: a pressure transmitter with ±0.05 kPa noise sampled every 10 ms yields a derivative noise of up to $0.05/0.01 = 5$ kPa/s, which can easily exceed the real rate of change of a slow process.

Mitigation options:

1. **Low-pass filter the signal first** (first-order filter, moving average).
2. **Differentiate over a longer window** ($N$ samples as above).
3. **Use a filtered derivative** (derivative with a built-in first-order lag, shown later).
4. **Add a deadband** on the computed rate to suppress noise-triggered alarms.
5. **Use a slower task** for slow processes, so that $\Delta t$ is large enough for $\Delta y$ to exceed the noise and the quantization step.

#### Quantization Limits

A signal with resolution $q$ (for example, one encoder count or one ADC step) gives a minimum nonzero velocity estimate of $q/\Delta t$ using the backward difference. At low speeds the estimate becomes "stair-stepped".

**Example**: A 4096-count/rev encoder sampled every 2 ms. One count is $360/4096 = 0.0879°$, so the minimum nonzero speed is $0.0879/0.002 = 43.9\ °/s$ ($\approx 7.3$ RPM). Below this speed, the estimate toggles between 0 and 43.9 °/s. Longer windows (or period-measurement methods) are used for low-speed resolution.

#### Rollover and Wrap Handling

Counters and angle values wrap. Differencing a wrapped value must use the shortest-path difference, otherwise a single spurious spike appears at the seam.

For a 32-bit unsigned counter, using modular arithmetic (the difference of two `UDINT` values computed with `UDINT` result) naturally handles one rollover. For a rotary angle in degrees:

```iecst
Delta := Angle_Now - Angle_Prev;
IF Delta > 180.0 THEN
    Delta := Delta - 360.0;
ELSIF Delta < -180.0 THEN
    Delta := Delta + 360.0;
END_IF;
Omega_DegPerSec := Delta / Dt_s;
```

This is valid as long as the true rotation per sample is less than $180°$.

#### Structured Text: Rate Calculation Function Block

```iecst
FUNCTION_BLOCK FB_Derivative
VAR_INPUT
    In      : REAL;      // signal (engineering units)
    Dt_s    : REAL;      // elapsed time since last call, seconds
    Reset   : BOOL;
END_VAR
VAR_OUTPUT
    Rate    : REAL;      // units per second
END_VAR
VAR
    Prev    : REAL;
    Primed  : BOOL;
END_VAR

IF Reset OR NOT Primed THEN
    Prev   := In;        // avoid a large spike on first scan
    Rate   := 0.0;
    Primed := TRUE;
ELSIF Dt_s > 1.0E-6 THEN
    Rate := (In - Prev) / Dt_s;
    Prev := In;
END_IF;
END_FUNCTION_BLOCK
```

**Key Points**

- Initialize `Prev` on the first scan. Otherwise the first computed derivative equals $(y_0 - 0)/\Delta t$, a large false spike.
- Guard against $\Delta t = 0$ to prevent division by zero.
- Use measured elapsed time (from a system clock or the task's actual cycle time) when scan jitter is significant.

#### Filtered Derivative

A first-order filter on the derivative with time constant $T_f$ balances responsiveness and noise:

$$T_f\,\frac{d\hat{r}}{dt} + \hat{r} = \frac{dy}{dt}$$

Discretized with the backward-difference approximation:

$$\hat{r}_k = \frac{T_f}{T_f + \Delta t}\,\hat{r}_{k-1} + \frac{1}{T_f + \Delta t}\,(y_k - y_{k-1})$$

```iecst
Alpha := Tf_s / (Tf_s + Dt_s);
RateFilt := Alpha * RateFilt + (In - Prev) / (Tf_s + Dt_s);
Prev := In;
```

A larger $T_f$ gives a smoother estimate with more lag.

---

### Integrals

#### Definition and Geometric Meaning

The definite integral of a rate $r(t)$ over an interval is the **area under the curve**, which equals the net accumulated quantity:

$$Y(t_2) - Y(t_1) = \int_{t_1}^{t_2} r(t)\,dt$$

The **Fundamental Theorem of Calculus** links the two operations: integration undoes differentiation.

$$\frac{d}{dt}\int_{t_0}^{t} r(\tau)\,d\tau = r(t)$$

#### Basic Integral Rules

| Function | Antiderivative |
| --- | --- |
| Constant $c$ | $ct$ |
| $t^n$ ($n \ne -1$) | $\dfrac{t^{n+1}}{n+1}$ |
| $\sin(\omega t)$ | $-\dfrac{1}{\omega}\cos(\omega t)$ |
| $\cos(\omega t)$ | $\dfrac{1}{\omega}\sin(\omega t)$ |
| $e^{at}$ | $\dfrac{1}{a}e^{at}$ |
| $1/t$ | $\ln|t|$ |

#### Worked Analytical Examples

**Example 3: Volume from constant flow.** Flow $Q = 12\ \text{L/min}$ for 15 minutes:

$$V = \int_0^{15} 12\,dt = 12 \times 15 = 180\ \text{L}$$

**Example 4: Volume from a ramping flow.** Flow rises linearly from 0 to 30 L/min over 10 minutes, so $Q(t) = 3t$ L/min:

$$V = \int_0^{10} 3t\,dt = \frac{3}{2}t^2\Big|_0^{10} = 150\ \text{L}$$

This equals the triangular area $\tfrac{1}{2}(10)(30) = 150$ L.

**Example 5: Distance from a trapezoidal velocity profile.** A carriage accelerates from 0 to 200 mm/s in 1 s, cruises for 3 s, and decelerates to 0 in 1 s:

- Acceleration area: $\tfrac{1}{2}(1)(200) = 100$ mm
- Cruise area: $200 \times 3 = 600$ mm
- Deceleration area: $\tfrac{1}{2}(1)(200) = 100$ mm
- Total travel: $800$ mm

**Example 6: Average value of a sinusoid.** For $v(t) = V_p\sin(\omega t)$ over one half cycle:

$$\bar{v} = \frac{1}{\pi}\int_0^\pi V_p\sin\theta\,d\theta = \frac{2V_p}{\pi} \approx 0.637\,V_p$$

Over a full cycle the average is zero, but the RMS value (used for power) is:

$$V_{rms} = \sqrt{\frac{1}{T}\int_0^T v^2(t)\,dt} = \frac{V_p}{\sqrt{2}} \approx 0.707\,V_p$$

**Example 7: Tank level from net flow.** A cylindrical tank with area $A = 2\ \text{m}^2$, inflow $Q_{in}$, outflow $Q_{out}$:

$$\frac{dh}{dt} = \frac{Q_{in} - Q_{out}}{A}\quad\Rightarrow\quad h(t) = h_0 + \frac{1}{A}\int_0^t (Q_{in} - Q_{out})\,d\tau$$

With a net inflow of $0.004\ \text{m}^3/\text{s}$ (4 L/s) for 100 s: $h = h_0 + 0.004 \times 100 / 2 = h_0 + 0.2$ m.

**Example 8: Energy from power.** A heater draws a power profile that ramps from 0 to 6 kW over 60 s and then holds at 6 kW for 240 s:

- Ramp: $\tfrac{1}{2}(60)(6) = 180$ kW·s
- Hold: $6 \times 240 = 1440$ kW·s
- Total: $1620$ kW·s $= 1620/3600 = 0.45$ kWh

#### Units of Integrals

$$[\text{integral}] = [\text{rate}]\times[\text{time}]$$

A frequent error is integrating a rate in per-minute units while using a scan time in seconds. Convert the time base first.

$$Q\ [\text{L/s}] = \frac{Q\ [\text{L/min}]}{60},\qquad V\ [\text{L}] \mathrel{+}= Q\ [\text{L/s}]\cdot\Delta t\ [\text{s}]$$



---

### Numerical Integration in a PLC

#### Rectangular (Forward Euler) Rule

$$Y_k = Y_{k-1} + r_{k-1}\,\Delta t$$

Simple, but biased when the rate is changing: it uses the old value of the rate for the whole interval.

#### Backward Rectangular Rule

$$Y_k = Y_{k-1} + r_k\,\Delta t$$

The most common implementation, using the newest sample.

#### Trapezoidal Rule

$$Y_k = Y_{k-1} + \frac{r_k + r_{k-1}}{2}\,\Delta t$$

This averages the old and new rates and is exact for linearly changing rates. It is a good default for totalizers.

#### Simpson's Rule (Offline or Buffered Use)

For an even number of intervals with uniform spacing $h$:

$$\int_{a}^{b} f\,dt \approx \frac{h}{3}\Big[f_0 + 4f_1 + 2f_2 + 4f_3 + \dots + 4f_{n-1} + f_n\Big]$$

Higher accuracy for smooth signals but requires buffered samples.

#### Accuracy Comparison

Using $r(t) = 3t$ over $0$ to $10$ min, with $\Delta t = 1$ min (exact result: $150$ L):

| Method | Result | Error |
| --- | --- | --- |
| Forward rectangular (old value) | $3\sum_{k=0}^{9}k = 135$ | $-15$ |
| Backward rectangular (new value) | $3\sum_{k=1}^{10}k = 165$ | $+15$ |
| Trapezoidal | $150$ | $0$ (exact for linear) |

The rectangular errors of ∓15 L cancel in the trapezoidal average, which is why it is the preferred totalizer method for slowly varying signals.

#### Structured Text: Totalizer Function Block

```iecst
FUNCTION_BLOCK FB_Integrator
VAR_INPUT
    Rate     : REAL;     // e.g. L/s (rate unit per second)
    Dt_s     : REAL;     // elapsed seconds since last call
    Enable   : BOOL;
    Reset    : BOOL;
    Preset   : LREAL;    // value loaded on reset
END_VAR
VAR_OUTPUT
    Total    : LREAL;    // accumulated quantity
END_VAR
VAR
    PrevRate : REAL;
    Primed   : BOOL;
END_VAR

IF Reset THEN
    Total    := Preset;
    PrevRate := Rate;
    Primed   := FALSE;
ELSIF Enable THEN
    IF NOT Primed THEN
        PrevRate := Rate;
        Primed   := TRUE;
    END_IF;
    Total := Total + REAL_TO_LREAL((Rate + PrevRate) * 0.5 * Dt_s);
    PrevRate := Rate;
ELSE
    PrevRate := Rate;    // keep history current while paused
END_IF;
END_FUNCTION_BLOCK
```

**Key Points**

- Use `LREAL` (64-bit) for long-running totals. A 32-bit `REAL` carries about 7 significant digits, so once the total is large, small per-scan increments fall below the float resolution and are silently lost (the totalizer "stalls").
- A **retentive** total must be stored in retentive memory, and the application must define what happens on power loss, restart, and reset.
- Treat flow below a low-flow cutoff as zero to avoid accumulating transmitter offset when the line is empty.

#### Float Resolution Stall Example

A `REAL` totalizer at $1{,}000{,}000\ \text{L}$ has a resolution (spacing between adjacent representable values) of $0.0625$ L. At 12 L/min sampled every 100 ms, the per-scan increment is $12/60 \times 0.1 = 0.02$ L, which is less than half the spacing, so the addition rounds back to the same value and the total stops increasing. Using `LREAL` (or splitting the total into an integer part and a fractional part) avoids this.

#### Integral Windup and Drift

Integrating a signal that has a small constant offset produces an error that grows linearly with time:

$$\epsilon_Y(t) = \epsilon_r\cdot t$$

**Example**: A flow transmitter reads $+0.05\ \text{L/min}$ at zero flow. Over 30 days:

- $0.05 \times 60 \times 24 \times 30 = 2160\ \text{L}$ of phantom volume

Countermeasures: low-flow cutoff, zero-drift calibration, periodic reconciliation against an independent measurement, and re-zeroing logic.

In PID control the analogous problem is **integral windup**, where the integral term keeps growing while the output is saturated. Typical remedies are clamping the integral term, conditional integration (stop integrating when saturated), and back-calculation.

---

### Derivatives and Integrals in PID Control

The PID law in the parallel (ISA-independent) form:

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

where $e = SP - PV$.

| Term | Calculus Operation | Effect |
| --- | --- | --- |
| Proportional | None | Immediate response proportional to error |
| Integral | $\int e\,dt$ | Removes steady-state error; can cause overshoot and windup |
| Derivative | $de/dt$ | Anticipates trend, adds damping; amplifies noise |

Discrete (positional) form with sample period $\Delta t$:

$$u_k = K_p e_k + K_i\,\Delta t\sum_{j=0}^{k} e_j + K_d\,\frac{e_k - e_{k-1}}{\Delta t}$$

Practical derivative implementations differentiate the **process variable** rather than the error. This avoids a large "derivative kick" when the setpoint is changed in a step:

$$u_D = -K_d\,\frac{PV_k - PV_{k-1}}{\Delta t}$$

Time-constant forms, units, and algorithm structure (ISA, parallel, series) differ between vendors. Confirm the definitions of $T_i$ and $T_d$ in the controller documentation before importing tuning values.

```iecst
// Minimal discrete PID fragment (illustrative)
E        := SP - PV;
P_Term   := Kp * E;

// Conditional integration (anti-windup)
IF NOT ((U_Unclamped >= Out_Max AND E > 0.0) OR (U_Unclamped <= Out_Min AND E < 0.0)) THEN
    I_Sum := I_Sum + Ki * E * Dt_s;
END_IF;

D_Term   := -Kd * (PV - PV_Prev) / Dt_s;   // derivative on measurement
PV_Prev  := PV;

U_Unclamped := P_Term + I_Sum + D_Term;
Out := LIMIT(Out_Min, U_Unclamped, Out_Max);
```

---

### Practical Applications with Worked Examples

#### 1. Speed from Encoder Counts

A conveyor encoder produces 2000 counts/rev (after quadrature), connected to a 0.1 m diameter drive roller. Counts are sampled every 50 ms and the counter increases by 350 between two samples.

- Revolutions: $350/2000 = 0.175$ rev
- Distance: $0.175 \times \pi \times 0.1 = 0.05498$ m
- Speed: $0.05498 / 0.05 = 1.0996\ \text{m/s}$

**Output**

```text
Belt_Speed_m_per_s = 1.100
Belt_Speed_m_per_min = 65.97
```

#### 2. Flow Totalization with Trapezoidal Rule

A flow transmitter outputs 0 to 100 L/min over 4–20 mA, scanned every 0.5 s. Two consecutive readings are 11.2 mA and 11.6 mA.

- Scaling: $Q = (I - 4)/16 \times 100$
- $Q_1 = 7.2/16 \times 100 = 45.0\ \text{L/min} = 0.7500\ \text{L/s}$
- $Q_2 = 7.6/16 \times 100 = 47.5\ \text{L/min} = 0.7917\ \text{L/s}$
- Increment: $\frac{0.7500 + 0.7917}{2}\times 0.5 = 0.3854$ L

**Output**

```text
Increment_L = 0.3854
```

#### 3. Rate-of-Rise Temperature Alarm

A furnace thermocouple is sampled every 1 s. The program computes the slope over a 5-sample window to reduce noise and alarms if it exceeds 4 °C/s.

- Readings at $t = 0$ s and $t = 5$ s: 412.0 °C and 434.5 °C
- Rate $= (434.5 - 412.0)/5 = 4.5\ \text{°C/s}$
- Since $4.5 > 4.0$, the alarm condition is true

A time-delay (confirmation) of 2 s or so on the alarm output prevents nuisance trips from single noisy readings.

#### 4. Position from Velocity Command

A velocity-controlled axis receives a velocity command every 10 ms. The reference position is integrated:

$$x_k = x_{k-1} + \frac{v_k + v_{k-1}}{2}\,\Delta t$$

With $v_{k-1} = 99.0$ mm/s and $v_k = 101.0$ mm/s: $\Delta x = 100.0 \times 0.01 = 1.0$ mm per step. Because command integration accumulates rounding error, systems with feedback re-synchronize the integrated reference to the measured position at defined events (homing, registration marks).

#### 5. Leak Detection from Level Trend

A closed tank (area $A = 3\ \text{m}^2$) with all valves closed shows a level change from 1.850 m to 1.838 m over 10 minutes.

- $dh/dt = -0.012/600 = -2.0\times10^{-5}\ \text{m/s}$
- Leak rate: $A \cdot dh/dt = 3 \times (-2.0\times10^{-5}) = -6.0\times10^{-5}\ \text{m}^3/\text{s} = -0.06\ \text{L/s} = -3.6\ \text{L/min}$

The level transmitter's resolution and noise must be small compared with the $0.012$ m change, or the estimate is unreliable.

#### 6. Moving Average as a Numerical Integral

A moving average over a window of $N$ samples is the integral over the window divided by the window length:

$$\bar{y}_k = \frac{1}{N}\sum_{j=0}^{N-1} y_{k-j} \approx \frac{1}{N\Delta t}\int_{t_k - N\Delta t}^{t_k} y\,dt$$

This is an integration-based smoothing operation and is commonly used before differentiation.

---

### Signal Flow Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 250" width="640" height="250" fill="none" stroke="currentColor" stroke-width="2" font-family="sans-serif" font-size="13">
<text x="10" y="22" fill="currentColor" stroke="none" font-weight="bold">Differentiation and Integration Chain (svg_diagram)</text>
<rect x="20" y="80" width="120" height="50" />
<text x="38" y="102" fill="currentColor" stroke="none">Position x(t)</text>
<text x="38" y="119" fill="currentColor" stroke="none">(encoder)</text>
<rect x="200" y="80" width="120" height="50" />
<text x="222" y="102" fill="currentColor" stroke="none">Velocity v(t)</text>
<text x="222" y="119" fill="currentColor" stroke="none">dx/dt</text>
<rect x="380" y="80" width="120" height="50" />
<text x="396" y="102" fill="currentColor" stroke="none">Acceleration a(t)</text>
<text x="396" y="119" fill="currentColor" stroke="none">dv/dt</text>
<line x1="140" y1="95" x2="200" y2="95" />
<polygon points="200,95 192,91 192,99" fill="currentColor" />
<line x1="320" y1="95" x2="380" y2="95" />
<polygon points="380,95 372,91 372,99" fill="currentColor" />
<line x1="380" y1="120" x2="320" y2="120" stroke-dasharray="5 4" />
<polygon points="320,120 328,116 328,124" fill="currentColor" />
<line x1="200" y1="120" x2="140" y2="120" stroke-dasharray="5 4" />
<polygon points="140,120 148,116 148,124" fill="currentColor" />
<text x="150" y="75" fill="currentColor" stroke="none">differentiate</text>
<text x="330" y="75" fill="currentColor" stroke="none">differentiate</text>
<text x="145" y="150" fill="currentColor" stroke="none">integrate</text>
<text x="325" y="150" fill="currentColor" stroke="none">integrate</text>
<text x="20" y="195" fill="currentColor" stroke="none">Solid arrows: derivative (rate of change). Dashed arrows: integral (accumulation).</text>
<text x="20" y="215" fill="currentColor" stroke="none">Each integration needs an initial condition. Each differentiation amplifies noise.</text>
</svg>

```mermaid
flowchart TD
    A["Sample input signal y(k)"] --> B["Scale to engineering units"]
    B --> C["Measure or fetch elapsed time Dt"]
    C --> D{"Operation needed?"}
    D -- "Rate" --> E["Filter or window the signal"]
    E --> F["Compute (y_k - y_prev) / Dt"]
    F --> G["Apply deadband and limits"]
    D -- "Accumulation" --> H["Apply low-cutoff and unit conversion"]
    H --> I["Total += (r_k + r_prev)/2 * Dt  (LREAL)"]
    I --> J["Clamp, retain, or reset as required"]
    G --> K["Use result: alarm, display, or control"]
    J --> K
    K --> L["Store y_prev and r_prev for next scan"]
```

---

### Sampling and Timing Considerations

#### Choosing the Sample Period

The sample period should be short relative to the fastest dynamics of interest. A common rule of thumb for control loops is to sample at least 10 to 20 times per closed-loop rise time or dominant time constant. [Inference] Actual requirements depend on the process, sensor, and controller algorithm.

The **Nyquist criterion** limits the highest recoverable signal frequency:

$$f_{max} < \frac{f_s}{2} = \frac{1}{2\Delta t}$$

Frequency components above $f_s/2$ are **aliased** into the measured band and appear as false low-frequency signals, which corrupt derivatives and integrals. Use analog or hardware filtering ahead of the input when the signal contains content above this limit.

#### Fixed Versus Variable Time Step

| Approach | Description | Consideration |
| --- | --- | --- |
| Fixed periodic task | Task period set in configuration (for example, 10 ms) | Simple; assumes the period is actually constant |
| Measured $\Delta t$ | Elapsed time read from a system clock or microsecond timer | Compensates for jitter; guard against zero or huge values |
| Time-stamped input | Hardware captures the input with its own timestamp | Best accuracy for fast signals |

If the program runs in a continuous (non-periodic) task whose scan time varies, using a constant nominal $\Delta t$ will bias both derivatives and integrals. Place rate and totalizer logic in a periodic task, or use measured time.

#### Overflow Behavior

- 16-bit signed integers overflow at $\pm 32{,}767$; accumulating in `INT` can wrap silently, depending on platform and compiler options.
- Prefer `DINT`/`LINT` for integer counters and `LREAL` for fractional totals.
- Fixed-point integer integration (scaled integers) avoids float rounding but needs explicit scaling and range checks.

---

### Verification and Test Vectors

| Test | Input | Expected Result |
| --- | --- | --- |
| Derivative of a ramp | $y = 5t$, $\Delta t = 0.1$ s | Rate $= 5.0$ |
| Derivative of a constant | $y = 42$ | Rate $= 0$ |
| Derivative, first scan | Any first sample | Rate $= 0$ (no spike) |
| Integral of a constant | $r = 2$, $\Delta t = 0.5$ s, 10 steps | Total $= 10$ |
| Integral of a ramp (trapezoidal) | $r = 3t$, $0$ to $10$, $\Delta t = 1$ | Total $= 150$ |
| Integral then derivative | Feed a totalizer output into the derivative block | Recovers the original rate (within one-sample lag) |
| Reset | Assert `Reset` with `Preset = 0` | Total $= 0$ |
| Large total | 1,000,000 + small increments with `LREAL` | No stall |
| Counter rollover | 32-bit counter passes $2^{32}-1$ to $0$ | Delta remains positive and correct |
| Angle seam | $359° \to 1°$ at 10 ms | $+200\ °/s$ |

Additional recommended checks:

- Compare results against a spreadsheet using the same sample data.
- Inject a known sine wave and compare the derivative against $\omega\cos(\omega t)$, noting the half-sample lag.
- Run with the task period deliberately jittered to confirm the use of measured $\Delta t$.
- Test behavior on power cycle, mode change (Run to Program and back), and first scan after download.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Differentiating a raw noisy signal | Spiky, unusable rate | Filter first, widen the window, or use a filtered derivative |
| Using nominal $\Delta t$ in a jittery task | Biased rate and total | Use a periodic task or measured elapsed time |
| 32-bit `REAL` totalizer at large values | Total stalls | Use `LREAL` or split integer/fraction accumulators |
| Mixed time units (per-minute rate, per-second step) | Totals wrong by factor 60 | Convert to a single time base before integrating |
| No first-scan initialization | Large false spike | Prime the previous-sample register |
| Integrating transmitter offset at zero flow | Phantom volume over time | Low-flow cutoff, zero calibration, reconciliation |
| Integral windup in PID | Overshoot, slow recovery | Clamp, conditional integration, back-calculation |
| Derivative on error with step setpoints | Derivative kick | Differentiate the PV instead |
| Ignoring counter or angle rollover | One-sample spikes | Modular arithmetic or shortest-path difference |
| Ignoring quantization at low speed | Stair-step rate | Longer window or period-measurement method |
| Not storing totals retentively | Lost totals after power loss | Use retentive memory; define reset policy |
| Aliasing from undersampling | False low-frequency content | Anti-alias filter, faster sampling |

---

**Conclusion**

Derivatives quantify how fast a signal changes, and integrals quantify how much has accumulated. In a PLC, both are approximated numerically with finite differences and running sums, so correct results depend on the sample period, units, filtering, data types, and initialization. A dependable implementation uses a known or measured $\Delta t$, filters or windows differentiated signals, integrates with the trapezoidal rule into `LREAL` accumulators, guards against drift, windup, and rollover, and is checked against analytic test cases. Instruction names, task timing behavior, and numeric details vary by platform, so confirm them in the controller's documentation.

**Related Topics**

- PID tuning methods and anti-windup structures
- Numerical filtering: moving average, first-order lag, and median filters
- Flow totalization and custody-transfer considerations
- Motion profile generation (trapezoidal, S-curve) and jerk limiting
- Encoder interfaces, speed measurement methods, and period measurement
- Discrete-time systems and sampling theory
- First-order process models and time constants
- Differential equations for tank, thermal, and motor models
- Fixed-point scaling and integer arithmetic in PLCs
- Energy and power metering calculations
- Trend analysis and predictive-maintenance rate metrics