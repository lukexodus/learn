## Compute and Expression Instructions


### Overview

Compute and expression instructions let a PLC program evaluate an entire mathematical or logical formula in a single instruction or statement, instead of chaining individual arithmetic blocks (ADD, SUB, MUL, DIV) with temporary tags. The programmer writes a formula, and the controller evaluates operands, operators, and functions according to a defined precedence order and writes the result to one destination tag.

Common implementations include:

| Platform / Language | Instruction or Mechanism | Notes |
| --- | --- | --- |
| Rockwell Logix 5000 (Ladder) | CPT (Compute) | Expression string evaluated into a Destination |
| Rockwell Logix 5000 (Ladder) | CMP (Compare) | Boolean expression used as a rung condition |
| Siemens TIA Portal (LAD/FBD) | CALCULATE | Expression editor with up to a platform-defined number of inputs |
| Siemens TIA Portal (LAD/FBD) | Math functions with extensible inputs | ADD and MUL can accept several inputs |
| IEC 61131-3 Structured Text | Assignment statement `:=` | Native expressions with full operator set |
| CODESYS and other IEC runtimes | ST expressions, FBD operator blocks | Same precedence rules as the IEC standard |
| Mitsubishi / Omron / others | Vendor-specific compute or calculation instructions (for example CPS-type, FLT, or ST-in-ladder blocks) | [Unverified] Names and capabilities vary by family; consult the vendor manual |

**Key Points**

- One expression instruction can replace many discrete math blocks, which reduces rung count and temporary tags.
- Operator precedence determines evaluation order. Parentheses make intent explicit and are recommended.
- Data types of operands and the destination still govern range, precision, and conversion behavior.
- Expression instructions are evaluated on every scan while enabled. Use edge-triggering for accumulating operations.
- Execution time, overflow handling, and supported functions vary by platform and firmware. Verify against the vendor documentation.
- Debugging is harder with one monolithic expression than with discrete steps, because intermediate values are not visible.

---

### Concept: Expression Evaluation

An expression is a combination of operands (tags, constants), operators (+, −, ×, ÷, MOD, comparison, logical), and functions (SQRT, ABS, LN, SIN, and others) that reduces to a single value.

$$Dest = f(Operand_1, Operand_2, \ldots, Operand_n)$$

Evaluation proceeds in three conceptual stages:

1. **Parsing:** The expression is tokenized and ordered by operator precedence and associativity.
2. **Operand resolution and type handling:** Operand values are read, and any implicit or explicit type conversion is applied.
3. **Computation and storage:** The result is computed and written to the destination, converted to the destination type if required.

```mermaid
flowchart TD
    A["Rung or statement enabled"] -->|FALSE| B["Destination unchanged"]
    A -->|TRUE| C["Read operand values"]
    C --> D["Apply type conversion"]
    D --> E["Evaluate by precedence and associativity"]
    E --> F{"Overflow, divide by zero, or invalid function argument?"}
    F -->|No| G["Convert to destination type and write result"]
    F -->|Yes| H["Set error or status flag, behavior is platform-dependent"]
    G --> I["Result available to following logic"]
```

When the enable condition is false, the destination generally retains its previous value. [Inference: this is the common behavior, but confirm it for the target controller.]

---

### Operators and Functions

#### Arithmetic Operators

| Operator | Meaning | Example |
| --- | --- | --- |
| `+` | Addition | `A + B` |
| `-` | Subtraction or negation | `A - B`, `-A` |
| `*` | Multiplication | `A * B` |
| `/` | Division (integer operands truncate) | `A / B` |
| `MOD` | Remainder | `A MOD B` |
| `**` (IEC), `^` (Rockwell CPT) | Exponentiation | `A ** 2` |

The exponent operator symbol differs by platform. IEC 61131-3 Structured Text uses `**`, while Rockwell's CPT uses `^`. Check the manual before copying an expression between platforms.

#### Common Mathematical Functions

| Function | Result | Typical Use |
| --- | --- | --- |
| `ABS(x)` | $\lvert x \rvert$ | Deviation magnitude |
| `SQRT(x)` | $\sqrt{x}$ | Flow from differential pressure |
| `LN(x)`, `LOG(x)` | Natural / base-10 logarithm | Nonlinear sensors, decay curves |
| `EXP(x)` | $e^{x}$ | Exponential response |
| `SIN`, `COS`, `TAN` | Trigonometric (radians) | Geometry, motion profiles |
| `ASIN`, `ACOS`, `ATAN` | Inverse trigonometric | Angle computation |
| `TRUNC(x)` | Truncate toward zero | Remove fraction |
| `MIN`, `MAX`, `LIMIT` | Selection and clamping | Range limiting |

