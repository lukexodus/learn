## Proportional, Integral, and Derivative Control Theory


### Overview

**PID control** (Proportional-Integral-Derivative control) is a feedback control method that computes a corrective output from the **error**, the difference between a desired value (the **setpoint**, SP) and the measured value of the **process variable** (PV). It is the most widely used control algorithm in industrial automation, applied to temperature, pressure, flow, level, speed, position, and many other loops.

A **Programmable Logic Controller (PLC)** is a ruggedized real-time controller that executes a cyclic scan of inputs, program logic, and outputs. Modern PLCs provide PID as a built-in instruction or function block that runs at a fixed sample interval, reads the PV from an analog input, and writes a **control variable** (CV, also called manipulated variable, MV, or output) to a final control element such as a valve, a variable-frequency drive, or a heater's power controller.

**Key Points**

- The error is defined as $e(t) = SP(t) - PV(t)$ (for a direct-acting process; reverse-acting loops swap the sign convention).
- **P** reacts to the present error, **I** reacts to the accumulated past error, and **D** reacts to the rate of change of error (a prediction of the near future).
- Not every loop needs all three terms: P-only, PI, PD, and PID are all used, and PI is the most common in industry.
- Tuning parameters, terminology, and algorithm forms vary by vendor and firmware; verify against the manufacturer's documentation.

### Feedback Control Loop

```mermaid
flowchart LR
    SP[Setpoint SP] --> SUM((Sum: e = SP - PV))
    SUM --> PID[PID controller]
    PID --> CV[Control variable CV]
    CV --> FCE[Final control element: valve, VFD, heater]
    FCE --> PROC[Process]
    D[Disturbances] --> PROC
    PROC --> PV[Process variable PV]
    PV --> SENS[Sensor and transmitter]
    SENS --> SUM
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="monospace" font-size="12">
<title>(svg_diagram) PID Controller Structure (Parallel Form)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" stroke="#999999" />
<text x="390" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) PID Controller Structure (Parallel Form)</text>

<text x="20" y="150">SP</text>

<line x1="45" y1="145" x2="90" y2="145" stroke="`#000000`" />

<circle cx="105" cy="145" r="15" fill="`#ffffff`" stroke="`#000000`" />

<text x="100" y="149">+</text>

<text x="96" y="178">-</text>

<line x1="120" y1="145" x2="170" y2="145" stroke="`#000000`" />

<text x="130" y="138">e(t)</text>

<rect x="200" y="55" width="200" height="45" fill="#e8f0ff" stroke="#000000" />
<text x="300" y="82" text-anchor="middle">P: Kp * e(t)</text>
<rect x="200" y="122" width="200" height="45" fill="#e6f4ea" stroke="#000000" />
<text x="300" y="149" text-anchor="middle">I: Ki * integral of e(t) dt</text>
<rect x="200" y="189" width="200" height="45" fill="#fff3cd" stroke="#000000" />
<text x="300" y="216" text-anchor="middle">D: Kd * de(t)/dt</text>
<line x1="170" y1="145" x2="170" y2="77" stroke="#000000" />
<line x1="170" y1="77" x2="200" y2="77" stroke="#000000" />
<line x1="170" y1="145" x2="200" y2="145" stroke="#000000" />
<line x1="170" y1="145" x2="170" y2="211" stroke="#000000" />
<line x1="170" y1="211" x2="200" y2="211" stroke="#000000" />
<line x1="400" y1="77" x2="450" y2="77" stroke="#000000" />
<line x1="400" y1="145" x2="450" y2="145" stroke="#000000" />
<line x1="400" y1="211" x2="450" y2="211" stroke="#000000" />
<line x1="450" y1="77" x2="450" y2="211" stroke="#000000" />
<circle cx="450" cy="145" r="15" fill="#ffffff" stroke="#000000" />
<text x="445" y="149">Σ</text>
<line x1="465" y1="145" x2="540" y2="145" stroke="#000000" />
<text x="550" y="149">CV (output u(t))</text>

<text x="390" y="275" text-anchor="middle">Output is the sum of the three terms; each has its own gain</text>

</svg>

### The Control Law

#### Parallel (Ideal, Non-Interacting) Form

$$u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

#### Standard (ISA) Form

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d \frac{de(t)}{dt}\right]$$

