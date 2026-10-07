## Grafcet Notation and Origins


GRAFCET (Graphe Fonctionnel de Commande Etapes-Transitions, "Functional Graph of Step-Transition Control") is a graphical specification language for describing the behavior of sequential control systems. It is standardized as IEC 60848 and is the conceptual ancestor of Sequential Function Chart (SFC) in IEC 61131-3. GRAFCET is a **specification** language: it describes *what* a control system must do, independent of the implementation technology (PLC, relay logic, pneumatics, or software). SFC, by contrast, is a **programming** language whose structure is borrowed from GRAFCET.

**Important note:** Details of the standards' editions, symbol sets, and clause numbering are summarized from general knowledge and may vary by edition. Verify against the current edition of the standard before citing specific clauses [Unverified: edition-specific details].

### Historical Origins

| Period | Development |
| --- | --- |
| 1950s to 1960s | Sequential logic described mainly with relay ladder diagrams, state tables, and Petri-net-style models |
| Early 1970s | French industrial and academic groups (including AFCET, the French association for economic and technical cybernetics) began work on a unified description method for sequential systems |
| 1977 | GRAFCET presented in France as a specification method (commonly attributed to the AFCET/ADEPA working group) [Unverified: exact year and attribution details] |
| 1988 | GRAFCET standardized internationally as IEC 848 (later renumbered IEC 60848) |
| 1993 | IEC 61131-3 published, adopting SFC as one of its languages, derived from GRAFCET |
| 2002 | Revised IEC 60848 edition ("GRAFCET specification language for sequential function charts") [Unverified: exact scope of revision] |
| 2013 | Further revision of IEC 60848 with expanded notation such as forcing orders, macro-steps, and enclosing steps [Unverified: verify against the current edition] |

GRAFCET was influenced by **Petri nets**, which model discrete-event systems using places and transitions with tokens. GRAFCET restricts and specializes the Petri-net idea for industrial control: steps correspond to places, transitions correspond to transitions, and the set of active steps corresponds to the marking.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Relay ladder and state tables] --> B[Petri nets - theory of discrete events]
    B --> C[GRAFCET - French specification method]
    C --> D[IEC 848 / IEC 60848]
    D --> E[IEC 61131-3 SFC - programming language]
    D --> F[Vendor sequencers e.g. S7-GRAPH]
