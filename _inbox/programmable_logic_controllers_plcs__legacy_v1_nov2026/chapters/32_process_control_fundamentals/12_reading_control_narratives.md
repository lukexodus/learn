## Reading Control Narratives


### Overview

A **control narrative** (also called a *functional description*, *control philosophy*, *sequence of operations*, or *functional design specification*) is a written document that describes how a process or machine is intended to operate and how the control system is intended to behave. It is the bridge between process design (P&IDs, equipment lists, process descriptions) and control implementation (PLC logic, HMI screens, alarms, interlocks).

A narrative states *what* the control system must do, in plain language, for every normal, abnormal, and emergency condition. It does not normally state *how* the PLC code is structured, although some narratives include implementation constraints. Programmers use it to write logic, testers use it to build test scripts, operators use it to understand expected behavior, and maintenance staff use it to troubleshoot.

Reading a narrative well is a skill. The reader must translate prose into precise control objects (tags, modes, states, setpoints, permissives, interlocks, alarms), find gaps and ambiguities, and cross-check the text against other project documents.

**Key Points**

- A control narrative is a *requirements* document. The PLC program is an *implementation* of it.
- Narratives are organized around **equipment**, **loops**, **sequences**, **modes**, and **abnormal conditions**.
- Words such as *shall*, *should*, *may*, *when*, *if*, *until*, and *after* carry specific logical meaning and must be read precisely.
- Every statement should be traceable to a tag, a P&ID item, an I/O point, or a logic element.
- Ambiguity, missing failure behavior, and missing setpoints are the most common narrative defects. Resolve them through a written query, not by assumption.
- Narratives differ in format and rigor between companies and projects. The conventions in this document are typical, not universal.

---

### Position in the Documentation Set

```mermaid
flowchart TD
    PROC["Process Description and PFD"] --> PID["P&ID"]
    PID --> NARR["Control Narrative"]
    HAZ["Hazard Review and Safety Requirements"] --> NARR
    NARR --> CE["Cause and Effect Matrix"]
    NARR --> IO["I/O List and Instrument Index"]
    NARR --> LOGIC["PLC Logic and Sequences"]
    NARR --> HMI["HMI Screens and Alarm List"]
    NARR --> TEST["FAT and SAT Test Procedures"]
    LOGIC --> TEST
    HMI --> TEST
```

| Related document | How it relates to the narrative |
| --- | --- |
| P&ID | Provides tags, equipment, lines, and instrument functions the narrative refers to |
| Instrument index and I/O list | Provide signal types, ranges, and PLC addresses for each tag the narrative mentions |
| Cause and effect matrix | Tabulates interlock and trip logic. The narrative explains the intent in words. |
| Alarm list or alarm philosophy | Supplies setpoints, priorities, and operator actions |
| Equipment datasheets | Provide ranges, limits, and failure positions |
| Process hazard analysis outputs | Identify required safeguards and trips |
| HMI specification | Defines how the operator sees and acts on what the narrative describes |
| Test procedures (FAT and SAT) | Are derived from narrative statements, one test per requirement |

---

### Typical Narrative Structure

Most narratives follow a pattern similar to the one below. Section names and order vary.

| Section | Contents |
| --- | --- |
| 1. Purpose and scope | What system the document covers and what it excludes |
| 2. Definitions and abbreviations | Terms, tag formats, acronyms |
| 3. Referenced documents | P&IDs, datasheets, standards, with revision numbers |
| 4. System overview | Equipment list and a short process description |
| 5. Operating modes | Manual, automatic, maintenance, local, remote, and similar modes |
| 6. Equipment control | Per-equipment behavior: motors, valves, pumps, heaters |
| 7. Loop control | Each PID or other control loop, with setpoint, range, and action |
| 8. Sequences | Step-by-step logic for startup, shutdown, batch, and cleaning |
| 9. Interlocks and permissives | Conditions that allow or force actions |
| 10. Alarms and trips | Alarm conditions, setpoints, priorities, and responses |
| 11. Failure and recovery behavior | Behavior on power loss, signal loss, communication loss, and restart |
| 12. Operator interface requirements | What can be commanded, displayed, and trended |
| 13. Appendices | Tag tables, setpoint tables, state tables, I/O summaries |

