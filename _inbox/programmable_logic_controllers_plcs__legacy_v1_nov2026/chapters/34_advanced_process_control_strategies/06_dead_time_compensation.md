## Dead Time Compensation

### Overview

Dead time (also called transport delay, time delay, or pure delay) is the interval between a change at the process input and the first observable response at the process output. During this interval the controller receives no information about the effect of its own action. A conventional PID controller reacts to a persistent error by increasing its output, and because the effect of that output is not yet visible, it overcorrects and the loop oscillates. Dead time compensation (DTC) is a family of control structures that use a process model to predict the effect of past control actions, so the controller does not have to wait for the delayed measurement.

Basic terms used throughout:

- **Dead time ($\theta$)**: the pure delay between a manipulated variable change and the start of the process variable response.
- **Process variable ($y$)**: the measured quantity being controlled.
- **Manipulated variable ($u$)**: the controller output.
- **FOPDT model**: a first-order-plus-dead-time process approximation $G_p(s) = \dfrac{k\,e^{-\theta s}}{\tau s + 1}$ with gain $k$, time constant $\tau$, and dead time $\theta$.
- **Controllability ratio**: the ratio $\theta/\tau$, which indicates how dominant the dead time is.
- **Internal model**: the controller's own mathematical copy of the process.
- **Bumpless transfer**: switching modes without a sudden step in controller output.
- **Integral windup**: accumulation of the integral term while the output is saturated.

**Key Points**

- Dead time limits the achievable closed-loop speed of a feedback loop. No linear controller can respond faster than the dead time to a disturbance that enters at the process input.
- DTC does not remove dead time. It removes the destabilizing effect of the delayed feedback in the setpoint-response path, which permits a higher controller gain than a plain PID can tolerate.
- The Smith predictor, the Internal Model Control (IMC) structure, and the Dahlin and analytical predictors are the common approaches.
- Performance depends on model accuracy. A DTC controller can perform worse than a well-tuned PID when the dead time estimate is wrong or varies strongly.
- In a PLC, the main design issues are the dead-time buffer, sample time, model identification, disturbance handling, anti-windup, and mode transfers.

### Why Dead Time Degrades PID Control

For a process with transfer function $G_p(s) = G_0(s)\,e^{-\theta s}$ and a controller $G_c(s)$, the closed-loop characteristic equation is:

$$1 + G_c(s)\,G_0(s)\,e^{-\theta s} = 0$$

The term $e^{-\theta s}$ is not a rational function, and it adds phase lag that grows linearly with frequency:

$$\phi_{delay}(\omega) = -\theta\,\omega \ \ \text{(radians)}$$

This phase lag erodes the phase margin at the gain crossover frequency, so the controller gain must be reduced to keep the loop stable. The reduced gain slows the response.

Typical PID tuning guidance by controllability ratio:

| $\theta/\tau$ | Classification | Suitability of PID | Suitability of DTC |
| --- | --- | --- | --- |
| Less than about 0.1 | Lag dominant | Good | Little benefit |
| About 0.1 to 0.5 | Balanced | Acceptable | Moderate benefit |
| About 0.5 to 1 | Delay significant | Sluggish with PI/PID | Often beneficial |
| Greater than about 1 | Delay dominant | Poor, requires detuning | Strong candidate |

These thresholds are rules of thumb. [Inference: the exact boundaries depend on the disturbance location, model accuracy, and performance targets.]

#### Disturbance-Rejection Limit

For a disturbance at the process input, the PV begins to deviate immediately, and the controller can only observe it after the first sample, but its correction does not reach the PV until $\theta$ later. The peak error therefore cannot be reduced below the value reached in that interval, whatever the controller. DTC improves the recovery after that interval and the setpoint response, but it cannot remove the initial excursion.

### Process Identification for Dead Time

Reliable DTC requires reasonable estimates of $k$, $\tau$, and $\theta$.

1. Put the loop in manual with the process steady.
2. Apply a step in the manipulated variable of 5 to 10 % of its range, large enough to see above noise, small enough to remain within the linear range.
3. Record the response until it settles.
4. Fit an FOPDT model using the tangent-and-intersection method, the two-point method, or a least-squares fit.

The two-point (28.3 % and 63.2 %) method gives:

$$\tau = 1.5\,(t_{63.2} - t_{28.3}), \qquad \theta = t_{63.2} - \tau$$

and the gain is $k = \Delta y_{ss}/\Delta u$.

Practical notes:

- Repeat the test at several operating points and in both directions. Dead time often varies with throughput, as in a pipe or a conveyor where $\theta = L/v$.
- Include sensor, analyzer, and sampling delays. A gas chromatograph with a 5-minute cycle adds delay and sample-and-hold behavior.
- Do not neglect small lags. High-order processes are often approximated by an FOPDT with an effective dead time that includes the small lags.

For a process with several small lags $\tau_1 > \tau_2 > \dots$, a common approximation is the half rule:

$$\theta_{eff} = \theta + \frac{\tau_2}{2} + \sum_{i \ge 3} \tau_i, \qquad \tau_{eff} = \tau_1 + \frac{\tau_2}{2}$$

### The Smith Predictor

#### Concept

The Smith predictor splits the process model into a delay-free part $G_m(s)$ and a delay $e^{-\theta_m s}$. It uses the delay-free model output as a fast prediction of what the PV would do without the delay, and it corrects that prediction with the difference between the real PV and the delayed model output.

#### Block Structure

The controller output $u$ feeds three paths: the real process, the delay-free model, and the delayed model. The feedback signal to the primary controller is:

$$y_{fb} = y + \left(y_{m,0} - y_{m,\theta}\right)$$

where $y$ is the measured PV, $y_{m,0}$ is the delay-free model output, and $y_{m,\theta}$ is the delayed model output.

