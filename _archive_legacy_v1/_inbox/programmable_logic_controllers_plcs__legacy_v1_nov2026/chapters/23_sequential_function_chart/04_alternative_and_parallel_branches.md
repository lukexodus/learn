## Alternative and Parallel Branches

### Overview

A **Sequential Function Chart (SFC)** is the IEC 61131-3 language that organizes a PLC program as steps, transitions, and actions. A **step** is a state that is either active or inactive. A **transition** is a Boolean condition that lets control pass from the preceding steps to the following steps. A transition is *enabled* when all its preceding steps are active, and it is *cleared* (fired) when it is enabled and its condition is `TRUE`.

A single chain of step, transition, step, transition covers only strictly linear processes. Real machines need two more behaviors:

- **Choosing** one path out of several, depending on process conditions. This is the **alternative branch**, called *sequence selection* in IEC 61131-3 and *OR divergence* in GRAFCET.
- **Running** several paths at the same time and waiting for all of them to finish. This is the **parallel branch**, called *simultaneous sequences* in IEC 61131-3 and *AND divergence* in GRAFCET.

This reference covers the graphical rules, formal evolution semantics, nesting, priority handling, structural errors, vendor terminology, and design patterns.

Behavior described as "implementation-dependent" or "vendor-dependent" may vary by PLC manufacturer, programming tool, and runtime version. Verify it against the documentation of the target controller.

---

### Terminology

| Concept | IEC 61131-3 term | GRAFCET term | Common vendor terms |
| --- | --- | --- | --- |
| Choose one path | Sequence selection | OR divergence / convergence | Alternative branch, selection branch |
| Run all paths together | Simultaneous sequences | AND divergence / convergence | Parallel branch, simultaneous branch |
| Single horizontal line | Selection bracket | OR bracket | Alternative bar |
| Double horizontal line | Synchronization bar | AND bracket | Parallel bar |

---

### Graphical Structure

The most useful way to remember the two constructs is by what brackets the structure.

| Construct | Opening element | Branch contents | Closing element | Line style |
| --- | --- | --- | --- | --- |
| **Alternative branch** | A **step**, then the horizontal line | Each branch **begins and ends with a transition** | Horizontal line, then a **step** | Single line |
| **Parallel branch** | A **transition**, then the horizontal line | Each branch **begins and ends with a step** | Horizontal line, then a **transition** | Double line |

In short, alternative branches are bracketed by steps and carry transitions inside each branch. Parallel branches are bracketed by transitions and carry steps inside each branch. This follows from the rule that steps and transitions must always alternate along any path.

(svg_diagram) The following drawing shows an alternative branch with three mutually exclusive paths.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 360" width="580" height="360" role="img" aria-labelledby="altTitle">
<title id="altTitle">Alternative Branch (svg_diagram)</title>
<text x="20" y="20" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Alternative Branch (svg_diagram)</text>

<rect x="210" y="36" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="59" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S1 Measure</text>
<line x1="260" y1="72" x2="260" y2="104" stroke="currentColor" stroke-width="2" />

<line x1="100" y1="104" x2="420" y2="104" stroke="currentColor" stroke-width="2" />

<line x1="100" y1="104" x2="100" y2="134" stroke="currentColor" stroke-width="2" />
<line x1="85" y1="134" x2="115" y2="134" stroke="currentColor" stroke-width="4" />
<text x="120" y="138" font-family="sans-serif" font-size="11" fill="currentColor">T1: Is_Small</text>
<line x1="100" y1="134" x2="100" y2="164" stroke="currentColor" stroke-width="2" />
<rect x="50" y="164" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="100" y="187" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S2 Gate_A</text>
<line x1="100" y1="200" x2="100" y2="226" stroke="currentColor" stroke-width="2" />
<line x1="85" y1="226" x2="115" y2="226" stroke="currentColor" stroke-width="4" />
<text x="120" y="230" font-family="sans-serif" font-size="11" fill="currentColor">T4: Gate_A_Done</text>
<line x1="100" y1="226" x2="100" y2="256" stroke="currentColor" stroke-width="2" />

