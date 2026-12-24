## Series and Parallel Logic Branches


### Overview

In **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, every rung carries a Boolean **power flow** state from the left power rail toward the coils on the right. Contacts placed one after another in a line form a **series** connection, and contacts placed on separate paths that rejoin form a **parallel branch**. These two wiring patterns are the graphical expression of Boolean AND and OR, and nearly all discrete ladder logic is built by combining them.

A **contact** is the ladder element that tests a BOOL variable and passes or blocks power flow. A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Rungs are typically evaluated top to bottom and, within a rung, left to right, once per scan.

**Key Points**

- Series contacts implement AND: every contact must pass for power to reach the next element.
- Parallel branches implement OR: any single path that passes is enough.
- Combining the two produces arbitrary AND/OR/NOT expressions, with grouping expressed by the drawing rather than by parentheses.
- Branch depth limits, vertical connection rules, and coil placement vary by vendor. Behavior and syntax may vary by product and version.

### Series Logic (AND)

Contacts connected end to end along one horizontal line pass power flow only if **all** of them pass.

```plaintext
|---[ A ]---[ B ]---[ C ]---------------( Out )---|
```

$$Out = A \land B \land C$$

```iecst
Out := A AND B AND C;
```

**Truth Table (Two Series Contacts)**

| A | B | Out |
| --- | --- | --- |
| FALSE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| TRUE | FALSE | FALSE |
| TRUE | TRUE | TRUE |

**Typical Uses**

| Use | Description |
| --- | --- |
| Permissives | All conditions must be satisfied before an output may run |
| Interlock chains | Guards, overloads, and stop devices in series with a start path |
| Qualifying a command | A request AND the system is in the correct mode |

**Example: Permissive Chain**

```plaintext
|---[ Auto_Mode ]---[ Guard_Closed ]---[ No_Fault ]---[ Start_Req ]---( Conveyor_Run )---|
```

$$Conveyor\_Run = Auto\_Mode \land Guard\_Closed \land No\_Fault \land Start\_Req$$

### Parallel Logic (OR)

Contacts placed on separate horizontal paths that split from a common left node and rejoin at a common right node pass power flow if **any** path passes.

```plaintext
|---+---[ A ]---+------------------------( Out )---|
|   |           |                                   |
|   +---[ B ]---+                                   |
|   |           |                                   |
|   +---[ C ]---+                                   |
```

$$Out = A \lor B \lor C$$

```iecst
Out := A OR B OR C;
```

**Truth Table (Two Parallel Contacts)**

| A | B | Out |
| --- | --- | --- |
| FALSE | FALSE | FALSE |
| FALSE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| TRUE | TRUE | TRUE |

**Typical Uses**

| Use | Description |
| --- | --- |
| Multiple start locations | Local, remote, and HMI start requests can each initiate the same action |
| Any-of alarms | Any one of several fault conditions raises a common alarm |
| Seal-in | The output's own contact in parallel with the start contact holds the rung on |

**Example: Any-Fault Summary**

```plaintext
|---+---[ Motor_Ovl ]-----+---------------( Common_Fault )---|
|   |                     |                                  |
|   +---[ Pump_Trip ]-----+                                  |
|   |                     |                                  |
|   +---[ Low_Pressure ]--+                                  |
```

$$Common\_Fault = Motor\_Ovl \lor Pump\_Trip \lor Low\_Pressure$$

Here the variables are TRUE when the fault exists. If the underlying devices are wired normally closed, the variables are TRUE when healthy, and NC contacts are needed to detect the fault. The contact type follows the **variable state**, not the device wiring.

### Combining Series and Parallel

Grouping is expressed by the geometry of the drawing. A parallel branch drawn between two series positions behaves like a parenthesized OR term inside an AND expression.

```plaintext
|---+---[ A ]---+---[ C ]---------------( Out )---|
|   |           |                                   |
|   +---[ B ]---+                                   |
```

$$Out = (A \lor B) \land C$$

Placing series contacts inside branches produces an OR of AND terms (sum of products):

```plaintext
|---+---[ A ]---[ B ]---+---------------( Out )---|
|   |                   |                          |
|   +---[ C ]---[ D ]---+                          |
```

$$Out = (A \land B) \lor (C \land D)$$

```iecst
Out := (A AND B) OR (C AND D);
```

**Mapping Between Drawing and Expression**

