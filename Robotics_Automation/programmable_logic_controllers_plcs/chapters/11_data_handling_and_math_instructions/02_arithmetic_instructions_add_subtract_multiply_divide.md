## Arithmetic Instructions: Add, Subtract, Multiply, Divide


**Arithmetic instructions** let a PLC compute numeric results from process values: totalizing counts, computing differences between setpoints and measurements, scaling analog signals, converting units, and calculating rates. The four basic operations are addition, subtraction, multiplication, and division. Although simple in concept, their correct use depends on data types, operand ranges, overflow handling, division by zero, rounding, and the order in which operations are evaluated.

IEC 61131-3 defines the operators `+`, `-`, `*`, `/` (and `MOD`) in Structured Text, and the functions `ADD`, `SUB`, `MUL`, `DIV`, `MOD` in Ladder Diagram and Function Block Diagram. Vendors provide their own instruction sets:

| Vendor | Common instructions |
| --- | --- |
| IEC 61131-3 | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, and the operators `+ - * /` |
| Rockwell (Studio 5000) | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `NEG`, `ABS`, `SQR`, `CPT` (compute) |
| Siemens (TIA Portal) | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `CALCULATE`, `NEG`, `ABS` |
| Siemens (STL) | `+I`, `-I`, `*I`, `/I`, `+D`, `-D`, `*D`, `/D`, `MOD`, `+R`, `-R`, `*R`, `/R` |
| Mitsubishi | `ADD`, `SUB`, `MUL`, `DIV`, `E+`, `E-`, `E*`, `E/` (floating point) |
| Omron | `+`, `-`, `*`, `/`, `+L`, `-L`, `*L`, `/L`, `+F`, `-F`, `*F`, `/F` |

**Important note:** Instruction names, overflow behavior, division-by-zero handling, status flags, rounding, and implicit type conversion differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Numeric Data Types and Ranges

| Type | Size | Range |
| --- | --- | --- |
| `SINT` | 8 bits | -128 to 127 |
| `USINT` | 8 bits | 0 to 255 |
| `INT` | 16 bits | -32768 to 32767 |
| `UINT` | 16 bits | 0 to 65535 |
| `DINT` | 32 bits | -2147483648 to 2147483647 |
| `UDINT` | 32 bits | 0 to 4294967295 |
| `LINT` | 64 bits | $-2^{63}$ to $2^{63}-1$ |
| `REAL` | 32 bits | approx. $\pm 3.4 \times 10^{38}$, about 7 significant decimal digits |
| `LREAL` | 64 bits | approx. $\pm 1.8 \times 10^{308}$, about 15 to 16 significant decimal digits |

For a signed integer of $n$ bits:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

**Key Points**

- Integer arithmetic is exact within range but has no fractional part; integer division discards the remainder.
- Floating-point arithmetic covers a wide range but is approximate; not every decimal value has an exact binary representation.
- The **type of the operands** and the **type of the destination** together determine whether a result is correct.

### General Instruction Form

Most arithmetic instructions take two source operands and one destination:

$$Dest = Source_A \;\circ\; Source_B$$

where $\circ$ is $+$, $-$, $\times$, or $\div$.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Source A] --> C[Arithmetic operation]
    B[Source B] --> C
    C --> D{Result in range of destination type?}
    D -- Yes --> E[Store in Destination]
    D -- No --> F[Overflow: flag set, wrap, or saturate - vendor dependent]
    F --> E
```

In IEC Ladder and FBD, arithmetic blocks have an enable input `EN` and enable output `ENO`. When `EN` is TRUE the operation executes; `ENO` reports success on many platforms and goes FALSE on errors such as overflow or division by zero [Unverified: `ENO` behavior on errors varies by vendor].

### Addition

$$Sum = A + B$$

#### Structured Text



```
VAR
    Count_A   : INT := 1200;
    Count_B   : INT := 800;
    Total     : INT;
    Big_Total : DINT;
END_VAR

