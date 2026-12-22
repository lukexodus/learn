## Scaling Raw Counts to Process Values


### Overview

A PLC analog input module digitizes a continuous electrical signal (current or voltage) with an analog-to-digital converter (ADC) and presents the result to the program as an integer called a **raw count**. A **process value** (also called a *process variable*, PV, or engineering value) is the physical quantity that the signal represents, such as pressure in bar, temperature in °C, or flow in m³/h. **Scaling** is the mathematical conversion from raw count to process value.

This topic focuses on the practical workflow of turning raw counts into trustworthy process values: identifying the correct ranges, applying the conversion, handling data types and precision, rejecting invalid readings, and verifying the result.

**Key Points**

- A raw count has no physical meaning until it is mapped to a process range.
- Three ranges must be known and kept distinct: the **process range** (what the instrument measures), the **signal range** (what the instrument outputs electrically), and the **count range** (what the module reports for that signal).
- The conversion is a linear mapping defined by two reference points for most transmitters, and requires additional processing for non-linear sensors.
- Scaling should be done in floating-point arithmetic, once, in a single tested location, with a validity status accompanying the result.
- Count ranges, over-range limits, and diagnostic values differ between manufacturers, module families, and configurations. Always confirm them in the module data sheet and hardware configuration.

### The Conversion Chain

```mermaid
flowchart LR
    A[Physical process<br/>0 to 10 bar] --> B[Sensor and transmitter<br/>4 to 20 mA]
    B --> C[Analog input channel<br/>ADC]
    C --> D[Raw count<br/>INT or WORD]
    D --> E[Validity check<br/>underrange, overrange, wire break]
    E --> F[Scaling<br/>count to engineering units]
    F --> G[Clamp and filter<br/>optional]
    G --> H[Process value<br/>REAL in bar]
    H --> I[Control, alarms, HMI, historian]
```

| Stage | Quantity | Example |
| --- | --- | --- |
| Process | Measured variable | Tank pressure, 0 to 10 bar |
| Transmitter output | Electrical signal | 4 to 20 mA |
| Module channel | Raw count | 0 to 27648 (Siemens-style nominal range) |
| Program | Process value | 0.0 to 10.0 bar (REAL) |

### Understanding Raw Counts

#### How an ADC Produces Counts

An ADC with $n$ bits of resolution divides its input span into $2^n$ discrete codes. The ideal relationship between input and code is:

$$\text{code} = \text{round}\left(\frac{V_{in} - V_{min}}{V_{max} - V_{min}} \times (2^n - 1)\right)$$

A 12-bit converter gives 4096 codes (0 to 4095). A 16-bit converter gives 65536 codes. Many PLC modules do not expose the raw ADC code directly. Instead they present a **normalized count** over a manufacturer-defined range, with extra headroom above the nominal maximum to represent over-range.

#### Count Conventions (Illustrative)

| Convention | Typical unipolar range | Typical bipolar range | Notes |
| --- | --- | --- | --- |
| Siemens S7 analog modules | 0 to 27648 | -27648 to +27648 | Headroom above nominal (for example to about 32511) signals overrange, and special values indicate faults |
| Generic 12-bit ADC | 0 to 4095 | -2048 to +2047 | Unscaled ADC output |
| Generic 16-bit ADC | 0 to 65535 | -32768 to +32767 | Unscaled ADC output |
| Rockwell Logix analog modules | Configurable, often in engineering units or full integer range | Configurable | Module profile determines format |
| Engineering-unit-reporting modules | Value already in module-defined units | Same | Temperature modules often report tenths of a degree |

[Unverified] Exact ranges and fault encodings depend on the module model, firmware, and configuration. Treat the table as orientation and verify against the manufacturer's documentation.

#### Mapping Signal to Count for 4 to 20 mA

If a module maps 4 mA to $R_{min}$ and 20 mA to $R_{max}$, the current corresponding to a count $R$ is:

$$I = 4 + \frac{R - R_{min}}{R_{max} - R_{min}} \times 16\ \text{mA}$$

For $R_{min} = 0$ and $R_{max} = 27648$, a count of 13824 gives 12 mA.

For a 0 to 20 mA channel configuration the same formula applies with 0 mA in place of 4 mA, and the span is 20 mA.

### Core Scaling Equation

Let $R$ be the raw count, $R_{min}$ and $R_{max}$ the counts at the lower and upper range, and $PV_{min}$ and $PV_{max}$ the process values at those points.

