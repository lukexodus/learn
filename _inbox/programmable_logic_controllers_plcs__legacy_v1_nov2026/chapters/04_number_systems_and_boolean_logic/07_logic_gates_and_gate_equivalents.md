## Logic Gates and Gate Equivalents


A logic gate is an elementary building block that takes one or more Boolean inputs and produces a single Boolean output according to a fixed rule. In PLC work, gates appear in three forms that describe the same logic: the gate symbol used in Function Block Diagram (FBD), the contact arrangement used in Ladder Diagram (LD), and the operator expression used in Structured Text (ST) and Instruction List (IL). Being able to move between these forms, and to rewrite one gate as another using equivalences, is a core skill for reading, converting, and troubleshooting control programs.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Gate | A device or instruction implementing one Boolean operation |
| Fan-in | Number of inputs to a gate |
| Truth table | Table listing the output of a gate for every input combination |
| Active-high | A signal is "true" when it is at logic 1 (energized) |
| Active-low | A signal is "true" when it is at logic 0 (de-energized) |
| Inversion bubble | The small circle on a gate symbol that denotes inversion of that terminal |
| Universal gate | A gate type from which all other gates can be constructed (NAND, NOR) |
| Gate equivalent | A different gate arrangement producing the identical truth table |
| NO contact | Normally open contact, passes power flow when its bit is 1 |
| NC contact | Normally closed contact, passes power flow when its bit is 0 |

### Gate Families and Symbols

Gate symbols come in two main standards. The distinctive-shape (ANSI/IEEE 91) symbols are common in North America, and the rectangular IEC 60617 symbols are common elsewhere. FBD editors in IEC 61131-3 tools typically use rectangular blocks labeled `&` (AND), `>=1` (OR), `=1` (XOR), and a small circle for negation. Exact graphical appearance varies by vendor.

| Gate | IEC rectangular label | Algebraic | Structured Text |
| --- | --- | --- | --- |
| NOT (inverter) | `1` with negation circle | $\overline{A}$ | `NOT A` |
| AND | `&` | $A \cdot B$ | `A AND B` (or `A & B`) |
| OR | `>=1` | $A + B$ | `A OR B` |
| XOR | `=1` | $A \oplus B$ | `A XOR B` |
| NAND | `&` with output circle | $\overline{A \cdot B}$ | `NOT (A AND B)` |
| NOR | `>=1` with output circle | $\overline{A + B}$ | `NOT (A OR B)` |
| XNOR | `=1` with output circle | $\overline{A \oplus B}$ | `NOT (A XOR B)` |
| Buffer | `1` | $A$ | `Y := A` |

### Truth Tables for All Standard Gates

#### Single-Input Gates

| A | NOT | Buffer |
| --- | --- | --- |
| 0 | 1 | 0 |
| 1 | 0 | 1 |

#### Two-Input Gates

| A | B | AND | OR | XOR | NAND | NOR | XNOR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

#### Characteristic Behavior Summary

| Gate | Output is 1 when |
| --- | --- |
| AND | All inputs are 1 |
| OR | At least one input is 1 |
| NAND | At least one input is 0 |
| NOR | All inputs are 0 |
| XOR | The inputs differ (for more than two inputs: an odd number of inputs are 1) |
| XNOR | The inputs are equal (for more than two inputs: an even number of inputs are 1) |

**Multi-input behavior.** AND, OR, NAND, and NOR extend directly to $n$ inputs. A multi-input XOR chain computes odd parity, and a multi-input XNOR chain computes even parity. A multi-input NAND is the complement of the full AND, not a cascade of two-input NANDs.

### Gates as Ladder Logic Contact Networks

Ladder Diagram implements gates with contacts that either pass or block power flow from the left rail to a coil on the right.

| Gate | Ladder arrangement |
| --- | --- |
| AND | NO contacts in series |
| OR | NO contacts in parallel |
| NOT | NC contact |
| NAND | NC contacts in parallel (by De Morgan) |
| NOR | NC contacts in series (by De Morgan) |
| XOR | Two parallel branches: (NO A in series with NC B) and (NC A in series with NO B) |
| XNOR | Two parallel branches: (NO A in series with NO B) and (NC A in series with NC B) |

