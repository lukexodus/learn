## Process Dynamics (Gain, Time Constant, Dead Time)

### Overview

Process dynamics describe **how a process responds over time** when its inputs change. For a PLC control loop, the inputs are the manipulated variable (MV), the physical quantity the controller adjusts (valve position, heater power, pump speed), and any disturbances. The output is the process variable (PV), the measured quantity being controlled (temperature, level, flow, pressure).

Three parameters describe most industrial processes well enough for tuning, simulation, and troubleshooting:

- **Process gain ($K$):** how far the PV moves *in the end* per unit change in MV (the "how much").
- **Time constant ($\tau$):** how quickly the PV moves once it starts responding (the "how fast").
- **Dead time ($\theta$):** how long nothing happens after the MV changes (the "how long until it starts").

Together they form the **First-Order Plus Dead Time (FOPDT)** model, the standard model for PID tuning, loop diagnosis, and offline simulation.

**Key Points**

- Gain sets the *size* of the steady-state response, the time constant sets its *speed*, and dead time sets the *delay* before any response.
- The ratio $\theta/\tau$ is the strongest single indicator of how difficult a loop is to control.
- Dead time is the dominant limit on achievable feedback performance because the controller cannot correct what it cannot yet see.
- Gain, time constant, and dead time often change with operating point, load, and equipment condition. A model identified at one condition may not hold at another.
- Every PID tuning method needs these three numbers, directly or indirectly.

### Static Versus Dynamic Behavior

| Aspect | Static (Steady-State) | Dynamic (Transient) |
| --- | --- | --- |
| Question answered | Where does the PV settle? | How does the PV get there, and how long does it take? |
| Characterized by | Gain $K$ | Time constant $\tau$, dead time $\theta$ |
| Typical test | Compare steady PV at two MV values | Record the PV trajectory after a step in MV |
| Affects | Offset, controller gain selection | Stability, speed of response, overshoot |

A controller that is perfect for the static behavior can still oscillate or respond sluggishly if the dynamics are ignored.

### Process Gain

#### Definition

The steady-state process gain is the ratio of the final change in PV to the change in MV that caused it:

$$K = \frac{\Delta PV_{ss}}{\Delta MV}$$

Its units are PV engineering units per MV unit, for example °C per % heater power, or m³/h per % valve opening.

- **Positive gain:** increasing the MV raises the PV (heater power → temperature).
- **Negative gain:** increasing the MV lowers the PV (cooling-water flow → temperature).

The sign of the gain determines whether the PID controller must be **reverse acting** (PV up → output down) or **direct acting** (PV up → output up).

#### Dimensionless (Normalized) Gain

Gains in mixed engineering units cannot be compared across loops. Normalizing both variables to percent of span gives a dimensionless gain, and PLC PID blocks often work in percent of span:

$$K_{norm} = K \cdot \frac{MV_{span}}{PV_{span}}$$

**Example**

A heater loop shows $K = 0.8$ °C/% with a PV transmitter range of 0–150 °C and an MV range of 0–100 %:

$$K_{norm} = 0.8 \cdot \frac{100}{150} = 0.533$$

A 1 % change in output moves the PV by 0.533 % of its measurement span.

#### Loop Gain

In a closed loop, the gains of every element in series multiply. A common description of the total gain seen around the loop is:

$$K_{loop} = K_c \cdot K_v \cdot K_p \cdot K_m$$

where $K_c$ is the controller gain, $K_v$ the final control element (valve or drive) gain, $K_p$ the process gain, and $K_m$ the measurement (transmitter) gain. The *process gain seen by the controller* usually includes $K_v$ and $K_m$, because they cannot be separated in a field test. Changing a transmitter range or valve trim changes the effective gain.

#### Gain Nonlinearity

Real gains vary with operating point. Common causes:

| Cause | Effect on Gain |
| --- | --- |
| Equal-percentage valve | Gain increases as the valve opens |
| Quick-opening valve | High gain near closed, low gain when open |
| Heat exchanger at low flow | Same valve change produces a larger temperature change |
| pH neutralization | Extremely steep gain near the neutral point, low gain at the extremes |
| Square-root flow measurement (DP flow) | Measurement gain proportional to flow, so gain varies with flow |
| Sensor or actuator saturation | Gain effectively drops to zero |

