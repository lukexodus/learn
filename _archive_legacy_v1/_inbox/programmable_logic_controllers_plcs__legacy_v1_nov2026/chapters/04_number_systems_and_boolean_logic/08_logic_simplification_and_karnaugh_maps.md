## Logic Simplification and Karnaugh Maps


Logic simplification reduces a Boolean expression to an equivalent form with fewer terms, fewer literals, or fewer contacts, without changing its truth table. In PLC programming, simplification shortens rungs, reduces the number of tag references, and often exposes the true intent of a requirement. The Karnaugh map (K-map) is a graphical method that arranges a truth table so that adjacent cells differ by exactly one variable, which lets common factors be identified visually by grouping adjacent 1s. Algebraic reduction, K-maps, and the Quine-McCluskey tabular method are the three standard techniques, and each suits a different problem size.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Literal | A variable or its complement (for example $A$ or $\overline{A}$) |
| Product term | Literals combined with AND (for example $A\overline{B}C$) |
| Sum term | Literals combined with OR (for example $A + \overline{B}$) |
| Minterm ($m_i$) | A product term containing every variable once; equals 1 for exactly one input row |
| Maxterm ($M_i$) | A sum term containing every variable once; equals 0 for exactly one input row |
| SOP | Sum of Products: an OR of product terms |
| POS | Product of Sums: an AND of sum terms |
| Implicant | A product term that implies the function (covers only 1s, or don't-cares) |
| Prime implicant (PI) | An implicant that cannot be enlarged by removing a literal |
| Essential prime implicant (EPI) | A prime implicant that is the only one covering at least one minterm |
| Don't-care (X or d) | An input combination whose output is unspecified or never occurs |
| Gray code | A sequence in which consecutive values differ by exactly one bit |
| Cover | A set of implicants whose OR equals the function |

**Minterm numbering.** Minterm $m_i$ corresponds to the row whose binary index is $i$, with the first variable as the most significant bit. For variables $A, B, C$, the row $A=1, B=0, C=1$ is index 5, so $m_5 = A\overline{B}C$. Maxterm $M_i$ is the complement-literal form: $M_5 = \overline{A} + B + \overline{C}$.

$$\sum m(1,2,4,7) \quad\text{means OR of minterms}\qquad \prod M(0,3,5,6) \quad\text{means AND of maxterms}$$

### Why Simplify

| Benefit | PLC relevance |
| --- | --- |
| Fewer contacts and instructions | Shorter rungs and slightly lower scan time (the difference is usually negligible on modern PLCs) |
| Clearer intent | A reduced expression often matches the plain-language requirement |
| Fewer tag references | Easier cross-referencing and troubleshooting |
| Fewer wiring or I/O dependencies | Reveals inputs that do not actually affect an output |
| Verification | Comparing simplified and original truth tables catches specification errors |

Simplification is a means to clarity and correctness. A minimal expression is not automatically the best PLC implementation, as discussed in the limits section below.

### Algebraic Simplification

Algebraic simplification applies Boolean identities repeatedly. The most useful ones are listed here.

| Identity | Form |
| --- | --- |
| Combining (adjacency) | $AB + A\overline{B} = A$ |
| Absorption | $A + AB = A$ and $A(A + B) = A$ |
| Redundancy | $A + \overline{A}B = A + B$ and $A(\overline{A} + B) = AB$ |
| Consensus | $AB + \overline{A}C + BC = AB + \overline{A}C$ |
| De Morgan | $\overline{AB} = \overline{A} + \overline{B}$ and $\overline{A+B} = \overline{A}\,\overline{B}$ |
| Idempotent | $A + A = A$ and $AA = A$ |
| Complement | $A + \overline{A} = 1$ and $A\overline{A} = 0$ |
| Distributive | $A + BC = (A+B)(A+C)$ |

**Example 1:** Simplify $Y = AB + A\overline{B} + \overline{A}B$.

$$Y = A(B + \overline{B}) + \overline{A}B = A + \overline{A}B = A + B$$

**Output:** $Y = A + B$. Three product terms collapse to a single OR.

**Example 2:** Simplify $Y = \overline{A}BC + A\overline{B}C + AB\overline{C} + ABC$.

Group the last term with each of the others (idempotent law lets $ABC$ be reused):

$$Y = \overline{A}BC + ABC + A\overline{B}C + ABC + AB\overline{C} + ABC$$



$$Y = BC(\overline{A} + A) + AC(\overline{B} + B) + AB(\overline{C} + C) = BC + AC + AB$$

**Output:** $Y = AB + BC + AC$, the three-input majority (2-out-of-3) function.

Algebraic simplification depends on spotting the right grouping, and it gives no guarantee that the result is minimal. Karnaugh maps remove much of that guesswork for up to about four variables.

### Karnaugh Map Fundamentals

A K-map is a truth table redrawn as a grid with one cell per minterm. The row and column labels follow Gray code so that physically adjacent cells differ in exactly one variable. When two adjacent cells both contain 1, the variable that differs can be eliminated from their combined term, which is the visual form of $AB + A\overline{B} = A$.

#### Map Sizes

| Variables | Cells | Layout |
| --- | --- | --- |
| 2 | 4 | $2 \times 2$ |
| 3 | 8 | $2 \times 4$ |
| 4 | 16 | $4 \times 4$ |
| 5 | 32 | Two $4 \times 4$ maps (layers) |
| 6 | 64 | Four $4 \times 4$ maps |

Maps with five or more variables become difficult to read reliably, since adjacency also extends between layers. Beyond four variables, decomposition or software tools are normally preferred.

#### Gray-Code Ordering

Both axes of a map use the sequence 00, 01, 11, 10 (not 00, 01, 10, 11). Using plain binary order breaks the one-bit adjacency property and produces wrong groupings.

#### Two-Variable Map

|  | $B=0$ | $B=1$ |
| --- | --- | --- |
| $A=0$ | $m_0$ | $m_1$ |
| $A=1$ | $m_2$ | $m_3$ |

#### Three-Variable Map

|  | $BC=00$ | $BC=01$ | $BC=11$ | $BC=10$ |
| --- | --- | --- | --- | --- |
| $A=0$ | $m_0$ | $m_1$ | $m_3$ | $m_2$ |
| $A=1$ | $m_4$ | $m_5$ | $m_7$ | $m_6$ |

#### Four-Variable Map

|  | $CD=00$ | $CD=01$ | $CD=11$ | $CD=10$ |
| --- | --- | --- | --- | --- |
| $AB=00$ | $m_0$ | $m_1$ | $m_3$ | $m_2$ |
| $AB=01$ | $m_4$ | $m_5$ | $m_7$ | $m_6$ |
| $AB=11$ | $m_{12}$ | $m_{13}$ | $m_{15}$ | $m_{14}$ |
| $AB=10$ | $m_8$ | $m_9$ | $m_{11}$ | $m_{10}$ |

Memorizing the minterm index in each cell is unnecessary. Fill the map directly from a truth table by locating the row and column labels for each input combination.

### Grouping Rules

1. Each group must be a rectangle containing $2^k$ cells (1, 2, 4, 8, or 16).
2. Groups may contain only 1s (and don't-cares, if useful). Never include a 0.
3. Make each group as large as possible, since a larger group eliminates more variables.
4. Cover every 1 using the smallest number of groups.
5. Groups may overlap, since reuse of a cell is allowed by the idempotent law.
6. The map wraps: the left and right edges are adjacent, the top and bottom edges are adjacent, and the four corners of a four-variable map form one adjacent group.

#### Reading a Group

A group of size $2^k$ in an $n$-variable map eliminates $k$ variables, giving a product term with $n - k$ literals. Within the group, any variable that appears as both 0 and 1 is dropped. A variable that is constant at 1 appears uncomplemented, and a variable constant at 0 appears complemented.

| Group size (4-variable map) | Literals in the term | Variables eliminated |
| --- | --- | --- |
| 1 cell | 4 | 0 |
| 2 cells | 3 | 1 |
| 4 cells | 2 | 2 |
| 8 cells | 1 | 3 |
| 16 cells | 0 (constant 1) | 4 |

### Worked Examples: Three Variables

**Example 3:** Simplify $Y = \sum m(1, 3, 5, 6, 7)$.

|  | $BC=00$ | $BC=01$ | $BC=11$ | $BC=10$ |
| --- | --- | --- | --- | --- |
| $A=0$ | 0 | 1 | 1 | 0 |
| $A=1$ | 0 | 1 | 1 | 1 |

- Group of four: columns $BC=01$ and $BC=11$ in both rows. $C$ is constant at 1, while $A$ and $B$ change, giving the term $C$.
- Group of two: $m_6$ and $m_7$ (row $A=1$, columns $BC=10$ and $BC=11$). $A=1$ and $B=1$ are constant while $C$ changes, giving the term $AB$.

$$Y = C + AB$$

**Output:** Five minterms reduce to a two-term expression: one contact in one path and two series contacts in the other path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 270" width="560" height="270" role="img">
<title>Three-Variable K-Map Grouping (svg_diagram)</title>
<rect width="560" height="270" fill="#ffffff" />
<text x="280" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">K-Map for Y = sum m(1,3,5,6,7) = C + AB (svg_diagram)</text>
<g font-family="monospace" font-size="13" fill="#111111" text-anchor="middle">
<text x="150" y="66">00</text>
<text x="230" y="66">01</text>
<text x="310" y="66">11</text>
<text x="390" y="66">10</text>
<text x="270" y="48">BC</text>
<text x="85" y="112">A=0</text>
<text x="85" y="172">A=1</text>
</g>
<rect x="110" y="76" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="190" y="76" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="270" y="76" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="350" y="76" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="110" y="136" width="80" height="60" fill="#f2f2f2" stroke="#333333" stroke-width="2" />
<rect x="190" y="136" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="270" y="136" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<rect x="350" y="136" width="80" height="60" fill="#d4edda" stroke="#333333" stroke-width="2" />
<g font-family="monospace" font-size="20" font-weight="bold" fill="#111111" text-anchor="middle">
<text x="150" y="114">0</text>
<text x="230" y="114">1</text>
<text x="310" y="114">1</text>
<text x="390" y="114">0</text>
<text x="150" y="174">0</text>
<text x="230" y="174">1</text>
<text x="310" y="174">1</text>
<text x="390" y="174">1</text>
</g>
<rect x="194" y="80" width="152" height="112" rx="14" fill="none" stroke="#0066cc" stroke-width="3" />
<rect x="274" y="141" width="152" height="50" rx="14" fill="none" stroke="#cc6600" stroke-width="3" stroke-dasharray="8 4" />
<g font-family="monospace" font-size="12" fill="#111111">
<text x="110" y="222">Blue group (4 cells, solid): C = 1 constant, term C</text>
<text x="110" y="240">Orange group (2 cells, dashed): A = 1 and B = 1 constant, term AB</text>
<text x="110" y="258">The two groups overlap at m7, which is allowed.</text>
</g>
</svg>

**Example 4: Wraparound.** Simplify $Y = \sum m(0, 2, 4, 6)$.

|  | $BC=00$ | $BC=01$ | $BC=11$ | $BC=10$ |
| --- | --- | --- | --- | --- |
| $A=0$ | 1 | 0 | 0 | 1 |
| $A=1$ | 1 | 0 | 0 | 1 |

The leftmost and rightmost columns are adjacent, so the four 1s form one group. $A$ changes, and $B$ is 0 in both columns... but $B$ also changes between $BC=00$ and $BC=10$, so only $C$ is constant, at 0.

$$Y = \overline{C}$$

**Output:** Output depends only on $C$. The map shows that $A$ and $B$ have no effect, which can reveal unnecessary inputs in a specification.

### Worked Examples: Four Variables

**Example 5:** Simplify $Y = \sum m(0, 2, 5, 7, 8, 10, 13, 15)$.

|  | $CD=00$ | $CD=01$ | $CD=11$ | $CD=10$ |
| --- | --- | --- | --- | --- |
| $AB=00$ | 1 | 0 | 0 | 1 |
| $AB=01$ | 0 | 1 | 1 | 0 |
| $AB=11$ | 0 | 1 | 1 | 0 |
| $AB=10$ | 1 | 0 | 0 | 1 |

- Corner group of four: $m_0, m_2, m_8, m_{10}$. $A$ and $C$ change, and $B = 0$, $D = 0$ are constant, giving $\overline{B}\,\overline{D}$.
- Center group of four: $m_5, m_7, m_{13}, m_{15}$. $A$ and $C$ change, and $B = 1$, $D = 1$ are constant, giving $BD$.

$$Y = \overline{B}\,\overline{D} + BD = \overline{B \oplus D}$$

**Output:** Sixteen-cell map with eight 1s reduces to an XNOR of $B$ and $D$. The result can be implemented with one XNOR block or two parallel branches in ladder.

**Example 6:** Simplify $Y = \sum m(1, 3, 4, 5, 9, 11, 12, 13)$.

|  | $CD=00$ | $CD=01$ | $CD=11$ | $CD=10$ |
| --- | --- | --- | --- | --- |
| $AB=00$ | 0 | 1 | 1 | 0 |
| $AB=01$ | 1 | 1 | 0 | 0 |
| $AB=11$ | 1 | 1 | 0 | 0 |
| $AB=10$ | 0 | 1 | 1 | 0 |

- Group of four, rows $AB=01$ and $AB=11$, columns $CD=00$ and $CD=01$: $A$ changes, $B = 1$, $C = 0$, giving $B\overline{C}$.
- Group of four, rows $AB=00$ and $AB=10$ (adjacent by wraparound), columns $CD=01$ and $CD=11$: $A$ changes, $B = 0$, $D = 1$, giving $\overline{B}D$.

All eight 1s are covered ($m_4, m_5, m_{12}, m_{13}$ by the first group and $m_1, m_3, m_9, m_{11}$ by the second).

$$Y = B\overline{C} + \overline{B}D$$

**Output:** Eight minterms reduce to two product terms of two literals each.

### Simplification Procedure with K-Maps

```mermaid
flowchart TD
    A["Start with truth table or minterm list"] --> B["Draw map with Gray-code axes"]
    B --> C["Place 1s, 0s, and X for don't-cares"]
    C --> D["Find isolated 1s: each is its own group"]
    D --> E["Find 1s with only one possible largest group: make that group (essential)"]
    E --> F["Cover remaining 1s with fewest, largest groups"]
    F --> G["Read each group as a product term"]
    G --> H["OR the product terms together"]
    H --> I["Verify against the original truth table"]
```

**Recommended order for grouping:**

1. Mark isolated 1s (no adjacent 1s). Each becomes a single-cell group.
2. Mark 1s that can be grouped in only one way. Take those groups first, since they are essential prime implicants.
3. Cover the remaining 1s with the fewest and largest groups.
4. Remove any group whose cells are all already covered by other groups (redundant groups).

### Don't-Care Conditions

A don't-care input combination is one that cannot occur in practice or whose output does not matter. In a K-map it is written X and may be treated as either 0 or 1, whichever produces larger groups.

- Include an X in a group only if it makes that group larger.
- Do not create a group that would contain only X cells.
- X cells that are not included in any group are treated as 0.

**Example 7: Tank pump enable.** Inputs: `Auto` (A), `HL` (high-level switch, B), `LL` (low-level switch, C). Level switches are physically ordered, so $HL=1$ with $LL=0$ cannot occur.

|  | $LL=0$ | $LL=1$ |
| --- | --- | --- |
| $A=0, HL=0$ | 0 | 0 |
| $A=0, HL=1$ | X | 0 |
| $A=1, HL=1$ | X | 0 |
| $A=1, HL=0$ | 1 | 1 |

Treating both X cells as 0 (leaving them out) leaves the group $A \cdot \overline{HL}$ covering both 1s.

$$Pump = A \cdot \overline{HL}$$

**Output:** The expression ignores `LL` entirely. This is valid only if the stated physical assumption holds. If a level switch could fail, the impossible combination can in fact occur, and relying on don't-care assumptions can mask a fault. Robust designs detect impossible combinations explicitly and treat them as faults.

### Product-of-Sums Simplification

To obtain a minimal POS expression, group the 0s instead of the 1s, read the groups as sum terms (a variable constant at 0 appears uncomplemented, and constant at 1 appears complemented), and AND the sum terms.

**Example 8:** For the function in Example 3, $Y = \sum m(1,3,5,6,7)$, the 0s are at $m_0, m_2, m_4$.

|  | $BC=00$ | $BC=01$ | $BC=11$ | $BC=10$ |
| --- | --- | --- | --- | --- |
| $A=0$ | 0 | 1 | 1 | 0 |
| $A=1$ | 0 | 1 | 1 | 1 |

- Group of two, $m_0$ and $m_4$ (column $BC=00$): $B = 0$ and $C = 0$ constant, $A$ changes, giving the sum term $(B + C)$.
- Group of two, $m_0$ and $m_2$ (row $A=0$, columns $BC=00$ and $BC=10$): $A = 0$ and $C = 0$ constant, $B$ changes, giving the sum term $(A + C)$.

$$Y = (B + C)(A + C)$$

Expanding confirms equivalence: $(B + C)(A + C) = AB + C$, which matches $Y = C + AB$ from Example 3.

| Choose | When |
| --- | --- |
| SOP | Fewer 1s than 0s, or the result maps naturally to parallel branches of series contacts |
| POS | Fewer 0s than 1s, or the result maps naturally to series groups of parallel contacts |

### Quine-McCluskey Tabular Method

For five or more variables, the Quine-McCluskey (QM) method provides a systematic algorithm that is equivalent to K-map grouping but is suited to software.

**Steps:**

1. List all minterms (and don't-cares) in binary, grouped by the number of 1 bits.
2. Combine pairs from adjacent groups that differ in exactly one bit, replacing the differing bit with a dash. Mark the combined terms as used.
3. Repeat step 2 on the new terms until no more combinations are possible. Unmarked terms are prime implicants.
4. Build a prime-implicant chart (rows are prime implicants, columns are minterms, excluding don't-cares).
5. Select essential prime implicants, then choose a minimal set of the remaining prime implicants that covers all uncovered minterms.

**Example 9:** Simplify $Y = \sum m(1, 3, 7, 11, 15)$ with don't-cares $d(0, 2, 5)$ for four variables $ABCD$.

| Step | Terms |
| --- | --- |
| Group by 1-count | 0 (0000); 1 (0001), 2 (0010); 3 (0011), 5 (0101); 7 (0111), 11 (1011); 15 (1111) |
| Size-2 combinations | 0-1: 000-; 0-2: 00-0; 1-3: 00-1; 1-5: 0-01; 2-3: 001-; 3-7: 0-11; 3-11: -011; 5-7: 01-1; 7-15: -111; 11-15: 1-11 |
| Size-4 combinations | 0,1,2,3: 00--; 1,3,5,7: 0--1; 3,7,11,15: --11 |

The prime implicants are $00--$ ($\overline{A}\,\overline{B}$), $0--1$ ($\overline{A}D$), and $--11$ ($CD$). The minterm 1 is covered by both $00--$ and $0--1$, the minterm 3 by all three, the minterm 7 by $0--1$ and $--11$, and the minterms 11 and 15 only by $--11$, so $CD$ is essential. The remaining minterms 1, 3, and 7 are covered by $CD$ (3 and 7) and then need minterm 1 covered by either $\overline{A}\,\overline{B}$ or $\overline{A}D$.

$$Y = CD + \overline{A}D \quad\text{or}\quad Y = CD + \overline{A}\,\overline{B}$$

**Output:** Both covers are minimal with two terms and two literals each, so either is acceptable, and the choice can be made for readability or for which signals are more convenient in the program. This illustrates that a minimal solution is not always unique.

Hand use of QM becomes tedious beyond about six variables. [Inference] Software minimizers (such as Espresso-style heuristics) are the common practical choice for larger functions, although PLC programs rarely need them.

### Implementing Simplified Logic in PLC Languages

**Example 10: Implement $Y = B\overline{C} + \overline{B}D$ (from Example 6).**

Structured Text:

```iecst
Y := (B AND NOT C) OR (NOT B AND D);
```

Ladder Diagram sketch:

```plaintext
|--+--[ B ]--[/C ]--+--------( Y )--|
|  |                |
|  +--[/B ]--[ D ]--+
```

Function Block Diagram: two AND blocks (each with one inverted input) feeding an OR block.

**Example 11: Implement the majority function $Y = AB + BC + AC$.**

```iecst
Y := (A AND B) OR (B AND C) OR (A AND C);
```

```plaintext
|--+--[ A ]--[ B ]--+--------( Y )--|
|  |                |
|  +--[ B ]--[ C ]--+
|  |                |
|  +--[ A ]--[ C ]--+
```

A 2-out-of-3 voting function like this is used for redundant sensor voting. For safety-related voting, certified safety-rated components and function blocks should be used rather than general-purpose logic.

**Verification by exhaustive test.** After simplifying, compare the original and simplified versions across every input row. This can be automated in a test routine for small functions.

```iecst
VAR
    i : INT;
    A, B, C, D : BOOL;
    YOrig, YSimp : BOOL;
    Mismatch : BOOL := FALSE;
END_VAR

FOR i := 0 TO 15 DO
    A := (i AND 8) <> 0;
    B := (i AND 4) <> 0;
    C := (i AND 2) <> 0;
    D := (i AND 1) <> 0;

    YOrig := (NOT A AND NOT B AND NOT C AND D)
          OR (NOT A AND NOT B AND C AND D)
          OR (NOT A AND B AND NOT C AND NOT D)
          OR (NOT A AND B AND NOT C AND D)
          OR (A AND NOT B AND NOT C AND D)
          OR (A AND NOT B AND C AND D)
          OR (A AND B AND NOT C AND NOT D)
          OR (A AND B AND NOT C AND D);

    YSimp := (B AND NOT C) OR (NOT B AND D);

    IF YOrig <> YSimp THEN
        Mismatch := TRUE;
    END_IF;
END_FOR;
```

`Mismatch` remains FALSE if the two forms agree on all 16 rows. The expression for `YOrig` is the canonical SOP of Example 6 ($m_1, m_3, m_4, m_5, m_9, m_{11}, m_{12}, m_{13}$). Bitwise AND with a constant on an `INT` works on most platforms, though some IDEs require explicit type conversion to a bit-string type.

### Multiple-Output Simplification and Shared Terms

When several outputs depend on the same inputs, simplify each output individually first, then look for product terms that can be shared as named intermediate BOOL tags.

**Example 12:** Two outputs from inputs $A, B, C$.

$$Y_1 = AB + \overline{A}C \qquad Y_2 = AB + BC$$

The shared term $AB$ can be computed once.

```iecst
AB  := A AND B;
Y1  := AB OR (NOT A AND C);
Y2  := AB OR (B AND C);
```

Sharing terms reduces duplication and keeps the logic consistent if the shared condition changes later.

### Limits and Hazards of Simplification

| Concern | Explanation |
| --- | --- |
| Readability | A longer expression with descriptive intermediate tags (for example `Guards_OK`) is often easier to commission and maintain than a minimal expression |
| Safety logic | Safety functions follow their applicable standards and use certified hardware or safety function blocks. Redundancy that algebra would remove may be deliberate |
| Don't-care assumptions | Treating "impossible" inputs as don't-care hides wiring and sensor faults. Detect them as faults instead |
| Polarity | Simplification must preserve the meaning of 1 and 0 for every signal, including field devices wired normally closed |
| Sequential logic | K-maps apply to combinational functions. A seal-in circuit or latch includes the previous output as an input, so its map must include the stored state as a variable |
| Timing | In a PLC the program executes sequentially in a scan, so hardware-style glitch hazards do not appear in the same way, but the order in which outputs are written within a scan can still affect results. Behavior may vary by platform |
| Documentation | Keep the original truth table and the simplification steps with the program, so later changes can be validated |

**Hazards in hardware logic.** In purely combinational hardware, simplified logic can create momentary output glitches (static hazards) when an input changes. Adding redundant consensus terms can remove them. This is a design consideration for relay or discrete logic circuits, not generally for PLC software.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Simplified logic fails for some inputs | Algebra mistake or a group that includes a 0 | Compare truth tables of original and simplified forms row by row |
| Groups look correct but result is wrong | Map axes not in Gray-code order | Confirm labels run 00, 01, 11, 10 |
| Result larger than expected | Missed wraparound adjacency or groups not maximal | Check edge and corner adjacency, and enlarge groups |
| Non-power-of-two group (3, 5, 6 cells) | Invalid grouping | Split into groups of 1, 2, 4, 8, or 16 |
| Wrong term read from a group | Confusion about which variables are constant | Variables that take both 0 and 1 inside the group are dropped |
| Simplified program passes testing but fails in the field | Don't-care assumptions did not hold | Review which input combinations were assumed impossible |
| Output ignores an input that should matter | Specification error or missing row | Re-check the requirements and the truth table |
| Seal-in or latch simplified incorrectly | Stored state not included as an input | Add the previous output as a variable in the map |
| Different but equally small solutions | Minimal covers are not always unique | Choose by readability or signal convenience |

### Best Practices

- Write the truth table first, and simplify from it rather than from an informal description.
- Use a K-map for up to four variables, and decompose larger problems into smaller named functions.
- Use don't-cares only for combinations that are truly impossible, and add fault detection for them.
- After simplifying, verify the result against the original truth table, and record the test results.
- Prefer clarity over minimality when the two conflict, using named intermediate tags and comments.
- Keep safety-related logic in certified safety components, and do not hand-optimize it.
- Confirm signal polarity for every input before writing the final expression.
- Archive the truth table and K-map with the program documentation.

**Key Points**

- Simplification produces an equivalent expression with fewer terms or literals, and any simplified form must match the original truth table on every row.
- A K-map arranges a truth table with Gray-code axes so that adjacent cells differ by one variable, making adjacency visible.
- Groups must be rectangles of $2^k$ cells containing only 1s (or don't-cares), as large as possible, and the map wraps around its edges.
- A group of $2^k$ cells eliminates $k$ variables, and the variables that stay constant form the product term.
- Don't-care cells may be used to enlarge groups, but relying on them for impossible input combinations can mask real faults.
- Grouping 0s gives a minimal POS expression, and grouping 1s gives a minimal SOP expression.
- Quine-McCluskey is a tabular equivalent of K-map grouping suited to five or more variables, and a minimal cover is not always unique.
- Readability, correct signal polarity, and safety requirements can outweigh minimality in a PLC program.

**Conclusion**

Logic simplification and Karnaugh maps give PLC programmers a repeatable way to turn a truth table into a compact, verifiable expression. Algebraic reduction handles small cases, K-maps handle up to four variables visually, and Quine-McCluskey extends the approach to larger problems. The reduced expression should always be checked against the original truth table, and judged against readability and safety needs before it is adopted.

**Related Topics**

- Boolean Algebra and Truth Tables
- Logic Gates and Gate Equivalents
- Combinational vs Sequential Logic
- Quine-McCluskey and Software Logic Minimizers
- Latches, Seal-In Circuits, and State Retention
- Redundant Input Monitoring and Voting Logic
- Ladder Logic Contacts and Coils
- Safety Logic and Safety-Rated Controllers
- Testing and Simulating PLC Logic