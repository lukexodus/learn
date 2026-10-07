## Sequencer Instructions and State Machine Design


A **sequencer** is a control structure that steps a machine through an ordered series of states, changing outputs at each step and advancing when defined conditions are met. In PLCs, sequencing is implemented in two broad ways: **sequencer instructions** (table-driven, where output patterns are stored in arrays and a pointer selects the active row) and **state machines** (logic-driven, where a state variable and explicit transition conditions determine behavior). Both methods replace large amounts of ad hoc latch and timer logic with a structure that is predictable, diagnosable, and easy to modify.

Vendors provide dedicated sequencer instructions: Rockwell `SQO` (sequencer output), `SQI` (sequencer input), and `SQL` (sequencer load); Mitsubishi and Omron drum-style instructions (for example Omron `DRUM`); and Siemens `S7-GRAPH` for step-based sequencing. IEC 61131-3 has no table-driven sequencer instruction, but the same behavior is implemented with arrays, `CASE` statements, or Sequential Function Chart (SFC).

**Important note:** Instruction names, operand structures, mask handling, and power-up behavior differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Core Concepts

| Term | Meaning |
| --- | --- |
| State (step) | A stable condition of the machine in which a defined set of outputs applies |
| Transition | A condition or event that moves the machine from one state to another |
| State variable | Integer or enumeration holding the active state |
| Pointer (position) | Index into a sequencer table selecting the current row |
| Output word | Bit pattern written to outputs for the current step |
| Mask | Bit pattern selecting which bits of the word are affected |
| Initial state | State entered at power-up or reset |
| Fault state | State entered when an error is detected, with outputs in a safe condition |

**Key Points**

- A sequencer describes **what happens in order**; a state machine describes **what the machine is doing and what can happen next**.
- Every design needs a defined initial state, a defined reset path, and a defined response to faults.
- Only one state is active at a time in a simple state machine; concurrent behavior requires multiple state machines or SFC parallel branches.

### Formal State Machine Model

A finite state machine is defined by a set of states $S$, inputs $I$, outputs $O$, a transition function, and an output function.

Transition function:

$$s_{k+1} = \delta(s_k,\ i_k)$$

Two output models are used:

$$\text{Moore: } o_k = \lambda(s_k) \qquad \text{Mealy: } o_k = \lambda(s_k,\ i_k)$$

Moore outputs depend only on the current state, which makes them stable and glitch-free. Mealy outputs also depend on inputs and can react within the same scan, but they change when inputs change. PLC state machines usually favor the Moore model, because outputs derived from the state variable are easier to verify.



```
===MERMAID_DIAGRAM===
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: Start AND Ready
    Filling --> Heating: Level_High
    Filling --> Fault: Fill timeout
    Heating --> Holding: Temp_OK
    Holding --> Draining: Hold time elapsed
    Draining --> Idle: Level_Low
    Fault --> Idle: Reset
```

### Table-Driven Sequencers

#### Concept

A sequencer table stores one output pattern per step. A pointer selects the current row, the pattern is copied to the outputs (through a mask), and a step-advance event increments the pointer.

| Step | Output word (bits 3..0) | Meaning |
| --- | --- | --- |
| 0 | `0000` | Idle |
| 1 | `0001` | Valve A open |
| 2 | `0011` | Valve A and pump on |
| 3 | `0110` | Pump and heater on |
| 4 | `1000` | Drain valve open |

The next step is selected by:

$$p_{k+1} = \begin{cases} (p_k + 1) \bmod N & \text{if advance event} \\ p_k & \text{otherwise} \end{cases}$$

where $N$ is the number of steps. Outputs are written as:

$$Out = (Out \wedge \overline{Mask}) \vee (Word[p] \wedge Mask)$$

The mask leaves bits outside the sequencer's control unchanged.

#### Rockwell SQO, SQI, and SQL

| Instruction | Function |
| --- | --- |
| `SQO` | Moves the word at the current position to the destination through a mask, and increments the position when the rung goes false-to-true |
| `SQI` | Compares the word at the current position (through a mask) with an input word, giving TRUE when they match |
| `SQL` | Loads a value from a source into the current position of the array, for teach-mode programming |