```

### Position in the Design Workflow

GRAFCET is typically used at the **specification** stage, and the result is then implemented in a PLC language.

| Stage | Artifact |
| --- | --- |
| Functional analysis | Description of required behavior |
| Specification | GRAFCET diagram(s) |
| Implementation | SFC, Ladder, Structured Text, or IL program |
| Verification | Comparison of program behavior with the GRAFCET |

Conceptually, a GRAFCET is a specification of the controller's behavior in terms of inputs, outputs, and internal state:

$$\text{behavior} = f(\text{active steps},\ \text{input conditions})$$

### Basic Notation Elements

| Element | Symbol | Meaning |
| --- | --- | --- |
| Step | Square | A state in which certain actions apply |
| Initial step | Double-bordered square | Step active at initialization |
| Transition | Short horizontal bar on a link | Condition for moving from one step to the next |
| Directed link | Line (arrows when not top to bottom) | Defines direction of flow |
| Action | Rectangle attached to a step | Output or internal action tied to the step |
| Receptivity | Condition text beside the transition bar | Boolean condition that enables firing |

#### Steps

A step is either **active** or **inactive**. Steps are labeled with a number or identifier (for example `1`, `2`, `10`, or `X5`). The state of a step can be referenced in conditions as a Boolean variable, commonly written `Xn` for step `n`.

$$X_n = \begin{cases} 1 & \text{if step } n \text{ is active} \\ 0 & \text{otherwise} \end{cases}$$

#### Transitions and Receptivity

A transition is **enabled** when all its immediately preceding steps are active. It is **cleared (fires)** when it is enabled *and* its receptivity is TRUE.

$$fire(T) = \Bigl(\bigwedge_{s \in pred(T)} X_s\Bigr) \wedge R(T)$$

When a transition fires, all preceding steps become inactive and all following steps become active, simultaneously.

The receptivity can include:

| Item | Example notation | Meaning |
| --- | --- | --- |
| Input variable | `a` | Input is TRUE |
| Negation | `/a` or $\overline{a}$ | Input is FALSE |
| Rising edge | `↑a` | Input changes from 0 to 1 |
| Falling edge | `↓a` | Input changes from 1 to 0 |
| Step reference | `X3` | Step 3 is active |
| Time delay | `t1/X3/5s` | 5 seconds after step 3 became active |
| Comparison | `T > 80` | Analog value comparison |
| Always true | `1` | Transition fires as soon as it is enabled |

The time-dependency notation `t1/Xn/d` means "condition true when time $d$ has elapsed since step $n$ became active".

### Rules of Evolution

GRAFCET defines a fixed set of evolution rules:

1. **Initial situation**: The initial steps are active at initialization.
2. **Enabling and clearing of a transition**: A transition is enabled when all immediately preceding steps are active. It is cleared when enabled and its receptivity is TRUE.
3. **Simultaneous clearing**: All transitions that are cleared at the same moment are cleared simultaneously.
4. **Clearing of a transition**: Clearing deactivates all preceding steps and activates all following steps.
5. **Priority between steps**: If a step is simultaneously activated and deactivated, it remains active.

Rule 5 ensures that loops in which a step is re-entered at the same moment it is left do not lose activation.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Initial steps active] --> B[Evaluate enabled transitions]
    B --> C{Receptivity TRUE?}
    C -- Yes --> D[Clear transition: deactivate preceding, activate following]
    C -- No --> E[No change]
    D --> F[Apply actions of active steps]
    E --> F
    F --> B
```

### Actions and Their Types

An action rectangle is attached to a step and describes what the system does while the step is active.

| Type | Description |
| --- | --- |
| Continuous action | Output is TRUE while the step is active |
| Conditional action | Output is TRUE when the step is active *and* a condition is TRUE |
| Stored (memorized) action | Output is set on step activation (or deactivation) and stays until explicitly reset |
| Delayed action | Output activates after a defined delay while the step remains active |
| Time-limited action | Output active for a limited duration after activation |
| Action on event | Action executed once upon step activation or deactivation, or on a triggering event |
| Forcing order | Forces another GRAFCET (partial) into a specified situation |

#### Continuous Action

$$Y = X_n$$

The output $Y$ is TRUE whenever step $n$ is active.

#### Conditional Action

$$Y = X_n \wedge c$$

The output is TRUE only when step $n$ is active and condition $c$ is TRUE.

#### Stored Action

A stored action is written with assignment notation, for example `Y := 1` on activation of a step and `Y := 0` on activation of a later step. Between those events, $Y$ retains its value.

### Structural Patterns

#### Linear Sequence

Steps and transitions alternate strictly:



```
1 -- t1 -- 2 -- t2 -- 3 -- t3 -- 1
```

#### Selection of Sequence (Divergence and Convergence)

One path is chosen among several, indicated by a single horizontal line. Each branch begins with a transition with its own receptivity.



```
===MERMAID_DIAGRAM===
flowchart TD
    S2[Step 2] --> Ta{a}
    S2 --> Tb{b AND NOT a}
    Ta --> S3[Step 3]
    Tb --> S4[Step 4]
    S3 --> Tc{c}
    S4 --> Td{d}
    Tc --> S5[Step 5]
    Td --> S5
```

GRAFCET does not assign an implicit priority among branches. If the receptivities are not mutually exclusive, more than one branch could be cleared simultaneously. Exclusivity should be stated explicitly, as with `b AND NOT a` above.

#### Parallel Sequences (Simultaneous Divergence and Convergence)

A double horizontal line indicates that one transition activates several steps at once, and a single transition after a double line synchronizes them.



