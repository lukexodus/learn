## Proportional, Integral, and Derivative Actions


### Overview

**PID control** computes a controller output from the **error** between a setpoint and a measured process variable. It is built from three actions, each responding to a different aspect of the error signal:

- **Proportional (P):** responds to the *present* error.
- **Integral (I):** responds to the *accumulated past* error.
- **Derivative (D):** responds to the *rate of change*, which indicates where the error is heading.

In a PLC, the PID algorithm executes periodically (once per sample period) in a PID instruction, function block, or custom code. Its output (CV, usually 0–100%) is sent to a final control element such as a control valve, VFD, or power controller.

Understanding what each action does, what it costs, and how the three interact is the foundation of loop tuning, troubleshooting, and PID configuration in any PLC platform.

**Key Points**

- **P** gives fast response but leaves a steady-state offset on most self-regulating processes.
- **I** removes steady-state offset but adds phase lag, which reduces stability margin and can cause overshoot and oscillation.
- **D** adds damping and anticipation but amplifies measurement noise.
- Most industrial loops (flow, pressure, level) use **P**, **PI**, or occasionally **PID** with a heavily filtered D term. Temperature loops more often benefit from **PID**.
- Different vendors use different PID *forms* and *parameter units*. Entering values from one form into a block that uses another produces very different behavior. Always confirm the form in the vendor manual.
- Practical features such as **anti-windup**, **bumpless transfer**, **derivative filtering**, and **derivative on measurement** are essential for real-world operation.
- Tuning values and rules of thumb in this document are starting points. Actual values depend on the process, instruments, and PLC platform.

---

### Terminology

| Term | Symbol | Meaning |
| --- | --- | --- |
| Process variable | PV | The measured quantity being controlled |
| Setpoint | SP | The desired value of PV |
| Error | $e(t)$ | $e = SP - PV$ for reverse acting, with the sign inverted for direct acting |
| Controller output | CV or $u(t)$ | Signal sent to the final control element, typically 0–100% |
| Proportional gain | $K_c$ or $K_p$ | Output change per unit error |
| Integral time | $T_i$ | Time (often seconds, or minutes per repeat) that sets integral strength |
| Derivative time | $T_d$ | Time that sets derivative strength |
| Sample time | $T_s$ | Period between PID calculations |
| Bias | $u_0$ | Output value when error is zero (P-only) |
| Offset | — | Steady-state error remaining after a disturbance or setpoint change |

---

### The PID Signal Path

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="100%" font-family="sans-serif" font-size="12">
<text x="450" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Parallel Summation of P, I, and D Actions (svg_diagram)</text>
<rect x="20" y="150" width="80" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="60" y="172" text-anchor="middle" fill="currentColor">SP</text>
<text x="60" y="188" text-anchor="middle" font-size="11" fill="currentColor">setpoint</text>
<line x1="100" y1="175" x2="152" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<circle cx="170" cy="175" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="170" y="180" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<text x="142" y="168" text-anchor="middle" font-size="11" fill="currentColor">+</text>
<text x="184" y="214" text-anchor="middle" font-size="11" fill="currentColor">−</text>
<line x1="186" y1="175" x2="260" y2="175" stroke="currentColor" stroke-width="1.5" />
<text x="222" y="167" text-anchor="middle" font-size="11" fill="currentColor">e(t)</text>
<line x1="230" y1="175" x2="230" y2="75" stroke="currentColor" stroke-width="1.5" />
<line x1="230" y1="175" x2="230" y2="285" stroke="currentColor" stroke-width="1.5" />
<line x1="230" y1="75" x2="288" y2="75" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="230" y1="175" x2="288" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="230" y1="285" x2="288" y2="285" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<rect x="290" y="50" width="190" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="72" text-anchor="middle" fill="currentColor">Proportional</text>
<text x="385" y="90" text-anchor="middle" font-size="11" fill="currentColor">Kc · e(t)</text>
<rect x="290" y="150" width="190" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="172" text-anchor="middle" fill="currentColor">Integral</text>
<text x="385" y="190" text-anchor="middle" font-size="11" fill="currentColor">(Kc / Ti) · ∫ e dt</text>
<rect x="290" y="260" width="190" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="282" text-anchor="middle" fill="currentColor">Derivative</text>
<text x="385" y="300" text-anchor="middle" font-size="11" fill="currentColor">Kc · Td · de/dt (filtered)</text>
<line x1="480" y1="75" x2="560" y2="75" stroke="currentColor" stroke-width="1.5" />
<line x1="480" y1="175" x2="552" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="480" y1="285" x2="560" y2="285" stroke="currentColor" stroke-width="1.5" />
<line x1="560" y1="75" x2="560" y2="160" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="560" y1="285" x2="560" y2="190" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<circle cx="570" cy="175" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="570" y="180" text-anchor="middle" font-size="14" fill="currentColor">Σ</text>
<line x1="586" y1="175" x2="650" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<rect x="652" y="145" width="110" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="707" y="171" text-anchor="middle" fill="currentColor">Limits and</text>
<text x="707" y="188" text-anchor="middle" fill="currentColor">anti-windup</text>
<line x1="762" y1="175" x2="820" y2="175" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrp)" />
<text x="845" y="171" text-anchor="middle" fill="currentColor">CV</text>
<text x="845" y="187" text-anchor="middle" font-size="11" fill="currentColor">0–100 %</text>
<text x="450" y="350" text-anchor="middle" font-size="11" fill="currentColor">Standard (ISA) form shown. The same Kc multiplies all three terms. Forms differ between vendors.</text>
</svg>

