## Point to Point Positioning

### Overview

**Point-to-point (PTP) positioning** is the motion task in which an axis moves from a start position to a commanded target position and comes to rest there, with the path between the two points being of secondary importance. Only the endpoints, the move dynamics (velocity, acceleration, deceleration, jerk), and the final accuracy and settling behavior are specified. It is the most common motion task in PLC-based automation: indexing tables, pick-and-place axes, linear stages, feeders, positioners, and gantry axes.

A PTP move involves four layers:

1. **Command layer:** the PLC program issues a motion instruction (for example a PLCopen `MC_MoveAbsolute` or `MC_MoveRelative` function block) with a target and dynamic limits.
2. **Profile generation:** the motion planner converts the command into a time-based trajectory of position, velocity, and acceleration setpoints. Trapezoidal and jerk-limited S-curve profiles are the two standard forms. Each profile defines how the commanded velocity rises, holds, and falls to zero.
3. **Servo control:** the position, velocity, and current loops make the actual axis follow the setpoints.
4. **Completion supervision:** the controller decides when the axis is "in position" and reports `Done`, using a target window and a settling time.

```mermaid
flowchart LR
    A["PLC logic: target and dynamics"] --> B["Motion instruction: MC_MoveAbsolute / MC_MoveRelative"]
    B --> C["Profile generator: position, velocity, acceleration setpoints"]
    C --> D["Position loop"]
    D --> E["Velocity loop"]
    E --> F["Current / torque loop"]
    F --> G["Motor and mechanics"]
    G -- "feedback" --> D
    C -. "feedforward" .-> E
    D --> H["In-position supervision: window and settling time"]
    H --> I["Done / InPosition status to PLC"]
```

### Terminology

| Term | Meaning |
| --- | --- |
| Absolute move | Target is a position in the axis coordinate system |
| Relative (incremental) move | Target is a distance from the current (or commanded) position |
| Target position | The commanded endpoint of the move |
| Commanded position | Setpoint output of the profile generator |
| Actual position | Position reported by the feedback device |
| Following error | Commanded position minus actual position |
| Positioning window (in-position window) | Tolerance band around the target within which the axis is considered at target |
| Settling time | Time after the commanded profile ends until the actual position stays in the window |
| Dwell | Programmed wait at the target before the next move |
| Overshoot | Amount by which actual position passes the target before returning |
| Move time | Duration of the commanded profile |
| Cycle time | Move time plus settling, dwell, and any logic overhead |
| Buffer mode | Rule for how a new move combines with the move in progress |

### Absolute vs Relative Positioning

#### Absolute Moves

The target is $x_{target}$ in axis coordinates. The distance traveled is:

$$D=x_{target}-x_{start}$$

The sign of $D$ sets the direction. The move requires a valid position reference, which means the axis must be **homed** (or have a valid absolute encoder reference). The axis position reference is established by a homing procedure, which captures a reference event and assigns a known position value to it. Without it, absolute targets do not correspond to physical locations.

#### Relative Moves

The target is a distance $\Delta x$ from the starting point:

$$x_{target}=x_{start}+\Delta x$$

Relative moves do not depend on the absolute coordinate system. They suit indexing, feeding, and repeated steps. Two points need care:

- **Starting reference:** platforms differ on whether "start" means the actual position at the instant of execution or the commanded position. Using the actual position injects following error into the target. Behavior varies by platform; verify in the vendor documentation.
- **Error accumulation:** repeated relative moves with a non-integer count-to-unit ratio can accumulate rounding error, and a mechanical slip is never detected. Periodic re-referencing or the use of modulo axes limits drift.

**Example** (rounding accumulation)

A rotary axis has 4096 counts per revolution and a 360° range. One step of 10° corresponds to $10\times4096/360=113.78$ counts. If the controller rounds each step to 114 counts, the error per step is $0.22$ counts. After 36 steps, a nominal full revolution, the drift is about 7.9 counts, or $\approx 0.69^\circ$, unless the controller carries the fractional remainder or uses absolute targets.

#### Choosing Between Them

| Situation | Preferred |
| --- | --- |
| Recipe or station positions on a homed axis | Absolute |
| Repeated fixed steps (feeding, indexing) | Relative, or modulo with absolute targets |
| Position must be recoverable after a fault | Absolute |
| Axis with no reliable home reference | Relative (with limited trust in position) |
| Rotary axis that continues in one direction | Modulo axis (see below) |

### Kinematics of the Move