If the gain changes by more than a factor of about two across the operating range, a single set of PID parameters may not perform well everywhere [Inference: rule of thumb, application dependent]. Typical remedies are linearizing the signal (characterizer or square-root extraction), gain scheduling (tuning sets selected by operating region), or adaptive tuning.

### Time Constant

#### Definition

The time constant $\tau$ measures how fast a first-order process moves toward its final value after a step change in MV. For the step response of a first-order system (without dead time):

$$PV(t) = PV_0 + K\,\Delta MV\left(1 - e^{-t/\tau}\right)$$

After one time constant, the PV has completed **63.2 %** of its total change, regardless of the size of the step. The initial slope of the response is $K\,\Delta MV/\tau$, so a tangent drawn at the start reaches the final value at $t = \tau$.

| Elapsed Time | Fraction of Final Change Completed |
| --- | --- |
| $1\tau$ | 63.2 % |
| $2\tau$ | 86.5 % |
| $3\tau$ | 95.0 % |
| $4\tau$ | 98.2 % |
| $5\tau$ | 99.3 % |

A common engineering approximation is that the response is "settled" after about $4\tau$ to $5\tau$.

#### Physical Origin

A time constant arises wherever a process stores mass or energy and exchanges it through a resistance. In electrical terms, a resistance and a capacitance give $\tau = RC$.

| Process | Capacitance (storage) | Resistance (opposition) | Approximate $\tau$ |
| --- | --- | --- | --- |
| Heated tank | Thermal mass of liquid and vessel | Heat transfer resistance | Minutes to hours |
| Pressurized gas vessel | Gas volume | Outlet restriction | Seconds to minutes |
| Tank with gravity outlet (self-regulating level) | Tank cross-section | Outlet resistance | Minutes |
| Motor speed with inertia | Rotating inertia | Friction and load torque | Milliseconds to seconds |
| Thermowell and sensor | Sensor and well mass | Film coefficient | Seconds to tens of seconds |
| Flow loop | Very little storage | n/a | Typically small compared with other loop elements |

**Example: Tank with an outlet resistance**

For a tank with cross-sectional area $A$ and a linearized outlet resistance $R$ (level change per unit outflow change), the time constant is:

$$\tau = A \cdot R$$

A larger tank (more storage) or a more restrictive outlet gives a slower response.

#### Significance for Control

- A **large** $\tau$ (slow process) is generally forgiving: the PV changes slowly, so there is time to correct it, and the controller can often be tuned for an aggressive response relative to $\tau$.
- A **small** $\tau$ (fast process) requires faster sampling and may be sensitive to noise and actuator speed.
- Sensors and transmitters add their own lags (thermowell, damping settings, input filters). These lags are part of the measured $\tau$, so they must be included when identifying the loop.

### Dead Time

#### Definition

Dead time $\theta$ (also called *transport delay*, *transportation lag*, or *delay time*) is the interval between a change in MV and the first detectable change in PV. During dead time the process output does not respond at all.

#### Sources of Dead Time

| Source | Description | Estimate |
| --- | --- | --- |
| Material transport | Fluid or solids take time to travel from the actuator to the sensor | $\theta = L/v$ |
| Measurement delay | Analyzer sampling, sample conditioning, chromatograph cycle time | Analyzer cycle time |
| Mixing and heat transfer lags in series | Several small lags behave like a delay | Sum of small time constants |
| Actuator deadband and stiction | Valve does not move until the command exceeds a threshold | Varies with command rate |
| Digital sampling | Sample-and-hold adds an average delay of about half a sample period | $\approx T_s/2$ |
| Communication and scan latency | Network updates, task execution order, I/O refresh | Platform specific |

**Example: Transport delay**

A temperature sensor is installed 15 m downstream of a heater in a pipe where the fluid velocity is 1.5 m/s:

$$\theta = \frac{L}{v} = \frac{15}{1.5} = 10\ \text{s}$$