**Key Points**

- Read the **definitions** and **referenced documents** sections first. They fix the vocabulary and the revisions the narrative depends on.
- The **overview** gives context, but the **requirements** are in the equipment, loop, sequence, and interlock sections.
- Appendix tables often contain the *actual numeric values*, while the body text contains the *intent*. Both must agree.

---

### Reading Strategy

A systematic approach reduces the chance of missing requirements.

| Pass | Goal | Activity |
| --- | --- | --- |
| 1. Orientation | Understand the system | Read the scope, overview, and mode descriptions, and walk through the P&ID alongside |
| 2. Inventory | List every controlled object | Extract tags for equipment, loops, valves, and instruments, and compare against the P&ID and instrument index |
| 3. Requirement extraction | Convert prose to discrete requirements | Number each "shall" statement and classify it (control, interlock, alarm, sequence, mode, interface) |
| 4. Logic modeling | Build precise logic | Draw state diagrams, truth tables, or flowcharts for each sequence and interlock |
| 5. Gap and conflict analysis | Find missing, vague, or contradictory items | Compare against P&IDs, datasheets, I/O list, and cause and effect matrix, and record queries |
| 6. Traceability | Link requirements to implementation and tests | Maintain a matrix of requirement, tag, logic block, and test case |

```mermaid
flowchart LR
    A["Read narrative with P&ID open"] --> B["Extract tags and equipment"]
    B --> C["Number requirements"]
    C --> D["Model logic: states, interlocks, loops"]
    D --> E["Identify gaps and conflicts"]
    E --> F{"Resolved?"}
    F -- "No" --> G["Issue written query and wait for answer"]
    G --> E
    F -- "Yes" --> H["Build traceability matrix"]
    H --> I["Implement PLC logic and write tests"]
```

---

### Interpreting the Language

Control narratives use natural language, so the reader must convert words to logical operators and timing behavior.

#### Requirement Strength

| Word | Typical meaning |
| --- | --- |
| **shall** | Mandatory requirement |
| **should** | Recommended, but may be waived with justification |
| **may** | Optional or permitted behavior |
| **will** | Often a statement of fact or future behavior, so confirm whether it is a requirement |
| **must not** or **shall not** | Prohibition (usually an interlock) |

Conventions differ between organizations. Check the definitions section for the project's own usage.

#### Logical and Timing Words

| Phrase | Logical interpretation |
| --- | --- |
| "when X" | Condition X is true. Clarify whether the action occurs on the *rising edge* (event) or continuously *while* X is true. |
| "if X" | Conditional on X, usually evaluated at the time of the action |
| "until X" | The action continues and stops when X becomes true |
| "while X" | The action is active only as long as X is true |
| "after X" | A sequencing relationship. Check whether it means *immediately after* or *after a delay*. |
| "X and Y" | Both required (AND), but check for ambiguity with lists |
| "X or Y" | Either is sufficient (OR), but check whether it is an exclusive choice |
| "unless X" | The action occurs when X is false |
| "for N seconds" | Requires a timer. Clarify whether the condition must stay true for the whole time (on-delay) or the action lasts that long (pulse). |
| "latched" or "remains until reset" | Requires a seal-in with a defined reset condition |
| "automatically" | No operator action required |
| "manually" | Requires an operator command |

#### Ambiguity Example

Narrative sentence: *"The pump shall stop when the tank level is low and the discharge valve is closed or the inlet pressure is low."*

This can be parsed two ways:

$$\text{Stop} = (L \wedge V) \vee P \qquad \text{or} \qquad \text{Stop} = L \wedge (V \vee P)$$

