## Linearization of Nonlinear Sensors


### Overview

**Linearization** is the signal-processing step that corrects the nonlinear relationship between a sensor's electrical output and the physical quantity it measures, so that the PLC reports a process value that is directly proportional (or otherwise correctly related) to the true measurand. Many industrial sensors are inherently nonlinear: thermocouples, RTDs, thermistors, load-cell-based systems at extremes, optical and inductive position sensors, level measurement in shaped tanks, and some pressure and flow sensors. Applying simple two-point linear scaling to such sensors produces errors that vary across the range.

Linearization is applied after the raw count has been validated and converted to an intermediate electrical or normalized quantity (voltage, resistance, or normalized fraction), and before the value is used for control, alarming, display, or logging.

**Key Points**

- A sensor is **nonlinear** when its output is not a straight-line function of the measured quantity. Two-point linear scaling is exact only at the two calibration points for such a sensor.
- Common linearization methods are **piecewise-linear interpolation (lookup tables)**, **polynomial evaluation**, **closed-form inverse equations**, and **module- or transmitter-internal linearization**.
- Linearization must be performed in **exactly one place**. Applying it in both the transmitter and the PLC, or in neither, produces incorrect values.
- The choice of method is a trade-off among accuracy, memory, execution time, maintainability, and the availability of standards-based coefficients.
- Many PLC analog modules and temperature transmitters linearize thermocouples and RTDs internally and report temperature directly. Verify the module configuration and documentation before adding program-level linearization.
- Count ranges, reported units (for example tenths of a degree), and fault encodings differ between products. Confirm them in the manufacturer documentation.

### Linear Versus Nonlinear Response

For an ideal linear sensor, output $y$ and measurand $x$ satisfy:

$$y = m x + b$$

For a nonlinear sensor the relationship is a general function:

$$y = f(x)$$

The PLC needs the inverse function, because it measures $y$ and wants $x$:

$$x = f^{-1}(y)$$

The **linearity error** at a point is the deviation of the true response from the straight line drawn between the end points. In percent of span:

$$e_{lin}(x) = \frac{f(x) - \left[f(x_{min}) + \dfrac{x - x_{min}}{x_{max} - x_{min}}\,\big(f(x_{max}) - f(x_{min})\big)\right]}{f(x_{max}) - f(x_{min})} \times 100\%$$

This error is typically zero at the end points and largest somewhere in the middle of the range, which is where naive two-point scaling does the most damage.

```mermaid
flowchart LR
    A[Measurand<br/>temperature, level, position] --> B[Nonlinear sensor<br/>y = f of x]
    B --> C[Signal conditioning<br/>transmitter or module]
    C --> D[Raw count]
    D --> E[Validity check]
    E --> F[Convert to intermediate quantity<br/>voltage, resistance, fraction]
    F --> G[Linearization<br/>inverse function]
    G --> H[Process value in engineering units]
    H --> I[Control, alarms, HMI, historian]
```

### Where Nonlinearity Comes From

| Sensor or measurement | Nature of nonlinearity | Typical correction |
| --- | --- | --- |
| Thermocouple (types J, K, T, E, N, R, S, B) | Voltage versus temperature is a nonlinear polynomial, and the reference (cold) junction must be compensated | Module-internal linearization, or standard polynomial / table, plus cold-junction compensation |
| RTD (Pt100, Pt1000, Ni) | Resistance versus temperature is slightly nonlinear (Callendar-Van Dusen) | Module-internal linearization, closed-form inverse, or polynomial |
| Thermistor (NTC, PTC) | Strongly exponential-type response | Steinhart-Hart or Beta equation, or lookup table |
| Differential-pressure flow | Flow proportional to $\sqrt{\Delta P}$ | Square root extraction |
| Level in horizontal cylindrical, spherical, or conical tanks | Volume is a nonlinear function of level | Geometric formula or strapping table |
| Linear variable differential transformer (LVDT), potentiometric, optical position sensors | Slight nonlinearity near the ends of travel | Lookup table or polynomial from calibration |
| Load cells and strain-gauge bridges | Small nonlinearity, hysteresis, temperature effects | Multi-point calibration table |
| Valve flow characteristic (equal percentage, quick opening) | Flow versus stem position is nonlinear | Characterization curve |
| pH electrodes and titration curves | Logarithmic, strongly nonlinear around neutral | Table or temperature-compensated equation |
| Magnetic angle and Hall sensors | Sinusoidal response | Inverse trigonometric function or table |
| Capacitive and ultrasonic sensors | Geometry- and medium-dependent curves | Calibration table |