Raw text sketches of the main arrangements:

```plaintext
AND:   Y = A AND B
|--[ A ]--[ B ]------------( Y )--|

OR:    Y = A OR B
|--+--[ A ]--+---------------( Y )--|
|  |         |
|  +--[ B ]--+

NOR:   Y = NOT (A OR B)
|--[/A ]--[/B ]------------( Y )--|

NAND:  Y = NOT (A AND B)
|--+--[/A ]--+--------------( Y )--|
|  |         |
|  +--[/B ]--+

XOR:   Y = (A AND NOT B) OR (NOT A AND B)
|--+--[ A ]--[/B ]--+-------( Y )--|
|  |                |
|  +--[/A ]--[ B ]--+
```

Here `[ X ]` is a normally open contact and `[/X ]` is a normally closed contact.

**Important distinction:** NO and NC in a ladder program refer to the logical test applied to a bit (pass power if 1, pass power if 0), not to the physical state of the field device. A normally closed field pushbutton wired to an input reads 1 when unpressed, so it is typically programmed with a normally open contact symbol to mean "healthy". See the best-practice notes later in this reference.

### Universal Gates and Building Other Gates

Any Boolean function can be built using only NAND gates, or using only NOR gates. This property is called functional completeness.

#### Building Gates from NAND

| Target | NAND-only construction | Algebra |
| --- | --- | --- |
| NOT | Tie both inputs together: NAND(A, A) | $\overline{A \cdot A} = \overline{A}$ |
| AND | NAND followed by a NAND inverter | $\overline{\overline{A \cdot B}} = AB$ |
| OR | Invert each input with NAND, then NAND them | $\overline{\overline{A} \cdot \overline{B}} = A + B$ |
| NOR | OR construction followed by an inverter | $\overline{A + B}$ |
| XOR | Four NAND gates (see below) | $A \oplus B$ |

The four-NAND XOR uses an intermediate term $N_1 = \overline{AB}$:

$$Y = \overline{\overline{A \cdot N_1} \cdot \overline{B \cdot N_1}}$$

**Example:** Verify the four-NAND XOR for $A=1$, $B=0$:

- $N_1 = \overline{1 \cdot 0} = 1$
- $\overline{A \cdot N_1} = \overline{1 \cdot 1} = 0$
- $\overline{B \cdot N_1} = \overline{0 \cdot 1} = 1$
- $Y = \overline{0 \cdot 1} = 1$

**Output:** $Y = 1$, matching the XOR truth table for inputs that differ.

#### Building Gates from NOR

| Target | NOR-only construction | Algebra |
| --- | --- | --- |
| NOT | Tie both inputs together: NOR(A, A) | $\overline{A + A} = \overline{A}$ |
| OR | NOR followed by a NOR inverter | $\overline{\overline{A + B}} = A + B$ |
| AND | Invert each input with NOR, then NOR them | $\overline{\overline{A} + \overline{B}} = AB$ |
| NAND | AND construction followed by an inverter | $\overline{A \cdot B}$ |

