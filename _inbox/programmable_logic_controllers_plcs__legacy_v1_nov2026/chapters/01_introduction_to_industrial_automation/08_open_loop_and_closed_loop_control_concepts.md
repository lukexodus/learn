## Open Loop and Closed Loop Control Concepts


### Definition and Purpose

A **control system** manipulates the inputs of a process so that its outputs behave in a desired way. Every control strategy used with a **Programmable Logic Controller (PLC)** falls into one of two fundamental architectures:

- **Open-loop control**: the controller issues commands based only on a program, a timer, or an operator request. It does **not** measure the result of its action.
- **Closed-loop control (feedback control)**: the controller continuously measures the process output, compares it with the desired value, and adjusts its command to reduce the difference.

Choosing between them is one of the first design decisions in any automated system. It determines which sensors are needed, how the program is structured, how accurate the result will be, and how the system responds to disturbances.

**Key Terminology**

| Term | Symbol | Meaning |
| --- | --- | --- |
| Setpoint (reference) | $r(t)$ | The desired value of the controlled quantity |
| Process variable (PV, output) | $y(t)$ | The measured value of the controlled quantity |
| Error | $e(t)$ | Difference between setpoint and process variable |
| Controller output (control variable, CV) | $u(t)$ | The command sent to the actuator |
| Manipulated variable (MV) |  | The physical quantity the actuator changes (flow, voltage, heat) |
| Disturbance | $d(t)$ | An unwanted external influence on the process |
| Plant (process) | $G_p$ | The physical system being controlled |
| Sensor / transmitter | $H$ | Converts the process variable into a signal the controller can read |
| Actuator |  | Device that converts the controller output into physical action |

The error is defined as:

$$e(t)=r(t)-y(t)$$



---

### Open-Loop Control

#### Structure

In an open-loop system, information flows in one direction only: from the controller to the actuator to the process. There is no path that returns the result to the controller.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 220" width="100%" font-family="sans-serif" font-size="13" role="img">
<title>Open-Loop Control Block Diagram (svg_diagram)</title>
<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Open-Loop Control Block Diagram (svg_diagram)</text>
<text x="25" y="116" fill="currentColor">Input r(t)</text>
<path d="M20,125 L100,125" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ol)" />
<rect x="102" y="90" width="150" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="177" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">Controller</text>
<text x="177" y="140" text-anchor="middle" fill="currentColor">(PLC logic / timer)</text>
<path d="M252,125 L330,125" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ol)" />
<text x="291" y="115" text-anchor="middle" fill="currentColor" font-size="11">u(t)</text>
<rect x="332" y="90" width="150" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="407" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">Actuator</text>
<text x="407" y="140" text-anchor="middle" fill="currentColor">(motor, valve)</text>
<path d="M482,125 L560,125" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ol)" />
<rect x="562" y="90" width="150" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="637" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">Process</text>
<text x="637" y="140" text-anchor="middle" fill="currentColor">(plant)</text>
<path d="M712,125 L800,125" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#ol)" />
<text x="805" y="116" fill="currentColor">Output y(t)</text>
<path d="M637,50 L637,88" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#ol)" />
<text x="647" y="62" fill="currentColor" font-size="11">Disturbance d(t)</text>
<text x="430" y="200" text-anchor="middle" fill="currentColor" font-size="11">No measurement of y(t) returns to the controller</text>
</svg>

The overall relationship for a linear system is:

$$Y(s)=G_c(s)\,G_a(s)\,G_p(s)\,R(s)$$

where $G_c$, $G_a$, and $G_p$ are the transfer functions of the controller, actuator, and process.

#### Characteristics

- **No feedback**: the controller never learns whether the goal was achieved.
- **Accuracy depends on calibration**: the result is only as good as the model or timing assumed during design.
- **Disturbances are not corrected**: any change in load, supply, or environment changes the output directly.
- **Inherently stable**: with no feedback path, the system cannot oscillate because of its own control action (though the process itself may still be unstable).
- **Low cost and simple**: fewer sensors, simpler programming, and easier commissioning.

#### Typical PLC Open-Loop Applications

