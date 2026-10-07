## Boolean Logic Implementation in Ladder Diagrams


### Overview

**Boolean logic** is the algebra of two-valued variables (TRUE and FALSE) combined with the operators AND, OR, and NOT. **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, is a direct graphical notation for Boolean expressions. A rung carries a Boolean **power flow** state from the left power rail through **contacts** (elements that test a BOOL variable) to **coils** (elements that write a BOOL variable). Series wiring expresses AND, parallel branches express OR, and normally closed contacts express NOT.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Rungs are typically evaluated top to bottom and, within a rung, left to right, once per scan of the owning task.

**Key Points**

- Every Boolean expression can be built from series contacts (AND), parallel branches (OR), and NC contacts (NOT).
- The drawing's geometry replaces parentheses: grouping is expressed by which contacts share a branch.
- Not every Boolean function maps neatly onto series/parallel geometry (for example, XOR needs duplicated contacts), so some functions are clearer in Structured Text or Function Block Diagram.
- Symbols, instruction names, branch limits, and coil placement rules vary by vendor. Behavior and syntax may vary by product and version.

### Mapping Boolean Operators to Ladder Elements

| Boolean Operation | Ladder Implementation | Expression |
| --- | --- | --- |
| Identity (buffer) | NO contact to coil | $Q = A$ |
| NOT | NC contact, or negated coil | $Q = \lnot A$ |
| AND | Contacts in series | $Q = A \land B$ |
| OR | Contacts in parallel branches | $Q = A \lor B$ |
| NAND | Series contacts driving a negated coil, or parallel NC contacts | $Q = \lnot(A \land B) = \lnot A \lor \lnot B$ |
| NOR | Parallel contacts driving a negated coil, or series NC contacts | $Q = \lnot(A \lor B) = \lnot A \land \lnot B$ |
| XOR | Two parallel paths, each with one NC contact | $Q = (A \land \lnot B) \lor (\lnot A \land B)$ |
| XNOR | Two parallel paths with matching polarity | $Q = (A \land B) \lor (\lnot A \land \lnot B)$ |

The output of a contact, with $Q_{in}$ as incoming power flow and $V$ as its variable, is:

$$Q_{out} = Q_{in} \land V \quad \text{(NO)} \qquad Q_{out} = Q_{in} \land \lnot V \quad \text{(NC)}$$

### Basic Gates in Ladder

**Buffer and NOT**

```plaintext
|---[ A ]------------------------------( Q_Buf )---|

|---[/ A ]-----------------------------( Q_Not )---|
```

```iecst
Q_Buf := A;
Q_Not := NOT A;
```

**AND**

```plaintext
|---[ A ]---[ B ]----------------------( Q_And )---|
```

```iecst
Q_And := A AND B;
```

**OR**

```plaintext
|---+---[ A ]---+---------------------( Q_Or )---|
|   |           |                                  |
|   +---[ B ]---+                                  |
```

```iecst
Q_Or := A OR B;
```

**NAND and NOR**

```plaintext
|---[ A ]---[ B ]----------------------(/ Q_Nand )---|

|---+---[ A ]---+---------------------(/ Q_Nor )---|
|   |           |                                    |
|   +---[ B ]---+                                    |
```

```iecst
Q_Nand := NOT (A AND B);
Q_Nor  := NOT (A OR B);
```

**XOR**

```plaintext
|---+---[ A ]---[/ B ]---+-------------( Q_Xor )---|
|   |                    |                           |
|   +---[/ A ]---[ B ]---+                           |
```

```iecst
Q_Xor := A XOR B;
```

**Truth Table for the Gates**

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| FALSE | FALSE | FALSE | FALSE | TRUE | TRUE | FALSE | TRUE |
| FALSE | TRUE | FALSE | TRUE | TRUE | FALSE | TRUE | FALSE |
| TRUE | FALSE | FALSE | TRUE | TRUE | FALSE | TRUE | FALSE |
| TRUE | TRUE | TRUE | TRUE | FALSE | FALSE | FALSE | TRUE |

### Boolean Algebra Laws Applied to Ladder

