## Control Narratives and Sequences of Operation

A **control narrative** is a written description of how a process, machine, or system is controlled: what the control system monitors, what it commands, which conditions allow or prevent actions, and how the operator interacts with it. A **sequence of operation (SOO)** is the ordered, step-by-step portion of that description. It states what happens first, what must be true before the next action, and what happens when something goes wrong. Together they turn a P&ID or machine concept into behavior that can be programmed, tested, operated, and maintained.

### Purpose and Role

A control narrative serves several audiences at once:

| Audience | What they need from the narrative |
| --- | --- |
| **PLC/HMI programmer** | Unambiguous behavior to implement: states, transitions, timers, setpoints, failure responses |
| **Process / mechanical engineer** | Confirmation that the control intent matches the process design |
| **Operations** | A plain-language explanation of what the system does automatically and what they must do |
| **Maintenance** | Troubleshooting guidance: why a device did not start, which interlock is active |
| **Test / commissioning engineer** | The source for FAT and SAT test cases with objective pass/fail criteria |
| **Safety / regulatory reviewers** | Evidence that hazards and compliance requirements are addressed |

**Key Points**

- A narrative describes **behavior**, not code. It states "the agitator shall start when the tank level reaches 20 %," not "set bit M10.3."
- It must be **complete**, covering normal operation, startup, shutdown, abnormal conditions, faults, and restart after power loss.
- It must be **testable**. Every sentence containing "shall" should be verifiable.
- It is a **living engineering document** that is baselined, reviewed, change-controlled, and updated to match the as-built system.

### Control Narrative, Sequence of Operation, and Related Documents

These terms overlap in industry practice. Naming varies between companies and sectors, so the table below reflects common usage rather than a universal rule.

| Document / Term | Primary content | Typical level |
| --- | --- | --- |
| **Control narrative** | Overall control strategy for a system, unit, or equipment: modes, loops, interlocks, sequences, alarms, operator interaction | System or equipment level |
| **Sequence of operation** | Ordered steps and transitions for startup, normal run, shutdown, and fault handling (common term in building automation, HVAC, and process skids) | Procedural level |
| **Functional Design Specification (FDS)** | The broader specification of system behavior, which usually contains the narratives as its core content along with I/O, alarms, HMI, interfaces, and performance requirements | Project level |
| **Cause-and-effect (C&E) matrix** | Tabular mapping of initiating conditions (causes) to resulting actions (effects), common for shutdown and safety logic | Logic summary |
| **P&ID** | Equipment, instruments, and piping with control loop identification, but no timing or step detail | Process definition |
| **Software Design Specification (SDS)** | How the logic is implemented: program structure, data types, function blocks | Implementation level |
| **Operating procedure / SOP** | What the human operator does, including manual tasks outside the control system | Human procedure |

### Standards and Reference Frameworks

Which of these apply depends on industry, contract, and jurisdiction.

- **ISA-5.1**: instrument identification and tag naming, used so narratives reference devices consistently (e.g., `LT-201`, `XV-205`).
- **ISA-88 (IEC 61512)**: batch control. It defines the procedural model (procedure, unit procedure, operation, phase) and the physical model (enterprise, site, area, process cell, unit, equipment module, control module).
- **ISA-TR88.00.02 (PackML)**: standard machine states and modes for packaging and other discrete machinery.
- **IEC 61131-3**: PLC languages. Sequential Function Chart (SFC) maps directly to step-and-transition narratives.
- **IEC 60848 (GRAFCET)**: specification language for sequential control, used to document sequences independent of PLC platform.
- **ISA-18.2 / IEC 62682**: alarm management. Narratives that list alarms should follow its principles (priority, operator action, consequence).
- **ISA-101**: HMI design, relevant to operator interaction descriptions.
- **IEC 61511 / IEC 61508 / ISO 13849-1**: functional safety. Safety-related actions in a narrative should reference the safety requirements source and not redefine them.
- **ASHRAE Guideline 36**: standardized high-performance sequences of operation for HVAC systems, commonly used for building automation narratives.
- **GAMP 5 / 21 CFR Part 11**: validation and record requirements in regulated life-science environments, where narratives often form part of the validated specification.

### Anatomy of a Control Narrative

A well-organized narrative follows a predictable structure so that readers can find information quickly. The following template applies per equipment item, equipment module, or unit.

```markdown
X.1  Purpose and Description
X.2  Equipment and Instruments Controlled (tag list)
X.3  Operating Modes and Control Authority
X.4  Permissives, Interlocks, and Trips
X.5  Normal Operation (sequence of operation)
       X.5.1 Startup
       X.5.2 Run / Steady-State
       X.5.3 Shutdown
X.6  Abnormal Situations and Fault Handling
X.7  Hold, Abort, and Emergency Stop Behavior
X.8  Power-Up, Power-Loss, and Restart Behavior
X.9  Setpoints and Adjustable Parameters (table)
X.10 Alarms and Events (table)
X.11 Operator Interface and Commands
X.12 Interfaces to Other Systems and Units
X.13 Test Considerations (optional)
```

#### Purpose and Description

Give two or three sentences describing the equipment's process role. Example: "Mixing Tank T-201 receives water and a liquid additive, blends them with an agitator, and transfers the finished batch to downstream storage."

#### Equipment and Instruments

List each controlled device and relevant instrument with its tag, description, and signal type, or reference the I/O list. This gives the narrative a vocabulary.

