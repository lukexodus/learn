## State Machines in Ladder

A **finite state machine (FSM)** describes a controller as a finite set of *states*, the *transitions* between them, and the *actions* (outputs) associated with each state. Ladder Logic (LD), the relay-style graphical language of IEC 61131-3, can implement an FSM with contacts, coils, comparison instructions, and move instructions. Implemented well, the program is deterministic, readable by maintenance staff, and easy to diagnose. Implemented poorly, it suffers from race conditions, double-active states, and skipped steps. This reference covers FSM fundamentals, scan-cycle behavior, three implementation patterns, timeouts, fault handling, diagnostics, and commissioning, using a complete worked example.

### Finite State Machine Fundamentals

**Core elements**

| Element | Meaning | Ladder realization |
| --- | --- | --- |
| State | A distinct, named condition of the machine in which a defined set of outputs is active | A bit (one-hot) or an integer value |
| Transition | A directed change from one state to another when a condition becomes true | A rung whose output changes the state memory |
| Guard condition | Boolean expression that must be true for a transition to fire | Series/parallel contacts and comparisons |
| Action (output) | What the machine does while in (or on entering) a state | Output coils driven from state bits |
| Initial state | The state entered at startup or after reset | First-scan initialization rung |
| Terminal/fault state | A state that holds a safe condition until an operator reset | A dedicated state with a reset transition |

**Moore vs. Mealy models**

- **Moore machine:** outputs depend only on the current state, $y = g(s)$. This is the recommended style in ladder because outputs cannot glitch with input noise.
- **Mealy machine:** outputs depend on state and inputs, $y = g(s, x)$. This is occasionally used for one-scan pulses but is harder to verify.

**Properties of a well-formed FSM**

- **Exactly one active state** at any time (mutual exclusion).
- **Determinism:** from any state, at most one transition fires per evaluation, with explicit priority if multiple guards could be true.
- **Completeness:** every state has a defined behavior for every input combination, including "no transition" (stay).
- **Reachability and recoverability:** every state can be reached from the initial state, and every state can reach a safe/idle state.

### Why Ladder Suits State Machines

**Strengths**

- Visual contact logic matches electrician troubleshooting habits and online-monitor "power flow" display.
- Each transition is one rung, so it is easy to locate and audit.
- State bits and numeric state values are easy to expose to an HMI.
- It is universally supported across vendors.

**Limitations**

- Large state counts produce long programs (SFC, S7-GRAPH, or Structured Text `CASE` may be clearer).
- Branching and parallel sequences require careful structuring.
- Scan-order effects (covered below) must be understood to avoid race conditions.

### State Encoding Strategies

| Encoding | Description | Bits for $N$ states | Pros | Cons |
| --- | --- | --- | --- | --- |
| One-hot | One BOOL per state | $N$ | Direct contacts, simple decode, easy online viewing | Needs integrity check; can have multiple bits set after an error |
| Integer (binary) | One INT/DINT holds a state code | $\lceil \log_2 N \rceil$ (minimum) | Mutual exclusion is inherent; compact; easy HMI display | Needs `EQU`/`CMP` instructions; decode rungs recommended |
| Bit-pattern word | One-hot bits packed in a word | $N$ | Fast integrity test, compact | Less readable |

For $N = 6$ states, binary needs $\lceil \log_2 6 \rceil = 3$ bits and one-hot needs 6. In practice an INT is used with sparse codes (0, 10, 20, ...) so steps can be inserted later without renumbering.

A one-hot word $w$ is valid only when exactly one bit is set:

$$w \neq 0 \;\land\; (w \;\&\; (w-1)) = 0$$

If this test fails, route to a fault state, since any value other than a single bit is an illegal state.

### Scan Cycle Considerations

A PLC executes the program cyclically. A typical scan reads inputs into an input image, executes rungs top to bottom and left to right, then writes the output image. Exact behavior (for example, immediate I/O, task priorities, and event tasks) varies by platform and configuration.

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{ovh}$$

