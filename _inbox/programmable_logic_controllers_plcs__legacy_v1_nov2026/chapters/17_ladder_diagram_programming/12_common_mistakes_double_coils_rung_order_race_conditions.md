## Common Mistakes (double coils, rung order, race conditions)


### Overview

Most defects in ladder programs do not come from missing instructions. They come from a mismatch between what the programmer *expects* the controller to do and what the **scan cycle** actually does. Three families of mistakes account for a large share of these defects:

- **Double coils:** the same bit is written from more than one place.
- **Rung order errors:** the logic is correct on paper but produces wrong results because rungs execute in a different sequence than the programmer assumed.
- **Race conditions:** the outcome depends on timing, execution order, or which of several simultaneous events is seen first.

This reference explains the mechanism behind each mistake, shows broken and corrected ladder logic, provides scan-by-scan traces, and ends with a diagnostic and review checklist.

**Key Points**

- A PLC executes the program cyclically: read inputs into an image, solve rungs from top to bottom and left to right, then write the output image to hardware. **Rung order is part of the logic.**
- A **double coil** (also called a duplicate output) occurs when two or more output instructions (`OTE`) address the same bit. In the common scan model, the rung executed last decides the value that remains at the end of the scan.
- A bit written mid-scan is visible to rungs evaluated **after** the write in that scan, and to rungs evaluated **before** the write only on the **next** scan. This one-scan lag is the source of many "it works but is one scan late" bugs.
- Latch/unlatch (`OTL`/`OTU`) pairs do not violate the one-coil rule in the same way as `OTE`, but they create **dominance by rung order**, which is an equivalent hazard.
- Race conditions in ladder logic come from **same-scan conflicts**, **asynchronous inputs**, **multiple writers** (logic, HMI, other controllers), and **different update rates** between tasks.
- The robust remedy for all three families is structural: **one writer per bit**, **explicit layering** (inputs, permissives, commands, faults, outputs), **edge-driven events**, and **documented ordering dependencies**.
- Cross-reference tools, online monitoring, and forcing are the primary diagnostic tools. Exact behavior (duplicate-coil warnings, edge semantics, task scheduling, and image-table update timing) varies by vendor, model, and firmware, so verify against your controller's documentation.

### Prerequisite Refreshers

- **Scan cycle:** The controller repeatedly reads physical inputs into an input image, executes the program rungs in order, and then copies the output image to physical outputs. Contacts read the current value of a bit at the moment their rung is evaluated.
- **Output coil (`OTE`, examine-and-energize):** Writes the rung's logical result to a bit every time the rung is evaluated, whether the result is true or false.
- **Latch (`OTL`) and unlatch (`OTU`):** Retentive instructions that write a bit only when their rung is true. `OTL` sets it, `OTU` clears it, and the bit holds otherwise.
- **One-shot (rising-edge) instruction:** A contact-like instruction (`ONS`, `OSR`, `R_TRIG`, `PLS`, `DIFU`) that passes power for one scan when its input transitions from false to true, using a storage bit to remember the previous state.
- **Image table:** The controller's memory copy of inputs and outputs used during program execution. Field values may change mid-scan, but the program normally sees a stable snapshot (unless immediate-I/O instructions are used).

### Notation Used

```text
--[ X ]--          Normally open contact (XIC, examine if closed)
--[/X ]--          Normally closed contact (XIO, examine if open)
--( Y )--          Output coil (OTE)
--(L Y)--          Latch coil (OTL, set)
--(U Y)--          Unlatch coil (OTU, reset)
--[ONS M]--        One-shot rising edge with storage bit M
--( TON T PRE=t )--  On-delay timer
--( MOV v D )--    Move value v to destination D
--[ EQU A B ]--    Compare A = B
```

### Part 1: Double Coils

#### 1.1 What a Double Coil Is

A double coil exists when the same bit appears as the target of an `OTE` in more than one rung (or more than once in a program organization unit). Since an `OTE` writes its rung result on every evaluation, each occurrence overwrites the previous one.

**Example (broken)**

```text
 Rung 1 - Start condition A

 --[ Start_A ]------------------------------------( Motor_Run )--

 Rung 2 - Start condition B

 --[ Start_B ]------------------------------------( Motor_Run )--
```

**How it behaves in the common scan model:**

1. Rung 1 evaluates and writes `Motor_Run = Start_A`.
2. Rung 2 evaluates later and **overwrites** `Motor_Run = Start_B`.
3. At the end of the scan only Rung 2's result remains.

$$Motor\_Run_{final} = Start\_B$$

`Start_A` appears to have no effect whenever the rung containing `Start_B` is solved after it, which is the most common symptom of this defect.