$$PV = PV_{min} + \frac{R - R_{min}}{R_{max} - R_{min}} \times (PV_{max} - PV_{min})$$

Equivalent slope-intercept form:

$$m = \frac{PV_{max} - PV_{min}}{R_{max} - R_{min}}, \qquad b = PV_{min} - m \cdot R_{min}$$



$$PV = m \cdot R + b$$

The slope $m$ is the process-value change per count, which is the **scaled resolution step**.

```mermaid
flowchart TD
    A[Raw count R] --> B[Subtract Rmin]
    B --> C[Divide by Rmax minus Rmin<br/>gives normalized fraction N]
    C --> D[Multiply by PVmax minus PVmin]
    D --> E[Add PVmin]
    E --> F[Process value PV]
```

### Worked Examples

#### Example 1: Pressure, 4 to 20 mA, Nominal Count Range

**Example**

Transmitter: 0 to 10 bar, 4 to 20 mA. Module count range: 0 to 27648.

For $R = 20736$:

$$PV = 0 + \frac{20736 - 0}{27648 - 0} \times (10 - 0) = 7.5\ \text{bar}$$

**Output**

| Raw count | Signal (mA) | Process value (bar) |
| --- | --- | --- |
| 0 | 4.0 | 0.00 |
| 6912 | 8.0 | 2.50 |
| 13824 | 12.0 | 5.00 |
| 20736 | 16.0 | 7.50 |
| 27648 | 20.0 | 10.00 |

#### Example 2: Temperature with Negative Lower Range

**Example**

Transmitter: -50 to 150 °C, 4 to 20 mA. Count range: 0 to 27648.

$$PV = -50 + \frac{R}{27648} \times 200$$

For $R = 6912$:

$$PV = -50 + 0.25 \times 200 = 0\ °C$$

#### Example 3: Generic 12-bit ADC (0 to 4095) for a 0 to 10 V Signal

**Example**

A 0 to 10 V position sensor represents 0 to 500 mm. Count range: 0 to 4095.

$$PV = \frac{R}{4095} \times 500$$

For $R = 2048$:

$$PV = \frac{2048}{4095} \times 500 \approx 250.06\ \text{mm}$$

The result is slightly above 250 mm because 2048 is not exactly half of 4095. This is a normal quantization effect.

#### Example 4: Module Count Range Does Not Start at Zero

When 4 to 20 mA is mapped by the module to a count range that excludes the lower portion (for example a hypothetical module that reports 4 mA as 4000 and 20 mA as 20000), set $R_{min} = 4000$ and $R_{max} = 20000$ rather than assuming 0 to full scale.

**Example**

Transmitter: 0 to 100 percent level. Counts: 4000 to 20000. For $R = 12000$:

$$PV = 0 + \frac{12000 - 4000}{20000 - 4000} \times 100 = 50\ \%$$

If $R_{min}$ were wrongly set to 0, the result would be $\frac{12000}{20000} \times 100 = 60\ \%$, a 10 percent error. This is a common commissioning mistake.

### Data Types and Numerical Precision

| Data type | Typical use in scaling | Caution |
| --- | --- | --- |
| `INT` / `WORD` (16-bit) | Raw count from module | Signed vs unsigned interpretation must match the module |
| `DINT` (32-bit) | Intermediate integer math | Prevents overflow in multiplication |
| `REAL` (32-bit float) | Scaled process value | About 7 significant decimal digits |
| `LREAL` (64-bit float) | High-precision totals or long calculations | Not available or slower on some controllers |

Key rules:

1. Convert the raw count to `REAL` before dividing.
2. Do not perform scaling with 16-bit integer math, because intermediate products overflow. For example $27648 \times 100 = 2{,}764{,}800$ exceeds the 16-bit signed maximum of 32767.
3. Integer division truncates. With integer arithmetic, $\frac{276 \times 100}{27648}$ evaluates to 0 when the true value is approximately 0.998.
4. Take care when converting `REAL` back to integer. Rounding behavior (truncate vs round to nearest) varies by instruction and platform.

If integer-only scaling is unavoidable (for example on very small controllers), multiply first using a wider type and divide last:

$$PV_{x10} = \frac{(R - R_{min}) \times (PV_{max,x10} - PV_{min,x10})}{R_{max} - R_{min}} + PV_{min,x10}$$

Here a fixed-point representation with an implied decimal factor (such as tenths) preserves resolution.