Two consequences follow:

1. **Minimum state dwell is one scan.** The machine cannot react to an input pulse shorter than $T_{scan}$ unless it is latched in hardware or captured by an interrupt/high-speed input.
2. **Rung order matters.** Latch/unlatch and coil instructions update memory immediately within the scan, so a rung lower in the program sees values written by rungs above it in the same scan.

**The cascade (race) problem.** If a transition rung sets state B and a later rung in the same scan tests "state B and condition," the machine can advance through multiple states in one scan, skipping the output behavior of intermediate states.

**Ordering rule.** For any state $S$, the rung that exits $S$ should be evaluated before any rung that enters $S$. In a cyclic sequence this rule cannot hold for every state, because the exit and entry orderings form a loop. At least one state must violate it. The usual remedies are:

- Break the cycle at a state whose next-transition condition cannot physically be true yet (for example, "clamp open" and "clamp closed" sensors are mutually exclusive).
- Use **next-state buffering** (Pattern 3), which removes the problem entirely by evaluating all transitions against a frozen copy of the current state.

**Key Points**

- Treat each scan as one "clock tick" of the FSM, ideally allowing at most one transition per scan.
- Never write the same state coil or register from multiple unrelated places without a defined priority.
- Sensors used as transition conditions should be stable for longer than one scan, or debounced or latched.

### Scan Cycle Architecture

The recommended program layout executes in fixed sections, shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 480" role="img" aria-label="Scan cycle architecture of a ladder state machine">
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Ladder State Machine Scan Architecture (svg_diagram)</text>
<rect x="60" y="45" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">1. Read inputs and condition signals (input image)</text>
<rect x="60" y="115" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="146" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">2. Transition logic: Next_State = f(State, inputs)</text>
<rect x="60" y="185" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="216" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">3. State update: State = Next_State, then decode state bits</text>
<rect x="60" y="255" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="286" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">4. Timers and timeouts enabled by State</text>
<rect x="60" y="325" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="356" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">5. Output logic: outputs = g(State), Moore style</text>
<rect x="60" y="395" width="540" height="52" rx="6" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="1.5" />
<text x="330" y="426" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#1a1a2e">6. Write output image to physical outputs</text>
<line x1="330" y1="97" x2="330" y2="113" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="167" x2="330" y2="183" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="237" x2="330" y2="253" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="307" x2="330" y2="323" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<line x1="330" y1="377" x2="330" y2="393" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<path d="M600,421 L650,421 L650,71 L602,71" fill="none" stroke="#3b5ba5" stroke-width="2" marker-end="url(#arr)" />
<text x="660" y="250" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(90 660 250)" text-anchor="middle">next scan</text>
</svg>

### Reference Application: Drilling Station

All patterns below implement the same machine so they can be compared directly.

**Process description:** An operator places a part and presses Start. A pneumatic clamp closes. A drill head (single-solenoid, spring-return down valve) feeds down while the drill motor runs, reaches the bottom limit, retracts to the top limit, and the clamp opens. Any step that takes too long, or a stop condition, drives the machine to a fault state that requires an operator reset.

**I/O list (illustrative tag names)**

| Tag | Type | Description |
| --- | --- | --- |
| `PB_Start` | Input | Start pushbutton (NO) |
| `Stop_Healthy` | Input | Stop circuit wired NC, so TRUE = healthy |
| `PB_Reset` | Input | Fault reset pushbutton (NO) |
| `PartPresent` | Input | Part-in-place sensor |
| `ClampOpen_LS` | Input | Clamp fully open limit switch |
| `ClampClosed_LS` | Input | Clamp fully closed limit switch |
| `DrillTop_LS` | Input | Drill head at top |
| `DrillBottom_LS` | Input | Drill head at bottom |
| `Clamp_SV` | Output | Clamp-close solenoid valve |
| `DrillMotor` | Output | Drill motor contactor |
| `DrillDown_SV` | Output | Drill feed-down solenoid valve |
| `Fault_Lamp` | Output | Fault indicator |

