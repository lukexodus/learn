## Rung Ordering and Scan Sequence Effects


### Overview

A **scan** (or scan cycle) is one repetition of the PLC runtime's execution loop: read inputs, evaluate the user program, write outputs, and perform housekeeping such as communications and diagnostics. In **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, the program body is a list of **rungs** (networks). Rungs are typically evaluated **top to bottom**, and elements within a rung **left to right**, once per scan of the owning task.

Unlike a relay panel, where every circuit responds simultaneously, a PLC evaluates logic **sequentially**. Because rungs share variables, the order in which they appear determines which values each rung sees, when changes propagate, and how quickly a signal travels through a chain of dependent rungs. This is the source of many subtle bugs: logic that looks correct on paper misbehaves because of where a rung sits.

**Key Points**

- A rung that reads a variable **after** another rung has written it in the same scan sees the **new** value.
- A rung that reads a variable **before** the rung that writes it sees the **previous scan's** value, which introduces a one-scan delay.
- When two rungs write the same variable, the **last write in the scan wins**.
- Evaluation order, I/O update timing, and task behavior vary by vendor and product. Behavior and syntax may vary by product and version.

### The Scan Cycle Model

```mermaid
flowchart TD
    S[Scan start] --> I[Copy physical inputs to input image]
    I --> R1[Evaluate rung 1]
    R1 --> R2[Evaluate rung 2]
    R2 --> RN[Evaluate rung N]
    RN --> O[Copy output image to physical outputs]
    O --> H[Communications and housekeeping]
    H --> S
```

| Phase | Description |
| --- | --- |
| Input update | Physical input states are copied into an **input image** (a memory snapshot) |
| Program execution | Rungs read the input image and internal variables, and coils write to internal variables and the **output image** |
| Output update | The output image is copied to the physical output modules |
| Housekeeping | Communications, diagnostics, and system tasks |

Consequences of this model:

- Inputs are **frozen** for the duration of the program execution. A field signal that changes mid-scan is not seen until the next scan.
- A coil writing to a physical output only changes the **output image** immediately. The physical terminal changes at the output update.
- An output can change several times within a scan internally, but the physical output only sees its final value.

