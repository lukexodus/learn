## Cascade Control

### Overview

Cascade control is a multi-loop feedback strategy in which two controllers are nested. The output of the outer (primary, master) controller becomes the setpoint of the inner (secondary, slave) controller, and only the inner controller drives the final control element (valve, drive, heater, damper).

The strategy relies on a measurable intermediate variable. This variable responds quickly to the manipulated variable and is affected early by disturbances. The inner loop uses it to correct those disturbances before they reach the slow primary process variable.

Basic terms used throughout:

- **PID controller**: a feedback controller combining proportional, integral, and derivative action.
- **Integral windup**: accumulation of the integral term while the output is saturated, causing large overshoot afterward.
- **Bumpless transfer**: switching modes without a sudden change in controller output.
- **FOPDT model**: a first-order-plus-dead-time process approximation with gain $k$, time constant $\tau$, and dead time $\theta$.

**Key Points**

- Cascade control uses two measurements (primary PV and secondary PV) but only one final control element.
- The secondary loop must be substantially faster than the primary loop.
- The main benefits are faster rejection of disturbances that enter the inner loop and linearization of actuator or supply nonlinearities.
- In a PLC, most of the difficulty lies in execution order, scan timing, mode transitions, and anti-windup coordination, not in the PID arithmetic.

### When Cascade Control Is Justified

A single-loop controller must wait for a disturbance to show up in the primary PV before it reacts. If the primary process has a long dead time or large lag, that wait is long. Cascade control adds an inner loop that senses the disturbance's effect early.

| Condition | Single loop | Cascade |
| --- | --- | --- |
| Disturbance enters before the slow process lag | Corrected only after it reaches the primary PV | Corrected by the inner loop within seconds |
| Valve or actuator nonlinearity (stiction, installed characteristic) | Directly degrades the primary loop | Largely absorbed by the inner loop |
| Supply pressure or utility variation | Appears as a primary PV upset | Rejected by the inner loop |
| Intermediate variable not measurable | Preferred (cascade not possible) | Not applicable |
| Secondary loop slower than or comparable to the primary | Preferred | Gives no benefit and may destabilize |

Prerequisites for a cascade design:

1. A measurable secondary variable exists between the manipulated variable and the primary variable.
2. The secondary variable responds to the manipulated variable and to the main disturbances.
3. The secondary loop is at least about 3 to 5 times faster than the primary loop, and ideally more.
4. The secondary measurement has acceptable noise and reliability.
5. The secondary variable is within the actuator's capability. Its setpoint range can be bounded safely.

### Architecture

#### Signal Flow