Key `SQO` parameters and status bits:

| Parameter | Meaning |
| --- | --- |
| File | Array holding the output words |
| Mask | Bits allowed to change |
| Source / Destination | Word compared or written |
| Control | Structure with `.POS`, `.LEN`, `.EN`, `.DN`, `.ER` |
| Length | Number of steps |
| Position | Current step |

`.POS` holds the current step, `.LEN` the length, `.DN` is set when the sequencer completes the last step and wraps, and `.ER` reports an error such as an invalid position [Unverified: exact member semantics and step numbering (including whether step 0 is used) vary by controller family and software version].

Ladder form (text rendering):



```
|--[ Step_Advance ]--[ SQO File:=Seq_Table Mask:=16#000F Dest:=Out_Word
|                          Control:=Seq_Ctl Length:=5 Position:=1 ]--|
|--[ Seq_Ctl.DN ]----------------------------( Cycle_Complete )----|
|--[ Reset_Cmd ]------------------------------[ RES Seq_Ctl ]------|
```

The `SQO` advances on each rising edge of the rung condition. A separate edge (one-shot) is often used to make the advance event explicit.

#### Structured Text Equivalent



```
VAR
    Seq_Table  : ARRAY[0..4] OF WORD := [16#0000, 16#0001, 16#0003, 16#0006, 16#0008];
    Pos        : INT := 0;
    Adv_Edge   : R_TRIG;
    Out_Word   : WORD;
    Mask       : WORD := 16#000F;
END_VAR

Adv_Edge(CLK := Step_Advance);

IF Reset_Cmd THEN
    Pos := 0;
ELSIF Adv_Edge.Q THEN
    Pos := (Pos + 1) MOD 5;
END_IF;

Out_Word := (Out_Word AND NOT Mask) OR (Seq_Table[Pos] AND Mask);
```

#### Advantages and Limitations of Tables

| Advantages | Limitations |
| --- | --- |
| Compact for many outputs and steps | Hard to represent branching or alternative paths |
| Sequence changeable by editing data, not logic | Transition conditions are external and less visible |
| Suitable for teach-in and recipe-style operation | Poor diagnostics: table position rarely explains why the sequence is waiting |
| Fast execution | Concurrency and fault handling need extra logic |

Table sequencers suit strictly linear, output-pattern-driven processes such as traffic lights, indexing tables, and fixed cycles. Processes with decisions, timeouts, or recovery paths are usually better served by state machines or SFC.

### State Machine Implementation Methods

| Method | Description | Best for |
| --- | --- | --- |
| `CASE` with state variable | One integer or enum holds the active state | General sequences in Structured Text |
| One-hot flags | One Boolean per state | Ladder programs and parallel activity |
| Set/reset ladder | Each state has a self-holding rung | Legacy platforms, simple sequences |
| SFC | Graphical steps and transitions | Process and batch sequences |
| Table-driven | Pointer into a data table | Linear pattern sequences |

### State Machine in Structured Text

The recommended structure has three parts: transitions, state actions (outputs), and supervision. Outputs are derived from the state variable **outside** the transition logic, so they turn OFF automatically when the state changes.



