## Parallel and Alternative Branching in Sequential Function Charts


Sequential Function Chart (SFC) is the graphical IEC 61131-3 language that structures a program as **steps** (states that are active or inactive), **transitions** (Boolean conditions that move activity from one step to the next), and **actions** (operations performed by active steps). A purely linear chain of steps is rarely enough for real processes. **Branching** lets an SFC choose between alternative paths (*alternative*, or *selection*, branching) or run several paths at once (*parallel*, or *simultaneous*, branching). This topic covers the notation, firing rules, synchronization, design patterns, and implementation of both forms.

**Important note:** The rules below follow the IEC 61131-3 model. Vendor implementations differ in branch priority, the maximum number of simultaneously active steps, jump handling, and evaluation order, so behavior may vary by vendor, runtime, and firmware.

### Branching Overview

| Property | Alternative (selection) branch | Parallel (simultaneous) branch |
| --- | --- | --- |
| Purpose | Choose exactly one path among several | Execute several paths concurrently |
| Divergence symbol | Single horizontal line | Double horizontal line |
| Conditions | One transition **below** the line on each branch | One transition **above** the double line (shared) |
| Convergence symbol | Single horizontal line | Double horizontal line |
| Convergence conditions | One transition **above** the line on each branch | One transition **below** the double line (shared) |
| Active steps after divergence | One | All branches |
| Convergence fires when | Any one incoming branch's last step is active and its transition is TRUE | **All** incoming branch steps are active and the transition is TRUE |

**Key Points**

- Alternative branches place their transitions *after* the divergence line and *before* the convergence line.
- Parallel branches place a single transition *before* the divergence and a single transition *after* the convergence.
- Every parallel divergence must eventually be closed by a parallel convergence (or the branches must terminate together), otherwise activity accumulates.

### Alternative (Selection) Branching

#### Notation and Semantics

After a step, a single horizontal line splits the flow into $n$ branches. Each branch begins with its own transition and receptivity condition. At convergence, the branches rejoin at a single horizontal line, and each branch ends with its own transition.



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step S1: Inspect] --> TA{Ta: Grade_A}
    S1 --> TB{Tb: Grade_B}
    S1 --> TC{Tc: Reject}
    TA --> SA[Step SA: Route to bin A]
    TB --> SB[Step SB: Route to bin B]
    TC --> SC[Step SC: Route to scrap]
    SA --> TA2{Ta2: Sorted}
    SB --> TB2{Tb2: Sorted}
    SC --> TC2{Tc2: Sorted}
    TA2 --> S2[Step S2: Next part]
    TB2 --> S2
    TC2 --> S2
```

#### Firing Rule

A transition $T_i$ after a selection divergence from step $S$ fires when:

$$fire(T_i) = S.X \wedge cond(T_i)$$

If step $S$ is active and only one $cond(T_i)$ is TRUE, that branch is taken and $S$ becomes inactive.

#### The Exclusivity Problem

If two or more conditions are TRUE at the same time, the standard does not by itself guarantee which branch is chosen; the result is implementation-dependent, and some runtimes evaluate left to right or by a defined priority [Unverified: priority rules vary by vendor]. Portable designs must therefore make conditions **mutually exclusive**:

$$cond(T_i) \wedge cond(T_j) = 0 \quad \text{for all } i \neq j$$

Exclusivity can be enforced by explicit negation. For three alternatives with raw conditions $a$, $b$, $c$:

$$cond'(T_a) = a$$



$$cond'(T_b) = b \wedge \overline{a}$$



$$cond'(T_c) = c \wedge \overline{a} \wedge \overline{b}$$

This encodes an explicit priority: $a$ over $b$ over $c$.

#### Default Branch

To avoid a stalled sequence when no condition matches, add a default branch whose condition is the complement of all others, or a timeout:

$$cond(T_{default}) = \overline{a} \wedge \overline{b} \wedge \overline{c} \wedge (S.T \ge T\#5s)$$

#### Special Selection Patterns

| Pattern | Description |
| --- | --- |
| Step skip | A branch that bypasses one or more steps, rejoining later |
| Sequence loop (repeat) | A branch that returns to an earlier step, forming a loop |
| Jump | A directed link to a named step without drawing the line; used for loops or returning to the initial step |
| Error branch | An alternative path to a fault or recovery step |



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step S1: Weld] --> T1{T1: Weld_OK}
    S1 --> T2{T2: Weld_Fail AND Retry_Count < 3}
    T1 --> S2[Step S2: Next stage]
    T2 --> S3[Step S3: Re-weld]
    S3 --> T3{T3: Done}
    T3 --> S1
```