### Validity Checking Before Scaling

Scaling an invalid count produces a plausible-looking but wrong process value. Check validity first.

| Condition | Typical indicator | Typical action |
| --- | --- | --- |
| Wire break or open loop on 4 to 20 mA | Count below live-zero threshold, or module diagnostic bit | Raise fault, hold last good value or use safe default |
| Underrange | Count below $R_{min}$ by more than a tolerance | Flag, optionally clamp |
| Overrange | Count above $R_{max}$ by more than a tolerance | Flag, optionally clamp |
| Module fault or channel error | Module diagnostic, special error count | Raise fault |
| Rate-of-change violation | Change per scan exceeds a physical limit | Flag as suspect |

The 4 mA **live zero** allows distinction between a valid lowest reading and a broken circuit. The NAMUR NE43 recommendation commonly places failure signaling outside roughly 3.8 to 20.5 mA. [Unverified] Specific thresholds depend on the transmitter configuration and manufacturer.

```mermaid
flowchart TD
    A[Read raw count] --> B{Module diagnostic OK?}
    B -- No --> X[Set channel fault<br/>quality = bad]
    B -- Yes --> C{Count below live-zero threshold?}
    C -- Yes --> Y[Set wire-break / underrange fault<br/>quality = bad]
    C -- No --> D{Count above overrange threshold?}
    D -- Yes --> Z[Set overrange fault<br/>quality = bad or uncertain]
    D -- No --> E[Scale to process value]
    E --> F[Optional clamp]
    F --> G[Optional filter]
    G --> H[Quality = good<br/>store as last good value]
    X --> I[Apply fault strategy]
    Y --> I
    Z --> I
```

Fault strategy options include:

- Hold the last good value for a limited time.
- Substitute a predefined safe value.
- Switch to a redundant instrument (for example median or 2-out-of-3 voting).
- Trip to a safe state.

The correct strategy depends on the process and risk assessment, so it should be defined in the functional specification rather than assumed.

### Implementation Patterns

#### Pattern 1: Stateless Scaling Function (Structured Text)

**Example**

```iecst
FUNCTION FC_CountToPV : REAL
VAR_INPUT
    rawCount : INT;
    rawMin   : REAL;
    rawMax   : REAL;
    pvMin    : REAL;
    pvMax    : REAL;
END_VAR
VAR
    span : REAL;
END_VAR

span := rawMax - rawMin;

IF ABS(span) < 1.0E-9 THEN
    FC_CountToPV := pvMin;   // Invalid configuration, return lower value
    RETURN;
END_IF;

FC_CountToPV := pvMin + ((INT_TO_REAL(rawCount) - rawMin) / span) * (pvMax - pvMin);
END_FUNCTION
```

Usage:

```iecst
Tank1_Pressure_bar := FC_CountToPV(
    rawCount := Tank1_PT_Raw,
    rawMin   := 0.0,
    rawMax   := 27648.0,
    pvMin    := 0.0,
    pvMax    := 10.0);
```

#### Pattern 2: Function Block with Validity, Clamping, and Hold-Last-Good

**Example**

