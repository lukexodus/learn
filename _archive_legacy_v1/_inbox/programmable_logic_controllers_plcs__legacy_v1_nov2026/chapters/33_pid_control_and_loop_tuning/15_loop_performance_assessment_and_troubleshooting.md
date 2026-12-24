## Loop Performance Assessment and Troubleshooting


### Overview

A PLC control loop is never finished at commissioning. Instruments drift, valves wear, process gains change with throughput, operators change modes, and tuning that was acceptable at start-up becomes sluggish or oscillatory. **Loop performance assessment** is the practice of measuring how well a loop meets its objectives using quantitative indices computed from logged data and test results. **Loop troubleshooting** is the structured search for the root cause when a loop underperforms, and it covers instrumentation, I/O, PLC program, actuator, process, and tuning.

Studies of industrial plants consistently report that a large share of loops perform poorly, and that most of the root causes are not the tuning parameters themselves but valves, sensors, scaling, saturation, mode logic, or program timing [Inference: commonly cited survey finding; the proportions vary by industry and study]. The central principle is therefore to **verify the measurement and the final element before changing tuning**. Retuning a loop around a sticking valve or a noisy sensor hides the fault and makes the loop fragile.

Terms used throughout:

- **PV** is the process variable (the measurement) and **SP** is the setpoint.
- **CV** is the control variable, also called controller output (OP) or manipulated variable (MV), normally expressed in percent.
- **Error** is $e = SP - PV$.
- **Regulatory (disturbance rejection) performance** is how well the loop holds the PV at a constant SP against disturbances. **Servo (setpoint tracking) performance** is how well the PV follows SP changes.

**Key Points**

- Assess performance with data (trends, step tests, indices), not impressions. Operators typically complain about a loop only when it is already poor.
- Diagnose from the process outward: sensor, I/O, PLC program, actuator, process, then tuning.
- Many tuning-looking symptoms (oscillation, sluggishness, offset) are actually caused by nonlinearities such as valve stiction, saturation, or quantization.
- Behavior of timing, anti-windup, and mode features varies by vendor, firmware, and software version. Verify against the documentation for the installed platform.

### Performance Objectives and Metrics

#### Choosing the Objective

Different loops need different objectives, and the objective determines which metrics matter.

| Loop role | Primary objective | Typical metrics |
| --- | --- | --- |
| Tight regulation of a quality variable | Minimize variability around SP | Standard deviation of error, IAE, variance ratio |
| Surge or buffer level | Smooth manipulated flow while keeping level within limits | Maximum deviation, CV total variation |
| Flow or pressure inner loop in cascade | Fast, well-damped response to SP changes from the outer loop | Rise time, overshoot, settling time |
| Batch or setpoint-driven loop | Fast, low-overshoot SP tracking | Overshoot, settling time, ITAE |
| Utility or non-critical loop | Stability with minimal actuator wear | Oscillation flag, valve travel |

#### Step-Response (Time-Domain) Metrics

For a setpoint step from $y_0$ to $y_f$, standard metrics are:

| Metric | Definition |
| --- | --- |
| Rise time | Time to go from 10% to 90% of the final change (some references use 0% to 100%) |
| Peak overshoot | $M_p = \dfrac{y_{peak} - y_f}{y_f - y_0} \times 100\%$ |
| Peak time | Time at which the first peak occurs |
| Settling time | Time after which the PV stays inside a band (commonly 2% or 5% of the step) around the final value |
| Decay ratio | $DR = A_2/A_1$, the ratio of the second peak amplitude to the first peak amplitude, both measured from the final value |
| Steady-state error | $\lvert SP - PV \rvert$ after settling; nonzero indicates missing integral action, saturation, or deadband |

A decay ratio of $0.25$ ("quarter-amplitude damping") is a classic aggressive tuning target. Many modern practices target less oscillatory responses such as decay ratios below roughly $0.1$ to $0.25$ and overshoot below about $10\%$ to $20\%$ [Inference: heuristics; targets depend on the process and objective].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="100%" role="img" aria-labelledby="stepTitle stepDesc">
<title id="stepTitle">Step Response Performance Metrics (svg_diagram)</title>
<desc id="stepDesc">An underdamped step response with annotated peak overshoot, rise time, and settling time within a five percent band.</desc>
<rect x="0" y="0" width="780" height="380" fill="#f8fafc" stroke="#cbd5e1" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Step Response Performance Metrics (svg_diagram)</text>
<rect x="70" y="122" width="670" height="16" fill="#fde68a" opacity="0.6" />
<line x1="70" y1="290" x2="740" y2="290" stroke="#334155" stroke-width="1.5" />
<line x1="70" y1="290" x2="70" y2="60" stroke="#334155" stroke-width="1.5" />
<text x="735" y="282" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">time</text>
<text x="76" y="68" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">PV</text>
<line x1="70" y1="130" x2="740" y2="130" stroke="#16a34a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="742" y="118" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#14532d">SP (final value)</text>
<polyline fill="none" stroke="#2563eb" stroke-width="2.5" points="70,290 90,272.8 110,232.3 130,184.8 150,141.7 170,110.3 190,93.7 207,89.4 230,95 270,117.8 310,135.8 350,140.2 390,135.7 430,130.1 470,127.5 510,127.9 550,129.4 630,130 710,130" />
<circle cx="207" cy="89.4" r="4" fill="#dc2626" />
<line x1="207" y1="89" x2="207" y2="130" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="216" y="84" font-family="Arial, sans-serif" font-size="11" fill="#7f1d1d">Peak overshoot</text>
<line x1="89" y1="290" x2="89" y2="300" stroke="#334155" />
<line x1="148" y1="290" x2="148" y2="300" stroke="#334155" />
<line x1="89" y1="298" x2="148" y2="298" stroke="#334155" stroke-width="1.5" />
<text x="118" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Rise time (10% to 90%)</text>
<line x1="362" y1="138" x2="362" y2="332" stroke="#7c3aed" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="70" y1="330" x2="362" y2="330" stroke="#7c3aed" stroke-width="1.5" />
<text x="216" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4c1d95">Settling time (5% band)</text>
<rect x="520" y="200" width="210" height="48" rx="5" fill="#ffffff" stroke="#94a3b8" />
<rect x="530" y="212" width="22" height="10" fill="#fde68a" opacity="0.8" />
<text x="560" y="221" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Settling band, 5% of step</text>
<line x1="530" y1="236" x2="552" y2="236" stroke="#2563eb" stroke-width="2.5" />
<text x="560" y="240" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">PV response</text>
</svg>

