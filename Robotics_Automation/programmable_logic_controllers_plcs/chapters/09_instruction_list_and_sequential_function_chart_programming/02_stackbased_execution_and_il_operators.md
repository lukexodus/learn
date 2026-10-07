## Stack-Based Execution and IL Operators


Instruction List (IL) is the textual, assembly-like language defined in IEC 61131-3. Every IL instruction operates on an implicit working register called the **current result (CR)**, optionally combined with an explicit operand. When an instruction is *deferred* using parentheses, the CR is saved onto an internal **evaluation stack** so that a sub-expression can be computed independently and then merged back. This topic covers how that stack-based model works, the full set of IL operators and modifiers, and the Siemens STL analogue (nesting stack, accumulator stack).

**Important status note:** IEC 61131-3 Edition 3 (2013) marked IL as *deprecated*. Vendor implementations differ in supported operators, modifiers, and stack depth, so behavior described here may vary by vendor, runtime, and firmware.

### Execution Model Overview

An IL program is a sequence of instructions in the form:



```
[Label:]  Operator[Modifier]  [Operand]  [(* Comment *)]
```

Execution rules:

- Instructions execute top to bottom unless a jump, call, or return alters flow.
- The **current result (CR)** is the single implicit accumulator. Its data type follows the last value loaded.
- The general operation is:

$$CR_{new} = CR_{old} \;\circ\; operand$$

where $\circ$ is the operator (AND, ADD, GT, etc.).

- A **load** (`LD`) discards the previous CR and replaces it with the operand.
- A **store** (`ST`) copies the CR to the operand and leaves the CR unchanged.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[LD X] --> B[CR = X]
    B --> C[ADD Y]
    C --> D[CR = CR + Y]
    D --> E[ST Z]
    E --> F[Z = CR, CR unchanged]
