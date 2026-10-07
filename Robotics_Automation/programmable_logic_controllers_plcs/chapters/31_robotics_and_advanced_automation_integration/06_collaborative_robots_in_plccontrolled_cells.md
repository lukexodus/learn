## Collaborative Robots in PLC-Controlled Cells


### Overview

A **collaborative robot (cobot)** is an industrial robot designed, or configured, so that a person and the robot can share a workspace while the robot is powered and in automatic operation. In a PLC-controlled cell, the PLC acts as the cell coordinator. It sequences the machines, conveyors, feeders, fixtures, and safety devices around the robot and exchanges commands and status with the cobot's own controller.

Two concerns must be kept separate in every design:

- **Coordination (standard control):** job selection, handshakes, part presence, cycle sequencing, recipes, and diagnostics. This is normally done by the standard PLC program in IEC 61131-3 languages.
- **Protection (safety control):** the safety functions that keep a person from being hurt. These run on safety-rated hardware, either a safety PLC or the cobot's certified safety controller, and never depend on the standard program.

**Key Points**

- A cobot is not automatically safe. Collaboration is a property of the *application* (robot, tool, workpiece, layout, speeds, and safeguarding), not only of the robot.
- The PLC coordinates the cell, while safety functions run in a separate, validated safety channel.
- Integration quality depends on a clearly defined interface (I/O map or fieldbus data structure), a robust handshake, and a watchdog on communication.

### Standards and Regulatory Context

| Standard / Regulation | Relevance |
| --- | --- |
| ISO 10218-1 / ISO 10218-2 | Safety requirements for industrial robots (robot itself) and robot systems/integration. The 2025 revisions consolidate collaborative requirements that were previously in ISO/TS 15066. |
| ISO/TS 15066 | Technical specification for collaborative robot systems, including body-region force and pressure guidance. Verify its current status against the edition of ISO 10218 you are working to. |
| ISO 12100 | General principles of risk assessment and risk reduction for machinery. |
| ISO 13849-1 | Performance Level (PL) and Category design of safety-related control parts. |
| IEC 62061 / IEC 61508 | Safety Integrity Level (SIL) approach for functional safety of machinery control systems. |
| IEC 60204-1 | Electrical equipment of machines, including stop categories 0, 1, and 2 and emergency stop requirements. |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts. |
| ANSI/RIA R15.06 and RIA TR R15.606 | North American adoptions of ISO 10218 and ISO/TS 15066. |
| EU Machinery Directive 2006/42/EC, Machinery Regulation (EU) 2023/1230 | EU legal framework. The Regulation is scheduled to replace the Directive from January 2027; confirm applicability dates for your market. |

Safety functions on collaborative applications are commonly required to reach **PL d, Category 3** (ISO 13849-1) or an equivalent SIL 2 (IEC 62061). The required level always comes from the application's risk assessment, so treat this as a typical value rather than a rule.

### Four Collaborative Operating Modes

ISO 10218 and ISO/TS 15066 describe four collaborative techniques. They may be combined within one cell.

| Mode | Principle | Typical PLC-Cell Implementation |
| --- | --- | --- |
| **Safety-rated Monitored Stop (SMS)** | Robot stops (SS2-type stop, power stays on) when a person enters the collaborative space, and resumes when the person leaves. | Light curtain or area scanner into safety input; robot resumes automatically or after a reset. |
| **Hand Guiding (HG)** | Operator moves the robot by hand through a guiding device with an enabling device and emergency stop. | Teach mode, part-loading assistance; requires safety-rated reduced speed and monitored stop. |
| **Speed and Separation Monitoring (SSM)** | Robot speed is reduced as separation distance decreases; robot stops if the minimum protective separation distance is violated. | Multi-zone laser scanner, radar, or 3D sensor connected to safety controller; safety-rated speed limits. |
| **Power and Force Limiting (PFL)** | Contact between robot and person is permitted, but forces and pressures are limited to acceptable values. | Inherently designed cobot with force/torque-limited joints; speed limited so measured contact values stay within limits. |

### Cell Architecture

A typical PLC-controlled collaborative cell contains:

- **Standard PLC:** sequencing, recipe/job management, interlocks, alarm handling, and data logging.
- **Safety controller:** a safety PLC or safety-rated modules that process emergency stops, door switches, scanners, light curtains, enabling devices, and mode selectors.
- **Cobot controller:** the robot's own motion controller and safety controller, exposing digital I/O and fieldbus data.
- **End-of-arm tooling (EOAT):** gripper, screwdriver, dispenser, vision camera, etc.
- **Peripherals:** feeders, conveyors, fixtures, vision systems, and CNC or press machines being tended.
- **HMI/SCADA:** operator interface for mode selection, start/stop, fault acknowledgement, and diagnostics.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" font-family="Arial, sans-serif" font-size="13">
<title>Collaborative Cell Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="460" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Collaborative Cell Architecture (svg_diagram)</text>
<rect x="40" y="55" width="200" height="50" rx="6" fill="#eef2f7" stroke="#334155" stroke-width="1.5" />
<text x="140" y="85" text-anchor="middle" fill="#111111">HMI / SCADA</text>
<rect x="40" y="140" width="200" height="80" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="140" y="175" text-anchor="middle" fill="#111111">Standard PLC</text>
<text x="140" y="196" text-anchor="middle" fill="#111111">(sequencing, recipes)</text>
<rect x="40" y="260" width="200" height="80" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="140" y="295" text-anchor="middle" fill="#111111">Safety Controller</text>
<text x="140" y="316" text-anchor="middle" fill="#111111">(PL d / SIL 2)</text>
<rect x="40" y="370" width="200" height="50" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="140" y="400" text-anchor="middle" fill="#111111">E-Stop / Door / Enable</text>
<rect x="400" y="140" width="200" height="80" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="500" y="175" text-anchor="middle" fill="#111111">Cobot Controller</text>
<text x="500" y="196" text-anchor="middle" fill="#111111">(motion + robot safety)</text>
<rect x="700" y="140" width="170" height="80" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="785" y="175" text-anchor="middle" fill="#111111">Cobot Arm</text>
<text x="785" y="196" text-anchor="middle" fill="#111111">+ Gripper (EOAT)</text>
<rect x="400" y="360" width="200" height="60" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="500" y="386" text-anchor="middle" fill="#111111">Area Laser Scanner</text>
<text x="500" y="406" text-anchor="middle" fill="#111111">(warning + protective zones)</text>
<line x1="140" y1="105" x2="140" y2="140" stroke="#334155" stroke-width="2" />
<line x1="240" y1="180" x2="400" y2="180" stroke="#1e40af" stroke-width="2.5" />
<text x="320" y="168" text-anchor="middle" font-size="11" fill="#111111">PROFINET / EtherNet/IP / Modbus TCP</text>
<text x="320" y="200" text-anchor="middle" font-size="11" fill="#111111">(non-safety data)</text>
<line x1="600" y1="180" x2="700" y2="180" stroke="#166534" stroke-width="2.5" />
<line x1="140" y1="220" x2="140" y2="260" stroke="#334155" stroke-width="2" />
<text x="150" y="245" font-size="11" fill="#111111">status</text>
<path d="M240,300 H500 V220" fill="none" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="8,4" />
<text x="370" y="292" text-anchor="middle" font-size="11" fill="#111111">Safety I/O or PROFIsafe / CIP Safety / FSoE</text>
<path d="M400,390 H290 V320 H240" fill="none" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="8,4" />
<text x="345" y="412" text-anchor="middle" font-size="11" fill="#111111">OSSD outputs</text>
<line x1="140" y1="370" x2="140" y2="340" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="8,4" />
<line x1="640" y1="300" x2="680" y2="300" stroke="#1e40af" stroke-width="2.5" />
<text x="690" y="304" font-size="11" fill="#111111">Standard data</text>
<line x1="640" y1="325" x2="680" y2="325" stroke="#b91c1c" stroke-width="2.5" stroke-dasharray="8,4" />
<text x="690" y="329" font-size="11" fill="#111111">Safety-rated signals</text>
</svg>

### Integration Approaches

There are three common control-authority models.

| Model | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **PLC as master** | PLC selects jobs and issues start commands; cobot executes stored programs. | Central control, consistent HMI, easy diagnostics. | Requires clean handshake design; robot programs still need maintenance on the pendant. |
| **Robot as master** | Cobot program drives the sequence; PLC provides I/O and machine interlocks. | Fast to commission for simple pick-and-place. | Cell logic is split, and it is harder to standardize across cells. |
| **Hybrid** | PLC owns cell state and job dispatch; cobot owns detailed motion and tool logic. | Balanced, scalable, and the most common in production. | Needs a well-documented interface specification. |

### Communication Options