**State table**

| State | Code | Outputs active | Exit condition | Next | Timeout |
| --- | --- | --- | --- | --- | --- |
| IDLE | 0 | none | `PB_Start` AND `PartPresent` AND `ClampOpen_LS` AND `DrillTop_LS` | CLAMP | none |
| CLAMP | 10 | `Clamp_SV` | `ClampClosed_LS` | DRILL_DN | 3 s |
| DRILL_DN | 20 | `Clamp_SV`, `DrillMotor`, `DrillDown_SV` | `DrillBottom_LS` | DRILL_UP | 10 s |
| DRILL_UP | 30 | `Clamp_SV`, `DrillMotor` | `DrillTop_LS` | UNCLAMP | 8 s |
| UNCLAMP | 40 | none | `ClampOpen_LS` | IDLE | 3 s |
| FAULT | 90 | `Fault_Lamp` | `PB_Reset` AND `Stop_Healthy` | IDLE | none |

Any of CLAMP, DRILL_DN, DRILL_UP, or UNCLAMP goes to FAULT when the stop circuit opens or that state's timer elapses.

**State diagram**

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> CLAMP : Start AND PartPresent AND ClampOpen AND DrillTop
    CLAMP --> DRILL_DN : ClampClosed
    DRILL_DN --> DRILL_UP : DrillBottom
    DRILL_UP --> UNCLAMP : DrillTop
    UNCLAMP --> IDLE : ClampOpen
    CLAMP --> FAULT : Stop OR Timeout
    DRILL_DN --> FAULT : Stop OR Timeout
    DRILL_UP --> FAULT : Stop OR Timeout
    UNCLAMP --> FAULT : Stop OR Timeout
    FAULT --> IDLE : Reset AND StopHealthy
```

**Notation legend for the ladder listings**

```plaintext
|--[ ]Tag--      normally-open (examine-on) contact
|--[/]Tag--      normally-closed (examine-off) contact
|--( )Tag        output coil
|--(L)Tag        latch (set) coil
|--(U)Tag        unlatch (reset) coil
[EQU a,b]        compare equal       [NEQ a,b]  compare not equal
[MOV src -> dst] move instruction
[TON name PRE x] on-delay timer
+                branch join/split (parallel paths)
```

### Implementation Pattern 1: Latch/Unlatch One-Hot

Each state is a BOOL. A transition rung latches the next state and unlatches the current one in the same rung, so there is no instant with zero active states.

**Example**

Rungs are listed in the exact evaluation order, which is chosen using the ordering rule (exit before entry):

```plaintext
Rung 0   Initialise on first scan
|--[ ]FirstScan--+--(U)S_CLAMP
|                +--(U)S_DRILL_DN
|                +--(U)S_DRILL_UP
|                +--(U)S_UNCLAMP
|                +--(U)S_FAULT
|                +--(L)S_IDLE

Rung 1   IDLE -> CLAMP   (exits IDLE before any rung enters IDLE)
|--[ ]S_IDLE--[ ]PB_Start--[ ]PartPresent--[ ]ClampOpen_LS--[ ]DrillTop_LS--+--(L)S_CLAMP
|                                                                           +--(U)S_IDLE

Rung 2   FAULT -> IDLE   (exits FAULT before the fault rung can enter it)
|--[ ]S_FAULT--[ ]PB_Reset--[ ]Stop_Healthy--+--(L)S_IDLE
|                                            +--(U)S_FAULT

Rung 3   Fault trigger
|--[/]Stop_Healthy------+-------------------------------( )Fault_Trig
|--[ ]T_Clamp.DN--------+
|--[ ]T_DrillDn.DN------+
|--[ ]T_DrillUp.DN------+
|--[ ]T_Unclamp.DN------+