<line x1="260" y1="104" x2="260" y2="134" stroke="currentColor" stroke-width="2" />
<line x1="245" y1="134" x2="275" y2="134" stroke="currentColor" stroke-width="4" />
<text x="280" y="138" font-family="sans-serif" font-size="11" fill="currentColor">T2: Is_Medium</text>
<line x1="260" y1="134" x2="260" y2="164" stroke="currentColor" stroke-width="2" />
<rect x="210" y="164" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="187" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S3 Gate_B</text>
<line x1="260" y1="200" x2="260" y2="226" stroke="currentColor" stroke-width="2" />
<line x1="245" y1="226" x2="275" y2="226" stroke="currentColor" stroke-width="4" />
<text x="280" y="230" font-family="sans-serif" font-size="11" fill="currentColor">T5: Gate_B_Done</text>
<line x1="260" y1="226" x2="260" y2="256" stroke="currentColor" stroke-width="2" />

<line x1="420" y1="104" x2="420" y2="134" stroke="currentColor" stroke-width="2" />
<line x1="405" y1="134" x2="435" y2="134" stroke="currentColor" stroke-width="4" />
<text x="440" y="138" font-family="sans-serif" font-size="11" fill="currentColor">T3: Is_Large</text>
<line x1="420" y1="134" x2="420" y2="164" stroke="currentColor" stroke-width="2" />
<rect x="370" y="164" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="420" y="187" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S4 Gate_C</text>
<line x1="420" y1="200" x2="420" y2="226" stroke="currentColor" stroke-width="2" />
<line x1="405" y1="226" x2="435" y2="226" stroke="currentColor" stroke-width="4" />
<text x="440" y="230" font-family="sans-serif" font-size="11" fill="currentColor">T6: Gate_C_Done</text>
<line x1="420" y1="226" x2="420" y2="256" stroke="currentColor" stroke-width="2" />

<line x1="100" y1="256" x2="420" y2="256" stroke="currentColor" stroke-width="2" />
<line x1="260" y1="256" x2="260" y2="288" stroke="currentColor" stroke-width="2" />
<rect x="210" y="288" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="311" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S5 Pack</text>
<text x="20" y="348" font-family="sans-serif" font-size="11" fill="currentColor">Single horizontal lines mark alternative divergence and convergence. Only one branch is taken.</text>
</svg>

(svg_diagram) The following drawing shows a parallel branch with two simultaneous paths that synchronize before continuing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 415" width="540" height="415" role="img" aria-labelledby="parTitle">
<title id="parTitle">Parallel Branch (svg_diagram)</title>
<text x="20" y="20" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Parallel Branch (svg_diagram)</text>

<rect x="210" y="34" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="57" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S1 Idle</text>
<line x1="260" y1="70" x2="260" y2="92" stroke="currentColor" stroke-width="2" />

<line x1="245" y1="92" x2="275" y2="92" stroke="currentColor" stroke-width="4" />
<text x="285" y="96" font-family="sans-serif" font-size="11" fill="currentColor">T1: Start_PB</text>
<line x1="260" y1="92" x2="260" y2="118" stroke="currentColor" stroke-width="2" />

<line x1="150" y1="118" x2="370" y2="118" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="123" x2="370" y2="123" stroke="currentColor" stroke-width="2" />

<line x1="150" y1="123" x2="150" y2="146" stroke="currentColor" stroke-width="2" />
<rect x="100" y="146" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="169" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S2 Fill</text>
<line x1="150" y1="182" x2="150" y2="206" stroke="currentColor" stroke-width="2" />
<line x1="135" y1="206" x2="165" y2="206" stroke="currentColor" stroke-width="4" />
<text x="170" y="210" font-family="sans-serif" font-size="11" fill="currentColor">T2: Level_OK</text>
<line x1="150" y1="206" x2="150" y2="230" stroke="currentColor" stroke-width="2" />
<rect x="100" y="230" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="253" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S4 Fill_Done</text>
<line x1="150" y1="266" x2="150" y2="290" stroke="currentColor" stroke-width="2" />

<line x1="370" y1="123" x2="370" y2="146" stroke="currentColor" stroke-width="2" />
<rect x="320" y="146" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="370" y="169" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S3 Heat</text>
<line x1="370" y1="182" x2="370" y2="206" stroke="currentColor" stroke-width="2" />
<line x1="355" y1="206" x2="385" y2="206" stroke="currentColor" stroke-width="4" />
<text x="390" y="210" font-family="sans-serif" font-size="11" fill="currentColor">T3: Temp_OK</text>
<line x1="370" y1="206" x2="370" y2="230" stroke="currentColor" stroke-width="2" />
<rect x="320" y="230" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="370" y="253" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S5 Heat_Done</text>
<line x1="370" y1="266" x2="370" y2="290" stroke="currentColor" stroke-width="2" />