| Interface | Typical Use | Notes |
| --- | --- | --- |
| **Discrete digital I/O** | Start, stop, ready, done, simple job select (binary or one-hot). | Simple and deterministic; limited data width. |
| **PROFINET (IO device)** | Siemens-centric cells, cyclic process data. | Cobot exposes a GSDML file; PLC configures it as an IO device. |
| **EtherNet/IP (adapter)** | Rockwell-centric cells, cyclic implicit I/O. | Cobot provides an EDS file; often used with Add-On Instructions or vendor libraries. |
| **EtherCAT** | Tight motion or drive integration. | Less common between PLC and cobot, more common inside the cobot. |
| **Modbus TCP** | Simple register exchange over Ethernet. | Broadly supported; not deterministic; watch byte and word order. |
| **OPC UA** | Vertical integration, diagnostics, MES/IIoT data. | Best for information, not for hard real-time coordination or safety. |
| **PROFIsafe / CIP Safety / FSoE (Safety over EtherCAT)** | Safety-rated data over the same physical network. | Black-channel protocols that add safety-rated telegrams; requires certified devices at both ends. |

Fieldbus safety protocols can carry safety signals, but the hardwired approach (dual-channel OSSD or relay/safety I/O wiring) remains common because it is simple to validate.

### Interface Design

Define the PLC-to-cobot interface as a structured, documented data block.

**Example: Interface data map**

| Direction | Signal | Type | Description |
| --- | --- | --- | --- |
| PLC → Cobot | Enable | BOOL | Permission to operate in automatic (non-safety) |
| PLC → Cobot | StartCycle | BOOL | Start the selected job (level, held until acknowledged) |
| PLC → Cobot | JobId | INT | Program/job number to execute |
| PLC → Cobot | Heartbeat | BOOL | Toggles each second to prove the PLC is alive |
| PLC → Cobot | AckFault | BOOL | Fault acknowledge (rising edge) |
| Cobot → PLC | Ready | BOOL | Robot initialized and able to accept a job |
| Cobot → PLC | Running | BOOL | Job in progress |
| Cobot → PLC | CycleDone | BOOL | Job completed |
| Cobot → PLC | InHome | BOOL | Robot at defined home/safe pose |
| Cobot → PLC | ProtectiveStop | BOOL | Robot stopped by a safeguard (status only) |
| Cobot → PLC | ReducedMode | BOOL | Robot in reduced-speed safety configuration |
| Cobot → PLC | Fault | BOOL | Robot fault present |
| Cobot → PLC | FaultCode | INT | Vendor or application fault number |
| Cobot → PLC | ActiveJobId | INT | Echo of the executing job |
| Cobot → PLC | Heartbeat | BOOL | Toggles to prove the cobot is alive |

**Key Points**

- Status bits such as ProtectiveStop and ReducedMode are informational. They must never be used to perform a safety function.
- Use a job echo (ActiveJobId) to confirm that the cobot received the intended command.
- Document byte order, word order, and data type sizes when mapping fieldbus registers, because mismatches are a frequent cause of commissioning delays.

### Handshake Pattern

A four-phase handshake prevents missed or repeated starts.

1. PLC sets JobId, then raises StartCycle.
2. Cobot acknowledges by raising Running (and echoing ActiveJobId).
3. Cobot raises CycleDone when the job completes.
4. PLC drops StartCycle; cobot drops Running and CycleDone, returning to Ready.

```mermaid
sequenceDiagram
    participant PLC as Standard PLC
    participant CB as Cobot Controller
    PLC->>CB: JobId written, StartCycle = 1
    CB-->>PLC: Running = 1, ActiveJobId echoed
    Note over CB: Executes pick and place motion
    CB-->>PLC: CycleDone = 1, Running = 0
    PLC->>CB: StartCycle = 0
    CB-->>PLC: CycleDone = 0, Ready = 1
```

### Cell State Machine

A PLC state machine gives the cell predictable behavior across start-up, pauses, and faults.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Init: Safety healthy and heartbeat OK
    Init --> Ready: Cobot Ready and InHome
    Ready --> StartReq: Part available and job valid
    StartReq --> Executing: Running and job echo match
    StartReq --> Fault: Start acknowledge timeout
    Executing --> CycleDone: CycleDone from cobot
    CycleDone --> Ready: CycleDone cleared
    Executing --> Paused: Protective stop or pause
    Paused --> Executing: Operator resume and stop cleared
    Executing --> Fault: Robot fault, timeout, heartbeat lost
    Paused --> Fault: Timeout or robot fault
    Fault --> Idle: Fault acknowledged and conditions clear
