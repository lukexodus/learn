## Fail Safe State Design


Fail safe state design is the discipline of ensuring that a PLC-controlled machine or process moves to, and stays in, a predefined safe condition when something goes wrong. The "something" can be a sensor failure, a wire break, a lost network connection, a CPU fault, a power loss, or a firmware or logic error. A fail-safe design does not assume faults will be absent. It decides in advance what every output does when the controller can no longer be trusted, and it makes that outcome the default instead of something the program must actively achieve.

### Objectives

- Define the safe state for every actuator, drive, valve, and process mode from a hazard analysis rather than by assumption.
- Make the safe state the passive default, reached through de-energization, spring return, or output fault-mode configuration without requiring healthy program execution.
- Detect faults in inputs, outputs, communications, and the controller itself, and react within the time the process allows.
- Prevent unexpected or automatic restart after a fault clears.
- Verify the design by fault injection and document the behavior.

### Core Terminology

| Term | Definition |
| --- | --- |
| **Safe state** | A condition of the machine or process in which the identified hazards are controlled or eliminated. It is hazard-specific and not always "everything off". |
| **Fail-safe** | A design property by which a failure leads to a safe state rather than a hazardous one. |
| **Fail-operational** | A design property by which the system continues to perform its function after a failure, usually through redundancy. |
| **Fail-soft / degraded mode** | Reduced capability operation, such as lower speed or limited function, that is still within safe limits. |
| **De-energize to trip (DTT)** | Safe state is reached by removing power or signal. Loss of power is itself a safe-direction failure. |
| **Energize to trip (ETT)** | Safe state requires an active signal or power. Used where spurious trips are unacceptable. It requires circuit supervision. |
| **Fault reaction** | The programmed response to a detected fault, such as stop, hold, retract, or alarm only. |
| **Process safety time (PST)** | The time a process can tolerate a dangerous failure before a hazardous event occurs. |
| **Diagnostic coverage (DC)** | The fraction of dangerous failures detected by diagnostics. |
| **Safe failure fraction (SFF)** | The fraction of failures that are either safe or dangerous-but-detected. |
| **Passivation** | A term used by some safety systems for forcing the affected safety I/O to fail-safe values after a fault. |
| **Watchdog** | A timer that triggers a defined reaction if it is not serviced within a set time. |
| **Heartbeat** | A periodically changing value exchanged between peers to prove that they are alive. |
| **Restart interlock** | A function that blocks automatic restart after a trip until a deliberate reset occurs. |

### Safe State Concepts

#### The Safe State Depends on the Hazard

"Off" is not always safe. The safe state must be chosen per hazard and per operating mode.

| Equipment | Normal State | Safe State | Reasoning |
| --- | --- | --- | --- |
| Conveyor motor | Running | Power removed, stopped | Removes the motion hazard |
| Gas burner fuel valve | Open | Closed (spring return) | Prevents uncontrolled fuel flow |
| Reactor vent valve | Closed | Open | Prevents overpressure |
| Cooling water pump | Running | **Running** | Stopping would cause overheating |
| Vertical servo axis | Moving | Torque off and brake engaged | Prevents the load from falling |
| Pneumatic clamp (hand-trap hazard) | Clamped | Released | Frees a trapped hand |
| Pneumatic clamp (workpiece-drop hazard) | Clamped | **Held** | Prevents the part from falling |
| Alarm horn | Off | On | Annunciates the condition |

The two clamp rows show that the same device can have opposite safe states depending on which hazard dominates. This must be settled in the risk assessment before programming starts.

#### Fail-Safe, Fail-Operational, and Degraded Modes

| Strategy | Behavior after a fault | Typical technique | Typical use |
| --- | --- | --- | --- |
| Fail-safe | Moves to the safe state and stops functioning | Single channel with diagnostics, or redundancy for integrity | Machine safety, burner management |
| Fail-operational | Continues the function | Redundant controllers, 2oo3 voting | Availability-critical processes |
| Degraded / fail-soft | Continues at reduced capability | Mode switching, limited speed | Production continuity within safe limits |

#### Standard PLC Versus Safety-Rated Controller

**Key Points**

- A standard (non-safety) PLC program does not by itself qualify as a safety function. Safety functions with a required integrity level are normally implemented in certified safety controllers, safety relays, or safety-rated I/O, using the manufacturer's safety programming environment.
- The patterns in this reference are valid for the non-safety layer: process protection, equipment protection, availability, diagnostics, and defense in depth. They are also the logical structure that safety-rated implementations follow.
- Do not claim a safety integrity level (SIL) or performance level (PL) for logic running on a non-safety runtime. Whether a function must be safety-rated is decided by the risk assessment.
- Applicable standards vary by industry and region. Commonly referenced ones are IEC 61508 (functional safety), IEC 61511 (process industry), ISO 13849-1 and IEC 62061 (machinery), and IEC 60204-1 or NFPA 79 (machine electrical equipment).

### Design Workflow