### Method Selection

| Method | Principle | Accuracy | Memory | Execution cost | Typical use |
| --- | --- | --- | --- | --- | --- |
| Module / transmitter internal | Device applies a standard curve | Per device specification | None in program | None in program | RTD and thermocouple input modules |
| Piecewise-linear lookup table | Interpolate between stored points | Increases with number of points | Moderate to high | Low to moderate | Tank strapping, valve characterization, calibration tables |
| Polynomial | Evaluate $\sum a_i x^i$ | High within fitted range | Very low (few coefficients) | Moderate | Thermocouple standards, sensor fits |
| Closed-form inverse | Direct analytical solution | High | Very low | Moderate (may use `SQRT`, `LN`, `EXP`) | RTD (quadratic), thermistor (Steinhart-Hart) |
| Iterative solve | Newton or bisection on $f(x) - y = 0$ | Very high | Low | Highest, variable | Cases without a closed-form inverse |

```mermaid
flowchart TD
    A[Need to linearize a sensor] --> B{Does the module or transmitter<br/>linearize this sensor type?}
    B -- Yes --> C[Configure sensor type in hardware<br/>use value directly<br/>document the choice]
    B -- No --> D{Closed-form inverse available?}
    D -- Yes --> E[Implement analytical inverse<br/>RTD quadratic, Steinhart-Hart]
    D -- No --> F{Standard polynomial coefficients available?}
    F -- Yes --> G[Implement polynomial<br/>Horner form]
    F -- No --> H[Build calibration table<br/>piecewise-linear interpolation]
    E --> I[Verify with calibrator across range]
    G --> I
    H --> I
    C --> I
```

### Method 1: Module or Transmitter Internal Linearization

Many PLC analog input modules accept direct sensor connections (thermocouple millivolt signals, RTD resistance) and linearize them using standardized curves, commonly reporting temperature in a fixed-point format such as tenths of a degree (for example 253 representing 25.3 °C). Temperature transmitters can also linearize and output a 4 to 20 mA signal that is linear in temperature.

Configuration items to verify:

- Sensor type (for example Pt100 with $\alpha = 0.00385$, or thermocouple type K).
- Wiring mode for RTDs (2-wire, 3-wire, 4-wire) and the lead-resistance handling it implies.
- Temperature unit (°C, °F, K) and output resolution (for example tenths of a degree).
- Cold-junction compensation source for thermocouples (internal sensor, external reference, or fixed temperature).
- Burnout or wire-break detection and the resulting fault encoding.
- Filtering or averaging settings.

**Example**

An RTD module configured for Pt100 reports temperature in tenths of °C. A raw value of 1853 corresponds to:

$$T = \frac{1853}{10} = 185.3\ °C$$

Program-level code then only needs a unit conversion, not a linearization:

```iecst
Temp_C := INT_TO_REAL(Rtd_Raw) / 10.0;
```

[Unverified] Whether a given module reports tenths, hundredths, or another format depends on its model and configuration. Confirm in the module manual.

### Method 2: Piecewise-Linear Lookup Table

A lookup table stores pairs $(x_i, y_i)$ and estimates intermediate values by linear interpolation between neighboring points.

For an input $u$ between table input points $u_i$ and $u_{i+1}$:

$$y = y_i + \frac{u - u_i}{u_{i+1} - u_i}\,(y_{i+1} - y_i)$$

Requirements:

- The input points must be **monotonic** (strictly increasing, or strictly decreasing) so that each input maps to one output.
- The input must be limited to the table range, or an explicit extrapolation policy must be defined.
- Segment selection must be efficient and safe (bounded search).

#### Interpolation Error