Rung 4   Any active state -> FAULT
|--[/]S_IDLE--[/]S_FAULT--[ ]Fault_Trig--+--(L)S_FAULT
|                                        +--(U)S_CLAMP
|                                        +--(U)S_DRILL_DN
|                                        +--(U)S_DRILL_UP
|                                        +--(U)S_UNCLAMP

Rung 5   UNCLAMP -> IDLE
|--[ ]S_UNCLAMP--[ ]ClampOpen_LS--+--(L)S_IDLE
|                                 +--(U)S_UNCLAMP

Rung 6   DRILL_UP -> UNCLAMP
|--[ ]S_DRILL_UP--[ ]DrillTop_LS--+--(L)S_UNCLAMP
|                                 +--(U)S_DRILL_UP

Rung 7   DRILL_DN -> DRILL_UP
|--[ ]S_DRILL_DN--[ ]DrillBottom_LS--+--(L)S_DRILL_UP
|                                    +--(U)S_DRILL_DN

Rung 8   CLAMP -> DRILL_DN
|--[ ]S_CLAMP--[ ]ClampClosed_LS--+--(L)S_DRILL_DN
|                                 +--(U)S_CLAMP
```

Why this order works:

- Rung 1 (exit IDLE) precedes Rungs 2 and 5 (enter IDLE).
- Rung 2 (exit FAULT) precedes Rung 4 (enter FAULT).
- Rungs 5, 6, 7 run in reverse sequence, so no state is entered and exited in the same scan.
- The one violation is CLAMP: Rung 1 enters CLAMP before Rung 8 exits it. A same-scan cascade is prevented only because `ClampOpen_LS` (required to enter CLAMP) and `ClampClosed_LS` (required to leave it) cannot both be TRUE. This depends on the sensors being truly exclusive.

**Pattern 1 weaknesses**

- Latched bits are retentive if the tags are retentive, so a program edit or memory corruption can leave two bits set. Use a one-hot integrity check.
- Output rungs (listed in the Output Logic section) must be placed after all transition rungs.

### Implementation Pattern 2: Seal-In (Self-Holding) One-Hot

Each state coil is energized by "entry condition OR itself" and dropped by the next state's bit (a classic relay-ladder step sequencer).

**Boolean form** (`·` = AND, `+` = OR, `/` = NOT):

```plaintext
S_IDLE    = ( FirstScan + S_UNCLAMP·ClampOpen_LS + S_FAULT·PB_Reset·Stop_Healthy + S_IDLE ) · /S_CLAMP
S_CLAMP   = ( S_IDLE·PB_Start·PartPresent·ClampOpen_LS·DrillTop_LS + S_CLAMP ) · /S_DRILL_DN · /S_FAULT
S_DRILL_DN= ( S_CLAMP·ClampClosed_LS + S_DRILL_DN ) · /S_DRILL_UP · /S_FAULT
S_DRILL_UP= ( S_DRILL_DN·DrillBottom_LS + S_DRILL_UP ) · /S_UNCLAMP · /S_FAULT
S_UNCLAMP = ( S_DRILL_UP·DrillTop_LS + S_UNCLAMP ) · /S_IDLE · /S_FAULT
S_FAULT   = ( Fault_Trig·/S_IDLE + S_FAULT ) · /S_IDLE
```

**Ladder form of one state**

```plaintext
Rung  S_CLAMP
|--[ ]S_IDLE--[ ]PB_Start--[ ]PartPresent--[ ]ClampOpen_LS--[ ]DrillTop_LS--+--[/]S_DRILL_DN--[/]S_FAULT--( )S_CLAMP
|                                                                           |
|--[ ]S_CLAMP---------------------------------------------------------------+
```

**Rung ordering:** Place rungs in reverse sequence order (UNCLAMP, DRILL_UP, DRILL_DN, CLAMP, IDLE). Each state's rung then sees the next state's bit set in the same scan and drops cleanly. At the wrap-around (UNCLAMP to IDLE), IDLE is evaluated last, so UNCLAMP and IDLE can both be TRUE for one scan. Outputs must tolerate this overlap, or Pattern 3 should be used instead.

**Key Points**

- Seal-in logic is naturally "fail-safe on power loss" when coils are non-retentive: all states drop and `FirstScan` re-enters IDLE.
- A mistake in one rung can silently create two active states, so keep the integrity check.

### Implementation Pattern 3: Integer State with Next-State Buffering (Recommended)

This pattern uses two integer registers, `State` (current) and `Next_State` (computed), plus `Prev_State` for diagnostics. All transition rungs read only `State` and write only `Next_State`. One update instruction then copies `Next_State` into `State`. Because transitions never see each other's results, **at most one transition occurs per scan**, regardless of rung order.

**Priority by order:** `Next_State` starts each scan equal to `State`. Later rungs overwrite earlier ones (last write wins), so rungs placed later have higher priority. Global faults are therefore placed last among the transition rungs.

State codes used: IDLE = 0, CLAMP = 10, DRILL_DN = 20, DRILL_UP = 30, UNCLAMP = 40, FAULT = 90.

**Example**

```plaintext
SECTION A - Initialisation
Rung A1
|--[ ]FirstScan--+--[MOV 0 -> State]
|                +--[MOV 0 -> Next_State]
|                +--[MOV 0 -> Prev_State]