| Law | Statement | Ladder Consequence |
| --- | --- | --- |
| Commutative | $A \land B = B \land A$ and $A \lor B = B \lor A$ | Contact order in series, or branch order in parallel, does not change the result |
| Associative | $(A \land B) \land C = A \land (B \land C)$ | Series contacts can be regrouped freely |
| Distributive | $A \land (B \lor C) = (A \land B) \lor (A \land C)$ | A shared series contact can be factored out of branches |
| Distributive (dual) | $A \lor (B \land C) = (A \lor B) \land (A \lor C)$ | An alternative factoring, sometimes shorter |
| Identity | $A \land 1 = A$, $A \lor 0 = A$ | Always-true or always-false terms can be removed |
| Null | $A \land 0 = 0$, $A \lor 1 = 1$ | A constant term can collapse the rung |
| Idempotent | $A \land A = A$, $A \lor A = A$ | Duplicate contacts are redundant |
| Complement | $A \land \lnot A = 0$, $A \lor \lnot A = 1$ | A contact and its negation in series never passes, and in parallel always passes |
| Absorption | $A \lor (A \land B) = A$ | A branch containing A in series with B is redundant beside A |
| De Morgan | $\lnot(A \lor B) = \lnot A \land \lnot B$ | Parallel contacts feeding a negation equal series NC contacts |
| De Morgan | $\lnot(A \land B) = \lnot A \lor \lnot B$ | Series contacts feeding a negation equal parallel NC contacts |

**Example: Simplification by Factoring**

Before:

$$Out = (A \land B) \lor (A \land C)$$

After:

$$Out = A \land (B \lor C)$$

```plaintext
|---[ A ]---+---[ B ]---+---( Out )---|
|           |           |              |
|           +---[ C ]---+              |
```

**Example: Simplification by Absorption**

$$Out = A \lor (A \land B) = A$$

The rung reduces to a single contact, and the branch containing `B` can be deleted.

### Translating an Expression to Ladder

```mermaid
flowchart TD
    A[Write the Boolean expression] --> B[Simplify using Boolean algebra]
    B --> C[Identify OR terms: each becomes a parallel branch]
    C --> D[Within each term, place ANDed literals in series]
    D --> E[Use NC contacts for negated literals]
    E --> F[Add a coil for the result]
    F --> G[Verify against the truth table]
```

**Procedure**

1. Write the required behavior as a Boolean expression, or derive it from a truth table.
2. Simplify the expression to reduce contacts.
3. Express it as a **sum of products** (an OR of AND terms). Each product term becomes one parallel branch, and the literals within a term become series contacts.
4. Use an NC contact for each negated variable.
5. Verify every input combination by simulation or a truth table.

**Worked Example: Deriving Logic From a Truth Table**

Requirement: a pump runs when the tank is not full and either the auto request or the manual request is active, but never when a fault exists.

| Full | Auto | Manual | Fault | Pump |
| --- | --- | --- | --- | --- |
| FALSE | TRUE | FALSE | FALSE | TRUE |
| FALSE | FALSE | TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE | FALSE | TRUE |
| FALSE | FALSE | FALSE | FALSE | FALSE |
| TRUE | any | any | any | FALSE |
| any | any | any | TRUE | FALSE |

$$Pump = (Auto \lor Manual) \land \lnot Full \land \lnot Fault$$

```plaintext
|---+---[ Auto ]---+---[/ Full ]---[/ Fault ]---( Pump )---|
|   |              |                                        |
|   +---[ Manual ]-+                                        |
```

```iecst
Pump := (Auto OR Manual) AND NOT Full AND NOT Fault;
```

The blocking conditions `Full` and `Fault` are placed in series **after** the parallel group so that they interrupt every request path.

### Variable State Versus Device Wiring

Contact type follows the **state of the variable**, not the wiring of the field device. A stop button wired normally closed (NC) produces a TRUE input when unpressed, so the ladder uses an NO contact on that input to mean "not stopped." Naming variables for their TRUE meaning (`Stop_Ok`, `Guard_Closed`) keeps Boolean expressions readable.

| Field Device | Wiring | Variable at Rest | Contact to Test "Actuated" |
| --- | --- | --- | --- |
| Start pushbutton | NO | FALSE | NO |
| Stop pushbutton | NC | TRUE | NC |
| Overload relay | NC | TRUE (healthy) | NC |

Fail-safe practice is to wire stop and protective devices NC so that a broken wire is treated as a stop request.

### Combinational Versus Sequential Logic

