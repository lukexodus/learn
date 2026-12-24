## Boolean Logic and Truth Tables


### Overview

**Boolean logic** is the mathematical system of two-valued variables and logical operations that underlies every Programmable Logic Controller (PLC) program. A Boolean variable has exactly one of two states: **TRUE (1)** or **FALSE (0)**. In a PLC, these states map directly to physical and internal conditions: an input contact is closed or open, an output coil is energized or de-energized, a memory bit is set or cleared.

A **truth table** is an exhaustive listing of every possible combination of input states for a logic expression, together with the resulting output. Truth tables are the primary tool for specifying, analyzing, and verifying logic before it is implemented in Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), or Instruction List (IL) under IEC 61131-3.

**Key Points**

- Boolean values are binary: 1 (TRUE, ON, energized) and 0 (FALSE, OFF, de-energized).
- Every PLC logic instruction can be described by a truth table.
- A logic expression with $n$ inputs has $2^n$ rows in its truth table.
- Boolean algebra provides rules to simplify logic, reducing program size and scan-time cost.
- The `BOOL` data type in IEC 61131-3 stores a single Boolean value (physical storage width varies by platform).

---

### Boolean Values in a PLC

| Concept | State 0 | State 1 |
| --- | --- | --- |
| Logic value | FALSE | TRUE |
| Discrete input (normally open sensor) | Not actuated | Actuated |
| Discrete output | De-energized | Energized |
| Memory bit / flag | Cleared | Set |
| Voltage (typical 24 V DC sinking/sourcing I/O) | ~0 V (or inactive level) | ~24 V (or active level) |

The mapping between voltage level and logic state depends on wiring (sinking vs. sourcing) and module type. The logic state seen by the program is what matters for Boolean analysis.

---

### The Fundamental Operations

#### NOT (Inversion)

NOT reverses the input. Output is TRUE when the input is FALSE.

**Notation:** $\overline{A}$, $\neg A$, $A'$, `NOT A`

| A | NOT A |
| --- | --- |
| 0 | 1 |
| 1 | 0 |

**Ladder equivalent:** Normally Closed (NC) contact (examine-if-open).

```pascal
bOut := NOT bA;
```

#### AND (Conjunction)

AND is TRUE only when **all** inputs are TRUE.

**Notation:** $A \cdot B$, $A \land B$, $AB$, `A AND B` (the `&` symbol is also used in IEC 61131-3)

| A | B | A AND B |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Ladder equivalent:** Contacts in **series**.

```pascal
bOut := bA AND bB;
```

#### OR (Disjunction)

OR is TRUE when **at least one** input is TRUE.

**Notation:** $A + B$, $A \lor B$, `A OR B`

| A | B | A OR B |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Ladder equivalent:** Contacts in **parallel**.

```pascal
bOut := bA OR bB;
```

#### XOR (Exclusive OR)

XOR is TRUE when the inputs **differ** (an odd number of inputs are TRUE).

**Notation:** $A \oplus B$, `A XOR B`

| A | B | A XOR B |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Expansion:**

$$A \oplus B = A\overline{B} + \overline{A}B$$

```pascal
bOut := bA XOR bB;
```

#### NAND (NOT-AND)

NAND is the complement of AND. It is FALSE only when all inputs are TRUE.

| A | B | A NAND B |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

$$\text{NAND}(A,B) = \overline{A \cdot B}$$

```pascal
bOut := NOT (bA AND bB);
```

#### NOR (NOT-OR)

NOR is the complement of OR. It is TRUE only when all inputs are FALSE.

| A | B | A NOR B |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

$$\text{NOR}(A,B) = \overline{A + B}$$

```pascal
bOut := NOT (bA OR bB);
```

#### XNOR (Exclusive NOR / Equivalence)

XNOR is TRUE when the inputs are **equal**.

| A | B | A XNOR B |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

$$A \odot B = \overline{A \oplus B} = AB + \overline{A}\,\overline{B}$$

```pascal
bOut := NOT (bA XOR bB);
```

#### Summary of Two-Input Operations

| A | B | AND | OR | XOR | NAND | NOR | XNOR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

---

