## Machine safety in robotic work cells


Machine safety in a robotic work cell is the discipline of identifying hazards created by robots and the machinery around them, then reducing the resulting risk to an acceptable level. It combines physical safeguarding, safety-rated control functions, safe operating procedures, and documented validation. In PLC-based cells, a safety-rated controller usually coordinates guards, sensors, e-stops, and the robot's own safety controller so that a single hazardous event cannot go undetected.

**Key Points**

- Safety is designed from a documented **risk assessment**, not from a checklist of devices.
- Robot cells are governed by robot-specific standards (ISO 10218-1/-2) and by general machinery standards (ISO 12100, ISO 13849-1, IEC 62061, ISO 13855, ISO 14119).
- Safety functions are implemented in **safety-rated hardware and firmware** (safety PLCs, safety I/O, safe fieldbuses, robot safety controllers). Standard PLC logic must never carry a safety function.
- Every safety function needs a target **Performance Level (PL)** or **Safety Integrity Level (SIL)**, and the implementation must be verified against it.
- The whole cell is in scope, not just the robot: positioners, turntables, conveyors, tools, fixtures, and process equipment such as welders and dispensers.
- Validation, change management, and periodic testing are part of the safety design.

---

### Scope and Terminology

**Robot cell (robot system plus integration):** An industrial robot (manipulator plus controller), end-effector, workpiece handling, and all ancillary machinery, integrated as one machine and safeguarded as a unit.

| Term | Meaning |
| --- | --- |
| Maximum space | The full volume the robot, end-effector, and workpiece can sweep, including all axis extremes |
| Restricted space | A portion of the maximum space limited by mechanical stops or safety-rated soft axis limits |
| Operating space | The portion of the restricted space actually used by the programmed task |
| Safeguarded space | The area protected by safeguards, typically inside the perimeter guard |
| Collaborative workspace | A space within the safeguarded space where robot and human can work simultaneously |
| Safety function | A control function whose failure could increase risk (for example, "stop robot when door opens") |
| Performance Level (PL) | A discrete level a–e (ISO 13849-1) expressing the ability of a safety function to perform under foreseeable conditions |
| SIL | Safety Integrity Level 1–3 (IEC 62061 / IEC 61508), an alternative measure of safety-function reliability |
| ESPE | Electro-Sensitive Protective Equipment (light curtains, laser scanners) |
| OSSD | Output Signal Switching Device, the redundant, self-monitored safety outputs of an ESPE |
| EDM | External Device Monitoring, feedback that checks contactors or valves actually dropped out |

---

### Standards and Regulatory Framework

| Standard | Focus |
| --- | --- |
| ISO 12100 | General principles of risk assessment and risk reduction for machinery |
| ISO 10218-1 | Safety requirements for the industrial robot itself (manufacturer) |
| ISO 10218-2 | Safety requirements for robot systems, cells, and integration (integrator) |
| ISO/TS 15066 | Collaborative robot operation (speed and separation, power and force limiting, etc.) |
| ISO 13849-1 / -2 | Safety-related parts of control systems: PL, categories, validation |
| IEC 62061 | Functional safety of electrical, electronic, and programmable control systems (SIL) |
| IEC 61508 | Generic functional safety framework for E/E/PE systems |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13857 | Safety distances to prevent reaching hazard zones |
| ISO 13854 | Minimum gaps to avoid crushing of body parts |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 14120 | General requirements for guards |
| ISO 13850 | Emergency stop function |
| IEC 60204-1 | Electrical equipment of machines, including stop categories 0/1/2 |
| IEC 61800-5-2 | Safe drive functions (STO, SS1, SLS, SOS, and others) |
| IEC 62443 | Industrial cybersecurity, relevant for protecting safety configurations |
| ANSI/RIA R15.06 | US national adoption of ISO 10218 |
| CSA Z434 | Canadian national robot safety standard |
| OSHA 29 CFR 1910.212 / 1910.147 | US general machine guarding and lockout/tagout (no robot-specific OSHA standard) |

**Regulatory context (EU):** Directive 2006/42/EC (Machinery Directive) currently applies, and Regulation (EU) 2023/1230 (Machinery Regulation) applies from 20 January 2027. Both require a risk assessment, essential health and safety compliance, a technical file, and CE marking.

**Version note:** ISO 10218-1 and ISO 10218-2 were revised in 2025 (earlier editions were 2011). The revised editions restructure requirements and integrate collaborative-operation content previously published in ISO/TS 15066 [Inference: confirm clause numbering and normative status against the purchased standard text]. Requirements, PL targets, and terminology can differ between editions, so always design against the edition applicable to the project.

