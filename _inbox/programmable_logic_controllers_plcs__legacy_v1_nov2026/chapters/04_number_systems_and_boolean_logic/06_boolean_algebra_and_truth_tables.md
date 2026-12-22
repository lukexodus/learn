## Boolean Algebra and Truth Tables


Boolean algebra is the mathematical system for variables that take only two values, written as 0 and 1 (false and true, off and on, de-energized and energized). It is the formal basis of every PLC program: each contact, coil, discrete input, discrete output, and BOOL tag is a Boolean variable, and each rung or logic expression is a Boolean function. A truth table lists every combination of input values and the resulting output, and it serves as both a specification tool and a verification tool for control logic.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Boolean variable | A variable that holds one of two values, 0 or 1 |
| Boolean function | A rule mapping a set of Boolean inputs to a Boolean output |
| Operator | A logical operation such as AND, OR, NOT |
| Literal | A variable or its complement (for example $A$ or $\overline{A}$) |
| Product term (minterm-style term) | Literals combined with AND |
| Sum term (maxterm-style term) | Literals combined with OR |
| Truth table | A table of all input combinations and the output for each |
| Canonical form | A standardized expression derived directly from a truth table |
| Don't-care (X) | An input combination whose output is unspecified or never occurs |

**Notation used in this reference:**

| Operation | Algebraic | Structured Text (IEC 61131-3) | Ladder Logic |
| --- | --- | --- | --- |
| AND | $A \cdot B$ or $AB$ | `A AND B` | Contacts in series |
| OR | $A + B$ | `A OR B` | Contacts in parallel |
| NOT | $\overline{A}$ or $A'$ | `NOT A` | Normally closed (NC) contact |
| XOR | $A \oplus B$ | `A XOR B` | Two parallel branches with NO and NC contacts crossed |
| NAND | $\overline{A \cdot B}$ | `NOT (A AND B)` | NC contacts in parallel |
| NOR | $\overline{A + B}$ | `NOT (A OR B)` | NC contacts in series |
| XNOR | $\overline{A \oplus B}$ | `NOT (A XOR B)` | Equivalence logic |

### Basic Logic Operations and Truth Tables

#### NOT (Inversion)

$$Y = \overline{A}$$

| A | Y |
| --- | --- |
| 0 | 1 |
| 1 | 0 |

#### AND

$$Y = A \cdot B$$

The output is 1 only when all inputs are 1.

| A | B | Y |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

#### OR

$$Y = A + B$$

The output is 1 when at least one input is 1.

| A | B | Y |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

#### XOR (Exclusive OR)

$$Y = A \oplus B = A\overline{B} + \overline{A}B$$

The output is 1 when the inputs differ.

| A | B | Y |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

#### NAND, NOR, and XNOR

| A | B | NAND | NOR | XNOR |
| --- | --- | --- | --- | --- |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 1 |

NAND and NOR are called universal gates because any Boolean function can be built from either one alone. In PLC programming this matters less than in hardware design, but the equivalences are useful when converting between contact arrangements.

### Boolean Laws and Identities

| Law | AND form | OR form |
| --- | --- | --- |
| Identity | $A \cdot 1 = A$ | $A + 0 = A$ |
| Null (domination) | $A \cdot 0 = 0$ | $A + 1 = 1$ |
| Idempotent | $A \cdot A = A$ | $A + A = A$ |
| Complement | $A \cdot \overline{A} = 0$ | $A + \overline{A} = 1$ |
| Involution | $\overline{\overline{A}} = A$ |  |
| Commutative | $AB = BA$ | $A + B = B + A$ |
| Associative | $(AB)C = A(BC)$ | $(A + B) + C = A + (B + C)$ |
| Distributive | $A(B + C) = AB + AC$ | $A + BC = (A + B)(A + C)$ |
| Absorption | $A(A + B) = A$ | $A + AB = A$ |
| Consensus | $(A + B)(\overline{A} + C)(B + C) = (A + B)(\overline{A} + C)$ | $AB + \overline{A}C + BC = AB + \overline{A}C$ |
| Redundancy (simplification) | $A(\overline{A} + B) = AB$ | $A + \overline{A}B = A + B$ |