```mermaid
flowchart LR
    SP1["Primary Setpoint r1"] --> E1(("+/-"))
    E1 -->|"e1"| C1["Primary Controller Gc1 (PI or PID)"]
    C1 -->|"r2 = secondary setpoint"| E2(("+/-"))
    E2 -->|"e2"| C2["Secondary Controller Gc2 (P or PI)"]
    C2 -->|"u"| P2["Secondary Process Gp2"]
    P2 --> S3(("+"))
    D2["Disturbance d2"] --> S3
    S3 -->|"y2"| P1["Primary Process Gp1"]
    P1 -->|"y1"| OUT["Primary PV"]
    S3 -.->|"y2 feedback"| E2
    OUT -.->|"y1 feedback"| E1
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" width="1000" height="330" font-family="sans-serif" font-size="13">
<text x="500" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cascade Control Block Diagram (svg_diagram)</text>
<rect x="280" y="80" width="460" height="145" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<text x="290" y="96" fill="currentColor" font-style="italic">Secondary (inner) loop</text>
<line x1="20" y1="130" x2="75" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="22" y="120" fill="currentColor">r1 (SP)</text>
<circle cx="90" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="70" y="150" fill="currentColor">+</text>
<text x="97" y="162" fill="currentColor">-</text>
<line x1="104" y1="130" x2="138" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="110" y="120" fill="currentColor">e1</text>
<rect x="140" y="105" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="195" y="126" text-anchor="middle" fill="currentColor">Primary</text>
<text x="195" y="143" text-anchor="middle" fill="currentColor">Controller Gc1</text>
<line x1="250" y1="130" x2="285" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="258" y="120" fill="currentColor">r2</text>
<circle cx="300" cy="130" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="280" y="150" fill="currentColor">+</text>
<text x="307" y="162" fill="currentColor">-</text>
<line x1="314" y1="130" x2="348" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="320" y="120" fill="currentColor">e2</text>
<rect x="350" y="105" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="405" y="126" text-anchor="middle" fill="currentColor">Secondary</text>
<text x="405" y="143" text-anchor="middle" fill="currentColor">Controller Gc2</text>
<line x1="460" y1="130" x2="508" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="480" y="120" fill="currentColor">u</text>
<rect x="510" y="105" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="565" y="126" text-anchor="middle" fill="currentColor">Secondary</text>
<text x="565" y="143" text-anchor="middle" fill="currentColor">Process Gp2</text>
<line x1="620" y1="130" x2="656" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="670" cy="130" r="12" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="670" y1="46" x2="670" y2="116" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="670" y="40" text-anchor="middle" fill="currentColor">Disturbance d2</text>
<line x1="682" y1="130" x2="768" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="725" cy="130" r="3" fill="currentColor" />
<text x="695" y="120" fill="currentColor">y2</text>
<rect x="770" y="105" width="110" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="825" y="126" text-anchor="middle" fill="currentColor">Primary</text>
<text x="825" y="143" text-anchor="middle" fill="currentColor">Process Gp1</text>
<line x1="880" y1="130" x2="980" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<circle cx="925" cy="130" r="3" fill="currentColor" />
<text x="930" y="120" fill="currentColor">y1 (PV)</text>
<path d="M725,133 V215 H300 V147" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="512" y="208" text-anchor="middle" fill="currentColor">y2 feedback (inner loop)</text>
<path d="M925,133 V285 H90 V147" fill="none" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="508" y="278" text-anchor="middle" fill="currentColor">y1 feedback (outer loop)</text>
</svg>

#### Roles of the Two Controllers

| Attribute | Primary (outer, master) | Secondary (inner, slave) |
| --- | --- | --- |
| Controlled variable | Quality variable (temperature, level, composition) | Fast intermediate variable (flow, pressure, jacket temperature) |
| Output | Setpoint for the secondary controller (in secondary engineering units) | Final control element command (typically 0 to 100 %) |
| Typical algorithm | PI or PID | P or PI (rarely D) |
| Typical scan period | Slower (for example 0.5 to 5 s) | Faster (for example 20 to 200 ms) |
| Typical setpoint source | Operator or higher-level logic | Primary output (Cascade mode) or operator (Local mode) |

### Mathematical Analysis

Let $G_{p2}$ be the transfer function from the controller output $u$ to the secondary variable $y_2$, and $G_{p1}$ the transfer function from $y_2$ to the primary variable $y_1$. A disturbance $d_2$ enters through $G_{d2}$ at the secondary variable.

The inner loop's closed-loop response to its own setpoint is:

$$\frac{Y_2(s)}{R_2(s)} = \frac{G_{c2}(s)\,G_{p2}(s)}{1 + G_{c2}(s)\,G_{p2}(s)}$$

The outer controller therefore sees an effective process that includes the closed inner loop:

$$G_{eff}(s) = G_{p1}(s)\,\frac{G_{c2}(s)\,G_{p2}(s)}{1 + G_{c2}(s)\,G_{p2}(s)}$$

If the inner controller has integral action, the inner loop has unity steady-state gain. $G_{eff}$ then reduces to $G_{p1}$ at low frequency, with a small added lag.

The disturbance transfer function with cascade control is:

$$\frac{Y_1(s)}{D_2(s)} = \frac{G_{p1}\,G_{d2}}{1 + G_{c2}G_{p2} + G_{c1}G_{c2}G_{p1}G_{p2}}$$

For a single-loop controller $G_{c1}$ acting directly on the valve, the same disturbance gives:

$$\frac{Y_1(s)}{D_2(s)} = \frac{G_{p1}\,G_{d2}}{1 + G_{c1}G_{p1}G_{p2}}$$

Cascade control adds the term $G_{c2}G_{p2}$ to the denominator. Where the inner loop gain is large (at frequencies below the inner loop bandwidth), $|G_{c2}G_{p2}| \gg 1$ and the disturbance effect on $y_1$ is attenuated by roughly that factor.

For a first-order inner process with a PI controller, the closed inner loop has an approximate time constant $\tau_{cl,2}$. A common design target is:

$$\tau_{cl,2} \le \frac{\tau_{cl,1}}{3 \text{ to } 5}$$

where $\tau_{cl,1}$ is the desired closed-loop time constant of the outer loop. If this ratio is violated, the loops interact. The outer controller then sees the inner loop's dynamics as significant additional lag, and oscillation becomes likely.

**Key Points**

- The inner loop effectively replaces the actuator and its nonlinearities with a fast, near-unity-gain element from the outer controller's point of view.
- Disturbances at the secondary variable are attenuated by about the inner loop's disturbance sensitivity $1/(1+G_{c2}G_{p2})$.
- Disturbances that enter after the secondary variable (directly on the primary process) gain no benefit from cascade control. Use feedforward if they are measurable.

### Typical Applications

| Application | Primary PV | Secondary PV | Manipulated variable | Disturbances rejected by inner loop |
| --- | --- | --- | --- | --- |
| Steam-heated heat exchanger | Outlet temperature | Steam flow (or steam pressure) | Steam valve position | Steam header pressure changes, valve nonlinearity |
| Jacketed reactor | Reactor temperature | Jacket temperature | Coolant or heating valve | Coolant inlet temperature, supply pressure |
| Fired heater or furnace | Process outlet temperature | Fuel flow or fuel gas pressure | Fuel valve | Fuel header pressure, heating value variation |
| Tank level with variable outflow | Tank level | Inlet flow | Inlet valve or pump speed | Upstream pressure variations |
| Boiler drum level | Drum level | Feedwater flow | Feedwater valve | Feedwater supply pressure variation |
| Motion control (drives) | Position | Speed (and current innermost) | Motor voltage or torque command | Load torque, supply voltage variation |
| Compressor or pump discharge control | Discharge pressure | Speed or flow | Drive speed reference | Suction condition variations |

### Operating Modes and Transitions

A cascade structure in a PLC must support at least three operating modes:

| Mode | Secondary setpoint source | Secondary output source | Primary controller state |
| --- | --- | --- | --- |
| Manual (MAN) | Not used | Operator | Tracking |
| Auto / Local (LOC) | Operator local setpoint | Secondary PID | Tracking the secondary setpoint |
| Cascade (CAS) | Primary controller output | Secondary PID | Active |

```mermaid
stateDiagram-v2
    [*] --> Manual
    Manual --> Local : Operator selects AUTO
    Local --> Cascade : Operator selects CAS and all interlocks healthy
    Cascade --> Local : Operator selects LOC or primary PV bad
    Cascade --> Manual : Secondary PV bad or operator selects MAN
    Local --> Manual : Operator selects MAN or secondary PV bad