**Output**

| Scan | Start_A | Start_B | After Rung 1 | After Rung 2 (final) |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 1 | 0 |
| 2 | 0 | 1 | 0 | 1 |
| 3 | 1 | 1 | 1 | 1 |
| 4 | 1 | 0 | 1 | 0 |

In scan 1, `Start_A` was true yet the motor is off. Notice also that **downstream rungs between the two coils see different values** of `Motor_Run` within a single scan, which produces inconsistent behavior that is hard to reproduce.

#### 1.2 Why It Is Dangerous

- **Intermittent symptoms:** A bit that flips between values within one scan can cause logic located between the two coils to see one value while the output image receives another.
- **Hidden dependence on rung order:** Moving a rung during an edit silently changes which source wins.
- **Troubleshooting confusion:** Online monitoring shows the *final* state, not the intermediate states, so a rung appears true on screen while its coil is false.
- **Forced and simulated behavior:** Forces and overrides interact unpredictably with multiple writers.
- **Portability issues:** Some compilers reject duplicate coils, some warn, and some permit them silently. [Inference] Behavior in sections or tasks that execute at different rates is especially hard to predict.

#### 1.3 Corrected Version: Combine Conditions in One Rung

```text
 Rung 1 - Single writer, conditions combined with OR

     +--[ Start_A ]--+
 ----+               +--[ Run_Permit ]--( Motor_Run )--
     +--[ Start_B ]--+
```

The Boolean form is:

$$Motor\_Run = (Start\_A \lor Start\_B) \land Run\_Permit$$

#### 1.4 Disguised Double Coils

Double coils are not always two `OTE` instructions with identical tags. They appear in several less obvious forms:

| Form | Example | Problem |
| --- | --- | --- |
| Alias or overlapping address | A tag alias and the underlying address both written | Two names for one bit |
| Array or UDT overlap | `Flags[3]` and `Flags[N]` with `N = 3` via indirect addressing | Indirect write hits the same bit |
| `OTE` plus `OTL`/`OTU` | A bit driven by `OTE` in one place and `OTL` in another | Competing writers with different semantics |
| `OTE` plus data instruction | `OTE Run` plus `MOV` writing the word that contains `Run` | Word write overwrites bit write |
| Logic plus HMI write | PLC rung drives a bit while the HMI also writes it | Last writer wins every cycle |
| Logic plus another controller | Two controllers write the same exchanged tag | Ownership conflict across the network |
| Duplicate in subroutines | Same bit written in two routines called each scan | Order of calls decides result |
| Timer/counter bits | Separate rungs writing `.EN` or `.ACC` of the same instruction | Corrupt instruction state |
| Copy/FIFO/bit-shift targets | Destination ranges overlap other coils | Block write overwrites coils |

Indirect addressing deserves particular care: a static duplicate-coil check cannot see the conflict, because the collision only exists at runtime for particular index values.

#### 1.5 Legitimate Multiple-Writer Patterns

Some multi-instruction patterns are intentional, as long as the design makes ordering explicit:

- **Set/reset pairs** (`OTL` and `OTU`): each instruction acts only when its rung is true, so they can legitimately share a bit. Dominance is determined by which rung executes last when both conditions are true.
- **Structured Text assignments in branches:** a bit assigned in several `IF`/`ELSIF` branches of one statement is a single decision point, not a conflict, because only one branch executes per evaluation.
- **Default-then-override ST idiom:** assign a default value first and override it later in the same routine. This is deliberate, documented ordering.

```text
(* Deliberate, documented override ordering in Structured Text *)
Motor_Run := FALSE;                       (* default *)
IF Start_A OR Start_B THEN
    Motor_Run := TRUE;
END_IF;
IF NOT Run_Permit THEN
    Motor_Run := FALSE;                   (* permit is dominant *)
END_IF;
```

Prefer a single combined expression where possible, since it is easier to audit.

#### 1.6 Set/Reset Dominance by Rung Order

**Example**

```text
 Rung 1 - Set

 --[ Set_Cond ]------------------------------------(L Flag )--

 Rung 2 - Reset

 --[ Reset_Cond ]----------------------------------(U Flag )--
```

If both conditions are true in the same scan, the instruction executed **last** decides the final value. Here `Flag` ends false (reset-dominant). Reversing the rungs makes it set-dominant.

| Set_Cond | Reset_Cond | Rung order | Final Flag |
| --- | --- | --- | --- |
| 1 | 0 | any | 1 |
| 0 | 1 | any | 0 |
| 1 | 1 | Set, then Reset | 0 (reset-dominant) |
| 1 | 1 | Reset, then Set | 1 (set-dominant) |