### Logic Gate Symbols vs. Ladder Logic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" font-family="sans-serif" font-size="13">
<text x="330" y="22" text-anchor="middle" font-weight="bold">AND and OR as Ladder Rungs (svg_diagram)</text>

<text x="20" y="60" font-weight="bold">AND (series)</text>

<line x1="20" y1="90" x2="60" y2="90" stroke="#333" stroke-width="2" />

<line x1="60" y1="75" x2="60" y2="105" stroke="#333" stroke-width="2" />

<line x1="80" y1="75" x2="80" y2="105" stroke="#333" stroke-width="2" />

<text x="70" y="68" text-anchor="middle">A</text>

<line x1="80" y1="90" x2="150" y2="90" stroke="#333" stroke-width="2" />

<line x1="150" y1="75" x2="150" y2="105" stroke="#333" stroke-width="2" />

<line x1="170" y1="75" x2="170" y2="105" stroke="#333" stroke-width="2" />

<text x="160" y="68" text-anchor="middle">B</text>

<line x1="170" y1="90" x2="240" y2="90" stroke="#333" stroke-width="2" />

<circle cx="260" cy="90" r="14" fill="none" stroke="#333" stroke-width="2" />

<text x="260" y="70" text-anchor="middle">Q</text>

<line x1="274" y1="90" x2="320" y2="90" stroke="#333" stroke-width="2" />

<text x="170" y="130" text-anchor="middle">Q = A AND B</text>

<text x="20" y="180" font-weight="bold">OR (parallel)</text>

<line x1="20" y1="215" x2="60" y2="215" stroke="#333" stroke-width="2" />

<line x1="60" y1="215" x2="60" y2="255" stroke="#333" stroke-width="2" />

<line x1="60" y1="215" x2="100" y2="215" stroke="#333" stroke-width="2" />

<line x1="100" y1="200" x2="100" y2="230" stroke="#333" stroke-width="2" />

<line x1="120" y1="200" x2="120" y2="230" stroke="#333" stroke-width="2" />

<text x="110" y="193" text-anchor="middle">A</text>

<line x1="120" y1="215" x2="180" y2="215" stroke="#333" stroke-width="2" />

<line x1="60" y1="255" x2="100" y2="255" stroke="#333" stroke-width="2" />

<line x1="100" y1="240" x2="100" y2="270" stroke="#333" stroke-width="2" />

<line x1="120" y1="240" x2="120" y2="270" stroke="#333" stroke-width="2" />

<text x="110" y="285" text-anchor="middle">B</text>

<line x1="120" y1="255" x2="180" y2="255" stroke="#333" stroke-width="2" />

<line x1="180" y1="215" x2="180" y2="255" stroke="#333" stroke-width="2" />

<line x1="180" y1="235" x2="240" y2="235" stroke="#333" stroke-width="2" />

<circle cx="260" cy="235" r="14" fill="none" stroke="#333" stroke-width="2" />

<text x="260" y="215" text-anchor="middle">Q</text>

<line x1="274" y1="235" x2="320" y2="235" stroke="#333" stroke-width="2" />

<text x="170" y="290" text-anchor="middle" font-size="12" />

<text x="420" y="240">Q = A OR B</text>

</svg>

**Mapping table:**

| Boolean operation | Ladder Diagram | FBD block | Structured Text |
| --- | --- | --- | --- |
| NOT A | NC contact | Negated input/`NOT` block | `NOT A` |
| A AND B | Series contacts | `AND` block | `A AND B` |
| A OR B | Parallel contacts | `OR` block | `A OR B` |
| A XOR B | Two-branch NO/NC combination | `XOR` block | `A XOR B` |
| Latch | Set/Reset coils (`S`/`R`) | `SR`/`RS` blocks | `SR`/`RS` function blocks |

---

### Constructing Truth Tables

**Procedure:**

1. Count the input variables $n$; the table will have $2^n$ rows.
2. List all input combinations in ascending binary order (000, 001, 010, ...).
3. Evaluate the expression (or intermediate terms) for each row.
4. Record the output column.

**Row-count reference:**

| Inputs ($n$) | Rows ($2^n$) |
| --- | --- |
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 16 |
| 5 | 32 |
| 6 | 64 |