<line x1="150" y1="290" x2="370" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="295" x2="370" y2="295" stroke="currentColor" stroke-width="2" />
<line x1="260" y1="295" x2="260" y2="316" stroke="currentColor" stroke-width="2" />

<line x1="245" y1="316" x2="275" y2="316" stroke="currentColor" stroke-width="4" />
<text x="285" y="320" font-family="sans-serif" font-size="11" fill="currentColor">T4: TRUE (needs S4 and S5)</text>
<line x1="260" y1="316" x2="260" y2="342" stroke="currentColor" stroke-width="2" />
<rect x="210" y="342" width="100" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="260" y="365" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S6 Discharge</text>
<text x="20" y="402" font-family="sans-serif" font-size="11" fill="currentColor">Double horizontal lines mark parallel divergence and convergence. All branches are used.</text>
</svg>

---

### Alternative Branches

#### Definition

An **alternative branch** (sequence selection) lets the chart follow exactly one of several possible paths after a step. Each path begins with its own transition. When the step is active, the transition conditions of all branches are evaluated, and the branch whose transition becomes `TRUE` is taken.

#### Evolution Semantics

Let $s$ be the step before the divergence, let $t_1,\dots,t_n$ be the first transition of each branch, and let $C_i$ be the condition of $t_i$. Every $t_i$ has $s$ as its only preceding step, so each is enabled whenever $s$ is active:

$$F_{t_i} = X_s \wedge C_i$$

When one of these transitions is cleared, $s$ is deactivated and the first step of the chosen branch is activated. The other branches stay untouched and inactive.

**Mutual exclusivity.** A well-formed alternative branch is designed so that at most one condition can be true at a time:

$$\forall\, i \ne j:\ \neg\,(C_i \wedge C_j)$$

**Priority.** If the conditions can overlap, the outcome depends on evaluation priority. With an explicit priority order $1,2,\dots,n$, the effective firing condition is:

$$F_{t_i} = X_s \wedge C_i \wedge \bigwedge_{j<i} \neg C_j$$

The standard provides an optional `PRIORITY` attribute on transitions in its textual form. Without an explicit priority, the order is typically left to right, but this is implementation-dependent. Some tools evaluate all branch conditions in a single pass and give the leftmost true branch precedence. Others use the order in which the transitions were created. The portable approach is to write conditions that cannot overlap.

**Default branch.** To guarantee that the chart never stalls at a divergence, add a catch-all branch whose condition is the negation of all others:

$$C_{\text{default}} = \neg\,(C_1 \vee C_2 \vee \dots \vee C_{n-1})$$

**Branch duration.** Only the chosen branch runs, so the time spent in the structure equals the duration of that branch:

$$T_{\text{alt}} = T_k,\quad k = \text{selected branch}$$

#### Branch Patterns

| Pattern | Description | Typical use |
| --- | --- | --- |
| **Choice** | Two or more branches with different steps | Product type, recipe selection, auto or manual mode |
| **Bypass (skip)** | One branch contains only a transition and no steps | Optional operation, such as skipping a rinse cycle |
| **Loop (repeat)** | One branch returns to an earlier step through a backward link | Repeat a step until a counter or quality condition is met |
| **Abort / fault** | One branch leads to a fault or safe step | Timeout or error handling |
| **Default** | Branch with the negated combined condition | Avoid stalling when no condition matches |

#### Example: Loop with a Counter

A loop is an alternative divergence where one branch goes back. This example repeats a stamping step four times:

```iecst
TRANSITION T_Repeat FROM Stamp TO Stamp_Wait := Stamp_Done AND (Count < 4); END_TRANSITION
TRANSITION T_Exit   FROM Stamp TO Unload     := Stamp_Done AND (Count >= 4); END_TRANSITION
```

The two conditions are mutually exclusive because `Count < 4` and `Count >= 4` cannot be true together.

---

### Parallel Branches

#### Definition

A **parallel branch** (simultaneous sequences) splits one path into several paths that are all active at the same time, and later joins them again. It models operations that run independently, such as filling a tank while heating another vessel.