**Design rule:** Place the dominant rung last and comment the dominance. For fault flags, make the reset rung conditional on the cause being cleared so reset can never mask an active fault.

```text
 Rung 1 - Latch fault

 --[ Fault_Cond ]----------------------------------(L Fault_Latched )--

 Rung 2 - Reset only on a fresh pulse AND cause cleared

 --[ Reset_Pulse ]--[/Fault_Cond ]-----------------(U Fault_Latched )--
```

#### 1.7 Detecting and Eliminating Double Coils

1. Run the programming software's **cross-reference** for every output bit and look for more than one *write* reference (output coil, latch, unlatch, `MOV`, `COP`, and other destination operands).
2. Enable compiler or verifier warnings for duplicate outputs where available.
3. Search for indirect (array-indexed) writes and verify the index range cannot alias a directly addressed bit.
4. Check HMI, SCADA, and message/network writes against the same tags.
5. Refactor to a single combining rung per bit, or a function block or add-on instruction that owns the bit.
6. Adopt a naming convention that makes ownership obvious (for example, `Cmd_` bits written by control logic, `Req_` bits written by HMI or other sources).

### Part 2: Rung Order Errors

#### 2.1 Execution Order Is Part of the Logic

Ladder logic is read like a circuit diagram, but it is *executed* like a program. Within the scan, rungs run sequentially. Therefore:

- A rung that **reads** a bit before the rung that **writes** it sees the **previous scan's** value.
- A rung that reads a bit **after** the writer sees the **fresh** value.

$$State_{seen} =
\begin{cases}
\text{value computed this scan} & \text{if reader executes after writer} \\
\text{value from previous scan} & \text{if reader executes before writer}
\end{cases}$$

This is called **scan latency** or **one-scan lag**. A chain of $k$ rungs arranged in the "wrong" direction (each reader above its writer) can delay a signal by up to $k$ scans.

#### 2.2 Execution Order Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="Scan order and one-scan lag (svg_diagram)">
<title>Scan Order and One-Scan Lag (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">Scan Order and One-Scan Lag (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="30" y="50" width="300" height="190" rx="6" />
<rect x="430" y="50" width="300" height="190" rx="6" />
<rect x="50" y="80" width="260" height="40" rx="4" />
<rect x="50" y="150" width="260" height="40" rx="4" />
<rect x="450" y="80" width="260" height="40" rx="4" />
<rect x="450" y="150" width="260" height="40" rx="4" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)">
<line x1="180" y1="120" x2="180" y2="148" />
<path d="M 310 170 C 345 170 345 100 312 100" />
<line x1="580" y1="120" x2="580" y2="148" />
</g>
<g font-family="monospace" font-size="12" fill="currentColor" text-anchor="middle">
<text x="180" y="68" font-weight="bold">Reader ABOVE writer</text>
<text x="180" y="105">Rung 1: reads Done</text>
<text x="180" y="175">Rung 2: writes Done</text>
<text x="180" y="215">Rung 1 sees OLD value</text>
<text x="180" y="232">(one scan late)</text>
<text x="580" y="68" font-weight="bold">Writer ABOVE reader</text>
<text x="580" y="105">Rung 1: writes Done</text>
<text x="580" y="175">Rung 2: reads Done</text>
<text x="580" y="215">Rung 2 sees NEW value</text>
<text x="580" y="232">(same scan)</text>
</g>
</svg>

#### 2.3 Example: A One-Scan Lag That Breaks a Pulse

**Broken: consumer before producer**

```text
 Rung 1 - Consumer: count a part

 --[ Part_Pulse ]----------------------------------( CTU Part_Cnt  PRE=10 )--

 Rung 2 - Producer: generate the pulse

 --[ Sensor ]--[ONS ONS_Mem_1]---------------------( Part_Pulse )--
```

Rung 1 reads `Part_Pulse` **before** Rung 2 writes it. The pulse lasts exactly one scan, and it is written *after* the counter rung has already been evaluated. On the next scan, Rung 2 clears `Part_Pulse` (the one-shot is no longer true) *before*... the sequence is: Rung 1 reads the stale value first, so the counter reads the pulse on the **following** scan, when it is read as true at the top of that scan.

Order of events:

| Scan | Rung 1 reads Part_Pulse | Rung 2 writes Part_Pulse |
| --- | --- | --- |
| N | 0 (old) | 1 (new edge) |
| N+1 | 1 (from scan N) | 0 (edge over) |
| N+2 | 0 | 0 |

The counter still sees the pulse, but one scan late. That is acceptable for a single consumer, yet it becomes a defect when:

- Another consumer **placed after** the producer sees the pulse in scan N, while the counter sees it in scan N+1, so two consumers of one event are inconsistent.
- The pulse is cleared by an event in the same scan the consumer needs it.
- Edge detection by the consumer itself (for example, a counter that internally edge-detects) now sees the transition at a different time than other logic.

**Corrected: producer before consumers**

```text
 Rung 1 - Producer: generate the pulse

 --[ Sensor ]--[ONS ONS_Mem_1]---------------------( Part_Pulse )--

 Rung 2 - Consumer: count a part

 --[ Part_Pulse ]----------------------------------( CTU Part_Cnt  PRE=10 )--

 Rung 3 - Consumer: another reaction to the same event

 --[ Part_Pulse ]----------------------------------(L Part_Seen )--
```

Both consumers now see the pulse in the **same scan** it is created.

#### 2.4 Example: Self-Cancelling Latch and Unlatch

**Broken: toggle with two latch/unlatch rungs**

```text
 Rung 1 - Latch when pulse and OFF

 --[ Pulse ]--[/Out ]------------------------------(L Out )--

 Rung 2 - Unlatch when pulse and ON

 --[ Pulse ]--[ Out ]------------------------------(U Out )--
```

When `Out` is OFF and a pulse arrives, Rung 1 sets `Out`. Rung 2, executed later **in the same scan**, now sees `Out` as ON and `Pulse` still true, so it clears `Out`. The output never changes.

| Step | Out | Pulse | Result |
| --- | --- | --- | --- |
| Start of scan | 0 | 1 |  |
| After Rung 1 | 1 | 1 | Latched |
| After Rung 2 | 0 | 1 | Unlatched in same scan |

**Corrected: both decisions read one snapshot of the state**

```text
 Rung 1 - Latch from snapshot

 --[ Pulse ]--[/Out_Prev ]-------------------------(L Out )--

 Rung 2 - Unlatch from snapshot

 --[ Pulse ]--[ Out_Prev ]-------------------------(U Out )--

 Rung 3 - Update snapshot LAST

 --[ Out ]-----------------------------------------( Out_Prev )--
```

Because both decision rungs read `Out_Prev`, which only changes in the final rung, they both reason from the same state. An equivalent single-rung form uses XOR feedback:

$$Q_{n+1} = Q_n \oplus P_n$$

#### 2.5 Example: Coil Read Before It Is Written (Stale Interlock)

**Broken: interlock reads a bit written later**

```text
 Rung 1 - Forward command (reads Rev_Cmd)

     +--[ Fwd_PB ]--+
 ----+              +--[/Rev_Cmd ]--[ Stop_OK ]--( Fwd_Cmd )--
     +--[ Fwd_Cmd ]-+

 Rung 2 - Reverse command (reads Fwd_Cmd)

     +--[ Rev_PB ]--+
 ----+              +--[/Fwd_Cmd ]--[ Stop_OK ]--( Rev_Cmd )--
     +--[ Rev_Cmd ]-+
```

This pair is a standard mutual-exclusion pattern, and it works for most cases. However, if both pushbuttons become true in the **same scan**, rung order is the tiebreaker: Rung 1 energizes `Fwd_Cmd` first, so Rung 2 sees `/Fwd_Cmd` false and stays off. Reversing the rungs changes the winner. The behavior is deterministic but **implicit**.

**Hardening:**

- Document the intended priority in a rung comment.
- Make priority explicit by adding the lower-priority condition to the other rung (for example, `/Rev_PB` in the forward rung if reverse should win).
- Back software interlocks with **hardware interlocks** (mechanically or electrically interlocked contactors). Software cannot detect a welded contact.

#### 2.6 Example: Timer Done Bit Read Before the Timer Rung

```text
 Rung 1 - Action on timer done (placed first)

 --[ Dly.DN ]--------------------------------------( Valve_Open )--

 Rung 2 - Timer (placed after)

 --[ Start ]---------------------------------------( TON Dly  PRE=5s )--
```

`Valve_Open` follows `Dly.DN` one scan late, since the done bit is updated by Rung 2 after Rung 1 has already been evaluated. With a 10 ms scan this is usually harmless, but in a sequence with several such stages the delays accumulate, and it can cause spurious faults on tight timeouts.

#### 2.7 Common Rung Order Mistakes