where $L$ is low tank level, $V$ is discharge valve closed, and $P$ is low inlet pressure. The two readings give different behavior when $L$ is false and $P$ is true. The reader must not guess. A written query should ask which reading is intended, and the answer should be added to the narrative.

| $L$ | $V$ | $P$ | Reading 1: $(L \wedge V) \vee P$ | Reading 2: $L \wedge (V \vee P)$ |
| --- | --- | --- | --- | --- |
| 0 | 0 | 1 | 1 (stop) | 0 (run) |
| 1 | 0 | 0 | 0 (run) | 0 (run) |
| 1 | 1 | 0 | 1 (stop) | 1 (stop) |
| 1 | 0 | 1 | 1 (stop) | 1 (stop) |
| 0 | 1 | 0 | 0 (run) | 0 (run) |

The rows with $L = 0$, $P = 1$ show the difference: reading 1 stops the pump on low inlet pressure alone, reading 2 does not.

---

### Core Elements to Extract

#### Operating Modes

A mode defines who or what has command authority. Typical modes:

| Mode | Meaning |
| --- | --- |
| Local | Control at the field device or local panel, with PLC commands typically blocked (except safety functions) |
| Remote or PLC | The PLC has control |
| Manual | The operator commands the device directly through the HMI |
| Automatic | The PLC sequence or loop determines the device behavior |
| Maintenance or bypass | Selected interlocks may be bypassed under controlled conditions |
| Simulation | Inputs are simulated for testing |

Questions to ask while reading:

- Which interlocks remain active in each mode? (Safety interlocks usually must remain active in all modes.)
- What happens during a mode transition? Is the transfer bumpless?
- Who can change the mode (operator, supervisor, engineer), and is a permission level needed?

#### Permissives, Interlocks, and Trips

| Term | Meaning | Typical behavior |
| --- | --- | --- |
| **Permissive** | A condition that must be true to *allow* an action to start | Blocks a start command if false |
| **Interlock** | A condition that *prevents or forces* an action to protect equipment or process | May stop or block running equipment |
| **Trip** | An automatic shutdown action caused by an abnormal condition | Usually latched and requires reset |
| **Run feedback** | Confirmation that equipment is actually running | Used to detect failure to start |
| **Reset** | The action that clears a latched trip, after the cause has cleared | Often requires an operator action |

Terminology differs between companies, so check the narrative's definitions.

#### Setpoints, Ranges, and Units

For each numeric value, record the tag, value, units, source, and whether it is adjustable at runtime (and by whom).

| Item | Questions |
| --- | --- |
| Alarm limits | Are they fixed or operator-adjustable? What are the deadbands and delays? |
| Control setpoints | Initial value, allowed range, rate limits |
| Timers | Duration, start condition, expiry action |
| Ranges and engineering units | Do they match the instrument index and datasheet? |

#### Failure and Recovery Behavior

For every device and signal, find what the narrative says about:

- **Signal failure:** bad quality, out-of-range, wire break
- **Device failure:** failure to start, failure to stop, failure to reach position
- **Power loss and restart:** does equipment restart automatically, or wait for operator action?
- **Communication loss:** between PLCs, to the HMI, to remote I/O, to a VFD
- **Fail-safe state:** valve failure position, output state on controller stop

If these are missing, the narrative is incomplete.

---

### Worked Example: Reading a Tank Fill Narrative

The following excerpt is illustrative.

> **4.2 Feed Tank T-101 Level Control**
>
> 4.2.1 Level transmitter LT-101 (0–3 m) shall measure the level in T-101.
>
> 4.2.2 In AUTO mode, inlet valve LV-101 shall open when the level falls below 1.0 m and close when the level reaches 2.5 m.
>
> 4.2.3 LV-101 shall close and remain closed if the high-high level switch LSHH-101 is active. The condition shall be latched and require operator reset after the level falls below 2.8 m.
>
> 4.2.4 Feed pump P-101 shall start when the level is above 1.2 m and the operator presses START in AUTO mode.
>
> 4.2.5 P-101 shall stop if the level falls below 0.8 m for 5 seconds, or if the pump fails to confirm running within 10 seconds of a start command.
>
> 4.2.6 A low level alarm (LAL-101) shall be raised at 1.0 m. A low-low level alarm (LALL-101) shall be raised at 0.8 m.

