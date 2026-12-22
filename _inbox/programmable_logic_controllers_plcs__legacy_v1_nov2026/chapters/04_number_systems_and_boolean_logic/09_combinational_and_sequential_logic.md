## Combinational and Sequential Logic


Digital logic divides into two fundamental classes. Combinational logic produces outputs that depend only on the present values of its inputs, so the same inputs always give the same output. Sequential logic produces outputs that depend on the present inputs and on stored state, which records what happened earlier. In a PLC, interlocks, permissives, and alarm combinations are combinational, while seal-in circuits, latches, timers, counters, edge detectors, and state machines are sequential. Recognizing which class a piece of logic belongs to determines how it is specified (a truth table or a state table), how it is simplified, how it is tested, and where it can fail.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Combinational logic | Output is a pure function of the current inputs: $Y = f(X)$ |
| Sequential logic | Output depends on current inputs and stored state: $Y = f(X, Q)$ |
| State | The stored information (one or more bits) that summarizes past behavior |
| Next state | The state value the logic will hold after the next evaluation |
| Memory element | A device or instruction that retains a bit across evaluations (latch, flip-flop, retentive tag) |
| Feedback | An output routed back as an input, which is the mechanism that creates memory |
| Level-sensitive | Responds to the input value while it is at a given level |
| Edge-sensitive | Responds only to the transition of an input (0 to 1 or 1 to 0) |
| Dominance | Which input wins when both Set and Reset are active at once |
| Scan | One cycle of reading inputs, executing the program, and writing outputs |
| Retentive | Holds its value through a power cycle or a stop-to-run transition (platform and configuration dependent) |

### Combinational Logic

A combinational function has no memory. Its truth table lists every input combination and the resulting output, and nothing else is needed to predict the output.

$$Y = f(A, B, C, \ldots)$$

**Characteristics:**

- No dependence on previous outputs or previous inputs.
- Fully described by a truth table, Boolean expression, or ladder and function block network without feedback.
- Output changes as soon as the logic is re-evaluated after an input change (within a PLC, at the next scan evaluation of that logic).
- Can be simplified with Boolean algebra and Karnaugh maps.

**Common combinational building blocks:**

| Block | Function | PLC use |
| --- | --- | --- |
| AND / OR / NOT networks | Basic gating | Permissives, interlocks |
| Decoder ($n$ inputs to $2^n$ outputs) | One output active per input code | Selector switch decoding, address select |
| Encoder | Active input to a binary code | Priority fault code |
| Multiplexer (MUX) | Select one of several inputs | `SEL`, `MUX` functions for setpoint selection |
| Comparator | Equality or magnitude comparison | `EQ`, `GT`, `LT` instructions |
| Adder | Binary addition | Arithmetic instructions |
| Parity generator/checker | XOR tree | Data validation |

**Example 1: Start permissive (combinational).**

A conveyor may start only when guards are closed, air pressure is adequate, and no fault is active.

$$StartOK = Guard \cdot Air \cdot \overline{Fault}$$

| Guard | Air | Fault | StartOK |
| --- | --- | --- | --- |
| 0 | X | X | 0 |
| X | 0 | X | 0 |
| X | X | 1 | 0 |
| 1 | 1 | 0 | 1 |

```iecst
StartOK := Guard AND Air AND NOT Fault;
```

**Output:** `StartOK` is TRUE only when all three conditions are satisfied. It carries no memory, so it follows the inputs on every evaluation.

**Example 2: Priority encoder for alarm code.**

Three alarms with priority $A_3 > A_2 > A_1$. The code reports the highest-priority active alarm.

| $A_3$ | $A_2$ | $A_1$ | Code |
| --- | --- | --- | --- |
| 1 | X | X | 3 |
| 0 | 1 | X | 2 |
| 0 | 0 | 1 | 1 |
| 0 | 0 | 0 | 0 |

```iecst
IF A3 THEN
    AlarmCode := 3;
ELSIF A2 THEN
    AlarmCode := 2;
ELSIF A1 THEN
    AlarmCode := 1;
ELSE
    AlarmCode := 0;
END_IF;
```

Every branch assigns `AlarmCode`, so the result depends only on the current inputs. An `IF` without an `ELSE` that leaves a variable unassigned would make that variable hold its old value, which turns a combinational function into an unintended sequential one.

