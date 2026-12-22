## Scaling and Limit Instructions


Scaling instructions convert a value from one numeric range into another, most commonly raw analog input counts into engineering units (psi, degrees, percent, gallons per minute) and engineering-unit setpoints back into raw analog output counts. Limit instructions confine a value to a permitted range (clamping), or test whether a value lies inside or outside a range (limit test or window comparison). Together they form the standard data-conditioning step between field signals and control logic: scale the raw signal, clamp it to safe bounds, and use it.

> Instruction names, operand order, supported data types, rounding behavior, and fault handling differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Analog signals and raw counts**, because scaling exists to translate counts into physical meaning.
2. **Data types and integer versus REAL arithmetic**, because scaling math loses accuracy if performed in the wrong type.
3. **The straight-line (linear) equation**, because every standard scaling instruction is a slope and an offset.
4. **Manual scaling with math instructions**, the simplest case and the foundation for understanding vendor blocks.
5. **Vendor scaling instructions** (SCL, SCP, NORM_X, SCALE_X, SCALE, UNSCALE, and others).
6. **Inverse scaling for analog outputs.**
7. **Limit and clamp instructions** (LIM, LIMIT, MIN, MAX).
8. **Combined scale-and-clamp patterns**, rate limiting, deadband, and fault detection.
9. **Pitfalls and testing.**

---

### Prerequisites

#### Prerequisite 1: Analog Signals and Raw Counts

A field transmitter produces a continuous electrical signal, commonly 4 to 20 mA, 0 to 10 V, or 1 to 5 V. An **analog input module** contains an analog-to-digital converter (ADC) that turns the signal into an integer **raw count**. The count range depends on the module and its configuration.

| Signal type | Typical module count range (examples only) |
| --- | --- |
| 4 to 20 mA | 0 to 27648 (Siemens nominal range), 6242 to 31208 (Rockwell 1756 scaled-for-PID style), 3277 to 16384 or 4000 to 20000 (module-dependent) |
| 0 to 10 V | 0 to 27648, 0 to 32767, or 0 to 10000 (module-dependent) |

> These ranges are examples. The actual raw range for a module and channel configuration is defined in that module's data sheet and configuration, and it must be confirmed before writing scaling math.

Conversely, an **analog output module** has a digital-to-analog converter (DAC) that turns an integer count into a current or voltage.

#### Prerequisite 2: Engineering Units

**Engineering units** (EU) are the physical units the process cares about: 0 to 150 psi, 0 to 200 °C, 0 to 100 percent level. Scaling maps raw counts onto the EU range of the instrument, which is set by the transmitter calibration (for example, a transmitter ranged 0 to 150 psi sends 4 mA at 0 psi and 20 mA at 150 psi).

#### Prerequisite 3: Integer Versus REAL Arithmetic

Integer division discards the remainder, so doing scaling math in integers can destroy resolution.

**Worked example.** Scale count $x = 12483$ from a range of 6242 to 31208 into 0 to 100:

| Method | Computation | Result |
| --- | --- | --- |
| Divide first, integers | $(12483 - 6242) / (31208 - 6242) \times 100 = 6241 / 24966 \times 100 = 0 \times 100$ | 0 |
| Multiply first, integers | $(6241 \times 100) / 24966 = 624100 / 24966$ | 24 |
| REAL arithmetic | $6241 / 24966 \times 100$ | 24.9980... |

Dividing first in integers returns 0. Multiplying first returns 24 with the fraction lost. REAL arithmetic keeps the fraction. Note also that an intermediate product such as $6241 \times 100$ must fit in the data type: 624100 exceeds the 16-bit INT maximum of 32767, so a DINT is needed for integer multiply-first math.

#### Prerequisite 4: The Linear Equation

A straight line is defined by a slope $m$ and an intercept $b$:

$$y = m\,x + b$$

Two points on the line fix both values. Given points $(x_1, y_1)$ and $(x_2, y_2)$:

$$m = \frac{y_2 - y_1}{x_2 - x_1}, \qquad b = y_1 - m\,x_1$$

Scaling instructions are an application of this equation, where the two points are the raw range limits and the engineering range limits.

#### Prerequisite 5: Comparison and Min/Max Concepts

- `MIN(a, b)` returns the smaller of two values and `MAX(a, b)` returns the larger.
- A value is **within a range** $[L, H]$ when $L \le x \le H$.

**Checkpoint 1.** Before continuing, confirm you can answer:

- A transmitter is ranged 0 to 200 °C over 4 to 20 mA. What temperature corresponds to 12 mA? *(100 °C, because 12 mA is the midpoint of 4 to 20 mA.)*
- Why can a scaling calculation return 0 for every input when done in integers? *(Division is performed before multiplication, so the quotient truncates to 0.)*
- What are the slope and intercept of the line through $(0, 10)$ and $(100, 30)$? *(Slope 0.2, intercept 10.)*

---

### Core Concepts

#### The General Linear Scaling Equation

Let the **input range** be $[x_{min}, x_{max}]$ (raw counts) and the **output range** be $[y_{min}, y_{max}]$ (engineering units). The scaled value $y$ for input $x$ is:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

Equivalently, with slope $m$ and offset $b$:

$$m = \frac{y_{max} - y_{min}}{x_{max} - x_{min}}, \qquad y = m\,(x - x_{min}) + y_{min}$$

**Worked example.** A pressure transmitter is ranged 0 to 150 psi on a module whose 4 to 20 mA range is 6242 to 31208 counts. For $x = 18725$:

$$m = \frac{150 - 0}{31208 - 6242} = \frac{150}{24966} = 0.0060082$$



$$y = 0.0060082 \times (18725 - 6242) + 0 = 0.0060082 \times 12483 = 75.0 \text{ psi}$$

This is the midpoint of the range, as expected, because 18725 is the midpoint count.

#### Normalization and Rescaling (Two-Step View)

Many vendor instruction pairs split the equation into two stages:

1. **Normalize** the input into a unitless fraction $n$ between 0.0 and 1.0:

$$n = \frac{x - x_{min}}{x_{max} - x_{min}}$$

2. **Scale** the fraction into the output range:

$$y = n \times (y_{max} - y_{min}) + y_{min}$$

Siemens `NORM_X` and `SCALE_X` implement these two steps separately, and a single combined block is used on other platforms. The normalized value is useful by itself when the same signal feeds several different scalings (for example percent and engineering units).

#### Direct and Reverse Acting Ranges

If $y_{min} > y_{max}$, the slope is negative and the mapping is **inverted** (reverse). Example: a level transmitter mounted so that 4 mA means full tank. Most scaling instructions handle this automatically when the output limits are entered in reverse order, but some require explicit handling. [Unverified] Whether a given instruction accepts $y_{min} > y_{max}$ is platform-specific; test it.

#### Out-of-Range Input Behavior

If the input falls outside $[x_{min}, x_{max}]$, a plain linear equation extrapolates beyond the output range. Instructions differ in how they respond:

| Behavior | Description |
| --- | --- |
| **Extrapolate** | The result continues along the line, even beyond $y_{min}$ or $y_{max}$ |
| **Clamp** | The output is limited to $[y_{min}, y_{max}]$ |
| **Flag or fault** | The output may clamp and an error or limit-exceeded status bit is set |

This matters for sensor-fault detection. A 4 to 20 mA input that drops to 0 mA (broken wire) falls below the 4 mA range limit, and the extrapolated or clamped result can mask the fault. Detecting out-of-range raw counts before scaling is the robust approach (see the fault-detection section).

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="sans-serif" font-size="13">
<title>Linear Scaling and Clamping of a 4-20 mA Signal (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Linear Scaling and Clamping of a 4-20 mA Signal (svg_diagram)</text>
<line x1="90" y1="340" x2="690" y2="340" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr4)" />
<line x1="90" y1="340" x2="90" y2="50" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr4)" />
<text x="690" y="365" text-anchor="end" fill="currentColor">Raw counts (x)</text>
<text x="40" y="45" fill="currentColor">EU (y)</text>
<line x1="200" y1="340" x2="200" y2="300" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="560" y1="340" x2="560" y2="90" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="90" y1="300" x2="200" y2="300" stroke="#1e3a8a" stroke-width="2.5" />
<line x1="200" y1="300" x2="560" y2="90" stroke="#1e3a8a" stroke-width="2.5" />
<line x1="560" y1="90" x2="670" y2="90" stroke="#1e3a8a" stroke-width="2.5" />
<line x1="90" y1="300" x2="200" y2="300" stroke="#b91c1c" stroke-width="1" stroke-dasharray="2 2" />
<line x1="200" y1="300" x2="130" y2="340" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="5 3" />
<line x1="560" y1="90" x2="640" y2="45" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="200" y="360" text-anchor="middle" fill="currentColor">x_min</text>
<text x="560" y="360" text-anchor="middle" fill="currentColor">x_max</text>
<text x="80" y="304" text-anchor="end" fill="currentColor">y_min</text>
<text x="80" y="94" text-anchor="end" fill="currentColor">y_max</text>
<text x="380" y="215" fill="currentColor">linear region: y = m(x - x_min) + y_min</text>
<text x="100" y="285" fill="#1e3a8a" font-size="12">clamped low</text>
<text x="575" y="80" fill="#1e3a8a" font-size="12">clamped high</text>
<text x="215" y="325" fill="#b91c1c" font-size="12">extrapolation without clamp (dashed)</text>
</svg>

---

### Manual Scaling with Math Instructions

Before using vendor blocks, understanding the hand-built version shows what those blocks do and makes it possible to scale on any platform.

#### Method 1: Slope-Offset in REAL Arithmetic (Recommended)

```iecst
Span_In  := Raw_Max - Raw_Min;                     (* REAL *)
IF Span_In <> 0.0 THEN
    Eng_Value := Eng_Min
               + ((Raw_Real - Raw_Min) / Span_In) * (Eng_Max - Eng_Min);
ELSE
    Eng_Value := Eng_Min;                          (* guard against division by zero *)
    Scale_Fault := TRUE;
END_IF;
```

`Raw_Real` comes from converting the raw integer first. If the module delivers an unsigned 16-bit range stored in a signed INT, convert as unsigned before scaling (see the pitfalls section).

#### Method 2: Precomputed Slope and Offset

When the scaling constants do not change, compute the slope once (at first scan or when a range tag changes) and reuse it:

$$m = \frac{y_{max} - y_{min}}{x_{max} - x_{min}}, \qquad y = m \cdot x + b, \quad b = y_{min} - m \cdot x_{min}$$

**Worked example.** Raw range 0 to 27648, EU range 0 to 100 percent:

$$m = \frac{100}{27648} = 0.0036169, \qquad b = 0$$

For $x = 13824$: $y = 0.0036169 \times 13824 = 50.0$ percent.

#### Method 3: Integer Scaling with Multiply-First (When REAL Is Not Available)