The planner generates a profile whose shape is fixed by the distance $D$ and the limits $v_{max}$, $a_{max}$, and (for S-curve) $j_{max}$. The core relationships are summarized here, since every PTP calculation depends on them.

#### Trapezoidal Profile (symmetric)

A trapezoidal profile accelerates at constant rate $a$, cruises at $v_{max}$, then decelerates at rate $a$. The velocity plot is a trapezoid.

If the move is long enough to reach $v_{max}$, that is $D\ge v_{max}^2/a$:

$$T=\frac{D}{v_{max}}+\frac{v_{max}}{a}$$

Otherwise the move is triangular, with no cruise:

$$v_{peak}=\sqrt{aD},\qquad T=2\sqrt{\frac{D}{a}}$$

#### S-Curve Profile (jerk-limited, symmetric)

A jerk-limited profile also bounds the rate of change of acceleration. For the full seven-segment form with $v_{max}\,j\ge a_{max}^2$ and sufficient distance:

$$T=\frac{D}{v_{max}}+\frac{v_{max}}{a_{max}}+\frac{a_{max}}{j}$$

The S-curve is exactly $a_{max}/j$ longer than the trapezoid with the same $v_{max}$ and $a_{max}$. Short moves reduce to profiles with a lower peak velocity, and for very short moves, to a profile that never reaches $a_{max}$:

$$\tau=\left(\frac{D}{2j}\right)^{1/3},\qquad T=4\tau$$

The $T=4\tau$ result applies when $j\tau\le a_{max}$ and $j\tau^2\le v_{max}$.

#### Move-Time Examples

**Example** (cycle comparison)

An axis uses $v_{max}=400$ mm/s, $a_{max}=2000$ mm/s², and $j=40000$ mm/s³. Compare three moves.

| Distance D (mm) | Trapezoid time (s) | S-curve time (s) | Notes |
| --- | --- | --- | --- |
| 300 | 0.950 | 1.000 | Long move, cruise exists |
| 100 | 0.450 | 0.500 | Cruise exists ($D>v_{max}^2/a=80$ mm) |
| 40 | 0.283 | 0.378 | Trapezoid is triangular; S-curve drops $v_{peak}$ and $a_{max}$ is reached |

Calculations for the long move: trapezoid $T=300/400+400/2000=0.75+0.20=0.95$ s; S-curve adds $a_{max}/j=0.05$ s, so $T=1.00$ s.

For the 40 mm move, the trapezoid peak is $\sqrt{2000\times40}=282.8$ mm/s, so $T=2\sqrt{40/2000}=0.283$ s. For the S-curve, the minimum distance needed to reach $a_{max}$ is $2a_{max}^3/j^2=2(2000)^3/(40000)^2=10$ mm, and the minimum distance needed to reach $v_{max}$ is $v_{max}T_{acc}=400\times0.25=100$ mm. Since $10\le40<100$, the profile reaches $a_{max}$ but not $v_{max}$. The peak velocity solves $v^2+v\,a_{max}^2/j-D\,a_{max}=0$, that is $v^2+100\,v-80000=0$, giving $v_{peak}\approx 247.5$ mm/s. Then $T_j=0.05$ s, $T_v=v_{peak}/a_{max}-T_j=0.1237-0.05=0.0737$ s, and $T=2(2T_j+T_v)=0.347$ s.

The table value for the 40 mm S-curve move is therefore corrected here: **$T\approx0.347$ s**, not 0.378 s. The corrected comparison for 40 mm is 0.283 s (trapezoid) versus 0.347 s (S-curve), and the 100 mm S-curve move is $100/400+400/2000+2000/40000=0.25+0.20+0.05=0.50$ s, which matches the table.

**Key Points**

- Short moves dominate cycle time in many machines, so the acceleration and jerk limits matter more than $v_{max}$.
- Commanded velocity is a limit, not a guarantee. Many PTP moves never reach it.
- For a given distance, a higher $a_{max}$ shortens the move more effectively than a higher $v_{max}$ whenever the move is triangular.

### Optimal Speed Selection for a Given Cycle Time

When a required move time $T_{req}$ is specified, a trapezoidal move with distance $D$ and acceleration $a$ needs a minimum acceleration, found by taking the triangular limit as the most efficient shape for a fixed peak. For a triangular move:

$$a_{min}=\frac{4D}{T_{req}^2}$$

For a trapezoid with a chosen cruise speed $v$:

$$T=\frac{D}{v}+\frac{v}{a}\ \Rightarrow\ a=\frac{v^2}{vT_{req}-D}\quad(vT_{req}>D)$$

The acceleration is minimized when $v=2D/T_{req}$ (the triangular case). In practice, a common choice is a cruise time of roughly one-third of the move, giving $v=1.5D/T_{req}$ and a lower peak velocity but higher acceleration than the triangular case when the move is a 1/3–1/3–1/3 profile (the 1/3-1/3-1/3 trapezoid minimizes peak torque times speed demands under some criteria [Inference: depends on the optimization criterion and load model]).

**Example**

Move $D=0.5$ m in $T_{req}=1$ s.

- Triangular: $v_{peak}=2D/T=1.0$ m/s, $a=4D/T^2=2.0$ m/s².
- 1/3–1/3–1/3 trapezoid: $v=1.5D/T=0.75$ m/s, $a=v/(T/3)=2.25$ m/s².

The triangular choice needs the lower acceleration, while the trapezoid choice needs the lower peak speed. Select based on which limit (motor torque or motor speed) is more constraining.

### Motor Torque, Sizing, and Duty Cycle

PTP positioning cycles repeat, so the thermal load is governed by RMS torque over the full cycle including dwell:

$$T_{rms}=\sqrt{\frac{\sum_k T_k^2t_k}{t_{cycle}}}$$

The torque during acceleration for a rotary axis is:

$$T_{acc}=J_{total}\,\alpha+T_{friction}+T_{load}$$

where $J_{total}$ is motor plus reflected load inertia and $\alpha$ is angular acceleration. For a linear axis driven by a ball screw of lead $L$ (m per revolution), the reflected load inertia is:

$$J_{load,reflected}=m\left(\frac{L}{2\pi}\right)^2+J_{screw}$$

For a vertical axis, a gravity term $mg\,L/(2\pi\eta)$ must also be included in the torque during motion upward and handled correctly during downward motion and at standstill (brake).

**Example**

A horizontal ball-screw axis moves a mass $m=15$ kg. Screw lead $L=10$ mm, screw inertia $J_{screw}=0.00002$ kg·m², motor inertia $J_m=0.00004$ kg·m², friction torque $0.08$ N·m.

- Reflected load inertia: $m(L/2\pi)^2=15\times(0.01/6.2832)^2=15\times2.533\times10^{-6}=3.80\times10^{-5}$ kg·m²
- $J_{total}=0.00004+0.00002+0.000038=0.000098$ kg·m²
- Move: $D=0.2$ m with $a=5$ m/s² trapezoid, $v_{max}=0.5$ m/s. Check cruise: $v^2/a=0.05$ m $<0.2$ m, so cruise exists.
- Peak motor speed: $0.5/0.01\times 60=3000$ rpm ($\omega=314.2$ rad/s)
- Angular acceleration: $\alpha=a\cdot 2\pi/L=5\times628.32=3141.6$ rad/s²
- Inertial torque: $J_{total}\alpha=0.000098\times3141.6=0.308$ N·m
- Accel torque: $0.308+0.08=0.388$ N·m; decel torque: $-0.308+0.08=-0.228$ N·m; cruise torque: $0.08$ N·m
- Times: $t_a=t_d=0.5/5=0.1$ s, $t_c=(0.2-0.05)/0.5=0.3$ s; dwell $0.5$ s; $t_{cycle}=1.0$ s

$$T_{rms}=\sqrt{\frac{0.388^2(0.1)+0.08^2(0.3)+0.228^2(0.1)+0}{1.0}}=\sqrt{0.01505+0.00192+0.0052}=\sqrt{0.02217}\approx0.149\ \text{N·m}$$

These values (peak $0.388$ N·m, RMS $0.149$ N·m at 3000 rpm) are then compared with the motor's peak and continuous torque ratings at the operating speed. A design margin is usually applied [Inference: rule-of-thumb practice].

The inertia ratio $J_{load}/J_{motor}$ also affects tuning and settling. Many suppliers recommend keeping it below a moderate value, with the acceptable limit depending on the drive, the coupling stiffness, and the performance required (check the vendor documentation).

### Following Error and In-Position Supervision

#### Following Error

In a cascaded servo loop with proportional position gain $K_v$ (1/s) and no feedforward, the steady-state following error during cruise is approximately:

$$e_{ss}\approx\frac{v}{K_v}$$

Velocity and acceleration feedforward reduce the error produced by the profile itself. With good feedforward tuning, the residual error is dominated by friction and model mismatch. A **following-error limit** (a monitored threshold) detects stalls, collisions, and tuning problems and typically faults the axis when exceeded.

