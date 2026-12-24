## Linear Scaling and Engineering Units


### Overview

**Linear scaling** is the process of converting a raw analog value read by a PLC analog input module (an integer count produced by an analog-to-digital converter) into a meaningful value in **engineering units** (EU) such as bar, degrees Celsius, liters per minute, or percent. The reverse operation converts an engineering-unit value computed by the program into a raw count for an analog output module (digital-to-analog converter) that drives a valve, drive, or other actuator.

Most industrial sensors and transmitters produce a signal that varies in direct proportion to the measured variable. Because that relationship is a straight line, the conversion needs only two points: the lower range value and the upper range value.

**Key Points**

- Raw counts have no physical meaning until they are scaled.
- A linear relationship is defined by two reference points, expressed as a slope and an offset.
- Scaling is required in both directions: input (raw to EU) and output (EU to raw).
- The raw count range, electrical signal range, and engineering range are three separate quantities that must be matched to the specific hardware and instrument.
- Raw count ranges, over-range behavior, and diagnostic codes differ between manufacturers, modules, and configuration settings. Always confirm them in the module data sheet and hardware configuration.

### The Signal Chain

A measurement passes through several stages. Each stage has its own range, and scaling connects the last stage to the first.

```mermaid
flowchart LR
    A[Process variable<br/>e.g. 0 to 10 bar] --> B[Transmitter<br/>4 to 20 mA]
    B --> C[Analog input module<br/>ADC]
    C --> D[Raw count<br/>e.g. 0 to 27648]
    D --> E[Scaling function<br/>linear map]
    E --> F[Engineering units<br/>REAL value in bar]
    F --> G[Control logic<br/>alarms, PID, display]
    G --> H[Engineering units<br/>output command in percent]
    H --> I[Inverse scaling]
    I --> J[Raw count<br/>to analog output module]
    J --> K[DAC and 4 to 20 mA output]
    K --> L[Actuator<br/>valve, drive]
```

| Stage | Example quantity | Example range |
| --- | --- | --- |
| Process variable | Pressure | 0 to 10 bar |
| Electrical signal | Current | 4 to 20 mA |
| Raw count | Integer from ADC | 0 to 27648 (Siemens nominal range, typical) |
| Engineering value | Floating-point | 0.0 to 10.0 bar |

### Engineering Units

**Engineering units** are the physical units in which a process variable is expressed and used in the program and on the operator interface.

| Variable type | Common engineering units |
| --- | --- |
| Pressure | bar, kPa, psi, mbar, mmH2O |
| Temperature | °C, °F, K |
| Flow | m³/h, L/min, kg/h, GPM |
| Level | %, m, mm, in |
| Speed | rpm, Hz, m/s |
| Position | mm, deg, % |
| Current / voltage | A, V |
| Mass | kg, t, lb |

Practical guidance:

- Choose one unit per variable for internal program use, and convert only at the HMI or interface boundary if operators need a different unit.
- Document the unit in the tag name, comment, or data type description (for example `PT101_bar`).
- Mixed units are a common root cause of commissioning errors, so enforce consistency across PLC, HMI, historian, and reports.

### Linear Relationship

A straight line is described by the slope-intercept form:

$$y = m x + b$$

where $x$ is the input quantity, $y$ is the output quantity, $m$ is the slope (gain), and $b$ is the offset (intercept).

For scaling, the line passes through two known points: $(x_{min}, y_{min})$ and $(x_{max}, y_{max})$.

### Input Scaling: Raw Count to Engineering Units

#### General Formula

Let $R$ be the raw count, $R_{min}$ and $R_{max}$ the raw counts at the lower and upper range, and $EU_{min}$ and $EU_{max}$ the engineering values at those points.

$$EU = EU_{min} + \frac{R - R_{min}}{R_{max} - R_{min}} \times (EU_{max} - EU_{min})$$

The equivalent slope-intercept form is:

$$m = \frac{EU_{max} - EU_{min}}{R_{max} - R_{min}}$$



$$b = EU_{min} - m \cdot R_{min}$$



$$EU = m \cdot R + b$$

