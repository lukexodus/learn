## Grafcet and Sequential Function Charts


### Overview

**GRAFCET** (GRAphe Fonctionnel de Commande des Étapes et Transitions) is a graphical specification language for the sequential behavior of automated systems. It originated in France in the 1970s (AFCET, the French association for economic and technical cybernetics), was standardized as **IEC 60848** (first edition 1988, "GRAFCET specification language for sequential function charts"; a second edition appeared in 2002, and a revised edition was published in 2013), and later informed **Sequential Function Chart (SFC)**, one of the five programming languages of **IEC 61131-3** for programmable logic controllers (PLCs).

The two are closely related but serve different purposes:

| Aspect | GRAFCET (IEC 60848) | SFC (IEC 61131-3) |
| --- | --- | --- |
| Purpose | **Specification** language: describes required control behavior, independent of implementation technology | **Programming** language: executable on a PLC runtime |
| Level | Functional (what the controller must do) | Implementation (how the PLC executes it) |
| Actions | Free-form or symbolic, including textual descriptions | Action blocks referencing Boolean variables or code in ST, LD, FBD |
| Semantics | Formal evolution rules, synchronous within a "step" of evolution | Vendor-implemented execution model with scan-cycle interaction |
| Scope | Any technology (electrical, pneumatic, software) | PLC and IEC 61131-3 runtimes |

Both descend from **interpreted, safe Petri nets**: a step corresponds to a place, a transition to a Petri net transition, and an activity marker to a token. The interpretation adds Boolean receptivity conditions (transition conditions) and actions associated with steps.

**Key Points**

- A GRAFCET or SFC chart alternates **steps** and **transitions**; steps and transitions are never directly adjacent to steps or transitions of the same kind.
- The state of the chart is the set of **active steps** (the marking), which supports true concurrency through parallel branches.
- Behavior is determined by five evolution rules: initial situation, transition clearing, evolution of active steps, simultaneous clearing, and simultaneous activation and deactivation priority.
- Exact execution semantics (scan-cycle interaction, action qualifier handling, simultaneous transition firing) vary between GRAFCET revisions and PLC vendors, so behavior may vary and must be verified against the target platform documentation.

---

### 1. Basic Elements

#### 1.1 Steps

A **step** represents a stable situation of the controlled system in which a defined set of actions is performed.

- **Initial step:** drawn as a double-bordered rectangle. It is active at initialization.
- **Ordinary step:** single-bordered rectangle with a label (for example, `S1` or `10`).
- Each step $S_i$ has an associated Boolean **activity variable** $X_i$ (in SFC, the step flag `S1.X`) that is `TRUE` when the step is active.
- Step elapsed time is available in SFC as `S1.T` (type `TIME`) in IEC 61131-3.

#### 1.2 Transitions

A **transition** links one or more preceding steps to one or more following steps and carries a **receptivity** (transition condition) $R$, a Boolean expression over inputs, internal variables, step activities, and time or event terms.

A transition is **enabled** when all its immediately preceding steps are active. It is **fired (cleared)** when it is enabled and its receptivity is true:

$$\text{fire}(t) = \Big(\bigwedge_{s \in {}^\bullet t} X_s\Big) \wedge R_t$$

Firing deactivates all preceding steps and activates all following steps, simultaneously.

#### 1.3 Directed Links

Links connect steps to transitions and transitions to steps. Unless drawn otherwise, they run top-to-bottom. Arrows are required for upward links (loops back to earlier steps), and jump connectors help readability in large charts.

#### 1.4 Actions

Actions are performed depending on the state of the step. Two families:

- **Continuous (level) actions:** the output is `TRUE` while the associated step is active (GRAFCET default).
- **Conditional and stored actions:** the output depends on additional conditions, or is set at one point and reset at another.

In GRAFCET, action descriptions may include assignments such as `O1 := 1`, forcing orders, and event-based actions. In SFC, actions are named blocks bound to steps through **qualifiers**.

#### 1.5 Transition Conditions (Receptivities)

Common forms:

| Form | Meaning |
| --- | --- |
| `a` | Level: true while input `a` is `TRUE` |
| `↑a` (or `a↑`) | Rising edge of `a` |
| `↓a` | Falling edge of `a` |
| `a · b`, `a + b`, `/a` | AND, OR, NOT |
| `t1/X5/3s` (GRAFCET) | Time delay of 3 s after activation of step 5 |
| `S5.T >= T#3s` (SFC) | Elapsed time in step 5 at least 3 s |
| `=1` | Always true (unconditional transition) |