**Example**

With $K_v=50$ s⁻¹ and $v=500$ mm/s: $e_{ss}\approx10$ mm without feedforward. A following-error limit must be set above the legitimate peak error and below the value that indicates a real fault.

#### In-Position Criteria

Most platforms declare a PTP move "done" only when conditions on the **actual** position hold. A typical combination is:

1. The commanded profile has finished.
2. $|x_{target}-x_{actual}|\le W$ (the positioning window).
3. The condition has held continuously for a **settling (dwell) time** $t_s$, so a transient pass through the window does not count.

The window and settling time are trade-offs:

| Setting | Too small | Too large |
| --- | --- | --- |
| Positioning window $W$ | Move never completes if noise or quantization exceeds it; excessive waiting | Next operation starts before the axis is accurate |
| Settling time $t_s$ | May accept a pass-through before the axis has stopped | Adds directly to cycle time |

The window must be larger than the feedback resolution and the noise floor of the loop. For a feedback device with resolution $q$ (one count in user units), a window of at least a few counts is typical [Inference: practical heuristic]. The completion bit semantic differs between platforms: some report `Done` when the commanded profile ends and provide a separate `InPosition` flag for the window check. Verify the behavior in your platform's documentation.

#### Overshoot and Settling

A well-tuned loop with a smooth profile approaches the target with little or no overshoot. Overshoot is a quality issue for presses, assembly, and vision-guided placement. Causes include excessive loop gain, too-aggressive deceleration, resonance excited by the profile, backlash, and unmodeled compliance. A jerk limit and tuned feedforward both help.

```mermaid
flowchart TD
    A["Commanded profile ends"] --> B{"Actual position inside window W?"}
    B -- "No" --> C["Wait and keep monitoring"]
    C --> B
    B -- "Yes" --> D["Start settling timer ts"]
    D --> E{"Stayed inside W for the full ts?"}
    E -- "No: left window" --> C
    E -- "Yes" --> F["Declare in position: Done / InPosition = TRUE"]
    C -- "Timeout exceeded" --> G["Positioning timeout fault"]
```

### Accuracy, Repeatability, and Resolution

PTP specifications distinguish three related quantities:

| Quantity | Definition | Typical drivers |
| --- | --- | --- |
| **Resolution** | Smallest position step the feedback or command can represent | Encoder counts per unit, interpolation, command quantization |
| **Repeatability** | Spread of the final positions when the same target is commanded repeatedly | Feedback quality, backlash, friction, thermal drift, settling window |
| **Accuracy** | Difference between the achieved position and the true position | Screw pitch error, scale calibration, thermal expansion, Abbe error, deflection |

Repeatability is usually better than accuracy. Accuracy can be improved by **compensation** (for example, a leadscrew error compensation table), while repeatability is limited by the mechanics and the control loop.

**Resolution of a rotary-encoder-driven linear axis**

$$q=\frac{L}{i\cdot N_{cpr}}$$

where $L$ is the screw lead per screw revolution, $i$ is the gear ratio (motor revolutions per screw revolution), and $N_{cpr}$ is the encoder counts per motor revolution (after quadrature or interpolation).

**Example**

$L=10$ mm, $i=1$, $N_{cpr}=2^{20}=1{,}048{,}576$:

$$q=\frac{10}{1\times1{,}048{,}576}\approx9.5\times10^{-6}\ \text{mm}\ (\approx0.0095\ \mu\text{m})$$

This theoretical resolution is far finer than the achievable accuracy. Real positioning errors are dominated by mechanical effects, not encoder resolution.

**Backlash** matters in geared and belt axes. A common practice is **unidirectional final approach**, in which the axis approaches the final target from the same direction every time, so backlash does not alter the result. This can be achieved by overshooting the target slightly and returning, at the cost of extra cycle time.

### Position Units, Scaling, and Modulo Axes

#### Scaling

The controller converts between user units and feedback counts using a scale factor:

$$\text{counts}=\text{user position}\times\frac{N_{cpr}\cdot i}{L}$$

Mistakes in scaling (wrong lead, gear ratio, encoder resolution, or unit time base) are among the most common commissioning errors. A symptom is that a commanded 100 mm move produces a movement that is a consistent multiple or fraction of 100 mm.

#### Linear Axes and Limits