```mermaid
flowchart TD
    A["Identify hazards and operating modes"] --> B["Define the safe state per hazard and per equipment"]
    B --> C["Assign required integrity: SIL or PL where applicable"]
    C --> D["Select architecture: de-energize to trip, redundancy, diagnostics"]
    D --> E["Define fault reactions and restart rules"]
    E --> F["Implement: input guards, output defaults, watchdogs, state manager"]
    F --> G["Verify by fault injection and review"]
    G --> H{"All reactions meet process safety time?"}
    H -- No --> D
    H -- Yes --> I["Validate on the machine and schedule proof tests"]
```

### Defining the Reaction: Stop Categories

IEC 60204-1 defines three stop categories that are widely used to describe how a machine reaches a stopped condition.

| Category | Description | Typical implementation |
| --- | --- | --- |
| **0** | Uncontrolled stop by immediate removal of power to the actuators | Contactor drop-out, Safe Torque Off (STO) |
| **1** | Controlled stop with power available to achieve the stop, then power removed | Drive ramps down, then STO or contactor opens |
| **2** | Controlled stop with power remaining on the actuators | Drive holds position or zero speed |

The fault reaction table for a machine should assign a stop category or other reaction (hold, retract, vent, alarm only) to each fault class.

#### Fault Classification and Reaction Table

| Fault | Typical detection | Class | Example reaction |
| --- | --- | --- | --- |
| Emergency stop or guard channel discrepancy | Time-monitored comparison of two channels | Critical | Latch trip, require both channels open before reset |
| Analog wire break or short | Live-zero threshold (4–20 mA) | Critical or degraded | Substitute value, trip if safety-relevant |
| Heartbeat or communication loss | Timeout with missed-message tolerance | Critical or degraded | Stop affected equipment, alarm |
| Contactor or valve feedback mismatch | Command versus feedback with transition timer | Critical | Block restart (welded or stuck device) |
| Scan overrun or program fault | Controller watchdog, major fault | Controller-level | Outputs go to configured fault-mode values |
| Supply undervoltage | Monitoring relay or diagnostic input | Critical | Controlled shutdown while energy remains |
| Illegal state or memory corruption | Range and consistency checks | Critical | Force safe state |

### Energize Versus De-Energize Principle

The strongest fail-safe designs make the safe state the physically unpowered state, so it does not depend on logic.

| Principle | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| De-energize to trip | Loss of signal, power, or wire break causes the safe state | Passive. Covers power loss and wire breaks automatically. | More nuisance trips on supply interruptions |
| Energize to trip | Active signal required to trip | Avoids spurious trips from power loss | Needs power, wiring supervision, and often battery backup. A silent failure may leave the trip function unavailable. |

De-energize to trip is the default choice for most machinery. Energize to trip is used selectively, for example in some fire and gas systems or where an unexpected trip is itself hazardous, and requires line-integrity monitoring.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" aria-label="Fail-safe output chain from fault triggers to safe actuator state">
<title>Fail-Safe Output Chain (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" stroke="#bbbbbb" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fail-Safe Output Chain (svg_diagram)</text>
<rect x="20" y="60" width="170" height="150" rx="6" fill="#fdecea" stroke="#d62728" stroke-width="2" />
<text x="105" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fault Triggers</text>
<text x="105" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">CPU stop / major fault</text>
<text x="105" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Watchdog timeout</text>
<text x="105" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Network loss</text>
<text x="105" y="168" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Wire break</text>
<text x="105" y="188" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Power loss</text>
<line x1="190" y1="135" x2="228" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arrowFS)" />
<rect x="230" y="90" width="150" height="90" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="305" y="118" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Output Module</text>
<text x="305" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Fault-mode value</text>
<text x="305" y="158" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">configured to OFF</text>
<line x1="380" y1="135" x2="418" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arrowFS)" />
<rect x="420" y="90" width="150" height="90" rx="6" fill="#eaf2fb" stroke="#1f77b4" stroke-width="2" />
<text x="495" y="118" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Contactor K1</text>
<text x="495" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Coil de-energized</text>
<text x="495" y="158" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Main contacts open</text>
<line x1="570" y1="135" x2="608" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arrowFS)" />
<rect x="610" y="90" width="150" height="90" rx="6" fill="#eaf7ea" stroke="#2ca02c" stroke-width="2" />
<text x="685" y="118" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Actuator</text>
<text x="685" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Power removed or</text>
<text x="685" y="158" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">spring to safe position</text>
<text x="390" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">The safe state is reached passively, without requiring program execution.</text>
<text x="390" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Illustrative. Exact module behavior depends on hardware and configuration.</text>
</svg>

### Input Design

Inputs are the controller's only view of the process. If a sensor fails silently, the logic acts on wrong data. Design inputs so that a failure reads as the demand state.

#### Digital Input Principles