---

### Risk Assessment and Hazard Identification

The ISO 12100 process is iterative:

1. Determine the limits of the machine (intended use, foreseeable misuse, space, time, life cycle).
2. Identify hazards across all life-cycle phases (installation, teaching, production, cleaning, maintenance, fault recovery).
3. Estimate risk (severity of harm, frequency and duration of exposure, probability of the event, possibility of avoidance).
4. Evaluate risk and decide whether reduction is required.
5. Reduce risk using the **three-step method**:
   - Inherently safe design (remove the hazard, reduce speed and force).
   - Safeguarding and complementary protective measures (guards, ESPE, interlocks, safety-rated functions).
   - Information for use (warnings, training, procedures, residual-risk documentation).
6. Verify the residual risk and re-assess.

**Typical hazards in robot cells**

| Hazard | Source | Typical measures |
| --- | --- | --- |
| Crushing, impact, shearing | Arm motion, end-effector, positioner, turntable | Perimeter guarding, ESPE, restricted space, speed limits |
| Trapping between robot and fixed structure | Insufficient clearance to fences, columns, fixtures | Clearances per ISO 13854, mechanical stops |
| Ejected or dropped workpiece | Gripper power loss, vacuum loss | Spring-applied/failsafe grippers, guards rated for impact, load-holding valves |
| Unexpected start-up | Restart during entry, stored energy | Interlocks with guard locking, lockout/tagout, restart lockout |
| Gravity drop of axes | Brake release, motor power loss | Brake testing, mechanical blocking during maintenance |
| Stored pneumatic/hydraulic energy | Grippers, clamps, tool changers | Exhaust valves, pressure relief, dump valves |
| Electrical | Drives, DC bus, welding supplies | Isolation, discharge time checks, IEC 60204-1 measures |
| Thermal, arc, UV | Welding, cutting, hot parts | Screens, PPE, interlocked access |
| Laser radiation | Laser processing tools | Enclosure, interlocks (laser safety standards apply) |
| Fumes, dust, noise | Process | Extraction, enclosure, hearing protection |
| Unintended motion during teaching | Programming inside the cell | T1 mode, enabling device, speed limit |
| Human-robot contact | Collaborative applications | SMS/SSM/PFL/HG method selection, contact limits |

Hazards from the process and ancillary machinery must be assessed with the robot. The whole cell is treated as an integrated machine.

---

### Safety Architecture Overview

A robotic work cell usually has three layers:

1. **Field devices:** guard switches, e-stops, light curtains, scanners, enabling devices, mode selectors, and reset buttons.
2. **Cell-level safety controller:** a safety PLC or safety relay that evaluates the inputs and issues stop commands.
3. **Robot safety controller:** the manufacturer's safety-rated functions (safe stop, limited speed, zone monitoring) and the power stage, whose drive safe torque off removes torque.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 490" width="800" height="490" role="img" aria-label="Robotic Work Cell Safeguarding Layout (svg_diagram)">
<title>Robotic Work Cell Safeguarding Layout (svg_diagram)</title>
<rect x="0" y="0" width="800" height="490" fill="#ffffff" stroke="#999999" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Robotic Work Cell Safeguarding Layout (svg_diagram)</text>

<line x1="150" y1="70" x2="590" y2="70" stroke="#444444" stroke-width="4" />
<line x1="590" y1="70" x2="590" y2="400" stroke="#444444" stroke-width="4" />
<line x1="150" y1="70" x2="150" y2="160" stroke="#444444" stroke-width="4" />
<line x1="150" y1="260" x2="150" y2="400" stroke="#444444" stroke-width="4" />
<line x1="150" y1="400" x2="290" y2="400" stroke="#444444" stroke-width="4" />
<line x1="450" y1="400" x2="590" y2="400" stroke="#444444" stroke-width="4" />

<line x1="150" y1="160" x2="150" y2="260" stroke="#1e6fd9" stroke-width="6" />
<text x="10" y="200" font-family="Arial, sans-serif" font-size="12" fill="#222222">Interlocked door</text>
<text x="10" y="216" font-family="Arial, sans-serif" font-size="12" fill="#222222">(guard locking)</text>

<line x1="290" y1="400" x2="450" y2="400" stroke="#d62828" stroke-width="6" />
<text x="370" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Light curtain (ESPE)</text>
<text x="370" y="444" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Minimum distance S from ISO 13855</text>

<rect x="320" y="330" width="100" height="50" fill="#eeeeee" stroke="#666666" />
<text x="370" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Load station</text>

