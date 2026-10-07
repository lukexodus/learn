## Scaling Raw Values to Engineering Units

### Overview

A PLC analog input module converts a field signal (for example 4–20 mA or 0–10 V) into an integer called a **raw count** (also "raw value" or "input word"). A raw count such as `13824` has no physical meaning by itself. **Scaling** is the calculation that maps the raw count onto **engineering units (EU)** such as °C, psi, L/min, m, or % so that program logic, HMIs, alarms, and PID controllers work with meaningful quantities. The inverse operation maps a value in engineering units (or percent) back to a raw count for an analog output module.

**Key Points**

- Scaling is a **mapping between two ranges**: the raw-count range of the module and the engineering-unit range of the instrument.
- The two ranges must both be known exactly: the module's raw range for the configured signal type, and the transmitter's calibrated lower and upper range values (LRV/URV).
- Most scaling is **linear** (a straight line through two points), but some sensors need **non-linear** treatment (square-root extraction, lookup tables, polynomials).
- Correct scaling also requires deliberate handling of data types, overflow, clamping, and out-of-range diagnostics.

### The Two Ranges

| Range | Defined by | Example |
| --- | --- | --- |
| Raw range ($Raw_{min}$ to $Raw_{max}$) | Module type, configured signal range, and data format | 0 to 27648 for a 4–20 mA input in a common normalized format |
| Engineering range ($EU_{min}$ to $EU_{max}$) | Transmitter calibration (LRV to URV) | 0 to 250 psi |

