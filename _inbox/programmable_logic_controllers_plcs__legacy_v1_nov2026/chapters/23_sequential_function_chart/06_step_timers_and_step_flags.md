## Step Timers and Step Flags

### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that lets control pass from its preceding steps to its following steps. A transition is *enabled* when all its preceding steps are active, and it is *cleared* (fired) when it is enabled and its condition is `TRUE`.

Every step carries two implicit variables that expose its runtime state to the rest of the program:

- The **step flag** is a Boolean that is `TRUE` while the step is active and `FALSE` otherwise.
- The **step timer** (step elapsed time) is a `TIME` value that measures how long the step has been active since its most recent activation.

Together they let the program observe the chart, build timeouts, interlock outputs, drive HMI displays, and diagnose stalls without adding extra state variables. This reference covers the standard definitions, formal semantics, usage patterns, timer behavior, vendor naming, and common errors.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

---

### Standard Definitions

IEC 61131-3 defines the following implicitly declared variables for every step named `StepName`:

| Variable | Data type | Meaning | Typical access |
| --- | --- | --- | --- |
| `StepName.X` | `BOOL` | Step flag. `TRUE` while the step is active | Read in transitions, actions, and other POU code |
| `StepName.T` | `TIME` | Step elapsed time since the step was last activated | Read in transition conditions and logic |

Key properties:

- These variables are **declared implicitly**. The programmer does not add them to a `VAR` block.
- They are **read-only** from the point of view of the user program. Only the SFC runtime changes them.
- `X` is the same state that the evolution rules manipulate. A step is active exactly when its flag is `TRUE`.
- The standard also allows the flag to be accessed through the step name alone in some contexts, but the portable form is `StepName.X`.

[Inference] Some tools expose slightly different names or require a project option before the flags and times are generated. For example, a runtime may only create the `.T` variable for steps whose timer is actually referenced.

---

### Step Flag Behavior

#### Relation to the Evolution Rules

Let $s$ be a step with flag $X_s$. The flag follows the evolution rule for step activity:

$$X_s^{+} = \Big( X_s \wedge \neg \bigvee_{t \in \text{Out}(s)} F_t \Big) \vee \bigvee_{t \in \text{In}(s)} F_t$$

Here $\text{Out}(s)$ is the set of transitions that follow $s$, $\text{In}(s)$ is the set that precede it, and $F_t$ is the clearing condition of transition $t$. Activation has priority over deactivation, so a step that is deactivated and activated by the same evolution stays active.

#### Initial Value

- The flag of the **initial step** is `TRUE` after initialization.
- The flag of every other step is `FALSE` after initialization.

#### Timing of Updates

- The flag changes when the runtime performs the step evolution, not in the middle of an action or a transition evaluation.
- Within one evaluation cycle, a transition condition that reads `StepName.X` sees the value the runtime holds at that moment.

[Inference] Whether a transition condition sees the flags from before or after the current scan's evolution may vary by runtime. Avoid conditions that depend on the flag changing within the same scan.

#### Typical Uses of Step Flags

| Use | Example | Purpose |
| --- | --- | --- |
| Output driving | `Motor := Run.X;` | Drive an output directly from the step state |
| Interlock | `Gate_Open := Fill.X AND NOT Alarm;` | Combine step state with other signals |
| Cross-chart handshake | `Start_B := Chart_A_Done.X;` | Let one chart observe another |
| HMI display | `Lamp_Heat := Heat.X;` | Show the active step on a screen |
| Condition in a transition | `Cooling_Done.X AND Temp_Low` | Let a transition depend on a step in another branch |
| Diagnostics | Monitor which flags are `TRUE` | Find the current marking and locate a stall |
| Counting | `R_TRIG` on `Stamp.X` | Count how many times a step was entered |

---

### Step Timer Behavior

#### Definition

The step timer `StepName.T` holds the time that has elapsed since the step became active. It is conceptually a timer that:

- is **reset to `T#0s`** when the step is activated,
- **counts up** while the step is active,
- and is **not counting** while the step is inactive.

