## Execution Order and Race Conditions


### Overview

A PLC executes user logic **sequentially** inside a repeating scan cycle, and it may run several tasks at different priorities. The result of a logic program therefore depends not only on *what* the logic says but on *when* each piece executes relative to every other piece, and relative to input updates, output updates, communications, and other tasks.

- **Execution order** is the deterministic sequence in which a controller evaluates tasks, programs, routines, rungs/networks, and statements.
- A **race condition** is a defect where the outcome depends on the relative timing or ordering of two or more events that the programmer did not explicitly control. In PLCs this includes order-dependent logic inside one task, preemption between tasks, asynchronous I/O updates, and concurrent writes from HMI, SCADA, or other controllers.

Within a single task, execution is deterministic but still order-sensitive (a "logic race" produces the same wrong answer every time). Across tasks, interrupts, and communication writers, it can also be non-deterministic, which makes the defect intermittent and hard to reproduce.

**Disclaimer:** Execution-order details (I/O update timing, task scheduling, atomicity of data types, instruction behavior) vary by vendor, CPU family, firmware version, and configuration. Always verify against the documentation for the specific controller and firmware in use.

### Scan Cycle Refresher

The **scan cycle** is the repeating loop in which a PLC samples inputs, executes the user program, updates outputs, and services communications and housekeeping. Many platforms use an **input image** (a snapshot of physical inputs) and an **output image** (staged output values) so that logic sees a consistent view during one pass.

```mermaid
flowchart TD
    A["Start of scan"] --> B["Read physical inputs into input image"]
    B --> C["Execute program: Rung or Network 1"]
    C --> D["Execute program: Rung or Network 2"]
    D --> E["Execute program: Rung or Network N"]
    E --> F["Write output image to physical outputs"]
    F --> G["Communications and housekeeping"]
    G --> A
    H["Higher-priority task or interrupt"] -. "may preempt between instructions" .-> D
```

**Key Points**

- Logic executes **top to bottom, left to right** in most ladder implementations, and **statement by statement** in Structured Text.
- Each element reads the **current value** in memory at the moment it executes. That value may come from the current scan or the previous scan depending on where the writer sits in the order.
- The input image is typically frozen for the duration of the program scan on classic scan-cycle CPUs. Some platforms update I/O asynchronously instead (see the platform table below).

### Execution Order Fundamentals

#### Hierarchy of Execution Order

Execution order exists at several nested levels. A race condition can originate at any of them.

| Level | What determines order | Typical behavior |
| --- | --- | --- |
| Task | Task type (cyclic, periodic, event, continuous) and priority | Higher priority preempts lower; same-priority tasks are scheduled by the runtime |
| Program / POU | Order of programs assigned to a task | Executed in the listed order each task execution |
| Routine / Block call | Call instructions (JSR, CALL, FB instance call) | Callee runs to completion at the call site, then control returns |
| Rung / Network | Position in the routine | Top to bottom |
| Element within a rung | Position on the rung | Left to right (series logic evaluates conditions before outputs) |
| Statement (ST) | Position in source | Top to bottom, with control flow (IF, CASE, FOR) altering the path |

#### The Last-Write-Wins Rule

If more than one statement or rung writes the same memory location in one scan, **the last one executed determines the value** seen by the output image and by any logic that runs afterward. Earlier results are overwritten but may already have been consumed by logic in between.

#### Data Dependency and the One-Scan Delay

When logic that **consumes** a value is placed **before** the logic that **produces** it, the consumer sees the value from the *previous* scan. This adds one scan of latency per reverse dependency.

$$T_{resp,worst} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

With $n_{rev}$ reverse-ordered dependencies in the signal path:

$$T_{resp,worst} \approx T_{filter} + (2 + n_{rev})\,T_{scan} + T_{out}$$

where $T_{filter}$ is the input filter delay, $T_{scan}$ is the scan time, and $T_{out}$ is the output module delay. This is a simplified worst-case model for a classic scan cycle with image-based I/O.

#### Platform Differences

