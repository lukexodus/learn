## Safe Torque Off and Safe Drive Functions


### Introduction and Purpose

Electric drives (frequency inverters and servo amplifiers) are the most common source of hazardous motion in modern machinery. Removing power from a drive with a contactor in the motor supply line is the traditional way to stop it, but contactors are bulky and wear out, and they interrupt the motor circuit in ways that complicate drive control. Modern drives instead integrate **safety functions inside the drive itself**: the drive's own electronics are certified to guarantee that torque is not produced, or that speed and position stay within monitored limits.

These functions are defined for adjustable speed electrical power drive systems in IEC 61800-5-2. The most fundamental one is **Safe Torque Off (STO)**. Further functions (SS1, SS2, SOS, SLS, SDI, SLP, SBC, SSM and others) build on it by adding controlled deceleration, standstill monitoring, speed and position limiting, and brake control.

Drive-integrated safety brings several benefits:

- It reduces or eliminates motor-side contactors, saving space and wear.
- It shortens response times, because the drive acts directly on its own power stage.
- It allows the machine to remain in production-ready condition (DC bus charged, communication active) while the hazard is controlled, which shortens restart times.
- It enables functions such as reduced-speed access and monitored standstill that a simple power cut-off cannot provide.

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| PDS (Power Drive System) | The complete drive: the converter (CDM), the motor, and the sensors and connected components. |
| BDM / CDM | Basic Drive Module (power converter) and Complete Drive Module (BDM plus control and auxiliaries). |
| PDS(SR) | A power drive system suitable for use in safety-related applications, i.e., one that implements safety functions to the requirements of IEC 61800-5-2. |
| Safety function | A control function whose failure can increase risk, e.g., preventing motor torque when a guard door opens. |
| STO | Safe Torque Off: energy that can generate torque is not supplied to the motor. |
| Stop category | IEC 60204-1 classification of how a machine stops (0, 1, or 2). |
| OSSD | Output Signal Switching Device, the redundant, test-pulsed safety output pair of a safety sensor or controller. |
| PL | Performance Level (a to e) per ISO 13849-1. |
| SIL | Safety Integrity Level (1 to 3 for machinery) per IEC 62061 / IEC 61508. |
| PFH | Probability of dangerous Failure per Hour, the metric for continuous or high-demand safety functions. |
| HFT | Hardware Fault Tolerance. HFT = 1 means a single fault does not lose the safety function. |
| DC / DCavg | Diagnostic Coverage, the fraction of dangerous failures detected by diagnostics. |
| EDM | External Device Monitoring, a feedback check that a controlled device actually reached its safe state. |
| PELV | Protective Extra-Low Voltage, the supply type normally required for safety signals. |
| Coast-down | Uncontrolled deceleration of a motor and load after torque is removed, governed by inertia and friction. |
| Passivation | Safe substitution of input values, or de-energization of outputs, when a safety I/O fault is detected. |

### Standards Landscape

Always verify edition and regional adoption for the project at hand.

| Standard | Relevance |
| --- | --- |
| IEC 61800-5-2 | Functional safety requirements for adjustable speed drive systems. Defines STO, SS1, SS2, SOS, SLS, SDI, SLP, SBC, SSM, and related functions. |
| IEC 61800-5-1 | Electrical, thermal, and energy safety of drive systems (shock, insulation, discharge time). It does not cover safety functions. |
| ISO 13849-1 / -2 | Safety-related parts of control systems (PL, Category, MTTFd, DC, CCF) and validation, including fault exclusions. |
| IEC 62061 | Functional safety of machinery control systems (SIL, PFH, SIL claim limits, subsystems). |
| IEC 61508 | Generic functional safety basis used for certifying drive hardware and software. |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines, including stop categories, electrical isolation, and restart behavior. |
| ISO 13850 | Emergency stop. An emergency stop must act as a Category 0 or Category 1 stop. |
| ISO 14118 | Prevention of unexpected start-up, including the role of isolation and of alternative measures. |
| ISO 14119 | Interlocking devices associated with guards, including guard locking. |
| ISO 13855 | Positioning of safeguards, which uses the total stopping time as an input. |
| ISO 10218-1/-2 | Industrial robots. Defines reduced-speed manual operation and safety-rated monitored stop and speed functions. |
| IEC 61784-3 family | Functional safety fieldbus profiles (PROFIsafe, CIP Safety, FSoE) that carry drive safety commands. |
| EU Machinery Directive 2006/42/EC and Machinery Regulation (EU) 2023/1230 | Regulatory frameworks in the EU. [Unverified] Confirm the current application dates and harmonized standard lists for the project. |
| OSHA 29 CFR 1910.147 / 1910.212, ANSI B11, ANSI/RIA R15.06 | North American energy control, safeguarding, and robot requirements. |

### Stop Categories and Drive Stop Functions

IEC 60204-1 defines three stop categories, and IEC 61800-5-2 provides a drive function for each:

| Stop Category (IEC 60204-1) | Behavior | Drive Safety Function | Typical Use |
| --- | --- | --- | --- |
| 0 | Uncontrolled stop: power to the actuator is removed immediately and the load coasts. | STO | Low-inertia axes, brake-supported stops, situations where coast-down distance is acceptable. |
| 1 | Controlled stop: power is kept to decelerate the axis, then removed at standstill. | SS1 | High-inertia loads where coasting would be too long or too violent. |
| 2 | Controlled stop: power is retained at standstill and the position is held. | SS2 followed by SOS | Axes that must hold position, resume quickly, or keep a vertical load. |