If the elapsed time is $t_{\text{now}}$ and the activation time is $t_{\text{act}}$, then while the step is active:

$$\text{StepName.T} = t_{\text{now}} - t_{\text{act}}$$

#### Timer Lifecycle

| Event | `X` | `T` |
| --- | --- | --- |
| Initialization, initial step | `TRUE` | Starts from `T#0s` and counts |
| Initialization, other step | `FALSE` | `T#0s` and not counting |
| Step activated | `FALSE` to `TRUE` | Reset to `T#0s`, then counts |
| Step active | `TRUE` | Increases with time |
| Step deactivated | `TRUE` to `FALSE` | Stops counting |
| While inactive | `FALSE` | Value is implementation-dependent |

[Inference] The value of `T` while a step is inactive may be held at the last value, reset to `T#0s`, or frozen, depending on the runtime. Programs should only read `T` while the corresponding `X` is `TRUE`, or combine them as `StepName.X AND (StepName.T >= T#5s)`.

#### Re-Entry

Every activation restarts the timer. If a step is part of a loop, each pass starts from `T#0s`. The timer does not accumulate across passes.

For a **self-loop**, where a transition returns control to the same step, activation has priority over deactivation, so the step stays active. Whether the timer restarts in that case is implementation-dependent. A portable restart goes through an intermediate step.

#### Resolution and Accuracy

- The timer is typically derived from the controller's system clock, so its resolution can be finer than the scan time.
- A transition that tests `StepName.T >= T#5s` is only evaluated once per scan. The step therefore stays active for the preset time plus up to one scan time of jitter.

$$t_{\text{actual}} \approx t_{\text{preset}} + \delta, \qquad 0 \le \delta \le t_{\text{scan}}$$

- A step also stays active for at least one evaluation cycle, so a very short preset on a long scan time is rounded up to a scan.

[Inference] The exact resolution (for example 1 ms or 10 ms) and the point in the scan at which the timer is sampled may vary by runtime.

#### Timer Variable Range

`TIME` is a duration type. Its range and resolution depend on the implementation. A common representation is a 32-bit count of milliseconds, which spans about 49.7 days when unsigned.

$$t_{\max} = \frac{2^{32}\ \text{ms}}{86{,}400{,}000\ \text{ms/day}} \approx 49.7\ \text{days}$$

[Unverified] Some runtimes use 64-bit time or signed values, giving a different range or behavior on overflow. For steps that may stay active for weeks, check the documented range or use a separate watchdog.

---

### Using Step Timers in Transitions

The most common use of the step timer is the **timeout**. A transition tests whether the step has been active longer than a limit.

#### Timeout Pattern

The step waits for a process event but is also protected by a time limit. This is an alternative divergence with an event branch and a timeout branch.

```iecst
STEP Fill:  Inlet_Valve(N); END_STEP
STEP Full:  END_STEP
STEP Fill_Fault: Alarm_Lamp(N); END_STEP

TRANSITION T_OK      FROM Fill TO Full       := Level_High;                                    END_TRANSITION
TRANSITION T_Timeout FROM Fill TO Fill_Fault := (Fill.T >= T#30s) AND NOT Level_High;          END_TRANSITION
```

The `AND NOT Level_High` term keeps the two conditions **mutually exclusive**, so the result does not depend on evaluation order.

#### Fixed-Delay Pattern

A step can act as a pure delay, with a transition that waits for the step time to elapse.

```iecst
STEP Settle: END_STEP
TRANSITION T_Settle FROM Settle TO Next := Settle.T >= T#2s; END_TRANSITION
```

This is a simple replacement for a separate `TON` timer, because the timer is tied to the step and restarts automatically on every entry.

#### Minimum-Time Pattern

A step can be forced to remain active for a minimum duration, even if the process event arrives early.

```iecst
TRANSITION T_Done FROM Mix TO Drain := Mix_Complete AND (Mix.T >= T#10s); END_TRANSITION
```

#### Rate-of-Change Check