#### Normalized Intermediate Form

Many implementations first compute a normalized fraction between 0 and 1:

$$N = \frac{R - R_{min}}{R_{max} - R_{min}}$$



$$EU = EU_{min} + N \times (EU_{max} - EU_{min})$$

This separates the hardware-dependent part (the raw range) from the process-dependent part (the engineering range).

#### Worked Example: 4 to 20 mA Pressure Transmitter

**Example**

Instrument: pressure transmitter, 0 to 10 bar, output 4 to 20 mA.

Module: analog input configured for 4 to 20 mA, nominal count range 0 to 27648 (Siemens-style nominal range).

Therefore $R_{min} = 0$, $R_{max} = 27648$, $EU_{min} = 0$, and $EU_{max} = 10$.

For a raw reading $R = 13824$:

$$EU = 0 + \frac{13824 - 0}{27648 - 0} \times (10 - 0) = 5.0\ \text{bar}$$

This corresponds to 12 mA, since $4 + 0.5 \times 16 = 12$ mA.

**Output**

| Raw count | Current (mA) | Pressure (bar) |
| --- | --- | --- |
| 0 | 4.0 | 0.0 |
| 6912 | 8.0 | 2.5 |
| 13824 | 12.0 | 5.0 |
| 20736 | 16.0 | 7.5 |
| 27648 | 20.0 | 10.0 |

#### Worked Example: Non-Zero Lower Range (Temperature)

**Example**

Instrument: temperature transmitter spanning $-50$ to $150\ °C$, output 4 to 20 mA.

Raw range 0 to 27648.

$$EU = -50 + \frac{R}{27648} \times (150 - (-50)) = -50 + \frac{R}{27648} \times 200$$

For $R = 20736$:

$$EU = -50 + \frac{20736}{27648} \times 200 = -50 + 150 = 100\ °C$$

#### Worked Example: Slope and Offset

Using the temperature example:

$$m = \frac{200}{27648} \approx 0.007234\ °C/\text{count}$$



$$b = -50 - 0.007234 \times 0 = -50\ °C$$

The resolution per count is the slope $m$. Here one raw count is approximately 0.0072 °C of scaled value, although the real measurement accuracy is governed by the sensor, transmitter, and module specification, not by the count resolution alone.

### Output Scaling: Engineering Units to Raw Count

Rearranging the input formula to solve for the raw count gives:

$$R = R_{min} + \frac{EU - EU_{min}}{EU_{max} - EU_{min}} \times (R_{max} - R_{min})$$

**Example**

A control valve is commanded 0 to 100 percent through a 4 to 20 mA analog output. The module nominal count range is 0 to 27648. For a command of 37.5 percent:

$$R = 0 + \frac{37.5 - 0}{100 - 0} \times (27648 - 0) = 10368$$

The resulting current is $4 + 0.375 \times 16 = 10$ mA.

The computed value must be rounded to an integer and limited to the valid output range before writing, to avoid wrap-around or module faults.

### Electrical Signal Types and Their Count Ranges

The relationship between signal and raw count depends on the module and its configured range.

| Signal type | Typical electrical range | Common use |
| --- | --- | --- |
| Current loop | 4 to 20 mA | Transmitters (most common, supports wire-break detection) |
| Current loop | 0 to 20 mA | Some instruments and drives |
| Voltage | 0 to 10 V | Drives, potentiometers, some sensors |
| Voltage | 1 to 5 V | Converted 4 to 20 mA across a 250 Ω resistor |
| Voltage | -10 to +10 V | Bipolar signals (speed setpoints, position) |
| Direct sensor | RTD, thermocouple | Module may return temperature directly in tenths of degrees |

Example raw count conventions (these vary and should be verified for the specific hardware):