Because $v$ depends on flow, the dead time shrinks at high throughput and grows at low throughput. Dead time in transport-dominated loops is therefore itself a function of operating conditions.

#### Mathematical Representation

In the Laplace domain, a pure delay is represented by $e^{-\theta s}$. In the frequency domain it leaves the amplitude unchanged but adds a phase lag that grows linearly with frequency:

$$\phi_{\theta}(\omega) = -\omega\theta \quad \text{(radians)}$$

Because the phase lag grows without limit as frequency increases, dead time erodes the stability margin of a feedback loop. This is why dead time limits how aggressively a loop can be tuned.

For analysis tools that require rational transfer functions, the first-order Padé approximation is commonly used:

$$e^{-\theta s} \approx \frac{1 - \frac{\theta}{2}s}{1 + \frac{\theta}{2}s}$$

#### Why Dead Time Matters Most

- A controller cannot respond to a disturbance until the effect reaches the sensor, and its correction does not reach the PV until another $\theta$ has passed. The minimum time before any correction can be observed is therefore about $\theta$ after the controller acts.
- Increasing controller gain to speed up the response in a dead-time-dominant loop leads to sustained oscillation.
- Derivative action is largely ineffective when dead time dominates, because it acts on a PV trend that has not yet been affected.

#### Apparent Dead Time

Several small lags in series, such as a valve actuator lag, a transmitter damping time, and a thermowell lag, are often lumped together. A widely used approximation (the "half rule" in SIMC tuning) adds half of the largest neglected lag to the retained time constant and the remainder, plus all smaller lags, to the dead time. The identified $\theta$ therefore usually *exceeds* the pure transport delay.

### First-Order Plus Dead Time (FOPDT) Model

#### Model Equations

Combining gain, time constant, and dead time gives the FOPDT model:

$$\tau\frac{dPV(t)}{dt} + PV(t) = K\,MV(t-\theta)$$

with the transfer function:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

For a step change $\Delta MV$ applied at $t = 0$, from steady state with initial value $PV_0$, the response is:

$$PV(t) =
\begin{cases}
PV_0, & t < \theta \\
PV_0 + K\,\Delta MV\left(1 - e^{-(t-\theta)/\tau}\right), & t \ge \theta
\end{cases}$$

#### Step Response Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="FOPDT step response (svg_diagram)">
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Step Response of a First-Order Plus Dead Time Process (svg_diagram)</text>

<text x="20" y="66" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">MV</text>

<polyline points="60,78 100,78 100,48 720,48" fill="none" stroke="`#1a56b3`" stroke-width="2.5" />

<text x="420" y="68" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">MV step of size ΔMV applied at t0</text>

<line x1="100" y1="35" x2="100" y2="350" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />

<text x="20" y="252" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">PV</text>

<line x1="60" y1="170" x2="715" y2="170" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="450" y="162" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Final value = PV0 + K·ΔMV</text>

<line x1="60" y1="330" x2="180" y2="330" stroke="`#888888`" stroke-width="1" stroke-dasharray="5,4" />

<text x="20" y="334" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">PV0</text>

<line x1="60" y1="229" x2="340" y2="229" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="64" y="222" font-family="Arial, sans-serif" font-size="12" fill="#111111">63.2 % of ΔPV</text>
<line x1="340" y1="229" x2="340" y2="350" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="180" y1="330" x2="340" y2="170" stroke="#b36b00" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="262" y="246" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#b36b00">initial tangent</text>
<polyline points="60,330 180,330 220,294.6 260,267 300,245.6 340,228.9 420,205.7 500,191.6 580,183.1 660,178 700,176.2" fill="none" stroke="#c0392b" stroke-width="3" />
<circle cx="340" cy="229" r="4" fill="#c0392b" />
<line x1="725" y1="330" x2="725" y2="170" stroke="#333333" stroke-width="1.5" marker-start="url(#arrEnd)" marker-end="url(#arrEnd)" />
<text x="735" y="250" font-family="Arial, sans-serif" font-size="12" fill="#111111">ΔPV</text>
<text x="735" y="266" font-family="Arial, sans-serif" font-size="12" fill="#111111">= K·ΔMV</text>
<line x1="60" y1="350" x2="720" y2="350" stroke="#333333" stroke-width="2" marker-end="url(#arrEnd)" />
<text x="730" y="354" font-family="Arial, sans-serif" font-size="12" fill="#111111">time</text>
<line x1="180" y1="344" x2="180" y2="356" stroke="#333333" stroke-width="2" />
<text x="100" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t0</text>
<text x="180" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t0+θ</text>
<text x="340" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">t0+θ+τ</text>
<line x1="100" y1="382" x2="180" y2="382" stroke="#333333" stroke-width="1.5" marker-start="url(#arrEnd)" marker-end="url(#arrEnd)" />
<text x="140" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">θ (dead time)</text>
<line x1="180" y1="382" x2="340" y2="382" stroke="#333333" stroke-width="1.5" marker-start="url(#arrEnd)" marker-end="url(#arrEnd)" />
<text x="260" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">τ (time constant)</text>
</svg>