SECTION B - Transition logic (reads State, writes Next_State)
Rung B0   Default: stay in current state (unconditional rung)
|--[MOV State -> Next_State]

Rung B1   IDLE -> CLAMP
|--[EQU State,0]--[ ]PB_Start--[ ]PartPresent--[ ]ClampOpen_LS--[ ]DrillTop_LS--[MOV 10 -> Next_State]

Rung B2   CLAMP -> DRILL_DN
|--[EQU State,10]--[ ]ClampClosed_LS--[MOV 20 -> Next_State]

Rung B3   DRILL_DN -> DRILL_UP
|--[EQU State,20]--[ ]DrillBottom_LS--[MOV 30 -> Next_State]

Rung B4   DRILL_UP -> UNCLAMP
|--[EQU State,30]--[ ]DrillTop_LS--[MOV 40 -> Next_State]

Rung B5   UNCLAMP -> IDLE
|--[EQU State,40]--[ ]ClampOpen_LS--[MOV 0 -> Next_State]

Rung B6   FAULT -> IDLE (operator reset, stop circuit healthy)
|--[EQU State,90]--[ ]PB_Reset--[ ]Stop_Healthy--[MOV 0 -> Next_State]

Rung B7   Fault trigger
|--[/]Stop_Healthy------+-------------------------------( )Fault_Trig
|--[ ]T_Clamp.DN--------+
|--[ ]T_DrillDn.DN------+
|--[ ]T_DrillUp.DN------+
|--[ ]T_Unclamp.DN------+

Rung B8   Global fault (highest priority, placed last)
|--[NEQ State,0]--[NEQ State,90]--[ ]Fault_Trig--[MOV 90 -> Next_State]

SECTION C - State update and decode
Rung C1   Detect and record a state change
|--[NEQ Next_State,State]--+--[MOV State -> Prev_State]
|                          +--( )State_Changed

Rung C2   Commit the new state
|--[MOV Next_State -> State]

Rung C3   Decode bits (for outputs, HMI, interlocks)
|--[EQU State,0]---------------( )S_IDLE
|--[EQU State,10]--------------( )S_CLAMP
|--[EQU State,20]--------------( )S_DRILL_DN
|--[EQU State,30]--------------( )S_DRILL_UP
|--[EQU State,40]--------------( )S_UNCLAMP
|--[EQU State,90]--------------( )S_FAULT

