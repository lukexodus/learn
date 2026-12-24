## Series and Parallel Logic Branches

### Overview

In Ladder Diagram (LD), defined in IEC 61131-3, complex control decisions are built by combining contacts in two basic arrangements: **series** (one after another along a single path) and **parallel** (side by side on separate paths that split and rejoin). Series connections implement **AND** logic, and parallel connections implement **OR** logic. Nesting and combining the two produces any Boolean expression the controller needs.

Four terms used throughout:

- A **rung** is one horizontal network of conditions (contacts) and actions (coils or instructions) between the left and right power rails.
- **Power flow** (logical continuity) is the metaphor for whether a path of TRUE elements exists from the left rail to a given point. No electrical current moves through a PLC program, because the processor evaluates Boolean values stored in memory.
- A **normally open (NO) contact** `--[ ]--` passes power flow when its bit is 1, and a **normally closed (NC) contact** `--[/]--` passes power flow when its bit is 0.
- A **branch** is a split in the rung that creates parallel paths, which later rejoin (a **branch start** and a **branch end**).

**Key Points**

- Contacts in **series** pass power flow only if **all** of them pass flow (AND).
- Contacts in **parallel** pass power flow if **any one** branch passes flow (OR).
- Series and parallel arrangements can be nested to any depth the programming software allows, which models arbitrary Boolean expressions.
- Ladder logic is evaluated **left to right**, and the visible structure of the diagram determines grouping, so two rungs with the same contacts but different branch placement can behave differently.
- Branch rules, nesting limits, and the handling of vertical "bridge" connections vary by vendor and software version. Verify against the target platform's documentation.

---

### Series Logic (AND)

Contacts placed one after another on the same horizontal path form an AND function. The rung is TRUE only when every contact passes flow.

```plaintext
|  Guard_Closed    Air_OK     Auto_Mode             Press_Enable |
|---[ ]-------------[ ]---------[ ]------------------( )--------|
```

$$Press\_Enable = Guard\_Closed \cdot Air\_OK \cdot Auto\_Mode$$

#### Structured Text Equivalent



```
Press_Enable := Guard_Closed AND Air_OK AND Auto_Mode;
```

#### Truth Table (Three Contacts in Series)

| Guard_Closed | Air_OK | Auto_Mode | Press_Enable |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | **1** |

For $n$ contacts in series, only 1 of the $2^n$ input combinations produces TRUE.

**Typical uses of series logic**

- **Permissives:** every condition required before an action may start.
- **Interlocks:** NC contacts of conflicting conditions in series with the command.
- **Safety-related conditions within the program:** "all clear" checks (not a replacement for hard-wired safety).

---

### Parallel Logic (OR)

Contacts placed on separate branches between the same two points form an OR function. The rung segment is TRUE when at least one branch passes flow.

```plaintext
|  Manual_Fill                                        Fill_Valve |
|---[ ]----+----------------------------------------( )---------|
|          |                                                    |
|  Auto_Fill                                                    |
|---[ ]----+                                                    |
```

$$Fill\_Valve = Manual\_Fill + Auto\_Fill$$

#### Structured Text Equivalent



```
Fill_Valve := Manual_Fill OR Auto_Fill;
```

#### Truth Table (Two Branches in Parallel)

| Manual_Fill | Auto_Fill | Fill_Valve |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | **1** |
| 1 | 0 | **1** |
| 1 | 1 | **1** |

For $n$ branches in parallel, only 1 of the $2^n$ combinations produces FALSE.

**Typical uses of parallel logic**

- **Alternate start sources:** local pushbutton OR remote command OR HMI command.
- **Seal-in (holding) circuits:** the output's own contact in parallel with the start condition.
- **Multiple stop or fault sources** (written as NC contacts in series, or as NO fault contacts in parallel feeding an NC contact; see De Morgan section).

---

### Combined Series and Parallel Structures