#### Reading the Parameters from a Step Response

- **Dead time $\theta$:** time from the MV step until the PV begins to move.
- **Time constant $\tau$:** time from the end of dead time until the PV has covered 63.2 % of its total change.
- **Gain $K$:** total PV change divided by the MV step size.

### Other Process Types

Not every process settles. The FOPDT model covers self-regulating processes; other behaviors need different models.

| Process Type | Behavior After MV Step | Typical Model | Example |
| --- | --- | --- | --- |
| Self-regulating (first order) | Settles at a new steady value | $\dfrac{K e^{-\theta s}}{\tau s+1}$ | Temperature, flow, pressure with outlet restriction |
| Integrating | PV ramps indefinitely while MV is offset from balance | $\dfrac{K_i e^{-\theta s}}{s}$ | Level with a pump-controlled outflow |
| Second order (overdamped) | S-shaped response, two lags | $\dfrac{K e^{-\theta s}}{(\tau_1 s+1)(\tau_2 s+1)}$ | Cascaded tanks, jacketed vessel |
| Inverse response (non-minimum phase) | PV first moves the wrong way, then reverses | $\dfrac{K(1-T_z s)}{(\tau_1 s+1)(\tau_2 s+1)}$ | Boiler drum level (shrink/swell) |
| Open-loop unstable (runaway) | PV diverges without feedback | $\dfrac{K}{\tau s - 1}$ | Some exothermic reactors |

#### Integrating Processes

For an integrating process, such as a tank with a fixed-speed outlet pump, the PV rate of change is proportional to the MV imbalance:

$$\frac{dPV}{dt} = K_i\,\Delta MV$$

The integrating gain $K_i$ has units of PV per time per MV unit (for example %level/s per % valve opening). It is identified from the *slope* of the PV ramp rather than from a final steady value. Because no steady state exists in open loop, step tests on integrating processes are performed carefully, with the test stopped before the PV reaches alarm or overflow limits.

#### Inverse Response

An inverse-response process contains competing effects with different speeds, such as a fast-acting wrong-way effect and a slower correct-way effect. Raising feedwater to a boiler drum cools the water and collapses steam bubbles, so measured level temporarily *drops* before rising. Such processes limit controller gain, and aggressive tuning can drive the loop unstable.

### Disturbance Dynamics

The PV also responds to **disturbances** (load changes), and these have their own gain $K_d$, time constant $\tau_d$, and dead time $\theta_d$. The total PV response is the sum of both paths:

$$PV(s) = G_p(s)\,MV(s) + G_d(s)\,D(s)$$

- If the disturbance path is slower than the manipulated path ($\tau_d > \tau$), the controller has time to correct it, and the loop rejects the disturbance well.
- If the disturbance path is faster or the disturbance acts directly on the PV, feedback alone responds late, and **feedforward** control becomes attractive.

### Effect on Loop Performance and Tuning

#### The $\theta/\tau$ Ratio

The ratio of dead time to time constant, sometimes called the **controllability ratio**, indicates how difficult a self-regulating loop is to control.