For a smooth function with second derivative $f''$, the maximum interpolation error within a segment of width $h$ is bounded by:

$$|e_{max}| \le \frac{h^2}{8}\,\max |f''|$$

Halving the segment width reduces the worst-case error by about a factor of four. This guides how many points are needed. Concentrate points where curvature is high and use fewer points where the curve is nearly straight.

#### Worked Example: Horizontal Cylindrical Tank

**Example**

A horizontal cylindrical tank has a volume that is a nonlinear function of liquid level. A level transmitter reports level as a percentage of diameter. The volume fraction (percent of total volume) at selected level fractions is stored in a table:

| Level (% of diameter) | Volume (% of total) |
| --- | --- |
| 0 | 0.0 |
| 10 | 5.2 |
| 20 | 14.2 |
| 30 | 25.2 |
| 40 | 37.4 |
| 50 | 50.0 |
| 60 | 62.6 |
| 70 | 74.8 |
| 80 | 85.8 |
| 90 | 94.8 |
| 100 | 100.0 |

For a level of 35 percent, interpolating between the 30 and 40 percent points:

$$V = 25.2 + \frac{35 - 30}{40 - 30}\,(37.4 - 25.2) = 25.2 + 0.5 \times 12.2 = 31.3\ \%$$

The exact geometric formula for a horizontal cylinder with level fraction $h/D = \eta$ gives volume fraction:

$$\frac{V}{V_{tot}} = \frac{1}{\pi}\left[\arccos(1 - 2\eta) - (1 - 2\eta)\sqrt{4\eta(1 - \eta)}\right]$$

For $\eta = 0.35$ this evaluates to approximately 0.3124, or about 31.2 percent, so the table interpolation (31.3 percent) is within about 0.1 percent of volume. [Inference] The table values above are rounded for illustration, and an application should generate its table from the exact formula or from a physical strapping calibration for the actual tank, including heads and internal fittings.

#### Implementation: Lookup Function in Structured Text

**Example**