```
TYPE E_State :
(
    IDLE     := 0,
    FILLING  := 10,
    HEATING  := 20,
    HOLDING  := 30,
    DRAINING := 40,
    FAULT    := 99
);
END_TYPE

VAR
    State       : E_State := IDLE;
    Prev_State  : E_State := IDLE;
    State_Timer : TON;
    State_Time  : TIME;
END_VAR

(* 1. State timer restarts on any state change *)
State_Timer(IN := (State = Prev_State), PT := T#24H);
State_Time := State_Timer.ET;
Prev_State := State;

(* 2. Transitions *)
CASE State OF
    IDLE:
        IF Start_Cmd AND Tank_Empty THEN
            State := FILLING;
        END_IF;

    FILLING:
        IF Level_High THEN
            State := HEATING;
        ELSIF State_Time >= T#120S THEN
            State := FAULT;
        END_IF;

    HEATING:
        IF Temp_OK THEN
            State := HOLDING;
        ELSIF State_Time >= T#600S THEN
            State := FAULT;
        END_IF;

    HOLDING:
        IF State_Time >= Hold_Time THEN
            State := DRAINING;
        END_IF;

    DRAINING:
        IF Level_Low THEN
            State := IDLE;
        END_IF;

    FAULT:
        IF Reset_Cmd THEN
            State := IDLE;
        END_IF;
END_CASE;

(* 3. Global override: emergency stop forces the fault state *)
IF E_Stop THEN
    State := FAULT;
END_IF;

(* 4. Outputs derived from state (Moore style) *)
Inlet_Valve  := (State = FILLING);
Heater       := (State = HEATING) OR (State = HOLDING);
Outlet_Valve := (State = DRAINING);
Alarm_Lamp   := (State = FAULT);
```

**Key Points**

- Using an enumeration instead of raw integers makes states self-documenting and lets the compiler catch invalid values on many platforms.
- Placing the emergency-stop override after the `CASE` statement gives it priority over normal transitions.
- Restarting `State_Timer` on state change reproduces the behavior of an SFC `Step.T` variable.
- Use `ELSIF` so that when several transition conditions could be TRUE, the priority is defined by order.

### Design of Transitions

Each transition needs a documented source state, condition, and destination state. A transition table is a useful design artifact:

| From | Condition | To | Notes |
| --- | --- | --- | --- |
| `IDLE` | `Start_Cmd AND Tank_Empty` | `FILLING` | Start permitted only when empty |
| `FILLING` | `Level_High` | `HEATING` | Normal completion |
| `FILLING` | `State_Time >= 120 s` | `FAULT` | Sensor or valve failure |
| `HEATING` | `Temp_OK` | `HOLDING` | Normal completion |
| `HEATING` | `State_Time >= 600 s` | `FAULT` | Heater failure |
| `HOLDING` | `State_Time >= Hold_Time` | `DRAINING` | Process timer |
| `DRAINING` | `Level_Low` | `IDLE` | Cycle complete |
| any | `E_Stop` | `FAULT` | Global override |
| `FAULT` | `Reset_Cmd` | `IDLE` | Operator acknowledgment |

Design rules:

- Base transitions on sensor feedback wherever possible, with time-based transitions reserved for real process requirements.
- Give every state that waits on field equipment a **timeout transition** to a fault state.
- Make transitions from the same state mutually exclusive, or define priority explicitly.
- Ensure every state has a path out, so the machine cannot become stuck without an alarm.

### One-Hot Step Flags in Ladder or ST

For platforms without `CASE` support, or where parallel activity is needed, each state is a Boolean. Each state is set by its entering transition and reset by any leaving transition:

$$X_n^{+} = \bigl(X_{n-1} \wedge R_{n-1,n}\bigr) \vee \bigl(X_n \wedge \overline{X_{n+1}}\bigr)$$



```
(* Compute all transition enables first from a consistent snapshot *)
T_start := S_Idle    AND Start_Cmd AND Tank_Empty;
T_fill  := S_Filling AND Level_High;
T_heat  := S_Heating AND Temp_OK;

(* Then update the flags *)
IF T_start THEN S_Idle    := FALSE; S_Filling := TRUE; END_IF;
IF T_fill  THEN S_Filling := FALSE; S_Heating := TRUE; END_IF;
IF T_heat  THEN S_Heating := FALSE; S_Holding := TRUE; END_IF;
```

Computing every enabling term before changing any flag preserves simultaneous-firing behavior and prevents a single scan from passing through two states (double stepping).

### Worked Example 1: Traffic Light Sequencer (Table-Driven)

Bits: `Red` = bit 0, `Yellow` = bit 1, `Green` = bit 2. Each step has a duration.

| Step | Word | Duration | Meaning |
| --- | --- | --- | --- |
| 0 | `001` | 30 s | Red |
| 1 | `100` | 25 s | Green |
| 2 | `010` | 5 s | Yellow |