#### Step 1: Extract the Inventory

| Tag | Type | Role |
| --- | --- | --- |
| LT-101 | Level transmitter, 0–3 m | PV for level logic and alarms |
| LV-101 | Inlet valve (on/off behavior in this narrative) | Fills the tank |
| LSHH-101 | High-high level switch | Independent overfill protection |
| P-101 | Feed pump | Discharge from the tank |
| LAL-101, LALL-101 | Level alarms | Operator notification |

#### Step 2: Number the Requirements and Classify Them

| ID | Statement (short form) | Class |
| --- | --- | --- |
| R1 | LT-101 range 0–3 m | Interface |
| R2 | LV-101 opens below 1.0 m, closes at 2.5 m (AUTO) | Control (on/off with hysteresis) |
| R3 | LSHH-101 closes LV-101, latched, reset below 2.8 m with operator action | Interlock and trip |
| R4 | P-101 start permissive: level above 1.2 m, operator START, AUTO | Permissive |
| R5a | P-101 stops if level below 0.8 m for 5 s | Interlock with on-delay |
| R5b | P-101 stops if no run feedback within 10 s of start | Failure detection |
| R6 | LAL at 1.0 m, LALL at 0.8 m | Alarm |

#### Step 3: Build the Logic

For R2, a hysteresis (band) controller:

$$\text{Open LV-101 if } L < 1.0, \qquad \text{Close if } L \ge 2.5, \qquad \text{otherwise hold the previous state}$$

Structured Text for the narrative's requirements:

**Example**

```st
// Feed tank T-101 logic derived from narrative section 4.2
// Level_m: LT-101 scaled value (m); AutoMode, StartCmd, ResetCmd from HMI
// LSHH_Active: TRUE when high-high switch is in alarm state (fail-safe: wired NC, TRUE on open)
VAR
    Level_m       : REAL;
    AutoMode      : BOOL;
    StartCmd      : BOOL;   // Operator START pulse
    ResetCmd      : BOOL;   // Operator RESET pulse
    LSHH_Active   : BOOL;
    LV101_Open    : BOOL;   // Output command
    P101_Run      : BOOL;   // Output command
    P101_RunFb    : BOOL;   // Run feedback
    HHTrip        : BOOL;   // Latched trip
    LowLowTmr     : TON;
    NoFbTmr       : TON;
    P101_Fail     : BOOL;
    LAL_101, LALL_101 : BOOL;
    LV_Req        : BOOL;   // Hysteresis memory
END_VAR

// R3: latched high-high trip, reset only after level < 2.8 m and operator reset
IF LSHH_Active THEN
    HHTrip := TRUE;
ELSIF HHTrip AND ResetCmd AND (Level_m < 2.8) AND NOT LSHH_Active THEN
    HHTrip := FALSE;
END_IF;

// R2: hysteresis fill control in AUTO
IF Level_m < 1.0 THEN
    LV_Req := TRUE;
ELSIF Level_m >= 2.5 THEN
    LV_Req := FALSE;
END_IF;
LV101_Open := AutoMode AND LV_Req AND NOT HHTrip;

// R5a: low level stop with 5 s on-delay
LowLowTmr(IN := Level_m < 0.8, PT := T#5s);

// R5b: failure to confirm running within 10 s of start command
NoFbTmr(IN := P101_Run AND NOT P101_RunFb, PT := T#10s);
P101_Fail := NoFbTmr.Q;

// R4 and R5: pump start (permissive) and stop (interlocks), seal-in
IF StartCmd AND AutoMode AND (Level_m > 1.2) AND NOT P101_Fail AND NOT LowLowTmr.Q THEN
    P101_Run := TRUE;
END_IF;
IF LowLowTmr.Q OR P101_Fail OR NOT AutoMode THEN
    P101_Run := FALSE;
END_IF;

// R6: alarms (deadband and delay omitted because the narrative does not specify them)
LAL_101  := Level_m < 1.0;
LALL_101 := Level_m < 0.8;
```