### Sequential Logic

A sequential function remembers. Its output depends on the current inputs and on a state variable produced by earlier events.

$$Y = f(X, Q) \qquad Q_{next} = g(X, Q)$$

**Characteristics:**

- Contains a memory element or feedback path.
- Requires a state table (or a truth table that includes the previous state as an input) for complete specification.
- Behavior depends on history, so the same inputs can give different outputs at different times.
- Must define an initial state (power-up or first-scan value).

#### Why Feedback Creates Memory

If an output is used as one of its own inputs, the logic can hold its value after the original cause disappears. A seal-in (holding) circuit is the simplest example.

$$Motor_{next} = (Start + Motor) \cdot Stop \cdot OL$$

Here `Stop` and `OL` are wired so that 1 means healthy (the usual fail-safe practice with normally closed field devices).

| Start | Stop | OL | Motor (previous) | Motor (next) | Comment |
| --- | --- | --- | --- | --- | --- |
| 0 | 1 | 1 | 0 | 0 | Idle |
| 1 | 1 | 1 | 0 | 1 | Start pressed |
| 0 | 1 | 1 | 1 | 1 | Held by seal-in |
| X | 0 | X | X | 0 | Stop dominates |
| X | X | 0 | X | 0 | Overload trips |

Because the previous Motor value is an input, this is sequential. Ladder form (raw text sketch):

```plaintext
|--+--[ Start ]--+--[ Stop ]--[ OL ]------( Motor )--|
|  |             |
|  +--[ Motor ]--+
```

### Combinational vs Sequential: Direct Comparison

| Property | Combinational | Sequential |
| --- | --- | --- |
| Output depends on | Present inputs only | Present inputs and stored state |
| Memory | None | Yes |
| Feedback | Absent | Present (explicit or inside a memory block) |
| Specification | Truth table | State table or state diagram |
| Simplification tools | Boolean algebra, K-maps | K-maps on next-state logic, state minimization |
| Testing | Check each input row | Check sequences and transitions, including initial state |
| PLC examples | Interlocks, permissives, decoders, comparators | Latches, seal-ins, timers, counters, edge detection, sequences |
| Typical failure | Wrong logic or polarity | Wrong state after power-up, stuck state, missed event |

```mermaid
flowchart LR
    subgraph COMB["Combinational logic"]
        I1["Inputs X"] --> F1["Logic f"]
        F1 --> O1["Outputs Y"]
    end
    subgraph SEQ["Sequential logic"]
        I2["Inputs X"] --> F2["Next-state and output logic"]
        F2 --> O2["Outputs Y"]
        F2 --> M["Memory: state Q"]
        M -->|"feedback"| F2
    end
```

### Memory Elements

#### SR Latch and RS Latch

A latch stores one bit using Set and Reset inputs. When both are inactive, the output holds. The two IEC 61131-3 function blocks differ in which input wins when both are active.

| Block | Inputs | Output equation | Both active |
| --- | --- | --- | --- |
| `SR` (set dominant) | `S1`, `R` | $Q1 = S1 + (\overline{R} \cdot Q1_{prev})$ | Output = 1 |
| `RS` (reset dominant) | `S`, `R1` | $Q1 = \overline{R1} \cdot (S + Q1_{prev})$ | Output = 0 |

Truth (state) table for a reset-dominant latch:

| S | R1 | $Q1_{prev}$ | $Q1_{next}$ | Action |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | Hold |
| 0 | 0 | 1 | 1 | Hold |
| 1 | 0 | 0 | 1 | Set |
| 1 | 0 | 1 | 1 | Set |
| 0 | 1 | 0 | 0 | Reset |
| 0 | 1 | 1 | 0 | Reset |
| 1 | 1 | X | 0 | Reset wins |

```iecst
VAR
    Latch : RS;
END_VAR

Latch(SET := StartCmd, RESET1 := StopCmd OR Fault);
RunRequest := Latch.Q1;
```

Parameter names differ between vendors (for example `SET` and `RESET1` in some environments), so check the target library. Reset-dominant latches are generally preferred for stop and fault functions so that a start command cannot override a stop.

#### Set/Reset (Latch/Unlatch) Coils

