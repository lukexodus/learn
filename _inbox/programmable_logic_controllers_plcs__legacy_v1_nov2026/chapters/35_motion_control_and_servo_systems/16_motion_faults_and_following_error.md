## Motion Faults and Following Error


A **motion fault** is any condition in a servo or motion-control system that the controller, drive, or safety logic detects as abnormal and that forces an axis to stop, disable, or degrade its performance. **Following error** (also called position error or tracking error) is the difference between where an axis was commanded to be and where it actually is. It is the single most important health indicator of a position-controlled axis: it is the input to the position loop, a diagnostic signal for nearly every mechanical and electrical problem, and the quantity most commonly monitored to trigger a fault.

This reference covers the definition and mathematics of following error, its sources, the fault taxonomy in PLC-based motion systems, fault detection mechanisms and thresholds, drive and controller fault handling, PLCopen error and state behavior, stop categories, diagnostics and trace analysis, recovery programming, and preventive practice.

> Disclaimer: Fault names, error codes, parameter names, and default behaviors differ among drive and controller vendors and firmware versions. Numeric values (gains, thresholds, times) are typical or illustrative. Function block names follow PLCopen conventions. Verify details in the vendor documentation for the platform in use. Safety-related behavior must be validated against the machine's risk assessment.

---

### Following Error Fundamentals

#### Definition

For a commanded (setpoint) position $x_{cmd}(t)$ and an actual (feedback) position $x_{act}(t)$:

$$e(t) = x_{cmd}(t) - x_{act}(t)$$

Sign conventions differ by vendor (some define $e = x_{act} - x_{cmd}$). Always confirm the sign before interpreting traces, since the sign indicates whether the axis lags or leads in a given direction.

| Term | Meaning |
| --- | --- |
| **Following error (dynamic)** | Error that exists while the axis is moving; a normal consequence of finite loop gain and system lag |
| **Steady-state following error** | Error at constant velocity |
| **Positioning error (in-position error)** | Error at standstill after a move completes |
| **Tracking error in synchronized motion** | Difference between the slave's actual position and the position dictated by its master relationship |
| **Contour error** | Perpendicular distance from the actual position to the desired path in multi-axis motion |
| **Lag** | The time-equivalent of following error: $t_{lag} = e/v$ |

#### Why a Following Error Exists

A position loop is a feedback loop: the drive generates a velocity or torque command in proportion to the error, so a nonzero error is required to produce any motion. In a simple cascaded system with a proportional position loop (gain $K_v$, units 1/s) around an ideal velocity loop, the velocity command is:

$$v_{cmd} = K_v\,e$$

At constant velocity $v$, the error settles to:

$$e_{ss} = \frac{v}{K_v}$$

For $v = 500\,\text{mm/s}$ and $K_v = 50\,\text{s}^{-1}$, $e_{ss} = 10\,\text{mm}$. The equivalent time lag is $t_{lag} = 1/K_v = 20\,\text{ms}$, independent of speed. The loop therefore behaves like a pure delay of $1/K_v$ for slow signals, and a higher $K_v$ means smaller error and smaller lag.

#### Position Loop Transfer Function

With an ideal velocity loop and a proportional position gain, the closed-loop position response is first-order:

$$\frac{X_{act}(s)}{X_{cmd}(s)} = \frac{K_v}{s + K_v}$$

The error transfer function is:

$$\frac{E(s)}{X_{cmd}(s)} = \frac{s}{s + K_v}$$