```mermaid
flowchart LR
    SP["Setpoint r"] --> E(("+/-"))
    E -->|"e"| C["Primary Controller Gc (PI or PID)"]
    C -->|"u"| P["Real Process Gp = G0 e^(-theta s)"]
    C -->|"u"| M["Delay-Free Model Gm"]
    M -->|"ym0"| SUMM(("+/-"))
    M --> D["Model Delay e^(-theta_m s)"]
    D -->|"ym_theta"| SUMM
    P -->|"y"| SUMY(("+"))
    SUMM -->|"ym0 - ym_theta"| SUMY
    SUMY -->|"y_fb"| E
    DIST["Load Disturbance d"] --> P
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 420" width="1000" height="420" font-family="sans-serif" font-size="13">
<text x="500" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Smith Predictor Structure (svg_diagram)</text>
<line x1="20" y1="120" x2="75" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="22" y="110" fill="currentColor">r (SP)</text>
<circle cx="90" cy="120" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="140" fill="currentColor">+</text>
<text x="97" y="152" fill="currentColor">-</text>
<line x1="104" y1="120" x2="158" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="120" y="110" fill="currentColor">e</text>
<rect x="160" y="95" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="116" text-anchor="middle" fill="currentColor">Controller</text>
<text x="215" y="133" text-anchor="middle" fill="currentColor">Gc</text>
<line x1="270" y1="120" x2="330" y2="120" stroke="currentColor" stroke-width="2" />
<circle cx="330" cy="120" r="3" fill="currentColor" />
<text x="300" y="110" fill="currentColor">u</text>
<line x1="330" y1="120" x2="498" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<rect x="500" y="95" width="130" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="565" y="116" text-anchor="middle" fill="currentColor">Real process</text>
<text x="565" y="133" text-anchor="middle" fill="currentColor">G0 e^(-θs)</text>
<line x1="630" y1="120" x2="718" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<circle cx="732" cy="120" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="712" y="140" fill="currentColor">+</text>
<line x1="746" y1="120" x2="980" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<circle cx="850" cy="120" r="3" fill="currentColor" />
<text x="900" y="110" fill="currentColor">y (PV)</text>
<line x1="565" y1="50" x2="565" y2="93" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="575" y="62" fill="currentColor">Load disturbance d</text>
<path d="M330,123 V210 H398" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<rect x="400" y="185" width="130" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="465" y="206" text-anchor="middle" fill="currentColor">Delay-free model</text>
<text x="465" y="223" text-anchor="middle" fill="currentColor">Gm</text>
<line x1="530" y1="210" x2="590" y2="210" stroke="currentColor" stroke-width="2" />
<circle cx="590" cy="210" r="3" fill="currentColor" />
<text x="540" y="200" fill="currentColor">ym0</text>
<path d="M590,210 V290 H648" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<path d="M590,210 H718 V196" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="732" cy="182" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="718" y1="210" x2="728" y2="195" stroke="currentColor" stroke-width="0" />
<text x="690" y="178" fill="currentColor">+</text>
<line x1="732" y1="168" x2="732" y2="134" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="742" y="152" fill="currentColor">(ym0 - ymθ)</text>
<rect x="650" y="265" width="130" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="715" y="286" text-anchor="middle" fill="currentColor">Model delay</text>
<text x="715" y="303" text-anchor="middle" fill="currentColor">e^(-θm s)</text>
<path d="M780,290 H850 V200 H746" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="800" y="282" fill="currentColor">ymθ (-)</text>
<path d="M850,123 V380 H90 V137" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrsp)" />
<text x="470" y="372" text-anchor="middle" fill="currentColor">y_fb = y + (ym0 - ymθ)</text>
</svg>

#### Mathematical Analysis

With a perfect model ($G_m = G_0$ and $\theta_m = \theta$), the correction signal $y_{m,0} - y_{m,\theta}$ cancels the delayed part of the real process response. The setpoint-to-output transfer function becomes:

$$\frac{Y(s)}{R(s)} = \frac{G_c(s)\,G_0(s)}{1 + G_c(s)\,G_0(s)}\,e^{-\theta s}$$

The characteristic equation is $1 + G_c(s)\,G_0(s) = 0$. It contains no dead-time term, so the controller can be tuned as if the process had no delay, and the delay appears only as a pure shift in the closed-loop response.

For a process with load disturbance $D(s)$ entering at the process output side of the delay, the disturbance transfer function is:

$$\frac{Y(s)}{D(s)} = \frac{G_d(s)\,\left(1 + G_c(s)\,G_0(s)\,(1 - e^{-\theta s})\right)}{1 + G_c(s)\,G_0(s)}$$

for a disturbance entering with dynamics $G_d(s)$. The residual term $(1 - e^{-\theta s})$ shows that the Smith predictor does not give the same improvement for disturbances as for setpoint changes. Its characteristic equation is still delay free when the model is perfect, but the disturbance rejection is limited, and for processes with slow or integrating dynamics the standard Smith predictor responds poorly to load disturbances.

#### Model Mismatch and Robustness

If the model differs from the process, the cancellation is incomplete and the characteristic equation includes the mismatch:

$$1 + G_c\,G_m + G_c\,\left(G_p - G_m\,e^{-\theta_m s}\right) = 0$$

Observations:

- The Smith predictor is sensitive to underestimation of the dead time. When $\theta_{real} > \theta_m$, the loop can become unstable at gains that a plain PID would accept [Inference: the margin depends on the mismatch and the controller gain].
- Process gain error acts as an uncertainty multiplier on the effective loop gain.
- The structure assumes a stable open-loop process, because the model has no corrective path for unstable poles.

A common design rule is to detune the controller slightly below the ideal delay-free design, and to bias the model dead time toward a value equal to or slightly larger than the actual delay.

### Smith Predictor Tuning

1. Identify $k$, $\tau$, and $\theta$ for the process.
2. Set $G_m = \dfrac{k_m}{\tau_m s + 1}$ and a delay block of $\theta_m$.
3. Tune a PI controller as if the process were the delay-free first-order lag. For a PI with pole-zero cancellation, set $T_i = \tau_m$ and choose the gain from the desired closed-loop time constant $\tau_c$:

$$K_c = \frac{\tau_m}{k_m\,\tau_c}, \qquad T_i = \tau_m$$

The closed-loop (delay-free) response then has time constant $\tau_c$, and the setpoint response is delayed by $\theta$.

4. Choose $\tau_c$ based on robustness. A common starting point is $\tau_c$ between $0.5\,\theta$ and $\theta$. A smaller $\tau_c$ gives a faster response and lower robustness to model errors.
5. Test with a setpoint step, then a load disturbance, then a deliberate model mismatch (for example, a 20 % error in $\theta_m$), and detune if the response is oscillatory.

### Worked Example: Smith Predictor Design

**Example**

A heated extruder line has a temperature sensor located downstream of the heater, so the measured temperature responds only after the material travels to the sensor. A step test in manual gives the following illustrative FOPDT parameters:

| Parameter | Value |
| --- | --- |
| Process gain $k$ | $1.2\ ^\circ$C per % |
| Time constant $\tau$ | 40 s |
| Dead time $\theta$ | 30 s |

The ratio is $\theta/\tau = 0.75$, so the delay is significant.

**Step 1: Plain PI tuning for comparison (SIMC, $\tau_c = \theta$):**

$$K_c = \frac{1}{k}\,\frac{\tau}{\tau_c + \theta} = \frac{1}{1.2}\cdot\frac{40}{60} = 0.56 \ \%/^\circ\text{C}$$



$$T_i = \min\left(\tau,\; 4(\tau_c + \theta)\right) = \min(40,\; 240) = 40\ \text{s}$$

**Step 2: Smith predictor PI tuning (delay-free design with $\tau_c = 20$ s):**

$$K_c = \frac{\tau_m}{k_m\,\tau_c} = \frac{40}{1.2 \times 20} = 1.67 \ \%/^\circ\text{C}, \qquad T_i = 40\ \text{s}$$

The Smith predictor design allows a controller gain about three times larger than the plain PI. The model uses $k_m = 1.2$, $\tau_m = 40$ s, and $\theta_m = 30$ s.

**Output**

For a setpoint step:

- **Plain PI ($K_c = 0.56$):** The response is smooth and takes roughly $\theta + 3\tau_c = 30 + 90 = 120$ s to settle, using the effective closed-loop time constant of 30 s from the SIMC choice.
- **Smith predictor ($K_c = 1.67$):** The temperature begins to move after 30 s (the dead time) and then reaches the setpoint with a time constant of about 20 s, settling in roughly $30 + 60 = 90$ s.

For a load disturbance, the improvement is smaller, since the peak error is bounded by the dead time. If the real dead time were 40 s instead of the modeled 30 s, the Smith design would show increased oscillation and might need detuning [Inference: the exact behavior depends on the real process and the amount of mismatch].

### Internal Model Control (IMC) Structure

The IMC structure places the model in parallel with the process and feeds the difference back. A controller $Q(s)$ is designed as an approximate inverse of the invertible part of the model.

For the FOPDT model, factor the model into an invertible part and a non-invertible part (the delay):

$$G_m(s) = G_{m+}(s)\,G_{m-}(s), \qquad G_{m-}(s) = e^{-\theta s}$$

The IMC controller is:

$$Q(s) = \frac{\tau_m s + 1}{k_m}\,F(s), \qquad F(s) = \frac{1}{\tau_f s + 1}$$

where $F(s)$ is a low-pass filter that makes $Q(s)$ proper and sets the robustness. The equivalent classical feedback controller is:

$$G_c(s) = \frac{Q(s)}{1 - G_m(s)\,Q(s)}$$

For an FOPDT model with a first-order Padé approximation of the delay, this reduces to a PI or PID controller. For $\tau_f$ chosen between $0.2\,\theta$ and $\theta$, the IMC design gives robust performance.

The IMC and Smith predictor structures are algebraically equivalent for stable first-order-plus-dead-time processes. The IMC form makes the tuning parameter ($\tau_f$) and the trade-off between speed and robustness explicit.

### Dahlin and Lambda Tuning

**Dahlin's method** specifies a first-order closed-loop response with delay, $\dfrac{e^{-\theta s}}{\tau_c s + 1}$, and computes the discrete controller algebraically. The result for a first-order-plus-dead-time process is a PI-like controller with a dead-time term. It tends to produce oscillation in the output (called "ringing") when the process has certain pole locations, and it needs a smoothing term.

**Lambda tuning** sets the closed-loop time constant $\lambda$ and gives a PI controller:

$$K_c = \frac{\tau}{k\,(\lambda + \theta)}, \qquad T_i = \tau$$

These rules provide PI tuning that remains stable in the presence of moderate dead time and are popular in process industries because the response is non-oscillatory. They are a simpler alternative to full DTC when $\theta/\tau$ is moderate.

### Modified Smith Predictors for Disturbance Rejection and Integrating Processes

The standard Smith predictor has limitations:

1. It responds slowly to load disturbances on lag-dominant processes, because the primary controller is tuned for setpoint response.
2. It cannot be applied directly to integrating processes, since the model difference does not remove the integrator's steady-state error from a load disturbance.
3. It cannot stabilize unstable processes with the standard structure.

Common remedies:

| Variant | Modification | Purpose |
| --- | --- | --- |
| Two-degree-of-freedom Smith predictor | Separate setpoint filter and disturbance rejection controller | Independent tuning of setpoint and load response |
| Disturbance observer Smith predictor | Adds an observer to estimate and cancel the load disturbance | Improved disturbance rejection |
| Integrating process Smith predictor | Adds a separate path for the integrator, with an additional feedback gain | Eliminates steady-state offset for load changes on integrating plants |
| Unstable process predictor | Uses a stabilizing inner loop around the model | Handles open-loop unstable plants |
| Filtered Smith predictor | Adds a robustness filter in the feedback path of the correction term | Reduces sensitivity to model mismatch |

[Inference: the details of each variant vary in the literature, and the choice depends on the specific process. They are listed as general families rather than as a single standard design.]

### Other Dead Time Compensation Approaches

#### Analytical Predictors

Analytical predictors compute the predicted output $\theta$ ahead using the model and the stored control history. They are similar in structure to the Smith predictor but formulated for processes with specific dynamic structures, including integrators.

#### Model Predictive Control

Model predictive control (MPC) includes the dead time explicitly in its prediction model, with the delay represented by shifting the input sequence. The optimizer then naturally accounts for control actions that are already "in the pipeline." MPC is a general DTC method for multivariable processes with constraints.

#### Feedforward Compensation

When a measured disturbance arrives before it affects the process, feedforward control (with a matching delay) can cancel part of the disturbance despite the dead time. It complements DTC because the Smith predictor has limited disturbance rejection.

#### Gain Reduction (Detuning) and Special PID Settings

When the controller must remain a simple PID, the standard approach is to reduce the gain and lengthen the integral time. This is usually adequate for $\theta/\tau < 0.5$.

#### Sampled or Delayed Measurements

For analyzers with long sample cycles, a sample-and-hold approach with an inferential estimate (also called a soft sensor) bridges the gap between samples. The Smith predictor is combined with the measurement delay and update-driven correction. A model-based estimate runs at the PLC scan rate, and each new analyzer result corrects the estimate's bias.

### Discrete-Time Implementation

#### Delay Implementation

The delay of $\theta_m$ seconds is implemented as a buffer of $N$ samples:

$$N = \operatorname{round}\left(\frac{\theta_m}{T_s}\right)$$

The delayed output is $y_{m,\theta}(k) = y_{m,0}(k - N)$. If $\theta_m$ is not a multiple of $T_s$, linear interpolation between two buffer entries gives a fractional delay.

#### Discrete First-Order Model

For the delay-free model $G_m(s) = k_m/(\tau_m s + 1)$, the exact discretization with a zero-order hold is:

$$y_{m,0}(k) = a\,y_{m,0}(k-1) + k_m\,(1 - a)\,u(k-1), \qquad a = e^{-T_s/\tau_m}$$

This form is stable and exact for piecewise-constant inputs, and it is preferred over the explicit Euler form when $T_s$ is not much smaller than $\tau_m$.

#### Sample Time Selection

Choose $T_s$ so that:

- $T_s \le \tau/10$ for a good representation of the dynamics.
- $T_s \le \theta/5$ for a reasonable delay resolution, noting that the buffer length is $N = \theta/T_s$.

A very small $T_s$ requires a long buffer. For example, $\theta = 300$ s at $T_s = 0.1$ s needs 3000 samples. A coarser $T_s$ is usually adequate, and it can be supplemented by interpolation.

### PLC Implementation

#### Execution Order and Timing

- Run the loop in a cyclic task with a fixed period. The model's discretization and the buffer length depend on $T_s$, so a variable scan time corrupts the model.
- Execution order in each scan: read and condition the PV, update the model and buffer using the previous scan's output, compute the corrected feedback signal, execute the PID, limit the output, write the output, and push the output into the model input.
- The model must use the **actual** controller output after limiting and rate limiting, not the unlimited PID output. This keeps the model consistent with the process and provides a form of anti-windup.

#### Structured Text: Dead-Time Buffer and Smith Predictor

The following IEC 61131-3 blocks implement a fractional-delay buffer and a Smith predictor feedback correction. Adjust data types and instruction names to your platform.

```iecst
FUNCTION_BLOCK FB_DelayLine
VAR_INPUT
    X       : REAL;
    Delay   : REAL := 0.0;      // [s]
    Ts      : REAL := 0.5;      // [s], must equal the real call period
    Reset   : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    Y       : REAL;