Function availability inside expression strings differs by platform. Some environments only allow a subset inside the CPT expression, and others implement the same function as a separate instruction block. [Unverified] Confirm the supported function list for the specific controller and firmware revision.

#### Comparison and Logical Operators

| Operator | Meaning |
| --- | --- |
| `=`, `<>` | Equal, not equal |
| `<`, `<=`, `>`, `>=` | Relational comparisons |
| `AND`, `OR`, `XOR`, `NOT` | Boolean or bitwise logic (depends on operand type) |

Boolean operators applied to integer operands typically act bitwise, while applied to BOOL operands they act logically.

---

### Operator Precedence and Associativity

Precedence determines which operations are performed first. The IEC 61131-3 precedence order for Structured Text, from highest to lowest, is:

| Priority | Operator |
| --- | --- |
| 1 (highest) | Parentheses `( )` |
| 2 | Function evaluation |
| 3 | Exponentiation `**` |
| 4 | Negation (unary `-`), complement `NOT` |
| 5 | `*`, `/`, `MOD` |
| 6 | `+`, `-` |
| 7 | Comparison `<`, `>`, `<=`, `>=` |
| 8 | Equality `=`, `<>` |
| 9 | Boolean AND |
| 10 | Boolean XOR |
| 11 (lowest) | Boolean OR |

Operators of equal precedence are evaluated left to right.

Vendor-specific expression engines may order operators differently, especially for exponentiation, negation, and logical operators. [Unverified] Always confirm against the platform manual, and use parentheses to remove ambiguity.

**Example** of precedence effects, with $A = 2$, $B = 3$, $C = 4$:

| Expression | Evaluation | Result |
| --- | --- | --- |
| `A + B * C` | $2 + (3 \times 4)$ | 14 |
| `(A + B) * C` | $(2 + 3) \times 4$ | 20 |
| `A - B - C` | $(2 - 3) - 4$ | -5 |
| `A * B / C` (integers) | $(2 \times 3) \div 4 = 6 \div 4$ | 1 |
| `A / C * B` (integers) | $(2 \div 4) \times 3 = 0 \times 3$ | 0 |

The last two rows show that the order of multiplication and division matters for integer operands because truncation occurs at each division.

---

### Instruction Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260" width="600" height="260" font-family="monospace" font-size="13">
<text x="10" y="22" font-weight="bold">CPT Compute Instruction (svg_diagram)</text>
<line x1="20" y1="120" x2="120" y2="120" stroke="#333" stroke-width="2" />
<text x="20" y="108">Enable rung</text>
<rect x="120" y="45" width="360" height="170" fill="#f4f6f8" stroke="#333" stroke-width="2" />
<text x="270" y="72" font-weight="bold">CPT</text>
<text x="135" y="105">Dest:</text>
<text x="200" y="105">Level_Pct</text>
<text x="135" y="140">Expression:</text>
<text x="135" y="165">(Raw_AI * 100.0) / 27648.0</text>
<line x1="480" y1="120" x2="570" y2="120" stroke="#333" stroke-width="2" />
<text x="485" y="108">Rung out</text>
<text x="120" y="245">Dest receives the evaluated result while the rung is true</text>
</svg>

Typical fields:

- **Destination:** Tag that receives the result. Its type determines how the result is converted and stored.
- **Expression:** Text formula built from tags, constants, operators, and permitted functions.
- **Status outputs:** Some platforms provide an enable-out (ENO), math status flags, or fault bits that indicate failure.

---

### Platform Implementations

#### Rockwell Logix 5000: CPT and CMP

CPT evaluates an expression and stores the result in the destination.

```text
CPT
  Dest:        Flow_Gpm
  Expression:  K_Factor * SQR(DP_Value)
```

Here `SQR` is the square root function in Rockwell's instruction set. Note that SQR means *square* on Siemens, so naming differs across vendors.

CMP evaluates a Boolean expression and acts as a rung condition:

```text
CMP  Expression: (Level_Pct > 80.0) AND (Pump_Run = 1)
```

Operational notes:

- Mixed integer and REAL operands are supported. The result is converted to the destination type.
- [Unverified] Rockwell documentation states that CPT and CMP execute slower and may use more memory than the equivalent discrete instructions. Benchmark on the target controller if scan time is critical.
- Floating-point and integer conversions follow the controller's rules, including rounding when storing a REAL result into an integer destination. Verify the rounding behavior for the firmware in use.