```

**Key Points**

- CR is not cleared by `ST`; a following operator can reuse it.
- Operand and CR must be of compatible data types; the standard does not define implicit conversions in IL [Unverified: some runtimes add implicit conversion].
- Boolean operators work bitwise on `BYTE`, `WORD`, `DWORD`, and `LWORD` operands.

### The Evaluation Stack and Deferred Operations

Parentheses defer an operation. When the IL runtime encounters an operator followed by `(`, it:

1. Saves the pending operator and the current CR onto the **evaluation stack**.
2. Evaluates the instructions inside the parentheses, starting with the operand on the same line as `(` as the first load.
3. On `)`, pops the saved operator and CR, then computes $CR_{new} = CR_{saved} \circ CR_{inner}$.

Example:



```
LD    A
AND(  B
OR    C
)
ST    Q
```

Step-by-step trace:

| Step | Instruction | CR | Stack |
| --- | --- | --- | --- |
| 1 | `LD A` | A | empty |
| 2 | `AND( B` | B | [AND, A] |
| 3 | `OR C` | B ∨ C | [AND, A] |
| 4 | `)` | A ∧ (B ∨ C) | empty |
| 5 | `ST Q` | A ∧ (B ∨ C) | empty |

$$Q = A \wedge (B \vee C)$$



```
===MERMAID_DIAGRAM===
sequenceDiagram
    participant CR as Current Result
    participant ST as Evaluation Stack
    CR->>CR: LD A (CR = A)
    CR->>ST: AND( push (AND, A)
    CR->>CR: load B (CR = B)
    CR->>CR: OR C (CR = B or C)
    ST->>CR: ) pop, CR = A and CR
```

#### Nested Parentheses

Parentheses may nest; each level adds one stack entry.



```
LD    A
OR(   B
AND(  C
OR    D
)
)
ST    Q
```

Evaluation: the inner group computes $C \wedge$-deferred with $D$ first, then the outer group, giving:

$$Q = A \vee \bigl(B \wedge (C \vee D)\bigr)$$

Hand trace of the stack:

| Step | Instruction | CR | Stack (top on right) |
| --- | --- | --- | --- |
| 1 | `LD A` | A | [] |
| 2 | `OR( B` | B | [(OR, A)] |
| 3 | `AND( C` | C | [(OR, A), (AND, B)] |
| 4 | `OR D` | C ∨ D | [(OR, A), (AND, B)] |
| 5 | `)` | B ∧ (C ∨ D) | [(OR, A)] |
| 6 | `)` | A ∨ (B ∧ (C ∨ D)) | [] |

**Key Points**

- The maximum nesting depth is implementation-dependent [Unverified: check the target runtime documentation].
- Every `(` must have a matching `)`; an imbalance is a compile-time error in most tools.
- Parenthesized expressions can also wrap arithmetic and comparison operators, for example `MUL( X ADD Y )`.

### IL Operators

#### Load and Store Operators

| Operator | Modifiers | Semantics |
| --- | --- | --- |
| `LD` | `N` | Load operand (or its negation) into CR |
| `ST` | `N` | Store CR (or its negation) into operand |
| `S` | none | If CR is TRUE, set Boolean operand to TRUE (latches) |
| `R` | none | If CR is TRUE, reset Boolean operand to FALSE |

#### Boolean and Bitwise Operators

| Operator | Modifiers | Semantics |
| --- | --- | --- |
| `AND` | `N`, `(` | $CR \wedge operand$ |
| `OR` | `N`, `(` | $CR \vee operand$ |
| `XOR` | `N`, `(` | $CR \oplus operand$ |
| `NOT` | none | Inverts CR (no operand) |

`&` is an accepted alias for `AND` in the standard.

#### Arithmetic Operators

| Operator | Modifier | Semantics |
| --- | --- | --- |
| `ADD` | `(` | $CR + operand$ |
| `SUB` | `(` | $CR - operand$ |
| `MUL` | `(` | $CR \times operand$ |
| `DIV` | `(` | $CR \div operand$ |
| `MOD` | `(` | $CR \bmod operand$ |

Division by zero and overflow behavior are implementation-specific [Unverified: runtime-dependent].

#### Comparison Operators

| Operator | Semantics |
| --- | --- |
| `GT` | $CR > operand$ |
| `GE` | $CR \ge operand$ |
| `EQ` | $CR = operand$ |
| `NE` | $CR \ne operand$ |
| `LE` | $CR \le operand$ |
| `LT` | $CR < operand$ |

The result is a `BOOL` that replaces the CR. The operand's original value is unchanged.

#### Program Flow Operators

| Operator | Modifiers | Semantics |
| --- | --- | --- |
| `JMP` | `C`, `N` | Jump to label (`JMPC`: if CR TRUE, `JMPCN`: if CR FALSE) |
| `CAL` | `C`, `N` | Call a function block instance (`CALC`, `CALCN`) |
| `RET` | `C`, `N` | Return from the POU (`RETC`, `RETCN`) |
| *FunctionName* | none | Call a function; the CR is its first input |

#### Modifier Summary

| Modifier | Applies to | Effect |
| --- | --- | --- |
| `N` | `LD`, `ST`, `AND`, `OR`, `XOR`, `JMP`, `CAL`, `RET` | Negation (operand or condition) |
| `C` | `JMP`, `CAL`, `RET` | Execute only if CR is TRUE (with `N`, only if FALSE) |
| `(` | Most binary operators | Defer operation until matching `)` |

### Function and Function Block Invocation

#### Calling Functions

The CR serves as the first argument; remaining arguments follow as an operand list or named list.



```
LD    Raw_Temp
LIMIT Min_T, Max_T       (* CR = LIMIT(MN:=Min_T, IN:=CR, MX:=Max_T) *)
ST    Clamped_Temp
```

Formal call form:



```
LD    Raw_Temp
ST    Tmp_In
LIMIT MN := Min_T, IN := Tmp_In, MX := Max_T
ST    Clamped_Temp
```

Whether the CR is passed as the first parameter in the non-formal form follows the parameter order declared for that function [Unverified: verify against the target runtime].

#### Calling Function Blocks



```
CAL   Delay_Timer(IN := Start_Cmd, PT := T#5s)
LD    Delay_Timer.Q
ST    Motor_Enable
```

Alternative: load inputs, then call with an empty or partial list.



```
LD    Start_Cmd
ST    Delay_Timer.IN
CAL   Delay_Timer(PT := T#5s)
```

Function blocks may also be invoked through operators whose name equals a standard input, such as `S1` and `R` on `SR`, or `CLK` on counters, when the runtime supports that form [Unverified: implicit-input invocation is optional in the standard].

### Worked Examples

#### Example 1: Multi-Term Boolean Equation

Target: $Q = (A \wedge B) \vee (C \wedge \overline{D})$



```
LD    A
AND   B
OR(   C
ANDN  D
)
ST    Q
```

**Output**

| A | B | C | D | Q |
| --- | --- | --- | --- | --- |
| 1 | 1 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 0 | 0 |

#### Example 2: Arithmetic with Deferred Sub-Expression

Target: $Result = (X + Y) \times (Z - 3)$



```
LD    X
ADD   Y
MUL(  Z
SUB   3
)
ST    Result
```

Trace for X = 4, Y = 6, Z = 8:

| Step | Instruction | CR | Stack |
| --- | --- | --- | --- |
| 1 | `LD X` | 4 | [] |
| 2 | `ADD Y` | 10 | [] |
| 3 | `MUL( Z` | 8 | [(MUL, 10)] |
| 4 | `SUB 3` | 5 | [(MUL, 10)] |
| 5 | `)` | 50 | [] |
| 6 | `ST Result` | 50 | [] |

Result = 50.

#### Example 3: Comparison and Alarm Latch



```
LD    Level
GT    90
S     High_Alarm
LD    Level
LT    70
R     High_Alarm
```

`S` sets the alarm when Level exceeds 90; `R` clears it when Level drops below 70, forming hysteresis.

#### Example 4: Conditional Jump



```
      LD    Mode_Auto
      JMPCN Manual_Section
      LD    Setpoint
      ST    Output_Cmd
      JMP   End_Prog
Manual_Section:
      LD    Manual_Cmd
      ST    Output_Cmd
End_Prog:
      RET
```

#### Example 5: Edge Detection with a Function Block



```
CAL   Start_Edge(CLK := Start_PB)
LD    Start_Edge.Q
ST    Start_Pulse
```

Here `Start_Edge` is an instance of `R_TRIG`. `Start_Pulse` is TRUE for exactly one scan on a rising edge.

### Siemens STL Analogue: Nesting Stack and Accumulators

Siemens STL is not stack-based in the IEC sense, but it has two relevant mechanisms.

#### Nesting Stack for Bit Logic

STL instructions such as `A(`, `AN(`, `O(`, `ON(`, `X(`, `XN(` push the current RLO and the pending operation onto a **nesting stack**, and `)` pops it. The nesting stack has a fixed depth of seven entries on classic S7 CPUs [Unverified: verify per CPU manual].



```
A(
O     I0.0
O     I0.1
)
AN    I0.2
=     Q4.0
```

Result: $Q4.0 = (I0.0 \vee I0.1) \wedge \overline{I0.2}$.

#### Accumulator Stack for Word Operations

Load instructions shift accumulator contents:

- S7-300: `L` moves ACCU1 to ACCU2, then loads the new value into ACCU1.
- S7-400: four accumulators; `L` shifts ACCU1 to ACCU2, ACCU2 to ACCU3, ACCU3 to ACCU4 [Unverified: exact shift behavior of ACCU3/ACCU4 varies by instruction and CPU].



```
L     IW0
L     100
+I
T     MW10
```

| Step | ACCU1 | ACCU2 |
| --- | --- | --- |
| `L IW0` | IW0 | previous ACCU1 |
| `L 100` | 100 | IW0 |
| `+I` | IW0 + 100 | unchanged |
| `T MW10` | unchanged | unchanged |

### Comparison of Models

| Feature | IEC IL | Siemens STL |
| --- | --- | --- |
| Implicit register | Single CR | RLO/status word + ACCU1..ACCU2/4 |
| Deferred evaluation | Parentheses with evaluation stack | Bracket instructions with nesting stack |
| Stack depth | Implementation-dependent | Fixed (nesting stack, classic CPUs) |
| Negation | `N` modifier | `N` suffix in mnemonic (`AN`, `ON`) |
| Store semantics | `ST` leaves CR unchanged | `=` ends the logic string, resetting first check |
| Type handling | CR typed by last load | Typed instructions (`+I`, `+D`, `+R`) |

### Common Pitfalls

- **Unbalanced parentheses**: leaves the evaluation stack non-empty at block end.
- **Assuming CR is cleared after `ST`**: a following `AND` combines with the stored value.
- **Operator precedence expectations**: IL has none; evaluation is strictly sequential except where parentheses defer it. `LD A / OR B / AND C` computes $(A \vee B) \wedge C$, not $A \vee (B \wedge C)$.
- **Type mismatches**: loading an `INT` and applying `ADD` with a `REAL` operand is an error in strict implementations.
- **Excessive nesting**: deep nesting harms readability and may exceed runtime stack limits.
- **Modifier misuse**: `C` on `LD` is not valid; conditional modifiers apply only to `JMP`, `CAL`, and `RET`.

### Best Practices

- Comment each logical group with `(* ... *)`.
- Use parentheses to make evaluation order explicit even when not strictly required.
- Keep nesting depth shallow; split complex expressions using intermediate variables.
- Use symbolic variable names instead of absolute addresses.
- Prefer function block calls with formal parameter lists for clarity.
- For new code, consider Structured Text or Ladder Diagram, reserving IL for legacy maintenance.

**Conclusion**

Stack-based execution in IL rests on a single current result register plus an evaluation stack used for deferred (parenthesized) operations. Understanding how operators combine the CR with operands, how modifiers `N`, `C`, and `(` alter behavior, and how the stack unwinds at `)` allows accurate reading and debugging of IL programs. The Siemens STL nesting stack and accumulator shifts follow related but distinct rules that must be learned separately.

### Related Topics

- Instruction list and statement list fundamentals
- Function block invocation and parameter passing in IL
- Siemens STL status word, RLO, and first check bit
- Translating IL to Structured Text and Ladder Diagram
- Debugging IL programs with online monitoring and single-step execution
- Sequential Function Chart (SFC) steps, transitions, and actions