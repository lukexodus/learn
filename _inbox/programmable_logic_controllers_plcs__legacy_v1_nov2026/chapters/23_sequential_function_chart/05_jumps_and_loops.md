## Jumps and Loops

### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that lets control pass from its preceding steps to its following steps. A transition is *enabled* when all its preceding steps are active, and it is *cleared* (fired) when it is enabled and its condition is `TRUE`. Links between elements always alternate between steps and transitions.

Two constructs let a chart do more than run once from top to bottom:

- A **jump** is a directed link that ends in a named target step instead of drawing a line all the way to it. When the transition before the jump clears, the target step becomes active.
- A **loop** is a path that returns to a step that was already passed. A loop can be drawn with a long upward link or, much more commonly, with a jump.

Jumps and loops are how an SFC repeats a cycle, retries an operation, skips ahead, and returns to the initial step after a sequence completes. This reference covers the graphical rules, formal semantics, loop patterns, restrictions around parallel branches, vendor notes, and common errors.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

---

### Jumps

#### Definition and Graphical Representation

A jump is drawn as a downward-pointing arrow (or a short link ending in an arrowhead) placed below a transition, with the **name of the target step** written next to it. It stands in for a directed link from that transition to the target step.

| Property | Jump |
| --- | --- |
| Source | Always a **transition** |
| Target | Always a **step**, identified by name |
| Purpose | Continue the evolution at a step elsewhere in the chart |
| Drawn as | Arrow with target step name |
| Textual form | `TRANSITION ... FROM source TO target` (the jump is just the link) |
| Direction | Forward (skip) or backward (loop) |

Because a jump is only a notation for a link, it obeys exactly the same rule as any other link: **it must go from a transition to a step**. A jump can never end at a transition.