SECTION D - Step timers (enabled only by their own state)
Rung D1  |--[ ]S_CLAMP-----[TON T_Clamp   PRE 3000ms]
Rung D2  |--[ ]S_DRILL_DN--[TON T_DrillDn PRE 10000ms]
Rung D3  |--[ ]S_DRILL_UP--[TON T_DrillUp PRE 8000ms]
Rung D4  |--[ ]S_UNCLAMP---[TON T_Unclamp PRE 3000ms]

SECTION E - Outputs (Moore: functions of state bits only)
Rung E1   Clamp_SV
|--[ ]S_CLAMP-------+--( )Clamp_SV
|--[ ]S_DRILL_DN----+
|--[ ]S_DRILL_UP----+

Rung E2   DrillMotor
|--[ ]S_DRILL_DN----+--( )DrillMotor
|--[ ]S_DRILL_UP----+

Rung E3   DrillDown_SV
|--[ ]S_DRILL_DN-------( )DrillDown_SV

Rung E4   Fault_Lamp
|--[ ]S_FAULT----------( )Fault_Lamp
```

**Notes on Pattern 3**

- Each timer is enabled only while its state is active. When the state changes, the enabling rung goes false and the TON resets automatically. This holds for standard TON behavior; some platforms require an explicit reset instruction, so verify your platform's timer semantics.
- Timer `.DN` bits are read in Section B on the next scan, which adds one scan of latency to timeout detection.
- `State` is written only in Rung C2, so there is one writer. Output coils appear exactly once each, avoiding duplicate-coil conflicts.
- The extra `MOV` and `EQU` instructions add negligible scan time on typical controllers [Inference]; confirm on your target hardware for very fast scans.

**Output: one normal cycle and one fault**

| Step | Event | `State` | Outputs ON |
| --- | --- | --- | --- |
| 1 | Power-up, `FirstScan` | 0 (IDLE) | none |
| 2 | Part present, Start pressed | 10 (CLAMP) | `Clamp_SV` |
| 3 | `ClampClosed_LS` true | 20 (DRILL_DN) | `Clamp_SV`, `DrillMotor`, `DrillDown_SV` |
| 4 | `DrillBottom_LS` true | 30 (DRILL_UP) | `Clamp_SV`, `DrillMotor` |
| 5 | `DrillTop_LS` true | 40 (UNCLAMP) | none |
| 6 | `ClampOpen_LS` true | 0 (IDLE) | none |
| 7 | (alternate) `T_DrillDn.DN` after 10 s | 90 (FAULT) | `Fault_Lamp` |
| 8 | (alternate) Reset pressed with stop healthy | 0 (IDLE) | none |

### Structured Text Equivalent

The same architecture, expressed in IEC 61131-3 Structured Text for comparison:

```pascal
// Section B: transition logic
NextState := State;

CASE State OF
    0:  IF PB_Start AND PartPresent AND ClampOpen_LS AND DrillTop_LS THEN
            NextState := 10;
        END_IF;
    10: IF ClampClosed_LS THEN NextState := 20; END_IF;
    20: IF DrillBottom_LS THEN NextState := 30; END_IF;
    30: IF DrillTop_LS    THEN NextState := 40; END_IF;
    40: IF ClampOpen_LS   THEN NextState := 0;  END_IF;
    90: IF PB_Reset AND Stop_Healthy THEN NextState := 0; END_IF;
END_CASE;

// Global fault: highest priority
IF (State <> 0) AND (State <> 90) AND
   (NOT Stop_Healthy OR T_Clamp.Q OR T_DrillDn.Q OR T_DrillUp.Q OR T_Unclamp.Q) THEN
    NextState := 90;
END_IF;