<circle cx="370" cy="220" r="120" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="8,6" />
<text x="370" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Maximum space (dashed)</text>
<circle cx="370" cy="220" r="22" fill="#f4a300" stroke="#8a5a00" stroke-width="2" />
<text x="370" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Robot</text>

<circle cx="125" cy="120" r="10" fill="#d62828" stroke="#7a0000" stroke-width="2" />
<text x="60" y="124" font-family="Arial, sans-serif" font-size="12" fill="#222222">E-stop</text>
<rect x="105" y="300" width="28" height="40" fill="#cccccc" stroke="#555555" />
<text x="10" y="355" font-family="Arial, sans-serif" font-size="12" fill="#222222">Teach pendant</text>
<text x="10" y="371" font-family="Arial, sans-serif" font-size="12" fill="#222222">(E-stop + enabling)</text>

<rect x="620" y="70" width="160" height="60" fill="#e8f0fe" stroke="#1e6fd9" stroke-width="2" />
<text x="700" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Safety PLC</text>
<text x="700" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cell safety logic</text>
<rect x="620" y="300" width="160" height="60" fill="#fdecea" stroke="#d62828" stroke-width="2" />
<text x="700" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Robot safety controller</text>
<text x="700" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">STO / SLS / SOS</text>
<line x1="700" y1="130" x2="700" y2="300" stroke="#555555" stroke-width="2" />
<text x="706" y="220" font-family="Arial, sans-serif" font-size="11" fill="#222222">Safety bus</text>
<line x1="620" y1="330" x2="388" y2="232" stroke="#555555" stroke-width="2" />
<line x1="620" y1="100" x2="590" y2="100" stroke="#555555" stroke-width="2" />
<text x="400" y="478" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Blue = interlocked guard, Red = ESPE / e-stop, Dashed = robot maximum space</text>
</svg>

---

### Safeguarding Devices and Measures

#### Fixed Guards and Perimeter Fencing

- Fixed guards require a tool to remove and give the most reliable protection.
- Fence height and openings must respect the reach distances of ISO 13857. A perimeter guard height of at least about 1400 mm is common practice [Inference: the exact requirement is edition- and application-dependent].
- Guards must resist the impact of ejected parts, tools, or workpieces. Verify material and mounting against the worst-case energy.
- Maintain crush-avoidance gaps per ISO 13854. Commonly cited minimum gaps are 500 mm (body), 300 mm (head), 180 mm (leg), 120 mm (foot), 120 mm (arm), 100 mm (hand/wrist/fist), and 25 mm (finger).

#### Interlocked Guards

Movable guards (doors, gates) that give access to the hazard zone use interlocking devices per ISO 14119.

| Interlock type | Description | Typical use |
| --- | --- | --- |
| Type 1 | Mechanical, cam-operated, no coding | Discouraged for high-risk doors |
| Type 2 | Tongue-operated, low coding | General guards |
| Type 3 | Non-contact, uncoded | Low-level defeat resistance |
| Type 4 | Non-contact, coded (RFID or magnetic) | Preferred for robot cell doors |

- **Guard locking** (power-to-lock or power-to-unlock) keeps the guard closed until hazardous motion has stopped. It is needed when the stopping time is longer than the time to reach the hazard.
- Use **two channels** (two contacts or two sensors) with cross-monitoring and a discrepancy time.
- Reduce defeat opportunities: fasten actuators non-removably, use coded actuators, and separate the interlock from easy bypass paths (ISO 14119 defeat-resistance principles).
- Provide an **escape release** so a person inside the cell can open the door.

#### Emergency Stop

- Red mushroom button on a yellow background, self-latching, with manual reset only (ISO 13850).
- Reachable from every operating position and at the teach pendant.
- E-stop is a complementary protective measure and never replaces safeguarding.
- Resetting the e-stop must not itself restart the robot.

#### Enabling Device and Teach Pendant

- Three-position enabling switch: released (off), middle (enable), fully pressed (off). Panic pressing must remove enabling.
- Required for teaching or program verification inside the safeguarded space.
- Used together with manual reduced-speed mode.

#### Electro-Sensitive Protective Equipment (ESPE)

| Device | Application | Notes |
| --- | --- | --- |
| Light curtain (Type 4, IEC 61496) | Access opening, load station | Resolution set by detection capability (14, 30, 40 mm and so on) |
| Safety laser scanner | Area monitoring, floor-level detection, protective and warning fields | Field switching by cell state; supports speed and separation strategies |
| Safety mat / pressure-sensitive floor | Floor presence sensing | Bumpers and mats detect presence inside the cell |
| Safety camera or radar | Complex spaces, 3D volumes | Application-dependent |