- **Hardware limit switches** stop the axis on over-travel and remain active regardless of software.
- **Software travel limits** reject or stop moves that exceed configured positions. They are meaningful only on an axis with a valid position reference.
- A commanded target outside software limits should produce an error before motion starts. Platform behavior varies.

#### Modulo (Rotary) Axes

A modulo axis wraps its position at a defined modulo length $M$ (for example, 360°). Targets are interpreted within $[0,M)$, and a direction parameter selects the path:

| Direction option | Behavior |
| --- | --- |
| Positive | Always rotates in the positive direction |
| Negative | Always rotates in the negative direction |
| Shortest path | Chooses the direction with the smaller travel |
| Current direction | Continues in the current direction of motion |

The shortest-path distance between a current position $x$ and a target $x_t$ on a modulo axis of length $M$ is:

$$d=\left((x_t-x+\tfrac{M}{2})\bmod M\right)-\tfrac{M}{2}$$

**Example**

Indexing table, $M=360^\circ$, current $x=350^\circ$, target $x_t=10^\circ$:

$$d=\left((10-350+180)\bmod360\right)-180=(-160\bmod360)-180=200-180=20^\circ$$

The shortest move is $+20^\circ$ (through the wrap point), not $-340^\circ$.

Modulo axes with a geared load must have the modulo length expressed consistently with the gear ratio, or a position jump appears at the wrap point.

### Move Sequencing and Buffer Modes

Machines rarely execute a single isolated move. PLCopen defines **buffer modes** controlling how a new motion command interacts with one in progress:

| Buffer mode | Behavior |
| --- | --- |
| Aborting | New move immediately replaces the current move, re-planned from the current state |
| Buffered | New move starts after the current move finishes (full stop between moves, then next move) |
| Blending (low, previous, next, high) | The two moves are joined without stopping, with the velocity at the junction chosen by the blending rule |

Blending reduces cycle time by eliminating the full stop at intermediate points. The axis then does **not** come to rest at the first target; it passes through the position at a non-zero velocity and the first move's target is not an in-position event. The first move reports completion when its profile ends (or the blend point is reached), not when the axis is verified at that point. Details vary by platform and are defined in each vendor's documentation.

**Dwell and handshake logic:** after the final move, a PLC sequence typically waits for the in-position signal, then performs the next action (gripper close, vision trigger, process start). An action that depends on stable position should use the in-position flag, not only the profile-done flag.

```mermaid
flowchart LR
    A["Idle"] --> B["Command move to target"]
    B --> C{"Move accepted?"}
    C -- "No" --> X["Fault handling"]
    C -- "Yes" --> D["Busy: profile executing"]
    D --> E{"Done or error?"}
    E -- "Error" --> X
    E -- "Done" --> F{"In-position confirmed?"}
    F -- "No, timeout" --> X
    F -- "Yes" --> G["Perform process action"]
    G --> H["Next target or return to idle"]
```

### PLCopen Move Commands

PLCopen Motion Control Part 1 defines the standard function blocks for PTP positioning:

| Function block | Purpose |
| --- | --- |
| `MC_MoveAbsolute` | Move to an absolute target position |
| `MC_MoveRelative` | Move by a distance relative to the starting position |
| `MC_MoveAdditive` | Add a distance to the target of the move in progress (or relative to the previous commanded target) |
| `MC_MoveVelocity` | Move at a velocity until stopped |
| `MC_Halt` | Decelerate to standstill (can be superseded by new move commands) |
| `MC_Stop` | Stop the axis; the axis remains in a stopping state until the command is released |
| `MC_Power` | Enable or disable the axis |
| `MC_Reset` | Clear axis errors |

#### Common Inputs and Outputs

| Pin | Meaning |
| --- | --- |
| `Axis` | Reference to the axis |
| `Execute` | Rising edge starts the command |
| `Position` / `Distance` | Target (absolute) or distance (relative) |
| `Velocity`, `Acceleration`, `Deceleration`, `Jerk` | Move dynamics (units, units/s, units/s², units/s³) |
| `Direction` | Used for modulo axes (positive, negative, shortest, current) |
| `BufferMode` | How to combine with the current move |
| `Done` | Move completed (profile finished; in-position semantics are platform-dependent) |
| `Busy` | Block is active |
| `Active` | This block currently controls the axis |
| `CommandAborted` | The command was replaced by another one |
| `Error`, `ErrorID` | Fault indication |

**Example** (Structured Text, absolute move with in-position handshake)