| Tag | Description | Type |
| --- | --- | --- |
| XV-201 | Water inlet valve | DO, open/close, with open and closed limit switches |
| P-202 | Additive dosing pump | DO, run command, with run feedback |
| M-203 | Agitator motor | DO, run command, with run feedback |
| P-204 | Transfer pump | DO, run command, with run feedback |
| XV-205 | Discharge valve | DO, open/close, with limit switches |
| LT-201 | Tank level transmitter | AI, 4-20 mA, 0-100 % |
| LSHH-201 | High-high level switch | DI, hardwired to inlet valve trip |
| FQ-202 | Additive flow totalizer | AI or pulse input, litres |

### Writing Principles

Precise writing is the single largest factor in narrative quality.

1. **Use controlled modal verbs consistently.**

| Term | Meaning |
| --- | --- |
| **shall** | Mandatory requirement |
| **should** | Recommended, not mandatory |
| **may** | Optional or permitted |
| **will** | Statement of fact or intent, not a requirement |

2. **Quantify everything.** State units, defaults, ranges, tolerances, and adjustability: "within 5 s (adjustable 1 to 30 s)," not "shortly after."
3. **Use tag names consistently.** The same device must always be referred to by the same tag.
4. **One behavior per statement**, so each can be tested individually.
5. **State the condition, the action, and the response to failure.** A requirement without a failure case is incomplete.
6. **Write in active voice, present tense.** "The controller closes XV-201 when..."
7. **Define terms once**, in a glossary, and use them uniformly (e.g., "Fault," "Hold," "Abort," and "Stop" must have distinct meanings).
8. **Avoid code-level language** such as bit addresses, rung numbers, or function block names unless the document is explicitly an implementation specification.
9. **Avoid vague words:** "normal," "appropriate," "adequate," "quickly," "as needed," "etc."
10. **Describe what the operator sees**, not only what the controller does.

**Example: weak versus strong wording**

| Weak | Strong |
| --- | --- |
| "The pump starts when the tank is full enough." | "P-204 shall start when LT-201 is at or above the Transfer-Start Level (default 90 %, adjustable 50 to 98 %) and XV-205 is confirmed open." |
| "If the valve doesn't open, an alarm occurs." | "If XV-205 does not report open within 10 s (adjustable) of the open command, the controller shall remove the open command, latch alarm XV-205 FAIL TO OPEN, and move the sequence to the Faulted state." |
| "The system restarts after power returns." | "After power restoration, all sequences shall return to Idle with all outputs off. Setpoints and recipe parameters shall be retained." |

### Operating Modes and Control Authority

Control authority describes who or what is permitted to command an item at a given time. A narrative should define each mode and its effect.

| Mode | Command source | Interlocks active? | Typical use |
| --- | --- | --- | --- |
| **Local / Hand** | Field switch or starter | Hardwired only; PLC interlocks may not apply (state this explicitly) | Maintenance, emergency manual operation |
| **Remote Manual** | Operator command from HMI | Yes | Testing, startup, recovery |
| **Remote Auto** | PLC sequence or controller | Yes | Normal production |
| **Maintenance / Bypass** | Authorized operator with logged bypass | Selected interlocks bypassed under controls | Calibration, troubleshooting |

For each mode the narrative should state:

- How the mode is selected and by whom (access level).
- What happens at mode change, including bumpless transfer for control loops and output handling for sequences.
- Whether a running sequence may be interrupted by a mode change.

**Equipment, unit, and plant-level modes** should be distinguished. A unit may be in Auto while one of its pumps is individually in Manual, and the narrative must say how the sequence behaves in that case, such as holding, skipping the device, or faulting.

### Sequence of Operation Design

#### Core Concepts

A sequence is built from three elements, the same elements used in SFC and GRAFCET:

- **Step (state):** a stable condition in which defined actions are active.
- **Transition:** a Boolean condition that, when true while the preceding step is active, causes the next step to become active.
- **Action:** what the controller does while a step is active (open valve, start motor, begin timer, set a setpoint).

```mermaid
flowchart TD
    S0["Step 0: Idle - all outputs off"] -->|"T1: Start command AND permissives OK"| S1["Step 1: Fill - open XV-201"]
    S1 -->|"T2: LT-201 at or above fill level"| S2["Step 2: Dose additive - run P-202"]
    S2 -->|"T3: Dose volume reached"| S3["Step 3: Mix - run M-203"]
    S3 -->|"T4: Mix timer elapsed"| S4["Step 4: Transfer - open XV-205, run P-204"]
    S4 -->|"T5: LT-201 at or below empty level plus run-on"| S0
    S1 -->|"Step timeout"| F["Faulted: outputs to safe state, alarm raised"]
    S2 -->|"Step timeout"| F
    S3 -->|"Interlock trip"| F
    S4 -->|"Step timeout"| F
    F -->|"Fault cleared AND operator reset"| S0
```

(svg_diagram) versions of the same idea are useful for printed specifications; the structure below shows the notation in SFC style.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 520" width="680" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Sequence Structure: Steps, Transitions, and Actions (svg_diagram)</title>
<rect x="0" y="0" width="680" height="520" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Sequence Structure: Steps, Transitions, Actions (svg_diagram)</text>