#### Evolution Semantics

**Parallel divergence.** A single transition $t$ is followed by $n$ branches. When $t$ is cleared, **all** first steps of the branches are activated together:

$$F_t = X_{\text{pre}} \wedge C_t \;\Rightarrow\; X_{b_1}^{+} = X_{b_2}^{+} = \dots = X_{b_n}^{+} = 1$$

Here $X_{b_i}$ is the active flag of the first step of branch $i$.

**Parallel convergence.** A single transition follows the last steps of all branches. It is enabled only when **every** branch has reached its end step:

$$E_t = \bigwedge_{s \in \text{Pre}(t)} X_s \qquad F_t = E_t \wedge C_t$$

This is the **synchronization** property. A branch that finishes early waits in its last step until all the others arrive.

**Join time.** The elapsed time of the whole structure is set by the slowest branch:

$$T_{\text{join}} = \max\,(T_1, T_2, \dots, T_n)$$

**Marking.** The set of active steps, called the *marking*, grows with each divergence. Before a parallel divergence with $n$ branches, one step is active in the structure. After it, $n$ steps are active, and after the convergence one is active again.

#### Independence and Concurrency

- Branches evolve independently. A step transition in one branch has no effect on the others.
- This is logical concurrency, not hardware parallelism. The PLC still scans the program sequentially. The runtime evaluates the active steps of all branches in an implementation-defined order within each scan.
- Because order is implementation-defined, two branches that write the same output or variable can conflict. The value written last in the scan wins, and that order may vary by tool.

#### Waiting Steps

The last step of a branch that finishes early remains active until the convergence fires. The following rules keep these waiting steps harmless:

- Give waiting steps **no actions**, or only actions that are safe to run indefinitely.
- Do not use `N` actions that keep driving outputs in a waiting step unless that is intended.
- Name them clearly, for example `Fill_Done` or `Heat_Done`.

---

### Choosing Between the Two

| Question | Alternative branch | Parallel branch |
| --- | --- | --- |
| How many paths run? | Exactly one | All of them |
| Which element opens it? | A step | A transition |
| Which element closes it? | A step | A transition |
| What decides entry? | Which branch condition is true | One shared transition |
| What happens at the end? | Whichever branch ran continues | Waits for all branches |
| Typical purpose | Decision, mode, product type, fault handling | Simultaneous process tasks, synchronization |
| Main risk | Overlapping or missing conditions | Deadlock, shared-resource conflict |

---

### Nesting and Combination

Alternative and parallel structures can be nested inside branches of each other, as long as each structure is opened and closed cleanly:

- An **alternative branch inside a parallel branch** is legal. The alternative must converge back to a single step before the parallel convergence.
- A **parallel branch inside an alternative branch** is legal. The parallel structure must fully converge before the alternative convergence.
- The maximum number of branches and the maximum nesting depth are implementation-dependent.

**Well-formedness rule:** every divergence is closed by a convergence of the **same kind**, and any nested structure lies completely inside one branch of its parent.

(Mermaid) The following diagram shows a parallel branch in which one branch contains a nested alternative branch with a timeout path.

```mermaid
flowchart TD
    S0[["S0 Idle (initial step)"]]
    T1(["T1: Start_PB - parallel divergence"])
    S1["S1 Fill"]
    S2["S2 Heat"]
    T2(["T2: Level_OK"])
    S3["S3 Fill_Done"]
    T3A(["T3A: Temp_OK - priority 1"])
    T3B(["T3B: Heat.T at least 60 s AND NOT Temp_OK - priority 2"])
    S4["S4 Heat_OK"]
    S5["S5 Heat_Timeout"]
    T4A(["T4A: TRUE"])
    T4B(["T4B: Ack_PB"])
    S6["S6 Heat_Done"]
    T5(["T5: TRUE - parallel convergence, needs S3 and S6"])
    S7["S7 Discharge"]
    T6(["T6: Tank_Empty"])

    S0 --> T1
    T1 --> S1
    T1 --> S2
    S1 --> T2 --> S3
    S2 --> T3A --> S4
    S2 --> T3B --> S5
    S4 --> T4A --> S6
    S5 --> T4B --> S6
    S3 --> T5
    S6 --> T5
    T5 --> S7 --> T6 --> S0
```

---

### Structural Errors and Their Consequences