[Unverified: some controllers provide immediate-input or immediate-output instructions, update I/O on separate schedules, or execute I/O asynchronously from the program. Consult the target platform's documentation.]

### Fundamental Ordering Rules

Let rung $W$ write variable $X$ and rung $R$ read $X$.

| Placement | What Rung R Sees | Effect |
| --- | --- | --- |
| $W$ above $R$ | Value written this scan | No added delay |
| $W$ below $R$ | Value from the previous scan | One-scan delay |
| $W$ and $R$ in different tasks | Depends on task timing and data consistency handling | Possible mismatch, tool dependent |

The propagation delay through a chain of $n$ dependent rungs placed in the worst (reverse) order is:

$$t_{delay} \approx n \cdot t_{scan}$$

where $t_{scan}$ is the scan time. Placed in the correct (dependency) order, the same chain settles within one scan.

### Worked Example 1: One-Scan Delay From Rung Order

Correct order (writer above reader):

```plaintext
|---[ Sensor ]------------------------------( Stage_1 )---|
|---[ Stage_1 ]-----------------------------( Output_A )---|
```

Reverse order (reader above writer):

```plaintext
|---[ Stage_1 ]-----------------------------( Output_A )---|
|---[ Sensor ]------------------------------( Stage_1 )---|
```

```iecst
(* Correct order *)
Stage_1  := Sensor;
Output_A := Stage_1;

(* Reverse order *)
Output_A := Stage_1;   (* uses previous scan's Stage_1 *)
Stage_1  := Sensor;
```

**Output (Sensor goes TRUE at scan 2 and stays TRUE)**

| Scan | Sensor | Stage_1 | Output_A (correct order) | Output_A (reverse order) |
| --- | --- | --- | --- | --- |
| 1 | FALSE | FALSE | FALSE | FALSE |
| 2 | TRUE | TRUE | TRUE | FALSE |
| 3 | TRUE | TRUE | TRUE | TRUE |

In the reverse order, `Output_A` responds one scan later. For a chain of five dependent rungs in reverse order, the delay grows to about five scans.

### Worked Example 2: Last Write Wins

When multiple standard coils write the same variable, each write overwrites the previous one.

```plaintext
|---[ Cond_A ]------------------------------( Valve )---|   (rung 10)
|---[ Cond_B ]------------------------------( Valve )---|   (rung 20)
```

```iecst
Valve := Cond_A;
Valve := Cond_B;   (* overwrites the previous assignment *)
```

**Output**

| Cond_A | Cond_B | Valve (final) | Explanation |
| --- | --- | --- | --- |
| TRUE | FALSE | FALSE | Rung 20 overwrote the TRUE from rung 10 |
| FALSE | TRUE | TRUE | Rung 20 wrote TRUE |
| TRUE | TRUE | TRUE | Both agree |

Rung 10 effectively has no lasting effect unless Cond_B is TRUE. Rungs in between that read `Valve` will see TRUE from rung 10 and then a later rung sees the overwritten value. Drive each output with **one** standard coil and combine conditions in parallel branches:

$$Valve = Cond\_A \lor Cond\_B$$

### Worked Example 3: Set/Reset Dominance by Rung Order

For set (`S`) and reset (`R`) coils on the same variable, the later rung dominates if both are TRUE in the same scan.

```plaintext
|---[ Start_Req ]----------------------------( S )-- Motor_Run---|   (rung 1)
|---[ Stop_Req ]-----------------------------( R )-- Motor_Run---|   (rung 2)
```

| Start_Req | Stop_Req | Motor_Run | Dominance |
| --- | --- | --- | --- |
| TRUE | TRUE | FALSE | Reset rung is last, so reset dominates |

Swapping the rungs makes set dominant. Because dominance then depends on placement, moving a rung during an edit silently changes behavior. Prefer the standard `SR` (set dominant) and `RS` (reset dominant) function blocks, which state dominance explicitly:

```iecst
MotorLatch(SET := Start_Req, RESET1 := Stop_Req);   (* RS: reset dominant *)
Motor_Run := MotorLatch.Q1;
```

[Unverified: instance parameter names follow the standard in most tools but may differ in some.]

### Worked Example 4: Edge Detection and Ordering

Edge-detection elements compare the current value with a stored previous value. Their result depends on **when** in the scan they are evaluated relative to writers of the monitored variable.

```iecst
(* Monitored variable written after the edge detector: the edge is seen one scan later *)
Trig(CLK := Req);
Pulse := Trig.Q;
Req   := Sensor AND Enable;
```

If `Req` is computed above the edge detector, the edge is detected in the same scan in which `Req` changes. If it is computed below, `Trig` sees the change on the next scan. Each edge detector instance keeps its own previous value, so an instance used in only one place behaves predictably. A single instance shared between unrelated rungs interferes with itself.

### Worked Example 5: Timer and Counter Ordering

Timers and counters must be executed **every scan** to update correctly, and their outputs are read by later rungs.

```plaintext
|---[ Run_Cmd ]---| TON         |-------------------------|   (rung 1)
|                 | IN      Q   |                         |
|          T#5s --| PT     ET   |                         |

|---[ Timer_1.Q ]--------------------------( Warn_Lamp )---|   (rung 2)
```

```iecst
Timer_1(IN := Run_Cmd, PT := T#5s);
Warn_Lamp := Timer_1.Q;
```

If the rung that reads `Timer_1.Q` is placed **above** the timer rung, the lamp lags the timer by one scan. This matters little for a 5 second timer on a 10 ms scan, but it can matter for tightly coupled logic. Timer accuracy is also bounded by the task cycle time: the elapsed time is updated only when the timer is executed.

**Skipped Execution**

If a timer, counter, or edge detector is placed in a rung or branch that is skipped (through a jump, subroutine not called, or `EN` FALSE), its internal state is **not updated**. A timer may hold a stale elapsed value, and an edge detector may miss a transition or fire falsely when execution resumes. [Unverified: skipped-instance behavior depends on the block and runtime.]

### Jumps, Subroutines, and Conditional Execution

| Feature | Ordering Effect |
| --- | --- |
| Jump (`JMP`) and label | Skips the rungs between them for that scan. Coils in skipped rungs keep their last values (standard coils do **not** clear) |
| Subroutine or function block call | Executes at the point of the call. Ordering relative to other rungs follows the call position |
| `EN` FALSE on a box | The box is not executed, and its outputs generally keep their previous values |
| Task-level conditions | A whole program may run only on events or slower periods |

A frequent surprise: a coil inside a jumped-over region is **not** de-energized by the jump. The variable stays at its last value, and a physical output may remain ON while the logic that drives it is not being evaluated. Handle this by clearing outputs explicitly, or avoid jumping over rungs that drive outputs.

### FBD, ST, and Multi-Language Consistency

The same sequential-execution rules apply to other IEC 61131-3 languages:

| Language | Ordering Rule |
| --- | --- |
| Ladder (LD) | Top to bottom by rung (network), left to right within a rung |
| Structured Text (ST) | Statement by statement, in source order |
| Function Block Diagram (FBD) | Determined by data flow between blocks, and by network or execution-order numbers where ambiguous or with feedback |
| Instruction List (IL) | Line by line. IL is deprecated in Edition 3 of the standard |
| Sequential Function Chart (SFC) | Step and transition evaluation order defined by the tool, with actions written in other languages |

[Unverified: FBD feedback-loop ordering and SFC action execution order differ among vendors.]

The ST equivalent of any ladder ordering problem is simply a matter of statement order:

```iecst
(* Correct: writer precedes reader *)
A := Sensor;
B := A AND Enable;

(* Delayed: reader precedes writer, so B uses last scan's A *)
B := A AND Enable;
A := Sensor;
```

### Multiple Tasks and Data Consistency

When programs run in different **tasks** (periodic, event-driven, or free-running), the ordering rules above apply **within** a task. Between tasks, the relationship depends on priorities, preemption, and cycle times.

| Issue | Description |
| --- | --- |
| Preemption | A higher-priority task can interrupt a lower one mid-program, so a multi-variable update may be observed half-complete |
| Different cycle times | A fast task may read a value many times per write from a slow task |
| Data coherence | Multi-word or structure data can be read while being written |
| Inter-task communication | Vendor-specific mechanisms, such as buffering, copy-in/copy-out at task boundaries, or locks, may be provided |

Design guidance: have each variable written by **one** task, pass grouped data with a handshake or a buffer, and avoid relying on the relative order of execution between tasks. [Unverified: consistency guarantees between tasks vary by runtime.]

### Scan Time and Its Effects

| Effect | Description |
| --- | --- |
| Response time | A worst-case input-to-output response is roughly one scan for input latching, one scan for logic, plus output update, so on the order of $2 \cdot t_{scan}$ or more, plus module and network delays |
| Missed pulses | An input pulse shorter than the scan time may not be sampled at all |
| Timer resolution | Timing granularity is limited by how often the timer is executed |
| Watchdog | Exceeding the maximum scan time can trigger a watchdog fault and a CPU stop |

$$t_{response,\ max} \approx t_{input\ filter} + t_{scan} + t_{program} + t_{output}$$

[Unverified: exact response-time formulas depend on the controller, I/O module, and configuration.]

For fast signals, use hardware features such as high-speed counter inputs, interrupt or event tasks, or immediate I/O instructions where available, rather than relying on ordinary scan sampling.

### Startup and First-Scan Effects

| Topic | Behavior |
| --- | --- |
| Initial values | Variables take their declared initial values at cold start, and retained values are restored at warm start according to the runtime |
| First-scan logic | Many platforms provide a first-scan flag. Use it to initialize state, and place the rung early in the program |
| Edge detectors | The first scan may generate a spurious edge if the previous value is initialized differently from the input |
| Latches | Non-retained latches return to their initial state after restart, and retained latches may restore a run state that should require a fresh start |

```iecst
IF FirstScan THEN
    State      := Idle;
    Motor_Run  := FALSE;
END_IF;
```

Place initialization before the logic that reads the initialized variables so that the whole program sees consistent values from the first scan.

### Recommended Rung Organization

```mermaid
flowchart TD
    A[1. First-scan and mode handling] --> B[2. Input conditioning: debounce, scaling, edge detection]
    B --> C[3. Interlocks and permissives: intermediate BOOLs]
    C --> D[4. Sequence and state logic]
    D --> E[5. Output logic: one standard coil per output]
    E --> F[6. Diagnostics and alarms]
```

| Layer | Purpose |
| --- | --- |
| Input conditioning | Convert raw inputs into clean, named signals first |
| Permissives and interlocks | Compute conditions from conditioned inputs |
| Sequence and state | Use the interlocks and inputs to determine states |
| Output logic | Drive each physical output from a single rung using the final state |
| Diagnostics | Read outputs and states, and report faults last |

This dataflow ordering means every rung reads values that have already been updated in the current scan, minimizing accidental one-scan delays.

### Best Practices

- Order rungs so that a variable is **written before it is read** within the scan wherever possible.
- Write each output with **one standard coil** in one location, and map physical outputs once, near the end of the program.
- Use intermediate BOOL variables to break large logic into rungs, and place their rungs ahead of the rungs that consume them.
- Use `SR`/`RS` blocks or a seal-in circuit instead of scattered set and reset coils, so dominance does not depend on rung placement.
- Execute timers, counters, and edge detectors **every scan**, and do not put them behind jumps or conditional calls.
- Use each edge detector and timer instance in only one place.
- Document any intentional reliance on previous-scan values, for example with a comment or a dedicated `_Prev` variable.
- Where a previous-scan value is needed, store it explicitly at the end of the program rather than depending on rung placement:

```iecst
Delta := Value - Value_Prev;
(* ... rest of program ... *)
Value_Prev := Value;   (* last statement in the program *)
```

- Keep scan time well below the watchdog limit, and bound the iteration counts of any loops.
- Avoid depending on execution order between tasks.
- Test rung reordering as a change that can alter behavior, and repeat regression tests after moving rungs.

### Diagnosing Ordering Problems

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Output responds a scan or several scans late | Reader placed above writer | Reorder rungs or trace the dependency chain |
| Output never turns on although its rung is true online | Later rung overwrites it | Search for other writers of the variable (cross-reference) |
| Latch cannot be reset, or cannot be set | Set/reset rung order | Check which rung is evaluated last |
| Timer or counter behaves erratically | Not executed every scan, or instance shared | Check jumps, `EN` conditions, and instance reuse |
| Spurious pulse at startup | Edge detector initialization | Initialize previous values, and use first-scan handling |
| Value differs between two tasks | Preemption or different cycle times | Buffer or handshake data between tasks |
| Output stuck ON after mode change | Coil in a skipped region | Clear outputs explicitly when disabling logic |

Use the tool's **cross-reference** feature to list every place a variable is written, and use online monitoring while stepping through scans or using a single-scan or trace facility, where available, to observe the sequence of value changes.

### Common Pitfalls

- Assuming ladder logic executes in parallel like a relay panel.
- Placing a rung that reads a variable above the rung that writes it, then wondering about the lag.
- Writing the same variable from multiple rungs, so that the last write wins.
- Using `S` and `R` coils whose dominance depends silently on rung placement.
- Moving or inserting rungs without retesting behavior.
- Jumping over rungs that contain coils, leaving outputs stuck at their last state.
- Skipping the execution of timers, counters, and edge detectors.
- Sharing one edge-detector or timer instance across unrelated logic.
- Expecting a physical output to change immediately when its coil executes.
- Sampling inputs that change faster than the scan time.
- Ignoring first-scan and restart behavior.
- Assuming variables shared between tasks are updated atomically or in a fixed order.
- Assuming evaluation order and I/O update models are identical across vendors.

**Conclusion**

Ladder logic runs as a sequence of rungs within a repeating scan, so the placement of each rung determines which values it sees. Writers placed above readers propagate within one scan, readers placed above writers introduce one-scan delays, and the last writer of a variable wins. Organizing rungs in dataflow order, driving each output from a single coil, executing timers and edge detectors every scan, making dominance and previous-scan dependencies explicit, and treating rung reordering as a behavior-changing edit produce logic that is predictable, easy to troubleshoot, and independent of accidental ordering effects.

**Related Topics**

- Scan cycle, I/O image, and task configuration
- Output coils, latches, and unlatches
- `SR` and `RS` bistable function blocks and dominance
- Edge detection: transition contacts, `R_TRIG`, and `F_TRIG`
- Timers and counters in ladder logic
- Jumps, subroutines, and conditional execution in ladder
- Multi-task programs, priorities, and data consistency
- First-scan handling, startup, and retentive memory
- Watchdog timers and scan time optimization
- Cross-reference tools and online debugging