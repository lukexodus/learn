## Feedforward Control

### Overview

Feedforward control is a strategy that measures a disturbance before it affects the controlled variable and uses that measurement to adjust the manipulated variable immediately. Feedback control must wait for an error to appear in the process variable. Feedforward acts on the cause (the disturbance) rather than the effect (the error).

Basic terms used throughout:

- **Process variable ($y$)**: the quantity to be controlled (temperature, level, composition).
- **Manipulated variable ($u$)**: the signal the controller adjusts (valve position, drive speed, heater power).
- **Measured disturbance ($d$)**: an upset that is measured and can be used by the feedforward calculation (feed flow, feed temperature, load).
- **Unmeasured disturbance**: an upset that is not measured and can only be corrected by feedback.
- **PID controller**: a feedback controller combining proportional, integral, and derivative action.
- **FOPDT model**: a first-order-plus-dead-time process approximation with gain $k$, time constant $\tau$, and dead time $\theta$.
- **Bumpless transfer**: switching modes without a sudden step in controller output.

**Key Points**

- Feedforward is an open-loop compensation. It cannot correct for model errors, unmeasured disturbances, or sensor drift, so it is almost always combined with feedback.
- Ideal feedforward can, in principle, cancel a measured disturbance completely. In practice, model mismatch limits the improvement, and feedforward typically reduces the disturbance effect rather than eliminating it.
- The feedforward element is a static gain, usually extended with a lead-lag and dead-time block to match the dynamics of the disturbance and manipulated paths.
- In a PLC, the main design issues are engineering-unit scaling, dynamic compensation, summing logic, anti-windup, scan timing, and handling of failed disturbance signals.

### Feedback Versus Feedforward

| Attribute | Feedback | Feedforward |
| --- | --- | --- |
| Acts on | Error between setpoint and PV | Measured disturbance |
| When it acts | After the disturbance has disturbed the PV | As soon as the disturbance is measured |
| Needs a process model | No (tuning only) | Yes (disturbance and manipulated paths) |
| Stability risk | Can destabilize the loop | Does not affect loop stability (open loop) |
| Handles unmeasured disturbances | Yes | No |
| Handles model errors | Yes (integral action removes offset) | No (leaves residual error) |
| Sensor required | PV | Disturbance variable |
| Typical use | Always present | Added where disturbances are large, measurable, and the process is slow |

Because feedforward sits outside the feedback loop, a feedforward calculation by itself does not change the closed-loop characteristic equation. It does require that the signals it uses are accurate and that its model is reasonably close to the real process.

### When Feedforward Is Justified

Feedforward adds engineering effort, instrumentation cost, and commissioning time. It is justified when:

1. A significant disturbance can be measured reliably.
2. The disturbance is a major cause of variation in the controlled variable.
3. The process has a long dead time or large lag, so feedback alone responds slowly.
4. The effect of the disturbance on the process can be modeled with reasonable accuracy.
5. The manipulated variable can respond fast enough to counteract the disturbance.
6. The quality or economic benefit of tighter control justifies the cost.

If the disturbance path is faster than the manipulated path (the disturbance reaches the PV before the manipulated variable can act on it), perfect compensation is not possible. Feedforward can still reduce the peak error in that case, but cannot remove it [Inference: the achievable improvement depends on how large the speed difference is and on the disturbance size].

### Process Model and the Ideal Feedforward Controller

Let $G_p(s)$ be the transfer function from the manipulated variable $u$ to the process variable $y$, and $G_d(s)$ the transfer function from the disturbance $d$ to $y$.

$$Y(s) = G_p(s)\,U(s) + G_d(s)\,D(s)$$

A feedforward controller $G_{ff}(s)$ computes a contribution to $u$ from the measured disturbance:

$$U_{ff}(s) = G_{ff}(s)\,D(s)$$

Substituting and requiring that the disturbance have no effect on $y$:

$$G_p(s)\,G_{ff}(s) + G_d(s) = 0$$



$$G_{ff}(s) = -\frac{G_d(s)}{G_p(s)}$$

This is the **ideal feedforward controller**. It is the negative ratio of the disturbance model to the process model. The sign shows that the controller counteracts the disturbance.

#### Realizability

The ideal $G_{ff}(s)$ is realizable only under certain conditions:

- If the disturbance path has less dead time than the manipulated path, $G_{ff}$ would need a negative dead time (a prediction of the future), which cannot be implemented. A realizable approximation drops the dead-time term and accepts a residual error.
- If $G_p$ has a right-half-plane zero (inverse response), inverting it gives an unstable element. The inverse must be approximated.
- If $G_p$ has more poles than $G_d$, then $G_{ff}$ requires differentiation, and noise amplification must be limited with a filter.

#### FOPDT Case

Assume both paths are modeled as FOPDT:

$$G_p(s) = \frac{k_p\,e^{-\theta_p s}}{\tau_p s + 1}, \qquad G_d(s) = \frac{k_d\,e^{-\theta_d s}}{\tau_d s + 1}$$

Then:

$$G_{ff}(s) = -\frac{k_d}{k_p}\cdot\frac{\tau_p s + 1}{\tau_d s + 1}\cdot e^{-(\theta_d - \theta_p)s}$$

This decomposes into three parts:

| Element | Expression | Role |
| --- | --- | --- |
| Static gain | $K_{ff} = -k_d / k_p$ | Sets the steady-state compensation |
| Lead-lag | $\dfrac{T_{lead}\,s + 1}{T_{lag}\,s + 1}$ with $T_{lead} = \tau_p$, $T_{lag} = \tau_d$ | Matches the lag difference between the paths |
| Dead-time compensation | $e^{-(\theta_d - \theta_p)s}$ | Delays the feedforward when the disturbance arrives later than the manipulated action would |

The dead-time term is realizable only if $\theta_d \ge \theta_p$. If $\theta_d < \theta_p$, set the delay to zero and accept some residual error.

