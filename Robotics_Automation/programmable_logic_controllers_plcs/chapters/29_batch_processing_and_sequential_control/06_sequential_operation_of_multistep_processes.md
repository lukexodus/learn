## Sequential Operation of Multi-Step Processes


### Overview

A **sequential process** is one in which a PLC drives equipment through an ordered series of **steps**. Each step performs defined actions (open a valve, start a motor, extend a cylinder) and remains active until a defined **transition condition** becomes true (a level switch trips, a timer elapses, a limit switch closes). Only then does control advance to the next step.

Typical examples include batch mixing, bottling and packaging cycles, machine tool cycles (clamp, drill, retract, unclamp), washing and CIP cycles, and palletizing routines.

Sequential control differs from continuous or combinatorial control in three ways:

- **State memory:** the controller must remember where it is in the process.
- **Ordering:** actions must occur in a defined order, and steps must not be skipped or run out of order.
- **Event-driven progression:** progress depends on process feedback (sensors, timers, operator input), not just elapsed scan time.

The PLC executes a repeating **scan cycle**: read inputs, execute the program, write outputs. A sequence is therefore a program that stores its current step in memory between scans and evaluates only the logic relevant to that step.

**Key Points**

- A sequence is a set of **steps**, **transitions**, and **actions**.
- Exactly one step is active in a simple linear sequence, or one per branch in a parallel sequence.
- Progression is driven by transitions, which are Boolean conditions.
- Robust sequences include **timeouts, interlocks, abort/hold handling, and restart behavior**, not just the "happy path".
- Outputs should be derived from the active step so that no output is left latched when the step changes.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Step** | A stable stage of the process in which a defined set of actions is executed. |
| **Initial step** | The step that is active at startup or reset, usually a safe "Idle" state. |
| **Transition** | A Boolean condition that, when true while the preceding step is active, deactivates that step and activates the next. |
| **Action** | An output, variable assignment, or program executed while (or when) a step is active. |
| **Permissive** | A condition that must be true before a step may **start** (for example, "tank empty before filling"). |
| **Interlock** | A condition that must remain true while an output is on, or that forces the output off (for example, "high-high level closes the fill valve"). |
| **Dwell / delay** | A timed condition inside a transition (for example, "hold at temperature for 60 s"). |
| **Step timeout (watchdog)** | A maximum allowed time in a step. Exceeding it indicates a sensor or equipment failure and triggers a fault. |
| **Sequence state** | The overall operating state of the sequence (Idle, Running, Held, Aborted, and so on), distinct from the step number. |

#### The Step Equation (Boolean Formulation)

For a linear chain of steps, each step $S_n$ can be described in terms of its predecessor and successor. Here $T_n$ is the transition condition from step $n-1$ to step $n$:

$$S_n^{+} = \left(S_{n-1} \cdot T_n + S_n\right) \cdot \overline{S_{n+1}}$$

Here $S_n^{+}$ is the step's state on the next scan. The step becomes active when its predecessor is active and the entry transition is true. It holds itself (seal-in) until the successor step becomes active, which clears it. This is the basis of the classic ladder "step bit" implementation.

---

### Scan Cycle and Sequence Execution

```mermaid
flowchart TD
    A["Read inputs"] --> B["Update step-change flag and timers"]
    B --> C["Global supervision: abort, faults, timeouts, interlocks"]
    C --> D["Evaluate transitions of the active step only"]
    D --> E["Derive outputs from the active step"]
    E --> F["Write outputs"]
    F --> A
```

**Important scan-related behaviors** (exact behavior may vary by PLC platform and language):

- **Step cascading (racing):** In ladder logic, if the rung for transition 2→3 is located *after* the rung for 1→2, step 2 can be set and then immediately evaluated in the same scan. If its exit condition is already true, step 3 activates in that same scan, and the step may effectively execute for zero scans. Solutions include ordering rungs from last step to first, using a single `CASE` statement (only one branch executes per scan), or using a "step changed" flag to block transitions on the entry scan.
- **Transition latency:** A transition is detected at most one scan after its condition becomes true, so worst-case latency is approximately one scan time $T_{scan}$.
- **Momentary signals:** A transition depending on a pulse shorter than the scan time can be missed. Use latched inputs, hardware interrupts, or high-speed input features where needed.

---