Many ladder platforms provide set and reset output instructions (often drawn as `(S)` and `(R)`, or `OTL` and `OTU` on some platforms). The bit stays set until a reset instruction executes.

```plaintext
|--[ Start ]-------------------( S )-- Motor --|
|--[ Stop ]--------------------( R )-- Motor --|
```

When the reset rung is placed after the set rung in the program, reset takes effect last in the scan and so behaves as reset dominant. The reverse order gives set dominance. This ordering effect is platform and implementation dependent, so confirm it for the target PLC.

#### Flip-Flop Types (Concept)

| Type | Behavior | PLC counterpart |
| --- | --- | --- |
| SR | Set and Reset | `SR`, `RS` blocks, latch/unlatch coils |
| D (data) | Captures input at a clock edge | Variable copy on a rising edge |
| T (toggle) | Changes state on each clock edge | Toggle on `R_TRIG` |
| JK | Set, reset, hold, or toggle | Rarely used directly |

**Example 3: T flip-flop for a push-on / push-off function.**

```iecst
VAR
    PB       : BOOL;      // momentary pushbutton
    PBEdge   : R_TRIG;
    Running  : BOOL;
END_VAR

PBEdge(CLK := PB);
IF PBEdge.Q THEN
    Running := NOT Running;
END_IF;
```

**Output:** Each press of `PB` toggles `Running`. Without the edge detector, `Running` would toggle on every scan while the button is held, so the edge sensitivity is essential.

### Edge Detection

Edge detection converts a level into a single-scan pulse by comparing the present value to the previous scan's value, which is stored state.

$$Rising = A \cdot \overline{A_{prev}} \qquad Falling = \overline{A} \cdot A_{prev}$$

| Block | Output TRUE when |
| --- | --- |
| `R_TRIG` | `CLK` changes from FALSE to TRUE |
| `F_TRIG` | `CLK` changes from TRUE to FALSE |

Edge detectors are sequential because each instance holds the previous input value. Each edge-detecting function block instance must be used for one signal only, since sharing an instance between signals corrupts its stored history.

### Timers and Counters as Sequential Elements

| Element | Stored state | Behavior |
| --- | --- | --- |
| `TON` (on-delay) | Elapsed time | `Q` goes TRUE after `IN` has been TRUE for the preset time `PT` |
| `TOF` (off-delay) | Elapsed time | `Q` stays TRUE for `PT` after `IN` goes FALSE |
| `TP` (pulse) | Elapsed time | `Q` is TRUE for exactly `PT` after a rising edge on `IN` |
| `CTU` (count up) | Count value | Increments on each rising edge of `CU` |
| `CTD` (count down) | Count value | Decrements on each rising edge of `CD` |
| `CTUD` (up/down) | Count value | Both directions |

**Example 4: Debounced start with on-delay.**

```iecst
VAR
    tDebounce : TON;
END_VAR

tDebounce(IN := RawInput, PT := T#50MS);
CleanInput := tDebounce.Q;
```

**Output:** `CleanInput` becomes TRUE only after `RawInput` has remained TRUE for 50 ms. The timer's elapsed time is the state, so the output depends on history and not on the present input alone.

**Example 5: Parts counter with reset.**

```iecst
VAR
    cPart : CTU;
END_VAR

cPart(CU := PartSensor, RESET := ResetBtn, PV := 100);
BatchFull := cPart.Q;
```

`CTU` counts rising edges internally, and `Q` becomes TRUE when the count reaches the preset `PV`. Reset behavior and the available reset parameters vary by platform.

### Finite State Machines

A finite state machine (FSM) formalizes sequential logic. It has a finite set of states, a rule for the next state, and outputs determined by the state (Moore model) or by the state and inputs (Mealy model).

$$S_{next} = g(S, X) \qquad Y = h(S) \;\;\text{(Moore)} \quad\text{or}\quad Y = h(S, X) \;\;\text{(Mealy)}$$

| Model | Output depends on | Typical PLC style |
| --- | --- | --- |
| Moore | State only | Common for sequences where each step drives fixed outputs |
| Mealy | State and inputs | Outputs that react directly to inputs within a state |

**Number of state bits.** The minimum number of memory bits $n$ for $N$ states satisfies:

$$n = \lceil \log_2 N \rceil$$