#### Worked Example 1: Three-Input Expression

**Expression:** $Q = A \cdot B + \overline{C}$

**Step 1:** Three inputs, so 8 rows.

**Step 2:** Compute the intermediate term $A \cdot B$ and $\overline{C}$, then OR them.

| A | B | C | A·B | NOT C | Q |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 1 | 1 |
| 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 1 |
| 1 | 0 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 1 | 0 | 1 |

**Output:** $Q$ is TRUE in rows 0, 2, 4, 6, and 7.

**Structured Text:**

```pascal
bQ := (bA AND bB) OR (NOT bC);
```

#### Worked Example 2: Motor Start Permissive

**Requirement:** A conveyor motor may run when the Start command is active, the Emergency Stop circuit is healthy, and the Overload relay is not tripped, **or** when Manual Override is active with the E-Stop healthy.

**Define variables:**

- $S$ = Start command (1 = active)
- $E$ = E-Stop healthy (1 = healthy)
- $O$ = Overload tripped (1 = tripped)
- $M$ = Manual override (1 = active)

**Expression:**

$$Run = E \cdot \left( S \cdot \overline{O} + M \right)$$

**Truth table (16 rows):**

| S | E | O | M | S·NOT O | (S·NOT O)+M | Run |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 | 0 | 1 | 1 |
| 1 | 0 | 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 | 1 | 1 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 1 | 1 |

**Structured Text:**

```pascal
bRun := bEStopOK AND ((bStart AND NOT bOverload) OR bManual);
```

**Design note:** The E-Stop appears as a series permissive on the whole expression, so no combination with the E-Stop unhealthy can energize the output. This reflects a standard safety-conscious design pattern; actual safety functions must be implemented per applicable standards using appropriately rated safety hardware and logic (for example, safety PLCs and safety-rated I/O), not standard PLC logic alone.

---

### Boolean Algebra Laws

Boolean algebra provides identities used to simplify expressions.

| Law | AND form | OR form |
| --- | --- | --- |
| Identity | $A \cdot 1 = A$ | $A + 0 = A$ |
| Null (Domination) | $A \cdot 0 = 0$ | $A + 1 = 1$ |
| Idempotent | $A \cdot A = A$ | $A + A = A$ |
| Complement | $A \cdot \overline{A} = 0$ | $A + \overline{A} = 1$ |
| Involution | $\overline{\overline{A}} = A$ |  |
| Commutative | $AB = BA$ | $A + B = B + A$ |
| Associative | $(AB)C = A(BC)$ | $(A+B)+C = A+(B+C)$ |
| Distributive | $A(B + C) = AB + AC$ | $A + BC = (A+B)(A+C)$ |
| Absorption | $A(A + B) = A$ | $A + AB = A$ |
| Consensus | $(A+B)(\overline{A}+C)(B+C) = (A+B)(\overline{A}+C)$ | $AB + \overline{A}C + BC = AB + \overline{A}C$ |

#### De Morgan's Theorems

De Morgan's theorems allow conversion between AND and OR forms by complementing.

$$\overline{A \cdot B} = \overline{A} + \overline{B}$$



$$\overline{A + B} = \overline{A} \cdot \overline{B}$$

**Verification by truth table:**

| A | B | NOT(A·B) | NOT A + NOT B |
| --- | --- | --- | --- |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 |

The last two columns are identical for all rows, confirming the equivalence.

**PLC application:** Two ladder circuits producing the same truth table are functionally equivalent. De Morgan's theorems are used to convert a rung that requires "any sensor FALSE" into a compact series-of-NC form, or vice versa.

---

### Simplifying Logic Expressions

#### Algebraic Simplification Example

**Simplify:** $Q = AB + A\overline{B} + \overline{A}B$

**Step 1:** Group the first two terms.

$$Q = A(B + \overline{B}) + \overline{A}B$$

**Step 2:** Apply the complement law $B + \overline{B} = 1$.

$$Q = A \cdot 1 + \overline{A}B = A + \overline{A}B$$

**Step 3:** Apply the distributive law $A + \overline{A}B = (A + \overline{A})(A + B) = A + B$.