| Mistake | Symptom | Remedy |
| --- | --- | --- |
| Consumers placed before producers | Signals arrive one scan late, inconsistent between consumers | Order rungs input, permissive, command, output |
| Output rung above the logic that feeds it | Output lags the command by one scan | Place output mapping at the end |
| Latch/unlatch pair with unintended dominance | Event "disappears" or reset fails | Place dominant rung last, comment it |
| Edge detection placed after consumers | Pulse seen one scan late by some rungs | Put one-shots in the input layer at the top |
| Sequencer actions placed before transitions | Actions lag state changes by one scan | Choose and document a convention |
| Snapshot bit updated too early | Toggle or edge logic reads the new value | Update snapshots in the last rung that uses them |
| Reordering rungs during an online edit | Latent behavior change | Review cross-references before and after moves |
| Cascading transitions in one scan | Several steps execute in one scan | Use step-complete flags or one-shot transitions |

#### 2.8 Sequencer Cascade Example

**Broken: transitions that cascade within one scan**

```text
 Rung T1 --[ EQU State 10 ]--[ Cond_A ]-------------( MOV 20 State )--
 Rung T2 --[ EQU State 20 ]--[ Cond_B ]-------------( MOV 30 State )--
 Rung T3 --[ EQU State 30 ]--[ Cond_C ]-------------( MOV 40 State )--
```

If `Cond_A`, `Cond_B`, and `Cond_C` are all already true when `State = 10`, then in one scan: T1 moves the state to 20, T2 (evaluated later) sees 20 and moves it to 30, and T3 sees 30 and moves it to 40. Step 20 and step 30 never get a chance to run their actions or timers.

**Corrected options:**

- Order transition rungs in **reverse** (highest step first) so each step advances at most once per scan.
- Add a "transition done this scan" bit that blocks further transitions.
- Compute the next state into a temporary variable and write `State` once, at the end of the section.

```text
 Rung 1 - Compute next state without touching State

 --[ EQU State 10 ]--[ Cond_A ]-------------------( MOV 20 Next_State )--
 --[ EQU State 20 ]--[ Cond_B ]-------------------( MOV 30 Next_State )--
 --[ EQU State 30 ]--[ Cond_C ]-------------------( MOV 40 Next_State )--

 Rung 2 - Commit once per scan (last rung of the section)

 --[ NEQ Next_State State ]-------------------------( MOV Next_State State )--
```

[Inference] A real implementation also initializes `Next_State` to the current `State` at the start of the section, so a scan with no transition leaves it unchanged.

### Part 3: Race Conditions

#### 3.1 What a Race Condition Is in a PLC

A **race condition** exists when the correct behavior depends on the relative timing or ordering of events that the program does not control. In a PLC these events include input changes relative to the scan, which rung executes first, which of several writers acts last, and the relative speed of tasks, networks, and field devices.

Races are especially difficult because they are **intermittent**: they may pass hundreds of test runs and fail in production when scan time, network latency, or load changes.

#### 3.2 Race Condition Taxonomy

| Category | Cause | Typical example |
| --- | --- | --- |
| Same-scan conflict | Two rungs act on a bit in one scan | Set and reset conditions true together |
| Asynchronous input | Input changes between scans or mid-scan | Pulse shorter than the scan or filter time |
| Multiple writers | Logic, HMI, and network write one tag | HMI command overwritten by logic each scan |
| Read-modify-write | Two tasks update a shared value | Two tasks both increment a counter |
| Task-rate mismatch | Fast task reads data written by slow task | Half-updated multi-word value |
| Feedback timing | Command and feedback compared too soon | Fault raised before the contactor can pull in |
| Start-up race | Initialization vs. first execution | Spurious edge on first scan after download |
| Interlock tie | Two mutually exclusive requests in one scan | Forward and reverse pressed together |
| Network race | Two controllers act on stale shared data | Both stations decide they are "master" |

#### 3.3 Race 1: Input Pulse Shorter Than the Scan

An input that goes true and false between two input-image updates is **never seen** by the program.

$$t_{signal} > t_{scan} + t_{filter}$$

must hold for reliable detection. If it does not, the program misses events intermittently, depending on the phase relationship between the signal and the scan.

**Remedies:** lengthen the signal (a stretched pulse via hardware or a field device), use a high-speed counter or latched input module, use an interrupt or event task, or reduce the scan time. Which of these is available depends on the platform.

#### 3.4 Race 2: Multiple Writers (Logic vs. HMI)

**Broken**

```text
 Rung 1 - Logic writes the bit every scan

 --[ Auto_Req ]------------------------------------( Pump_Run_Cmd )--
```

An HMI button also writes `Pump_Run_Cmd` directly. Each scan, the rung overwrites the HMI value with `Auto_Req`. The HMI write is effective only for the brief interval between the HMI write and the next execution of the rung, so the operator's command works inconsistently.

**Corrected: HMI writes a request bit, logic owns the command**