An emergency stop must be implemented as Category 0 or 1. The choice between STO and SS1 for an emergency stop is made by risk assessment: if coasting creates a greater hazard (e.g., a heavy flywheel or a long run-out), a controlled stop is required.

### Safe Torque Off

#### Definition and Principle

STO ensures that the drive does not supply energy to the motor that could generate torque (or force, for a linear motor). The motor can therefore not start, and an already rotating motor coasts down. STO is the drive's counterpart to opening a motor contactor, but it is implemented inside the drive's power stage control path.

Technically, the drive's inverter uses power semiconductors (typically IGBTs) switched by gate drivers. STO breaks the chain from the control processor to the semiconductors through two **independent** paths, so a single fault cannot leave the inverter able to deliver a rotating field.

#### What STO Does and Does Not Do

| STO Does | STO Does Not |
| --- | --- |
| Prevent the power stage from producing torque, so the motor cannot start unexpectedly. | Provide galvanic isolation. The DC bus, mains terminals, and motor terminals can remain at hazardous voltage. |
| Operate in a single-fault-tolerant, diagnosed manner when the drive is certified (commonly dual channel). | Brake the motor. The load coasts, so stopping time may be long. |
| Allow the drive to remain powered, communicating, and ready to resume. | Hold a load against gravity or external forces. A suspended load can fall. |
| Support prevention of unexpected start-up during short interventions, subject to risk assessment. | Monitor standstill, speed, or position. Motion caused by external forces goes undetected. |
| Be triggered by a safety controller, safety relay, or safety fieldbus command. | Replace electrical isolation and lockout for work on the drive or motor circuit. |

Because STO does not isolate the drive electrically, work that exposes persons to electrical hazards still requires disconnection, lockout, voltage verification, and waiting out the DC bus discharge time.

#### Internal Architecture

The following diagram shows the common principle. Exact implementations are vendor-specific: one channel typically blocks the PWM pulses coming from the control processor, and the second removes the gate driver supply or enable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 380" width="920" height="380" role="img" aria-label="STO Dual-Channel Architecture (svg_diagram)">
<title>STO Dual-Channel Architecture (svg_diagram)</title>
<rect width="920" height="380" fill="#ffffff" />
<text x="460" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">STO Dual-Channel Architecture (svg_diagram)</text>
<rect x="20" y="70" width="170" height="220" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="105" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0d47a1">Safety relay /</text>
<text x="105" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0d47a1">safety PLC</text>
<text x="105" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">(OSSD outputs,</text>
<text x="105" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0d47a1">24 V DC PELV)</text>
<rect x="230" y="50" width="520" height="290" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="8 5" />
<text x="740" y="66" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#555555">Drive (PDS(SR))</text>
<rect x="250" y="100" width="100" height="50" fill="#f5f5f5" stroke="#555555" stroke-width="1.5" />
<text x="300" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Control CPU</text>
<text x="300" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">(PWM)</text>
<rect x="380" y="100" width="100" height="50" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="430" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">Pulse inhibit</text>
<text x="430" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">(channel 1)</text>
<rect x="510" y="100" width="90" height="50" fill="#f5f5f5" stroke="#555555" stroke-width="1.5" />
<text x="555" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Gate</text>
<text x="555" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">drivers</text>
<rect x="630" y="100" width="100" height="50" fill="#f5f5f5" stroke="#555555" stroke-width="1.5" />
<text x="680" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">IGBT</text>
<text x="680" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">inverter</text>
<rect x="490" y="230" width="130" height="50" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="555" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">Driver supply cut-off</text>
<text x="555" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">(channel 2)</text>
<line x1="350" y1="125" x2="380" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrSto)" />
<line x1="480" y1="125" x2="510" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrSto)" />
<line x1="600" y1="125" x2="630" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrSto)" />
<line x1="730" y1="125" x2="798" y2="125" stroke="#37474f" stroke-width="2" marker-end="url(#arrSto)" />
<circle cx="830" cy="125" r="30" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="830" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#e65100">M</text>
<path d="M190,80 L430,80 L430,100" fill="none" stroke="#c62828" stroke-width="2" marker-end="url(#arrSto)" />
<text x="300" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">STO1 (24 V = released)</text>
<line x1="190" y1="255" x2="490" y2="255" stroke="#c62828" stroke-width="2" marker-end="url(#arrSto)" />
<text x="340" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">STO2 (24 V = released)</text>
<line x1="555" y1="230" x2="555" y2="150" stroke="#c62828" stroke-width="2" marker-end="url(#arrSto)" />
<path d="M230,312 L105,312 L105,290" fill="none" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrSto)" />
<text x="240" y="330" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">STO status feedback (EDM / diagnostics)</text>
<text x="460" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Either channel removed: torque-producing power is blocked. Achievable PL / SIL depends on the certified drive model.</text>
</svg>

#### STO Signal Behavior

```mermaid
stateDiagram-v2
    [*] --> STO_Active: power-up
    STO_Active --> STO_Released: both channels high and no discrepancy
    STO_Released --> Ready: drive reports ready
    Ready --> Running: new run command
    Running --> STO_Active: either channel drops
    Ready --> STO_Active: either channel drops
    STO_Released --> STO_Active: either channel drops
    STO_Active --> Fault: channel discrepancy exceeds drive limit
    Fault --> STO_Active: both channels low and fault reset
```

The drive treats loss of either channel as an STO demand. A prolonged disagreement between the channels (one high, one low) is treated as a fault, because it indicates a wiring, safety output, or internal failure.

#### Safety Ratings and Data

Certified drives publish safety data in a safety manual. Typical parameters include:

| Parameter | Meaning |
| --- | --- |
| Achievable PL and Category | e.g., PL e, Category 3 for dual-channel STO. Single-channel variants may reach lower PL values. |
| Achievable SIL / SIL CL | e.g., SIL 3 for the STO function. |
| PFH | Probability of dangerous failure per hour of the STO function. |
| HFT and SFF | Fault tolerance and safe failure fraction (IEC 61508 route). |
| Mission time | Period for which the data is valid, commonly 20 years. |
| Proof test interval | Required periodic test interval, if any. Many STO implementations claim a proof test interval equal to the mission time. [Unverified] Confirm the figure in the drive's manual. |
| Response time | Time from loss of the STO input to loss of torque capability, usually a few milliseconds to tens of milliseconds. [Unverified] Drive-specific. |
| Input characteristics | Voltage, current per channel, tolerated test pulse width, and the maximum discrepancy time. |

The PFH limits used for continuous or high-demand functions are:

| PL (ISO 13849-1) | PFH range (1/h) | Approximate SIL |
| --- | --- | --- |
| a | $10^{-5} \le PFH < 10^{-4}$ | none |
| b | $3\times10^{-6} \le PFH < 10^{-5}$ | none |
| c | $10^{-6} \le PFH < 3\times10^{-6}$ | SIL 1 |
| d | $10^{-7} \le PFH < 10^{-6}$ | SIL 2 |
| e | $10^{-8} \le PFH < 10^{-7}$ | SIL 3 |

The PL correspondence is approximate, and the standards state that PL claims additionally depend on Category, MTTFd, DCavg, and common cause failure measures.

The STO subsystem is only one part of the complete safety function (sensor, logic, drive). For subsystems in series, the PFH values add:

$$PFH_{total} = \sum_{i} PFH_i$$

**Example**

An interlocked guard function uses a safety door switch, a safety PLC, and a drive STO. Illustrative values: $PFH_{switch} = 8.0\times10^{-9}$, $PFH_{PLC} = 3.0\times10^{-9}$, $PFH_{STO} = 4.0\times10^{-9}$.

$$PFH_{total} = 8.0\times10^{-9} + 3.0\times10^{-9} + 4.0\times10^{-9} = 1.5\times10^{-8}\ \text{1/h}$$

**Output**

$PFH_{total} = 1.5\times10^{-8}$ lies in the PL e / SIL 3 band ($10^{-8}$ to $10^{-7}$). The architectural requirements (Category, DCavg, CCF) must also be satisfied for the PL e claim, and the values above are illustrative and not taken from any product.

#### Wiring and Interface Architectures

| Architecture | Description | Notes |
| --- | --- | --- |
| Hardwired dual channel from safety relay | Two safety relay outputs (or one relay with two contacts or solid-state outputs) drive STO1 and STO2. | Simple and widely used. Typically combined with EDM feedback. |
| Safety PLC with OSSD outputs | Two safe 24 V DC outputs (high-side, often test-pulsed) drive STO1 and STO2. | Flexible logic. Check that the drive tolerates the controller's test pulses. |
| Safety fieldbus | A safety telegram (PROFIsafe, CIP Safety, FSoE) carries the STO command to the drive's safety module. | Reduces wiring and supports additional functions (SS1, SLS). Requires safety addressing and configuration. |
| Integrated drive safety module | Drive-resident safety logic (a safety option board or safety card) evaluates safe inputs and implements SS1, SLS, SDI, and others locally. | Shortest reaction times. Safety parameters are protected by a checksum or password. |
| Shared STO bus for multiple drives | One safety output pair feeds STO inputs of several drives. | Verify the total input current, cable length, and that a fault in one drive cannot defeat the group. |

Wiring practices that support the claimed integrity:

- **Power supply:** Use a PELV supply with overvoltage protection, so a supply fault cannot place a high voltage on the STO inputs.
- **Cross-fault protection:** Run STO1 and STO2 so that a short between them is either detected (test pulses with different timing) or excluded under the conditions of ISO 13849-2 (e.g., separate cables, or conductors installed inside a protected electrical enclosure).
- **Segregation:** Keep STO cables away from motor cables to limit EMC coupling.
- **Dedicated terminals:** Do not share STO signals with non-safety signals.
- **Cable limits:** Respect the drive's maximum STO cable length and its permitted capacitance.

#### Test Pulses and Discrepancy

Safety outputs often switch off briefly (a "dark test" of typically hundreds of microseconds up to about a millisecond) to detect shorts to 24 V or cross-faults. The drive's STO input filtering must not interpret these pulses as an STO demand, but the filtering must also not be so slow that response time suffers. [Unverified] Typical pulse tolerances and filtering times vary widely by drive, so confirm them in the drive's safety manual.

Dual-channel inputs also have a **discrepancy time**: if one channel changes state and the other does not follow within the permitted time, the drive reports a fault and stays in the safe state until both channels are low and the fault is reset.

#### Restart Behavior

Restoring the STO inputs only releases the **ability** of the power stage to produce torque. It must not by itself cause motion. A well-designed system ensures that:

- Re-enabling STO does not restart the machine automatically. A new, deliberate start command is required, and the drive's run command is not simply "still present" from before the stop.
- A reset (the controlled action that clears a latched safety stop after the cause is removed, normally from outside the danger zone with a view of it) is performed by the safety system before the start command is accepted.
- After a power-up, STO remains active until the safety function enables it.

[Unverified] Some drives resume running when STO is released while the run command is still held, depending on configuration. This behavior is drive-specific and must be checked, and the machine control should remove the run command whenever STO is active so that a fresh start edge is always required.