| Platform (illustrative) | Typical nominal raw range for unipolar 4 to 20 mA | Notes |
| --- | --- | --- |
| Siemens S7 analog modules | 0 to 27648 (with some headroom to about 32511 for over-range) | Bipolar ranges use -27648 to +27648 |
| Rockwell Logix analog modules | Often configurable, commonly scaled to engineering units in the module or 0 to 32767 / 0 to 65535 depending on module | Module profile determines format |
| Generic 12-bit ADC | 0 to 4095 | Raw ADC output without vendor scaling |
| Generic 16-bit ADC | 0 to 65535 | Raw ADC output without vendor scaling |

[Unverified] Exact count ranges, over-range limits, and diagnostic codes depend on the module model, firmware, and configuration. Confirm in the manufacturer's documentation.

For a 4 to 20 mA signal where the module reports a unipolar count range from $R_{min}$ to $R_{max}$ corresponding to 4 and 20 mA, the current from a raw count is:

$$I = 4 + \frac{R - R_{min}}{R_{max} - R_{min}} \times 16\ \text{mA}$$

### Live Zero and Fault Detection

The 4 mA lower value is called a **live zero**. A signal below 4 mA indicates a fault, such as a broken wire or failed transmitter, whereas a signal of 0 mA cannot be confused with a valid reading of the lowest range value.

The NAMUR NE43 recommendation commonly defines failure signaling outside the 3.8 to 20.5 mA range, with typical failure currents at or below 3.6 mA or at or above 21 mA. [Unverified] Specific thresholds depend on the instrument configuration and manufacturer.

Typical fault checks in PLC logic:

- Raw count below the live-zero threshold (wire break or short).
- Raw count above the over-range threshold.
- Module diagnostic bits (wire break, overflow, underflow).
- Rate-of-change checks for implausible jumps.

```mermaid
flowchart TD
    A[Read raw count] --> B{Below live-zero threshold?}
    B -- Yes --> C[Set wire-break / underrange fault<br/>Hold last good value or use safe default]
    B -- No --> D{Above over-range threshold?}
    D -- Yes --> E[Set overrange fault<br/>Limit or flag value]
    D -- No --> F[Apply linear scaling]
    F --> G[Optional clamp and filter]
    G --> H[Publish scaled EU value and quality status]
```

### Implementation in IEC 61131-3

#### Function in Structured Text

**Example**

```iecst
FUNCTION FC_ScaleLinear : REAL
VAR_INPUT
    rawIn   : REAL;   // Raw input (counts)
    rawMin  : REAL;   // Raw count at lower range
    rawMax  : REAL;   // Raw count at upper range
    euMin   : REAL;   // Engineering value at lower range
    euMax   : REAL;   // Engineering value at upper range
END_VAR
VAR
    span    : REAL;
END_VAR

span := rawMax - rawMin;

// Guard against division by zero (invalid configuration)
IF ABS(span) < 1.0E-9 THEN
    FC_ScaleLinear := euMin;
    RETURN;
END_IF;

FC_ScaleLinear := euMin + ((rawIn - rawMin) / span) * (euMax - euMin);
END_FUNCTION
```

Usage:

```iecst
// Pressure transmitter 0..10 bar, raw 0..27648
PT101_bar := FC_ScaleLinear(
    rawIn  := INT_TO_REAL(PT101_Raw),
    rawMin := 0.0,
    rawMax := 27648.0,
    euMin  := 0.0,
    euMax  := 10.0);
```

#### Reusable Function Block with Clamping and Fault Detection

**Example**