Edge-based conditions in the same transition require a defined evaluation order between scans, so their semantics depend on the platform implementation.

---

### 2. Structural Constructs

#### 2.1 Sequence (Linear Progression)

Steps and transitions alternate in a single line. Only one step is active at a time along the line.

#### 2.2 Divergence and Convergence in OR (Selection / Alternative)

A step followed by several transitions creates a **choice**:

- Each branch begins with a transition (single horizontal line above the transitions).
- Convergence merges branches after their final steps.

**Exclusivity:** if more than one receptivity can be true simultaneously, behavior is a conflict. The specification should make conditions **mutually exclusive** (for example, $R_a = a$, $R_b = \bar{a} \cdot b$), or state an explicit priority. IEC 61131-3 SFC gives left-to-right evaluation priority (implementation-dependent unless explicit), while GRAFCET requires the designer to guarantee exclusivity or otherwise treat the chart as incorrect (nondeterministic).

#### 2.3 Divergence and Convergence in AND (Simultaneous / Parallel)

Drawn with a **double horizontal line**. A single transition with several outgoing links activates all following steps simultaneously (fork). A transition with several incoming links waits for all preceding steps to be active (join).

$$\text{join enabled} = \bigwedge_{i} X_{s_i}$$

This provides synchronization: no branch proceeds beyond the join until all branches complete their tasks.

#### 2.4 Jumps and Loops

- **Step skip:** a divergence jumps forward past intermediate steps.
- **Step repeat (loop back):** a link returns to an earlier step for repeated execution.

#### 2.5 Sub-Charts and Hierarchy

| Mechanism | Description |
| --- | --- |
| **Macro-steps** (GRAFCET) | A step represents an expansion (a macro-expansion with entry step `E` and exit step `S`). When the macro-step is active, its entry step is activated. The macro-step's output transitions are enabled when the exit step is active. |
| **Enclosing steps** (GRAFCET, IEC 60848:2002 and later) | An enclosing step contains a partial GRAFCET that is active exactly when the enclosing step is active. Deactivating the enclosing step deactivates the enclosed steps. |
| **Forcing orders** (GRAFCET) | A partial GRAFCET can force another to a given situation: `G1{S3}` forces the partial GRAFCET `G1` into the situation where step `S3` is the active step. |
| **Sub-SFC via actions** (IEC 61131-3) | Actions may be implemented as SFC bodies (nested), though nesting support is vendor-dependent. |

Hierarchical GRAFCET matches the layered structure of industrial control: a supervisory chart (production modes) invoking equipment-level charts (stations).

---

### 3. Evolution Rules (Formal Semantics)

#### 3.1 The Five Evolution Rules of GRAFCET

1. **Initial situation:** the initial situation is defined by the set of initially active steps.
2. **Clearing of a transition:** a transition is either enabled or disabled. It is enabled when all preceding steps are active. It cannot be cleared unless it is enabled and its receptivity is true, and it is then cleared immediately.
3. **Evolution of active steps:** clearing a transition simultaneously activates all its immediately following steps and deactivates all its immediately preceding steps.
4. **Simultaneous clearing of transitions:** all transitions that can be cleared at the same time are cleared simultaneously.
5. **Simultaneous activation and deactivation:** if a step must be both deactivated and activated by simultaneous clearing, it **remains active**.

Rule 4 is the key difference from an interleaving Petri net semantics: all cleared transitions fire in one atomic evolution, which is the basis for the **synchronous** interpretation used in formal analysis.

#### 3.2 Marking Formalism

Let $X \in \{0,1\}^n$ be the vector of step activity values. For a chart with $m$ transitions, define for each transition $t_j$ the enabling function $e_j(X) = \prod_{s \in {}^\bullet t_j} X_s$ and cleared indicator $c_j = e_j \cdot R_j$. The next-step map:

$$X_i^{+} = \max\!\Big( \max_{t_j \in {}^\bullet S_i} c_j,\ \ X_i \cdot \prod_{t_j \in S_i^\bullet} (1 - c_j) \Big)$$

A step is active next if it is activated by a cleared upstream transition, or it is active now and none of its downstream transitions clears. This equation is the basis for the direct translation of a GRAFCET into Boolean equations (see Section 6) and reproduces rule 5 (activation dominates deactivation).