```iecst
FUNCTION_BLOCK FB_Interp1D
VAR_INPUT
    xIn     : REAL;                         // Input value
    xTab    : ARRAY[0..19] OF REAL;         // Input points (monotonic increasing)
    yTab    : ARRAY[0..19] OF REAL;         // Output points
    nPoints : INT := 20;                    // Number of valid points (2..20)
END_VAR
VAR_OUTPUT
    yOut      : REAL;
    underRng  : BOOL;
    overRng   : BOOL;
    cfgError  : BOOL;
END_VAR
VAR
    i     : INT;
    seg   : INT;
    dx    : REAL;
END_VAR

underRng := FALSE;
overRng  := FALSE;
cfgError := (nPoints < 2) OR (nPoints > 20);

IF NOT cfgError THEN
    // Verify strict monotonicity of the used portion of the table
    FOR i := 0 TO nPoints - 2 DO
        IF xTab[i + 1] <= xTab[i] THEN
            cfgError := TRUE;
        END_IF;
    END_FOR;
END_IF;

IF cfgError THEN
    yOut := 0.0;
ELSIF xIn <= xTab[0] THEN
    underRng := xIn < xTab[0];
    yOut := yTab[0];                         // Clamp to first point
ELSIF xIn >= xTab[nPoints - 1] THEN
    overRng := xIn > xTab[nPoints - 1];
    yOut := yTab[nPoints - 1];               // Clamp to last point
ELSE
    // Find the segment containing xIn
    seg := 0;
    FOR i := 0 TO nPoints - 2 DO
        IF xIn >= xTab[i] AND xIn < xTab[i + 1] THEN
            seg := i;
            EXIT;
        END_IF;
    END_FOR;

    dx := xTab[seg + 1] - xTab[seg];
    yOut := yTab[seg] + ((xIn - xTab[seg]) / dx) * (yTab[seg + 1] - yTab[seg]);
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- A linear search is simple and adequate for small tables. For large tables, use binary search, or exploit uniform spacing to compute the segment index directly:

$$i = \left\lfloor \frac{x - x_0}{h} \right\rfloor$$

- The monotonicity check runs every call in this example. In production, run it once at start-up or when the table is edited, to reduce scan-time cost.
- Choose a deliberate out-of-range policy: clamp, flag, extrapolate, or fault. Extrapolating beyond the calibrated range can produce physically meaningless values.
- Some platforms provide a built-in interpolation or characteristic-curve instruction. [Unverified] Instruction names and behavior vary by vendor and version, so confirm in the documentation.

#### Table Design Guidance

| Practice | Reason |
| --- | --- |
| Use more points where the curve bends most | Reduces maximum interpolation error where it is largest |
| Include both end points of the usable range | Avoids unsupported extrapolation |
| Store tables in a structured data block with version and date | Traceability |
| Store tables in retentive, access-protected memory if user-editable | Prevents accidental change and loss |
| Validate table on download and on edit | Catches non-monotonic or incomplete data |
| Keep input units explicit (mV, ohm, fraction) | Prevents unit errors |

### Method 3: Polynomial Linearization

A polynomial of degree $n$ maps the intermediate quantity $u$ to the process value $y$:

$$y = a_0 + a_1 u + a_2 u^2 + \dots + a_n u^n$$

Evaluate using **Horner's method** to reduce multiplications and improve numerical behavior:

$$y = a_0 + u\,(a_1 + u\,(a_2 + \dots + u\,(a_{n-1} + u\,a_n)))$$

For degree $n$, Horner's form requires $n$ multiplications and $n$ additions.

Standards bodies publish polynomial coefficients for thermocouples (for example the ITS-90 inverse polynomials that convert thermocouple voltage to temperature in defined sub-ranges). Different coefficient sets apply to different voltage ranges, so a complete implementation selects the coefficient set based on the input range.

[Unverified] Coefficient values and valid ranges are defined in the relevant standard (for example IEC 60584 for thermocouples). Do not use coefficients recalled from memory. Obtain them from the current standard or the manufacturer's documentation.

#### Fitting a Polynomial From Calibration Data

Given $N$ calibration points $(u_k, y_k)$, a least-squares fit chooses coefficients that minimize:

$$S = \sum_{k=1}^{N} \left(y_k - \sum_{i=0}^{n} a_i u_k^i\right)^2$$

Guidelines:

- Use the **lowest degree** that meets the accuracy requirement. High-degree polynomials can oscillate between data points (Runge phenomenon) and behave badly outside the fitted range.
- **Normalize the input** to a range such as 0 to 1 or -1 to 1 before fitting, which improves numerical conditioning.
- Use `REAL` (32-bit) carefully: high-degree polynomials with large coefficient ranges can lose precision. `LREAL` (64-bit) is safer where supported.
- Restrict the polynomial to its fitted range and clamp the input.
- Validate by comparing against independent reference points that were not used in the fit.

#### Implementation: Horner Polynomial in Structured Text

**Example**

```iecst
FUNCTION FC_Poly4 : REAL
VAR_INPUT
    u  : REAL;      // Normalized or physical input
    a0 : REAL;
    a1 : REAL;
    a2 : REAL;
    a3 : REAL;
    a4 : REAL;
END_VAR

FC_Poly4 := a0 + u * (a1 + u * (a2 + u * (a3 + u * a4)));
END_FUNCTION
```

For flexibility, a coefficient array version can loop from the highest-order coefficient down:

```iecst
FUNCTION FC_PolyN : REAL
VAR_INPUT
    u      : REAL;
    coeff  : ARRAY[0..7] OF REAL;   // coeff[0] = a0 ... coeff[7] = a7
    degree : INT;                   // 0..7
END_VAR
VAR
    i      : INT;
    result : REAL;
END_VAR

IF degree < 0 THEN degree := 0; END_IF;
IF degree > 7 THEN degree := 7; END_IF;

result := coeff[degree];
FOR i := degree - 1 TO 0 BY -1 DO
    result := result * u + coeff[i];
END_FOR;