### Implementation Methods

| Method | Description | Strengths | Weaknesses | Best for |
| --- | --- | --- | --- | --- |
| **Step counter + `CASE` (Structured Text)** | An integer holds the step number; a `CASE` selects logic. | Compact, readable, scalable, easy to diagnose (one number) | Requires text-language support; parallel branches need extra structure | Most modern sequences |
| **Step bits in Ladder (set/reset or seal-in)** | One Boolean per step ("one-hot"). | Universally supported; visually traceable online | Rung count grows; risk of multiple active steps or cascading | Simple sequences, ladder-only teams |
| **SFC (Sequential Function Chart)** | Graphical steps, transitions, and actions per IEC 61131-3. | Self-documenting; native parallel branches; step flags built in | Not on all PLCs; debugging large charts can be cumbersome | Complex batch and machine sequences |
| **Vendor sequencer/drum instructions** | Table-driven output patterns (for example, sequencer output/compare/load instructions on some platforms). | Fast to configure for fixed patterns | Rigid; poor for conditional logic; platform-specific | Fixed timed or positional patterns |
| **Vendor step-ladder / graph tools** | Examples: Mitsubishi step-ladder (STL) style, Siemens S7-GRAPH, Omron STEP/SNXT-style instructions. | Native step management | Not portable | Platform-specific projects |

> Instruction names and availability differ by manufacturer and firmware version. Verify against your platform's documentation.

---

### Design Methodology

1. **Write the process narrative** (functional specification): describe every step in plain language.
2. **List I/O:** sensors, actuators, operator interfaces, and analog values.
3. **Define steps and transitions:** for each step, record actions, exit condition, timeout, and fault response.
4. **Draw the sequence** as an SFC, GRAFCET-style chart, or flowchart.
5. **Add exception paths:** abort, hold, stop, emergency stop, timeout, sensor failure, power loss.
6. **Choose the implementation method** and structure the code (housekeeping, supervision, step logic, outputs).
7. **Simulate and test:** step through each transition, then each fault.
8. **Expose diagnostics:** step number, step name, elapsed step time, and last-fault step for the HMI.

**Step definition template**

| Field | Purpose |
| --- | --- |
| Step number / name | Unique identifier |
| Entry actions | Executed once when the step becomes active |
| Continuous actions | Executed while the step is active |
| Exit actions | Executed once when the step ends |
| Transition condition | Exact Boolean expression |
| Timeout | Maximum time; 1.5× the expected duration is a common rule of thumb [Inference] |
| Fault / abort behavior | Safe output state and next step |

---

### SFC Concepts (IEC 61131-3)

**Sequential Function Chart (SFC)** is one of the IEC 61131-3 programming languages. It organizes a program into steps (boxes), transitions (horizontal bars with conditions), and actions attached to steps.

- **Step flags:** each step exposes a Boolean `<StepName>.X` (step active) and a time value `<StepName>.T` (time since activation).
- **Selective (OR) divergence:** the sequence takes exactly one of several alternative paths, indicated by a single horizontal line. Transition conditions must be mutually exclusive or prioritized.
- **Simultaneous (AND) divergence/convergence:** several branches run in parallel, indicated by a double horizontal line. Convergence waits until **all** parallel branches reach their last step.
- **Action qualifiers** control when an action runs relative to step activation:

| Qualifier | Meaning |
| --- | --- |
| **N** | Non-stored: active while the step is active |
| **S** | Set (stored): remains on after the step ends until reset |
| **R** | Reset: overrides a stored action |
| **L** | Time-limited: active for a maximum duration |
| **D** | Time-delayed: starts after a delay while the step is active |
| **P** | Pulse: one execution on step activation |
| **SD / DS / SL** | Combinations of stored, delayed, and limited |