| $\theta/\tau$ | Classification | Characteristics |
| --- | --- | --- |
| Below about 0.1 | Lag dominant | Easy to control, high gain feasible, derivative may help |
| About 0.1 to 1 | Balanced | Standard PI or PID is effective |
| Above about 1 | Dead-time dominant | Low controller gain required, slow and cautious tuning, consider dead-time compensation |

[Inference: these boundaries are common rules of thumb and vary between references.]

#### Impact on Closed-Loop Behavior

| Parameter Change | Effect on Closed-Loop Response |
| --- | --- |
| Higher gain $K$ (with unchanged controller) | More aggressive, more overshoot, possible instability |
| Lower gain $K$ | Sluggish response, larger offset or slower recovery |
| Larger time constant $\tau$ | Slower PV movement, controller can be tuned with larger integral time |
| Larger dead time $\theta$ | Lower achievable controller gain, slower tuning, longer settling |
| Dead time that varies (e.g., with flow) | Fixed tuning may oscillate at low flow and respond slowly at high flow |

#### Starting-Point Tuning Rules from FOPDT Parameters

Common PI tuning relations for a self-regulating FOPDT process (controller gain $K_c$ in % output per EU of error, integral time $T_i$ in seconds):

| Method | $K_c$ | $T_i$ |
| --- | --- | --- |
| Ziegler–Nichols (reaction curve) | $\dfrac{0.9\,\tau}{K\,\theta}$ | $3.33\,\theta$ |
| Lambda (IMC) with closed-loop time constant $\lambda$ | $\dfrac{\tau}{K\,(\lambda+\theta)}$ | $\tau$ |
| SIMC with closed-loop time constant $\tau_c$ | $\dfrac{1}{K}\dfrac{\tau}{\tau_c+\theta}$ | $\min\left(\tau,\ 4(\tau_c+\theta)\right)$ |

All three yield results that depend on the PID algorithm form (ideal, series, or parallel; gain versus proportional band; time units). These formulas are starting points, and the PLC vendor's PID form determines how they translate to parameter fields. Detailed derivations belong to dedicated tuning methods.

#### Dead-Time Compensation

When $\theta/\tau$ is large, a **Smith predictor** or similar model-based structure can improve performance by feeding the controller a prediction of the PV that excludes the delay. These structures depend heavily on model accuracy and degrade when the actual dead time differs from the modeled value, so they are applied with caution.

### Identifying Process Dynamics

#### Open-Loop Step Test (Bump Test) Procedure

```mermaid
flowchart TD
    A["Confirm process at steady state<br/>and in a safe operating window"] --> B["Place controller in manual<br/>record MV0 and PV0"]
    B --> C["Start data logging<br/>fixed sample time"]
    C --> D["Apply MV step ΔMV<br/>record the step instant t0"]
    D --> E["Wait until PV settles<br/>or ramp is clearly established"]
    E --> F["Return MV to original value<br/>optionally repeat in reverse direction"]
    F --> G["Compute K, tau and theta<br/>tangent, two-point, or curve fit"]
    G --> H["Validate model against recorded data<br/>and repeat at other operating points"]
```

**Guidelines for a good test:**

- Start from a genuine steady state, and avoid planned load changes during the test.
- Use a step large enough to stand out from noise but small enough to stay within safe process limits and in the linear region. Many practitioners use steps in the range of roughly 5–10 % of MV span [Inference: guideline, application dependent].
- Record data at a sample time much shorter than the expected time constant, commonly a small fraction of $\tau$ [Inference: guideline].
- Test in both directions (up and down). A difference in gain or speed reveals nonlinearity, valve stiction, or deadband.
- Repeat at several operating points if the process is known to be nonlinear.
- Disable derivative filtering changes and keep the PV filter settings unchanged between the test and the final tuning, because the filter lag is part of the measured dynamics.

#### Two-Point Method (28.3 % and 63.2 %)

Instead of drawing a tangent by eye, read two times from the recorded curve, measured from the instant of the MV step:

- $t_{28.3}$: time at which the PV has covered 28.3 % of its total change.
- $t_{63.2}$: time at which the PV has covered 63.2 % of its total change.

For a FOPDT response, $t_{28.3} = \theta + \tau/3$ and $t_{63.2} = \theta + \tau$, which gives:

$$\tau = 1.5\,\left(t_{63.2} - t_{28.3}\right), \qquad \theta = t_{63.2} - \tau$$

The gain comes directly from the steady-state values:

$$K = \frac{PV_{ss} - PV_0}{MV_1 - MV_0}$$

**Example**

A heater is stepped from 40 % to 50 % output. The PV rises from 50.0 °C and settles at 58.0 °C. The recorded curve crosses 52.26 °C (28.3 % of the 8 °C change) at 38 s and 55.06 °C (63.2 %) at 74 s after the step.

$$K = \frac{58.0 - 50.0}{50 - 40} = 0.8\ \text{°C/\%}$$



$$\tau = 1.5\,(74 - 38) = 54\ \text{s}, \qquad \theta = 74 - 54 = 20\ \text{s}$$

The ratio $\theta/\tau = 20/54 \approx 0.37$ puts this loop in the balanced range.

**Output**

For this FOPDT model with a +10 % MV step, the predicted PV follows (continuous-time evaluation):

| Time After Step | Expression | Predicted PV |
| --- | --- | --- |
| 10 s | within dead time | 50.00 °C |
| 20 s | end of dead time | 50.00 °C |
| 38 s | $\theta+\tau/3$ | 52.26 °C |
| 74 s | $\theta+\tau$ | 55.06 °C |
| 128 s | $\theta+2\tau$ | 56.92 °C |
| 182 s | $\theta+3\tau$ | 57.60 °C |
| 236 s | $\theta+4\tau$ | 57.85 °C |
| Steady state | final | 58.00 °C |

Applying the table of tuning relations to $K=0.8$, $\tau=54$ s, $\theta=20$ s gives starting values for a PI controller:

| Method | $K_c$ (% per °C) | $T_i$ (s) |
| --- | --- | --- |
| Ziegler–Nichols reaction curve | $\dfrac{0.9\cdot54}{0.8\cdot20} = 3.04$ | $3.33\cdot20 = 66.6$ |
| Lambda with $\lambda = \tau = 54$ s | $\dfrac{54}{0.8\,(54+20)} = 0.91$ | 54 |
| SIMC with $\tau_c = \theta = 20$ s | $\dfrac{1}{0.8}\cdot\dfrac{54}{20+20} = 1.69$ | $\min(54,160) = 54$ |

The Ziegler–Nichols values are noticeably more aggressive than the other two. [Inference: Ziegler–Nichols reaction-curve settings often produce oscillatory closed-loop responses, so they are typically detuned in practice.]

#### Common Identification Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Test not started at steady state | Distorted gain and time constant |
| Disturbance during the test | Misinterpreted as process response |
| Step too small | Noise hides the response, and stiction or deadband masks the true dynamics |
| Step too large | Drives the process into a nonlinear region, giving an inaccurate model |
| Valve stiction or backlash | Delayed or jerky response inflates apparent dead time |
| Low sample rate | Dead time and early response are poorly resolved |
| PV filter or transmitter damping changed after the test | Model no longer matches the loop |
| Mismatch between PLC scaling and transmitter range | Gain computed in the wrong units |

### Implementation in a PLC

#### Sample Time Considerations

- The loop must execute in a **fixed-interval (cyclic) task** so that the sample time $T_s$ used in the model and control calculations equals the actual execution period.
- Sampling and holding add an effective delay of about $T_s/2$, and any I/O or task latency adds more. These additions make the loop's *effective* dead time larger than the physical $\theta$.
- A common guideline is to choose $T_s$ as a small fraction of the smaller of $\tau$ and $\theta$, for example one-tenth or less [Inference: guideline, not a standard]. If $T_s$ is comparable to $\theta$, the loop is effectively dead-time dominated by the controller's own sampling.

#### Computing FOPDT Parameters from Test Data