```mermaid
flowchart LR
    D["Measured Disturbance d"] --> FF["Feedforward Gff: gain, lead-lag, dead time"]
    D --> GD["Disturbance Path Gd"]
    SP["Setpoint"] --> SUM1(("+/-"))
    PV["Process Variable y"] -.-> SUM1
    SUM1 -->|"error"| FB["Feedback Controller PID"]
    FB --> SUM2(("+"))
    FF --> SUM2
    SUM2 -->|"u"| GP["Process Path Gp"]
    GP --> SUM3(("+"))
    GD --> SUM3
    SUM3 --> PV
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" width="1000" height="330" font-family="sans-serif" font-size="13">
<text x="500" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Feedforward plus Feedback Block Diagram (svg_diagram)</text>
<line x1="20" y1="170" x2="75" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<text x="22" y="160" fill="currentColor">r (SP)</text>
<circle cx="90" cy="170" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="190" fill="currentColor">+</text>
<text x="97" y="202" fill="currentColor">-</text>
<line x1="104" y1="170" x2="148" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<text x="115" y="160" fill="currentColor">e</text>
<rect x="150" y="145" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="205" y="166" text-anchor="middle" fill="currentColor">Feedback</text>
<text x="205" y="183" text-anchor="middle" fill="currentColor">Controller Gc</text>
<line x1="260" y1="170" x2="338" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<circle cx="352" cy="170" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="332" y="190" fill="currentColor">+</text>
<text x="360" y="190" fill="currentColor">+</text>
<line x1="366" y1="170" x2="438" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<text x="396" y="160" fill="currentColor">u</text>
<rect x="440" y="145" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="495" y="166" text-anchor="middle" fill="currentColor">Process</text>
<text x="495" y="183" text-anchor="middle" fill="currentColor">Path Gp</text>
<line x1="550" y1="170" x2="718" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<circle cx="732" cy="170" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="712" y="190" fill="currentColor">+</text>
<line x1="746" y1="170" x2="980" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<circle cx="850" cy="170" r="3" fill="currentColor" />
<text x="900" y="160" fill="currentColor">y (PV)</text>
<rect x="590" y="55" width="110" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="645" y="79" text-anchor="middle" fill="currentColor">Disturbance Gd</text>
<line x1="700" y1="75" x2="732" y2="75" stroke="currentColor" stroke-width="2" />
<line x1="732" y1="75" x2="732" y2="154" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<line x1="150" y1="75" x2="588" y2="75" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<circle cx="150" cy="75" r="3" fill="currentColor" />
<text x="60" y="68" fill="currentColor">d (measured)</text>
<line x1="20" y1="75" x2="150" y2="75" stroke="currentColor" stroke-width="2" />
<path d="M150,75 V105" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="280" y="100" width="150" height="0" fill="none" />
<path d="M205,105 H352 V156" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<rect x="215" y="92" width="120" height="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="275" y="110" text-anchor="middle" fill="currentColor">Gff (lead-lag, delay)</text>
<path d="M850,173 V290 H90 V187" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arrff)" />
<text x="470" y="283" text-anchor="middle" fill="currentColor">y feedback</text>
</svg>

### Static Feedforward

Static (steady-state) feedforward uses only the gain term. It is the simplest form and often delivers most of the benefit.

$$u_{ff} = K_{ff}\,(d - d_0)$$

where $d_0$ is the disturbance value at the nominal operating point and $K_{ff} = -k_d/k_p$.

For a nonlinear process, the gain can be derived from a steady-state material or energy balance rather than from a linearized model. Examples:

**Heat exchanger (steam heating a process fluid).** The steady-state energy balance gives the required steam flow:

$$F_{steam} = \frac{F_{proc}\,c_p\,(T_{sp} - T_{in})}{\lambda\,\eta}$$

where $F_{proc}$ is the process flow, $c_p$ its specific heat, $T_{sp}$ the outlet temperature setpoint, $T_{in}$ the inlet temperature, $\lambda$ the latent heat of the steam, and $\eta$ an efficiency factor. The measured disturbances are $F_{proc}$ and $T_{in}$. The feedback controller then trims the result.

**Boiler drum level (three-element control).** Steam flow out is measured and added to the feedwater flow demand. The mass balance justifies this, because feedwater must equal steam flow at steady state.

**Distillation column.** Feed flow changes are fed forward to reflux and boilup in proportion to the feed rate.

### Dynamic Feedforward

When the disturbance and manipulated paths have different dynamics, a static gain alone leaves transient errors. A dynamic compensator is added.

#### Lead-Lag Element

$$G_{LL}(s) = \frac{T_{lead}\,s + 1}{T_{lag}\,s + 1}$$

Selection rules for the lead-lag:

| Condition | Choice | Effect |
| --- | --- | --- |
| Manipulated path slower than disturbance path ($\tau_p > \tau_d$) | $T_{lead} > T_{lag}$ | The correction is amplified initially (lead), anticipating the manipulated variable's slow response |
| Manipulated path faster than disturbance path ($\tau_p < \tau_d$) | $T_{lag} > T_{lead}$ | The correction is slowed to match the slower disturbance arrival |
| Equal dynamics | $T_{lead} = T_{lag}$ | Reduces to a static gain |

#### Dead-Time Element

If the disturbance reaches the PV after a longer delay than the manipulated variable, delay the feedforward signal by the difference:

$$T_{delay} = \theta_d - \theta_p \quad (\ge 0)$$

If the difference is negative, no negative delay can be implemented. Set the delay to zero.

#### Practical Identification

1. Put the feedback loop in manual with the process steady.
2. Apply a step change in the manipulated variable. Record the PV response and fit an FOPDT model to get $k_p$, $\tau_p$, $\theta_p$.
3. Return to steady state. If the disturbance can be changed deliberately (for example a flow setpoint in a test), apply a step and record the PV response to get $k_d$, $\tau_d$, $\theta_d$. If it cannot be changed, use historical data of natural disturbance events and fit a model.
4. Compute $K_{ff}$, $T_{lead}$, $T_{lag}$, and $T_{delay}$.

Models fitted from plant data have uncertainty. Start with a conservative feedforward gain (for example 50 to 80 % of the calculated value), then increase it while observing the response. [Inference: the best starting fraction depends on how reliable the models are and on the consequence of overcompensation.]

### Combining Feedforward with Feedback

Feedforward is nearly always used together with feedback. Two combination schemes exist.

#### Additive Combination

The feedforward output is added to the feedback controller output:

$$u = u_{fb} + u_{ff}$$

This is the most common scheme when the manipulated variable is on a similar scale to the disturbance effect, such as a valve position that responds to a load change.

#### Multiplicative Combination

The feedforward output is multiplied with the feedback output:

$$u = u_{fb} \cdot u_{ff}$$

This suits ratio-based problems, where the process gain changes in proportion to the disturbance (for example fuel needed is proportional to the product flow). The multiplicative form keeps the loop gain approximately constant when the disturbance changes. It is closely related to ratio control, where the feedback controller trims a ratio setting.

```mermaid
flowchart LR
    D["Measured Disturbance"] --> FFC["Feedforward Calculation"]
    FFC --> COMB["Combiner: add or multiply"]
    FB["Feedback PID Output"] --> COMB
    COMB --> CLAMP["Output Limits and Rate Limit"]
    CLAMP --> FCE["Final Control Element"]