| Application | How It Works | Why Open Loop Is Acceptable |
| --- | --- | --- |
| Timer-driven conveyor | Runs for a fixed time after a start signal | Travel distance is repeatable and consequence of error is low |
| Traffic light sequence | Steps through fixed timed states | Outcome is defined by time, not by measurement |
| Fixed-time wash or rinse cycle | Valve opens for a set duration | Volume is tolerant to variation |
| Stepper motor positioning (without encoder) | Sends a counted number of pulses | Motor is assumed not to lose steps |
| Sequential batch of fixed durations | Timed steps | Process tolerates variation |
| Manual-mode valve or VFD speed | Operator sets output directly | Human acts as the feedback element |
| Irrigation by timer | Valves open on a schedule | Weather and soil variation tolerated |

#### Example: Open-Loop Timed Conveyor (Structured Text)

```pascal
PROGRAM ConveyorTimed
VAR
    Start_PB   : BOOL;     // Momentary start pushbutton (NO)
    Stop_OK    : BOOL;     // Stop circuit healthy (NC wiring: TRUE = healthy)
    Motor_Run  : BOOL;     // Conveyor motor contactor output
    RunTimer   : TON;      // On-delay timer (IEC 61131-3)
    Running    : BOOL;
END_VAR

// Latch the run request
IF NOT Stop_OK THEN
    Running := FALSE;
ELSIF Start_PB THEN
    Running := TRUE;
END_IF;

// Open-loop: run for a fixed 10 seconds, no check that a package arrived
RunTimer(IN := Running, PT := T#10s);

IF RunTimer.Q THEN
    Running := FALSE;
END_IF;

Motor_Run := Running AND Stop_OK;
```

**Output**

The conveyor starts when the START button is pressed and stops 10 seconds later, regardless of whether the package reached the end, jammed, or was never loaded. The controller has no information about the actual result.

---

### Closed-Loop Control

#### Structure