**Result:**

$$Q = A + B$$

This reduces three product terms to a single parallel pair of contacts.

#### Karnaugh Map (K-Map) Simplification

A **Karnaugh map** arranges a truth table in a grid where adjacent cells differ by exactly one variable (Gray code ordering). Grouping adjacent 1-cells in rectangles of size 1, 2, 4, 8 (powers of two) yields the minimal sum-of-products expression.

**Example:** Simplify $Q(A,B,C)$ with minterms $m(1, 3, 5, 7)$ (rows where $Q = 1$).

Truth table:

| A | B | C | Q |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

K-map (rows = A, columns = BC in Gray order 00, 01, 11, 10):

| A \ BC | 00 | 01 | 11 | 10 |
| --- | --- | --- | --- | --- |
| 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 |

The four 1-cells form one rectangle covering columns `01` and `11` in both rows. The variables $A$ and $B$ change within the group, so they are eliminated; only $C = 1$ remains.

**Result:**

$$Q = C$$

**Key Points**

- K-maps are practical up to about four to five variables; beyond that, tabular methods (Quine–McCluskey) or software tools are preferable.
- "Don't care" conditions (input combinations that can never occur) may be treated as 0 or 1 to enlarge groups.

---

### Canonical Forms

Any Boolean function can be written in a standard form derived directly from its truth table.

#### Sum of Products (SOP) / Minterm Form

Take each row where $Q = 1$, write the AND of all variables (complemented if the variable is 0 in that row), and OR the terms.

**Example:** From Worked Example 1, $Q = 1$ in rows 000, 010, 100, 110, 111.

$$Q = \overline{A}\,\overline{B}\,\overline{C} + \overline{A}B\overline{C} + A\overline{B}\,\overline{C} + AB\overline{C} + ABC$$

Simplifying yields the original $Q = AB + \overline{C}$.

#### Product of Sums (POS) / Maxterm Form

Take each row where $Q = 0$, write the OR of all variables (complemented if the variable is 1 in that row), and AND the terms.

**Example:** From Worked Example 1, $Q = 0$ in rows 001, 011, 101.

$$Q = (A + B + \overline{C})(A + \overline{B} + \overline{C})(\overline{A} + B + \overline{C})$$



---

### Universal Gates

**NAND** and **NOR** are called **universal** because any Boolean function can be built using only one of them.

**Using only NAND:**

| Function | NAND-only form |
| --- | --- |
| NOT A | $\overline{A \cdot A}$ |
| A AND B | $\overline{\overline{A \cdot B}\cdot\overline{A \cdot B}}$ |
| A OR B | $\overline{\overline{A}\cdot\overline{B}}$ |

This property is more relevant to digital hardware design than PLC programming, but it explains why NAND/NOR blocks appear in FBD libraries and why logic is sometimes expressed in inverted forms.

---

### Boolean Logic Beyond Simple Gates in PLCs

#### Latching (Seal-In) Logic

A **latch** introduces memory, so the output depends on both current inputs and its own previous state. A truth table for a latch therefore includes the **previous output** as an input.

**Set-dominant latch:** $Q_{n+1} = S + \overline{R} \cdot Q_n$

| S | R | $Q_n$ | $Q_{n+1}$ | Behavior |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | Hold |
| 0 | 0 | 1 | 1 | Hold |
| 0 | 1 | 0 | 0 | Reset |
| 0 | 1 | 1 | 0 | Reset |
| 1 | 0 | 0 | 1 | Set |
| 1 | 0 | 1 | 1 | Set |
| 1 | 1 | 0 | 1 | Set wins |
| 1 | 1 | 1 | 1 | Set wins |

For a **reset-dominant** latch, the equation becomes $Q_{n+1} = \overline{R} \cdot (S + Q_n)$, and when both $S$ and $R$ are 1 the output is 0.

**Structured Text (seal-in rung form):**

```pascal
bMotor := (bStart OR bMotor) AND NOT bStop;
```

**Ladder representation:** A Start contact in parallel with the motor's own auxiliary contact, in series with an NC Stop contact, driving the motor coil.

**Key Points**