```

#### Where to Inject the Feedforward Signal

| Injection point | Advantage | Caution |
| --- | --- | --- |
| Added to the PID output | Simple, direct | The PID integral term must be handled so that it does not fight the feedforward at mode changes |
| Added to the PID setpoint of a secondary loop (cascade) | Works with flow or pressure inner loops, and the inner loop linearizes the valve | Requires a secondary loop and consistent units |
| Added to the PID input (error) | Rarely used | Distorts the interpretation of the error |

Injecting into the setpoint of an inner loop is common in practice, because the inner flow controller isolates valve nonlinearity.

### Anti-Windup and Bumpless Transfer

Two issues arise when feedforward is added to a feedback controller:

1. **Combined saturation.** The sum $u_{fb} + u_{ff}$ may exceed the actuator limits. The feedback integral should not accumulate while the total output is saturated. Use back-calculation based on the combined output and the clamped output.
2. **Mode transfers.** When the feedback controller goes from manual to auto, the sum of the feedback and feedforward contributions must equal the manual output at that instant. The feedback controller's tracking target must therefore be the manual output minus the feedforward term:

$$u_{fb,track} = u_{manual} - u_{ff}$$

If this subtraction is missed, the actuator jumps by $u_{ff}$ when switching to auto.

### Handling Feedforward Signal Quality

A bad disturbance measurement should never be allowed to push the actuator to a wrong value.

- **Range and quality checks:** Verify limits, rate of change, and instrument status flags.
- **Fallback behavior:** On a bad signal, hold the last good value, or fade the feedforward to zero (ramp it out), and alarm.
- **Ramp the feedforward in and out:** Enable and disable the feedforward with a gradual change (a ramp or a filter) so that the feedforward switch does not step the output.
- **Noise filtering:** Filter the disturbance measurement. Excess filtering adds lag and delays compensation, so choose a time constant much smaller than the process time constants.
- **Deadband on small changes:** A small deadband stops noise from constantly moving the output. Keep it small relative to the useful disturbance range.

### Tuning and Adjustment Procedure

1. **Tune the feedback loop first** with feedforward disabled. A well-tuned feedback loop is the foundation.
2. **Enable static feedforward** at a reduced gain. Make a controlled disturbance change (or wait for a natural one) and observe the PV.
3. **Adjust the gain.** If the PV moves in the same direction as the disturbance effect after feedforward, the gain is too low. If the PV moves in the opposite direction, it is too high (overcompensation).
4. **Add the lead-lag** and adjust $T_{lead}$ and $T_{lag}$ to reduce the transient peak.
5. **Add the dead-time element** if the disturbance arrives later than the manipulated path.
6. **Test with disturbances of different sizes and in both directions.** A process with nonlinear gains may need different feedforward settings for increases and decreases, or gain scheduling.
7. **Verify behavior at the operating limits** and during startup and shutdown.

#### Interpreting the Response

| Observed PV response to a disturbance | Likely cause | Adjustment |
| --- | --- | --- |
| Large excursion in the disturbance direction, slow recovery | Feedforward gain too low | Increase $K_{ff}$ |
| Excursion in the opposite direction | Feedforward gain too high | Decrease $K_{ff}$ |
| Initial excursion, then settles at the setpoint | Dynamics mismatched | Adjust lead-lag |
| Small initial spike in one direction, then opposite swing | Lead too large or delay missing | Reduce lead or add dead time |
| Response varies between disturbance sizes | Nonlinear process | Gain scheduling or a nonlinear feedforward from a balance equation |

### Worked Example: Heat Exchanger Temperature

**Example**

A process fluid is heated by steam. The outlet temperature must be held at 80 °C. The process fluid flow $F_{proc}$ is the main measured disturbance. The manipulated variable is the steam valve position. All values below are illustrative.

Assumed models, from step tests:

| Path | Gain | Time constant | Dead time |
| --- | --- | --- | --- |
| Valve to outlet temperature ($G_p$) | $k_p = 0.6\ ^\circ$C per % | $\tau_p = 40$ s | $\theta_p = 6$ s |
| Process flow to outlet temperature ($G_d$) | $k_d = -0.9\ ^\circ$C per (m³/h) | $\tau_d = 25$ s | $\theta_d = 4$ s |

Static gain:

$$K_{ff} = -\frac{k_d}{k_p} = -\frac{-0.9}{0.6} = +1.5\ \%\ \text{per (m}^3\text{/h)}$$

So the valve opens 1.5 % for each 1 m³/h of added process flow.

Dynamic terms:

$$T_{lead} = \tau_p = 40\ \text{s}, \qquad T_{lag} = \tau_d = 25\ \text{s}$$



$$\theta_d - \theta_p = 4 - 6 = -2\ \text{s} \;\Rightarrow\; T_{delay} = 0$$

The disturbance path is faster than the manipulated path by 2 s, so no delay is applied, and a small transient error remains.

Final feedforward:

$$u_{ff}(s) = 1.5\cdot\frac{40\,s + 1}{25\,s + 1}\,\Delta F_{proc}(s)$$

**Output**

For a step increase of 2 m³/h in process flow:

- **Feedback only:** The outlet temperature falls first, then the PID raises steam. The temperature dips below setpoint and recovers slowly.
- **With feedforward:** The valve opens by about 3 % (static) at once, with an initial overshoot of the move from the lead-lag, giving a much smaller temperature dip. Some residual error remains because of the 2 s dead-time mismatch and model errors, and the feedback controller removes it.

The size of the improvement depends on the disturbance, the model accuracy, and the tuning [Inference: reductions of the peak error by a factor of several are common in practice when the model is good, but this is not guaranteed].

### PLC Implementation

#### Execution Order and Timing

- Run in this order within each scan: read and condition the disturbance signal, compute the feedforward, execute the feedback PID, sum, limit, write the output. The summing step must use the current scan's values.
- Run the loops in a cyclic task with a fixed period. The lead-lag and dead-time blocks are discrete-time implementations whose coefficients depend on the sample time $T_s$. A mismatch between configured $T_s$ and the true call period shifts the time constants.
- Choose $T_s$ at most about one-tenth of the smallest dynamics being compensated, subject to the capacity of the task.

#### Discrete Lead-Lag

Using the backward Euler form, with $a = T_{lag}/(T_{lag}+T_s)$:

$$y_k = a\,y_{k-1} + \frac{T_{lead} + T_s}{T_{lag} + T_s}\,x_k - \frac{T_{lead}}{T_{lag} + T_s}\,x_{k-1}$$

For $T_{lead} = T_{lag}$, the block reduces to a pass-through of $x_k$ in steady state.

#### Structured Text: Feedforward Function Blocks

The following IEC 61131-3 blocks implement a discrete lead-lag, a dead-time delay with a circular buffer, and a feedforward compensator with gain, filter, quality handling, and a smooth enable ramp. Adjust data types and instruction names to your platform.

```iecst
FUNCTION_BLOCK FB_LeadLag
VAR_INPUT
    X       : REAL;
    Tlead   : REAL := 0.0;     // [s]
    Tlag    : REAL := 0.0;     // [s]
    Ts      : REAL := 0.1;     // [s], must equal the real call period
    Reset   : BOOL := FALSE;   // TRUE: initialize state to X