### Parallel (Simultaneous) Branching

#### Notation and Semantics

A single transition above a **double horizontal line** activates all branches at once. Each branch is a sequence of steps and transitions that evolves independently. A **double horizontal line** at convergence, followed by a single transition, synchronizes them.



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step S1: Part loaded] --> T1{T1: Start_Cmd}
    T1 --> P1[Step P1: Drill]
    T1 --> P2[Step P2: Cool]
    T1 --> P3[Step P3: Measure]
    P1 --> Q1[Step Q1: Deburr]
    P2 --> T2
    P3 --> T2
    Q1 --> T2{T2: Drill_Done AND Cool_Done AND Measure_Done}
    T2 --> S2[Step S2: Unload]
```

#### Divergence Rule

The shared transition $T_d$ fires when its single preceding step is active and its condition is TRUE:

$$fire(T_d) = S.X \wedge cond(T_d)$$

On firing, $S$ becomes inactive and **all** first steps of the branches become active simultaneously.

#### Convergence (Synchronization) Rule

The transition $T_c$ after the double line fires only when **every** incoming last step is active:

$$fire(T_c) = \Bigl(\bigwedge_{i=1}^{n} L_i.X\Bigr) \wedge cond(T_c)$$

where $L_i$ is the last step of branch $i$. When it fires, all $L_i$ become inactive and the following step becomes active.

**Key Points**

- A branch that finishes early waits in its last step until the slowest branch arrives. This waiting is the synchronization.
- Steps inside separate branches evolve independently, so each branch has its own active step at any time.
- Convergence transition conditions typically reference completion signals of each branch, though the step-active flags already guarantee arrival.

#### Marking Model

At any moment, the SFC state is the set of active steps (the *marking*). For a parallel section with $n$ branches, the number of concurrently active steps in that section is $n$. The total number of possible states inside a parallel region multiplies across branches:

$$N_{states} = \prod_{i=1}^{n} m_i$$

where $m_i$ is the number of steps in branch $i$. This growth is the reason to keep parallel branches small and well-documented.

### Combining Alternative and Parallel Branching

Both forms can be nested, but the structure must remain **well-formed**: a branch opened by a divergence must be closed by the matching convergence of the same type.



```
===MERMAID_DIAGRAM===
flowchart TD
    S0[Step S0: Idle] --> T0{T0: Start}
    T0 --> A1[Step A1: Line 1]
    T0 --> B1[Step B1: Line 2 - select]
    B1 --> TB1{Fast_Mode}
    B1 --> TB2{NOT Fast_Mode}
    TB1 --> B2[Step B2: Fast]
    TB2 --> B3[Step B3: Slow]
    B2 --> TB3{Fast_Done}
    B3 --> TB4{Slow_Done}
    TB3 --> B4[Step B4: Join select]
    TB4 --> B4
    A1 --> TS{TS: Line1_Done AND Line2_Done}
    B4 --> TS
    TS --> S1[Step S1: Finish]