- **Wire safety-relevant contacts normally closed (NC).** A wire break or a lost supply reads as an open contact, which the logic treats as a stop demand.
- **Use dual-channel inputs** for important protective devices (emergency stops, guards). Compare the channels and trip on discrepancy longer than a set time.
- **Use antivalent pairs** (one NC and one NO contact) where practical. A shorted or stuck channel then produces a disagreement and is detected.
- **Use input modules with channel diagnostics** such as wire-break and short-circuit detection where available, and bring the diagnostic bit into the program.
- **Never force protective inputs** during operation. Forced values defeat every downstream fail-safe path.

Classic permissive chain in ladder mnemonics (TRUE on each input means "healthy"):

```text
Rung 0010:  XIC(ESTOP_Ok)  XIC(Guard_Ok)  XIC(Heartbeat_Ok)  XIO(Critical_Fault)  OTE(Safe_To_Run)
Rung 0020:  XIC(Safe_To_Run)  XIC(Run_Cmd)  OTE(Q_Motor_K1)
```

If any condition is lost, or any wire breaks, `Safe_To_Run` drops and the contactor command drops with it.

#### Dual-Channel Discrepancy Monitor

```pascal
FUNCTION_BLOCK FB_DualChannelMonitor
VAR_INPUT
    Ch1             : BOOL;            // channel 1, TRUE = healthy (NC contact closed)
    Ch2             : BOOL;            // channel 2
    Antivalent      : BOOL := FALSE;   // TRUE if channel 2 is the opposite polarity (NO contact)
    DiscrepancyTime : TIME := T#500ms; // allowed disagreement time
    Reset           : BOOL;
END_VAR
VAR_OUTPUT
    Value : BOOL;   // TRUE only if both channels are healthy and no fault is latched
    Fault : BOOL;   // latched discrepancy fault
END_VAR
VAR
    c2    : BOOL;
    tDisc : TON;
END_VAR

c2 := Ch2 XOR Antivalent;                  // normalize polarity

tDisc(IN := (Ch1 <> c2), PT := DiscrepancyTime);
IF tDisc.Q THEN
    Fault := TRUE;                         // latch until reset
END_IF

// Clear only when BOTH channels are in the demand (open) state
IF Fault AND Reset AND (NOT Ch1) AND (NOT c2) THEN
    Fault := FALSE;
END_IF

Value := Ch1 AND c2 AND (NOT Fault);
```

Requiring both channels to return to the demand state before reset helps expose a channel that is stuck in the "healthy" position. Typical discrepancy times range from a few hundred milliseconds to about a second depending on the mechanics of the device [Inference].

#### Analog Input Guard

Analog sensors can fail without producing a digital signal. A 4–20 mA loop provides a "live zero": a broken loop reads near 0 mA, which cannot be a valid measurement. NAMUR NE 43 defines the failure signal ranges as 3.6 mA or below and 21 mA or above, with the valid measuring range roughly 3.8 to 20.5 mA. Verify the values used by your transmitter and module.

```pascal
FUNCTION_BLOCK FB_AnalogInputGuard
VAR_INPUT
    RawMa      : REAL;            // loop current in mA
    EngLow     : REAL := 0.0;     // engineering value at 4 mA
    EngHigh    : REAL := 10.0;    // engineering value at 20 mA
    MaxRate    : REAL := 5.0;     // maximum plausible change, units per second
    DtSec      : REAL := 0.02;    // execution period in seconds
    SubValue   : REAL := 0.0;     // substitute value while invalid (choose the safe side)
    FailLowMa  : REAL := 3.6;
    FailHighMa : REAL := 21.0;
END_VAR
VAR_OUTPUT
    Value : REAL;   // engineering value, or substitute when invalid
    Valid : BOOL;
    Fault : BOOL;
END_VAR
VAR
    eng     : REAL;
    prev    : REAL;
    first   : BOOL := TRUE;
    rateBad : BOOL;
END_VAR

eng := EngLow + (RawMa - 4.0) / 16.0 * (EngHigh - EngLow);

IF first THEN
    prev  := eng;
    first := FALSE;
END_IF

rateBad := (DtSec > 0.0) AND (ABS(eng - prev) / DtSec > MaxRate);
prev    := eng;

Fault := (RawMa <= FailLowMa) OR (RawMa >= FailHighMa) OR rateBad;
Valid := NOT Fault;

IF Valid THEN
    Value := eng;
ELSE
    Value := SubValue;
END_IF
```

**Key Points**

- Choose the substitute value on the **safe side** for the application. A high-pressure trip should substitute a high value, and a low-level trip should substitute a low one.
- The rate-of-change fault in this block is not latched. Feed it into a latching state manager (shown later) or add a confirmation timer so a one-scan spike does not silently disappear.
- Real-number checks should also reject invalid values (not-a-number or infinity) where the platform can produce them. Behavior and available test functions vary by platform.

### Output Design

Outputs determine what the machine does when the program cannot help. Three layers cooperate: the electrical design, the output module configuration, and the program logic.

#### Electrical and Mechanical Layer

