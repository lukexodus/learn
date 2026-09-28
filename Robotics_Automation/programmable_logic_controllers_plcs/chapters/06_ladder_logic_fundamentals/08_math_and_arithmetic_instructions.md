## Math and Arithmetic Instructions


### Overview

Arithmetic instructions are function-block or expression-based elements in ladder logic that perform numerical calculations on integer and floating-point data — addition, subtraction, multiplication, division, and related mathematical operations. While Ladder Diagram is fundamentally a Boolean/relay-oriented language, virtually all industrial PLC platforms extend it with arithmetic instructions to support tasks such as scaling analog signals, computing derived process values, accumulating totals, and performing setpoint calculations, without requiring a switch to Structured Text for every numerical operation.

### Standard Arithmetic Operations

| Operation | Symbol/Mnemonic | Equation | Common Naming Variants |
| --- | --- | --- | --- |
| Addition | `ADD` | $C = A + B$ | ADD |
| Subtraction | `SUB` | $C = A - B$ | SUB |
| Multiplication | `MUL` | $C = A \times B$ | MUL |
| Division | `DIV` | $C = A \div B$ | DIV |
| Modulo | `MOD` | $C = A \bmod B$ | MOD |
| Square Root | `SQRT` | $C = \sqrt{A}$ | SQRT |
| Negate | `NEG` | $C = -A$ | NEG |

**Key Points**

- Most platforms implement these as instruction blocks with defined input operands and a destination output, graphically similar in form to comparison instructions, occupying a position within the rung's logic path with an enable condition on the left and the instruction executing when that condition is `TRUE`.
- Some platforms provide compound or specialized math instructions beyond the basic set, such as trigonometric functions (`SIN`, `COS`, `TAN`), exponentiation (`EXPT`), logarithms (`LN`, `LOG`), and absolute value (`ABS`), particularly on platforms with strong Structured Text integration where these map to standard IEC 61131-3 library functions.

### Graphical Representation

**Typical Ladder Rendering**



```
—| |———[ADD: A, B, Dest]———————
 EnableCalc
```

Equivalent to: `IF EnableCalc THEN Dest := A + B; END_IF;`

**Chained Calculation Example**



```
—| |———[SUB: RawValue, Offset, Temp1]———[MUL: Temp1, ScaleFactor, EngUnits]———
 UpdateEnable
```

Equivalent to: `IF UpdateEnable THEN Temp1 := RawValue - Offset; EngUnits := Temp1 * ScaleFactor; END_IF;`

### Data Type Considerations

**Key Points**

