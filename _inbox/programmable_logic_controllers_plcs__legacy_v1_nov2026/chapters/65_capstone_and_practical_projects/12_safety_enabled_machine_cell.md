## Safety Enabled Machine Cell


### Purpose and Scope

A safety enabled machine cell is an automated work cell (for example a robot, servo gantry, press, or CNC loader) whose hazards are controlled by a deliberately engineered safety system. That system is independent from, but coordinated with, the standard (non-safety) PLC control. This reference covers the complete design chain for a PLC-based cell:

- Risk assessment and safety requirements
- Safety functions and performance level or SIL determination
- Safety architecture and hardware selection
- Safety PLC programming
- Safety-related stopping and restart logic
- Interaction with standard control and HMI
- Validation, verification, and documentation

The reference cell is a robotic or servo-driven loading cell with a guarded perimeter, an operator loading station protected by a light curtain, a safety door with a guard-locking switch, and servo drives with Safe Torque Off (STO).

**Key Points**

- Safety is engineered from a risk assessment, not added after the control program is written.
- Each safety function has a defined trigger (sensor), logic (safety controller), and reaction (actuator or drive), and each is assigned a required performance level ($PL_r$) or safety integrity level (SIL).
- Safety logic runs in a safety-rated controller or safety function blocks. Standard logic monitors safety status but never overrides it.
- The safety system must be validated against the original requirements, and any modification triggers re-validation.
- Standards, regional regulations, and the machine's own risk assessment determine the final requirements. This reference is an engineering guide and not a substitute for a competent safety assessment.

### Governing Standards and Concepts

| Standard | Scope |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction |
| ISO 13849-1 / -2 | Safety-related parts of control systems: performance levels (PL a to e), design, and validation |
| IEC 62061 | Functional safety of machine control systems: safety integrity levels (SIL 1 to 3) |
| IEC 61508 | Generic functional safety for electrical, electronic, and programmable electronic systems |
| IEC 60204-1 | Electrical equipment of machines (stop categories, E-stop, wiring) |
| IEC 61800-5-2 | Safety functions of adjustable speed drives (STO, SS1, SS2, SOS, SLS, SBC, and others) |
| ISO 13850 | Emergency stop function |
| ISO 14119 | Interlocking devices associated with guards |
| ISO 13855 | Positioning of safeguards with respect to approach speeds (safety distances) |
| ISO 14120 | General requirements for guards |
| ISO 10218-1 / -2 | Industrial robots and robot systems and integration |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| ISO 4414 / ISO 4413 | Pneumatic and hydraulic fluid power safety requirements |

Applicable standards and mandatory legal requirements depend on the region (for example the EU Machinery Directive and its successor regulation, OSHA and ANSI/RIA R15.06 in the United States). Verify the current editions and local legal requirements for the installation site.

#### Stop Categories (IEC 60204-1)

| Category | Behavior |
| --- | --- |
| Stop 0 | Immediate removal of power to the actuators (uncontrolled stop) |
| Stop 1 | Controlled stop with power available to achieve the stop, then power removal |
| Stop 2 | Controlled stop with power remaining available to the actuators |

In drive terms, Stop 0 corresponds to STO, Stop 1 to SS1, and Stop 2 to SS2.

#### Key Terms

- **Safety function**: a function whose failure could increase risk (for example "stop the robot when the door opens").
- **Performance Level (PL)**: a discrete level (a to e) of the ability of safety-related parts to perform a safety function under foreseeable conditions.
- **SIL**: the equivalent discrete level (1 to 3 for machinery) under IEC 62061.
- **PFH**: average probability of dangerous failure per hour.
- **Category (B, 1, 2, 3, 4)**: structural architecture classification under ISO 13849-1.
- **MTTFd**: mean time to dangerous failure of a channel.
- **DC (Diagnostic Coverage)**: the fraction of dangerous failures detected by diagnostics.
- **CCF (Common Cause Failure)**: failure of multiple channels from a single cause.
- **Safe state**: the condition in which the machine presents no hazard from the considered function (often de-energized or stopped).

### Safety Lifecycle

```mermaid
flowchart TD
    A["Define machine limits and intended use"] --> B["Hazard identification"]
    B --> C["Risk estimation and evaluation"]
    C --> D{"Risk acceptable?"}
    D -->|"No"| E["Risk reduction: inherent design, safeguarding, information"]
    E --> B
    D -->|"Yes"| F["Specify safety functions and required PL or SIL"]
    F --> G["Design safety architecture"]
    G --> H["Verify PL or SIL by calculation"]
    H --> I["Implement: hardware, wiring, safety program"]
    I --> J["Validate: test every safety function"]
    J --> K{"All requirements met?"}
    K -->|"No"| G
    K -->|"Yes"| L["Document, train, release"]
    L --> M["Operate, maintain, periodic testing"]
    M --> N{"Modification?"}
    N -->|"Yes"| B
    N -->|"No"| M
```

The three-step method of ISO 12100 sets the order of risk reduction:

1. **Inherently safe design**: remove the hazard (reduce force, speed, or energy; eliminate pinch points).
2. **Safeguarding and complementary protective measures**: guards, interlocks, light curtains, safety-rated control functions.
3. **Information for use**: signs, manuals, training, personal protective equipment.

### Cell Description and Hazards

#### Reference Cell Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img" aria-label="Safety enabled machine cell layout (svg_diagram)">
<title>Safety Enabled Machine Cell Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Safety Enabled Machine Cell, Plan View (svg_diagram)</text>
<rect x="60" y="50" width="520" height="320" fill="#f5f5f5" stroke="#b71c1c" stroke-width="4" stroke-dasharray="14,6" />
<text x="320" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">Guarded perimeter (fixed guards + interlocked door)</text>
<circle cx="260" cy="210" r="70" fill="#fff3e0" stroke="#ef6c00" stroke-dasharray="4,4" />
<text x="260" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Robot reach envelope</text>
<rect x="238" y="188" width="44" height="44" fill="#90caf9" stroke="#1565c0" />
<text x="260" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Robot</text>
<text x="260" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(STO / SLS)</text>
<rect x="430" y="170" width="110" height="80" fill="#cfd8dc" stroke="#455a64" />
<text x="485" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Machine tool /</text>
<text x="485" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">process station</text>
<rect x="120" y="360" width="90" height="20" fill="#ffe082" stroke="#f57f17" />
<text x="165" y="394" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety door +</text>
<text x="165" y="407" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">guard locking</text>
<rect x="580" y="130" width="14" height="140" fill="#a5d6a7" stroke="#2e7d32" />
<text x="600" y="120" font-family="Arial, sans-serif" font-size="11" fill="#111111">Light curtain</text>
<text x="600" y="133" font-family="Arial, sans-serif" font-size="11" fill="#111111">(loading station)</text>
<rect x="640" y="170" width="90" height="80" fill="#e1bee7" stroke="#6a1b9a" />
<text x="685" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Operator</text>
<text x="685" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">loading station</text>
<circle cx="30" cy="70" r="14" fill="#e53935" stroke="#b71c1c" />
<text x="30" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#ffffff">E</text>
<text x="20" y="102" font-family="Arial, sans-serif" font-size="10" fill="#111111">E-stop</text>
<rect x="20" y="410" width="120" height="36" fill="#bbdefb" stroke="#1565c0" />
<text x="80" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Safety PLC +</text>
<text x="80" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">control cabinet</text>
<rect x="300" y="400" width="14" height="14" fill="#e53935" stroke="#b71c1c" />
<text x="322" y="412" font-family="Arial, sans-serif" font-size="11" fill="#111111">Reset button (outside, with view of cell)</text>
<line x1="165" y1="360" x2="165" y2="330" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<text x="172" y="348" font-family="Arial, sans-serif" font-size="10" fill="#111111">entry</text>
</svg>

#### Hazard Identification

| Hazard | Source | Typical Risk Reduction |
| --- | --- | --- |
| Crushing or impact | Robot or gantry motion | Perimeter guarding, interlocked door, SLS, STO |
| Trapping or shearing | Moving fixtures, clamps, doors | Guards, two-hand or enabling control, reduced force |
| Ejection of parts | Process failure, vacuum loss | Fixed guards, polycarbonate shields |
| Falling load | Vertical axes | Holding brake with safe brake control, mechanical lock |
| Stored energy | Pneumatics, hydraulics, capacitors, springs | Isolation and dump valves, lockout/tagout, discharge time |
| Electrical | Cabinet, servo drives | Enclosure, isolation, IEC 60204-1 requirements |
| Unexpected start-up | Restart after stop | Reset logic, start-up warning, lockout |
| Access during setup or teach | Operator within the cell | Enabling device, SLS, key-selector modes |
| Noise, laser, or radiation | Process specific | Enclosure, interlocked access |

### Risk Assessment and Required Performance Level

#### Risk Graph (ISO 13849-1 Annex A)

The required performance level $PL_r$ follows from three parameters:

- **S**: severity of injury (S1 slight, reversible; S2 serious, irreversible, including death)
- **F**: frequency and exposure time (F1 seldom or short; F2 frequent or long)
- **P**: possibility of avoiding the hazard (P1 possible under specific conditions; P2 scarcely possible)

| S | F | P | Required PL ($PL_r$) |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

#### PL, PFH, and SIL Correspondence

| PL | PFH (1/h) | Approx. SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\ge 3\times10^{-6}$ to $< 10^{-5}$ | 1 |
| c | $\ge 10^{-6}$ to $< 3\times10^{-6}$ | 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | 3 |

#### PL Determination Inputs (ISO 13849-1)

The achieved PL of a safety function depends on the category (architecture), MTTFd per channel, DC, and CCF measures. The category determines the structure:

| Category | Architecture | Key Idea |
| --- | --- | --- |
| B | Single channel | Basic principles; a fault can cause loss of the function |
| 1 | Single channel | Well-tried components and principles |
| 2 | Single channel + test channel | Periodic testing of the function |
| 3 | Dual channel | Single fault does not cause loss of the function; some faults detected |
| 4 | Dual channel | Single fault does not cause loss; accumulation of faults is considered; high DC |