#### Step 4: Identify Gaps and Queries

Reading the excerpt critically yields questions that must be resolved before coding.

| # | Observation | Query |
| --- | --- | --- |
| Q1 | R2 says LV-101 "opens below 1.0 m." LV-101 is described as on/off, but the P&ID may show a modulating valve. | Is LV-101 on/off or modulating? Is a PID loop intended? |
| Q2 | R3 does not state whether LV-101 can be opened manually while the trip is active. | Does the trip override MANUAL mode? |
| Q3 | R4 requires AUTO mode for the pump start, but R5 does not say what happens to the pump when the mode changes to MANUAL while running. | Should the pump continue running on a switch to MANUAL? (The code above stops it.) |
| Q4 | The low-low alarm (0.8 m) and the pump stop (0.8 m for 5 s) share a setpoint. | Is this intended? Are alarm deadbands needed to avoid chatter? |
| Q5 | No behavior is described for LT-101 signal failure (for example, below 3.6 mA). | Should the pump stop and the fill valve close on bad PV quality? |
| Q6 | The narrative does not describe restart after power loss. | Should P-101 restart automatically, or wait for operator START? |
| Q7 | Reset requires level below 2.8 m, but the fill closes at 2.5 m, so the reset zone is reachable. The narrative does not state whether the reset also needs LSHH-101 to clear physically. | Confirm that LSHH-101 must be inactive for reset (assumed above). |
| Q8 | LSHH-101 contact type and fail-safe sense are not stated. | NC wiring, opens on high-high (fail-safe)? Confirm against the loop diagram. |

The code above contains *assumptions* for Q3, Q7, and Q8. Each should be recorded in a query log and confirmed in writing. Behavior in the final system depends on the answers.

#### Step 5: Traceability and Test Cases

| Requirement | PLC element | Test |
| --- | --- | --- |
| R2 | `LV_Req`, `LV101_Open` | Ramp the simulated level down through 1.0 m and verify LV-101 opens. Ramp up through 2.5 m and verify it closes. Verify it holds the state between the limits. |
| R3 | `HHTrip` | Activate LSHH-101, verify the valve closes and the trip latches. Clear the switch, set the level at 2.9 m, press RESET, and verify the trip stays. Set the level at 2.7 m, press RESET, and verify it clears. |
| R4 | `P101_Run` start branch | Attempt START at 1.1 m (expect no start) and at 1.3 m (expect start). Attempt START in MANUAL (expect no start). |
| R5a | `LowLowTmr` | Hold the level at 0.7 m for 4 s (still running) and then 5 s (stops). |
| R5b | `NoFbTmr` | Start the pump without simulating run feedback. Verify the failure and stop at 10 s. |
| R6 | `LAL_101`, `LALL_101` | Sweep the level and verify alarm activation at 1.0 m and 0.8 m. |

**Output (illustrative simulation of the level sweep)**

| Level (m) | LV101_Open | LAL_101 | LALL_101 |
| --- | --- | --- | --- |
| 2.0 (falling, previously above 2.5) | FALSE | FALSE | FALSE |
| 1.05 | FALSE | FALSE | FALSE |
| 0.95 | TRUE | TRUE | FALSE |
| 0.75 | TRUE | TRUE | TRUE |
| 1.5 (rising) | TRUE (hold) | FALSE | FALSE |
| 2.5 | FALSE | FALSE | FALSE |

The valve stays open between 1.0 and 2.5 m on the way up because of the hysteresis memory. This matches the narrative if "open when below 1.0 and close at 2.5" is read as a band controller.

---

### Reading Loop Descriptions