The step time can be combined with a measured value to detect slow progress.

```iecst
TRANSITION T_TooSlow FROM Heat TO Heat_Fault := (Heat.T >= T#120s) AND (Temp < 40.0); END_TRANSITION
```

#### Comparison with a Separate TON Timer

| Aspect | Step timer (`Step.T`) | Separate `TON` timer |
| --- | --- | --- |
| Declaration | Implicit | Needs an instance and a variable |
| Start | Automatic on step activation | Needs an enabling input |
| Reset | Automatic on each new activation | Needs the input to go `FALSE` |
| Scope | Tied to one step | Independent of the chart |
| Readable while inactive | Not reliably | Reliable (`ET` output) |
| Portability | Naming varies by tool | Standard function block |
| Typical use | Timeouts and delays inside a step | Delays that span several steps |

A separate `TON` is the better choice when a delay must continue across a step change, or when the timer must be readable while the step is inactive.

---

### Using Step Flags in Logic

#### Driving Outputs from Flags

An output can be driven from a flag in ordinary code outside the SFC. This is useful when the output depends on several steps.

```iecst
Motor_Run   := Run.X OR Jog.X;
Alarm_Horn  := Fault.X AND NOT Horn_Silenced;
Mode_Lamp   := Auto.X;
```

This is an alternative to attaching an action with an `N` qualifier to each step. It centralizes the output logic in one place, which is often easier to audit.

#### Reading Another Chart's State

A flag allows a clean handshake between two charts, without sharing extra Boolean variables.

```iecst
// In chart B
TRANSITION T_Go FROM Wait_For_A TO Work := Chart_A.Step_Done.X; END_TRANSITION
```

[Inference] Whether another POU can read a step's flag, and how it must be named (for example with an instance path), depends on the tool and on the POU type.

#### Edge Detection on a Flag

To count how many times a step has been entered, detect the rising edge of its flag:

```iecst
VAR
    StampEdge : R_TRIG;
    Stamp_Count : INT;
END_VAR

StampEdge(CLK := Stamp.X);
IF StampEdge.Q THEN
    Stamp_Count := Stamp_Count + 1;
END_IF;
```

This counts activations because `Stamp.X` rises exactly once per entry.

#### Monitoring the Marking

The set of all active steps, called the **marking**, is the full state of the chart. A simple way to expose it is to combine the flags into a bit pattern or to display them one by one:

```iecst
Active_Step_Code :=
      (BOOL_TO_INT(Idle.X)  * 1)
    + (BOOL_TO_INT(Fill.X)  * 2)
    + (BOOL_TO_INT(Heat.X)  * 4)
    + (BOOL_TO_INT(Drain.X) * 8);
```

This works for charts with few steps. For larger charts, use the vendor's built-in monitoring view.

---

### Step Timers and Step Flags in Action Execution

Actions are controlled by their step's activity. The qualifiers that use timing, such as `L`, `D`, `SD`, `DS`, and `SL`, rely on the same elapsed time that `StepName.T` exposes.

| Qualifier | Meaning | Relation to the step timer |
| --- | --- | --- |
| `N` | Non-stored | Active while `X` is `TRUE` |
| `S` | Set (stored) | Triggered on activation, stays set until reset |
| `R` | Reset | Clears a stored action |
| `L` | Time-limited | Active from activation until the time limit, or until the step ends |
| `D` | Time-delayed | Starts when the step has been active for the delay time |
| `P` | Pulse | One execution while the step is active |
| `SD` | Stored and delayed | Set after the delay, then stays set |
| `DS` | Delayed and stored | Set after the delay if the step is still active |
| `SL` | Stored and time-limited | Set on activation, reset after the time limit |
| `P1` | Pulse on activation | One execution when `X` goes `TRUE` |
| `P0` | Pulse on deactivation | One execution when `X` goes `FALSE` |

A `D` action with a delay $t_d$ is active when:

$$\text{Active}_D = X_s \wedge (\text{StepName.T} \ge t_d)$$

An `L` action with a limit $t_l$ is active when:

$$\text{Active}_L = X_s \wedge (\text{StepName.T} < t_l)$$

These qualifiers are convenient because they avoid explicit timer code. The step timer is restarted on each activation, so the qualifier timing restarts too.

---

### Interaction with Branches, Jumps, and Loops

| Structure | Effect on flags and timers |
| --- | --- |
| **Sequence** | The next step's flag goes `TRUE` and its timer restarts when the transition clears |
| **Alternative branch** | Only the flags of the chosen branch change, and the other branches stay inactive with no running timers |
| **Parallel branch** | All branch first steps activate together, and each has its own flag and an independent timer |
| **Parallel convergence** | Waiting steps stay active, so their timers keep counting until the convergence fires |
| **Jump to a step** | The target step is activated, so its timer restarts at `T#0s` |
| **Loop** | Each pass reactivates the loop body steps, so their timers restart on every pass |
| **Self-loop** | The step stays active, and timer restart is implementation-dependent |

An important consequence of the parallel case: a branch that finishes early waits in its last step. The elapsed time of that waiting step keeps growing until the other branches finish. This makes the step timer a useful way to measure **how long a branch waited** for the slowest branch:

$$T_{\text{wait},i} = T_{\text{join}} - T_i, \qquad T_{\text{join}} = \max_j T_j$$



---

### Examples

**Example: Tank Fill with a Step-Timer Timeout**

A tank fills until a level switch trips. If the level is not reached within 30 seconds, the sequence faults, and the timer limit is used instead of a separate `TON`.

```iecst
PROGRAM TankFill
  VAR_INPUT
    Start_PB   : BOOL;
    Level_High : BOOL;
    Ack_PB     : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve : BOOL;
    Alarm_Lamp  : BOOL;
    Done_Lamp   : BOOL;
  END_VAR

  INITIAL_STEP Idle:      END_STEP
  STEP Fill:              Inlet_Valve(N); END_STEP
  STEP Full:              Done_Lamp(N);   END_STEP
  STEP Fill_Fault:        Alarm_Lamp(N);  END_STEP

  TRANSITION T1  FROM Idle  TO Fill       := Start_PB;                                      END_TRANSITION
  TRANSITION T2A FROM Fill  TO Full       := Level_High;                                    END_TRANSITION
  TRANSITION T2B FROM Fill  TO Fill_Fault := (Fill.T >= T#30s) AND NOT Level_High;          END_TRANSITION
  TRANSITION T3  FROM Full  TO Idle       := Full.T >= T#3s;                                END_TRANSITION
  TRANSITION T4  FROM Fill_Fault TO Idle  := Ack_PB;                                        END_TRANSITION
END_PROGRAM
```

Notes:

- `Fill.T` is reset on every entry, so a restarted cycle gets a full 30 seconds again.
- `Full.T >= T#3s` keeps the done lamp on for three seconds before returning to `Idle`.
- `T2A` and `T2B` are mutually exclusive because `T2B` includes `AND NOT Level_High`.

**Example: Step Flags for Outputs and Monitoring**

Outputs and a status word are generated from step flags in code outside the chart.

```iecst
// Outputs derived from step flags
Inlet_Valve := Fill.X;
Done_Lamp   := Full.X;
Alarm_Lamp  := Fill_Fault.X AND Blink;      // Blink is a 1 Hz pulse

// Status word for an HMI
Status_Code :=
      (BOOL_TO_INT(Idle.X)       * 1)
    + (BOOL_TO_INT(Fill.X)       * 2)
    + (BOOL_TO_INT(Full.X)       * 4)
    + (BOOL_TO_INT(Fill_Fault.X) * 8);
```

**Example: Measuring and Recording the Fill Time**

When the fill step finishes, the elapsed time is captured so the HMI can display the last fill duration. A `P0` action runs once when the step deactivates, and the exact value read at that moment is implementation-dependent.

```iecst
VAR
    Last_Fill_Time : TIME;
END_VAR

STEP Fill:
    Inlet_Valve(N);
    Capture_Fill_Time(P0);    // body: Last_Fill_Time := Fill.T;
END_STEP
```