Some combinations of branch types look plausible on the drawing but break the evolution rules.

| Construct | What happens | Result | Fix |
| --- | --- | --- | --- |
| Alternative divergence closed by a **parallel** convergence | Only one branch is ever active, but the convergence needs all of them | **Deadlock**: the convergence transition never becomes enabled | Close with an alternative convergence |
| Parallel divergence closed by an **alternative** convergence | The first branch to finish clears its own convergence and continues while the other branches are still running | Orphaned active steps, or a downstream step activated more than once | Close with a parallel convergence |
| **Jump out** of one parallel branch | The other branches remain active | Orphaned steps that never finish | Let all branches converge first, then jump |
| **Jump into** a parallel branch | Only one branch is activated | The convergence never sees all its branches | Enter through the divergence |
| Alternative conditions that overlap | Several transitions could clear | Result depends on priority or evaluation order | Make conditions exclusive or assign priority |
| Alternative conditions that do not cover all cases | No transition is true | Chart stalls at the divergence | Add a default branch or a timeout |
| Parallel branches writing the same variable | Writes happen in implementation order | Race condition, unpredictable output | Give each branch its own variables |
| Parallel branch with no timeout or fault exit | One branch never finishes | The whole structure waits indefinitely | Add a timeout alternative inside the branch |

[Inference] The exact diagnostics, such as compile-time errors versus warnings, vary by tool. Some tools reject the first four constructs, while others accept them and leave the problem for runtime.

---

### Execution Scan Model

Most runtimes handle branches within a cyclic model like this:

1. Read inputs and update the process image.
2. For each active step, examine the transitions that follow it. For an alternative divergence, examine each branch's first transition. For a parallel convergence, check whether all end steps are active.
3. Clear every enabled transition whose condition is `TRUE`. Deactivate its preceding steps and activate its following steps, with activation taking priority if a step is both deactivated and activated.
4. Execute the actions of all active steps, in all parallel branches, according to their qualifiers.
5. Perform the final execution of actions whose steps were just deactivated.
6. Write outputs.

[Inference] Many runtimes advance each active path by at most one transition per scan. Under that model a path of $n$ consecutive transitions takes at least $n$ scans, and the branches of a parallel structure advance in the same scan independently.

---

### Examples

**Example: Product Sorting with Alternative Branches**

A sorter diverts parts into three chutes based on measured size. The conditions are written to be mutually exclusive, and the last branch is the default.

```iecst
PROGRAM Sorter
  VAR_INPUT
    Start_PB  : BOOL;
    Size_mm   : REAL;
    Gate_Done : BOOL;
  END_VAR
  VAR_OUTPUT
    Gate_A, Gate_B, Gate_C : BOOL;
  END_VAR

  INITIAL_STEP Idle: END_STEP
  STEP Measure: END_STEP
  STEP Chute_A: Gate_A(N); END_STEP
  STEP Chute_B: Gate_B(N); END_STEP
  STEP Chute_C: Gate_C(N); END_STEP
  STEP Pack:    END_STEP

  TRANSITION T0 FROM Idle TO Measure := Start_PB; END_TRANSITION

  // Alternative divergence
  TRANSITION T1 FROM Measure TO Chute_A := Size_mm < 20.0; END_TRANSITION
  TRANSITION T2 FROM Measure TO Chute_B := (Size_mm >= 20.0) AND (Size_mm < 40.0); END_TRANSITION
  TRANSITION T3 FROM Measure TO Chute_C := Size_mm >= 40.0; END_TRANSITION

  // Alternative convergence
  TRANSITION T4 FROM Chute_A TO Pack := Gate_Done; END_TRANSITION
  TRANSITION T5 FROM Chute_B TO Pack := Gate_Done; END_TRANSITION
  TRANSITION T6 FROM Chute_C TO Pack := Gate_Done; END_TRANSITION

  TRANSITION T7 FROM Pack TO Idle := TRUE; END_TRANSITION
END_PROGRAM
```

The three conditions on `Measure` partition the range of `Size_mm`, so exactly one is true for any value. Each gate output uses an `N` action, so it turns off automatically when its step is deactivated.

**Example: Fill and Heat with Parallel Branches and a Nested Timeout**

This is the chart drawn in the Mermaid diagram above. It combines a parallel structure with an alternative structure nested in the heating branch.