#### De Morgan's Theorems

$$\overline{A \cdot B} = \overline{A} + \overline{B}$$



$$\overline{A + B} = \overline{A} \cdot \overline{B}$$

Practical rule: to complement an expression, complement each literal, swap AND with OR, and swap OR with AND. De Morgan's theorems are the main tool for converting between series and parallel contact arrangements and for rewriting "none of these conditions" as "all of these are false."

**Example:** A conveyor may run only when neither the E-stop is pressed nor the overload tripped. With `EStop` = 1 when pressed and `Overload` = 1 when tripped:

$$Run\_OK = \overline{EStop + Overload} = \overline{EStop} \cdot \overline{Overload}$$

Both forms are equivalent, so the logic can be written either as an NOR of the two fault signals or as two NC contacts in series.

### Proving Equivalence with Truth Tables

Two expressions are equivalent if their truth tables are identical for every input combination.

**Example:** Verify the redundancy identity $A + \overline{A}B = A + B$.

| A | B | $\overline{A}B$ | $A + \overline{A}B$ | $A + B$ |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 |

**Output:** The columns for $A + \overline{A}B$ and $A + B$ match on all four rows, so the identity holds. This saves one contact and one inversion when applied to a rung.

### Building a Truth Table from a Specification

A truth table for $n$ inputs has $2^n$ rows, and the number of distinct Boolean functions of $n$ inputs is $2^{2^n}$.

| Inputs (n) | Rows ($2^n$) | Distinct functions ($2^{2^n}$) |
| --- | --- | --- |
| 1 | 2 | 4 |
| 2 | 4 | 16 |
| 3 | 8 | 256 |
| 4 | 16 | 65,536 |
| 5 | 32 | about 4.29 billion |

**Procedure:**

1. List all inputs and outputs, with a clear statement of what 1 means for each.
2. Write the input combinations in ascending binary order.
3. Fill in the output for each row from the requirements.
4. Mark impossible or irrelevant combinations as don't-care.
5. Derive an expression (canonical form, then simplify).
6. Implement and test against every row.

**Example: Tank pump control.**

Inputs: `LL` (low-level switch, 1 = liquid present at low level), `HL` (high-level switch, 1 = liquid present at high level), `Auto` (1 = automatic mode selected). The pump should run in automatic mode only when the tank is not full. Level switches are physically ordered, so `HL = 1` with `LL = 0` cannot occur and is a don't-care. (Hysteresis between low and high is a sequential behavior handled separately with a latch; this table covers the combinational enable only.)

| Auto | HL | LL | Pump enable |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | X |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | X |
| 1 | 1 | 1 | 0 |

Setting the don't-cares to 0 gives:

$$Pump = Auto \cdot \overline{HL}$$

The simplified expression ignores `LL` entirely, which is valid under the stated assumption that the pump may run whenever the tank is below the high level in automatic mode.

### Canonical Forms

#### Sum of Products (SOP) and Minterms

A minterm is a product term containing every variable exactly once, which is 1 for exactly one input row. The canonical SOP is the OR of the minterms for all rows where the output is 1.

**Example:** A three-input function with output 1 on rows 1, 2, 4, and 7 (decimal row index, with A as the most significant bit).

| Row | A | B | C | Y |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 2 | 0 | 1 | 0 | 1 |
| 3 | 0 | 1 | 1 | 0 |
| 4 | 1 | 0 | 0 | 1 |
| 5 | 1 | 0 | 1 | 0 |
| 6 | 1 | 1 | 0 | 0 |
| 7 | 1 | 1 | 1 | 1 |

$$Y = \sum m(1, 2, 4, 7) = \overline{A}\,\overline{B}C + \overline{A}B\overline{C} + A\overline{B}\overline{C} + ABC$$

This function is the three-input odd-parity (XOR) function: $Y = A \oplus B \oplus C$.

#### Product of Sums (POS) and Maxterms

A maxterm is a sum term containing every variable exactly once, which is 0 for exactly one input row. The canonical POS is the AND of the maxterms for all rows where the output is 0. For the same function:

$$Y = \prod M(0, 3, 5, 6) = (A + B + C)(A + \overline{B} + \overline{C})(\overline{A} + B + \overline{C})(\overline{A} + \overline{B} + C)$$

Each maxterm complements the literals whose bit is 1 in the row index.

### Simplification Methods

#### Algebraic Simplification

**Example:** Simplify $Y = AB + A\overline{B} + \overline{A}B$.

$$Y = A(B + \overline{B}) + \overline{A}B = A + \overline{A}B = A + B$$

The last step uses the redundancy identity. The three-term expression reduces to a single OR.

#### Karnaugh Maps (K-Maps)

A Karnaugh map arranges the truth table in a grid in which adjacent cells differ by exactly one variable (Gray-code ordering). Grouping adjacent 1s in rectangles of size 1, 2, 4, 8, ... eliminates the variables that change within a group.

**Rules:**

1. Groups must be rectangles whose size is a power of two.
2. Make groups as large as possible.
3. Cover every 1 using the fewest groups.
4. Edges wrap around (the left column is adjacent to the right column, and the top row is adjacent to the bottom row).
5. Don't-care cells may be included in a group if they enlarge it, and left out otherwise.

**Example:** Three-variable map for $Y = \sum m(1, 3, 5, 6, 7)$.

|  | $BC=00$ | $BC=01$ | $BC=11$ | $BC=10$ |
| --- | --- | --- | --- | --- |
| $A=0$ | 0 | 1 | 1 | 0 |
| $A=1$ | 0 | 1 | 1 | 1 |

- The four cells in columns $BC=01$ and $BC=11$ form one group of four, in which only $C$ is constant at 1, giving the term $C$.
- The cell for $m_6$ ($A=1$, $BC=10$) groups with the cell for $m_7$ ($A=1$, $BC=11$), giving the term $AB$.

$$Y = C + AB$$

**Output:** The five-minterm function reduces to a two-term expression, which needs one OR branch with one contact in one path and two series contacts in the other.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 250" width="520" height="250" role="img">
<title>Karnaugh Map Grouping for Y = C + AB (svg_diagram)</title>
<rect width="520" height="250" fill="#ffffff" />
<text x="260" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">K-Map Groups for Y = C + AB (svg_diagram)</text>
<g font-family="monospace" font-size="13" fill="#111111" text-anchor="middle">
<text x="110" y="62">00</text>
<text x="190" y="62">01</text>
<text x="270" y="62">11</text>
<text x="350" y="62">10</text>
<text x="230" y="46">BC</text>
<text x="50" y="108">A=0</text>
<text x="50" y="168">A=1</text>
</g>
<rect x="70" y="72" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="150" y="72" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="230" y="72" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="310" y="72" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="70" y="132" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="150" y="132" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="230" y="132" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="310" y="132" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<g font-family="monospace" font-size="20" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="110" y="110">0</text>
<text x="190" y="110">1</text>
<text x="270" y="110">1</text>
<text x="350" y="110">0</text>
<text x="110" y="170">0</text>
<text x="190" y="170">1</text>
<text x="270" y="170">1</text>
<text x="350" y="170">1</text>
</g>
<rect x="154" y="76" width="152" height="112" rx="14" fill="none" stroke="#0066cc" stroke-width="3" />
<rect x="234" y="138" width="152" height="48" rx="14" fill="none" stroke="#cc6600" stroke-width="3" stroke-dasharray="8 4" />
<g font-family="monospace" font-size="12" fill="#111111">
<text x="70" y="214">Blue group (4 cells, solid): C = 1 throughout, giving term C</text>
<text x="70" y="232">Orange group (2 cells, dashed): A = 1, B = 1, giving term AB</text>
</g>
</svg>

Karnaugh maps are practical up to about four variables. Larger problems are normally handled by decomposing the logic into smaller functions or by using software tools.

#### Quine-McCluskey (Tabular Method)

For five or more variables, the Quine-McCluskey method systematically combines minterms that differ by one bit to find all prime implicants, then selects a minimal cover. It is the algorithm underlying most automated logic minimizers. [Inference] For typical PLC rungs, which rarely exceed six or seven conditions in a single expression, hand simplification or decomposition into named intermediate BOOL tags is usually more maintainable than full minimization.