In PLC software the universal-gate idea is mostly a conceptual tool, since AND, OR, and NOT are all available directly. It is useful when interpreting hardware logic diagrams, relay logic drawings, or programs converted from older NAND/NOR-based designs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 300" width="620" height="300" role="img">
<title>Four-NAND XOR Construction (svg_diagram)</title>
<rect width="620" height="300" fill="#ffffff" />
<text x="310" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">XOR Built from Four NAND Gates (svg_diagram)</text>
<g font-family="monospace" font-size="14" fill="#111111">
<text x="20" y="108">A</text>
<text x="20" y="208">B</text>
</g>
<line x1="40" y1="104" x2="100" y2="104" stroke="#333333" stroke-width="2" />
<line x1="40" y1="204" x2="100" y2="204" stroke="#333333" stroke-width="2" />
<line x1="70" y1="104" x2="70" y2="154" stroke="#333333" stroke-width="2" />
<line x1="70" y1="204" x2="70" y2="162" stroke="#333333" stroke-width="2" />
<line x1="70" y1="154" x2="100" y2="154" stroke="#333333" stroke-width="2" />
<line x1="70" y1="162" x2="100" y2="162" stroke="#333333" stroke-width="2" />
<rect x="100" y="140" width="70" height="36" fill="#cfe2ff" stroke="#333333" stroke-width="2" />
<text x="135" y="163" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">NAND 1</text>
<circle cx="175" cy="158" r="5" fill="#ffffff" stroke="#333333" stroke-width="2" />
<line x1="180" y1="158" x2="230" y2="158" stroke="#333333" stroke-width="2" />
<text x="205" y="150" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">N1</text>
<line x1="230" y1="158" x2="230" y2="88" stroke="#333333" stroke-width="2" />
<line x1="230" y1="158" x2="230" y2="228" stroke="#333333" stroke-width="2" />
<line x1="40" y1="104" x2="40" y2="104" stroke="#333333" stroke-width="2" />
<line x1="70" y1="104" x2="70" y2="104" stroke="#333333" stroke-width="2" />
<line x1="100" y1="104" x2="100" y2="104" stroke="#333333" stroke-width="2" />
<line x1="230" y1="88" x2="270" y2="88" stroke="#333333" stroke-width="2" />
<line x1="230" y1="228" x2="270" y2="228" stroke="#333333" stroke-width="2" />
<line x1="60" y1="104" x2="60" y2="96" stroke="#333333" stroke-width="2" />
<line x1="60" y1="96" x2="270" y2="96" stroke="#333333" stroke-width="2" />
<line x1="60" y1="204" x2="60" y2="220" stroke="#333333" stroke-width="2" />
<line x1="60" y1="220" x2="270" y2="220" stroke="#333333" stroke-width="2" />
<rect x="270" y="76" width="70" height="30" fill="#d4edda" stroke="#333333" stroke-width="2" />
<text x="305" y="96" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">NAND 2</text>
<circle cx="345" cy="91" r="5" fill="#ffffff" stroke="#333333" stroke-width="2" />
<rect x="270" y="210" width="70" height="30" fill="#d4edda" stroke="#333333" stroke-width="2" />
<text x="305" y="230" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">NAND 3</text>
<circle cx="345" cy="225" r="5" fill="#ffffff" stroke="#333333" stroke-width="2" />
<line x1="350" y1="91" x2="400" y2="91" stroke="#333333" stroke-width="2" />
<line x1="350" y1="225" x2="400" y2="225" stroke="#333333" stroke-width="2" />
<line x1="400" y1="91" x2="400" y2="144" stroke="#333333" stroke-width="2" />
<line x1="400" y1="225" x2="400" y2="172" stroke="#333333" stroke-width="2" />
<line x1="400" y1="144" x2="430" y2="144" stroke="#333333" stroke-width="2" />
<line x1="400" y1="172" x2="430" y2="172" stroke="#333333" stroke-width="2" />
<rect x="430" y="132" width="70" height="52" fill="#ffe5b4" stroke="#333333" stroke-width="2" />
<text x="465" y="162" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">NAND 4</text>
<circle cx="505" cy="158" r="5" fill="#ffffff" stroke="#333333" stroke-width="2" />
<line x1="510" y1="158" x2="570" y2="158" stroke="#333333" stroke-width="2" />
<text x="585" y="162" font-family="monospace" font-size="14" fill="#111111">Y</text>
<g font-family="monospace" font-size="11" fill="#111111">
<text x="20" y="264">NAND 1: N1 = NOT(A AND B). NAND 2: NOT(A AND N1). NAND 3: NOT(B AND N1).</text>
<text x="20" y="282">NAND 4 combines both, giving Y = A XOR B.</text>
</g>
</svg>

### Gate Equivalents and Transformations

#### De Morgan Equivalence

De Morgan's theorems state that an AND gate with inverted inputs and output is equivalent to an OR gate, and the reverse:

$$\overline{A \cdot B} = \overline{A} + \overline{B}$$



$$\overline{A + B} = \overline{A} \cdot \overline{B}$$

Graphically, a gate can be converted to its "dual" form by (1) changing AND to OR or OR to AND, and (2) toggling the inversion bubbles on every input and the output.

| Original gate | Equivalent form |
| --- | --- |
| AND | OR with inverted inputs and inverted output |
| OR | AND with inverted inputs and inverted output |
| NAND | OR with inverted inputs |
| NOR | AND with inverted inputs |
| AND with inverted inputs | NOR |
| OR with inverted inputs | NAND |