#### 3.3 Safety and Well-Formedness

A chart is **safe** (1-bounded) if no step can be activated while already active by a different transition. Well-formed structures (properly nested divergences and convergences of the same type) guarantee safety. Mixing an OR divergence with an AND convergence, or the reverse, generally produces deadlock or unsafe behavior, and is a well-known error pattern.

---

### 4. Sequential Function Charts in IEC 61131-3

#### 4.1 Elements

| Element | SFC form |
| --- | --- |
| Step | Named box (`Step_1`), initial step marked |
| Transition | Bar with condition (Boolean expression, ST expression, LD/FBD network, or named transition) |
| Action block | Box attached to step: `qualifier |
| Divergence/convergence | Single line (selection), double line (simultaneous) |
| Jump | `>> StepName` |

Steps expose `StepName.X` (active flag) and `StepName.T` (elapsed active time).

#### 4.2 Action Qualifiers

| Qualifier | Meaning |
| --- | --- |
| `N` | Non-stored: active while the step is active |
| `S` | Set (stored): remains active after the step is deactivated until reset |
| `R` | Reset: deactivates a stored action |
| `L` | Time-limited: active for at most a given duration after step activation |
| `D` | Time-delayed: starts after a given delay while the step remains active |
| `P` | Pulse: executes once on step activation |
| `P1` | Pulse (rising edge of step activation) |
| `P0` | Pulse (falling edge, on step deactivation) |
| `SD` | Stored and time-delayed |
| `DS` | Delayed and stored |
| `SL` | Stored and time-limited |

Stored actions (`S`/`R`) introduce state outside the chart structure, so their use should be documented and minimized, since they are a frequent source of "action left on" bugs.

#### 4.3 Execution Model

A typical PLC evaluates SFC in a cyclic scan, roughly:

1. Read inputs.
2. Evaluate transitions for active steps and clear those that fire (updating step flags).
3. Execute actions of active steps (including `P0` actions of steps just deactivated).
4. Write outputs.

**Important implementation-dependent points:**

- Whether more than one transition sequence can fire in a single scan (some platforms allow only one step advance per scan per branch, and others allow multiple).
- Order of evaluation across parallel branches.
- Whether actions of a deactivated step execute one final time.
- Handling of edge-based conditions when the input changes between scans.

The IEC 61131-3 standard leaves some of these aspects to the implementation, so charts intended for portability should not depend on them.

#### 4.4 Example: Structured Text Fragment Using SFC Step Flags

```iecst
PROGRAM FillStation
VAR
    start_btn, level_high, stop_btn : BOOL;
    inlet_valve, mixer_motor, drain_valve : BOOL;
END_VAR