In a closed-loop system, a **sensor** measures the process variable and feeds it back to the controller. The controller compares the measurement with the setpoint and calculates a corrective output. This forms a loop: **measure, compare, decide, act, and measure again**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" font-family="sans-serif" font-size="13" role="img">
<title>Closed-Loop Control Block Diagram (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Closed-Loop Control Block Diagram (svg_diagram)</text>
<text x="15" y="106" fill="currentColor">Setpoint r(t)</text>
<path d="M20,115 L78,115" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<circle cx="95" cy="115" r="17" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="120" text-anchor="middle" fill="currentColor" font-weight="bold">Σ</text>
<text x="80" y="143" fill="currentColor" font-size="11">+</text>
<text x="104" y="150" fill="currentColor" font-size="11">−</text>
<path d="M112,115 L190,115" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<text x="150" y="105" text-anchor="middle" fill="currentColor" font-size="11">e(t)</text>
<rect x="192" y="80" width="140" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="262" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">Controller</text>
<text x="262" y="130" text-anchor="middle" fill="currentColor">(PLC: ON/OFF, PID)</text>
<path d="M332,115 L400,115" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<text x="366" y="105" text-anchor="middle" fill="currentColor" font-size="11">u(t)</text>
<rect x="402" y="80" width="130" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="467" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">Actuator</text>
<text x="467" y="130" text-anchor="middle" fill="currentColor">(valve, VFD)</text>
<path d="M532,115 L600,115" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<rect x="602" y="80" width="130" height="70" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="667" y="110" text-anchor="middle" font-weight="bold" fill="currentColor">Process</text>
<text x="667" y="130" text-anchor="middle" fill="currentColor">(plant)</text>
<path d="M732,115 L830,115" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<text x="835" y="106" fill="currentColor">Output y(t)</text>
<path d="M667,45 L667,78" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#cl)" />
<text x="677" y="58" fill="currentColor" font-size="11">Disturbance d(t)</text>
<path d="M790,115 L790,235 L400,235" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="260" y="205" width="140" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="330" y="232" text-anchor="middle" font-weight="bold" fill="currentColor">Sensor</text>
<text x="330" y="250" text-anchor="middle" fill="currentColor">(transmitter)</text>
<path d="M260,235 L95,235 L95,134" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#cl)" />
<text x="175" y="225" text-anchor="middle" fill="currentColor" font-size="11">Feedback</text>
</svg>

For a unity-feedback linear system, the closed-loop transfer function is:

$$\frac{Y(s)}{R(s)}=\frac{G_c(s)\,G_p(s)}{1+G_c(s)\,G_p(s)\,H(s)}$$

where $G_c$ is the controller, $G_p$ the combined actuator and process, and $H$ the sensor. The denominator term $1+G_cG_pH$ shows how feedback changes the system's dynamics and its sensitivity to disturbances.

The effect of a disturbance on the output is reduced by the feedback loop:

$$\frac{Y(s)}{D(s)}=\frac{G_d(s)}{1+G_c(s)\,G_p(s)\,H(s)}$$

where $G_d$ is the disturbance-to-output transfer function. A larger loop gain $G_cG_pH$ reduces the disturbance effect, subject to stability limits.

#### Characteristics

- **Self-correcting**: error automatically triggers corrective action.
- **Disturbance rejection**: variations in load, supply, or environment are compensated.
- **Accuracy independent of exact process model**: the loop drives the measured value toward the setpoint even if the process gain is not precisely known.
- **Requires sensors**: added hardware, wiring, scaling, and calibration.
- **Stability must be managed**: poorly tuned feedback can cause oscillation or instability.
- **Sensor quality limits performance**: noise, delay, and drift in the measurement degrade control.

---

### Side-by-Side Comparison

| Aspect | Open Loop | Closed Loop |
| --- | --- | --- |
| Feedback | None | Measured output returned to controller |
| Measures output | No | Yes |
| Disturbance handling | None | Corrected automatically |
| Accuracy | Depends on calibration and process repeatability | High, limited by sensor and tuning |
| Stability concerns | Minimal (from controller) | Must be designed and tuned |
| Hardware cost | Lower | Higher (sensor, analog I/O, scaling) |
| Programming complexity | Simple | Moderate to high (comparators, PID, tuning) |
| Response to parameter drift | Output drifts with the process | Loop compensates |
| Typical PLC elements | Timers, counters, sequences | Comparators, PID blocks, analog I/O |
| Typical examples | Timed conveyor, fixed-time cycle | Temperature, pressure, level, speed, position control |

---

### Types of Closed-Loop Control Action

```mermaid
flowchart TD
    A["Control Systems"] --> B["Open Loop"]
    A --> C["Closed Loop"]
    B --> B1["Timer-based"]
    B --> B2["Sequence-based"]
    B --> B3["Manual operator output"]
    C --> C1["Discrete: ON/OFF, hysteresis"]
    C --> C2["Continuous: P, PI, PID"]
    C --> C3["Advanced: cascade, feedforward, ratio, MPC"]
```

#### 1. ON/OFF (Bang-Bang) Control

The output has only two states. The controller switches ON when the process variable crosses one threshold and OFF when it crosses another.

$$u(t)=\begin{cases}u_{max} & e(t)>0\\ 0 & e(t)\leq 0\end{cases}$$

Without hysteresis, the output may chatter rapidly at the setpoint. Adding a **hysteresis band** (also called a deadband or differential) separates the ON and OFF thresholds:

| Condition | Action |
| --- | --- |
| $PV \leq SP - \frac{H}{2}$ | Turn output ON |
| $PV \geq SP + \frac{H}{2}$ | Turn output OFF |
| Between the two | Hold previous state |

where $H$ is the total hysteresis width.

**Typical uses**: thermostats, tank level pumps, compressor pressure switches, and simple heater control. The PV oscillates around the setpoint, which is acceptable when precision demands are modest.

**Example: ON/OFF Temperature Control with Hysteresis (Structured Text)**

```pascal
PROGRAM OnOffHeater
VAR
    Temp_PV     : REAL;            // Scaled process temperature, degrees C
    Temp_SP     : REAL := 60.0;    // Setpoint, degrees C
    Hyst        : REAL := 2.0;     // Total hysteresis band, degrees C
    Enable      : BOOL;            // Control enable
    Heater_On   : BOOL;            // Heater contactor output
END_VAR

IF NOT Enable THEN
    Heater_On := FALSE;
ELSIF Temp_PV <= (Temp_SP - Hyst / 2.0) THEN
    Heater_On := TRUE;
ELSIF Temp_PV >= (Temp_SP + Hyst / 2.0) THEN
    Heater_On := FALSE;
END_IF;
// Between the thresholds, Heater_On holds its previous value
```

**Output**

With a setpoint of 60 °C and a 2 °C band, the heater turns ON at or below 59 °C and OFF at or above 61 °C. The temperature cycles between roughly these limits (actual overshoot depends on process thermal lag and heater power).

#### 2. Proportional (P) Control

The output is proportional to the error:

$$u(t)=K_p\,e(t)+u_0$$

where $K_p$ is the proportional gain and $u_0$ is a bias (output at zero error).

- Higher $K_p$ gives a faster response but more overshoot and risk of oscillation.
- A pure P controller usually leaves a **steady-state offset**, a persistent error that does not vanish, because a nonzero error is needed to produce a nonzero output.

Many industrial controllers express gain as **Proportional Band (PB)**:

$$PB(\%)=\frac{100}{K_p}$$

when $K_p$ is dimensionless (output span and input span in percent).

#### 3. Proportional-Integral (PI) Control

The integral term accumulates error over time and eliminates steady-state offset:

$$u(t)=K_p\left[e(t)+\frac{1}{T_i}\int_0^t e(\tau)\,d\tau\right]$$

where $T_i$ is the integral time (reset time). PI is the most common algorithm in industry for flow, pressure, and level loops.

#### 4. Proportional-Integral-Derivative (PID) Control

The derivative term responds to the rate of change of error and adds damping:

$$u(t)=K_p\left[e(t)+\frac{1}{T_i}\int_0^t e(\tau)\,d\tau+T_d\frac{de(t)}{dt}\right]$$

where $T_d$ is the derivative time. In the equivalent parallel form:

$$u(t)=K_pe(t)+K_i\int_0^t e(\tau)\,d\tau+K_d\frac{de(t)}{dt},\quad K_i=\frac{K_p}{T_i},\;K_d=K_pT_d$$

A PLC implements this in discrete time with sample period $T_s$:

$$u[k]=K_p\,e[k]+K_i\,T_s\sum_{j=0}^{k}e[j]+\frac{K_d}{T_s}\left(e[k]-e[k-1]\right)$$

**Practical PID features found in PLC implementations** (names and availability vary by vendor):

| Feature | Purpose |
| --- | --- |
| Anti-windup | Stops the integral term from growing while the output is saturated |
| Derivative filter | Limits amplification of measurement noise |
| Derivative on PV (not on error) | Prevents output spikes on setpoint changes |
| Setpoint ramping | Limits the rate of setpoint change |
| Bumpless transfer | Avoids output jumps when switching between manual and auto |
| Output clamping | Restricts output to valid actuator range |
| Auto-tuning | Estimates gains from a process test |

#### 5. Advanced Closed-Loop Structures

| Structure | Idea | Typical Use |
| --- | --- | --- |
| Cascade control | An outer loop sets the setpoint of a faster inner loop | Temperature controlling a coolant flow loop |
| Feedforward | Measures the disturbance and acts before it affects the output | Compensating for known load changes |
| Ratio control | Maintains a fixed ratio between two flows | Blending, combustion air-to-fuel |
| Split-range control | One controller output drives two actuators over different ranges | Heating and cooling with one loop |
| Override / selector control | Selects among competing controllers for protection | Preventing high pressure or low level |
| Model Predictive Control (MPC) | Optimizes future moves using a process model | Multivariable processes (often run above the PLC layer) |

---

### Closed-Loop Behavior and Performance Metrics

A step change in setpoint produces a characteristic response:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="100%" font-family="sans-serif" font-size="13" role="img">
<title>Step Response Characteristics (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Step Response Characteristics (svg_diagram)</text>
<line x1="70" y1="310" x2="660" y2="310" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="310" x2="70" y2="50" stroke="currentColor" stroke-width="2" />
<text x="665" y="314" fill="currentColor" font-size="12">Time</text>
<text x="40" y="45" fill="currentColor" font-size="12">PV</text>
<line x1="70" y1="130" x2="640" y2="130" stroke="currentColor" stroke-width="1" stroke-dasharray="6,4" />
<text x="645" y="134" fill="currentColor" font-size="11">Setpoint</text>
<line x1="70" y1="112" x2="640" y2="112" stroke="currentColor" stroke-width="1" stroke-dasharray="2,3" />
<line x1="70" y1="148" x2="640" y2="148" stroke="currentColor" stroke-width="1" stroke-dasharray="2,3" />
<text x="645" y="152" fill="currentColor" font-size="11">±2% band</text>
<path d="M70,310 C120,300 150,200 190,120 C215,70 240,70 265,100 C290,140 310,150 335,135 C355,122 375,122 395,130 C420,134 450,130 600,130" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="190" y1="305" x2="190" y2="125" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="190" y="325" text-anchor="middle" fill="currentColor" font-size="11">Rise time</text>
<line x1="235" y1="68" x2="235" y2="130" stroke="currentColor" stroke-width="2" />
<text x="245" y="95" fill="currentColor" font-size="11">Overshoot</text>
<line x1="395" y1="305" x2="395" y2="135" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<text x="395" y="325" text-anchor="middle" fill="currentColor" font-size="11">Settling time</text>
</svg>

| Metric | Definition |
| --- | --- |
| Rise time | Time to go from 10% to 90% (conventions vary) of the final value |
| Overshoot | Amount the PV exceeds the setpoint, usually expressed as a percentage of the step size |
| Settling time | Time until the PV stays within a tolerance band (commonly ±2% or ±5%) of the setpoint |
| Steady-state error | Remaining error after transients die out |
| Peak time | Time to reach the first maximum |
| Disturbance rejection | How much and how quickly a disturbance effect is removed |
| Integral error indices (IAE, ISE, ITAE) | Cumulative error measures used to compare tunings |

Percentage overshoot:

$$\%OS=\frac{y_{peak}-y_{final}}{y_{final}-y_{initial}}\times 100$$



---

### Stability in Closed-Loop Systems

Feedback can make a system oscillate, particularly when the loop has a high gain combined with process delay. A loop is **stable** if its output remains bounded for bounded inputs. For linear systems, stability requires that all roots of the characteristic equation lie in the left half of the $s$-plane:

$$1+G_c(s)\,G_p(s)\,H(s)=0$$

**Practical instability sources in PLC loops**

- Excessive proportional gain
- Long **dead time** (transport delay) in the process, such as a long pipe between a valve and a sensor
- Slow scan time or sample rate relative to process dynamics
- Valve stiction or backlash (can create limit cycles)
- Measurement noise amplified by derivative action
- Integral windup after actuator saturation

A common sampling guideline is to choose the sample period much shorter than the dominant process time constant (often a factor of 10 or more) [Inference: rule of thumb; appropriate sampling depends on the loop and controller]. For example, a process with a 60-second time constant is usually sampled in the range of 1 to 5 seconds or faster.

---

### Tuning Closed-Loop Controllers

#### Process Model: First-Order Plus Dead Time (FOPDT)

Many industrial processes are approximated by:

$$G_p(s)=\frac{K\,e^{-\theta s}}{\tau s+1}$$

where $K$ is the process gain, $\tau$ is the time constant, and $\theta$ is the dead time.

#### Ziegler-Nichols Open-Loop (Reaction Curve) Tuning

From a step test on the process, the model parameters $K$, $\tau$, and $\theta$ are estimated, and initial gains are set as:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $\frac{\tau}{K\theta}$ |  |  |
| PI | $\frac{0.9\,\tau}{K\theta}$ | $3.33\,\theta$ |  |
| PID | $\frac{1.2\,\tau}{K\theta}$ | $2\,\theta$ | $0.5\,\theta$ |

These settings are a starting point and typically produce aggressive responses with noticeable overshoot. Manual refinement is usually needed.

#### Ziegler-Nichols Closed-Loop (Ultimate Gain) Method

With only proportional action, the gain is increased until the loop sustains a steady oscillation. This gives the ultimate gain $K_u$ and the ultimate period $P_u$:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5\,K_u$ |  |  |
| PI | $0.45\,K_u$ | $P_u/1.2$ |  |
| PID | $0.6\,K_u$ | $P_u/2$ | $P_u/8$ |

**Caution**: this method drives the process to sustained oscillation, which is unacceptable for many real processes. Use only where safe and permitted.

#### General Manual Tuning Guidance

| Parameter Increased | Rise Time | Overshoot | Settling Time | Steady-State Error |
| --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases (not eliminated) |
| $K_i$ | Decreases | Increases | Increases | Eliminated |
| $K_d$ | Small change | Decreases | Decreases | No effect (in theory) |

Behavior varies with the process and controller structure.

---

### Worked Example: Tank Level Control

#### Scenario

A water tank is filled by a variable-speed pump and drained by a downstream user whose demand changes unpredictably. The goal is to hold the level at 5.0 m.

#### Open-Loop Approach

The pump speed is set to a fixed value chosen to match the expected average outflow.

- If the outflow increases, the level falls with no correction.
- If the outflow decreases, the tank overflows.
- Operators must constantly adjust the pump speed manually.

#### Closed-Loop Approach

A level transmitter (4–20 mA) measures the level. The PLC compares it to the setpoint and adjusts the pump VFD speed reference through an analog output.

**Scaling the analog input**

$$Level_m=0+\frac{I-4}{16}\times(10-0)$$

At $I=10$ mA:

$$Level_m=\frac{10-4}{16}\times10=3.75\ \text{m}$$

The error is $e=5.0-3.75=1.25$ m, so the controller increases pump speed.

**Structured Text implementation of a simple discrete PI controller**

```pascal
FUNCTION_BLOCK FB_PI_Level
VAR_INPUT
    SP        : REAL;           // Setpoint, m
    PV        : REAL;           // Process variable, m
    Kp        : REAL := 20.0;   // Proportional gain (% output per m)
    Ti        : REAL := 60.0;   // Integral time, seconds
    Ts        : REAL := 0.5;    // Sample period, seconds (task interval)
    OutMin    : REAL := 0.0;    // Output low limit, %
    OutMax    : REAL := 100.0;  // Output high limit, %
    AutoMode  : BOOL;           // TRUE = automatic, FALSE = manual
    ManualOut : REAL;           // Output used in manual mode, %
END_VAR
VAR_OUTPUT
    CV        : REAL;           // Controller output, %
END_VAR
VAR
    Err       : REAL;
    IntTerm   : REAL;           // Integral accumulator, % output
    Unsat     : REAL;
END_VAR

Err := SP - PV;

IF NOT AutoMode THEN
    // Manual mode with bumpless transfer: preset integral so output matches
    CV := ManualOut;
    IntTerm := ManualOut - Kp * Err;
ELSE
    // Candidate integral update
    IntTerm := IntTerm + (Kp * Ts / Ti) * Err;
    Unsat := Kp * Err + IntTerm;

    // Output clamping with simple anti-windup (back-calculation by clamping the integral)
    IF Unsat > OutMax THEN
        CV := OutMax;
        IntTerm := OutMax - Kp * Err;
    ELSIF Unsat < OutMin THEN
        CV := OutMin;
        IntTerm := OutMin - Kp * Err;
    ELSE
        CV := Unsat;
    END_IF;
END_IF;
```

This function block must be called at a fixed interval equal to `Ts` (for example from a 500 ms periodic task). If called at an irregular rate, the integral action will be incorrect. Many PLC platforms provide a ready-made PID instruction with additional features, and its parameter names and behavior vary by vendor.

**Output**

| Time (s) | Level (m) | Error (m) | Pump Speed Command (%) | Comment |
| --- | --- | --- | --- | --- |
| 0 | 3.75 | +1.25 | High | Large positive error drives output up |
| 30 | 4.60 | +0.40 | Moderate | Error shrinking |
| 60 | 5.10 | −0.10 | Slightly reduced | Small overshoot |
| 120 | 5.00 | ~0.00 | Stable | Integral term holds the required pump speed |
| 130 | 4.80 | +0.20 | Increases | Outflow disturbance raises demand; loop recovers |

The values in this table are illustrative [Inference: the exact trajectory depends on tank area, pump capacity, outflow, and tuning].

---

### Closed-Loop Control in Discrete (Sequential) Systems

Feedback is not limited to analog loops. Discrete machines also use feedback, often called **confirmation** or **verification** signals.

| Open-Loop Discrete Step | Closed-Loop Discrete Step |
| --- | --- |
| Energize a solenoid for 2 seconds to extend a cylinder | Energize the solenoid until the end-of-travel sensor confirms extension |
| Run a motor for 5 seconds and assume the gate opened | Run the motor until the limit switch detects the open position |
| Assume a part was clamped after a delay | Proceed only after a clamp-pressure switch confirms the clamp |

```pascal
// Closed-loop discrete step: extend cylinder until sensor confirms, with timeout fault
Extend_Valve := StepActive AND NOT Cyl_Extended;

TimeoutTimer(IN := StepActive AND NOT Cyl_Extended, PT := T#3s);
IF TimeoutTimer.Q THEN
    Fault_CylTimeout := TRUE;   // Feedback never arrived: raise an alarm
END_IF;

IF Cyl_Extended THEN
    StepDone := TRUE;           // Feedback received: advance sequence
END_IF;
```

A **watchdog (timeout) timer** is a standard practice in closed-loop discrete logic: if the expected feedback does not arrive in time, the PLC declares a fault instead of waiting forever or continuing blindly.

---

### Selecting Between Open Loop and Closed Loop

```mermaid
flowchart TD
    A["Define the control objective"] --> B{"Is the result critical or safety-related?"}
    B -- Yes --> C["Use closed loop with feedback and fault detection"]
    B -- No --> D{"Do disturbances or process variation affect the result?"}
    D -- Yes --> C
    D -- No --> E{"Is the process repeatable and well characterized?"}
    E -- Yes --> F["Open loop may be acceptable"]
    E -- No --> C
    F --> G{"Is cost or simplicity the priority?"}
    G -- Yes --> H["Choose open loop"]
    G -- No --> C
```

**Selection criteria**

| Question | Favors Open Loop | Favors Closed Loop |
| --- | --- | --- |
| Is precision required? | Low precision acceptable | High precision required |
| Are disturbances significant? | Rare or negligible | Frequent or large |
| Is the process model well known and stable? | Yes | No, or it drifts |
| Is a sensor practical and affordable? | No | Yes |
| What are the consequences of error? | Minor | Costly or hazardous |
| Is detecting failure important? | Not needed | Needed (e.g., alarm on no response) |

**Hybrid approach**: Many real systems combine both. A packaging line may use open-loop timed sequences for simple motions while using closed-loop speed control for the main drive, and closed-loop temperature control for sealing heaters.

---

### Practical PLC Implementation Considerations

#### Analog I/O Handling

- Scale raw module counts into engineering units before using them in control logic.
- Apply **filtering** (for example, a first-order low-pass filter) to noisy signals:

$$y_f[k]=y_f[k-1]+\alpha\left(y[k]-y_f[k-1]\right),\quad \alpha=\frac{T_s}{T_f+T_s}$$

where $T_f$ is the filter time constant.

- Check for **out-of-range** values (for example, below 3.8 mA on a 4–20 mA input) and treat them as sensor faults.

#### Scan Time and Execution Rate

PID and other loop calculations assume a consistent sample period. In a PLC, this is best achieved with a **periodic (cyclic) task** with a fixed interval, instead of relying on the variable-length main scan. Behavior and task configuration vary by platform.

#### Mode Management

| Mode | Description |
| --- | --- |
| Manual | Operator sets the output directly (effectively open loop) |
| Automatic | Controller computes the output from the error (closed loop) |
| Cascade / Remote | Setpoint supplied by another controller |
| Tracking / Initialization | Output follows a reference to enable smooth transfer |

Switching between manual and automatic should be **bumpless**, meaning the output does not jump at the moment of transfer.

#### Fault Handling

A feedback loop depends on its sensor. If the sensor fails, the controller may drive the actuator to an extreme. Good practice includes:

1. Detecting sensor failure (out-of-range, frozen, or implausible values).
2. Switching the loop to a safe manual output or shutting the process down.
3. Alarming the operator.
4. Defining a safe actuator state on loss of signal (fail-open, fail-closed, or hold last).

---

### Common Pitfalls

1. **Using open loop where disturbances exist**: timed filling or heating drifts with supply pressure, ambient conditions, or load.
2. **Pure ON/OFF without hysteresis**: causes relay chatter and premature contactor wear.
3. **Integral windup**: the integral term grows during saturation, then causes large overshoot when the error reverses.
4. **Wrong control direction**: a loop with the wrong action (direct versus reverse) drives the PV away from the setpoint, producing runaway behavior.
5. **Ignoring dead time**: aggressive gains on a process with long delay lead to oscillation.
6. **Irregular PID execution interval**: the integral and derivative terms are computed incorrectly if the call rate varies.
7. **Poor sensor placement or filtering**: delays or noise degrade the loop regardless of tuning.
8. **No feedback validation**: a closed loop with an undetected failed sensor can be more dangerous than a simple open-loop design.
9. **Tuning on a nonlinear process at one operating point**: gains that work at one load may be unstable at another.
10. **Treating safety functions as ordinary closed-loop control**: safety functions require separate, validated safety-rated design.

---

### Quick Reference: Direct vs. Reverse Action

| Action | Behavior | Example |
| --- | --- | --- |
| Reverse acting | Output **decreases** as PV **increases** | Heating: when temperature rises above setpoint, reduce heater power |
| Direct acting | Output **increases** as PV **increases** | Cooling: when temperature rises, increase cooling valve opening |

Selecting the wrong action is a frequent commissioning error. Always confirm the sign of the process response before enabling automatic mode.

---

**Key Points**

- **Open-loop control** sends commands without measuring the result. It is simple and inexpensive, but it cannot correct for disturbances, drift, or errors.
- **Closed-loop control** measures the output, computes the error $e(t)=r(t)-y(t)$, and adjusts the controller output to reduce it, giving accuracy and disturbance rejection.
- Closed-loop algorithms range from **ON/OFF with hysteresis** to **P, PI, and PID**, and further to cascade, feedforward, ratio, and predictive strategies.
- The **integral** term removes steady-state offset, the **proportional** term sets the speed of response, and the **derivative** term adds damping.
- Feedback introduces the risk of **instability**, which is managed through tuning, appropriate sample times, filtering, and anti-windup.
- Discrete sequences also use feedback through **confirmation sensors and timeout alarms**.
- Real systems frequently **mix** open-loop and closed-loop elements, and every feedback loop should include sensor fault detection and a defined safe response.

**Conclusion**

Open-loop and closed-loop control form the conceptual foundation for every PLC program. Open-loop control is appropriate when the process is predictable and consequences of error are small, while closed-loop control is necessary whenever accuracy, disturbance rejection, or verification of the actual result is required. Recognizing which architecture a task needs, and designing the associated sensing, scaling, tuning, and fault handling, is a core skill of PLC engineering. Specific instruction names, tuning ranges, and execution behaviors vary by PLC vendor and application, so manufacturer documentation should always be consulted.

**Related Topics**

- PID instruction blocks and parameter configuration in specific PLC platforms
- PID tuning methods (Ziegler-Nichols, Cohen-Coon, lambda tuning, auto-tune)
- Analog input and output scaling, filtering, and signal conditioning
- Cascade, feedforward, ratio, and split-range control strategies
- Control valve and VFD characteristics (actuator linearity, stiction, deadband)
- Discrete sequencing with feedback confirmation and fault timeouts
- Process dynamics: time constants, dead time, and system identification
- Periodic tasks, scan time, and sampling considerations
- HMI faceplates for loop control (manual/auto modes, setpoint, trend)
- Loop performance monitoring and troubleshooting