```iecst
PROGRAM BatchSequence
  VAR_INPUT
    Start_PB   : BOOL;
    Level_OK   : BOOL;
    Temp_OK    : BOOL;
    Ack_PB     : BOOL;
    Tank_Empty : BOOL;
  END_VAR
  VAR_OUTPUT
    Inlet_Valve : BOOL;
    Heater      : BOOL;
    Drain_Valve : BOOL;
    Alarm_Lamp  : BOOL;
  END_VAR

  INITIAL_STEP Idle:         END_STEP
  STEP Fill:                 Inlet_Valve(N); END_STEP
  STEP Fill_Done:            END_STEP
  STEP Heat:                 Heater(N);      END_STEP
  STEP Heat_OK:              END_STEP
  STEP Heat_Timeout:         Alarm_Lamp(N);  END_STEP
  STEP Heat_Done:            END_STEP
  STEP Discharge:            Drain_Valve(N); END_STEP

  // Parallel divergence: one transition, two branches
  TRANSITION T1 FROM Idle TO (Fill, Heat) := Start_PB; END_TRANSITION

  // Branch A
  TRANSITION T2 FROM Fill TO Fill_Done := Level_OK; END_TRANSITION

  // Branch B: alternative divergence with priority
  TRANSITION T3A (PRIORITY := 1) FROM Heat TO Heat_OK := Temp_OK; END_TRANSITION
  TRANSITION T3B (PRIORITY := 2) FROM Heat TO Heat_Timeout :=
      (Heat.T >= T#60s) AND NOT Temp_OK; END_TRANSITION

  // Branch B: alternative convergence
  TRANSITION T4A FROM Heat_OK      TO Heat_Done := TRUE;   END_TRANSITION
  TRANSITION T4B FROM Heat_Timeout TO Heat_Done := Ack_PB; END_TRANSITION

  // Parallel convergence: needs both branch end steps active
  TRANSITION T5 FROM (Fill_Done, Heat_Done) TO Discharge := TRUE; END_TRANSITION

  TRANSITION T6 FROM Discharge TO Idle := Tank_Empty; END_TRANSITION
END_PROGRAM
```

Notes on this example:

- `(Fill, Heat)` and `(Fill_Done, Heat_Done)` are the textual forms of the parallel divergence and convergence. Support for this textual syntax and for the `PRIORITY` attribute varies by tool, and many tools offer only the graphical editor.
- `Heat.T` is the elapsed time of step `Heat`, which is the time since it last became active.
- `Fill_Done` and `Heat_Done` are waiting steps with no actions, as recommended.
- `T3B` includes `AND NOT Temp_OK`, so it cannot overlap with `T3A` even if the priority setting is ignored.
- `T4A` and `T4B` bring the two alternative paths back to a single step, so the parallel convergence sees exactly one end step for branch B.

**Output**

Scan-by-scan trace of the normal path, assuming a runtime that clears at most one transition per path per scan.

| Scan | Inputs that changed | Active steps after evolution | Event |
| --- | --- | --- | --- |
| 0 | none | `Idle` | Initialization |
| 1 | `Start_PB = 1` | `Fill`, `Heat` | T1 cleared (parallel divergence). `Inlet_Valve` and `Heater` on |
| 2 | none | `Fill`, `Heat` | T2 and T3A enabled, conditions `FALSE` |
| 3 | `Level_OK = 1` | `Fill_Done`, `Heat` | T2 cleared in branch A. `Inlet_Valve` off |
| 4 | `Temp_OK = 1` | `Fill_Done`, `Heat_OK` | T3A cleared. `Heater` off. T5 not enabled because `Heat_Done` is inactive |
| 5 | none | `Fill_Done`, `Heat_Done` | T4A cleared (alternative convergence) |
| 6 | none | `Discharge` | T5 cleared (parallel convergence). `Drain_Valve` on |
| 7 | `Tank_Empty = 1` | `Idle` | T6 cleared. Return to the initial step |

Timeout path: if `Temp_OK` stays `FALSE` for 60 seconds while `Heat` is active, T3B clears instead of T3A. The chart moves to `Heat_Timeout`, the alarm lamp turns on, and branch B waits there for `Ack_PB`. Branch A may already be in `Fill_Done`, and it waits as well until the operator acknowledges the alarm.

---

### Vendor Implementations