```
===MERMAID_DIAGRAM===
flowchart TD
    S1[Step 1] --> T1{t1}
    T1 --> S2[Step 2]
    T1 --> S3[Step 3]
    S2 --> T2{t2 - synchronization}
    S3 --> T2
    T2 --> S4[Step 4]
```

Convergence transition condition:

$$fire(T2) = X_2 \wedge X_3 \wedge R(T2)$$

#### Step Skip and Repeat (Loop)

- **Step skip**: a selection branch that bypasses one or more steps.
- **Sequence repeat**: a selection branch that returns to an earlier step to repeat a sequence.

### Extended Notation

Later editions of IEC 60848 introduced structuring constructs to manage large specifications.

| Construct | Purpose |
| --- | --- |
| Macro-step | A step that represents an entire GRAFCET sub-chart with defined entry and exit steps |
| Enclosing step | A step that encloses a set of steps that are active only while the enclosing step is active |
| Forcing order | A statement that forces one partial GRAFCET into a specified situation |
| Partial GRAFCET | One of several cooperating GRAFCETs describing a subsystem |
| Compound conditions | Receptivities combining events, time, and logic |

A **macro-step** has exactly one entry step and one exit step, and its content is defined in a separate expansion. Hierarchical organization is typical of large-scale specifications: a global chart controls operating modes (automatic, manual, stop), while subordinate charts handle individual machine units.

### Worked Example: Pneumatic Stamping Press

Process: a workpiece is detected, a clamp closes, a stamp cylinder extends and retracts, then the clamp opens.

Inputs: `part` (part present), `clamped` (clamp closed sensor), `stamp_dn` (stamp down sensor), `stamp_up` (stamp up sensor), `open` (clamp open sensor).

Outputs: `CLAMP`, `STAMP`.

| Step | Actions | Following transition and receptivity |
| --- | --- | --- |
| 0 (initial) | none | `part` |
| 1 | `CLAMP` | `clamped` |
| 2 | `CLAMP`, `STAMP` | `stamp_dn` |
| 3 | `CLAMP` | `stamp_up` |
| 4 | none | `open` (returns to step 0) |

Boolean equations derived from the GRAFCET:

$$CLAMP = X_1 \vee X_2 \vee X_3$$



$$STAMP = X_2$$

#### Text Encoding of the Same Specification



```
STEP 0 (initial): -
TRANSITION 0 -> 1 when part
STEP 1: CLAMP
TRANSITION 1 -> 2 when clamped
STEP 2: CLAMP, STAMP
TRANSITION 2 -> 3 when stamp_dn
STEP 3: CLAMP
TRANSITION 3 -> 4 when stamp_up
STEP 4: -
TRANSITION 4 -> 0 when open
```

**Output**

| Event | Active step | CLAMP | STAMP |
| --- | --- | --- | --- |
| Power-up | 0 | 0 | 0 |
| `part` detected | 1 | 1 | 0 |
| `clamped` reached | 2 | 1 | 1 |
| `stamp_dn` reached | 3 | 1 | 0 |
| `stamp_up` reached | 4 | 0 | 0 |
| `open` reached | 0 | 0 | 0 |

### Implementation: From GRAFCET to PLC Code

GRAFCET can be implemented in several ways.

| Method | Description |
| --- | --- |
| Direct SFC | Map steps, transitions, and actions one to one into IEC 61131-3 SFC |
| Structured Text `CASE` | Use a state variable and a `CASE` statement |
| Ladder with step flags | One Boolean memory bit per step with set/reset logic |
| Vendor sequencer | For example S7-GRAPH (behavior differs from pure IEC SFC) [Unverified: version dependent] |

#### Ladder-Style Step Flag Equations

For a step $n$ with preceding step $n-1$ and following step $n+1$:

$$X_n^{+} = \bigl(X_{n-1} \wedge R_{n-1,n}\bigr) \vee \bigl(X_n \wedge \overline{X_{n+1}}\bigr)$$

Meaning: step $n$ becomes active when the previous step is active and the transition receptivity is TRUE, and stays active until the next step takes over. This is the classic set-reset (memory) form.

