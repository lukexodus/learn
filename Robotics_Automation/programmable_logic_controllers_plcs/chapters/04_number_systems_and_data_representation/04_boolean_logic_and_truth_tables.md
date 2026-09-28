## Boolean Logic and Truth Tables

### Overview

Boolean logic is the mathematical foundation underlying all discrete PLC control logic. Named after mathematician George Boole, this system of logic operates exclusively on two values — TRUE and FALSE (equivalently represented as 1 and 0) — and defines a small set of fundamental operations that combine these values in predictable ways. Every rung of Ladder Logic, every conditional statement in Structured Text, and every discrete decision a PLC makes is ultimately an expression of Boolean logic.

### Key Points

- Boolean logic operates on binary values: TRUE/FALSE, ON/OFF, 1/0 — all equivalent representations of the same two-state concept.
- The fundamental Boolean operations are AND, OR, NOT, and their derived combinations (NAND, NOR, XOR, XNOR).
- **Truth tables** systematically list every possible combination of input values alongside the resulting output for a given Boolean operation, providing an unambiguous reference for that operation's behavior.
- Ladder Diagram logic is a graphical representation of Boolean expressions, where contacts represent input conditions and coils represent output results.

### The Fundamental Boolean Operations

**AND Operation**

The AND operation produces a TRUE output only when **all** inputs are TRUE.

| Input A | Input B | Output (A AND B) |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**OR Operation**

The OR operation produces a TRUE output when **at least one** input is TRUE.

| Input A | Input B | Output (A OR B) |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**NOT Operation**

The NOT operation (also called inversion or negation) is a single-input operation that produces the opposite of its input.

| Input A | Output (NOT A) |
| --- | --- |
| 0 | 1 |
| 1 | 0 |

### Derived Boolean Operations

**NAND (NOT AND)**

Produces the inverse of the AND operation's result.

| Input A | Input B | Output (A NAND B) |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**NOR (NOT OR)**

Produces the inverse of the OR operation's result.

| Input A | Input B | Output (A NOR B) |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

**XOR (Exclusive OR)**

Produces TRUE when inputs **differ** from one another (exactly one input is TRUE, but not both).

| Input A | Input B | Output (A XOR B) |
| --- | --- | --- |
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**XNOR (Exclusive NOR)**

Produces TRUE when inputs **match** one another (both TRUE or both FALSE).

| Input A | Input B | Output (A XNOR B) |
| --- | --- | --- |
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

### Boolean Operations Summary Diagram

```mermaid
flowchart TD
    A[Boolean Operations] --> B[AND - All must be true]
    A --> C[OR - At least one true]
    A --> D[NOT - Inverts single input]
    A --> E[NAND - Inverse of AND]
    A --> F[NOR - Inverse of OR]
    A --> G[XOR - Exactly one true]
    A --> H[XNOR - Inputs match]
```

### Ladder Logic as Boolean Expression

Ladder Diagram programming represents Boolean logic graphically, using electrical relay-circuit conventions familiar to electricians:

- **Normally Open (NO) contact** — represents a direct (non-inverted) reference to a Boolean value; the contact "closes" (passes logical continuity) when the referenced value is TRUE
- **Normally Closed (NC) contact** — represents an inverted (NOT) reference to a Boolean value; the contact "closes" when the referenced value is FALSE
- **Series contacts** — represent an AND relationship; logical continuity (and thus the output coil) requires ALL series contacts to be closed
- **Parallel contacts (parallel branches)** — represent an OR relationship; logical continuity requires AT LEAST ONE parallel branch to be closed

```mermaid
flowchart LR
    subgraph Series["Series Contacts = AND"]
        A1[Contact A] --> A2[Contact B] --> A3[Output Coil]
    end
    subgraph Parallel["Parallel Contacts = OR"]
        B1[Contact A] --> B3[Output Coil]
        B2[Contact B] --> B3
    end
```

### Ladder Logic AND/OR Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Ladder Logic Boolean Representation (svg_diagram)</text>
<text x="150" y="55" text-anchor="middle" font-size="12" font-weight="bold">AND (Series)</text>
<line x1="40" y1="90" x2="80" y2="90" stroke="#333" stroke-width="2" />
<line x1="80" y1="75" x2="80" y2="105" stroke="#333" stroke-width="2" />
<line x1="95" y1="75" x2="95" y2="105" stroke="#333" stroke-width="2" />
<text x="87" y="70" text-anchor="middle" font-size="9">A</text>
<line x1="95" y1="90" x2="150" y2="90" stroke="#333" stroke-width="2" />
<line x1="150" y1="75" x2="150" y2="105" stroke="#333" stroke-width="2" />
<line x1="165" y1="75" x2="165" y2="105" stroke="#333" stroke-width="2" />
<text x="157" y="70" text-anchor="middle" font-size="9">B</text>
<line x1="165" y1="90" x2="260" y2="90" stroke="#333" stroke-width="2" />
<circle cx="270" cy="90" r="10" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="350" y="150" text-anchor="middle" font-size="12" font-weight="bold">OR (Parallel)</text>
<line x1="40" y1="185" x2="70" y2="185" stroke="#333" stroke-width="2" />
<line x1="70" y1="175" x2="70" y2="195" stroke="#333" stroke-width="2" />
<line x1="85" y1="175" x2="85" y2="195" stroke="#333" stroke-width="2" />
<text x="77" y="170" text-anchor="middle" font-size="9">A</text>
<line x1="85" y1="185" x2="270" y2="185" stroke="#333" stroke-width="2" />
<line x1="70" y1="185" x2="70" y2="215" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="215" x2="70" y2="215" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="215" x2="70" y2="215" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="215" x2="150" y2="215" stroke="#333" stroke-width="2" />
<line x1="150" y1="205" x2="150" y2="225" stroke="#333" stroke-width="2" />
<line x1="165" y1="205" x2="165" y2="225" stroke="#333" stroke-width="2" />
<text x="157" y="200" text-anchor="middle" font-size="9">C</text>
<line x1="165" y1="215" x2="270" y2="215" stroke="#333" stroke-width="2" />
<line x1="270" y1="185" x2="270" y2="215" stroke="#333" stroke-width="1.5" />
<circle cx="290" cy="200" r="10" fill="none" stroke="#2f855a" stroke-width="2" />
</svg>

