## Rising-Edge and Falling-Edge Detection Instructions


### Overview

An **edge** is a change in the state of a Boolean signal between two consecutive evaluations. A **rising edge** (positive transition) is a change from FALSE to TRUE. A **falling edge** (negative transition) is a change from TRUE to FALSE. **Edge detection** converts a held level into a **one-scan pulse**: the output is TRUE for exactly one scan of the owning task when the transition is observed, and FALSE otherwise.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Because a PLC only samples signals once per scan, an edge is detected by comparing the value seen in the current scan with a stored value from the previous scan. In **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, edge detection is available as transition-sensing contacts, transition-sensing coils, and the standard function blocks `R_TRIG` and `F_TRIG`.

**Key Points**

- Edge detection needs **memory**: each detector stores the previous value of its input, so every detector instance owns its own state.
- The output pulse lasts one scan, regardless of how long the input stays in its new state.
- Edges shorter than the scan time may never be sampled. Edge detection cannot detect what the scan did not observe.
- Symbols, instruction names, and how the previous-value memory is allocated vary by vendor. Behavior and syntax may vary by product and version.

### Why Edge Detection Is Needed

Level-based logic acts on every scan in which a condition is TRUE. Many actions must happen **once per event**, not once per scan.

| Task | Problem Without Edge Detection | Solution With Edge Detection |
| --- | --- | --- |
| Count parts on a conveyor | A counter incremented by a level input adds one count every scan while the part blocks the sensor | Count on the rising edge only |
| Toggle a state with a pushbutton | The state flips every scan while the button is held | Toggle on the rising edge only |
| Log or send a message on a fault | The message is sent repeatedly | Trigger on the rising edge of the fault |
| Detect the end of a cycle | Only the level "done" is available | Use the rising or falling edge of the relevant signal |
| Trigger a one-shot action | The action repeats each scan | Use a one-scan pulse |

### Edge Detection Elements

| Element | Common Symbol | Output TRUE For One Scan When |
| --- | --- | --- |
| Positive transition-sensing contact | `--[P]--` | Its variable changes FALSE to TRUE |
| Negative transition-sensing contact | `--[N]--` | Its variable changes TRUE to FALSE |
| Positive transition-sensing coil | `--(P)--` | The rung power flow changes FALSE to TRUE |
| Negative transition-sensing coil | `--(N)--` | The rung power flow changes TRUE to FALSE |
| `R_TRIG` function block | Box with `CLK` and `Q` | `CLK` changes FALSE to TRUE |
| `F_TRIG` function block | Box with `CLK` and `Q` | `CLK` changes TRUE to FALSE |

Some environments use different names, for example "one-shot rising" (ONS) and "one-shot falling" (OSF) in Rockwell-style tools, or edge instructions that require a separate memory bit in Siemens-style tools. [Unverified: exact symbols, mnemonics, and memory-bit requirements depend on the tool and version.]

### Standard Function Blocks: `R_TRIG` and `F_TRIG`

The standard defines both blocks with one input and one output.

| Block | Input | Output | Behavior |
| --- | --- | --- | --- |
| `R_TRIG` | `CLK : BOOL` | `Q : BOOL` | `Q` is TRUE for one execution when `CLK` goes FALSE to TRUE |
| `F_TRIG` | `CLK : BOOL` | `Q : BOOL` | `Q` is TRUE for one execution when `CLK` goes TRUE to FALSE |

Reference behavior, with $CLK_{n}$ as the current input and $M$ as the stored previous value:

$$Q_{R\_TRIG} = CLK_{n} \land \lnot M \qquad Q_{F\_TRIG} = \lnot CLK_{n} \land M$$



$$M \leftarrow CLK_{n} \quad \text{(updated at the end of each execution)}$$

```iecst
FUNCTION_BLOCK R_TRIG
VAR_INPUT
    CLK : BOOL;
END_VAR
VAR_OUTPUT
    Q   : BOOL;
END_VAR
VAR
    M   : BOOL := FALSE;
END_VAR

Q := CLK AND NOT M;
M := CLK;
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK F_TRIG
VAR_INPUT
    CLK : BOOL;
END_VAR
VAR_OUTPUT
    Q   : BOOL;
END_VAR
VAR
    M   : BOOL := TRUE;
END_VAR

Q := NOT CLK AND NOT M;
M := NOT CLK;
END_FUNCTION_BLOCK
```