```

### Structured Text Implementation

The following sketch uses IEC 61131-3 Structured Text. Adapt data types, timer syntax, and I/O addressing to the target PLC platform, since dialects and libraries vary by vendor.

```iecst
TYPE UDT_CobotIn :
STRUCT
    Heartbeat      : BOOL;
    Ready          : BOOL;
    Running        : BOOL;
    CycleDone      : BOOL;
    InHome         : BOOL;
    ProtectiveStop : BOOL;   // status only, not a safety signal
    ReducedMode    : BOOL;
    Fault          : BOOL;
    FaultCode      : INT;
    ActiveJobId    : INT;
END_STRUCT
END_TYPE

TYPE UDT_CobotOut :
STRUCT
    Heartbeat  : BOOL;
    Enable     : BOOL;
    StartCycle : BOOL;
    AckFault   : BOOL;
    JobId      : INT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_CobotCell
VAR_INPUT
    xSafetyOK      : BOOL;   // status from safety controller (non-safe copy)
    xPartAvailable : BOOL;
    xResume        : BOOL;   // operator confirmation after a protective stop
    xAckFault      : BOOL;
    iJobRequest    : INT;
    stCobotIn      : UDT_CobotIn;
END_VAR
VAR_OUTPUT
    stCobotOut     : UDT_CobotOut;
    iState         : INT;
    xCellFault     : BOOL;
END_VAR
VAR
    tonHbWatchdog  : TON;
    tonStartAck    : TON;
    tonCycle       : TON;
    tonHbToggle    : TON;
    xHbPrev        : BOOL;
    xHbChanged     : BOOL;
    xHbLost        : BOOL;
END_VAR