#### Siemens TIA Portal: CALCULATE

CALCULATE provides an expression field and a configurable number of inputs (IN1, IN2, and so on) referenced as variables in the expression.

```text
CALCULATE
  Expression:  OUT := (IN1 * IN2) / IN3
  IN1 := Raw_AI      IN2 := 100.0      IN3 := 27648.0
  OUT => Level_Pct
```

Notes:

- The data type of the instruction is selected, and the operands must be compatible with it.
- ENO is set to FALSE when the calculation fails, for example on overflow or an invalid operation.
- Mixed data type behavior depends on the selected type and conversion rules. [Unverified] Confirm in the TIA Portal documentation for the specific CPU and firmware.

#### IEC 61131-3 Structured Text

Structured Text uses ordinary assignment statements, so every expression is native syntax.

```pascal
Level_Pct := (INT_TO_REAL(Raw_AI) * 100.0) / 27648.0;

Flow_Lpm  := K_Factor * SQRT(DP_Value);

InRange   := (Temp_degC >= 18.0) AND (Temp_degC <= 26.0);
```

Structured Text is generally the clearest way to express complex formulas, and its operators and functions are standardized across compliant runtimes. Implicit conversion rules still vary, so explicit conversion functions (`INT_TO_REAL`, `DINT_TO_LREAL`, and similar) are recommended.

#### Ladder-in-ST Mixed Approach

Many projects keep rung-level control logic in ladder and call a Structured Text routine or function block for calculation-heavy logic. This isolates formulas in readable, testable code.

---

### Type Handling Inside Expressions

An expression can mix types, so the result depends on how the platform converts operands.

| Situation | Typical Outcome | Recommendation |
| --- | --- | --- |
| All operands integer | Integer arithmetic with truncating division | Widen to DINT, or convert to REAL |
| Any REAL operand | Often promoted to floating point [Inference: platform-dependent] | Convert explicitly |
| REAL result into integer destination | Converted by rounding or truncation, platform-dependent | Use an explicit rounding or truncation function |
| Result exceeds destination range | Wrap, saturate, or fault, platform-dependent | Use a destination type with sufficient range |

**Example:**

```pascal
// Raw : INT, Result : REAL
Result := Raw * 100 / 27648;          // integer math: Raw * 100 may overflow INT
Result := INT_TO_REAL(Raw) * 100.0 / 27648.0;   // preferred
```

For $Raw = 13824$, the first form computes $13824 \times 100 = 1{,}382{,}400$, which exceeds the INT maximum of $32{,}767$. The behavior (wrap, saturate, or fault) depends on the platform. The second form yields:

$$\frac{13824.0 \times 100.0}{27648.0} = 50.0$$



---

### Practical Example 1: Linear Scaling

The linear scaling equation maps a raw range to an engineering range:

$$Y = \frac{(X - X_{min})(Y_{max} - Y_{min})}{X_{max} - X_{min}} + Y_{min}$$

Structured Text implementation:

```pascal
Eng_Value := ((Raw - Raw_Min) * (Eng_Max - Eng_Min)) / (Raw_Max - Raw_Min) + Eng_Min;
```

**Output** for Raw = 20000, Raw_Min = 0, Raw_Max = 27648, Eng_Min = 0.0, Eng_Max = 200.0 (all as REAL):

$$Y = \frac{20000 \times 200.0}{27648} \approx 144.68$$

Add a guard so the divisor cannot be zero:

```pascal
IF (Raw_Max - Raw_Min) <> 0.0 THEN
    Eng_Value := ((Raw - Raw_Min) * (Eng_Max - Eng_Min)) / (Raw_Max - Raw_Min) + Eng_Min;
END_IF;
```

---

### Practical Example 2: Flow from Differential Pressure

For a differential-pressure flow meter, flow is proportional to the square root of the differential pressure:

$$Q = K \sqrt{\Delta P}$$

```pascal
IF DP_Value >= 0.0 THEN
    Flow_Lpm := K_Factor * SQRT(DP_Value);
ELSE
    Flow_Lpm := 0.0;      // clamp invalid negative input
END_IF;
```

**Output** for $K = 12.5$ and $\Delta P = 16.0$: $Q = 12.5 \times 4.0 = 50.0$ L/min.

---

### Practical Example 3: Thermistor-Style Nonlinear Conversion

The Steinhart–Hart equation relates thermistor resistance to temperature. In its commonly used form:

$$\frac{1}{T} = A + B\,\ln(R) + C\,\bigl(\ln(R)\bigr)^3$$

where $T$ is in kelvin and $R$ is resistance in ohms. Coefficients $A$, $B$, and $C$ come from the thermistor datasheet.

```pascal
IF R_Ohms > 0.0 THEN
    LnR    := LN(R_Ohms);
    InvT   := Coef_A + Coef_B * LnR + Coef_C * LnR * LnR * LnR;
    IF InvT > 0.0 THEN
        Temp_degC := (1.0 / InvT) - 273.15;
    END_IF;
END_IF;
```

Splitting the calculation across `LnR` and `InvT` improves readability and allows each intermediate value to be monitored online.

---

### Practical Example 4: Weighted Average and Rate of Change

Weighted average of two sensor readings:

$$V = w \cdot V_1 + (1 - w)\cdot V_2$$

```pascal
Blend_Value := Weight * Sensor_A + (1.0 - Weight) * Sensor_B;
```

Rate of change between two samples:

$$\frac{dV}{dt} \approx \frac{V_n - V_{n-1}}{\Delta t}$$

```pascal
IF Delta_t > 0.0 THEN
    Rate := (Value_Now - Value_Prev) / Delta_t;
END_IF;
Value_Prev := Value_Now;
```

---

### Practical Example 5: First-Order Filter

A first-order low-pass (exponential) filter smooths noisy signals:

$$y_n = y_{n-1} + \alpha\,(x_n - y_{n-1}), \qquad 0 < \alpha \le 1$$

```pascal
Filtered := Filtered + Alpha * (Raw_Value - Filtered);
```

A smaller $\alpha$ gives stronger smoothing and slower response. This statement updates its own destination, so it must run at a **fixed, known interval** (for example in a periodic task) for $\alpha$ to have a consistent time constant. If the code runs every scan and scan time varies, the filter behavior changes with scan time. [Inference: a time-based form using $\alpha = \Delta t / (\tau + \Delta t)$ is more robust when scan time varies.]

---

### Practical Example 6: Boolean and Mixed Expressions

A single expression can combine comparisons and logic:

```pascal
Start_Permit := (Tank_Level > 20.0) AND (Pump_Fault = FALSE) AND NOT E_Stop_Active;
```

In Rockwell ladder, the same logic can be placed in a CMP instruction so it acts as a rung condition:

```text
CMP  Expression: (Tank_Level > 20.0) AND (Pump_Fault = 0)
```

---

### Execution Timing and Scan Considerations

An expression instruction runs on every scan while its enable condition is true. This matters for self-referencing formulas.

| Formula | Behavior if executed every scan |
| --- | --- |
| `Count := Count + 1` | Increments once per scan, not once per event |
| `Total := Total + Flow * dt` | Accumulates correctly only if `dt` matches the actual execution interval |
| `Filtered := Filtered + Alpha * (Raw - Filtered)` | Time constant depends on execution interval |

Approximate execution frequency:

$$f_{exec} = \frac{1}{t_{scan}}$$

Use one-shots (ONS, `R_TRIG`) for event-based calculations, and use periodic tasks (fixed-interval tasks or timed organization blocks) for time-based calculations.

```pascal
Trig(CLK := Part_Sensor);
IF Trig.Q THEN
    Part_Count := Part_Count + 1;
END_IF;
```

---

### Compute vs. Discrete Instructions

| Criterion | Compute / Expression | Discrete Math Blocks |
| --- | --- | --- |
| Rung count | Fewer | More |
| Temporary tags | Fewer | Often several |
| Readability for simple formulas | Good | Good |
| Readability for long formulas | Can be dense | Step-by-step, easier to follow |
| Online debugging of intermediates | Difficult | Easy, each step has its own tag |
| Execution speed | [Unverified] Often slower on some platforms | Typically faster |
| Function support | Platform-dependent subset | Per-instruction |
| Maintenance by less experienced staff | Needs care with precedence | Often more approachable |

A practical compromise is to split long formulas into logically named intermediate terms, each in its own expression.

---

### Best Practices