[Unverified: internal implementations and initial memory values differ between vendors, and this affects first-scan behavior. The listings above show a typical reference formulation.]

A **function block** is the standard's stateful reusable Program Organization Unit (POU): each instance, declared as a variable, owns its own copy of internal data such as `M`. This is why each edge detector must be its own instance.

### Timing Behavior

```mermaid
sequenceDiagram
    participant S as Scan
    participant I as Input CLK
    participant M as Stored M
    participant R as R_TRIG Q
    S->>I: Scan 1: CLK = FALSE
    Note over M,R: Q = FALSE, M becomes FALSE
    S->>I: Scan 2: CLK = TRUE
    Note over M,R: Q = TRUE (CLK and not M), M becomes TRUE
    S->>I: Scan 3: CLK = TRUE
    Note over M,R: Q = FALSE (M already TRUE)
    S->>I: Scan 4: CLK = FALSE
    Note over M,R: Q = FALSE, M becomes FALSE
```

**Output (scan-by-scan)**

| Scan | CLK | R_TRIG.Q | F_TRIG.Q | Explanation |
| --- | --- | --- | --- | --- |
| 1 | FALSE | FALSE | FALSE | Idle |
| 2 | TRUE | TRUE | FALSE | Rising edge observed |
| 3 | TRUE | FALSE | FALSE | Input held, no new edge |
| 4 | TRUE | FALSE | FALSE | Input held |
| 5 | FALSE | FALSE | TRUE | Falling edge observed |
| 6 | FALSE | FALSE | FALSE | Idle |

### Ladder Implementations

**Edge contacts**

```plaintext
|---[ P ]-- Sensor --------------------------( Count_Pulse )---|
```

`Count_Pulse` is TRUE for one scan each time `Sensor` rises.

**Edge coil**

```plaintext
|---[ Cycle_Start ]---[ Guard_Ok ]------------( P )-- Start_Pulse---|
```

The coil variable `Start_Pulse` pulses when the **rung power flow** rises, which is different from an edge contact, since the edge is taken on the combined result of everything to its left.

**Function block in a rung**

```plaintext
|---[ Sensor ]---| R_TRIG     |---[ Trig1.Q ]---( Count_Pulse )---|
|                | CLK     Q  |                                    |
```

```iecst
Trig1(CLK := Sensor);
Count_Pulse := Trig1.Q;
```

**Key Points**

- With an edge contact on a variable, the detector watches that **variable**. With an edge coil, it watches the **power flow** reaching the coil.
- Where a rung combines several conditions, decide whether the edge should be taken on one input or on the combined result. Different choices give different behavior.

### Worked Example 1: Part Counter

```iecst
VAR
    PartSensor  AT %IX0.0 : BOOL;   (* TRUE while a part blocks the beam *)
    PartEdge    : R_TRIG;
    PartCounter : CTU;
    Reset_PB    AT %IX0.1 : BOOL;
END_VAR

PartEdge(CLK := PartSensor);
PartCounter(CU := PartEdge.Q, RESET := Reset_PB, PV := 100);
```

The standard up-counter `CTU` (count-up) already detects rising edges on `CU` internally in the standard definition, so the extra `R_TRIG` is redundant on a compliant `CTU`. It is shown here to make the mechanism explicit, and it is required when a level-sensitive counting instruction is used. [Unverified: counter edge behavior and parameter names depend on the vendor implementation.]

**Output**

A part held in front of the sensor for 200 ms produces exactly one count, regardless of the number of scans during which `PartSensor` is TRUE.

### Worked Example 2: Pushbutton Toggle (On/Off From One Button)

```iecst
VAR
    Toggle_PB  AT %IX0.0 : BOOL;
    PB_Edge    : R_TRIG;
    Motor_On   : BOOL;
END_VAR

PB_Edge(CLK := Toggle_PB);
IF PB_Edge.Q THEN
    Motor_On := NOT Motor_On;
END_IF;
```