For a series of subsystems (sensor, logic, actuator), the combined PFH is approximately the sum of the individual PFH values:

$$PFH_{total} \approx PFH_{sensor} + PFH_{logic} + PFH_{actuator}$$

[Inference] This summation is a common simplification. The PL then results from the table above, subject to the category and MTTFd/DC requirements of ISO 13849-1. Use the standard's tables or a validated tool (for example the SISTEMA software from IFA) for a formal calculation.

For a channel built from components with failure rate $\lambda_D$ (dangerous failures per hour), MTTFd in years is:

$$MTTF_d = \frac{1}{\lambda_D \cdot 8760}$$

Where several components are in series, the channel MTTFd is:

$$\frac{1}{MTTF_d} = \sum_i \frac{1}{MTTF_{d,i}}$$

Typical MTTFd bands in ISO 13849-1 are low (3 to under 10 years), medium (10 to under 30 years), and high (30 to 100 years, capped at 100).

**Example**

Required function: "Stop robot motion when the interlocked door is opened." Risk graph: S2 (serious injury), F2 (frequent access), P2 (scarcely avoidable) gives $PL_r = e$. Design response: dual-channel guard-locking switch (Category 4), safety PLC with dual-channel processing, and two independent STO channels on the drive. Verification: compute the combined PFH (for example in SISTEMA) and confirm it lies in the PL e band ($< 10^{-7}$ per hour), also checking the systematic requirements and software measures.

### Safety Function Specification

Document each function in a Safety Requirements Specification (SRS). The table below is the reference cell's specification.

| ID | Safety Function | Trigger | Reaction | $PL_r$ | Stop Type |
| --- | --- | --- | --- | --- | --- |
| SF1 | Emergency stop | Any E-stop pushbutton | Remove energy from all hazardous motion; latch until reset | d | Stop 0 or Stop 1 per risk |
| SF2 | Guard door monitoring | Door opened (position switch) | Stop hazardous motion; prevent restart until closed and reset | d | SS1 or STO |
| SF3 | Guard locking | Hazardous motion or run-down in progress | Door remains locked until the stop is complete (or a safe-speed state is confirmed) | d | n/a |
| SF4 | Light curtain, loading station | Beam interrupted | Stop the robot or process at the loading station | d | SS1 or STO |
| SF5 | Safely limited speed in teach mode | Teach mode selected with enabling device held | Limit speed below a defined value and monitor it | d | SLS |
| SF6 | Enabling device | 3-position switch released or squeezed fully | Stop motion in teach mode | d | STO |
| SF7 | Vertical axis hold | Power loss or STO | Holding brake engages, axis does not fall | d | SBC |
| SF8 | Prevention of unexpected start-up | Any reset or restart | Restart only after a deliberate, separate reset | d | n/a |
| SF9 | Stored energy release | Cell isolation requested | Dump pneumatic supply; confirm exhaust | c | n/a |

Each row is expanded in the SRS with response time, safe state, fault reaction, diagnostic requirements, and the verification method. These values are an illustrative specification. Always derive $PL_r$ from the actual risk assessment.

### Safety Architecture

#### Principles

- **Separation of safety and standard control**: The safety system implements stop functions independent of standard logic. Standard logic reads safety status but cannot clear it.
- **Redundancy and diversity**: Dual channels with cross-monitoring (and diversity where practical) reduce common cause failures.
- **Safe state by de-energizing**: Design so that loss of power, a broken wire, or a failed component leads toward the safe state (de-energize-to-trip).
- **Defined and testable response times**: Total safety function response time must stay inside the stopping time budget derived from the safety distance.

#### Architecture Diagram

```mermaid
flowchart LR
    ES["E-Stop (2 channels)"] --> SPLC["Safety PLC / Safety Controller"]
    DOOR["Guard door switch with locking (2 channels)"] --> SPLC
    LC["Light curtain OSSD1 and OSSD2"] --> SPLC
    EN["3-position enabling switch (2 channels)"] --> SPLC
    MODE["Mode selector (key switch, 2 channels)"] --> SPLC
    RST["Reset button"] --> SPLC
    SPLC -->|"Safe outputs, STO channel 1 and 2"| DRV["Servo drives and robot controller"]
    SPLC -->|"Safe outputs"| CONT["Safety contactors with feedback"]
    SPLC -->|"Lock command"| DLOCK["Guard locking solenoid"]
    SPLC -->|"Safe brake control"| BRK["Holding brake"]
    SPLC <-->|"Safety fieldbus: PROFIsafe, CIP Safety, FSoE"| FSLAVES["Safe remote I/O"]
    SPLC -->|"Status, non-safety"| PLC["Standard PLC"]
    PLC -->|"Commands: run, mode request"| SPLC
    PLC --> HMI["HMI"]
    PLC --> PROC["Process I/O and motion"]
```

#### Safety Controller Options

| Option | Description | Notes |
| --- | --- | --- |
| Safety relay | Hard-wired relay logic with fixed function | Simple cells, few functions; no flexible logic |
| Configurable safety controller | Modular safety logic via configuration software | Mid-size cells, many safety inputs |
| Safety PLC (integrated) | Standard and safety program in one CPU, separated by design (for example failsafe CPUs) | Flexible; safety program is certified and signature protected |
| Separate safety PLC + standard PLC | Two controllers with a data link | Strong separation; common for larger cells |