### Hazards and Practical Limits of Simplification

A minimal expression is not always the best PLC implementation.

- **Readability:** A longer expression using named intermediate tags (for example `Guard_Closed`, `Motor_Ready`) is easier to commission and troubleshoot than a minimal but opaque expression.
- **Safety functions:** Safety logic (emergency stops, light curtains, guard interlocks) should follow the required safety standard and use certified safety hardware or safety-rated PLC functions, not hand-optimized Boolean reductions. Redundancy that looks removable algebraically may be deliberate.
- **Fail-safe input wiring:** Safety-related and stop inputs are usually wired normally closed so that a broken wire reads as 0 (fault). The Boolean logic must treat 1 as healthy, and simplification must preserve that meaning.
- **Race and glitch effects:** In hardware logic, simplifying can introduce momentary glitches. In a PLC, the program is evaluated sequentially each scan, so these hazards do not appear in the same way, but evaluation order within a scan can still change results when outputs feed back to inputs of the same logic. Behavior may vary by PLC platform and scan implementation.

### Boolean Algebra in PLC Programming

#### Translating Between Ladder, Structured Text, and Algebra

**Example:** Motor run permissive with start/stop and overload.

Algebraic form for the start-stop seal-in circuit with `Start` (NO pushbutton), `Stop` (NC pushbutton wired as 1 = healthy), `OL` (overload contact wired as 1 = healthy), and `Motor` (output coil used as seal-in contact):

$$Motor = (Start + Motor) \cdot Stop \cdot OL$$

Structured Text:

```iecst
Motor := (Start OR Motor) AND Stop AND OL;
```

Ladder logic representation (raw text sketch):

```plaintext
|   Start      Stop       OL       Motor   |
+---] [-----+---]/[------]/[-------( )------+
|           |                              |
|   Motor   |
+---] [-----+
```

In the diagram above, the Stop and OL contacts are drawn as normally closed symbols only if the physical devices are wired normally open. When the field devices are wired normally closed (the usual practice for stop and overload), a healthy device sends 1 to the input, and the programmed contact is a normally open (examine-if-closed) symbol. The Boolean algebra is identical either way, but the symbol must match the wiring.

Important: this expression references `Motor` on both sides, so it is a sequential (stateful) function, not purely combinational. The truth table of a seal-in circuit includes the previous output as an additional input.

| Start | Stop | OL | Motor (previous) | Motor (new) |
| --- | --- | --- | --- | --- |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |
| X | 0 | X | X | 0 |
| X | X | 0 | X | 0 |

#### Combinational vs Sequential Logic

| Property | Combinational | Sequential |
| --- | --- | --- |
| Output depends on | Current inputs only | Current inputs and stored state |
| Examples | Interlocks, permissives, alarm combinations | Latches, seal-in circuits, counters, timers, state machines |
| Truth table | Inputs to output | Must include previous state as an input |
| PLC elements | AND, OR, NOT networks | Set/Reset coils, SR/RS function blocks, `TON`, `CTU` |

**Set-Reset latch behavior.** Standard IEC 61131-3 function blocks differ in which input dominates:

| Block | Set (S) | Reset (R) | Result when both are 1 |
| --- | --- | --- | --- |
| `SR` | `S1` | `R` | Set dominates (output = 1) |
| `RS` | `S` | `R1` | Reset dominates (output = 0) |

Reset-dominant latches are generally preferred for stop functions so that a stop command cannot be overridden by a start command.

#### Scan-Cycle Considerations

A PLC typically executes: read inputs, execute the program, write outputs. Within a scan, Boolean expressions are evaluated in program order. Consequences:

- An output coil written later in the scan is used with its updated value by logic that follows it, and with the previous scan's value by logic that precedes it. [Inference] This is the general behavior of sequentially executed programs, but the details (including whether outputs are copied to the image table immediately) vary by platform.
- A signal that changes mid-program is not the same as a signal that changes at the input scan. Most platforms freeze the input image for the duration of the program scan.
- Rising and falling edge detection uses a stored previous value: $R\_TRIG = A \cdot \overline{A_{prev}}$ and $F\_TRIG = \overline{A} \cdot A_{prev}$.