<rect x="36" y="46" width="168" height="54" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<rect x="41" y="51" width="158" height="44" fill="none" stroke="#1a3d7c" stroke-width="1" />
<text x="120" y="78" text-anchor="middle" fill="#111111">0 IDLE</text>
<line x1="204" y1="73" x2="260" y2="73" stroke="#333333" stroke-width="1.5" />
<rect x="260" y="53" width="390" height="40" fill="#fff8e1" stroke="#8a6d00" />
<text x="270" y="78" fill="#111111">All outputs off. Ready for start command.</text>

<line x1="120" y1="100" x2="120" y2="150" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="100" y1="125" x2="140" y2="125" stroke="#111111" stroke-width="3" />
<text x="152" y="129" fill="#111111">T1: Start AND permissives OK</text>

<rect x="36" y="150" width="168" height="54" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="120" y="182" text-anchor="middle" fill="#111111">1 FILL</text>
<line x1="204" y1="177" x2="260" y2="177" stroke="#333333" stroke-width="1.5" />
<rect x="260" y="157" width="390" height="40" fill="#fff8e1" stroke="#8a6d00" />
<text x="270" y="182" fill="#111111">Open XV-201. Timeout 18 min, then Fault.</text>

<line x1="120" y1="204" x2="120" y2="254" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="100" y1="229" x2="140" y2="229" stroke="#111111" stroke-width="3" />
<text x="152" y="233" fill="#111111">T2: LT-201 at or above fill level</text>

<rect x="36" y="254" width="168" height="54" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="120" y="286" text-anchor="middle" fill="#111111">2 DOSE + MIX</text>
<line x1="204" y1="281" x2="260" y2="281" stroke="#333333" stroke-width="1.5" />
<rect x="260" y="261" width="390" height="40" fill="#fff8e1" stroke="#8a6d00" />
<text x="270" y="286" fill="#111111">Run P-202 to dose volume, run M-203 for mix time.</text>

<line x1="120" y1="308" x2="120" y2="358" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="100" y1="333" x2="140" y2="333" stroke="#111111" stroke-width="3" />
<text x="152" y="337" fill="#111111">T3: Dose done AND mix timer elapsed</text>

<rect x="36" y="358" width="168" height="54" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="2" />
<text x="120" y="390" text-anchor="middle" fill="#111111">3 TRANSFER</text>
<line x1="204" y1="385" x2="260" y2="385" stroke="#333333" stroke-width="1.5" />
<rect x="260" y="365" width="390" height="40" fill="#fff8e1" stroke="#8a6d00" />
<text x="270" y="390" fill="#111111">Open XV-205, run P-204 until tank empty.</text>

<line x1="120" y1="412" x2="120" y2="470" stroke="#333333" stroke-width="1.5" />
<line x1="120" y1="470" x2="18" y2="470" stroke="#333333" stroke-width="1.5" />
<line x1="18" y1="470" x2="18" y2="73" stroke="#333333" stroke-width="1.5" />
<line x1="18" y1="73" x2="36" y2="73" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="100" y1="445" x2="140" y2="445" stroke="#111111" stroke-width="3" />
<text x="152" y="449" fill="#111111">T4: LT-201 at or below empty level + run-on</text>

<text x="340" y="505" text-anchor="middle" font-size="12" fill="`#444444`">Boxes = steps (double border = initial step). Heavy bars = transitions. Shaded boxes = actions.</text>

</svg>

#### Anatomy of a Step Description

For each step, the narrative should answer the same questions. A tabular format enforces consistency.

| Field | Content |
| --- | --- |
| **Step ID and name** | Unique number and descriptive name |
| **Entry conditions** | What must be true to enter (usually the preceding transition) |
| **Actions on entry** | One-time actions (reset a totalizer, start a step timer) |
| **Actions while active** | Continuous outputs and regulation (valve open, motor running, loop in Auto) |
| **Exit transition(s)** | The condition(s) that advance the sequence, including alternate branches |
| **Timeout** | Maximum permitted time and what happens when exceeded |
| **Actions on exit** | One-time cleanup actions (close valve, stop pump after run-on) |
| **Fault/abort behavior** | Output state if the step is interrupted |
| **Operator interaction** | Available commands (hold, skip, confirm) and displayed messages |

#### Transition Design

Good transitions are:

- **Based on confirmed states**, such as feedback and process measurements, rather than only on commanded outputs. A valve "commanded open" is not the same as "confirmed open."
- **Free of race conditions.** A transition should not depend on a signal that is cleared by the step's own action in the same scan.
- **Protected by debounce or confirmation delays** when the signal is noisy (e.g., a level switch in a turbulent tank).
- **Paired with a timeout** when the transition depends on a physical process that could stall.

**Setting step timeouts.** A timeout should exceed the expected duration with a margin that accommodates normal variation but still detects real faults. The expected duration can often be calculated from process data:

$$t_{expected} = \frac{V}{Q}$$



$$t_{timeout} = k \cdot t_{expected}$$

where $V$ is the volume (or other quantity) to be transferred, $Q$ is the flow rate, and $k$ is a margin factor. [Inference] A factor between 1.2 and 2.0 is common in practice, but the appropriate value depends on process variability and should be confirmed during commissioning.

Example: filling 1100 L at 100 L/min gives $t_{expected} = 11$ min. With $k = 1.5$, $t_{timeout} = 16.5$ min, which can be rounded to 18 min and made adjustable.

#### Types of Step Progression