```plaintext
|---[ PB_Edge.Q ]---[/ Motor_On ]---------------( S )-- Motor_On---|
|---[ PB_Edge.Q ]---[ Motor_On ]----------------( R )-- Motor_On---|
```

The ladder version is order-sensitive: once the first rung sets `Motor_On`, the second rung, evaluated later in the same scan, would immediately reset it. Use the ST form or a dedicated toggle block, or copy the previous state to a temporary variable, to avoid this. See the rung-ordering pitfall below.

**Output (scan-by-scan)**

| Scan | Toggle_PB | PB_Edge.Q | Motor_On |
| --- | --- | --- | --- |
| 1 | FALSE | FALSE | FALSE |
| 2 | TRUE | TRUE | TRUE |
| 3 | TRUE | FALSE | TRUE |
| 4 | FALSE | FALSE | TRUE |
| 5 | TRUE | TRUE | FALSE |

### Worked Example 3: Fault Event Logging on Falling and Rising Edges

```iecst
VAR
    Fault        : BOOL;
    FaultRise    : R_TRIG;
    FaultFall    : F_TRIG;
    Log_Raised   : BOOL;
    Log_Cleared  : BOOL;
END_VAR

FaultRise(CLK := Fault);
FaultFall(CLK := Fault);

Log_Raised  := FaultRise.Q;   (* one-scan pulse when the fault appears *)
Log_Cleared := FaultFall.Q;   (* one-scan pulse when the fault disappears *)
```

Each pulse is typically consumed by a logging routine, a counter, or a message trigger in the same scan or the next.

### Worked Example 4: Detecting a Change Without Edge Blocks (Manual Previous Value)

An explicit previous-value variable makes the mechanism visible and allows both edges to be derived from one memory bit.

```iecst
VAR
    Sig       : BOOL;
    Sig_Prev  : BOOL;
    Rise      : BOOL;
    Fall      : BOOL;
END_VAR

Rise := Sig AND NOT Sig_Prev;
Fall := NOT Sig AND Sig_Prev;

(* ... other logic that uses Rise and Fall ... *)

Sig_Prev := Sig;   (* must be the LAST statement that touches Sig_Prev *)
```

```plaintext
|---[ Sig ]---[/ Sig_Prev ]--------------------( Rise )---|
|---[/ Sig ]---[ Sig_Prev ]--------------------( Fall )---|
|---[ Sig ]-------------------------------------( Sig_Prev )---|   (last rung)
```

**Key Points**

- Updating `Sig_Prev` too early, before rungs that use it, makes `Rise` and `Fall` never fire.
- The manual method is useful for platforms without edge instructions and for edge detection on values other than BOOL, for example a comparison such as a level crossing a threshold.

### Edge Detection on Analog Thresholds

An analog value crossing a limit can be converted to a Boolean and then edge detected.

```iecst
HighLevel := Level > 80.0;
HighEdge(CLK := HighLevel);
IF HighEdge.Q THEN
    Alarm_Event := TRUE;
END_IF;
```

To avoid repeated edges caused by noise near the threshold, add **hysteresis**: use a higher limit to turn the Boolean on and a lower limit to turn it off.

$$HighLevel = \begin{cases} TRUE & Level \ge L_{on} \\ FALSE & Level \le L_{off} \\ \text{unchanged} & \text{otherwise} \end{cases}$$

with $L_{on} > L_{off}$.

### Edge Detection and the Scan Cycle

```mermaid
flowchart TD
    S[Scan start] --> I[Copy inputs to input image]
    I --> R[Edge element compares current value with stored previous value]
    R --> Q[Output pulse TRUE for this scan only]
    Q --> U[Stored previous value updated]
    U --> O[Consumers of the pulse execute later in the scan]
    O --> W[Output image copied to physical outputs]
```

