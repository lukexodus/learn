## Converting Between Sequential Function Charts and Other Languages


Sequential Function Chart (SFC) is the IEC 61131-3 graphical language that organizes a program into **steps** (states that are active or inactive), **transitions** (Boolean conditions that move activity between steps), and **actions** (operations performed by active steps, written in LD, FBD, ST, or IL). Because SFC only structures *sequence* and delegates the actual logic to other languages, conversion is a routine task: SFC to Structured Text (ST), Ladder Diagram (LD), or Instruction List (IL) when a target platform lacks SFC support, and the reverse when legacy code is being restructured into a clearer sequential model. This topic covers the mapping rules, conversion patterns, worked examples, verification techniques, and the pitfalls that arise from the difference between SFC's logical model and a PLC's cyclic execution.

**Important note:** The mappings below follow the IEC 61131-3 model. Vendor implementations differ in step flags, qualifier semantics, evaluation order, and available import/export tools, so converted code must be verified on the target platform. Behavior may vary by vendor, runtime, and firmware.

### Reasons for Conversion

| Scenario | Direction |
| --- | --- |
| Target PLC has no SFC editor or runtime | SFC to ST, LD, or IL |
| Migration between vendors with incompatible SFC dialects | SFC to neutral form (ST or step flags), then to the new SFC |
| Legacy relay-style or IL code being documented and restructured | LD/IL to SFC |
| Safety or certification rules limiting allowed languages | SFC to a restricted subset (often LD or ST) |
| Performance or memory constraints on small controllers | SFC to compact state machine |
| Need for a specification artifact from existing code | LD/ST/IL to SFC or GRAFCET |

**Key Points**

- SFC is a *structuring* language; conversion always involves separating **sequence logic** (steps, transitions) from **action logic** (what each step does).
- Actions and transition conditions are typically already written in LD, FBD, ST, or IL, so they often transfer with little change; the structural layer is what must be re-implemented.
- A correct conversion preserves the **marking** (the set of active steps) semantics, not just the visible outputs.

### Semantic Foundation: What Must Be Preserved

An SFC evaluation cycle in the IEC model consists of these phases:

1. Determine enabled transitions from the current marking.
2. Evaluate conditions of enabled transitions.
3. Fire all cleared transitions simultaneously (deactivate preceding steps, activate following steps).
4. Execute actions of all active steps according to their qualifiers.

The firing rule for a transition $T$ is:

$$fire(T) = \Bigl(\bigwedge_{s \in pred(T)} s.X\Bigr) \wedge cond(T)$$

The next state of a step $n$ can be expressed in set-reset form:

$$X_n^{+} = \Bigl(\bigvee_{T \in in(n)} fire(T)\Bigr) \vee \Bigl(X_n \wedge \overline{\bigvee_{T \in out(n)} fire(T)}\Bigr)$$

That is, a step becomes active when any incoming transition fires, and remains active until an outgoing transition fires. This equation is the basis for most non-SFC implementations.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[SFC model: steps, transitions, actions] --> B[Separate structure from logic]
    B --> C[Structure: marking and firing rules]
    B --> D[Logic: action bodies and transition conditions]
    C --> E[Target: step flags or state variable]
    D --> F[Target: LD, FBD, ST, or IL code]
    E --> G[Assembled program]
    F --> G
```

### Conversion Approaches

| Approach | Description | Supports parallel branches | Typical target |
| --- | --- | --- | --- |
| Single state variable (`CASE`) | One integer holds the active step | No (one active step only) | ST, IL |
| One-hot step flags | One Boolean per step | Yes | LD, ST, IL, FBD |
| Token/bit-vector marking | Steps packed into words | Yes | ST, IL on constrained targets |
| Vendor export/import | Tool converts between SFC and other languages | Depends on tool | Vendor-specific |

The **one-hot step-flag** method is the most general because it represents any SFC, including simultaneous branches. The **state-variable** method is compact but limited to sequences with a single active step.

### SFC to Structured Text: State Variable Method

Suitable for linear sequences and selection (alternative) branches, where exactly one step is active.

Source SFC: `S0` (initial) to `S1` on `Start`, `S1` to `S2` on `Level_High`, `S2` to `S0` on `Level_Low`. Actions: `S1` fills, `S2` drains.



```
TYPE E_Step : (S0_Idle := 0, S1_Fill := 10, S2_Drain := 20); END_TYPE