A **presence-sensing device** at an opening must also address **hidden persons**. A person can pass through the curtain and stand inside the cell where sensors no longer see them. Typical measures are a reset button located outside the cell with a clear view of the whole cell, or additional scanners covering the interior.

#### Mechanical and Software Limits

- Mechanical stops reduce the physical range of axes.
- **Safety-rated soft axis and space limiting** (for example, ABB SafeMove, FANUC DCS, KUKA SafeOperation, Yaskawa FSU) monitors positions with dual-channel safety-rated computation.
- Non-safety-rated software limits do not qualify as safety functions. Use only safety-certified configurable limits for risk reduction.

---

### Safe Motion and Stopping Functions

| Function | Abbreviation | Behavior |
| --- | --- | --- |
| Safe Torque Off | STO | Removes energy that could cause motion. Uncontrolled stop |
| Safe Stop 1 | SS1 | Controlled deceleration, then STO |
| Safe Stop 2 | SS2 | Controlled deceleration, then Safe Operating Stop |
| Safe Operating Stop | SOS | Standstill is monitored while power stays available |
| Safely-Limited Speed | SLS | Speed is monitored against a limit |
| Safely-Limited Position | SLP | Position is monitored against a limit |
| Safe Direction | SDI | Motion is allowed only in one direction |
| Safe Brake Control / Test | SBC / SBT | Brake activation and test in a safety-rated way |
| Safe Tool / Zone monitoring | Vendor-specific | Tool orientation, tool center point, and zone monitoring |

**Stop categories (IEC 60204-1)**

| Category | Behavior |
| --- | --- |
| 0 | Immediate removal of power to actuators (uncontrolled stop) |
| 1 | Controlled stop with power available until standstill, then power removed |
| 2 | Controlled stop with power maintained at standstill |

**Terminology used in robot practice**

- **Protective stop (safeguard stop):** Triggered by guards, ESPE, or other safeguards. The robot stops (often category 2 or SS2) and can resume on reset without a full system restart, depending on the design.
- **Emergency stop:** Category 0 or 1. Power is removed and a manual reset plus a deliberate restart are required.

Category 1 or SS1 is often preferred for robots to reduce mechanical stress and stop faster than a category 0 coast, provided the deceleration meets the required stopping distance.

---

### Safety-Related Control System Design

#### Performance Level and SIL

| PL | PFHD (1/h) | Approx. SIL |
| --- | --- | --- |
| a | ≥ 10⁻⁵ to < 10⁻⁴ | none |
| b | ≥ 3×10⁻⁶ to < 10⁻⁵ | 1 |
| c | ≥ 10⁻⁶ to < 3×10⁻⁶ | 1 |
| d | ≥ 10⁻⁷ to < 10⁻⁶ | 2 |
| e | ≥ 10⁻⁸ to < 10⁻⁷ | 3 |

PFHD is the average probability of dangerous failure per hour. For subsystems that are all in series in a safety function, PFHD values add:

$$PFH_D = \sum_{i=1}^{n} PFH_{D,i}$$

**Example (illustrative values, not tied to a specific product):** input subsystem $2.5\times10^{-8}$, safety logic $1.0\times10^{-8}$, output subsystem $5.0\times10^{-8}$, giving $PFH_D = 8.5\times10^{-8}$ per hour. This value falls in the PL e range, but PL e also demands Category 4 architecture, sufficient diagnostic coverage, and common cause failure measures. The PFHD number alone is not enough.

#### Categories and Architecture

| Category | Principle |
| --- | --- |
| B | Basic safety principles, single channel |
| 1 | Well-tried components and principles, single channel |
| 2 | Single channel with periodic functional test |
| 3 | Redundant, single fault does not lose the safety function, some faults may go undetected |
| 4 | Redundant with high diagnostics, accumulation of faults does not lose the safety function |

Also needed for PL determination (ISO 13849-1):

- **MTTFd** (mean time to dangerous failure per channel): low 3 to less than 10 years, medium 10 to less than 30, high 30 to 100.
- **DCavg** (average diagnostic coverage): none (less than 60%), low (60 to less than 90%), medium (90 to less than 99%), high (99% or more).
- **CCF** (common cause failure): a score of at least 65 points from the ISO 13849-1 measures list is required for Categories 2, 3, and 4.

Robot cell functions such as guard-door stop and e-stop have historically targeted **PL d with Category 3** unless the risk assessment justifies otherwise [Inference: the baseline requirement is edition-dependent, so confirm with the applicable ISO 10218 edition and the project risk assessment].

#### Safety PLC and Safety I/O