- Arithmetic instructions operate differently depending on the declared data type of their operands: integer types (`INT`, `DINT`, `UDINT`) perform integer arithmetic where division truncates or rounds toward zero (implementation-dependent) and cannot represent fractional results, while floating-point types (`REAL`, `LREAL`) retain fractional precision.
- Mixing integer and floating-point operands in a single instruction typically requires either implicit type promotion (supported on some platforms, where the integer is automatically converted to floating-point for the operation) or an explicit conversion instruction (e.g., `INT_TO_REAL`, `DINT_TO_REAL`); relying on undocumented implicit conversion behavior across platforms is not advisable. [Inference — verify implicit conversion rules against the target platform's documentation]
- Integer overflow — where a calculation's true mathematical result exceeds the maximum (or falls below the minimum) representable value for the destination data type — can produce silently incorrect results (wraparound) on some platforms, or a runtime fault/overflow flag on others; the specific behavior is platform- and configuration-dependent. [Inference — verify overflow handling behavior in target platform documentation]

### Division by Zero

**Key Points**

- Division (`DIV`) by an operand value of zero is undefined and represents one of the most common runtime fault conditions in ladder arithmetic. Platform behavior on division-by-zero varies: some trigger a runtime fault that halts or faults the controller, others return a defined error value (e.g., a special floating-point representation for infinity or "not-a-number" on `REAL` types), and some set a dedicated math-status/error bit that the program is expected to check.
- Because of this variability, well-designed arithmetic logic guards division operations with an explicit check that the divisor is non-zero before executing the division, typically using a comparison instruction in series ahead of the `DIV` instruction's enable condition, or by substituting a safe default (e.g., a minimum divisor floor) when the input could legitimately be zero (e.g., a calculated rate based on elapsed time that could be zero on the very first scan). [Inference — general defensive-programming practice, platform behavior itself is vendor-specific]

**Example: Guarded Division**



```
—| |——[NE: Divisor, 0]———[DIV: Numerator, Divisor, Result]———
 EnableCalc
```

`Result` is only computed when `Divisor` is confirmed non-zero, preventing the fault or undefined-value condition that an unguarded division could produce.

### Practical Applications

**Analog Signal Scaling**

Converting a raw analog input (e.g., a 0–32767 counts range from a 0–10V analog input card) into an engineering-unit value:



```
—| |———[SUB: RawCounts, ZeroOffset, Temp]———[MUL: Temp, ScaleFactor, PressurePSI]———
 AlwaysOn
```

Where `ScaleFactor = (EngineeringSpan / RawSpan)`, computed once during commissioning or configuration.

**Rate/Totalization Calculation**



```
—| |———[SUB: CurrentCount, PreviousCount, DeltaCount]———[DIV: DeltaCount, ScanInterval, FlowRate]———
 CalcTrigger
```

Computing an instantaneous flow rate or production rate by dividing a change in accumulated count by the elapsed time interval.

**Setpoint Ramping/Calculation**

Arithmetic instructions are used to implement ramp calculations, PID setpoint pre-processing, and derived alarm thresholds (e.g., `HighAlarmSetpoint := NormalSetpoint + AlarmMargin`).

### Order of Operations in Chained Ladder Instructions

**Key Points**

- Unlike a single Structured Text expression, where operator precedence (multiplication/division before addition/subtraction, parenthetical grouping) is resolved automatically by the language parser, chained arithmetic instructions in Ladder Diagram execute strictly in the left-to-right sequence they are physically placed on the rung, with each instruction's result typically stored in an explicit intermediate variable consumed by the next instruction.
- This means the logical "order of operations" in ladder arithmetic is entirely determined by the programmer's explicit instruction sequence and intermediate variable usage, not by any implied mathematical precedence — a potential source of calculation errors if the intended formula's precedence is not correctly decomposed into the correct instruction order.

### Diagram: Guarded Division and Scaling Flow

```mermaid
flowchart TD
    A[Raw Analog Input] --> B[SUB: Subtract Zero Offset]
    B --> C[MUL: Apply Scale Factor]
    C --> D[Engineering Unit Value]
    E[Divisor Value] --> F{NE: Divisor <> 0?}
    F -->|TRUE| G[DIV: Execute Division]
    F -->|FALSE| H[Skip Division / Use Default]
    G --> I[Result]
    H --> I
```

### Common Errors and Pitfalls

**Key Points**

- **Unguarded division**: Failing to check for a zero divisor before a `DIV` instruction is one of the most frequent causes of unexpected PLC faults in arithmetic-heavy logic.
- **Integer division truncation**: Expecting a fractional result from dividing two integer-typed operands, when the platform's integer division truncates or rounds, can silently produce incorrect results (e.g., `7 / 2` yielding `3` rather than `3.5` when both operands are `INT`).
- **Silent overflow/wraparound**: Failing to size destination variables adequately for the expected range of accumulated or calculated values can produce silently wrapped-around results on platforms that do not fault on overflow.
- **Incorrect instruction ordering for multi-step formulas**: Decomposing a mathematical formula into chained ladder instructions in the wrong order (not respecting the formula's true precedence) produces a calculation that does not match the intended equation.
- **Mixing data types without explicit conversion**: Relying on assumed implicit type promotion between integer and floating-point operands across different platforms can behave inconsistently; explicit conversion instructions are the more portable practice. [Inference — portability best practice]

**Next Steps**

- Comparison Instructions
- Analog Signal Scaling and Engineering Unit Conversion
- Data Types and Type Conversion in IEC 61131-3
- Structured Text (ST) Language Fundamentals
- PID Control Function Blocks
- Move and Data Manipulation Instructions