**Example:** A reject diverter should activate when either the weight check or the vision check fails. Both checks output 1 for "pass".

Using NAND:

$$Reject = \overline{WeightOK \cdot VisionOK}$$

Using the De Morgan equivalent (OR with inverted inputs):

$$Reject = \overline{WeightOK} + \overline{VisionOK}$$

**Output:** Both forms produce the same truth table. The second form reads naturally as "reject if weight is not OK or vision is not OK", which is often clearer in a ladder rung with two NC contacts in parallel.

#### XOR and XNOR Equivalents

$$A \oplus B = A\overline{B} + \overline{A}B = (A + B)(\overline{A} + \overline{B}) = (A + B)\,\overline{AB}$$



$$\overline{A \oplus B} = AB + \overline{A}\,\overline{B}$$

An XOR gate is also an inequality comparator, and an XNOR gate is an equality comparator for single bits. A bitwise XOR of two words yields 1s in exactly the positions where the words differ.

Additional useful identities:

- $A \oplus 0 = A$ and $A \oplus 1 = \overline{A}$
- $A \oplus A = 0$ and $A \oplus \overline{A} = 1$
- $A \oplus B = B \oplus A$ (commutative) and $(A \oplus B) \oplus C = A \oplus (B \oplus C)$ (associative)
- XOR with a control bit acts as a controlled inverter: $Y = A \oplus Inv$ gives $A$ when $Inv = 0$ and $\overline{A}$ when $Inv = 1$.

#### Summary of Gate Interconversions

| Need | Using AND/OR/NOT | Using NAND only | Using NOR only |
| --- | --- | --- | --- |
| NOT A | `NOT A` | NAND(A, A) | NOR(A, A) |
| A AND B | `A AND B` | NAND(NAND(A,B), NAND(A,B)) | NOR(NOR(A,A), NOR(B,B)) |
| A OR B | `A OR B` | NAND(NAND(A,A), NAND(B,B)) | NOR(NOR(A,B), NOR(A,B)) |

### Gates in IEC 61131-3 Languages

#### Function Block Diagram

FBD represents each gate as a block with input pins on the left and an output pin on the right. Negation is shown as a small circle on a pin. Wires connect outputs to inputs, and the graphical network is evaluated in an order determined by the data flow (execution order can be viewable or settable in the editor, and behavior varies by vendor).

#### Structured Text

```iecst
VAR
    A, B, C       : BOOL;
    AndOut        : BOOL;
    OrOut         : BOOL;
    XorOut        : BOOL;
    NandOut       : BOOL;
    NorOut        : BOOL;
    XnorOut       : BOOL;
END_VAR

AndOut  := A AND B;
OrOut   := A OR B;
XorOut  := A XOR B;
NandOut := NOT (A AND B);
NorOut  := NOT (A OR B);
XnorOut := NOT (A XOR B);
```

Parentheses are required around the whole sub-expression before applying `NOT`. In IEC 61131-3, `NOT` has higher precedence than `AND`, so `NOT A AND B` means `(NOT A) AND B`, not `NOT (A AND B)`.

#### Instruction List (Legacy)

```plaintext
LD    A
AND   B
ST    AndOut        (* AndOut := A AND B *)

LD    A
ORN   B
ST    Y             (* Y := A OR (NOT B) *)
```

Instruction List is deprecated in the third edition of IEC 61131-3 (support may vary by vendor), but it is still found in older programs. The `N` suffix (`ANDN`, `ORN`) inverts the operand before applying the operation.

#### Ladder Diagram Mapping Example

The expression $Y = (A + B) \cdot \overline{C}$ maps to ladder as:

```plaintext
|--+--[ A ]--+--[/C ]--------( Y )--|
|  |         |
|  +--[ B ]--+
```

The same expression in ST is `Y := (A OR B) AND NOT C;`, and in FBD it is an OR block feeding an AND block whose second input is inverted.

### Multi-Input Gates and Cascading

An $n$-input AND or OR can be built from two-input gates in any grouping because both are associative. For example:

$$A \cdot B \cdot C \cdot D = (A \cdot B) \cdot (C \cdot D)$$