VAR
    Step : E_Step := S0_Idle;
END_VAR

CASE Step OF
    S0_Idle:
        IF Start THEN
            Step := S1_Fill;
        END_IF;
    S1_Fill:
        IF Level_High THEN
            Step := S2_Drain;
        END_IF;
    S2_Drain:
        IF Level_Low THEN
            Step := S0_Idle;
        END_IF;
END_CASE;

(* Actions: outputs derived from the step variable *)
Valve_In  := (Step = S1_Fill);
Valve_Out := (Step = S2_Drain);
```

**Key Points**

- Deriving outputs from the step variable *outside* the `CASE` reproduces the `N` (non-stored) qualifier semantics automatically: the output is TRUE only while the step is active.
- Assigning outputs *inside* `CASE` branches instead requires explicit clearing on exit and is error-prone.
- Selection branches are expressed as several `IF`/`ELSIF` tests within one `CASE` branch. Use `ELSIF` (or explicit negation) to guarantee exclusivity and deterministic priority.

Selection example with explicit priority:



```
S1_Classify:
    IF Class_A THEN
        Step := S2_BinA;
    ELSIF Class_B THEN
        Step := S3_BinB;
    ELSIF S1_Time >= T#2S THEN
        Step := S4_Scrap;
    END_IF;
```

### SFC to Step Flags (One-Hot) in Structured Text

Required for simultaneous (parallel) branches. Each step is a `BOOL`. Enabling terms are computed first from a consistent snapshot, then all flags are updated.

Source SFC: a parallel divergence from `S0_Ready` into `S1_Fill` and `S3_Print`, synchronized into `S5_Cap`.



```
(* 1. Compute all transition enables from the current marking *)
T_start  := S0_Ready AND Bottle_In_Place;
T_fill   := S1_Fill AND Level_Reached;
T_print  := S3_Print AND Print_Complete;
T_sync   := S2_FillDone AND S4_PrintDone;
T_finish := S5_Cap AND Cap_Done;

(* 2. Update the marking: deactivate predecessors, activate successors *)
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

(* 3. Actions derived from step flags *)
Fill_Valve := S1_Fill;
Printer    := S3_Print;
Capper     := S5_Cap;
```

**Why the two-phase update matters:** if enabling terms were computed inline after earlier flag updates, a single scan could traverse two consecutive steps (a "double step"), which SFC forbids. Computing all `T_*` terms first preserves simultaneous-firing semantics.

### SFC to Ladder Diagram

The set-reset form maps directly to a self-holding rung per step.

For step $n$ with predecessor $n-1$ (receptivity $R$) and successor $n+1$:

$$X_n^{+} = \bigl(X_{n-1} \wedge R_{n-1,n}\bigr) \vee \bigl(X_n \wedge \overline{X_{n+1}}\bigr)$$

Ladder equivalent (textual rendering):



```
Rung for step S2:
|--[ S1 ]--[ Level_High ]--+--( S2 )--|
|                          |
|--[ S2 ]--[/S3 ]----------+
```

A more robust and commonly recommended form uses **Set/Reset coils** driven by transition enable rungs:



```
Rung T1 (enable, computed once):
|--[ S1 ]--[ Level_High ]--( T1 )--|