END_VAR
VAR
    Buf     : ARRAY[0..1999] OF REAL;   // supports Delay up to 1998 * Ts
    Idx     : INT := 0;
    Init    : BOOL := TRUE;
    Pos     : REAL;
    N0, N1  : INT;
    Frac    : REAL;
    R0, R1  : INT;
    I       : INT;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

IF Init OR Reset THEN
    FOR I := 0 TO 1999 DO
        Buf[I] := X;
    END_FOR;
    Idx  := 0;
    Init := FALSE;
END_IF;

Buf[Idx] := X;

// Fractional delay by linear interpolation between two stored samples
Pos  := LIMIT(0.0, Delay / Ts, 1998.0);
N0   := REAL_TO_INT(FLOOR(Pos));
N1   := N0 + 1;
Frac := Pos - INT_TO_REAL(N0);

R0 := Idx - N0;
IF R0 < 0 THEN R0 := R0 + 2000; END_IF;
R1 := Idx - N1;
IF R1 < 0 THEN R1 := R1 + 2000; END_IF;

Y   := (1.0 - Frac) * Buf[R0] + Frac * Buf[R1];
Idx := (Idx + 1) MOD 2000;
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_SmithPredictor
VAR_INPUT
    PV          : REAL;              // Measured (delayed) process variable
    U           : REAL;              // Actual controller output applied to the process (after limits)
    Km          : REAL := 1.0;       // Model gain (PV units per output unit)
    Tm          : REAL := 40.0;      // Model time constant [s]
    Thetam      : REAL := 30.0;      // Model dead time [s]
    U_Nominal   : REAL := 0.0;       // Output at the model's reference operating point
    PV_Nominal  : REAL := 0.0;       // PV at the model's reference operating point
    Enable      : BOOL := TRUE;
    Ts          : REAL := 0.5;       // [s]
    Reset       : BOOL := FALSE;     // TRUE: re-initialize the model state