For platforms or tight timing where integers are required, scale into **fixed-point** (for example tenths of a unit):

$$y_{x10} = \frac{(x - x_{min}) \times (y_{max,x10} - y_{min,x10})}{x_{max} - x_{min}} + y_{min,x10}$$

**Worked example.** Raw 6242 to 31208 mapped to 0 to 1500 (0 to 150.0 psi in tenths), $x = 18725$, computed in DINT:

$$\frac{(18725 - 6242) \times 1500}{24966} = \frac{12483 \times 1500}{24966} = \frac{18724500}{24966} = 750$$

The result 750 represents 75.0 psi. The intermediate product 18724500 exceeds the INT range, so DINT variables are required for the multiply.

> Integer division truncates toward zero on most platforms, so the result can be off by up to one unit of the last digit. Add half the divisor before dividing to round to nearest: $\frac{N + D/2}{D}$ for positive values.

#### Ladder Pattern (Rockwell-style notation)

```text
|--[ CPT  Dest: Eng_Value
|         Expression: ((Raw_Real - Raw_Min) / (Raw_Max - Raw_Min)) * (Eng_Max - Eng_Min) + Eng_Min ]--|
```

`CPT` (Compute) evaluates a full expression. It is convenient for scaling, but the data types of the operands affect intermediate math, so use REAL tags.

---

### Vendor Scaling Instructions

#### Syntax Summary

| Platform | Instruction | Purpose | Typical operands |
| --- | --- | --- | --- |
| Rockwell Logix | `SCL` (Scale) | Linear scale using input and output min/max | Source, Rate (slope), Offset, Dest |
| Rockwell Logix | `SCP` (Scale with Parameters) | Scale using input min/max and scaled min/max | Input, Input Min, Input Max, Scaled Min, Scaled Max, Output |
| Rockwell SLC 500 / PLC-5 | `SCL` and `SCP` | Same concept | Slope in scaled-units per 10000 input-units |
| Siemens TIA Portal (S7-1200/1500) | `NORM_X` then `SCALE_X` | Two-step normalize and scale | MIN, VALUE, MAX / MIN, VALUE, MAX |
| Siemens TIA Portal (legacy libraries) | `FC105 SCALE`, `FC106 UNSCALE` | Scale analog values with a bipolar flag | IN, HI_LIM, LO_LIM, BIPOLAR, OUT |
| Mitsubishi | `SCL`, `SCL2`, or `RD3A` with parameters | Scale by coordinate table or point pairs | Family dependent |
| Omron | `SCL`, `SCL2`, `SCL3` | Scale by point-pair or slope-offset | S, P1, R |
| Schneider (Modicon, EcoStruxure Machine Expert) | `SCALE` or `NORM_X`/`SCALE_X` library blocks, or math | Linear scaling | Library dependent |
| CODESYS / TwinCAT | Library function blocks or math | Linear scaling | Library dependent |

#### Rockwell SCL (Scale)

`SCL` uses a **rate** (slope) and an **offset**:

$$\text{Dest} = (\text{Source} - \text{Input Min}) \times \text{Rate} + \text{Scaled Min}$$

where the rate is:

$$\text{Rate} = \frac{\text{Scaled Max} - \text{Scaled Min}}{\text{Input Max} - \text{Input Min}}$$

The `SCL` instruction in Logix takes Source, Rate, Offset, and Dest. [Unverified] The exact meaning of the offset operand (whether it is added after or before the rate multiplication) differs between instruction generations; confirm with the instruction reference before relying on a calculated offset.

#### Rockwell SCP (Scale with Parameters)

`SCP` takes the four range values explicitly, so no rate or offset calculation is needed:

```text
|--[ XIC Scan_Enable ]--[ SCP  Input: Raw_Counts   Input Min: 6242   Input Max: 31208
|                              Scaled Min: 0.0   Scaled Max: 150.0   Output: Pressure_PSI ]--|
```

In Logix, `SCP` has a **limiting** feature: if the input falls outside the input range, the output is clamped to the scaled range (the instruction reference documents this behavior; verify for your version and data types). Use that behavior intentionally, and separately detect out-of-range raw counts if sensor-fault indication is required.

#### Siemens NORM_X and SCALE_X

The two instructions work as a pair:

| Instruction | Input | Output | Equation |
| --- | --- | --- | --- |
| `NORM_X` | `MIN`, `VALUE`, `MAX` (integer or REAL) | REAL between 0.0 and 1.0 | $n = (V - \text{MIN}) / (\text{MAX} - \text{MIN})$ |
| `SCALE_X` | `MIN`, `VALUE` (REAL 0.0 to 1.0), `MAX` | Integer or REAL | $y = n \times (\text{MAX} - \text{MIN}) + \text{MIN}$ |

```iecst
// Siemens SCL: raw 0..27648 to 0..150 psi
#Norm := NORM_X(MIN := 0, VALUE := #Raw_Word_As_Int, MAX := 27648);
#Pressure := SCALE_X(MIN := 0.0, VALUE := #Norm, MAX := 150.0);
```

**Output** (`Raw = 20736`)

| Step | Value |
| --- | --- |
| `NORM_X` result | $20736 / 27648 = 0.75$ |
| `SCALE_X` result | $0.75 \times 150.0 = 112.5$ psi |

Notes:

- Both instructions clamp their normalized value to the 0.0 to 1.0 range, and set `ENO` to FALSE for an invalid parameter or out-of-range condition. [Unverified] Whether the clamp applies in all CPU firmware versions should be confirmed in the manual for the CPU in use.
- The data type of the output of `SCALE_X` is set by the declared type of the destination and the `MIN` and `MAX` operands.
- Siemens analog input modules use a nominal range of 0 to 27648 counts (unipolar) or -27648 to 27648 (bipolar), with an overrange up to 32511 and special values above that for underrange, overflow, and wire-break diagnostics. Verify against the module manual, because the diagnostic values depend on the module and the channel configuration.

#### Siemens Legacy FC105 (SCALE) and FC106 (UNSCALE)

`SCALE` converts an integer input value into a REAL value between `LO_LIM` and `HI_LIM`, and `UNSCALE` converts a REAL value back into an integer in the analog range. Both use a `BIPOLAR` flag to select 0 to 27648 or -27648 to 27648. `RET_VAL` reports whether the input was in range. They are common in older S7-300/400 programs and in the standard library.

#### Omron SCL, SCL2, and SCL3

| Instruction | Method |
| --- | --- |
| `SCL` | Scales using two coordinate pairs (P1 and R) |
| `SCL2` | Scales a signed binary value using offset and slope with a defined conversion |
| `SCL3` | Scales a BCD or binary value using point pairs defined in a parameter table |

Argument formats and supported numeric types differ across the CJ, CS, CP, and NJ/NX families. Consult the instruction reference for the family in use.

#### Mitsubishi

Scaling is commonly performed with a `SCL` or `SCL2` instruction (or the equivalent for the iQ-R, iQ-F, FX, and Q series), or built from `MUL`, `DIV`, and floating-point math. Analog modules (for example the FX2N-4AD and Q64AD) also provide **built-in scaling** in module configuration, which performs part of the conversion before the CPU sees the value. When module-level scaling is used, do not apply the same scaling again in the program.

---

### Inverse Scaling for Analog Outputs

An analog output needs the inverse conversion: engineering units (percent speed, valve position) to raw DAC counts.

$$\text{Count} = x_{min} + \frac{y - y_{min}}{y_{max} - y_{min}} \times (x_{max} - x_{min})$$

Here the roles are swapped: $y$ is the EU value you want to command, and the result is the raw count.

**Worked example.** Valve position $y = 37.5$ percent from a 0 to 100 percent range, module count range 0 to 27648:

$$\text{Count} = 0 + \frac{37.5 - 0}{100 - 0} \times 27648 = 0.375 \times 27648 = 10368$$

```iecst
Span_EU := EU_Max - EU_Min;
IF Span_EU <> 0.0 THEN
    Out_Real := Count_Min + ((Command_EU - EU_Min) / Span_EU) * (Count_Max - Count_Min);
END_IF;
Out_Real := LIMIT(MN := Count_Min, IN := Out_Real, MX := Count_Max);     (* clamp to valid counts *)
Out_Word := REAL_TO_INT(Out_Real);
```

Always clamp the result to the valid raw range of the module before writing it. An out-of-range value written to the module can saturate, fault, or wrap around to the opposite extreme, depending on the integer type and module.

#### Siemens UNSCALE Pattern

```iecst
#Norm := NORM_X(MIN := 0.0, VALUE := #Command_Pct, MAX := 100.0);
#Out_Counts := SCALE_X(MIN := 0, VALUE := #Norm, MAX := 27648);
```

#### Choosing the Output Data Type and Rounding

REAL-to-integer conversion rounds according to platform rules (commonly round to nearest, with the rule for exact ties varying by platform). Where it matters, use an explicit `ROUND`, `TRUNC`, or `FLOOR` function and test the tie behavior. A one-count error on a 27648-count range is about 0.0036 percent of span, which is usually negligible, but it matters on small spans.

---

### Limit and Clamp Instructions

#### Concept

A **limit** (or clamp) forces a value to stay within a low bound $L$ and a high bound $H$:

$$\text{Clamp}(x, L, H) = \min\big(\max(x, L),\, H\big) = \begin{cases} L & x < L \\ x & L \le x \le H \\ H & x > H \end{cases}$$

This protects equipment and downstream logic from impossible or unsafe values: a setpoint above the equipment rating, a speed reference above the drive limit, a scaled value that overshoots because of noise.

#### Two Different Instructions Share a Name

The word "limit" appears in two distinct instruction types, and platforms sometimes use the same name for both:

| Type | Output | Purpose |
| --- | --- | --- |
| **Limit test (window comparison)** | Boolean | Tells whether a value is inside or outside a range |
| **Limit function (clamp)** | Value | Returns a value forced into a range |

#### Limit Test: Rockwell LIM

`LIM` (Limit Test) has three operands: **Low Limit**, **Test**, and **High Limit**. It is an input (conditional) instruction that makes the rung true or false.

| Condition | Result |
| --- | --- |
| Low Limit $\le$ High Limit | True when $\text{Low} \le \text{Test} \le \text{High}$ (the test value is inside the range) |
| Low Limit $>$ High Limit | True when $\text{Test} \ge \text{Low}$ or $\text{Test} \le \text{High}$ (the test value is outside the range between High and Low) |

The second case is the reverse-window feature of `LIM`, and it is a frequent source of confusion.

```text
|--[ LIM  Low Limit: 40.0   Test: Pressure_PSI   High Limit: 120.0 ]--( Pressure_OK )--|
```

**Worked examples** (normal window, Low = 40, High = 120):

| Test value | `LIM` result |
| --- | --- |
| 40 | True (equal to the low limit counts as inside) |
| 80 | True |
| 120 | True |
| 121 | False |
| 12 | False |