Loop sections should provide enough information to configure a PID block. Check for each loop:

| Item | Example text | What to verify |
| --- | --- | --- |
| PV tag and range | "FT-102, 0–500 m³/h" | Matches instrument index and datasheet, including whether square-root extraction occurs in the transmitter or PLC |
| CV tag and action | "FV-102, air-to-open, fails closed" | Matches datasheet, so controller action can be derived |
| Setpoint source | "Operator, remote from batch system, or cascade from LIC-101" | Which sources are allowed, how switching occurs |
| Mode behavior | "Controller tracks in manual" | Bumpless transfer requirements |
| Limits | "Output limited 5–95%" | Output clamps and rate limits |
| Tuning | "Initial values: gain 0.5, integral 10 s" | Whether they are final or only starting values, and which PID form applies |
| Alarms | "Deviation alarm at ±5% for 30 s" | Setpoints, delays, and priorities |
| Failure | "On bad PV, controller switches to manual and holds the last output" | PV fail handling is explicit |

Controller action can be derived from the narrative and the valve data. For a heating loop with an air-to-open steam valve, opening the valve raises temperature, so the controller is *reverse acting*. Vendors name the settings differently, so confirm the setting by testing in manual mode.

---

### Reading Sequence Descriptions

Sequences are best converted to a **state table** or **state diagram**. Look for:

- **Steps:** each a distinct state with entry actions
- **Transitions:** conditions to move to the next step
- **Timeouts:** what happens when a step does not complete
- **Abort and hold paths:** how the sequence is stopped or paused
- **Restart behavior:** where the sequence resumes after a stop

**Example**: A narrative says "To start the pump skid: open the suction valve, wait for confirmation, start the pump, wait 10 seconds, open the discharge valve slowly." This converts to:

| Step | Entry action | Transition condition | Timeout action |
| --- | --- | --- | --- |
| 0 Idle | All outputs off | START command and permissives met | None |
| 1 Open suction | Command suction valve open | Suction valve open limit switch | Alarm and abort after the configured time (not stated, so query) |
| 2 Start pump | Command pump run | Run feedback received | Alarm and abort after 10 s (query if not stated) |
| 3 Stabilize | None | Timer of 10 s | N/A |
| 4 Open discharge | Ramp discharge valve (rate not stated, so query) | Valve at target position | Alarm (query) |
| 5 Running | Normal control | STOP command or trip | N/A |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> OpenSuction: START and permissives OK
    OpenSuction --> StartPump: Suction open confirmed
    OpenSuction --> Aborted: Timeout
    StartPump --> Stabilize: Run feedback OK
    StartPump --> Aborted: No run feedback
    Stabilize --> OpenDischarge: 10 s elapsed
    OpenDischarge --> Running: Discharge at target
    OpenDischarge --> Aborted: Timeout
    Running --> Stopping: STOP or trip
    Aborted --> Idle: Reset
    Stopping --> Idle: All outputs off