#### Series Groups in Parallel (Sum of Products)

```plaintext
|  A         B                                         Y        |
|---[ ]------[ ]----+----------------------------------( )------|
|                   |                                           |
|  C         D      |                                           |
|---[ ]------[ ]----+                                           |
```

$$Y = A \cdot B + C \cdot D$$

The rung is TRUE if (A and B) are both TRUE, **or** (C and D) are both TRUE.



```
Y := (A AND B) OR (C AND D);
```

#### Parallel Groups in Series (Product of Sums)

```plaintext
|  A                 C                                  Y       |
|---[ ]----+--------[ ]----+---------------------------( )-------|
|          |               |                                    |
|  B       |        D      |                                    |
|---[ ]----+       [ ]-----+                                    |
```

$$Y = (A + B) \cdot (C + D)$$

The rung is TRUE if (A or B) is TRUE **and** (C or D) is TRUE.



```
Y := (A OR B) AND (C OR D);
```

#### Comparison

| Structure | Expression | TRUE When |
| --- | --- | --- |
| Series group in parallel | $A \cdot B + C \cdot D$ | At least one complete series path passes |
| Parallel group in series | $(A + B) \cdot (C + D)$ | Every parallel group has at least one passing branch |

---

### Visualizing the Branch Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="monospace" font-size="13">
<rect x="0" y="0" width="640" height="300" fill="white" />
<text x="320" y="20" text-anchor="middle" font-weight="bold">Series and Parallel Branch Structure (svg_diagram)</text>
<line x1="30" y1="40" x2="30" y2="280" stroke="black" stroke-width="4" />
<line x1="610" y1="40" x2="610" y2="280" stroke="black" stroke-width="4" />
<line x1="30" y1="90" x2="100" y2="90" stroke="black" stroke-width="2" />
<line x1="100" y1="76" x2="100" y2="104" stroke="black" stroke-width="2" />
<line x1="120" y1="76" x2="120" y2="104" stroke="black" stroke-width="2" />
<line x1="120" y1="90" x2="170" y2="90" stroke="black" stroke-width="2" />
<text x="110" y="64" text-anchor="middle">A</text>
<line x1="170" y1="90" x2="230" y2="90" stroke="black" stroke-width="2" />
<line x1="230" y1="76" x2="230" y2="104" stroke="black" stroke-width="2" />
<line x1="250" y1="76" x2="250" y2="104" stroke="black" stroke-width="2" />
<line x1="250" y1="90" x2="400" y2="90" stroke="black" stroke-width="2" />
<text x="240" y="64" text-anchor="middle">B</text>
<line x1="170" y1="90" x2="170" y2="190" stroke="black" stroke-width="2" />
<line x1="170" y1="190" x2="230" y2="190" stroke="black" stroke-width="2" />
<line x1="230" y1="176" x2="230" y2="204" stroke="black" stroke-width="2" />
<line x1="250" y1="176" x2="250" y2="204" stroke="black" stroke-width="2" />
<line x1="250" y1="190" x2="300" y2="190" stroke="black" stroke-width="2" />
<text x="240" y="164" text-anchor="middle">C</text>
<line x1="300" y1="190" x2="400" y2="190" stroke="black" stroke-width="2" />
<line x1="400" y1="90" x2="400" y2="190" stroke="black" stroke-width="2" />
<line x1="400" y1="140" x2="470" y2="140" stroke="black" stroke-width="2" />
<path d="M 470 124 Q 458 140 470 156" fill="none" stroke="black" stroke-width="2" />
<path d="M 510 124 Q 522 140 510 156" fill="none" stroke="black" stroke-width="2" />
<line x1="510" y1="140" x2="610" y2="140" stroke="black" stroke-width="2" />
<text x="490" y="114" text-anchor="middle">Y</text>
<text x="205" y="250" text-anchor="middle">Upper path: A in series with B (AND)</text>
<text x="205" y="268" text-anchor="middle">Lower path: C alone (OR with upper path)</text>
<text x="440" y="250" text-anchor="middle">Y = A·B + C</text>
</svg>