```

Rules for nesting:

- An alternative branch may contain a parallel structure, and vice versa.
- A parallel branch must not be exited early through a jump that leaves other branches active; this leaves orphaned steps.
- Jumping **into** a branch from outside is generally disallowed or ill-defined, since it would activate only one of several parallel steps [Unverified: enforcement differs across programming tools].

### Worked Example 1: Sorting Station (Alternative Branching)

Process: parts arrive, a sensor classifies them, and a diverter routes them.

| Step | Action | Next transition |
| --- | --- | --- |
| `S0_Wait` (initial) | none | `Part_Present` |
| `S1_Classify` | `N` Scanner_On | selection below |
| `S2_BinA` | `N` Diverter_A | `Part_Cleared` |
| `S3_BinB` | `N` Diverter_B | `Part_Cleared` |
| `S4_Scrap` | `N` Diverter_Scrap | `Part_Cleared` |

Selection transitions after `S1_Classify` with explicit priority:



```
TRANSITION FROM S1_Classify TO S2_BinA := Class_A; END_TRANSITION
TRANSITION FROM S1_Classify TO S3_BinB := Class_B AND NOT Class_A; END_TRANSITION
TRANSITION FROM S1_Classify TO S4_Scrap :=
    NOT Class_A AND NOT Class_B AND (S1_Classify.T >= T#2S); END_TRANSITION
```

Convergence back to `S0_Wait`:



```
TRANSITION FROM S2_BinA TO S0_Wait := Part_Cleared; END_TRANSITION
TRANSITION FROM S3_BinB TO S0_Wait := Part_Cleared; END_TRANSITION
TRANSITION FROM S4_Scrap TO S0_Wait := Part_Cleared; END_TRANSITION
```

**Output**

| Class_A | Class_B | Time in S1 | Branch taken |
| --- | --- | --- | --- |
| 1 | 0 | any | S2_BinA |
| 0 | 1 | any | S3_BinB |
| 1 | 1 | any | S2_BinA (priority to A) |
| 0 | 0 | under 2 s | Remains in S1_Classify |
| 0 | 0 | 2 s or more | S4_Scrap |

### Worked Example 2: Filling and Capping (Parallel Branching)

Process: a bottle is positioned; filling and label printing run at the same time; capping starts only after both finish.



```
INITIAL_STEP S0_Ready:
END_STEP

STEP S1_Fill:
    Fill_Valve(N);
END_STEP

STEP S2_FillDone:
END_STEP

STEP S3_Print:
    Printer(N);
END_STEP

STEP S4_PrintDone:
END_STEP

STEP S5_Cap:
    Capper(N);
END_STEP

TRANSITION FROM S0_Ready TO (S1_Fill, S3_Print) := Bottle_In_Place; END_TRANSITION
TRANSITION FROM S1_Fill TO S2_FillDone := Level_Reached; END_TRANSITION
TRANSITION FROM S3_Print TO S4_PrintDone := Print_Complete; END_TRANSITION
TRANSITION FROM (S2_FillDone, S4_PrintDone) TO S5_Cap := TRUE; END_TRANSITION
TRANSITION FROM S5_Cap TO S0_Ready := Cap_Done; END_TRANSITION
```

The convergence transition condition is `TRUE`, because `S2_FillDone.X AND S4_PrintDone.X` is already required for firing. Both wait steps exist so that each branch has a defined resting state.

**Output**

| Event | Active steps |
| --- | --- |
| Idle | `S0_Ready` |
| `Bottle_In_Place` | `S1_Fill`, `S3_Print` |
| `Print_Complete` first | `S1_Fill`, `S4_PrintDone` |
| `Level_Reached` | `S2_FillDone`, `S4_PrintDone` (synchronized) |
| Convergence fires | `S5_Cap` |
| `Cap_Done` | `S0_Ready` |

### Implementation Without Native SFC

#### Step-Flag Ladder Form

Each step is a Boolean flag. For step $n$ with set condition $E_n$ (all preceding steps active and receptivity TRUE) and reset condition $D_n$ (any following step becomes active):

$$X_n^{+} = E_n \vee \bigl(X_n \wedge \overline{D_n}\bigr)$$

For parallel convergence:

$$E_{cap} = X_{FillDone} \wedge X_{PrintDone} \wedge cond(T_c)$$

For parallel divergence, one enabling term sets several flags:

$$E_{fill} = E_{print} = X_{Ready} \wedge Bottle\_In\_Place$$

#### Structured Text with Step Flags



```
(* Step flags: S0..S5 as BOOL *)
(* Transition enabling *)
T_start   := S0_Ready AND Bottle_In_Place;
T_fill    := S1_Fill AND Level_Reached;
T_print   := S3_Print AND Print_Complete;
T_sync    := S2_FillDone AND S4_PrintDone;
T_finish  := S5_Cap AND Cap_Done;

(* Step activation: deactivate predecessors, activate successors *)
IF T_start THEN
    S0_Ready := FALSE;
    S1_Fill  := TRUE;
    S3_Print := TRUE;
END_IF;
IF T_fill THEN
    S1_Fill     := FALSE;
    S2_FillDone := TRUE;
END_IF;
IF T_print THEN
    S3_Print     := FALSE;
    S4_PrintDone := TRUE;
END_IF;
IF T_sync THEN
    S2_FillDone  := FALSE;
    S4_PrintDone := FALSE;
    S5_Cap       := TRUE;
END_IF;
IF T_finish THEN
    S5_Cap   := FALSE;
    S0_Ready := TRUE;
END_IF;

(* Outputs *)
Fill_Valve := S1_Fill;
Printer    := S3_Print;
Capper     := S5_Cap;
```

Note that all `T_*` enabling terms are computed **before** any step flag changes, so that transitions fire based on a consistent snapshot of the marking. Computing them in-line after earlier updates can cause a step to be traversed twice in a single scan.

#### Alternative Branching in Step-Flag Form



```
T_a := S1_Classify AND Class_A;
T_b := S1_Classify AND Class_B AND NOT Class_A;
T_s := S1_Classify AND NOT Class_A AND NOT Class_B AND (S1T >= T#2S);
```

The explicit `NOT` terms give deterministic priority independent of vendor evaluation order.

### Execution Model Considerations



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Start of SFC evaluation] --> B[Compute enabled transitions from current marking]
    B --> C[Evaluate conditions]
    C --> D[Fire all cleared transitions simultaneously]
    D --> E[Update marking: deactivate preceding, activate following]
    E --> F[Execute actions of active steps]
    F --> G[End of evaluation]
```

- In a parallel section, several steps are active in one evaluation, and their actions all execute in the same scan.
- The IEC model treats simultaneous firing as a single logical event, whereas a PLC evaluates sequentially within a scan; correct implementations preserve the logical simultaneity by using the snapshot approach.
- Evaluation order between branches is not meaningful; branches must not depend on the order in which they are evaluated.

### Design Guidelines

- Keep alternative conditions mutually exclusive by construction, not by assumption.
- Always provide a default or timeout branch when input conditions may not match any alternative.
- Give every parallel branch a defined final step (a wait step) so it can rest until synchronization.
- Match every divergence with a convergence of the same type.
- Avoid sharing outputs between parallel branches; if unavoidable, define one owner or use set/reset qualifiers with clear precedence.
- Keep parallel branches short and independent; use shared data only through clearly named handshake signals.
- Reset all branches together on emergency stop or mode change, using the vendor's SFC reset mechanism or explicit step-flag reset.
- Document each transition condition, particularly the exclusivity assumptions in selections.

### Common Pitfalls

- **Overlapping selection conditions**: more than one branch can be TRUE at once, giving vendor-dependent results.
- **Missing default path**: a selection with no matching condition freezes the sequence at the divergence step.
- **Unbalanced parallel structure**: a parallel divergence with no matching convergence leaves steps permanently active and steps multiply on each cycle.
- **Mixing branch types at convergence**: closing a parallel divergence with a selection convergence lets the first branch that finishes restart the flow while other branches remain active.
- **Jumping out of a parallel branch**: leaves sibling branches active, producing orphaned steps.
- **Sequential-scan artifacts**: updating step flags in place while evaluating transitions in the same scan can skip or repeat steps.
- **Conflicting outputs**: two parallel branches writing the same variable without a defined precedence.
- **Assuming portability**: branch priority, jump limits, and maximum concurrent steps differ between CODESYS, Rockwell, Beckhoff, and other environments [Unverified: version dependent].

**Conclusion**

Alternative branching lets an SFC select one path from several based on mutually exclusive conditions, while parallel branching activates several paths at once and rejoins them through a synchronizing convergence transition. Correct designs depend on well-formed structure (matching divergence and convergence types), explicit exclusivity and default handling in selections, well-defined wait steps in parallel branches, and a consistent snapshot-based evaluation of transitions within each scan. Understanding these rules allows sequential processes with concurrency and decision points to be specified, implemented, and debugged reliably.

### Related Topics

- SFC steps, transitions, and actions
- Action qualifiers and step time flags
- GRAFCET notation, macro-steps, and forcing orders
- Petri nets, tokens, and concurrency analysis
- Step-flag ladder logic and Structured Text state machines
- SFC fault handling, timeouts, and reset strategies
- Debugging and online monitoring of SFC programs