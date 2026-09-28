## Comparison Instructions


### Overview

Comparison instructions are Boolean-producing elements in ladder logic that evaluate the relationship between two numerical values — commonly a variable against a constant, or a variable against another variable — and output `TRUE` or `FALSE` based on the result. Unlike simple contacts, which read a single Boolean bit directly, comparison instructions compute a Boolean result from an arithmetic relational test, making them the primary mechanism for incorporating analog values, counter/timer accumulations, and general integer or floating-point logic into rung-based control.

### Standard Comparison Operators

IEC 61131-3 and most vendor implementations provide the following relational comparison instructions, typically represented as function-like blocks embedded within a rung, evaluating to a single Boolean output that behaves like a contact for the remainder of the rung's logic path.

| Instruction | Symbol/Mnemonic | Relational Test | Common Naming Variants |
| --- | --- | --- | --- |
| Equal | `EQ` | $A = B$ | EQU, `==` (ST) |
| Not Equal | `NE` | $A \neq B$ | NEQ, `<>` (ST) |
| Greater Than | `GT` | $A > B$ | GRT |
| Greater Than or Equal | `GE` | $A \geq B$ | GEQ |
| Less Than | `LT` | $A < B$ | LES |
| Less Than or Equal | `LE` | $A \leq B$ | LEQ |

**Key Points**

- Comparison instructions are placed on a rung in the position a contact would normally occupy, and their Boolean result participates in series/parallel logic exactly as a contact's state would.
- Both operands must generally be of compatible data types (e.g., both `INT`, both `REAL`) or types the platform explicitly supports implicit conversion between; comparing incompatible types (e.g., a `REAL` against a `STRING`) is typically a compile-time error, though some platforms provide explicit type-conversion instructions to bridge otherwise incompatible comparisons. [Inference — type-compatibility rules vary by vendor/IDE]

### Graphical Representation

**Typical Ladder Rendering**



```
—[GT: A, B]———————————————————(  )—
                                    OverThreshold
```

Equivalent to: `OverThreshold := (A > B)`

**Range Comparison Example**

Combining two comparison instructions in series expresses a range/band test:



```
—[GE: TankLevel, LowSetpoint]——[LE: TankLevel, HighSetpoint]———(  )—
                                                                    LevelInBand
```

Equivalent to: `LevelInBand := (TankLevel >= LowSetpoint) AND (TankLevel <= HighSetpoint)`

### Practical Applications

**Analog Threshold / Alarm Detection**



```
—[GT: TankTemp, T#HighAlarmSP]———————————————(S)—
                                                   HighTempAlarm
```

A `REAL` or scaled `INT` value representing a process temperature is compared against a configured setpoint; exceeding it latches an alarm bit.

**Timer/Counter Accumulator Comparison**

While timers and counters have built-in `Q` (done) outputs based on their internal preset comparison, an explicit comparison instruction against a timer's `ET` or a counter's `CV` output allows for additional, independently configurable thresholds beyond the single built-in preset — for example, a warning threshold at 80% of a timer's preset duration:



```
—[GE: MyTimer.ET, WarningTime]————————————————(  )—
                                                    ApproachingTimeout
```

**Setpoint/Deadband Control**



```
—[LT: ProcessVar, (Setpoint - Deadband)]——————(  )—
                                                    CallForHeat
```

Comparison instructions are foundational to simple on/off (bang-bang) control schemes, where an output is driven based on whether a process variable has crossed above or below a setpoint, often with an additional deadband to prevent output chatter near the threshold.

### Equality Comparisons and Floating-Point Considerations

**Key Points**

- Exact equality comparison (`EQ`) between floating-point (`REAL`/`LREAL`) values is generally unreliable due to the nature of binary floating-point representation, where values computed via different arithmetic paths that are mathematically equal may differ by a small representational error. Comparing floating-point values for a range (e.g., `ABS(A - B) < Tolerance`) is generally preferred over direct equality testing when either operand originates from a calculation rather than a fixed literal. [Inference — standard floating-point numerical practice, applicable across programming environments generally, not PLC-specific]
- Equality comparisons on integer types (`INT`, `DINT`, etc.) do not suffer from this issue and are reliable for exact-match testing.

### Comparison Instructions in Structured Text Equivalents

While this topic addresses the graphical Ladder Diagram representation, the same relational operators map directly to Structured Text syntax used within action blocks, transitions, or embedded ST networks:

| Ladder Instruction | ST Operator |
| --- | --- |
| EQ | `=` |
| NE | `<>` |
| GT | `>` |
| GE | `>=` |
| LT | `<` |
| LE | `<=` |

`IF TankLevel >= LowSetpoint AND TankLevel <= HighSetpoint THEN LevelInBand := TRUE; END_IF;`

### Diagram: Comparison Instruction in a Control Rung

```mermaid
flowchart LR
    A[Analog Input: TankLevel] --> B{GE: TankLevel >= LowSP?}
    B -->|TRUE| C{LE: TankLevel <= HighSP?}
    B -->|FALSE| D[Rung FALSE: LevelInBand = FALSE]
    C -->|TRUE| E[Rung TRUE: LevelInBand = TRUE]
    C -->|FALSE| D
```

### Common Errors and Pitfalls

**Key Points**

- **Direct floating-point equality testing**: Using `EQ` on `REAL` values derived from calculations (rather than fixed literals) can produce unexpectedly `FALSE` results due to representational rounding error, even when the values are conceptually equal.
- **Mismatched data types**: Comparing a scaled integer (e.g., a raw analog input in the range 0–32767) directly against an engineering-unit setpoint (e.g., a `REAL` representing 0–100 PSI) without proper scaling produces logically meaningless results.
- **Boundary condition ambiguity**: Confusing strict (`GT`/`LT`) versus inclusive (`GE`/`LE`) comparisons at a critical threshold can cause off-by-one-scan or boundary-inclusion errors, particularly in alarm and setpoint logic where the exact behavior at the threshold value matters.
- **Missing deadband in threshold control**: Using a single, exact comparison for on/off control without a deadband can cause rapid output chatter when the process variable hovers near the threshold value, potentially causing excessive wear on the controlled device.

**Next Steps**

- Math and Arithmetic Instructions in Ladder Logic
- Analog Signal Scaling and Engineering Unit Conversion
- Up, Down, and Up/Down Counters
- On-Delay, Off-Delay, and Retentive Timers
- Structured Text (ST) Language Fundamentals
- Alarm and Setpoint Deadband Design Patterns