Total     := Count_A + Count_B;                       (* 2000 *)
Big_Total := INT_TO_DINT(Count_A) + INT_TO_DINT(Count_B);
```

#### Ladder Representation (Text Form)



```
|--[ Calc_Enable ]--[ ADD  Source A:=Count_A  Source B:=Count_B  Dest:=Total ]--|
```

#### Uses

- Accumulating totals (production counts, energy, volume).
- Adding an offset or calibration correction to a measured value.
- Incrementing indexes and counters.

Adding many values of very different magnitude in floating point loses the smaller contributions, because a 32-bit `REAL` has only about 7 significant digits. Use `LREAL` or `DINT` for long-running totals.

### Subtraction

$$Diff = A - B$$



```
Error := Setpoint - Process_Value;           (* control error *)
Delta := New_Reading - Old_Reading;          (* change between samples *)
```

Uses include control error calculation, remaining quantity, and elapsed-difference calculations.

**Unsigned subtraction hazard.** Subtracting a larger unsigned value from a smaller one wraps or overflows rather than producing a negative number:

$$5 - 8 \text{ in } UINT \Rightarrow 65533 \text{ (wrap-around, on platforms that wrap)}$$

Use signed types when negative results are possible.

### Multiplication

$$Product = A \times B$$

The product of two $n$-bit integers can require up to $2n$ bits. Multiplying two `INT` values can overflow an `INT` destination:

$$200 \times 200 = 40000 > 32767$$



```
Raw_Product := INT_TO_DINT(Value_A) * INT_TO_DINT(Value_B);   (* widen first *)
```

**Widen before multiplying.** Convert operands to a larger type **before** the multiplication so the intermediate result does not overflow. Converting afterward is too late.

Some platforms provide multiply instructions that produce a double-width result (for example Siemens `*I` in STL yields a 32-bit result in ACCU1) [Unverified: verify per instruction and CPU family].

### Division

$$Quotient = \frac{A}{B}$$

#### Integer Division

Integer division truncates toward zero on most platforms, and the remainder is available through `MOD`:

$$A = B \cdot Q + R$$

| Expression | Quotient | Remainder (`MOD`) |
| --- | --- | --- |
| $17 \div 5$ | 3 | 2 |
| $-17 \div 5$ | -3 (truncation toward zero) | -2 (sign follows the dividend on many platforms) |
| $4 \div 5$ | 0 | 4 |

The sign convention of `MOD` for negative operands varies between platforms [Unverified: verify on the target].



```
Boxes_Full := Parts_Total / 12;          (* integer division *)
Leftover   := Parts_Total MOD 12;        (* remainder *)
```

#### Floating-Point Division



```
Level_Pct := INT_TO_REAL(Raw_Value) / 27648.0 * 100.0;
```

Convert at least one operand to `REAL` before dividing, or the division is performed as integer division and the fraction is lost:



```
Wrong := INT_TO_REAL(Raw_Value / 27648) * 100.0;   (* integer division first: gives 0 or 1 *)
Right := INT_TO_REAL(Raw_Value) / 27648.0 * 100.0; (* correct *)
```

#### Division by Zero

Dividing by zero is undefined. Platform responses include:

| Response | Description |
| --- | --- |
| Result of zero or unchanged destination | Instruction skipped or result set to a default |
| Status flag set | Overflow or error bit set (for example Rockwell math status flags) |
| `ENO` FALSE | Enable output goes FALSE |
| Controller fault | Some platforms raise a minor or major fault |
| Infinity or NaN | Floating-point division follows IEEE 754 and produces $\pm\infty$ or NaN |

Always guard the divisor:



```
IF Divisor <> 0.0 THEN
    Result := Numerator / Divisor;
    Div_OK := TRUE;
ELSE
    Result := 0.0;          (* or hold last value *)
    Div_OK := FALSE;
END_IF;
```

For floating-point divisors that come from measurements, a tolerance check is more robust than exact comparison to zero:



```
IF ABS(Divisor) > 1.0E-6 THEN
    Result := Numerator / Divisor;