- A circuit with feedback is **sequential logic**, not purely combinational. Its behavior depends on history.
- Because the PLC evaluates rungs in scan order, the feedback uses the value from the previous evaluation, which behaves as a one-scan delay on the memory term.

#### Edge Detection

Truth tables for edge detection include the current and previous input states.

| Current (A) | Previous (A_prev) | Rising edge | Falling edge |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |

$$\text{Rising} = A \cdot \overline{A_{prev}}, \qquad \text{Falling} = \overline{A} \cdot A_{prev}$$

```pascal
bRising  := bA AND NOT bAPrev;
bFalling := NOT bA AND bAPrev;
bAPrev   := bA;   // Update after use
```

IEC 61131-3 provides standard function blocks `R_TRIG` and `F_TRIG` for this purpose.

---

### Bitwise vs. Logical Operations

Boolean operations on a single `BOOL` differ from **bitwise** operations on multi-bit words (`BYTE`, `WORD`, `DWORD`). In IEC 61131-3, the same operators (`AND`, `OR`, `XOR`, `NOT`) apply to both, operating bit by bit on word types.

**Example:** `16#F0F0 AND 16#0FF0`



```
  1111 0000 1111 0000   (16#F0F0)
  0000 1111 1111 0000   (16#0FF0)
  -------------------
  0000 0000 1111 0000   (16#00F0)
```

**Common uses:**

| Operation | Purpose | Example |
| --- | --- | --- |
| AND with mask | Isolate bits | `wStatus AND 16#0004` tests bit 2 |
| OR with mask | Set bits | `wCtrl OR 16#0001` sets bit 0 |
| AND with inverted mask | Clear bits | `wCtrl AND NOT 16#0001` clears bit 0 |
| XOR with mask | Toggle bits | `wCtrl XOR 16#0008` toggles bit 3 |

```pascal
VAR
    wStatus : WORD := 16#0014;
    bBit2   : BOOL;
END_VAR

bBit2   := (wStatus AND 16#0004) <> 0;   // TRUE (bit 2 is set)
wStatus := wStatus OR  16#0001;          // Set bit 0
wStatus := wStatus AND NOT 16#0010;      // Clear bit 4
```

---

### Evaluation Order and Short-Circuiting

IEC 61131-3 defines operator precedence for Structured Text, from highest to lowest (relevant to Boolean expressions):

| Priority | Operator |
| --- | --- |
| Highest | Parentheses `( )` |
|  | Function call |
|  | `NOT` (negation) |
|  | `*`, `/`, `MOD` |
|  | `+`, `-` |
|  | Comparison `<`, `>`, `<=`, `>=` |
|  | Equality `=`, `<>` |
|  | `AND` (`&`) |
|  | `XOR` |
| Lowest | `OR` |

Use parentheses generously to make intent explicit, since precedence errors are a common source of logic bugs.

**Short-circuit evaluation** (skipping the second operand when the first already determines the result) is **not guaranteed** by the IEC 61131-3 standard. Some compilers implement it and some do not [Inference: behavior depends on the compiler and settings]. Avoid writing expressions where the second operand has side effects or can fault if the first operand is not evaluated first (for example, a division guarded by a zero check in the same expression).

**Unsafe pattern:**

```pascal
// May evaluate the division even when bDivisorNonZero is FALSE
bOut := bDivisorNonZero AND ((rA / rB) > 1.0);
```

**Safer pattern:**

```pascal
IF bDivisorNonZero THEN
    bOut := (rA / rB) > 1.0;
ELSE
    bOut := FALSE;
END_IF;
```

---

### Verifying Logic with Truth Tables

Truth tables are an effective way to confirm that two implementations are equivalent.

**Equivalence check:** Two expressions are equivalent if and only if their truth tables have identical output columns for all input combinations.

**Example:** Verify $\overline{A}\,\overline{B} + AB = \overline{A \oplus B}$.

| A | B | NOT A · NOT B | A·B | Left side (OR) | A XOR B | NOT (A XOR B) |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 1 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 | 0 | 1 |

The "Left side" and "NOT (A XOR B)" columns match in all rows, so the expressions are equivalent (this is the XNOR function).