Common platforms include Siemens S7-1500F with PROFIsafe, Rockwell GuardLogix with CIP Safety, Beckhoff TwinSAFE with Safety over EtherCAT (FSoE), Omron NX-S, and Pilz PSS. Their common characteristics:

- Redundant, diverse processing with cross-comparison.
- Certified runtime and libraries (typically TÜV-certified).
- Restricted programming languages, typically FBD or LAD with certified function blocks.
- Separate safety program partition with its own password, signature, and version control.
- Safe I/O modules that evaluate dual-channel inputs, discrepancy, and test pulses.

#### Wiring and Diagnostics

- **Dual-channel inputs** for e-stops and door switches, with cross-fault detection through test pulses or separate supply lines.
- **Discrepancy time** monitoring flags a channel mismatch. For door switches it typically ranges from tens to hundreds of milliseconds.
- **OSSD outputs** are redundant, self-testing, and connect to safe inputs. Never connect them to standard inputs.
- **EDM (External Device Monitoring):** Safety output contactors or valves have positive-guided feedback contacts monitored by the safety logic.
- **Short-circuit and cross-circuit detection** in the field wiring.
- Protect the safety supply (24 V) from standard-load interference.

#### Safety Fieldbus and the Black Channel Principle

Safe communication protocols (PROFIsafe, CIP Safety, FSoE) treat the underlying network as a "black channel" and add their own safety layer with:

- Sequence numbers and time-outs (watchdog).
- CRC for data integrity.
- Unique safety addresses to prevent misrouting.
- Authenticity checks and connection IDs.

**Safety function response time**

$$T_{resp} = T_{in} + T_{bus,in} + T_{PLC} + T_{bus,out} + T_{out} + T_{stop}$$

where $T_{in}$ is the sensor and input filter delay, $T_{bus}$ the fieldbus safety update or watchdog contribution (often a multiple of cycle time), $T_{PLC}$ the safety program cycle, $T_{out}$ the output and contactor delay, and $T_{stop}$ the robot's stopping time. Response times must be verified by measurement, not assumed from data sheets alone.

---

### Safety Distance Calculation

The general ISO 13855 formula for detection devices positioned to be crossed by an approach:

$$S = (K \times T) + C$$

- $S$: minimum distance in mm from the detection zone to the hazard zone.
- $K$: approach speed constant in mm/s. It is 2000 mm/s in the general case, or 1600 mm/s where the calculated $S$ exceeds 500 mm and the special formula is applied (the minimum then being 500 mm).
- $T = t_1 + t_2$: total system stopping time in seconds, where $t_1$ is the ESPE response time (including interface and safety logic) and $t_2$ the machine stopping time from stop command to hazard removal.
- $C$: intrusion allowance. For light curtains with detection capability $d \le 40$ mm, $C = 8(d - 14)$ mm (minimum 0). For larger $d$ the standard specifies a different treatment (commonly 850 mm with $K = 1600$ mm/s).

**Example**

Given a light curtain with $d = 30$ mm, safety chain response time $t_1 = 0.020$ s, and a robot measured worst-case stopping time $t_2 = 0.250$ s, then $T = 0.270$ s.

First try $K = 2000$ mm/s:

$$S = (2000 \times 0.270) + 8(30-14) = 540 + 128 = 668\ \text{mm}$$

Since $S > 500$ mm, recalculate with $K = 1600$ mm/s:

$$S = (1600 \times 0.270) + 128 = 432 + 128 = 560\ \text{mm}$$

**Output:** The minimum distance is 560 mm, measured from the light curtain detection plane to the nearest hazardous position of the robot **along the stopping path**. The stopping distance of a robot depends on speed, payload, extension, and axis configuration. Use the worst-case values validated by measurement.

This calculation assumes a perpendicular approach. Angled approaches and other configurations use different formulas in ISO 13855, and the applicable clause must be checked.

---

### Operating Modes and Access Management

| Mode | Purpose | Key safety measures |
| --- | --- | --- |
| Automatic | Production | All guards closed and safeguards active |
| Manual reduced speed (T1) | Teaching, program checking | Speed limited to 250 mm/s at the tool center point (TCP), enabling device required, e-stop |
| Manual high speed (T2) | Program verification at speed | Only where the risk assessment allows, with tighter procedures, if provided at all |
| Collaborative | Shared workspace | Specific method of ISO 10218 or ISO/TS 15066 |
| Maintenance / Recovery | Fault clearing | Lockout/tagout or reduced-risk procedures |

The mode selector must be a safety-rated switch (key or password protected), and mode changes must place the robot in a controlled stop.