| Actuator | Fail-safe design technique |
| --- | --- |
| Motor | Contactor with force-guided contacts, with feedback monitored. Drive Safe Torque Off (STO) for drives. |
| Vertical axis or lifted load | Spring-applied, power-released brake. Brake released only while energized. |
| Pneumatic cylinder | Spring-return valve or single-solenoid valve that returns to the safe position on loss of power. Select based on the hazard (retract versus hold). |
| Control valve | Spring-return actuator with the failure position chosen as fail-open, fail-closed, or fail-last. |
| Burner or fuel shutoff | Redundant series shutoff valves, spring-closed. |
| Hydraulic circuit | Valve spool and accumulator design that blocks or vents on loss of signal. |

Sources of stored energy (springs, gravity, accumulators, pressurized air) should be identified, since stopping the controller does not necessarily stop the motion.

| Valve fail position | Typical use |
| --- | --- |
| Fail-closed | Fuel gas, chemical feed, steam supply |
| Fail-open | Cooling water, vents, relief paths |
| Fail-last (hold position) | When moving to either end would itself be hazardous |

#### Output Module Fault-Mode Configuration

Many output modules allow a configured behavior when the controller stops, faults, or loses communication. Typical options include turning the output off, holding the last value, or applying a user-defined substitute value. Names and options differ by vendor and module.

| Option | Behavior | Safe-state suitability |
| --- | --- | --- |
| Output OFF | Output drops to 0 | Best default for de-energize-to-trip designs |
| Hold last state | Output keeps the last commanded value | Rarely appropriate. It can leave a motor running after control is lost. |
| Substitute value | Output goes to a preset value | Useful when the safe state is a particular value, such as a valve at a safe position or a horn on |

**Key Points**

- Configure fault-mode and program-mode (stop-mode) behavior **explicitly** for every output. Do not accept defaults without review.
- Configure these separately for remote I/O, because behavior on a network loss may be set independently of the CPU stop behavior.
- "Hold last state" is a deliberate choice that needs justification in the safe-state matrix.

#### Output Gating in the Program

```pascal
FUNCTION_BLOCK FB_SafeOutput
VAR_INPUT
    Cmd       : BOOL;               // normal command from the process logic
    Enable    : BOOL;               // FALSE forces the safe value
    SafeValue : BOOL := FALSE;      // value to drive in the safe state
END_VAR
VAR_OUTPUT
    Q : BOOL;
END_VAR

IF Enable THEN
    Q := Cmd;
ELSE
    Q := SafeValue;
END_IF
```

Every physical output passes through a gate like this one. No output is assigned directly from process logic, which makes the safe state enforceable in a single place.

#### Output Feedback Monitoring

A contactor can weld or a valve can stick. Without feedback the program would believe the actuator is in the commanded state.

```pascal
FUNCTION_BLOCK FB_ContactorMonitor
VAR_INPUT
    Cmd       : BOOL;                // command to the contactor coil
    Fbk       : BOOL;                // TRUE = main contacts closed (from a mirror or auxiliary contact)
    TransTime : TIME := T#300ms;     // allowed transition time
    Reset     : BOOL;
END_VAR
VAR_OUTPUT
    Fault : BOOL;                    // latched mismatch
END_VAR
VAR
    tMis : TON;
END_VAR

tMis(IN := (Cmd <> Fbk), PT := TransTime);
IF tMis.Q THEN
    Fault := TRUE;
END_IF

IF Fault AND Reset AND (Cmd = Fbk) THEN
    Fault := FALSE;
END_IF
```

A mismatch fault should block restart. A contactor that did not open on command is a dangerous failure that remains until repaired.

### Controller Fault Behavior

#### What Happens When the Controller Itself Fails

| Controller event | Typical consequence | Design response |
| --- | --- | --- |
| CPU switches to STOP | Local outputs go to the configured program-mode state | Configure OFF or substitute values |
| Major fault (division, index, watchdog) | Program halts, outputs go to fault-mode state | Configure fault mode. Provide a fault handler for non-critical faults only if justified. |
| Power loss | Outputs de-energize | Use de-energize to trip, spring return |
| Power return | Controller restarts, possibly from retained state | Initialize to a safe state and block automatic restart |
| Remote I/O network loss | Remote outputs follow their own fault-mode setting | Configure each remote module and set a short connection timeout |
| Firmware or hardware fault | Unpredictable | Independent hardware layer (safety relay, drive STO, mechanical protection) |

A fault handler that clears a major fault and resumes the program can restart a machine without any hazard assessment. Allow automatic fault clearing only for faults that are demonstrably benign.

#### Platform Notes

The facilities below exist on common platforms, but names, options, and behavior vary by firmware version and module. Verify them against vendor documentation.

| Platform | Notable facilities for fail-safe design |
| --- | --- |
| Rockwell Logix | Output modules with separate program-mode and fault-mode states. Controller fault routines. GuardLogix for safety tasks. |
| Siemens S7-1200/1500 | Output reaction to CPU STOP (turn off, keep last value, substitute value). F-CPUs with passivation of F-I/O to fail-safe values. |
| CODESYS-based | Output behavior set per device. Safety runtime options exist on some controllers. |
| Beckhoff TwinCAT 3 | TwinSAFE safety terminals using Fail Safe over EtherCAT. Terminal watchdog and fallback states on EtherCAT. |