```iecst
VAR
    Axis1      : AXIS_REF;
    fbPower    : MC_Power;
    fbMove     : MC_MoveAbsolute;
    bGo        : BOOL;
    rTarget    : LREAL := 250.0;    // mm
    bInPos     : BOOL;              // platform in-position status
END_VAR

fbPower(Axis := Axis1, Enable := TRUE, Enable_Positive := TRUE, Enable_Negative := TRUE);

fbMove(
    Axis         := Axis1,
    Execute      := bGo AND fbPower.Status,
    Position     := rTarget,
    Velocity     := 400.0,      // mm/s
    Acceleration := 2000.0,     // mm/s^2
    Deceleration := 2000.0,     // mm/s^2
    Jerk         := 40000.0,    // mm/s^3
    BufferMode   := mcAborting
);

IF fbMove.Done AND bInPos THEN
    // axis is stationary inside the positioning window
END_IF;

IF fbMove.Error THEN
    // handle fbMove.ErrorID
END_IF;
```

Library names, axis reference types, the way the in-position status is read, and enumeration identifiers vary across platforms and library versions.

#### Execute Semantics

- **Rising edge on `Execute`** starts the command, and input values are latched at that edge on most platforms. Changing `Position` while `Execute` stays high usually has no effect.
- Keep `Execute` high until `Done`, `Error`, or `CommandAborted` is seen (a standard PLCopen pattern). Dropping `Execute` early does not stop the move in progress, but the done and error outputs are only guaranteed to pulse for one cycle.
- A new rising edge on a different block instance with `mcAborting` supersedes the active block, which then reports `CommandAborted`.

### State-Machine-Based Positioning Sequence

A robust PLC positioning sequence manages enabling, moving, verification, and error handling explicitly, instead of relying on a single function block call.

```iecst
FUNCTION_BLOCK FB_PTPSequence
VAR_IN_OUT
    Axis : AXIS_REF;
END_VAR
VAR_INPUT
    Start      : BOOL;
    Target     : LREAL;
    Vel, Acc, Dec, Jerk : LREAL;
    InPosFlag  : BOOL;                 // from drive/axis in-position status
    MoveTimeout : TIME := T#10S;
    SettleTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    Busy, Done, Error : BOOL;
    ErrorStep : INT;
END_VAR
VAR
    State     : INT;
    rStart    : R_TRIG;
    fbMove    : MC_MoveAbsolute;
    tMove     : TON;
    tSettle   : TON;
    bMoveCmd  : BOOL;
END_VAR

rStart(CLK := Start);

CASE State OF
    0:  // idle
        IF rStart.Q THEN
            Done := FALSE;  Error := FALSE;  ErrorStep := 0;  Busy := TRUE;
            State := 10;
        END_IF;

    10: // wait for the move to finish
        IF fbMove.Done THEN State := 20; END_IF;

    20: // wait for in-position
        IF InPosFlag THEN State := 30; END_IF;

    30: // finished, wait for Start to be released
        Done := TRUE;  Busy := FALSE;
        IF NOT Start THEN Done := FALSE; State := 0; END_IF;

    900: // error, wait for Start to be released
        Busy := FALSE;  Error := TRUE;
        IF NOT Start THEN Error := FALSE; State := 0; END_IF;
END_CASE;

bMoveCmd := (State = 10);

tMove(IN := (State = 10), PT := MoveTimeout);
tSettle(IN := (State = 20), PT := SettleTimeout);

IF (State = 10) AND (tMove.Q OR fbMove.Error) THEN
    ErrorStep := State;  State := 900;
ELSIF (State = 20) AND tSettle.Q THEN
    ErrorStep := State;  State := 900;
END_IF;

fbMove(Axis := Axis, Execute := bMoveCmd, Position := Target,
       Velocity := Vel, Acceleration := Acc, Deceleration := Dec,
       Jerk := Jerk, BufferMode := mcAborting);
```

The sequence separates the move-complete event from the in-position check and supervises both with timeouts. After a timeout, the axis state should be checked (for example, read axis status and error), and `MC_Halt` or `MC_Stop` commanded if needed. Because `fbMove` is called after the state logic in the same scan, its `Execute` follows the state decided in that scan and the `Done` flag is evaluated in the next scan. This is the typical execution pattern.

### Stepper vs Servo Point-to-Point

| Aspect | Servo (closed loop) | Stepper (open loop) |
| --- | --- | --- |
| Position knowledge | Measured by feedback | Assumed from commanded pulses |
| Lost steps | Detected via following error | Undetected without an encoder |
| Settling | Governed by loop tuning | Governed by step response and resonance |
| Torque at speed | Maintained within drive limits | Falls with speed |
| Typical use | High dynamics, precision | Low cost, light loads |

