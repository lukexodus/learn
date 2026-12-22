## Safety Functions in Motion Control (STO, SLS, SS1)


### Overview

A **safety function** is a function of a machine whose failure can immediately increase risk, and which is therefore designed, implemented, and verified to a defined level of integrity. In motion control, safety functions are implemented in the servo drive, in a safety controller, or in both. They constrain what the drive may do regardless of what the standard (non-safety) control software commands.

The three functions in this topic are defined for adjustable-speed electrical power drive systems in IEC 61800-5-2:

| Function | Name | What it guarantees |
| --- | --- | --- |
| **STO** | Safe Torque Off | No energy that can produce torque or force is supplied to the motor, so the drive cannot cause motion |
| **SS1** | Safe Stop 1 | The motor is decelerated in a controlled manner, then STO is applied once standstill is reached or a time limit expires |
| **SLS** | Safely-Limited Speed | The motor speed is monitored and cannot exceed a configured limit without a safe reaction (usually STO or SS1) |

**Safety functions versus control functions.** The normal control stack (trajectory generation, servo loops, supervisory logic) optimizes performance and is verified by ordinary testing. A safety function is verified against a quantified failure-probability target, runs on hardware and firmware with diagnostics and redundancy, and must keep working when the standard controller fails. Standard control software coordinates with safety functions but does not replace them.

```mermaid
flowchart LR
    subgraph Standard control layer
        A[Motion controller / robot controller] --> B[Trajectory + servo commands]
    end
    subgraph Safety layer
        S1[Safety sensors: e-stop, door interlock, light curtain, mode selector]
        S2[Safety controller / safety PLC]
        S3[Safety communication: FSoE, CIP Safety, PROFIsafe, or hardwired]
    end
    subgraph Drive
        D1[Drive safety logic: STO, SS1, SLS monitors]
        D2[Power stage: gate drivers + inverter]
        D3[Safe feedback: safety-rated encoder]
        D4[Holding brake: SBC]
    end
    B --> D2
    S1 --> S2 --> S3 --> D1
    D1 -->|blocks pulses| D2
    D1 -->|brake command| D4
    D3 --> D1
    D2 --> M[Motor]
    M --> D3
    D1 -->|safe status| S2
    D1 -.->|non-safe status copy| A
```

**Key Points**

- STO is the foundation: nearly every other drive safety function falls back to STO as its final reaction.
- SS1 exists because STO alone lets the axis coast, which can be slow, long, and hazardous. SS1 brings the axis to rest under control, then applies STO.
- SLS enables work near moving machinery (setup, teach, collaborative operation) by guaranteeing the speed stays below a value judged safe in the risk assessment.
- The achieved integrity (SIL or Performance Level) belongs to the complete safety chain: sensors, logic, communication, drive, and actuator. A drive's rating alone does not prove the machine is safe.
- The standard control software must never be part of the safety chain unless it is itself developed and certified as safety software.

---

### Standards Context

| Standard | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction; the source of safety function requirements |
| IEC 61800-5-2 | Defines safety functions for drives (STO, SS1, SS2, SOS, SLS, SDI, SLP, SBC, and others) and their requirements |
| IEC 61508 | General functional safety; Safety Integrity Level (SIL), diagnostic coverage, systematic capability |
| IEC 62061 | Machinery functional safety, SIL-based (SIL claim limit, SIL CL) |
| ISO 13849-1 / -2 | Machinery safety control systems; Performance Level (PL a to e), categories (B, 1 to 4), validation |
| IEC 60204-1 | Electrical equipment of machines; defines stop categories 0, 1, 2 |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 10218-1 / -2 | Industrial robot safety, including reduced-speed and safety-rated monitored functions |
| ISO/TS 15066 | Collaborative robot operation (power and force limiting, speed and separation monitoring) |
| IEC 61784-3 | Functional safety fieldbus profiles (FSoE, CIP Safety, PROFIsafe) |

[Inference] ISO 10218 and related collaborative-operation documents have been revised in recent years, so check which edition applies to the project.

Required integrity levels, reaction times, and architectures come from a **risk assessment** of the specific machine. Compliance decisions rest with qualified assessment of the whole system.

#### Stop Categories and Their Safety Function Equivalents

| IEC 60204-1 stop category | Behavior | Drive safety function |
| --- | --- | --- |
| Stop 0 | Immediate removal of power to the actuators (uncontrolled stop) | STO |
| Stop 1 | Controlled stop with power available to stop, then power removed at standstill | SS1 |
| Stop 2 | Controlled stop, power maintained at standstill | SS2 (with SOS) |

#### Related Drive Safety Functions (for context)