```

Rules for clean mode handling:

1. **Primary tracks when not in Cascade.** While the secondary runs from a local setpoint or in manual, the primary output is forced to equal the secondary's current setpoint (Local mode) or measured PV (Manual mode). When Cascade is engaged, the secondary setpoint does not jump.
2. **The secondary tracks when in Manual.** Its integral term is re-balanced so that switching to Auto causes no step in the valve command.
3. **Cascade engages only when both loops are healthy.** Both measurements must be valid, with no sensor fault flags, and the secondary must not be in manual.
4. **Failures drop to the next-lower mode.** For example, a bad primary PV forces Local, and a bad secondary PV forces Manual with a defined fail-safe output.

### Anti-Windup and Saturation Coordination

Cascade strategies have two windup problems:

1. **Secondary output saturation.** If the valve is fully open or closed, the secondary cannot meet its setpoint. The primary controller keeps integrating and winds up, because it sees no PV response.
2. **Secondary setpoint limits.** If the primary demands a setpoint beyond the secondary's allowed range, the primary output is clamped. The primary integral term must be corrected in the same way.

Standard countermeasures:

- **Back-calculation** in each controller: the integral term is adjusted by $\frac{T_s}{T_t}(u_{sat} - u_{unsat})$, where $T_t$ is the tracking time constant (often chosen equal to or smaller than $T_i$).
- **Integrator hold** in the primary controller while the secondary output is saturated (a flag passed from the secondary to the primary).
- **External reset feedback**, where the primary integral is fed back from the secondary's actual setpoint rather than from its own output.

Where the secondary is saturated and the primary error would drive the valve further into saturation, holding the primary integral is correct. If the primary error would pull the valve back out of saturation, the primary integral should be allowed to move. A basic hold flag ignores this distinction and is slightly conservative [Inference: the practical effect on recovery time depends on the process and tuning].

### Tuning Procedure

#### Sequence

1. **Establish the secondary loop's process model.** With the primary in tracking (not in Cascade), apply a step to the secondary controller output in manual and record $y_2$. Fit an FOPDT model with gain $k_2$, time constant $\tau_2$, dead time $\theta_2$.
2. **Tune the secondary controller first.** Use a fast but well-damped response (PI is typical, and P-only is sometimes sufficient if a small steady-state offset is acceptable). Place the secondary in Auto (Local setpoint) and verify setpoint step response and disturbance behavior.
3. **Identify the effective outer process.** With the secondary tuned and in Auto, apply a step to the secondary setpoint and record the primary PV response. Fit an FOPDT model with $k_1$, $\tau_1$, $\theta_1$. The inner loop's dynamics are already included.
4. **Tune the primary controller.** Use PI or PID on the identified model. The primary gain is expressed in secondary engineering units per primary engineering unit.
5. **Close the cascade.** Engage Cascade mode and test setpoint changes and disturbances. Fine-tune if oscillation or sluggishness appears.

Tuning the primary first, with the secondary open or untuned, produces parameters that are invalid once the inner loop is closed, because the inner loop changes the effective process dynamics.

#### SIMC Tuning Rules

The SIMC (Simple Internal Model Control) rules for an FOPDT process with a PI controller are:

$$K_c = \frac{1}{k}\,\frac{\tau}{\tau_c + \theta}, \qquad T_i = \min\left(\tau,\; 4(\tau_c + \theta)\right)$$

where $\tau_c$ is the desired closed-loop time constant. Choosing $\tau_c = \theta$ gives a fast but still reasonably robust response. A larger $\tau_c$ gives a smoother, more robust response.

#### Algorithm Selection

| Loop | Recommended action | Reason |
| --- | --- | --- |
| Secondary (flow) | PI | Fast process, noisy signal, no need for D |
| Secondary (pressure, temperature with small lag) | PI, occasionally PID | Derivative only when the inner process has a significant lag and low noise |
| Primary (temperature) | PI or PID | Slower process with lag and dead time; derivative may help but amplifies noise |
| Primary (level) | P or PI | Integrating process; avoid excessive integral action |

### PLC Implementation

#### Execution Order and Scan Timing

A PLC executes logic cyclically. For cascade control, the order and timing of the two loops matter.

- **Execute the primary before the secondary** in each scan where both run. Otherwise the secondary uses the previous cycle's setpoint, adding one cycle of delay to the outer path.
- **Run the secondary at a faster, fixed period** than the primary. Use a cyclic (periodic) task or interrupt for deterministic sampling. Do not rely on the free-running main scan time, which may vary.
- **Keep the sample time $T_s$ configured in the PID block equal to the true call period.** A mismatch changes the effective integral and derivative times.
- **Use a divider counter** (for example, run the primary every tenth call of the secondary task) or place each loop in its own task with an appropriate priority. The inner loop should have the higher priority.
- **Pass the primary output to the secondary only on primary updates,** and keep the value unchanged between updates.

A rule of thumb is that the sample period should be at most about one-tenth of the dead time or of the closed-loop time constant, whichever is smaller. The inner loop usually dictates the fastest task.

#### Engineering Units and Scaling

The primary output is a setpoint, not a valve command. Two common approaches:

- **Engineering units:** the primary output limits equal the secondary setpoint limits (for example 0 to 500 kg/h). Primary gain has units of kg/h per °C.
- **Normalized percent:** the primary output spans 0 to 100 %, and a scaling block maps it to the secondary range:

$$SP_2 = SP_{2,min} + \frac{Out_1}{100}\,\left(SP_{2,max} - SP_{2,min}\right)$$

Use consistent scaling when tracking: if the primary tracks the secondary setpoint, the tracking value must be converted to the primary's output units.

#### Vendor-Neutral Structured Text Implementation

The following IEC 61131-3 Structured Text function block implements a PID with output clamping, back-calculation anti-windup, a tracking input for bumpless transfer, and an integrator hold input. Adjust data types and instruction names (such as `LIMIT` and `SEL`) to your PLC platform.

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    PV             : REAL;              // Process variable (engineering units)
    SP             : REAL;              // Setpoint (engineering units)
    Kp             : REAL := 1.0;       // Proportional gain (output units per PV unit)
    Ti             : REAL := 60.0;      // Integral time [s]; <= 0 disables integral action
    Td             : REAL := 0.0;       // Derivative time [s]; <= 0 disables derivative action
    N              : REAL := 10.0;      // Derivative filter ratio (Tf = Td / N)
    Ts             : REAL := 0.1;       // Execution period [s]; must equal the real call period
    OutMin         : REAL := 0.0;
    OutMax         : REAL := 100.0;
    ReverseActing  : BOOL := TRUE;      // TRUE: output rises when PV falls below SP
    TrackEnable    : BOOL := FALSE;     // TRUE: output follows TrackValue (manual or not cascaded)
    TrackValue     : REAL := 0.0;
    HoldIntegrator : BOOL := FALSE;     // TRUE: freeze integral accumulation (downstream saturated)
END_VAR
VAR_OUTPUT
    Out            : REAL;
    AtLimit        : BOOL;              // Unclamped output exceeded OutMin/OutMax
END_VAR
VAR
    Err, Pterm, Iterm, Dterm, Unsat, Tf, Sgn : REAL;
    PVprev    : REAL;
    FirstCall : BOOL := TRUE;
END_VAR

IF Ts <= 0.0 THEN
    RETURN;
END_IF;

IF FirstCall THEN
    PVprev    := PV;
    Iterm     := 0.0;
    Dterm     := 0.0;
    Out       := LIMIT(OutMin, TrackValue, OutMax);
    FirstCall := FALSE;
END_IF;

// Control direction
IF ReverseActing THEN
    Err := SP - PV;
    Sgn := 1.0;
ELSE
    Err := PV - SP;
    Sgn := -1.0;
END_IF;

// Proportional term
Pterm := Kp * Err;

// Filtered derivative on measurement (backward Euler)
IF Td > 0.0 AND N > 0.0 THEN
    Tf    := Td / N;
    Dterm := (Tf / (Tf + Ts)) * Dterm
             - Sgn * (Kp * Td / (Tf + Ts)) * (PV - PVprev);
ELSE
    Dterm := 0.0;
END_IF;
PVprev := PV;

// Integral term (frozen while holding or tracking)
IF Ti > 0.0 AND NOT HoldIntegrator AND NOT TrackEnable THEN
    Iterm := Iterm + (Kp * Ts / Ti) * Err;
END_IF;

Unsat   := Pterm + Iterm + Dterm;
AtLimit := (Unsat > OutMax) OR (Unsat < OutMin);

IF TrackEnable THEN
    // Bumpless transfer: force the output and rebalance the integral term
    Out   := LIMIT(OutMin, TrackValue, OutMax);
    Iterm := Out - Pterm - Dterm;
ELSE
    Out := LIMIT(OutMin, Unsat, OutMax);
    // Back-calculation anti-windup (tracking time constant Tt = Ti)
    IF Ti > 0.0 AND NOT HoldIntegrator THEN
        Iterm := Iterm + (Ts / Ti) * (Out - Unsat);
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The cascade program that uses two instances, with mode logic, tracking, and saturation coordination:

```iecst
PROGRAM PRG_CascadeTempFlow            // Called from a 100 ms cyclic task
VAR
    // Process and HMI tags (engineering units)
    TT_PV          : REAL;             // Outlet temperature [degC]  (primary PV)
    FT_PV          : REAL;             // Steam flow [kg/h]          (secondary PV)
    Temp_SP        : REAL := 80.0;     // Operator temperature setpoint
    Flow_SP_Local  : REAL := 200.0;    // Operator local flow setpoint
    Flow_Manual    : REAL := 30.0;     // Manual valve output [%]
    CmdCascade     : BOOL;             // Operator selects CAS
    CmdAuto        : BOOL;             // Operator selects AUTO (otherwise MAN)
    TT_Healthy     : BOOL := TRUE;     // Primary transmitter status
    FT_Healthy     : BOOL := TRUE;     // Secondary transmitter status
    FV_Cmd         : REAL;             // Valve command [%]

    // Controllers
    PID_Temp       : FB_PID;           // Primary
    PID_Flow       : FB_PID;           // Secondary

    // Internal
    SecAuto        : BOOL;
    CascadeActive  : BOOL;
    Flow_SP_Used   : REAL;
    Tick           : INT := 0;
    PrimaryDivider : INT := 10;        // 10 x 100 ms = 1 s primary period