(svg_diagram) The following drawing shows a jump that returns control from the end of a sequence to the initial step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 400" width="520" height="400" role="img" aria-labelledby="jmpTitle">
<title id="jmpTitle">Jump to Initial Step (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Jump to Initial Step (svg_diagram)</text>

<rect x="156" y="46" width="108" height="48" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="160" y="50" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="210" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S0 Idle</text>
<line x1="210" y1="94" x2="210" y2="124" stroke="currentColor" stroke-width="2" />
<line x1="195" y1="124" x2="225" y2="124" stroke="currentColor" stroke-width="4" />
<text x="235" y="128" font-family="sans-serif" font-size="12" fill="currentColor">T1: Start_PB</text>
<line x1="210" y1="124" x2="210" y2="154" stroke="currentColor" stroke-width="2" />

<rect x="160" y="154" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="210" y="179" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S1 Process</text>
<line x1="210" y1="194" x2="210" y2="224" stroke="currentColor" stroke-width="2" />
<line x1="195" y1="224" x2="225" y2="224" stroke="currentColor" stroke-width="4" />
<text x="235" y="228" font-family="sans-serif" font-size="12" fill="currentColor">T2: Process_Done</text>
<line x1="210" y1="224" x2="210" y2="254" stroke="currentColor" stroke-width="2" />

<rect x="160" y="254" width="100" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="210" y="279" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S2 Unload</text>
<line x1="210" y1="294" x2="210" y2="324" stroke="currentColor" stroke-width="2" />
<line x1="195" y1="324" x2="225" y2="324" stroke="currentColor" stroke-width="4" />
<text x="235" y="328" font-family="sans-serif" font-size="12" fill="currentColor">T3: Unload_Done</text>

<line x1="210" y1="324" x2="210" y2="350" stroke="currentColor" stroke-width="2" marker-end="url(#jarr)" />
<text x="222" y="362" font-family="sans-serif" font-size="12" fill="currentColor">Jump to S0 Idle</text>
</svg>

#### Why Use a Jump Instead of a Drawn Link

- **Readability.** A long return line crossing the whole chart is hard to follow. A jump with a step name is compact.
- **Layout freedom.** Jumps avoid crossing links in large charts, and they allow the chart to be split across screens or pages.
- **Equivalence.** A jump is functionally identical to a drawn link, so the evolution rules do not change.

#### Evolution Semantics

Let $t$ be the transition that carries the jump, let $s_{\text{pre}}$ be its preceding step, and let $s_{\text{target}}$ be the named target step. The jump simply makes $s_{\text{target}}$ a following step of $t$:

$$\text{Post}(t) = \{ s_{\text{target}} \}$$

The usual rules then apply:

$$E_t = X_{s_{\text{pre}}} \qquad F_t = E_t \wedge C_t$$

When $t$ is cleared, $s_{\text{pre}}$ is deactivated and $s_{\text{target}}$ is activated:

$$X_{s_{\text{pre}}}^{+} = 0 \qquad X_{s_{\text{target}}}^{+} = 1$$

Two consequences follow:

- **Re-entry resets the step timer.** Activating the target step sets its elapsed time `Target.T` to `T#0s`, exactly like any other activation.
- **Activation priority.** If the target step is deactivated and activated in the same evolution, activation wins. This matters for a **self-loop** (a jump to the step that carries it), described later.

#### Types of Jump

| Type | Direction | Typical use |
| --- | --- | --- |
| **Return to initial step** | Backward | End of a cycle, so the machine is ready for the next one |
| **Loop back** | Backward | Repeat a group of steps |
| **Skip forward** | Forward | Bypass steps that are not needed |
| **Fault / abort jump** | Forward or backward | Move to a fault, reset, or safe step |
| **Self jump** | To the same step | Restart a step and its timer (use with care) |

---

### Loops

#### Definition

A **loop** is a path in the chart that leads from a step back to a step that comes earlier in the same path. Loops are always built from an **alternative divergence** (sequence selection) or from a cyclic return, never from a bare unconditional link inside a sequence that has no exit.

A loop has two parts:

1. A **loop body**, which is the set of steps repeated.
2. A **loop condition** pair, with one transition that repeats the body and one that exits it.

#### Loop Patterns

| Pattern | Structure | Description |
| --- | --- | --- |
| **Cyclic sequence** | Last transition jumps to the initial step | The whole chart repeats once per start command |
| **Counted loop** | Alternative divergence: repeat if `Count < N`, exit if `Count >= N` | Repeat a body a fixed number of times |
| **Conditional repeat (retry)** | Alternative divergence: repeat if the check failed, exit if it passed | Retry until a quality, level, or position condition is satisfied |
| **Retry with limit** | Retry plus a counter limit leading to a fault step | Retry a bounded number of times and then fail safely |
| **Continuous (free-running) loop** | Final transition `TRUE` jumps to an earlier step | Machine cycles without waiting for a command |
| **Self-loop** | Transition from a step back to itself | Re-arm a step, restart its timer |

#### Loop Structure

A loop in SFC is always an alternative divergence in which one branch goes back. Its structure is:

1. The **loop body** ends with a step, called the *decision step* (or the last step of the body).
2. An **alternative divergence** follows the decision step with at least two transitions:
   - The **repeat transition** leads, through a jump, to the first step of the body.
   - The **exit transition** leads to the step after the loop.
3. The two conditions are **mutually exclusive**, and ideally one of them is the logical negation of the other so one of them is always true once the body has finished.

The conditions satisfy:

$$C_{\text{repeat}} = \neg\, C_{\text{exit}}$$

or, for a counted loop with a count variable $n$ and limit $N$:

$$C_{\text{repeat}} = \text{Done} \wedge (n < N) \qquad C_{\text{exit}} = \text{Done} \wedge (n \ge N)$$

where `Done` is the condition that the loop body finished.

The number of iterations of a counted loop is $N$ (for a counter that starts at 0 and is incremented once per pass). If one pass of the body takes time $T_{\text{body}}$, the total loop time is approximately:

$$T_{\text{loop}} \approx N \cdot T_{\text{body}}$$

[Inference] On runtimes that clear at most one transition per path per scan, each pass also adds at least as many scans as there are transitions in the loop, so very short loops may be scan-limited rather than process-limited.

(Mermaid) The following diagram shows a counted loop that repeats a body three times, with an exit path to the next stage.

```mermaid
flowchart TD
    S0[["S0 Idle (initial step)"]]
    T1(["T1: Start_PB"])
    S1["S1 Init_Counter - Count := 0"]
    T2(["T2: TRUE"])
    S2["S2 Stamp - Stamp_Cyl on"]
    T3(["T3: Stamp_Done"])
    S3["S3 Count_Up - Count := Count + 1"]
    T4A(["T4A: Count less than 3 - repeat"])
    T4B(["T4B: Count at least 3 - exit"])
    S4["S4 Unload"]
    T5(["T5: Unload_Done"])

    S0 --> T1 --> S1 --> T2 --> S2 --> T3 --> S3
    S3 --> T4A --> S2
    S3 --> T4B --> S4 --> T5 --> S0
```

#### Where to Increment Counters

The counter should change in a place that runs **exactly once per pass**. In SFC, this is an action with the `P1` qualifier (pulse on step activation) or an action in a dedicated step that is active for a single evolution.

- Do **not** increment in an `N` action. An `N` action executes every scan while the step is active, so the counter would grow on every scan.
- Do not increment inside a transition condition, because conditions should be free of side effects.
- A dedicated `Count_Up` step with a `P1` action is the most portable approach.

```iecst
STEP Count_Up:
    Increment_Count(P1);   // executes once, when the step becomes active
END_STEP
```

Here `Increment_Count` is an action whose body contains `Count := Count + 1;`.

---

### Restrictions in Parallel Structures

Jumps are safe in sequences and alternative branches, but they must be handled carefully near **parallel branches**, because each parallel branch holds one active step of its own.

| Jump scenario | What happens | Result | Fix |
| --- | --- | --- | --- |
| Jump **out of** one parallel branch to a step outside | That branch's step is deactivated, but the other branches stay active | Orphaned active steps that never finish | Let all branches converge first, then jump |
| Jump **into** one parallel branch from outside | Only one branch is activated | The parallel convergence never sees all its branches | Enter through the parallel divergence |
| Jump **between** two parallel branches | Moves the token from one branch to the other | Branch A is left without an active step, branch B gets two | Do not jump between branches |
| Jump **within one branch** (loop inside a branch) | Only that branch repeats | Legal, other branches continue independently | Keep the loop fully inside the branch |
| Jump from after a parallel convergence back to before the divergence | Whole structure restarts cleanly | Legal | Typical cyclic pattern |

**Well-formedness rule:** a jump must not cross the boundary of a parallel structure. Every jump should start and end at the same nesting level, or leave only after the structure has fully converged.

[Inference] Some tools reject jumps that cross parallel boundaries at compile time, while others accept them and leave the problem for runtime. Rely on the rule above rather than on the tool's checks.

---

### Safety and Termination

A chart with a loop can run forever if the exit condition is never met. The following checks help:

- **Every loop needs an exit.** Check that the exit condition can actually become true.
- **Bound the loop.** Add a retry counter or a step timer (`Step.T`) that leads to a fault step.
- **Do not create a loop with all transitions `TRUE`.** An unconditional loop that never waits for an event can spin through its steps as fast as the runtime allows. In practice, most tools execute at most one transition per scan, so the loop would simply run at scan rate. The result is a hot loop, and outputs may toggle every scan.
- **Do not rely on a transition being slow.** Make every loop body wait for a real process event, such as a sensor, timer, or operator acknowledgment.
- **Provide a path to the initial step.** Every loop should be escapable by a reset or fault transition.

#### Scan Behavior of a Loop

[Inference] On a runtime that advances each active path by at most one transition per scan, a loop of $m$ transitions with all conditions already `TRUE` takes $m$ scans per lap:

$$t_{\text{lap}} \ge m \cdot t_{\text{scan}}$$

Runtimes that allow several transitions to clear in a single scan could run laps faster. This is vendor-dependent.

---

### Self-Loops and Step Restart

A **self-loop** is a transition whose source and target are the same step.

When the transition clears, the step is both deactivated (as a preceding step) and activated (as a following step). Activation has priority over deactivation, so the step **stays active**. The step's elapsed time is expected to restart at `T#0s`, but this is implementation-dependent.

[Inference] Some runtimes treat a self-loop as re-activation (timer reset, `P1` actions fire again), while others may not distinguish it from staying active. Test the target runtime before depending on this behavior.

A more portable alternative is to loop through an intermediate step:

```text
Wait --> (condition) --> Restart_Step --> (TRUE) --> Wait
```

This makes the restart explicit, fires `P1` actions of `Wait` again, and resets `Wait.T` on every platform.

---

### Examples

**Example: Cyclic Sequence with Return to the Initial Step**

This is the most common use of a jump. The last transition returns to `Idle`.

```iecst
PROGRAM Conveyor
  VAR_INPUT
    Start_PB    : BOOL;
    Part_At_End : BOOL;
    Cleared     : BOOL;
  END_VAR
  VAR_OUTPUT
    Motor : BOOL;
    Lamp  : BOOL;
  END_VAR

  INITIAL_STEP Idle:   END_STEP
  STEP Run:            Motor(N); END_STEP
  STEP Clear_Part:     Lamp(N);  END_STEP

  TRANSITION T1 FROM Idle       TO Run        := Start_PB;     END_TRANSITION
  TRANSITION T2 FROM Run        TO Clear_Part := Part_At_End;  END_TRANSITION
  TRANSITION T3 FROM Clear_Part TO Idle       := Cleared;      END_TRANSITION   // jump to initial step
END_PROGRAM
```

`T3` targets `Idle`, so in the graphical editor it is drawn as a jump arrow labeled `Idle`. Both outputs use `N` actions, so they turn off automatically when control returns to the initial step.

**Example: Counted Loop**

A press stamps a part three times before unloading.

```iecst
PROGRAM Stamper
  VAR_INPUT
    Start_PB    : BOOL;
    Stamp_Done  : BOOL;
    Unload_Done : BOOL;
  END_VAR
  VAR_OUTPUT
    Stamp_Cyl   : BOOL;
    Unload_Cyl  : BOOL;
  END_VAR
  VAR
    Count : INT;
  END_VAR

  INITIAL_STEP Idle: END_STEP
  STEP Init_Counter:  Reset_Count(P1);     END_STEP     // Count := 0
  STEP Stamp:         Stamp_Cyl(N);        END_STEP
  STEP Count_Up:      Increment_Count(P1); END_STEP     // Count := Count + 1
  STEP Unload:        Unload_Cyl(N);       END_STEP

  TRANSITION T1  FROM Idle         TO Init_Counter := Start_PB;                   END_TRANSITION
  TRANSITION T2  FROM Init_Counter TO Stamp        := TRUE;                       END_TRANSITION
  TRANSITION T3  FROM Stamp        TO Count_Up     := Stamp_Done;                 END_TRANSITION

  // Alternative divergence: repeat or exit (mutually exclusive)
  TRANSITION T4A FROM Count_Up TO Stamp  := Count < 3;  END_TRANSITION   // jump back to Stamp
  TRANSITION T4B FROM Count_Up TO Unload := Count >= 3; END_TRANSITION

  TRANSITION T5  FROM Unload TO Idle := Unload_Done; END_TRANSITION      // jump to initial step
END_PROGRAM
```

The repeat transition `T4A` is the jump back to `Stamp`. `Count_Up` is active for a single evolution because both `T4A` and `T4B` are evaluated immediately, and exactly one of them is true for any value of `Count`.

**Example: Retry with a Limit and a Fault Exit**

A gripper tries to close up to three times before the sequence faults.

```iecst
VAR
    Attempts : INT;
END_VAR

STEP Grip:       Gripper_Close(N);   END_STEP
STEP Check:      END_STEP
STEP Retry:      Add_Attempt(P1);    END_STEP     // Attempts := Attempts + 1
STEP Fault:      Fault_Lamp(N);      END_STEP
STEP Lift:       Lift_Cyl(N);        END_STEP

TRANSITION T1  FROM Grip  TO Check := Grip_Settle_Time_Done;           END_TRANSITION
TRANSITION T2A FROM Check TO Lift  := Part_Held;                        END_TRANSITION
TRANSITION T2B FROM Check TO Retry := NOT Part_Held AND Attempts < 3;   END_TRANSITION
TRANSITION T2C FROM Check TO Fault := NOT Part_Held AND Attempts >= 3;  END_TRANSITION
TRANSITION T3  FROM Retry TO Grip  := TRUE;                             END_TRANSITION   // jump back to Grip
TRANSITION T4  FROM Fault TO Idle  := Ack_PB;                           END_TRANSITION   // jump to initial step
```

The three conditions on `Check` are mutually exclusive and cover every case, so the chart cannot stall. The loop is bounded because `Attempts` eventually reaches the limit.

**Example: Skip Forward**

A rinse step is bypassed when the product does not need it.

```iecst
TRANSITION T1A FROM Wash TO Rinse := Needs_Rinse;       END_TRANSITION
TRANSITION T1B FROM Wash TO Dry   := NOT Needs_Rinse;   END_TRANSITION   // forward jump over Rinse
```

**Output**

Scan-by-scan trace of the counted loop example. This assumes a runtime that clears at most one transition per path per scan, and shows the active step after each scan's evolution.

| Scan | Inputs that changed | Count | Active step | Event |
| --- | --- | --- | --- | --- |
| 0 | none | n/a | `Idle` | Initialization |
| 1 | `Start_PB = 1` | n/a | `Init_Counter` | T1 cleared. `Count := 0` on activation |
| 2 | none | 0 | `Stamp` | T2 cleared. `Stamp_Cyl` on |
| 3 | `Stamp_Done = 1` | 0 | `Count_Up` | T3 cleared. `Count := 1` on activation |
| 4 | `Stamp_Done = 0` | 1 | `Stamp` | T4A cleared (1 < 3). Loop repeats |
| 5 | `Stamp_Done = 1` | 1 | `Count_Up` | T3 cleared. `Count := 2` |
| 6 | `Stamp_Done = 0` | 2 | `Stamp` | T4A cleared (2 < 3). Loop repeats |
| 7 | `Stamp_Done = 1` | 2 | `Count_Up` | T3 cleared. `Count := 3` |
| 8 | none | 3 | `Unload` | T4B cleared (3 >= 3). Loop exits. `Unload_Cyl` on |
| 9 | `Unload_Done = 1` | 3 | `Idle` | T5 cleared. Jump to the initial step |

---

### Vendor Implementations

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Jump | Loop support | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | Directed link to a named step | Alternative branch with a backward link or jump | Textual form expresses jumps through the `TO` clause of a transition |
| CODESYS / TwinCAT 3 | Jump element with a target step name | Alternative branch with a jump | The editor checks that a jump target exists |
| Rockwell Studio 5000 (Logix) | Jump to a step by name or label | Selection branch with a jump | Verify behavior of jumps near simultaneous branches |
| Siemens S7-GRAPH | Jump (`Jump to step`) element | Alternative branch with a jump or a link back | Cyclic sequences usually close with a jump to the initial step |
| GRAFCET (IEC 60848) | Return arrow to the target step | OR divergence with a return | Specification language that SFC derives from |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Counter grows by hundreds per pass | Increment placed in an `N` action | Use a `P1` action or a dedicated single-evolution step |
| Loop never exits | Exit condition cannot become true, or counter not reset | Reset the counter before entering the loop and add a bounded retry limit |
| Chart stalls at the loop decision | Repeat and exit conditions do not cover all cases | Make them complementary, or add a default branch |
| Loop runs at scan rate and outputs flicker | All transitions in the loop are `TRUE` | Add a real wait condition, such as a sensor, timer, or acknowledgment |
| Orphaned active steps after a jump | Jump left a parallel branch before convergence | Converge first, then jump |
| Parallel convergence never fires after a jump | Jump entered only one branch | Enter through the parallel divergence |
| Step timer does not restart on a self-loop | Runtime does not treat a self-loop as re-activation | Loop through an intermediate step |
| Stored output stays on after a loop returns to `Idle` | `S` action never reset | Add an `R` action in the initial step, or use `N` actions |
| Jump target not found | Target step renamed or deleted | Rename the jump target and rebuild |
| Behavior differs on a different PLC | Different scan behavior or self-loop handling | Avoid relying on implementation-specific behavior, and document assumptions |

---

### Best Practices

1. Use jumps to return to the initial step at the end of a cycle, and make the initial step a safe, idle state.
2. Build every loop from an alternative divergence with **exclusive**, complementary repeat and exit conditions.
3. Bound every loop with a counter limit or a step timer, and route the limit to a fault step.
4. Increment counters in `P1` actions or in dedicated single-evolution steps, not in `N` actions.
5. Reset counters before entering a loop, for example in the step before the loop.
6. Make every loop body wait on a real process event.
7. Keep jumps inside their own nesting level. Do not jump into or out of a single parallel branch.
8. Prefer an intermediate step to a self-loop when a step must restart cleanly.
9. Give jump targets descriptive step names so the jump label documents the intent, for example `Idle`, `Stamp`, or `Retry`.
10. Add a reset or fault path so any loop can be escaped.
11. Test the exit path and the limit path of every loop, not only the normal repeat path.

---

**Key Points**

- A **jump** is a directed link from a transition to a named step. It is a drawing convenience and follows the same evolution rules as any other link.
- A **loop** is a path that returns to an earlier step, normally built from an alternative divergence with one backward jump.
- A loop needs complementary, mutually exclusive repeat and exit conditions, and an exit that can actually be reached.
- Activating the target step resets its elapsed time and fires its `P1` actions again.
- Counters must change once per pass, so use `P1` actions or dedicated single-evolution steps rather than `N` actions.
- Jumps must not cross the boundary of a parallel structure, because the other branches would be left orphaned or the convergence would never fire.
- Self-loops depend on implementation behavior, so an intermediate step is the portable alternative.
- Bound retries with a limit and a fault path so a loop cannot run forever.

**Conclusion**

Jumps and loops give an SFC its cyclic, repeating, and recovering behavior. Jumps keep large charts readable and connect any transition to any step, most often to return to the initial step at the end of a cycle. Loops, built from an alternative divergence with one backward jump, allow counted repetition, retries, and continuous cycling. Safe designs rely on exclusive loop conditions, bounded iteration, counters that change exactly once per pass, and jumps that respect parallel-branch boundaries. Following these rules produces charts that are deterministic, easy to monitor through step flags, and portable across controllers.

**Related Topics**

- Initial Step and Execution Rules
- Alternative and Parallel Branches
- Transitions and Transition Conditions
- Actions, Action Blocks, and Qualifiers
- Step Flags and Step Elapsed Time
- Counters and Retry Logic in SFC
- Timeouts and Watchdog Patterns in SFC
- Fault Handling, Abort, and Reset in SFC
- SFC Retentive Behavior and Initialization
- Converting a Process Description into an SFC