| Platform family | Execution model (summary) | I/O update behavior | Notes |
| --- | --- | --- | --- |
| Siemens S7 (OB-based) | OB1 runs cyclically; higher-priority OBs (interrupts, cyclic interrupts) preempt lower ones; networks execute in order; FC/FB execute at call site | Process image of inputs updated before OB1; process image of outputs written after OB1 (partitions can be assigned to other OBs) | Interrupt OBs can change data between two reads in OB1 |
| Rockwell Logix 5000 | Tasks (continuous, periodic, event) with priority 1 to 15 (lower number is higher priority); programs ordered within a task; routines called via JSR | I/O values are updated asynchronously to the program scan at the module RPI, not frozen per scan | The same input tag can change between two rungs of one scan |
| CODESYS-based runtimes | Tasks (cyclic, event, freewheeling) with priorities; POUs called in task order | Process image typically updated at the start and end of each task cycle (configurable) | Behavior depends on the OEM runtime |
| Traditional compact PLCs (e.g., MELSEC, Omron style) | Single scan, program executes in step order up to END | I/O refresh generally at END of scan; direct-access instructions may bypass the image | Immediate I/O instructions create mid-scan visibility |

[Inference: the exact asynchronous or image-based behavior for any given module depends on configuration, backplane/network, and firmware; verify per product.] IEC 61131-3 defines the program organization model but leaves some aspects of network evaluation order (particularly in graphical FBD feedback paths) to the implementer.

### Execution Order Within Programming Languages

#### Ladder Diagram (LD)

- Rungs execute top to bottom. Within a rung, input conditions are evaluated left to right, then the output instruction acts.
- Parallel branches are evaluated by the compiler in a vendor-defined order, but the result is logically the same for pure Boolean logic. It matters when a branch contains an instruction with side effects (timers, counters, one-shots, math).
- **Output instructions differ in semantics.** A non-retentive coil writes its state every execution. Latch/unlatch (set/reset) coils change state only when energized.

#### Function Block Diagram (FBD)