```iecst
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    rawIn      : INT;      // Raw count from module
    rawMin     : REAL := 0.0;
    rawMax     : REAL := 27648.0;
    euMin      : REAL := 0.0;
    euMax      : REAL := 100.0;
    rawLowFlt  : INT  := -1;      // Below this = underrange / wire break
    rawHighFlt : INT  := 29000;   // Above this = overrange
    clampEnable: BOOL := TRUE;
END_VAR
VAR_OUTPUT
    euOut      : REAL;
    fltUnder   : BOOL;
    fltOver    : BOOL;
    valid      : BOOL;
END_VAR
VAR
    lastGood   : REAL;
    span       : REAL;
    scaled     : REAL;
END_VAR

fltUnder := rawIn < rawLowFlt;
fltOver  := rawIn > rawHighFlt;
valid    := NOT (fltUnder OR fltOver);

span := rawMax - rawMin;

IF valid AND (ABS(span) > 1.0E-9) THEN
    scaled := euMin + ((INT_TO_REAL(rawIn) - rawMin) / span) * (euMax - euMin);

    IF clampEnable THEN
        IF euMax >= euMin THEN
            scaled := LIMIT(euMin, scaled, euMax);
        ELSE
            scaled := LIMIT(euMax, scaled, euMin);
        END_IF;
    END_IF;

    lastGood := scaled;
    euOut := scaled;
ELSE
    euOut := lastGood;   // Hold last good value on fault
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- Holding the last good value is one fault strategy. Other strategies include forcing a safe default, switching to a redundant sensor, or driving the process to a safe state. The correct strategy depends on the application and risk assessment.
- The default thresholds shown are placeholders. Set them from the module documentation.
- Use `REAL` arithmetic for scaling. Integer arithmetic can lose resolution or overflow.

#### Output Scaling Function

**Example**

```iecst
FUNCTION FC_ScaleToRaw : INT
VAR_INPUT
    euIn    : REAL;
    euMin   : REAL;
    euMax   : REAL;
    rawMin  : REAL;
    rawMax  : REAL;
END_VAR
VAR
    span    : REAL;
    rawCalc : REAL;
END_VAR

span := euMax - euMin;

IF ABS(span) < 1.0E-9 THEN
    FC_ScaleToRaw := REAL_TO_INT(rawMin);
    RETURN;
END_IF;

rawCalc := rawMin + ((euIn - euMin) / span) * (rawMax - rawMin);

// Limit to valid raw range before conversion
rawCalc := LIMIT(rawMin, rawCalc, rawMax);

FC_ScaleToRaw := REAL_TO_INT(rawCalc);
END_FUNCTION
```

#### Vendor-Provided Instructions

Many platforms provide built-in scaling instructions. Names and exact parameters differ.

| Vendor / platform | Common instruction names (examples) | Notes |
| --- | --- | --- |
| Siemens TIA Portal | `NORM_X` and `SCALE_X` | `NORM_X` maps a value to 0.0 to 1.0, and `SCALE_X` maps 0.0 to 1.0 to a range. Used in pairs for input scaling. |
| Siemens STEP 7 classic | `FC105 SCALE` and `FC106 UNSCALE` | Library functions from the standard library |
| Rockwell Studio 5000 | `SCL` (Scale), `SCP` (Scale with Parameters) | Parameters are input min/max and scaled min/max |
| CODESYS | Library functions or user-defined | Often implemented as custom function |
| Mitsubishi | `SCL` / `SCL2` or equivalent | Instruction availability varies by series |
| Omron | `SCL` and `SCL2` / `SCL3` | Parameter conventions differ by instruction |

[Unverified] Verify instruction names, parameter definitions, and behavior (for example whether outputs are clamped) in the documentation for the specific software version.

**Example: Siemens-style normalize-and-scale pair (pseudocode)**

```iecst
// Step 1: normalize raw count to 0.0 .. 1.0
norm := NORM_X(MIN := 0, VALUE := PT101_Raw, MAX := 27648);

// Step 2: scale normalized value to engineering range
PT101_bar := SCALE_X(MIN := 0.0, VALUE := norm, MAX := 10.0);
```

### Ladder Logic and Function Block Diagram Representation

In graphical languages the same function appears as a block with the configured range parameters.

```text
        +-----------------+
 PT101_Raw --| IN      SCALE   OUT |-- PT101_bar
   0       --| IN_MIN          |
 27648     --| IN_MAX          |
   0.0     --| OUT_MIN         |
  10.0     --| OUT_MAX         |
        +-----------------+