---

### Evaluation Order and Flow Through a Branch

Within a rung, the processor evaluates elements left to right. At a branch, it evaluates each path and combines the results, so the branch output is TRUE if any path is TRUE.

```mermaid
flowchart LR
    L[Left rail: TRUE] --> S{Branch start}
    S --> P1[Path 1: A AND B]
    S --> P2[Path 2: C]
    P1 --> J{Branch end: OR of paths}
    P2 --> J
    J --> N[Next series element]
    N --> Y[Coil Y]
```

**Key Points**

- Logically, a branch is evaluated as the OR of its paths regardless of the order in which the paths are drawn.
- Contacts are evaluated with the bit values present when the rung executes. Input contacts typically read the input image captured at the start of the scan, and internal bits read the latest value written so far in the scan.
- A contact referencing a bit written by a coil in a later rung reads the previous scan's value, so rung order can introduce a one-scan delay.

---

### Equivalence with Boolean Algebra

Branch structures follow standard Boolean identities, which allow a rung to be simplified, verified, or rewritten.

| Identity | Expression | Ladder Meaning |
| --- | --- | --- |
| Commutative (AND) | $A \cdot B = B \cdot A$ | Series contacts can be reordered without changing the result |
| Commutative (OR) | $A + B = B + A$ | Parallel branches can be reordered |
| Associative | $(A \cdot B) \cdot C = A \cdot (B \cdot C)$ | Grouping of pure series contacts is irrelevant |
| Distributive | $A \cdot (B + C) = A \cdot B + A \cdot C$ | A shared contact can be factored out |
| Distributive (dual) | $A + B \cdot C = (A + B) \cdot (A + C)$ | A parallel contact can be expanded |
| Absorption | $A + A \cdot B = A$ | A redundant series contact on a parallel path can be removed |
| Idempotent | $A \cdot A = A$ and $A + A = A$ | Repeated identical contacts add nothing |
| Complement | $A \cdot \overline{A} = 0$ and $A + \overline{A} = 1$ | An NO and an NC contact of the same bit in series never pass; in parallel always pass |

#### De Morgan's Laws

$$\overline{A \cdot B} = \overline{A} + \overline{B}$$



$$\overline{A + B} = \overline{A} \cdot \overline{B}$$

These laws explain two common patterns:

| Requirement | Equivalent Forms |
| --- | --- |
| Run only if **no** fault exists among $F_1, F_2, F_3$ | NC contacts of each fault in **series**: $\overline{F_1} \cdot \overline{F_2} \cdot \overline{F_3}$   or NO fault contacts in **parallel** driving an NC contact of a combined fault bit: $\overline{F_1 + F_2 + F_3}$ |
| Stop if **any** stop source is active | Any stop source (NO) in parallel feeding a stop flag, then an NC contact of that flag in the run path |

```plaintext
Rung 0:  Combine faults
|  Fault_1                                           Any_Fault |
|---[ ]----+----------------------------------------( )-------|
|          |                                                  |
|  Fault_2 |                                                  |
|---[ ]----+                                                  |
|          |                                                  |
|  Fault_3 |                                                  |
|---[ ]----+                                                  |

Rung 1:  Run only when no fault exists
|  Run_Cmd    Any_Fault                              Motor_Run |
|---[ ]--------[/]-----------------------------------( )-------|
```

Combining conditions into a named intermediate bit (such as `Any_Fault`) keeps rungs short and makes monitoring easier.

---

### Worked Example 1: Start/Stop with Multiple Start Sources

**Requirement:** A motor can be started by a local Start button, a remote Start command, or an HMI Start command. It stops when any stop condition occurs: Stop button (wired normally closed), overload trip, or a fault.