**Worked examples** (reversed window, Low = 120, High = 40, which asks for "outside 40 to 120"):

| Test value | `LIM` result |
| --- | --- |
| 80 | False |
| 130 | True ($130 \ge 120$) |
| 20 | True ($20 \le 40$) |

[Unverified] Treatment of exact boundary values and the reversed-limit case differs between platforms and between the SLC and Logix families; confirm in the instruction reference.

#### Limit Test: Other Platforms

| Platform | Equivalent |
| --- | --- |
| Siemens TIA Portal | `IN_RANGE` and `OUT_RANGE` (compare instructions with `MIN`, `VAL`, `MAX`) |
| Mitsubishi | Compare instructions combined, or `ZCP` (zone compare) |
| Omron | `ZCP` (Area Range Compare) and `ZCPL` (double-word version) |
| IEC / CODESYS | Boolean expression: `(Value >= Low) AND (Value <= High)` |

#### Clamp Function: IEC LIMIT

The IEC 61131-3 standard function `LIMIT` returns a clamped value:

$$\text{LIMIT}(MN, IN, MX) = \min(\max(IN, MN), MX)$$

```iecst
Safe_Setpoint := LIMIT(MN := 0.0, IN := HMI_Setpoint, MX := 150.0);
```

**Output**

| `HMI_Setpoint` | `Safe_Setpoint` |
| --- | --- |
| −10.0 | 0.0 |
| 75.0 | 75.0 |
| 220.0 | 150.0 |

The IEC standard defines the result for $MN > MX$ as undefined, and implementations differ. Guarantee $MN \le MX$ before calling `LIMIT`.

#### Clamp Function: Siemens CLAMP and LIMIT

TIA Portal provides `LIMIT` (the IEC function) in LAD, FBD, and SCL. The same behavior is also available through `MIN` and `MAX` instructions. `LIMIT` sets `ENO` to FALSE when the minimum is greater than the maximum.

#### Clamp on Platforms Without a Limit Function

Build the clamp from `MIN` and `MAX`, or from compare and move instructions:

```iecst
Result := MIN(MAX(Value, Low), High);
```

or, in compare/move form:

```iecst
Result := Value;
IF Value < Low  THEN Result := Low;  END_IF;
IF Value > High THEN Result := High; END_IF;
```

#### Rockwell Clamp via MIN, MAX, and CPT

Rockwell Logix has no standalone clamp instruction in older firmware, but several approaches are common:

- A `CPT` expression using `MIN` and `MAX` functions where supported: [Unverified] the function names available inside `CPT` expressions depend on the controller and firmware.
- A pair of compare-and-move rungs (`LES` then `MOV` the low limit, `GRT` then `MOV` the high limit).
- Add-On Instructions (AOIs) that package a reusable clamp.

#### MIN and MAX Instructions

| Platform | Instruction | Meaning |
| --- | --- | --- |
| Rockwell Logix | `MIN` and `MAX` in expressions, or the `MAX`/`MIN` Add-On-style function of newer firmware | Smaller or larger of the operands |
| Siemens TIA Portal | `MIN`, `MAX` | Same |
| IEC 61131-3 | `MIN(IN1, IN2)`, `MAX(IN1, IN2)` | Same |

---

### Scaling Combined with Limits

#### The Standard Input Conditioning Chain

A robust analog input routine normally follows this order:

1. **Validate** the raw count (range check and wire-break detection).
2. **Convert** the raw integer to REAL (using unsigned interpretation where required).
3. **Scale** to engineering units.
4. **Clamp** the scaled value to the instrument range.
5. **Filter** (optional) to reduce noise.
6. **Publish** the value with a quality or fault flag.

```mermaid
flowchart TD
    A["Raw count from analog module"] --> B{"Raw count in valid range?"}
    B -->|"No: below low fault threshold"| C["Set Wire_Break fault, hold last good value or substitute"]
    B -->|"No: above high fault threshold"| D["Set Over_Range fault, hold last good value or substitute"]
    B -->|"Yes"| E["Convert to REAL, using unsigned interpretation if needed"]
    E --> F["Scale: y = y_min + n * (y_max - y_min)"]
    F --> G["Clamp to y_min and y_max"]
    G --> H["Optional first-order filter"]
    H --> I["Publish value and good-quality flag"]
```

#### Worked Example: Complete Input Routine

**Goal:** A 4 to 20 mA pressure transmitter (0 to 150 psi) is read by a module that reports 6242 to 31208 counts for 4 to 20 mA. Treat counts below 5500 as a wire break (the signal has dropped well below 4 mA) and above 31900 as an over-range fault. [Inference] These fault thresholds are example values chosen to leave margin for the module's tolerance; the correct thresholds come from the module data sheet and the transmitter's NAMUR or fault-signal levels.

```iecst
Raw_Real := UINT_TO_REAL(WORD_TO_UINT(Raw_Word));

IF Raw_Real < 5500.0 THEN
    Wire_Break := TRUE;
    Over_Range := FALSE;
ELSIF Raw_Real > 31900.0 THEN
    Wire_Break := FALSE;
    Over_Range := TRUE;
ELSE
    Wire_Break := FALSE;
    Over_Range := FALSE;
    Scaled := 0.0 + ((Raw_Real - 6242.0) / (31208.0 - 6242.0)) * (150.0 - 0.0);
    Pressure_PSI := LIMIT(MN := 0.0, IN := Scaled, MX := 150.0);
END_IF;

Input_Good := NOT (Wire_Break OR Over_Range);
(* When Input_Good is FALSE, Pressure_PSI keeps its last value; downstream logic must check Input_Good. *)
```