```

Equivalent ladder implementations typically use arithmetic instructions in sequence: subtract, divide, multiply, and add (or a compute instruction when available).

### Reverse and Inverted Scaling

Inverted scaling occurs when a higher signal corresponds to a lower engineering value. The same formula applies, with $EU_{max} < EU_{min}$ or with the raw range reversed.

**Example**

A level transmitter mounted on a tank bottom measures pressure, and the instrument is calibrated so that 20 mA means empty and 4 mA means full (reverse acting). With $EU$ in percent level:

- At raw 0 (4 mA) the level is 100 percent.
- At raw 27648 (20 mA) the level is 0 percent.

$$EU = 100 + \frac{R - 0}{27648 - 0} \times (0 - 100)$$

For $R = 6912$:

$$EU = 100 - 0.25 \times 100 = 75\ \%$$

The clamping logic must handle $EU_{min} > EU_{max}$ correctly, as shown in the function block above.

### Bipolar Scaling

For signals symmetric around zero, such as -10 V to +10 V, the raw range is also bipolar.

**Example**

Module raw range: $-27648$ to $+27648$ for -10 V to +10 V. A speed reference of -1500 to +1500 rpm:

$$EU = -1500 + \frac{R - (-27648)}{27648 - (-27648)} \times (1500 - (-1500))$$

For $R = 0$:

$$EU = -1500 + \frac{27648}{55296} \times 3000 = -1500 + 1500 = 0\ \text{rpm}$$

### Resolution, Quantization, and Accuracy

#### Resolution

For an ADC with $n$ bits, the number of discrete codes is $2^n$. The smallest distinguishable step in engineering units is the span divided by the number of steps:

$$\Delta EU = \frac{EU_{max} - EU_{min}}{2^n - 1}$$

**Example**

A 12-bit input scaled over 0 to 10 bar gives:

$$\Delta EU = \frac{10}{4095} \approx 0.00244\ \text{bar}$$

Using an effective resolution that is lower than the nominal number of bits is common. [Inference] Real modules may deliver fewer effective bits because of noise, filtering, and conversion method, so confirm resolution in the data sheet.

#### Percent of Span Error

Accuracy specifications are often given as a percentage of full scale (FS) or of reading. For a measurement accuracy of $\pm 0.1\%$ of span over 0 to 10 bar:

$$\text{error} = \pm 0.001 \times 10\ \text{bar} = \pm 0.01\ \text{bar}$$

Scaling does not improve accuracy. It only represents the measured value in engineering units. Errors in the transmitter, module, wiring, and calibration remain.

#### Quantization of Integer Math

Using integer division in scaling truncates fractions. For instance, scaling a raw value to a percentage using integers:

$$P = \frac{R \times 100}{27648}$$

If $R = 276$, then $R \times 100 = 27600$ and $P = 0$ with truncating integer division, although the true value is approximately 0.998 percent. Use `REAL` or scale the numerator before dividing, with attention to overflow in 16-bit integers (a value such as $27648 \times 100 = 2764800$ exceeds the 16-bit signed integer maximum of 32767, so use `DINT` for the intermediate).

### Common Scaling Cases

| Case | Raw range | EU range | Notes |
| --- | --- | --- | --- |
| 4 to 20 mA pressure | 0 to 27648 | 0 to 10 bar | Typical unipolar current |
| 0 to 10 V valve command | 0 to 27648 | 0 to 100 % | Voltage output |
| -10 to +10 V speed | -27648 to 27648 | -1500 to 1500 rpm | Bipolar |
| 0 to 100 % level (reversed) | 0 to 27648 | 100 to 0 % | Inverted instrument |
| Flow with square-root extraction | Not linear | See note below | Differential pressure flow requires non-linear processing |

**Note on non-linear signals:** Linear scaling applies only when the process variable is proportional to the signal. Differential-pressure flow measurement is proportional to the square root of the differential pressure, and thermocouple and RTD signals are non-linear functions of temperature. These require square-root extraction or linearization (look-up tables, polynomial equations, or module-internal linearization). Linear scaling can be a first step, but it is not sufficient on its own.

### Scaling Placement and Program Architecture

```mermaid
flowchart LR
    A[I/O Mapping Layer<br/>raw counts] --> B[Signal Conditioning Layer<br/>scaling, clamp, filter, fault flags]
    B --> C[Process Logic Layer<br/>control, interlocks, sequences]
    C --> D[Output Conditioning Layer<br/>inverse scaling, limits]
    D --> E[I/O Mapping Layer<br/>raw output counts]
    B --> F[HMI / SCADA<br/>EU values and quality]