### Worked Examples

#### Example 1: Two-Hand Control

Requirement: a press cycle starts only when both operator pushbuttons (PB1 and PB2) are pressed, and the guard is closed.

Truth table (Guard = 1 means closed):

| PB1 | PB2 | Guard | Cycle enable |
| --- | --- | --- | --- |
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

$$Enable = PB1 \cdot PB2 \cdot Guard$$

Structured Text:

```iecst
CycleEnable := PB1 AND PB2 AND Guard;
```

Real two-hand control for presses must also enforce simultaneity timing and anti-tie-down (both buttons must be released between cycles) and is a safety function that requires certified safety components and compliance with the applicable machine safety standards. This example shows only the Boolean core.

#### Example 2: Alarm Annunciation with Priority

Inputs: `HighTemp`, `HighPress`, `LowFlow`. Requirement: a horn sounds if any alarm is active and the alarm has not been acknowledged; a critical shutdown occurs if `HighTemp` and `HighPress` are both active.

$$Horn = (HighTemp + HighPress + LowFlow) \cdot \overline{Ack}$$



$$Shutdown = HighTemp \cdot HighPress$$

```iecst
Horn     := (HighTemp OR HighPress OR LowFlow) AND NOT Ack;
Shutdown := HighTemp AND HighPress;
```

#### Example 3: Selector Switch Decoding

A three-position selector provides two inputs: `Pos_A` and `Pos_B`, with the middle position meaning neither is active. Both active simultaneously is invalid and indicates a wiring or switch fault.

| Pos_A | Pos_B | Mode | Fault |
| --- | --- | --- | --- |
| 0 | 0 | Middle (Off) | 0 |
| 0 | 1 | Manual | 0 |
| 1 | 0 | Auto | 0 |
| 1 | 1 | Invalid | 1 |

$$Manual = \overline{Pos\_A} \cdot Pos\_B,\quad Auto = Pos\_A \cdot \overline{Pos\_B},\quad Fault = Pos\_A \cdot Pos\_B$$

```iecst
ModeManual := NOT PosA AND PosB;
ModeAuto   := PosA AND NOT PosB;
SelFault   := PosA AND PosB;
```

Checking for impossible input combinations and treating them as faults is a robust design habit, since the don't-care shortcut assumes the field wiring is correct.

#### Example 4: Equivalence of Two Rung Arrangements

The rung `(A AND B) OR (A AND C)` and `A AND (B OR C)` are equivalent by the distributive law. The second form uses one fewer contact for `A`.

| A | B | C | $AB + AC$ | $A(B + C)$ |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 1 |

### Bitwise Operations on Words

PLC languages also apply Boolean operations bit by bit across multi-bit data (BYTE, WORD, DWORD). These are used for masking, flag testing, and packing status bits.

| Operation | Structured Text | Typical use |
| --- | --- | --- |
| Bitwise AND | `Word AND 16#00FF` | Mask (keep) selected bits |
| Bitwise OR | `Word OR 16#0001` | Set selected bits |
| Bitwise XOR | `Word XOR 16#FFFF` | Toggle or invert selected bits |
| Bitwise NOT | `NOT Word` | Invert all bits |
| Shift left | `SHL(Word, 2)` | Move bits toward the most significant end |
| Shift right | `SHR(Word, 2)` | Move bits toward the least significant end |

**Example:** Extract bits 4 to 7 of a status word.

```iecst
VAR
    Status : WORD := 16#00B5;     // 0000 0000 1011 0101
    Nibble : WORD;
END_VAR

Nibble := SHR(Status AND 16#00F0, 4);   // (0x00B5 AND 0x00F0) = 0x00B0, shifted right by 4 = 0x000B
```

**Output:** `Nibble` equals `16#000B` (decimal 11).

Test a single bit (bit 2) of a word:

```iecst
Flag := (Status AND 16#0004) <> 0;
```

Bit-access syntax such as `Status.2` is also supported on many platforms, but support and exact notation vary by vendor.

### Logic Design Workflow