| Type | Definition | Ladder Realization |
| --- | --- | --- |
| **Combinational** | Output depends only on the present inputs | Series/parallel contacts driving a standard coil |
| **Sequential** | Output depends on present inputs and stored state | Seal-in, set/reset coils, `SR`/`RS` blocks, timers, counters |

**Seal-In as Boolean Feedback**

A seal-in places the output's own contact in parallel with the start contact, creating a feedback term:

$$Motor = (Start \lor Motor) \land Stop\_Ok \land Overload\_Ok$$

```plaintext
|---+---[ Start ]------+---[ Stop_Ok ]---[ Overload_Ok ]---( Motor )---|
|   |                  |                                               |
|   +---[ Motor ]------+                                               |
```

The right-hand `Motor` is the value from the **previous** evaluation, which is what makes the circuit remember its state.

### Bistable (Memory) Elements

| Element | Equation | Dominance |
| --- | --- | --- |
| `SR` function block | $Q1 = SET1 \lor (\lnot RESET \land Q1_{prev})$ | Set dominant |
| `RS` function block | $Q1 = \lnot RESET1 \land (SET \lor Q1_{prev})$ | Reset dominant |

```iecst
Latch(SET := Start_Req, RESET1 := Stop_Req);   (* RS: reset dominant *)
Motor := Latch.Q1;
```

[Unverified: instance parameter names follow the standard in most tools but may differ in some.]

### Worked Example 1: Two-Out-of-Three Voting

```plaintext
|---+---[ S1 ]---[ S2 ]---+---------------( Trip )---|
|   |                     |                          |
|   +---[ S1 ]---[ S3 ]---+                          |
|   |                     |                          |
|   +---[ S2 ]---[ S3 ]---+                          |
```

$$Trip = (S1 \land S2) \lor (S1 \land S3) \lor (S2 \land S3)$$

| S1 | S2 | S3 | Trip |
| --- | --- | --- | --- |
| FALSE | FALSE | FALSE | FALSE |
| TRUE | FALSE | FALSE | FALSE |
| TRUE | TRUE | FALSE | TRUE |
| TRUE | FALSE | TRUE | TRUE |
| FALSE | TRUE | TRUE | TRUE |
| TRUE | TRUE | TRUE | TRUE |

This suits process or comfort functions. Safety-related voting should use certified safety hardware or a safety PLC rather than standard ladder logic. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Worked Example 2: Three-Way Light Control (Parity)

Two switches controlling one lamp from separate locations is an XOR. Three switches produce odd parity:

$$Lamp = A \oplus B \oplus C$$

Expand to a sum of products:

$$Lamp = (A \land \lnot B \land \lnot C) \lor (\lnot A \land B \land \lnot C) \lor (\lnot A \land \lnot B \land C) \lor (A \land B \land C)$$

```plaintext
|---+---[ A ]---[/ B ]---[/ C ]---+---( Lamp )---|
|   |                             |               |
|   +---[/ A ]---[ B ]---[/ C ]---+               |
|   |                             |               |
|   +---[/ A ]---[/ B ]---[ C ]---+               |
|   |                             |               |
|   +---[ A ]---[ B ]---[ C ]-----+               |
```

```iecst
Lamp := A XOR B XOR C;
```

The ladder form needs twelve contacts, while the ST form needs one line. The example shows where duplicated contacts make ladder verbose.

### Worked Example 3: Half Adder and Full Adder

A half adder produces a sum and a carry from two bits.

$$Sum = A \oplus B \qquad Carry = A \land B$$

```plaintext
|---+---[ A ]---[/ B ]---+---( Sum )---|
|   |                    |              |
|   +---[/ A ]---[ B ]---+              |

|---[ A ]---[ B ]-------------( Carry )---|
```

A full adder with carry-in $C_{in}$:

$$Sum = A \oplus B \oplus C_{in}$$



$$C_{out} = (A \land B) \lor (C_{in} \land (A \oplus B))$$

```iecst
Sum  := A XOR B XOR Cin;
Cout := (A AND B) OR (Cin AND (A XOR B));
```

Binary arithmetic on multi-bit values is normally done with arithmetic instructions (`ADD`, and so on) rather than built from Boolean rungs. The adders illustrate how Boolean logic composes.

### Worked Example 4: Multiplexer (Selector)

