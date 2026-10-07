## PID Tuning Methods


### Overview

A **Proportional-Integral-Derivative (PID) controller** computes a control output from the error $e(t) = SP - PV$, where $SP$ is the setpoint and $PV$ is the process variable. In a PLC, the PID function block executes cyclically (typically at a fixed scan or interrupt interval) and adjusts an output (e.g., valve position, VFD speed, heater power) to drive the error toward zero.

**PID tuning** is the process of selecting the controller parameters (gain, integral time or rate, derivative time) so that the closed loop meets performance goals: fast response, limited overshoot, minimal steady-state error, and robustness to disturbances and model uncertainty.

**Key Points**

- Tuning quality depends on the process dynamics (gain, dead time, time constant, integrating or self-regulating behavior), not only on the algorithm.
- No single method is best for every loop. Choose based on process risk, speed of dynamics, and whether the loop can be safely disturbed.
- Always tune with the loop in manual or with safe output limits, and confirm the PLC's specific PID form (ideal, series, parallel) before applying formulas.
- Behavior and default parameter units vary by PLC vendor and firmware version; verify with the vendor documentation.

### PID Algorithm Forms and Parameter Conventions

Tuning formulas are only valid for the algorithm form they were derived for. Confusing the forms is a common source of unstable loops.

**Ideal (ISA standard / dependent) form**

$$u(t) = K_p\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\frac{de(t)}{dt}\right]$$

**Parallel (independent) form**

$$u(t) = K_p e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\frac{de(t)}{dt}$$

with $K_i = K_p/T_i$ and $K_d = K_p T_d$.

**Series (interacting) form**