END_VAR
VAR_OUTPUT
    PV_Fb       : REAL;              // Corrected feedback signal for the PID
    Ym0         : REAL;              // Delay-free model output
    YmTheta     : REAL;              // Delayed model output
END_VAR
VAR
    DL          : FB_DelayLine;
    A           : REAL;
    Dev         : REAL;              // Model state in deviation form
    Init        : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 OR Tm <= 0.0 THEN
    PV_Fb := PV;
    RETURN;
END_IF;

IF Init OR Reset THEN
    Dev  := PV - PV_Nominal;         // start from the current PV, so the correction begins at zero
    Init := FALSE;
END_IF;

// Exact first-order update (zero-order hold), in deviation form
A   := EXP(-Ts / Tm);
Dev := A * Dev + Km * (1.0 - A) * (U - U_Nominal);

Ym0 := PV_Nominal + Dev;

DL(X := Ym0, Delay := Thetam, Ts := Ts, Reset := Reset);
YmTheta := DL.Y;

IF Enable THEN
    PV_Fb := PV + (Ym0 - YmTheta);
ELSE
    PV_Fb := PV;
END_IF;
END_FUNCTION_BLOCK
```

Notes on the blocks:

- The model works in deviation form around a nominal operating point, which avoids requiring the model to represent the absolute PV.
- On initialization or reset, the model state is set to the current PV and the delay line is filled with that value, so the correction term starts at zero and no step appears in the feedback signal.
- The delay buffer holds 2000 samples. At $T_s = 0.5$ s, it supports delays up to about 999 s. Enlarge the array or increase $T_s$ for longer delays.
- When `Enable` is FALSE, the controller sees the raw PV, which provides a path to fall back to a plain PID if the model becomes invalid.

#### Structured Text: Program Using the Smith Predictor

```iecst
PROGRAM PRG_SmithPredictorTemp            // Called from a 500 ms cyclic task
VAR
    TT_PV          : REAL;                // Downstream temperature [degC]
    TT_OK          : BOOL := TRUE;
    Temp_SP        : REAL := 180.0;
    CmdAuto        : BOOL;                // TRUE: Auto, FALSE: Manual
    CmdDTC         : BOOL := TRUE;        // Operator enable for the Smith predictor
    Heater_Manual  : REAL := 40.0;        // Manual output [%]
    Heater_Cmd     : REAL;                // Heater command [%]
    Heater_Nominal : REAL := 40.0;
    Temp_Nominal   : REAL := 180.0;

    SP_Block       : FB_SmithPredictor;
    PID_Temp       : FB_PID;
    ModeAuto       : BOOL;
    DTC_On         : BOOL;
    PrevDTC        : BOOL;