- **Use parentheses liberally** to make evaluation order explicit regardless of platform precedence rules.
- **Convert types explicitly** instead of relying on implicit promotion.
- **Break long formulas** into named intermediate tags that can be monitored online.
- **Guard every divisor and every function argument** that can be invalid (zero divisor, negative square root, non-positive logarithm).
- **Place constants in named tags or constant declarations** rather than embedding magic numbers.
- **Control execution timing** with one-shots or fixed-interval tasks for any formula that depends on its previous value.
- **Choose result types with enough range and precision,** using LREAL or scaled integers for long accumulations.
- **Clamp outputs** with `LIMIT`, `MIN`, or `MAX` before sending them to analog outputs or setpoints.
- **Comment the formula** with its source equation, units, and valid input range.
- **Test boundary values:** zero, minimum, maximum, negative inputs, and the largest expected intermediate product.
- **Check for NaN and Infinity** in REAL results derived from external inputs.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Fix |
| --- | --- | --- |
| Result is always 0 | Integer division evaluated before multiplication | Reorder, widen types, or use REAL |
| Unexpected large or negative result | Intermediate overflow in a narrow integer type | Use DINT or REAL for intermediates |
| Formula gives a different answer than a calculator | Operator precedence misunderstanding | Add parentheses and verify the platform's order |
| Same formula behaves differently on another PLC | Different precedence, exponent symbol, or conversion rules | Review vendor documentation and retest |
| Counter or accumulator races upward | Self-referencing expression runs every scan | Add edge-triggering or run in a periodic task |
| Destination holds a stale value | Enable condition false, so the instruction did not execute | Check the rung condition and ENO |
| NaN or Infinity in a tag | Divide by zero or invalid function argument | Validate inputs before evaluating |
| Controller minor or major fault | Unhandled math error on integer divide or overflow | Add guards, and check math status flags or fault routines |
| Scan time increases noticeably | Many complex expressions or heavy functions | Move to a periodic task, simplify, or compare against discrete instructions |
| Rounding differs from expectation | Platform-specific REAL-to-integer conversion | Use an explicit rounding or truncation function |

---

### Practice Problems

1. Write a Structured Text expression that scales a 4–20 mA raw count (0–27648) into a pressure of 0–10 bar, guarding the divisor.
2. Given `A = 6`, `B = 4`, `C = 2` as DINT values, evaluate `A / B * C` and `A * C / B`, and explain the difference.
3. Rewrite `Result := A + B * C - D / E` with parentheses that show the evaluated order, and add a guard for `E`.
4. Design a low-pass filter statement with $\alpha = 0.2$ and explain what must be true about its execution interval.
5. Write a CMP-style Boolean expression that is true when temperature is between 60.0 and 80.0 and the heater is not faulted.

**Answers (summary):**

1. Pressure := (INT_TO_REAL(Raw) * 10.0) / 27648.0, which gives 0.0 at Raw = 0 and 10.0 at Raw = 27648. If the signal is truly 4–20 mA mapped over the full raw range, scale from the raw value at 4 mA instead (about 5530 raw counts, assuming the usual 20% live-zero offset on a 0–27648 span) with an appropriate $X_{min}$.
2. `A / B * C` = $(6 \div 4) \times 2 = 1 \times 2 = 2$. `A * C / B` = $(6 \times 2) \div 4 = 12 \div 4 = 3$. Truncation at the first division changes the result.
3. `Result := A + (B * C) - (D / E)`; wrap the assignment in `IF E <> 0 THEN ... END_IF`.
4. `Filtered := Filtered + 0.2 * (Raw - Filtered);` It must execute at a fixed interval, such as a periodic task, so the effective time constant is consistent.
5. `(Temp >= 60.0) AND (Temp <= 80.0) AND (Heater_Fault = 0)`

---

**Conclusion**

Compute and expression instructions condense multi-step math and logic into a single formula, which keeps programs compact and expresses engineering equations naturally. Their reliability depends on knowing the platform's operator precedence, type conversion, and error-handling behavior; controlling when and how often the expression executes; and protecting against divide-by-zero, overflow, and invalid function arguments. Because behavior varies by vendor, controller family, and firmware, confirm details in the manufacturer documentation and test with boundary values on the actual hardware.

**Related Topics**

- Arithmetic instructions (ADD, SUB, MUL, DIV, MOD, NEG, ABS)
- Data types and explicit type conversion (INT, DINT, REAL, LREAL)
- Scaling and normalization instructions (SCL, SCP, NORM_X, SCALE_X)
- Trigonometric, logarithmic, and exponential functions
- Comparison instructions and Boolean expressions (CMP, EQU, GRT, LIM)
- Min, max, and limit functions
- Structured Text programming fundamentals
- Periodic tasks and timed organization blocks
- Math status flags, ENO handling, and fault routines
- Floating-point error, NaN handling, and numerical stability
- Digital filtering and rate-of-change calculations