### Watchdogs and Heartbeats

#### Layers of Supervision

| Layer | Detects | Mechanism |
| --- | --- | --- |
| Controller scan watchdog | Overlong or stuck scan | Built into the CPU. Set above the worst-case scan with margin. |
| I/O or fieldbus watchdog | Lost master or interrupted communication | Remote module applies the fault-mode state when the update stops. |
| Application heartbeat | A frozen peer (HMI, supervisory system, robot, other PLC) | Counter exchanged cyclically, monitored for change |
| Program-flow monitor | A logic section that did not execute | Sequence counters or markers checked at the end of the cycle |

**Timing relationships**

$$T_{wd} \ge k \cdot T_{scan,max}$$

where $k$ is a safety factor, commonly chosen between 2 and 3 [Inference, rule of thumb]. The result must stay shorter than the time budget the hazard allows.

$$T_{hb} = N \cdot T_{tx} + T_{jitter}$$

Here $N$ is the number of consecutive missed updates tolerated, $T_{tx}$ is the transmit period, and $T_{jitter}$ is the allowed delivery variation.

**Example**

With $T_{tx} = 100$ ms, $N = 3$, and $T_{jitter} = 50$ ms, then $T_{hb} = 350$ ms. A timeout of 350 ms tolerates two dropped messages without a nuisance trip while still reacting within about a third of a second.

#### Heartbeat Monitor

```pascal
FUNCTION_BLOCK FB_HeartbeatMonitor
VAR_INPUT
    PeerCounter : UINT;                // counter written by the peer, must change
    Timeout     : TIME := T#500ms;
    Enable      : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    Alive : BOOL;
    Lost  : BOOL;
END_VAR
VAR
    prev    : UINT;
    changed : BOOL;
    tWd     : TON;
END_VAR

changed := (PeerCounter <> prev);
prev    := PeerCounter;

// The timer runs while no change is observed and restarts on every change
tWd(IN := Enable AND (NOT changed), PT := Timeout);

Alive := Enable AND (NOT tWd.Q);
Lost  := Enable AND tWd.Q;
```

A counter that changes only when the peer's own logic is executing proves more than a bit that merely toggles in a communication driver. Where the peer is a safety-relevant partner, use a protocol that includes sequence numbers and CRC protection (see the next section).

### Communication Loss Handling

When a machine depends on data from another device, the loss or corruption of that data is a failure mode that must have a defined reaction.

- **Timeout supervision.** Every critical cyclic connection has a timeout, and a loss produces a defined reaction in the consumer.
- **Sequence and consistency checks.** Counters, message numbers, and CRC detect repetition, loss, reordering, and corruption.
- **Black channel protocols.** Safety fieldbus protocols such as PROFIsafe, CIP Safety, and Fail Safe over EtherCAT treat the ordinary network as an untrusted "black channel" and add their own sequence numbers, timing supervision, and CRC at the endpoints. This allows safety data to share a standard network. Only certified devices and runtimes may be used for this purpose.
- **Distinguish remote commands from remote permissives.** A remote start command that is lost can leave the machine stopped, which is usually safe. A remote "all clear" permissive that is lost must be treated as "not clear".
- **Define stale-data behavior.** Decide whether the consumer holds the last valid data for a short time, substitutes a safe value, or trips.

### Safe State Manager

A central state machine collects critical and degraded conditions, latches the trip, and gates every output. It guarantees that the outputs remain safe until a deliberate reset.

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> RUN : Init delay elapsed and no critical condition
    INIT --> SAFE_LATCHED : Critical condition
    RUN --> DEGRADED : Degraded condition
    DEGRADED --> RUN : Degraded condition cleared
    RUN --> SAFE_LATCHED : Critical condition
    DEGRADED --> SAFE_LATCHED : Critical condition
    SAFE_LATCHED --> RESET_READY : All critical conditions cleared
    RESET_READY --> SAFE_LATCHED : Critical condition returns
    RESET_READY --> INIT : Deliberate reset request
```

#### Implementation

```pascal
FUNCTION_BLOCK FB_SafeStateManager
VAR_INPUT
    Critical  : ARRAY[1..16] OF BOOL;   // TRUE = critical condition, forces the safe state
    Degraded  : ARRAY[1..16] OF BOOL;   // TRUE = degraded condition, reduced operation allowed
    ResetReq  : BOOL;                   // deliberate operator reset (rising edge)
    InitDelay : TIME := T#2s;           // outputs stay disabled during initialization
END_VAR
VAR_OUTPUT
    State           : INT;     // 0 INIT, 1 RUN, 2 DEGRADED, 3 SAFE_LATCHED, 4 RESET_READY
    SafeStateActive : BOOL;    // TRUE = all outputs forced to their safe values
    EnableOutputs   : BOOL;    // TRUE only in RUN or DEGRADED
    DegradedActive  : BOOL;    // TRUE in DEGRADED, for reduced-speed logic
    RestartPermit   : BOOL;    // TRUE in RESET_READY, for HMI indication
    CauseId         : INT;     // first critical condition seen by index (0 = none)