- Execution order follows data flow: a block executes after the blocks that feed its inputs. Blocks with no dependency between them are ordered by the tool (often by position or an explicit execution-order number).
- Feedback loops require an explicit memory element (a variable that carries the previous cycle's value), which makes the one-scan delay explicit.

#### Structured Text (ST)

- Statements execute sequentially. A variable assigned twice holds the second value afterward.
- Loops (FOR, WHILE, REPEAT) execute fully within one scan. A long or unbounded loop delays everything else and may trigger a watchdog fault.

#### Sequential Function Chart (SFC)

- Active steps execute their actions, and transitions are evaluated according to the implementation's rules. A transition fires only when its condition is true and all preceding steps are active.
- Simultaneous branches and shared variables written by multiple steps can create write conflicts, since step action ordering across parallel branches is implementation-defined.

### Execution Order Defects: Order-Dependent Logic Races

#### Pattern 1: Double Output Writes (Last Write Wins)

**Example**

```pascal
(* Structured Text: two writers for the same output *)
Motor_Run := Start_Cmd AND NOT Fault;

(* ...many lines later, possibly in another routine... *)
Motor_Run := Jog_Cmd;   (* overwrites the earlier result every scan *)
```

**Output**

- When `Jog_Cmd` is FALSE, `Motor_Run` is forced FALSE at the end of every scan, regardless of `Start_Cmd`.
- Logic between the two writes briefly sees the first value; logic after the second write, and the physical output, sees the second.

**Fix:** Allow exactly one assignment per output point. Combine all conditions into a single expression, or use intermediate request bits and a single "output arbiter" section.

```pascal
Motor_Run := (Start_Cmd AND NOT Fault) OR Jog_Cmd;
```

#### Pattern 2: Reverse Data Dependency (Consumer Before Producer)

**Example**

```pascal
(* Order A: consumer first, reads previous-scan value of Ready *)
Lamp  := Ready;
Ready := Sensor AND Pump_On;

(* Order B: producer first, reads current-scan value of Ready *)
Ready := Sensor AND Pump_On;
Lamp  := Ready;
```

**Output**

| Scan | Sensor and Pump_On become TRUE | Lamp (Order A) | Lamp (Order B) |
| --- | --- | --- | --- |
| n | TRUE | FALSE | TRUE |
| n+1 | TRUE | TRUE | TRUE |

Order A delays the lamp by one scan. In a path with a timer, counter, or interlock this delay can allow a brief unintended state (for example, a valve open while a permissive has just gone false).

**Fix:** Order logic as inputs → conditioning → decisions → outputs. Document intentional reverse dependencies (such as feedback loops) as deliberate one-scan delays.

#### Pattern 3: One-Shot (Edge Detection) Bit Updated Too Early

**Example**

```pascal
(* Faulty manual one-shot *)
Prev  := Trigger;                  (* storage updated first *)
Pulse := Trigger AND NOT Prev;     (* always FALSE *)

(* Correct manual one-shot *)
Pulse := Trigger AND NOT Prev;
Prev  := Trigger;                  (* storage updated last *)

(* Preferred: standard function block with internal memory *)
R_Trig_1(CLK := Trigger);
Pulse := R_Trig_1.Q;
```

**Key Points**

- The storage bit must be updated **after** the logic that consumes the edge.
- If a one-shot is evaluated inside a branch that is conditionally skipped (inside an IF or a skipped routine), it can miss an edge or produce a false edge when execution resumes. Evaluate edge detectors unconditionally every scan.

#### Pattern 4: Timer and Counter Evaluation Order

- A timer's `.DN`/`Q` output reflects the state computed **the last time the timer instruction executed**. Logic that reads the done bit before the timer instruction in the scan sees the previous scan's result.
- A counter's accumulated value updates when its count instruction executes on a rising edge. Reading the value before that instruction yields the pre-increment value.
- Timers placed inside a routine that is not executed every scan (conditional call, inactive SFC step, skipped IF branch) do not update, which can freeze or mis-time them. Behavior of timers in non-executed code varies by platform.

#### Pattern 5: Set/Reset Dominance

When both Set and Reset conditions are true in the same scan, the result depends on the construct or on ordering:

| Construct | Both true |
| --- | --- |
| IEC `SR` function block (set dominant) | Output TRUE |
| IEC `RS` function block (reset dominant) | Output FALSE |
| Ladder latch (set) and unlatch (reset) coils on separate rungs | The coil on the **lower** rung executes last and wins |

```text
Rung 10: |--[ Start_PB ]----------------( L )-- Motor_Run --|   (latch)
Rung 11: |--[ Stop_PB  ]----------------( U )-- Motor_Run --|   (unlatch, lower rung wins)
```

**Fix:** Pick the dominance deliberately. For stop/safety actions, make Reset dominant by placing the unlatch last, or use an RS block, and add a comment stating the intent.

#### Pattern 6: Unintended Multi-Transition in One Scan (State Machines)

**Example**

```pascal
(* Risky: independent IFs allow a cascade through several states in one scan *)
IF State = 0 AND Start THEN State := 1; END_IF
IF State = 1 THEN Valve := TRUE;  State := 2; END_IF   (* runs in the SAME scan *)
IF State = 2 THEN Valve := FALSE; State := 3; END_IF   (* and again... *)

(* Safer: one CASE evaluates exactly one state per scan *)
CASE State OF
    0: IF Start THEN State := 1; END_IF
    1: Valve := TRUE;
       IF Level_High THEN State := 2; END_IF
    2: Valve := FALSE;
       State := 3;
END_CASE
```

**Output:** In the risky version, `Valve` goes TRUE and then FALSE within one scan, so it is never visible at the physical output (the output image only keeps the final value). In the CASE version each state is held for at least one scan.

**Key Points**

- Use one state variable and one `CASE` per state machine.
- Copy the state into a "previous state" variable at a single point for edge-sensitive entry actions.
- Outputs should be derived from the state at one location, rather than being written inside transitions.

#### Pattern 7: Mid-Scan Input Changes (Asynchronous I/O)

On platforms where I/O updates are asynchronous to the program scan, two rungs reading the same physical input can see different values within one scan.

**Example**

```text
Rung 3 : |--[ Sensor_A ]--( Count_Up )--|        (sees Sensor_A = 0)
   ... input updates between the rungs ...
Rung 40: |--[ Sensor_A ]--( Alarm )-----|        (sees Sensor_A = 1)
```

**Fix:** Copy each physical input to an internal buffered tag once at the top of the program (or in a dedicated input-mapping routine) and use only the buffered tag everywhere else. Do the same in reverse for outputs.

### Execution Order Defects: Multi-Task and Interrupt Races

#### Preemption and Torn Data

A higher-priority task can interrupt a lower-priority task between any two instructions (the exact preemption points depend on the runtime). If both access shared data composed of more than one element, the lower-priority reader may see a mixture of old and new values, called a **torn read**. The same applies to a lower-priority writer that is preempted by a higher-priority reader (a **torn write**).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img" aria-label="Torn read between a high-priority periodic task and a low-priority continuous task">
<title>Torn Read Between Two Tasks (svg_diagram)</title>
<rect width="820" height="340" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Torn Read Between Two Tasks (svg_diagram)</text>

<text x="20" y="108" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Task A</text>

<text x="20" y="124" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">high priority, periodic</text>

<text x="20" y="218" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Task B</text>

<text x="20" y="234" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">low priority, continuous</text>

<line x1="130" y1="100" x2="790" y2="100" stroke="#cccccc" stroke-width="1" />
<line x1="130" y1="210" x2="790" y2="210" stroke="#cccccc" stroke-width="1" />
<rect x="270" y="75" width="190" height="50" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="365" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">writes X_new,</text>
<text x="365" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">then Y_new</text>
<rect x="140" y="185" width="130" height="50" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="205" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">running</text>
<text x="205" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">reads X (old)</text>
<rect x="270" y="185" width="190" height="50" fill="#eeeeee" stroke="#888888" stroke-width="2" stroke-dasharray="6,4" />
<text x="365" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">preempted (waiting)</text>
<rect x="460" y="185" width="250" height="50" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="585" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">resumes</text>
<text x="585" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">reads Y (new)</text>
<line x1="262" y1="60" x2="262" y2="262" stroke="#c62828" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="468" y1="60" x2="468" y2="262" stroke="#c62828" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="262" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c62828">X read</text>
<text x="468" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c62828">Y read</text>
<line x1="130" y1="290" x2="790" y2="290" stroke="#111111" stroke-width="1.5" />
<polygon points="790,285 800,290 790,295" fill="#111111" />
<text x="795" y="310" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">time</text>

<text x="20" y="330" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#c62828`">Result: Task B holds (X_old, Y_new), a pair that never existed as a valid position.</text>

</svg>

#### Simplified Probability Model

For a writer that runs once every $T_w$ with uniformly distributed phase relative to the reader, and a reader whose two field reads are separated by $\Delta_r$, the chance that one paired read is torn is approximately:

$$P_{torn} \approx \frac{\Delta_r}{T_w}$$

[Inference: this is an illustrative uniform-phase model; real controllers preempt at runtime-specific points and may copy structures in a single uninterruptible operation.] For example, with $\Delta_r = 5\,\mu s$ and $T_w = 10\,ms$, $P_{torn} \approx 5 \times 10^{-4}$ per paired read. If the paired read runs 100 times per second, a torn read is expected roughly once every 20 seconds. Such failures look random and are rarely reproduced on a bench.

#### What Is and Is Not Atomic

| Data | Typical atomicity | Risk |
| --- | --- | --- |
| Single BOOL, INT, DINT (aligned to the CPU word size) | Commonly atomic on most controllers | Low, but verify for 64-bit types (LINT, LREAL) on 32-bit CPUs |
| LREAL / LINT / LWORD | May be non-atomic on 32-bit architectures | Torn value |
| Structures, UDTs, arrays, strings | Generally **not** atomic unless the platform provides a block copy designed to be atomic | Torn data |
| Bits packed in a shared word | Reading is fine; **writing** a neighboring bit may be a read-modify-write | Lost updates |

[Inference: atomicity guarantees are platform-specific; consult the vendor documentation for each data type.]

#### Mitigation Techniques for Shared Data

**Example: sequence counter (seqlock) pattern**

```pascal
(* Writer: high-priority periodic task *)
Seq   := Seq + 1;        (* odd = write in progress *)
Buf.X := Enc_X;
Buf.Y := Enc_Y;
Seq   := Seq + 1;        (* even = data stable *)

(* Reader: low-priority task, bounded retry *)
Tries := 0;
REPEAT
    S1 := Seq;
    LocalX := Buf.X;
    LocalY := Buf.Y;
    S2 := Seq;
    Tries := Tries + 1;
UNTIL ((S1 = S2) AND ((S1 MOD 2) = 0)) OR (Tries >= 5) END_REPEAT;

Data_Valid := (S1 = S2) AND ((S1 MOD 2) = 0);
```

**Output:** `LocalX`/`LocalY` form a consistent pair whenever `Data_Valid` is TRUE. The retry bound keeps the reader from extending its scan beyond the watchdog limit.

Other techniques, selected by platform capability:

1. **Platform atomic copy instruction.** Some platforms provide a synchronous copy that blocks interrupting tasks during the copy (for example, a synchronous copy instruction in Logix controllers).
2. **Temporarily disable preemption.** Use user-interrupt or alarm-interrupt disable/enable instructions around a short critical section (such as UID/UIE in Logix, DIS_AIRT/EN_AIRT in Siemens). Keep the section extremely short. Availability and semantics vary by controller family and firmware.
3. **Semaphore or mutex services.** Runtimes such as CODESYS expose semaphore functions in system libraries; availability depends on the target runtime.
4. **Double buffering with a swap index.** The writer fills the inactive buffer, then flips a single-word index (an atomic operation) so the reader always uses a completed buffer.
5. **Avoid sharing.** Pass a single scalar, or have the lower-priority task consume values only through a producer-owned snapshot created at a known point.

### Execution Order Defects: Communication and Multi-Writer Races

#### Pattern 8: Read-Modify-Write on Packed Bits

Communications such as Modbus write whole 16-bit registers. If an HMI writes a register in which several BOOLs are packed, it overwrites every bit in that word with the value it last read.

**Example**

1. HMI reads register `Cmd_Word` = `0000 0000 0000 0001` (bit 0 is set).
2. The PLC clears bit 0 and sets bit 3 (`Cmd_Word` = `0000 0000 0000 1000`).
3. HMI writes back `0000 0000 0000 0011` (it set bit 1 using its stale copy).

**Output:** The PLC's change is lost (bit 0 restored, bit 3 cleared). This is a classic **lost update**.

**Fix:** Do not share a word between writers. Give each writer its own register or use protocol functions that write single coils/bits where the target device supports them.

#### Pattern 9: Request/Acknowledge Handshake (Single-Writer Principle)

The most robust rule for shared memory is: **every shared variable has exactly one writer.** When two parties need to signal each other, use a pair of variables, each owned by one side.

```mermaid
sequenceDiagram
    participant HMI
    participant PLC
    HMI->>PLC: Set Req_Start = 1 (HMI owns Req)
    PLC->>PLC: Detect Req_Start and run start logic
    PLC->>HMI: Set Ack_Start = 1 (PLC owns Ack)
    HMI->>PLC: Clear Req_Start = 0 after seeing Ack
    PLC->>HMI: Clear Ack_Start = 0 after Req is cleared
```

**Example**

```pascal
(* PLC side: only the PLC writes Ack_Start *)
IF Req_Start AND NOT Ack_Start AND Start_Permissive THEN
    Sequence_Start := TRUE;
    Ack_Start      := TRUE;
END_IF

IF NOT Req_Start THEN
    Ack_Start := FALSE;
END_IF
```

**Key Points**

- The HMI never writes `Ack_Start`; the PLC never writes `Req_Start`.
- The handshake survives scan-time jitter and communication delays because each side acts on a stable state rather than on a pulse that might be missed.
- Add a timeout in the requester so a lost acknowledge does not leave the system waiting forever.

#### Pattern 10: Produced/Consumed and PLC-to-PLC Data

- Network data arrives asynchronously relative to the receiving scan. Multi-element messages can be partially updated when the program reads them.
- Include a **heartbeat counter** or **sequence number** and, if the data set is larger than an atomic unit, a **checksum or valid flag** written last by the producer.
- Treat data as valid only when the sequence number is stable across the read (same principle as the seqlock above).

### Hardware and Relay-Logic Races

Race conditions also exist outside software:

- **Contact bounce.** A mechanical input can flicker for several milliseconds. A fast scan can interpret each bounce as a distinct edge. Use input filtering (module filter time) and logic debouncing.
- **Output module and field-device latency.** Physical outputs change after the output update, not at the moment the logic executes. Closed-loop logic that assumes instant feedback can oscillate.
- **Simultaneous contactors.** Forward/reverse contactors driven by two outputs must have hardware (mechanical or electrical) interlocks in addition to software interlocks, because software ordering does not control the physical switching time.

### Detection and Diagnosis

| Technique | Purpose |
| --- | --- |
| Cross-reference / "write to" search for every output and shared tag | Find double writers and multi-routine writers |
| Scan-time and task monitors | Detect overruns, task starvation, and unexpected preemption |
| Trend or trace with timestamps at task rate | Catch glitches shorter than HMI refresh (for example, one-scan pulses) |
| Forcing and breakpoints (used with care) | Observe order effects. Note that stopping or single-stepping changes timing and can hide a race |
| Simulation with varied scan times and priorities | Expose order and preemption dependencies |
| Static analysis / code review checklist | Detect missing single-writer discipline and unprotected shared structures |
| Stress test: rapid input toggling, communication storms, task period changes | Raise the probability of intermittent races |

**Symptoms that suggest a race condition**

- A fault that appears only occasionally and cannot be reproduced by repeating the same operator action.
- Behavior that changes when the scan time changes (for example after adding unrelated logic), when a task priority is modified, or when online edits are made.
- Values that are momentarily inconsistent (a position pair, a recipe record, a timestamp) while each value alone looks valid.
- Pulses that are occasionally missed or double-counted.
- A command that is "lost" when the HMI and PLC both touch the same tag.

### Design Patterns for Prevention

1. **Structure the scan in fixed phases.** For example: input mapping → conditioning/alarms → interlocks → sequences/state machines → output arbitration → output mapping. Place each phase in its own routine and keep the call order fixed.
2. **Single-writer rule.** One writer per variable. Use request/acknowledge pairs for bidirectional signaling.
3. **Single output assignment.** Write each physical output in exactly one place (an output arbitration section).
4. **Buffer inputs once.** Copy physical inputs to internal tags at the start of the scan. Use only internal tags afterward.
5. **Evaluate edge detectors and timers unconditionally.** Do not place them inside conditionally executed code.
6. **State machine discipline.** Single `CASE` per machine, one transition per scan, outputs derived from state.
7. **Protect composite shared data.** Use sequence counters, double buffering, or platform atomic-copy features. Keep critical sections short.
8. **Design task priorities deliberately.** Keep high-priority tasks short and deterministic. Do not let a high-priority task write data that a lower-priority task assumes it fully controls.
9. **Make dependencies explicit.** Comment any intentional one-scan delay (feedback through a memory variable).
10. **Separate safety logic.** Safety functions should run in the certified safety task or controller, not depend on the ordering of standard logic.

### Testing Checklist

- Verify that no output or shared variable has more than one writer (cross-reference review).
- Confirm that every edge detector, timer, and counter executes every scan, or that skipping is intentional and documented.
- Vary scan time (add dummy load) and confirm behavior is unchanged.
- Vary task priorities and periods within the allowed range and confirm no inconsistent data.
- Inject simultaneous commands (start and stop, HMI command during PLC reset) and confirm the intended dominance.
- Power-cycle and mode-change (stop to run) test: confirm initial values and one-shot behavior at first scan.
- Soak test with high-rate communication traffic and look for lost updates or torn data.

**Conclusion**

Execution order determines *which version* of each value every piece of logic sees, and race conditions arise when that order is accidental rather than designed. Deterministic order defects (double writes, reverse dependencies, misplaced one-shots, set/reset dominance, state cascades) can be eliminated by disciplined program structure and single-writer rules. Non-deterministic races (preemption, asynchronous I/O, multi-writer communications) require explicit protection mechanisms such as buffering, handshakes, sequence counters, and atomic operations. Treat controller-specific timing and atomicity behavior as something to verify, not assume.

**Related Topics**

- Scan Time Calculation and Watchdog Timers
- Task Types, Priorities, and Scheduling
- Process Image vs. Immediate (Direct) I/O Access
- Edge Detection, One-Shots, and Pulse Generation
- State Machine Design and SFC Programming
- Interlocks, Permissives, and Set/Reset Dominance
- PLC Communication Protocols and Data Consistency (Modbus, OPC UA, EtherNet/IP, PROFINET)
- Online Edits and Their Effect on Execution Order
- Functional Safety Task Separation
- Simulation and Test Strategies for Intermittent Faults