| Consideration | Effect |
| --- | --- |
| Sampling limit | An input pulse shorter than the scan time may be missed entirely |
| Pulse visibility | Only rungs evaluated **after** the edge element in the same scan see the pulse, and rungs above it never see the pulse that scan because the pulse is gone by the next scan |
| Execution every scan | An edge element must execute every scan. If it is skipped, its stored value goes stale and an edge can be lost or falsely generated on resumption |
| Task rate | The edge is defined relative to the task cycle. A slower task sees fewer edges than a faster one |

**Missed Edges Between Scans**

A signal that toggles TRUE then FALSE between two scans produces no edge at all. For fast signals, use hardware features such as high-speed counter inputs, interrupt or event tasks, or input filtering and pulse-stretching modules, where available. [Unverified: availability and behavior of these features vary by controller.]

### Ordering and Placement Effects

| Situation | Behavior |
| --- | --- |
| Edge element above the rung that writes its input | The edge is detected one scan late, because the detector sees the previous scan's value |
| Edge element below the rung that writes its input | The edge is detected in the same scan in which the input changes |
| Consumer of the pulse above the edge element | The consumer never sees the pulse, since the pulse is written after it is read (it sees the previous scan's value, which is one scan late) |
| One pulse variable consumed in several rungs | All rungs evaluated after the edge element in that scan see the same pulse |

```iecst
(* Correct: input computed, edge detected, then consumed *)
Req := Sensor AND Enable;
Trig(CLK := Req);
IF Trig.Q THEN
    Event_Count := Event_Count + 1;
END_IF;
```

### First-Scan and Restart Behavior

| Topic | Behavior |
| --- | --- |
| Initial stored value | Most edge elements initialize the stored previous value to FALSE, so an input that is already TRUE at startup produces a **rising edge on the first scan** |
| Falling-edge initialization | Some implementations initialize `F_TRIG` memory so that no false falling edge occurs, and others do not |
| Warm restart | Whether the stored value is retained across a restart depends on the runtime |
| Program download or online change | Edge memory may reset, and a spurious edge can occur |

To avoid unintended first-scan events, either ignore edges on the first scan with a first-scan flag, or initialize the previous value to the present input before enabling edge logic.

```iecst
IF FirstScan THEN
    Sig_Prev := Sig;   (* prime the memory: no false edge on startup *)
END_IF;
```

[Unverified: initial memory values and restart behavior differ among vendors. Consult the target platform's documentation.]

### Instance and Memory Management

| Rule | Reason |
| --- | --- |
| One edge instance per monitored signal and per location | Each instance holds one previous value |
| Never share an instance between two different inputs | The stored value alternates between signals and produces false edges |
| Do not call the same instance twice in one scan with different inputs | The second call corrupts the memory used by the first |
| Do not place an edge element inside a conditionally executed region if continuous tracking is needed | The stored value stops updating while it is skipped |
| Use a dedicated memory bit per edge contact where the platform requires it | Reusing a memory bit for two contacts causes interference |

In arrays of similar signals, use an **array of `R_TRIG` instances** and call each one in a loop:

```iecst
VAR
    Sensors : ARRAY[1..8] OF BOOL;
    Edges   : ARRAY[1..8] OF R_TRIG;
    i       : INT;
END_VAR

FOR i := 1 TO 8 DO
    Edges[i](CLK := Sensors[i]);
END_FOR;
```

### Combining Edges With Other Elements

| Pattern | Example | Use |
| --- | --- | --- |
| Edge as a start trigger | `Start_Edge.Q` into a set coil | Start a sequence once |
| Edge as a counter input | `Edge.Q` into `CU` | Count events |
| Edge to reset a timer or latch | `Edge.Q` into `RESET` | Clear on an event |
| Edge to capture data | `IF Edge.Q THEN Snapshot := Value;` | Sample a value at an event |
| Edge with a timer | Timer started by a rising edge, then a falling edge on `TON.Q` | Fixed-length or delayed pulse |
| Edge on a step transition | Edge on `State = Running` | Trigger step-entry actions once |

**Example: One-Shot Pulse With Fixed Length**

Where a fixed-length pulse is needed instead of a one-scan pulse, use the standard pulse timer `TP`, which produces an output of preset length on the rising edge of its input:

```iecst
PulseGen(IN := Trigger, PT := T#500ms);
Solenoid := PulseGen.Q;
```

### Equivalent Representations in Other Languages

| Language | Rising Edge | Falling Edge |
| --- | --- | --- |
| Ladder (LD) | `--[P]--` contact or `--(P)--` coil, or `R_TRIG` | `--[N]--` contact or `--(N)--` coil, or `F_TRIG` |
| Structured Text (ST) | `Trig(CLK := X); IF Trig.Q THEN` | `Trig(CLK := X); IF Trig.Q THEN` with `F_TRIG` |
| Function Block Diagram (FBD) | `R_TRIG` block | `F_TRIG` block |
| Instruction List (IL) | `R_EDGE` and `F_EDGE` input modifiers, or `CAL` on `R_TRIG` | `CAL` on `F_TRIG` |

Edition 3 of IEC 61131-3 also allows `R_EDGE` and `F_EDGE` qualifiers on `VAR_INPUT` of function blocks so that an input is edge-detected on entry. Instruction List (IL) is deprecated in Edition 3. [Unverified: support for these qualifiers varies by vendor.]

### Best Practices

- Use an edge for anything that must happen **once per event**: counting, toggling, logging, triggering sequences.
- Give each edge detector its own named instance or memory bit, and never share it.
- Execute edge elements every scan, and keep them out of skipped code regions.
- Place the edge element **after** the rung that computes its input and **before** the rungs that use the pulse.
- Decide deliberately between an edge on a single input and an edge on a combined rung condition.
- Debounce noisy mechanical inputs with a filter or on-delay timer before edge detection.
- Add hysteresis when edge detecting an analog threshold.
- Handle the first scan and restarts explicitly so that no spurious event occurs.
- Name pulses for the event they represent, for example `Part_Detected_Pulse`, and comment that they last one scan.
- Do not use edge detection to catch signals faster than the task cycle. Use hardware or interrupt mechanisms.
- Do not implement safety functions with standard edge logic. Safety-related start and reset functions should use certified safety components. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Common Pitfalls

- Using level logic where an edge is needed, so that a counter or toggle acts on every scan.
- Sharing one edge instance or memory bit between two signals, causing false or missed edges.
- Calling an edge instance from a skipped or conditional region, so that its stored value goes stale.
- Placing the edge element above the rung that writes its input, adding a one-scan delay.
- Consuming the pulse in a rung above the edge element, so that it is never seen.
- Building a toggle from two set/reset rungs driven by the same pulse, so that the second rung immediately undoes the first.
- Expecting to detect signals shorter than the scan time.
- Ignoring the spurious first-scan edge when an input is already TRUE at startup.
- Applying edge detection directly to a noisy or bouncing input.
- Assuming a pulse lasts longer than one scan, for example expecting a physical output driven by the pulse to be visible to the field device. It may turn ON and OFF within a single output update.
- Assuming symbols, mnemonics, memory bit requirements, and initial values are identical across vendors.

**Conclusion**

Rising-edge and falling-edge detection turn sustained Boolean levels into one-scan events by comparing the current value with a stored previous value. They are provided as transition-sensing contacts and coils and as the standard `R_TRIG` and `F_TRIG` function blocks, each of which must have its own memory and must run every scan. Reliable use depends on correct rung ordering, on handling first-scan and restart behavior, on debouncing or hysteresis where signals are noisy, and on recognizing that edges shorter than the scan time are invisible to ordinary scan-based logic.

**Related Topics**

- Counters in ladder logic (`CTU`, `CTD`, `CTUD`) and their edge behavior
- Timers in ladder logic (`TON`, `TOF`, `TP`) and pulse generation
- Rung ordering and scan sequence effects
- Output coils, latches, and unlatches
- First-scan handling, startup, and retentive memory
- Debouncing and input conditioning
- High-speed counters, interrupt tasks, and event-driven tasks
- Toggle, one-shot, and sequence-trigger design patterns
- Edition 3 `R_EDGE` and `F_EDGE` qualifiers
- State machine step-entry actions