FC_PolyN := result;
END_FUNCTION
```

### Method 4: Closed-Form Inverse Equations

#### RTD (Platinum) Resistance to Temperature

The **Callendar-Van Dusen** equation describes the resistance of a platinum RTD. For temperatures at or above 0 °C:

$$R(T) = R_0\left(1 + A\,T + B\,T^2\right)$$

For temperatures below 0 °C an additional term is used:

$$R(T) = R_0\left(1 + A\,T + B\,T^2 + C\,(T - 100)\,T^3\right)$$

where $R_0$ is the resistance at 0 °C (100 Ω for Pt100, 1000 Ω for Pt1000), and $A$, $B$, $C$ are constants determined by the standard (IEC 60751) for the chosen temperature coefficient.

[Unverified] Obtain the constants $A$, $B$, and $C$ from the current edition of IEC 60751 or the sensor manufacturer's data sheet rather than from memory.

For $T \ge 0$ °C, the quadratic can be solved directly. Let $r = R/R_0$. Rearranging $B T^2 + A T + (1 - r) = 0$ gives:

$$T = \frac{-A + \sqrt{A^2 - 4B\,(1 - r)}}{2B}$$

This expression gives the temperature directly from the measured resistance, with no iteration, and requires only a `SQRT`. For $T < 0$ °C the quartic term typically requires a polynomial fit, a lookup table, or an iterative method.

**Example: Structured Text Skeleton**

```iecst
FUNCTION FC_RtdToTemp : REAL
VAR_INPUT
    rMeas : REAL;   // Measured resistance, ohm
    r0    : REAL;   // 100.0 for Pt100
    cvdA  : REAL;   // From IEC 60751 / sensor data sheet
    cvdB  : REAL;   // From IEC 60751 / sensor data sheet
END_VAR
VAR
    rr   : REAL;
    disc : REAL;
END_VAR

rr   := rMeas / r0;
disc := cvdA * cvdA - 4.0 * cvdB * (1.0 - rr);

IF disc < 0.0 THEN
    FC_RtdToTemp := 0.0;     // Out of valid range, flag as fault in calling logic
ELSE
    FC_RtdToTemp := (-cvdA + SQRT(disc)) / (2.0 * cvdB);   // Valid for T >= 0 deg C
END_IF;
END_FUNCTION
```

This skeleton applies only to the non-negative temperature branch. Sub-zero measurements require an extended method.

#### Thermistor: Steinhart-Hart and Beta Equations

For an NTC thermistor, the **Steinhart-Hart** equation relates absolute temperature $T$ (kelvin) to resistance $R$:

$$\frac{1}{T} = a + b\,\ln R + c\,(\ln R)^3$$

where $a$, $b$, and $c$ are coefficients determined from three calibration points or provided by the manufacturer.

A simpler **Beta** model uses a reference resistance $R_0$ at reference temperature $T_0$ (kelvin):

$$\frac{1}{T} = \frac{1}{T_0} + \frac{1}{\beta}\ln\frac{R}{R_0}$$

The Beta model is less accurate over wide ranges than Steinhart-Hart but is convenient for narrow ranges. The result must be converted from kelvin to °C by subtracting 273.15.

```iecst
// Beta model, temperatures in kelvin, result in Celsius
invT := 1.0 / t0Kelvin + (1.0 / beta) * LN(rMeas / r0);
tempC := (1.0 / invT) - 273.15;
```

Guard against $R \le 0$ before calling `LN`, since the logarithm of a non-positive value is undefined.

#### Geometric Formulas

For tanks with known geometry, a closed-form volume or level function can be used instead of a table (as in the horizontal cylinder formula above). Account for tank heads, dished ends, and internal obstructions, which a pure cylinder formula omits.

### Thermocouple Specifics

Thermocouples output a small voltage that depends on the difference between the measuring (hot) junction and the reference (cold) junction. Two operations are needed:

1. **Cold-junction compensation (CJC):** determine the reference junction temperature and convert it to an equivalent voltage.
2. **Linearization:** convert the total voltage to temperature using the standard polynomial or table.

The compensation is performed in the **voltage domain**, not by adding temperatures:

$$E_{hot} = E_{measured} + E(T_{cold})$$

where $E(T_{cold})$ is the thermocouple voltage the same type would produce at the cold-junction temperature relative to 0 °C. The sum is then converted to temperature with the inverse polynomial or table.

Adding the cold-junction temperature directly to the converted temperature is an approximation that introduces error because the thermocouple response is nonlinear. [Inference] The error is small only when the cold-junction temperature is close to 0 °C or the thermocouple is nearly linear over the relevant range.

```mermaid
flowchart TD
    A[Measure thermocouple voltage E_meas] --> D[Add voltages<br/>E_hot = E_meas + E_cjc]
    B[Measure cold-junction temperature<br/>with RTD or IC sensor] --> C[Convert T_cjc to equivalent voltage E_cjc<br/>using forward polynomial or table]
    C --> D
    D --> E[Convert E_hot to temperature<br/>inverse polynomial or table]
    E --> F[Temperature in engineering units]