END_VAR

ModeAuto := CmdAuto AND TT_OK;
DTC_On   := CmdDTC AND TT_OK;

// Update the model with the output applied in the previous scan
SP_Block(
    PV         := TT_PV,
    U          := Heater_Cmd,
    Km         := 1.2,
    Tm         := 40.0,
    Thetam     := 30.0,
    U_Nominal  := Heater_Nominal,
    PV_Nominal := Temp_Nominal,
    Enable     := DTC_On,
    Ts         := 0.5,
    Reset      := (DTC_On AND NOT PrevDTC));   // clean start when the predictor is enabled
PrevDTC := DTC_On;

PID_Temp(
    PV             := SP_Block.PV_Fb,
    SP             := Temp_SP,
    Kp             := SEL(DTC_On, 0.56, 1.67),   // plain PI settings vs Smith predictor settings
    Ti             := 40.0,
    Td             := 0.0,
    Ts             := 0.5,
    OutMin         := 0.0,
    OutMax         := 100.0,
    ReverseActing  := TRUE,
    TrackEnable    := NOT ModeAuto,
    TrackValue     := Heater_Manual,
    HoldIntegrator := FALSE);

IF ModeAuto THEN
    Heater_Cmd := PID_Temp.Out;
ELSE
    Heater_Cmd := LIMIT(0.0, Heater_Manual, 100.0);