**Pulse/direction interface (stepper and some servo drives):** the controller issues pulses at a frequency $f_p$, and the axis speed follows:

$$v=\frac{f_p}{N_{ppu}}$$

where $N_{ppu}$ is pulses per user unit. The maximum pulse rate of the output (for example, a high-speed output with a limited maximum frequency) bounds the achievable speed:

$$v_{max}=\frac{f_{p,max}}{N_{ppu}}$$

**Example**

A high-speed output provides up to 100 kHz. A screw with 10 mm lead and a drive set to 2000 pulses per revolution gives $N_{ppu}=200$ pulses/mm. Then $v_{max}=100{,}000/200=500$ mm/s. A commanded speed above 500 mm/s cannot be reached over that interface.

For open-loop steppers, acceleration and speed must stay within the motor's pull-out torque curve, or steps are lost. This depends on the motor, the driver, the supply voltage, and the load [Inference: must be validated per installation].

### Fieldbus Considerations

When the profile generator runs in the PLC and the drive follows a cyclic position setpoint (for example over EtherCAT, PROFINET IRT, or SERCOS), the following timing aspects influence PTP quality:

- **Cycle time:** the setpoint update period (commonly 0.25 ms to 4 ms). Long periods quantize the profile and add latency.
- **Jitter:** timing variation in the setpoint delivery degrades smoothness and the following error. Distributed clocks or isochronous modes reduce it.
- **Interpolation:** the drive typically interpolates between setpoints; the quality of interpolation matters when the drive loop is faster than the bus cycle.
- **Drive-internal profile:** alternatively, the drive may generate the profile itself in a profile-position mode (for example, CiA 402 profile position mode), and the PLC sends only targets and dynamics. Behavior, supported options, and handshake bits differ per drive.

In CiA 402 profile position mode (modes of operation value 1), the target position object is 0x607A, profile velocity 0x6081, profile acceleration 0x6083, profile deceleration 0x6084, and the controlword bit 4 ("new set-point") together with statusword bit 10 ("target reached") and bit 12 ("set-point acknowledge") forms the handshake. The exact handshake and the change-immediately bit (controlword bit 5) behavior should be verified against the drive manual.

### Common Application Patterns

#### Indexing Table

- Modulo axis with shortest-path or fixed-direction moves.
- Fixed step (for example $360^\circ/N$), executed as absolute positions $k\cdot360/N$ to avoid accumulation.
- Locating pin or brake confirmed before processing.
- Cycle time dominated by short-move dynamics, so S-curve with tuned jerk and acceleration feedforward is typical.

#### Pick and Place

- Two or more axes with absolute positions for pick, place, and clearance points.
- Z-axis moves are often split into fast approach and slow final approach.
- Blending between moves to reduce cycle time.
- Position-dependent I/O (vacuum on at the pick, off at the place) triggered by in-position or by a position compare output.

#### Feed-to-Length

- Relative moves with repeating length, possibly with a registration correction.
- Slip detection via comparison of commanded and measured length, using an external encoder or a sensor.
- Registration mark correction can adjust the final distance on the fly through an additive move or a re-targeted move.

#### Conveyor Stop at Position

- Position capture or stop at a sensor trigger, with a defined deceleration to reach the stop point.
- The required stopping distance from a trigger is:

$$d_{stop}=\frac{v^2}{2a}+v\,t_{delay}$$

where $t_{delay}$ is the latency between the trigger event and the start of deceleration.

**Example**

Conveyor at $v=0.8$ m/s, deceleration $a=4$ m/s², total latency $t_{delay}=10$ ms:

$$d_{stop}=\frac{0.8^2}{2\times4}+0.8\times0.01=0.08+0.008=0.088\ \text{m}$$

The sensor must be placed at least $88$ mm ahead of the desired stopping point. Hardware capture reduces $t_{delay}$.

### Safety and Commissioning