```

Because of the complexity and the need for accurate standardized coefficients, thermocouple linearization is nearly always best left to a dedicated input module or a temperature transmitter, unless a validated library is available.

### Combining Scaling and Linearization

A typical sequence for a sensor that requires an intermediate physical quantity:

1. Validate the raw count (wire break, overrange, module fault).
2. Scale the count linearly to the **intermediate electrical quantity** (for example resistance in ohms or voltage in millivolts), using the module's documented range.
3. Linearize using the chosen method to obtain the process value.
4. Clamp to the valid process range or flag out-of-range.
5. Optionally filter.
6. Publish the value with a quality flag.

**Example: Position Sensor With Table Linearization**

A 0 to 10 V position sensor has a documented slight nonlinearity. The module reports 0 to 27648 counts for 0 to 10 V.

1. Normalize: $x = R / 27648$ (a voltage fraction).
2. Apply the lookup table that maps voltage fraction to position in millimeters, built from a multi-point calibration against a reference scale.
3. Publish position in millimeters.

| Voltage fraction | Position (mm) |
| --- | --- |
| 0.00 | 0.00 |
| 0.25 | 125.8 |
| 0.50 | 249.9 |
| 0.75 | 374.0 |
| 1.00 | 500.0 |

[Inference] The table is illustrative. A real calibration table comes from measurements on the installed sensor.

### Accuracy and Error Budget

Linearization removes systematic shape error but does not remove other uncertainties. The total uncertainty combines independent contributions, often by root-sum-square:

$$u_{total} = \sqrt{u_{sensor}^2 + u_{transmitter}^2 + u_{ADC}^2 + u_{lin}^2 + u_{CJC}^2 + \dots}$$

where $u_{lin}$ is the residual error introduced by the linearization method itself (interpolation error, polynomial fit residual, coefficient rounding). A good practice is to make $u_{lin}$ small relative to the dominant contributions, for example a quarter or less of the sensor uncertainty, so that it does not meaningfully degrade the overall result. [Inference] This is a rule of thumb and the appropriate target depends on the application's accuracy requirement.

Other considerations:

- **Resolution:** the process-value step per count varies across the range for nonlinear sensors. Where the curve is steep in the inverse direction, a single count may correspond to a larger process change.
- **Self-heating and lead resistance** (RTDs): linearization cannot compensate for 2-wire lead resistance errors. Use 3-wire or 4-wire connection, or apply a documented lead-resistance correction.
- **Drift and aging:** calibration tables and coefficients are valid for the sensor condition at calibration time.

### Filtering, Clamping, and Order of Operations

A commonly used order is:

1. Validity check on the raw count.
2. Conversion to intermediate quantity.
3. Linearization.
4. Clamping or range flagging.
5. Filtering.
6. Alarm evaluation.

Filtering before linearization can be preferable when the linearization is strongly nonlinear and noise would otherwise be amplified (as with a square root near zero). Filtering after linearization is simpler and often adequate. The correct order is application-dependent and should be decided during design.

A first-order discrete filter is:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

### Parameter and Table Management

**Example**

```iecst
TYPE UDT_LinTable :
STRUCT
    tagName   : STRING[32];
    inUnit    : STRING[10];     // Unit of the input axis
    outUnit   : STRING[10];     // Unit of the output axis
    nPoints   : INT;
    xTab      : ARRAY[0..19] OF REAL;
    yTab      : ARRAY[0..19] OF REAL;
    calDate   : DATE;
    calBy     : STRING[20];
    version   : INT;