```

Every state needs a defined path out. A step with no timeout or abort path is a gap.

---

### Reading Alarm and Trip Descriptions

| Item | Questions |
| --- | --- |
| Alarm setpoint | Value, units, direction (high or low), and source tag |
| Deadband | Value needed to clear the alarm without chatter |
| On-delay | Time the condition must persist before the alarm is raised |
| Priority | Operator response urgency (the alarm philosophy defines the levels) |
| Latching | Does the alarm need an acknowledge, and does a trip need a reset? |
| Action | What the system does automatically, if anything, such as stopping equipment |
| Operator response | What the operator is expected to do |
| Suppression | Conditions under which the alarm is suppressed, such as during startup or when equipment is off |

A narrative that lists alarms without setpoints, priorities, or actions must be supplemented from the alarm list or through queries.

**Key Points**

- Distinguish **alarms** (operator notification) from **interlocks and trips** (automatic action).
- Protection functions that are safety-critical are usually specified elsewhere (a safety requirement specification) and are implemented in a dedicated safety system or independent device. A basic process control narrative should not be assumed to define a safety function. Confirm the project's separation of basic control and safety functions.

---

### Cross-Checking Against Other Documents

| Check | Compare with | Typical finding |
| --- | --- | --- |
| Every tag in the narrative exists | P&ID, instrument index | Misspelled, renumbered, or deleted tags |
| Ranges and units match | Datasheets, instrument index | Different ranges between text and datasheet |
| Failure positions match | Valve datasheets, loop diagrams | Narrative says fail open while datasheet says fail closed |
| Signal types support the logic | I/O list | Discrete logic described for an analog-only point, or the reverse |
| Interlock logic matches | Cause and effect matrix | A trip appears in one document but not in the other |
| Setpoints match | Alarm list, setpoint tables | Different values in text and tables |
| Equipment exists | Equipment list | Narrative describes a spare or future piece of equipment with no tag |
| Sequence timing is achievable | Process data, datasheets | A 2-second valve stroke assumed where the actuator needs 15 seconds |

When two documents conflict, do not choose one silently. Raise a query, document the resolution, and update the controlling document.

---

### Defect Patterns in Narratives

| Defect | Example | Why it matters |
| --- | --- | --- |
| **Ambiguous logic** | "Stop when low level and valve closed or low pressure" | Multiple readings produce different behavior |
| **Missing setpoint** | "Alarm on high temperature" | The programmer must guess the value |
| **Missing failure behavior** | No description for sensor failure | Unsafe or undefined behavior |
| **Missing initial state** | No description of outputs at power-up | Unexpected actuation after restart |
| **Missing reset logic** | "The trip shall latch" with no reset condition | Equipment cannot be restarted or restarts unsafely |
| **Conflicting statements** | Section 5 says auto-restart, section 9 says manual restart | Implementation inconsistent with intent |
| **Unquantified words** | "slowly," "quickly," "approximately," "normal level" | Cannot be coded or tested |
| **Hidden assumptions** | "The pump shall start when the tank is full" (what is "full"?) | Different people interpret differently |
| **Orphan requirement** | Statement with no tag or no test | Cannot be traced or verified |
| **Overlap with safety functions** | Basic control narrative defines a trip needed for hazard protection | Safety requirements need separate specification and validation |
| **Implementation detail mixed with intent** | Narrative dictates memory addresses or specific function blocks | Constrains the programmer unnecessarily, and may become outdated |

---

### Practical Annotation Techniques

- **Highlight by category:** use different colors or tags for tags, setpoints, timers, interlocks, alarms, and modes.
- **Requirement numbering:** assign an ID to each "shall" statement if the narrative does not already number them.
- **Truth tables:** convert any condition with more than two inputs into a table.
- **State tables:** convert every sequence.
- **Query log:** keep a numbered list of questions, who answered, and the date and resolution. Reference the query number in the code comments.
- **Assumption register:** if work must proceed before a query is answered, record the assumption explicitly and flag it for review.
- **Traceability matrix:** keep a living table of requirement, source section, tag, PLC routine, HMI element, and test case.

**Example**: A traceability matrix extract

| Req ID | Source | Tags | PLC routine | HMI element | Test ID | Status |
| --- | --- | --- | --- | --- | --- | --- |
| R3 | Narr. 4.2.3 | LSHH-101, LV-101 | `T101_Interlocks` | Trip banner, RESET button | FAT-T101-03 | Coded, assumption Q7 open |
| R5b | Narr. 4.2.5 | P-101, P101_RunFb | `P101_Motor` | Failure indicator | FAT-T101-05 | Coded |
| R6 | Narr. 4.2.6 | LAL-101, LALL-101 | `T101_Alarms` | Alarm summary | FAT-T101-06 | Setpoints confirmed |

---

### Narrative Change Management

- Narratives are **versioned**. Record the revision, date, author, and a change description.
- A change to the narrative should trigger a review of the I/O list, instrument index, cause and effect matrix, PLC code, HMI, alarm list, and test procedures.
- During commissioning, field changes are captured as **redlines** and merged into a formal revision.
- Keep the as-built narrative consistent with the as-built program. A narrative that no longer matches the logic misleads operators and maintainers.
- In regulated or high-hazard facilities, narrative changes may be subject to a formal management-of-change process. Requirements vary by jurisdiction and company.

---

### Using the Narrative During Operations and Troubleshooting

A maintained narrative helps a technician answer questions such as:

- Why did the pump stop? (Check the interlocks and trips listed in the narrative, then check which tag changed state.)
- Why will the pump not start? (Check the permissives for the current mode.)
- What is supposed to happen on loss of instrument air? (Check the failure section and valve datasheets.)

A practical method:

1. Identify the *observed behavior*.
2. Find the narrative section that describes the expected behavior for that equipment and mode.
3. Compare with the live PLC data (modes, permissives, interlocks, timers).
4. If the PLC behavior matches the narrative but is undesirable, the narrative or process needs a change. If the PLC behavior differs from the narrative, there is a program defect or an undocumented change.

---

### Review Checklist

| Check | Verified |
| --- | --- |
| Scope, definitions, and referenced documents (with revisions) are understood | ☐ |
| Every tag in the narrative appears in the P&ID and instrument index | ☐ |
| Every "shall" statement has an ID | ☐ |
| Every numeric value has units and a source | ☐ |
| Every logical condition is unambiguous (truth table if complex) | ☐ |
| Every sequence has defined steps, transitions, timeouts, and abort paths | ☐ |
| Every mode is defined, including interlock behavior in each mode | ☐ |
| Every interlock and trip has a defined reset condition | ☐ |
| Failure behavior is defined for signals, devices, communications, and power loss | ☐ |
| Initial state at startup and restart behavior is defined | ☐ |
| Alarms have setpoint, priority, deadband, delay, and response | ☐ |
| Safety functions are separated from basic control functions per the project's approach | ☐ |
| Conflicts with other documents are logged and resolved | ☐ |
| Queries and assumptions are recorded | ☐ |
| Each requirement has a planned test | ☐ |

---

### Common Mistakes When Reading Narratives

- Coding immediately without extracting a requirement list, which leads to missed requirements.
- Resolving ambiguity by personal assumption instead of a written query.
- Assuming the narrative and P&ID agree without cross-checking tags, ranges, and valve actions.
- Overlooking failure, restart, and power-loss behavior because the narrative only describes normal operation.
- Treating "alarm" and "trip" as synonyms.
- Missing the difference between an event ("when the button is pressed") and a continuous condition ("while the button is pressed").
- Ignoring mode interactions, such as whether interlocks remain active in manual mode.
- Implementing a safety function inside basic control logic without confirming the project's safety design approach.
- Not recording which narrative revision the code was written against.

---

**Conclusion**

Reading a control narrative is a requirements-analysis task. The reader extracts the equipment, modes, loops, sequences, interlocks, alarms, and failure behaviors, converts ambiguous prose into precise logic, cross-checks the content against P&IDs, datasheets, the I/O list, and the cause and effect matrix, and records every unresolved question as a written query. A disciplined approach (numbered requirements, truth tables, state tables, a query log, and a traceability matrix) turns a prose document into a testable PLC implementation and keeps the documentation and the running system consistent over the life of the plant.

**Related Topics**

- Writing effective control narratives and functional specifications
- Cause and effect matrices and interlock logic design
- State machine design for PLC sequences (IEC 61131-3 SFC, and ISA-88 batch concepts)
- Operating modes and equipment states (ISA-88, PackML)
- Alarm management and philosophy (ISA-18.2, EEMUA 191)
- Basic process control versus safety instrumented systems (IEC 61511)
- Requirements traceability and test planning (FAT, SAT)
- P&ID reading and review
- Instrument index and loop diagrams
- Management of change for control systems
- Fail-safe design and PV quality handling in PLCs