**Entry and re-start control**

- **Lockout/Tagout (LOTO):** Energy isolation with personal locks for maintenance. Multi-person entry uses lock-out hasps.
- **Trapped-key systems:** A key removed from the door interlock is the only key that enables reset or start, preventing closing the door with a person inside.
- **Manual reset outside the guarded space:** Restart of the automatic cycle requires a deliberate reset and a distinct start command.
- **Restart interlock:** Prevents automatic restart after a protective stop, guard opening, or e-stop.

**Muting (temporary suspension of a protective function)**

- Muting is allowed only where the risk assessment permits, for example letting a material pallet pass through a light curtain while a person is not the object crossing.
- Requires two or more independent muting sensors, a sequence check, a time limit, and a muting indicator lamp.
- Muting must never let a person pass undetected. It needs a defined position, direction, and time window. PLCopen Safety provides muting function blocks, and safety relay or safety PLC vendors give certified muting logic.

---

### Collaborative Operation

Collaborative operation lets humans and robots share a workspace. Four methods are defined:

| Method | Principle |
| --- | --- |
| Safety-rated monitored stop (SMS) | Robot stops when a human enters and resumes when the human leaves |
| Hand guiding (HG) | Human moves the robot through an enabling device and guiding handle |
| Speed and separation monitoring (SSM) | Robot slows or stops depending on the separation distance from the human |
| Power and force limiting (PFL) | Contact forces and pressures are limited to biomechanical thresholds |

**Speed and separation monitoring: protective separation distance**

$$S_p(t_0) = \int_{t_0}^{t_0+T_r+T_s} v_h(t)\,dt + \int_{0}^{T_r} v_r(t)\,dt + S_s + (C + Z_d + Z_r)$$

- $v_h$: speed of the human toward the hazard.
- $T_r$: robot system reaction time.
- $T_s$: robot stopping time.
- $v_r$: robot speed toward the human during the reaction time.
- $S_s$: robot stopping distance.
- $C$: intrusion distance (how far a body part can reach before detection).
- $Z_d$: position uncertainty of the human-detecting sensor.
- $Z_r$: position uncertainty of the robot.

**PFL**

- Permissible contact forces and pressures depend on the **body region** contacted and the contact type (quasi-static vs transient). The values come from the biomechanical tables in ISO/TS 15066 or the revised ISO 10218 material.
- Force and pressure must be **measured** at the actual application, with an appropriate measurement device and tooling.
- Sharp tools, pinch points, and workpiece geometry can make a "collaborative robot" application unsafe even when the robot arm is inherently limited. The risk assessment covers the **application**, not just the robot model.
- Head and face contact should be avoided unless specifically justified.

---

### Safety Logic Programming Example

The following is a conceptual sketch in IEC 61131-3 Structured Text using PLCopen Safety function block names. Many safety PLC vendors restrict safety programs to FBD or LAD with certified vendor blocks, so treat this only as an illustration of the logic structure. Real safety code must run in the certified safety runtime with vendor-certified blocks, be verified, and be signed off according to vendor and standard requirements.

```pascal
PROGRAM Cell_Safety
VAR
    // Safe inputs (already evaluated by the F-DI modules)
    sEStop_OK        : SAFEBOOL;   // E-stop chain healthy
    sDoorA           : SAFEBOOL;   // Door switch channel 1
    sDoorB           : SAFEBOOL;   // Door switch channel 2
    sLightCurtain_OK : SAFEBOOL;   // ESPE OSSD status
    sContactorFB1    : SAFEBOOL;   // EDM feedback
    sContactorFB2    : SAFEBOOL;

    // Standard (non-safe) reset request from the outside-cell reset button
    xResetPB         : BOOL;

    // Function block instances
    fbEStop   : SF_EmergencyStop;
    fbDoor    : SF_GuardMonitoring;
    fbESPE    : SF_ESPE;
    fbEDM     : SF_EDM;

    // Combined enable
    sCellEnable      : SAFEBOOL;
    sRobotSafeguardStop : SAFEBOOL;  // To robot safety controller (dual-channel F-DO)
END_VAR

// E-stop with manual reset
fbEStop(Activate := TRUE,
        S_EStopIn := sEStop_OK,
        S_StartReset := FALSE,
        S_AutoReset := FALSE,
        Reset := xResetPB);

// Interlocked door with discrepancy monitoring
fbDoor(Activate := TRUE,
       S_GuardSwitch1 := sDoorA,
       S_GuardSwitch2 := sDoorB,
       DiscrepancyTime := T#200MS,
       S_StartReset := FALSE,
       S_AutoReset := FALSE,
       Reset := xResetPB);

// Light curtain at load station with manual reset
fbESPE(Activate := TRUE,
       S_ESPE_In := sLightCurtain_OK,
       S_StartReset := FALSE,
       S_AutoReset := FALSE,
       Reset := xResetPB);

// Combine safety conditions
sCellEnable := fbEStop.S_EStopOut
           AND fbDoor.S_GuardMonitoring
           AND fbESPE.S_ESPE_Out;

// Output with external device monitoring
fbEDM(Activate := TRUE,
      S_OutControl := sCellEnable,
      S_EDM1 := sContactorFB1,
      S_EDM2 := sContactorFB2,
      MonitoringTime := T#300MS,
      S_StartReset := FALSE,
      Reset := xResetPB);

sRobotSafeguardStop := fbEDM.S_EDM_Out;
END_PROGRAM
```