```iecst
FUNCTION_BLOCK FB_ScaleAI
VAR_INPUT
    rawCount     : INT;
    rawMin       : REAL := 0.0;
    rawMax       : REAL := 27648.0;
    pvMin        : REAL := 0.0;
    pvMax        : REAL := 100.0;
    rawFaultLow  : INT  := -1;       // Placeholder: set from module documentation
    rawFaultHigh : INT  := 29000;    // Placeholder: set from module documentation
    clampEnable  : BOOL := TRUE;
END_VAR
VAR_OUTPUT
    pv           : REAL;
    faultLow     : BOOL;
    faultHigh    : BOOL;
    cfgError     : BOOL;
    quality      : BOOL;   // TRUE = good
END_VAR
VAR
    span     : REAL;
    calc     : REAL;
    lastGood : REAL;
END_VAR

span     := rawMax - rawMin;
cfgError := ABS(span) < 1.0E-9;
faultLow := rawCount < rawFaultLow;
faultHigh:= rawCount > rawFaultHigh;
quality  := NOT (faultLow OR faultHigh OR cfgError);

IF quality THEN
    calc := pvMin + ((INT_TO_REAL(rawCount) - rawMin) / span) * (pvMax - pvMin);

    IF clampEnable THEN
        IF pvMax >= pvMin THEN
            calc := LIMIT(pvMin, calc, pvMax);
        ELSE
            calc := LIMIT(pvMax, calc, pvMin);
        END_IF;
    END_IF;

    lastGood := calc;
    pv := calc;
ELSE
    pv := lastGood;
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- The fault thresholds shown are placeholders. Set them from the module documentation for the configured range.
- Holding the last good value indefinitely can hide a failed sensor. Pair it with a latched alarm and, where required, a timeout.
- Handling for inverted ranges ($PV_{max} < PV_{min}$) is included in the clamp.

#### Pattern 3: Normalize and Scale Pair

Many platforms separate the operation into two instructions: one that converts a value into a 0.0 to 1.0 fraction, and one that maps the fraction to an output range. This split is convenient because the same normalized value can feed several outputs (for example a percent display and an engineering value).

**Example (Siemens-style pseudocode)**

```iecst
norm := NORM_X(MIN := 0, VALUE := Tank1_PT_Raw, MAX := 27648);
Tank1_Pressure_bar := SCALE_X(MIN := 0.0, VALUE := norm, MAX := 10.0);
Tank1_Percent      := SCALE_X(MIN := 0.0, VALUE := norm, MAX := 100.0);
```

[Unverified] Instruction names, parameter order, and clamping behavior differ across vendors and software versions. Confirm in the current documentation.

#### Vendor Scaling Instructions (Orientation)

| Platform | Typical instruction or approach |
| --- | --- |
| Siemens TIA Portal | `NORM_X` and `SCALE_X` |
| Siemens STEP 7 classic | Library functions `FC105` (scale) and `FC106` (unscale) |
| Rockwell Studio 5000 | `SCL`, `SCP`, or module-level scaling configuration |
| Omron | `SCL`, `SCL2`, `SCL3` family |
| Mitsubishi | `SCL` or equivalent, series-dependent |
| CODESYS | Library function or user-defined function |

### Module-Level vs Program-Level Scaling

| Approach | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Module-level (hardware configuration) | Module is configured to deliver values in engineering units or a chosen range | Less program code, consistent display in diagnostics | Parameters live in hardware configuration, harder to adjust at runtime, behavior is module-specific |
| Program-level (function or function block) | Program converts counts using parameters | Portable, testable, adjustable, explicit | Requires code and parameter management |
| HMI/SCADA-level | Display layer scales raw values | Quick to implement | Duplicates logic, risks mismatch with PLC, not available to control logic |

Recommended practice is to scale in exactly one place, preferably the PLC program or module configuration, and to pass the resulting process value to all consumers. Scaling the same signal in more than one layer often causes disagreements between displays and alarms.

### Inverse Operation: Process Value to Raw Count

For analog outputs (valve positions, drive speed references), the same relationship is inverted:

$$R = R_{min} + \frac{PV - PV_{min}}{PV_{max} - PV_{min}} \times (R_{max} - R_{min})$$

**Example**

A 0 to 100 percent valve command through a 4 to 20 mA output with counts 0 to 27648. For 62.5 percent:

$$R = \frac{62.5}{100} \times 27648 = 17280$$

The corresponding current is $4 + 0.625 \times 16 = 14$ mA.

Before writing the result to the output module, limit it to the valid count range and convert to the integer type expected by the module. Writing a value beyond the permitted range can cause wrap-around or a module error.

### Resolution and Accuracy

#### Scaled Resolution

The smallest change representable in process units is the slope:

$$\Delta PV = \frac{PV_{max} - PV_{min}}{R_{max} - R_{min}}$$

| Count range | Process span | Resolution per count |
| --- | --- | --- |
| 0 to 27648 | 0 to 10 bar | about 0.000362 bar |
| 0 to 4095 | 0 to 10 bar | about 0.002442 bar |
| 0 to 27648 | -50 to 150 °C | about 0.007234 °C |

#### Resolution vs Accuracy

Resolution is how finely the value is represented. Accuracy is how close the value is to the true process value. A fine scaled resolution does not imply high accuracy. Accuracy is limited by the sensor, transmitter, wiring, ADC linearity, temperature drift, and calibration. [Inference] Effective resolution of real modules is often lower than the nominal bit count because of noise and filtering.

For a total accuracy specification of $\pm 0.25\%$ of span over 0 to 10 bar:

$$\text{error} = \pm 0.0025 \times 10 = \pm 0.025\ \text{bar}$$

Reporting values with more decimal places than this uncertainty supports can give a false impression of precision, so choose display precision accordingly.

### Filtering and Noise Handling

Raw counts typically contain noise. A common remedy is a first-order low-pass filter applied after scaling (or to the count before scaling):

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the sample time and $T_f$ is the filter time constant. A larger $T_f$ gives smoother values but more lag. Many modules offer built-in averaging, which should be accounted for so that filtering is not applied redundantly.

Other approaches include a moving average over $N$ samples, a median filter to reject spikes, and a deadband to suppress insignificant changes on displays and logs.

Order of operations (a common choice, to be confirmed for the application): validity check, scaling, clamping, filtering, then alarm evaluation.

### Non-Linear Signals

Linear scaling is valid only when the process value is proportional to the signal. Common exceptions:

| Measurement | Relationship | Typical handling |
| --- | --- | --- |
| Differential-pressure flow | Flow proportional to $\sqrt{\Delta P}$ | Square-root extraction after linear scaling of $\Delta P$ |
| Thermocouple | Non-linear voltage vs temperature | Module-internal linearization or polynomial / table |
| RTD (for example Pt100) | Slightly non-linear resistance vs temperature | Module-internal linearization or Callendar-Van Dusen equation |
| Tank volume (horizontal or conical tanks) | Non-linear level-to-volume | Strapping table or geometric formula |
| Valve flow characteristic | Equal-percentage or other | Characterization curve |

For differential-pressure flow, a typical sequence is:

$$\Delta P = \text{linear scale of count}, \qquad Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

For piecewise-linear tables, interpolate between the two nearest table points:

$$PV = PV_i + \frac{x - x_i}{x_{i+1} - x_i} \times (PV_{i+1} - PV_i)$$

### Calibration Correction

After installation, a two-point check against a reference often reveals small gain and offset errors. A correction can be applied to the scaled value:

$$PV_{corr} = G \cdot PV + O$$

With reference values $PV_{ref,1}$, $PV_{ref,2}$ and measured values $PV_{meas,1}$, $PV_{meas,2}$:

$$G = \frac{PV_{ref,2} - PV_{ref,1}}{PV_{meas,2} - PV_{meas,1}}, \qquad O = PV_{ref,1} - G \cdot PV_{meas,1}$$

Store $G$ and $O$ as protected, retentive parameters with a record of date, instrument, and responsible person. Prefer correcting at the transmitter when possible so that the PLC value remains consistent with local indicators.

### Parameter Management

Hard-coded numbers scattered across a program are a major source of errors. Organize scaling data in a structure:

**Example**

```iecst
TYPE UDT_AnalogParam :
STRUCT
    tagName    : STRING[32];
    unit       : STRING[10];
    rawMin     : REAL;
    rawMax     : REAL;
    pvMin      : REAL;
    pvMax      : REAL;
    rawFaultLo : INT;
    rawFaultHi : INT;
    gain       : REAL := 1.0;
    offset     : REAL := 0.0;
    lastCalDate: DATE;