Rung fire T1:
|--[ T1 ]--(S) S2--|
|--[ T1 ]--(R) S1--|
```

Additional conversion rules for LD:

| SFC element | LD implementation |
| --- | --- |
| Initial step | A flag initialized TRUE at cold start (first-scan bit) |
| Transition condition | Contact network ending in a transition-enable coil |
| `N` action | Output coil driven directly from the step contact |
| `S` / `R` actions | Set and reset coils driven from step contacts |
| Parallel divergence | One enable rung setting multiple step flags |
| Parallel convergence | Enable rung with series contacts of all incoming steps |
| Selection | Several enable rungs from the same step, with exclusivity contacts |

Because Ladder executes rung by rung, place all enable rungs **before** all set/reset rungs so the snapshot property is preserved.

### SFC to Instruction List

The step-flag approach converts directly to IL using the current result model.

Enabling term `T1 := S1 AND Level_High`:



```
LD    S1
AND   Level_High
ST    T1
```

Firing (deactivate predecessor, activate successor):



```
LD    T1
S     S2          (* set successor *)
R     S1          (* reset predecessor *)
```

The IEC IL `S` and `R` operators act only when the current result is TRUE, matching Ladder set/reset coil behavior. For Siemens STL, the equivalent uses `A T1` followed by `S S2` and `R S1` [Unverified: verify operator forms against the target CPU manual].

### Converting Action Qualifiers

Qualified actions need supporting logic when SFC is unavailable.

| Qualifier | Implementation pattern |
| --- | --- |
| `N` | Output := step flag (or step flag AND condition) |
| `S` | Set output on step entry edge (or from the step flag); reset elsewhere |
| `R` | Reset output when the resetting step is active |
| `P` / `P1` | Rising-edge detection (`R_TRIG`) on the step flag |
| `P0` | Falling-edge detection (`F_TRIG`) on the step flag |
| `L` (time limited) | `TP` timer started by step flag; output := timer.Q AND step flag |
| `D` (delayed) | `TON` timer on step flag; output := timer.Q |
| `SD`, `DS`, `SL` | Timer plus set/reset latch combination |

Example: qualifier `L T#5s` on action `Ramp_Up` in step `S1`:



```
Ramp_Timer(IN := S1, PT := T#5S);          (* TP pulse timer *)
Ramp_Up := S1 AND Ramp_Timer.Q;
```

Example: qualifier `P` (pulse on entry) on `Batch_Count_Inc`:



```
Entry_Trig(CLK := S1);                     (* R_TRIG instance *)
IF Entry_Trig.Q THEN
    Batch_Count := Batch_Count + 1;
END_IF;
```

Edge-detection instances must be called every scan, outside conditional code, so they track the step flag correctly.

### Converting Step Flags and Timers

| SFC variable | Replacement |
| --- | --- |
| `Step.X` | The Boolean step flag, or `(Step = value)` for a state variable |
| `Step.T` | A `TON` timer with `IN := step flag`, `PT` large; read `ET` |



```
S1_Timer(IN := S1_Fill, PT := T#1H);      (* PT large; only ET is used *)
S1_Time := S1_Timer.ET;
```

Because `Step.T` restarts at each activation in SFC, driving `IN` from the step flag reproduces that behavior, since a timer resets when its input goes FALSE.

### Worked Example: Full Conversion of a Batch Sequence

Source SFC (reactor cycle with a timeout branch):

| Step | Actions | Outgoing transitions |
| --- | --- | --- |
| `S0_Idle` (initial) | none | `Start AND Reactor_Empty` to `S1_Charge` |
| `S1_Charge` | `N` Valve_A, `S` Agitator | `Weight >= Target` to `S2_Hold`; `NOT (Weight >= Target) AND S1_Charge.T >= 60 s` to `SF_Fault` |
| `S2_Hold` | `N` Heater | `S2_Hold.T >= Hold_Time` to `S3_Discharge` |
| `S3_Discharge` | `N` Outlet, `R` Agitator | `Reactor_Empty` to `S0_Idle` |
| `SF_Fault` | `R` Agitator | `Reset_Cmd` to `S0_Idle` |

Converted Structured Text (state variable method, since only one step is ever active):