| Pattern | Description | Example |
| --- | --- | --- |
| **Linear** | Steps execute one after another | Fill, mix, transfer |
| **Conditional branch (selection)** | One of several paths is chosen by a condition | Use recipe A or B dosing path |
| **Parallel (simultaneous) branch** | Several paths run at the same time and rejoin | Heat jacket while agitator runs |
| **Loop / repeat** | A step group repeats a number of times or until a condition | Three rinse cycles |
| **Wait / synchronization** | Step waits for an external event or unit | Wait for downstream tank ready |
| **Skip / bypass** | A step is skipped when not applicable | Skip additive when recipe quantity is zero |

### Permissives, Interlocks, and Trips

These terms are used differently across companies, so a narrative should define them explicitly.

| Term | Typical definition used in narratives |
| --- | --- |
| **Permissive** | A condition that must be true before an action is allowed to begin. It does not stop the action once started. |
| **Interlock** | A condition that prevents or stops an action to protect equipment, product, or people, and it remains in force while the action is running. |
| **Trip** | An interlock-driven stop that typically latches and needs a reset. |
| **Bypass / override** | A controlled, usually logged, disabling of an interlock for maintenance or testing. |

**Documenting interlocks.** Use a table rather than prose.

| ID | Device | Condition | Action | Class | Latching | Reset |
| --- | --- | --- | --- | --- | --- | --- |
| IL-203-01 | M-203 agitator | LT-201 below 20 % | Block start / stop if running | Equipment protection | No | Auto when level recovers above 25 % |
| IL-203-02 | M-203 agitator | Motor overload tripped | Stop and lock out | Equipment protection | Yes | Manual reset at HMI after overload relay reset |
| IL-201-01 | XV-201 inlet valve | LSHH-201 high-high active | Close | Overfill prevention | Yes | Manual reset after level drops below high level |
| IL-204-01 | P-204 transfer pump | XV-205 not confirmed open | Block start / stop if running | Dead-head protection | No | Auto |
| IL-204-02 | P-204 transfer pump | LSL-201 low level for 15 s | Stop | Dry-run protection | No | Auto when level recovers |

Each row should state whether the interlock is implemented **in software, in hardwired logic, or both**. Interlocks that protect people or the environment may require a separate safety classification, and the narrative should reference the risk assessment or safety requirements source and not invent integrity levels.

**Hysteresis and restart.** Where an interlock clears on a process value, define a deadband (e.g., trip at 20 %, clear at 25 %) to prevent chattering.

### Stop Types: Normal Stop, Hold, Abort, and Emergency Stop

Sequences should define distinct responses to different interruptions. Mixing them up is a common source of ambiguity.

| Event | Meaning | Typical behavior |
| --- | --- | --- |
| **Normal stop / complete** | Sequence ends as designed | Run-on and cleanup actions execute; return to Idle |
| **Stop (controlled)** | Operator ends the sequence early in an orderly way | Complete the current safe sub-action, then drive outputs to a defined stopped state |
| **Hold / pause** | Temporary suspension with the intent to resume | Outputs go to a defined hold state; sequence position and timers are retained as specified |
| **Abort** | Immediate termination due to a problem or operator request | Outputs go to the safe state; sequence position is lost; may need reset |
| **Fault / trip** | Detected abnormal condition | Outputs to the safe state; alarm; latching until reset |
| **Emergency stop** | Safety-rated hardware-level stop | Executed by the safety circuit per the applicable stop category; software only reports and responds |

For each, the narrative must specify **the output state of every device** (open, closed, running, stopped, last value, ramp to position) and **how to resume or restart**.

### Standard State Models

Where equipment or units follow a standard state model, the narrative can reference it and focus on what is specific to the equipment.

**ISA-88 phase states:** Idle, Running, Complete, Pausing, Paused, Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted.

**PackML machine states (commonly used):** Clearing, Stopped, Starting, Idle, Suspended, Execute, Stopping, Aborting, Aborted, Holding, Held, Unholding, Suspending, Unsuspending, Resetting, Completing, Complete.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start command
    Running --> Complete: Normal end conditions met
    Running --> Pausing: Pause command
    Pausing --> Paused: Outputs in pause state
    Paused --> Restarting: Resume command
    Restarting --> Running: Restart actions finished
    Running --> Holding: Hold command or recoverable fault
    Holding --> Held: Outputs in hold state
    Held --> Restarting: Resume command
    Running --> Stopping: Stop command
    Stopping --> Stopped: Outputs in stopped state
    Running --> Aborting: Abort command or critical fault
    Holding --> Aborting: Abort command
    Held --> Aborting: Abort command
    Aborting --> Aborted: Outputs in safe state
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

### Startup, Shutdown, and Abnormal Operation

A narrative that describes only the normal run condition is incomplete.

**Startup** should state initial checks (permissives, device availability, position checks), ordering of device starts, staggering (to limit inrush current), and ramp or warm-up conditions.

**Shutdown** should state the stop order (often the reverse of startup), run-on or purge times, and final valve positions.

**Abnormal situations** to address systematically for each device and sequence:

- Instrument failure: bad quality, out-of-range, or open-wire on analog inputs; stuck or contradictory discrete inputs.
- Device failure: fail to start, fail to stop, fail to open or close, unexpected feedback loss while running.
- Process deviation: high or low levels, pressure, temperature, flow, or timeouts.
- Utility loss: air, power, or communications.
- Operator actions: stop, abort, mode change, and setpoint change during a sequence.
- Interface faults: loss of communication with a supervisory system, handshake failure with an upstream or downstream unit.