```text
 Rung 1 - Edge pulse from HMI request

 --[ HMI_Start_Req ]--[ONS ONS_HMI1]---------------( HMI_Start_Pulse )--

 Rung 2 - Logic owns the command

     +--[ Auto_Req ]--------+
 ----+                      +--[ Run_Permit ]--( Pump_Run_Cmd )--
     +--[ HMI_Start_Pulse ]-+

 Rung 3 - Clear the HMI request after it has been seen

 --[ HMI_Start_Pulse ]------------------------------(U HMI_Start_Req )--
```

The HMI writes only to `HMI_Start_Req`, and the PLC owns and clears it after consuming the request. This is the **request/acknowledge** handshake and it eliminates the race.

#### 3.5 Race 3: Same-Scan Set and Reset

A latch whose set and reset conditions can be true in the same scan produces an outcome that depends only on rung order. If that was not the intent, the design has an unresolved race.

**Mitigations:**

- Define the dominance explicitly and place the dominant rung last.
- Make the conditions mutually exclusive where possible.
- Require the cause to be cleared before a reset is accepted.
- Use a dominance-specific function block (`SR` set-dominant, `RS` reset-dominant) so the intent is visible in the program rather than implied by rung order.

#### 3.6 Race 4: Command/Feedback Timing

**Broken: no allowance for mechanical response**

```text
 Rung 1 - Fault if commanded but not running

 --[ Run_Cmd ]--[/Run_FB ]-------------------------(L Fault_NoFB )--
```

In the scans immediately after `Run_Cmd` turns on, `Run_FB` is still false because the contactor has not yet closed. The fault latches on every start.

**Corrected: qualify the mismatch with a timer**

```text
 Rung 1 - Time the mismatch

 --[ Run_Cmd ]--[/Run_FB ]-------------------------( TON NoFB_Tmr  PRE=3s )--

 Rung 2 - Latch the fault only if the mismatch persists

 --[ NoFB_Tmr.DN ]---------------------------------(L Fault_NoFB )--
```

The preset must exceed the device's normal response time, which varies by equipment.

#### 3.7 Race 5: First-Scan and Mode-Change Edges

A one-shot's storage bit may hold a stale value after a download, a program-to-run transition, or a restart, which can produce a **spurious edge** on the first scan. A permissive that reads a bit before it has been initialized can also trigger unintended actions.

```text
 Rung 1 - Mask edges on the first scan

 --[/First_Scan ]--[ Button ]--[ONS ONS_Mem_2]-----( Pulse )--

 Rung 2 - Force known states on the first scan

 --[ First_Scan ]----------------------------------( MOV 0 State )--
 --[ First_Scan ]----------------------------------(U Run_Latched )--
```

How a first-scan indicator is exposed differs by platform (for example, a status bit, or a startup routine). Where none exists, create one with a bit that is false on the first scan and set at the end of the program.

#### 3.8 Race 6: Edge Detection in a Conditionally Executed Region

A one-shot placed in a routine or branch that is **not executed every scan** stops updating its storage bit while skipped. When execution resumes, the stored value may be stale, yielding a missed edge or a spurious one.

**Remedy:** keep edge detectors and timers in code that runs every scan, and pass the resulting bit into conditional code.

#### 3.9 Race 7: Multi-Task and Multi-Word Data Coherency

When a program has several tasks, a fast task can read a multi-word value (for example, a 32-bit integer or a structure) while a slow task is partway through updating it, yielding a mixed old-and-new value.

**Remedies (platform-dependent):**

- Pass multi-word data with a handshake: the writer sets `Data_Valid` after the full update, and the reader copies only when it is set.
- Copy the whole structure with a single atomic block instruction where the platform guarantees it.
- Avoid having two tasks write the same tag.
- Use controller-supported synchronization or task-priority features, and verify their behavior in the documentation.

#### 3.10 Race 8: Peer-to-Peer Ownership Conflicts

When two controllers exchange data, define a single **owner** for every tag, with the other controller as a read-only consumer. For commands, use request/acknowledge handshakes with a sequence number or toggle bit so retransmitted or delayed messages are not acted on twice.

```text
 Producer: increments Cmd_Seq with each new command
 Consumer: acts when Cmd_Seq <> Last_Seq, then copies Cmd_Seq to Last_Seq
```

#### 3.11 Handshake Pattern for Race-Free Communication

```mermaid
sequenceDiagram
    participant R as Requester (HMI or Controller A)
    participant O as Owner (Control Logic)
    R->>O: Set Request bit
    O->>O: Detect rising edge, validate permissives
    O->>O: Act on request, set Ack bit
    O-->>R: Ack bit true
    R->>R: See Ack, clear Request bit
    O->>O: See Request cleared, clear Ack bit
    Note over R,O: Each bit has exactly one writer
```