This shows that the error is proportional to the derivative of the command at low frequencies: following error scales with velocity (and with acceleration when the velocity loop's own dynamics are included). For a ramp input, $e_{ss} = v/K_v$; for a constant-acceleration input $a$, the error grows without bound in this simple type-1 loop unless an integrator or feedforward is added.

#### Effect of Feedforward

Feedforward injects a model-based estimate of the required drive command, so feedback only has to correct modeling error. With velocity feedforward gain $K_{vff}$ (nominally 1.0, meaning 100%):

$$v_{cmd} = K_{vff}\,\dot{x}_{cmd} + K_v\,e$$

The steady-state error at constant velocity becomes:

$$e_{ss} = \frac{(1 - K_{vff})\,v}{K_v}$$

With $K_{vff} = 1$ the ideal error is zero. Real systems keep a small residual from loop delay, filtering, and mismatch. Acceleration feedforward $K_{aff}$ adds torque for the inertia:

$$\tau_{ff} = K_{aff}\,\ddot{x}_{cmd}, \qquad K_{aff} \approx J_{total}$$

where $J_{total}$ is the total inertia reflected at the motor. A friction term $\tau_{fric}\,\text{sgn}(\dot{x}_{cmd})$ can be added to compensate for Coulomb friction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Cascaded servo loop with feedforward and following error (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Cascaded servo loop with feedforward and following error (svg_diagram)</text>
<rect x="20" y="100" width="90" height="50" rx="5" fill="#fff2cc" stroke="#555555" />
<text x="65" y="122" text-anchor="middle" font-size="11" fill="#111111">Trajectory</text>
<text x="65" y="138" text-anchor="middle" font-size="11" fill="#111111">generator</text>
<circle cx="190" cy="125" r="14" fill="#ffffff" stroke="#555555" stroke-width="1.5" />
<text x="190" y="130" text-anchor="middle" font-size="14" fill="#111111">+</text>
<rect x="240" y="100" width="90" height="50" rx="5" fill="#cfe2f3" stroke="#1f4e79" />
<text x="285" y="121" text-anchor="middle" font-size="11" fill="#111111">Position loop</text>
<text x="285" y="137" text-anchor="middle" font-size="11" fill="#111111">Kv (P)</text>
<circle cx="370" cy="125" r="14" fill="#ffffff" stroke="#555555" stroke-width="1.5" />
<text x="370" y="130" text-anchor="middle" font-size="14" fill="#111111">+</text>
<rect x="420" y="100" width="90" height="50" rx="5" fill="#d9ead3" stroke="#38761d" />
<text x="465" y="121" text-anchor="middle" font-size="11" fill="#111111">Velocity loop</text>
<text x="465" y="137" text-anchor="middle" font-size="11" fill="#111111">PI</text>
<rect x="550" y="100" width="90" height="50" rx="5" fill="#d9ead3" stroke="#38761d" />
<text x="595" y="121" text-anchor="middle" font-size="11" fill="#111111">Current loop</text>
<text x="595" y="137" text-anchor="middle" font-size="11" fill="#111111">and motor</text>
<rect x="670" y="100" width="90" height="50" rx="5" fill="#f4cccc" stroke="#990000" />
<text x="715" y="121" text-anchor="middle" font-size="11" fill="#111111">Mechanics</text>
<text x="715" y="137" text-anchor="middle" font-size="11" fill="#111111">and encoder</text>
<line x1="110" y1="125" x2="174" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<line x1="204" y1="125" x2="238" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<line x1="330" y1="125" x2="354" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<line x1="384" y1="125" x2="418" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<line x1="510" y1="125" x2="548" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<line x1="640" y1="125" x2="668" y2="125" stroke="#1f4e79" stroke-width="2" marker-end="url(#fe1)" />
<text x="222" y="116" text-anchor="middle" font-size="11" fill="#c55a11">e</text>
<path d="M715,150 L715,230 L190,230 L190,141" fill="none" stroke="#c55a11" stroke-width="2" marker-end="url(#fe2)" />
<text x="450" y="248" text-anchor="middle" font-size="11" fill="#c55a11">Position feedback (x_act); e = x_cmd - x_act</text>
<path d="M65,100 L65,60 L370,60 L370,111" fill="none" stroke="#38761d" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#fe1)" />
<text x="220" y="52" text-anchor="middle" font-size="11" fill="#38761d">Velocity and acceleration feedforward</text>
<text x="390" y="290" text-anchor="middle" font-size="11" fill="#555555">The following error e is the input of the position loop and the quantity monitored by the fault logic.</text>
</svg>

#### Typical Magnitudes

| Scenario | Typical following error | Notes |
| --- | --- | --- |
| High-performance servo with full feedforward | Microns to tens of microns during motion | Limited by model accuracy |
| General-purpose servo, modest feedforward | Fractions of a millimeter | Depends on tuning and speed |
| Position loop only, no feedforward | $v/K_v$ (may be several mm) | Proportional to speed |
| Standstill after settling | Within encoder counts of zero | Hold requires some integral or stiffness |

---

### Sources of Following Error

#### Classification

| Category | Source | Characteristic signature |
| --- | --- | --- |
| **Command-related** | Aggressive profile (high accel, jerk), step changes in setpoint | Large error peaks at acceleration and deceleration |
| **Tuning-related** | Low position gain, no feedforward, unstable or oscillatory loop | Error proportional to velocity; sustained oscillation if unstable |
| **Load-related** | Heavier payload, higher inertia, process force | Error scales with load; changes with recipe |
| **Mechanical** | Friction, backlash, compliance, belt stretch, binding, misalignment | Error varying with position; reversal spikes; periodic components |
| **Electrical** | Current limit reached, supply droop, motor saturation, phase or wiring faults | Error grows when torque demand hits limit; clipping of current trace |
| **Feedback** | Encoder noise, resolution limits, signal loss, EMI | Random spikes, jumps, noise at standstill |
| **Timing** | Network jitter, missed cycles, controller overrun, clock mismatch | Error proportional to speed, occasional bursts |
| **Thermal** | Motor or drive derating, friction change | Slow drift in error over time |
| **Collision / obstruction** | Axis blocked | Rapid error growth with torque at its limit |

#### Torque Limit Saturation

If the commanded acceleration requires more torque than the drive or motor can deliver, the axis cannot follow the command. The required peak torque is:

$$\tau_{req} = J_{total}\,a_{cmd} + \tau_{fric} + \tau_{load}$$

When $\tau_{req}$ exceeds the available torque $\tau_{max}(\omega)$ (which falls with speed above base speed, following the motor's torque-speed curve and the bus voltage), the current loop saturates and following error grows. This is the most common reason that a following error fault appears only during the fastest moves or when a heavier part is introduced.

**Example**: a motor with $\tau_{max} = 4.0\,\text{N·m}$ drives a total inertia $J = 6\times10^{-4}\,\text{kg·m}^2$ with friction torque $0.3\,\text{N·m}$. The maximum achievable acceleration is:

$$\alpha_{max} = \frac{\tau_{max} - \tau_{fric}}{J} = \frac{4.0 - 0.3}{6\times10^{-4}} = 6167\,\text{rad/s}^2$$

A profile that demands $8000\,\text{rad/s}^2$ cannot be followed, and the error grows during the acceleration phase until the move ends and the axis catches up (or a following error limit trips).

#### Backlash and Compliance

A drive train with backlash $b$ shows a dead zone: the motor must traverse $b$ before the load moves, so on reversal, the load-side error momentarily equals the backlash. Compliance (finite stiffness $k$) between motor and load gives a position difference under force $F$:

$$\Delta x = \frac{F}{k}$$

Motor-side feedback hides this difference. Load-side (dual-loop) feedback exposes it, which is why a load-side encoder can show a larger error than the motor encoder for the same move.

#### Quantization

Position resolution $\Delta x_{min}$ (one encoder count, scaled) bounds the smallest observable error. Velocity derived from position differences over cycle time $T_c$ has resolution:

$$\Delta v_{min} = \frac{\Delta x_{min}}{T_c}$$

At low speeds this quantization can cause visible velocity ripple and limit-cycle behavior with high gains.

---

### Following Error Monitoring and Fault Detection

#### Fixed Following Error Limit

The simplest supervision compares the absolute error with a fixed limit $e_{max}$ and trips a fault after a debounce time $t_{deb}$:

$$|e(t)| > e_{max} \ \text{for} \ t \ge t_{deb} \ \Rightarrow \ \text{Following Error Fault}$$

The limit must exceed the largest legitimate error under worst-case operation (fastest profile, heaviest load, with margin), but should be small enough to detect a collision or loss of control before damage occurs.

**Setting the limit**: measure the peak error during normal operation at maximum speed and acceleration; typical practice is to set the limit at two to three times the observed peak, then check that the resulting excursion before the fault triggers (at maximum speed) is mechanically acceptable:

$$x_{excursion} \approx v_{max}\,(t_{deb} + t_{react})$$

where $t_{react}$ is the drive's reaction time to the fault (stop initiation).

#### Velocity-Dependent (Dynamic) Limit

Because normal error scales with speed, a fixed limit set for the maximum speed is loose at low speeds, where a stall would go undetected until the error becomes large. A dynamic limit follows the commanded speed:

$$e_{lim}(t) = e_{min} + K_{lim}\,|v_{cmd}(t)|$$

with floor $e_{min}$ and slope $K_{lim}$ (typically slightly above $1/K_v$ for a system without feedforward). This tightens supervision at low speed and standstill.

#### Two-Stage Supervision (Warning and Fault)

| Level | Behavior | Use |
| --- | --- | --- |
| **Warning threshold** | Sets a status bit or alarm without stopping | Early indication of degradation, pre-alarm to the HMI |
| **Fault threshold** | Triggers the configured stop reaction | Protect equipment and product |

#### Supervision Windows

Following error supervision should be adapted to the motion state:

- **During moves**: use the dynamic limit or a limit sized for dynamic error.
- **At standstill (in position)**: use a tighter limit, since any drift indicates a loss of holding or a disturbance.
- **During homing, jogging against stops, or torque-limited operation**: relax or disable the limit deliberately, but only for the controlled phase and with other protection active (torque limit, timeout).
- **During synchronization engagement (catch-up)**: allow a temporary larger error while the slave aligns.

#### Other Supervision Functions Related to Position

| Function | Detects | Typical parameter |
| --- | --- | --- |
| **In-position window** | Axis within tolerance of target | Window size and settle time |
| **Standstill monitoring** | Movement when none is commanded | Maximum drift and time |
| **Velocity error limit** | Actual speed deviating from command | Threshold and debounce |
| **Torque or current limit monitoring** | Prolonged operation at the limit (stall, jam) | Threshold and time |
| **Overspeed** | Speed above maximum | Limit as a percentage of rated speed |
| **Position limits (software)** | Travel outside the allowed range | Min and max position |
| **Synchronization error (slave)** | Deviation from master relationship | Threshold and debounce |
| **Skew (gantry)** | Position difference between coupled axes | Skew limit |

---

### Fault Taxonomy

#### Fault Sources by Subsystem

```mermaid
flowchart TD
    F["Motion fault"] --> D["Drive faults"]
    F --> M["Motor and mechanics"]
    F --> FB["Feedback faults"]
    F --> C["Controller and communication"]
    F --> P["Process and application"]
    F --> S["Safety and external"]
    D --> D1["Overcurrent, short circuit"]
    D --> D2["Overvoltage, undervoltage"]
    D --> D3["Overtemperature, I2t overload"]
    D --> D4["Ground fault, phase loss"]
    D --> D5["Braking resistor overload"]
    M --> M1["Motor overtemperature"]
    M --> M2["Jam or collision"]
    M --> M3["Brake failure"]
    M --> M4["Mechanical wear or looseness"]
    FB --> FB1["Encoder signal loss"]
    FB --> FB2["Encoder counting error"]
    FB --> FB3["Battery or multiturn error"]
    FB --> FB4["Resolver or sin-cos amplitude error"]
    C --> C1["Network loss or sync loss"]
    C --> C2["Watchdog timeout"]
    C --> C3["Task overrun"]
    C --> C4["Configuration mismatch"]
    P --> P1["Following error exceeded"]
    P --> P2["Position or velocity limit exceeded"]
    P --> P3["Sync or skew error"]
    P --> P4["Homing failure"]
    S --> S1["E-stop, safety door"]
    S --> S2["STO active"]
    S --> S3["Hardware limit switch hit"]
```

#### Common Faults and Typical Causes

| Fault | Typical causes | First checks |
| --- | --- | --- |
| **Following error exceeded** | Torque limit, jam, tuning, bad feedback, profile too aggressive, load change | Trace of command, actual, error, torque; compare to limit |
| **Overcurrent (hardware)** | Short circuit, motor winding fault, tuning instability, too fast current rise | Motor and cable insulation, phase wiring, current loop gains |
| **Overload (I²t, thermal model)** | Duty cycle beyond rating, mechanical friction rise, undersized motor | RMS torque versus continuous rating, mechanical drag |
| **Overvoltage (DC bus)** | Regenerative energy exceeds absorption, high supply voltage, braking resistor failure | Braking resistor and chopper, deceleration profile, vertical axis lowering |
| **Undervoltage** | Supply sag, loose power connection, upstream breaker trip | Supply voltage during the move, wiring |
| **Overtemperature (drive or motor)** | Poor cooling, high ambient, overload, blocked fan | Temperatures, cooling, duty cycle |
| **Encoder fault** | Cable damage, connector, EMI, supply voltage drop at long cable, contamination | Shield and grounding, supply voltage at encoder, signal quality |
| **Multiturn or battery fault** | Absolute encoder battery low or disconnected | Battery, reference after power loss |
| **Overspeed** | Wrong scaling, runaway, wrong motor data, load driving the motor | Scaling, direction, tuning, external driving (regeneration) |
| **Communication / sync loss** | Cable fault, EMI, switch issue, controller overrun | Network counters, error statistics, task timing |
| **Position limit (hardware or software)** | Wrong target, lost reference, homing error | Target values, home reference, limit switch wiring |
| **Brake fault** | Brake not releasing or not engaging, wiring, supply | Brake voltage, release timing, wear |
| **Safety function active (STO, SS1)** | E-stop, door open, safety controller trip | Safety state, wiring of safety inputs |
| **Phase loss / ground fault** | Supply issue, cable damage, motor insulation failure | Supply phases, insulation resistance |

#### Fault Severity and Reaction Mapping

A well-designed system maps each fault class to a defined reaction with the least disruption that keeps equipment safe:

| Severity | Example faults | Typical reaction |
| --- | --- | --- |
| **Information / warning** | Early following error warning, temperature warning | Log and display; no stop |
| **Minor fault (stop cycle)** | In-position timeout, part not detected | Controlled stop at end of cycle or hold |
| **Axis fault (controlled stop)** | Following error exceeded, overspeed, sync error | Decelerate along a ramp or quick-stop profile, then disable |
| **Drive fault (immediate disable)** | Overcurrent, ground fault, overvoltage, encoder loss | Torque removal (coast) with brake engagement; no controlled deceleration is possible |
| **Safety fault** | E-stop, STO request, safe speed violation | Safety-rated stop function per the stop category |

---

### Stop Categories and Reactions

IEC 60204-1 defines three stop categories for machine stops. Drive-integrated safety functions map to them (see the safety standards for details):

| Category | Description | Typical drive function |
| --- | --- | --- |
| **Stop 0** | Immediate removal of power to the actuators; uncontrolled stop | STO |
| **Stop 1** | Controlled stop with power available to the actuators to stop the machine, then power removed | SS1 |
| **Stop 2** | Controlled stop with power left available to the actuators | SS2 |

#### Reaction Options for a Non-Safety Axis Fault

| Reaction | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Coast (torque off)** | Drive disables output; axis coasts | Always available; no energy needed | Uncontrolled stopping distance; vertical axes need a brake |
| **Dynamic braking** | Motor windings shorted or connected to a resistor | Quick stop without power; independent of control | Stopping torque falls with speed; may be unavailable |
| **Quick stop (ramp)** | Decelerate along a configured fast deceleration profile, then disable | Controlled and short stopping distance | Requires working feedback and power |
| **Halt (ramp, stay enabled)** | Decelerate to standstill and keep the axis enabled | Holds position, allows restart | Axis stays energized |
| **Torque limited stop** | Stop with a reduced torque limit | Protects mechanics (soft collision) | Longer distance |
| **Coordinated group stop** | All coupled axes decelerate with a common profile | Preserves the geometric or kinematic relationship | Needs controller coordination |

**Stopping distance** for a constant-deceleration stop from speed $v$ with deceleration $a_{stop}$, reaction time $t_r$:

$$d_{stop} = v\,t_r + \frac{v^2}{2\,a_{stop}}$$

At $v = 2\,\text{m/s}$, $t_r = 10\,\text{ms}$, $a_{stop} = 20\,\text{m/s}^2$: $d_{stop} = 0.02 + 0.1 = 0.12\,\text{m}$. This distance must be shorter than the available clearance to the mechanical end stop, otherwise a hard impact will occur even with correct fault detection.

#### Brake Coordination on Vertical Axes

For a vertical axis, a drive disable must engage the brake promptly, and the brake release must follow torque establishment:

1. On enable: establish holding torque, then release the brake (brake release delay).
2. On disable or fault: engage the brake, then remove torque after the brake engage time (so the load does not sag).
3. On loss of power: the spring-applied brake engages mechanically.

Mistimed sequences produce sag at enable or a drop at disable. If the brake is applied while the axis moves (fault), it dissipates kinetic energy and wears; brake sizing for dynamic emergency braking is distinct from sizing for holding.

---

### Drive Fault Handling

#### Typical Drive State Machine

A CiA 402 style drive state machine (also used in many vendor-specific equivalents) includes a fault path:

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Stop complete or disable voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    SwitchedOn --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: Reaction completed
    Fault --> SwitchOnDisabled: Fault reset rising edge
```

In the **Fault Reaction Active** state, the drive performs its configured reaction (for example disabling the drive function, slowing down on a ramp, or applying dynamic braking) according to the fault reaction option code (CiA 402 object `0x605E`, where supported). In the **Fault** state the axis is disabled; the controller must clear the cause and issue a fault reset (a rising edge on the reset bit of the control word, bit 7) to return to Switch On Disabled. A reset does not clear a fault whose cause is still present.

Typical CiA 402 related objects for fault diagnosis (names and support vary by device):

| Object | Name | Use |
| --- | --- | --- |
| `0x603F` | Error code | Last drive error code (vendor/standard code) |
| `0x6041` | Statusword | Fault bit (bit 3), warning bit (bit 7), operation enabled, etc. |
| `0x605E` | Fault reaction option code | Reaction when a fault occurs |
| `0x605A` | Quick stop option code | Reaction to a quick stop |
| `0x6065` | Following error window | Threshold for following error (position units) |
| `0x6066` | Following error time out | Debounce time (ms) |
| `0x60F4` | Following error actual value | Current error |
| `0x6067` / `0x6068` | Position window and time | In-position detection |
| `0x6040` | Controlword | Fault reset bit 7, enable/quick stop bits |

The statusword fault pattern `(SW & 0x004F) == 0x0008` indicates the Fault state; the controller reads the error code to decide recovery. Many vendors also provide a fault history buffer (a list of the last faults with time stamps), which is valuable for diagnosing intermittent problems.

#### Fault Reaction Design Principles

- Match the reaction to the physical situation: vertical axis, coupled axes, or high-inertia load usually need a controlled stop where possible, and a brake where not.
- Configure the same reaction type for axes that are mechanically or kinematically coupled, or one axis will continue while the other stops.
- Consider the failure of feedback: a controlled stop depends on valid feedback; if feedback is lost, the only options are torque off with brake or dynamic braking.
- Document the reaction for each fault in the machine's fault matrix, and verify by test.

#### Fault Latching and Reset

Faults are normally **latched**: the fault persists after the cause disappears until an explicit reset. A reset should require operator action (or a defined automatic recovery policy), prevent a restart loop, and be rejected if the cause persists. Automatic restart with counters (for example, tolerating a limited number of transient communication faults per hour) requires careful safety review, because an unintended restart can be hazardous.

---

### PLCopen Error Handling and Axis States

#### Axis State Diagram (PLCopen Part 1)

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Standstill: MC_Power Enable
    Standstill --> Homing: MC_Home
    Standstill --> DiscreteMotion: MC_MoveAbsolute, MC_MoveRelative
    Standstill --> ContinuousMotion: MC_MoveVelocity
    Standstill --> SynchronizedMotion: MC_GearIn, MC_CamIn
    Homing --> Standstill: Done
    DiscreteMotion --> Standstill: Done
    ContinuousMotion --> Standstill: MC_Halt done
    SynchronizedMotion --> Standstill: MC_GearOut, MC_CamOut
    DiscreteMotion --> Stopping: MC_Stop
    ContinuousMotion --> Stopping: MC_Stop
    SynchronizedMotion --> Stopping: MC_Stop
    Stopping --> Standstill: Stop done and Execute low
    Standstill --> ErrorStop: Axis error
    DiscreteMotion --> ErrorStop: Axis error
    ContinuousMotion --> ErrorStop: Axis error
    SynchronizedMotion --> ErrorStop: Axis error
    Homing --> ErrorStop: Axis error
    ErrorStop --> Standstill: MC_Reset (cause cleared)
    ErrorStop --> Disabled: MC_Power Enable low
```

| State | Meaning |
| --- | --- |
| **Disabled** | Axis not enabled, no control |
| **Standstill** | Enabled, powered, no motion commanded |
| **Discrete / Continuous / Synchronized Motion** | Corresponding motion active |
| **Stopping** | `MC_Stop` is controlling the axis; commands are rejected until the stop completes and its Execute is reset |
| **ErrorStop** | An axis error occurred; the axis is stopped by the controller's error reaction; motion commands are rejected until reset |

**Important behaviors**:

- An axis error moves the axis to **ErrorStop**, where only `MC_Reset` (after the cause is removed) or `MC_Power` with `Enable := FALSE` are accepted; most vendors also require power cycling of the axis (`Enable` low then high) to return to Standstill.
- `MC_Reset` has **no effect** on a still-present error condition (for example a following error with the axis still blocked).
- Function block errors (`Error` and `ErrorID` outputs) are separate from **axis errors**: a function block error (for example an invalid parameter or a command refused because of the state) does not necessarily change the axis state, whereas an axis error does.
- `MC_ReadAxisError` returns the current axis error number; `MC_ReadStatus` gives the state flags (`ErrorStop`, `Disabled`, `Stopping`, and so on).

#### Command Handling During Faults

| Block | Behavior in ErrorStop |
| --- | --- |
| `MC_MoveAbsolute` / `MC_MoveRelative` / `MC_MoveVelocity` | Rejected; `Error` set with a state-related error ID |
| `MC_Stop` | Typically rejected or has no further effect; axis already stopped |
| `MC_Reset` | Accepted on a rising edge of `Execute`; leads to Standstill if the error cause is gone |
| `MC_Power` | `Enable` FALSE moves to Disabled |
| `MC_ReadAxisError`, `MC_ReadStatus`, `MC_ReadActualPosition` | Always accepted |

#### Reading Fault Information (Structured Text)

```pascal
FUNCTION_BLOCK FB_AxisFaultMonitor
VAR_INPUT
    Axis      : AXIS_REF;
    bReset    : BOOL;
END_VAR
VAR_OUTPUT
    bAxisError  : BOOL;
    nErrorID    : WORD;
    bNeedsReset : BOOL;
END_VAR
VAR
    fbStatus    : MC_ReadStatus;
    fbAxisErr   : MC_ReadAxisError;
    fbReset     : MC_Reset;
    fbRTrigRst  : R_TRIG;
END_VAR

fbStatus(Axis := Axis, Enable := TRUE);
fbAxisErr(Axis := Axis, Enable := TRUE);

bAxisError := fbStatus.ErrorStop;
nErrorID   := fbAxisErr.AxisErrorID;   // Output name is vendor specific
bNeedsReset := bAxisError;

fbRTrigRst(CLK := bReset);
fbReset(Axis := Axis, Execute := fbRTrigRst.Q OR (fbReset.Busy));
```

Output names and error code values are implementation specific; PLCopen standardizes the block names and the general behavior, not the numeric codes.

---

### Following Error Monitoring Implementation

#### Controller-Side Monitor (Structured Text)

When the drive provides only a fixed following error window, an application-level monitor adds a velocity-dependent limit, warning level, and logging. This example computes the error from commanded and actual positions read each cycle in the motion task.

```pascal
FUNCTION_BLOCK FB_FollowingErrorMonitor
VAR_INPUT
    rCmdPos      : LREAL;     // Commanded position [units]
    rActPos      : LREAL;     // Actual position [units]
    rCmdVel      : LREAL;     // Commanded velocity [units/s]
    bEnable      : BOOL;
    bSuppress    : BOOL;      // TRUE during homing, torque-limited moves, catch-up
    rErrMin      : LREAL := 0.05;    // Floor limit [units]
    rKLim        : LREAL := 0.03;    // Limit slope [s]; >= expected 1/Kv residual
    rWarnFactor  : LREAL := 0.6;     // Warning at 60% of fault limit
    tDebounce    : TIME := T#10MS;
END_VAR
VAR_OUTPUT
    rError       : LREAL;
    rLimit       : LREAL;
    bWarning     : BOOL;
    bFault       : BOOL;
    rPeakError   : LREAL;
END_VAR
VAR
    tonFault     : TON;
    tonWarn      : TON;
    rAbsErr      : LREAL;
END_VAR

rError  := rCmdPos - rActPos;
rAbsErr := ABS(rError);
rLimit  := rErrMin + rKLim * ABS(rCmdVel);

IF bEnable AND NOT bSuppress THEN
    tonWarn(IN := rAbsErr > rWarnFactor * rLimit, PT := tDebounce);
    tonFault(IN := rAbsErr > rLimit, PT := tDebounce);
    bWarning := tonWarn.Q;
    bFault   := tonFault.Q;
    IF rAbsErr > rPeakError THEN
        rPeakError := rAbsErr;       // Reset elsewhere per cycle or per recipe
    END_IF
ELSE
    tonWarn(IN := FALSE);
    tonFault(IN := FALSE);
    bWarning := FALSE;
    bFault   := FALSE;
END_IF
```

Calling this at the motion task rate gives resolution of one cycle; the debounce time `tDebounce` should be a multiple of the task period. In many systems the true supervision runs inside the drive at a faster rate, and the PLC monitor serves as a supplementary layer with richer diagnostics.

#### Handling a Fault in the Machine Sequence

A machine state machine reacts to axis faults by transitioning to a fault state, requesting a coordinated stop for related axes, and gating restart on operator reset:

```pascal
// Fragment: top-level machine sequence reacts to axis fault outputs
IF AxisX_Fault OR AxisY_Fault OR AxisZ_Fault THEN
    // Group stop of remaining axes (controlled deceleration)
    fbStopGroup(Axis := AxisX, Execute := TRUE, Deceleration := rQuickDecel, Jerk := rQuickJerk);
    fbStopGroupY(Axis := AxisY, Execute := TRUE, Deceleration := rQuickDecel, Jerk := rQuickJerk);
    bVacuumValve := FALSE;           // Define the safe state of process outputs
    eMachineState := ST_FAULT;
END_IF

// Reset handling in ST_FAULT
IF eMachineState = ST_FAULT AND bOperatorReset AND NOT bAnyAxisCauseActive THEN
    fbResetX(Axis := AxisX, Execute := TRUE);
    fbResetY(Axis := AxisY, Execute := TRUE);
    fbResetZ(Axis := AxisZ, Execute := TRUE);
    // After reset Done: re-enable power, verify position, re-reference if needed, then return to a known state
END_IF
```

The safe state of non-motion outputs (valves, grippers, heaters) must be defined explicitly for each fault, so that stopping the axes does not leave a hazardous or product-damaging condition.

---

### Diagnostics and Root Cause Analysis

#### Trace Capture

Record at the motion cycle rate (or the highest available), with a trigger on the fault or on a following error warning and a pre-trigger buffer, so the lead-up is captured:

| Signal | Why it matters |
| --- | --- |
| Commanded position, velocity, acceleration | Shows what was demanded |
| Actual position and velocity | Shows what was achieved |
| Following error | The primary indicator |
| Motor current or torque (commanded and actual) | Reveals saturation, collision, friction |
| DC bus voltage | Reveals sag or regeneration problems |
| Drive and motor temperature | Reveals thermal derating |
| Digital I/O and sequence step | Correlates the event with the machine state |
| Network or cycle diagnostics | Reveals timing issues |

#### Pattern Recognition

| Observed pattern | Interpretation |
| --- | --- |
| Error grows and torque sits at its limit | Torque saturation or jam; check profile, load, mechanical binding |
| Error spike at the instant of a sharp velocity change, torque normal | Insufficient feedforward or too aggressive jerk; tune feedforward, reduce jerk |
| Error peaks only at certain positions | Mechanical tight spot, misalignment, or a cogging or ripple effect; periodic with position |
| Error proportional to speed, no saturation | Insufficient position gain or feedforward; tuning |
| Error oscillates at a fixed frequency | Instability or resonance; reduce gains, add a notch filter, check coupling |
| Error with sudden single-sample jumps | Encoder glitch or EMI; check shielding and signal |
| Error noise at standstill | Encoder noise, electrical interference, or a limit cycle from friction and integral action |
| Error drifts slowly while stationary | Motor holding issue, thermal drift, or an integrator saturating |
| Error appears only after warm-up | Thermal effects on friction or motor constants |
| Bursts of error coincident with network statistics | Communication or timing problem; examine cycle jitter |
| Error that depends on payload | Inertia or torque capability; payload-dependent parameter sets |

#### Collision Versus Tuning Failure

A collision (hard obstruction) typically shows a rapid, nearly vertical rise of error with torque jumping to the limit within a few cycles, regardless of the velocity command. A tuning or load limit shows a gradual rise tied to the acceleration phase, with the error recovering during the constant-velocity portion. A stall at constant velocity (error rising steadily with torque at the limit) points to excessive friction or a partial jam.

#### Frequency-Domain Check for Oscillation

If the error oscillates, estimate the dominant frequency $f_{osc}$ from the trace (zero crossings or FFT) and compare with:

- The position loop bandwidth (approximately $K_v/2\pi$ for the simple model).
- The velocity loop bandwidth.
- Known mechanical resonances (belt-pulley mode, coupling mode, structural mode).

Oscillation near the position loop bandwidth suggests too high a gain relative to velocity loop phase margin; oscillation at a mechanical resonance frequency (typically higher) suggests adding a notch filter or reducing the bandwidth.

#### Torque Margin Calculation

To decide whether following error faults result from torque limits, compute the peak torque required by the actual profile and compare it to the available torque at the corresponding speed. Example: a linear axis with $m = 25\,\text{kg}$, ball screw lead $p = 20\,\text{mm}$, efficiency $\eta = 0.9$, peak acceleration $a = 12\,\text{m/s}^2$, friction force $F_f = 40\,\text{N}$:

$$F_{peak} = m\,a + F_f = 25 \times 12 + 40 = 340\,\text{N}$$



$$\tau_{peak,load} = \frac{F_{peak}\,p}{2\pi\,\eta} = \frac{340 \times 0.020}{2\pi \times 0.9} = 1.20\,\text{N·m}$$

Adding the motor and screw inertia torques (for example $J_{rot} = 3\times10^{-4}\,\text{kg·m}^2$ with $\alpha = 2\pi a/p = 3770\,\text{rad/s}^2$, giving $1.13\,\text{N·m}$), the total peak is approximately $2.33\,\text{N·m}$. If the motor's available peak torque at the relevant speed is $2.0\,\text{N·m}$, following error will grow in the acceleration phase and may trip the limit. The remedy is to reduce acceleration, reduce moving mass, increase the motor size, or change the gear/lead.

#### Diagnostic Workflow

```mermaid
flowchart TD
    S["Following error fault"] --> A["Capture trace: command, actual, error, torque"]
    A --> B{"Torque at limit?"}
    B -- "Yes, rapid rise" --> C["Collision or jam: inspect mechanics, obstruction, brake"]
    B -- "Yes, only during acceleration" --> D["Torque saturation: reduce accel or jerk, check load, motor sizing, bus voltage"]
    B -- "No" --> E{"Oscillating?"}
    E -- "Yes" --> F["Instability or resonance: reduce gains, notch filter, check coupling and backlash"]
    E -- "No" --> G{"Error proportional to speed?"}
    G -- "Yes" --> H["Tuning: raise Kv, set velocity and acceleration feedforward"]
    G -- "No" --> I{"Sudden jumps or noise?"}
    I -- "Yes" --> J["Feedback: encoder cable, shielding, grounding, supply voltage"]
    I -- "No" --> K["Check timing, thermal drift, limit window settings, scaling"]
```

---

### Tuning to Reduce Following Error

#### Sequence

1. Verify mechanics (alignment, backlash, belt tension, lubrication) before tuning; tuning cannot fix a mechanical fault.
2. Tune the **current loop** (usually automatic from motor data).
3. Tune the **velocity loop**: increase proportional gain until the step response is fast but not oscillatory; set integral time to remove steady-state velocity error without excessive overshoot. Add filters (low-pass, notch) for resonances.
4. Tune the **position loop**: increase $K_v$ until the response is fast and well damped; the practical limit is about a fraction of the velocity loop bandwidth. A common rule of thumb is $K_v \lesssim \omega_{vel}/4$ to $\omega_{vel}/6$ [Inference: guideline, application dependent].
5. Add **velocity feedforward** (start at 100%) and **acceleration feedforward** (calibrated from the total inertia), then friction compensation if needed.
6. Check settling, overshoot, and error at maximum speed and acceleration with the real payload.
7. Repeat with minimum and maximum payload to define parameter sets or adaptive gains.

#### Relationship Between Bandwidth and Error

For a simple first-order position loop, the −3 dB bandwidth is $f_{bw} = K_v/2\pi$. A $K_v$ of $50\,\text{s}^{-1}$ gives about $8\,\text{Hz}$; a $K_v$ of $300\,\text{s}^{-1}$ gives about $48\,\text{Hz}$. The upper limit on $K_v$ is set by the velocity loop and mechanical resonance. Feedforward allows the tracking performance to exceed what the feedback bandwidth alone would give, because the command bypasses the loop.

#### Matching Axes for Multi-Axis Motion

For interpolated or synchronized motion, mismatched dynamics create contour or synchronization error even when each axis's own following error is small. Matching $K_v$ (and the closed-loop responses) of the axes keeps the lags equal, and the path shape remains accurate while the whole path lags in time by $1/K_v$. For a straight-line move at angle $\alpha$, contour error from axis errors $e_x, e_y$:

$$\epsilon_c = -e_x\sin\alpha + e_y\cos\alpha$$



---

### Special Cases

#### Following Error in Synchronized Motion

For a slave axis following a master by gear or cam, the **synchronization error** is:

$$e_{sync}(t) = x_{s,cmd}(t) - x_{s,act}(t) \quad \text{(slave following error)} \qquad \text{or} \qquad x_{s,act}(t) - f\bigl(x_{m,act}(t)\bigr)$$

The first definition measures how well the slave's drive tracks its own commanded position; the second measures the end-to-end relationship including any lag in the master position sample. During engagement the error is large by design (catch-up) and supervision must be relaxed temporarily. After lock, a tight sync error limit detects broken belts, slipping couplings, or lost master signal. Cam-driven slave accelerations scale with $v_m^2$, so following error faults may appear only at higher line speeds.

#### Gantry Skew Faults

A gantry pair (two motors on one bridge) must monitor the **skew** between the two axes:

$$\delta = x_1 - x_2 - \delta_0$$

A skew limit trips before the structure binds. Typical causes of skew faults are unequal tuning, a slipped belt or coupling, a bearing seizing on one side, lost squaring offset after a motor replacement, or one drive's current limit. Following error on the individual axes may be small while the skew is large, so both must be monitored.

#### Following Error and Torque-Limited Operation

In applications such as pressing, clamping, or force-controlled insertion, the axis is deliberately driven against a resistance with a torque limit. The following error is meant to grow while the axis presses. Supervision then must use a different mechanism: monitor torque and position-based criteria (for example, a maximum travel after contact) and disable or widen the following error limit during the controlled phase only, restoring it when the phase ends.

#### Homing and Following Error

During homing against a hard stop, the axis intentionally encounters resistance. Use a reduced torque limit and a current- or following-error-based stop detection (a "stall" criterion) with its own thresholds, and not the normal running limit. After homing, restore the normal limits.

#### Rotary and Modulo Axes

On an endless (modulo) axis, positions wrap at the modulo length. The following error must be computed with wraparound handling so that an axis near the wrap point does not show an error of one full modulo:

$$e = \text{wrap}\bigl(x_{cmd} - x_{act}\bigr), \quad \text{wrap}(d) = d - L\,\text{round}(d/L)$$

This keeps $e$ within $[-L/2, L/2]$. Most controllers do this internally, but custom monitors written in the PLC must implement it.

#### Absolute Encoders and Power Loss

After a power cycle, an absolute encoder reports a position without homing, but a multiturn battery loss, a mechanical shift while powered down, or an unreferenced state can create a mismatch between the stored reference and the machine. A large position jump or error at the first enable is a typical symptom. Applications check position plausibility (for example comparing to a reference sensor) before releasing motion.

---

### Prevention and Robust Design Practices

| Area | Practice |
| --- | --- |
| **Sizing** | Verify peak and RMS torque with margin at all speeds for the heaviest payload; check regenerative energy |
| **Profiles** | Use jerk-limited profiles; avoid commanding more acceleration than the torque supports; scale profiles per payload |
| **Tuning** | Use feedforward; match axes in coordinated or synchronized groups; document final gains |
| **Limits** | Set following error windows from measured data with margin; use dynamic limits; maintain warning levels |
| **Feedback** | Use shielded, correctly grounded encoder cables; keep them away from power cables; check connector integrity; consider diagnostics of signal quality |
| **Mechanics** | Maintain lubrication, belt tension, alignment, couplings; track friction trends |
| **Thermal** | Ensure cooling and ambient limits; monitor temperatures and derate if needed |
| **Network** | Monitor communication error counters and cycle jitter; avoid overloaded tasks |
| **Fault matrix** | Document each fault, its cause, reaction, reset method, and test; review after changes |
| **Recovery** | Provide defined recovery routines (return to a known position, check part presence) and avoid blind restart |
| **Logging** | Store fault events with time, axis, error code, and a snapshot of key values; keep trend data |
| **Validation** | Test fault reactions deliberately (disconnect an encoder, simulate overload, trip the following error limit at low speed) in a safe manner during commissioning |

#### Condition Monitoring Trends

Track over time per axis: peak and RMS torque per cycle, peak following error per cycle, settling time, motor temperature, and fault counts. A rising trend in torque or error at constant profile indicates increasing friction or wear; a rising count of warning-level events precedes faults. Alarm on deviation from the commissioning baseline, not only on absolute limits.

---

### Commissioning Checklist for Fault Handling

| Step | Verification |
| --- | --- |
| 1 | Following error window, time, and warning thresholds configured and documented |
| 2 | Fault test: block the axis at low speed and torque, confirm the following error fault triggers with acceptable excursion |
| 3 | Fault reaction test: confirm the configured stop type, deceleration, and brake sequence for each axis |
| 4 | Vertical axis test: confirm no drop on fault, power loss, or E-stop |
| 5 | Coupled axes: confirm group stop and skew limit behavior |
| 6 | Encoder fault test: disconnect feedback in a controlled way and confirm the fault and reaction |
| 7 | Communication loss test: interrupt the network and confirm the drive safe reaction |
| 8 | Reset behavior: confirm reset is rejected with the cause present and accepted when cleared |
| 9 | Restart and recovery: confirm the machine returns to a known state without unintended motion |
| 10 | Limits and travel: confirm software limits, hardware limit switches, and stopping distance versus available clearance |
| 11 | Safety functions validated per the risk assessment |
| 12 | Baseline traces and parameter set archived |

---

**Key Points**

- Following error is the position-loop input: $e = x_{cmd} - x_{act}$. In a simple proportional loop, $e_{ss} = v/K_v$, so error scales with speed and lag equals $1/K_v$.
- Velocity and acceleration feedforward remove most dynamic error; feedback only corrects the residual.
- Most following error faults come from torque saturation, jams or collisions, aggressive profiles, tuning problems, or feedback issues; the trace of error, torque, and command distinguishes them.
- Supervision combines a fixed or velocity-dependent following error limit, a debounce time, a warning level, and suppression during legitimate high-error phases (homing, pressing, catch-up).
- A fault reaction must match the hardware situation: controlled stops need valid feedback and power; coasting needs a brake on vertical axes; coupled axes need a coordinated stop.
- PLCopen places an axis in ErrorStop on an axis error; `MC_Reset` works only after the cause is removed.
- Stopping distance includes reaction time and deceleration, and it must fit within available clearance.
- Document a fault matrix, test each reaction at commissioning, and track trends to catch degradation before it faults.

**Conclusion**

Motion faults and following error form the diagnostic backbone of servo systems. Following error quantifies how well an axis follows its command, and its behavior, whether proportional to speed, tied to torque saturation, periodic with position, or noisy, points directly to causes in tuning, load, mechanics, feedback, or timing. Robust systems size motors and profiles with margin, tune with feedforward, set supervision limits from measured data, define a deliberate reaction for every fault class, and verify those reactions during commissioning. When a fault does occur, a captured trace, a structured diagnostic flow, and a defined recovery sequence turn the event into a fast, safe return to production and a data point for preventing recurrence.

**Related Topics**

- Servo loop tuning: cascaded P/PI loops, feedforward, and notch filters
- Multi axis synchronization, gantry skew, and contour error
- PLCopen Motion Control state machine, buffer modes, and error handling
- CiA 402 drive profile fault reaction and fault history objects
- Functional safety for drives (STO, SS1, SS2, SLS, SBC) and stop categories
- Motor and drive sizing, thermal modeling, and regenerative energy handling
- Encoder technologies, signal diagnostics, and EMC practice for feedback cabling
- Motion network diagnostics (EtherCAT, PROFINET IRT, SERCOS, CIP Motion)
- Trace analysis, FFT, and resonance identification
- Homing methods and absolute encoder reference management
- Vibration suppression, input shaping, and jerk-limited trajectory planning
- Condition monitoring and predictive maintenance for linear and rotary axes