```
TYPE E_Step : (S0_Idle := 0, S1_Charge := 10, S2_Hold := 20,
               S3_Discharge := 30, SF_Fault := 99); END_TYPE

VAR
    Step        : E_Step := S0_Idle;
    Step_Prev   : E_Step := S0_Idle;
    Step_Timer  : TON;
    Step_Time   : TIME;
END_VAR

(* Step timer: restarts whenever the step changes *)
Step_Timer(IN := (Step = Step_Prev), PT := T#24H);
Step_Time := Step_Timer.ET;
Step_Prev := Step;

(* Transitions *)
CASE Step OF
    S0_Idle:
        IF Start AND Reactor_Empty THEN Step := S1_Charge; END_IF;
    S1_Charge:
        IF Weight >= Target THEN
            Step := S2_Hold;
        ELSIF Step_Time >= T#60S THEN
            Step := SF_Fault;
        END_IF;
    S2_Hold:
        IF Step_Time >= Hold_Time THEN Step := S3_Discharge; END_IF;
    S3_Discharge:
        IF Reactor_Empty THEN Step := S0_Idle; END_IF;
    SF_Fault:
        IF Reset_Cmd THEN Step := S0_Idle; END_IF;
END_CASE;

(* Actions: N-qualified outputs derived from the step variable *)
Valve_A := (Step = S1_Charge);
Heater  := (Step = S2_Hold);
Outlet  := (Step = S3_Discharge);

(* Stored action: Agitator set in S1, reset in S3 and SF *)
IF Step = S1_Charge THEN
    Agitator := TRUE;
ELSIF (Step = S3_Discharge) OR (Step = SF_Fault) THEN
    Agitator := FALSE;
END_IF;
```

**Output**

| Event | Step | Valve_A | Agitator | Heater | Outlet |
| --- | --- | --- | --- | --- | --- |
| Idle | `S0_Idle` | 0 | 0 | 0 | 0 |
| Start accepted | `S1_Charge` | 1 | 1 | 0 | 0 |
| Target weight reached | `S2_Hold` | 0 | 1 | 1 | 0 |
| Hold time elapsed | `S3_Discharge` | 0 | 0 | 0 | 1 |
| Reactor empty | `S0_Idle` | 0 | 0 | 0 | 0 |
| Weight not reached in 60 s | `SF_Fault` | 0 | 0 | 0 | 0 |