END_IF;
```

### Overflow, Underflow, and Saturation

| Behavior | Description |
| --- | --- |
| Wrap-around | The result loses high bits: $32767 + 1 \Rightarrow -32768$ in `INT` |
| Saturation | The result is clamped to the maximum or minimum value |
| Flag only | The result may be truncated or undefined, and a status bit is set |
| Fault | The controller raises a fault |

Which behavior applies depends on the platform, the data type, and configuration [Unverified].

A portable range check for addition in a widened type:



```
Temp_Sum := INT_TO_DINT(A) + INT_TO_DINT(B);

IF Temp_Sum > 32767 THEN
    Result := 32767;                 (* saturate high *)
    Overflow := TRUE;
ELSIF Temp_Sum < -32768 THEN
    Result := -32768;                (* saturate low *)
    Overflow := TRUE;
ELSE
    Result := DINT_TO_INT(Temp_Sum);
    Overflow := FALSE;
END_IF;
```

**Floating-point overflow and underflow.** Results beyond the largest representable magnitude become $\pm\infty$. Results too small become zero or denormalized numbers. Operations with NaN produce NaN, and NaN propagates through later calculations, so a single bad value can corrupt a chain of results. Check for invalid values before using them in control [Unverified: NaN and infinity handling and detection functions vary by platform].

### Rounding and Precision

#### Floating-Point Representation

Many decimal fractions cannot be represented exactly in binary floating point. For example, 0.1 has no exact `REAL` representation, and repeated addition accumulates error:



```
FOR i := 1 TO 10 DO
    Sum := Sum + 0.1;
END_FOR;
(* Sum may be 1.0000001 rather than exactly 1.0 *)
```

Consequences:

- Do not test floating-point results for **exact equality**. Compare within a tolerance:

$$|a - b| < \varepsilon$$



```
IF ABS(Value - Target) < 0.001 THEN
    At_Target := TRUE;