END_STRUCT
END_TYPE
```

| Practice | Benefit |
| --- | --- |
| One parameter set per channel | Clear traceability |
| Same parameter source for PLC and HMI | Consistent displays and alarm limits |
| Include units as text or code | Prevents unit mix-ups |
| Version the parameter set | Change history |
| Protect write access | Prevents accidental changes |

### Commissioning and Verification Procedure

1. Obtain the instrument data: measurement range, output signal, failure mode.
2. Confirm the module channel configuration: signal type, range, filter, diagnostics.
3. Confirm the count range for that configuration in the module manual.
4. Enter $R_{min}$, $R_{max}$, $PV_{min}$, $PV_{max}$ and the fault thresholds.
5. Inject a known signal with a loop calibrator at 0, 25, 50, 75, and 100 percent of span.
6. Compare the process value against the expected value and record the deviation.
7. Test faults: open the loop and over-range, and verify the fault flags and the fallback behavior.
8. Verify HMI display, units, alarm limits, and trend scaling.
9. Document the results on the loop check sheet.

**Example: Verification Record**

| Applied (mA) | Expected (bar) | Raw count | Displayed (bar) | Deviation (% span) | Result |
| --- | --- | --- | --- | --- | --- |
| 4.00 | 0.00 | 0 | 0.00 | 0.00 | Pass |
| 8.00 | 2.50 | 6912 | 2.50 | 0.00 | Pass |
| 12.00 | 5.00 | 13824 | 5.00 | 0.00 | Pass |
| 16.00 | 7.50 | 20736 | 7.50 | 0.00 | Pass |
| 20.00 | 10.00 | 27648 | 10.00 | 0.00 | Pass |
| 0.00 (open loop) | Fault | below threshold | Fault flag | n/a | Pass |

[Inference] The values are idealized for illustration. Real measurements normally show small deviations within the specified tolerance.

### Testing the Scaling Logic in Simulation

In a simulator or on a test CPU, write raw counts directly to the input word (or use a simulation table) and observe the output in a watch table. Suggested automated test cases:

| Test | rawCount | Expected pv (0 to 100) | Expected flags |
| --- | --- | --- | --- |
| Lower range | 0 | 0.0 | quality good |
| Quarter range | 6912 | 25.0 | quality good |
| Mid range | 13824 | 50.0 | quality good |
| Upper range | 27648 | 100.0 | quality good |
| Slight overrange | 28000 | 100.0 if clamped | quality good or flagged per design |
| Wire break | -500 | last good value | faultLow |
| Overrange fault | 30000 | last good value | faultHigh |
| Invalid configuration | rawMax = rawMin | pvMin or last good | cfgError |

Timing behavior and count conventions in a simulator may differ from real hardware, so repeat a subset of tests with a loop calibrator on the physical channel. [Inference] The degree of difference depends on the simulator and module used.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Reading is about 10 to 25 percent off at one end | Wrong $R_{min}$ or $R_{max}$ (for example 0 to 32767 used for a 0 to 27648 module) | Use the documented count range |
| Reading wrong at zero, correct at full scale | 0 to 20 mA vs 4 to 20 mA mismatch between module and instrument | Align module configuration with transmitter output |
| Value is a whole number only | Integer arithmetic or `INT` destination | Use `REAL` for the result |
| Overflow or negative value from large raw counts | 16-bit intermediate math, or unsigned count read as signed | Use `DINT` or `REAL`, check data type |
| Negative engineering value at low signal | Wire break or underrange not detected | Add live-zero checks |
| Scaled value inverted | Reverse-acting instrument, or swapped min and max | Verify instrument calibration, use inverted range |
| PLC and HMI disagree | Scaling performed in both layers with different ranges | Scale once and share parameters |
| Reading steps in coarse jumps | Low resolution channel, or heavy module filtering | Check module resolution and filter settings |
| Noisy value affecting control | No filtering or poor shielding | Add filter, verify shielding and grounding |
| Division by zero or invalid result | $R_{max} = R_{min}$ from bad parameters | Validate configuration |
| Right in simulator, wrong on plant | Simulator count convention or wiring differs | Re-verify with calibrator |

### Best Practices Checklist

1. Document the process range, signal range, count range, and unit for every channel.
2. Verify count ranges and fault encodings in the module documentation for the exact configuration.
3. Convert counts to `REAL` before dividing, and avoid 16-bit intermediate math.
4. Validate counts (wire break, overrange, module fault) before scaling.
5. Output a quality or validity flag with every process value.
6. Decide deliberately whether to clamp or to expose slight over-range.
7. Scale once, in one reusable and tested block, and share parameters with HMI and historian.
8. Keep parameters in structured, versioned, access-controlled data.
9. Display values with a precision consistent with real accuracy.
10. Verify every channel with a loop calibrator and file the results.
11. Re-verify after replacing transmitters, modules, or changing ranges.

### Conclusion

Scaling raw counts to process values is a straightforward linear mapping, but reliable results depend on the surrounding discipline: knowing which count range the specific module uses, performing the arithmetic in adequate precision, validating the count before use, reporting quality along with the value, and verifying the full chain with a calibrator. Non-linear sensors require extra processing beyond linear scaling. Keeping scaling in one tested location with centrally managed parameters prevents most field errors and makes the system maintainable.

### Related Topics

**Related Topics**

- Analog input module configuration (signal type, filtering, diagnostics)
- Linear scaling and engineering unit conventions
- Analog output scaling and valve or drive characterization
- Square-root extraction and flow computation
- Thermocouple and RTD linearization and cold-junction compensation
- Analog filtering, averaging, and noise rejection
- Analog alarm design: limits, hysteresis, deadband, rate of change
- Wire-break detection and NAMUR NE43 handling
- Floating-point precision and data type selection
- Sensor redundancy, voting, and signal selection
- Instrument calibration and loop check procedures
- HMI and SCADA scaling and unit consistency