```
VAR
    Pattern   : ARRAY[0..2] OF WORD := [16#0001, 16#0004, 16#0002];
    Duration  : ARRAY[0..2] OF TIME := [T#30S, T#25S, T#5S];
    Pos       : INT := 0;
    Step_TON  : TON;
    Lights    : WORD;
END_VAR

Step_TON(IN := Run AND NOT Step_TON.Q, PT := Duration[Pos]);

IF Step_TON.Q THEN
    Pos := (Pos + 1) MOD 3;
END_IF;

Lights := Pattern[Pos];
```

The timer restarts on each step because `IN` drops when `Q` goes TRUE. A `PT` change occurring at the same moment as the step change is handled differently by different runtimes [Unverified: verify timer preset handling on the target platform].

**Output**

| Time (s) | Pos | Lights |
| --- | --- | --- |
| 0 to 30 | 0 | Red |
| 30 to 55 | 1 | Green |
| 55 to 60 | 2 | Yellow |
| 60 | 0 | Red (cycle repeats) |

### Worked Example 2: Conveyor Sorting State Machine with Alternative Branch

States: `WAIT`, `CLASSIFY`, `BIN_A`, `BIN_B`, `SCRAP`.



```
CASE State OF
    WAIT:
        IF Part_Present THEN State := CLASSIFY; END_IF;

    CLASSIFY:
        IF Class_A THEN
            State := BIN_A;
        ELSIF Class_B THEN
            State := BIN_B;
        ELSIF State_Time >= T#2S THEN
            State := SCRAP;
        END_IF;

    BIN_A, BIN_B, SCRAP:
        IF Part_Cleared THEN State := WAIT; END_IF;
END_CASE;

Scanner     := (State = CLASSIFY);
Diverter_A  := (State = BIN_A);
Diverter_B  := (State = BIN_B);
Diverter_S  := (State = SCRAP);
```

Grouping the three exit states in one `CASE` branch is valid IEC syntax on most platforms, and it reduces duplication where behavior is identical.

### Modes, Hold, and Abort

Real machines require more than a forward sequence. A common structure separates a **mode layer** from the **sequence layer**:

| Layer | Responsibility |
| --- | --- |
| Mode / command layer | Auto, manual, hold, stop, abort, reset; decides whether the sequence may advance |
| Sequence layer | The step-by-step process state machine |
| Equipment layer | Individual valves, motors, and drives with interlocks |

A hold can be implemented by gating every transition:

$$cond'(T_i) = cond(T_i) \wedge \overline{Hold\_Cmd}$$

An abort forces the state variable to a safe state regardless of the active step, as with the `E_Stop` override above. Outputs derived from the state variable then return to safe values automatically.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Operator commands] --> B[Mode layer: Auto / Manual / Hold / Abort]
    B --> C[Sequence layer: state machine]
    C --> D[Equipment layer: interlocks and drivers]
    D --> E[Physical outputs]
    F[Field inputs] --> C
    F --> D
```

### State Machine Versus Table Sequencer Versus SFC

| Aspect | Table sequencer (`SQO`) | `CASE` state machine | SFC |
| --- | --- | --- | --- |
| Structure | Data table and pointer | Code with state variable | Graphical steps and transitions |
| Branching | Poor | Good | Good (selection branches) |
| Concurrency | Not supported | Needs extra state variables | Parallel branches |
| Diagnostics | Position number only | State name and time | Active step displayed online |
| Timeouts and faults | Added externally | Natural per state | Natural per step |
| Modifiability | Edit data | Edit code | Edit diagram |
| Portability | Vendor-specific instruction | High (standard ST) | Vendor-dependent editor |

### Retentive and Restart Behavior

- The state variable is lost at power loss unless declared retentive, in which case the machine resumes in the stored state.
- Resuming in a mid-cycle state can be unsafe if the physical process changed while power was off (for example a tank that drained). Many designs force a return to `IDLE` or a recovery state at power-up and require operator confirmation.
- Sequencer table positions (`.POS` in Rockwell) are typically retained only if the control structure is in retentive memory [Unverified: depends on controller and configuration].
- Table contents changed by teach-in (`SQL`) need retentive storage or an explicit save, or they revert after a download.

A safe pattern validates the stored state against the real process at startup:



```
IF First_Scan THEN
    IF NOT Tank_Empty THEN
        State := FAULT;        (* process not in a known condition *)
    ELSE
        State := IDLE;
    END_IF;