```pascal
FUNCTION FC_FopdtTwoPoint : BOOL
VAR_INPUT
    PV0   : REAL;    // PV before the step
    PVss  : REAL;    // PV after settling
    MV0   : REAL;    // MV before the step
    MV1   : REAL;    // MV after the step
    T283  : REAL;    // time (s) when PV reached 28.3 % of the change
    T632  : REAL;    // time (s) when PV reached 63.2 % of the change
END_VAR
VAR_OUTPUT
    K     : REAL;
    Tau   : REAL;
    Theta : REAL;
END_VAR

FC_FopdtTwoPoint := FALSE;
K := 0.0; Tau := 0.0; Theta := 0.0;

IF (MV1 <> MV0) AND (T632 > T283) THEN
    K     := (PVss - PV0) / (MV1 - MV0);
    Tau   := 1.5 * (T632 - T283);
    Theta := T632 - Tau;
    FC_FopdtTwoPoint := (Theta >= 0.0);   // negative theta signals an inconsistent test
END_IF;
END_FUNCTION
```

With the example inputs (`PV0 = 50.0`, `PVss = 58.0`, `MV0 = 40.0`, `MV1 = 50.0`, `T283 = 38.0`, `T632 = 74.0`), the function returns `K = 0.8`, `Tau = 54.0`, `Theta = 20.0`, and `TRUE`.

#### Discrete FOPDT Simulator

Simulating the model in the PLC is useful for testing control logic offline, commissioning without live equipment, and building a soft-sensor or predictor. The exact discretization of a first-order lag with a zero-order hold input uses:

$$a = e^{-T_s/\tau}, \qquad x_k = a\,x_{k-1} + K\,(1-a)\,u_{k-N}, \qquad N = \operatorname{round}\!\left(\frac{\theta}{T_s}\right)$$

where $x_k$ is the PV deviation from its initial steady state, and $u_{k-N}$ is the MV deviation delayed by $N$ samples. The delay is implemented with a circular buffer.

```pascal
FUNCTION_BLOCK FB_FOPDT
VAR_INPUT
    U      : REAL;              // MV (e.g., % output)
    K      : REAL := 1.0;       // process gain (PV units per MV unit)
    Tau    : REAL := 10.0;      // time constant (s)
    Theta  : REAL := 0.0;       // dead time (s)
    Ts     : REAL := 0.1;       // execution period (s), must equal task interval
    Init   : BOOL;              // TRUE to initialize at steady state
    Y_Init : REAL;              // initial PV when Init = TRUE
END_VAR
VAR_OUTPUT
    Y : REAL;                   // simulated PV
END_VAR
VAR
    Buf     : ARRAY[0..199] OF REAL;   // circular delay buffer (max 199 samples of delay)
    Idx     : INT := 0;
    ReadIdx : INT;
    N       : INT;
    A       : REAL;
    X       : REAL;                    // PV deviation from steady state
    U_Ref   : REAL;                    // MV at initialization
    Y_Ref   : REAL;                    // PV at initialization
    Delayed : REAL;
    i       : INT;
END_VAR

// Number of samples of delay, limited to the buffer size
IF Ts > 0.0 THEN
    N := LIMIT(0, REAL_TO_INT(Theta / Ts), 199);
ELSE
    N := 0;
END_IF;

IF Init THEN
    U_Ref := U;
    Y_Ref := Y_Init;
    X     := 0.0;
    Idx   := 0;
    FOR i := 0 TO 199 DO
        Buf[i] := U;                   // pre-fill with the steady-state input
    END_FOR;
END_IF;

// Write the newest MV sample and read the delayed one
Buf[Idx] := U;
ReadIdx  := Idx - N;
IF ReadIdx < 0 THEN
    ReadIdx := ReadIdx + 200;
END_IF;
Delayed := Buf[ReadIdx];
Idx     := (Idx + 1) MOD 200;

// First-order lag (exact discretization for a zero-order-hold input)
IF (Tau > 0.0) AND (Ts > 0.0) THEN
    A := EXP(-Ts / Tau);
    X := A * X + K * (1.0 - A) * (Delayed - U_Ref);
ELSE
    X := K * (Delayed - U_Ref);        // no lag: pure gain and delay
END_IF;

Y := Y_Ref + X;
END_FUNCTION_BLOCK
```