#### Safety Fieldbus Protocols

| Protocol | Underlying Network |
| --- | --- |
| PROFIsafe | PROFINET or PROFIBUS |
| CIP Safety | EtherNet/IP or DeviceNet |
| FSoE (Fail Safe over EtherCAT) | EtherCAT |
| openSAFETY | Ethernet POWERLINK, other networks |

These are "black channel" protocols. Safety telegrams carry CRCs, sequence numbers, watchdog timers, and connection authentication, so the underlying network does not need to be safety rated. Always verify the protocol's certified version and device compatibility.

### Safety Devices and Their Connection

#### Emergency Stop (SF1)

- Use a latching, mushroom-head pushbutton with positive-opening (direct opening action) contacts.
- Dual-channel connection to the safety controller with cross-fault and short-circuit detection (for example test pulses).
- Place E-stops within reach of all operator positions and at every entry point.
- The E-stop is a complementary protective measure and not a replacement for safeguarding.
- Reset must be a separate deliberate action after the E-stop is released. Releasing the button alone must not restart the machine.

#### Interlocked Guard with Guard Locking (SF2, SF3)

| Interlock Type (ISO 14119) | Description |
| --- | --- |
| Type 1 | Mechanical, with a captive key or tongue actuator |
| Type 2 | Mechanical, with a tongue actuator |
| Type 3 | Non-contact, with a magnetic or inductive coded actuator, minimal coding |
| Type 4 | Non-contact, with a coded actuator (RFID or similar) |

Guard locking is required where the machine can take time to stop after the guard is opened (run-down hazard). Two locking principles exist:

- **Spring-lock, power-to-release**: The lock is held by a spring and released by energizing a solenoid. Loss of power leaves the door locked. This is safe for hazards that persist but may trap a person inside after a power failure, so an escape release is required.
- **Power-to-lock**: The lock is energized to remain locked. Loss of power releases the door. This is acceptable only if immediate release cannot expose someone to a hazard, for example when the hazard stops immediately.

Interlock devices should be mounted non-defeatably (tamper-resistant fixings, coded actuators, no easy bypass with a spare actuator). ISO 14119 sets requirements for defeat resistance.

#### Light Curtain (SF4)

A Type 4 (IEC 61496) light curtain provides two OSSD outputs (Output Signal Switching Device) that switch off on beam interruption.

**Safety distance (ISO 13855)**

For perpendicular approach, the minimum distance $S$ between the sensing field and the hazard is:

$$S = K \cdot T + C$$

where:

- $K$ is the approach speed (commonly 2000 mm/s for walking toward the zone, or 1600 mm/s for hand and arm approach where permitted)
- $T = t_1 + t_2$ is the total stopping time: $t_1$ is the response time of the light curtain and safety controller, and $t_2$ is the response and stopping time of the machine
- $C$ is an additional distance depending on detection capacity $d$ (for example $C = 8(d - 14)$ mm for $d \le 40$ mm)

**Example**

Light curtain detection capacity $d = 30$ mm, $K = 2000$ mm/s, $t_1 = 0.02$ s, $t_2 = 0.18$ s.

1. Total stopping time: $T = 0.02 + 0.18 = 0.20$ s.
2. Additional distance: $C = 8(30 - 14) = 128$ mm.
3. Minimum distance: $S = 2000 \times 0.20 + 128 = 528$ mm.

Always check the current ISO 13855 edition for the formulae and the allowed approach speeds. For approaches other than perpendicular, or for $d > 40$ mm, different formulae and constraints apply. Measure the real stopping time $t_2$ on the machine, since the calculated estimate can be non-conservative.

#### Enabling Device (SF6)

A three-position enabling switch allows motion only in the middle position. Released (position 1) or fully squeezed in panic (position 3) removes the enable. The safety controller must detect the transition and require return through position 1 before re-enabling. Use the enabling device together with reduced speed in teach mode.

#### Mode Selector

A key switch (with dual-channel contacts) selects automatic, teach, or maintenance modes. Mode changes must be detected by the safety controller. Key removal in a mode should not allow unauthorized switching.

### Safe Drive Functions

| Function | Behavior | Typical Cell Use |
| --- | --- | --- |
| STO | Removes torque-producing energy from the motor | Basic safe stop on E-stop and door open |
| SS1 | Controlled deceleration, then STO | Preferred for high-inertia or vertical axes where coasting is hazardous |
| SS2 | Controlled deceleration, then SOS | Stop and hold position, restart without full re-enable |
| SOS | Monitors that the axis stays stopped within tolerance | Operator access with powered axes |
| SLS | Monitors speed below a limit | Teach mode, collaborative operation |
| SLP | Monitors position within limits | Restricted zones |
| SDI | Monitors direction | Allowing motion only away from a hazard |
| SBC | Safe control of the holding brake | Vertical axes |
| SMS / SSM | Safe maximum speed / Safe speed monitor | Speed-dependent reaction |