#### STO Feedback and External Device Monitoring

The drive provides an STO status output (a relay contact or a transistor output). The safety controller reads it as **EDM** to verify that:

- The STO state matches the demanded state.
- A fault (for example, a stuck channel) is detected before the next demand, which maintains the diagnostic coverage assumed in the safety calculation.

Whether the feedback signal is itself safety-rated or only used for diagnostics depends on the drive and on the architecture, so follow the drive's safety manual.

#### Residual Motion with Permanent-Magnet Motors

IEC 61800-5-2 recognizes that a single fault in the inverter's power semiconductors, while STO is active, may leave a pattern of switching states that can still produce a **limited, non-sustained torque** in some motor types:

- **Induction motors:** No torque at standstill from such a fault, so no motion results.
- **Permanent-magnet synchronous motors:** A limited rotation can occur, bounded by about 180 electrical degrees, so the mechanical angle is

$$\theta_{mech} \le \frac{180^\circ}{p}$$

where $p$ is the number of pole pairs. A motor with 4 poles ($p=2$) may therefore turn by up to $90^\circ$ mechanically. Where a short, bounded movement is hazardous (e.g., a ball screw with a long lead, or a gear), additional measures such as a mechanical brake or guarding are required. [Unverified] The drive manufacturer's safety manual states the permitted assumptions.

#### Applications and Limitations

STO is commonly used:

- For emergency stop (Category 0) when coast-down is acceptable.
- For **prevention of unexpected start-up** during short interventions such as cleaning, jam clearing, or minor adjustment, where the risk assessment accepts STO in place of isolation. For longer tasks, or tasks with electrical hazards, isolation and lockout is needed.
- As the final safe state at the end of an SS1 or SS2 sequence.
- For guard-door interlocking, where opening a door demands torque removal. If the machine's run-out time is long, the guard door must additionally be locked until standstill is confirmed.

### Safe Drive Functions

#### Catalog of Functions

IEC 61800-5-2 defines many functions. The list below covers the most common ones. It is not exhaustive, and not every drive implements all of them.

| Function | Name | Principle |
| --- | --- | --- |
| STO | Safe Torque Off | Removes torque capability. |
| SBC | Safe Brake Control | Provides a safe output to control an external brake, so the brake can be applied safely. |
| SBT | Safe Brake Test | Verifies that the brake can hold the specified load. |
| SS1 | Safe Stop 1 | Controlled deceleration, then STO (Category 1). |
| SS2 | Safe Stop 2 | Controlled deceleration, then SOS (Category 2). |
| SOS | Safe Operating Stop | Monitors standstill with torque available (position or speed monitored). |
| SLS | Safely-Limited Speed | Monitors that speed stays below a limit. |
| SSM | Safe Speed Monitor | Outputs a safe signal indicating speed is below a defined value. |
| SSR | Safe Speed Range | Monitors that speed stays within a minimum and maximum. |
| SDI | Safe Direction | Prevents motion in a defined direction. |
| SLP | Safely-Limited Position | Monitors that position stays within limits. |
| SLI | Safely-Limited Increment | Limits motion to a defined increment. |
| SLA / SAR | Safely-Limited Acceleration / Safe Acceleration Range | Monitors acceleration. |
| SLT | Safely-Limited Torque | Monitors that torque (or force) stays below a limit. |
| SCA | Safe Cam | Outputs a safe signal for position ranges. |
| SMT | Safe Motor Temperature | Monitors motor temperature. |

When a monitoring function detects a violation, it triggers a defined **fault reaction**, usually STO or SS1, and sometimes SBC as well.

#### Safe Stop 1 (SS1)

SS1 brings the axis to a stop under drive control and then activates STO. The IEC 61800-5-2 second edition distinguishes variants (confirm exact naming in the edition applied):

| Variant | Behavior |
| --- | --- |
| SS1-t (time controlled) | The drive decelerates, and STO is activated after a safe, configured time delay, regardless of the actual speed. |
| SS1-a (acceleration controlled) | The deceleration is monitored against a limit. STO is activated when speed falls below a standstill threshold, or immediately if the monitoring limit is violated. |
| SS1-r (ramp monitored) | The speed is monitored against a defined ramp (envelope). STO is activated at standstill, or immediately if the speed leaves the ramp envelope. |

SS1-t needs no safe speed feedback, which makes it inexpensive. Its drawback is that it cannot detect a failed ramp until the timer expires, so the worst-case travel before STO must be evaluated. SS1-a and SS1-r require safe speed measurement (a safety-rated encoder or a safe encoderless estimation) but react immediately to a failed ramp.

```mermaid
flowchart TD
    A["SS1 request from safety logic"] --> B["Start safe timer and begin drive-controlled deceleration"]
    B --> C{"Ramp within monitored limits? (SS1-a or SS1-r only)"}
    C -- "No" --> F["Activate STO immediately"]
    C -- "Yes" --> D{"Timer elapsed or speed below standstill threshold?"}
    D -- "No" --> C
    D -- "Yes" --> F
    F --> G["Optional: SBC applies the brake"]
    G --> H["Safe state - restart needs reset and a new run command"]
```

Design considerations for SS1:

- **Energy handling:** Deceleration returns energy to the DC bus. A braking resistor or regenerative supply must absorb it, otherwise a DC bus overvoltage trip can abort the ramp and leave the axis coasting.
- **Supply loss:** If mains power fails during SS1, controlled deceleration is no longer possible, so a brake or other mechanism must back it up.
- **Latching:** Once SS1 starts, it must complete, even if the original demand disappears during the ramp.
- **Time setting:** The SS1-t delay must exceed the real ramp time plus tolerance, and the time must be protected against unauthorized change.