Run this block in the same cyclic task as the controller and update `Ts` only if the task interval changes. The achievable maximum delay is $199\,T_s$, and the buffer size must be increased when $\theta/T_s$ exceeds that limit. Because of the sample-by-sample delay, the discrete output differs from the continuous formula by up to about one sample period. Array syntax, `MOD`, and function-block instance behavior may vary by PLC platform.

#### Monitoring Dynamics Online

- Compare the measured PV against the FOPDT simulator output when the controller is in manual to detect process drift (fouling, wear, changed throughput).
- Track **time in saturation** and **valve travel** as indirect indicators of gain or dead time changes.
- Re-run a step test after significant process changes (new valve trim, heat exchanger cleaning, transmitter relocation).

### Practical Case Studies

| Loop | Typical Dynamics | Control Implication |
| --- | --- | --- |
| Flow | Very small $\tau$, small $\theta$ | Fast loop, noise-sensitive, low gain, mostly integral action |
| Pressure (gas) | Small to moderate $\tau$, small $\theta$ | Fast, often tuned with moderate gain and fast integral |
| Liquid level (integrating) | No settling, integrating response | Gain tuning governs the tradeoff between level swing and outflow smoothness |
| Temperature (heat exchanger) | Moderate $\tau$, moderate to large $\theta$ | PI often adequate, derivative can help when $\theta/\tau$ is small |
| Temperature (large vessel) | Large $\tau$, moderate $\theta$ | Slow and forgiving, may be cascaded to a faster inner loop |
| Analyzer-based composition | Large $\theta$ from sample transport and analysis cycle | Dead-time dominant, low gain or dead-time compensation |
| Fast-acting drives (speed) | Very small $\tau$ and $\theta$ | Usually handled by the drive's internal controller |

### Troubleshooting with Process Dynamics

| Symptom | Likely Dynamic Cause | Check |
| --- | --- | --- |
| Loop oscillates after an increase in throughput | Gain increased, or dead time shortened and loop now underdamped | Re-identify $K$ and $\theta$ at the new condition |
| Loop oscillates at low throughput | Dead time grew (transport delay) | Measure $\theta$ at low flow, consider gain scheduling |
| Loop very slow to correct errors | Controller too conservative relative to $\tau$ | Compare integral time with $\tau$ |
| Sustained small oscillation with output stepping | Valve stiction or deadband | Stroke-test valve, inspect positioner |
| PV moves the opposite direction first | Inverse-response process | Review process physics, reduce gain, consider feedforward |
| Controller output saturates at limits | Gain too low to meet demand, or actuator undersized | Verify $K$ and actuator capacity |

**Key Points**

- Always record the **units and the operating point** with each identified gain, time constant, and dead time.
- Use consistent units throughout: seconds versus minutes in the time constant is a frequent source of tuning errors in PID blocks that expect a specific time unit.
- Validate the model by replaying the test data through the model (for example, with the simulator block) and comparing the curves.
- Treat the identified model as valid only near the test condition. Behavior may vary with load, temperature, fouling, and equipment wear.
- Dynamic parameters belong in the control-loop documentation alongside the tuning values.

**Conclusion**

Gain, time constant, and dead time convert the physical behavior of a process into three numbers that a control engineer can measure, record, and use. The gain says how much the PV will move, the time constant says how fast it moves, and the dead time says how long before it begins. The FOPDT model built from them supports step-test identification, PI and PID tuning rules, soft-sensor simulation inside the PLC, and diagnosis of loops that oscillate or respond poorly. Understanding how each parameter shifts with operating conditions is what separates a loop tuned once from a loop that stays well tuned.

**Related Topics**

- Open-loop step testing and data logging in PLCs
- Controller tuning methods (Ziegler–Nichols, Cohen–Coon, Lambda, SIMC)
- Integrating and unstable process control
- Smith predictor and dead-time compensation
- Gain scheduling and adaptive tuning
- Feedforward control and disturbance rejection
- Cascade control for processes with fast inner dynamics
- Control valve characteristics, stiction, and positioners
- Sampling, scan time, and cyclic task design
- Frequency-domain analysis: Bode plots, gain margin, and phase margin
- Higher-order and non-minimum-phase process models
- Loop performance monitoring (IAE, settling time, oscillation detection)