**Testing practice:**

- For up to about four inputs, test every row during commissioning or simulation.
- For larger logic, test boundary cases, all single-input changes, and all safety-critical combinations.
- Document the truth table alongside the code as a specification.

---

### Process Flow for Designing Logic from a Truth Table

```mermaid
flowchart TD
    A[Define inputs and outputs] --> B[Enumerate all input combinations]
    B --> C[Fill output column from requirements]
    C --> D[Derive SOP or POS expression]
    D --> E[Simplify using algebra or K-map]
    E --> F[Implement in LD / FBD / ST]
    F --> G[Simulate and verify against truth table]
    G --> H{All rows match?}
    H -- No --> D
    H -- Yes --> I[Commission and document]
```

---

### Common Mistakes

1. **Confusing NO and NC contact behavior.** An NC contact passes power when its input bit is 0, so it implements NOT of the bit.
2. **Precedence errors.** `A OR B AND C` evaluates as `A OR (B AND C)`. Add parentheses.
3. **Mixing bitwise and logical intent.** Applying `AND` to whole words when a single bit test was intended.
4. **Ignoring sequential behavior.** Treating a latch or seal-in as if it were a pure combinational function.
5. **Race and scan-order effects.** Reading a bit that is modified later in the same scan produces a one-scan-old value.
6. **Multiple coils writing the same output.** Assigning the same output in several rungs makes only the last evaluation effective (platform behavior may vary, and many programming tools warn against this).
7. **Untested "impossible" input combinations.** Sensors fail; specify safe behavior for every row, including those thought unreachable.
8. **Assuming XOR is "either input, not both" for more than two inputs.** For three or more inputs, XOR is TRUE when an **odd** number of inputs are TRUE.

---

### Practical Exercise

**Problem:** A tank filling system has a high-level switch $H$ (1 = level high), a low-level switch $L$ (1 = level above low), and a Manual Fill button $F$. The fill valve $V$ should open when the tank is below low level, or when Manual Fill is pressed, but never when the high-level switch is active.

**Step 1 — Define the logic.**

The valve opens if (below low OR manual) AND NOT high. Below low means $\overline{L}$.

$$V = \left(\overline{L} + F\right) \cdot \overline{H}$$

**Step 2 — Truth table.**

| H | L | F | NOT L | NOT L + F | V |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 0 | 1 | 0 |

**Step 3 — Implementation.**

```pascal
bFillValve := (NOT bLowLevelOK OR bManualFill) AND NOT bHighLevel;
```

**Step 4 — Observation.** Rows with $H = 1, L = 0$ are physically inconsistent (a tank cannot be at high level and below low level), so those two rows are "don't care" conditions in normal operation. The design nonetheless defines a safe result (valve closed) for them, which is appropriate if a level sensor fails.

**Output:** The valve is open only when the tank is not at high level and either the level is below the low mark or the manual button is pressed.

---

**Conclusion**

Boolean logic and truth tables provide the foundation for all discrete PLC programming. Mastery of the basic operations (NOT, AND, OR, XOR, NAND, NOR, XNOR), the algebraic laws and De Morgan's theorems, canonical forms, and simplification techniques enables programmers to specify behavior exhaustively, minimize logic, and verify implementations across every input combination. Extending the concepts to sequential elements (latches and edge detection) and to bitwise word operations connects pure Boolean theory to real controller programs. Exact instruction names, evaluation behavior, and supported data types vary by PLC platform and programming environment, so consult the vendor documentation for the target controller.

**Related Topics**

- Binary, octal, and hexadecimal number systems
- Signed integer representation and two's complement
- Binary-Coded Decimal (BCD) representation
- Ladder Diagram programming fundamentals (contacts and coils)
- Function Block Diagram (FBD) logic blocks
- IEC 61131-3 Structured Text operators and precedence
- Latching, interlocking, and seal-in circuits
- Timers, counters, and edge-detection function blocks (`TON`, `CTU`, `R_TRIG`, `F_TRIG`)
- Karnaugh maps and Quine–McCluskey minimization
- Combinational vs. sequential logic
- Safety logic and fail-safe design principles