END_VAR

// ---- Mode resolution ----
SecAuto       := CmdAuto AND FT_Healthy;
CascadeActive := CmdCascade AND SecAuto AND TT_Healthy;

// ---- Primary loop (slow rate), executed BEFORE the secondary ----
Tick := Tick + 1;
IF Tick >= PrimaryDivider THEN
    Tick := 0;
    PID_Temp(
        PV             := TT_PV,
        SP             := Temp_SP,
        Kp             := 17.6,        // kg/h per degC (see worked example)
        Ti             := 90.0,        // s
        Td             := 0.0,
        Ts             := 1.0,         // equals the true primary call period
        OutMin         := 0.0,         // lowest allowed flow setpoint
        OutMax         := 500.0,       // highest allowed flow setpoint (protective clamp)
        ReverseActing  := TRUE,        // low temperature -> more steam
        TrackEnable    := NOT CascadeActive,
        TrackValue     := SEL(SecAuto, FT_PV, Flow_SP_Local),
        HoldIntegrator := PID_Flow.AtLimit);
END_IF;

// ---- Secondary loop (fast rate) ----
Flow_SP_Used := SEL(CascadeActive, Flow_SP_Local, PID_Temp.Out);

PID_Flow(
    PV             := FT_PV,
    SP             := Flow_SP_Used,
    Kp             := 0.4,             // % per kg/h
    Ti             := 4.0,             // s
    Td             := 0.0,
    Ts             := 0.1,             // equals the true secondary call period
    OutMin         := 0.0,
    OutMax         := 100.0,
    ReverseActing  := TRUE,            // low flow -> open valve
    TrackEnable    := NOT SecAuto,
    TrackValue     := Flow_Manual,
    HoldIntegrator := FALSE);