A practical method is a **failure-mode walk-through**: for every input, output, and interface, ask "What if this is wrong, stuck, missing, or late?" and write down the controlled response.

### Power-Up, Power-Loss, and Restart

State clearly what happens after a controller restart or power restoration for each equipment item and each sequence:

- Return to Idle with outputs off (common and conservative).
- Resume from the previous step (requires retentive state and a safe-to-resume check).
- Require operator confirmation before restarting.

Also specify which data is retained through power loss (setpoints, recipe parameters, totalizers, run hours, active alarms) and which is reset. Restart behavior is frequently under-specified and is a recurring source of surprises during commissioning.

### Setpoints and Adjustable Parameters

Maintain a single table listing every adjustable value, so no setpoint is buried in prose and duplicated inconsistently.

| Parameter | Default | Range | Units | Access level | Description |
| --- | --- | --- | --- | --- | --- |
| Fill Level | 60 | 20 to 90 | % | Supervisor | Level at which filling ends |
| Fill Timeout | 18 | 5 to 60 | min | Engineer | Maximum fill time before fault |
| Dose Volume | 25 | 0 to 100 | L | Supervisor | Additive volume per batch |
| Mix Time | 10 | 1 to 60 | min | Supervisor | Agitator run duration |
| Empty Level | 5 | 0 to 20 | % | Engineer | Level at which transfer ends |
| Pump Run-On | 15 | 0 to 60 | s | Engineer | Run time after empty level reached |
| Valve Travel Timeout | 10 | 2 to 60 | s | Engineer | Time allowed for valve to reach commanded position |

For every parameter, define its default, range, units, and **who may change it**. Narratives should reference parameters by name, so changing a default means editing only the table.

### Alarms and Events in the Narrative

Where an abnormal condition raises an alarm, the narrative should name it and cross-reference the alarm table, which follows ISA-18.2 principles: each alarm needs a cause, a consequence, an operator response, and a priority.

| Alarm | Trigger | Delay | Priority | Action by controller | Operator response |
| --- | --- | --- | --- | --- | --- |
| FILL TIMEOUT | Step 1 exceeds Fill Timeout | 0 s | Medium | Close XV-201, go to Faulted | Check supply and valve, reset |
| XV-205 FAIL TO OPEN | No open feedback within travel timeout | 0 s | Medium | Stop P-204, go to Faulted | Inspect valve and actuator |
| TANK HIGH-HIGH | LSHH-201 active | 2 s | High | Close XV-201, lock out | Verify level, investigate cause |
| AGITATOR OVERLOAD | Overload relay tripped | 0 s | Medium | Stop M-203, lock out | Inspect motor, reset relay |

Distinguish alarms (require operator action) from **events/messages** (informational, e.g., "Batch complete").

### Operator Interaction

Describe what the operator can see and do at each stage:

- Commands available (Start, Stop, Hold, Resume, Abort, Reset, Skip step) and the conditions under which each is accepted.
- Required confirmations (e.g., "Abort shall require a confirmation dialog").
- Messages and prompts displayed (current step, remaining time, reason for hold).
- Manual overrides and the access level required.
- Information needed for troubleshooting, such as which permissive is blocking a start.

Displaying **why** something is not starting (first-out or blocked-by indication) greatly reduces troubleshooting time and is worth specifying in the narrative.

### Worked Example: Mixing Tank T-201

The following is an illustrative narrative excerpt for a simple batch mixing and transfer unit. It is an example of style and structure, not a complete or site-specific specification.

**Example**