**Notes on the example**

- The reset input must be a **manual, rising-edge** action from a physically separate device positioned so the operator can see the whole cell.
- Standard (non-safety) logic may **read** safety status for diagnostics and HMI display, but must not write to safety variables or influence safety outputs.
- Diagnostic codes (for example, `DiagCode`) should be exposed to the standard PLC and HMI to speed up fault finding.
- Behavior of the exact function block interface and reset semantics can vary by vendor and library version.

---

### Cell Safety States and Reset Sequence

```mermaid
stateDiagram-v2
    [*] --> Safe_Stop
    Safe_Stop --> Ready: Safety reset (all circuits closed)
    Ready --> Auto: Mode AUTO and start
    Ready --> Manual_T1: Mode T1 and enabling switch held
    Auto --> Protective_Stop: Guard open or ESPE trip
    Manual_T1 --> Protective_Stop: Enabling released
    Protective_Stop --> Ready: Cause cleared and reset
    Auto --> Safe_Stop: E-stop
    Manual_T1 --> Safe_Stop: E-stop
    Protective_Stop --> Safe_Stop: E-stop or fault
```

```mermaid
flowchart TD
    A["Power on / Safety PLC boot"] --> B{"All safety inputs healthy?<br/>(E-stops, guards, ESPE, EDM)"}
    B -- No --> C["Cell state: SAFE STOP<br/>Robot power removed (STO)"]
    B -- Yes --> D["Wait for manual reset<br/>(outside hazard zone)"]
    D --> E{"Reset from valid location<br/>with full view of cell?"}
    E -- No --> C
    E -- Yes --> F["Safety outputs enabled"]
    F --> G["Operator acknowledges start"]
    G --> H["Robot in AUTO"]
    H -->|Guard opened or ESPE interrupted| I["Protective stop (SS1 or SS2)"]
    I --> D
    H -->|E-stop pressed| C
```

---

### Worked Example: Two-Station Welding Cell

**Description:** A six-axis welding robot serves two fixtures on a turntable. The operator loads parts at the front opening while the robot welds at the back station. A service door gives access to the robot side.

**Hazards identified:** robot motion, turntable crushing, arc flash and UV, spatter, fumes, and unexpected start during loading.

**Safety measures**

- Perimeter guard with a service door using a Type 4 coded interlock with guard locking.
- Light curtain (30 mm resolution) at the load opening, with an outside-cell reset.
- Turntable rotation is only enabled when the light curtain is clear and the operator-side fixture is confirmed unlocked.
- UV-filtering screens on viewing windows.
- Fume extraction interlocked with the weld enable.
- Teach pendant with e-stop and enabling device; T1 mode limits speed to 250 mm/s.

**Safety I/O mapping**

| Device | Function | Channels | Target | Reaction | Reset |
| --- | --- | --- | --- | --- | --- |
| E-stop (perimeter, pendant) | Emergency stop | 2 | PL d, Cat 3 | SS1 then STO, weld off | Manual |
| Service door interlock (Type 4) | Guard monitoring and locking | 2 | PL d, Cat 3 | Protective stop, door lock held until stopped | Manual outside cell |
| Light curtain (load opening) | Operator detection | OSSD 2 | PL d, Cat 3 | Turntable stop and robot protective stop | Manual outside cell |
| Enabling device | T1 motion enable | 2 | PL d, Cat 3 | Stop on release | Automatic on re-press |
| Mode selector | Auto/T1 selection | 2 | PL d, Cat 3 | Controlled stop on change | n/a |
| Turntable drive | STO/SOS | 2 | PL d | Torque removed during load | n/a |
| Contactors (EDM) | Power removal | 2 feedback | PL d | Fault on welded contact | Manual |