#### Safe Stop 2 and Safe Operating Stop

SS2 decelerates the axis under control and then enters SOS, which monitors that the axis stays at standstill (within a position window or below a speed threshold) while torque remains available. If SOS is violated, a fault reaction (typically STO or SS1) is triggered. SS2/SOS is used where the axis must hold position under power, resume quickly, or resist external forces, without waiting to rebuild a position reference.

Unlike STO, SOS **monitors** the axis, so unwanted motion is detected. Unlike SS1/STO, the axis remains energized, which means that torque is still available to move it. Therefore SOS does not by itself make it safe to reach into hazardous areas unless the risk assessment accounts for that.

#### Safely-Limited Speed, Safe Speed Monitor, Safe Direction, and Safe Position

- **SLS** allows motion up to a safe limit, for example during setup or manual intervention. Entering SLS normally requires the axis to decelerate to below the limit within a defined time. Speed beyond the limit triggers a fault reaction. A commonly used reduced speed in robot applications is 250 mm/s (as in ISO 10218), but the limit for any machine comes from its risk assessment and the application standard.
- **SSM** produces a safe output signal when speed is below a threshold. A typical use is releasing a **guard locking** device: the guard may be unlocked only when the drive signals safe standstill (or after a time delay longer than the worst-case run-down time).
- **SDI** permits motion in one direction only, for example to retract a tool but not to advance.
- **SLP** and **SLI** limit travel range or increments, such as a software-independent limit switch.

An SLS-based operating state typically looks like this:

```mermaid
stateDiagram-v2
    [*] --> Normal: full-speed operation
    Normal --> SLS_Entry: reduced speed requested
    SLS_Entry --> SLS_Active: speed below limit within allowed time
    SLS_Entry --> SS1_Stop: limit not reached in time
    SLS_Active --> SS1_Stop: speed exceeds limit or feedback fault
    SLS_Active --> Normal: reduced speed released and safe conditions confirmed
    SS1_Stop --> STO_State: stop complete
    STO_State --> [*]
```

#### Safe Brake Control and Brake Test

Where STO or SS1 alone cannot hold the load (vertical axes, tilted axes, axes pushed by process forces), a mechanical brake is required. SBC provides a safe, typically dual-channel control of the brake so that it applies when torque is removed. Key points:

- **Spring-applied, electrically released brakes** are used so the brake applies on loss of power.
- **Sequencing:** The brake must be applied at, or slightly before, the time torque is removed. Releasing torque before the brake takes effect lets the load fall.
- **Holding versus braking:** Many brakes are holding brakes designed for static load, with limited dynamic energy rating. Repeated dynamic stops can overheat and wear them.
- **SBT** periodically verifies the brake's holding torque by commanding torque against the applied brake and checking that no motion occurs, to detect brake degradation.

#### Safe Feedback and Sensing

Functions beyond STO need safe speed or position information.

| Source | Notes |
| --- | --- |
| Safety-rated encoder (dual-channel, certified to SIL 2/3 or PL d/e) | Common for servo drives. Digital safety protocols exist (e.g., functional-safety variants of EnDat 2.2 and HIPERFACE DSL). |
| Two independent sensors | Redundant incremental or sin/cos encoders, or an encoder plus a proximity switch, compared by the drive. |
| Encoderless estimation | The drive estimates speed from motor voltage and current. Typically limited to specific motor types and accuracy, and mostly for stopping and speed monitoring. |
| Safe fieldbus feedback | Position or status from the drive passed to the safety PLC. |

Mechanical coupling matters: encoder-to-load connections (keyed shafts, couplings, gear lash) are failure points that may need fault exclusion arguments, additional sensors, or conservative limits.

### Selecting a Drive Safety Function

```mermaid
flowchart TD
    A["Hazard analysis: motion hazard identified"] --> B{"Is uncontrolled coast-down acceptable?"}
    B -- "Yes" --> C["STO"]
    B -- "No" --> D{"Must torque stay available at standstill?"}
    D -- "No" --> E["SS1 then STO"]
    D -- "Yes" --> F["SS2 then SOS"]
    C --> G{"Can gravity or external force move the axis?"}
    E --> G
    F --> G
    G -- "Yes" --> H["Add SBC with mechanical brake, consider SBT"]
    G -- "No" --> I{"Is access needed while the axis moves?"}
    H --> I
    I -- "Yes" --> J["Add SLS, SDI, or SLP with enabling device"]
    I -- "No" --> K["Add SSM or SOS signal for guard locking release"]
    J --> L["Validate stopping time and distance"]
    K --> L
```

| Need | Typical Function |
| --- | --- |
| Prevent unexpected start-up during a brief intervention | STO |
| Emergency stop of a low-inertia axis | STO (Category 0) |
| Emergency stop of a high-inertia axis | SS1 (Category 1) |
| Hold position under power, resume quickly | SS2 and SOS |
| Hold a vertical load | SBC with a mechanical brake (plus STO or SS1) |
| Setup or teach at reduced speed | SLS with an enabling device |
| Prevent reversing into a hazard | SDI |
| Limit travel range | SLP |
| Unlock a guard only at standstill | SSM or SOS signal to the guard locking device |

### Calculations

#### Coast-Down After STO

For a rotating axis with total inertia $J$ (motor plus reflected load) and initial angular speed $\omega_0$, assume a constant friction torque $T_f$ opposing motion. The coast-down time and angle are