END_VAR
VAR_OUTPUT
    Y       : REAL;
END_VAR
VAR
    Xprev   : REAL;
    Init    : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

IF Init OR Reset THEN
    Xprev := X;
    Y     := X;
    Init  := FALSE;
    RETURN;
END_IF;

Y := (Tlag / (Tlag + Ts)) * Y
     + ((Tlead + Ts) / (Tlag + Ts)) * X
     - (Tlead / (Tlag + Ts)) * Xprev;
Xprev := X;
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_DeadTime
VAR_INPUT
    X       : REAL;
    Delay   : REAL := 0.0;     // [s]
    Ts      : REAL := 0.1;     // [s]
    Reset   : BOOL := FALSE;
END_VAR
VAR_OUTPUT
    Y       : REAL;
END_VAR
VAR
    Buf     : ARRAY[0..199] OF REAL;   // supports Delay up to 199 * Ts
    Idx     : INT := 0;
    N       : INT;
    Rd      : INT;
    I       : INT;
    Init    : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

N := REAL_TO_INT(LIMIT(0.0, Delay / Ts, 199.0));

IF Init OR Reset THEN
    FOR I := 0 TO 199 DO
        Buf[I] := X;
    END_FOR;
    Idx  := 0;
    Init := FALSE;
END_IF;

Buf[Idx] := X;
Rd := Idx - N;
IF Rd < 0 THEN
    Rd := Rd + 200;