**Verification highlights:** stopping time and distance are measured at maximum speed, payload, and extension. The light curtain distance is calculated per ISO 13855 and confirmed on site. Every function is tested for correct reaction and reset behavior.

---

### Validation, Verification, and Commissioning

**Verification and validation activities**

1. **Design verification:** The implemented architecture, category, MTTFd, DC, and CCF are checked against the target PL or SIL (ISO 13849-1 or IEC 62061). Software is reviewed against the safety requirements specification.
2. **Functional testing:** Every safety function is exercised under normal and fault conditions (ISO 13849-2 supports fault-injection style validation).
3. **Response time and stopping distance measurement:** Recorded at worst-case conditions and compared with the values used in the safety distance calculation.
4. **Detection capability test:** Test pieces of the correct size confirm ESPE detection at all positions.
5. **Brake test:** Holding torque and brake function are verified.
6. **Mode and access tests:** T1 speed limit, enabling device, mode selector, and restart lockout.
7. **Electrical checks per IEC 60204-1:** Protective bonding, insulation, and discharge time.
8. **Documentation:** Risk assessment, safety requirements specification, schematics, safety program printout with checksum or signature, test reports, and the user manual with residual risks.

**Commissioning checklist**

- Safety configuration checksums or signatures recorded and matched to the documented version.
- All e-stops functionally tested, including the pendant.
- Every guard interlock tested for the correct stop and lock behavior.
- No bypass or jumper remains in the safety circuits.
- Signage, floor markings, and lockout points installed.
- Personnel trained on entry, reset, and recovery procedures.

---

### Maintenance, Change Management, and Cybersecurity

- **Periodic testing:** e-stop cycling, interlock checks, ESPE tests, brake tests, and reset checks at intervals set by the risk assessment and manufacturer recommendations. Reliability calculations assume proof-test intervals and a mission time (commonly 20 years for ISO 13849-1).
- **Change management:** Any change to robot programs that alter the space or speed, safety configuration, safety PLC program, layout, tooling, or process requires reassessment. Re-validate the affected safety functions.
- **Access control for safety configuration:** Password protect safety programs and robot safety parameters, use separate roles for safety and standard programmers, and store configuration signatures.
- **Cybersecurity (IEC 62443):** Segment networks, restrict engineering-station access, disable unused services, and protect the integrity of safety configurations.
- **Diagnostics:** Log safety events and diagnostic codes for fast fault finding and trend analysis.

---

### Common Pitfalls

- **Treating the robot as the only hazard** and ignoring positioners, tooling, and ancillary equipment.
- **Using standard PLC logic or standard I/O for safety functions.**
- **Calculating safety distance from data sheet values** instead of measured stopping time and worst-case response time.
- **Ignoring hidden persons** after light curtain or door reset.
- **Auto-reset of guards or ESPE** in a way that lets a person be inside the hazard zone at restart.
- **Bypasses and jumpers** left in place after commissioning.
- **Assuming a collaborative robot is inherently safe**, when tooling, workpieces, and the application create the hazards.
- **Overlooking gripper and stored-energy hazards** at power loss.
- **Insufficient defeat resistance** on interlock switches.
- **Not re-validating after changes** to speeds, zones, or safety programs.
- **Depending on e-stop as the primary safeguard.**

**Conclusion**

Machine safety in robotic work cells depends on a structured chain: risk assessment, safeguarding design, safety-rated control implementation, verification against a PL or SIL, and disciplined operation and maintenance. The PLC's role is to coordinate certified safety devices and functions while keeping standard control logic strictly separate. Actual requirements depend on the applicable standard editions, national regulations, and the specific application, so a competent safety engineer should sign off the design.

---

**Related Topics**

- ISO 12100 risk assessment methodology and risk-estimation tools
- ISO 13849-1 PL calculation, SISTEMA software, and worked architectures
- IEC 62061 and IEC 61508 SIL verification
- Safe motion functions in servo drives (STO, SS1, SLS, SDI, SBC)
- Safety PLC programming with PLCopen Safety function blocks
- PROFIsafe, CIP Safety, and Safety over EtherCAT (FSoE) configuration
- Safety laser scanner field configuration and dynamic field switching
- Speed and separation monitoring and power and force limiting measurement
- Safety of mobile robots and AMRs (ISO 3691-4, ANSI/RIA R15.08)
- Lockout/tagout procedures and trapped-key systems
- Laser and welding process safety in robotic cells
- Cybersecurity for safety-instrumented and robot control networks (IEC 62443)
- CE marking, technical file preparation, and Machinery Regulation (EU) 2023/1230 requirements