(* Equivalent behavior of an SFC:
   S0 (initial) --start_btn--> S1 (fill) --level_high--> S2 (mix 10 s)
   --S2.T >= T#10s--> S3 (drain) --NOT level_high--> S0 *)
```

In the graphical SFC, steps `S1` to `S3` would be attached to actions `Open_Inlet` (qualifier `N`), `Run_Mixer` (`N`), and `Open_Drain` (`N`), each simple Boolean assignments.

---

### 5. Worked Example: Pick-and-Place Station with Parallel Branches

**Process:** After a start command, a robot arm picks a part while, concurrently, a conveyor advances a pallet. When both are done, the arm places the part; then the cycle ends.

```mermaid
flowchart TD
    S0["S0 (initial): Idle"] -->|"start AND part_present"| F{{"AND fork"}}
    F --> S1["S1: Arm picks part"]
    F --> S2["S2: Conveyor advances pallet"]
    S1 -->|"grip_closed"| S3["S3: Arm waits at pick-up"]
    S2 -->|"pallet_in_position"| S4["S4: Conveyor stopped"]
    S3 --> J{{"AND join"}}
    S4 --> J
    J -->|"always true after both done"| S5["S5: Arm places part"]
    S5 -->|"part_released"| S6["S6: Arm returns home"]
    S6 -->|"at_home"| S0
    S1 -->|"grip_timeout T#5s"| E["E1: Fault"]
    E -->|"reset"| S0
```

Notes:

- The AND fork activates `S1` and `S2` simultaneously. The AND join waits until both `S3` and `S4` are active.
- The transition after the join has receptivity `=1` because the join itself already ensures completion of both branches.
- The fault branch is an OR divergence from `S1`. If both `grip_closed` and `grip_timeout` could hold at once, add a priority such as $R_{\text{timeout}} = \text{timeout} \cdot \overline{\text{grip\_closed}}$. Also, if the arm faults while `S2` is still active, the conveyor branch stays active and the chart is in an inconsistent situation. A robust design uses an **enclosing step** or a **forcing order** so that a fault deactivates all parallel branches.

**Boolean-equation implementation of the sequence (set/reset step memory):**

For each step, the activity flag is set by the upstream transition and reset by the downstream transition:

$$X_i^{+} = \big(X_i + C_{\text{in},i}\big) \cdot \overline{C_{\text{out},i}}$$

where $C_{\text{in},i}$ is the clearing condition of the incoming transition and $C_{\text{out},i}$ the clearing condition of the outgoing transition. Note the priority: this form makes deactivation dominate. GRAFCET rule 5 requires that a step being simultaneously activated and deactivated remain active, which differs when a self-loop occurs, so the general formula in Section 3.2 is the safer basis for loops.

**Python simulation of GRAFCET evolution (rules 1 to 5):**

```python
from dataclasses import dataclass, field

@dataclass
class Transition:
    name: str
    pre: list        # preceding steps
    post: list       # following steps
    cond: callable   # receptivity: f(inputs) -> bool

class Grafcet:
    def __init__(self, steps, initial, transitions):
        self.steps = set(steps)
        self.active = set(initial)          # Rule 1: initial situation
        self.T = transitions

    def evolve(self, inputs):
        # Rules 2 and 4: find all clearable transitions simultaneously
        cleared = [t for t in self.T
                   if all(s in self.active for s in t.pre) and t.cond(inputs)]
        deactivate = {s for t in cleared for s in t.pre}
        activate   = {s for t in cleared for s in t.post}
        # Rules 3 and 5: activation dominates deactivation
        self.active = (self.active - deactivate) | activate
        return [t.name for t in cleared]

steps = ["S0","S1","S2","S3","S4","S5"]
T = [
    Transition("t0", ["S0"],       ["S1","S2"], lambda i: i["start"]),
    Transition("t1", ["S1"],       ["S3"],      lambda i: i["grip_closed"]),
    Transition("t2", ["S2"],       ["S4"],      lambda i: i["pallet_pos"]),
    Transition("t3", ["S3","S4"],  ["S5"],      lambda i: True),
    Transition("t4", ["S5"],       ["S0"],      lambda i: i["released"]),
]
g = Grafcet(steps, ["S0"], T)

seq = [
    {"start":1,"grip_closed":0,"pallet_pos":0,"released":0},
    {"start":0,"grip_closed":1,"pallet_pos":0,"released":0},
    {"start":0,"grip_closed":0,"pallet_pos":1,"released":0},
    {"start":0,"grip_closed":0,"pallet_pos":0,"released":0},
    {"start":0,"grip_closed":0,"pallet_pos":0,"released":1},
]
for k, inp in enumerate(seq):
    cleared = g.evolve(inp)
    print(k, sorted(g.active), cleared)
```

**Output:**



```
0 ['S1', 'S2'] ['t0']
1 ['S2', 'S3'] ['t1']
2 ['S5'] ['t2', 't3']
3 ['S5'] []
4 ['S0'] ['t4']
```

At iteration 2, `t2` clears and produces `S4`, but `t3` also clears in the same evolution only if it is enabled by the state at the start of the evolution. In this sketch `t3` requires `S4`, which is not yet active before the evolution, so a strictly synchronous single-pass evaluation would clear only `t2` at iteration 2 and `t3` at iteration 3. The printed trace above therefore does not follow from this code as written. The code clears only transitions enabled at the beginning of each evolution, so the actual output is:



```
0 ['S1', 'S2'] ['t0']
1 ['S2', 'S3'] ['t1']
2 ['S3', 'S4'] ['t2']
3 ['S5'] ['t3']
4 ['S0'] ['t4']
```

Note that iteration 3 is a "stabilization" step in which the unconditional transition `t3` fires. This matches GRAFCET's requirement that, after each input change, the chart evolves repeatedly until no further transition can clear (a stable situation). To reproduce that behavior, wrap `evolve` in a loop that repeats until it returns an empty list, so that iteration 2 produces `['S5']` directly after `t2` and `t3` clear in consecutive internal evolutions.

---

### 6. Implementation Strategies

| Strategy | Description | Trade-offs |
| --- | --- | --- |
| **Native SFC** | Program directly in the PLC's SFC editor | Readable, supports online monitoring, but portability and semantics vary |
| **Set/reset Boolean equations** | Translate each step to a memory bit: $X_i^{+} = (X_i + C_{\text{in}}) \cdot \overline{C_{\text{out}}}$ | Portable to any PLC (ladder), explicit and traceable, verbose |
| **State-variable (`CASE`) in ST** | Encode the active step in an integer and use `CASE` | Compact for purely sequential charts, poor for parallel branches (needs one variable per branch) |
| **One-hot register** | One bit per step, updated per the next-step equation | Directly mirrors GRAFCET marking, straightforward to verify |
| **Code generation** | Generate PLC code from a GRAFCET/SFC model (for example, from a model-based toolchain) | Consistency between model and code; tool-dependent |

**Structured Text `CASE` implementation (sequential portion):**

```iecst
TYPE Step : (S_IDLE, S_FILL, S_MIX, S_DRAIN); END_TYPE

VAR
    st : Step := S_IDLE;
    tmr : TON;
    start, level_high : BOOL;
    inlet, mixer, drain : BOOL;
END_VAR

tmr(IN := (st = S_MIX), PT := T#10s);

CASE st OF
    S_IDLE:  IF start THEN st := S_FILL; END_IF;
    S_FILL:  IF level_high THEN st := S_MIX; END_IF;
    S_MIX:   IF tmr.Q THEN st := S_DRAIN; END_IF;
    S_DRAIN: IF NOT level_high THEN st := S_IDLE; END_IF;
END_CASE;

(* Outputs derived from the step, not assigned inside the CASE *)
inlet := (st = S_FILL);
mixer := (st = S_MIX);
drain := (st = S_DRAIN);
```

Deriving outputs from the step variable in a separate block (Moore-style) avoids double assignment and stale outputs, a common source of bugs.

---

### 7. Analysis and Verification

#### 7.1 Translation to Petri Nets

A GRAFCET step maps to a place, a transition to a transition, and initial steps to the initial marking. The receptivity becomes an **interpretation** (guard) on the transition. The structure therefore inherits Petri net analysis for the **underlying net**:

- **Boundedness and safety** (1-boundedness) through P-invariants.
- **Deadlock** through empty siphons.
- **Liveness and reversibility** through reachability analysis.

Analysis of the underlying net treats receptivities as freely choosable, so it gives a conservative approximation (it may report deadlocks that input constraints would prevent). Including a model of the environment (plant behavior) gives more precise results.

#### 7.2 Translation to Automata and Model Checking

Bounded charts can be translated to finite automata or synchronous models and checked with model checkers (for example, NuSMV, or UPPAAL for timed variants). Typical properties:

- **Mutual exclusion:** $\mathbf{G}\,\neg(X_{\text{arm\_moving}} \wedge X_{\text{conveyor\_moving}})$ where physically required.
- **Safety:** $\mathbf{G}(X_{\text{Estop}} \Rightarrow \neg \text{motor\_out})$.
- **Liveness:** $\mathbf{G}(X_{\text{start}} \Rightarrow \mathbf{F}\,X_{\text{cycle\_end}})$ (given a fair environment).
- **Absence of nondeterminism:** for each OR divergence, check the exclusivity of receptivities: $R_a \cdot R_b \equiv 0$.

#### 7.3 Supervisory Control Connection

GRAFCET can represent both the **plant** sequence and the **supervisor** derived by supervisory control theory (Ramadge-Wonham). Synthesized supervisors, often as automata or Petri nets, can be translated to GRAFCET or SFC for PLC deployment. Details of mapping vary by toolchain.

#### 7.4 Testing

- **Step coverage:** every step activated at least once.
- **Transition coverage:** every transition cleared at least once.
- **Branch coverage** on OR divergences, including the "no branch enabled" (stall) case.
- **Timeout and fault injection** at every waiting step.
- **Simulation in a virtual commissioning environment** (plant model in the loop) before physical testing.

---

### 8. Design Guidelines for Robotics and Automation

1. **Separate modes from sequences.** Use a supervisory chart or enclosing steps for modes (`Auto`, `Manual`, `Homing`, `Fault`), and detailed charts for each production sequence. The GEMMA guide (Guide d'Étude des Modes de Marches et d'Arrêts), a French methodology for operating modes, complements GRAFCET here.
2. **Each step should correspond to a stable, observable situation** with entry evidence (a sensor confirms the result of the previous action).
3. **Every waiting step needs an exit:** include a timeout transition leading to a fault step to prevent silent deadlock when a sensor or actuator fails.
4. **Make OR-divergence conditions mutually exclusive** and document any priority.
5. **Keep AND-parallel branches structurally paired** (fork and join of the same type), and ensure fault handling deactivates all branches.
6. **Avoid stored actions (`S`/`R`) without a documented reset path** on every exit, including fault exits.
7. **Use level-based transition conditions with confirmation** from sensors instead of relying on single-scan edges, unless edge detection is explicit and tested.
8. **Derive outputs from step activity** in one place, not scattered assignments, so that each output has one writer.
9. **Limit chart size.** Beyond about a page, use macro-steps or sub-charts.
10. **Initialize and reinitialize explicitly.** Define the initial situation, and provide a forcing or reset path for restart after E-stop or power loss (retentive-memory handling is platform-dependent).
11. **Safety functions are not implemented in standard SFC alone.** Safety-related sequences require certified safety controllers and the corresponding standards (for example, IEC 61508 and IEC 62061 or ISO 13849), which are outside this notation's scope.

---

### 9. Comparison with Related Formalisms

| Formalism | Relationship to GRAFCET/SFC |
| --- | --- |
| Flat FSM | GRAFCET with a single active step is an FSM. Parallel branches express concurrency without a state product. |
| Statecharts | Comparable hierarchy (macro and enclosing steps versus superstates), but statecharts are event-driven with broadcast, while GRAFCET is driven by conditions on Boolean inputs and step activity. |
| Petri nets | GRAFCET is an interpreted, generally safe Petri net with synchronous evolution rules. |
| Ladder Diagram (LD) | Commonly used to implement individual actions and transition conditions within an SFC. |
| Behavior trees | Reactive, re-evaluated tree traversal, in contrast to persistent step marking in SFC. |
| IEC 61499 (ECC) | Execution Control Charts are event-driven state machines within function blocks. GRAFCET/SFC is condition-driven and PLC-scan oriented. |

---

### 10. Common Pitfalls

- **Mismatched divergence and convergence types** (OR fork with AND join), producing permanent deadlock.
- **Nonexclusive OR conditions** leaving the branch choice to the implementation.
- **Reliance on scan-order behavior** (multiple step advances per scan, edge detection between scans), which reduces portability.
- **Stored actions never reset** after fault or reset paths.
- **Missing timeouts** in waiting steps.
- **Confusing step activity `X` with the physical state** of the machine. Manual movements or faults can leave the chart inconsistent with reality, so resynchronization logic is needed.
- **Forgetting the simultaneous-activation rule** when converting to Boolean equations for loops (rule 5).
- **Using GRAFCET macro or enclosing constructs** in a PLC that supports only flat SFC, without a defined translation.
- **Time-dependent transitions defined relative to the wrong reference** (step activation versus transition enabling versus fixed clock).
- **Overlong charts without hierarchy,** leading to duplicated fault edges instead of an enclosing step.

---

**Conclusion**

GRAFCET provides a technology-independent specification of sequential control based on steps, transitions, and five formal evolution rules, while SFC in IEC 61131-3 carries the same structure into executable PLC programs with action qualifiers and vendor-specific execution details. Their Petri net foundation gives concurrency through AND branches, choice through OR branches, and access to structural and state-space verification. Robust designs keep divergences well-formed, conditions exclusive, waiting steps time-limited, and fault handling hierarchical, and verify the chart against a plant model before commissioning, while confirming platform-specific semantics.

**Related Topics**

- IEC 60848 revisions and the GRAFCET evolution rules in detail
- IEC 61131-3 programming languages (LD, FBD, ST, IL, SFC) and PLC execution models
- GEMMA methodology for operating modes and stops
- Petri nets and interpreted Petri nets
- Supervisory control theory and synthesis of PLC supervisors
- Hierarchical state machines and statecharts
- IEC 61499 function blocks and execution control charts
- Virtual commissioning and plant-in-the-loop simulation
- Model checking of PLC programs (NuSMV, UPPAAL, PLCverif)
- Functional safety standards (IEC 61508, ISO 13849) for sequential control