END_IF;
END_PROGRAM
```

Design notes on this program:

- `FB_PID` is any PID block that provides output limits, a tracking input for bumpless transfer, and anti-windup. Built-in blocks from Siemens, Rockwell, and CODESYS provide equivalents.
- The model is fed with `Heater_Cmd`, the actual applied output, which is clamped and set in manual. This keeps the model synchronized even while the loop is in manual, so the predictor is ready when the loop returns to auto.
- Two gain sets are selected by the DTC enable, because a Smith predictor gain is not valid with the raw PV, and a plain PI gain is too conservative with it. Switching the sets changes the controller gain, so perform the switch only at a steady operating point or with tracking enabled.
- On a bad PV signal, the program forces Manual and disables the predictor. The fail-safe behavior must follow the process hazard analysis.
- The predictor correction uses the output applied during the previous scan, which adds one sample of delay to the model update. This is negligible when $T_s \ll \tau$.

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Rockwell Automation (Studio 5000 Logix):** The `DEDT` (dead time) instruction provides a delay, and the `LDLG` (lead-lag) instruction provides a first-order lag. These can be combined to build the model and delay for a Smith predictor ahead of a `PIDE` instruction. Confirm the maximum delay and the sampling behavior in the firmware documentation.
- **Siemens (S7-1200/1500, TIA Portal):** There is no built-in Smith predictor in the standard `PID_Compact`. Implement the model and the delay buffer in a function block called from a cyclic interrupt OB, and feed the corrected PV to the PID. Use arrays and a circular index for the delay.
- **CODESYS-based controllers:** Use the custom blocks above, or the library blocks for delay and lag if available, in a cyclic task with fixed period.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Implement the delay with array instructions or the platform's FIFO or shift-register instructions. Some DCS-style function blocks include a dead-time compensation or predictor function. Verify availability for your model.

### Handling Variable Dead Time

Dead time often depends on a process variable. In a pipe or conveyor, $\theta = L/v$ where $L$ is the length and $v$ the velocity or throughput.

- **Scheduled dead time:** Calculate $\theta_m$ online from the measured flow or speed, and apply it in the delay block. Use a filtered flow signal, and bound $\theta_m$ to the buffer length.
- **Gain and time constant scheduling:** If $k$ and $\tau$ also vary with throughput, schedule them in the model and in the controller.
- **Buffer handling with a changing delay:** A changing $N$ moves the read pointer. Large step changes in the delay can produce discontinuities. Rate-limit the change in $\theta_m$.
- **Distance-velocity delay:** For long transport delays at variable speed, a more exact method tracks the material position by accumulating $\int v\,dt$ until it reaches $L$. This approach is related to the buffer method but uses the integrated velocity rather than elapsed time.

[Inference: the benefit of scheduled dead time depends on the accuracy of the velocity or flow measurement and on how repeatable the relation $\theta = L/v$ is.]

### Anti-Windup and Mode Transfers

- **Model input is the applied output.** Feeding the model with the limited, applied output provides implicit anti-windup, because the model sees what the process sees. The PID block should still use back-calculation or conditional integration, since its integral term is a separate state.
- **Manual mode:** Keep the model running with the manual output so the model state stays aligned with the process. The correction term $y_{m,0} - y_{m,\theta}$ is then consistent at the transfer to automatic.
- **Bumpless enable and disable:** Switching the predictor on or off changes the feedback signal by $y_{m,0} - y_{m,\theta}$. When the process is at steady state, this difference is zero, so the switch is bumpless. In transients, fade the correction in or out, or switch only at steady state.
- **Reinitialize on large model errors:** If the model output and the process deviate beyond a threshold for a sustained time, alarm and disable the predictor, and fall back to a detuned PID.

### Commissioning Procedure

1. **Verify the instrumentation.** Check the sensor location, the response time, and the signal filtering. Remove unnecessary filtering, which adds delay.
2. **Perform step tests** at representative operating points, in both directions, and fit FOPDT models.
3. **Evaluate the controllability ratio.** If $\theta/\tau$ is small, tune a conventional PI or PID and skip DTC.
4. **Tune a plain PI first** as a fallback and for comparison.
5. **Build the predictor** with the model parameters. With the loop in manual, check that the model output tracks the real PV response to output steps. The prediction error $y - y_{m,\theta}$ should be small and settle to near zero.
6. **Enable the predictor in auto** with conservative settings. The model dead time is set equal to or slightly longer than the measured value.
7. **Test setpoint changes and load disturbances,** then deliberate model errors ($\pm 20$ % in $\theta_m$ and $k_m$) to see the robustness.
8. **Increase the controller gain gradually** toward the design value while observing oscillation.
9. **Document** the model parameters, the tuning, and the fallback procedure.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Oscillation after enabling the predictor | Model dead time too short, gain too high, or model gain error | Increase $\theta_m$ to the measured value or slightly above; reduce $K_c$; verify $k_m$ |
| Sluggish response, no benefit over PID | Model dead time too long, or detuned too far | Re-identify $\theta$; increase the gain |
| Persistent offset | Model gain error with a controller lacking integral action, or integrating process | Include integral action; use an integrating-process variant |
| Poor load disturbance rejection | Standard Smith predictor limitation | Use a two-degree-of-freedom or disturbance observer variant; add feedforward |
| Jump at enabling the predictor | Model not initialized to the current PV | Reset the model and delay line at enable |
| Model output drifts away from PV in manual | Model not fed with the applied output; wrong nominal values | Feed the actual applied output; correct the nominal point |
| Behavior changes with throughput | Variable dead time | Schedule $\theta_m$, $k_m$, and $\tau_m$ with throughput |
| Instability at high throughput | Dead time shorter than the model at high speed | Schedule the delay; or use the shortest expected delay and detune |
| Different behavior than designed | Task period differs from the configured $T_s$ | Verify the real scan period and use a fixed cyclic task |
| Noise amplification | Large gain with unfiltered PV | Filter the PV with a small time constant; reduce gain |

### Common Pitfalls

1. Applying DTC to a process where $\theta/\tau$ is small, adding complexity with no benefit.
2. Using a model dead time shorter than the true dead time, which reduces the stability margin.
3. Ignoring sensor, analyzer, and sampling delays when estimating $\theta$.
4. Feeding the model with the PID's unlimited output instead of the actual applied output.
5. Not initializing the model state and delay buffer at startup and at mode changes.
6. Using a Smith predictor on an integrating or unstable process with the standard structure.
7. Expecting the Smith predictor to remove the initial disturbance excursion, which the dead time makes unavoidable.
8. Tuning the controller as if the model were perfect, with no margin for model error.
9. Running the loop in a task with a variable period while the model and buffer assume a fixed $T_s$.
10. Not providing a fallback to a plain PID when the model is invalid or the signal fails.
11. Fixed dead time in a process where the delay changes with throughput.
12. Switching between plain PID and predictor gain sets without tracking.

**Conclusion**

Dead time compensation allows higher controller gains on processes with significant delay by using a process model to predict the effect of past control actions. The Smith predictor and its IMC equivalent cancel the delay from the characteristic equation when the model is accurate, so the controller can be tuned for the delay-free process and the setpoint response is simply shifted by the dead time. The approach is sensitive to model errors, especially underestimated dead time, and the standard structure has limited disturbance rejection and cannot handle integrating or unstable processes without modification. Reliable PLC implementations depend on a fixed sample time, a correctly sized delay buffer, a model fed with the actual applied output, proper initialization and mode transfer logic, scheduled parameters for variable delay, and a fallback to a detuned PID. Behavior varies with the process, instrumentation, and controller platform, so verify the design in simulation or in a controlled commissioning environment before applying it to a live process.

**Related Topics**

- PID tuning methods (SIMC, Lambda, Ziegler-Nichols, relay autotuning)
- Internal Model Control design
- Process identification and FOPDT model fitting
- Feedforward control and measured disturbance compensation
- Model predictive control and delay handling
- Control of integrating and unstable processes
- Inferential control and soft sensors
- Cascade control for reducing effective dead time
- Anti-windup methods and bumpless transfer
- Cyclic task design and scan-time management in PLCs
- Analyzer sampling and sample-and-hold compensation