$$u(t) = K_c\left[1 + \frac{1}{T_i' s}\right]\left[1 + T_d' s\right]e(s)$$

**Parameter conventions**

| Term | Common Names | Units in PLCs |
| --- | --- | --- |
| Proportional | $K_p$, $K_c$, Gain, or Proportional Band (PB) | Unitless, or % (PB) |
| Integral | $T_i$ (reset time), or $K_i$ | seconds, minutes, or repeats/min |
| Derivative | $T_d$ (rate time), or $K_d$ | seconds or minutes |

Proportional band relates to gain by:

$$PB(\%) = \frac{100}{K_p}$$

**Key Points**

- Some vendors express integral as "repeats per minute" ($1/T_i$), which inverts the intuition of larger values meaning weaker action.
- Confirm whether time units are seconds or minutes and whether the gain acts on error only or is also applied to the integral and derivative terms.
- Many PLCs apply the derivative to the PV rather than the error ("derivative on measurement") to avoid derivative kick on setpoint changes.

### Effects of Each Term

| Parameter Increased | Rise Time | Overshoot | Settling Time | Steady-State Error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| $K_i$ (shorter $T_i$) | Decreases | Increases | Increases | Eliminates | Degrades |
| $K_d$ (longer $T_d$) | Small change | Decreases | Decreases | Little effect | Improves (if noise is controlled) |

These are general trends; interactions between terms can alter individual results.

### Process Characterization

Most tuning methods begin by characterizing the process, commonly as a **First-Order Plus Dead Time (FOPDT)** model:

$$G_p(s) = \frac{K e^{-\theta s}}{\tau s + 1}$$

- $K$ = process gain (change in PV per change in output, in steady state)
- $\tau$ = process time constant
- $\theta$ = dead time (transport delay plus lags not otherwise modeled)

**Controllability ratio:** $\theta/\tau$. Loops with $\theta/\tau < 0.1$ are lag dominated and easy to control. Loops with $\theta/\tau > 1$ are dead-time dominated and need conservative tuning or specialized algorithms (e.g., Smith predictor).

For **integrating processes** (e.g., tank level with a pump-controlled outflow):

$$G_p(s) = \frac{K_v e^{-\theta s}}{s}$$

where $K_v$ is the velocity gain (rate of change of PV per unit output).

### Method 1: Manual (Trial-and-Error) Tuning

A heuristic method requiring no model. It is safest on slow, forgiving processes.

**Procedure**

1. Set $T_i$ to its maximum (or $K_i = 0$) and $T_d = 0$ to disable integral and derivative action.
2. Place the loop in automatic with a small $K_p$. Apply a setpoint step.
3. Increase $K_p$ until the response is fast with about one to two oscillations before settling (roughly quarter-amplitude damping).
4. Reduce $K_p$ slightly (by about 20–50%) for margin.
5. Decrease $T_i$ until steady-state offset is removed within an acceptable time, stopping before sustained oscillation appears.
6. If overshoot or oscillation is excessive and noise is low, add derivative action ($T_d$) gradually.
7. Validate with both setpoint changes and load disturbances.

**Advantages:** No model needed; intuitive.

**Disadvantages:** Time consuming on slow loops; relies on operator experience; risk of driving the process into unsafe states.

### Method 2: Ziegler-Nichols Ultimate Gain (Closed-Loop) Method

Also called the **continuous cycling** method. It identifies the **ultimate gain** $K_u$ and **ultimate period** $P_u$ at which the loop sustains constant-amplitude oscillation.

**Procedure**

1. Set the controller to P-only ($T_i$ maximum, $T_d = 0$).
2. Increase $K_p$ in small steps, applying a small setpoint or disturbance step each time.
3. Record $K_u$, the gain at which oscillations are sustained (neither growing nor decaying).
4. Measure $P_u$, the period of the oscillation.
5. Compute parameters from the table.

**Ziegler-Nichols closed-loop tuning table (ideal/ISA form)**

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5K_u$ | — | — |
| PI | $0.45K_u$ | $P_u/1.2$ | — |
| PID | $0.6K_u$ | $P_u/2$ | $P_u/8$ |

**Example**

A temperature loop reaches sustained oscillation at $K_u = 4.0$ with $P_u = 60\ \text{s}$. For a PID controller:

$$K_p = 0.6 \times 4.0 = 2.4$$



$$T_i = \frac{60}{2} = 30\ \text{s}$$



$$T_d = \frac{60}{8} = 7.5\ \text{s}$$

**Output**

The resulting response typically shows quarter-amplitude decay: aggressive, with noticeable overshoot (often 30–60% on setpoint steps).

**Key Points**

- Requires driving the process to the edge of instability, which is unacceptable on many industrial loops (exothermic reactors, boilers, safety-related processes).
- Not applicable to processes that cannot sustain oscillation (e.g., pure first-order without dead time).
- The resulting tuning is often too aggressive for practical use; many practitioners detune it (e.g., reduce $K_p$ by 30–50%).

### Method 3: Ziegler-Nichols Reaction Curve (Open-Loop) Method

Uses a single open-loop step test on the process. The loop is placed in manual, the output is stepped, and the PV response is recorded.

**Procedure**

1. Stabilize the process in manual at a steady operating point.
2. Apply a step change $\Delta u$ to the output.
3. Record the PV response until it reaches a new steady state.
4. Draw a tangent at the steepest point of the response curve. Determine:
   - $L$ (apparent dead time): time from step to the tangent's intersection with the initial PV level.
   - $T$ (time constant estimate): time from that intersection to where the tangent reaches the final PV level.
   - $R$ or $a$: slope-based parameter, $a = K L / \tau$ approximately, where $K = \Delta PV / \Delta u$.
5. Apply the table.

**Ziegler-Nichols reaction curve table**

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{T}{K L}$ | — | — |
| PI | $\dfrac{0.9\,T}{K L}$ | $3.33\,L$ | — |
| PID | $\dfrac{1.2\,T}{K L}$ | $2\,L$ | $0.5\,L$ |

**Example**

Output stepped by 10% causes PV to rise by 25 °C in steady state ($K = 2.5\ °C/\%$). The tangent construction gives $L = 8\ \text{s}$ and $T = 80\ \text{s}$.

$$K_p = \frac{1.2 \times 80}{2.5 \times 8} = 4.8$$



$$T_i = 2 \times 8 = 16\ \text{s}$$



$$T_d = 0.5 \times 8 = 4\ \text{s}$$

**Key Points**

- Safer than the ultimate gain method because the loop stays open and stable.
- Graphical tangent estimation is subjective; small differences change results significantly.
- Works best when $0.1 < L/T < 0.6$.

### Method 4: Cohen-Coon

An open-loop method based on the FOPDT model, designed to give better performance than Ziegler-Nichols on processes with significant dead time (larger $\theta/\tau$).

With $K$, $\tau$, $\theta$ from the FOPDT fit and $r = \theta/\tau$:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\dfrac{1}{K}\dfrac{\tau}{\theta}\left(1 + \dfrac{r}{3}\right)$ | — | — |
| PI | $\dfrac{1}{K}\dfrac{\tau}{\theta}\left(0.9 + \dfrac{r}{12}\right)$ | $\theta\,\dfrac{30 + 3r}{9 + 20r}$ | — |
| PID | $\dfrac{1}{K}\dfrac{\tau}{\theta}\left(\dfrac{4}{3} + \dfrac{r}{4}\right)$ | $\theta\,\dfrac{32 + 6r}{13 + 8r}$ | $\theta\,\dfrac{4}{11 + 2r}$ |

**Example**

For $K = 2.0$, $\tau = 50\ \text{s}$, $\theta = 10\ \text{s}$, so $r = 0.2$ (PID):

$$K_p = \frac{1}{2.0}\cdot\frac{50}{10}\left(\frac{4}{3} + \frac{0.2}{4}\right) = 2.5 \times 1.3833 \approx 3.46$$



$$T_i = 10 \times \frac{32 + 1.2}{13 + 1.6} = 10 \times 2.274 \approx 22.7\ \text{s}$$



$$T_d = 10 \times \frac{4}{11 + 0.4} = 10 \times 0.351 \approx 3.5\ \text{s}$$

**Key Points**

- Tends to produce aggressive tuning, like Ziegler-Nichols, with quarter-amplitude decay behavior.
- Better suited for loops with higher dead-time ratios than the Z-N reaction curve.

### Method 5: Tyreus-Luyben

A modification of the ultimate gain method that yields **more conservative** tuning with less oscillation. It uses the same $K_u$ and $P_u$.

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| PI | $K_u/3.2$ | $2.2\,P_u$ | — |
| PID | $K_u/2.2$ | $2.2\,P_u$ | $P_u/6.3$ |

**Key Points**

- Typically preferred for chemical process loops where overshoot must be limited.
- Slower than Z-N but with improved robustness.

### Method 6: Lambda (λ) Tuning / IMC-Based Tuning

Lambda tuning (an application of Internal Model Control) selects a **desired closed-loop time constant** $\lambda$, producing a smooth, non-oscillatory response. It is widely used in process industries (pulp and paper, chemical) where stability and reduced actuator wear matter more than speed.

**For a self-regulating (FOPDT) process, PI controller:**

$$K_p = \frac{\tau}{K(\lambda + \theta)}$$



$$T_i = \tau$$

**For an integrating process, PI controller:**

$$K_p = \frac{2\lambda + \theta}{K_v(\lambda + \theta)^2}, \qquad T_i = 2\lambda + \theta$$

**Selecting $\lambda$**

| Requirement | Suggested $\lambda$ |
| --- | --- |
| Aggressive | $\lambda \approx \theta$ to $\tau$ |
| Moderate | $\lambda \approx 2\tau$ to $3\tau$ |
| Conservative / interacting loops | $\lambda \geq 3\tau$ |

**Example**

For $K = 1.5$, $\tau = 40\ \text{s}$, $\theta = 5\ \text{s}$, choosing $\lambda = 40\ \text{s}$:

$$K_p = \frac{40}{1.5\,(40 + 5)} = 0.593$$



$$T_i = 40\ \text{s}$$

The closed loop then responds approximately as a first-order system with time constant near $\lambda$.

**Key Points**

- A single tuning knob ($\lambda$) trades speed against robustness.
- Well suited to coordinating multiple interacting loops (assign different $\lambda$ values to decouple them).
- Derivative action is typically omitted.

### Method 7: SIMC (Skogestad Internal Model Control) Rules

A modern refinement of IMC tuning by Skogestad that yields good setpoint and disturbance behavior.

For a FOPDT process with $\tau_c$ as the desired closed-loop time constant (a common choice is $\tau_c = \theta$):

$$K_p = \frac{1}{K}\cdot\frac{\tau}{\tau_c + \theta}$$



$$T_i = \min\{\tau,\; 4(\tau_c + \theta)\}$$

The $\min$ term improves disturbance rejection for lag-dominant processes.

**Key Points**

- Simple, robust, and easy to remember.
- The choice $\tau_c = \theta$ gives a good compromise between performance and robustness.

### Method 8: Chien-Hrones-Reswick (CHR)

Provides separate tuning for **setpoint tracking** and **disturbance rejection**, and for 0% or 20% overshoot targets. It uses the FOPDT parameters $K$, $\tau$ (often written $T$), and $\theta$ (or $L$).

**CHR, setpoint response, 0% overshoot (PID)**

| Parameter | Value |
| --- | --- |
| $K_p$ | $\dfrac{0.6\,\tau}{K\,\theta}$ |
| $T_i$ | $\tau$ |
| $T_d$ | $0.5\,\theta$ |

**CHR, disturbance response, 0% overshoot (PID)**

| Parameter | Value |
| --- | --- |
| $K_p$ | $\dfrac{0.95\,\tau}{K\,\theta}$ |
| $T_i$ | $2.4\,\theta$ |
| $T_d$ | $0.42\,\theta$ |

**Key Points**

- Distinguishes between the two dominant operating goals, which Z-N does not.
- Values for 20% overshoot targets exist in published tables and yield faster response.

### Method 9: Relay Feedback (Åström-Hägglund) Auto-Tuning

Replaces the manual search for $K_u$ with an automated experiment. A relay (on/off switch with amplitude $d$) replaces the controller, forcing the loop into a **limit cycle**. From the limit cycle's amplitude $a$ and period $P_u$:

$$K_u \approx \frac{4d}{\pi a}$$

The ultimate gain and period are then fed into Z-N or Tyreus-Luyben style formulas.

**Key Points**

- Keeps oscillation amplitude bounded and controllable, unlike the manual ultimate gain test.
- Underlies the **auto-tune** functions in many PLC and DCS PID blocks.
- Many PLCs (e.g., Siemens PID_Compact "pretuning" and "fine tuning", Rockwell PIDE autotune, CODESYS-based platforms) provide vendor-specific variants; exact algorithms and behaviors vary by platform and version.

### Method 10: Software and Model-Based Tuning

**Procedure**

1. Log the output (CV) and PV data during a step test, or from normal operation with sufficient excitation.
2. Fit a FOPDT, SOPDT, or integrating model using regression or dedicated tuning software.
3. Apply a chosen rule (Lambda, SIMC, IMC) or optimize against a cost function.
4. Simulate the closed-loop response before downloading parameters to the PLC.

**Common performance criteria used in optimization**

$$IAE = \int_0^\infty |e(t)|\,dt$$



$$ISE = \int_0^\infty e^2(t)\,dt$$



$$ITAE = \int_0^\infty t\,|e(t)|\,dt$$

| Criterion | Characteristic |
| --- | --- |
| IAE | Balanced; commonly used |
| ISE | Penalizes large errors heavily; tends to oscillatory tuning |
| ITAE | Penalizes persistent late errors; yields well-damped responses |

### Method Comparison

| Method | Needs Model | Loop Disturbed | Aggressiveness | Best For |
| --- | --- | --- | --- | --- |
| Manual | No | Yes | User-defined | Simple, forgiving loops |
| Z-N Ultimate Gain | No | Yes (to instability edge) | High | Fast, safe-to-cycle loops |
| Z-N Reaction Curve | Graphical | Yes (open-loop step) | High | Quick estimates |
| Cohen-Coon | FOPDT | Yes (open-loop step) | High | Larger dead-time ratios |
| Tyreus-Luyben | $K_u$, $P_u$ | Yes | Moderate | Limiting overshoot |
| Lambda / IMC | FOPDT | Yes (open-loop step) | Adjustable | Smooth control, interacting loops |
| SIMC | FOPDT | Yes (open-loop step) | Adjustable | General purpose |
| CHR | FOPDT | Yes (open-loop step) | Moderate | Separate setpoint and disturbance goals |
| Relay Auto-Tune | No | Bounded limit cycle | Moderate | Automated commissioning |

### Selection Flowchart

```mermaid
flowchart TD
    A[Start: Loop needs tuning] --> B{Safe to drive loop<br/>to oscillation?}
    B -- Yes --> C{Auto-tune function<br/>available in PLC?}
    C -- Yes --> D[Relay feedback auto-tune]
    C -- No --> E[Z-N ultimate gain<br/>then detune or Tyreus-Luyben]
    B -- No --> F{Can loop be stepped<br/>in manual?}
    F -- Yes --> G[Fit FOPDT model:<br/>K, tau, theta]
    G --> H{Goal?}
    H -- Smooth, robust --> I[Lambda or SIMC]
    H -- Fast --> J[Cohen-Coon or Z-N reaction curve]
    H -- Separate SP/load goals --> K[CHR]
    F -- No --> L[Manual trial-and-error<br/>with small changes]
    D --> M[Validate and fine-tune]
    E --> M
    I --> M
    J --> M
    K --> M
    L --> M
```

### Practical Implementation in a PLC

**Sample time**

The PID execution interval $T_s$ should be much shorter than the process time constant. A common guideline is:

$$T_s \leq \frac{\tau}{10} \quad \text{or} \quad T_s \leq \frac{\theta}{4}$$

Use a cyclic interrupt (e.g., a fixed 100 ms organization block or periodic task) rather than the free-running scan cycle when the scan time varies.

**Discrete-time implementation (positional form)**

$$u_k = K_p\left[e_k + \frac{T_s}{T_i}\sum_{j=0}^{k} e_j + \frac{T_d}{T_s}(e_k - e_{k-1})\right]$$

**Structured Text example (simplified, parallel form with anti-windup)**



```
// Inputs: SP, PV, Kp, Ti (s), Td (s), Ts (s), OutMin, OutMax
// Static: Integral, PrevPV

Error := SP - PV;

// Proportional
P_term := Kp * Error;

// Integral with conditional anti-windup (clamping)
IF Ti > 0.0 THEN
    Integral := Integral + (Kp * Ts / Ti) * Error;
END_IF;

// Derivative on measurement (avoids setpoint kick)
D_term := -Kp * Td * (PV - PrevPV) / Ts;
PrevPV := PV;

Raw := P_term + Integral + D_term;

// Output limiting and integral clamping
IF Raw > OutMax THEN
    Out := OutMax;
    Integral := Integral - (Raw - OutMax);
ELSIF Raw < OutMin THEN
    Out := OutMin;
    Integral := Integral - (Raw - OutMin);
ELSE
    Out := Raw;
END_IF;
```

**Practical considerations**

- **Anti-windup:** Prevents the integral term from accumulating while the output is saturated. Methods include clamping, back-calculation, and conditional integration.
- **Derivative filtering:** Apply a first-order filter to the derivative term (filter time typically $T_d/10$ to $T_d/5$) to limit noise amplification.
- **Bumpless transfer:** When switching from manual to auto, initialize the integral term so the output does not jump.
- **Setpoint weighting / ramping:** Reduces overshoot on setpoint changes without weakening disturbance rejection.
- **Deadband and output rate limits:** Reduce actuator wear on valves with stiction or backlash.
- **Gain scheduling:** Nonlinear processes may need different tuning sets for different operating regions.

### Evaluating Tuning Results

**Step response metrics**

| Metric | Definition |
| --- | --- |
| Rise time | Time to go from 10% to 90% of the final change |
| Overshoot | Peak above final value, as a percentage of the step |
| Settling time | Time for the response to stay within a band (commonly ±2% or ±5%) |
| Decay ratio | Ratio of successive peak amplitudes (quarter-amplitude = 0.25) |
| Steady-state error | Remaining offset after transients |

**Troubleshooting common symptoms**

| Symptom | Likely Cause | Adjustment |
| --- | --- | --- |
| Sustained oscillation | $K_p$ too high, or $T_i$ too short | Reduce $K_p$; increase $T_i$ |
| Slow return to setpoint | $K_p$ low, or $T_i$ too long | Increase $K_p$; shorten $T_i$ |
| Large overshoot on setpoint change | Aggressive integral, or no setpoint weighting | Increase $T_i$; use setpoint weighting or ramp |
| Noisy output | Excessive derivative on noisy PV | Lower $T_d$; add a PV or derivative filter |
| Output chatter, valve wear | High gain with noise, or deadband issues | Filter PV; reduce $K_p$; add deadband |
| Integral windup after saturation | No anti-windup | Enable back-calculation or clamping |
| Limit cycling with sticky valve | Stiction combined with integral action | Reduce integral action; maintain the valve; consider positioner |

### Safety and Reliability Notes

- Any tuning test that disturbs a running process should be authorized and coordinated with operations, with alarms and safety interlocks active.
- Set output limits and PV alarm limits before tuning.
- Perform ultimate gain or relay tests only where sustained oscillation is acceptable.
- Actual results depend on process nonlinearity, sensor and actuator behavior, and PLC platform implementation; retune after significant process or equipment changes.

**Conclusion**

PID tuning ranges from heuristic trial-and-error to model-based and automated methods. Closed-loop methods (Z-N ultimate gain, Tyreus-Luyben, relay auto-tune) require no explicit model but excite the process. Open-loop, model-based methods (Z-N reaction curve, Cohen-Coon, CHR, Lambda, SIMC) rely on an FOPDT identification and offer more control over the speed-versus-robustness tradeoff. In practice, the initial parameters from any rule are a starting point that should be refined through validation against setpoint changes and real disturbances, while accounting for the specific PLC's algorithm form, units, and anti-windup behavior.

**Related Topics**

- First-Order Plus Dead Time (FOPDT) model identification techniques
- Anti-windup strategies and bumpless transfer
- Derivative filtering and noise handling
- Cascade, feedforward, and ratio control
- Smith predictor for dead-time compensation
- Gain scheduling and adaptive PID
- Vendor auto-tune functions (e.g., PID_Compact, PIDE)
- Loop performance monitoring and control valve diagnostics
- Model Predictive Control (MPC) as an extension beyond PID