END_VAR
VAR
    tInit     : TON;
    prevReset : BOOL;
    anyCrit   : BOOL;
    anyDeg    : BOOL;
    i         : INT;
END_VAR

// ---- Aggregate conditions ----
anyCrit := FALSE;
anyDeg  := FALSE;
FOR i := 1 TO 16 DO
    IF Critical[i] THEN
        anyCrit := TRUE;
        IF CauseId = 0 THEN
            CauseId := i;       // same-scan ties resolve by array index
        END_IF
    END_IF
    IF Degraded[i] THEN
        anyDeg := TRUE;
    END_IF
END_FOR

tInit(IN := (State = 0), PT := InitDelay);

// ---- State machine ----
CASE State OF
    0:  // INIT: outputs disabled until the delay elapses
        IF anyCrit THEN
            State := 3;
        ELSIF tInit.Q THEN
            State := 1;
        END_IF

    1:  // RUN
        IF anyCrit THEN
            State := 3;
        ELSIF anyDeg THEN
            State := 2;
        END_IF

    2:  // DEGRADED
        IF anyCrit THEN
            State := 3;
        ELSIF NOT anyDeg THEN
            State := 1;
        END_IF

    3:  // SAFE_LATCHED: stays here even after conditions clear
        IF NOT anyCrit THEN
            State := 4;
        END_IF

    4:  // RESET_READY: waits for a deliberate reset
        IF anyCrit THEN
            State := 3;
        ELSIF ResetReq AND (NOT prevReset) THEN
            CauseId := 0;
            State   := 0;       // re-run initialization before outputs are enabled
        END_IF

    ELSE
        State := 3;             // any illegal state value falls to the safe state
END_CASE

prevReset := ResetReq;

// ---- Outputs ----
SafeStateActive := (State <> 1) AND (State <> 2);
EnableOutputs   := NOT SafeStateActive;
DegradedActive  := (State = 2);
RestartPermit   := (State = 4);
```

**Key Points**

- The manager starts in INIT with outputs disabled, so any power-up or download begins in the safe state.
- The `ELSE` branch maps any corrupted or unexpected state value to the safe state.
- A reset returns to INIT, not directly to RUN. This re-applies the initialization delay and keeps a single path to run.
- `CauseId` shows the first condition found by index. It does not establish true time order. Combine it with a fault logger that timestamps raw edges when time-ordered first-out information is needed.
- Whether the state should survive a power cycle is a design decision. For hazards that require a persistent trip, store the latched condition in retentive memory. Never retain a "running" command across a power cycle.

#### Wiring the Pieces Together

```pascal
PROGRAM PRG_FailSafe
VAR
    estop    : FB_DualChannelMonitor;
    guard    : FB_DualChannelMonitor;
    hb       : FB_HeartbeatMonitor;
    pressure : FB_AnalogInputGuard;
    k1Mon    : FB_ContactorMonitor;
    mgr      : FB_SafeStateManager;
    outMotor : FB_SafeOutput;
    outVent  : FB_SafeOutput;
    outHorn  : FB_SafeOutput;
    Crit     : ARRAY[1..16] OF BOOL;
    Deg      : ARRAY[1..16] OF BOOL;
END_VAR