| Tag | Type | Description |
| --- | --- | --- |
| `Local_Start` | Input | NO pushbutton, 1 = pressed |
| `Remote_Start` | Input | 1 = remote start requested |
| `HMI_Start` | Internal | 1 = HMI start requested |
| `Stop_PB` | Input | NC pushbutton, 1 = not pressed (healthy) |
| `Overload_OK` | Input | 1 = overload relay healthy |
| `Sys_Fault` | Internal | 1 = fault present |
| `Motor_Run` | Output | Motor contactor |

```plaintext
|  Local_Start                 Stop_PB   Overload_OK  Sys_Fault        Motor_Run |
|---[ ]----+----------+--------[ ]--------[ ]----------[/]----------------( )-----|
|          |          |                                                         |
|  Remote_Start       |                                                         |
|---[ ]----+          |                                                         |
|          |          |                                                         |
|  HMI_Start          |                                                         |
|---[ ]----+          |                                                         |
|          |          |                                                         |
|  Motor_Run          |                                                         |
|---[ ]----+----------+                                                         |
```

$$Motor\_Run = (Local\_Start + Remote\_Start + HMI\_Start + Motor\_Run) \cdot Stop\_PB \cdot Overload\_OK \cdot \overline{Sys\_Fault}$$



```
Motor_Run := (Local_Start OR Remote_Start OR HMI_Start OR Motor_Run)
             AND Stop_PB AND Overload_OK AND NOT Sys_Fault;
```

**Reading the structure**

- The **parallel block** on the left provides four ways to initiate or hold the run state.
- The **series contacts** on the right are permissives that must all be satisfied to run, so any one failing stops the motor.
- The output's own contact in the parallel block forms the **seal-in** that holds the motor on after a momentary start.

**Scan trace**

| Scan | Local_Start | Remote_Start | Stop_PB | Overload_OK | Sys_Fault | Motor_Run (after) | Explanation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 1 | 1 | 0 | 0 | Idle |
| 2 | 1 | 0 | 1 | 1 | 0 | 1 | Local start |
| 3 | 0 | 0 | 1 | 1 | 0 | 1 | Seal-in holds |
| 4 | 0 | 0 | 0 | 1 | 0 | 0 | Stop pressed, series path broken |
| 5 | 0 | 1 | 1 | 1 | 1 | 0 | Remote start blocked by fault |
| 6 | 0 | 1 | 1 | 1 | 0 | 1 | Fault cleared, remote start accepted |

**Note on safety:** A program-level stop is not a substitute for a hard-wired emergency stop. Use certified safety relays or safety-rated controllers for personnel protection.

---

### Worked Example 2: Nested Branches

**Requirement:** A conveyor runs when the system is enabled, and either (the line is in Auto and a part is present) or (the line is in Manual and the jog button is pressed). It never runs with the guard open.

$$Conv = Enable \cdot Guard \cdot \big(Auto \cdot Part + Manual \cdot Jog\big)$$

```plaintext
|  Enable   Guard    Auto    Part                               Conv  |
|---[ ]------[ ]-----[ ]-----[ ]----+--------------------------( )----|
|                                   |                                |
|                    Manual   Jog   |                                |
|                   --[ ]------[ ]--+                                |
```

The text diagram is schematic: the lower path begins at the same node as the upper `Auto` contact (after `Guard`) and rejoins after `Part`/`Jog`.



```
Conv := Enable AND Guard AND ((Auto AND Part) OR (Manual AND Jog));
```

#### Truth Table (Enable = 1, Guard = 1)

| Auto | Part | Manual | Jog | Conv |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |
| 0 | 0 | 0 | 0 | 0 |

**Key Points**

- If Auto and Manual selectors are separate bits, both could be TRUE together, so the table row with both TRUE shows the conveyor responding to either path. A real design should use a mode selector that guarantees mutual exclusion, or an explicit interlock.

---