$$t_{coast} = \frac{J\,\omega_0}{T_f}$$



$$\theta_{coast} = \frac{J\,\omega_0^{2}}{2\,T_f}$$

With purely viscous friction the speed decays exponentially and never reaches zero in theory, so the constant-friction model is a simplification. Real systems combine several effects, so measure stopping behavior on the machine.

**Example**

A motor and load with $J = 0.02\ \text{kg·m}^2$ run at 3000 rpm, so $\omega_0 = 2\pi \cdot 3000/60 = 314.16\ \text{rad/s}$ (50 rev/s). Friction torque is $T_f = 0.5\ \text{N·m}$. During a controlled SS1 ramp the drive supplies a decelerating torque of $T_d = 5\ \text{N·m}$ (friction neglected). The axis drives a ball screw with 10 mm lead. For SS1-t, a delay of 2.0 s is configured. The ramp failure case assumes the drive cannot decelerate and the speed stays at the initial value until STO activates, which overestimates travel and is therefore conservative.

$$t_{coast} = \frac{0.02 \cdot 314.16}{0.5} = 12.57\ \text{s}$$



$$\theta_{coast} = \frac{0.02 \cdot 314.16^{2}}{2 \cdot 0.5} = 1973.9\ \text{rad} \approx 314.2\ \text{rev}$$



$$t_{ramp} = \frac{0.02 \cdot 314.16}{5} = 1.257\ \text{s},\quad \theta_{ramp} = \frac{\omega_0 t_{ramp}}{2} \approx 31.4\ \text{rev}$$

**Output**

| Case | Time to stop | Revolutions | Screw travel (10 mm/rev) |
| --- | --- | --- | --- |
| STO from 3000 rpm (friction only) | 12.57 s | 314.2 | 3.14 m |
| SS1 ramp works as intended | 1.26 s | 31.4 | 0.314 m |
| SS1-t ramp failure: full speed for 2.0 s, then STO coast | 14.57 s | 414.2 | 4.14 m |

The comparison shows why long coast-down makes STO unsuitable for high-inertia axes, and why SS1-t's worst case after a ramp failure can be much larger than the intended stop. SS1-a / SS1-r, or an added brake, bound this case.

#### SS1 Delay Setting

The SS1-t delay $t_{SS1}$ must satisfy

$$t_{SS1} \ge t_{ramp,max} + t_{margin}$$

where $t_{ramp,max}$ is the longest ramp time under worst-case load, speed, and DC bus conditions. In the example, 2.0 s against a 1.26 s ramp gives a margin of roughly 59 percent, which is also the point at which the unwanted travel increases. A balance between nuisance coasting and travel must be struck.

#### Fall Distance of a Suspended Load

If a vertical axis loses torque before the brake takes effect, the load free-falls for the brake engagement delay $t_b$ (no counterbalance assumed):

$$s = \frac{1}{2}\,g\,t_b^{2}$$

With $t_b = 80\ \text{ms}$: $s = 0.5 \cdot 9.81 \cdot 0.08^2 = 0.0314\ \text{m}$ (about 31 mm), and this does not yet include the brake's own slip distance.

#### Total Stopping Time and Safe Distance

The stopping time entering a safety distance calculation includes every contribution:

$$T = t_{sensor} + t_{logic} + t_{STO} + t_{stop}$$

For an approach to a light-curtain-protected danger zone, the minimum distance per ISO 13855 is

$$S = K \cdot T + C$$

where $K$ is the approach speed (commonly 2000 mm/s for distances up to 500 mm, and 1600 mm/s above that) and $C$ is an additional distance depending on the sensor's resolution.

**Example**

Illustrative values: sensor response 20 ms, safety logic 10 ms, STO response 10 ms, mechanical stop (brake-assisted) 300 ms, so $T = 0.340\ \text{s}$. For a 14 mm resolution curtain $C = 0$, and with $K = 1600\ \text{mm/s}$:

$$S = 1600 \cdot 0.340 + 0 = 544\ \text{mm}$$

**Output**

$S = 544\ \text{mm}$, which exceeds 500 mm, so the use of $K = 1600\ \text{mm/s}$ is consistent. Always check the applicable edition of ISO 13855 for the formula's conditions.

### Implementation Sketches

The following structured text is for illustration of the logic only. Production STO, SS1, and monitoring logic must be implemented with certified safety function blocks, a certified safety controller, or the drive's own safety module, and values such as timers must be verified for the specific hardware.

#### Safety-Side SS1-t Sequence