```markdown
### 5.3 Mixing Tank T-201 Fill-Mix-Transfer Sequence

#### 5.3.1 Description
Tank T-201 (2000 L) receives water through XV-201 and a liquid additive
from P-202, blends them using agitator M-203, and transfers the batch to
downstream storage using P-204 through XV-205.

#### 5.3.2 Modes
T-201 shall support Remote Auto, Remote Manual, and Local modes.
The sequence described below shall execute only in Remote Auto.
Mode change from Remote Auto to any other mode while the sequence is
running shall cause the sequence to Hold (see 5.3.7).

#### 5.3.3 Start Permissives (Step 0 to Step 1)
CN-201  The Start command shall be accepted only when ALL of the following are true:
        a) T-201 is in Remote Auto.
        b) No latched trip or fault is active.
        c) LT-201 is at or below the Empty Level (default 5 %).
        d) XV-205 is confirmed closed.
        e) M-203 and P-204 overload relays are healthy.
        f) LT-201 signal quality is good.
CN-202  If any permissive is false, the Start command shall be rejected and
        the HMI shall display the first unsatisfied permissive.

#### 5.3.4 Sequence of Operation

Step 1 - FILL
CN-210  On entry, the controller shall open XV-201 and start the Fill Timer.
CN-211  The sequence shall advance to Step 2 when LT-201 is at or above
        the Fill Level (default 60 %, adjustable 20 to 90 %).
CN-212  On exit, the controller shall close XV-201.
CN-213  If the Fill Timer reaches the Fill Timeout (default 18 min), the
        controller shall close XV-201, raise alarm FILL TIMEOUT, and
        enter Faulted.

Step 2 - DOSE
CN-220  On entry, the controller shall reset totalizer FQ-202 and start P-202.
CN-221  The sequence shall advance to Step 3 when FQ-202 reaches the Dose
        Volume (default 25 L, adjustable 0 to 100 L). If Dose Volume
        is 0, Step 2 shall be skipped.
CN-222  On exit, the controller shall stop P-202.
CN-223  If FQ-202 shows no flow increase for 10 s (adjustable) while P-202 is
        confirmed running, the controller shall stop P-202, raise alarm
        DOSING NO FLOW, and enter Faulted.

Step 3 - MIX
CN-230  On entry, the controller shall start M-203 and the Mix Timer.
CN-231  The sequence shall advance to Step 4 when the Mix Timer reaches the
        Mix Time (default 10 min, adjustable 1 to 60 min).
CN-232  M-203 shall be interlocked off if LT-201 falls below 20 % (IL-203-01).
        If this occurs, the sequence shall enter Held.
CN-233  On exit, M-203 shall remain running until the transfer step starts.

Step 4 - TRANSFER
CN-240  On entry, the controller shall open XV-205. P-204 shall start only
        after XV-205 is confirmed open (travel timeout default 10 s).
CN-241  The controller shall stop M-203 when LT-201 falls below 20 %.
CN-242  When LT-201 is at or below the Empty Level for 5 s (debounce),
        P-204 shall continue for the Pump Run-On time (default 15 s),
        then stop, and XV-205 shall close.
CN-243  The sequence shall return to Step 0 (Idle) and post the event
        "Batch Complete" when XV-205 is confirmed closed.

#### 5.3.5 Faulted State
CN-250  On entering Faulted, all outputs of T-201 shall be set to their safe
        state: XV-201 closed, P-202 off, M-203 off, P-204 off, XV-205 closed.
CN-251  The sequence shall remain Faulted until the cause is cleared and the
        operator issues a Reset command. Reset shall return the sequence
        to Idle. A partially completed batch shall not resume automatically.

#### 5.3.6 Hold
CN-260  A Hold command shall be accepted in Steps 1 through 4.
CN-261  In Hold: XV-201 closed, P-202 off, M-203 as in the active step
        (retained if running), P-204 stopped, XV-205 closed. Step timers
        shall be paused.
CN-262  A Resume command shall return the sequence to the held step and
        re-evaluate its entry conditions.

#### 5.3.7 Power Restoration
CN-270  After power restoration or controller restart, the sequence shall
        return to Idle with all outputs off. Setpoints and recipe
        parameters shall be retained. An in-progress batch shall require
        operator evaluation before a new Start.
```

**Output (Representative Timing)**

A simplified timeline for a normal batch shows device activity per step. The values are illustrative.

```text
Time (min):   0         11    12      22                 22.5
Step:         |--FILL---|DOSE |--MIX--|---TRANSFER-------|IDLE
XV-201 :      ██████████▌.....................................
P-202  :      ..........▐█▌...................................
M-203  :      ..............██████████████████▌...............
XV-205 :      ......................................██████████▌
P-204  :      .......................................█████████▌
LT-201 :      5% -------> 60% (hold) 60% ------ 60% -> 5%
```

### Representation Techniques

Prose alone becomes hard to review for complex logic. Combine formats.

| Technique | Best for | Strengths | Limitations |
| --- | --- | --- | --- |
| **Numbered prose narrative** | Overall strategy, simple equipment | Easy to read and write | Ambiguity grows with complexity |
| **Step tables** | Sequences with well-defined steps | Consistent, testable, easy to map to SFC | Cumbersome for highly branching logic |
| **Flowcharts** | Decision logic and branching paths | Visual clarity | Can become unwieldy for large sequences |
| **State diagrams** | Equipment and unit states and modes | Show all states and transitions, good for completeness checking | Need legend and discipline for large systems |
| **SFC / GRAFCET** | Sequential logic, direct mapping to PLC code | Standardized, executable | Requires reader training |
| **Timing diagrams** | Time-critical coordination, handshakes | Show relative timing | Poor for conditions and branching |
| **Cause-and-effect matrix** | Shutdown, trip, and alarm-to-action mapping | Compact and easily checked for completeness | Limited to simple cause-effect relationships |
| **Interlock matrix** | Device-by-condition protections | Easy to review and test | Needs supporting text for context |

#### Cause-and-Effect Matrix Example

An X marks that the cause drives the effect.

| Cause \ Effect | Close XV-201 | Stop P-202 | Stop M-203 | Stop P-204 | Close XV-205 | Raise alarm |
| --- | --- | --- | --- | --- | --- | --- |
| LSHH-201 high-high | X |  |  |  |  | X |
| LT-201 below 20 % |  |  | X |  |  | X (low priority) |
| M-203 overload trip |  |  | X |  |  | X |
| P-204 overload trip |  |  |  | X |  | X |
| XV-205 fail to open |  |  |  | X |  | X |
| Operator abort | X | X | X | X | X | Event |

### Translating the Narrative into PLC Code

The narrative defines behavior, and the implementation may use SFC, Ladder, Function Block Diagram, or Structured Text with a state-machine pattern. Common practices:

- Use a **step variable** (integer or enumeration) and a **step timer** per sequence.
- Keep **sequence logic separate from device control logic.** The sequence requests an action ("open valve"); a reusable equipment module handles modes, interlocks, feedback, and alarms.
- Place requirement IDs in **comments** to preserve traceability.
- Use **named constants** for step numbers, not raw numbers.
- Provide a **common fault handler** that drives safe outputs.