| Drawing | Boolean Expression |
| --- | --- |
| A in series with B | $A \land B$ |
| A in parallel with B | $A \lor B$ |
| (A parallel B) in series with C | $(A \lor B) \land C$ |
| (A series B) in parallel with (C series D) | $(A \land B) \lor (C \land D)$ |
| A in series with (B parallel C) | $A \land (B \lor C)$ |

### Using NC Contacts in Branches

Normally closed (NC) contacts pass power flow when their variable is FALSE, so they contribute a negated term.

```plaintext
|---+---[ A ]---+---[/ Inhibit ]---------( Out )---|
|   |           |                                   |
|   +---[ B ]---+                                   |
```

$$Out = (A \lor B) \land \lnot Inhibit$$

```iecst
Out := (A OR B) AND NOT Inhibit;
```

### Worked Example 1: Multi-Station Start With Common Stop (Seal-In)

Three start stations in parallel, a seal-in branch, and stop and overload conditions in series.

```iecst
VAR
    Start_Local   AT %IX0.0 : BOOL;   (* wired NO: TRUE when pressed *)
    Start_Remote  AT %IX0.1 : BOOL;   (* wired NO: TRUE when pressed *)
    Start_HMI     : BOOL;             (* set by the HMI *)
    Stop_Ok       AT %IX0.2 : BOOL;   (* wired NC: TRUE when unpressed *)
    Overload_Ok   AT %IX0.3 : BOOL;   (* wired NC: TRUE when healthy *)
    Motor_Run     AT %QX0.0 : BOOL;
END_VAR
```

```plaintext
|---+---[ Start_Local ]---+---[ Stop_Ok ]---[ Overload_Ok ]---( Motor_Run )---|
|   |                     |                                                    |
|   +---[ Start_Remote ]--+                                                    |
|   |                     |                                                    |
|   +---[ Start_HMI ]-----+                                                    |
|   |                     |                                                    |
|   +---[ Motor_Run ]-----+                                                    |
```

$$Motor\_Run = (Start\_Local \lor Start\_Remote \lor Start\_HMI \lor Motor\_Run) \land Stop\_Ok \land Overload\_Ok$$

```iecst
Motor_Run := (Start_Local OR Start_Remote OR Start_HMI OR Motor_Run)
             AND Stop_Ok AND Overload_Ok;
```

Because `Stop_Ok` and `Overload_Ok` are in series **after** the parallel group, they interrupt every start path and the seal-in at once, which makes the rung stop-dominant.

**Output (scan-by-scan)**

| Scan | Start_Remote | Stop_Ok | Overload_Ok | Motor_Run | Explanation |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | TRUE | FALSE | Idle |
| 2 | TRUE | TRUE | TRUE | TRUE | Remote start |
| 3 | FALSE | TRUE | TRUE | TRUE | Held by seal-in |
| 4 | FALSE | FALSE | TRUE | FALSE | Stop breaks all paths |
| 5 | FALSE | TRUE | TRUE | FALSE | Stays off until a new start |

### Worked Example 2: Two-Out-of-Three Voting

A two-out-of-three vote is an OR of AND pairs:

```plaintext
|---+---[ S1 ]---[ S2 ]---+---------------( Trip )---|
|   |                     |                          |
|   +---[ S1 ]---[ S3 ]---+                          |
|   |                     |                          |
|   +---[ S2 ]---[ S3 ]---+                          |
```

$$Trip = (S1 \land S2) \lor (S1 \land S3) \lor (S2 \land S3)$$

```iecst
Trip := (S1 AND S2) OR (S1 AND S3) OR (S2 AND S3);
```

**Output**

| S1 | S2 | S3 | Trip |
| --- | --- | --- | --- |
| FALSE | FALSE | FALSE | FALSE |
| TRUE | FALSE | FALSE | FALSE |
| TRUE | TRUE | FALSE | TRUE |
| TRUE | FALSE | TRUE | TRUE |
| TRUE | TRUE | TRUE | TRUE |

This logic is fine for process or comfort functions. Safety-related voting should use certified safety hardware or a safety PLC rather than standard ladder logic. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Worked Example 3: Exclusive-OR From Series and Parallel

XOR has no single contact, but it is a parallel of two series paths with one contact negated in each:

```plaintext
|---+---[ A ]---[/ B ]---+---------------( Out )---|
|   |                    |                          |
|   +---[/ A ]---[ B ]---+                          |
```