| Function | Meaning |
| --- | --- |
| SS2 / SOS | Safe Stop 2 / Safe Operating Stop: controlled stop, then standstill monitored with torque still available |
| SBC | Safe Brake Control: safe activation of the holding brake |
| SDI | Safe Direction: motion in one direction is prevented |
| SLP | Safely-Limited Position: position is monitored against a limit |
| SSM | Safe Speed Monitor: a safe output signals that speed is below a threshold |
| SLT | Safely-Limited Torque (or force) |

---

### Safe Torque Off (STO)

#### Definition and Scope

STO ensures that the drive does not supply energy that can generate torque (or force, for linear motors). The motor then cannot be driven by the drive. It corresponds to an uncontrolled stop (stop category 0).

What STO **does not** do:

- It does **not** brake the motor. The axis coasts under friction and load until it stops.
- It does **not** hold a vertical load. Gravity or any external force can still move the axis, so a holding brake (controlled via SBC) is required for suspended or gravity-loaded axes.
- It does **not** provide electrical isolation. The drive's DC bus and control electronics can remain energized, so STO is not a substitute for lockout or isolation during electrical maintenance.
- It does **not** by itself define restart behavior. Restart interlocks and reset logic are separate requirements (see unexpected start-up prevention below).

#### Principle of Operation

A three-phase inverter drives the motor through gate drivers that switch power transistors. STO works by making it impossible for the gate drivers to turn on the transistors, independent of the drive's microcontroller. Common implementations:

- Removing the supply to the upper and lower gate driver stages through two independent channels.
- Blocking the PWM signal path to the gate drivers with redundant hardware gating.
- Combinations of both, with feedback contacts or monitoring signals.

```mermaid
flowchart TD
    IN1[STO input channel 1] --> G1[Hardware gate: channel 1]
    IN2[STO input channel 2] --> G2[Hardware gate: channel 2]
    PWM[PWM signals from drive MCU] --> G1
    G1 --> GD1[Gate driver supply or enable: upper switches]
    PWM --> G2
    G2 --> GD2[Gate driver supply or enable: lower switches]
    GD1 --> INV[Inverter transistors]
    GD2 --> INV
    INV --> MOT[Motor]
    G1 --> FB[Feedback / diagnostic signal]
    G2 --> FB
    FB --> MON[Discrepancy and test-pulse monitor]
    MON --> FAULT[Fault output + prevent re-enable]
```

#### Dual-Channel Behavior

Most drives expose two STO inputs (often labeled STO1 and STO2, or STO+ and STO-, with 24 V logic), so a single wiring or component fault cannot defeat the function.

| Channel 1 | Channel 2 | Drive behavior |
| --- | --- | --- |
| High | High | STO inactive; torque is permitted if the drive is otherwise enabled |
| Low | Low | STO active; pulses blocked |
| High | Low | Discrepancy: STO active; fault flagged if discrepancy persists beyond the allowed time |
| Low | High | Discrepancy: STO active; fault flagged if discrepancy persists beyond the allowed time |

The safe state is the de-energized state: loss of power or a broken wire on an input results in STO, not in torque enabled.

#### Diagnostics and Timing

| Item | Typical practice |
| --- | --- |
| Discrepancy time | Configurable window in which the two channels must agree |
| Test pulses | Safety outputs (OSSD) from a safety controller emit brief low pulses to detect cross-circuits and stuck-at-high faults. The drive input must tolerate pulses of the specified width without nuisance tripping |
| Response time | The time from input transition to blocked pulses, usually specified in the drive's safety manual in the range of milliseconds to tens of milliseconds |
| Feedback signal | Some drives provide an STO status output so the safety controller can verify the function |
| Proof test | Periodic functional test at an interval defined in the safety manual |

[Inference] Typical certified values for STO on commercial drives are SIL 3 or PL e with a very low PFH, but exact values and conditions vary by product. Use the manufacturer's safety manual for the actual figures.

#### Motor-Specific Considerations

With permanent-magnet synchronous motors, a fault in the power stage (a single failed transistor) can in principle produce a limited rotor movement (up to half an electrical revolution, i.e. 180° electrical, equal to $180°/p$ mechanical for $p$ pole pairs) even with STO active. The drive's safety manual states this residual risk. Assess whether such short movement is acceptable for the application, for example for a high-ratio gearbox, a small stroke of a linear motor, or an application with a crushing hazard.

#### Unexpected Start-Up Prevention

Releasing STO must not automatically restart motion. The usual arrangement:

1. The safety input that triggered STO is restored (door closed, e-stop released).
2. A deliberate reset action is required (a safety reset button, a safe reset signal from the safety controller).
3. The standard control software must then perform an explicit, normal enable sequence and re-initialize its references.

Automatic restart is only permitted where the risk assessment allows it.

#### Interaction with Drive Profiles (Software View)

Drives that follow the CiA 402 profile (a standardized power state machine controlled by a control word and reported by a status word) typically leave the "Operation enabled" state when STO is asserted. The exact resulting state, status bits, and error codes are vendor-specific. Some drives report a dedicated STO status bit, some raise a fault, and some move to "Switch on disabled." The host software must treat STO as an expected event, not an unknown fault, and must re-run the full enable sequence afterwards, with the target position initialized to the actual position.