Every bit in the handshake has a single writer, so no two parties can overwrite each other.

### Part 4: Consolidated Examples

#### 4.1 Broken Motor Circuit With All Three Mistakes

```text
 Rung 1 - Output rung placed at the top

 --[ Motor_Run ]-----------------------------------( Contactor )--

 Rung 2 - Auto start (writes Motor_Run)

 --[ Auto_Req ]------------------------------------( Motor_Run )--

 Rung 3 - Manual start (writes Motor_Run, a double coil)

 --[ Hand_PB ]-------------------------------------( Motor_Run )--

 Rung 4 - Fault on no feedback (no timer)

 --[ Motor_Run ]--[/Run_FB ]-------------------------(L Fault )--

 Rung 5 - Fault reset (works even while the cause persists)

 --[ Reset_PB ]-------------------------------------(U Fault )--
```

Defects present:

1. **Double coil:** `Motor_Run` is written in Rungs 2 and 3, so Rung 3 overrides Rung 2.
2. **Rung order:** `Contactor` is solved before `Motor_Run` is updated, so the output lags by one scan.
3. **Race:** The fault latches immediately on start, since there is no allowance for contactor response time.
4. **Masked fault:** Holding `Reset_PB` clears the fault even though the cause remains.
5. **No permissive, no seal-in, no stop path** (`Auto_Req` and `Hand_PB` directly drive the output).

#### 4.2 Corrected Motor Circuit

```text
 Rung 1 - Edge pulse for reset (input layer)

 --[ Reset_PB ]--[ONS ONS_Reset]-------------------( Reset_Pulse )--

 Rung 2 - Permissives

 --[ EStop_OK ]--[ OL_OK ]--[/Fault ]-------------( Run_Permit )--

 Rung 3 - Single command rung (one writer)

     +--[ Auto_Req ]-+
 ----+               +--[ Run_Permit ]--[ Stop_OK ]--( Motor_Cmd )--
     +--[ Hand_PB ]--+

 Rung 4 - Feedback watchdog with timer

 --[ Motor_Cmd ]--[/Run_FB ]------------------------( TON NoFB_Tmr  PRE=3s )--

 Rung 5 - Latch fault

 --[ NoFB_Tmr.DN ]----------------------------------(L Fault )--

 Rung 6 - Reset only on a fresh pulse and only when the cause is gone

 --[ Reset_Pulse ]--[/NoFB_Tmr.DN ]-----------------(U Fault )--

 Rung 7 - Output mapping (the only rung that writes the coil, placed last)

 --[ Motor_Cmd ]------------------------------------( Contactor )--
```

Notes on this version:

- `Motor_Cmd` has exactly one writer.
- Rung order follows the layered pattern: inputs, permissives, command, fault logic, outputs.
- Fault reset requires both a pulse and the cause cleared.
- The `/Fault` permissive stops the motor and prevents automatic restart until the operator reissues the command.
- A seal-in can be added to Rung 3 if momentary start buttons are used.

### Part 5: Layered Structure as Prevention

The most effective prevention of all three mistake families is a consistent program structure in which data flows one direction.

```mermaid
flowchart TD
    A[1. Input conditioning: debounce, edges, scaling] --> B[2. Permissives and interlocks]
    B --> C[3. Control patterns: seal-in, timers, counters, sequencers]
    C --> D[4. Faults and alarms: latch, acknowledge, reset]
    D --> E[5. Output mapping: one coil per physical output]
```

Benefits:

- Producers always precede consumers, which eliminates most one-scan lag.
- Every bit has one owning rung, which eliminates double coils.
- Edges are generated in one place, which reduces first-scan and conditional-execution hazards.
- Troubleshooting follows the same path as the data.

### Part 6: Diagnosis and Troubleshooting