| Symbol | Name | Unit (typical) | Meaning |
| --- | --- | --- | --- |
| $K_p$ or $K_c$ | Proportional gain / controller gain | CV units per PV unit (or dimensionless in %/%) | Scales the response to present error |
| $T_i$ | Integral time (reset time) | seconds or minutes per repeat | Time for the integral action to repeat the proportional action |
| $T_d$ | Derivative time (rate time) | seconds or minutes | Lead time by which derivative action anticipates the error |
| $K_i$ | Integral gain | $K_c / T_i$ | Parallel form gain |
| $K_d$ | Derivative gain | $K_c \cdot T_d$ | Parallel form gain |
| $PB$ | Proportional band | percent | $PB = 100 / K_c$ (when gain is expressed in %/%) |

Relations between forms:

$$K_i = \frac{K_p}{T_i}, \qquad K_d = K_p\,T_d$$

Some controllers express integral action as **repeats per minute** (reset rate, $1/T_i$) rather than minutes per repeat; confirm units before entering values. Some vendors use **interacting (series)** forms, where the parameters affect each other; the equivalence is not exact.

#### Discrete-Time (Digital) Form

A PLC executes PID at a fixed **sample time** $T_s$. A common positional form is:

$$u_k = K_p\,e_k + K_i\,T_s \sum_{j=0}^{k} e_j + \frac{K_d}{T_s}\,(e_k - e_{k-1})$$

A common **velocity (incremental)** form computes the change in output:

$$\Delta u_k = K_p\,(e_k - e_{k-1}) + K_i\,T_s\,e_k + \frac{K_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})$$



$$u_k = u_{k-1} + \Delta u_k$$

The velocity form avoids explicit accumulation of an integral sum, which simplifies bumpless transfer and anti-windup handling.

### Proportional Action

The proportional term produces an output directly proportional to the current error.

$$u_P(t) = K_p\,e(t)$$

**Behavior**

- Larger $K_p$ gives a faster, stronger response and a smaller steady-state error, but reduces stability margin.
- A pure P controller normally leaves a **steady-state offset** (residual error) on processes that need a non-zero output to hold the setpoint.
- Too high a gain causes oscillation and, beyond a limit, instability.

**Offset example**

For a first-order process with steady-state gain $K_{proc}$ and P-only control, the closed-loop steady-state error for a step in setpoint is:

$$e_{ss} = \frac{1}{1 + K_p K_{proc}}\,\Delta SP$$

Increasing $K_p$ shrinks the offset but never eliminates it.

**Proportional band and bias**

Many controllers add a **bias (manual reset)** term $u_0$ so that $u = u_0 + K_p\,e$; the operator adjusts $u_0$ to reduce the offset. Integral action automates this adjustment.

### Integral Action

The integral term accumulates error over time and keeps adjusting the output until the error is zero.

$$u_I(t) = \frac{K_p}{T_i}\int_0^t e(\tau)\,d\tau$$

**Behavior**

- Eliminates steady-state offset for constant setpoints and step disturbances (the output continues to change as long as any error remains).
- Adds phase lag, which increases overshoot and oscillation tendency and reduces stability margin.
- Smaller $T_i$ (more integral action) gives faster offset removal but more oscillation.
- Slow processes may take a long time to recover if $T_i$ is set too large.

**Integral windup**

When the output saturates (for example a valve is fully open or a drive is at maximum speed) but error persists, the integral sum keeps growing. When the error later reverses, the accumulated value must "unwind," causing large overshoot and delayed recovery. **Anti-windup** methods include:

| Method | Description |
| --- | --- |
| Integrator clamping (conditional integration) | Stop integrating when the output is at a limit and the error would push it further |
| Back-calculation | Feed the difference between the limited and unlimited outputs back to reduce the integral term |
| Output limit tracking | Limit the integral term to the output range |
| Velocity-form algorithm with output clamping | Naturally bounded increments |
| Setpoint/mode handling | Reset the integral when switching from manual to auto to achieve bumpless transfer |

### Derivative Action

The derivative term responds to the rate of change of the error, providing anticipatory correction.

$$u_D(t) = K_p\,T_d\,\frac{de(t)}{dt}$$

**Behavior**

- Adds damping: it opposes rapid changes, which reduces overshoot and can allow higher proportional gain.
- Improves response on processes with significant lag (for example temperature loops with thermal mass).
- Amplifies high-frequency noise, since noise produces large derivative values; measurement noise can cause output jitter and actuator wear.
- Has no effect on a constant error.

**Practical derivative implementation**

1. **Derivative on PV instead of error:** Calculate the derivative of the process variable only, so that setpoint step changes do not produce a large output spike ("derivative kick"):

$$u_D(t) = -K_p\,T_d\,\frac{dPV(t)}{dt}$$

2. **Derivative filter:** Apply a first-order low-pass filter with time constant $T_f = T_d / N$, where the filter coefficient $N$ is typically in the range of about 5 to 20 (vendor-dependent):