END_IF;
```

- Do not use `REAL` as a loop counter or exact totalizer. Use integers for counts and `LREAL` for large or precise sums.

#### Significant Digits

A 32-bit `REAL` has a 24-bit significand, so integers above $2^{24} = 16{,}777{,}216$ may not be represented exactly. A totalizer implemented as `REAL` can stop increasing when the increment becomes smaller than the spacing between representable numbers at the current total:

$$total + increment = total \quad \text{when } increment < \frac{spacing}{2}$$

Use `LREAL` or an integer pair (whole and fractional units) for long-term totals.

#### Rounding on Conversion to Integer

`REAL_TO_INT` rounds to nearest in standard IEC, while other platforms truncate. To round explicitly:



```
Rounded := REAL_TO_INT(Value + 0.5);        (* positive values only *)
```

For values that can be negative, add or subtract 0.5 according to the sign, or use a platform rounding function [Unverified: tie rounding rules and function names vary].

### Fixed-Point (Scaled Integer) Arithmetic

Where floating point is unavailable or slow, fractions can be represented as scaled integers. A temperature of 23.45 °C can be stored as 2345 (units of 0.01 °C):

$$X_{int} = X_{real} \times 100$$

Operations then follow the scaling:

| Operation | Rule |
| --- | --- |
| Add or subtract | Both operands must share the same scale |
| Multiply | Result scale is the product of the scales; divide by one scale factor to restore |
| Divide | Multiply the dividend by the scale factor first to preserve fractional precision |



```
(* Percentage of a total, kept in 0.1 % units *)
Pct_x10 := (Part_Count * 1000) / Total_Count;
```

Multiplying before dividing preserves precision, but the intermediate product may need `DINT` to avoid overflow:



```
Pct_x10 := DINT_TO_INT( (INT_TO_DINT(Part_Count) * 1000) / INT_TO_DINT(Total_Count) );
```

### Order of Operations and Evaluation

In Structured Text, standard operator precedence applies: multiplication and division are evaluated before addition and subtraction, and operators of equal precedence are evaluated left to right. Parentheses override precedence.

$$a + b \times c = a + (b \times c)$$



```
Result := A + B * C;            (* B*C first *)
Result := (A + B) * C;          (* A+B first *)
Average := (A + B + C) / 3.0;   (* parentheses required *)
```

In Ladder and FBD, calculation order follows the arrangement of blocks, so a chain of arithmetic instructions executes in the rung order. Rockwell's `CPT` (Compute) instruction accepts a full expression in text form, and Siemens' `CALCULATE` instruction does the same, which reduces the number of separate blocks and intermediate variables. Whether intermediate results in such expressions use the destination type or a wider internal type is platform-dependent [Unverified: verify on the target].

### Mixed-Type Arithmetic

| Situation | Typical behavior |
| --- | --- |
| `INT` op `INT` into `INT` | Exact if in range, otherwise overflow behavior applies |
| `INT` op `REAL` | Many platforms convert the `INT` to `REAL` automatically; strict IEC compilers require explicit conversion |
| `REAL` result into `INT` destination | Conversion with rounding or truncation, possibly with a status flag |
| `INT` op `DINT` | Widened implicitly on some platforms, error on others |

Best practice is to use explicit conversion functions so intent is documented and behavior is portable:



```
Avg_Real := (INT_TO_REAL(A) + INT_TO_REAL(B)) / 2.0;
```

### Rockwell Math Status Flags

Rockwell controllers maintain arithmetic status flags that can be examined after a math instruction:

| Flag | Meaning |
| --- | --- |
| `S:V` (overflow) | Set when the result exceeds the destination range |
| `S:Z` (zero) | Set when the result is zero |
| `S:N` (negative) | Set when the result is negative |
| `S:C` (carry) | Set on carry or borrow |

These flags are updated by the most recent math instruction and can be overwritten by the next, so check them immediately [Unverified: flag names and availability vary by controller family and software version]. In Logix controllers, math results in integer types that overflow can set an overflow status while the stored value is truncated; some instructions use the `S:MATH` status structure instead of the classic flags.

### Siemens Classic STL Arithmetic

In classic STL, arithmetic works on the accumulators and sets status word bits (`CC1`, `CC0`, `OV`, `OS`):



```
      L    MW10          // load first operand into ACCU1
      L    MW12          // second operand into ACCU1, first moves to ACCU2
      +I                 // ACCU1 = ACCU2 + ACCU1 (16-bit integer)
      T    MW14          // store result
```



```
===MERMAID_DIAGRAM===
flowchart TD
    A[L MW10: ACCU1 = MW10] --> B[L MW12: ACCU2 = MW10, ACCU1 = MW12]
    B --> C[+I: ACCU1 = ACCU2 + ACCU1]
    C --> D[Status word: OV, OS, CC1, CC0 updated]
    D --> E[T MW14: MW14 = ACCU1]
```

Note that for non-commutative operations the order matters: with `-I` the result is $ACCU2 - ACCU1$, so the first-loaded operand is the minuend. After overflow, `OV` is set temporarily and `OS` stores it until reset, and the result in ACCU1 is undefined [Unverified: verify against the CPU manual].

### Worked Example 1: Scaling a Raw Analog Value

**Requirement:** convert a raw 4 to 20 mA input (raw 5530 to 27648) into a level of 0.0 to 500.0 mm.

The linear scaling is:

$$Level = \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \times (Eng_{max} - Eng_{min}) + Eng_{min}$$



```
VAR
    Raw       : INT;
    Raw_Min   : REAL := 5530.0;
    Raw_Max   : REAL := 27648.0;
    Eng_Min   : REAL := 0.0;
    Eng_Max   : REAL := 500.0;
    Level_mm  : REAL;
    Under_Range : BOOL;
END_VAR

Under_Range := INT_TO_REAL(Raw) < (Raw_Min - 1000.0);     (* wire-break detection *)

Level_mm := (INT_TO_REAL(Raw) - Raw_Min) / (Raw_Max - Raw_Min)
            * (Eng_Max - Eng_Min) + Eng_Min;