Drive-integrated safety (for example a safe drive with PROFIsafe, CIP Safety, or FSoE telegram) can execute SS1, SLS, and SBC with fast response times and without the external speed sensing hardware that older designs needed. STO wiring may be hard-wired (two channels, dual-pole) or transmitted over the safety fieldbus.

**Vertical axis note**: STO removes the motor torque. A vertical axis without a brake falls. Safety-rated brake control (SBC), a mechanical lock, or a counterbalance is needed, depending on the risk assessment. Brake testing (periodic test of the holding torque) is common practice for hanging loads.

### Safety Program Structure

#### Typical Safety Program Blocks

| Block | Purpose |
| --- | --- |
| E-stop evaluation | Dual-channel monitoring, discrepancy time, reset |
| Door evaluation | Door position, lock status, lock request |
| Light curtain evaluation | OSSD monitoring, muting (if used), reset |
| Mode and enabling logic | Mode selection, enabling switch evaluation |
| Stop controller | Chooses the reaction per trigger (STO, SS1, SS2), manages stop and restart |
| Drive interface | Safe telegrams or safe outputs to drives |
| Diagnostics | Status and error flags forwarded to standard control |

The structure is vendor independent. Siemens (F-CPU with Safety Advanced or Distributed Safety), Rockwell (GuardLogix with safety add-on instructions), Beckhoff (TwinSAFE), Omron (NX-SL/NX-S safety CPUs), Pilz (PNOZmulti or PSS), and others each use certified function blocks for E-stop, door monitoring, muting, and similar functions.

#### Safety Logic Principles

- Use only certified or vendor-approved safety function blocks for standard functions (E-stop, two-hand, muting, enabling, etc.).
- Keep the safety program small, deterministic, and separate from standard logic.
- Do not write data from standard logic into safety logic without explicit, validated, safety-qualified interfaces. Information flowing from standard to safety control (for example a mode request) is treated as a non-safety signal and must not be able to cause an unsafe state.
- Protect the safety program with a password, a collective signature (checksum), and change tracking, and record its signature in the validation records.
- Avoid complex logic. Every extra branch is more to validate.

#### Pseudo-Code Reference: E-Stop with Manual Reset

The following structured-text-style pseudo-code illustrates the logic of a certified E-stop function block. In a real system, use the vendor's certified block, because they implement discrepancy monitoring and feedback checks that cannot be replicated in standard code.

```iecst
(* Illustrative logic only. Use the vendor's certified safety function block. *)
FUNCTION_BLOCK FB_EStopLogic
VAR_INPUT
    bEStop_Ch1  : BOOL;   // TRUE = not pressed (channel 1)
    bEStop_Ch2  : BOOL;   // TRUE = not pressed (channel 2)
    bReset      : BOOL;   // reset pushbutton
    bFeedback   : BOOL;   // contactor feedback (TRUE = contactors dropped)
    tDiscrepancy: TIME := T#500MS;
END_VAR
VAR_OUTPUT
    bSafeEnable : BOOL;   // TRUE = actuators may be energized
    bFault      : BOOL;
END_VAR
VAR
    tonDisc  : TON;
    rtReset  : R_TRIG;
    bLatched : BOOL := TRUE;   // starts in tripped state after power-up
END_VAR

rtReset(CLK := bReset);

// Discrepancy monitoring: channels must agree within tDiscrepancy
tonDisc(IN := (bEStop_Ch1 <> bEStop_Ch2), PT := tDiscrepancy);
IF tonDisc.Q THEN
    bFault := TRUE;
END_IF

// Trip: any channel indicates pressed, or a fault
IF (NOT bEStop_Ch1) OR (NOT bEStop_Ch2) OR bFault THEN
    bLatched := TRUE;
END_IF

// Reset: both channels healthy, feedback OK, no fault, deliberate reset edge
IF rtReset.Q AND bEStop_Ch1 AND bEStop_Ch2 AND bFeedback AND NOT bFault THEN
    bLatched := FALSE;
END_IF

bSafeEnable := NOT bLatched;
```

**Notes**

- A real certified block also performs monitored reset (the reset input must see a clean falling edge after a rising edge within a time window) and detects stuck reset buttons.
- The discrepancy fault must itself latch until a diagnosed reset. The pseudo-code above shows the structure only.
- The behavior of a first scan and startup state varies by platform. Verify on the target.

### Stop and Restart Logic

#### Safety State Machine

```mermaid
stateDiagram-v2
    [*] --> SafeStop
    SafeStop --> ReadyToReset : All safeguards healthy
    ReadyToReset --> SafeStop : Any safeguard tripped
    ReadyToReset --> Enabled : Reset pushbutton (deliberate edge)
    Enabled --> Stopping : Safeguard tripped or stop requested
    Stopping --> SafeStop : Stop complete (SS1 done, STO active)
    Enabled --> Teach : Teach mode and enabling switch held
    Teach --> Enabled : Mode returned to Auto
    Teach --> Stopping : Enabling released or SLS violated
    SafeStop --> Fault : Diagnostic fault
    Fault --> SafeStop : Fault cleared and diagnosed
```