A 2-to-1 multiplexer selects between inputs based on a select signal $S$:

$$Y = (S \land B) \lor (\lnot S \land A)$$

```plaintext
|---+---[/ S ]---[ A ]---+---( Y )---|
|   |                    |            |
|   +---[ S ]----[ B ]---+            |
```

```iecst
Y := (S AND B) OR (NOT S AND A);
(* or, with the standard selection function *)
Y := SEL(G := S, IN0 := A, IN1 := B);
```

### Worked Example 5: Alarm Summary With Priority Blocking

```plaintext
|---+---[ Overtemp ]------+---[/ Alarm_Inhibit ]---( Common_Alarm )---|
|   |                     |                                           |
|   +---[ Overpressure ]--+                                           |
|   |                     |                                           |
|   +---[ Low_Level ]-----+                                           |
```

$$Common\_Alarm = (Overtemp \lor Overpressure \lor Low\_Level) \land \lnot Alarm\_Inhibit$$

### Equivalent Forms: Choosing a Representation

The same Boolean function can be drawn in several equivalent ladder forms. Prefer the one that is easiest to read and verify.

| Form | Description | When to Prefer |
| --- | --- | --- |
| Sum of products | OR of AND terms | Clear enumeration of the conditions that turn the output on |
| Product of sums | AND of OR terms | Clear enumeration of several independent "any of these" permissives |
| Factored | Shared contacts pulled out | Fewer contacts and a shorter rung |
| Intermediate variables | Terms stored in named BOOLs | Large expressions, reuse, and debugging |

**Product of Sums Example**

$$Out = (A \lor B) \land (C \lor D)$$

```plaintext
|---+---[ A ]---+---+---[ C ]---+---( Out )---|
|   |           |   |           |              |
|   +---[ B ]---+   +---[ D ]---+              |
```

Expanding it to a sum of products would require four branches, so the product-of-sums form is more compact.

### Structuring Large Boolean Logic

**Intermediate Variables**

```plaintext
|---+---[ Auto_Mode ]---[ Guard_Closed ]---( Auto_Permissive )---|

|---[ Manual_Mode ]---[ Jog_PB ]----------( Manual_Request )----|

|---+---[ Auto_Permissive ]---+---[/ Fault ]---( Run_Allowed )---|
|   |                         |                                  |
|   +---[ Manual_Request ]----+                                  |
```

```iecst
Auto_Permissive := Auto_Mode AND Guard_Closed;
Manual_Request  := Manual_Mode AND Jog_PB;
Run_Allowed     := (Auto_Permissive OR Manual_Request) AND NOT Fault;
```

Name each intermediate variable for the condition it represents, and place the rungs that write it **above** the rungs that read it. A rung that reads a variable written by a later rung sees the previous scan's value, which adds a one-scan delay.

**Using Functions and Function Blocks**

Recurring Boolean patterns (voting, debouncing, permissive chains) can be packaged as a **function** (a stateless POU) or a **function block** (a stateful POU with per-instance data), which are the standard's reusable Program Organization Units.

```iecst
FUNCTION Vote2oo3 : BOOL
VAR_INPUT
    S1, S2, S3 : BOOL;
END_VAR

Vote2oo3 := (S1 AND S2) OR (S1 AND S3) OR (S2 AND S3);
END_FUNCTION
```

### Boolean Logic and the Scan Cycle

```mermaid
flowchart TD
    S[Scan start] --> I[Copy inputs to input image]
    I --> R[Evaluate rungs top to bottom: each Boolean expression uses current variable values]
    R --> W[Coils write results to variables and output image]
    W --> O[Copy output image to physical outputs]
    O --> S
```

- A Boolean expression is evaluated with the variable values available **at the moment the rung is evaluated**. Inputs come from the input image latched at scan start.
- Purely combinational logic settles within one scan if rungs are ordered writer-before-reader. Reverse ordering adds one scan of delay per dependent rung.
- The logic has no concept of gate propagation delay or race conditions in the electronic sense. Its hazards come from scan ordering and from multiple writers of one variable.
- Physical inputs can show contact bounce, noise, and mid-scan changes. Use input filtering, debounce timers, or edge detection where needed.

[Unverified: some controllers provide immediate-I/O instructions or update I/O on separate schedules.]

### Testing Boolean Logic