---

### Safe Stop 1 (SS1)

#### Definition and Scope

SS1 decelerates the motor in a controlled manner and then applies STO. It corresponds to stop category 1. Unlike a normal stop issued by the standard controller, the SS1 deceleration is performed or monitored by the safety function, so it still ends in STO if the standard controller fails to stop the axis.

#### Variants

| Variant | Mechanism | Typical use |
| --- | --- | --- |
| **SS1-t** (time-controlled) | The drive (or controller) decelerates the axis. After a configured delay $t_d$, STO is applied regardless of speed | Simple, widely supported; requires $t_d$ long enough for the worst-case stop |
| **SS1-r** (ramp-monitored) | The safety function monitors speed against a safe deceleration ramp. STO is applied when speed falls below a standstill threshold, or immediately if the ramp is violated | Shorter stop times when the axis stops faster than the worst case; detects deceleration failure early |

[Inference] Some editions of the standard and some vendors use additional variants or different names (for example, acceleration-controlled monitoring). Confirm the variant naming and behavior against the standard edition and the drive's safety manual.

#### Sequence

```mermaid
sequenceDiagram
    participant SC as Safety controller
    participant DR as Drive safety logic
    participant CT as Drive control loops
    participant BR as Brake (SBC)
    participant MO as Motor
    SC->>DR: SS1 request (safe signal)
    DR->>CT: Command controlled deceleration
    CT->>MO: Decelerating torque
    loop Monitoring
        DR->>DR: Check speed vs ramp (SS1-r) or elapsed time (SS1-t)
    end
    alt Standstill reached before limit
        DR->>BR: Engage brake (if configured)
        DR->>DR: Apply STO
    else Time expired or ramp violated
        DR->>DR: Apply STO immediately
        DR->>BR: Engage brake (if configured)
    end
    DR-->>SC: Safe status: STO active
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">SS1-t Speed Profile (svg_diagram)</text>
<line x1="60" y1="240" x2="610" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="240" x2="60" y2="45" stroke="currentColor" stroke-width="1.5" />
<text x="68" y="55" fill="currentColor">speed</text>
<text x="606" y="256" text-anchor="end" fill="currentColor">time</text>
<polyline points="60,90 180,90 300,240 610,240" fill="none" stroke="#4a8cdc" stroke-width="2.5" />
<path d="M180,90 C260,130 380,200 540,240" fill="none" stroke="#d9534f" stroke-width="2" stroke-dasharray="6,4" />
<line x1="180" y1="60" x2="180" y2="240" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.7" />
<line x1="300" y1="60" x2="300" y2="240" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.7" />
<line x1="375" y1="60" x2="375" y2="240" stroke="currentColor" stroke-dasharray="4,4" stroke-opacity="0.7" />
<text x="180" y="56" text-anchor="middle" fill="currentColor">SS1 request</text>
<text x="300" y="72" text-anchor="middle" fill="currentColor">standstill</text>
<text x="375" y="56" text-anchor="middle" fill="currentColor">STO at t_d</text>
<text x="68" y="84" fill="currentColor">v0</text>
<text x="240" y="150" fill="#4a8cdc">controlled decel</text>
<text x="400" y="205" fill="#d9534f">coasting if only STO were applied</text>
<line x1="180" y1="268" x2="375" y2="268" stroke="currentColor" stroke-width="1.5" />
<line x1="180" y1="262" x2="180" y2="274" stroke="currentColor" />
<line x1="375" y1="262" x2="375" y2="274" stroke="currentColor" />
<text x="278" y="290" text-anchor="middle" fill="currentColor">delay t_d &gt; worst-case stop time</text>
</svg>

#### Stop Time and Distance Budget

For a controlled stop from speed $\omega_0$ at deceleration $a$ (constant, within drive torque capability):

$$t_{stop}=\frac{\omega_0}{a}, \qquad \theta_{stop}=\frac{\omega_0^2}{2a}$$

The SS1-t delay must cover the worst case, including reaction time, plus margin:

$$t_d \ge t_{react} + \frac{\omega_{max}}{a_{min}} + t_{margin}$$

where $a_{min}$ is the lowest deceleration the drive can deliver under worst-case load, supply voltage, and temperature. Compare this with the behavior if the controlled stop fails and STO takes over with friction torque $\tau_f$ and total inertia $J$ (constant-friction coasting):

$$a_{coast}=\frac{\tau_f}{J}, \qquad t_{coast}=\frac{\omega_0}{a_{coast}}, \qquad \theta_{coast}=\frac{J\,\omega_0^2}{2\,\tau_f}$$

Real coasting also includes viscous friction and external forces, so this constant-friction model is an approximation. Measure the actual coasting distance on the machine.

**Example**

```python
import math