#### Reset Requirements

- **Manual reset** is required after E-stop, guard opening that gives access to the hazard zone, and light curtain interruptions where a person could be inside the hazard zone unseen.
- The reset device must be outside the hazardous zone, positioned where the operator has a clear view of the whole zone, and not reachable from inside.
- Reset must act on a rising then falling edge (or a monitored reset) to defeat stuck or taped buttons.
- Reset clears the safety latch only. A separate start command, given through standard control, restarts the machine.
- After reset, the machine must not restart on its own (prevention of unexpected start-up).
- For a large cell with areas not visible from the reset, a second-stage "personnel clear" reset and start-up warning (horn and beacon) are common design measures.

#### Door Access Sequence with Guard Locking

1. The operator requests access at the door panel.
2. Standard control finishes the current cycle, retracts axes to a safe position, and requests a stop.
3. The safety controller performs SS1 (controlled deceleration, then STO) and verifies that motion has stopped (standstill detection or time-based).
4. The safety controller releases the lock only once the hazard is confirmed removed.
5. The operator enters. A trapped key or personal lock on the door (lockout) prevents closing and restart while the person is inside.
6. After exit, the door closes and locks. The operator resets from outside, then restarts from the standard controls.

### Interaction Between Standard and Safety Control

| Signal Direction | Examples | Rule |
| --- | --- | --- |
| Standard to Safety | Run request, mode request, door unlock request | Treated as non-safe input; cannot defeat any stop |
| Safety to Standard | `bSafeEnable`, door locked and closed, mode status, fault flags | Used to stop the sequence cleanly and inform the operator |
| Safety to Drives | STO, SS1, SLS, SBC | Safe outputs or safe telegrams |

**Example**

Standard sequence step awaiting a cycle completion before a door unlock request:

```iecst
(* Standard PLC logic. Observes safety status, does not control safety. *)
IF bAccessRequested AND (iStep = STEP_READY_FOR_ACCESS) THEN
    bDoorUnlockRequest := TRUE;      // request only; the safety controller decides
END_IF

IF NOT bSafeEnable THEN
    // Safety stop is active: stop the sequence cleanly and report
    iStep := STEP_SAFETY_STOP;
    fbAxis.bHalt := TRUE;            // controlled stop on standard side is optional
    bVacuumHold := bHoldPartOnSafetyStop;   // process decision, per risk assessment
END_IF
```

Standard side behavior on a safety stop is a process decision (hold vacuum, retract tooling, preserve recipe state). It cannot override the safety reaction. Define in the SRS whether held parts are dropped or retained on a stop.

### Muting and Bypass

**Muting** temporarily suspends a safeguard (for example a light curtain) while material passes through an opening, using at least two independent sensors to distinguish material from a person.

- Muting requires a risk assessment. Use certified muting function blocks (for example T-, L-, or sequential muting).
- Monitor the muting time limit and use an indicator lamp showing the muted state.
- Muting sensors must be arranged so that a person cannot trigger the muting sequence.

**Bypass and Override**

- Use of bypass keys, jumpers, or software overrides for maintenance requires a documented procedure, key control, an indication that safety is bypassed, and a reduced risk mode (for example reduced speed or enabling device control).
- Any override must expire or require periodic re-confirmation.

### Hardware Wiring Practices

- Two independent channels from each safety device to the safety controller, separated physically and electrically where practicable.
- Test pulse outputs (pulsed outputs from the safety controller) enable cross-fault and short-circuit detection on input wires.
- Use dual-pole switching on safety outputs where earth faults on a single pole could cause dangerous failures.
- Wire safety contactors with positively guided (mirror) contacts and connect feedback contacts to monitor welded contacts (an external device monitoring loop, EDM).
- Separate safety cabling from power cabling and label it consistently (typically yellow for safety wiring where the company standard requires it).
- Use shielded cable where specified. Protect cables from mechanical damage.
- Provide an isolator and lockable main switch, plus stored energy discharge indication, per IEC 60204-1.
- Document terminal-by-terminal in a wiring diagram that references the safety function ID.

### Other Hazard Controls in the Cell

#### Pneumatic and Hydraulic Energy

- Provide a lockable, exhausting shutoff valve (soft-start and dump valve) controlled by the safety function.
- Use safety-rated dual-channel valves with position monitoring for functions where the risk demands it.
- Use pressure sensors to confirm exhaust before access is permitted.
- Consider mechanical blocking pins for vertical cylinders during maintenance.

#### Vertical Axis and Falling Loads

- Holding brake with safe brake control, plus periodic brake test.
- Mechanical lock pins for maintenance.
- Counterbalance or gas springs to reduce the load on the brake.

#### Robot or Servo Axis Speed

- Restrict the maximum speed in manual or teach modes (for example 250 mm/s at the tool center point under common robot practice, but confirm against the specific standard and risk assessment).
- Use a safety-rated speed monitor (SLS). Do not rely on standard control speed limits.

#### Stopping Time Verification

Safe stopping distance and time must be measured on the actual machine at maximum speed and payload, since the calculated estimate depends on assumptions (deceleration rate, brake wear, load).