The mapping pairs the raw value at the bottom of the signal (e.g., 4 mA) with $EU_{min}$, and the raw value at the top (e.g., 20 mA) with $EU_{max}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="12">
<title>Linear Scaling Line (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Linear Scaling Line (svg_diagram)</text>
<line x1="90" y1="300" x2="690" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="300" x2="90" y2="50" stroke="#333" stroke-width="1.5" />
<text x="390" y="342" text-anchor="middle">Raw count (module input word)</text>
<text x="28" y="175" text-anchor="middle" transform="rotate(-90 28 175)">Engineering units</text>
<line x1="150" y1="260" x2="630" y2="80" stroke="#1a5fb4" stroke-width="2.5" />
<circle cx="150" cy="260" r="6" fill="#c01c28" />
<circle cx="630" cy="80" r="6" fill="#c01c28" />
<text x="150" y="284" text-anchor="middle">(Raw min, EU min)</text>
<text x="630" y="66" text-anchor="middle">(Raw max, EU max)</text>
<line x1="390" y1="300" x2="390" y2="170" stroke="#888" stroke-dasharray="5,4" />
<line x1="90" y1="170" x2="390" y2="170" stroke="#888" stroke-dasharray="5,4" />
<circle cx="390" cy="170" r="5" fill="#26a269" />
<text x="398" y="162">Live reading</text>
<text x="390" y="318" text-anchor="middle" fill="#555">Raw</text>
<text x="80" y="174" text-anchor="end" fill="#555">EU</text>
<text x="250" y="200" fill="#1a5fb4" font-weight="bold">slope m = EU span / Raw span</text>
</svg>

### Linear Scaling Mathematics

#### Two-Point Form

Given two known points $(Raw_{min}, EU_{min})$ and $(Raw_{max}, EU_{max})$:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\,(EU_{max} - EU_{min})$$

#### Slope-Intercept Form

Define the **gain (slope)** and **offset (intercept)**:

$$m = \frac{EU_{max} - EU_{min}}{Raw_{max} - Raw_{min}}$$



$$b = EU_{min} - m\,Raw_{min}$$



$$EU = m\,Raw + b$$

The slope-intercept form is efficient when the constants are computed once (for example at startup) and reused each scan.

#### Inverse Form (Output Scaling)

$$Raw = Raw_{min} + \frac{EU - EU_{min}}{EU_{max} - EU_{min}}\,(Raw_{max} - Raw_{min})$$

#### Percent-of-Span Intermediate

Scaling is often done in two stages through a normalized fraction or percentage:

$$\text{Percent} = \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \times 100$$



$$EU = EU_{min} + \frac{\text{Percent}}{100}\,(EU_{max} - EU_{min})$$

Percent of span is convenient because PID controllers, valve positions, and analog outputs commonly work in 0–100 %.

#### Resolution in Engineering Units

The smallest reportable step in EU is:

$$\Delta EU = \frac{EU_{max} - EU_{min}}{Raw_{max} - Raw_{min}}$$

This is an upper bound on displayed resolution. The true usable resolution is also limited by the converter's real bit depth, noise, and module accuracy, so a fine-looking $\Delta EU$ does not imply that accuracy.

### Worked Examples

**Example 1: 4–20 mA temperature transmitter on a 12-bit right-justified 0–20 mA module**

Assume a module that maps 0–20 mA onto 0–4095, and a transmitter calibrated 0–200 °C over 4–20 mA.

- Raw at 4 mA: $\frac{4}{20} \times 4095 = 819$
- Raw at 20 mA: $4095$
- Reading: raw = 2457

$$EU = 0 + \frac{2457 - 819}{4095 - 819}(200 - 0) = \frac{1638}{3276} \times 200 = 100\ ^\circ\text{C}$$

**Example 2: 0–10 V flow signal on a normalized 0–27648 module**

Flow range 0–500 L/min. Reading: raw = 8294.

$$EU = 0 + \frac{8294}{27648}(500) \approx 150.0\ \text{L/min}$$

**Example 3: Bipolar signal, ±10 V mapped to −50 to +50 mm displacement**

Assume a raw range of −27648 to +27648. Reading: raw = −13824.

$$EU = -50 + \frac{-13824 - (-27648)}{27648 - (-27648)}(50 - (-50)) = -50 + \frac{13824}{55296}(100) = -25\ \text{mm}$$

**Example 4: Slope-intercept for a pressure transmitter**

Raw range 0–27648 (4–20 mA), EU range 0–250 psi:

$$m = \frac{250}{27648} \approx 0.009042\ \text{psi/count}, \qquad b = 0$$

Raw = 20736 gives $EU = 0.009042 \times 20736 \approx 187.5$ psi.

### Determining the Correct Raw Range

The raw range is **module- and configuration-dependent**. Never assume a range. Confirm it from the module data sheet and the hardware configuration.

| Platform style | Typical raw representation for a nominal range | Notes |
| --- | --- | --- |
| Siemens S7 analog modules (normalized) | 0 to 27648 for 4–20 mA / 0–10 V; −27648 to +27648 for bipolar | Overrange and underrange headroom exists beyond nominal values (e.g., up to about 32511) |
| Generic 12-bit right-justified | 0 to 4095 | Raw resolution equals converter bits |
| Generic 16-bit signed | −32768 to +32767 (bipolar) or 0 to 32767 (unipolar) | Depends on module design |
| Rockwell (Allen-Bradley) modules | Configurable; some modules scale internally to EU using configured signal and EU limits | Behavior varies by module family and data-format setting |
| Modules with EU or percent data formats | Value already in EU (e.g., tenths of a degree) or in percent x 100 | Check whether additional scaling is required; scaling twice is a common error |

*Behavior varies by vendor, module family, firmware, and configuration. The table shows representative examples only.*

**Key Points**

- Some modules perform scaling internally (for example, reporting temperature directly). Applying program-level scaling on top of module scaling produces wrong results.
- The **live-zero** of 4–20 mA means $Raw_{min}$ corresponds to **4 mA**, not 0 mA. Using the 0 mA count as $Raw_{min}$ produces an offset error.
- Underrange and overrange headroom (values slightly below the minimum or above the maximum) is often provided so that wire breaks and saturated transmitters can be detected.

### Handling the 4–20 mA Live Zero on a 0–20 mA-Style Raw Range

When a module reports counts proportional to 0–20 mA, the 4 mA point does not coincide with raw zero:

$$Raw_{4\,mA} = \frac{4}{20}\,Raw_{20\,mA} = 0.2 \times Raw_{20\,mA}$$

The scaling constants are then $Raw_{min} = Raw_{4\,mA}$ and $Raw_{max} = Raw_{20\,mA}$, as in Worked Example 1.

### Scaling Pipeline

```mermaid
flowchart TD
    A[Read raw count from input tag] --> B[Validate: within allowed raw window?]
    B -- No --> C[Set fault flag and select fallback value]
    B -- Yes --> D[Convert raw integer to REAL]
    D --> E[Apply linear scaling to engineering units]
    E --> F{Sensor non-linear?}
    F -- Yes --> G[Apply square root, table, or polynomial]
    F -- No --> H[Optional calibration trim: gain and offset]
    G --> H
    H --> I[Optional filtering]
    I --> J[Clamp to allowed EU limits]
    J --> K[Publish EU tag to logic, PID, HMI, alarms]
```

### Implementation in IEC 61131-3

#### Structured Text: Reusable Input Scaling Block

```iecst
FUNCTION_BLOCK FB_ScaleIn
VAR_INPUT
    RawIn      : INT;              // raw count from module
    RawMin     : REAL := 0.0;      // raw value at 0 % of signal span
    RawMax     : REAL := 27648.0;  // raw value at 100 % of signal span
    EUMin      : REAL := 0.0;      // engineering value at 0 %
    EUMax      : REAL := 250.0;    // engineering value at 100 %
    FaultLow   : REAL := -1000.0;  // raw threshold below which the input is faulted
    FaultHigh  : REAL := 28500.0;  // raw threshold above which the input is faulted
    Clamp      : BOOL := TRUE;     // limit result to [EUMin, EUMax]
END_VAR
VAR_OUTPUT
    EUOut      : REAL;
    Percent    : REAL;
    Fault      : BOOL;
    ConfigErr  : BOOL;
END_VAR
VAR
    rawSpan    : REAL;
    rawReal    : REAL;
END_VAR

rawSpan   := RawMax - RawMin;
rawReal   := INT_TO_REAL(RawIn);
ConfigErr := (rawSpan = 0.0);
Fault     := (rawReal < FaultLow) OR (rawReal > FaultHigh);

IF ConfigErr THEN
    Percent := 0.0;
    EUOut   := EUMin;
ELSE
    Percent := ((rawReal - RawMin) / rawSpan) * 100.0;
    EUOut   := EUMin + (Percent / 100.0) * (EUMax - EUMin);
    IF Clamp THEN
        EUOut := LIMIT(MN := MIN(EUMin, EUMax), IN := EUOut, MX := MAX(EUMin, EUMax));
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

#### Structured Text: Output Scaling Block

```iecst
FUNCTION_BLOCK FB_ScaleOut
VAR_INPUT
    EUIn    : REAL;               // commanded value in engineering units or percent
    EUMin   : REAL := 0.0;
    EUMax   : REAL := 100.0;
    RawMin  : REAL := 0.0;
    RawMax  : REAL := 27648.0;
END_VAR
VAR_OUTPUT
    RawOut  : INT;
END_VAR
VAR
    x       : REAL;
    result  : REAL;
END_VAR

IF EUMax = EUMin THEN
    RawOut := REAL_TO_INT(RawMin);
ELSE
    x      := LIMIT(MN := MIN(EUMin, EUMax), IN := EUIn, MX := MAX(EUMin, EUMax));
    result := RawMin + ((x - EUMin) / (EUMax - EUMin)) * (RawMax - RawMin);
    RawOut := REAL_TO_INT(result);
END_IF;
END_FUNCTION_BLOCK
```

#### Precomputed Gain and Offset

```iecst
// Run once at startup or when the configuration changes
Gain   := (EUMax - EUMin) / (RawMax - RawMin);
Offset := EUMin - Gain * RawMin;

// Run every scan
EUOut := Gain * INT_TO_REAL(RawIn) + Offset;
```

#### Generic Ladder Logic Illustration

```plaintext
Rung 1: Scale raw AI to engineering units (generic scaling instruction)
|--[ ALWAYS ON ]--[ SCALE  In: AI_Raw
|                          InRawMin: 0        InRawMax: 27648
|                          EUMin: 0.0         EUMax: 250.0
|                          Out: Pressure_PSI ]--|

Rung 2: Under/over-range supervision
|--[ AI_Raw < -1000 ]-------------------------( AI_UnderRange )--|
|--[ AI_Raw > 28500 ]-------------------------( AI_OverRange  )--|
```

Common vendor implementations include:

- **Rockwell Logix `SCL` / `SCP`:** rate-based scaling, where the rate is $\frac{Scaled_{max} - Scaled_{min}}{Raw_{max} - Raw_{min}}$; `SCP` applies scale with limiting.
- **Siemens `NORM_X` followed by `SCALE_X`:** normalizes the raw value to a 0.0–1.0 fraction, then scales the fraction to the target range.
- **Other platforms** provide comparable instructions or expect the calculation to be written explicitly.

*Instruction names, parameters, data types, and limiting behavior differ by platform and version. Consult the platform's instruction reference.*

### Data Type, Precision, and Overflow

#### Convert to REAL Before Dividing

Integer division truncates. In an integer-only expression, the ratio $\frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}$ evaluates to 0 or 1 for almost every raw value.

```iecst
// WRONG: integer division truncates the ratio to 0 (or 1 at full scale)
EU := (Raw - RawMin) / (RawMax - RawMin) * 250;

// CORRECT: convert to floating point first
EU := (INT_TO_REAL(Raw) - RawMin) / (RawMax - RawMin) * 250.0;
```

#### Intermediate Overflow in 16-bit Integer Arithmetic

Multiplying before dividing can overflow a 16-bit `INT` (range −32768 to +32767). For example, $13824 \times 250 = 3{,}456{,}000$, far beyond 16-bit range. Depending on platform, this can wrap, saturate, or fault. Solutions:

- Perform the arithmetic in `REAL`, or
- Widen to 32-bit `DINT` before the multiplication.

#### Fixed-Point (Scaled-Integer) Scaling

When floating point is unavailable or undesirable, keep results as scaled integers (for example tenths of a degree) using `DINT` intermediates:

```iecst
// Result in tenths of a degree C: range 0.0 to 200.0 C -> 0 to 2000
TempX10 := DINT_TO_INT( ((INT_TO_DINT(Raw) - 819) * 2000) / (4095 - 819) );
```

Truncation error is up to one unit of the scaled-integer result, so choose the fixed-point scale factor to keep quantization smaller than the required measurement resolution. Multiplying before dividing preserves precision but requires the wider intermediate type.

#### Floating-Point Considerations

Single-precision `REAL` has about 7 significant decimal digits. This is sufficient for typical instrumentation but can matter for totalizers (accumulating small increments into a large sum). Use `LREAL` or an integer accumulator for long-term totalization where the platform supports it. [Inference] The point at which accumulated rounding error becomes visible depends on the increment size and total magnitude.

### Clamping and Range Supervision

Scaling does not by itself distinguish "the process is at 100 %" from "the transmitter is saturated or the wire is broken." Good practice separates these:

1. **Fault window on raw counts:** compare the raw value against thresholds outside the nominal range to detect wire break, short circuit, or a failed transmitter.
2. **Clamp on engineering result** after fault evaluation, so downstream logic never sees absurd values.
3. **Fallback strategy** on fault: hold last good value, substitute a safe default, or force the loop to manual, depending on the process design.

**Example: 4–20 mA supervision thresholds (illustrative)**

| Condition | Approximate current | Interpretation |
| --- | --- | --- |
| Below about 3.6 mA | Under 3.6 mA | Likely wire break, no loop power, or transmitter failure |
| 3.8 to 4.0 mA | Slightly below the live zero | Possible underrange or downscale saturation |
| 4 to 20 mA | Nominal span | Normal measurement |
| 20.0 to 20.5 mA | Slightly above span | Possible overrange or upscale saturation |
| Above about 21 mA | Well above span | Likely transmitter fault or upscale failure signaling |

Fault thresholds depend on the transmitter's configured failure mode (for example NAMUR NE43-style signaling) and on the module's diagnostic settings. Set them according to the instrument documentation and application requirements.

### Non-Linear Scaling

#### Square-Root Extraction for Differential-Pressure Flow

Orifice-plate and similar devices produce a differential pressure proportional to the square of flow. If the transmitter outputs a signal linear with $\Delta P$, flow must be recovered by a square root:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

In percent-of-span terms:

$$Q_{\%} = 100\sqrt{\frac{\Delta P_{\%}}{100}}$$

```iecst
// DPPct: differential pressure in percent of span (0-100), already linearly scaled
IF DPPct < LowFlowCutoffPct THEN         // e.g., 1 % to 5 % of DP span
    FlowPct := 0.0;                       // suppress noise-driven flow readings near zero
ELSE
    FlowPct := 100.0 * SQRT(DPPct / 100.0);
END_IF;
Flow := FlowMax * FlowPct / 100.0;
```

**Key Points**

- Near zero, the square-root function has very high gain, so noise on the DP signal becomes large apparent flow. A **low-flow cutoff** is standard practice.
- Some smart transmitters perform square-root extraction internally. Applying it in the PLC as well gives a doubly compressed (wrong) result. Confirm where extraction occurs.
- Flow compensation for temperature, pressure, or density is a separate calculation applied after basic scaling.

**Example:** DP at 25 % of span gives $Q_{\%} = 100\sqrt{0.25} = 50\ \%$ of maximum flow.

#### Thermocouples and RTDs

Temperature sensors are non-linear in their raw electrical output. Dedicated modules generally linearize internally using standard reference tables or polynomials, for example including cold-junction compensation for thermocouples. Such modules commonly return temperature in engineering units (for example tenths of a degree) as integers. Confirm the data format and the implied decimal place before using the value. For raw-millivolt or raw-resistance modules, linearization must be implemented in the program using the sensor standard's polynomial or a lookup table.

#### Piecewise-Linear Interpolation (Lookup Tables)

For irregular tanks (strapping tables), valve characterization, or empirically calibrated sensors, use a table of breakpoints $(x_i, y_i)$ with linear interpolation between neighbors:

$$y = y_i + (x - x_i)\,\frac{y_{i+1} - y_i}{x_{i+1} - x_i}, \qquad x_i \le x \le x_{i+1}$$

```iecst
FUNCTION_BLOCK FB_Interp
VAR_INPUT
    X : REAL;
END_VAR
VAR_OUTPUT
    Y : REAL;
    OutOfTable : BOOL;
END_VAR
VAR CONSTANT
    N : INT := 6;                      // number of table points
END_VAR
VAR
    XTab : ARRAY[0..5] OF REAL := [0.0, 10.0, 25.0, 50.0, 75.0, 100.0];   // strictly increasing
    YTab : ARRAY[0..5] OF REAL := [0.0, 4.0, 12.0, 30.0, 58.0, 100.0];
    i    : INT;
END_VAR

OutOfTable := FALSE;
IF X <= XTab[0] THEN
    Y := YTab[0];
    OutOfTable := (X < XTab[0]);
ELSIF X >= XTab[N-1] THEN
    Y := YTab[N-1];
    OutOfTable := (X > XTab[N-1]);
ELSE
    FOR i := 0 TO N-2 DO
        IF (X >= XTab[i]) AND (X < XTab[i+1]) THEN
            Y := YTab[i] + (X - XTab[i]) * (YTab[i+1] - YTab[i]) / (XTab[i+1] - XTab[i]);
            EXIT;
        END_IF;
    END_FOR;
END_IF;
END_FUNCTION_BLOCK
```

The x-values must be strictly increasing, or the division could be by zero or the search could select the wrong segment.

#### Polynomial Scaling

Sensors characterized by a calibration polynomial use:

$$y = a_0 + a_1 x + a_2 x^2 + a_3 x^3$$

Evaluate with Horner's method to reduce multiplications and improve numerical behavior:

$$y = a_0 + x\,(a_1 + x\,(a_2 + x\,a_3))$$

### Calibration Trim (Gain and Offset Correction)

After loop checks, residual offset or gain error can be corrected in software by adding a trim stage after basic scaling:

$$EU_{corrected} = G \cdot EU + O$$

Given two calibration points with known true values $(t_1, t_2)$ and measured values $(y_1, y_2)$:

$$G = \frac{t_2 - t_1}{y_2 - y_1}, \qquad O = t_1 - G\,y_1$$

**Example:** True 0.0 reads 0.4 and true 100.0 reads 100.2. Then $G = \frac{100 - 0}{100.2 - 0.4} \approx 1.002$ and $O = 0 - 1.002 \times 0.4 \approx -0.401$.

Guidelines:

- Prefer correcting the root cause (instrument calibration, transmitter range setting, wrong scaling limits) before applying software trim.
- Document any trim values, keep them in retentive or configuration storage, and record the calibration date.
- Trim compensates only for repeatable, linear errors; it cannot correct noise, drift, or non-linearity.

### Common Engineering-Unit Conversions

Scaling to a native unit is often followed by a display-unit conversion:

| Conversion | Formula |
| --- | --- |
| °C to °F | $T_F = 1.8\,T_C + 32$ |
| °F to °C | $T_C = \frac{T_F - 32}{1.8}$ |
| psi to kPa | $P_{kPa} = 6.894757\,P_{psi}$ |
| bar to psi | $P_{psi} = 14.50377\,P_{bar}$ |
| gpm to L/min | $Q_{L/min} = 3.785412\,Q_{gpm}$ |
| mA to percent of 4–20 mA span | $\% = \frac{I - 4}{16} \times 100$ |
| Percent of span to mA (4–20) | $I = 4 + 16\,\frac{\%}{100}$ |

### Scaling Location: Transmitter, Module, or PLC Program

| Location | Description | Considerations |
| --- | --- | --- |
| Transmitter | LRV and URV configured in the instrument (for example via HART) | Defines what 4 mA and 20 mA mean physically; the PLC scaling must use the same range |
| Module | Module converts to EU or percent using configured limits | Reduces program work; scaling limits are hidden in hardware configuration, so document them |
| PLC program | Explicit function block or instruction | Transparent and portable; keep constants in one place (configuration structure or tags) |
| HMI/SCADA | Scaling applied in the display layer | Risk of the display disagreeing with the PLC values used for control; avoid duplicating scaling across layers |

**Key Points**

- Scale **once**, in a single well-defined place, and pass engineering values to everything else.
- A changed transmitter range (for example re-ranged from 0–250 to 0–400 psi) requires a matching change to the scaling constants. Mismatched ranges are a leading cause of "the reading is wrong by a constant factor" faults.
- Keep scaling constants as **named parameters** (tags or a configuration structure), not as literals scattered through logic.

### Filtering and Order of Operations

Linear operations commute with a linear filter, so filtering raw counts and then scaling gives the same result as scaling and then filtering. For non-linear stages (square root, tables), the order matters:

- Filter the linearly scaled DP signal **before** square-root extraction to limit noise amplification near low flow.
- Apply fault checks on the **unfiltered** raw count so a wire break is detected promptly rather than smoothed away.

First-order exponential filter (per cyclic execution):

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \quad 0 < \alpha \le 1$$

### Verification and Test Procedure

Validate scaling with known injected values across the span:

| Injected (mA) | Percent of span | Expected raw (0–27648 basis) | Expected EU (0–250 psi) |
| --- | --- | --- | --- |
| 4 | 0 | 0 | 0.0 |
| 8 | 25 | 6912 | 62.5 |
| 12 | 50 | 13824 | 125.0 |
| 16 | 75 | 20736 | 187.5 |
| 20 | 100 | 27648 | 250.0 |

Recommended checks:

1. Compare the raw count in the PLC to the expected raw value to verify the module and wiring.
2. Compare the EU value to the expected EU to verify scaling constants.
3. Test below 4 mA and above 20 mA to verify the fault and clamp behavior.
4. Test negative and zero-span configuration errors (for example $Raw_{max} = Raw_{min}$) to verify that the code handles them without a divide-by-zero fault.
5. Record as-found and as-left values.

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Reading offset by a constant at all points | Using the 0 mA raw count as $Raw_{min}$ for a 4–20 mA signal | Use the raw value at 4 mA |
| Reading wrong by a constant multiplicative factor | Transmitter range differs from the scaling range | Align LRV/URV with $EU_{min}$/$EU_{max}$ |
| Result is always 0 or a step function | Integer division truncation | Convert to `REAL` before dividing |
| Sudden wrap to negative or erratic large values | 16-bit intermediate overflow | Use `REAL` or `DINT` intermediates |
| Value double-scaled (for example 10 times too small) | Module already reports EU or tenths | Check data format; remove redundant scaling or apply the decimal factor |
| Flow reading jumps near zero | Square-root gain at low DP | Add low-flow cutoff and filtering |
| Flow reading too high at mid-range | Square root applied twice, or applied when not needed | Confirm whether the transmitter already extracts the root |
| Value stuck at clamp limit | Saturated sensor, wrong range, or wire break | Check raw count, loop current, and fault window |
| Output valve travels wrong span | Output range mismatch between module and positioner | Verify output range setting and $Raw_{min}$/$Raw_{max}$ used for the output |

### Design Best Practices

- Store $Raw_{min}$, $Raw_{max}$, $EU_{min}$, and $EU_{max}$ in a per-channel configuration structure so they are visible, documented, and adjustable.
- Use one reusable scaling function block for all analog channels rather than duplicating inline math.
- Validate configuration (for example zero span, min greater than max) and raise a configuration error instead of allowing a division fault.
- Keep the scaled value, the raw value, and a quality/fault flag together so downstream logic and the HMI can react to bad-quality data.
- Handle bad quality deliberately: hold last good, substitute a safe value, or transfer control to manual, according to the process risk assessment.
- Label tags with engineering units and range in descriptions (for example `PT101_PV [psi, 0-250]`).
- Use `REAL` (or `LREAL` where needed) for arithmetic; document any fixed-point scaling factors.
- Re-verify scaling after any transmitter replacement, re-ranging, module replacement, or firmware change.

### Common Pitfalls

- Assuming a raw range without checking the module documentation and hardware configuration.
- Treating 4 mA as zero counts.
- Applying scaling both in the module and in the program.
- Omitting fault detection because the scaled value "looks reasonable."
- Multiplying 16-bit integers and overflowing before the division.
- Hard-coding range constants in many places so they diverge after a re-range.
- Applying square-root extraction twice or not at all.
- Clamping before checking for faults, which hides wire breaks.
- Forgetting the decimal-place convention of module outputs reported as scaled integers.

### Conclusion

Scaling turns integer counts from an analog module into engineering values that the control logic and operators can interpret. The core operation is a linear mapping defined by two paired points, but robust implementations also account for the live-zero, data types and overflow, clamping, fault detection, non-linear sensors, calibration trim, and consistent location of the scaling calculation. Confirming that the raw range, the transmitter range, and the program constants agree, and verifying them with injected test signals, is what makes the scaled value trustworthy.

**Related Topics**

- Analog input module configuration (signal types, filters, diagnostics)
- Analog output scaling and fail-state configuration
- Wire-break, over-range, and under-range diagnostics
- Thermocouple, RTD, and cold-junction compensation
- Square-root flow extraction and flow compensation
- Digital filtering: moving average, low-pass, and median
- PID control with scaled process variables
- Loop calibration and instrument maintenance records
- Fixed-point arithmetic and numerical precision in PLCs
- HMI/SCADA tag scaling and unit conversion