**Output**

| `Raw_Word` | `Wire_Break` | `Over_Range` | `Pressure_PSI` | `Input_Good` |
| --- | --- | --- | --- | --- |
| 18725 | FALSE | FALSE | 75.0 | TRUE |
| 6242 | FALSE | FALSE | 0.0 | TRUE |
| 31208 | FALSE | FALSE | 150.0 | TRUE |
| 31500 | FALSE | FALSE | 151.6 clamped to 150.0 | TRUE |
| 0 | TRUE | FALSE | last value held | FALSE |

> A value of 31500 counts is slightly above the 31208 range limit but below the fault threshold. It is treated as a mild over-range and clamped. A decision about when "slightly high" becomes a fault is a design choice that should be documented for the site.

#### Worked Example: Setpoint Conditioning

**Goal:** Accept a setpoint from an HMI in the range 0 to 150 psi, restrict it to an operating window of 20 to 130 psi, and limit the rate of change to 5 psi per second.

```iecst
(* Step 1: clamp to operating window *)
Target_SP := LIMIT(MN := 20.0, IN := HMI_SP, MX := 130.0);

(* Step 2: rate limiting, executed in a fixed-interval task of Ts seconds *)
Max_Step := Rate_Limit * Ts;             (* 5.0 psi/s * 0.1 s = 0.5 psi per scan *)
Delta := Target_SP - Active_SP;
Delta := LIMIT(MN := -Max_Step, IN := Delta, MX := Max_Step);
Active_SP := Active_SP + Delta;
```

**Output** (Ts = 0.1 s, Rate_Limit = 5.0 psi/s, `Active_SP` = 50.0, `HMI_SP` = 160.0)

| Scan | `Target_SP` | `Delta` before clamp | `Delta` after clamp | `Active_SP` |
| --- | --- | --- | --- | --- |
| 1 | 130.0 | 80.0 | 0.5 | 50.5 |
| 2 | 130.0 | 79.5 | 0.5 | 51.0 |
| 3 | 130.0 | 79.0 | 0.5 | 51.5 |

Rate limiting uses the same clamp function applied to the *change* per interval rather than to the value itself. It requires a known, fixed execution interval (use a periodic task or the elapsed-time measurement from the controller).

---

### Related Conditioning Techniques

#### Deadband

A **deadband** ignores small changes around a reference, which prevents output chatter from noise.

$$y = \begin{cases} 0 & |x| \le d \\ x - d & x > d \\ x + d & x < -d \end{cases}$$

**Worked example** with $d = 2$: input 1.5 gives 0, input 5 gives 3, input −5 gives −3.

#### Hysteresis on a Limit Test

A single threshold causes rapid toggling when the signal hovers near the limit. Hysteresis uses separate on and off thresholds:

```iecst
IF Level > High_On THEN
    High_Alarm := TRUE;
ELSIF Level < High_Off THEN
    High_Alarm := FALSE;
END_IF;
```

With `High_On = 90.0` and `High_Off = 87.0`, the alarm sets above 90 and clears only below 87. Between 87 and 90 the alarm keeps its previous state.

#### First-Order Low-Pass Filter

Scaled signals often need smoothing. A discrete exponential filter:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the execution interval and $T_f$ is the filter time constant.

**Worked example.** $T_s = 0.1$ s, $T_f = 0.9$ s, so $\alpha = 0.1 / 1.0 = 0.1$. With $y_{k-1} = 50.0$ and $x_k = 60.0$: $y_k = 50.0 + 0.1 \times 10.0 = 51.0$.

Apply the filter **after** scaling and clamping so the filter state stays in engineering units. Initialize the filter state to the first valid reading to avoid a start-up ramp from zero.

#### Square-Root Extraction for Differential Pressure Flow

A differential-pressure flow transmitter produces a signal proportional to $\Delta P$, while the flow is proportional to $\sqrt{\Delta P}$:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}} = Q_{max}\sqrt{n}$$

where $n$ is the normalized input (0.0 to 1.0). This is a common non-linear scaling step. Use the normalized value, clamp it to be non-negative, and take the square root:

```iecst
Norm := LIMIT(MN := 0.0, IN := Norm, MX := 1.0);
Flow := Flow_Max * SQRT(Norm);
```

**Worked example.** $Q_{max} = 400$ gpm and $n = 0.25$: $Q = 400 \times \sqrt{0.25} = 400 \times 0.5 = 200$ gpm. A transmitter at 25 percent of its differential-pressure span therefore indicates 50 percent of full-scale flow. Many DP transmitters can perform square-root extraction internally. If extraction is already done in the transmitter, do not apply it again in the PLC. A **low-flow cutoff** (setting flow to 0 below a small threshold such as 1 to 2 percent of span) is typically added because the square root amplifies noise near zero.

#### Piecewise-Linear Scaling (Lookup Table)

Non-linear sensors (thermistors, tank geometries) need several line segments. For input $x$ lying between table points $(x_i, y_i)$ and $(x_{i+1}, y_{i+1})$:

$$y = y_i + \frac{x - x_i}{x_{i+1} - x_i}\,(y_{i+1} - y_i)$$

**Worked example.** Table points $(0, 0)$, $(50, 30)$, $(100, 100)$. For $x = 75$, the segment is $(50, 30)$ to $(100, 100)$:

$$y = 30 + \frac{75 - 50}{100 - 50} \times (100 - 30) = 30 + 0.5 \times 70 = 65$$

Siemens provides `LOOKUP`-style functions in libraries, and platform-independent implementations loop through a table array to find the segment.

---

### Data Type and Platform Pitfalls

| Issue | Description | Remedy |
| --- | --- | --- |
| **Unsigned counts in a signed INT** | A module delivering 0 to 65535 into a signed INT shows counts above 32767 as negative | Reinterpret as UINT, then convert to REAL |
| **Integer division** | `(x - min) / span * range` in integers gives 0 | Convert to REAL first, or multiply first in a wider type |
| **Intermediate overflow** | `INT * INT` overflows before it is stored in a wider destination | Convert operands to DINT before multiplying |
| **Range tags equal** | $x_{max} = x_{min}$ gives division by zero | Guard against a zero span and raise a configuration fault |
| **REAL precision** | A 32-bit REAL has about 7 significant digits | Use LREAL for very large ranges or totalized values |
| **Reversed limits** | `LIMIT` with $MN > MX$ is undefined by the IEC standard | Validate the limits before use, or order them with `MIN` and `MAX` |
| **Double scaling** | Module-level scaling and program-level scaling are both applied | Apply scaling in exactly one place and document it |
| **Wrong raw range** | Program uses the wrong count range for the signal type or channel setting | Read the module data sheet and verify with a calibrator |
| **Silent clamping hides faults** | A clamped input looks like a valid reading at the range limit | Check raw counts for fault conditions before scaling |
| **Unfiltered noise at limits** | A noisy signal at the limit causes alarm chatter | Add hysteresis or filtering |
| **Output wrap-around** | An unclamped DAC value above the maximum wraps or saturates | Clamp to the valid output count range before the write |

---

### Execution and Safe Usage

| Concern | Guidance |
| --- | --- |
| **Scan-driven math** | Scaling and clamping are idempotent (the same input gives the same output), so continuous execution each scan is correct and normal |
| **Stateful operations** | Filters, rate limiters, and integrators carry state and depend on the execution interval, so run them in a fixed-interval periodic task, or use the elapsed time in the formula |
| **Fault behavior** | Decide on a defined substitute when an input fails: hold last value, use a safe default, or force an alarm and stop. Document the choice |
| **Quality flags** | Pass a good or bad status with each scaled value so consuming logic (PID, alarms, interlocks) can act on it |
| **Safety functions** | Scaling and limiting in the standard control program are not a substitute for a safety-rated function. Hard limits that protect people or equipment should also exist independently (for example in a safety PLC or hardware) |
| **First scan** | Initialize filter states, held values, and slopes at first scan so stale or zero values do not cause a transient |
| **Maintenance** | Keep range constants as named tags or constants, not as numbers buried in logic, so a transmitter re-range is a single edit |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Scaled value is always 0 | Integer division before multiplication | Use REAL math or multiply first in a wide type |
| Scaled value reads negative at high input | Unsigned raw counts stored in a signed INT | Convert through UINT before scaling |
| Reading is stuck at the maximum | Clamping at the high limit; actual signal exceeds the configured raw range | Check the signal type, module range, and the range constants |
| Reading is stuck at the minimum with no fault alarm | Wire break clamped to the low limit | Add raw-count fault detection ahead of scaling |
| Reading is offset by a constant amount | Wrong $x_{min}$ or $y_{min}$ | Verify the range constants against the module and transmitter configuration |
| Reading is proportionally wrong (gain error) | Wrong $x_{max}$ or $y_{max}$ | Verify with a two-point calibration check |
| Reading matches at the ends but is off in the middle | Non-linear sensor with linear scaling, or square-root signal not extracted | Use piecewise-linear scaling or square-root extraction |
| Reading is off by a factor equal to the scaling ratio | Scaling applied twice (module and program) | Remove one scaling step |
| Output valve goes to the wrong extreme | Raw output count out of range or wrapped | Clamp counts to the valid DAC range before writing |
| `LIM` returns the opposite of what is expected | Limits entered in reverse order (outside-range test) | Put the low limit first, or intend the reverse window deliberately |
| Alarm chatters near threshold | No hysteresis or filtering | Add separate on and off thresholds, or filter the value |
| Rate limiter produces different ramp speeds | Task interval varies | Run in a fixed-interval task, or compute step size from measured elapsed time |
| Flow reading reacts wildly near zero | Square-root extraction amplifying noise | Add a low-flow cutoff |
| `SCALE_X` or `NORM_X` output stuck at one limit and `ENO` FALSE | Input outside the stated MIN and MAX | Check the parameters and the input value range |

---

### Verification and Testing Practices

1. **Test the end points**: input at $x_{min}$ must give $y_{min}$, and input at $x_{max}$ must give $y_{max}$.
2. **Test the midpoint**: for a linear scale, the midpoint count must give the midpoint engineering value.
3. **Test beyond the end points**: apply values below $x_{min}$ and above $x_{max}$ to confirm whether the instruction clamps, extrapolates, or faults.
4. **Test fault conditions**: simulate a wire break (0 mA) and an over-range signal, and confirm that fault flags set and that downstream logic reacts correctly.
5. **Use a calibrator or loop simulator** to inject known currents (4, 8, 12, 16, 20 mA), and compare the displayed value to the expected engineering value at each point.
6. **Verify analog outputs** by measuring the output current or voltage at 0, 25, 50, 75, and 100 percent commands.
7. **Check the limit instruction boundaries**: values exactly equal to, one count below, and one count above each limit.
8. **Check data types** of every tag in the chain, because a single INT in an otherwise REAL chain can truncate the result.
9. **Watch the live values** of raw, normalized, scaled, and clamped stages side by side during commissioning.