The following vendor-neutral Structured Text excerpt illustrates the state-machine pattern for part of the example. Timer behavior, retentive memory, and scan-order effects vary by platform and configuration, so verify against the target controller's documentation.

```iecst
(* Step constants *)
VAR CONSTANT
    STEP_IDLE     : INT := 0;
    STEP_FILL     : INT := 10;
    STEP_DOSE     : INT := 20;
    STEP_MIX      : INT := 30;
    STEP_TRANSFER : INT := 40;
    STEP_FAULT    : INT := 99;
END_VAR

(* Step timer runs whenever a timed step is active *)
StepTimer(IN := (iStep = STEP_FILL) OR (iStep = STEP_MIX),
          PT := tStepPreset);

CASE iStep OF

    STEP_IDLE:
        xInletValveCmd := FALSE;
        xAgitatorCmd   := FALSE;
        xTransferPump  := FALSE;
        (* CN-201: start permissives *)
        IF xStartCmd AND xAutoMode AND NOT xTripActive
           AND (rLevel <= rEmptyLevel) AND xDischValveClosed
           AND xLevelQualityGood THEN
            tStepPreset := tFillTimeout;
            iStep := STEP_FILL;
        END_IF;

    STEP_FILL:
        xInletValveCmd := TRUE;                      (* CN-210 *)
        IF rLevel >= rFillLevel THEN                 (* CN-211 *)
            xInletValveCmd := FALSE;                 (* CN-212 *)
            iStep := STEP_DOSE;
        ELSIF StepTimer.Q THEN                       (* CN-213 *)
            xInletValveCmd := FALSE;
            xAlarmFillTimeout := TRUE;
            iStep := STEP_FAULT;
        END_IF;

    STEP_DOSE:
        (* dosing logic omitted for brevity *)
        ;

    STEP_FAULT:
        (* CN-250: safe state *)
        xInletValveCmd := FALSE;
        xDosePumpCmd   := FALSE;
        xAgitatorCmd   := FALSE;
        xTransferPump  := FALSE;
        xDischValveCmd := FALSE;
        (* CN-251: operator reset required *)
        IF xResetCmd AND NOT xTripActive THEN
            xAlarmFillTimeout := FALSE;
            iStep := STEP_IDLE;
        END_IF;

END_CASE;
```

[Inference] Many teams prefer a dedicated equipment-module library with standard interfaces (command, mode, status, faults) and a thin sequence layer that only requests actions. This can improve consistency and reuse, but the best structure depends on the project's size and the organization's standards.

### Verification: Deriving Test Cases

Each narrative statement should be traceable to at least one test. A good narrative makes tests almost mechanical to write.

| Requirement | Test Setup | Action | Expected Result |
| --- | --- | --- | --- |
| CN-201 | T-201 Auto, level 3 %, XV-205 closed, no faults | Issue Start | Sequence enters Step 1, XV-201 opens |
| CN-201 (negative) | Same, but XV-205 reported open | Issue Start | Start rejected, HMI shows "XV-205 not closed" |
| CN-211 | Step 1 active | Raise simulated LT-201 to 60 % | XV-201 closes, Step 2 begins |
| CN-213 | Step 1 active, simulated LT-201 fixed at 30 % | Wait for Fill Timeout | XV-201 closes, FILL TIMEOUT alarm, Faulted state |
| CN-250 / 251 | Faulted state | Clear cause, issue Reset | All outputs remain off, sequence returns to Idle |
| CN-270 | Sequence in Step 3 | Cycle controller power | Outputs off, Idle, setpoints retained |

Test categories to derive from a narrative:

- **Normal path:** one full successful cycle.
- **Each permissive** individually false.
- **Each interlock and trip**, plus its reset behavior.
- **Each timeout** and each device failure.
- **Hold, Resume, Abort, and mode change** at each step.
- **Power loss and restart** at several steps.
- **Boundary values** for setpoints (minimum, maximum, out of range).
- **Instrument faults** (bad quality, out-of-range, stuck).

Simulation or I/O forcing at FAT allows many of these to be tested safely before equipment is connected, though behavior on real equipment must still be verified at site acceptance.

### Development, Review, and Change Control

```mermaid
flowchart TD
    A["Gather inputs: P&IDs, URS, datasheets, risk assessment, operator interviews"] --> B["Define modes, states, and equipment list"]
    B --> C["Draft narrative per equipment and unit using template"]
    C --> D["Failure-mode walk-through for every input, output, interface"]
    D --> E["Internal technical review"]
    E --> F{"Comments resolved?"}
    F -- "No" --> C
    F -- "Yes" --> G["Stakeholder review: process, operations, maintenance, safety"]
    G --> H{"Approved?"}
    H -- "No" --> C
    H -- "Yes" --> I["Baseline and issue for programming and test planning"]
    I --> J["Change request process during build and commissioning"]
    J --> K["Update to as-built revision"]
```

Recommended practices:

1. **Collect inputs** before writing: P&IDs, equipment datasheets, process descriptions, vendor documents, and any existing operating procedures.
2. **Interview operators and maintenance staff.** They often know abnormal situations that design documents omit.
3. **Write reusable typicals** (e.g., "standard two-state valve," "standard motor") once and reference them per instance. This keeps the document shorter and more consistent.
4. **Review with the people who will implement, test, and operate the system.**
5. **Baseline the approved document** and process later changes through formal change requests with impact assessment on code, tests, schedule, and cost.
6. **Update to as-built.** Changes made during commissioning (adjusted timers, added interlocks) should be recorded so the narrative matches the delivered system.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vague language ("normal," "adequate," "quickly") | Disputes at test time | Use numbers, units, and defined terms |
| Only the normal path described | Surprises during faults and restarts | Mandatory failure-mode walk-through and dedicated sections for faults and restart |
| Commanded state treated as actual state | Sequence advances while equipment has not moved | Base transitions on feedback and add travel timeouts |
| No timeouts | Sequence stalls silently | Timeout for every step waiting on a physical event |
| Undefined hold/abort/stop behavior | Inconsistent outputs and operator confusion | Define each interruption type and the output state of every device |
| Duplicate setpoints in prose | Inconsistent values between sections | Single parameter table, referenced by name |
| Narrative written after programming | Document describes code, not requirements | Approve narrative before programming, or manage changes formally |
| Mixing implementation detail into behavior | Over-constrained design, hard for non-programmers to review | Keep implementation in the software design document |
| Inconsistent terminology | Misinterpretation | Glossary and consistent use of defined terms |
| No operator view | Systems that cannot be diagnosed | Specify messages, blocked-by indications, and commands |
| No traceability | Untested statements and orphan code | Number every requirement and maintain a traceability matrix |
| Conflict between software and hardwired interlocks | Unpredictable behavior | Document each interlock's implementation location and review them together |

### Narrative Template (Reusable Skeleton)

```markdown
## [Equipment / Unit Tag] - [Name]

### Description
[Purpose in one to three sentences]

### Devices and Instruments
| Tag | Description | Type | Fail-safe state |
|---|---|---|---|

### Modes and Authority
[Modes, selection method, access level, mode-change behavior]

### Permissives, Interlocks, and Trips
| ID | Device | Condition | Action | Class | Latching | Reset |
|---|---|---|---|---|---|---|

### Sequence of Operation
#### Step [n] - [Name]
- Entry:
- Actions:
- Transition:
- Timeout and fault response:
- Exit actions:

### Hold / Stop / Abort Behavior
[Output state for each device]

### Abnormal Situations
[Instrument, device, utility, interface, operator-related]

### Power-Up and Restart
[Behavior and retained data]

### Parameters
| Parameter | Default | Range | Units | Access | Description |
|---|---|---|---|---|---|

### Alarms and Events
| Alarm | Trigger | Delay | Priority | Controller action | Operator response |
|---|---|---|---|---|---|

### Operator Interface
[Commands, confirmations, displayed messages]

### Interfaces
[External systems, data, handshakes, communication-loss behavior]
```

### Quality Checklist

- [ ] Every requirement statement has a unique ID and uses "shall" consistently.
- [ ] Each statement is testable with an objective pass/fail criterion.
- [ ] All modes are defined, with selection method and mode-change behavior.
- [ ] Every start condition is listed as a permissive, and each is individually testable.
- [ ] Every interlock states its device, condition, action, latching behavior, and reset method.
- [ ] Every step has entry actions, exit conditions, a timeout, and a fault response.
- [ ] Transitions rely on confirmed feedback or process values, not only on commands.
- [ ] Hold, stop, abort, fault, and emergency stop behaviors are distinct and defined for all devices.
- [ ] Every analog input and interface has a bad-quality or loss-of-signal response.
- [ ] Power-loss and restart behavior is specified, including retained data.
- [ ] All setpoints appear in a parameter table with defaults, ranges, units, and access levels.
- [ ] Alarms specify trigger, delay, priority, and operator action.
- [ ] Operator commands, confirmations, and displayed messages are specified.
- [ ] Safety-related actions reference the risk assessment or safety requirements and are not redefined in the narrative.
- [ ] Terminology is consistent and defined in a glossary.
- [ ] Review has been completed by process, operations, maintenance, programming, and test personnel.
- [ ] Revision history and approvals are recorded.

**Conclusion**

Control narratives and sequences of operation define how a controlled system behaves in terms precise enough to program, test, and operate. Their quality depends on structure (consistent templates and step descriptions), precision (quantified, testable "shall" statements), and completeness (modes, interlocks, timeouts, hold and abort behavior, faults, and restart). Combining prose with step tables, state diagrams, interlock and cause-and-effect matrices, and SFC or GRAFCET notation keeps complex logic reviewable. When the narrative is approved before programming, traced to tests, and kept current through change control, it reduces rework, accelerates commissioning, and gives operators and maintenance personnel a reliable reference for the life of the plant.

**Related Topics**

- Functional Design Specification structure and requirement traceability
- Cause-and-effect matrices and interlock matrix design
- Sequential Function Chart (SFC) and GRAFCET programming
- State-machine design patterns in Structured Text and Ladder Logic
- ISA-88 batch modeling, phases, and recipe management
- PackML state model and machine modes
- Equipment module and control module library design
- Alarm philosophy and rationalization (ISA-18.2)
- HMI design for sequences and operator guidance (ISA-101)
- Functional safety requirements and Safety Requirements Specification
- Factory and Site Acceptance Test procedure development from narratives
- HVAC sequences of operation and ASHRAE Guideline 36
- Change management and as-built documentation