$$Out = (A \land \lnot B) \lor (\lnot A \land B)$$

```iecst
Out := A XOR B;
```

### Parallel Coils Versus Parallel Contacts

The word "parallel" applies to outputs too. Multiple coils on the right of a shared condition each receive the same power flow.

```plaintext
|---[ Enable ]---[ Ready ]---+---( Lamp_1 )------|
|                            |                    |
|                            +---( Lamp_2 )------|
```

| Pattern | Meaning |
| --- | --- |
| Parallel contacts | Logical OR of conditions |
| Parallel coils | One condition fanned out to several outputs |

Some tools restrict coils to one per rung or to the rightmost position. Check the target tool.

### Evaluation Model of a Branch

```mermaid
flowchart LR
    L[Left rail: TRUE] --> J1[Branch split]
    J1 --> P1[Path 1: A and B in series]
    J1 --> P2[Path 2: C and D in series]
    P1 --> J2[Branch join: OR of path results]
    P2 --> J2
    J2 --> K[Coil receives power flow]
```

- Each path is evaluated as an AND of its contacts, and the join takes the OR of the path results.
- The result is purely a Boolean function of the variable values read during the scan. Order among parallel paths does not change the outcome.
- Contacts reading variables written by earlier rungs see new values in the same scan. Contacts reading variables written by later rungs see the previous scan's values.
- Physical inputs are typically read from the **input image** latched at scan start. [Unverified: some controllers offer immediate-input instructions or different I/O update schedules.]

### Branch Structure Rules

| Topic | Guidance |
| --- | --- |
| Nested branches | A branch inside another branch is allowed by most tools, and maximum depth varies |
| Vertical connections | Joins horizontal lines so flow can move between them, and support varies by tool |
| Backward or "sneak" paths | Power flow moving backward through a vertical link creates ambiguous logic that the standard and most tools restrict, so avoid drawing it |
| Branch end alignment | Branches must rejoin at a common node, and some editors need them to end at the same column |
| Function and function block boxes | May be placed inside branches, and `EN`/`ENO` connections follow power flow |

**Avoid: Bridge Circuits**

A bridge (Wheatstone-style) arrangement, where a contact sits on a cross-link between two parallel paths, has no clean series/parallel decomposition, and power could be interpreted as flowing in more than one direction:

```plaintext
|---+---[ A ]---+---[ B ]---+---( Out )---|
|   |           |           |             |
|   +---[ C ]---+---[ D ]---+             |
```

Where a cross-link contact is present, most tools either reject it or evaluate it in a vendor-specific way. Rewrite it as an explicit expression, for example $(A \land B) \lor (C \land D) \lor (A \land E \land D) \lor (C \land E \land B)$, or as an ST assignment.

### Converting Between Ladder and Boolean Algebra

| Law | Statement | Ladder Consequence |
| --- | --- | --- |
| Commutative | $A \land B = B \land A$ | Series contact order does not change the result |
| Distributive | $A \land (B \lor C) = (A \land B) \lor (A \land C)$ | A shared series contact can be factored out of branches |
| Absorption | $A \lor (A \land B) = A$ | A contact in series inside a branch that already has A in parallel is redundant |
| De Morgan | $\lnot(A \lor B) = \lnot A \land \lnot B$ | Parallel contacts feeding a negation equal series NC contacts |
| De Morgan | $\lnot(A \land B) = \lnot A \lor \lnot B$ | Series contacts feeding a negation equal parallel NC contacts |

**Example: Factoring to Simplify**

Before:

$$Out = (A \land B) \lor (A \land C)$$

After factoring $A$ out of both paths:

$$Out = A \land (B \lor C)$$

```plaintext
|---[ A ]---+---[ B ]---+---( Out )---|
|           |           |              |
|           +---[ C ]---+              |
```

The simplified form uses fewer contacts and reads more clearly, while producing the same result.

### Design Guidance

| Situation | Recommended Structure |
| --- | --- |
| Several ways to request the same action | Parallel contacts, then series qualifiers for permissives |
| Conditions that must all hold | Series contacts |
| Stop, overload, and guard conditions | Series **after** the start and seal-in group, so they interrupt every path |
| Many alternatives with many conditions each | Intermediate BOOL variables per term, combined in a final rung |
| Complex expressions with many nested terms | Split across rungs, or write the expression in Structured Text |

**Intermediate Variables**

Breaking a large expression into named terms improves readability and debugging:

```plaintext
|---[ Auto_Mode ]---[ Guard_Closed ]---( Auto_Permissive )---|

|---[ Manual_Mode ]---[ Jog_PB ]---( Manual_Request )---|

|---+---[ Auto_Permissive ]---+---( Run_Allowed )---|
|   |                         |                       |
|   +---[ Manual_Request ]----+                       |
```

Name intermediate variables for the condition they represent, and place the rungs that write them **before** the rungs that read them, so that the values are current within the same scan.

### Worked Example 4: Tank Fill Permissives With Manual Override

```iecst
VAR
    Auto_Mode, Level_Low, Inlet_Avail, No_Fault : BOOL;
    Manual_Fill_PB, Level_Not_High               : BOOL;
    Fill_Valve                                   : BOOL;
END_VAR
```

```plaintext
|---+---[ Auto_Mode ]---[ Level_Low ]---[ Inlet_Avail ]---+---[ No_Fault ]---[ Level_Not_High ]---( Fill_Valve )---|
|   |                                                     |                                                        |
|   +---[ Manual_Fill_PB ]--------------------------------+                                                        |
```

$$Fill\_Valve = \big((Auto\_Mode \land Level\_Low \land Inlet\_Avail) \lor Manual\_Fill\_PB\big) \land No\_Fault \land Level\_Not\_High$$

```iecst
Fill_Valve := ((Auto_Mode AND Level_Low AND Inlet_Avail) OR Manual_Fill_PB)
              AND No_Fault AND Level_Not_High;
```

The manual pushbutton bypasses the automatic conditions (parallel), but the fault and high-level conditions remain in series and still block the valve in both modes.

### Testing and Troubleshooting

- During online monitoring, most tools highlight the contacts and links that pass power flow. Trace the highlighted path from the left rail to see which branch is carrying the rung.
- For an NC contact, highlighted means the variable is FALSE.
- Test each parallel path independently, then test each series condition by making it the single blocker.
- Verify the case where several parallel paths are TRUE at once, since the result should not change.
- Check that seal-in and stop paths behave correctly at the moment a stop is pressed while a start input is still held.

### Best Practices

- Keep each rung to one logical purpose, and add a comment describing the intent.
- Put common series conditions after a parallel group when they must block every path, and before it when they only qualify a shared path.
- Factor shared contacts out of branches to reduce duplication.
- Limit nesting depth so a rung can be read at a glance, and use intermediate variables when logic grows.
- Avoid bridge circuits and backward power flow.
- Name variables for their TRUE meaning so that NO contacts read naturally.
- Write each output with a single standard coil, and see the coil behavior rules before adding latches.
- Move complex boolean expressions or repeated patterns into a function block or a Structured Text POU.

### Common Pitfalls

- Placing a stop or overload contact inside one branch rather than in series after the group, so other paths bypass it.
- Placing a permissive in series with only one of several start paths by mistake.
- Drawing a bridge or cross-link circuit whose evaluation is tool dependent.
- Confusing the contact type with the device wiring, producing inverted branches.
- Forgetting that a parallel seal-in contact keeps the rung true until a series condition breaks it.
- Expecting the order of parallel branches to affect the result.
- Relying on a variable written by a later rung within the same scan.
- Very deep nesting that makes the rung unreadable and hard to verify.
- Assuming branch depth, vertical link, and coil placement rules are identical across vendors.
- Using standard ladder branches for safety functions that require certified safety hardware.

**Conclusion**

Series connections express AND and parallel branches express OR, and together they form the complete vocabulary for discrete Boolean logic in Ladder Diagram. Reading a rung means translating its geometry into an expression, and writing one well means placing blocking conditions in series where they must interrupt every path, using parallel branches for alternative requests, and keeping structure shallow with intermediate variables. Applying Boolean algebra to factor and simplify branches, avoiding bridge circuits, and testing each path independently give ladder logic that is compact, correct, and easy to troubleshoot.

**Related Topics**

- Normally open and normally closed contacts
- Output coils, latches, and unlatches
- Seal-in circuits and start/stop design patterns
- Boolean algebra and logic simplification for PLC programs
- Interlocks and permissive design
- Comparison and math instructions in ladder
- EN/ENO handling inside ladder branches
- Scan cycle, I/O image, and rung execution order
- Converting ladder logic to Structured Text
- Safety-rated logic and certified safety PLCs