---

### Proportional Action

#### Definition

Proportional action produces an output change directly proportional to the current error:

$$u_P(t) = K_c\, e(t)$$

With a bias for P-only control:

$$u(t) = u_0 + K_c\, e(t)$$

#### Proportional Band

Many controllers express proportional action as **proportional band (PB)** rather than gain. PB is the percentage change in PV (as a percent of span) that causes a 100% change in output:

$$PB = \frac{100}{K_c}$$

| Gain $K_c$ | Proportional band |
| --- | --- |
| 0.5 | 200% |
| 1 | 100% |
| 2 | 50% |
| 5 | 20% |

This conversion holds when the error and the output are both in percent of span. If the PID block works in engineering units, the gain carries units (for example, %CV per °C) and the conversion differs.

#### Behavior

- A larger $K_c$ produces a larger, faster correction for the same error.
- On a self-regulating process, a P-only controller settles with a **steady-state offset**, because a nonzero error is needed to sustain a nonzero output change.
- Too high a gain causes oscillation, and eventually instability.
- Too low a gain gives a sluggish response and a large offset.

#### Offset Calculation

For a P-only controller on a process with steady-state gain $K_{proc}$ (PV change per % of CV), a sustained disturbance or setpoint change leads to an offset. For a setpoint change $\Delta SP$ with no load disturbance:

$$e_{ss} = \frac{\Delta SP}{1 + K_c K_{proc}}$$

where $K_c K_{proc}$ is the dimensionless loop gain.

**Worked Example**

A temperature loop has $K_{proc} = 0.8\ ^\circ\text{C}/\%$ and a P-only controller with $K_c = 2\ \%/^\circ\text{C}$. The SP is raised by 10 °C. The loop gain is $2 \times 0.8 = 1.6$:

$$e_{ss} = \frac{10}{1 + 1.6} \approx 3.85\ ^\circ\text{C}$$

The PV settles about 3.85 °C below the new setpoint. Doubling the gain to 4 gives a loop gain of 3.2 and an offset of $10/4.2 \approx 2.38\ ^\circ\text{C}$. Offset shrinks as gain rises, but it never reaches zero for finite gain, and stability limits the gain that can be used.

#### Integrating Processes

On an *integrating* process such as a tank level with a constant outflow, P-only control can reach zero offset for a setpoint change (the process itself integrates). A sustained load change still produces offset. In averaging level control, P-only action is often intentional.

#### Typical Uses of P-Only Control

- Averaging (surge tank) level control
- Simple loops where offset is acceptable
- Inner loops of some cascade structures

---

### Integral Action

#### Definition

Integral action produces an output that changes at a rate proportional to the error. In the standard (ISA) form where $K_c$ multiplies the integral term:

$$u_I(t) = \frac{K_c}{T_i}\int_0^t e(\tau)\,d\tau$$

Here $T_i$ is the **integral time** (also called reset time, in seconds or minutes per repeat). The inverse, $1/T_i$, is the **reset rate** (repeats per second or per minute).

#### Why Integral Action Removes Offset

