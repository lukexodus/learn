## Arithmetic Instructions


### Overview

Arithmetic instructions let a PLC program perform numeric calculations on data held in tags, registers, or data blocks. They cover addition, subtraction, multiplication, division, modulo, negation, absolute value, square root, exponentiation, and compound expressions. They are used to scale analog signals into engineering units, totalize flow, compute averages and percentages, convert time units, and calculate setpoints.

Arithmetic in a PLC differs from ordinary calculator math in several ways:

- Every operand has a fixed-width data type, so the result can overflow or lose precision.
- Instructions run once per program scan when enabled, so a rung or block that stays true repeats its calculation on every scan.
- Integer and floating-point math behave differently (truncation, rounding, precision).
- Error handling (overflow, divide by zero, invalid operations) varies by vendor and firmware.

**Key Points**

- Choose the data type before the instruction. Range and precision depend on it.
- Integer division truncates and discards the remainder. Use MOD to retrieve it.
- Multiply before dividing when using integers, and widen the result type to avoid overflow.
- A true rung re-executes arithmetic every scan, so use edge-triggered (one-shot) execution for accumulating operations.
- Always guard division against a zero divisor.
- Behavior on overflow and errors is platform-dependent. Verify it in the vendor documentation for the target controller and firmware.

---

### Numeric Data Types and Ranges

The data type of the operands and destination determines the valid range and precision.

| Type | Width | Range | Notes |
| --- | --- | --- | --- |
| SINT | 8-bit signed | -128 to 127 | Small counters, indices |
| INT | 16-bit signed | -32,768 to 32,767 | Common for raw analog values |
| DINT | 32-bit signed | -2,147,483,648 to 2,147,483,647 | Preferred for intermediate integer math |
| LINT | 64-bit signed | ≈ ±9.22 × 10^18 | Not supported on all platforms |
| USINT / UINT / UDINT | 8/16/32-bit unsigned | 0 to 255 / 65,535 / 4,294,967,295 | No negative values |
| REAL | 32-bit IEEE 754 | ≈ ±1.18 × 10^-38 to ±3.40 × 10^38 | About 7 significant decimal digits |
| LREAL | 64-bit IEEE 754 | ≈ ±2.23 × 10^-308 to ±1.80 × 10^308 | About 15–16 significant decimal digits |

The 16-bit signed range follows from two's complement representation:

$$-2^{15} \le x \le 2^{15}-1$$

A 32-bit REAL has a 24-bit significand, so it represents every integer exactly only up to $2^{24} = 16{,}777{,}216$. Beyond that, adding small increments can silently have no effect (see the totalizer pitfall below).

---

### Core Arithmetic Instructions

| Operation | Generic Form | Result | Typical Use |
| --- | --- | --- | --- |
| Add | $Dest = A + B$ | Sum | Totals, offsets |
| Subtract | $Dest = A - B$ | Difference | Error = Setpoint − PV |
| Multiply | $Dest = A \times B$ | Product | Scaling, rate × time |
| Divide | $Dest = A \div B$ | Quotient (integer: truncated) | Averages, ratios |
| Modulo | $Dest = A \bmod B$ | Remainder | Cyclic counters, time conversion |
| Negate | $Dest = -A$ | Sign change | Direction reversal |
| Absolute value | $Dest = \lvert A \rvert$ | Magnitude | Deviation checks |
| Square root | $Dest = \sqrt{A}$ | REAL result | Flow from differential pressure |
| Exponent | $Dest = A^{B}$ | REAL result | Curve fitting, nonlinear scaling |
| Increment / Decrement | $Dest = Dest \pm 1$ | Counter step | Siemens INC/DEC and similar |
| Compute / Calculate | $Dest = f(\text{expression})$ | Result of a multi-operator expression | Formulas |

#### Integer Division and Modulo

For integer operands, division discards the fractional part. IEC 61131-3 defines integer division as truncation toward zero:

$$7 \div 2 = 3, \qquad -7 \div 2 = -3$$

The modulo (remainder) relationship is:

$$A \bmod B = A - \left(\frac{A}{B}\right)_{\text{trunc}} \times B$$