$$U_D(s) = \frac{K_p\,T_d\,s}{1 + \dfrac{T_d}{N}\,s}\,E(s)$$

3. **Measurement filtering and adequate resolution:** Use a filtered or averaged input and an analog input with sufficient resolution.

Derivative action is often omitted on noisy or fast loops (flow, pressure with pulsation) and used on slow, smooth loops (temperature, some level).

### Effects of Increasing Each Parameter

| Parameter (increased) | Rise time | Overshoot | Settling time | Steady-state error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| $K_i$ (smaller $T_i$) | Decreases | Increases | Increases | Eliminates | Degrades |
| $K_d$ (larger $T_d$) | Small change | Decreases | Decreases | No effect | Improves (if noise is controlled) |

These are general trends for typical processes; exceptions exist, particularly with long dead time or nonminimum-phase behavior. [Inference]

### Controller Types and Selection

| Controller | Typical Use | Comments |
| --- | --- | --- |
| P | Level in a surge tank (where offset is acceptable), simple loops | Simple; leaves offset |
| PI | Flow, pressure, most level and speed loops | Most common; no offset; fast processes with noise |
| PD | Position or servo loops, integrating processes with damping needs | Rare in process industries |
| PID | Temperature, pH, slow lag-dominated loops | Derivative helps with large lags |
| On/off (bang-bang) with hysteresis | Simple thermostats, heaters | Cycles around the setpoint; no proportional action |

### Process Characteristics That Drive Tuning

Controller settings depend on the process dynamics. A common model is **first-order plus dead time (FOPDT)**:

$$G_p(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

| Parameter | Meaning |
| --- | --- |
| $K$ | Process gain: change in PV per unit change in CV at steady state |
| $\tau$ | Time constant: how quickly the process responds |
| $\theta$ | Dead time (transport delay): time before any response appears |

The ratio $\theta/\tau$ indicates how difficult the loop is: high ratios (dominant dead time) demand conservative gains, and derivative action tends to help less. **Integrating processes** (for example a tank level with a pump-controlled outflow) and **unstable processes** need special tuning approaches.

### Tuning Methods (Overview)

| Method | Description | Comments |
| --- | --- | --- |
| Manual trial and error | Adjust gains while observing response | Simple; requires experience and safe operating conditions |
| Ziegler-Nichols (ultimate gain) | Increase $K_p$ under P-only control until sustained oscillation; record ultimate gain $K_u$ and ultimate period $P_u$ | Aggressive settings; quarter-amplitude decay; oscillation testing may be unsafe on some processes |
| Ziegler-Nichols (reaction curve) | Apply an open-loop step test; obtain FOPDT parameters | Uses the process reaction curve |
| Cohen-Coon | Reaction-curve based; suited to processes with larger dead time | Also aggressive |
| Lambda (IMC-based) tuning | Choose the closed-loop time constant $\lambda$ to trade speed for robustness | Common in process industries; smooth, non-oscillatory response |
| SIMC / IMC rules | Model-based rules balancing performance and robustness | Widely used, modern |
| Relay auto-tune | Controller applies a relay to induce a small limit cycle and computes settings | Built into many PLC PID blocks |
| Software-assisted tuning | Fit a model from logged step-test data, then compute gains and simulate | Reduces process disturbance |

**Ziegler-Nichols ultimate-gain settings (classic table)**

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ | - | - |
| PI | $0.45\,K_u$ | $P_u / 1.2$ | - |
| PID | $0.6\,K_u$ | $P_u / 2$ | $P_u / 8$ |

**Lambda tuning for a self-regulating FOPDT process (PI)**

$$K_p = \frac{\tau}{K\,(\lambda + \theta)}, \qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant; a larger $\lambda$ gives a slower, more robust response. A common starting choice is $\lambda$ between one and three times $\tau$, adjusted for the application. [Inference]

### Worked Example: Lambda Tuning of a Temperature Loop

**Example**

*Process:* An oven heater is controlled by a PLC. An open-loop step test (heater output increased from 40% to 50%) gives a stable temperature rise of 20 °C. Observed: dead time $\theta = 10$ s, time constant $\tau = 120$ s.

*Step 1: Process gain*

$$K = \frac{\Delta PV}{\Delta CV} = \frac{20\ ^\circ\text{C}}{10\ \%} = 2\ ^\circ\text{C}/\%$$

*Step 2: Choose $\lambda$.* A moderately robust response: $\lambda = 2\tau = 240$ s.

*Step 3: PI settings*

$$K_p = \frac{120}{2\,(240 + 10)} = \frac{120}{500} = 0.24\ \%/^\circ\text{C}$$



$$T_i = \tau = 120\ \text{s}$$

*Step 4: Implementation notes*

- Sample time: choose $T_s$ at roughly one tenth or less of the dead time or time constant, for example 1 s here (many PLC PID blocks default to 100 ms to 1 s; confirm the block's requirements).
- Enable output limits of 0% to 100% and anti-windup.
- Start with derivative off; add a small $T_d$ only if the response needs more damping and the measurement is smooth.

**Output**

- Expected behavior: the oven temperature reaches the new setpoint smoothly in roughly three to four closed-loop time constants ($\approx$ 720-960 s) with little or no overshoot. Actual results depend on model accuracy and disturbances.

### Discrete PID Implementation Example

```pascal
(* Illustrative PID in IEC 61131-3 Structured Text, positional form with
   derivative on PV, derivative filter, output clamping, and conditional
   integration anti-windup. Not vendor-specific; verify against the
   target platform. *)
FUNCTION_BLOCK FB_PID
VAR_INPUT
    SP      : REAL;   (* setpoint, engineering units *)
    PV      : REAL;   (* process variable *)
    Kp      : REAL;   (* proportional gain *)
    Ti      : REAL;   (* integral time, seconds; 0 disables I *)
    Td      : REAL;   (* derivative time, seconds; 0 disables D *)
    N       : REAL := 10.0;  (* derivative filter coefficient *)
    Ts      : REAL := 0.1;   (* sample time, seconds *)
    OutMin  : REAL := 0.0;
    OutMax  : REAL := 100.0;
    Auto    : BOOL;   (* TRUE = automatic, FALSE = manual *)
    ManOut  : REAL;   (* manual output value *)
END_VAR
VAR_OUTPUT
    CV      : REAL;
END_VAR
VAR
    e, P, D, uUnsat : REAL;
    Isum    : REAL := 0.0;
    dFilt   : REAL := 0.0;
    pvPrev  : REAL := 0.0;
    alpha   : REAL;
    Tf      : REAL;
    first   : BOOL := TRUE;
END_VAR

IF first THEN
    pvPrev := PV;
    first := FALSE;
END_IF;

e := SP - PV;
P := Kp * e;

(* Derivative on PV with first-order filter (negative sign: opposes PV change) *)
IF Td > 0.0 THEN
    Tf := Td / N;
    alpha := Tf / (Tf + Ts);
    dFilt := alpha * dFilt + (1.0 - alpha) * (-(Kp * Td) * (PV - pvPrev) / Ts);
    D := dFilt;
ELSE
    D := 0.0;
END_IF;
pvPrev := PV;

IF Auto THEN
    uUnsat := P + Isum + D;

    (* Conditional integration anti-windup *)
    IF Ti > 0.0 THEN
        IF (uUnsat < OutMax OR e < 0.0) AND (uUnsat > OutMin OR e > 0.0) THEN
            Isum := Isum + (Kp / Ti) * e * Ts;
        END_IF;
    END_IF;

    CV := LIMIT(OutMin, P + Isum + D, OutMax);
ELSE
    (* Bumpless transfer: track the manual output in the integral term *)
    CV := LIMIT(OutMin, ManOut, OutMax);
    Isum := CV - P - D;
END_IF;
END_FUNCTION_BLOCK
```

Most PLC platforms provide a tested built-in PID instruction with additional features (auto-tune, scaling, alarms, feed-forward, cascade, mode handling); prefer the vendor's block unless custom behavior is needed.

### Additional Practical Features

| Feature | Purpose |
| --- | --- |
| Setpoint weighting (two-degree-of-freedom) | Reduces proportional and derivative response to setpoint changes to limit overshoot while keeping disturbance rejection |
| Setpoint ramping | Limits the rate of setpoint change |
| Deadband / gap action | Ignores small errors to reduce actuator wear on noisy signals |
| Output rate limiting | Protects valves, drives, and process from abrupt changes |
| Feed-forward | Adds a correction from a measured disturbance before it affects the PV |
| Bumpless transfer | Prevents output jumps when switching manual/auto or changing parameters |
| Gain scheduling | Changes tuning parameters with operating point for nonlinear processes |
| Cascade control | Outer loop sets the setpoint of a faster inner loop (for example temperature outer, jacket flow inner) |
| Direct/reverse action | Selects the sign of the controller response (for example heating is reverse-acting: PV above SP reduces output) |
| Alarming and limits | High/low deviation and PV alarms tied to process safety |

### Sampling, Scan Time, and Signal Conditioning

- The PID must execute at a **consistent sample time**. Running the PID in a cyclic interrupt or periodic task avoids the variable scan time of the main program.
- A common guideline is a sample time about 5 to 10 times shorter than the dominant time constant or dead time. [Inference]
- Analog inputs need appropriate **scaling to engineering units**, filtering for noise, and range checking (for example detecting a 4-20 mA loop below 3.6 mA as a wire break).
- Quantization (low-resolution ADCs/DACs) limits achievable control quality, especially with derivative action.
- **Final control element behavior** (valve stiction, backlash, hysteresis, nonlinear characteristics, deadband) can create limit cycles that tuning alone cannot fix.

### Troubleshooting Guide

| Symptom | Likely Cause | Typical Action |
| --- | --- | --- |
| Sustained oscillation | Gain too high, integral too fast, valve stiction, excessive dead time | Reduce $K_p$, increase $T_i$, check the final element |
| Slow drift toward setpoint | Integral too slow, gain too low | Decrease $T_i$ or increase $K_p$ moderately |
| Large overshoot after saturation | Integral windup | Enable or fix anti-windup, limit setpoint changes |
| Noisy output | Derivative on noisy PV, no filtering | Increase filter, reduce $T_d$, filter PV, or remove D |
| Offset persists | P-only or integral disabled/limited | Enable integral action |
| Output jumps on setpoint change | Derivative or proportional kick | Use derivative on PV, setpoint weighting, or ramping |
| Output jumps on mode switch | No bumpless transfer | Initialize integral from the current output |
| Loop poor in one operating range only | Process nonlinearity | Gain scheduling or re-tuning |
| Slow recovery from disturbance | Detuned for robustness | Consider feed-forward or increase aggressiveness cautiously |

### Safety and Operational Considerations

- **Test tuning changes** in a safe operating state or a simulation; oscillation tests (for example the Ziegler-Nichols ultimate-gain method) can be unsafe on some processes.
- PID loops are **not safety functions**; protective actions (high-pressure trips, over-temperature shutoffs) must be implemented independently through a safety system or hardwired protection, not by controller tuning.
- Define **fail-safe output states** (valve fails open or closed, drive stops) and handle **sensor failure** by driving the output to a safe value and alarming.
- Apply **output and setpoint limits** so an operator or a bad calculation cannot drive the process outside safe bounds.
- Document tuning values, changes, and the date, and retain a backup of controller parameters.

### Common Mistakes

- Using derivative action on a noisy measurement without filtering.
- Confusing units: minutes versus seconds for $T_i$ and $T_d$, repeats per minute versus minutes per repeat, or gain versus proportional band.
- Ignoring windup and output limits.
- Choosing sample times that are too slow (or letting scan time vary) for the process dynamics.
- Tuning without knowing whether the loop is direct or reverse acting.
- Over-tuning a loop that is limited by valve stiction, deadband, or sensor problems.
- Applying aggressive Ziegler-Nichols settings to loops that need smooth responses.
- Tuning at one operating point and assuming the settings hold across the whole range.
- Using PID where feed-forward, cascade, ratio control, or a simple on/off scheme fits better.
- Not backing up tuning parameters or documenting changes.

**Conclusion**

PID control combines three complementary actions: proportional action responds to the present error, integral action removes steady-state offset by accumulating past error, and derivative action adds damping by anticipating error trends. The control law is written in parallel or standard (ISA) form and executed digitally at a fixed sample time inside the PLC. Good performance depends on understanding the process dynamics (gain, time constant, dead time), choosing an appropriate controller structure (PI is most common), applying practical safeguards (derivative filtering, derivative on PV, anti-windup, output limits, bumpless transfer), and selecting a tuning method suited to the loop's speed, noise, and safety needs. Algorithm forms, units, and features vary by vendor and platform, so implementations should be validated against manufacturer documentation and tested in a safe operating condition.

**Related Topics**

- PID tuning methods in depth (Ziegler-Nichols, Cohen-Coon, Lambda, SIMC, relay auto-tune)
- Process modeling and step-test identification (FOPDT, integrating processes)
- Anti-windup techniques and bumpless transfer
- Cascade, ratio, and feed-forward control
- Gain scheduling and adaptive control
- Control valve characteristics, stiction, and final control element diagnostics
- PID function blocks in IEC 61131-3 and vendor PLC platforms
- Loop performance monitoring and diagnostics
- Frequency-domain analysis: gain margin, phase margin, and stability
- Advanced process control: model predictive control (MPC) and Smith predictor for dead-time compensation