Note that the timer input uses `Step = Step_Prev`, which is FALSE for one scan after any step change, restarting the timer. This is one common technique; alternatives include an explicit reset on transition [Unverified: behavior of a timer restarted within a single scan depends on the runtime's timer implementation].

### Converting Other Languages to SFC

Reverse conversion is a *restructuring* effort rather than a mechanical translation.

| Source | Approach |
| --- | --- |
| Ladder with step-flag sequencer | Identify set/reset patterns per step; each flag becomes a step, each set condition a transition |
| ST `CASE` state machine | Each `CASE` label becomes a step; each state assignment guarded by a condition becomes a transition; outputs become `N` actions |
| IL sequencer | Same as ST after decoding the accumulator logic into conditions |
| Unstructured logic | First document behavior (for example as GRAFCET), then rebuild as SFC |

Procedure:

1. Identify the **state variables** or flags that encode sequence position.
2. Enumerate **states** and **transitions** (source, condition, destination).
3. Extract **output logic** per state and choose qualifiers (`N`, `S`/`R`, timed).
4. Detect **parallel activity** (several flags active together) and model it with simultaneous branches.
5. Add **initial step**, **fault paths**, and **timeouts** where the original code embedded them implicitly.
6. Verify by side-by-side simulation against the original.

Pattern recognition in an ST `CASE` machine:



```
State 10: Output_X := TRUE;
          IF Cond_Y THEN State := 20; END_IF;
```

maps to a step `S10` with action `N Output_X` and a transition `S10 to S20 := Cond_Y`.

Difficulty rises when a single state variable hides several concurrent behaviors, or when outputs are assigned in many places; such code often requires redesign, not translation.

### Conversion to and from GRAFCET

GRAFCET (IEC 60848) is a specification language, and SFC derives from it. Mapping rules:

| GRAFCET | SFC |
| --- | --- |
| Step `n`, variable `Xn` | Step, `Step.X` |
| Receptivity | Transition condition |
| Continuous action | `N` action |
| Stored action (`Y := 1` / `Y := 0`) | `S` and `R` actions |
| Delay notation `t1/Xn/d` | `Step.T >= d` |
| Macro-step | Sub-SFC or hierarchical POU |
| Forcing order, enclosing step | Extra variables and logic; no direct SFC equivalent [Unverified: support varies by vendor] |

### Vendor Tool Support

| Environment | Conversion notes [Unverified: version dependent] |
| --- | --- |
| CODESYS | SFC editor with export/import; SFC-to-ST is typically manual |
| Rockwell (Studio 5000) | SFC routines; conversion to ST or LD usually rebuilt by hand |
| Siemens | S7-GRAPH is a proprietary sequencer, not pure IEC SFC; migration to SCL or LAD is generally a manual redesign |
| Beckhoff TwinCAT | IEC SFC with implicit flags; PLCopen XML exchange possible |

**PLCopen XML** (the TC6 XML schema) is an exchange format intended to carry IEC 61131-3 programs, including SFC, between tools. Its completeness in practice depends on the exporting and importing tools, so exchanged projects should be reviewed [Unverified: fidelity varies by tool and version].

### Verification of a Conversion

| Technique | Purpose |
| --- | --- |
| Side-by-side simulation | Drive both versions with identical input sequences; compare outputs and active steps each scan |
| Marking comparison | Confirm that the set of active steps matches after every scan |
| Branch coverage | Exercise every selection branch, including timeout and fault paths |
| Boundary timing | Test transitions with conditions TRUE for exactly one scan |
| Initialization tests | Compare cold start, warm start, and reset behavior |
| Fault injection | Confirm outputs go to safe states from every step |

A simple equivalence check compares state vectors $\vec{X}_{orig}(k)$ and $\vec{X}_{conv}(k)$ at each scan $k$:

$$\vec{X}_{orig}(k) = \vec{X}_{conv}(k) \quad \forall k$$

Outputs should be compared as well, since equal outputs do not guarantee equal internal state.

### Common Pitfalls

- **Double stepping**: computing enabling terms inline after earlier updates lets one scan traverse two steps.
- **Lost parallelism**: using a single state variable for a chart with simultaneous branches drops concurrent steps.
- **Ambiguous selections**: overlapping conditions produce vendor-dependent priority in SFC but a definite priority (first match) in `IF`/`ELSIF`, changing behavior silently.
- **Stored actions never reset**: omitting the matching `R` logic on fault, hold, or abort paths.
- **Timer semantics**: `Step.T` restart behavior not reproduced when a step is left and re-entered within one scan.
- **Final-scan action execution**: some SFC runtimes execute an action once more after step deactivation; a converted version may omit that behavior [Unverified: runtime dependent].
- **Retentive state**: SFC step retention across power cycles may differ from that of plain variables, which are retentive only if declared so.
- **Output ownership**: assigning the same output in several code locations after conversion creates last-write-wins conflicts.
- **Initial step omission**: forgetting to initialize the initial step flag at cold start leaves the sequence with no active step.

### Design Guidelines

- Separate the conversion into **structure** (marking update) and **logic** (actions and conditions), and do each deliberately.
- Choose the **state variable** method only when at most one step is active; otherwise use **one-hot flags**.
- Compute all transition enables before updating any step flag.
- Derive `N`-qualified outputs from step flags outside the transition logic.
- Provide explicit reset, hold, and abort handling, since the converted code has no SFC reset flag to rely on.
- Preserve names: keep step and transition names as comments or identifiers so the converted code remains traceable to the original chart.
- Keep the original SFC (or a GRAFCET specification) as the documentation of intent.
- Validate on the target hardware or a faithful simulator, not only in the source tool.

**Conclusion**

Converting between SFC and other languages amounts to translating a small set of structural rules (marking, firing, qualifiers, step time) while carrying the action and condition logic across mostly unchanged. The one-hot step-flag method handles any SFC, including parallel branches, while the single state variable `CASE` method is a compact option for single-thread sequences. Reliable conversion depends on the two-phase update that preserves simultaneous firing, faithful reproduction of qualifiers and step timers, explicit safe-state handling, and rigorous side-by-side verification of both the marking and the outputs. Reverse conversion into SFC is a restructuring exercise that benefits from documenting intended behavior first.

### Related Topics

- SFC steps, transitions, and actions
- Action qualifiers and step time flags
- Parallel and alternative branching in SFC
- GRAFCET notation and origins
- Structured Text state machines for sequential control
- Step-flag Ladder logic and set-reset sequencing
- PLCopen XML exchange and cross-vendor migration
- Testing and simulation of sequential control programs