[Inference] A `P0` action executes during the final execution of a deactivated step. Some runtimes may already have stopped or reset `Fill.T` by then. A more portable approach is to capture the time in the transition's following step, or to copy `Fill.T` continuously while `Fill.X` is `TRUE`:

```iecst
IF Fill.X THEN
    Last_Fill_Time := Fill.T;
END_IF;
```

This copies the value every scan, so the last value stored is the time of the final scan in which the step was active.

**Example: Parallel Branches with Wait-Time Measurement**

Two branches finish at different times. A waiting step's timer shows how long it waited for the other branch.

```iecst
STEP Fill_Done: END_STEP        // end step of branch A, waits for convergence
STEP Heat_Done: END_STEP        // end step of branch B, waits for convergence

TRANSITION T_Join FROM (Fill_Done, Heat_Done) TO Discharge := TRUE; END_TRANSITION

// Monitoring code
IF Fill_Done.X AND NOT Heat_Done.X THEN
    Fill_Wait_Time := Fill_Done.T;     // fill finished first, and is waiting for heat
END_IF;
```

**Output**

Scan-by-scan trace of the tank fill example. This assumes a 100 ms scan time and a runtime that clears at most one transition per path per scan. Times are shown after each scan's evolution.

| Scan | Time | Inputs that changed | `Idle.X` | `Fill.X` | `Fill.T` | `Full.X` | Event |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0.0 s | none | 1 | 0 | 0 s | 0 | Initialization, initial step active |
| 1 | 0.1 s | `Start_PB = 1` | 0 | 1 | 0 s | 0 | T1 cleared, `Fill` activated, timer reset |
| 2 | 0.2 s | `Start_PB = 0` | 0 | 1 | 0.1 s | 0 | Timer counting, T2A and T2B enabled, both `FALSE` |
| 100 | 10.0 s | none | 0 | 1 | 9.9 s | 0 | Still filling |
| 200 | 20.0 s | none | 0 | 1 | 19.9 s | 0 | Still filling |
| 301 | 30.1 s | none | 0 | 1 | 30.0 s | 0 | `Fill.T >= T#30s` and no level, T2B can clear |
| 302 | 30.2 s | none | 0 | 0 | stops | 0 | `Fill_Fault` active, alarm lamp on |

Normal path: if `Level_High` becomes `TRUE` at 12.0 s, T2A clears at the next evaluation, `Fill.X` goes `FALSE`, `Full.X` goes `TRUE`, `Full.T` starts at `T#0s`, and after 3 seconds T3 returns control to `Idle`.

---

### Vendor Implementations

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Step flag | Step time | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | `StepName.X` | `StepName.T` | Implicitly declared for every step |
| CODESYS / TwinCAT 3 | `StepName.x` | `StepName.t` | IEC steps expose `.x` and `.t`. Activation of the flag and time variables may require the "Use IEC steps" setting. Additional implicit variables such as `SFCInit`, `SFCReset`, `SFCPause`, and `SFCError` control the chart as a whole |
| Rockwell Studio 5000 (Logix) | `.X` member of the step tag | `.T` member (elapsed time) | Step tags also expose preset, timeout, and related members. Verify the exact members for the controller version |
| Siemens S7-GRAPH | Step status in the sequencer's interface | Step time as a block output | S7-GRAPH provides supervision and interlock conditions per step, with a monitoring time that can raise a fault |
| GRAFCET (IEC 60848) | `Xn` (activity variable of step $n$) | `t/Xn/duration` notation | Specification language that SFC derives from. Timing is written as a delay after the step became active |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Timeout fires immediately on entry | Step time not reset because the step was re-entered through a self-loop | Loop through an intermediate step so the activation is explicit |
| Timeout never fires | Condition reads `T` while the step is inactive, or the exit transition is not enabled | Use `Step.X AND (Step.T >= preset)`, or make sure the timeout belongs to the step that is active |
| Both the event and the timeout branch clear | Conditions are not mutually exclusive | Add `AND NOT event` to the timeout condition |
| Timer value is wrong after leaving the step | Reading `T` after the step is inactive | Capture the value while `X` is `TRUE` |
| Step time is longer than the preset | Timer sampled once per scan, plus scan jitter | Allow the preset plus one scan time of tolerance |
| Counter increments many times per step entry | Counting on `Step.X` level instead of its rising edge | Use `R_TRIG` on `Step.X` or a `P1` action |
| Compile error on `Step.T` or `Step.X` | Flags not enabled, or tool uses another naming | Enable the project option and check the vendor's naming |
| Timer overflow on a long-running step | Implementation limit on the `TIME` range | Check the documented range and use a separate long-duration timer |
| Flag read from another POU is not found | Step is local to its POU | Expose the flag through an output or use the tool's instance path |
| Behavior differs on a different PLC | Different sampling point or reset behavior | Read `T` only while `X` is `TRUE` and document the assumptions |