```mermaid
flowchart TD
    A["Write requirements in plain language"] --> B["Define inputs, outputs, and meaning of 1 and 0"]
    B --> C["Build truth table with 2^n rows"]
    C --> D["Mark impossible rows as don't-care or fault"]
    D --> E["Derive SOP or POS expression"]
    E --> F["Simplify (algebra or K-map)"]
    F --> G["Implement in ladder or Structured Text"]
    G --> H["Test every row of the truth table"]
    H -->|"Mismatch"| C
    H -->|"All rows pass"| I["Document tags and logic"]
```

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Logic works for most cases but fails in one combination | Truth table was incomplete or the corner case was assumed away | Test all $2^n$ combinations, or document the don't-cares |
| Stop or overload ignored or reversed | NC field wiring confused with NC programmed contact | Confirm whether the input reads 1 when healthy |
| Output chatters or behaves unexpectedly | Feedback from an output into its own logic without proper latching | Draw the sequential truth table with the previous state |
| Simplified logic behaves differently from the original | Algebra error or a misapplied law | Compare truth tables of the original and simplified forms |
| `NOT A AND B` evaluates unexpectedly | Operator precedence misunderstood | Add parentheses; in IEC 61131-3 `NOT` binds tighter than `AND`, which binds tighter than `XOR`, which binds tighter than `OR` |
| Bitwise operation applied where a Boolean was intended | Mixing BOOL and WORD types | Check data types; some platforms reject or implicitly convert |
| De Morgan rewrite is wrong | Only some literals were inverted, or AND and OR were not swapped | Invert every literal and swap every operator |

Operator precedence in IEC 61131-3 from highest to lowest is: parentheses, function calls, exponentiation, negation and complement (`-`, `NOT`), multiplication/division, addition/subtraction, comparison, equality, `AND` (or `&`), `XOR`, `OR`. Parentheses are recommended in all non-trivial expressions regardless.

### Best Practices

- Define explicitly what 1 and 0 mean for each signal, including how field devices are wired.
- Write the truth table before the code for any function with more than two or three inputs.
- Give intermediate results meaningful tag names rather than building very long expressions.
- Use parentheses to make evaluation order explicit.
- Do not rely on don't-care assumptions for safety-relevant logic; handle invalid combinations as faults.
- Keep safety functions in certified safety hardware or safety-rated logic, following the applicable standards.
- Test the program against the truth table, ideally by forcing or simulating every input combination, and record the results.
- Prefer reset-dominant latching for stop functions.

**Key Points**

- Boolean algebra works on two-valued variables, and every PLC contact, coil, and BOOL tag follows its rules.
- A truth table for $n$ inputs has $2^n$ rows and fully specifies a combinational function.
- AND maps to series contacts, OR maps to parallel contacts, and NOT maps to a normally closed (inverted) contact.
- De Morgan's theorems convert between AND-of-inverted and OR-of-inverted forms: $\overline{AB} = \overline{A} + \overline{B}$ and $\overline{A+B} = \overline{A}\,\overline{B}$.
- Canonical SOP uses minterms from the rows where the output is 1, and canonical POS uses maxterms from the rows where the output is 0.
- Simplification (algebra, Karnaugh maps, Quine-McCluskey) reduces contacts and expressions, but readability and safety requirements can outweigh minimality.
- Seal-in circuits and latches are sequential, so their truth tables must include the previous output as an input.
- Verify any simplified or rewritten logic by comparing truth tables row by row.

**Conclusion**

Boolean algebra and truth tables give PLC programmers a precise way to specify, simplify, implement, and verify control logic. Writing the truth table first removes ambiguity, the laws of Boolean algebra support safe rewriting and simplification, and testing every row catches corner cases before commissioning.

**Related Topics**

- Logic Gates and Their Ladder Logic Equivalents
- Karnaugh Maps and Logic Minimization
- Combinational vs Sequential Logic
- Latches, Flip-Flops, and Set/Reset Instructions
- Edge Detection (R_TRIG, F_TRIG)
- Bitwise Operations, Masking, and Shift Instructions
- Normally Open and Normally Closed Contact Wiring Conventions
- Safety Logic and Safety-Rated Controllers
- State Machines and Sequential Function Charts