Cascading **NAND** or **NOR** gates is not associative, so a four-input NAND cannot be built by simply chaining three two-input NANDs. Build the AND of all inputs first and then invert once.

| Gate | Associative | Rule for building wide versions |
| --- | --- | --- |
| AND | Yes | Chain or tree of two-input ANDs |
| OR | Yes | Chain or tree of two-input ORs |
| XOR | Yes | Chain or tree produces odd parity |
| NAND | No | AND tree followed by one inversion |
| NOR | No | OR tree followed by one inversion |

**Example:** "Any of 8 limit switches active" is an 8-input OR. "All 8 guards closed" is an 8-input AND. Both are commonly written in ST as a single expression or as a loop over a BOOL array.

```iecst
VAR
    Guards   : ARRAY[0..7] OF BOOL;
    AllClosed: BOOL;
    i        : INT;
END_VAR

AllClosed := TRUE;
FOR i := 0 TO 7 DO
    AllClosed := AllClosed AND Guards[i];
END_FOR;
```

### Practical Gate Applications in PLC Programs

| Function | Gate | Typical use |
| --- | --- | --- |
| Permissive (all conditions met) | AND | Start allowed only when guards closed, air pressure OK, and no faults |
| Alarm summary (any condition) | OR | Group alarm lamp when any individual alarm is active |
| Inhibit / interlock | AND with a NOT input | Run command blocked when a fault is active |
| "None active" check | NOR | Confirm that all valves are closed |
| "Not all active" check | NAND | Detect that at least one redundancy channel has dropped |
| Mismatch detection | XOR | Compare commanded and feedback states to detect a discrepancy |
| Agreement check | XNOR | Confirm two redundant sensors agree |
| Exclusive selection | XOR | Allow exactly one of two modes |
| Controlled inversion | XOR | Invert a signal under a configuration bit |

**Example: Valve position fault.** A valve has a commanded-open signal `Cmd` and a feedback limit switch `OpenFB`. A fault should be flagged when they disagree, after allowing time for travel (the timer is a sequential element added to the gate).

$$Mismatch = Cmd \oplus OpenFB$$

```iecst
VAR
    Cmd, OpenFB : BOOL;
    Mismatch    : BOOL;
    tTravel     : TON;
    ValveFault  : BOOL;
END_VAR

Mismatch := Cmd XOR OpenFB;

tTravel(IN := Mismatch, PT := T#5S);
ValveFault := tTravel.Q;
```

**Output:** `ValveFault` becomes TRUE only if the command and feedback disagree continuously for 5 seconds, which filters out normal travel time.

**Example: Two-sensor agreement with fault.** Two redundant proximity sensors `S1` and `S2` should agree.

| S1 | S2 | Agree (XNOR) | Disagree (XOR) | Interpretation |
| --- | --- | --- | --- | --- |
| 0 | 0 | 1 | 0 | Both report absent |
| 0 | 1 | 0 | 1 | Discrepancy, possible sensor or wiring fault |
| 1 | 0 | 0 | 1 | Discrepancy, possible sensor or wiring fault |
| 1 | 1 | 1 | 0 | Both report present |

Discrepancy monitoring for safety-related redundant inputs is normally performed by safety-rated modules or safety function blocks with defined discrepancy times, and not by general-purpose logic alone.

### Relay and Electrical Equivalents

Ladder logic originated as a software representation of relay control circuits, so gates map directly to wired contacts.

| Gate | Relay wiring |
| --- | --- |
| AND | Contacts in series |
| OR | Contacts in parallel |
| NOT | Normally closed contact |
| Seal-in memory | A contact of the relay's own coil in parallel with the start contact |

The relay equivalents explain the origin of the ladder symbols, but a PLC rung is a program evaluated in scan order, not a wired circuit with simultaneous current flow. Sneak paths that matter in hardware (current flowing backwards through parallel branches) do not exist in a PLC program.

### Gate Selection and Readability

- Choose the form that matches how the requirement is spoken. "Stop if any fault is active" reads more clearly as an OR of faults with the output inhibited than as a NOR of the same signals combined elsewhere.
- Use De Morgan equivalents to remove awkward double negatives such as `NOT (NOT A OR NOT B)`, which simplifies to `A AND B`.
- Avoid chaining more than a handful of inversions in one expression, and use named intermediate BOOL tags such as `Guards_OK` or `No_Faults`.
- Keep active-high and active-low conventions consistent within a project, and document any exceptions.