The integral term keeps changing the output as long as any error exists. The output can only stop moving when the error is zero. Therefore, at steady state, a controller with integral action has zero error (provided the output is not saturated and the process can reach the setpoint).

#### Meaning of Integral Time

For a constant error $e_0$, the integral contribution after time $t$ is:

$$u_I = \frac{K_c}{T_i}\, e_0\, t$$

At $t = T_i$, this equals $K_c e_0$, which is the same as the proportional contribution. $T_i$ is therefore the time for the integral action to repeat the proportional action under a constant error. This is the origin of the term "repeats per minute."

**Worked Example**

With $K_c = 2$, $T_i = 30\ \text{s}$, and a constant error of 5 units:

- Proportional contribution: $2 \times 5 = 10\%$
- Integral contribution after 30 s: $\frac{2}{30} \times 5 \times 30 = 10\%$
- Integral contribution after 60 s: $\frac{2}{30} \times 5 \times 60 = 20\%$

The integral term grows by 10% every 30 s while the error persists.

#### Effects

| Effect | Description |
| --- | --- |
| Removes offset | Drives steady-state error to zero |
| Adds phase lag | Reduces stability margin |
| Causes overshoot | The accumulated integral continues pushing after the PV crosses the setpoint |
| Smaller $T_i$ (stronger integral) | Faster offset removal but more oscillation |
| Larger $T_i$ (weaker integral) | Slower offset removal but better damping |

#### Integral Windup

If the output saturates (for example, a valve at 100%) while an error persists, the integral term continues to accumulate. When the error finally reverses, the large stored integral value keeps the output saturated until it unwinds, producing large overshoot and a long recovery.

Windup occurs when:

- The final element reaches its limit
- The controller is in manual mode while the algorithm still integrates
- The process cannot reach the setpoint (for example, during startup)
- A selector or override takes control away from the controller

Anti-windup methods:

| Method | Description |
| --- | --- |
| **Conditional integration** (clamping) | Stop integrating when the output is saturated and the error is driving it further into saturation |
| **Back-calculation** | Feed the difference between the limited and unlimited output back into the integrator |
| **Integral tracking** (external reset feedback) | Make the integral term track an external signal, such as the actual valve position or a selected controller output |
| **Setpoint limits and ramps** | Prevent large demands that lead to saturation |

#### Discrete-Time Implementation

For a sample period $T_s$, the integral term is approximated by a running sum (rectangular, or forward Euler, integration):

$$I_k = I_{k-1} + \frac{K_c\, T_s}{T_i}\, e_k$$

A **velocity (incremental) form** computes the change in output per scan and adds it to the previous output, which makes bumpless transfer and anti-windup easier in some implementations.

**Worked Example (first scans)**

Given $K_c = 2$, $T_i = 30\ \text{s}$, $T_s = 1\ \text{s}$, and a constant error of 8:

$$\Delta I = \frac{2 \times 1}{30} \times 8 = 0.533\ \%\ \text{per scan}$$

| Scan | Error | I term (cumulative) |
| --- | --- | --- |
| 1 | 8 | 0.533 |
| 2 | 8 | 1.067 |
| 3 | 8 | 1.600 |
| 10 | 8 | 5.333 |

---

### Derivative Action

#### Definition

Derivative action produces an output proportional to the *rate of change* of the error (or of the PV):

$$u_D(t) = K_c\, T_d\, \frac{de(t)}{dt}$$

It anticipates future error by reacting to the trend. If the error is growing quickly, derivative action adds output immediately to counteract it. If the error is shrinking quickly, it reduces output to prevent overshoot.

#### Effects

| Effect | Description |
| --- | --- |
| Adds damping | Reduces overshoot and oscillation in slow, lag-dominated processes |
| Allows higher $K_c$ | A well-tuned D term can permit a stronger proportional action |
| Amplifies noise | Differentiating a noisy signal produces large, rapid output swings |
| Useless with dead time dominance | If dead time is much larger than the lag, the derivative cannot anticipate usefully |
| Can cause output spikes on setpoint steps | If applied to error, a setpoint step produces a spike |

#### Derivative on Error vs. Derivative on Measurement

When the setpoint changes in a step, $de/dt$ is momentarily very large (the derivative of a step). This causes a **derivative kick**, a short output spike.

**Derivative on measurement** avoids the kick, because PV does not change instantly:

$$u_D(t) = -K_c\, T_d\, \frac{dPV(t)}{dt}$$

(The sign convention depends on controller action. For a reverse-acting controller, this form is shown.) Derivative on measurement is the default in many PLC PID blocks, but this varies by vendor.

#### Derivative Filter

A pure derivative has gain that rises without bound with frequency. Practical implementations add a first-order **filter** on the derivative term:

$$T_f = \frac{T_d}{N}$$

where $N$ (the derivative filter factor, also called derivative gain limit) is typically in the range of about 5 to 20, and sometimes configured as a separate filter time. [Inference] Common defaults depend on the vendor. The filtered derivative transfer function is:

$$D(s) = \frac{K_c\, T_d\, s}{T_f\, s + 1}$$

At high frequency, the derivative gain is limited to $K_c N$.

#### Discrete-Time Filtered Derivative

With derivative on measurement and a backward-difference filter:

$$D_k = \frac{T_f}{T_f + T_s}\, D_{k-1} - \frac{K_c\, T_d}{T_f + T_s}\,\left(PV_k - PV_{k-1}\right)$$

**Worked Example**

Given $K_c = 2$, $T_d = 10\ \text{s}$, $N = 10$ ($T_f = 1\ \text{s}$), $T_s = 1\ \text{s}$, $D_{k-1} = 0$, and PV rising by 0.5 units in the latest sample:

$$D_k = \frac{1}{1+1}(0) - \frac{2 \times 10}{1+1}(0.5) = -5\%$$

The derivative term reduces the output by 5% in response to a rising PV (reverse-acting sign convention). An unfiltered derivative would give $-2 \times 10 \times 0.5 / 1 = -10\%$, which is twice as large. Filtering softens the response and spreads it over several scans.

#### When to Use Derivative

| Situation | Recommendation |
| --- | --- |
| Temperature loops with significant lag and low noise | Often useful, with a filter |
| Flow loops | Usually omitted (noisy, fast) |
| Pressure loops | Usually omitted, occasionally used for slow gas systems |
| Level loops | Usually omitted |
| Noisy measurement | Avoid, or filter the PV and the derivative heavily |
| Dead-time-dominant process | Little benefit |

---

### Combined PID Equations

#### Standard (ISA, Non-Interacting) Form

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

$K_c$ multiplies all three terms, so changing $K_c$ scales the whole controller.

#### Parallel (Independent) Form

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

Each gain acts independently. The conversion to the standard form is:

$$K_p = K_c, \qquad K_i = \frac{K_c}{T_i}, \qquad K_d = K_c T_d$$

#### Series (Interacting, "Classical") Form