Level_mm := LIMIT(Eng_Min, Level_mm, Eng_Max);
```

**Output**

| `Raw` | `Level_mm` |
| --- | --- |
| 5530 | 0.0 |
| 16589 | approx. 250.0 |
| 27648 | 500.0 |

The raw range depends on the analog module and configuration, so confirm it in the hardware documentation [Unverified: the range 5530 to 27648 is typical for Siemens 4 to 20 mA inputs; other vendors use different ranges]. A raw value well below the live-zero minimum indicates a broken wire and should raise a fault instead of being scaled.

### Worked Example 2: Average of Several Readings



```
Sum := 0.0;
FOR i := 0 TO 4 DO
    Sum := Sum + Temp_Readings[i];
END_FOR;
Average := Sum / 5.0;
```

For a running average over a moving window, keep a sum and adjust it as samples enter and leave, or recompute from a circular buffer.

### Worked Example 3: Production Rate and Efficiency

**Requirement:** compute parts per hour from a count and an elapsed time, and efficiency against a target.



```
IF Elapsed_Sec > 0 THEN
    Parts_Per_Hour := INT_TO_REAL(Part_Count) * 3600.0 / DINT_TO_REAL(Elapsed_Sec);
ELSE
    Parts_Per_Hour := 0.0;
END_IF;

IF Target_Rate > 0.0 THEN
    Efficiency_Pct := Parts_Per_Hour / Target_Rate * 100.0;
ELSE
    Efficiency_Pct := 0.0;
END_IF;
```

Both divisions are guarded, and the counts are converted to `REAL` before dividing.

### Worked Example 4: Totalizing a Flow Rate

**Requirement:** integrate a flow in liters per minute into a total volume in liters, updated every scan.

$$V_{k+1} = V_k + Q_k \cdot \Delta t$$

where $Q$ is flow in L/min and $\Delta t$ is the elapsed time in minutes.



```
VAR
    Flow_Lpm     : REAL;
    Scan_Sec     : REAL;         (* measured elapsed time per update, in seconds *)
    Total_Liters : LREAL;        (* declare RETAIN if it must survive power loss *)
END_VAR

Total_Liters := Total_Liters + REAL_TO_LREAL(Flow_Lpm) * REAL_TO_LREAL(Scan_Sec) / 60.0;
```

Using `LREAL` for the accumulator avoids the loss of small increments that occurs when a 32-bit `REAL` total becomes large. The elapsed time should be measured (for example from a system clock difference or a fixed periodic task) rather than assumed [Unverified: how to obtain a precise elapsed time varies by platform]. For high accuracy, use a fixed-interval task or a dedicated flow totalizer with pulse input.

### Worked Example 5: Integer Percentage Without Floating Point



```
Pct_x10 := DINT_TO_INT( (INT_TO_DINT(Actual) * 1000) / INT_TO_DINT(Target) );
(* 0.1 % resolution; Target must be non-zero *)
```

With Actual = 375 and Target = 500, the result is 750, representing 75.0 %.

### Execution Behavior: Every Scan Versus Once

Arithmetic instructions in a true rung execute **every scan**. For accumulating operations this has an important effect:



```
(* WRONG: adds 1 every scan while the sensor is TRUE *)
IF Part_Sensor THEN
    Total := Total + 1;
END_IF;
```

Use an edge detector so the addition occurs once per event:



```
Part_Edge(CLK := Part_Sensor);
IF Part_Edge.Q THEN
    Total := Total + 1;
