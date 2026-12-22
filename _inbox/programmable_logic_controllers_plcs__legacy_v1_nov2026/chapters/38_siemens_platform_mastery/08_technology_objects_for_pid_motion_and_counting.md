## Technology Objects for PID, Motion, and Counting


### Overview

A **Technology Object (TO)** is a configurable, system-supported object in Siemens TIA Portal (STEP 7) that packages a complete control function: configuration, parameters, internal algorithms and runtime status. You configure it in a dedicated editor and drive it from the user program through standardized instructions. Each TO is backed by a system-generated **technology data block (TO DB)** that holds its configuration, command interface and status.

Three families of technology objects cover most S7-1200 and S7-1500 applications:

| Family | Representative Technology Objects | Typical Instructions | Purpose |
| --- | --- | --- | --- |
| PID control | PID_Compact, PID_3Step, PID_Temp | `PID_Compact`, `PID_3Step`, `PID_Temp` | Closed-loop control of temperature, pressure, flow, level and valve position |
| Motion control | TO_SpeedAxis, TO_PositioningAxis, TO_SynchronousAxis, TO_ExternalEncoder, TO_MeasuringInput, TO_OutputCam, TO_CamTrack | `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveVelocity`, and others | Speed and position control of drives, external encoders, measuring inputs and cams |
| Counting and measuring | High-speed counter (HSC) objects, SSI absolute encoder objects | `High_Speed_Counter`, `CTRL_HSC` (legacy S7-1200 style) | Pulse counting, frequency and period measurement, position capture |

```mermaid
flowchart LR
    HW["Field hardware: drive, encoder, sensor, actuator"] --> IO["Hardware configuration: CPU interface or technology module"]
    IO --> TO["Technology object: configuration + TO data block"]
    TO --> INS["Instruction: PID_Compact, MC_MoveAbsolute, High_Speed_Counter"]
    INS --> PRG["User program in cyclic or interrupt OB"]
    PRG --> HMI["HMI and diagnostics"]
    TO --> COM["Commissioning and diagnostics editors"]
```

**Key Points**

- A TO separates **what the function is** (configuration in the editor) from **when it runs** (instruction calls in the program).
- Availability depends on the CPU family, firmware, TIA Portal version and instruction version. Behavior described here may vary, so confirm against the support tables for your exact hardware.
- A TO is created from the project tree under **Technology objects → Add new object**, and it is downloaded together with the program.
- Configuration changes to a TO can require a TO restart or a CPU restart after download, depending on the object and the parameters changed. [Unverified] Whether a restart is needed varies by object type and version.

---

### Technology Object Fundamentals

#### Anatomy of a Technology Object

| Component | Description |
| --- | --- |
| Configuration editor | Parameter pages for hardware interface, scaling, limits, dynamics and monitoring |
| Commissioning editor | Online panel for tuning (PID) or manual axis control and trace (motion). It controls the TO directly and bypasses the user program. |
| Diagnostics editor | Status, error and warning information read live from the TO |
| TO data block | System-generated DB with configuration, command and status tags (for example `"Axis_1".ActualPosition`) |
| Instruction | A function block or function in the program that sends commands to the TO |

#### Execution Placement

| Technology | Where to call the instruction |
| --- | --- |
| PID control | A **cyclic interrupt OB** (an organization block executed at a fixed time interval, such as OB30) so the sample time is constant |
| Motion control | Calls are typically made every cycle from OB1 or a cyclic OB. The motion kernel runs in system-level tasks. On S7-1500, these tasks are tied to the MC-Servo and MC-Interpolator OBs. |
| Counting | Counting happens in hardware, independent of the program scan. The program reads values and sends control commands. |

#### Platform Support Overview

[Unverified] Exact support varies by firmware and TIA Portal version.

| Platform | PID | Motion | Counting |
| --- | --- | --- | --- |
| S7-1200 | PID_Compact, PID_3Step, PID_Temp | Speed and positioning axes, external encoder (version-dependent), command table. Drive connection via PTO, analog or PROFIdrive. | Onboard HSC channels, optional signal-board inputs, high-speed counter object (version-dependent), `CTRL_HSC` |
| S7-1500 | PID_Compact, PID_3Step, PID_Temp | Speed, positioning, external encoder, measuring input, output cam, cam track. Drive connection via PROFIdrive, analog or PTO. | Counters on compact CPUs, TM Count, TM PosInput, high-speed counter object |
| ET 200SP CPU | PID objects as on S7-1500 | Motion with supported technology modules | TM Count and TM PosInput modules for ET 200SP |
| S7-1500T (Technology CPU) | As S7-1500 | Adds extended functions such as synchronous operation, cam functions and kinematics | As S7-1500 |

**Key Points**

- Instruction versions matter. Upgrading a project to a newer TIA Portal version can offer a newer instruction version with different parameters. Upgrade deliberately and re-test.
- A TO must be instantiated in the project before any instruction can reference it.
- Keep the TO configuration under version control by archiving the whole project, since a TO has no stand-alone export format that preserves all settings.

---

### PID Control

#### Why Use the PID Technology Objects