$$u(t) = K_c'\left(1 + \frac{1}{T_i'\,s}\right)\left(1 + T_d'\,s\right)e(t)$$

The conversion between series and standard forms is:

$$K_c = K_c'\left(1 + \frac{T_d'}{T_i'}\right), \qquad T_i = T_i' + T_d', \qquad T_d = \frac{T_i'\,T_d'}{T_i' + T_d'}$$

When $T_d$ is small relative to $T_i$, the forms behave nearly the same. When $T_d$ is large, they diverge noticeably.

| Form | Gain structure | Typical origin |
| --- | --- | --- |
| Standard (ISA, ideal) | $K_c$ multiplies all terms | ISA standard, many modern PLC libraries |
| Parallel | Three independent gains | Some textbooks and vendor blocks |
| Series (interacting) | Product of PI and PD factors | Older analog and some legacy digital controllers |

**Parameter unit differences between vendors:**

| Vendor setting | Conversion to $T_i$ |
| --- | --- |
| Integral time in seconds | Use directly |
| Integral time in minutes | Multiply by 60 for seconds |
| Reset rate in repeats per minute | $T_i\ (\text{min}) = 1/\text{repeats per minute}$ |
| Proportional band | $K_c = 100/PB$ |
| Independent $K_i$ (per second) | $T_i = K_c / K_i$ |

[Inference] Naming and units differ between vendors and versions (examples include Rockwell PIDE, Siemens PID_Compact, and CODESYS PID libraries). Confirm the form, units, and sign convention in the manual for the specific instruction before entering tuning values.

---

### Effects of Each Parameter on the Step Response

Qualitative effects of *increasing* a parameter, other parameters held constant (general trends for typical self-regulating processes):

| Parameter increased | Rise time | Overshoot | Settling time | Steady-state error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_c$ | Decreases | Increases | Small change or increases | Decreases (P-only) | Degrades |
| Integral strength (smaller $T_i$) | Decreases | Increases | Increases (if oscillatory) | Eliminated | Degrades |
| $T_d$ | Small change | Decreases | Decreases | No effect | Improves (up to a point, then noise dominates) |

These trends are typical and depend on the process. They are not guarantees for every loop.

```mermaid
flowchart TD
    A["Observe loop response"] --> B{"Slow with steady offset?"}
    B -- "Yes" --> C["Increase Kc or add or strengthen integral"]
    B -- "No" --> D{"Overshoot or oscillation?"}
    D -- "Yes" --> E["Reduce Kc or weaken integral (larger Ti)"]
    D -- "No" --> F{"Lag-dominated, slow to settle, low noise?"}
    F -- "Yes" --> G["Consider adding filtered derivative"]
    F -- "No" --> H["Acceptable"]
    E --> I{"Valve or sensor problem?"}
    I -- "Yes" --> J["Fix hardware before further tuning"]
    I -- "No" --> A
    C --> A
    G --> A
```

---

### Controller Action: Direct vs. Reverse

The sign of the error and the output relationship must match the process.

| Action | Output response to rising PV | Typical use |
| --- | --- | --- |
| **Reverse acting** | Output decreases | Heating loops, flow control with air-to-open valve, level control by an inlet valve |
| **Direct acting** | Output increases | Cooling loops, level control by an outlet valve, pressure relief by a vent valve |

Many PLC blocks implement action by flipping the sign of the error:

$$e = \begin{cases} SP - PV & \text{reverse acting} \\ PV - SP & \text{direct acting} \end{cases}$$

Vendors name and implement this setting differently, and the correct choice also depends on valve action and positioner configuration. Confirm by a small manual step test before enabling automatic mode. Wrong action produces positive feedback, driving the output to a limit.

---

### Practical Features

| Feature | Purpose |
| --- | --- |
| **Anti-windup** | Prevents integral accumulation while the output is saturated |
| **Bumpless transfer** | Initializes internal states on a mode change so the output does not jump |
| **Output tracking** | Makes the controller follow an external value when it is not in control |
| **Setpoint ramping or filtering** | Limits setpoint steps and the resulting output shock |
| **Setpoint weighting** | Applies the proportional action to a weighted setpoint ($b \cdot SP - PV$) to reduce overshoot on setpoint changes without sacrificing disturbance rejection |
| **Output limits and rate limits** | Protect the final element and process |
| **Deadband or gap action** | Reduces actuator wear on noisy measurements (at the cost of precision) |
| **PV filtering** | Reduces noise before the PID calculation (adds lag) |
| **Gain scheduling** | Changes tuning with operating point for nonlinear processes |
| **Bad-quality PV handling** | Switches to manual or a safe output when the PV signal fails |

#### Setpoint Weighting

The proportional term with setpoint weight $b$ (0 to 1):

$$u_P = K_c\,\left(b\,SP - PV\right)$$

With $b = 1$, the response to setpoint changes is the same as a standard PID. With $b = 0$, a setpoint step produces no immediate proportional kick. This reduces overshoot on setpoint changes and has no effect on disturbance response.

---

### Sample Time and Execution

A discrete PID assumes the calculation runs at a regular interval $T_s$. If the actual execution period differs from the $T_s$ entered, the integral and derivative terms are scaled incorrectly.

Guidelines (rules of thumb):

- $T_s$ should be small relative to the process time constant and dead time. A common recommendation is about 1/10 or less of the shorter of the two.
- Flow and liquid pressure loops often run at 0.1–1 s, level loops at 1–5 s, and temperature loops at 1–10 s.
- Run the PID in a **periodic (cyclic) task**, or use a block that measures its own execution interval.
- The effective delay introduced by sampling is on average about half of $T_s$.

---

### Structured Text Implementation

The following IEC 61131-3 function block implements the standard form with derivative on measurement and filtering, conditional-integration anti-windup, action selection, and bumpless manual-to-auto transfer.

**Example**

```st
FUNCTION_BLOCK FB_PID
VAR_INPUT
    PV        : REAL;
    SP        : REAL;
    Kc        : REAL := 1.0;     // Controller gain
    Ti        : REAL := 30.0;    // Integral time, s (0 = integral disabled)
    Td        : REAL := 0.0;     // Derivative time, s
    N         : REAL := 10.0;    // Derivative filter factor (Tf = Td / N)
    OutMin    : REAL := 0.0;
    OutMax    : REAL := 100.0;
    DirectAct : BOOL := FALSE;   // FALSE = reverse acting
    Auto      : BOOL := TRUE;
    ManOut    : REAL := 0.0;
    Ts        : REAL := 0.1;     // Must equal the real execution period, s
END_VAR
VAR_OUTPUT
    Out : REAL;
    P_Term, I_Term, D_Term : REAL;
END_VAR
VAR
    e, iNew, uTry, tf, sgn, pvPrev : REAL;
    first : BOOL := TRUE;
END_VAR

IF first THEN
    pvPrev := PV;
    first  := FALSE;
END_IF;

IF DirectAct THEN sgn := -1.0; ELSE sgn := 1.0; END_IF;

e      := sgn * (SP - PV);
P_Term := Kc * e;

// Derivative on measurement with first-order filter
IF Td > 0.0 AND N > 0.0 THEN
    tf     := Td / N;
    D_Term := (tf / (tf + Ts)) * D_Term
              - sgn * (Kc * Td / (tf + Ts)) * (PV - pvPrev);
ELSE
    D_Term := 0.0;
END_IF;
pvPrev := PV;

IF NOT Auto THEN
    // Manual: follow operator output; back-calculate integral for bumpless transfer
    Out    := LIMIT(OutMin, ManOut, OutMax);
    I_Term := Out - P_Term - D_Term;
ELSE
    IF Ti > 0.0 THEN
        iNew := I_Term + Kc * Ts / Ti * e;
    ELSE
        iNew := I_Term;
    END_IF;
    uTry := P_Term + iNew + D_Term;

    // Conditional integration: integrate only when not saturating further
    IF (uTry >= OutMin AND uTry <= OutMax)
       OR (uTry > OutMax AND e < 0.0)
       OR (uTry < OutMin AND e > 0.0) THEN
        I_Term := iNew;
    END_IF;

    Out := LIMIT(OutMin, P_Term + I_Term + D_Term, OutMax);
END_IF;
END_FUNCTION_BLOCK
```

**Worked Calculation: One PID Scan**

Given $K_c = 2$, $T_i = 30\ \text{s}$, $T_d = 10\ \text{s}$, $N = 10$ ($T_f = 1\ \text{s}$), $T_s = 1\ \text{s}$, reverse acting, with $SP = 50$, $PV = 42$ (so $e = 8$), previous PV $= 41.5$ (PV rising 0.5), previous integral $= 5$, previous derivative $= 0$, and the output unsaturated:

$$P = 2 \times 8 = 16$$



$$I = 5 + \frac{2 \times 1}{30} \times 8 = 5 + 0.533 = 5.533$$



$$D = \frac{1}{2}(0) - \frac{2 \times 10}{2}(0.5) = -5$$



$$u = 16 + 5.533 - 5 = 16.533\%$$

**Output**

| Term | Value (%) |
| --- | --- |
| P | 16.000 |
| I | 5.533 |
| D | −5.000 |
| Total CV | 16.533 |

The derivative term is negative because the PV is already rising toward the setpoint, so it reduces the corrective output to limit overshoot.

---

### Frequency-Domain View

The Laplace transfer function of the standard-form PID controller (unfiltered) is:

$$C(s) = K_c\left(1 + \frac{1}{T_i\,s} + T_d\,s\right)$$

| Action | Gain behavior | Phase contribution |
| --- | --- | --- |
| P | Constant $K_c$ at all frequencies | 0° |
| I | Gain $K_c/(T_i \omega)$, large at low frequency | −90° (lag) |
| D | Gain $K_c T_d \omega$, large at high frequency | +90° (lead) |

Integral action dominates at low frequency (removes offset), proportional action sets mid-frequency gain, and derivative action dominates at high frequency (adds phase lead, but amplifies noise).

---

### Interaction with Process Types

| Process type | Typical structure | Reason |
| --- | --- | --- |
| Fast, self-regulating (flow) | PI | Short lag, noise makes D harmful |
| Fast liquid pressure | PI with low $K_c$ | Very fast, instability risk |
| Gas pressure | PI, occasionally PID | Depends on vessel volume |
| Integrating (level, tight control) | PI with long $T_i$ | Two integrators (process and controller) cause oscillation if $T_i$ is short |
| Integrating (level, averaging) | P-only or weak PI | Intentional offset to smooth outflow |
| Slow with lag (temperature) | PID | D helps damp the lag |
| Dead-time dominant | PI with low gain, or dead-time compensation | D cannot anticipate. High gain destabilizes. |

---

### Basic Tuning Intuition

Full tuning methods are a separate topic, but each action suggests an approach.

1. Start with **P-only**, small $K_c$, in a safe operating region.
2. Raise $K_c$ until the response is fast with modest overshoot.
3. Add **integral** with a large $T_i$ and reduce it gradually until offset is removed at an acceptable speed.
4. Add **derivative** only if the loop is slow, lag-dominated, and low-noise, starting with a small $T_d$ and a filter.
5. Re-check stability margins after each change, test both setpoint changes and load disturbances, and verify behavior in manual-to-auto transfer.

A common first guess for integral time in a self-regulating process is a value on the order of the process time constant $\tau$, and a first guess for derivative time is a fraction of the dead time or lag. [Inference] These ratios are method-dependent and vary with the process.

---

### Common Problems and Symptoms

| Symptom | Likely cause |
| --- | --- |
| Steady offset from setpoint | No integral action, or integral too weak, or output saturated |
| Sustained oscillation | $K_c$ too high, $T_i$ too small, valve stiction, large dead time |
| Large overshoot after a long saturation | Integral windup, missing anti-windup |
| Output spikes on setpoint changes | Derivative on error, no setpoint filtering or weighting |
| Noisy, jittery output | Derivative too strong or unfiltered, noisy PV, insufficient PV filtering |
| Output jumps on switching to auto | No bumpless transfer |
| Loop drives output to a limit and stays | Wrong controller action (direct vs. reverse) |
| Tuning behaves unexpectedly after moving values between controllers | Different PID form or parameter units |
| Behavior depends on scan time | PID not running in a periodic task, or sample time parameter wrong |
| Valve limit cycle with sawtooth PV | Stiction or backlash combined with integral action (a mechanical issue, not a tuning issue) |

---

### Common Mistakes

- Entering tuning values without checking whether the block uses the standard, parallel, or series form, or whether time units are seconds or minutes.
- Enabling derivative action on a noisy measurement without a filter.
- Omitting anti-windup, especially on loops that regularly saturate (startup, batch).
- Choosing the wrong controller action and enabling automatic mode without a manual test.
- Running the PID in a task with a variable period, or entering a sample time that does not match the real period.
- Detuning a loop to hide a sticking valve instead of repairing it.
- Using high integral action on a tight-control level loop, creating an oscillation between the controller and process integrators.
- Applying derivative to dead-time-dominant processes, where it provides little benefit.
- Leaving setpoint steps unfiltered, which causes output kicks and overshoot.
- Ignoring bad-quality PV conditions so that the controller acts on a failed sensor.

---

**Conclusion**

Proportional, integral, and derivative actions each address a different aspect of the error. Proportional action provides the immediate response, integral action removes steady-state offset by accumulating error, and derivative action adds damping by reacting to the rate of change. Their benefits come with costs: proportional gain limits stability, integral action adds lag and windup risk, and derivative action amplifies noise. Practical PLC implementations add derivative filtering, derivative on measurement, anti-windup, bumpless transfer, and output limiting to make the three actions reliable. Because PID forms, parameter units, and sign conventions differ between vendors, correct configuration depends on reading the specific block documentation and verifying behavior in manual-mode tests before relying on automatic control.

**Related Topics**

- PID tuning methods (Ziegler–Nichols, Cohen–Coon, lambda/IMC, relay autotune)
- Process identification and FOPDT modeling from step tests
- PID forms and vendor parameter conversion (ISA, parallel, series)
- Anti-windup techniques and integral tracking
- Bumpless transfer and mode logic
- Setpoint weighting, two-degree-of-freedom PID, and setpoint ramping
- Derivative filtering and noise handling
- Cascade, feed-forward, ratio, and split-range control
- Smith predictor and dead-time compensation
- Gain scheduling for nonlinear processes
- Loop performance assessment and valve stiction detection
- PLC periodic tasks, scan time, and sample-time effects on control