#### Structured Text State Machine



```
CASE State OF
    0: IF Part THEN
           State := 1;
       END_IF;
    1: Clamp := TRUE;
       IF Clamped THEN
           State := 2;
       END_IF;
    2: Stamp := TRUE;
       IF Stamp_Dn THEN
           State := 3;
       END_IF;
    3: Stamp := FALSE;
       IF Stamp_Up THEN
           State := 4;
       END_IF;
    4: Clamp := FALSE;
       IF Open THEN
           State := 0;
       END_IF;
END_CASE;
```

Note that this form implements only a single active step. Parallel branches require additional state variables or a step-flag approach.

### GRAFCET Versus SFC

| Aspect | GRAFCET (IEC 60848) | SFC (IEC 61131-3) |
| --- | --- | --- |
| Purpose | Specification, independent of technology | Programming language for PLCs |
| Origin | French AFCET/ADEPA work in the 1970s | Derived from GRAFCET |
| Action content | Textual or symbolic, not tied to a language | Written in LD, FBD, ST, or IL |
| Action qualifiers | Continuous, conditional, stored, delayed, and event-based notations | Qualifiers such as `N`, `S`, `R`, `L`, `D`, `P`, `SD`, `DS`, `SL` |
| Step time | Expressed in conditions such as `t1/Xn/d` | `Step.T` implicit variable |
| Step state | `Xn` | `Step.X` |
| Extended structuring | Macro-steps, enclosing steps, forcing orders | Implementation-dependent, often limited |
| Execution semantics | Defined by evolution rules | Defined by the standard's model, with vendor variations |

**Key Points**

- GRAFCET describes required behavior; SFC implements it on a PLC.
- The graphical vocabulary (steps, transitions, actions, selection, parallelism) is shared.
- Extended constructs such as forcing orders and enclosing steps typically have no direct SFC equivalent and are translated with additional variables and logic [Unverified: support varies by vendor].
- Simultaneous clearing in GRAFCET is conceptually instantaneous, while PLC implementations evaluate cyclically, so the specification should be verified against the scan-based implementation.

### Design Guidelines

- Write the GRAFCET from the perspective of the process, before choosing a PLC language.
- Keep each step to a single, stable state of the system.
- Make selection receptivities mutually exclusive by explicit conditions.
- Include a defined initial situation and a recovery path from faults.
- Use hierarchical structuring (macro-steps, partial GRAFCETs) for large machines.
- Base receptivities on sensor feedback, not on assumed durations, wherever practical.
- Keep outputs assigned by one owner (one step, one action) to avoid conflicting writes.

### Common Pitfalls

- **Conflating specification and implementation**: describing PLC variable handling inside the specification reduces its portability.
- **Non-exclusive selection**: overlapping receptivities cause several branches to clear at once.
- **Unsynchronized parallel branches**: missing a convergence transition leaves steps active indefinitely.
- **Missed short events**: an input pulse shorter than one scan can be lost in a cyclic implementation.
- **Ignoring initialization**: undefined initial states after power-up or mode change.
- **Assuming full portability of extended notation**: not every construct maps to every vendor's SFC.

**Conclusion**

GRAFCET is a technology-independent specification language that emerged from 1970s French work on sequential control, was standardized as IEC 848 (now IEC 60848), and directly shaped SFC in IEC 61131-3. Its core notation of steps, transitions with receptivities, and actions, combined with formal evolution rules, provides an unambiguous way to describe sequential behavior. Understanding this notation makes it easier to specify behavior clearly and then translate it into SFC, Ladder, or Structured Text implementations.

### Related Topics

- Petri nets and their relationship to GRAFCET
- Sequential Function Chart steps, transitions, and actions
- Macro-steps, enclosing steps, and forcing orders
- Translating GRAFCET into Ladder step-flag logic
- Structured Text state machines for sequential control
- Operating modes (automatic, manual, stop) and GEMMA-style mode structuring [Unverified: GEMMA details vary by source]
- Verification and simulation of GRAFCET specifications