| Technique | Description |
| --- | --- |
| Truth table verification | Enumerate every input combination for small functions ($2^n$ rows for $n$ inputs), and compare with the required behavior |
| Boundary and single-fault tests | Make each series condition the only blocker, and test each parallel path alone |
| Simultaneous-path tests | Confirm the result is unchanged when several parallel paths are TRUE at once |
| Simulation | Exercise the logic in a simulator before connecting to hardware |
| Online monitoring | Trace highlighted power flow, remembering that a highlighted NC contact means its variable is FALSE |
| Equivalence check | Compare the ladder with an ST expression, or verify with a Boolean algebra tool |

The number of test rows grows as:

$$N_{rows} = 2^{n}$$

so exhaustive testing is practical only for small $n$, and larger logic should be decomposed into independently tested pieces.

### Ladder Versus Other Languages for Boolean Logic

| Aspect | Ladder (LD) | Structured Text (ST) | Function Block Diagram (FBD) |
| --- | --- | --- | --- |
| Series/parallel expressions | Natural | Concise with `AND`, `OR`, `NOT` | Gate-style blocks |
| Complex expressions (XOR, parity, voting) | Verbose, duplicated contacts | Compact | Compact with `XOR` and other blocks |
| Live diagnostics | Highlighted power flow | Value display | Live signal values |
| Familiarity to electricians | High | Lower | Medium |

```iecst
Out := (A AND NOT B) OR (C AND D);
```

Instruction List expresses the same logic with `LD`, `AND`, `ANDN`, `OR`, and `ST`, but IL is deprecated in Edition 3 of IEC 61131-3.

### Best Practices

- Simplify Boolean expressions before drawing them, and verify the result against a truth table.
- Place blocking conditions (stops, overloads, guards, faults) in series **after** the parallel request group, so that they interrupt every path.
- Use NC contacts only where the negation is meaningful, and name variables for their TRUE meaning.
- Use intermediate BOOL variables for large expressions, and order rungs so that variables are written before they are read.
- Drive each output with a single standard coil in one location.
- Avoid bridge (cross-link) circuits and any drawing that implies backward power flow, since their evaluation is tool dependent.
- Move verbose functions (parity, voting, wide XORs) into ST or a function.
- Separate combinational logic from stateful elements, and use `SR`/`RS` blocks or seal-in circuits for memory.
- Keep rungs short enough to read on one screen, and add a comment stating the rung's intent.
- Do not implement safety functions in standard ladder logic. Use certified safety components.

### Common Pitfalls

- Confusing the wiring type of a field device (NO or NC) with the contact type used in the logic, which inverts the behavior.
- Placing a stop or overload contact in only one branch, so that other paths bypass it.
- Misapplying De Morgan's laws when converting NAND and NOR forms, especially by negating only some terms.
- Drawing a bridge circuit whose Boolean meaning differs between tools.
- Writing one variable from several rungs, so that the last write wins.
- Reading a variable above the rung that writes it, then seeing a one-scan lag.
- Overlooking the feedback term in a seal-in, and expecting purely combinational behavior.
- Expanding to sum of products without simplifying, producing many redundant contacts.
- Assuming that input signals never change mid-scan or never bounce.
- Testing only the "normal" combinations and missing edge cases where several inputs change together.
- Assuming symbols, branch depth limits, and coil placement rules are identical across vendors.

**Conclusion**

Ladder Diagram implements Boolean logic through three geometric ideas: series contacts for AND, parallel branches for OR, and normally closed contacts for NOT. Any combinational function can be expressed as a sum of products, simplified with the laws of Boolean algebra, and drawn as parallel branches of series contacts, while memory arises from feedback through seal-in circuits or bistable blocks. Sound implementations simplify before drawing, place blocking conditions in series after request paths, choose contact types from variable state rather than device wiring, respect scan ordering, verify against truth tables, and hand verbose functions to Structured Text or reusable function blocks.

**Related Topics**

- Series and parallel logic branches
- Normally open and normally closed contacts
- Output coils, latches, and unlatches
- Rung ordering and scan sequence effects
- Boolean algebra and Karnaugh map simplification
- Seal-in circuits and start/stop design patterns
- Interlocks and permissive design
- Converting ladder logic to Structured Text and Function Block Diagram
- Debouncing and input conditioning
- Safety-rated logic and certified safety PLCs