```pascal
FUNCTION_BLOCK FB_SafeStop1_Timed
VAR_INPUT
    RequestOK           : BOOL;  // TRUE = no stop demand (e.g., guard closed, E-stop healthy)
    Reset               : BOOL;  // validated reset pulse (use a monitored reset in a real design)
    UseSpeedMonitor     : BOOL;  // TRUE if a safe speed signal is available
    SpeedBelowThreshold : BOOL;  // from a safe speed monitor (standstill)
END_VAR
VAR_OUTPUT
    STO_Out         : BOOL;  // TRUE = STO released (drives both STO channels via safe outputs)
    RampDownRequest : BOOL;  // request to the drive for controlled deceleration
    RunPermit       : BOOL;  // permission for the standard control to command run
    SS1_Active      : BOOL;
END_VAR
VAR
    State  : INT := 0;       // 0 STO active (initial), 1 Run permitted, 2 SS1 deceleration
    tDelay : TON;
    rReset : R_TRIG;
END_VAR
VAR CONSTANT
    T_SS1 : TIME := T#2s;    // must exceed worst-case ramp time plus margin
END_VAR

rReset(CLK := Reset);
tDelay(IN := (State = 2), PT := T_SS1);

CASE State OF
    0: // STO active, safe state after power-up or after a completed stop
        STO_Out         := FALSE;
        RampDownRequest := FALSE;
        RunPermit       := FALSE;
        SS1_Active      := FALSE;
        IF RequestOK AND rReset.Q THEN
            State := 1;
        END_IF;

    1: // Run permitted
        STO_Out         := TRUE;
        RampDownRequest := FALSE;
        RunPermit       := TRUE;
        SS1_Active      := FALSE;
        IF NOT RequestOK THEN
            State := 2;
        END_IF;

    2: // SS1: controlled deceleration, STO follows
        STO_Out         := TRUE;     // power stage stays available for the ramp
        RampDownRequest := TRUE;
        RunPermit       := FALSE;
        SS1_Active      := TRUE;
        // The sequence completes even if RequestOK returns to TRUE during the ramp
        IF tDelay.Q OR (UseSpeedMonitor AND SpeedBelowThreshold) THEN
            State := 0;              // STO applied; restart needs reset and a new run command
        END_IF;
END_CASE;
```

#### Standard-Controller STO Supervision (Non-Safety Diagnostics)

The standard PLC must never be the means by which STO is achieved. It can, however, supervise the drive state and enforce a fresh start edge after STO.

```pascal
FUNCTION_BLOCK FB_STO_Supervision
VAR_INPUT
    STO_Cmd      : BOOL;  // from the safety program, TRUE = STO released
    STO_ActiveFb : BOOL;  // drive status, TRUE = STO active (torque disabled)
    StartRequest : BOOL;  // operator or sequence start request
END_VAR
VAR_OUTPUT
    RunCmd           : BOOL;  // run command to the drive
    DiscrepancyAlarm : BOOL;  // commanded and reported STO state disagree
END_VAR
VAR
    tDisc      : TON;
    rStart     : R_TRIG;
    RunLatched : BOOL;
    RunPermit  : BOOL;
END_VAR

// Expected: STO_ActiveFb = NOT STO_Cmd
tDisc(IN := (STO_ActiveFb = STO_Cmd), PT := T#500ms);
DiscrepancyAlarm := tDisc.Q;

RunPermit := STO_Cmd AND (NOT STO_ActiveFb) AND (NOT DiscrepancyAlarm);

// Any STO demand cancels the run latch, so a fresh start edge is always required
IF NOT STO_Cmd THEN
    RunLatched := FALSE;
END_IF;

rStart(CLK := StartRequest);
IF rStart.Q AND RunPermit THEN
    RunLatched := TRUE;
END_IF;

RunCmd := RunLatched AND RunPermit;
```

### Platform Implementation Notes

Product names, option modules, and function availability change over time. Confirm against the current documentation of the exact drive and firmware.

| Platform | Typical Elements (examples) |
| --- | --- |
| Siemens SINAMICS | Safety Integrated Basic Functions (STO, SBC, SS1 via terminals) and Extended Functions (SOS, SS2, SLS, SDI, SSM, SLP and others via terminals or PROFIsafe). Acceptance test and checksum documentation. |
| Rockwell Automation | PowerFlex drives with STO option or Safe Speed Monitor option modules. Kinetix servo drives with integrated safety over CIP Safety or hardwired. |
| ABB | ACS880 drives with STO and optional functional safety modules for SS1, SLS, SDI, SBC, SSM, and others. |
| Beckhoff | TwinSAFE logic with EtherCAT drives. Safety over EtherCAT (FSoE) carries STO and extended drive safety commands. |
| B&R | Integrated safe motion options with SafeMOTION-type functionality. |
| Schneider Electric | Altivar drives with STO and optional safety function modules. |
| PLCopen Safety | Defines standard safety function block concepts. [Unverified] Drive-oriented block names and availability vary by library version. |
| Safety networks | PROFIsafe, CIP Safety, and FSoE transport safe commands and status, including STO demands and feedback, between safety controller and drive. |

### Verification and Validation

Validation per ISO 13849-2 (or IEC 62061 verification) should include functional testing and fault injection, performed and documented at commissioning and after any change to wiring, parameters, or firmware.

| Test | Expected Result |
| --- | --- |
| Remove both STO channels while the motor runs | Torque is removed, motor coasts, and the drive indicates STO active. |
| Remove only channel 1, then only channel 2 | The drive enters the safe state in each case and reports a fault or discrepancy. |
| Hold one channel high and the other low beyond the discrepancy time | The drive faults and remains in the safe state until the fault is reset. |
| Restore STO inputs while a run command is present | The motor does not restart automatically. |
| Restore STO and give a new start command after reset | Normal start occurs. |
| Disconnect an STO wire, short STO1 to STO2, short to 24 V and 0 V | The wire break or short leads to the safe state or is detected as a fault. |
| Power-up with STO inputs low | No torque is produced. |
| Verify EDM feedback | Feedback follows the commanded state, and a simulated mismatch is detected by the safety controller. |
| Measure STO response time at the drive output | Response is within the time used in the stopping calculation. |
| Measure actual stopping time and distance at maximum speed and load | Values do not exceed those assumed in the safe distance calculation. |
| Test SS1 at the highest-energy operating point | Ramp completes within the configured delay, and no DC bus overvoltage trip occurs. |
| Induce a ramp failure (where safe to do so) | SS1-a / SS1-r activates STO immediately. SS1-t activates STO at timer expiry. |
| Exceed SLS limit under test conditions | The configured fault reaction (STO or SS1) occurs. |
| Vertical axis: trigger STO or SS1 with a load | The brake holds the load, and the measured drop is within the assumed value. |
| Brake test (SBT) | The brake holding torque is confirmed, and a degraded brake is detected. |
| Safety parameter protection | Safety parameters are locked, and changes require authorization and produce a new checksum or signature. |
| Network safety link loss (safety fieldbus) | The drive enters its fail-safe reaction within the configured watchdog time. |