END_IF;
Y   := Buf[Rd];
Idx := (Idx + 1) MOD 200;
END_FUNCTION_BLOCK


FUNCTION_BLOCK FB_Feedforward
VAR_INPUT
    D              : REAL;              // Measured disturbance (engineering units)
    D_Nominal      : REAL := 0.0;       // Disturbance at the nominal operating point
    D_Valid        : BOOL := TRUE;      // Signal quality
    Kff            : REAL := 1.0;       // Output units per disturbance unit
    Tlead          : REAL := 0.0;       // [s]
    Tlag           : REAL := 0.0;       // [s]
    Delay          : REAL := 0.0;       // [s]
    Tfilter        : REAL := 1.0;       // Measurement filter time constant [s]
    Enable         : BOOL := FALSE;
    RampTime       : REAL := 10.0;      // Time to fade in or out [s]
    OutMin         : REAL := -20.0;     // Authority limits on the contribution
    OutMax         : REAL := 20.0;
    Ts             : REAL := 0.1;       // [s]
END_VAR
VAR_OUTPUT
    Uff            : REAL;              // Feedforward contribution (output units)
    Active         : BOOL;              // Contribution is not zero-faded
END_VAR
VAR
    LL             : FB_LeadLag;
    DT             : FB_DeadTime;
    Dfilt          : REAL;
    DLast          : REAL;
    Weight         : REAL := 0.0;       // 0..1 fade factor
    Target         : REAL;
    Raw            : REAL;
    Init           : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

IF Init THEN
    Dfilt := D;
    DLast := D;
    Init  := FALSE;
END_IF;

// Use the last good value when the signal is bad
IF D_Valid THEN
    DLast := D;
END_IF;

// First-order measurement filter
Dfilt := (Tfilter / (Tfilter + Ts)) * Dfilt + (Ts / (Tfilter + Ts)) * DLast;

// Fade in when enabled and valid, fade out otherwise
IF Enable AND D_Valid THEN
    Target := 1.0;
ELSE
    Target := 0.0;
END_IF;

IF RampTime > Ts THEN
    IF Weight < Target THEN
        Weight := MIN(Weight + Ts / RampTime, Target);
    ELSIF Weight > Target THEN
        Weight := MAX(Weight - Ts / RampTime, Target);
    END_IF;
ELSE
    Weight := Target;
END_IF;

// Deviation, dead time, lead-lag, gain
DT(X := Dfilt - D_Nominal, Delay := Delay, Ts := Ts);
LL(X := DT.Y, Tlead := Tlead, Tlag := Tlag, Ts := Ts);
Raw := Kff * LL.Y;

Uff    := LIMIT(OutMin, Raw, OutMax) * Weight;
Active := Weight > 0.0;
END_FUNCTION_BLOCK
```

Design notes on these blocks:

- The feedforward works on the deviation $D - D_{nominal}$. The nominal point must correspond to the operating point at which the feedback controller's output already compensates the steady state.
- When the signal is bad, the block keeps the last good value for the dynamic elements and fades the contribution to zero. The right fallback depends on the hazard analysis. Some processes need a hold, and others need a safe value.
- The dead-time buffer length of 200 samples limits the maximum delay. At $T_s = 0.1$ s this is about 19.9 s. Enlarge the array for longer delays.
- `OutMin` and `OutMax` limit the authority of the feedforward on the final output, which protects against a faulty measurement.

#### Structured Text: Program Combining Feedforward and Feedback

The following program uses `FB_Feedforward` with a feedback `FB_PID` block. `FB_PID` is any PID block that provides output limits, a tracking input for bumpless transfer, and anti-windup. The Siemens, Rockwell, and CODESYS built-in blocks provide equivalents.

```iecst
PROGRAM PRG_FeedforwardTemp              // Called from a 100 ms cyclic task
VAR
    TT_PV          : REAL;               // Outlet temperature [degC]
    FT_Proc        : REAL;               // Process flow [m3/h] (measured disturbance)
    FT_Proc_OK     : BOOL := TRUE;
    Temp_SP        : REAL := 80.0;
    CmdAuto        : BOOL;               // TRUE: Auto, FALSE: Manual
    CmdFFEnable    : BOOL;
    Valve_Manual   : REAL := 40.0;       // Manual valve output [%]
    Valve_Cmd      : REAL;               // Steam valve command [%]
    Flow_Nominal   : REAL := 10.0;       // Nominal process flow [m3/h]
    Valve_Nominal  : REAL := 40.0;       // Valve position at the nominal point [%]

    FF             : FB_Feedforward;
    PID_Temp       : FB_PID;
    FFcontribution : REAL;
    Total          : REAL;