```

Recommended practices:

- Scale once, in a single dedicated layer or function block, and use the engineering-unit value everywhere else.
- Keep scaling parameters (ranges, units) in configuration data blocks or parameter structures rather than as hard-coded literals in many places.
- Expose the range limits to the HMI so display scales and alarm limits agree with the PLC.
- Provide a quality or validity flag along with every scaled value.
- Version and document the parameter set. A changed transmitter range requires a coordinated update of PLC and HMI.

### Filtering and Clamping Considerations

Scaling is often followed by filtering and limiting.

- **Clamping:** limits the scaled value to $[EU_{min}, EU_{max}]$ so noise or slight over-range does not produce values outside the physical range. Some applications prefer allowing small excursions beyond range so over-range is visible. Choose deliberately.
- **Filtering:** a first-order low-pass filter reduces noise. In discrete form:

$$y_k = y_{k-1} + \alpha \left( x_k - y_{k-1} \right), \quad \alpha = \frac{T_s}{T_f + T_s}$$

where $T_s$ is the sample time and $T_f$ is the filter time constant. Filtering adds lag, which affects control loops and alarm response times.

- **Ordering:** a common order is validity check, scaling, clamping, then filtering. The order that is correct for a given application should be decided during design.

### Calibration, Offset, and Gain Correction

Real instruments seldom match nominal ranges exactly. Field calibration adds correction terms.

$$EU_{corrected} = G \cdot EU + O$$

where $G$ is a gain correction and $O$ is an offset correction. These can be determined from two calibration points. If a calibrator applies known values $EU_{ref,1}$ and $EU_{ref,2}$ and the PLC reports $EU_{meas,1}$ and $EU_{meas,2}$:

$$G = \frac{EU_{ref,2} - EU_{ref,1}}{EU_{meas,2} - EU_{meas,1}}$$



$$O = EU_{ref,1} - G \cdot EU_{meas,1}$$

**Example**

A 0 to 10 bar transmitter reads 0.05 bar at a true 0.00 bar and 9.95 bar at a true 10.00 bar.

$$G = \frac{10.00 - 0.00}{9.95 - 0.05} = \frac{10}{9.90} \approx 1.0101$$



$$O = 0.00 - 1.0101 \times 0.05 \approx -0.0505\ \text{bar}$$

Calibration constants should be stored as retentive, access-controlled parameters and logged with date and person responsible.

### Commissioning Procedure for an Analog Input

1. Verify the instrument range (data sheet or configuration) and note $EU_{min}$ and $EU_{max}$.
2. Verify the module channel configuration (signal type, range, filter, wire-break detection) in the hardware configuration.
3. Confirm the raw count range for that configuration in the module manual.
4. Apply a known simulated signal with a loop calibrator at 0 percent, 25 percent, 50 percent, 75 percent, and 100 percent of span.
5. Compare the displayed engineering value to the expected value at each point and record the results.
6. Test fault conditions: open the loop (below live zero) and over-range, and confirm fault flags and fallback behavior.
7. Confirm HMI scaling and alarm limits match the PLC.
8. Document results in the I/O loop check sheet.

**Example: Loop Check Record**

| Test point | Applied (mA) | Expected (bar) | Measured raw | Displayed (bar) | Error (% span) | Result |
| --- | --- | --- | --- | --- | --- | --- |
| 0 % | 4.00 | 0.00 | 0 | 0.00 | 0.00 | Pass |
| 25 % | 8.00 | 2.50 | 6912 | 2.50 | 0.00 | Pass |
| 50 % | 12.00 | 5.00 | 13824 | 5.00 | 0.00 | Pass |
| 75 % | 16.00 | 7.50 | 20736 | 7.50 | 0.00 | Pass |
| 100 % | 20.00 | 10.00 | 27648 | 10.00 | 0.00 | Pass |
| Open loop | 0.00 | Fault | below threshold | Fault flag | n/a | Pass |

[Inference] The values in this table are idealized for illustration. Real readings typically show small deviations from nominal.

### Scaling in Simulation and Testing

When testing in a simulator, raw counts can be injected into the input word and the scaled result observed in a watch table.

- Write the raw count for 0, 50, and 100 percent and confirm the EU result.
- Write values just below the lower fault limit and above the upper limit to verify fault flags.
- Write raw counts for boundary values to test clamping behavior.
- Include these as automated test cases for the scaling function block, since scaling errors affect safety and product quality.

**Example Unit Test Cases**

| Test | rawIn | Expected euOut (0 to 100) | Expected flags |
| --- | --- | --- | --- |
| Lower range | 0 | 0.0 | valid |
| Mid range | 13824 | 50.0 | valid |
| Upper range | 27648 | 100.0 | valid |
| Underrange fault | -100 | last good value | fltUnder |
| Overrange fault | 30000 | last good value | fltOver |

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Value reads 0 to 100 percent but should be 0 to 10 bar | EU range parameters not applied | Check `euMin` and `euMax` |
| Reading about 25 percent too low or high at ends | Wrong raw range (for example 0 to 32767 used instead of 0 to 27648) | Use the raw range documented for the module |
| Reading offset at zero | 0 to 20 mA configured instead of 4 to 20 mA, or the opposite | Match module channel configuration to instrument output |
| Reading jumps to negative values | Underrange (wire break) not detected or handled | Add live-zero fault detection |
| Integer value truncated or overflowed | Integer arithmetic in scaling | Convert to `REAL` or use `DINT` for intermediates |
| Value inverted | Reverse-acting instrument or swapped min and max | Verify instrument calibration and apply inverted ranges |
| HMI shows different value than PLC | Different range configured on the HMI | Share parameters between PLC and HMI |
| Noisy reading | No filtering, poor shielding or grounding | Add filter and check wiring practices |
| Division by zero fault | `rawMax` equals `rawMin` due to bad parameters | Add parameter validation |
| Scaling correct in simulator but wrong on hardware | Simulator count convention differs from real module | Re-verify with a loop calibrator on the real channel |

### Best Practices Checklist

1. Record the full chain: process range, signal range, raw range, and engineering range for every analog channel.
2. Use floating-point arithmetic for scaling and keep intermediate values in sufficient precision.
3. Implement scaling in one reusable, tested function or function block.
4. Validate parameters and guard against division by zero.
5. Detect live-zero, wire-break, and over-range conditions before using the scaled value.
6. Output a validity flag together with every scaled value.
7. Clamp or flag out-of-range values deliberately, and document the choice.
8. Keep ranges and units in a central parameter set shared with the HMI.
9. Verify every channel with a loop calibrator and record the results.
10. Re-verify scaling whenever a transmitter, module, or range is replaced or reconfigured.

### Conclusion

Linear scaling converts raw ADC counts into engineering units using two reference points, defined by a slope and an offset. Correct scaling depends on knowing three separate ranges: the process range of the instrument, the electrical signal range, and the raw count range of the specific module. A well-designed implementation uses floating-point math, validates parameters, detects live-zero and over-range faults, provides a validity flag, supports inverse scaling for outputs, and is verified with a calibrator during commissioning. Linear scaling is sufficient only for signals that are proportional to the process variable. Non-linear sensors and square-law flow measurements need additional processing.

### Related Topics

**Related Topics**

- Analog input module configuration (signal type, filtering, diagnostics)
- Non-linear scaling, linearization, and look-up tables
- Square-root extraction for differential-pressure flow
- Thermocouple and RTD linearization and cold-junction compensation
- Analog signal filtering and noise rejection
- PID control and engineering-unit-based tuning
- Analog alarms: limits, hysteresis, deadband, and rate-of-change
- Wire-break detection and NAMUR NE43 signal handling
- Analog output scaling and valve characterization
- Floating-point precision and data type selection in PLCs
- I/O loop checking and instrument calibration procedures
- HMI/SCADA scaling and engineering-unit consistency