| Symptom | Likely mistake | How to investigate | Remedy |
| --- | --- | --- | --- |
| Rung shows true online but coil is false | Double coil overwriting later | Cross-reference for other writers | Combine into one rung |
| Output ignores one of two start sources | Double coil | Cross-reference the output bit | Merge conditions with OR |
| Bit changes value on its own | HMI or network writer | Check write references from HMI and messages | Request/acknowledge handshake |
| Toggle never changes | Latch and unlatch in same scan | Trace with a scan table | Snapshot bit or XOR toggle |
| Action happens one scan late | Consumer above producer | Review rung order | Reorder producer first |
| Two consumers disagree about an event | Producer between consumers | Check positions of producer and consumers | Put producer before all consumers |
| Sequence skips steps | Cascading transitions | Observe the state variable online | Reverse order or commit-once pattern |
| Fault on every start | No allowance for response time | Compare fault timing with device response | Add a qualifying timer |
| Fault will not stay cleared (or clears while present) | Reset not conditioned on cause | Review reset rung | Require cause cleared and a pulse |
| Intermittent missed counts | Pulse shorter than scan or filter | Measure pulse width and scan time | Fast input, stretch pulse, or interrupt |
| Spurious action after download or restart | Stale edge storage, uninitialized bits | Check first-scan behavior | First-scan masking and initialization |
| Value occasionally garbled | Multi-word update across tasks | Review task structure | Handshake or atomic copy |
| Behavior changes after editing | Implicit rung order dependency | Compare cross-references before and after | Comment dependencies, restructure |

#### Techniques

1. **Cross-reference every suspect bit** and list all write references, including data instructions and communication writes.
2. **Use online monitoring** to watch both the rung and the bit, and be alert to differences between them.
3. **Force with care.** Forcing a bit can hide a double coil, because the forced value overrides all writers.
4. **Trace by hand** with a scan table that lists each rung's input and output in order, for each scan.
5. **Check scan-time statistics** (minimum, average, maximum) to judge whether short pulses or slow tasks may be causing misses.
6. **Review task configuration** for multiple tasks or interrupts touching the same data.

### Part 7: Review Checklist

1. Is every output bit written from exactly one place (including data instructions, HMI, and network writes)?
2. Are there any array-indexed or aliased writes that could collide with directly addressed bits?
3. Are all `OTL`/`OTU` pairs documented, with dominance defined and the dominant rung last?
4. Is every producer placed before all of its consumers?
5. Is each one-shot unique, in code that executes every scan, and masked on the first scan where needed?
6. Are any multi-step transitions able to cascade in a single scan?
7. Can any two mutually exclusive requests become true in the same scan, and is the winner explicit?
8. Are field pulses longer than the scan time plus input filter time?
9. Do feedback comparisons include a qualifying timer longer than the device's normal response time?
10. Do fault resets require the cause to be cleared and a fresh pulse?
11. Are all HMI and peer-controller interactions request/acknowledge, with a single owner per tag?
12. Are multi-word values shared between tasks protected by a handshake or atomic copy?
13. Are initial and power-up states defined for every retentive bit?
14. Are rung-order dependencies recorded in comments?
15. Is software interlocking backed up by hardware where a failure could cause damage or injury?

### Part 8: Safety Considerations

These mistakes can cause unexpected machine motion, failure to stop, or masked alarms. Standard ladder logic is not a safety function. Emergency stops, guard interlocks, and similar protective measures should be implemented with safety-rated hardware or a safety controller in accordance with applicable standards and the site's risk assessment. Treat the patterns in this reference as general-purpose control practice only.

### Practice Exercises

1. Given a program with two rungs writing `Pump_Run`, produce a scan table showing four combinations of source conditions and identify which combinations are lost to the overwrite.
2. Rewrite the broken forward/reverse interlock so reverse has explicit priority, and show a scan trace for both buttons pressed together.
3. Take a three-step sequencer with cascading transitions and rewrite it with a commit-once next-state pattern. Prove with a scan trace that each step runs for at least one scan.
4. Design a request/acknowledge handshake between an HMI and a PLC for a "Start Batch" command and list the single writer of each bit.
5. Review a program given to you for disguised double coils (aliases, array indexes, `MOV` into a word containing coil bits) and list every conflict you find.
6. Compute the maximum signal width that could be missed on a controller with a 20 ms scan and a 10 ms input filter, and propose two remedies for capturing shorter pulses.

**Conclusion**

Double coils, rung order errors, and race conditions share one root cause: ladder diagrams *look* like parallel hardware circuits but *run* as a sequential, cyclic program. Applying a single-writer rule, a producer-before-consumer ordering, explicit dominance for latches, edge-driven events, qualified timing, request/acknowledge handshakes, and defined start-up states removes most of these defects before commissioning. Cross-references, scan-by-scan tracing, and a standing review checklist catch the remainder.

**Related Topics**

- Scan cycle and image table update behavior
- Set/reset dominance and the `SR`/`RS` function blocks
- Rising-edge and falling-edge detection instructions
- Toggle and alternating logic
- Sequencer and state-machine design patterns
- Timer and counter instruction behavior across vendors
- Multi-task, interrupt, and periodic-task execution models
- HMI and SCADA tag ownership and write conventions
- Cross-reference and program-analysis tools
- First-scan initialization and retentive memory
- Functional safety and safety PLC programming