### Common Design Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Treating STO as electrical isolation | Electric shock risk during maintenance | Use proper isolation and lockout, verify absence of voltage, and wait out DC bus discharge. |
| Relying on STO to hold a vertical load | Load falls | Add a mechanical brake with safe control and sequence it correctly. |
| Using STO where coast-down distance is unacceptable | Excess stopping time and distance | Use SS1 or add a brake, and recalculate the safe distance. |
| Single wire or shared cable for both STO channels | Single fault defeats both channels | Separate cabling, or justify a fault exclusion per ISO 13849-2. |
| Standard PLC output driving STO | No safety integrity | Use a safety controller, safety relay, or safety fieldbus. |
| Ignoring test pulses from safety outputs | Nuisance trips or lost diagnostics | Match the drive's input filter to the safety output, per both safety manuals. |
| Automatic restart when STO is released with run command present | Unexpected start-up | Remove the run command during STO and require a fresh start edge. |
| SS1-t delay set arbitrarily | Either premature STO or excessive travel on ramp failure | Calculate from the real ramp time and evaluate the failure travel. |
| No braking resistor or regeneration for SS1 | DC bus overvoltage aborts the ramp | Size braking capability for the worst-case energy. |
| Safety parameters left unprotected | Unauthorized changes weaken the function | Use checksums, passwords, and change control. |
| STO status feedback ignored | Undetected accumulation of faults | Wire the feedback as EDM and evaluate it in the safety logic. |
| Missing validation after parameter change | Unknown safety performance | Revalidate and update the documented checksum or signature. |
| Guard unlocked on a fixed timer shorter than run-down | Access to a moving axis | Use a safe standstill signal, or a timer longer than the worst-case run-down time. |

### Documentation and Lifecycle

- Record each drive safety function in the safety requirements specification with its function description, required PL or SIL, response time, and fault reaction.
- Retain the drive manufacturer's safety manual and certificates, and confirm that the installed firmware and hardware revision are covered.
- Document safety parameters (limits, delays, thresholds) with their rationale, and record the checksums or signatures after validation.
- Keep wiring documentation showing channel separation and any fault exclusions with their justification.
- Document stopping time and distance measurements and the assumptions behind them.
- Define proof test and periodic inspection intervals, including brake tests, for the full mission time.
- Control changes through management of change, and repeat validation whenever hardware, firmware, wiring, or parameters change.
- Provide operating and maintenance instructions that describe what STO and the other safe drive functions do and do not protect against.

**Key Points**

- STO removes the drive's ability to generate torque through two independent channels, but it provides no electrical isolation, no braking, no load holding, and no motion monitoring.
- IEC 61800-5-2 maps stop functions to the stop categories of IEC 60204-1: STO to Category 0, SS1 to Category 1, and SS2 to Category 2.
- SS1 variants differ in how they detect a failed ramp: SS1-t waits for a timer, while SS1-a and SS1-r monitor the ramp and trigger STO immediately. The worst-case travel must be calculated.
- Coast-down after STO can be long for high-inertia loads, so the stopping time used in safe distance calculations must come from the real machine.
- Vertical and externally loaded axes need a mechanical brake with safe control (SBC), correct sequencing, and periodic testing.
- Releasing STO must never restart the machine. A reset and a fresh start command are required.
- Wiring integrity (separation, PELV supply, cross-fault handling, test pulse compatibility) and EDM feedback underpin the claimed PL or SIL.
- All drive safety functions must be implemented in certified hardware and validated with functional tests and fault injection.

**Conclusion**

Safe Torque Off and the broader family of safe drive functions let the drive itself act as a certified safety component, replacing bulky motor-side switching with fast, diagnosed, and flexible protection. STO provides the fundamental guarantee that no torque is produced, while SS1, SS2, SOS, SLS, SDI, SLP, SBC, and SSM add controlled stopping, monitored standstill, limited speed and position, and safe brake control. Choosing the right function starts from the risk assessment and the stopping behavior of the real axis. A correct design then combines proper wiring, a certified safety controller, safe feedback where needed, calculated and measured stopping performance, and a documented validation. Verify all parameters, function availability, and standard clauses against the current editions and the specific product documentation for the application.

**Related Topics**

- Emergency stop circuit design and stop categories (IEC 60204-1, ISO 13850)
- Prevention of unexpected start-up and lockout/tagout integration (ISO 14118)
- Safety light curtain selection and safe distance calculation (ISO 13855)
- Interlocked guards with guard locking and standstill release (ISO 14119)
- Safety relay and safety PLC wiring, OSSD test pulses, and external device monitoring
- Safety fieldbus profiles for drives (PROFIsafe, CIP Safety, Safety over EtherCAT)
- Safe encoders, safe feedback interfaces, and encoderless safe speed estimation
- Mechanical brakes: selection, dynamic ratings, and safe brake test
- Braking resistors, regenerative supplies, and DC bus energy management
- Performance Level determination and verification (ISO 13849-1) and SIL (IEC 62061)
- Safety parameter protection, checksums, and acceptance testing of drive safety functions
- Robot safety functions: safety-rated monitored stop and speed and separation monitoring (ISO 10218, ISO/TS 15066)