FV_Cmd := PID_Flow.Out;
END_PROGRAM
```

Design notes on this implementation:

- `PID_Temp.TrackValue` selects the secondary's local setpoint when the secondary is in Auto, and the measured flow when the secondary is in Manual. Engaging Cascade then produces no step in the flow setpoint.
- `PID_Temp.OutMax` doubles as the protective clamp on the flow setpoint. A safety-relevant limit should also be enforced independently of the PID (for example, in the secondary setpoint path or in a separate interlock), not relied on only through tuning.
- When a transmitter fails, the program forces the corresponding mode change. A defined fail-safe output (hold last, drive to safe position) should be configured for the final control element according to the process hazard analysis.
- Primary controller outputs persist between the slower calls because they are retained in the function block instance.

#### Platform-Specific Notes

Instruction names and parameters differ between vendors and firmware versions. Verify the details against the manual for your exact controller and version.

- **Siemens (S7-1200/1500, TIA Portal):** Use two `PID_Compact` instances in cyclic interrupt OBs, with the inner loop in the faster OB. The outer `Output` (a percent value) is typically scaled to the inner loop's setpoint range with `SCALE_X`. Bumpless tracking can be implemented by switching the outer instance to manual mode with a manual value derived from the inner setpoint. The call period of the cyclic OB must be constant, since `PID_Compact` uses it as the sampling time.
- **Rockwell Automation (Studio 5000 Logix):** The enhanced `PIDE` instruction has built-in cascade support. The secondary `PIDE` is configured as a cascade loop and receives the primary's output as its cascade setpoint. The secondary can feed initialization and windup limit information back to the primary through its initialization and windup output parameters. Typical wiring connects the primary's output to the secondary's cascade setpoint input, and the secondary's windup and initialization outputs to the matching primary inputs. Confirm the parameter names for your firmware.
- **CODESYS-based controllers:** Use the PID function blocks from the utility library, or a custom block such as the one above. Place the loops in separate tasks with the faster task at the higher priority.
- **Other platforms (Mitsubishi, Omron, Beckhoff, and others):** Most provide a PID instruction with manual tracking and output limits. Implement the primary-tracks-secondary logic and the saturation flag in ladder or Structured Text around those instructions.

### Worked Example: Steam-Heated Heat Exchanger

**Example**

A process fluid is heated in a heat exchanger by steam. The goal is to hold the outlet temperature at 80 °C. The steam supply pressure fluctuates, changing the steam flow for a given valve position.

Assumed plant data (illustrative values, not measured data):

| Loop | Process | Gain | Time constant | Dead time |
| --- | --- | --- | --- | --- |
| Secondary | Valve position to steam flow | $k_2 = 5$ kg/h per % | $\tau_2 = 4$ s | $\theta_2 = 1$ s |
| Primary | Steam flow to outlet temperature | $k_1 = 0.15$ °C per kg/h | $\tau_1 = 90$ s | $\theta_1 = 15$ s |

**Step 1: Secondary tuning (SIMC with $\tau_c = \theta_2 = 1$ s):**

$$K_{c2} = \frac{1}{5}\cdot\frac{4}{1 + 1} = 0.4 \ \%/(\text{kg/h}), \qquad T_{i2} = \min\left(4,\; 4(1+1)\right) = 4 \text{ s}$$

The closed inner loop then behaves with an effective time constant of roughly 2 s.

**Step 2: Primary tuning.** The effective outer process has the added inner loop lag. Approximating it as extra dead time gives $\theta_{eff} \approx 15 + 2 = 17$ s. Using SIMC with $\tau_c = \theta_{eff} = 17$ s:

$$K_{c1} = \frac{1}{0.15}\cdot\frac{90}{17 + 17} \approx 17.6 \ \text{(kg/h)/°C}, \qquad T_{i1} = \min\left(90,\; 4(17+17)\right) = 90 \text{ s}$$

**Step 3: Check the speed ratio.** The inner loop's closed-loop time constant is about 2 s, while the outer loop's is on the order of 34 s. The ratio is well above the 3 to 5 guideline.

**Step 4: Choose sample times.** The secondary scans at 100 ms (about 10 samples per inner dead time) and the primary at 1 s (below one-tenth of $\theta_{eff}$).

**Output**

For a step drop in steam header pressure:

- **Single loop (temperature controller directly on the valve):** The flow falls immediately. The temperature controller acts only after the outlet temperature begins to fall, so the temperature excursion is larger and recovery is slower.
- **Cascade:** The flow controller detects the flow drop within a fraction of a second and reopens the valve within a few seconds. The outlet temperature deviates only slightly, and the temperature controller mostly sees a small residual error. In typical installations the peak temperature deviation is several times smaller than with a single loop [Inference: the exact improvement depends on the disturbance size, process dynamics, and tuning].

### Variations and Extensions

- **Cascade with feedforward:** A measurable load disturbance (for example process fluid flow) is fed forward to the primary or secondary setpoint. Cascade handles the unmeasured supply-side disturbances, and feedforward handles the measured load-side disturbances.
- **Three-element drum level control:** The primary is the drum level controller and the secondary is the feedwater flow controller. Steam flow is added as a feedforward signal to the feedwater flow setpoint.
- **Triple cascade:** Some drives and temperature systems use three nested loops. An example is position, then speed, then current, with each inner loop several times faster than the one outside it.
- **Cascade with split-range outputs:** The secondary output drives two actuators (for example heating and cooling valves) through a split-range function.
- **Gain scheduling in the secondary:** When the inner process gain changes strongly with operating point (valve characteristic, pump curves), the secondary gain can be scheduled by setpoint or load.
- **Setpoint rate limiting:** A ramp limiter on the secondary setpoint prevents abrupt reference changes that stress the actuator or cause overshoot.

### Alarms, Interlocks, and Failure Handling

- **Deviation alarms on both loops:** Alarm on $|SP - PV|$ exceeding a limit for a set time, separately for the primary and secondary.
- **Signal quality checks:** Range check, rate-of-change check, and fault flags on both measurements. Cascade requires both to be valid.
- **Secondary saturation alarm:** A persistent secondary output at its limit indicates that the actuator cannot satisfy the primary's demand, and the problem needs operator attention.
- **Independent safety limits:** Process-critical limits (such as maximum fuel or steam flow) should be enforced by safety logic or hardware that does not depend on the PID. Where functional safety applies, follow the applicable standards and the safety system design.
- **Defined failure behavior:** Specify hold-last, safe position, or ramp behavior on loss of signal and document it in the control narrative.
- **HMI faceplates:** Show MAN, LOC, and CAS state clearly, with primary and secondary setpoints, PVs, and outputs, so operators can see which loop is driving the valve.

### Commissioning and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Both loops oscillate at a similar period | Loops too close in speed; inner loop tuned too aggressively or outer too fast | Slow the primary, or speed up the secondary. Verify the speed ratio |
| Outer loop slow or offset | Primary integral action too weak, or primary windup recovery slow | Retune the primary; check tracking and hold logic |
| Jump in valve at CAS engagement | Primary not tracking the secondary setpoint | Verify tracking value and units; check initialization |
| Valve chatter | Noise on the secondary PV with high gain or derivative | Filter the PV, reduce gain, remove derivative |
| Primary integral winds up during valve saturation | No saturation feedback from the secondary | Implement hold or back-calculation |
| Inner loop performs differently than during tuning | Scan period or $T_s$ mismatch | Verify the real task period and the $T_s$ parameter |
| Primary changes its output but the secondary does not respond | Wrong mode, remote setpoint not selected, or scaling error | Check the mode logic and engineering-unit scaling |
| Cascade drops out intermittently | Signal quality flag toggling | Review sensor diagnostics; add debounce to the health flags |

### Common Pitfalls

1. Tuning the primary before the secondary, or with the secondary in manual.
2. Using a secondary loop that is not meaningfully faster than the primary.
3. Mismatching units between the primary output and the secondary setpoint range.
4. Omitting tracking, which gives bumps on mode changes.
5. Letting the primary integrate while the secondary is saturated.
6. Using derivative on a noisy secondary measurement.
7. Executing the secondary before the primary in the same scan, adding an unnecessary one-cycle delay.
8. Relying on the PID clamp as the only protection for a safety-relevant limit.

**Conclusion**

Cascade control improves disturbance rejection and linearizes actuator behavior by nesting a fast inner loop inside a slower outer loop, using an intermediate measurement that reacts early to disturbances. Successful PLC implementation depends on four things: tuning the inner loop first, enforcing a clear speed separation, coordinating the mode and tracking logic, and passing saturation information from the secondary to the primary. Platform-specific behavior varies, so confirm parameter names, sampling behavior, and mode handling against your controller's documentation, and test in simulation or a safe commissioning environment before applying changes to a live process.

**Related Topics**

- Feedforward control and combined feedforward-feedback strategies
- Ratio control and blending
- Split-range control
- Override (selector) control and constraint handling
- Gain scheduling and adaptive tuning
- Anti-windup methods in depth (back-calculation, conditional integration, external reset)
- PID tuning methods (Ziegler-Nichols, Lambda, SIMC, relay autotuning)
- Process identification and FOPDT model fitting
- Cyclic task design and scan-time management in PLCs
- Control loop performance monitoring and valve diagnostics (stiction detection)
- Model predictive control as an alternative to multi-loop strategies