// Section C: commit
State := NextState;
```

Ladder instructions can call or embed this logic on most IEC platforms, which is useful for large machines.

### Timers, Timeouts, and Watchdogs

- **Step timeout (watchdog):** Every state that waits for a field device must have a timeout, because a failed sensor, jammed actuator, or lost air supply would otherwise leave the machine waiting forever.
- **Minimum dwell/debounce:** An on-delay on a sensor input filters contact bounce before it is used as a transition condition.
- **Settle/dwell steps:** A state may exist only to wait, for example "hold clamp 500 ms" before drilling. This is cleaner than burying delays in transition guards.
- **Timer presets:** Choose presets from measured cycle times plus margin, for example nominal time $\times$ 1.5 to 2, and keep them in editable HMI parameters rather than hard-coded values.

### Fault Handling and Recovery

- Define a **safe output pattern** for the fault state. In the example all process outputs de-energize, but whether the clamp should release or hold the part depends on the application's risk assessment.
- Require an **explicit operator reset** to leave FAULT, and block the reset while the fault cause persists (for example, `Stop_Healthy` must be TRUE).
- Capture a **first-out indicator**: when entering FAULT, store the state that was active so maintenance knows where the machine failed. With Pattern 3, `Prev_State` captured in Rung C1 holds it. Copy it into a `Fault_Origin` register on entry to FAULT so a later change does not overwrite it.
- Decide whether recovery returns to IDLE or to a dedicated **homing/recovery state** that drives actuators to a known position. Returning directly to IDLE, as in this example, assumes the operator manually restores the machine to a safe starting condition.
- Standard PLC state-machine logic is **not a safety function**. Emergency stops, guarding, and light curtains require safety-rated devices and safety-rated logic designed to standards such as ISO 13849-1 or IEC 62061. The ladder FSM should monitor those circuits, not replace them.

### Initialization and Power-Cycle Behavior

- Use a **first-scan** signal to force the initial state. Names vary by platform: for example `S:FS` (Allen-Bradley), `SM0.1` (Siemens S7-200), `SM402` (Mitsubishi), and `P_First_Cycle` (Omron). Siemens S7-1200/1500 typically use a startup organization block (OB100). Verify the exact name and behavior in the vendor documentation.
- Decide per application whether state is **retentive** across power loss. Retentive state resumes mid-sequence, which risks resuming into unsafe motion. Non-retentive state restarts at IDLE, which may leave a part clamped or the head down. Many designs restart to IDLE or FAULT and require a recovery procedure.
- After a program download or mode change from STOP to RUN, confirm the state registers hold a valid value. Add a **range check** that sends any undefined `State` value to FAULT.

### Modes and Hierarchical State Machines

Real machines combine several FSMs:

- A **mode machine** (for example, Off, Manual, Auto, Fault) gates a **sequence machine** like the drilling cycle. In Manual, the sequence machine is held in IDLE and outputs are driven by operator buttons through separate interlocked rungs.
- **Parallel machines** control independent stations. Each has its own `State` register and exchanges *handshake bits* (for example, `Station1_Done`, `Station2_Ready`) rather than reading each other's state.
- **Sub-state machines** break a large state into detail. A parent state such as `PROCESSING` enables a child FSM that reports completion with a single done bit.

Keep each machine's `State` register writable only by its own logic, and let other logic request changes through command bits.

### Sequencer Instructions and Alternatives

- **Sequencer instructions** (for example, SQO/SQI/SQC on Allen-Bradley platforms) step through a table of output words using a step counter. They suit fixed, linear sequences and compact output patterns, but handle branching, retries, and complex fault logic poorly. Support and syntax vary by platform.
- **Sequential Function Chart (SFC)**, defined in IEC 61131-3 and based on GRAFCET (IEC 60848), models steps and transitions graphically and supports parallel branches. Siemens S7-GRAPH is a comparable vendor tool. These are often better than raw ladder for long sequences.
- **Structured Text `CASE`** (shown above) is compact for many states.
- Ladder remains the best choice when technicians who maintain the machine work primarily in ladder.

### Diagnostics and HMI

- Display the numeric `State`, a **state name text** (via lookup or HMI text list), and the **time in state**. A state timer's accumulated value provides the latter.
- Expose `Prev_State` and `Fault_Origin`.
- Provide **entry actions** using `State_Changed`. For example, a part counter increments once on the UNCLAMP to IDLE transition:

```plaintext
Rung  Count completed parts
|--[ ]State_Changed--[EQU State,0]--[EQU Prev_State,40]--[CTU Parts_Done]
```

- Do not allow the HMI to write `State` directly in production. If a "jump to step" function is needed for commissioning, route it through a protected, key-switch-enabled command bit that is consumed in the transition section.

### Testing and Commissioning

1. **Dry-run with outputs disabled** (or actuators disconnected) and force inputs to step through each transition. Confirm each state's outputs appear exactly as the state table specifies.
2. **Check each timeout** by withholding the expected sensor and confirming the machine reaches FAULT within the preset.
3. **Test the stop circuit** in every state, including IDLE and FAULT.
4. **Test illegal combinations**, such as both clamp sensors TRUE or Start held during a fault reset, and confirm there is no skipped state or runaway cycling.
5. **Verify power-cycle behavior** in each state against the retentive/non-retentive decision.
6. **Use online monitoring**: watch `State`, `Next_State`, and timer accumulators during live operation to confirm one transition per scan.

### Common Pitfalls

- **Duplicate coils:** Driving one output from several rungs causes last-rung-wins surprises. Drive each output once, from the state bits.
- **Multiple writers to `State`:** Only one commit instruction should write it.
- **Transitions on momentary inputs:** A push button pressed for less than one scan or released too early can be missed or double-counted. Use a latched request bit consumed by the transition.
- **Same-scan cascades:** These come from latch/unlatch rungs in the wrong order. Use Pattern 3 for cyclic sequences.
- **Missing timeouts:** The machine hangs silently in a waiting state.
- **Outputs evaluated before the state update:** The outputs lag the state by a scan.
- **Timer not resetting:** This occurs on platforms where timers retain accumulated time unless explicitly reset.
- **Dead states:** A state with no exit path under some input combination. Review the state table for completeness.
- **Undocumented state codes:** Always maintain a state table with codes, names, outputs, and transitions alongside the program.

### Design Checklist

- State table and diagram written before coding.
- Single-writer rule for `State` and each output.
- One transition per scan (next-state buffering) or documented ordering.
- Timeout on every waiting state.
- Fault state with safe outputs and explicit reset.
- First-scan initialization and range check on `State`.
- Outputs derived from state only (Moore).
- HMI shows state, state name, time in state, and fault origin.
- Safety functions implemented in safety-rated hardware or logic, not in the FSM.

**Key Points**

- A state machine in ladder is a disciplined way to model sequential control: one active state, explicit transitions, and outputs driven from state.
- One-hot latch/unlatch and seal-in patterns are intuitive but sensitive to rung order.
- Integer state with next-state buffering gives deterministic, one-transition-per-scan behavior and the simplest diagnostics.
- Timeouts, a fault state, and first-scan initialization turn a basic sequencer into a robust machine controller.

**Conclusion**

Choose the encoding and pattern to match the machine's complexity. Short linear sequences can use seal-in steps. Machines with branches, faults, or cycles are better served by the integer-state, next-state-buffered architecture. Always specify the FSM on paper first, then map each table row to exactly one transition rung.

**Related Topics**

- Sequential Function Chart (SFC) and GRAFCET
- Structured Text `CASE`-based state machines
- Sequencer and drum instructions (SQO, SQI, SQC)
- Manual/Auto mode management and interlocking
- Alarm handling, first-out annunciation, and fault recovery sequences
- Parallel and hierarchical state machines with handshaking
- Retentive memory and restart strategies
- Safety-rated logic and monitoring of safety circuits (ISO 13849-1, IEC 62061)
- HMI state visualization and step-through commissioning tools
- Simulation and automated testing of PLC state machines