For $A = 17$ and $B = 5$, the quotient is 3 and $17 \bmod 5 = 2$. IEC 61131-3 specifies that $A \bmod 0$ returns 0. Other platforms may differ, so verify.

---

### Instruction Block Anatomy

An arithmetic instruction is a block with enable and operand connections.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 270" width="560" height="270" font-family="monospace" font-size="13">
<text x="10" y="22" font-weight="bold">ADD Function Block (svg_diagram)</text>
<rect x="190" y="45" width="180" height="170" fill="#f4f6f8" stroke="#333" stroke-width="2" />
<text x="258" y="75" font-weight="bold">ADD</text>
<line x1="120" y1="95" x2="190" y2="95" stroke="#333" stroke-width="2" />
<line x1="120" y1="135" x2="190" y2="135" stroke="#333" stroke-width="2" />
<line x1="120" y1="175" x2="190" y2="175" stroke="#333" stroke-width="2" />
<line x1="370" y1="95" x2="440" y2="95" stroke="#333" stroke-width="2" />
<line x1="370" y1="175" x2="440" y2="175" stroke="#333" stroke-width="2" />
<text x="196" y="100">EN</text>
<text x="196" y="140">IN1</text>
<text x="196" y="180">IN2</text>
<text x="318" y="100">ENO</text>
<text x="326" y="180">OUT</text>
<text x="20" y="100">Rung / enable</text>
<text x="20" y="140">Operand A</text>
<text x="20" y="180">Operand B</text>
<text x="446" y="100">Success flag</text>
<text x="446" y="180">Result</text>
<text x="140" y="245">OUT = IN1 + IN2 when EN = TRUE</text>
</svg>

The execution logic follows this pattern on most platforms:

```mermaid
flowchart TD
    A["EN condition evaluated"] -->|FALSE| B["OUT unchanged, ENO = FALSE"]
    A -->|TRUE| C["Read IN1 and IN2"]
    C --> D["Apply type conversion if required"]
    D --> E["Compute result"]
    E --> F{"Overflow, divide by zero, or invalid operation?"}
    F -->|No| G["Write OUT, ENO = TRUE"]
    F -->|Yes| H["Set error or status flag, ENO = FALSE or fault"]
```

When the enable condition is false, the destination generally keeps its previous value. The result is not zeroed. [Inference: this holds for most mainstream platforms, but verify per controller.]

---

### Vendor and Language Implementations

#### Instruction Name Mapping

| Function | Rockwell Logix 5000 | Siemens TIA Portal (S7-1200/1500) | IEC 61131-3 / CODESYS (ST) |
| --- | --- | --- | --- |
| Add | ADD | ADD | `+` or `ADD()` |
| Subtract | SUB | SUB | `-` or `SUB()` |
| Multiply | MUL | MUL | `*` or `MUL()` |
| Divide | DIV | DIV | `/` or `DIV()` |
| Modulo | MOD | MOD | `MOD` |
| Negate | NEG | NEG | `-x` |
| Absolute value | ABS | ABS | `ABS()` |
| Square root | SQR | SQRT | `SQRT()` |
| Square | (use MUL or XPY) | SQR | `x*x` |
| Power | XPY | EXPT | `**` or `EXPT()` |
| Expression | CPT | CALCULATE | Native expressions |
| Increment/Decrement | ADD/SUB with 1 | INC / DEC | `x := x + 1` |

Note that "SQR" means square root in Rockwell but square in Siemens. Check the instruction name against the vendor manual.

#### Siemens Notes

- ADD and MUL accept more than two inputs (extensible inputs) in S7-1200/1500.
- `ENO` goes FALSE when the operation fails, for example on overflow.
- Inputs generally must be compatible types, and OUT must be wide enough for the result.

#### Rockwell Notes

- CPT evaluates a full expression into one destination. It is more flexible than chaining individual instructions, but it typically executes more slowly. [Inference: benchmark on the target controller.]
- Overflow and status-flag behavior depends on the controller family and firmware revision. Consult the General Instructions Reference for the version in use.

#### IEC 61131-3 Structured Text Operator Precedence

From highest to lowest:

1. Parentheses `( )`
2. Function calls
3. Exponentiation `**`
4. Unary negation and `NOT`
5. `*`, `/`, `MOD`
6. `+`, `-`

Use parentheses to make intent explicit.

---

### Overflow, Underflow, and Error Handling

**Integer overflow** occurs when a result exceeds the destination type's range.

$$32{,}000 + 1{,}000 = 33{,}000 > 32{,}767 \quad (\text{INT overflow})$$

Depending on the platform, the result may wrap around (two's complement), saturate, or trigger an error flag or fault. [Inference: many IEC runtimes wrap silently without any indication unless overflow checking is enabled.] Never assume. Verify the actual behavior on the target platform.

**Divide by zero:**

- Integer: typically sets an error flag, sets ENO to FALSE, or may fault the controller, depending on platform.
- REAL: may produce ±Infinity or NaN (Not a Number) following IEEE 754, which then propagates through later calculations.

**Invalid real operations**, such as `SQRT` of a negative number or `LN` of a non-positive number, typically produce NaN or an error.

#### Defensive Patterns

```pascal
// Safe divide: guard against a zero divisor
IF Divisor <> 0.0 THEN
    Quotient := Dividend / Divisor;
    DivOk := TRUE;
ELSE
    Quotient := 0.0;     // defined fallback value
    DivOk := FALSE;      // flag for alarm or diagnostics
END_IF;

// Safe square root: clamp negative inputs
IF Value >= 0.0 THEN
    Root := SQRT(Value);
ELSE
    Root := 0.0;
END_IF;
```

Prevent overflow by widening types before the operation:

```pascal
// Raw INT values are converted to DINT before multiplying
Product_DINT := INT_TO_DINT(Raw_INT) * 100;
```

---

### Mixed Data Types and Conversion

- Mixing integer and REAL operands is handled differently by each platform. Some convert implicitly, and others require explicit conversion.
- Converting REAL to integer may round to nearest or truncate, depending on the conversion method. IEC defines `REAL_TO_INT` as rounding and `TRUNC` as truncation toward zero. [Inference: verify on each runtime.]
- Convert to REAL before dividing when a fractional result is needed.

```pascal
// Integer division loses the fraction
Result_DINT := 7 / 2;                       // 3

// REAL division preserves it
Result_REAL := DINT_TO_REAL(7) / 2.0;       // 3.5
```

---

### Execution Timing and Edge-Triggering

An arithmetic instruction in a ladder rung executes on every scan while the rung condition is true. A "one-shot" (edge-triggered) instruction produces a single-scan pulse on a false-to-true transition. Platforms provide this as ONS/OSR (Rockwell), P_TRIG or edge-memory bits (Siemens), and `R_TRIG` (IEC).

Without a one-shot, an incrementing instruction runs once per scan:

$$\text{Increments per second} = \frac{1}{t_{scan}}$$

With a 10 ms scan, an ungated `Count := Count + 1` adds 100 per second while the rung is true.

Ladder logic example (text representation):

```text
Rung 0:  Part_Sensor ---[ONS]---[ADD  Source A: Part_Count
                                      Source B: 1
                                      Dest:     Part_Count]---
```

Structured Text equivalent:

```pascal
PartTrig(CLK := Part_Sensor);      // R_TRIG instance
IF PartTrig.Q THEN
    Part_Count := Part_Count + 1;
END_IF;
```

---

### Practical Example 1: Analog Scaling

Scaling converts raw analog input counts into engineering units using linear interpolation:

$$Y = \frac{(X - X_{min})\,(Y_{max} - Y_{min})}{X_{max} - X_{min}} + Y_{min}$$

Where $X$ is the raw value, $X_{min}$ and $X_{max}$ are the raw range limits, and $Y_{min}$ and $Y_{max}$ are the engineering-unit limits.

For a Siemens-style analog input normalized to 0–27648 and scaled to 0.0–100.0 %:

```pascal
// Raw_AI : INT (0..27648), Level_Pct : REAL (0.0..100.0)
Level_Pct := (INT_TO_REAL(Raw_AI) * 100.0) / 27648.0;
```

**Output** (Raw_AI = 13824):

$$Y = \frac{13824 \times 100.0}{27648} = 50.0\ \%$$

If only integers are used, the multiplication must happen first, and in a wider type:

$$13824 \times 100 = 1{,}382{,}400 > 32{,}767$$

This overflows INT, so it needs DINT. If the division happens first, integer truncation gives $13824 \div 27648 = 0$, which destroys the result.

For a 4–20 mA signal mapped to the same raw range, the loop current is:

$$I_{mA} = 4 + \frac{Raw \times 16}{27648}$$

At Raw = 13824, $I = 4 + 8 = 12\ \text{mA}$.

---

### Practical Example 2: Average of Multiple Values

```pascal
// Four temperature inputs in degrees C, REAL
Avg_Temp := (Temp1 + Temp2 + Temp3 + Temp4) / 4.0;
```

**Output** (22.0, 23.0, 21.5, 22.5):

$$\frac{22.0 + 23.0 + 21.5 + 22.5}{4} = 22.25\ ^\circ\text{C}$$



---

### Practical Example 3: Seconds to Hours, Minutes, Seconds

This uses integer division and MOD together:

```pascal
// Total_Sec : DINT
Hours   := Total_Sec / 3600;
Rem_Sec := Total_Sec MOD 3600;
Minutes := Rem_Sec / 60;
Seconds := Rem_Sec MOD 60;
```

**Output** (Total_Sec = 12345):

| Step | Calculation | Result |
| --- | --- | --- |
| Hours | $12345 \div 3600$ (truncated) | 3 |
| Remainder | $12345 \bmod 3600$ | 1545 |
| Minutes | $1545 \div 60$ (truncated) | 25 |
| Seconds | $1545 \bmod 60$ | 45 |

Result: 03:25:45.

---

### Practical Example 4: Percentage Calculation

```pascal
// Parts_Good, Parts_Total : DINT
IF Parts_Total > 0 THEN
    Yield_Pct := (DINT_TO_REAL(Parts_Good) * 100.0) / DINT_TO_REAL(Parts_Total);
END_IF;
```

**Output** (Good = 953, Total = 1000): $Yield = 95.3\ \%$.

---

### Practical Example 5: Compute Instruction Expression

A Rockwell-style CPT performing the scaling calculation in one instruction:

```text
CPT
  Dest:        Level_Pct
  Expression:  (Raw_AI * 100.0) / 27648.0
```

Equivalent with discrete instructions:

```text
MUL  Source A: Raw_AI    Source B: 100.0   Dest: Temp_Mul
DIV  Source A: Temp_Mul  Source B: 27648.0 Dest: Level_Pct
```

CPT is more compact and readable. Discrete instructions can be easier to debug and monitor step by step.

---

### Practical Example 6: Totalizer and Floating-Point Precision

A flow totalizer integrates a rate over time. For a flow $Q$ in L/min and scan interval $\Delta t$ in seconds:

$$V_{n} = V_{n-1} + Q \times \frac{\Delta t}{60}$$

```pascal
// Flow_Lpm : REAL, ScanTime_s : REAL, Total_L : LREAL
Total_L := Total_L + REAL_TO_LREAL(Flow_Lpm * ScanTime_s / 60.0);
```

**Pitfall:** In a 32-bit REAL, once the total reaches $2^{24} = 16{,}777{,}216$, adding a small value such as 1.0 can leave the total unchanged because the increment is below the representable resolution:

$$16{,}777{,}216.0 + 1.0 = 16{,}777{,}216.0 \quad (\text{REAL})$$

Mitigations:

- Use LREAL (64-bit) for long-running accumulators.
- Accumulate in a scaled integer (for example DINT in milliliters) and convert for display.
- Roll over into a secondary "thousands" counter periodically.

---

### Rounding and Truncation Strategies

| Goal | Technique |
| --- | --- |
| Truncate toward zero | Integer division, or the TRUNC function |
| Round to nearest (positive values) | Add half the divisor before integer division |
| Round REAL to nearest integer | `REAL_TO_INT()` (verify tie-breaking on the platform) |

Rounded integer division for positive values, which avoids a floating-point conversion:

$$\text{Rounded} = \frac{A + \lfloor B/2 \rfloor}{B}$$

Example: $\dfrac{17 + 2}{5} = 3$ (the exact value 3.4 rounds to 3), and $\dfrac{18 + 2}{5} = 4$ (the exact value 3.6 rounds to 4).

---

### Best Practices

- **Pick the widest practical intermediate type.** Use DINT for integer intermediates and LREAL for long accumulations.
- **Multiply before dividing** in integer math, after confirming that the product cannot overflow.
- **Guard every divisor** that can reach zero, including values computed from sensors.
- **Use one-shots for accumulation.** Any instruction that adds to its own destination needs edge control.
- **Keep scaling constants in named tags or constants,** not as magic numbers buried in expressions.
- **Clamp results** with MIN, MAX, or LIMIT before sending them to analog outputs or setpoints.
- **Check for NaN and Infinity** after REAL calculations that use external inputs.
- **Document units** in tag names or comments (for example `Flow_Lpm`, `Temp_degC`).
- **Prefer REAL for physical quantities and integers for counters,** unless range or precision requires otherwise.
- **Test boundary values:** zero, maximum, minimum, and negative inputs.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Fix |
| --- | --- | --- |
| Scaled value always 0 | Division performed before multiplication in integers | Multiply first, or convert to REAL |
| Value wraps to a large negative number | INT overflow | Use DINT, or check range before the operation |
| Counter increments rapidly | No one-shot on the incrementing instruction | Add edge detection |
| Result stuck at a value | Rung false, so the instruction is not executing | Check the enable condition or ENO |
| Controller fault or error flag on divide | Divisor equals zero | Add a divisor guard |
| NaN or Infinity in a tag | REAL divide by zero or invalid square root | Validate inputs, clamp, and reset |
| Totalizer stops increasing | REAL precision limit | Use LREAL or scaled integer accumulation |
| Off-by-one in averages or percentages | Integer truncation | Convert to REAL or use rounded division |
| Wrong result with mixed types | Implicit conversion rules differ by platform | Convert explicitly |

---

### Practice Problems

1. A 16-bit raw count of 20000 must be scaled to 0–200 psi over a raw range of 0–27648. Write the REAL calculation and give the result.
2. A DINT holds 100,000 elapsed seconds. Convert it to days, hours, minutes, and seconds using `/` and `MOD`.
3. Explain why `Result_INT := (A / B) * 100` gives a poor percentage for $A = 3$, $B = 4$, and rewrite it correctly.
4. Add a divide-by-zero guard and a one-shot to an instruction that computes a running average of N samples.

**Answers (summary):**

1. $Y = \dfrac{20000 \times 200.0}{27648} \approx 144.68\ \text{psi}$.
2. Days = 100000 / 86400 = 1; remainder 13600; hours = 3; remainder 2800; minutes = 46; seconds = 40. Result: 1 d 03:46:40.
3. $3 \div 4 = 0$ in integer math, so the result is 0. Correct form: `(A * 100) / B` gives 75, assuming no overflow.
4. Gate the calculation with `IF N > 0 THEN` and trigger it from an `R_TRIG` pulse.

---

**Conclusion**

Arithmetic instructions are the foundation of data manipulation in a PLC program. Using them reliably depends on matching data types to the required range and precision, ordering operations so that integer truncation and overflow do not corrupt results, guarding against invalid operations, and controlling when instructions execute within the scan. Platform-specific behavior for overflow, divide by zero, rounding, and implicit conversion varies, so always confirm it in the documentation and by testing on the target controller.

**Related Topics**

- Data types and implicit/explicit type conversion (INT, DINT, REAL, LREAL)
- Move, copy, and data transfer instructions
- Comparison instructions (EQU, GRT, LES, LIM)
- Scaling and normalization instructions (SCL, SCP, NORM_X, SCALE_X)
- Trigonometric, logarithmic, and exponential math functions
- Bitwise logical instructions (AND, OR, XOR, NOT) and shift/rotate
- Min/Max/Limit and clamping functions
- PID control math and scaled integer arithmetic
- Floating-point error, NaN handling, and numerical stability
- Math status flags, ENO handling, and fault routines