#### Integral Error Criteria

Integral criteria summarize the whole response in one number. With sampling period $T_s$ and error samples $e_k$ at times $t_k = kT_s$, the discrete forms are:

$$IAE = \sum_{k} \lvert e_k \rvert\,T_s \qquad ISE = \sum_{k} e_k^2\,T_s \qquad ITAE = \sum_{k} t_k\,\lvert e_k \rvert\,T_s$$

- **IAE** (integral of absolute error) weights all errors proportionally and is the most widely used index for disturbance rejection.
- **ISE** (integral of squared error) penalizes large errors more heavily and tolerates small persistent errors.
- **ITAE** (integral of time-weighted absolute error) penalizes errors that persist late in the response, so it favors fast settling and is common for setpoint tracking.

**Example**

Error samples at $T_s = 1\ \text{s}$, starting at $t = 0$: $e = [4,\ 3,\ 1,\ -1,\ -2,\ -1,\ 0.5]$.

$$IAE = (4 + 3 + 1 + 1 + 2 + 1 + 0.5)(1) = 12.5$$



$$ISE = (16 + 9 + 1 + 1 + 4 + 1 + 0.25)(1) = 32.25$$



$$ITAE = (0\cdot4 + 1\cdot3 + 2\cdot1 + 3\cdot1 + 4\cdot2 + 5\cdot1 + 6\cdot0.5)(1) = 24$$

**Output**

The index values only have meaning relative to a baseline or to another loop with the same units and disturbance. Always compare like with like: same SP change or disturbance, same window length, and the same engineering units.

#### Actuator-Effort Metrics

A loop that achieves low IAE by thrashing the valve wears equipment and may destabilize neighboring loops. Common measures are:

$$TV = \sum_{k=1}^{N} \lvert u_k - u_{k-1} \rvert$$

where $u_k$ is the CV in percent. $TV$ (total variation) is the accumulated CV movement over the window. Related measures are the standard deviation of CV, the number of CV direction reversals, and (for valves with position feedback) total valve travel. Evaluate $TV$ per unit time so windows of different length compare fairly.

#### Variability and Benchmark Metrics

- **Standard deviation of error** $\sigma_e$, and the ratio $\sigma_e / \sigma_{e,baseline}$ against a known-good baseline.
- **Variance ratio versus manual (open-loop) variability.** A loop whose PV variance in automatic exceeds its variance in manual (with the same disturbances) is making the process worse [Inference: this check needs a comparable disturbance environment].
- **Minimum-variance (Harris) index.** The best achievable output variance for a feedback controller with a process delay of $d$ samples is bounded below by the minimum-variance value $\sigma^2_{mv}$. The Harris index compares it with the actual variance:

$$\eta = \frac{\sigma^2_{mv}}{\sigma^2_y},\qquad 0 \le \eta \le 1$$

A value near 1 means the loop is already close to the minimum-variance limit for its delay, and a value near 0 means large potential improvement from retuning or fixing faults. $\sigma^2_{mv}$ is typically estimated by fitting a time-series (autoregressive) model to the PV or error under routine operation and summing the first $d$ squared impulse-response coefficients scaled by the innovation variance:

$$\sigma^2_{mv} = \sigma_a^2 \sum_{i=0}^{d-1} \psi_i^2$$

where $\sigma_a^2$ is the variance of the model's white-noise innovation and $\psi_i$ are the impulse-response coefficients. The index requires a good estimate of the delay $d$, and it measures only variance, not actuator effort or robustness. Interpreting threshold values such as $\eta < 0.3$ as "poor" is a common site convention rather than a standard [Inference].

#### Operational KPIs

These metrics detect problems that variance metrics miss, such as loops that nobody is using.

| KPI | What it reveals | Typical use |
| --- | --- | --- |
| Time in Auto (service factor) | Operators have abandoned the loop if it is low | Flag loops below a site threshold while the process is running |
| Fraction of time CV is saturated | Insufficient actuator range, windup, or infeasible SP | Flag loops spending more than a few percent of time at a limit |
| Mode changes and SP changes per shift | Operator distrust or interaction | Rank for review |
| PV quality or bad-data fraction | Sensor, I/O, or communication faults | Flag intermittent faults |
| Alarm count linked to the loop | Operational impact | Prioritize loops |
| Oscillation flag | Presence of sustained cycling | Triggers diagnosis |

Thresholds are site-specific. Typical starting values might be above 90% time in Auto and below 5% time saturated while running [Inference: starting values, not standards].

### Data Collection and Test Procedures

#### What to Log

For every loop of interest, log at least: SP, PV, CV (controller output), mode (Auto, Manual, Cascade), and, where available, the valve or drive position feedback, feedforward or disturbance signals, and data-quality flags. For cascade loops, log both the primary and secondary signals. Logging the actuator feedback is what separates a controller problem from a valve problem.

#### Sampling and Data Quality