> Some runtimes add further qualifiers (for example, edge-pulse variants) and implicit control variables (for example, CODESYS-family SFC flags such as `SFCInit`, `SFCReset`, `SFCPause`). Names and availability depend on the runtime and version.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 620" width="660" height="620" font-family="sans-serif" font-size="12" stroke="currentColor" fill="none">
<title>Batch Sequence SFC (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="18" font-size="14" font-weight="bold">Batch Sequence SFC (svg_diagram)</text>
<text x="250" y="85" text-anchor="middle">0 IDLE</text>
<text x="250" y="175" text-anchor="middle">10 FILL_A</text>
<text x="250" y="265" text-anchor="middle">20 FILL_B</text>
<text x="250" y="355" text-anchor="middle">30 HEAT_MIX</text>
<text x="250" y="445" text-anchor="middle">40 DRAIN</text>
<text x="250" y="535" text-anchor="middle">50 DONE</text>
<text x="275" y="129">Start_PB rising AND LS_Empty</text>
<text x="275" y="219">LS_A_Reached</text>
<text x="275" y="309">LS_B_Reached</text>
<text x="275" y="399">TT_Tank &gt;= SP for 60 s (tMix.Q)</text>
<text x="275" y="489">LS_Empty</text>
<text x="275" y="579">AckPB (operator acknowledge)</text>
<text x="360" y="85">N: all process outputs OFF</text>
<text x="360" y="175">N: XV_A open</text>
<text x="360" y="265">N: XV_B open</text>
<text x="360" y="355">N: Agitator ON, Heater thermostatic</text>
<text x="360" y="445">N: XV_Drain open</text>
<text x="360" y="535">N: DoneLamp ON</text>
</g>
<rect x="160" y="60" width="180" height="40" />
<rect x="164" y="64" width="172" height="32" />
<rect x="160" y="150" width="180" height="40" />
<rect x="160" y="240" width="180" height="40" />
<rect x="160" y="330" width="180" height="40" />
<rect x="160" y="420" width="180" height="40" />
<rect x="160" y="510" width="180" height="40" />
<rect x="350" y="60" width="280" height="40" />
<rect x="350" y="150" width="280" height="40" />
<rect x="350" y="240" width="280" height="40" />
<rect x="350" y="330" width="280" height="40" />
<rect x="350" y="420" width="280" height="40" />
<rect x="350" y="510" width="280" height="40" />
<line x1="340" y1="80" x2="350" y2="80" />
<line x1="340" y1="170" x2="350" y2="170" />
<line x1="340" y1="260" x2="350" y2="260" />
<line x1="340" y1="350" x2="350" y2="350" />
<line x1="340" y1="440" x2="350" y2="440" />
<line x1="340" y1="530" x2="350" y2="530" />
<line x1="250" y1="100" x2="250" y2="148" marker-end="url(#arr)" />
<line x1="250" y1="190" x2="250" y2="238" marker-end="url(#arr)" />
<line x1="250" y1="280" x2="250" y2="328" marker-end="url(#arr)" />
<line x1="250" y1="370" x2="250" y2="418" marker-end="url(#arr)" />
<line x1="250" y1="460" x2="250" y2="508" marker-end="url(#arr)" />
<line x1="235" y1="125" x2="265" y2="125" stroke-width="3" />
<line x1="235" y1="215" x2="265" y2="215" stroke-width="3" />
<line x1="235" y1="305" x2="265" y2="305" stroke-width="3" />
<line x1="235" y1="395" x2="265" y2="395" stroke-width="3" />
<line x1="235" y1="485" x2="265" y2="485" stroke-width="3" />
<line x1="235" y1="575" x2="265" y2="575" stroke-width="3" />
<polyline points="250,550 250,600 60,600 60,42 250,42 250,58" marker-end="url(#arr)" />
</svg>

---

### Worked Example: Batch Mixing Sequence in Structured Text

**Process description:** A tank is filled with ingredient A to a level switch, then ingredient B to a second level switch. The contents are agitated and heated to a setpoint, then held at temperature for 60 s. The tank is drained until empty, and the operator acknowledges completion.

#### I/O List

| Tag | Type | Description |
| --- | --- | --- |
| `StartPB` | DI | Start pushbutton (momentary) |
| `AckPB` | DI | Acknowledge / fault reset |
| `AbortPB` | DI | Abort pushbutton (software abort; the emergency stop is hardwired and independent of the PLC) |
| `LS_Empty` | DI | Tank empty switch |
| `LS_A_Reached` | DI | Level after ingredient A |
| `LS_B_Reached` | DI | Level after ingredient B (also covers the heater element) |
| `LS_High_High` | DI | Overfill protection |
| `TT_Tank` | AI (REAL) | Tank temperature (°C) |
| `XV_A`, `XV_B`, `XV_Drain` | DO | Valves |
| `Agitator`, `Heater` | DO | Motor and heater contactor |
| `DoneLamp`, `AlarmHorn` | DO | Indications |

#### Step Table

| Step | Name | Actions | Transition | Expected | Timeout |
| --- | --- | --- | --- | --- | --- |
| 0 | IDLE | All outputs off | `StartPB` rising edge AND `LS_Empty` | n/a | none |
| 10 | FILL_A | Open `XV_A` | `LS_A_Reached` | 90 s | 120 s |
| 20 | FILL_B | Open `XV_B` | `LS_B_Reached` | 60 s | 90 s |
| 30 | HEAT_MIX | Agitator on; heater on/off around setpoint | `TT_Tank >= HeatSP` continuously for 60 s | 240 s | 400 s |
| 40 | DRAIN | Open `XV_Drain` | `LS_Empty` | 120 s | 180 s |
| 50 | DONE | Done lamp on | `AckPB` | operator | none |
| 900 | FAULT | All process outputs off; alarm horn | `AckPB` (abort not held) | n/a | none |

#### Code

```pascal
PROGRAM PRG_BatchSequence
VAR CONSTANT
    STEP_IDLE     : INT := 0;
    STEP_FILL_A   : INT := 10;
    STEP_FILL_B   : INT := 20;
    STEP_HEAT_MIX : INT := 30;
    STEP_DRAIN    : INT := 40;
    STEP_DONE     : INT := 50;
    STEP_FAULT    : INT := 900;
END_VAR

VAR_INPUT
    StartPB, AckPB, AbortPB : BOOL;
    LS_Empty, LS_A_Reached, LS_B_Reached, LS_High_High : BOOL;
    TT_Tank : REAL;
END_VAR

VAR_OUTPUT
    XV_A, XV_B, XV_Drain : BOOL;
    Agitator, Heater : BOOL;
    DoneLamp, AlarmHorn : BOOL;
    StepNo : INT;
END_VAR

VAR
    Step          : INT := 0;       // current step
    PrevStep      : INT := -1;      // step at previous scan
    StepChanged   : BOOL;           // TRUE for the first scan of a new step
    StepTimeoutPT : TIME := T#0s;   // 0 = no timeout for this step
    tStepTimeout  : TON;
    tMix          : TON;
    StartTrig     : R_TRIG;
    HeatSP        : REAL := 60.0;
    HighTempLimit : REAL := 85.0;
    FaultStep     : INT;            // step active when the fault occurred
    FaultReason   : INT;            // 1=abort, 2=overfill/overtemp, 3=timeout, 4=invalid step
END_VAR

// ---- 1. Housekeeping ----
StepChanged := (Step <> PrevStep);
PrevStep    := Step;
StartTrig(CLK := StartPB);

// ---- 2. Timers (called every scan, outside CASE) ----
tStepTimeout(IN := (StepTimeoutPT > T#0s) AND NOT StepChanged AND (Step <> STEP_FAULT),
             PT := StepTimeoutPT);
tMix(IN := (Step = STEP_HEAT_MIX) AND (TT_Tank >= HeatSP), PT := T#60s);

// ---- 3. Global supervision (takes precedence over step logic) ----
IF (Step <> STEP_IDLE) AND (Step <> STEP_FAULT) THEN
    IF AbortPB THEN
        FaultReason := 1; FaultStep := Step; Step := STEP_FAULT;
    ELSIF LS_High_High OR (TT_Tank > HighTempLimit) THEN
        FaultReason := 2; FaultStep := Step; Step := STEP_FAULT;
    ELSIF tStepTimeout.Q THEN
        FaultReason := 3; FaultStep := Step; Step := STEP_FAULT;
    END_IF
END_IF

// ---- 4. Step logic: transitions only ----
CASE Step OF
    STEP_IDLE:
        IF StepChanged THEN StepTimeoutPT := T#0s; END_IF
        IF StartTrig.Q AND LS_Empty THEN Step := STEP_FILL_A; END_IF

    STEP_FILL_A:
        IF StepChanged THEN StepTimeoutPT := T#120s; END_IF
        IF LS_A_Reached THEN Step := STEP_FILL_B; END_IF

    STEP_FILL_B:
        IF StepChanged THEN StepTimeoutPT := T#90s; END_IF
        IF LS_B_Reached THEN Step := STEP_HEAT_MIX; END_IF

    STEP_HEAT_MIX:
        IF StepChanged THEN StepTimeoutPT := T#400s; END_IF
        IF tMix.Q THEN Step := STEP_DRAIN; END_IF

    STEP_DRAIN:
        IF StepChanged THEN StepTimeoutPT := T#180s; END_IF
        IF LS_Empty THEN Step := STEP_DONE; END_IF

    STEP_DONE:
        IF StepChanged THEN StepTimeoutPT := T#0s; END_IF
        IF AckPB THEN Step := STEP_IDLE; END_IF

    STEP_FAULT:
        IF StepChanged THEN StepTimeoutPT := T#0s; END_IF
        IF AckPB AND NOT AbortPB THEN Step := STEP_IDLE; END_IF

    ELSE
        FaultReason := 4; FaultStep := Step; Step := STEP_FAULT;  // illegal value
END_CASE

// ---- 5. Outputs derived from the step (never latched inside CASE) ----
XV_A     := (Step = STEP_FILL_A) AND NOT LS_High_High;
XV_B     := (Step = STEP_FILL_B) AND NOT LS_High_High;
Agitator := (Step = STEP_HEAT_MIX);
Heater   := (Step = STEP_HEAT_MIX) AND LS_B_Reached           // interlock: element covered
            AND (TT_Tank < HeatSP) AND (TT_Tank < HighTempLimit);
XV_Drain := (Step = STEP_DRAIN);
DoneLamp := (Step = STEP_DONE);
AlarmHorn:= (Step = STEP_FAULT);
StepNo   := Step;
```

**Why this structure works**

- **`StepChanged` flag:** Entry actions (such as loading the step timeout) run exactly once. The timeout timer is held in reset for the entry scan, so each step starts its watchdog from zero.
- **Timers outside `CASE`:** Function blocks that are not called on a scan do not update. Calling them every scan keeps behavior deterministic.
- **Supervision before step logic:** Aborts, overfill, and timeouts pre-empt normal progression, and the fault step takes effect in the same scan.
- **Outputs computed from `Step`:** When the step changes, outputs change with it, so no output remains on from a previous step. It also avoids driving one coil from several places.
- **`ELSE` branch:** An out-of-range step value (for example, from memory corruption or online edits) forces a fault rather than leaving the machine in an undefined state.

**Output** (expected event trace, ideal conditions, 5 s operator delay before start)

| Time (s) | Event | Step | Active outputs |
| --- | --- | --- | --- |
| 0 | Tank empty, waiting | 0 | none |
| 5 | Start pressed | 10 | `XV_A` |
| 95 | `LS_A_Reached` | 20 | `XV_B` |
| 155 | `LS_B_Reached` | 30 | `Agitator`, `Heater` |
| 335 | Temperature reaches `HeatSP` (`tMix` starts) | 30 | `Agitator`, `Heater` cycling |
| 395 | `tMix.Q` after 60 s | 40 | `XV_Drain` |
| 515 | `LS_Empty` | 50 | `DoneLamp` |
| 520 | `AckPB` | 0 | none |

---

### Cycle-Time Analysis

The cycle time of a strictly linear sequence is the sum of step durations plus transition latencies:

$$T_{cycle} = \sum_{i=1}^{n}\left(t_{i} + \delta_{i}\right), \qquad 0 \le \delta_{i} \le T_{scan}$$

For the batch example, $t = 90 + 60 + 240 + 120 = 510\ \text{s}$ (heat and hold total 240 s). With $T_{scan} = 5\ \text{ms}$ and $n = 4$ transitions in the process, the added latency is at most 20 ms, negligible compared with the process time.

For parallel branches that converge, the branch duration is governed by the slowest branch:

$$T_{parallel} = \max\left(T_{branch,1},\, T_{branch,2},\, \dots\right)$$

For fast machine sequences (for example, pneumatic cylinder cycles with $t_i$ of tens of milliseconds), scan time and sensor response are a meaningful fraction of the cycle, so review scan time, input filter times, and task priorities.

---

### Second Example: Two-Cylinder Machine Sequence in Ladder

**Sequence notation:** `A+ B+ B- A-` means cylinder A extends (clamp), B extends (drill), B retracts, A retracts. Cylinders use single-solenoid spring-return valves, and each has extended (`A1`, `B1`) and retracted (`A0`, `B0`) sensors.

| Step bit | Meaning | Entry transition |
| --- | --- | --- |
| `S0` | Idle | `S4` complete and `A0` (or first scan) |
| `S1` | A extends | `S0 · Start · A0 · B0` |
| `S2` | B extends | `S1 · A1` |
| `S3` | B retracts | `S2 · B1` |
| `S4` | A retracts | `S3 · B0` |

Outputs: `A_Valve = S1 + S2 + S3` (A must stay extended while B works); `B_Valve = S2`.

```text
Rung 0  Init:      [FirstScan]------------------------------(L) S0
                                                             (U) S1 S2 S3 S4

Rung 1  S4->S0:    [S4]--[A0]-------------------------------(L) S0
                                                             (U) S4
Rung 2  S3->S4:    [S3]--[B0]-------------------------------(L) S4
                                                             (U) S3
Rung 3  S2->S3:    [S2]--[B1]-------------------------------(L) S3
                                                             (U) S2
Rung 4  S1->S2:    [S1]--[A1]-------------------------------(L) S2
                                                             (U) S1
Rung 5  S0->S1:    [S0]--[Start_PB]--[A0]--[B0]-------------(L) S1
                                                             (U) S0

Rung 6  A_Valve:   [S1]--+---------------------------------( ) A_Valve
                   [S2]--+
                   [S3]--+
Rung 7  B_Valve:   [S2]------------------------------------( ) B_Valve
```

The transition rungs are ordered from the **last step to the first** (Rung 1 to Rung 5) so a newly set step cannot be evaluated again in the same scan. The **set-next / reset-previous** pair in one rung also prevents two step bits from being active together. Outputs are driven by a single non-latching coil per output, from the OR of the relevant step bits.

---

### Interlocks, Permissives, and Timeouts

- **Permissives** gate step entry. Example: the fill valve may only open if the drain valve is closed and the tank is not full.
- **Interlocks** act continuously. Example: `XV_A := (Step = STEP_FILL_A) AND NOT LS_High_High`.
- **Step timeouts** detect sensor or actuator failure (a level switch stuck low, a valve that did not open).
- **Sensor plausibility checks** catch impossible combinations (for example, "empty" and "high-high" true together) and route to a fault.
- **Safety functions are separate:** Emergency stops and safety-rated interlocks must be implemented with safety-rated hardware or a safety PLC per applicable standards, not solely by standard sequence logic.

---

### Operating Modes and Sequence States

Real sequences respond to more than "start" and "finish". A common model, derived from the ISA-88 procedural state model, uses states such as Idle, Running, Pausing/Paused, Holding/Held, Restarting, Stopping/Stopped, Aborting/Aborted, and Complete. Packaging machines commonly use a similar model in PackML.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running : Start command and permissives OK
    Running --> Holding : Hold command
    Holding --> Held : Outputs at hold state
    Held --> Running : Restart command
    Running --> Complete : Last step finished
    Complete --> Idle : Reset or acknowledge
    Running --> Stopping : Stop command
    Stopping --> Stopped : Orderly shutdown done
    Stopped --> Idle : Reset
    Running --> Aborting : Abort or critical fault
    Held --> Aborting : Abort command
    Aborting --> Aborted : Outputs at safe state
    Aborted --> Idle : Clear faults and reset
```

**Operating mode considerations**

- **Auto:** the sequence runs by itself.
- **Semi-automatic / single-step:** an operator advances one step at a time, which is valuable for commissioning and troubleshooting.
- **Manual:** the operator drives individual outputs directly. Manual commands must remain subject to interlocks, and the sequence must return to a known step (usually Idle) before Auto is re-enabled.
- **Hold behavior:** define exactly which outputs freeze, which go off, and whether timers pause or continue.

---

### Power Loss, Restart, and Initialization

- **First-scan initialization:** Set the step variable to a known state (usually Idle) and clear transient variables on the first scan, using a platform first-scan bit or an initial-value declaration.
- **Retentive step memory:** Retaining the step number across power loss lets the program *know* where it stopped, but the physical process may have changed. Most plants require a controlled recovery. Common strategies are to (a) force a safe state and return to Idle, (b) require operator confirmation before resuming, or (c) resume automatically only for processes proven safe to resume.
- **Online edits and mode changes:** Some platforms reinitialize or preserve variables differently on download or online change. Verify behavior for your platform.

---

### Parallel Sequences and Coordination

- **Parallel branches:** Two activities in the same recipe (for example, heat while agitating, or fill A and fill B simultaneously) are modeled as separate step chains that fork from a common transition and join at a convergence transition. In ST, this is typically two step variables, each with its own `CASE`, plus a join condition (for example, `BranchA_Done AND BranchB_Done`).
- **Handshakes between sequences:** When a supervisory sequence commands a lower-level sequence, use command/status pairs: the supervisor issues a *request* and holds it until the sub-sequence reports *done*, then drops the request, and the sub-sequence clears *done*. This avoids missed pulses and race conditions.
- **Shared resources:** If two sequences use the same equipment (for example, one pump), use an arbitration flag or a resource-owner variable so that only one sequence can drive it at a time.

---

### Diagnostics and HMI Integration

- Display the **step number and text description**, the **elapsed time in the step** (`tStepTimeout.ET` or `<Step>.T`), and the **expected time**.
- Provide **"waiting for" messages**: for the active step, show which transition conditions are still false. This dramatically shortens troubleshooting.
- Record **`FaultStep` and `FaultReason`** at the instant of failure. Do not overwrite them until acknowledged.
- Log step transitions with timestamps for trend and batch-record purposes.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Two step bits active simultaneously | Conflicting outputs, unpredictable behavior | Set-next/reset-previous in one rung; single `CASE` step variable |
| Step cascading in one scan | Steps skipped or executed for zero time | Reverse rung order; entry-scan flag; `CASE` structure |
| Output latched in a step, never reset | Equipment left running after fault or abort | Derive outputs from step; avoid `SET` without matching `RESET` |
| Same output coil in multiple rungs | Last rung wins; hard-to-trace behavior | One coil per output, using OR logic |
| No step timeout | Sequence hangs silently on a sensor fault | Timeout on every step that waits on a field device |
| Timer not reset on step entry | Timer starts partially elapsed | Hold timer input low on the entry scan |
| Unhandled abort or hold | Unsafe or unrecoverable state | Global supervision ahead of step logic |
| Pushbutton level used as trigger | Sequence restarts unintentionally while held | Use rising-edge detection (`R_TRIG`) |
| Uncontrolled restart after power loss | Equipment restarts mid-process unexpectedly | Defined restart strategy; operator confirmation |
| Manual and auto commands driving same output | Fighting outputs | Explicit mode arbitration in the output section |

---

### Testing and Commissioning Checklist

1. **Simulate inputs** (forcing or a simulation block) and step through every transition in order.
2. **Test each timeout** by holding its transition condition false.
3. **Test abort and hold** from every step, and verify the resulting output states.
4. **Test sensor failures:** stuck-on and stuck-off for each device that gates a transition.
5. **Test power cycling** at different steps and confirm the restart strategy.
6. **Verify no step skipping** by triggering multiple transition conditions at once.
7. **Test mode changes** between Auto, Semi-automatic, and Manual mid-sequence.
8. **Confirm HMI diagnostics** match the actual controller state.

---

**Conclusion**

Sequential operation is built on a small set of concepts: steps, transitions, actions, and a remembered current state. Reliable implementations separate housekeeping, supervision, transition logic, and output generation. They include timeouts, interlocks, abort/hold behavior, and a deliberate restart strategy for every step. The same design works whether it is written as Structured Text with a `CASE` statement, ladder step bits, or a graphical SFC. Consistent structure, deterministic scan-order behavior, and rigorous fault-path testing determine long-term maintainability and safety.

**Related Topics**

- IEC 61131-3 Sequential Function Chart (SFC) in depth: qualifiers, branches, and step flags
- GRAFCET (IEC 60848) modeling
- State machine design patterns in Structured Text
- ISA-88 batch control: recipes, procedures, unit procedures, operations, and phases
- PackML state model and machine modes
- Alarm management and fault handling in sequences
- Recipe management and parameterized sequences
- Restart, recovery, and retentive memory strategies
- Safety-rated interlocks and safety PLC integration
- Scan time, task scheduling, and timing analysis for fast sequences