**Example 6: Fill-and-mix sequence.**

States: Idle (0), Fill (1), Mix (2), Drain (3).

State table:

| State | Condition | Next state | Outputs (Moore) |
| --- | --- | --- | --- |
| Idle | `StartCmd` | Fill | All off |
| Fill | `LevelHigh` | Mix | `InletValve` on |
| Mix | `MixDone` (timer elapsed) | Drain | `Mixer` on |
| Drain | `LevelLow` | Idle | `OutletValve` on |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill: StartCmd
    Fill --> Mix: LevelHigh
    Mix --> Drain: MixDone
    Drain --> Idle: LevelLow
```

```iecst
TYPE E_State : (Idle := 0, Fill := 1, Mix := 2, Drain := 3); END_TYPE

VAR
    State    : E_State := E_State.Idle;
    tMix     : TON;
    StartCmd, LevelHigh, LevelLow : BOOL;
    InletValve, Mixer, OutletValve : BOOL;
END_VAR

// Timer runs while in Mix state
tMix(IN := (State = E_State.Mix), PT := T#30S);

// Next-state logic
CASE State OF
    E_State.Idle:
        IF StartCmd THEN State := E_State.Fill; END_IF;
    E_State.Fill:
        IF LevelHigh THEN State := E_State.Mix; END_IF;
    E_State.Mix:
        IF tMix.Q THEN State := E_State.Drain; END_IF;
    E_State.Drain:
        IF LevelLow THEN State := E_State.Idle; END_IF;
END_CASE;

// Output logic (Moore: outputs depend on state only)
InletValve  := (State = E_State.Fill);
Mixer       := (State = E_State.Mix);
OutletValve := (State = E_State.Drain);
```

**Output:** Outputs are derived from the state in a separate block after the next-state logic, so the actuator commands are always consistent with the current state and are never driven from two places. Enumerated-type syntax (for example whether the type name must prefix the value) varies by IDE.

**Design guidelines for state machines:**

- Assign every output in exactly one place (the output logic section), based on state.
- Define a safe initial state, and a defined recovery path from every state to a safe state when a fault occurs.
- Include a timeout or fault transition in any state that waits for a field signal.
- Avoid driving the same output coil from several rungs or branches.
- Use enumerations rather than unnamed numbers for states.
- Sequential Function Chart (SFC) is the IEC 61131-3 graphical language intended for this kind of step-and-transition logic.

### Scan-Cycle Effects on Sequential Logic

A PLC evaluates its program once per scan, so memory behavior is tied to the order of evaluation.

```mermaid
flowchart TD
    A["Read inputs into input image"] --> B["Execute program in order"]
    B --> C["Write output image to outputs"]
    C --> D["Housekeeping and communications"]
    D --> A
```

Typical consequences (details vary by platform and configuration):

- Inputs are usually frozen for the duration of the program scan, so a pulse shorter than the scan time can be missed entirely. Use input filters, fast interrupt inputs, or hardware latching for very short signals.
- A value written later in the scan is seen with its new value by logic that follows it, and with the previous scan's value by logic that precedes it. [Inference] This is the general behavior of sequentially executed programs, but implementation details differ.
- In a state machine, if a state changes partway through the program, rungs that run after the change may see the new state in the same scan while earlier rungs did not. Placing next-state logic in one block and output logic after it makes behavior predictable.
- Set/reset and latch behavior depends on rung order when both conditions are active in the same scan.

**Example 7: Order dependence.**

```iecst
// Program order A: reset is last, so reset dominates
Motor := Motor OR Start;
Motor := Motor AND NOT Stop;

// Program order B: set is last, so set dominates
Motor := Motor AND NOT Stop;
Motor := Motor OR Start;
```

**Output:** With `Start` and `Stop` both TRUE, order A leaves `Motor` FALSE and order B leaves `Motor` TRUE. The two versions have the same expressions but different behavior, which shows why dominance should be stated explicitly in the specification.

### Initial State, Power-Up, and Retention

| Topic | Guidance |
| --- | --- |
| Initial values | Declare an initial value for every state variable, so the first scan starts from a defined state |
| First-scan handling | Use a first-scan flag or init routine to force known states after a program download or cold start (the flag name and availability vary by platform) |
| Retentive memory | Mark only the data that must survive power loss (counters, recipes, sequence step) as retentive |
| Restart behavior | After a power cycle, a retained "motor running" latch could restart equipment unexpectedly, so safety-relevant outputs should normally require a fresh start command |
| Stop-to-run transition | Decide explicitly which tags keep or reset their values, because defaults differ by platform |

**Example 8: Safe restart.**

```iecst
// Do not allow a retained run state to restart the motor after power-up
IF FirstScan THEN
    RunLatch := FALSE;
END_IF;
```

Restart behavior of equipment is a risk assessment matter, and safety-related restart interlocks should use certified safety components and the applicable machine safety standards.

### Converting Between the Two Views

A sequential circuit can be viewed as combinational logic plus memory. The memory holds the state, and the combinational block computes the next state and the outputs from the state and the inputs.

**Example 9: Analyzing a seal-in circuit as combinational logic plus memory.**

- State variable: $Q$ (the motor latch).
- Next-state logic (combinational): $Q_{next} = (Start + Q) \cdot Stop \cdot OL$.
- Output: $Motor = Q$.

Because the next-state logic is purely combinational, it can be simplified with a K-map by treating $Q$ as an ordinary input variable.

| Start | Stop | OL | $Q$ | $Q_{next}$ |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Output:** Only three rows produce $Q_{next}=1$: (Start=0, Stop=1, OL=1, Q=1), (Start=1, Stop=1, OL=1, Q=0), and (Start=1, Stop=1, OL=1, Q=1). These are exactly the rows where $Stop \cdot OL = 1$ and $(Start + Q) = 1$, confirming the expression.

### Common Sequential Patterns

| Pattern | Description | Typical implementation |
| --- | --- | --- |
| Seal-in (holding) | Maintains an output after a momentary start | Output contact in parallel with start |
| Latch with reset dominance | Stores a fault or run request until cleared | `RS` block |
| One-shot | Produces a single-scan pulse on an event | `R_TRIG` or `F_TRIG` |
| Toggle | Alternates state on each pulse | Edge detector plus `NOT` |
| Delay on/off | Delays an event | `TON`, `TOF` |
| Interlocked sequence | Steps in a fixed order | State machine or SFC |
| Alarm with acknowledge | Alarm latched until acknowledged and cleared | Latch plus edge-detected acknowledge |
| Shift register | Moves data along a chain of bits per trigger | Bit shift instruction or array loop |
| Ring/step counter | One active bit rotates through positions | Shift or counter plus decoder |

**Example 10: Latched alarm with acknowledge.**

Requirements: the alarm latches when the condition occurs, the horn sounds until acknowledged, and the alarm lamp stays on until the condition has cleared and been acknowledged.

```iecst
VAR
    Cond, AckBtn, Reset : BOOL;
    AlarmLatch : RS;
    AckEdge    : R_TRIG;
    Acked      : BOOL;
    Horn, Lamp : BOOL;
END_VAR

AckEdge(CLK := AckBtn);

// Latch alarm when condition occurs; reset only if condition is gone and acknowledged
AlarmLatch(SET := Cond, RESET1 := Reset AND NOT Cond);
Lamp := AlarmLatch.Q1;

// Acknowledge state: set on ack edge, cleared when alarm clears
IF AckEdge.Q AND AlarmLatch.Q1 THEN
    Acked := TRUE;
END_IF;
IF NOT AlarmLatch.Q1 THEN
    Acked := FALSE;
END_IF;

Horn := AlarmLatch.Q1 AND NOT Acked;
```

**Output:** The horn sounds from the moment the alarm latches until the operator presses acknowledge. The lamp remains on until `Reset` is applied with the condition cleared. Both the latch and the `Acked` flag are state, so the outputs depend on the history of events. Alarm handling in real systems often follows a defined alarm management standard, and the sequence here is one common simplified form.

### Testing Combinational and Sequential Logic

| Logic type | Test approach |
| --- | --- |
| Combinational | Test all $2^n$ input rows where practical, or all boundary and corner rows for larger functions |
| Sequential | Test sequences: initial state, every transition, held inputs, simultaneous Set and Reset, repeated events, power cycle, and stop-to-run |
| State machine | Verify every state, every transition (including fault and timeout transitions), and that no state is unreachable or a dead end |
| Timers and counters | Verify preset boundary, reset during timing, and input toggling faster than the preset |

Techniques include forcing inputs, using simulation, logging state transitions with timestamps, and keeping a written test table. Forcing I/O on a live machine can create hazards, so follow site procedures.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Output stays on after the cause is gone | Unintended memory (an `IF` with no `ELSE`, or a latch with no reset path) | Make every branch assign the output, or add the reset path |
| Output chatters or oscillates | Feedback without stable latching, or two rungs driving one coil | Search the cross-reference for multiple writers |
| Toggle or counter changes every scan | Level used where an edge was needed | Add `R_TRIG` or `F_TRIG` on the input |
| Edge detector misses events or triggers on the wrong signal | One edge block shared between signals, or a pulse shorter than the scan | Use one instance per signal, and check input filter and scan time |
| Latch behaves differently when rungs are reordered | Set/reset dominance depends on order | Use `RS` or `SR` blocks, or state the order requirement |
| Machine restarts after power loss | Retentive run latch | Clear run states at startup |
| State machine stuck | Missing transition or a field signal that never arrives | Add timeout and fault transitions |
| Outputs glitch during state change | Outputs derived from several places, or computed before the state updates | Compute outputs once, after next-state logic |
| Timer never completes | Input drops before the preset elapses, or timer instance is reused | Check `IN` continuity and use unique instances |
| Counter reaches wrong value | Sensor bounce or double-counting | Debounce the input or use a hardware filter |
| Unexpected state after download | No initial value defined, or retained values differ | Declare initial values and test cold start |
| Truth table does not predict behavior | Previous state was not included | Add the stored bit as an input column |

### Best Practices

- Decide for each function whether it is combinational or sequential before writing it, and document the stored state of every sequential function.
- Keep combinational logic free of hidden memory, and assign every output in every branch.
- Use standard blocks (`RS`, `SR`, `R_TRIG`, `F_TRIG`, `TON`) instead of improvised feedback when they fit, and prefer reset dominance for stop and fault functions.
- Use edge detection for events (button presses, counts), and level logic for conditions.
- Write each output coil or variable in one place only.
- Use state machines or SFC for ordered sequences, with a defined initial state, fault recovery, and timeouts.
- Declare initial values, and choose retentive variables deliberately.
- Specify and test Set/Reset priority, power-up, and restart behavior explicitly.
- Keep safety functions in certified safety hardware or safety-rated function blocks, following the applicable standards.
- Record truth tables, state tables, and state diagrams with the program documentation.

**Key Points**

- Combinational logic depends only on present inputs, while sequential logic also depends on stored state, created by feedback or memory blocks.
- A truth table specifies combinational logic completely, and a sequential function needs a state table that includes the previous state.
- Seal-in circuits, latches, edge detectors, timers, counters, and state machines are sequential, and interlocks, decoders, and comparators are combinational.
- `SR` is set dominant and `RS` is reset dominant, and reset dominance is generally preferred for stop and fault functions.
- Edge detection requires stored previous-scan state, and each detector instance should serve one signal.
- A finite state machine needs $\lceil \log_2 N \rceil$ state bits for $N$ states, with next-state logic separated from output logic.
- Scan order, initial values, and retention settings strongly affect sequential behavior and vary by platform.
- An `IF` without an `ELSE`, or an output written from several places, can silently turn combinational logic into unintended memory or conflicts.

**Conclusion**

Separating combinational logic from sequential logic gives PLC programmers a clear way to specify, simplify, and test control behavior. Combinational functions are verified row by row against a truth table, while sequential functions must be verified across sequences of events, from a defined initial state, with explicit priority rules and safe restart behavior. Treating a sequential circuit as combinational next-state logic plus memory lets the same Boolean tools apply to both.

**Related Topics**

- Boolean Algebra and Truth Tables
- Logic Simplification and Karnaugh Maps
- Latches, Flip-Flops, and Set/Reset Instructions
- Edge Detection with R_TRIG and F_TRIG
- Timers and Counters
- State Machines and Sequential Function Charts
- Retentive Memory and Power-Cycle Behavior
- PLC Scan Cycle and Execution Order
- Safety Logic and Safety-Rated Controllers