def ss1_budget(omega0, a_dec, margin=1.5):
    t_stop = omega0 / a_dec
    theta_stop = omega0**2 / (2.0 * a_dec)
    return t_stop, theta_stop, margin * t_stop

def coast_budget(omega0, inertia, tau_friction):
    a = tau_friction / inertia
    return omega0 / a, omega0**2 / (2.0 * a)

omega0 = 100.0       # rad/s
a_dec = 500.0        # rad/s^2, worst-case deceleration
J, tau_f = 0.01, 0.5 # kg m^2, N m

t_stop, th_stop, t_d = ss1_budget(omega0, a_dec)
t_c, th_c = coast_budget(omega0, J, tau_f)

print(f"controlled stop time   : {t_stop:.3f} s")
print(f"controlled stop angle  : {th_stop:.2f} rad ({th_stop / (2 * math.pi):.2f} rev)")
print(f"SS1-t delay (1.5x)     : {t_d:.3f} s")
print(f"coast time (STO only)  : {t_c:.3f} s")
print(f"coast angle (STO only) : {th_c:.2f} rad ({th_c / (2 * math.pi):.2f} rev)")
```

**Output**

```text
controlled stop time   : 0.200 s
controlled stop angle  : 10.00 rad (1.59 rev)
SS1-t delay (1.5x)     : 0.300 s
coast time (STO only)  : 2.000 s
coast angle (STO only) : 100.00 rad (15.92 rev)
```

In this example the controlled stop covers about 1.6 revolutions in 0.2 s, while STO alone lets the axis coast for roughly 16 revolutions over 2 s. That tenfold difference is why SS1, not STO, is the normal stop reaction when the drive is still able to brake.

#### Design Considerations

- **Loss of control authority.** SS1 requires a drive that is still capable of decelerating. If the fault itself removes that capability (power stage fault, safe encoder failure, loss of DC bus), the correct reaction is STO immediately, not SS1.
- **Choice of delay.** Too short and STO cuts in while the axis is still moving fast. Too long and the hazard persists longer than necessary. Derive the delay from measured worst-case stop time.
- **Standstill detection.** SS1-r and brake-engagement logic use a standstill speed threshold and a small confirmation time. The threshold must be above the noise floor of the safe speed measurement.
- **Brake coordination.** For vertical or gravity-loaded axes, brake engagement (SBC) must be sequenced with STO so the load is held when torque disappears. Applying the brake while the motor is still driving at high speed wears the brake, and applying STO before the brake closes drops the load. Define the sequence per axis.
- **Multi-axis coordination.** In coordinated systems (robots, gantries), each axis in SS1 stops independently unless the drive supports coordinated stop ramps, so the end-effector can deviate from its path during the stop. Account for this deviation in the hazard analysis.
- **SS1 versus normal quick stop.** A quick stop commanded by the standard controller or by the drive profile is not a safety function unless it is implemented and verified as one.

---

### Safely-Limited Speed (SLS)

#### Definition and Scope

SLS prevents the motor from exceeding a specified speed limit. It does not command motion or stop the axis by itself. It monitors speed and triggers a defined reaction if the limit is violated. Typical applications:

- Manual setup, teach, or maintenance modes where the operator is near moving parts.
- Collaborative robot operation where speed is limited for contact safety.
- Reduced-speed approach to a hazard zone, for example during material loading.

#### Monitoring Structure

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> Transition: SLS requested (limit L2 selected)
    Transition --> Active: Speed at or below L2 (before transition ramp or delay expires)
    Transition --> Violation: Speed still above L2 after delay or ramp
    Active --> Active: Speed monitored against L2
    Active --> Violation: Speed above L2 (plus tolerance)
    Active --> Inactive: SLS deselected by safe logic
    Violation --> StopReaction: Configured reaction (STO or SS1)
    StopReaction --> [*]
```

| Element | Description |
| --- | --- |
| Speed limit(s) | One or several limits, selected by safe inputs or by safety communication. A common design has a low limit for collaborative or manual modes and a higher limit for restricted-speed approach |
| Transition delay or ramp | When a lower limit is selected while the axis is faster than the new limit, the function allows time or a monitored ramp to slow down. If speed is not below the new limit by then, a violation is triggered |
| Tolerance / filter | Small allowance and filtering to avoid nuisance trips from measurement noise, with the cost of added detection delay |
| Violation reaction | Configurable safe reaction, typically STO or SS1 |
| Monitoring cycle | The safety logic evaluates speed every safety cycle, often in the range of a few milliseconds or less |

#### Safe Speed Measurement

Speed monitoring is only as trustworthy as the speed measurement. Options:

| Feedback approach | Description | Notes |
| --- | --- | --- |
| Single safety-rated encoder | Encoder certified for safety with internal diagnostics and a safe serial protocol (for example, certified variants of absolute encoder protocols) | Common choice; check mounting integrity, since a failed shaft coupling can bypass the encoder |
| Two diverse encoders | Independent sensors cross-checked against each other (motor-side and load-side) | Detects single sensor faults and, with load-side sensing, coupling failures |
| Sin/cos analog track monitoring | Analog signals monitored for amplitude and phase plausibility | Detects some cable and signal faults |
| Sensorless safe speed estimation | Speed derived from electrical quantities by certified drive firmware | Available on some drives, with limitations at low speed and standstill |

Resolution limits the minimum detectable speed change. For an encoder with $N$ lines per revolution and 4x quadrature decoding evaluated every safety cycle $T_c$, the speed quantization step is:

$$\delta\omega=\frac{2\pi}{4N\,T_c}$$

The monitoring threshold and tolerance must be much larger than $\delta\omega$.

#### Choosing a Limit and Reaction Margin

The configured trip speed is not the maximum speed the axis can reach. From the moment of violation, the speed may still rise during detection and reaction time, and the stop reaction takes time. The distance traveled after the limit is exceeded is approximately:

$$s_{viol}\approx v_{viol}\,(t_{detect}+t_{react}) + \frac{v_{viol}^2}{2a}$$

where $v_{viol}$ is the speed at which the reaction begins, $t_{detect}$ the monitoring and filter delay, $t_{react}$ the reaction delay before braking or STO takes effect, and $a$ the deceleration achieved (or the coasting deceleration if the reaction is STO). Verify that this distance, together with the speed at which the hazard is acceptable, meets the requirement from the risk assessment. When the hazard involves approach of a person, positioning of guards uses the relation from ISO 13855:

$$S=(K\times T)+C$$

where $S$ is the minimum distance, $K$ the approach speed of the body part (commonly 2000 mm/s, or 1600 mm/s for distances above 500 mm), $T$ the total stopping time including detection, logic, drive reaction, and mechanical stop, and $C$ an intrusion allowance. [Inference] Parameter values and applicable cases depend on the standard edition and the type of protective device. Consult the standard when designing.

#### Cartesian (Tool Center Point) Speed Limits for Robots

Limiting joint speeds does not directly limit the tool center point (TCP) speed, because TCP speed depends on the pose. For a joint velocity vector $\dot{q}$ and Jacobian $J(q)$, TCP linear speed satisfies:

$$\lVert v_{tcp}\rVert \le \sigma_{max}\big(J_v(q)\big)\,\lVert\dot{q}\rVert$$

where $J_v$ is the linear-velocity part of the Jacobian. Safety-rated robot controllers implement TCP and elbow speed monitoring using certified kinematic models, safe joint position and speed feedback, and configured safe tool geometry. A standard-software approximation of the same limit does not provide the safety function. [Inference] Whether a given drive-level SLS is sufficient for robot speed limits depends on the robot architecture, since drive-level joint limits cannot see the kinematic configuration without additional safe logic.

#### Requesting and Releasing SLS

- The request to **activate** or **tighten** SLS and the request to **relax** it must come from safety logic (safety PLC or safety-rated inputs such as a mode selector or enabling device). A non-safe software signal that can relax a safety limit would make the standard software part of the safety chain.
- Standard control software may **ask** the safety PLC for a mode change over a non-safe interface, but the safety PLC decides whether the change is permitted based on safe inputs.

---

### Safety Architecture and Integrity

#### Dual-Channel Architectures and Metrics

| Concept | Meaning |
| --- | --- |
| 1oo2 | Two channels; the function is performed if either channel works (a single fault does not defeat the function) |
| Diagnostic coverage (DC) | Fraction of dangerous failures detected by diagnostics |
| PFH | Average probability of dangerous failure per hour (high-demand/continuous mode) |
| PL / SIL | Discrete integrity levels; PL e and SIL 3 correspond to the highest integrity commonly used for machinery |
| Systematic capability | Confidence in freedom from systematic (design and software) faults, shown by process and verification |
| Safety response time | Time from the triggering event to the safe state; includes sensor, logic, communication, drive reaction |

The PFH of a safety function built from series subsystems is approximately the sum of subsystem values:

$$PFH_{total}\approx\sum_i PFH_i$$

Typical subsystems are the input device, safety controller, communication path, drive safety function, and (for brakes) the brake. [Inference] Exact combination rules, including common-cause and architectural constraints, depend on the standard used (IEC 62061 versus ISO 13849-1), so follow the method in the chosen standard rather than a simple sum.

The safety response time is the sum of the contributions along the path:

$$t_{resp}=t_{sensor}+t_{logic}+t_{comm}+t_{drive}+t_{mech}$$

Each term should be taken from datasheets and confirmed by measurement.

#### Safety Communication

Safety signals can be hardwired or carried on the same fieldbus as standard data using a certified safety protocol layered on top of the standard network (the "black channel" principle: the safety layer assumes the underlying network can corrupt, delay, repeat, or lose frames, and detects such errors itself).