### Worked Example 3: Majority (2-out-of-3) Voting

**Requirement:** Produce an output that is TRUE when at least two of three sensors $A$, $B$, $C$ are TRUE (for example, a redundant process alarm).

$$Y = A \cdot B + A \cdot C + B \cdot C$$

```plaintext
|  A         B                                           Y        |
|---[ ]------[ ]----+----------------------------------( )-------|
|                   |                                            |
|  A         C      |                                            |
|---[ ]------[ ]----+                                            |
|                   |                                            |
|  B         C      |                                            |
|---[ ]------[ ]----+                                            |
```



```
Y := (A AND B) OR (A AND C) OR (B AND C);
```

| A | B | C | Y |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | **1** |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | **1** |
| 1 | 1 | 0 | **1** |
| 1 | 1 | 1 | **1** |

Voting logic in ordinary PLC code provides process-level redundancy only. Functional safety voting (for example, 2oo3 architectures) requires certified safety hardware and software that comply with applicable standards.

---

### Worked Example 4: Exclusive OR (XOR) Using Branches

XOR is TRUE when exactly one of two inputs is TRUE.

$$Y = A \cdot \overline{B} + \overline{A} \cdot B$$

```plaintext
|  A         B                                           Y        |
|---[ ]------[/]----+----------------------------------( )-------|
|                   |                                            |
|  A         B      |                                            |
|---[/]------[ ]----+                                            |
```

| A | B | Y |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | **1** |
| 1 | 0 | **1** |
| 1 | 1 | 0 |



```
Y := A XOR B;
```

Typical uses include detecting a disagreement between two redundant switches or a mismatch between a command and its feedback.

---

### Branch Types and Placement

| Branch Type | Description | Example Use |
| --- | --- | --- |
| **Input (condition) branch** | Parallel contacts on the left side of the rung | Multiple start sources |
| **Output branch** | Parallel outputs on the right side driven by one condition | One condition drives a pump and a beacon |
| **Nested branch** | A branch inside another branch | Complex mode logic |
| **Bridge (vertical) element** | A contact placed on a vertical link between two paths | Rarely supported; often must be redrawn |

#### Output Branches

```plaintext
|  Cycle_Start                                        Pump_On   |
|---[ ]----+---------------------------------------------( )---|
|          |                                                    |
|          |                                        Beacon_On   |
|          +---------------------------------------------( )---|
```

All outputs on an output branch receive the same rung-condition-in state. On many platforms, an output branch can also hold instructions, such as a timer, in one of the paths.

#### Bridge (Reverse-Flow) Circuits

In hard-wired relay logic, a contact on a vertical link allows current to flow in either direction through the bridge, which can create "sneak paths." Most PLC software either **forbids** such a bridge or **rejects** it during compilation, because ladder power flow is evaluated left to right. If a design seems to need a bridge, **redraw the logic as an equivalent Boolean expression** using only series and parallel groups, then enter it with conventional branches.

For the classic bridge network with contacts $A$, $B$ on the top, $C$, $D$ on the bottom, and a bridge $E$:

$$Y = A \cdot B + C \cdot D + A \cdot E \cdot D + C \cdot E \cdot B$$

Each term corresponds to one possible path through the network, and the expression can be entered as four parallel series paths.

---

### Practical Constraints on Branches