END_STRUCT
END_TYPE
```

| Practice | Benefit |
| --- | --- |
| One table or coefficient set per sensor | Traceability to the instrument |
| Version, date, and author stored with the data | Audit trail |
| Same source for PLC and HMI where both use the curve | Consistency |
| Range checks and monotonicity check at load time | Early detection of bad data |
| Access protection on edits | Prevents unauthorized change |
| Keep the original calibration certificate reference | Supports validation |

### Validation and Fault Handling

Before linearizing, check for conditions that make the result meaningless:

| Condition | Typical indicator | Typical action |
| --- | --- | --- |
| Wire break or open loop | Count below live-zero threshold, or module diagnostic | Fault, hold last good value or use safe default |
| Sensor short circuit | Resistance near zero (RTD) or out-of-range count | Fault |
| Overrange / underrange | Input beyond table or polynomial range | Clamp and flag |
| Math domain error | Negative argument to `SQRT`, non-positive argument to `LN`, divide by zero | Guard and flag, never pass through |
| Table error | Non-monotonic data, wrong point count | Configuration fault, block use |
| Implausible rate of change | Change per scan exceeds physical limits | Flag as suspect |

The fault strategy (hold last value, substitute a safe value, switch to a redundant sensor, or trip to a safe state) should be defined in the functional specification and the risk assessment.

### Commissioning and Verification Procedure

1. Identify the sensor type, its standard or data sheet, and whether the module or transmitter already linearizes it.
2. Document the signal chain: process range, electrical signal, count range, intermediate quantity, and engineering unit.
3. Obtain linearization data (standard coefficients, manufacturer table, or calibration table) from an authoritative source.
4. Implement linearization in one place only.
5. Apply known reference inputs at multiple points across the range (for example 0, 10, 25, 50, 75, 90, and 100 percent of span), using a suitable simulator (RTD or thermocouple simulator, decade box, or loop calibrator) or a reference standard.
6. Compare displayed values with the expected values and record deviations.
7. Check behavior near the ends of the range and just beyond them.
8. Test fault conditions (open circuit, short, overrange) and confirm flags and fallback behavior.
9. Verify the HMI units, ranges, and alarm limits.
10. Record results in the loop check sheet and archive the table or coefficients with their version.

**Example: Verification Record (RTD Input, Module Linearization)**

| Applied (simulated Pt100) | Expected (°C) | Displayed (°C) | Deviation (°C) | Result |
| --- | --- | --- | --- | --- |
| 0 °C equivalent | 0.0 | 0.0 | 0.0 | Pass |
| 50 °C equivalent | 50.0 | 50.0 | 0.0 | Pass |
| 100 °C equivalent | 100.0 | 100.0 | 0.0 | Pass |
| 150 °C equivalent | 150.0 | 150.1 | 0.1 | Pass |
| Open circuit | Fault | Fault flag | n/a | Pass |

[Inference] The values are idealized for illustration. Real results show deviations within the module's specified accuracy.

### Simulation and Automated Testing

In a simulator or on a test CPU, drive the intermediate quantity (or the raw count) directly and compare the output with reference values computed offline.

| Test | Input | Expected output | Purpose |
| --- | --- | --- | --- |
| Table lower end point | $x_0$ | $y_0$ | Boundary |
| Table upper end point | $x_{n-1}$ | $y_{n-1}$ | Boundary |
| Segment midpoint | $(x_i + x_{i+1})/2$ | $(y_i + y_{i+1})/2$ | Interpolation correctness |
| Exactly on a table point | $x_i$ | $y_i$ | Segment selection correctness |
| Below range | $x_0 - \delta$ | Clamped, `underRng` TRUE | Out-of-range handling |
| Above range | $x_{n-1} + \delta$ | Clamped, `overRng` TRUE | Out-of-range handling |
| Non-monotonic table | Table with a decreasing step | `cfgError` TRUE | Configuration check |
| Invalid point count | `nPoints = 1` | `cfgError` TRUE | Configuration check |
| Polynomial against reference | Values at many points | Match offline calculation within tolerance | Coefficient entry check |

Generate reference values with a spreadsheet or script using the same table or coefficients, so the PLC implementation can be compared point by point. Because simulator and real-module count conventions can differ, repeat a subset of tests with a calibrator on the physical channel. [Inference] The degree of difference depends on the simulator and module.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Reading correct at end points but off in the middle | Two-point linear scaling applied to a nonlinear sensor | Add linearization |
| Reading far off across the range | Linearization applied twice (module and program), or module configured for the wrong sensor type | Perform linearization in one place, verify sensor type configuration |
| Thermocouple reading wrong when ambient temperature changes | Missing or incorrect cold-junction compensation, or compensation done in the temperature domain | Verify CJC source and perform it in the voltage domain |
| RTD reading too high by a fixed offset | 2-wire lead resistance, wrong wiring mode setting | Use 3-wire or 4-wire, correct configuration |
| Interpolation gives wrong or jumping values | Non-monotonic table, wrong segment search, unsorted data | Validate and sort the table, test every segment |
| Output stuck at one end of the table | Input units differ from table units (for example ohm versus fraction) | Align units, document axes |
| Polynomial gives nonsense outside a range | Evaluated outside the fitted range | Clamp the input to the valid range |
| Precision loss with high-degree polynomial | `REAL` precision, unnormalized input | Normalize the input, use `LREAL` where available, reduce degree |
| Fault at runtime from math instruction | Negative `SQRT` argument, non-positive `LN` argument, division by zero | Guard arguments before calling the function |
| Table changes lost after restart | Table stored in non-retentive memory | Use retentive storage and backup |
| Different values on PLC and HMI | Curve implemented in both places with different data | Linearize once and share the result |
| Value correct in simulator, wrong on plant | Count convention or sensor wiring differs | Re-verify with a calibrator on the real channel |

### Best Practices Checklist

1. Determine whether the module or transmitter already linearizes the sensor, and linearize in exactly one place.
2. Use standards-based coefficients or manufacturer data from authoritative sources, not recalled values.
3. Choose the simplest method that meets the accuracy requirement, and keep the linearization residual small relative to sensor uncertainty.
4. Place table points more densely where curvature is highest.
5. Validate tables (monotonic, correct count) at load and on edit.
6. Clamp or flag out-of-range inputs deliberately, and never extrapolate silently.
7. Guard every math operation (`SQRT`, `LN`, division) against invalid arguments.
8. Perform thermocouple cold-junction compensation in the voltage domain.
9. Provide a quality flag with every linearized value, and define the fault strategy in the specification.
10. Store tables and coefficients in versioned, retentive, access-protected data with calibration traceability.
11. Verify with a suitable simulator or reference standard at multiple points across the range, and record the results.
12. Re-verify after changing the sensor, module, range, or linearization data.

### Conclusion

Linearization of nonlinear sensors restores a correct relationship between the electrical signal and the physical quantity when a simple straight-line scaling is not valid. The practical options are internal linearization by the input module or transmitter, piecewise-linear lookup tables, polynomial evaluation, and closed-form inverse equations, each with different accuracy, memory, and maintenance trade-offs. Reliable results depend on using authoritative coefficients or calibration data, applying linearization in exactly one place, guarding mathematical operations, handling range limits and faults deliberately, and verifying the complete signal chain against a reference across the measuring range.

### Related Topics

**Related Topics**

- Linear scaling and engineering units
- Scaling raw counts to process values
- Square root extraction for flow
- Thermocouple measurement and cold-junction compensation
- RTD measurement, wiring modes, and lead-resistance compensation
- Thermistor models and Steinhart-Hart calibration
- Tank strapping tables and volume calculation
- Valve characterization and flow curves
- Curve fitting and least-squares calibration
- Analog filtering, damping, and noise rejection
- Wire-break detection and NAMUR NE43 signal handling
- Instrument calibration, loop checks, and measurement uncertainty