### Diagnostics and Maintenance

- Forward safety diagnostics to the standard PLC and HMI: which safeguard tripped, which channel failed, discrepancy faults, short circuits, and lock status.
- Show the current safety state on the HMI. For example "E-Stop 2 pressed", "Door 1 open or unlocked", "Reset required".
- Log events (trips, resets, bypass use) with timestamps for diagnosis and audit.
- Schedule proof tests per the safety device manufacturer's intervals: guard switch actuation test, light curtain test piece, brake test, contactor feedback check, and E-stop function check.
- Record the mission time or proof test interval assumed in the PL or SIL calculation, because the calculation is invalid if devices stay in service longer than that.

**Alarm Table (Safety Related)**

| Code | Event | Typical Cause | Operator Action |
| --- | --- | --- | --- |
| S1 | E-stop active | Button pressed | Release the button, then reset |
| S2 | Door open | Door opened during cycle | Close the door, then reset |
| S3 | Door lock fault | Lock solenoid or feedback fault | Maintenance; do not defeat |
| S4 | Light curtain interrupted | Beam broken or misaligned | Clear the area, check alignment, reset |
| S5 | Discrepancy fault | Contact mismatch, broken wire, stuck contact | Maintenance; inspect the device and wiring |
| S6 | STO feedback fault | Drive not confirming STO | Maintenance; check wiring and the drive |
| S7 | Enabling switch fault | Panic or stuck contact | Release fully, retry; replace if persistent |
| S8 | Brake test failed | Worn or contaminated brake | Maintenance; do not operate until resolved |

### Validation and Verification

Verification checks that the design meets the specification (calculations, reviews). Validation checks that the built system performs the safety functions in practice (tests).

#### Validation Process

1. Review the SRS against the risk assessment (are all hazards covered?).
2. Check hardware against the design (components, certificates, wiring, installation).
3. Verify the safety program (code review, signature check, simulation where available).
4. Test every safety function individually at commissioning: normal operation and each foreseeable fault (wire break, short circuit, stuck contact, loss of supply, loss of communication).
5. Measure response and stopping times and compare them with the values used in safety distance calculations.
6. Test the reset and restart behavior, including start-up after power loss.
7. Document results, sign off, and archive the safety program signature.

#### Test Plan

| ID | Test | Expected Result |
| --- | --- | --- |
| V1 | Press each E-stop in turn during motion | All hazardous motion stops per stop category; restart requires release and reset |
| V2 | Release E-stop without reset | Machine remains stopped |
| V3 | Open door during automatic cycle | Motion stops; door lock behaves per design; no restart on closing |
| V4 | Try to unlock the door during motion | Lock remains engaged until a safe state is confirmed |
| V5 | Break light curtain beam at multiple heights | Stop at every position; measure stopping time |
| V6 | Measure stopping time and distance at maximum speed and payload | Matches the values used in the safety distance calculation, with margin |
| V7 | Disconnect one channel of the E-stop | Fault detected; machine cannot be reset until repaired |
| V8 | Short the channels of a safety input | Cross-fault detected |
| V9 | Weld simulation (open the feedback loop on a contactor) | Safety function detects the fault; no restart |
| V10 | Remove safety fieldbus connection | Safe state reached within the watchdog time |
| V11 | Teach mode: release and fully squeeze the enabling switch | Motion stops in both cases; speed stays below the SLS limit |
| V12 | Power failure with the vertical axis loaded | Brake holds the axis; no fall |
| V13 | Brake test function | Detects insufficient holding torque |
| V14 | Reset button taped down or held | Machine does not restart |
| V15 | Mode selector changed during motion | Defined safe reaction, no unexpected start |
| V16 | Power-up after a power loss | Machine starts in a safe stopped state and requires reset |

[Inference] Simulation of safety programs (offline or online simulation tools from major vendors) can reduce commissioning effort but does not replace testing with the real hardware. Check the support of the specific platform.

#### Documentation (Technical File)

- Risk assessment and risk reduction record
- Safety Requirements Specification (SRS)
- PL or SIL calculations with the component data (manufacturer certificates, MTTFd, PFH, B10d)
- Electrical and pneumatic schematics, with safety functions highlighted
- Safety program printouts, version, signature or checksum, and change history
- Validation and test records
- Operating, maintenance, and proof-test instructions
- Declaration of conformity and marking, as required by the applicable regulation

### Modification Management

Any change to the cell (devices, program, parameters, layout, speed, payload, tooling, or operating procedures) can affect safety.

- Assess the impact of each change on the risk assessment and the safety functions.
- Re-validate affected functions and update the documentation.
- Protect the safety program with a password and signature. Track changes with version control.
- Replacing a safety device with a non-equivalent part requires a new PL check.

### Commissioning Order