estop(Ch1 := GVL.I_ESTOP_A, Ch2 := GVL.I_ESTOP_B,
      DiscrepancyTime := T#500ms, Reset := GVL.HMI_Reset);
guard(Ch1 := GVL.I_Guard_NC, Ch2 := GVL.I_Guard_NO, Antivalent := TRUE,
      DiscrepancyTime := T#1s, Reset := GVL.HMI_Reset);
hb(PeerCounter := GVL.HMI_Heartbeat, Timeout := T#1s);
pressure(RawMa := GVL.AI_Press_mA, EngLow := 0.0, EngHigh := 10.0, SubValue := 10.0);
k1Mon(Cmd := GVL.Q_Motor_K1, Fbk := GVL.I_K1_Fbk, Reset := GVL.HMI_Reset);

Crit[1] := NOT estop.Value;                       // open, broken, or discrepant
Crit[2] := NOT guard.Value;
Crit[3] := hb.Lost;
Crit[4] := pressure.Fault OR (pressure.Value > 8.5);   // wire break or overpressure
Crit[5] := k1Mon.Fault;                           // welded or stuck contactor
Deg[1]  := pressure.Value > 7.5;                  // reduced operation band

mgr(Critical := Crit, Degraded := Deg, ResetReq := GVL.HMI_Reset, InitDelay := T#3s);

outMotor(Cmd := GVL.Cmd_Motor,      Enable := mgr.EnableOutputs, SafeValue := FALSE);
outVent (Cmd := GVL.Cmd_VentClose,  Enable := mgr.EnableOutputs, SafeValue := FALSE);  // spring opens vent when de-energized
outHorn (Cmd := GVL.Cmd_HornNormal, Enable := mgr.EnableOutputs, SafeValue := TRUE);   // horn sounds in the safe state

GVL.Q_Motor_K1  := outMotor.Q;
GVL.Q_Vent_Y1   := outVent.Q;
GVL.Q_Horn      := outHorn.Q;
```

**Output**

Scenario: the supervisory heartbeat stops while the motor is running, then recovers.

| Step | Event | State | SafeStateActive | Q_Motor_K1 | Q_Vent_Y1 | Q_Horn | CauseId |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Normal run | 1 RUN | FALSE | TRUE | TRUE | FALSE | 0 |
| 2 | Heartbeat stops longer than 1 s | 3 SAFE_LATCHED | TRUE | FALSE | FALSE (vent opens) | TRUE | 3 |
| 3 | Heartbeat recovers | 4 RESET_READY | TRUE | FALSE | FALSE | TRUE | 3 |
| 4 | Operator presses reset | 0 INIT | TRUE | FALSE | FALSE | TRUE | 0 |
| 5 | 3 s init delay elapses | 1 RUN | FALSE | follows Cmd_Motor | follows Cmd_VentClose | FALSE | 0 |

The motor does not restart automatically at step 5 unless its command is still active. Many designs additionally require the operator to issue a fresh start command rather than resuming a retained one. This table is illustrative. Exact timing depends on scan time and platform behavior.

### Restart and Recovery

Safe restart is as important as safe shutdown. A machine that restarts by itself after a trip, a power loss, or a communication restoration can injure someone who has entered the machine in the meantime.

- **No automatic restart from a safe-state trip.** Require a deliberate reset after the condition clears, and then a separate start command.
- **Reset is not start.** A reset acknowledges and clears the latched trip. It does not command motion.
- **Check conditions before allowing reset.** Reset should be accepted only when the cause is gone (for example, both E-stop channels returned to a defined state).
- **Control the reset location.** Where a reset can be pressed from outside the hazard zone, the design must ensure that the zone can be seen or verified clear. The appropriate method depends on the risk assessment.
- **Initialize on power-up.** All commands and sequence states default to stopped. Do not retain run commands in retentive memory.
- **Warn before motion** (horn or beacon with a delay) where people may be present, when the risk assessment requires it.
- **Control bypasses.** A bypass or maintenance override must be key-controlled or access-restricted, time-limited, visibly annunciated, and logged. Forced I/O should be treated as a bypass.

### Quantifying Integrity

The quantitative methods below are used to show that a hardware subsystem is adequately reliable. They are simplified here and are not a substitute for the full calculation methods in the applicable standards.

**Failure classification**

$$\lambda = \lambda_S + \lambda_{DD} + \lambda_{DU}$$

Here $\lambda_S$ is the rate of safe failures, $\lambda_{DD}$ is the rate of dangerous failures that are detected, and $\lambda_{DU}$ is the rate of dangerous failures that are undetected.

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$



$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

**Average probability of failure on demand** for a single-channel (1oo1) subsystem with low demand, when $\lambda_{DU} T_I \ll 1$:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

where $T_I$ is the proof test interval.

**Example**

Let $\lambda_S = 400$ FIT, $\lambda_{DD} = 300$ FIT, and $\lambda_{DU} = 100$ FIT, where 1 FIT is $10^{-9}$ failures per hour.

- $SFF = \dfrac{400 + 300}{800} = 0.875$, so 87.5%.
- $DC = \dfrac{300}{400} = 0.75$, so 75%.
- With $\lambda_{DU} = 10^{-7}$ per hour and $T_I = 8760$ h (one year): $PFD_{avg} \approx \dfrac{10^{-7} \times 8760}{2} = 4.38 \times 10^{-4}$.

This value falls in the SIL 3 band for the subsystem alone. The result ignores repair time, common-cause failure, and the other subsystems in the loop, so a real loop calculation must follow the formulas in the applicable standard.

| SIL | Low demand: $PFD_{avg}$ | High or continuous demand: PFH (per hour) |
| --- | --- | --- |
| 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | $\ge 10^{-6}$ to $< 10^{-5}$ |
| 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | $\ge 10^{-7}$ to $< 10^{-6}$ |
| 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | $\ge 10^{-8}$ to $< 10^{-7}$ |
| 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | $\ge 10^{-9}$ to $< 10^{-8}$ |

| ISO 13849-1 PL | PFH (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

In ISO 13849-1, diagnostic coverage is graded as none (below 60%), low (60% to below 90%), medium (90% to below 99%), and high (99% or more). Categories B, 1, 2, 3, and 4 describe the architecture and fault-detection behavior of the safety function.

### Reaction Time Budget

The safe state must be reached before the hazard develops. The time from the fault event to the safe state is the sum of every delay in the chain.

$$T_{resp} = T_{sensor} + T_{filter} + 2 \cdot T_{scan} + T_{bus} + T_{out} + T_{act}$$

The factor of 2 on the scan time is the common worst case (the event occurs just after input sampling, then waits for the next scan and is processed in the following one). Actual behavior depends on task configuration and I/O update mode. For faults found by periodic diagnostics:

$$T_{detect,max} + T_{react} \le T_{PST}$$

**Example**

Sensor 10 ms, input filter 5 ms, scan 20 ms, bus update 4 ms, output module 3 ms, contactor drop-out 40 ms:

$$T_{resp} = 10 + 5 + 2(20) + 4 + 3 + 40 = 102 \text{ ms}$$

If the process safety time is 500 ms, the budget is satisfied with margin. If the margin is small, reduce scan time, use a faster input filter, or move the function to a dedicated hardwired or safety-rated path.

### Testing and Validation

Fail-safe behavior is only demonstrated by causing the faults. Test each reaction on the machine or a representative bench, and record the results.

| Test | Method | Expected result |
| --- | --- | --- |
| Wire break on NC input | Disconnect the field wire | Input reads demand state, trip latches |
| Dual-channel discrepancy | Open one channel only | Fault latches after the discrepancy time |
| Stuck channel | Bridge one channel closed, then operate the device | Fault on the next operation, no reset until both channels open |
| Analog loop break | Open the loop | Fault at or below the failure threshold, substitute value used |
| Heartbeat loss | Stop the peer | Safe state within the configured timeout |
| CPU to STOP | Switch the controller to STOP | Local outputs follow the program-mode setting |
| Controller major fault | Provoke a controlled fault in a test program | Outputs follow the fault-mode setting |
| Remote I/O disconnect | Pull the network cable | Remote outputs go to their configured fault values within the timeout |
| Power loss | Remove supply to the controller and to the field power separately | De-energize to the safe state with no hazardous movement |
| Power-up after trip | Restore power | Starts in INIT, no automatic motion |
| Contactor welded | Simulate a stuck feedback | Fault latches, restart blocked |
| Reset with cause present | Press reset while the fault persists | Reset rejected |
| Illegal state | Force an out-of-range state value in a test | Falls to the safe state |
| Bypass or force | Force a protected input in a test | Annunciated and logged, safe-state logic otherwise intact |

**Proof testing.** Components with undetected dangerous failure modes need periodic proof tests at the interval assumed in the integrity calculation. The proof test procedure should exercise each protective device end-to-end, from sensor through logic to final element.

### Common Pitfalls

- **Assuming "off" is always safe.** Some processes (cooling, ventilation, lubrication) must keep running, and some loads must be held.
- **Relying on the program to reach the safe state.** If the CPU hangs, only passive mechanisms (output fault modes, de-energize to trip, spring return) will act.
- **Leaving output fault modes at defaults.** Hold-last-state can leave an actuator running after control is lost.
- **Using normally open contacts for protective functions.** A broken wire then looks like a healthy "not demanded" state.
- **Single-channel protective inputs with no diagnostics.** A stuck contact is never detected.
- **Automatic restart after the cause clears.** This is a frequent source of injury.
- **Retaining run commands across power cycles.** Machines can start unexpectedly on power return.
- **Forgetting stored energy.** Gravity, springs, and trapped pressure continue to act after the controller drops out.
- **Substitute values on the unsafe side.** A substitute analog value must keep the trip logic conservative.
- **Latched faults that clear themselves.** A momentary fault that disappears from the logic without latching leaves no trace and no reaction.
- **Unmonitored actuators.** Without feedback, a welded contactor or stuck valve goes undetected.
- **Mixing safety and non-safety logic.** Diagnostics and process logic must not be able to interfere with a certified safety function.
- **Forced I/O left in place.** Forces defeat every downstream protection and should be controlled and removed.
- **Untested reactions.** An untested fail-safe path is an assumption, not a design feature.
- **Treating timing as fixed.** Scan time, network load, and task configuration changes can erode the reaction time budget, so re-verify after changes.

**Conclusion**

Fail safe state design begins with a hazard-driven definition of what "safe" means for each device and mode, then builds layers so the safe state is reached passively wherever possible. Inputs are wired and monitored so that failures read as demands. Outputs have explicit fault-mode values, are gated in a single place, and are verified by feedback. Watchdogs, heartbeats, and communication supervision cover failures that the program itself cannot see. A latching state manager keeps the machine in the safe state until a deliberate reset, and restart rules prevent a clearing fault from becoming a hazard. Reaction times are budgeted against the process safety time, and every reaction is proven by fault injection. Functions that require a certified integrity level belong in safety-rated hardware and software, with the non-safety layer providing defense in depth.

**Related Topics**

- Safety instrumented functions and safety integrity level verification
- Safety PLCs, safety relays, and safety-rated I/O architectures
- Redundant architectures (1oo2, 2oo3) and voting logic
- Safe drive functions (STO, SS1, SLS) and brake management
- Safety fieldbus protocols and black channel principle
- Fault logging and first out detection
- Alarm management and shelving
- Machine state models and mode management
- Proof testing and partial stroke testing strategies
- Lockout, bypass, and override management