END_IF;
```

Self-referencing instructions such as `Total := Total + 1` are a common source of runaway values when the enabling condition is a level rather than an edge.

### Common Derived Operations

| Operation | Typical instruction or expression |
| --- | --- |
| Increment / decrement | `X := X + 1;` / `X := X - 1;` |
| Negate | `X := -X;` or `NEG` |
| Absolute value | `ABS(X)` |
| Remainder | `X MOD Y` |
| Square | `X * X` or `SQR` |
| Square root | `SQRT(X)` (`REAL` operands) |
| Average | `(A + B) / 2` with types chosen to avoid overflow |
| Percent | `Part / Whole * 100.0` |
| Clamp result | `LIMIT(Min, Value, Max)` |

The average of two integers can overflow in the sum. A safer form is `A + (B - A) / 2`, which stays in range when both values are in range [Unverified: sign and rounding behavior differ for negative operands].

### Scan-Time and Performance

| Factor | Effect |
| --- | --- |
| Integer operations | Fast on all platforms |
| Floating-point operations | Fast on modern CPUs; slower on small controllers without an FPU |
| `LREAL` and `LINT` | May be software-emulated on 32-bit CPUs and noticeably slower |
| Division | Slower than addition or multiplication |
| Transcendental functions (`SQRT`, `SIN`, `LN`) | Slower still |

Perform heavy calculations at a reduced rate (for example once per second in a slower task, or on a timer) when the result does not need to update every scan.

### Design Guidelines

- Choose data types with sufficient range for the **largest possible** intermediate value, and widen operands **before** multiplying.
- Convert to `REAL` before dividing when a fractional result is needed.
- Guard every division against a zero divisor, and provide a defined fallback value and a fault indication.
- Use signed types when negative results are possible.
- Use `LREAL` or integers for long-term totals; avoid `REAL` totalizers that grow large.
- Compare floating-point values with a tolerance rather than exact equality.
- Execute accumulating arithmetic on an edge or event, not on a held level.
- Clamp results and inputs with `LIMIT` when downstream logic assumes a valid range.
- Use explicit conversion functions between types.
- Multiply before dividing in scaled-integer arithmetic, using a wider type for the intermediate product.
- Check status flags or `ENO` immediately after the instruction that may set them.
- Document the engineering units, scale factors, and valid ranges of every calculated value.
- Keep calculations in one clearly named section or function, with one writer per result variable.
- Do not use standard arithmetic for safety-related calculations; use certified safety functions.

### Common Pitfalls

- **Integer division truncation**: computing a fraction with integers and getting 0.
- **Overflow in intermediate results**: multiplying two `INT` values before widening.
- **Division by zero**: unguarded divisors from measurements or operator entries.
- **Conversion order errors**: dividing in integers, then converting to `REAL`.
- **Accumulating on a level**: adding every scan while a condition is TRUE.
- **Exact floating-point comparison**: `IF Value = 0.1` failing due to representation error.
- **Loss of small increments**: adding tiny values to a large `REAL` total.
- **Unsigned wrap-around**: subtracting a larger `UINT` from a smaller one.
- **NaN propagation**: an invalid value spreading through later calculations.
- **Operand order errors**: non-commutative subtraction and division with operands in the wrong order, particularly in STL accumulator sequences.
- **Stale status flags**: reading an overflow flag after another instruction has overwritten it.
- **Silent narrowing**: storing a `DINT` or `REAL` result in an `INT` destination without a range check.
- **Assuming portability**: overflow, rounding, and division-by-zero behavior differ across vendors.

**Conclusion**

The four basic arithmetic instructions underpin scaling, totalizing, rate calculation, control error computation, and unit conversion. Reliable use depends on choosing data types with adequate range, widening before multiplying, converting to floating point before dividing, guarding against division by zero, handling overflow and rounding deliberately, comparing floating-point values with tolerances, and executing accumulating operations on events rather than levels. Because overflow behavior, rounding rules, status flags, and implicit conversions vary by vendor, every calculation should be verified on the target platform with boundary values.

### Related Topics

- Move, copy, and data transfer instructions
- Data types, type conversion, and analog scaling
- Comparison, limit, and math functions (`ABS`, `SQRT`, `LIMIT`, `MIN`, `MAX`)
- Compute and expression instructions (`CPT`, `CALCULATE`)
- Floating-point precision and numerical error
- Shift, rotate, and bit manipulation instructions
- PID control and calculation-heavy function blocks
- Totalizers, rate calculation, and retentive storage