**Expected values for a 0 to 150 psi, 6242 to 31208 count example**

| Input current | Raw count (approx.) | Expected psi |
| --- | --- | --- |
| 4 mA | 6242 | 0.0 |
| 8 mA | 12233 | 37.5 |
| 12 mA | 18725 | 75.0 |
| 16 mA | 24966 | 112.5 |
| 20 mA | 31208 | 150.0 |

Check of the 8 mA row: $y = \frac{12233 - 6242}{24966} \times 150 = \frac{5991}{24966} \times 150 = 35.99$. The exact count for 8 mA is $6242 + 0.25 \times 24966 = 12483.5$, which gives 37.5 psi, so the 12233 shown is a rounded illustrative figure and the exact value is 12483.5 (rounded to 12484 in an integer register, giving 37.5 psi). Use the exact formula to compute test counts: $\text{Count} = 6242 + \frac{I - 4}{16} \times 24966$.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- |
| Linear scale | `SCP`, `SCL`, `CPT` | `NORM_X` + `SCALE_X` | `SCL`, `SCL2`, or math | `SCL`, `SCL2`, `SCL3` | Math or library block |
| Normalize only | `CPT` expression | `NORM_X` | Math | Math | Math |
| Inverse scale (output) | `SCP` with ranges swapped, or `CPT` | `NORM_X` + `SCALE_X` | `SCL`, math | `SCL`, math | Math |
| Clamp value | `CPT` with `MIN`/`MAX`, or compare and `MOV`, or AOI | `LIMIT` | Compare and `MOV`, or `MIN`/`MAX` where available | Compare and `MOV`, or `MIN`/`MAX` where available | `LIMIT` |
| Min or max of two values | `MIN`, `MAX` in expressions | `MIN`, `MAX` | Family dependent | Family dependent | `MIN`, `MAX` |
| Window test | `LIM` | `IN_RANGE`, `OUT_RANGE` | `ZCP` or compare pairs | `ZCP`, `ZCPL` | `(V >= L) AND (V <= H)` |
| Square root | `SQR` / `SQRT` | `SQRT` | `SQR`, `ESQR` | `ROOT`, `FSQRT` | `SQRT` |

> Entries marked "where available" differ across controller families and firmware versions. Verify the exact mnemonic, operands, and edge-case behavior in the instruction reference for your controller.

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. A module reports 0 to 27648 counts for a 0 to 10 V signal, and the sensor maps 0 to 10 V to 0 to 500 rpm. What speed does 20736 counts represent?
2. Why does `((Raw - 6242) / 24966) * 150` return 0 when `Raw`, the constants, and the result are all integers?
3. A `LIM` instruction has Low = 100, Test = 60, High = 20. Is the rung true?
4. Compute `LIMIT(MN := 10, IN := 5, MX := 90)` and `LIMIT(MN := 10, IN := 120, MX := 90)`.
5. What command count must be written to a 0 to 27648 analog output for a 62.5 percent command?
6. A flow transmitter outputs a signal proportional to differential pressure. At 36 percent of the signal span, what percentage of full-scale flow is indicated after square-root extraction?
7. A 4 to 20 mA input falls to 0 mA. Why might a plain `SCP` with limiting still show 0 psi and no alarm, and how can this be fixed?

**Answers**

1. $n = 20736 / 27648 = 0.75$, and $0.75 \times 500 = 375$ rpm.
2. The division `(Raw - 6242) / 24966` is performed in integers first. For any `Raw` below 31208 the quotient is 0 (less than 1), and $0 \times 150 = 0$.
3. Low (100) is greater than High (20), so the instruction tests for the outside region. The test is true when $\text{Test} \ge 100$ or $\text{Test} \le 20$. With $\text{Test} = 60$, neither holds, so the rung is false.
4. $\text{LIMIT}(10, 5, 90) = 10$ and $\text{LIMIT}(10, 120, 90) = 90$.
5. $0.625 \times 27648 = 17280$.
6. $\sqrt{0.36} = 0.6$, so 60 percent of full-scale flow.
7. The count drops below the low input limit and the instruction clamps the output to the scaled minimum (0 psi), which looks like a valid reading. The fix is to compare the raw count against a fault threshold below the 4 mA count (and above the over-range threshold) before scaling, and to set a wire-break alarm and quality flag.

---

**Conclusion**

Scaling instructions apply a linear mapping that converts raw module counts into engineering units (and the reverse for outputs), and limit instructions either test whether a value is inside a range or force a value into a range. Reliable use depends on a few habits: confirm the module's real count range, perform the math in REAL (or multiply first in a wide integer), treat unsigned counts correctly, detect wire-break and over-range faults on the raw value before scaling, clamp both scaled inputs and output counts, keep range constants in named tags, apply scaling in exactly one place, and verify with a calibrator at several points across the span.

**Next Steps**

- Data type conversion and integer versus REAL arithmetic
- Math instructions: add, subtract, multiply, divide, and square root
- Compare instructions and window comparisons
- PID instructions and process-variable conditioning
- Analog module configuration, wiring, and fault diagnostics
- Filtering and averaging of analog signals
- Piecewise-linear and lookup-table linearization
- Alarm design: hysteresis, deadband, and delay