// --- PLC heartbeat: toggle once per second ---
tonHbToggle(IN := NOT tonHbToggle.Q, PT := T#1S);
IF tonHbToggle.Q THEN
    stCobotOut.Heartbeat := NOT stCobotOut.Heartbeat;
END_IF;

// --- Cobot heartbeat watchdog ---
xHbChanged := (stCobotIn.Heartbeat <> xHbPrev);
xHbPrev    := stCobotIn.Heartbeat;
tonHbWatchdog(IN := NOT xHbChanged, PT := T#3S);
xHbLost := tonHbWatchdog.Q;

// --- Global fault conditions ---
IF (iState <> 0) AND (iState <> 90) THEN
    IF xHbLost OR stCobotIn.Fault THEN
        iState := 90;
    END_IF;
END_IF;

// --- Timers driven by state ---
tonStartAck(IN := (iState = 30), PT := T#1S);
tonCycle   (IN := (iState = 40), PT := T#60S);

CASE iState OF
    0:  // IDLE
        stCobotOut.Enable     := FALSE;
        stCobotOut.StartCycle := FALSE;
        xCellFault            := FALSE;
        IF xSafetyOK AND NOT xHbLost THEN
            iState := 10;
        END_IF;

    10: // INIT
        stCobotOut.Enable := TRUE;
        IF stCobotIn.Ready AND stCobotIn.InHome THEN
            iState := 20;
        END_IF;

    20: // READY
        IF xPartAvailable AND (iJobRequest > 0) THEN
            stCobotOut.JobId      := iJobRequest;
            stCobotOut.StartCycle := TRUE;
            iState := 30;
        END_IF;

    30: // START REQUEST (wait for acknowledge)
        IF stCobotIn.Running AND (stCobotIn.ActiveJobId = stCobotOut.JobId) THEN
            iState := 40;
        ELSIF tonStartAck.Q THEN
            iState := 90;
        END_IF;

    40: // EXECUTING
        IF stCobotIn.CycleDone THEN
            stCobotOut.StartCycle := FALSE;
            iState := 50;
        ELSIF stCobotIn.ProtectiveStop THEN
            iState := 60;
        ELSIF tonCycle.Q THEN
            iState := 90;
        END_IF;

    50: // CYCLE DONE (wait for cobot to clear CycleDone)
        IF NOT stCobotIn.CycleDone THEN
            iState := 20;
        END_IF;

    60: // PAUSED (protective stop)
        IF xResume AND NOT stCobotIn.ProtectiveStop THEN
            iState := 40;
        END_IF;

    90: // FAULT
        stCobotOut.StartCycle := FALSE;
        stCobotOut.Enable     := FALSE;
        xCellFault            := TRUE;
        stCobotOut.AckFault   := xAckFault;
        IF xAckFault AND xSafetyOK AND NOT stCobotIn.Fault AND NOT xHbLost THEN
            stCobotOut.AckFault := FALSE;
            iState := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

**Key Points**

- The standard program only *reacts* to safety status. The actual stopping is performed by the safety controller and the cobot's safety system.
- Whether a cobot may restart automatically after a protective stop, or must wait for an operator reset, is a risk-assessment decision. The example uses an operator resume input as the conservative choice.
- Behavior of timers, edge detection, and data alignment varies between PLC vendors and firmware versions; verify against the target platform.

### Safety Functions and Safeguarding

Typical safety functions in a collaborative cell:

| Safety Function | Typical Devices | Stop Behavior |
| --- | --- | --- |
| Emergency stop | Mushroom pushbuttons, pendant e-stop | Stop category 0 or 1 (IEC 60204-1) |
| Protective (safeguard) stop | Light curtain, area scanner, safety mat, door switch | Stop category 2 (safety-rated monitored stop) or 1 |
| Safety-rated speed limit | Cobot safety configuration, scanner zone switch | Monitored reduced speed |
| Safety-rated tool/TCP force limit | Cobot safety configuration | Stop when force limit exceeded |
| Safety-rated workspace limit (joint/Cartesian) | Cobot safety configuration | Stop when boundary crossed |
| Enabling device (three-position) | Teach pendant | Enables motion only in the middle position; used in manual/hand-guiding modes |
| Mode selection | Key selector | Automatic vs manual reduced speed, with defined behavior |

**Stop categories (IEC 60204-1) refresher:**

- **Category 0:** immediate removal of power to the actuators (uncontrolled stop).
- **Category 1:** controlled stop with power available to stop, then power removed.
- **Category 2:** controlled stop with power kept available at standstill (the basis of a safety-rated monitored stop).

**Wiring practice:**

- Use dual-channel inputs with cross-fault and short-circuit monitoring wherever the safety device provides two channels.
- Connect scanner and light-curtain OSSD outputs to safety inputs, not to standard PLC inputs.
- Provide a defined reset function (manual reset) where a safeguarding device could otherwise allow an unexpected restart.
- Keep e-stop chains hardwired or on a certified safety network. Do not route them through the standard PLC.

### Speed and Separation Monitoring (SSM)

SSM keeps the protective separation distance greater than the distance the person can travel plus the robot's reaction and stopping distances.

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

Where:

- $S_h$ is the distance the person can travel during the system's reaction and stopping time, approximately $v_h(T_r + T_s)$
- $S_r$ is the distance the robot travels during the reaction time, approximately $v_r T_r$
- $S_s$ is the robot stopping distance
- $C$ is the intrusion distance (how far a body part can reach into the sensing field before detection)
- $Z_d$ is the position uncertainty of the person as measured by the sensing device
- $Z_r$ is the position uncertainty of the robot
- $T_r$ is the reaction time of the sensing and control chain, and $T_s$ is the robot stopping time

**Example: Illustrative calculation** (values are for demonstration only)

Assume $v_h = 1.6$ m/s, $T_r = 0.1$ s, $T_s = 0.3$ s, $v_r = 0.5$ m/s, $S_s = 0.05$ m, $C = 0.1$ m, $Z_d = 0.1$ m, $Z_r = 0.02$ m.

- $S_h = 1.6 \times (0.1 + 0.3) = 0.64$ m
- $S_r = 0.5 \times 0.1 = 0.05$ m
- $S_p = 0.64 + 0.05 + 0.05 + 0.1 + 0.1 + 0.02 = 0.96$ m

**Output:** the scanner's protective field must begin at least about 0.96 m from the hazardous robot motion in this example. Real values must come from measured stopping distances, the sensor's certified data, and the standard's formulas for the applicable edition.

Practical SSM implementation:

- Configure a **warning zone** that triggers a reduced-speed safety configuration and a **protective zone** that triggers a protective stop.
- Switch safety configurations through safety-rated inputs, not through standard PLC bits.
- Consider that a lower robot speed shortens $T_s$ and $S_s$, and so shrinks $S_p$. That is the reason to slow down rather than only stop.

### Power and Force Limiting (PFL)

In PFL, contact is allowed but must not exceed permissible force and pressure values for the affected body region. Contact types are:

- **Transient contact:** brief contact where the body part can recoil, as in a moving impact.
- **Quasi-static contact:** clamping or pinning where the body part cannot escape, so force is sustained.

Permissible values are body-region specific and are tabulated in the standard. Verify current values in the edition that applies to your project.

A commonly used speed-limiting relationship for transient contact treats the impact as energy transfer into a spring-like body region:

$$v_{max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

with the reduced (two-body) mass

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}, \qquad M = \frac{m_R}{2} + m_L$$

Where $F_{max}$ is the permissible force, $k$ the effective stiffness of the body region, $m_H$ the effective mass of the body region, $m_R$ the robot's total moving mass, and $m_L$ the payload (tool plus workpiece).

**Example: Illustrative calculation** (values are for demonstration only, not design data)

Take $F_{max} = 140$ N, $k = 25{,}000$ N/m, $m_H = 40$ kg, $m_R = 18$ kg, $m_L = 3$ kg.

- $M = 18/2 + 3 = 12$ kg
- $\mu = (1/40 + 1/12)^{-1} \approx 9.23$ kg
- $v_{max} = 140 / \sqrt{25{,}000 \times 9.23} \approx 0.29$ m/s

**Output:** a maximum relative speed of roughly 0.29 m/s for this hypothetical contact case.

**Key Points**

- PFL validation is done by **measurement** (force and pressure measurement devices) on the finished application, not only by calculation.
- Payload matters. A heavy gripper or workpiece increases effective mass and reduces the allowable speed.
- Sharp or pointed tools and workpieces, or trapping and clamping geometries near fixtures, can make PFL unacceptable regardless of the robot's rating. Additional guarding may be required.

### Hand Guiding and Teaching

- Hand guiding requires a guiding device with an enabling device and an emergency stop within reach, and a safety-rated monitored speed limit.
- Keep the teach pendant's enabling device in a safety circuit. Do not read it through standard I/O.
- Cobot programs can often be taught by demonstration (waypoint recording). Store, version, and back up these programs as controlled project assets alongside the PLC program.

### End-of-Arm Tooling and Workpiece Hazards

The risk assessment covers the entire moving assembly, not only the arm.

- Use grippers with limited force/stroke, protective covers, and defined behavior on loss of power or air. Consider fail-safe holding for heavy parts.
- Check for pinch points between fingers, between tool and fixture, and between workpiece and fixed structures.
- Monitor grip status (part present, gripper closed or open) and feed it to the cobot controller and PLC. Use its status as an interlock for motion.
- Route tool power and signals through the cobot's tool connector where possible. IO-Link grippers are commonly used to expose configuration and diagnostics over a single cable.

### Cell Layout Considerations

- Define the **collaborative workspace** explicitly and mark it on the floor or with fixtures.
- Provide clearances to avoid trapping between the robot and fixed objects.
- Place fixtures, feeders, and conveyors so the cobot's motion does not sweep through operator standing positions.
- Provide guarding (fences, interlocked gates) for any non-collaborative zone, such as hot machines, tool changers, or high-speed peripherals.
- Where mobile manipulators or moving pallets enter the space, include them in the safety concept.

### Application Examples

**Example: Machine tending**

- A cobot loads blanks into a CNC machine and unloads finished parts. The PLC coordinates with the machine's door, chuck, and cycle-start signals using handshakes.
- The CNC door and chuck interlocks are wired so the cobot enters only when the machine confirms a safe state. Cobot cycle-start is conditioned on the machine's status.
- Chips, coolant, and sharp workpieces are hazards that PFL does not remove; the risk assessment must address them.

**Example: Palletizing with SSM**

- A cobot palletizes boxes on two pallet stations. An area scanner divides the zone into warning and protective fields.
- When a pallet is being exchanged, the PLC requests the cobot to work at the other station. The safety controller switches scanner field sets so the operator can remove a full pallet while the robot continues at the other position.
- Field-set switching is a safety function. It requires safe inputs and monitored switching, not a standard PLC bit alone.

**Example: Assembly with hand guiding and PFL**

- An operator and cobot together install a component. The cobot holds the part while the operator fastens it. Speeds and forces are limited by the cobot's safety configuration.
- The PLC tracks torque tool results, part presence, and traceability data, and logs results to a database.

### Commissioning and Validation

1. **Risk assessment (ISO 12100):** identify tasks, hazards, and contact scenarios, including foreseeable misuse.
2. **Safety concept:** choose collaborative modes and safeguards, and define required PL/SIL for each safety function.
3. **Safety design and verification:** select certified components, calculate PL (ISO 13849-1) or SIL, and check wiring and diagnostic coverage.
4. **Configuration:** set the cobot's safety parameters (limits, zones, tool center point, payload) and lock them with the safety checksum or password.
5. **Functional testing:** trip every safeguard in every mode and confirm stop behavior, restart behavior, and fault reactions.
6. **Measurement:** measure stopping distances and stop times (needed for SSM), and contact forces/pressures (needed for PFL).
7. **Documentation:** record the risk assessment, safety parameter checksums, validation reports, wiring diagrams, and the PLC/robot program versions.
8. **Periodic re-validation:** repeat checks after any change to tooling, payload, layout, speeds, or software, and at defined intervals.

**Key Points**

- Any change to the tool, payload, workpiece, or layout can invalidate PFL and SSM assumptions, so change control is a safety requirement.
- Keep a record of safety configuration checksums so unauthorized changes can be detected.
- Standards, legal requirements, and required documentation vary by region and product type. Consult the applicable regulations and, where required, a notified body or qualified safety engineer.

### Diagnostics and Data

- Map cobot fault codes to PLC alarm texts so operators see actionable messages on the HMI.
- Log cycle times, protective stop counts, and cause codes. Frequent protective stops indicate layout or process problems and hurt throughput.
- Use OPC UA or a vendor data interface for higher-level analytics (OEE, predictive maintenance). Keep it separate from the safety and cyclic control channels.
- Track heartbeat losses and communication errors as network health indicators.

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Cobot does not start on StartCycle | Handshake state mismatch; Ready not set; program not loaded | Check state signals, ActiveJobId echo, and program/mode selection on the cobot |
| Repeated cycle starts | StartCycle not dropped after acknowledge | Use the four-phase handshake and clear StartCycle on CycleDone |
| Nuisance protective stops | Scanner field too large, reflective surfaces, poorly set zones | Refine field geometry, reduce speed near the boundary, and re-verify $S_p$ |
| Wrong data values | Byte or word order mismatch, wrong data type size | Verify register maps and endianness with a test pattern |
| Intermittent communication faults | Network load, cabling, duplicate IP, incorrect device naming | Check topology, IP/naming, and diagnostics buffers |
| Robot resumes unexpectedly | Automatic restart configured without risk assessment approval | Require a manual reset or operator confirmation where the assessment demands it |
| Speed too slow to be productive | PFL limits overly conservative or payload not optimized | Reduce payload/tool mass, revise the layout, or combine SSM with PFL |
| Safety configuration mismatch after maintenance | Parameters changed or not re-validated | Compare checksums, restore the approved configuration, and re-validate |

### Design Checklist

- Risk assessment completed and covers tool, workpiece, and layout
- Collaborative mode(s) selected and safety functions have required PL/SIL
- Safety signals hardwired or on certified safety protocol; none pass through the standard PLC
- Interface map documented (direction, type, byte order, timeouts)
- Four-phase handshake and heartbeat watchdog implemented
- Fault reactions defined for communication loss, robot fault, and safeguard trips
- Stopping distances and contact forces measured and recorded
- Change management and periodic re-validation procedure defined

**Conclusion**

Collaborative robots in PLC-controlled cells combine two disciplines: reliable coordination through a well-structured PLC program and interface, and rigorous functional safety through certified safety functions and application-level validation. The PLC sequences the cell and manages data, and the safety system protects people independently of it. Getting both right, and treating the whole application (robot, tool, workpiece, layout) as the object of the risk assessment, is what makes a cell both productive and safe. Specific behavior, limits, and compliance obligations vary by robot vendor, PLC platform, region, and standard edition, so verify them for each project.

**Related Topics**

- Robot safety controller configuration and safety parameter checksums
- Safety PLC programming with certified function blocks
- PROFIsafe, CIP Safety, and FSoE configuration
- Laser scanner field-set design and switching
- Force and pressure measurement for PFL validation
- OPC UA information models for robot cells
- Machine tending handshake with CNC and press controllers
- Vision-guided cobots and PLC coordination
- Mobile manipulators and AGV/AMR integration with PLC cells
- Risk assessment methods (ISO 12100) and PL determination (ISO 13849-1)