1. **Verify direction, units, and scaling** with small moves before using full speed. Confirm that a commanded 10 mm move produces 10 mm of actual travel and that positive commands produce positive motion.
2. **Confirm hardware limits and emergency stop** function before moving under power.
3. **Start with reduced velocity, acceleration, and torque limits**, and increase in stages while observing following error and current.
4. **Set software limits** after homing and verify they reject out-of-range targets.
5. **Set the following-error limit** with a margin above the legitimate peak and test that a blocked axis faults safely.
6. **Review vertical axes** for gravity and brake behavior: the brake must be released only after the drive holds torque, and loss of power must not drop the load.
7. **Account for payload changes** in inertia and friction. Retune or select gain scheduling when the load varies strongly.
8. **Capture traces** of commanded and actual position, velocity, current, and following error to verify the move and settling.
9. **Keep stopping distances in mind:** the stopping distance under fast stop or power loss is generally longer than the normal deceleration distance. Check clearances against it.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Axis moves a wrong distance by a constant ratio | Scaling error (lead, gear ratio, encoder counts, unit time base) | Recheck scaling parameters |
| Move never reports done | In-position window too small, noise above window, residual hunting, or an unreachable target | Enlarge the window above noise, retune the loop, check for friction or stick-slip |
| Overshoot at target | Excessive gain, aggressive deceleration, resonance, or poor feedforward | Reduce jerk, tune the loop, add acceleration feedforward, review inertia ratio |
| Following error fault during acceleration | Acceleration exceeds torque capability or feedforward is missing | Lower acceleration, enable feedforward, verify inertia and current limits |
| Following error fault only at high speed | Position gain too low for speed, or speed exceeds motor capability | Increase gain within stability, enable velocity feedforward, lower speed |
| Position error accumulates over many relative moves | Rounding of count conversion, slip, or lost steps | Use absolute targets, carry fractional remainders, add re-referencing |
| Final position differs by direction of approach | Backlash or hysteresis | Use unidirectional final approach; improve mechanics |
| Short moves take longer than expected | Triangular or reduced-peak profile; long settling time | Increase acceleration and jerk; shorten the settling criteria if accuracy allows |
| Vibration or noise at stop | Jerk too high or too low for the resonance, loop tuning | Adjust jerk, tune the servo loops, review mechanical resonance |
| Move rejected before starting | Target outside software limits, axis not enabled, or axis not homed | Check limits, power state, and homed status |
| Different behavior after changing the load | Inertia and friction changed | Retune and re-verify the move |
| Unexpected path direction on a rotary axis | Direction option on a modulo axis | Set the direction parameter intentionally |
| `Done` set while the axis is still moving slightly | `Done` reflects the profile end, not the in-position check | Use the in-position flag in the handshake |

### Summary

**Key Points**

- PTP positioning moves an axis between two points and stops, defined by target, dynamic limits (velocity, acceleration, deceleration, jerk), and a completion criterion.
- Absolute moves require a valid position reference (homing or an adjusted absolute encoder). Relative moves are independent of the coordinate system but can accumulate error.
- Move time follows from the profile: trapezoidal $T=D/v_{max}+v_{max}/a$ for long moves, and the jerk-limited form adds $a_{max}/j$. Short moves are triangular or reduced-peak, so acceleration and jerk usually matter more than top speed.
- Torque sizing relies on the peak and RMS values of the full cycle, including reflected inertia, friction, gravity, and dwell.
- Completion is judged on the actual position: a positioning window $W$ held for a settling time $t_s$. Window and settling time trade accuracy against cycle time.
- Resolution, repeatability, and accuracy are distinct. Mechanics, not encoder resolution, normally limit accuracy; unidirectional approach and compensation help.
- Modulo axes need an explicit direction rule and a modulo length consistent with the gear ratio.
- PLCopen provides `MC_MoveAbsolute`, `MC_MoveRelative`, `MC_MoveAdditive`, and buffer modes; vendor semantics for `Done`, in-position, and blending differ, so verify them in the platform documentation.

**Conclusion**

Reliable point-to-point positioning combines a correct reference, a suitably sized mechanical and electrical system, a profile matched to the load's dynamics, a tuned servo loop, and a completion handshake based on measured position. Calculating move time, peak and RMS torque, stopping distance, and resolution before commissioning allows the design to be validated early, and traces of commanded versus actual position confirm the result on the machine.

**Related Topics**

- Motion profiles (trapezoidal, S-curve, and higher-order)
- Homing methods and absolute encoder adjustment
- Servo loop tuning, feedforward, and notch filters
- Electronic gearing and camming
- Multi-axis interpolation and coordinated motion
- Touch probe, registration, and position-compare outputs
- PLCopen motion function blocks and buffer modes
- CiA 402 profile position mode and drive state machine
- Motor and drive sizing, inertia matching, and thermal limits
- Safe motion functions (safe stop, safe limited speed)