- **Log at a rate at least as fast as the loop executes**, preferably at the loop sample time. Oscillation analysis needs at least 2 points per cycle in theory, and about 10 or more per cycle in practice [Inference: practical guideline].
- **Beware historian compression.** Many historians store a point only when it moves outside a deadband (for example, swinging-door compression). Compressed data distorts IAE, hides small oscillations, and makes stiction look like clean ramps. Use uncompressed or high-resolution capture for assessment.
- **Beware aliasing.** A signal sampled more slowly than twice its highest frequency content folds into lower frequencies (the Nyquist limit is $f_N = 1/(2T_s)$). A fast oscillation logged at a slow rate can appear as a slow wander.
- **Keep timestamps consistent** across all logged signals and note any task or network latency.
- **Clean the data:** exclude periods when the loop was in Manual, when PV quality was bad, during start-up and shutdown, and during known upsets unless they are the subject of the study. Remove obvious outliers and consider removing slow trends before computing variance.
- **Use enough data.** A common practice is to collect at least 10 oscillation periods, or several times the closed-loop settling time, and at least on the order of a thousand samples for variance-based indices [Inference: guideline].

#### Test Types

| Test | Setup | What it reveals |
| --- | --- | --- |
| Setpoint step (closed loop) | Make a small SP change in Auto | Servo response: rise time, overshoot, settling time |
| Open-loop step (bump test) | Place loop in Manual, step CV by a small amount, record PV | Process gain, time constant, dead time, direction, nonlinearity |
| Disturbance injection | Step a known disturbance or feedforward input | Regulatory response, feedforward quality |
| Valve step test | Step CV in small increments in Manual with positioner or flow feedback | Stiction, deadband, backlash, resolution |
| Ramp or sweep | Slowly vary CV across its range | Process gain nonlinearity and valve characteristic |
| Relay or ultimate-gain test | Controlled oscillation under relay feedback | Ultimate gain $K_u$ and period $P_u$ for margin estimation |

#### Safe Test Practice

1. Obtain operations approval and agree on limits for PV excursions before testing.
2. Never test loops that are part of a safety function by overriding the safety system. Test only the basic process control layer.
3. Start from a steady operating point and record a baseline before the step.
4. Choose a step large enough to exceed noise and valve deadband (a few percent of CV is common) but small enough to keep the process near linear and safe [Inference: typical range, process-specific].
5. Prepare a revert plan: record the original CV, mode, and tuning values so they can be restored immediately.
6. Test in both directions. Differences between upward and downward steps expose nonlinearity or valve asymmetry.

#### Process Model Identification from a Bump Test

Many self-regulating processes are approximated by a first-order-plus-dead-time (FOPDT) model:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

with process gain $K$, time constant $\tau$, and dead time $\theta$. From an open-loop CV step of size $\Delta u$ producing a final PV change $\Delta y$:

$$K = \frac{\Delta y}{\Delta u}$$