END_VAR

FF(
    D          := FT_Proc,
    D_Nominal  := Flow_Nominal,
    D_Valid    := FT_Proc_OK,
    Kff        := 1.5,                   // % per (m3/h), from the worked example
    Tlead      := 40.0,
    Tlag       := 25.0,
    Delay      := 0.0,
    Tfilter    := 1.0,
    Enable     := CmdFFEnable AND CmdAuto,
    RampTime   := 10.0,
    OutMin     := -25.0,
    OutMax     := 25.0,
    Ts         := 0.1);

FFcontribution := FF.Uff;

// The feedback PID output is a trim around the nominal valve position.
// Its limits are chosen so that nominal + trim + feedforward stays within 0..100 %.
PID_Temp(
    PV             := TT_PV,
    SP             := Temp_SP,
    Kp             := 2.0,
    Ti             := 60.0,
    Td             := 0.0,
    Ts             := 0.1,
    OutMin         := -40.0,
    OutMax         := 60.0,
    ReverseActing  := TRUE,
    TrackEnable    := NOT CmdAuto,
    TrackValue     := Valve_Manual - Valve_Nominal - FFcontribution,
    HoldIntegrator := (Valve_Nominal + PID_Temp.Out + FFcontribution) > 100.0
                      OR (Valve_Nominal + PID_Temp.Out + FFcontribution) < 0.0);