```mermaid
flowchart TD
    A["Requirement in plain language"] --> B{"How many conditions must be true?"}
    B -->|"All of them"| C["AND network"]
    B -->|"At least one"| D["OR network"]
    B -->|"None of them"| E["NOR network"]
    B -->|"Not all of them"| F["NAND network"]
    B -->|"Exactly one or odd count"| G["XOR network"]
    C --> H["Check signal polarity: does 1 mean healthy or faulted?"]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["Implement in LD, FBD, or ST"]
    I --> J["Test every input combination"]
```

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Logic is inverted from what was intended | Confusion between NC field wiring and NC programmed contact | Confirm whether the input reads 1 when the device is healthy |
| `NOT A AND B` behaves as the wrong expression | Precedence: `NOT` binds before `AND` | Use explicit parentheses |
| NAND or NOR with many inputs gives unexpected results | Built by chaining two-input NAND/NOR gates (not associative) | Build the AND or OR of all inputs first, then invert once |
| XOR with three or more inputs does not mean "exactly one" | Multi-input XOR is an odd-parity function | Use a counting method or explicit combinations for "exactly one" |
| Output flickers or oscillates | Output is fed back into its own gate network without a stable latch | Redraw as a sequential truth table including the previous state |
| Converted program from NAND-only logic misbehaves | Dropped inversion when applying De Morgan transformations | Invert every input and the output, and swap AND with OR |
| Unconnected FBD input gives unexpected result | Default value of an unconnected pin is platform-specific | Connect or initialize all inputs explicitly [Unverified default behavior; confirm in the vendor manual] |
| Gate result differs between ladder and ST versions | Rung order or evaluation order differs across networks | Compare the execution order and where each coil is written in the scan |

### Best Practices

- Write the logic as a truth table or sentence first, then pick the gate that matches.
- Define what 1 means for every signal, including how the field device is wired.
- Wire stop, overload, and guard inputs fail-safe (normally closed field contacts, so a broken wire reads as a fault), and write logic that treats 1 as healthy.
- Use De Morgan rewrites to improve readability, and verify each rewrite by comparing truth tables.
- Use parentheses in every expression that mixes more than one operator type.
- Prefer named intermediate tags over deeply nested expressions.
- Keep safety functions in certified safety hardware or safety-rated function blocks, not in standard gate logic.
- Test every row of the truth table by simulation or forcing where practical, and record the results.

**Key Points**

- A gate maps Boolean inputs to a Boolean output, and the same logic appears as FBD blocks, LD contact networks, and ST operators.
- AND is series contacts, OR is parallel contacts, NOT is an NC contact, NAND is parallel NC contacts, and NOR is series NC contacts.
- XOR detects difference and XNOR detects equality, and a multi-input XOR computes odd parity.
- NAND and NOR are universal gates, and any logic function can be built from either alone.
- De Morgan's theorems convert between AND and OR forms by inverting every input and the output.
- AND, OR, and XOR are associative, while NAND and NOR are not, so wide NAND/NOR gates need an AND/OR tree followed by one inversion.
- In IEC 61131-3 Structured Text, `NOT` has higher precedence than `AND`, so parentheses are needed for NAND and NOR forms.
- Always confirm signal polarity between the field device wiring and the programmed contact type.

**Conclusion**

Logic gates are the common vocabulary linking Boolean algebra, ladder contacts, function block diagrams, and structured text. Fluency with gate truth tables, contact equivalents, and De Morgan transformations lets a programmer read any representation, convert between them without changing behavior, and choose the arrangement that is clearest for the people who will commission and maintain the program.

**Related Topics**

- Boolean Algebra and Truth Tables
- Karnaugh Maps and Logic Minimization
- Ladder Logic Contacts and Coils
- Function Block Diagram Programming
- Combinational vs Sequential Logic
- Latches and Set/Reset Instructions
- Bitwise Operations and Masking
- Normally Open and Normally Closed Wiring Conventions
- Redundant Input Monitoring and Discrepancy Detection