---

### Best Practices

1. Read `StepName.T` only while `StepName.X` is `TRUE`, or combine them in the condition.
2. Give every wait step a **timeout path** that leads to a fault step, so the chart cannot stall forever.
3. Keep event and timeout transitions **mutually exclusive** by adding the negated event to the timeout condition.
4. Use the step timer for delays and timeouts that belong to one step, and use a separate `TON` for delays that must survive a step change.
5. Treat step flags and times as **read-only**, and never try to write them from user code.
6. Use the rising edge of a flag (or a `P1` action) to count entries, never its level.
7. Use flags for HMI indication and diagnostics, and keep control logic in transitions and actions where possible.
8. Choose a clear naming convention for steps, because their names become variable names such as `Fill.X` and `Fill.T`.
9. Allow for scan-time jitter when choosing short timer presets.
10. Capture timer values while the step is still active if they must be logged.
11. Document the target runtime's behavior for inactive-step timer values, self-loop restarts, and timer range.
12. Test timeout paths by holding the process event `FALSE` until the limit is reached.

---

**Key Points**

- Every step has an implicit Boolean **step flag** `Step.X` and an implicit **step timer** `Step.T` of type `TIME`.
- The flag is `TRUE` exactly while the step is active, and it is the same state that the evolution rules manipulate.
- The timer resets to `T#0s` on every activation, counts while the step is active, and stops when the step is deactivated.
- The value of `T` while the step is inactive is implementation-dependent, so read it only while `X` is `TRUE`.
- Step timers give simple timeouts, delays, and minimum-time conditions without extra timer instances.
- Timeout transitions should include the negated event so they stay mutually exclusive with the normal path.
- Timing qualifiers such as `L`, `D`, `SD`, `DS`, and `SL` rely on the same elapsed time as `Step.T`.
- In parallel structures, a waiting step's timer keeps counting, which shows how long a branch waited for the slowest one.
- Flags are read-only, and the actual elapsed time of a timeout includes up to one scan time of jitter.

**Conclusion**

Step flags and step timers make the internal state of an SFC visible and usable. The flag tells the rest of the program which steps are active, and the timer tells it how long a step has been active, restarting automatically on every entry. Used correctly, they provide timeouts, delays, interlocks, diagnostics, and HMI indication with very little extra code. Reliable designs read timers only while the step is active, keep timeout and event conditions exclusive, count entries on edges rather than levels, and document the runtime-specific behavior that the standard leaves open. Following these rules produces charts that are easy to monitor, safe against stalls, and portable across controllers.

**Related Topics**

- Initial Step and Execution Rules
- Transitions and Transition Conditions
- Actions, Action Blocks, and Qualifiers
- Alternative and Parallel Branches
- Jumps and Loops
- Timeouts and Watchdog Patterns in SFC
- Counters and Retry Logic in SFC
- Fault Handling, Abort, and Reset in SFC
- SFC Control Flags (`SFCInit`, `SFCReset`, `SFCPause`)
- Monitoring and Debugging SFC Programs