Instead of hand-coding a control loop, the PID objects provide a tested algorithm with anti-windup, manual mode, output limiting, input scaling, error handling and automatic tuning. A control loop compares a setpoint $w$ with a process value $x$ and calculates an output $y$ that drives the actuator.

#### PID_Compact

`PID_Compact` is a continuous PID controller with pulse-width-modulation (PWM) support. It suits most loops with a continuous or PWM-switched actuator, such as heaters, control valves with analog positioners and variable-speed drives.

**Algorithm.** The PID_Compact controller follows the equation

$$y = K_p \left[ (b \cdot w - x) + \frac{1}{T_I \, s}(w - x) + \frac{T_D \, s}{a \, T_D \, s + 1}(c \cdot w - x) \right]$$

where:

- $y$ is the output value and $K_p$ is the proportional gain.
- $s$ is the Laplace operator, $w$ the setpoint and $x$ the process value.
- $a$ is the derivative delay coefficient, so the derivative filter time is $T_1 = a \cdot T_D$.
- $b$ is the proportional action weighting and $c$ the derivative action weighting.
- $T_I$ is the integral action time and $T_D$ the derivative action time.

Anti-windup is built in, and the PID parameters can be tuned automatically or entered manually.

(svg_diagram) Signal flow of a PID_Compact loop:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 270" width="840" height="270" role="img" aria-label="PID_Compact Signal Flow (svg_diagram)">
<title>PID_Compact Signal Flow (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="20" y="95" width="90" height="40" rx="4" />
<circle cx="170" cy="115" r="18" />
<rect x="235" y="85" width="170" height="60" rx="4" />
<rect x="445" y="85" width="120" height="60" rx="4" />
<rect x="610" y="85" width="120" height="60" rx="4" />
<rect x="300" y="200" width="180" height="46" rx="4" />
<line x1="110" y1="115" x2="150" y2="115" marker-end="url(#arrowPid)" />
<line x1="188" y1="115" x2="233" y2="115" marker-end="url(#arrowPid)" />
<line x1="405" y1="115" x2="443" y2="115" marker-end="url(#arrowPid)" />
<line x1="565" y1="115" x2="608" y2="115" marker-end="url(#arrowPid)" />
<line x1="730" y1="115" x2="820" y2="115" marker-end="url(#arrowPid)" />
<polyline points="770,115 770,223 482,223" marker-end="url(#arrowPid)" />
<polyline points="298,223 170,223 170,135" marker-end="url(#arrowPid)" />
</g>
<circle cx="770" cy="115" r="4" fill="currentColor" />
<g fill="currentColor" font-family="monospace" font-size="13" text-anchor="middle">
<text x="420" y="24" font-size="15" font-weight="bold">PID_Compact loop (svg_diagram)</text>
<text x="65" y="120">Setpoint</text>
<text x="150" y="102">+</text>
<text x="153" y="152">-</text>
<text x="320" y="110">PID algorithm</text>
<text x="320" y="128" font-size="11">P + I + D, anti-windup</text>
<text x="505" y="110">Output limits</text>
<text x="505" y="128" font-size="11">manual, PWM</text>
<text x="670" y="110">Process</text>
<text x="670" y="128" font-size="11">(plant)</text>
<text x="390" y="220">Input scaling</text>
<text x="390" y="238" font-size="11">Input_PER to Input</text>
<text x="790" y="100" font-size="11">Process value</text>
</g>
</svg>

#### PID_Compact Interface (Typical)

[Unverified] Exact parameter sets vary by instruction version.

| Parameter | Direction | Type | Meaning |
| --- | --- | --- | --- |
| `Setpoint` | Input | REAL | Desired value in process units |
| `Input` | Input | REAL | Process value in engineering units |
| `Input_PER` | Input | INT | Process value from an analog input module in raw form |
| `Disturbance` | Input | REAL | Feed-forward disturbance added to the output |
| `ManualEnable` | Input | BOOL | Enables manual mode |
| `ManualValue` | Input | REAL | Output value used in manual mode (percent) |
| `ErrorAck` | Input | BOOL | Acknowledges errors |
| `Reset` | Input | BOOL | Restarts the controller and clears the integral part |
| `ModeActivate` | Input | BOOL | A rising edge activates the mode in `Mode` |
| `Mode` | Input | INT | Mode to switch to |
| `ScaledInput` | Output | REAL | Process value after scaling |
| `Output` | Output | REAL | Output value in percent |
| `Output_PER` | Output | INT | Output value for an analog output module |
| `Output_PWM` | Output | BOOL | Pulse-width-modulated output for a switching actuator |
| `State` | Output | INT | Current operating state |
| `Error` / `ErrorBits` | Output | BOOL / DWORD | Error flag and bit field of active errors |

Use either `Input` or `Input_PER` as the process value source, and select the output type to match the actuator. Both selections are made in the configuration.

#### Operating States

| `State` / `Mode` | Meaning |
| --- | --- |
| 0 | Inactive |
| 1 | Pretuning |
| 2 | Fine tuning |
| 3 | Automatic mode |
| 4 | Manual mode |
| 5 | Substitute output value with error monitoring |

```mermaid
flowchart TD
    A["Inactive"] --> B["Pretuning: output step identifies the process"]
    B --> C["Fine tuning: controlled oscillation refines parameters"]
    C --> D["Automatic mode with tuned parameters"]
    D --> E{"Process behavior acceptable?"}
    E -- "Yes" --> F["Document and archive parameters"]
    E -- "No" --> G["Adjust parameters manually or repeat tuning"]
    G --> B
    D --> H["Manual mode: operator sets output directly"]
    H --> D
    D --> I["Error: substitute output value"]
    I --> D
```

#### Configuration Areas

| Area | Typical Settings |
| --- | --- |
| Controller type | Physical quantity and unit (for example temperature in degrees C), option to invert the control logic for cooling processes |
| Input and output | Choice between `Input` and `Input_PER`, and between `Output`, `Output_PER` and `Output_PWM` |
| Process value limits | Upper and lower limits. Violating them raises an error and drives the output to a defined substitute. |
| Process value scaling | For `Input_PER`, the raw range (typically 0 to 27648 for standard unipolar analog signals) mapped to engineering units |
| PWM limits | Minimum on time and minimum off time to protect contactors and solid-state relays |
| Output limits | Lower and upper output percentage and the substitute value used on error |
| PID parameters | Gain, integral time, derivative time, derivative delay coefficient, weightings, and the controller structure (PID, PI) |
| Startup behavior | Mode to enter after a restart or after switching on |

#### Tuning Workflow

1. Put the process into a stable, repeatable starting state and set a realistic setpoint.
2. Open the **Commissioning** editor and select the PID_Compact object.
3. Start **Pretuning**. The controller applies an output step, observes the process response and computes initial parameters. Pretuning needs a sufficient gap between the starting process value and the setpoint, and an unsuitable gap causes an error. [Unverified] The exact required difference is documented per version.
4. Start **Fine tuning**. The controller induces a small, controlled oscillation around the setpoint and refines the parameters from the oscillation behavior.
5. Review the result, then switch to automatic mode and observe a setpoint step.
6. Save the final parameters by uploading them to the project so they survive a download.

**Key Points**

- Do not change the setpoint during tuning, and keep disturbances small.
- A process with a large dead time relative to its time constant is harder to tune. Hand adjustment of the parameters may produce a better result.
- Tuning results depend on the sample time. Always tune under the same OB cycle time used in production.

**Example: Calling PID_Compact from a Cyclic Interrupt OB (SCL)**

```pascal
// OB30 (Cyclic interrupt, for example 100 ms)
"PID_Compact_1"(Setpoint     := "Tank.Setpoint",
                Input_PER    := "AI_Tank_Temp",
                ManualEnable := "HMI.ManualEnable",
                ManualValue  := "HMI.ManualValue",
                ErrorAck     := "HMI.Ack",
                Reset        := "HMI.Reset",
                ModeActivate := "HMI.ModeActivate",
                Mode         := "HMI.Mode",
                Output_PER   => "AQ_Heater",
                State        => "Tank.PidState",
                Error        => "Tank.PidError",
                ErrorBits    => "Tank.PidErrorBits");
```

#### Sample Time Considerations

The PID algorithm runs with a sample time $T_s$ that is derived from the calling OB's cycle time, and the instruction can calculate its own sample time as a multiple of that cycle. As a general guideline, choose the OB cycle so that $T_s$ is much smaller than the dominant process time constant $\tau$:

$$T_s \lesssim \frac{\tau}{10}$$

This is a rule of thumb rather than a guarantee. Faster loops such as flow or pressure use short cycles (for example 10 to 50 ms), while slow thermal loops often use 100 ms to 1 s.

#### PID_3Step

`PID_3Step` controls **valves driven by motor actuators** that have two switching outputs (open and close) rather than a continuous analog setpoint. Typical elements:

- Two binary outputs for the drive directions, with minimum on and off times
- A configured **motor transition time** (the time for the actuator to travel from fully closed to fully open)
- Optional **position feedback** from the actuator, either analog or digital. Without feedback, the controller estimates the valve position from the transition time and the pulse history.
- Pretuning and fine tuning similar to `PID_Compact`

[Unverified] The exact output parameter names and the tuning conditions vary by version.

#### PID_Temp

`PID_Temp` is specialized for **temperature control**. Typical capabilities:

- Separate **heating** and **cooling** outputs, with outputs for continuous, PWM or switching actuators
- Parameter sets for heating and for cooling, because the two processes usually have different dynamics
- Tuning for thermal systems, including dead-time dominant behavior
- Support for multiple zones through several instances

[Unverified] Parameter details and platform support depend on TIA Portal version and firmware.

#### Advanced Control Structures

**Cascade control.** An outer controller produces the setpoint for an inner, faster controller. A common example is a temperature loop (outer) commanding a flow loop (inner). Tune the inner loop first, then the outer loop.

```pascal
// Outer loop: temperature, output in percent
"PID_Outer"(Setpoint := "Rcp.TempSetpoint",
            Input    := "Proc.Temp",
            Output   => #outerOut);

// Scale outer output (0..100 %) into the engineering range of the inner loop
#innerSetpoint := "Cfg.FlowMin" + (#outerOut / 100.0) * ("Cfg.FlowMax" - "Cfg.FlowMin");

// Inner loop: flow
"PID_Inner"(Setpoint := #innerSetpoint,
            Input    := "Proc.Flow",
            Output   => "Valve.Command");
```

**Feed-forward.** Use the `Disturbance` input to add a measured disturbance (for example, load or ambient change) directly to the output so that the controller reacts before the process value moves.

**Split-range (heating and cooling).** Use `PID_Temp`, or use one PID_Compact whose output is mapped by program logic to a heating actuator above 50 percent and to a cooling actuator below 50 percent.

#### PID Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output stuck at a limit | Integral windup, or a limit that cannot be met | Check the actuator and the output limits. Enable anti-windup behavior and review the setpoint. |
| Oscillation | Gain too high or sample time too slow | Reduce gain, lengthen integral time, re-tune |
| Slow approach, large overshoot | Integral time too long or too short | Re-tune with a clean step response |
| Control acts in the wrong direction | Inverted logic setting missing for cooling processes | Enable the invert-control option |
| `Error` raised on startup | Process value outside the configured limits | Check scaling and the analog input range. `ErrorBits` holds the cause. |
| Wire-break error | The analog module reports an out-of-range raw value | Check the sensor wiring and the module diagnostics |
| Tuning aborts | Process unstable, setpoint moved, or conditions not met | Stabilize the process, hold the setpoint, retry |

For the meaning of individual bits in `ErrorBits`, refer to the online help of the instruction version in use.

**Key Points**

- Always call the PID instruction in a cyclic interrupt OB with a fixed cycle. Calling it in OB1, whose cycle time varies, distorts the sample time.
- Scale analog inputs and outputs consistently, because wrong scaling is the most common cause of poor loop behavior.
- Protect the process by configuring sensible process value limits and a safe substitute output value.
- Record tuned parameters in the project and after a process change repeat the tuning.

---

### Motion Control

#### Motion Technology Objects

| Technology Object | Purpose |
| --- | --- |
| `TO_SpeedAxis` | Speed-controlled axis with no position control (for example a conveyor motor) |
| `TO_PositioningAxis` | Position-controlled axis with limits, homing and positioning functions |
| `TO_SynchronousAxis` | Axis with gearing and camming to a leading axis. [Unverified] Associated with S7-1500 and Technology CPU support, so check the support table. |
| `TO_ExternalEncoder` | Encoder that is not part of a drive, used for position feedback or as a leading value |
| `TO_MeasuringInput` | Captures an axis or encoder position on a fast input edge, for example for registration marks |
| `TO_OutputCam` / `TO_CamTrack` | Position-based switching of outputs |

#### Drive Connection Options

| Interface | Command Sent to Drive | Typical Use |
| --- | --- | --- |
| PTO (Pulse Train Output) | Pulse and direction, A/B phase or up/down pulses on fast transistor outputs | Stepper drives and servo drives with pulse input. Control is typically open loop with no actual position from the drive. |
| Analog output | Speed setpoint, for example $\pm 10$ V, plus an encoder connected to the controller | Analog servo or inverter drives. The controller closes the position loop. |
| PROFIdrive over PROFINET or PROFIBUS | Speed setpoint and status words in a standard telegram | Modern servo drives. Telegrams that include encoder values allow closed-loop position control in the CPU. |

On S7-1200, **PTO outputs require transistor (DC) outputs.** Relay outputs cannot be used for pulse trains. [Unverified] Maximum pulse frequencies depend on the CPU model and on whether onboard outputs or a signal board is used, so check the data sheet.

#### Axis Configuration Areas

| Area | Typical Parameters |
| --- | --- |
| General | Axis type, measuring unit (mm, m, in, degrees, revolutions), modulo setting for rotary axes |
| Drive and encoder | Hardware interface, enable and drive-ready signals, encoder type and resolution |
| Mechanics | Leadscrew pitch, motor-to-load gear ratio, pulses per motor revolution (PTO) |
| Position limits | Hardware limit switch inputs and levels, software limit positions |
| Dynamics | Maximum velocity, start and stop velocity, acceleration, deceleration, emergency stop deceleration, jerk |
| Homing | Active or passive homing, reference switch input, approach direction, approach and reference velocities, home position offset |
| Monitoring | Positioning window, tolerance time, following error limits, standstill signal |
| Position control | Position loop gain $K_v$ for closed-loop drives |

#### Mechanical Scaling Example

For a PTO-driven stepper axis:

- Motor: 200 full steps per revolution with 16-fold microstepping gives 3200 pulses per revolution.
- Leadscrew pitch: 5 mm per revolution.

$$\text{Pulses per mm} = \frac{3200}{5} = 640$$

At a required travel velocity of $100\ \text{mm/s}$, the pulse frequency is

$$f = 640 \times 100 = 64{,}000\ \text{Hz} = 64\ \text{kHz}$$

This must stay below the maximum frequency of the pulse output used. If it does not, reduce the microstepping or the velocity.

#### Motion Profiles

Positioning moves follow either a **trapezoidal** velocity profile (constant acceleration) or a **jerk-limited (S-curve)** profile (constant jerk phases), which reduces mechanical shock.

(svg_diagram) Trapezoidal and jerk-limited velocity profiles:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Velocity Profile Comparison (svg_diagram)">
<title>Velocity Profile Comparison (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<line x1="60" y1="250" x2="600" y2="250" />
<line x1="60" y1="250" x2="60" y2="40" />
<polyline points="60,250 200,70 400,70 540,250" />
<path d="M 60 250 C 140 250 120 70 200 70 L 400 70 C 480 70 460 250 540 250" stroke-dasharray="6 4" />
<line x1="60" y1="70" x2="200" y2="70" stroke-dasharray="2 4" />
<line x1="200" y1="70" x2="200" y2="250" stroke-dasharray="2 4" />
<line x1="400" y1="70" x2="400" y2="250" stroke-dasharray="2 4" />
</g>
<g fill="currentColor" font-family="monospace" font-size="13" text-anchor="middle">
<text x="320" y="24" font-size="15" font-weight="bold">Velocity profile (svg_diagram)</text>
<text x="35" y="75">v_max</text>
<text x="130" y="270">t_acc</text>
<text x="300" y="270">t_cruise</text>
<text x="470" y="270">t_dec</text>
<text x="600" y="270">time</text>
<text x="85" y="50">velocity</text>
<text x="300" y="100">Solid: trapezoidal</text>
<text x="300" y="118">Dashed: jerk-limited</text>
</g>
</svg>

**Trapezoidal timing.** For a move of distance $s$ with maximum velocity $v$ and symmetric acceleration and deceleration $a$:

- If $s \ge \dfrac{v^2}{a}$, the axis reaches full speed and the total time is



  $$t = \frac{s}{v} + \frac{v}{a}$$
- If $s < \dfrac{v^2}{a}$, the profile is triangular with peak velocity $v_p = \sqrt{s\,a}$ and total time



  $$t = 2\sqrt{\frac{s}{a}}$$

**Worked example** with $v = 100\ \text{mm/s}$ and $a = 500\ \text{mm/s}^2$:

- A 200 mm move: $v^2/a = 20$ mm, so the axis reaches full speed and $t = 2 + 0.2 = 2.2$ s.
- A 15 mm move: $15 < 20$, so the profile is triangular with $v_p \approx 86.6\ \text{mm/s}$ and $t \approx 0.35$ s.

#### Motion Control Instructions

Motion instructions follow the PLCopen model. The common interface for command instructions is `Axis` (reference to the TO), `Execute` (rising edge starts the job), and the status outputs `Done`, `Busy`, `CommandAborted`, `Error`, `ErrorID` and `ErrorInfo`.

| Instruction | Purpose | Trigger |
| --- | --- | --- |
| `MC_Power` | Enables or disables the axis | `Enable` (level) |
| `MC_Reset` | Acknowledges errors and restarts the axis | `Execute` |
| `MC_Home` | Sets or finds the reference position | `Execute` |
| `MC_Halt` | Stops the axis with the configured deceleration | `Execute` |
| `MC_MoveAbsolute` | Moves to an absolute position | `Execute` |
| `MC_MoveRelative` | Moves by a relative distance | `Execute` |
| `MC_MoveVelocity` | Moves at a constant velocity | `Execute` |
| `MC_MoveJog` | Jogs forward or backward while a jog input is held | `JogForward` / `JogBackward` |
| `MC_CommandTable` | Runs a sequence of motion commands from a table | `Execute` |
| `MC_ChangeDynamic` | Changes acceleration, deceleration or jerk at runtime | `Execute` |
| `MC_ReadParam` / `MC_WriteParam` | Reads or writes axis parameters at runtime | `Execute` |
| `MC_MeasuringInput` | Captures a position on an input edge | `Execute` |
| `MC_OutputCam` / `MC_CamTrack` | Position-based switching of outputs | `Execute` |
| `MC_GearIn` / `MC_CamIn` | Synchronous operation with a leading axis | `Execute` |

[Unverified] Availability of individual instructions depends on the CPU family, the TO type and the Motion Control version.

**`MC_Power` parameters (typical):**

| Parameter | Values |
| --- | --- |
| `StartMode` | 0 = velocity-controlled, 1 = position-controlled |
| `StopMode` | 0 = emergency stop, 1 = immediate stop, 2 = emergency stop with jerk control |

**`MC_Home` modes (typical):**

| Mode | Meaning |
| --- | --- |
| 0 | Direct homing, absolute: sets the position to the given value |
| 1 | Direct homing, relative: shifts the position by the given value |
| 2 | Passive homing: the axis is homed when it passes the reference signal during another motion |
| 3 | Active homing: the axis searches for the reference signal on its own |

Further modes exist for absolute encoder adjustment.

#### Behavior of Command Instructions

- `Execute` is **edge-triggered**. Keep it high until `Done`, `Error` or `CommandAborted` is reported. Setting it low re-arms the instruction.
- A new motion job on the same axis generally **aborts** the job that is running. The aborted instruction reports `CommandAborted`.
- Each instruction call needs its **own instance**. Never share an instance between several call sites.
- Call motion instructions **unconditionally every cycle**. Skipping a call while a job is active can leave the job in an undefined state from the program's point of view.

```mermaid
flowchart TD
    A["Enable axis with MC_Power"] --> B{"Axis error?"}
    B -- "Yes" --> C["MC_Reset"]
    C --> A
    B -- "No" --> D{"Axis homed?"}
    D -- "No" --> E["MC_Home"]
    E --> F["Axis ready"]
    D -- "Yes" --> F
    F --> G["MC_MoveAbsolute, MC_MoveRelative, MC_MoveVelocity, or MC_MoveJog"]
    G --> H{"Done or Error?"}
    H -- "Done" --> F
    H -- "Error" --> C
```

**Example: Axis Sequence Block (SCL)**

```pascal
FUNCTION_BLOCK "FB_AxisSequence"
VAR_INPUT
    enable    : Bool;
    reset     : Bool;
    homeCmd   : Bool;
    moveCmd   : Bool;
    targetPos : LReal;
    velocity  : LReal;
END_VAR
VAR_OUTPUT
    ready   : Bool;
    busy    : Bool;
    fault   : Bool;
    errorId : Word;
END_VAR
VAR
    mcPower : MC_Power;
    mcReset : MC_Reset;
    mcHome  : MC_Home;
    mcMove  : MC_MoveAbsolute;
END_VAR

BEGIN
    // All motion instructions are called unconditionally every cycle
    #mcPower(Axis := "Axis_1", Enable := #enable, StartMode := 1, StopMode := 0);

    #mcReset(Axis := "Axis_1", Execute := #reset, Restart := FALSE);

    // Active homing (mode 3)
    #mcHome(Axis    := "Axis_1",
            Execute := #homeCmd AND #mcPower.Status,
            Position := 0.0,
            Mode    := 3);

    // Absolute positioning, only when powered and homed
    #mcMove(Axis     := "Axis_1",
            Execute  := #moveCmd AND #mcPower.Status AND "Axis_1".StatusBits.HomingDone,
            Position := #targetPos,
            Velocity := #velocity);

    // Aggregate status
    #fault := #mcPower.Error OR #mcReset.Error OR #mcHome.Error OR #mcMove.Error
              OR "Axis_1".StatusBits.Error;
    #busy  := #mcHome.Busy OR #mcMove.Busy;
    #ready := #mcPower.Status AND NOT #fault AND "Axis_1".StatusBits.HomingDone;

    IF #mcMove.Error THEN
        #errorId := #mcMove.ErrorId;
    ELSIF #mcHome.Error THEN
        #errorId := #mcHome.ErrorId;
    ELSIF #mcPower.Error THEN
        #errorId := #mcPower.ErrorId;
    ELSE
        #errorId := W#16#0;
    END_IF;
END_FUNCTION_BLOCK
```

This block references one specific axis directly. For reuse across several axes, pass the axis through a block parameter of the matching technology object type, subject to the parameter sections your TIA Portal version allows. [Unverified]

#### Position Control and Following Error

On closed-loop axes the CPU runs a position controller with gain $K_v$. In steady motion the following error is approximately

$$e = \frac{v}{K_v}$$

where $v$ is the velocity. A higher $K_v$ reduces the error but can make the loop oscillate if the drive or mechanics are not stiff enough. [Unverified] The units of $K_v$ depend on the configuration and the drive interface.

#### External Encoders, Measuring Inputs and Cams

- **External encoder:** provides the position of a mechanical element that is not driven by a controlled axis. It can serve as a position source for monitoring or as a leading value.
- **Measuring input:** captures the position of an axis or encoder when a fast input changes state, so that registration marks or product edges are measured with a precision independent of the program scan.
- **Output cam and cam track:** switch an output when the axis position enters or leaves a defined range, again with timing independent of the scan.

#### Synchronous Operation and Kinematics

Synchronous operation couples a follower axis to a leading axis through a gear ratio or a cam profile. Kinematics objects coordinate several axes for path motion. [Unverified] These functions are tied to specific CPU families and licenses, particularly the Technology CPU family, so confirm availability before design.

#### Motion Diagnostics

| Tool | Use |
| --- | --- |
| Commissioning editor | Moves the axis manually, runs homing, and checks the dynamics without the user program |
| Diagnostics editor | Shows status flags, active errors and warnings, and the reason for the last error |
| TO data block | Online monitoring of tags such as `ActualPosition`, `ActualVelocity` and `StatusBits` |
| Trace | Records position, velocity and following error against time to tune dynamics |

#### Motion Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Instruction not called every cycle | Jobs stall or do not complete | Call unconditionally and drive only `Execute` conditionally |
| `Execute` not re-armed | New command ignored | Reset `Execute` after `Done`, `Error` or `CommandAborted` |
| Absolute move before homing | Error or refusal | Check `HomingDone` before commanding absolute moves |
| Relay outputs used for PTO | No motion | Use transistor outputs for pulse trains |
| Hardware limit switch wired with the wrong logic | Axis does not move, or the limit is not detected | Use normally closed (wire-break safe) limit switches and match the configured level |
| Pulse frequency above the output limit | Missed steps or errors | Recalculate the maximum velocity from the pulses per unit |
| One axis commanded from several priority classes | Unexpected aborts | Command each axis from a single program location |
| Testing on a loaded machine | Collision risk | Commission with the axis unloaded and with safety functions active |

**Key Points**

- Commission in this order: configuration, enable, jog, homing, positioning, then dynamics tuning.
- Treat the Commissioning editor as a direct control path. Make sure the area is safe before using it.
- Safety functions such as safe torque off belong in the drive or a safety controller, not in the technology object.

---

### Counting and Measuring

#### High-Speed Counter Concepts

A high-speed counter (HSC) evaluates fast pulse signals **in hardware**, independent of the program scan. It can count pulses faster than a normal digital input can be sampled and can trigger actions on defined counts.

| Function | Description |
| --- | --- |
| Counting | Single-phase (count up or down with a direction input), two-phase (separate up and down pulses), or A/B quadrature |
| Frequency measurement | Pulse frequency over a selectable measuring interval |
| Period measurement | Time between pulses, better resolution at low frequencies |
| Gate control | Hardware or software gate to enable or inhibit counting |
| Capture | Latches the counter value on an input edge |
| Synchronization | Resets or presets the counter on a reference pulse such as an encoder zero mark |
| Compare | Triggers an output or a hardware interrupt at a defined counter value |
| Count limits | Upper and lower limits with defined behavior on reaching them |

#### Encoder Evaluation Math

For an incremental quadrature encoder with $PPR$ pulses per revolution, the number of counts per revolution depends on the edge evaluation factor $k$ (1, 2 or 4):

$$N_{rev} = k \cdot PPR$$

For a rotation speed $n$ in rpm, the counting frequency is

$$f = \frac{n}{60}\, N_{rev}$$

**Worked example.** An encoder with $PPR = 1024$ and 4-fold evaluation gives $N_{rev} = 4096$. At 3000 rpm:

$$f = \frac{3000}{60} \times 4096 = 204{,}800\ \text{Hz}$$

The counter hardware and the input filters must support this frequency.

**Speed from counts.** Counting $\Delta N$ pulses during a gate time $T_g$ gives

$$n = \frac{\Delta N}{N_{rev}\, T_g} \times 60\ \text{rpm}$$

The measurement resolution is one count, so with $N_{rev} = 4096$ and $T_g = 0.1$ s, the resolution is

$$\frac{60}{4096 \times 0.1} \approx 0.146\ \text{rpm}$$

A longer gate time improves resolution but slows the response.

**Linear position.** For a leadscrew with a 10 mm pitch and 4096 counts per revolution, one count corresponds to

$$\frac{10}{4096} \approx 0.00244\ \text{mm}$$

#### Hardware Options

[Unverified] Frequency limits and channel counts vary by module and by version, so always check the data sheet.

| Platform | Counting Hardware |
| --- | --- |
| S7-1200 | Onboard HSC channels on the CPU inputs, optional signal board inputs with higher frequency. Frequency depends on the CPU model and the input group. |
| S7-1500 compact CPUs | Integrated counting channels on the onboard inputs |
| S7-1500 and ET 200SP | Technology modules such as TM Count (for counter signals) and TM PosInput (for incremental encoders and SSI absolute encoders) |

An **SSI absolute encoder** delivers its position as a serial digital value, so no homing is needed. It is read through a position input module and a corresponding technology object.

#### High-Speed Counter Technology Object

On supported CPUs and modules, a counter is configured as a **High_Speed_Counter** technology object. The configuration covers the operating mode (count, frequency, period), the signal type, the evaluation factor, gate and capture behavior, synchronization, compare values and the hardware interrupts. The object's data block exposes counting values and status for the program. [Unverified] The exact tag and instruction parameter names depend on the TIA Portal version and the module, so refer to the online help.

**Example: Controlling an S7-1200 Onboard HSC with CTRL_HSC (SCL)**

`CTRL_HSC` changes the direction, the current value, the reference value or the measuring period of an onboard HSC from the program. It is a function block with an instance data block.

```pascal
// hsc is the hardware identifier of the configured HSC (symbolic name from device constants)
"CTRL_HSC_1_DB"(hsc        := "Local~HSC_1",
                DIR        := TRUE,     // enable a direction change
                CV         := FALSE,    // enable a current value change
                RV         := FALSE,    // enable a reference value change
                PERIOD     := FALSE,    // enable a period change
                NEW_DIR    := 1,        // 1 = count up
                NEW_CV     := 0,
                NEW_RV     := 0,
                NEW_PERIOD := 0);

// The current count is read from the input address assigned to the HSC (for example ID1000)
#currentCount := "HSC1_Count";
```

The `HSC1_Count` tag maps to the HSC input address configured in the hardware configuration. The count in the process image is a snapshot taken per program cycle. Reading the peripheral address directly with the `:P` suffix can return a more current value. [Unverified] Support for this approach depends on the module.

#### Using Hardware Interrupts

A compare event or a capture event can trigger a **hardware interrupt OB** (such as OB40), which interrupts the cyclic program and runs a short handler immediately. Keep the handler short, for example to latch a value or set a flag, because a long handler delays the cyclic program.

#### Counting Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Input filter time too long | Pulses are filtered out and counts are lost | Set the input filter to suit the maximum frequency |
| A and B signals swapped | Count direction reversed | Swap the wiring or invert the direction in the configuration |
| Using a standard digital input for a fast signal | Missed pulses | Use a dedicated HSC channel or a technology module |
| Count read only from the process image in a slow cycle | Value is stale for fast events | Use capture or compare functions, or read the peripheral address |
| Counter overflow ignored | Wrap-around errors | Use the count limits, or handle wrap-around in the program |
| Encoder frequency above the module limit | Counts lost | Recalculate $f$ with the evaluation factor and check the data sheet |

**Key Points**

- Use hardware functions (capture, compare, gate, sync) for anything time-critical, and use the program only to supervise and configure.
- Match the signal type of the encoder (for example 24 V, 5 V differential, or SSI) to the input module.

---

### Integration Patterns

#### Layered Program Structure

```text
OB30 (Cyclic interrupt, 100 ms)
 ├─ PID_Compact_Temp        temperature loop
 └─ PID_Compact_Pressure    pressure loop
OB1 (Main)
 ├─ FB_AxisSequence         MC_Power, MC_Home, MC_MoveAbsolute
 ├─ FB_Registration         MC_MeasuringInput with product mark
 └─ FB_SpeedMonitor         High_Speed_Counter frequency evaluation
OB40 (Hardware interrupt)
 └─ Capture or compare event handler (short)
```

#### Typical Combined Application: Cut-to-Length Line

- A **positioning axis** feeds material to a target length.
- A **measuring input** captures the position of a registration mark to correct the feed length.
- A **high-speed counter** measures the speed of an auxiliary roller encoder.
- A **PID_Compact** instance controls the temperature of a heated tool.

The program uses a state machine (for example an SCL `CASE` structure) for the sequence and delegates the actual control functions to the technology objects.

---

### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Hardware configured, firmware and TIA Portal versions confirmed against the support table |
| 2 | TO created, hardware interface and scaling configured |
| 3 | Download completed, and TO restarted if the TO requires it |
| 4 | Sensor and actuator polarity verified (limit switches, encoder direction, analog ranges) |
| 5 | PID: process value limits and output limits set, substitute value safe |
| 6 | Motion: enable, jog at low velocity, homing, then positioning with the axis unloaded |
| 7 | Counting: signal levels, edge evaluation, direction and filter times verified with a manually turned encoder |
| 8 | Tuning and trace recorded, parameters uploaded and archived |
| 9 | Error and diagnostic handling tested (wire break, limit switch, drive fault) |

---

### Best Practices

- Keep the **technology object name** meaningful (for example `Axis_Feeder`, `PID_Zone1`) because it appears in tags, diagnostics and the HMI.
- Wrap each TO in a **function block** that exposes a small, consistent interface (enable, command, status, error), so that machine code does not call low-level instructions directly.
- Provide **HMI access** to key tags: PID mode, setpoint, process value, output, axis position, status and error codes.
- Handle **errors explicitly**: map `ErrorID` and `ErrorBits` to alarm texts, and require a deliberate operator or program reset.
- **Document** all scaling assumptions (units, ranges, pulses per unit) next to the configuration.
- Review the **cycle time and OB priorities** whenever PID, motion and counting are used together, so that cyclic interrupts and motion tasks do not starve each other.
- Test with **PLCSIM or PLCSIM Advanced** where the TO is supported in simulation, and confirm on real hardware. [Unverified] Simulation support differs by technology object and version.

**Conclusion**

Technology objects turn complex real-time control functions into configurable building blocks. PID objects deliver tuned closed-loop control with built-in protection. Motion objects provide PLCopen-style positioning, homing and synchronization over PTO, analog or PROFIdrive drive interfaces. Counting objects capture fast signals in hardware with compare, capture and gating functions. The reliable pattern is the same for all three: configure carefully, call the instructions in the right OB every cycle, handle errors deliberately, and commission step by step. Support for specific objects, parameters and limits varies by CPU, firmware and TIA Portal version, so verify these against the documentation for your target hardware.

**Hands-On Exercises**

1. Create a `PID_Compact` object for a simulated first-order process in a cyclic interrupt OB. Run pretuning and fine tuning, then record a setpoint step with Trace and compare overshoot before and after tuning.
2. Build the `FB_AxisSequence` block for a positioning axis. Add an error acknowledgment path, then test abort behavior by starting a second move while the first is active.
3. Calculate the pulses per millimeter and the maximum pulse frequency for your own motor, gearbox and leadscrew data. Check whether the result fits within the pulse output limit of your CPU.
4. Configure a high-speed counter for an A/B encoder with 4-fold evaluation. Verify the count direction by turning the encoder by hand, then compute the speed in rpm from the count change over a 100 ms gate.
5. Build a cascade of two PID_Compact instances (outer temperature, inner flow) and tune the inner loop first.

**Related Topics**

- Cyclic interrupt, hardware interrupt and MC-Servo/MC-Interpolator organization blocks
- PROFIdrive telegrams, drive commissioning and encoder interfaces
- PROFINET isochronous real-time and application cycle configuration
- Cam profiles, electronic gearing and kinematics on Technology CPUs
- Analog signal scaling, wire-break detection and module diagnostics
- Trace, logic analyzer and technology object diagnostics
- Safety functions for drives (safe torque off, safe limited speed) and F-CPUs
- PLCSIM and PLCSIM Advanced for virtual commissioning of technology objects
- HMI integration with technology object tags and alarm handling