1. Install the mechanical safeguarding (fixed guards, door, light curtain at the calculated distance).
2. Wire the safety devices and verify continuity and insulation before powering.
3. Power up with drives disabled. Verify the safety controller configuration, device addressing, and safety bus communication.
4. Load the safety program and verify the signature.
5. Test each input device and output, with motors uncoupled or the load secured.
6. Test the stop functions and measure stopping times.
7. Enable axes, jog at low speed, and verify SLS and enabling functions.
8. Run the machine without product, then with product, increasing speed in steps.
9. Run the full validation test plan, including the fault injection tests.
10. Record the results and sign off.

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Treating the safety stop as a standard-logic function | Unsafe machine, non-compliance | Use the safety controller and certified blocks |
| Safeguards inside the safety distance | Operator reaches the hazard before the machine stops | Compute $S$ with the measured stopping time and verify on the machine |
| No guard locking on a run-down hazard | Operator reaches a moving hazard | Use guard locking with stop confirmation |
| Automatic reset after an E-stop or guard opening | Unexpected start-up | Monitored manual reset outside the zone |
| Reset button reachable from inside the cell | Person inside the cell is exposed to a restart | Place the reset outside with a clear view, add a second-stage clear confirmation if needed |
| Single-channel wiring for a high $PL_r$ | Category requirement is not met | Dual channel with cross-monitoring |
| Defeatable interlocks | Operators bypass the safety function | Coded, tamper-resistant devices, per ISO 14119 |
| Vertical axis with STO only | Axis falls | Safe brake control or mechanical lock |
| Ignoring proof-test intervals | PL calculation no longer valid | Maintenance schedule matched to the assumed mission time |
| Safety program changed without re-validation | Unknown behavior | Change control, signature check, retest |
| Stored energy not released | Unexpected motion during maintenance | Dump valves, lockout/tagout, exhaust confirmation |
| Treating the E-stop as the primary safeguard | Unacceptable risk during normal access | Use guards and interlocks, treat E-stop as complementary |

### Capstone Deliverables and Acceptance Criteria

**Deliverables**

1. Machine description, hazard list, and risk assessment.
2. Safety Requirements Specification with the $PL_r$ or SIL for every safety function.
3. Safety architecture diagram and component list with certificates.
4. Safety distance and stopping time calculations (including measured values).
5. PL or SIL verification report (for example from SISTEMA).
6. Electrical schematics showing safety wiring, EDM feedback, and drive STO wiring.
7. Safety program with version, signature, and structured documentation.
8. Standard-to-safety interface specification.
9. HMI screens for safety status, diagnostics, and alarms.
10. Validation test plan, results, and sign-off.
11. Maintenance and proof test schedule.
12. Operating instructions covering access, lockout, reset, and restart.

**Acceptance Criteria**

| Criterion | Pass Condition |
| --- | --- |
| Safety function performance | Every SRS function achieves its required $PL_r$ or SIL, verified by calculation and tests |
| Stopping behavior | Measured stopping time and distance are inside the safety distance with margin |
| Fault detection | All injected faults (wire break, short circuit, discrepancy, welded contact, communication loss) produce a safe state |
| Reset and restart | No unexpected start-up in any test; the reset is monitored and outside the zone |
| Vertical axis | Brake holds the load on power loss; brake test works |
| Separation of functions | Standard logic cannot override or clear any safety function |
| Documentation | Complete, version controlled, and consistent with the as-built cell |
| Change control | Safety program signature recorded and protected |

**Key Points**

- Derive each safety function and its $PL_r$ or SIL from the risk assessment, then design, verify, and validate against it.
- Use certified safety controllers, safety function blocks, and safe drive functions (STO, SS1, SLS, SBC) rather than standard logic.
- Dual-channel wiring with diagnostics, EDM feedback, and de-energize-to-trip behavior are the basis of high-integrity designs.
- Calculate the light curtain safety distance with the measured stopping time and confirm it on the machine.
- Use guard locking when a run-down hazard exists, and use monitored manual reset outside the zone.
- Treat the vertical axis as a special hazard: brake with safe control, mechanical locks, and brake testing.
- Keep safety and standard control separate, with clearly defined and limited interfaces.
- Re-validate after any change and maintain proof tests for the life of the machine.

**Conclusion**

A safety enabled machine cell is the result of a disciplined lifecycle: risk assessment, specified safety functions, a safety architecture with appropriate redundancy and diagnostics, certified components and programming, and thorough validation. The PLC-based cell in this reference combines an E-stop, interlocked guarding with locking, a light curtain, enabling-device teach mode, and drive-integrated safe functions, all supervised by a safety controller that standard control can observe but not override. Applying these principles consistently yields a cell that remains safe under fault conditions and through its entire operating life.

**Related Topics**

- ISO 13849-1 PL calculation with SISTEMA
- IEC 62061 SIL verification and SRECS design
- Safety PLC programming (F-CPU, GuardLogix, TwinSAFE, and others)
- PROFIsafe, CIP Safety, and FSoE safety fieldbus configuration
- Safe drive functions: STO, SS1, SS2, SLS, SBC, SLP
- Light curtain and laser scanner selection, muting, and area protection
- Guard interlocking and defeat resistance under ISO 14119
- Collaborative robot safety (ISO 10218, ISO/TS 15066 and successors)
- Lockout/tagout and energy isolation procedures
- Safety validation and proof test planning
- Machinery regulatory conformity and CE or UL marking
- Safety functions in AGV and mobile robot integration