A two-point method (Smith's method) uses the times $t_{28.3}$ and $t_{63.2}$ at which the PV has reached 28.3% and 63.2% of its final change, measured from the moment of the CV step:

$$\tau = 1.5\,(t_{63.2} - t_{28.3}),\qquad \theta = t_{63.2} - \tau$$

For an integrating process (such as a tank level), the model is $G(s) = K_i e^{-\theta s}/s$, where $K_i$ is the change in PV slope per unit CV change.

**Example**

A CV step of $\Delta u = 10\%$ produces a final PV change of $\Delta y = 5\ \text{units}$. The PV reaches 28.3% of its final change at $t_{28.3} = 20\ \text{s}$ and 63.2% at $t_{63.2} = 50\ \text{s}$.

$$K = \frac{5}{10} = 0.5\ \text{units/\%},\qquad \tau = 1.5(50 - 20) = 45\ \text{s},\qquad \theta = 50 - 45 = 5\ \text{s}$$

**Output**

The model is $G(s) = 0.5\,e^{-5s}/(45s + 1)$. The ratio $\theta/\tau = 0.11$ shows a lag-dominant process that is relatively easy to control. When $\theta/\tau$ approaches or exceeds 1, the process is dead-time dominant, fast tuning is not possible, and long dead time (or long sample time) limits what any feedback tuning can achieve.

#### Checking Existing Tuning Against the Model

A tuning rule such as SIMC (simple internal model control) gives PI settings from the FOPDT parameters and a chosen closed-loop time constant $\tau_c$:

$$K_c = \frac{\tau}{K\,(\tau_c + \theta)},\qquad T_i = \min\left[\tau,\ 4(\tau_c + \theta)\right]$$

A common balanced choice is $\tau_c = \theta$, giving $K_c K = \dfrac{\tau}{2\theta}$. Here $K_c$ is the controller gain and $T_i$ is the integral time in the dependent (ISA) form of the PID equation, in which one gain multiplies the proportional, integral, and derivative terms. If gains are expressed in percent of span, convert $K$ to percent of PV span per percent of CV span before comparing.

**Example**

Using the model above with $\tau_c = \theta = 5\ \text{s}$ and $K = 0.5$:

$$K_c = \frac{45}{0.5\,(5 + 5)} = 9,\qquad T_i = \min[45,\ 40] = 40\ \text{s}$$

**Output**

If the loop currently runs with $K_c = 1$ and $T_i = 300\ \text{s}$, it is far more conservative than the model supports, and a slow tail back to SP after disturbances is expected. If it runs with $K_c = 30$, it is likely near instability. The comparison is a screening tool. Final tuning should be verified on the process [Inference: rule-based settings are starting points].

### Diagnostic Signatures in Trend Data

Reading trends of SP, PV, and CV together reveals most common faults. The table lists typical patterns and the causes they suggest. A pattern is a hint, not proof, so confirm with a test.

| Trend pattern | Likely causes | Confirming check |
| --- | --- | --- |
| Sustained sinusoidal oscillation of PV and CV | Gain too high or integral too fast, or dead time increase, or a limit cycle from a nonlinearity | Reduce gain by about half and see whether the oscillation shrinks or its period changes |
| PV roughly square or flat-topped with CV triangular or sawtooth, nearly constant period | Valve stiction or deadband with integral action (stick-slip limit cycle) | Plot PV against CV and look for a loop or jumps. Run a valve step test |
| CV pinned at 0% or 100% for long periods | Actuator saturation, undersized or oversized valve, infeasible SP, windup, active override | Check valve sizing, SP feasibility, anti-windup, and override selectors |
| PV recovers very slowly with a long tail toward SP | Integral action too weak (large $T_i$), gain too low, or output rate limit | Compare tuning with FOPDT-based values |
| Large overshoot after SP step with little damping | Gain too high or integral too fast, derivative on error causing kick, or windup | Examine CV during the step. Test with smaller gain or setpoint weighting |
| PV stays offset from SP with CV flat | No integral action, error deadband, output limit, or loop in Manual or tracking | Check mode, limits, deadband settings |
| Noisy CV with high-frequency chatter | Measurement noise amplified by derivative or high gain, quantization, inadequate filtering, short sample time | Spectrum of PV, check derivative and filter, check analog resolution |
| PV flat-lined (exactly constant) | Failed sensor, frozen communication, I/O fault holding last value | Check quality flags and update counters |
| Oscillation appears in many loops at the same period | External disturbance or plant-wide interaction | Compare periods across loops |
| Sudden step change in CV at mode change | Missing bumpless transfer or initialization | Inspect initialization and tracking logic |
| Good response at one throughput, poor at another | Nonlinear process gain, valve characteristic, or changing dead time | Repeat bump test at both operating points |
| PV follows CV but with delayed, staircase motion | Valve deadband or backlash, positioner problem | Valve step test with small increments |

#### Oscillation Analysis Tools

- **Autocorrelation:** for error samples $e_i$ with mean $\bar e$, the normalized autocorrelation at lag $k$ is

$$r_k = \frac{\sum_i (e_i - \bar e)(e_{i+k} - \bar e)}{\sum_i (e_i - \bar e)^2}$$

A periodic autocorrelation function that decays slowly indicates a sustained oscillation, and the lag between peaks gives the period.

- **Power spectrum:** a strong spectral peak shows the oscillation frequency, and a broad hump shows random disturbances.
- **Cross-comparison:** if oscillations in several loops share one period, find the common source (often one oscillating loop or an external disturbance) and fix it first.

**The gain-reduction test.** For an oscillation caused by aggressive tuning of a roughly linear loop, lowering the controller gain reduces the amplitude and usually lengthens or removes the oscillation. For an oscillation caused by valve stiction or similar nonlinearity, lowering the gain often leaves a persistent cycle whose period and amplitude change little [Inference: a useful heuristic, not a conclusive test].

### Systematic Troubleshooting Method

#### Layered Approach

Work from the field outward toward the controller settings:

1. **Process and operating conditions:** Has throughput, feed composition, or temperature changed? Has a disturbance or interacting loop changed?
2. **Sensor and transmitter:** range, calibration, damping, response time (for example, thermowell lag), impulse lines, installation, noise, drift.
3. **I/O and communications:** module configuration, filtering, resolution, update rate, scaling, quality flags, network delays or stale data.
4. **PLC program:** task period and jitter, scaling, units, action direction, mode logic, limits, anti-windup, initialization, feedforward, cascade wiring, integer truncation.
5. **Final control element:** valve, positioner, drive, or pump: stiction, deadband, backlash, sizing, characteristic, saturation, air supply.
6. **Tuning:** only after layers 1 to 5 are verified. Retune from an identified model.

```mermaid
flowchart TD
    A["Loop complaint or KPI flag"] --> B{"Loop in Auto and data valid?"}
    B -- "No" --> C["Fix mode logic, PV quality, comms, I/O fault, interlocks"]
    B -- "Yes" --> D{"CV pinned at a limit?"}
    D -- "Yes" --> E["Saturation: check valve or drive sizing, process capacity, SP feasibility, windup, override"]
    D -- "No" --> F{"Sustained oscillation?"}
    F -- "Yes" --> G["Gain-reduction test: cut gain by about half"]
    G --> H{"Does the oscillation shrink or stop?"}
    H -- "Yes" --> I["Tuning too aggressive or process changed: identify model and retune"]
    H -- "No, period persists" --> J["Suspect stiction, backlash, deadband, or external oscillation: valve test, compare other loops"]
    F -- "No" --> K{"Slow response or offset?"}
    K -- "Yes" --> L["Check integral action, output limits, deadband, tracking, conservative tuning"]
    K -- "No" --> M{"Noisy CV or excess actuator travel?"}
    M -- "Yes" --> N["Check sensor noise, derivative and filter, quantization, sample time"]
    M -- "No" --> O{"Poor disturbance rejection?"}
    O -- "Yes" --> P["Consider feedforward, cascade, better tuning, gain scheduling"]
    O -- "No" --> Q["Loop acceptable: record baseline"]
```

#### Assessment Lifecycle

Assessment is continuous. Loops degrade, so monitoring, ranking, diagnosis, repair, verification, and documentation repeat on a schedule.

```mermaid
flowchart LR
    A["Inventory loops and record baseline"] --> B["Monitor KPIs continuously"]
    B --> C["Rank loops by index and economic impact"]
    C --> D["Diagnose worst loops"]
    D --> E["Repair hardware, I/O, and program faults"]
    E --> F["Identify model and retune"]
    F --> G["Verify with step tests and compare indices"]
    G --> H["Document tuning, tests, and findings"]
    H --> B
```

### Root Causes in Detail

#### 1. Tuning Problems

**Too aggressive.** Excess gain or too short an integral time reduces gain and phase margins, causing oscillation. The gain margin can be approximated from the ultimate gain $K_u$ (the gain at which the loop sustains oscillation) as:

$$GM \approx \frac{K_u}{K_c}$$

Typical practice keeps gain margin above roughly 2 and phase margin between about $30^\circ$ and $60^\circ$ [Inference: heuristic ranges]. A related measure, the peak sensitivity

$$M_s = \max_{\omega} \left\lvert \frac{1}{1 + L(j\omega)} \right\rvert$$

where $L(j\omega)$ is the open-loop frequency response, is often targeted between about 1.2 and 2.0, with larger values indicating a fragile loop [Inference: heuristic range].

**Too conservative.** Low gain or large integral time gives slow disturbance rejection and long tails. A quick check for a FOPDT process tuned by the SIMC balance is the product $K\,K_c$ compared with $\tau/(2\theta)$. A product far below that value signals a sluggish loop. A product well above it signals an aggressive loop.

**Wrong tuning basis.** Tuning for setpoint response can give poor disturbance rejection and the reverse. Where both matter, use setpoint weighting or a two-degree-of-freedom structure, which weights the setpoint in the proportional (and derivative) action so setpoint steps are less aggressive without slowing disturbance response.

**Process changed.** Gain, time constant, and dead time drift with throughput, fouling, catalyst age, and season. Retune from a fresh bump test rather than adjusting by trial and error.

#### 2. Valve Stiction, Deadband, and Backlash

Sticking or loose final elements are among the most common causes of persistent oscillation.

- **Stiction (static friction):** the valve stem sticks until the controller output builds up enough force to overcome the friction, then jumps. The result is a stick-slip limit cycle when the controller has integral action: the integral keeps pushing the CV until the valve breaks free and overshoots.
- **Deadband and backlash:** after a direction reversal, the CV must travel through a dead zone before the valve moves at all.
- **Resolution limit:** some positioners cannot move by less than a minimum increment.

**Signatures:** a cycle that persists when tuning is relaxed; a PV-versus-CV plot showing a loop or discontinuous jumps rather than a smooth curve; CV that changes while the valve position feedback stays flat for a while, then jumps.

**Valve step test.** In Manual, apply small CV increments (for example 0.1%, 0.2%, 0.5%, 1%, then reverse) and record the valve position feedback or flow. The smallest increment that moves the valve after a direction reversal indicates the deadband plus stiction. A formal procedure exists in ISA valve response standards [Unverified: confirm the current standard designation and edition with the standards body].

**Remedies, in order of preference:**

1. Repair or replace the valve, packing, or positioner, or re-tune the positioner.
2. Use a valve with a suitable size and characteristic for the duty.
3. Reduce actuator reversals with a modest CV rate limit or output deadband, accepting a small increase in error [Inference: trade-off depends on the loop].
4. Retune with less integral action and no derivative. This reduces cycling but does not remove the cause.
5. Vendor-specific stiction compensation (for example, small CV pulses) exists on some platforms, with effectiveness depending on the process and implementation [Unverified: availability and effect vary by platform].

#### 3. Actuator Saturation and Sizing

When the CV sits at 0% or 100%, the loop has lost control authority. Causes include an undersized valve or pump, a setpoint outside the process capacity, a supply shortage, a limit set too tight, or a disturbance beyond the actuator's range. A valve that is oversized runs at a few percent open, where small CV changes produce large flow changes and where stiction is proportionally worse.

*Windup* is the continued accumulation of the integral term while the output is saturated. When the error finally reverses, the stored integral keeps the output saturated for a long time, producing large overshoot. It is prevented with anti-windup features: conditional integration (clamping), back-calculation, or external tracking inputs. Where the PID block exposes windup flags or tracking inputs, wire them, especially in cascade loops.

#### 4. Sensor and Measurement Problems

| Problem | Effect | Check |
| --- | --- | --- |
| Noise | Amplified by gain and derivative; CV chatter | Trend PV at high resolution, inspect the spectrum |
| Quantization (limited resolution) | Staircase PV, derivative spikes | Compare step size with signal range |
| Excess filtering or damping | Added lag, reduces stability margin | Compare filter time with the process time constant |
| Slow sensor (thermowell, analyzer, long sample line) | Added dead time or lag | Include in the identified model |
| Wrong range or scaling | Gain error, saturation | Compare scaled value with a field reading |
| Drift or calibration error | Offset, wrong operating point | Calibration check |
| Plugged or leaking impulse lines | Sluggish, noisy, or frozen differential-pressure signals | Field inspection |
| Intermittent wiring or loop faults | Spikes, dropouts | Check quality bits and diagnostics |

The quantization step of an $N$-bit input over a span is approximately:

$$q \approx \frac{\text{span}}{2^N}$$

**Example**

A 0 to 100 °C temperature range converted by a 12-bit input gives $q \approx 100/4096 = 0.0244\ ^\circ\text{C}$. With a derivative time $T_d = 5\ \text{s}$ and sample time $T_s = 0.1\ \text{s}$, a one-count change between samples yields a derivative contribution (before gain) of roughly:

$$\frac{T_d}{T_s}\,q = \frac{5}{0.1}(0.0244) \approx 1.22\ ^\circ\text{C equivalent}$$

**Output**

Each single-count flicker of the input produces a derivative kick equal to about $1.2\ ^\circ\text{C}$ of error, which is about 50 counts' worth. Increasing the sample time, filtering the PV, using derivative-on-measurement with a filter, or using a higher-resolution input removes the problem. Always check the real resolution of the input path, including any intermediate scaling in the PLC.

#### 5. PLC Program and Configuration Faults

| Fault | Symptom | Check |
| --- | --- | --- |
| Sample time and task period mismatch | Integral and derivative effects scaled wrongly. A block assuming period $T_s$ but executed every $T_a$ behaves as if $T_i' = T_i\,T_a/T_s$ and $T_d' = T_d\,T_a/T_s$ | Measure actual execution period and compare with the block setting |
| Variable scan time in a free-running task | Inconsistent tuning, jitter | Use a periodic task or cyclic interrupt |
| Wrong action direction (direct vs reverse) | CV runs to a limit immediately | Verify sign with a manual step |
| Unit mismatch (seconds, minutes, milliseconds) | Time constants wrong by factors of 60 or 1000 | Confirm the block's time units |
| Scaling error (PV span or CV span) | Effective gain wrong, saturation | Compare engineering-unit ranges |
| Integer arithmetic truncation | Stair-stepping, lost small errors | Use floating-point for control math |
| Poor mode logic | Bump on transfer, loop stuck in Manual | Review initialization, tracking, and interlocks |
| Missing output tracking in cascade or override | Windup, bumps when selecting | Wire windup flags and initialization signals |
| Setpoint steps with derivative on error | Output spike (derivative kick) | Use derivative on measurement or setpoint weighting |
| Output limits narrower than needed | Saturation, offset | Review limits and rate limits |
| Stale data due to scan ordering | Extra delay of one or more scans | Order execution so inputs are read before the PID and outputs written after |

Many of these faults are specific to how a given vendor's PID block handles timing, scaling, and initialization, so read the block documentation for the exact version.

#### 6. Process Characteristics That Limit Performance

- **Dead-time dominance** ($\theta/\tau$ near or above 1): feedback gain must be low, and improvement comes from reducing the delay, adding a predictive structure, or using feedforward.
- **Nonlinearity:** process gain varies with operating point (for example, a valve with an equal-percentage characteristic, or pH). Use a characterizer, gain scheduling, or retune for the worst case.
- **Integrating processes (levels):** require careful tuning to avoid slow oscillation. Level loops in buffer service are often deliberately tuned loosely.
- **Inverse response (non-minimum phase):** the PV initially moves opposite to the final direction (for example, boiler drum level "shrink and swell"). Gain must be limited, and feedforward or a multi-element structure helps.
- **Open-loop instability:** needs sufficiently fast sampling and conservative design.
- **Interaction:** a loop's tuning changes another loop's behavior. For a two-by-two system with steady-state gains $K_{ij}$, the relative gain for the first pairing is:

$$\lambda_{11} = \frac{1}{1 - \dfrac{K_{12}K_{21}}{K_{11}K_{22}}}$$

Values near 1 indicate little interaction for that pairing. Values far from 1, or negative, indicate strong interaction and a poor pairing. Interacting loops often need detuning of one loop, decoupling, or a different pairing.

#### 7. Communications and Network Effects

Remote I/O, fieldbus, and wireless devices add delay and can freeze or drop updates. Symptoms include periodic bursts of error, a PV that updates in steps, intermittent flat-lines, and loops that behave differently at network load peaks. Check update intervals, timeouts, watchdog behavior, quality flags, and what the block does on bad data (hold, substitute, or revert to Manual). Include communication delays in the loop dead time estimate.

#### 8. Disturbances and External Oscillations

An oscillation in one loop can propagate through the process to others. Compare oscillation periods across loops: loops with the same period likely share a source. Fix the source first (often a sticking valve or a poorly tuned loop), then reassess the others, because many "poor" loops recover without any change.

### Automated Monitoring in the PLC

Basic loop monitoring can run in the same periodic task as the loop. The function block below accumulates indices over an evaluation window and uses the Hägglund oscillation detection idea: monitor the integral of absolute error between successive zero crossings of the error, and count an oscillation event when it exceeds a limit

$$IAE_{lim} = \frac{2a}{\omega_u} = \frac{a\,T_u}{\pi}$$

where $a$ is the smallest oscillation amplitude considered significant and $T_u = 2\pi/\omega_u$ is the oscillation period of interest. A rough estimate of $T_u$ is often taken from the integral time or the ultimate period identified during tuning [Inference: approximation]. Several detections within a window flag a sustained oscillation.

**Example**



```
FUNCTION_BLOCK FB_LoopMonitor
VAR_INPUT
    Enable        : BOOL;
    SP            : REAL;      // setpoint, PV units
    PV            : REAL;      // process variable, PV units
    CV            : REAL;      // controller output, percent
    IsAuto        : BOOL;      // loop in automatic (or cascade) mode
    PVGood        : BOOL;      // PV quality good, no I/O fault
    Ts_s          : REAL;      // execution period, seconds
    WindowSamples : UDINT;     // samples per evaluation window
    CVMin         : REAL;      // CV low limit, percent
    CVMax         : REAL;      // CV high limit, percent
    SatMargin     : REAL;      // percent inside a limit counted as saturated
    ErrHyst       : REAL;      // hysteresis for zero-crossing detection, PV units
    OscAmp        : REAL;      // amplitude threshold a, PV units
    Tu_s          : REAL;      // oscillation period of interest, seconds
    OscCountLim   : UDINT;     // detections per window that raise the flag
    FlatEps       : REAL;      // PV change treated as "no change", PV units
    FlatSamples   : UDINT;     // consecutive unchanged samples before flat-line flag
END_VAR
VAR_OUTPUT
    WindowDone    : BOOL;      // one-scan pulse when a window completes
    IAE           : REAL;      // PV units * seconds (Auto samples only)
    ISE           : REAL;
    MeanAbsErr    : REAL;      // IAE normalized per second of Auto time
    TotalVar      : REAL;      // percent, sum of |delta CV|
    AutoPct       : REAL;      // percent of window in Auto with good PV
    SatPct        : REAL;      // percent of Auto samples with CV at a limit
    OscFlag       : BOOL;      // oscillation detected in last window
    FlatFlag      : BOOL;      // PV flat-lined (live)
END_VAR
VAR
    n, nAuto, nSat, oscCnt, flatCnt : UDINT;
    iaeAcc, iseAcc, tvAcc, iaeSeg   : REAL;
    cvPrev, pvPrev, e, iaeLim       : REAL;
    havePrev                        : BOOL;
    lastSign, sgn                   : INT;
END_VAR

IF NOT Enable THEN
    n := 0; nAuto := 0; nSat := 0; oscCnt := 0; flatCnt := 0;
    iaeAcc := 0.0; iseAcc := 0.0; tvAcc := 0.0; iaeSeg := 0.0;
    havePrev := FALSE; lastSign := 0;
    WindowDone := FALSE; FlatFlag := FALSE;
    RETURN;
END_IF;

WindowDone := FALSE;
e := SP - PV;
n := n + 1;

// Flat-line detection on PV (live indication)
IF havePrev AND (ABS(PV - pvPrev) <= FlatEps) THEN
    flatCnt := flatCnt + 1;
ELSE
    flatCnt := 0;
END_IF;
FlatFlag := (flatCnt >= FlatSamples);

IF IsAuto AND PVGood THEN
    nAuto  := nAuto + 1;
    iaeAcc := iaeAcc + ABS(e) * Ts_s;
    iseAcc := iseAcc + e * e * Ts_s;
    IF havePrev THEN
        tvAcc := tvAcc + ABS(CV - cvPrev);
    END_IF;
    IF (CV >= CVMax - SatMargin) OR (CV <= CVMin + SatMargin) THEN
        nSat := nSat + 1;
    END_IF;

    // Oscillation detection: IAE between zero crossings of the error
    iaeSeg := iaeSeg + ABS(e) * Ts_s;
    IF ABS(e) > ErrHyst THEN
        IF e > 0.0 THEN sgn := 1; ELSE sgn := -1; END_IF;
        IF (lastSign <> 0) AND (sgn <> lastSign) THEN
            iaeLim := OscAmp * Tu_s / 3.14159265;
            IF iaeSeg > iaeLim THEN
                oscCnt := oscCnt + 1;
            END_IF;
            iaeSeg := 0.0;
        END_IF;
        lastSign := sgn;
    END_IF;
ELSE
    lastSign := 0;      // do not carry sign state across Manual or bad-data periods
    iaeSeg   := 0.0;
END_IF;

cvPrev := CV;
pvPrev := PV;
havePrev := TRUE;

IF n >= WindowSamples THEN
    IAE      := iaeAcc;
    ISE      := iseAcc;
    TotalVar := tvAcc;
    AutoPct  := 100.0 * UDINT_TO_REAL(nAuto) / UDINT_TO_REAL(n);
    IF nAuto > 0 THEN
        SatPct     := 100.0 * UDINT_TO_REAL(nSat) / UDINT_TO_REAL(nAuto);
        MeanAbsErr := iaeAcc / (UDINT_TO_REAL(nAuto) * Ts_s);
    ELSE
        SatPct := 0.0;
        MeanAbsErr := 0.0;
    END_IF;
    OscFlag    := (oscCnt >= OscCountLim);
    WindowDone := TRUE;
    n := 0; nAuto := 0; nSat := 0; oscCnt := 0;
    iaeAcc := 0.0; iseAcc := 0.0; tvAcc := 0.0;
END_IF;
```

Typical call in the same periodic task as the PID (100 ms period, one-hour window):



```
fbMon(Enable := TRUE, SP := rSP, PV := rPV, CV := rCV,
      IsAuto := bAuto, PVGood := bPVGood, Ts_s := 0.1,
      WindowSamples := 36000, CVMin := 0.0, CVMax := 100.0, SatMargin := 0.5,
      ErrHyst := 0.2, OscAmp := 1.0, Tu_s := 60.0, OscCountLim := 10,
      FlatEps := 0.0001, FlatSamples := 600);
```

With $a = 1.0$ and $T_u = 60\ \text{s}$, the oscillation limit is $IAE_{lim} = 1.0 \times 60/\pi \approx 19.1$ PV-unit-seconds per half-cycle.

**Output**

The values below are illustrative of how three loops might appear after one window. They are not measured data.

| Loop condition | AutoPct | SatPct | MeanAbsErr | TotalVar | OscFlag | Interpretation |
| --- | --- | --- | --- | --- | --- | --- |
| Healthy | 100 | 0 | 0.3 | 400 | FALSE | Within expectation |
| Stick-slip oscillation | 100 | 0 | 1.8 | 2300 | TRUE | Persistent cycling with high valve movement; run valve test |
| Saturated or windup-prone | 100 | 71 | 6.2 | 40 | FALSE | Output pinned; check actuator range and SP feasibility |

Execute the monitor in the same task as the PID, or in a task that is a clean multiple of its period, and keep the window and thresholds as configurable parameters. Where the platform offers built-in loop diagnostics or alarm facilities, use them as well, and remember that feature availability varies by vendor and version.

### Worked Troubleshooting Cases

**Example**

**Case 1: Oscillating flow loop.**

*Symptoms:* a flow loop cycles with a period of about 80 s and constant amplitude. The loop is tuned with $K_c = 0.8$ and $T_i = 6\ \text{s}$ on a process with $\tau \approx 2\ \text{s}$.

*Diagnosis:* (1) the trend shows a sawtooth CV and a flat-topped PV; (2) halving the gain leaves the period nearly unchanged at about 80 s; (3) the plot of PV against CV shows a loop with jumps; (4) a manual valve step test shows no flow response to CV changes below 1.5% after a reversal.

*Conclusion:* the loop is cycling from valve stiction or deadband. The period (80 s) is much longer than the process dynamics, which points to the integral winding up while the valve sticks, and the tuning is not the cause.

*Action:* service the valve and positioner; afterward verify with the valve step test that the response to a 0.2% step is repeatable, then confirm the cycle is gone before touching the tuning.

**Output**

After repair, the monitor's oscillation flag should clear, `TotalVar` should drop sharply, and `MeanAbsErr` should fall. If the cycle returns after the valve is healthy, revisit tuning.

**Example**

**Case 2: Slow temperature loop.**

*Symptoms:* operators report that the temperature returns very slowly after load changes. Current settings are $K_c = 0.8$ and $T_i = 600\ \text{s}$.

*Identification:* a bump test gives $K = 1\ ^\circ\text{C}/\%$, $\tau = 120\ \text{s}$, $\theta = 15\ \text{s}$.

*Check:* with $\tau_c = \theta = 15\ \text{s}$, the SIMC values are:

$$K_c = \frac{120}{1\,(15 + 15)} = 4,\qquad T_i = \min[120,\ 4(30)] = 120\ \text{s}$$

Current settings have about one fifth of the gain and five times the integral time of the model-based values.

*Action:* make a staged change, for example to $K_c = 2$ and $T_i = 200\ \text{s}$, verify with a setpoint step and a disturbance test, then move toward the calculated values while watching overshoot and CV movement. Retain derivative action at zero unless the process lag and noise level justify it.

**Output**

IAE for a standard disturbance should fall substantially, with overshoot remaining acceptable. Record the before and after indices.

**Example**

**Case 3: Level loop overshoots after a pump trip.**

*Symptoms:* after a pump trip the level controller output sat at 100% for several minutes, and when the pump restarted the level overshot to a high alarm.

*Diagnosis:* the CV was saturated and the integral accumulated (windup). The PID block's anti-windup tracking input was not wired to the actual pump speed feedback.

*Action:* wire the output readback and hold or tracking signals to the PID initialization and windup inputs, and add an interlock that places the loop in Manual (or tracking) when the pump is stopped. Confirm by repeating a controlled test with the pump stopped and restarted.

**Output**

After the fix, the CV should resume from the actual pump command at restart without a long recovery, and the maximum deviation after restart should be small.

**Example**

**Case 4: Cascade loops oscillate together.**

*Symptoms:* a temperature (primary) and flow (secondary) cascade oscillates at a period of about 40 s.

*Diagnosis:* the secondary flow loop was tuned to respond in about 60 s, slower than the primary's expected 40 s closed-loop time, so the two loops fight each other. Cascade needs the secondary to be clearly faster than the primary, commonly several times faster [Inference: heuristic].

*Action:* tune the secondary to a fast, well-damped response first (with the primary in Manual), then tune the primary with the secondary in Cascade, and wire the windup and initialization signals between them where the PID block supports it.

**Output**

The cycle at 40 s should disappear, and the primary should track its setpoint without the secondary's response limiting it.

### Prioritizing and Sustaining Performance

- **Rank loops by impact.** Combine an index (for example, IAE normalized by baseline, saturation fraction, oscillation flag) with the economic or safety importance of the loop. A Pareto ranking focuses effort on the few loops that matter most.
- **Fix hardware and program faults first, tuning last.** Retuning around a fault consumes time and has to be redone after the fault is repaired.
- **Keep a loop register** listing loop identifier, service, instruments, valve type, PID block and version, task period, tuning values with date, model parameters, and baseline indices.
- **Use management of change.** Record every tuning and logic change with its reason, date, and result. Keep the previous settings for rollback.
- **Repeat periodic audits** and after process, equipment, or feed changes. Seasonal and throughput changes shift process gain and dead time.
- **Train operators** on what the loop modes and limits do, because operator mode choices strongly influence service factor.
- **Alarm sensibly.** Alarm on sustained oscillation, flat-lined PV, and prolonged saturation, but avoid flooding operators.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Retuning without checking valve, sensor, and I/O | Fragile tuning that hides the real fault | Verify the measurement and final element first |
| Judging from one short trend | Misses intermittent faults and nonlinearity | Collect representative data over several operating conditions |
| Using compressed historian data for analysis | Distorted indices and hidden oscillation | Use uncompressed or high-resolution logs |
| Testing with a step smaller than the valve deadband | No response, wrong model | Use a step large enough to move the valve and exceed noise |
| Identifying a model from a non-steady start | Wrong gain and time constants | Start from a steady baseline and keep other loops stable |
| Ignoring the sample time and execution jitter | Tuning that changes with scan time | Use a fixed-period task and measure the period |
| Increasing gain to fix an oscillation caused by stiction | Larger or faster cycling | Run the gain-reduction test and valve test |
| Tuning every loop identically | Mismatch with process dynamics | Tune from each loop's identified model |
| Not wiring windup and initialization signals | Overshoot after saturation, bumps on transfer | Wire tracking, hold, and windup flags |
| No baseline records | Cannot tell whether a change helped | Record indices before and after every change |
| Testing safety-related loops without authorization | Safety risk | Obtain approval and respect safety layers |

### Assessment and Troubleshooting Checklist

1. Define the loop objective (regulatory or servo, tight or loose) and the metric that reflects it.
2. Confirm the loop is in the intended mode and that PV quality, I/O status, and communication are healthy.
3. Collect uncompressed SP, PV, CV, mode, and actuator feedback data covering several conditions.
4. Compute baseline indices: IAE or error standard deviation, CV total variation, time in Auto, saturation fraction, oscillation flag.
5. Inspect the trends and PV-versus-CV plot against the diagnostic signatures.
6. Check the sensor and transmitter: range, scaling, damping, noise, resolution, installation.
7. Check the PLC program: task period and jitter, action direction, units, scaling, limits, anti-windup, initialization, mode logic.
8. Test the final element with small manual steps for deadband and stiction, and check saturation and sizing.
9. If oscillating, run the gain-reduction test and compare periods across loops.
10. Identify a process model with an open-loop bump test (obtaining $K$, $\tau$, $\theta$ or the integrating equivalent).
11. Compare current tuning with model-based values and retune in stages.
12. Verify with a setpoint step and a disturbance test, and compare indices before and after.
13. Document tuning, model, test results, and findings. Update the loop register.
14. Enable continuous monitoring and alarms for oscillation, flat-line, and saturation.

**Conclusion**

Loop performance assessment turns loop behavior into numbers: error integrals, overshoot and settling, actuator travel, saturation, time in Auto, and oscillation flags. Troubleshooting then uses those numbers and test results to separate genuine tuning problems from faults in the sensor, I/O, program, valve, or process. A disciplined, outward-in sequence, together with the gain-reduction test, valve step tests, and model-based tuning checks, prevents the common error of retuning around a hardware or logic fault. Because the behavior of timing, anti-windup, and diagnostics differs by platform, verify features against the documentation for the installed controller and software, and keep baselines and records so that each change can be shown to help.

**Related Topics**

- Process identification and FOPDT modeling from step tests
- Lambda (IMC) and SIMC tuning rules
- Anti-windup and bumpless transfer techniques
- Control valve diagnostics, stiction compensation, and positioner tuning
- Cascade, ratio, and feedforward control design
- Gain scheduling and nonlinear process compensation
- Derivative filtering and measurement noise handling
- Sample time and execution rate selection
- Control loop performance monitoring software and historian configuration
- Multivariable interaction analysis and decoupling