Names and behavior are version-dependent, so confirm them in the vendor documentation.

| Platform | Alternative branch | Parallel branch | Notes |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | Sequence selection | Simultaneous sequences | Textual form uses `TRANSITION ... FROM ... TO ...`, with parenthesized lists for simultaneous steps |
| CODESYS / TwinCAT 3 | Alternative branch | Parallel branch | Branch evaluation order is typically left to right. Check tool settings |
| Rockwell Studio 5000 (Logix) | Selection branch | Simultaneous branch | Branch priority settings are available in the editor. Verify behavior by version |
| Siemens S7-GRAPH | Alternative branch | Simultaneous branch | Alternative branches are typically evaluated left to right. Verify in the manual |
| GRAFCET (IEC 60848) | OR divergence | AND divergence | Specification language that SFC derives from |

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Chart never leaves a parallel structure | One branch never reaches its end step | Monitor each branch's `.X` flags and add a timeout alternative inside the branch |
| Chart stalls at an alternative divergence | No branch condition is true | Add a default branch with the negated combined condition |
| Wrong branch taken | Overlapping conditions with an unexpected priority | Make conditions exclusive and set priorities explicitly |
| Parallel convergence never fires after an alternative divergence | Mixed structure types (alternative opened, parallel closed) | Match the convergence type to the divergence type |
| Output flickers or has an unexpected value | Two parallel branches write the same variable | Use separate variables and combine them in one place |
| Steps remain active after a jump | Jump left a parallel structure before it converged | Converge first, then jump |
| Chart behaves differently on a different PLC | Different branch evaluation order or retention behavior | Write exclusive conditions and document the target runtime's assumptions |
| A waiting step keeps an output on | `N` action in a branch end step | Remove actions from waiting steps |

---

### Best Practices

1. Always close a structure with the convergence of the same type that opened it.
2. Write alternative conditions to be mutually exclusive, and do not rely on evaluation order as the only protection.
3. Provide a default or fault branch for every alternative divergence that must not stall.
4. Give every parallel branch a bounded duration through a timeout path or a fault transition.
5. Keep waiting steps free of actions.
6. Keep each output driven from one branch or from one combining step, never from several parallel branches.
7. Nest structures completely inside one branch of the parent structure, and avoid jumps into or out of parallel branches.
8. Use descriptive step names such as `Fill_Done` and `Heat_Timeout` so the active marking is readable during monitoring.
9. Test every branch combination, including all alternative paths inside each parallel branch.
10. Document the evaluation order, priority, and retention assumptions for the target controller.

---

**Key Points**

- An **alternative branch** chooses exactly one path. It is opened by a step with a single horizontal line, each branch starts and ends with a transition, and it is closed by a single line into a step.
- A **parallel branch** activates all paths at once. It is opened by a transition with a double horizontal line, each branch starts and ends with a step, and it is closed by a double line into a transition.
- A parallel convergence transition is enabled only when all its preceding steps are active, which synchronizes the branches. Join time equals the slowest branch.
- Alternative conditions should be mutually exclusive. If they overlap, the result depends on priority, which is implementation-dependent unless set explicitly.
- Mixing branch types, such as alternative divergence with parallel convergence, causes deadlock or orphaned steps.
- Parallel branches are logically concurrent only. The scan still runs sequentially, so shared outputs can conflict.
- Waiting steps should have no actions, and every parallel branch should have a timeout or fault path.

**Conclusion**

Alternative and parallel branches turn a linear SFC into a model of real process behavior. Alternative branches express decisions, loops, bypasses, and fault paths, while parallel branches express simultaneous operations that are synchronized before the process continues. Both constructs follow the same evolution rules of enabling and clearing transitions, and they stay safe as long as each divergence is closed by a convergence of the same type, conditions are exclusive, and no branch can wait forever. Designing with these rules produces charts that are deterministic, easy to monitor through step flags, and portable across controllers.

**Related Topics**

- Initial Step and Execution Rules
- Transitions and Transition Conditions
- Actions, Action Blocks, and Qualifiers
- Jumps, Loops, and Cyclic Sequences
- Step Flags and Step Elapsed Time
- Timeouts and Watchdog Patterns in SFC
- Fault Handling, Abort, and Reset in SFC
- SFC Retentive Behavior and Initialization
- Parallel Process Synchronization Patterns
- Converting a Process Description into an SFC