Total := Valve_Nominal + PID_Temp.Out + FFcontribution;
Valve_Cmd := LIMIT(0.0, Total, 100.0);
END_PROGRAM
```

Design notes on this program:

- The tracking value subtracts the feedforward contribution, as required for bumpless transfer.
- The integrator hold uses the combined output, so the feedback integral stops when the sum saturates, whichever term caused it.
- In Manual, the feedforward is disabled and the program outputs the manual value, since the tracking sets the PID output to `Valve_Manual - Valve_Nominal` when the weight is zero.
- A hold flag that ignores the sign of the error is conservative, because it also freezes the integrator when the error is trying to pull the output back into range [Inference: the practical effect on recovery time depends on tuning].

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Siemens (S7-1200/1500, TIA Portal):** `PID_Compact` has no dedicated feedforward input in the standard configuration, so the feedforward is computed in a cyclic interrupt OB and added to the PID output or to a downstream setpoint. Lead-lag and dead-time elements can be built from `LAG`-style custom blocks or ST code as above. In PID_Compact, tracking for bumpless transfer can be done by switching the controller to manual mode with a computed manual value.
- **Rockwell Automation (Studio 5000 Logix):** The enhanced `PIDE` instruction includes a feedforward input that is added to the output. The `LDLG` (lead-lag) instruction and the `DEDT` (dead time) instruction are available for dynamic compensation. Confirm instruction names, parameters, and the handling of the feedforward input in tracking and windup logic against your firmware documentation.
- **CODESYS-based controllers:** Use the utility library PID blocks or the custom blocks above, in a cyclic task with fixed period.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Implement the lead-lag and dead time with arithmetic and array instructions, and add the result to the PID output, with tracking of the manual value minus the feedforward term.

### Feedforward Variants and Extensions

- **Ratio-based feedforward:** The manipulated variable is set as a multiple of the disturbance (for example fuel proportional to product flow). It is mathematically a multiplicative feedforward, and is the basis of ratio control.
- **Feedforward to a cascade secondary:** The feedforward is added to the setpoint of an inner flow or pressure loop, so the inner loop handles valve nonlinearity.
- **Multiple disturbance feedforward:** Several measured disturbances each have a compensator and the contributions are summed. A small set of dominant disturbances is usually enough.



  $$u_{ff} = \sum_{j=1}^{m} G_{ff,j}(s)\,D_j(s)$$
- **Nonlinear (model-based) feedforward:** An energy or material balance equation computes the required manipulated variable. It handles large operating range changes better than a linear gain.
- **Gain-scheduled feedforward:** $K_{ff}$ and the time constants depend on an operating variable such as load.
- **Adaptive feedforward:** The gain is updated online from the observed response to disturbances. This requires careful supervision to avoid drift.
- **Setpoint feedforward:** A setpoint change is fed forward through an inverse process model to the manipulated variable. This is sometimes called two-degree-of-freedom control, and reduces setpoint-change overshoot.
- **Feedforward in model predictive control:** In MPC, measured disturbances are included in the prediction model, and the optimizer computes the compensation automatically.

### Alarms, Interlocks, and Failure Handling

- **Disturbance transmitter diagnostics:** Range check, rate-of-change check, and status flags. Compare against redundant indications where available.
- **Feedforward authority limits:** Limit the feedforward contribution so a faulty measurement cannot drive the output to an unsafe extreme.
- **Mode indication:** Show on the HMI whether the feedforward is enabled, active, fading, or disabled because of a bad signal.
- **Persistent-bias alarm:** If the feedback controller output moves steadily away from its nominal value while feedforward is active, the model or the nominal point may have drifted. Alarm for review.
- **Safety functions:** Feedforward is a basic process control function. Hazardous conditions require independent protection layers, such as a safety instrumented system designed to IEC 61511. Do not rely on the feedforward calculation for hazard protection.
- **Manual and startup behavior:** Define the behavior during startup, shutdown, and abnormal operation in the control narrative.

### Commissioning and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| PV worsens after enabling feedforward | Wrong sign, overcompensation, or wrong nominal point | Check the sign of $K_{ff}$; reduce the gain; verify the nominal value |
| Valve jumps when feedforward is enabled | No fade-in; feedback not rebalanced | Ramp the weight; correct the tracking logic |
| Valve jumps on switching Manual to Auto | Tracking value does not subtract the feedforward | Use $u_{manual} - u_{ff}$ for tracking |
| Output noisy | Unfiltered disturbance measurement or large gain | Increase the filter time constant; reduce gain; add deadband |
| Feedforward works for increases but not decreases | Nonlinear process gain or valve characteristic | Use gain scheduling or a model-based calculation |
| Initial PV spike in the wrong direction | Dead-time mismatch or too much lead | Add or adjust the delay; reduce $T_{lead}$ |
| Residual offset persists | Model error or unmeasured disturbance | Rely on feedback; check the feedback integral action |
| Behavior changes after a period of time | Process drift, fouling, or instrument drift | Re-identify models; schedule periodic review |
| Feedforward has no visible effect | Disabled, bad signal flag, or limited authority | Check the enable logic, signal quality, and authority limits |
| Dynamic terms behave differently than designed | Sample time mismatch | Verify $T_s$ against the real task period |

### Common Pitfalls

1. Using feedforward without feedback, so that model errors produce permanent offset.
2. Applying the gain with the wrong sign.
3. Mixing units between the disturbance measurement and the manipulated variable.
4. Ignoring the nominal operating point, so the feedforward adds a constant bias.
5. Omitting bumpless transfer, causing output jumps when switching modes or enabling the feedforward.
6. Over-aggressive gain from an inaccurate model, producing overcompensation.
7. Using an unfiltered disturbance signal with a lead term, which amplifies noise.
8. Trying to implement a negative dead time when the disturbance path is faster than the manipulated path.
9. Failing to handle bad disturbance signals, so a failed transmitter drives the process.
10. Using differential-pressure flow signals without square-root extraction and compensation.
11. Letting the feedback integral wind up while the combined output is saturated.
12. Running dynamic blocks in a task whose period differs from the configured sample time.

**Conclusion**

Feedforward control compensates measured disturbances before they upset the process, using the ideal relationship $G_{ff}(s) = -G_d(s)/G_p(s)$ approximated by a static gain, a lead-lag, and where realizable a dead-time element. It does not remove the need for feedback, because model errors and unmeasured disturbances remain. Reliable results depend on accurate models and scaling, a defined nominal operating point, bumpless transfer that accounts for the feedforward term, anti-windup based on the combined output, signal-quality handling with limited authority, and a fixed task period that matches the configured sample time. Behavior varies with the process, instrumentation, and controller platform, so verify the design in simulation or in a controlled commissioning environment before applying it to a live process.

**Related Topics**

- Ratio control and blending
- Cascade control and feedforward injection into secondary loops
- Three-element drum level control
- Override (selector) control and constraint handling
- Anti-windup methods and bumpless transfer
- Process identification and FOPDT model fitting
- Lead-lag and dead-time compensation (Smith predictor)
- Gain scheduling and adaptive control
- Model predictive control with measured disturbances
- Flow measurement and compensation
- Cyclic task design and scan-time management in PLCs