| Mechanism | Detects |
| --- | --- |
| CRC over safety data | Corruption |
| Sequence number or counter | Loss, repetition, reordering |
| Connection ID / addressing | Misrouting, wrong source |
| Watchdog timeout | Delay or loss; expiry triggers the safe state (typically STO) |
| Echo / acknowledge | Receiver health |

Fail Safe over EtherCAT (FSoE), CIP Safety, and PROFIsafe are widely used examples. The practical consequence for software engineers is that loss of the safety connection causes a safe reaction. Network faults that stop standard traffic are therefore likely to stop the machine, which is the intended behavior and should be tested.

#### Safe Parameters

Safety function parameters (SLS limits, SS1 delay, STO discrepancy time, reaction selection, standstill threshold, encoder configuration) are safety-relevant data:

- They are stored with integrity protection (checksums), often with password or access-level protection.
- Changing them usually requires a deliberate sequence, such as a two-step confirmation and an explicit acceptance.
- After changes, the configuration is validated against the safety requirements specification, and the safe parameter checksum is recorded in the machine documentation.
- Standard software should treat safe parameters as read-only from its perspective. Writing them from general-purpose control code undermines the separation of safety and standard functions.

---

### Interaction with Standard Control Software

#### Principles

1. **The safety function enforces. The standard software cooperates.** Standard software should avoid triggering safety reactions in normal operation, because each safety reaction is a stop, a nuisance trip, and possibly a stress on the mechanics.
2. **Know the active limits.** Read a non-safe copy of the safety status (STO active, SS1 active, SLS active, active limit) for coordination and display only. This copy is not safety-rated and must not be used as the enforcement mechanism.
3. **Stay inside the limits with margin.** Constrain trajectories to a ceiling slightly below the SLS limit, derived from the measured overshoot of the speed loop.
4. **Give the safety function time.** When a lower SLS limit is about to be selected, reduce speed first so the transition does not produce a violation.
5. **Recover deliberately.** After STO or SS1, perform the full enable sequence, reset integrators and filters, and initialize references to the actual position.
6. **Do not mask safety events.** A safety stop is information about a hazard or machine state, so log it, display it, and require the specified reset.

```mermaid
stateDiagram-v2
    [*] --> SafeOff
    SafeOff --> Ready: Safety OK and reset accepted
    Ready --> Enabling: Enable request
    Enabling --> RunNormal: Drive enabled and references initialized to actual
    RunNormal --> RunLimited: SLS active
    RunLimited --> RunNormal: SLS released by safety logic
    RunNormal --> SafeStop: SS1 active
    RunLimited --> SafeStop: SS1 active
    SafeStop --> SafeOff: STO active, standstill confirmed
    RunNormal --> SafeOff: STO active
    RunLimited --> SafeOff: STO active
    SafeOff --> SafeOff: Safety input still open or reset missing
```

#### Example: Speed Governor Coordinating with SLS (Non-Safety Code)

This code only helps the standard controller avoid nuisance trips. The certified safety function in the drive remains responsible for enforcement.

```cpp
#include <algorithm>
#include <cmath>

// NON-SAFETY coordination code. Enforcement is done by the certified safety function.
struct SafetyStatusCopy {
    bool   sto_active    = false;
    bool   ss1_active    = false;
    bool   sls_active    = false;
    double sls_limit     = 0.0;   // [rad/s], read-only copy of the configured limit
    bool   status_valid  = false; // false if the status data is stale or the link is down
};

class SpeedGovernor {
public:
    // margin in (0,1): fraction of the SLS limit the standard controller allows itself
    SpeedGovernor(double margin, double v_default_max, double decel_limit)
        : margin_(margin), v_default_(v_default_max), a_max_(decel_limit) {}

    // Velocity ceiling to give to the trajectory generator this cycle.
    double ceiling(const SafetyStatusCopy& s) const noexcept {
        if (!s.status_valid || s.sto_active || s.ss1_active) return 0.0;
        if (s.sls_active) return margin_ * s.sls_limit;
        return v_default_;
    }

    // Rate-limited application of the ceiling to a velocity command.
    double apply(double v_cmd, double v_prev, double ceiling_v, double dt) const noexcept {
        double v = std::clamp(v_cmd, -ceiling_v, ceiling_v);
        const double dv = a_max_ * dt;
        return std::clamp(v, v_prev - dv, v_prev + dv);
    }

    // True when speed is low enough that asking the safety logic for a lower
    // SLS limit will not cause an immediate violation.
    bool ready_for_lower_limit(double v_actual, double v_new_limit) const noexcept {
        return std::fabs(v_actual) <= margin_ * v_new_limit;
    }

private:
    double margin_, v_default_, a_max_;
};
```

Notes:

- Choose `margin` from measured speed-loop overshoot and noise, not from an arbitrary constant. [Inference] A value between about 0.8 and 0.95 is common, but the right value is application-specific.
- When the safety status becomes invalid (stale data, link loss), the governor commands zero speed. The safety function does not depend on this behavior, but the standard software should avoid fighting a safe reaction.
- `ready_for_lower_limit` prepares the machine for a limit change. The decision to apply the new limit is made by safety logic.

#### ROS 2 and ros2_control Perspective

In a ROS 2 system, safety status can be published as a standard topic for coordination and display (a non-safe copy of the drive's status), and controllers can be deactivated or have their command interfaces reset when STO is reported. ROS 2 nodes, middleware, and the non-real-time scheduler are not part of a certified safety chain, so the enforcement path must remain in the drive, a safety PLC, or safety-rated robot controller. [Inference] Lifecycle behavior and diagnostics interfaces differ across ROS 2 distributions, so confirm them in the installed version.

---

### Commissioning, Validation, and Verification

Safety functions require evidence that they work as specified, both at commissioning and after any change.

| Test | Method | Expected result |
| --- | --- | --- |
| STO channel 1 only | Open channel 1 while channel 2 stays high | STO active (or discrepancy fault after the discrepancy time); no torque |
| STO channel 2 only | Open channel 2 while channel 1 stays high | Same as above |
| STO response time | Trigger STO with a running axis; measure the delay to loss of current | Meets the specified response time |
| Restart prevention | Release the safety input without a reset | Axis cannot be enabled until reset |
| STO with gravity load | Trigger STO on a vertical axis | Brake engages and the load is held, with no drop |
| SS1 at maximum speed and worst-case load | Trigger SS1 at the highest speed and heaviest payload | Axis stops within the time and distance budget |
| SS1 deceleration failure | Prevent the controlled deceleration, for example by disabling the standard controller output | STO applied at timeout (SS1-t) or on ramp violation (SS1-r) |
| SLS trip | Command speed above the limit | Violation detected at the limit, the configured reaction occurs, and the measured overshoot is within the allowance |
| SLS transition | Select a lower limit while moving fast | Violation if the speed is not reduced in time; no violation if it is |
| Encoder fault | Disconnect or disturb the feedback | Safe reaction (STO) and fault indication |
| Safety communication loss | Disconnect the safety link | Safe reaction after the watchdog time |
| Parameter integrity | Verify checksums after loading | Checksums match the documented safe parameter set |
| Power cycle | Cycle control and main power in various orders | No unexpected motion on power-up; safe state maintained |

Verify measured times against the safety response time budget and record them. Perform periodic proof tests at the interval stated in the manufacturer's safety manual and the validation plan. Any change to safe parameters, firmware, encoder mounting, or wiring triggers re-validation of the affected functions.

**Example**

```python
import numpy as np

def evaluate_ss1_trace(t, omega, t_trigger, omega_standstill, t_budget, theta_budget):
    """Check a recorded SS1 stop against time and angle budgets."""
    t = np.asarray(t, float)
    omega = np.asarray(omega, float)
    mask = t >= t_trigger
    tt, ww = t[mask], np.abs(omega[mask])
    idx = np.flatnonzero(ww <= omega_standstill)
    if idx.size == 0:
        return {"stopped": False, "ok": False}
    last = idx[0]
    dt = np.diff(tt, prepend=tt[0])
    theta = float(np.sum(ww[: last + 1] * dt[: last + 1]))
    t_stop = float(tt[last] - t_trigger)
    return {"stopped": True, "t_stop": t_stop, "theta": theta,
            "ok": bool(t_stop <= t_budget and theta <= theta_budget)}

def test_ss1_trace_within_budget():
    ts = 0.001
    t = np.arange(0.0, 1.0, ts)
    t_trig = 0.2
    omega = np.where(t < t_trig, 100.0, np.maximum(0.0, 100.0 - 500.0 * (t - t_trig)))
    r = evaluate_ss1_trace(t, omega, t_trig, omega_standstill=0.5,
                           t_budget=0.3, theta_budget=12.0)
    assert r["stopped"] and r["ok"]
```

This kind of script analyzes measured data from an acceptance test. It does not replace the formal validation plan and the evidence required by the applicable standard.

---

### Common Faults and Failure Modes

| Failure mode | Effect | Typical mitigation |
| --- | --- | --- |
| Single STO channel stuck high | One channel fails to block | Dual-channel architecture, discrepancy and test-pulse diagnostics |
| Cross-circuit between safety wires | Both channels held high | Test pulses, separated cabling, protected routing |
| Gate driver stuck-on | Torque despite STO | Redundant gating and feedback monitoring |
| Safe encoder shaft slip | Speed seems low while the shaft turns fast | Mechanical coupling design, load-side cross-check, plausibility checks |
| Brake wear or failure | Load not held after STO | Brake testing, SBC with brake monitoring |
| Safety link loss | No safe commands received | Safety watchdog timeout, defined fail-safe state |
| Corrupt safe parameters | Wrong limits active | Parameter checksums, validation after load |
| Speed measurement noise | Nuisance SLS trips | Filtering with a bounded detection delay, adequate resolution |
| SS1 delay shorter than actual stop time | STO while moving fast, long coast | Delay derived from measured worst-case stop |
| Loss of standard-controller authority during SS1 | No controlled decel | Timeout to STO, drive-level deceleration ramp |

---

### Design Checklist

| Area | Question |
| --- | --- |
| Risk assessment | Which hazards require STO, SS1, SLS, and what integrity level does each need? |
| Stop reaction | For each fault and event, is the reaction STO, SS1, or SS2, and why? |
| Gravity and external loads | Is a safe brake required, and is the brake and STO sequence defined? |
| Timing | Are response time, stop time, and stop distance calculated and measured at worst case? |
| Feedback | Is the speed feedback safety-rated, and are encoder mounting and coupling faults covered? |
| SLS limits | Are limits derived from the risk assessment, with detection delay and overshoot included? |
| SLS transitions | Is the transition time or ramp sufficient, and does standard software slow down in advance? |
| Communication | Is the safety protocol certified, and is the loss-of-link behavior defined and tested? |
| Parameters | Are safe parameters protected, checksummed, and recorded? |
| Restart | Are unexpected start-up prevention and reset logic implemented and tested? |
| Independence | Does the safety function work when the standard controller or middleware has failed? |
| Maintenance | Are proof test intervals, re-validation triggers, and documentation defined? |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating STO as a brake | Long coast, possible injury or collision | Use SS1 and a brake where stopping time or holding matters |
| Using STO as electrical isolation | Electric shock hazard during maintenance | Use proper isolation and lockout procedures |
| Cutting torque on a vertical axis with no brake | Load falls | SBC and defined STO/brake sequence |
| Implementing the safety limit in standard software | No safety integrity, fails with the controller | Enforce in certified drive or safety controller |
| Letting non-safe software relax a safety limit | Safety chain bypassed | Relaxation only through safe inputs or safe logic |
| SS1-t delay set by guess | STO while moving, or unnecessarily long hazard time | Compute from worst-case measured stop |
| SLS limit set to the exact safe speed | Overshoot exceeds the safe speed | Subtract overshoot and detection allowance |
| Standard software commanding speed at the SLS limit | Nuisance safety stops | Governor with margin and pre-slowing |
| Automatic restart after STO | Unexpected motion | Explicit safe reset plus normal enable sequence |
| Not re-initializing references after STO | Jump on re-enable | Set target to actual, reset integrators and filters |
| Ignoring PMSM residual movement under STO | Unexpected short rotation | Assess residual movement in the risk assessment |
| Only testing the healthy case | Faulty channels discovered in operation | Test each channel, fault, and loss-of-link scenario |
| Changing safe parameters without re-validation | Unknown safety state | Change control and re-validation procedure |
| Assuming a drive's SIL rating makes the machine SIL-rated | Overstated integrity | Evaluate the complete safety function including sensors, logic, and actuators |
| Relying on ROS-level or application-level stop commands as the safety stop | Middleware failure removes protection | Hardwired or certified safety communication and drive-level functions |

---

**Conclusion**

STO, SS1, and SLS form a small, layered toolkit that lets drives provide safe behavior independent of the standard controller. STO removes torque-producing energy through redundant, diagnosed channels and is the safe state to which other functions fall back. SS1 adds a controlled deceleration before STO, shortening stop time and distance compared with coasting and giving a defined reaction when the stop itself fails. SLS keeps the axis below a risk-assessed speed limit using safe feedback, with a configured reaction on violation. Real systems must budget reaction time, stop time, and stop distance with measured worst-case values, coordinate brakes with torque removal, protect safe parameters, use certified safety communication, and validate each function with fault-injection tests. For control software engineers, the practical rule is to keep enforcement in the certified safety layer while the standard software observes safety status, stays inside the limits with margin, slows down in advance of limit transitions, and recovers through explicit, bumpless enable sequences.

---

**Related Topics**

- Safe Stop 2, Safe Operating Stop, and safe standstill monitoring
- Safe Brake Control and brake test procedures
- Safely-Limited Position, Safe Direction, and safe limit switches
- Safe Torque and force limiting for collaborative robots
- Fail Safe over EtherCAT, CIP Safety, and PROFIsafe protocol principles
- Safety PLC programming and certified function blocks
- Safe encoder technologies and safe feedback interfaces
- Speed and separation monitoring and protective separation distance calculations
- Risk assessment methods (ISO 12100) and safety requirements specification
- PL and SIL verification: PFH calculation, diagnostic coverage, common-cause failure
- Validation planning and documentation for machinery safety
- Coordinating standard control software with safety status in ros2_control systems