END_IF;
```

### Testing and Commissioning

| Test | Purpose |
| --- | --- |
| Walk-through by forcing inputs | Confirm each transition and each state's outputs |
| Timeout tests | Hold each awaited condition FALSE and verify the fault transition |
| Hold, stop, and abort from every state | Confirm safe outputs regardless of the active state |
| Invalid state injection | Force an out-of-range state value and verify recovery |
| Power-cycle tests | Verify defined restart behavior |
| Simultaneous input conditions | Confirm deterministic transition priority |
| Boundary timing | Apply conditions that are TRUE for exactly one scan |

Expose the state variable, state name, and `State_Time` on the HMI, since the active state and its awaited condition are the most useful diagnostics for operators.

### Design Guidelines

- Draw the state diagram and transition table before writing code.
- Use enumerations for states, with gaps in numbering (10, 20, 30) so states can be inserted later.
- Derive outputs from the state variable in one section of the program, so that each output has a single owner.
- Add a timeout and fault transition to every state that waits on field equipment.
- Provide a `CASE ... ELSE` branch that sends unexpected values to the fault state.
- Keep transition conditions free of side effects.
- Separate mode handling (auto, manual, hold, abort) from the step sequence.
- Define safe output states for every state and for power-up.
- Use SFC or one-hot flags when parallel activity is needed, rather than overloading a single state variable.
- Keep each state machine small and focused; compose larger behavior from several coordinated machines with defined handshake signals.
- Document each state's purpose, entry condition, outputs, and exit conditions.
- Keep safety functions in certified safety logic, not in the standard sequence.

### Common Pitfalls

- **Outputs assigned inside transitions**: outputs stay ON after the state changes unless explicitly cleared.
- **Multiple writers to one output**: several code locations or state machines drive the same output, giving last-write-wins conflicts.
- **Missing timeouts**: the sequence stalls indefinitely when a sensor fails.
- **Stuck states**: no exit path for some input combination.
- **Double stepping**: two transitions traversed in one scan because enabling terms were computed after earlier state updates.
- **Overlapping conditions**: several transitions from the same state TRUE at once, giving order-dependent behavior.
- **Level used as advance event**: a table sequencer stepping repeatedly because the advance condition is a level rather than an edge.
- **Unsafe resume after power loss**: a retentive state variable restarting the machine mid-cycle without verification.
- **Table position drift**: pointer and physical machine out of step after a fault, with no resynchronization.
- **Unreachable or unhandled states**: enumeration values without a `CASE` branch.
- **Assuming portability**: `SQO` and `DRUM` semantics, mask handling, and position numbering differ across vendors.

**Conclusion**

Sequencing can be implemented with table-driven instructions or with explicit state machines. Table sequencers such as `SQO` are compact and easy to modify for strictly linear output patterns, while state machines and SFC provide clear transitions, timeouts, branching, and diagnostics for processes with decisions and fault handling. Reliable designs start from a state diagram and transition table, derive outputs from the state variable in one place, add timeouts and a fault state, separate mode handling from the sequence, define restart behavior deliberately, and test every transition, including abort and hold from each state. Because instruction semantics and retentive behavior vary by vendor, sequencing logic should be verified on the target platform.

### Related Topics

- Sequential Function Chart steps, transitions, and actions
- Parallel and alternative branching in SFC
- Converting between SFC and other languages
- On-delay, off-delay, and retentive timers
- Up, down, and up/down counters
- One-shot and pulse logic
- ISA-88 batch phases and state models
- Retentive memory and restart behavior