[These limits vary by vendor, series, and version. Consult the programming software's documentation.]

- **Maximum contacts per rung or per row:** many platforms limit horizontal width, so long series chains must be split.
- **Maximum branch nesting depth:** some platforms impose a fixed limit.
- **Maximum parallel branches:** some platforms limit the number of branches in a group.
- **Placement of instructions in branches:** timers, counters, and function blocks may be allowed only on the main path or at the right end.
- **Right-to-left flow:** typically not allowed.
- **Memory and scan effects:** very long rungs may take slightly longer to evaluate, although for typical programs the difference is small compared with other scan-time contributors.

When a rung exceeds these limits, split it using **intermediate bits**:

```plaintext
Rung 0:  Group 1 of conditions
|  C1   C2   C3   C4                                   Cond_Group_1 |
|---[ ]--[ ]--[ ]--[ ]-----------------------------------( )------|

Rung 1:  Group 2 of conditions
|  C5   C6   C7   C8                                   Cond_Group_2 |
|---[ ]--[ ]--[ ]--[ ]-----------------------------------( )------|

Rung 2:  Combine
|  Cond_Group_1   Cond_Group_2                         Action_Out  |
|---[ ]-------------[ ]---------------------------------( )------|
```

---

### Series and Parallel Logic in the Scan Cycle

| Concept | Behavior |
| --- | --- |
| Evaluation direction | Left to right within a rung, top to bottom across rungs |
| Branch evaluation | Result is the OR of all paths, so any passing path gives TRUE |
| Short-circuit behavior | Not guaranteed. Ladder logic does not define evaluation skipping, so do not rely on side effects within a contact path [behavior is platform dependent] |
| Intermediate bits | Written when their rung executes, visible to later rungs in the same scan |
| Input contacts | Read the input image captured at the start of the scan on most platforms |

**Rung-order effect**

```plaintext
Rung 0:  --[ Any_Fault ]---[/]------------------( Motor_Run )--     (reads previous scan's Any_Fault)
Rung 1:  --[ Fault_1 ]--+---------------------------( Any_Fault )--
         --[ Fault_2 ]--+
```

Here `Motor_Run` responds to a fault one scan late, because `Any_Fault` is written after it is read. Placing the fault-combining rung first removes the delay.

---

### Design Best Practices

- **Put the most restrictive permissives in series** on the main path, and put alternative initiators in parallel, so the structure mirrors the requirement.
- **Keep rungs short and readable.** Prefer intermediate named bits (`Ready_To_Run`, `Any_Fault`) over very wide or deeply nested rungs.
- **Limit nesting depth.** Deeply nested branches are hard to review, so consider rewriting with intermediate bits or Structured Text for dense Boolean logic.
- **Order contacts consistently**, for example, mode, permissives, process conditions, faults, and keep that order across similar rungs.
- **Use De Morgan's laws** to choose the form that reads best, and comment the intent.
- **Wire stops and safety-related sensors as NC field devices** so a broken wire de-energizes the process, and document the bit polarity in the tag description.
- **Avoid hidden inversions.** State in tag descriptions whether `1` means "OK" or "fault."
- **Do not duplicate coils** while combining branches. Merge parallel sources into one rung with a single standard coil.
- **Verify with a truth table** for any rung with more than three or four conditions, and test every combination that matters on a simulator or test bench.
- **Never rely on ordinary program logic alone for personnel safety.** Emergency stops and safety interlocks require certified, hard-wired safety devices or safety-rated controllers that comply with applicable standards.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output energizes when it should not | A parallel branch bypasses a series permissive (branch placed around too many or too few contacts) | Check which contacts lie inside the branch, and redraw so permissives are in series with the **whole** parallel block |
| Output never energizes | Contradictory contacts in series, such as NO and NC of the same bit | Review the rung against the Boolean expression and bit states |
| Rung works in one mode and fails in another | Auto and Manual paths both TRUE, or neither TRUE | Add mode mutual-exclusion logic and test all combinations |
| Motor will not stop with a stop button | Stop contact placed inside a parallel branch instead of in series with the whole run path | Place stops in series with the output, after the parallel start and seal-in block |
| Seal-in does not hold | Output contact placed in series instead of parallel with the start | Place the output's own NO contact in parallel with the start condition |
| Software rejects the rung | Bridge or right-to-left flow, or branch limits exceeded | Redraw using series and parallel groups, or split with intermediate bits |
| Output flickers between scans | Duplicate coils from separate parallel rungs | Merge into one rung with a single coil |
| Response is delayed by one scan | Intermediate bit written after it is read | Move the combining rung earlier |
| Behavior differs from the intended Boolean expression | Branch grouping misread, such as $A \cdot B + C$ instead of $A \cdot (B + C)$ | Rewrite the expression, then compare with the ladder structure |

**Online troubleshooting method**

1. Monitor the rung in RUN mode and observe which contacts and branches highlight as passing flow.
2. Starting at the left rail, trace the first element that blocks flow on every branch.
3. For a rung that is TRUE when it should be FALSE, find the **passing path** and identify which contact should have blocked it.
4. Read each referenced bit in the tag table and compare with the contact type (NO needs 1, NC needs 0).
5. Check for forced bits and for other instructions that write the same intermediate bits.
6. Write the intended Boolean expression and compare it with the highlighted structure.

---

### Practice Exercises

1. Write the Boolean expression and Structured Text for a rung with contacts $A$ and $B$ in series, in parallel with contact $C$, followed in series by NC contact $D$.
2. Draw a ladder rung implementing $Y = (A + B) \cdot (C + \overline{D})$ and complete its truth table.
3. Use De Morgan's laws to rewrite "run when none of $F_1$, $F_2$, $F_3$ is active" in two ladder forms.
4. A rung is $Y = A \cdot B + C$. A technician moves contact $C$ into series with $B$, producing $A \cdot (B \cdot C)$. State what changed and give an input combination where the two rungs disagree.
5. Design a start/stop circuit with three start sources, a normally closed Stop button, an overload contact, and a fault bit, with a seal-in.
6. Implement 2-out-of-3 voting for sensors $A$, $B$, and $C$, and state the number of TRUE rows in the truth table.
7. A rung contains 14 series contacts and the software allows only 10 per row. Describe how to split it without changing behavior.
8. Explain why the bridge circuit with contacts $A$, $B$, $C$, $D$, $E$ is rewritten as four parallel series paths when entered in most PLC software.

**Exercise answer outlines**

- Exercise 1: $Y = (A \cdot B + C) \cdot \overline{D}$, and in ST: `Y := ((A AND B) OR C) AND NOT D;`
- Exercise 3: Series form: $\overline{F_1} \cdot \overline{F_2} \cdot \overline{F_3}$ with NC contacts in series. Parallel form: NO contacts of $F_1$, $F_2$, $F_3$ in parallel driving an `Any_Fault` bit, followed by an NC contact of `Any_Fault`.
- Exercise 4: The new rung is TRUE only when all of $A$, $B$, and $C$ are TRUE. With $A=0$, $B=0$, $C=1$, the original gives $Y=1$ and the modified rung gives $Y=0$.
- Exercise 6: Four of the eight rows (those with two or three TRUE inputs) are TRUE.
- Exercise 7: Evaluate 7 contacts on one rung into an intermediate bit, 7 on another rung into a second bit, then AND the two bits on a third rung that drives the output.

---

**Conclusion**

Series connections express AND and parallel connections express OR, and together they form the complete Boolean toolkit of Ladder Diagram. Dependable rungs keep permissives in series with the whole parallel block, place alternative initiators and seal-in contacts in parallel, avoid bridges and unsupported nesting, and use intermediate bits when rungs grow wide. Awareness of rung order, branch limits, and bit polarity prevents the most common errors, and personnel-protection functions always belong in certified hard-wired or safety-rated hardware rather than in ordinary program logic.

**Related Topics**

- Normally open and normally closed contacts
- Output coils: standard, negated, set, and reset
- Seal-in and latching circuit design
- Boolean algebra and truth-table verification for PLC logic
- Interlocking and permissive design
- Intermediate (internal) bits and rung organization
- Structured Text for dense Boolean logic
- Edge detection and one-shot instructions
- Scan cycle, rung order, and update timing
- Redundancy, voting, and safety-rated logic