### Boolean Algebra Laws Relevant to PLC Logic Simplification

Several algebraic laws govern how Boolean expressions can be simplified or restructured while preserving equivalent logical behavior:

- **Commutative Law:** $A \text{ AND } B = B \text{ AND } A$; $A \text{ OR } B = B \text{ OR } A$
- **Associative Law:** $(A \text{ AND } B) \text{ AND } C = A \text{ AND } (B \text{ AND } C)$
- **Distributive Law:** $A \text{ AND } (B \text{ OR } C) = (A \text{ AND } B) \text{ OR } (A \text{ AND } C)$
- **De Morgan's Theorem:** $\text{NOT}(A \text{ AND } B) = (\text{NOT } A) \text{ OR } (\text{NOT } B)$; $\text{NOT}(A \text{ OR } B) = (\text{NOT } A) \text{ AND } (\text{NOT } B)$

[Inference] While these algebraic laws are mathematically foundational to digital logic design, PLC programmers rarely apply formal Boolean algebra simplification directly during everyday ladder logic development; more commonly, programmers structure logic based on process understanding and readability conventions, though awareness of these laws can be useful for simplifying particularly complex conditional logic or verifying that two differently structured rungs are logically equivalent.

### Practical Example: Motor Start Permissive Logic

A motor should only start when: the start button is pressed, AND no fault condition exists, AND (either automatic mode is selected with the process ready, OR manual mode is selected with the operator override active).

**Boolean Expression:**

$$\text{Motor\_Run} = \text{Start\_PB} \land \lnot \text{Fault} \land \left[ (\text{Auto\_Mode} \land \text{Process\_Ready}) \lor (\text{Manual\_Mode} \land \text{Operator\_Override}) \right]$$

Where $\land$ represents AND, $\lor$ represents OR, and $\lnot$ represents NOT.

This expression directly translates into a Ladder Diagram rung with `Start_PB` and a normally closed `Fault` contact in series with a parallel branch structure representing the auto/manual mode logic, followed by the `Motor_Run` output coil.

### Truth Table for Combined Logic Example

For the simplified sub-expression $(\text{Auto\_Mode} \land \text{Process\_Ready}) \lor (\text{Manual\_Mode} \land \text{Operator\_Override})$:

| Auto_Mode | Process_Ready | Manual_Mode | Operator_Override | Result |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 0 | 0 | 0 |

[Inference] This table shows a representative subset of possible input combinations relevant to illustrating the logic's intended behavior rather than the complete 16-row truth table covering all possible combinations of the four inputs; a full exhaustive truth table would include all combinations, though in practice only the logically meaningful combinations (e.g., Auto_Mode and Manual_Mode not simultaneously true, if mutually exclusive by design) are typically relevant to verify.

### Practical Relevance in PLC Programming

- **Ladder Logic rung design** — every rung is fundamentally a Boolean expression rendered graphically, and understanding truth tables clarifies exactly what conditions will cause a given output to energize
- **Structured Text conditional statements** — IF/THEN/ELSE and CASE structures directly use Boolean AND/OR/NOT logic to evaluate conditions
- **Bitwise instructions** — AND, OR, XOR, and NOT instructions applied to entire words (rather than single bits) apply these same Boolean truth table rules independently to each corresponding bit position across the word
- **Interlock and permissive logic design** — safety and process interlocks are fundamentally Boolean expressions defining exactly which combination of conditions must be true (or false) before a given action is permitted

### Conclusion

Boolean logic provides the fundamental mathematical framework underlying all discrete PLC control logic, from simple Ladder Diagram rungs to complex Structured Text conditional statements. Truth tables offer an unambiguous, exhaustive reference for exactly how each fundamental operation — AND, OR, NOT, and their derived combinations — behaves across every possible input combination, while understanding this foundation clarifies both how to construct correct control logic and how to verify that complex conditional expressions behave as intended.

**Related Topics**

- Binary Number System Fundamentals
- Ladder Diagram Programming Fundamentals
- Bitwise Logical Instructions (AND, OR, XOR, NOT)
- Structured Text Conditional Statements
- Interlock and Permissive Logic Design Patterns
- IEC 61131-3 Programming Languages Overview