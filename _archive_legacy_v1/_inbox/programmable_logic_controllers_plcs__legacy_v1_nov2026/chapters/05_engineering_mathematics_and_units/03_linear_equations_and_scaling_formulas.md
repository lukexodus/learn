## Linear Equations and Scaling Formulas


A linear equation describes a straight-line relationship between two quantities, and it is the mathematical core of PLC analog handling. Every time a program converts raw counts from an analog input module into engineering units, converts a PID output percentage into an analog output command, maps a setpoint range onto a drive frequency range, or applies an offset and gain to calibrate a sensor, it is evaluating a linear equation. This reference covers the slope-intercept and two-point forms, solving and rearranging linear equations, linear interpolation, the standard scaling formulas (raw to engineering units and back), offset and gain calibration, reverse-acting and clamped scaling, multi-point (piecewise) linearization for nonlinear sensors, and safe implementation in IEC 61131-3 Structured Text, including numeric-type pitfalls.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Linear equation | An equation whose graph is a straight line, such as $y = mx + b$ |
| Variable | A quantity that can change (input $x$, output $y$) |
| Slope ($m$) | The change in $y$ per unit change in $x$ (also called gain or sensitivity) |
| Intercept ($b$) | The value of $y$ when $x = 0$ (also called offset or bias) |
| Gain | A multiplicative factor applied to a signal |
| Offset | An additive constant applied to a signal |
| Span | The difference between the upper and lower limits of a range |
| Zero | The lower limit of a range (also called the lower range value, LRV) |
| Upper range value (URV) | The upper limit of a range |
| Raw counts | The integer value delivered by an analog input module |
| Engineering units (EU) | The real-world units of a process variable (°C, bar, L/min, %) |
| Interpolation | Estimating a value between two known points |
| Extrapolation | Estimating a value outside the known points |
| Clamping (limiting) | Restricting a value to a minimum and maximum |
| Linearity error | The deviation of a real device from an ideal straight-line response |
| Piecewise linear | A curve approximated by several connected straight segments |

### The Straight-Line Equation

#### Slope-Intercept Form

$$y = mx + b$$

| Parameter | Meaning | Automation name |
| --- | --- | --- |
| $m$ | Change in $y$ per unit $x$ | Gain, scale factor, sensitivity |
| $b$ | Value of $y$ at $x = 0$ | Offset, bias, zero shift |

**Example 1:** A temperature transmitter output follows $I = 0.08\,T + 4$ (current $I$ in mA, temperature $T$ in °C). At $T = 100\ °C$:

$$I = 0.08 \times 100 + 4 = 12\ \text{mA}$$

The slope is 0.08 mA per °C (16 mA of span across 200 °C), and the intercept is 4 mA (the live zero).

#### Two-Point Form

A straight line is fully defined by any two distinct points $(x_1, y_1)$ and $(x_2, y_2)$.

$$m = \frac{y_2 - y_1}{x_2 - x_1} \qquad y - y_1 = m\,(x - x_1)$$

Expanded:

$$y = y_1 + (x - x_1)\,\frac{y_2 - y_1}{x_2 - x_1}$$

This is the form used for scaling, because instrument ranges are specified by two points: the lower range (zero) and the upper range (full scale).

**Example 2:** A sensor outputs 1.0 V at 0 bar and 5.0 V at 20 bar. Find the equation for pressure $P$ from voltage $V$.

$$m = \frac{20 - 0}{5.0 - 1.0} = 5\ \frac{\text{bar}}{\text{V}} \qquad P = 0 + (V - 1.0) \times 5 = 5V - 5$$

Check: at $V = 3.0$ V, $P = 5 \times 3.0 - 5 = 10$ bar, which is the midpoint, as expected.

#### Point-Slope and Intercept Forms Compared

| Form | Equation | Best used when |
| --- | --- | --- |
| Slope-intercept | $y = mx + b$ | Gain and offset are known (calibration constants) |
| Point-slope | $y - y_1 = m(x - x_1)$ | One point and the slope are known |
| Two-point | $y = y_1 + (x - x_1)\dfrac{y_2 - y_1}{x_2 - x_1}$ | Two range endpoints are known (scaling) |
| Intercept (x and y) | $\dfrac{x}{a} + \dfrac{y}{b} = 1$ | Both axis crossings are known |

### Solving and Rearranging Linear Equations

To solve for an unknown, isolate it using inverse operations, applying the same operation to both sides.

**Solving for $x$ from $y = mx + b$:**

$$x = \frac{y - b}{m} \qquad (m \neq 0)$$

**Example 3:** Using Example 1, find the temperature at which the transmitter outputs 18 mA.

$$18 = 0.08\,T + 4 \;\Rightarrow\; T = \frac{18 - 4}{0.08} = 175\ °C$$

#### Inverse of a Scaling Function

The inverse of a linear function is also linear, so a scaling function can be reversed exactly. If $y = mx + b$, then $x = (y - b)/m$, with slope $1/m$.

| Direction | Typical use |
| --- | --- |
| Raw to engineering units | Analog inputs (reading a sensor) |
| Engineering units to raw | Analog outputs (driving a valve or drive) |

A function that is not one-to-one (slope zero) has no inverse, which in practice corresponds to a zero span and must be guarded against in code.

#### Systems of Two Linear Equations

Two linear equations in two unknowns can be solved by substitution or elimination. This appears in calibration (finding gain and offset from two measured points) and in finding where two lines cross.

**Example 4: Find gain and offset from two calibration points.** A scale reads raw values of 2000 and 14000 when loaded with 0 kg and 100 kg.

$$\begin{cases} 2000\,g + o = 0 \\ 14000\,g + o = 100 \end{cases}$$

Here $g$ and $o$ are the gain (kg per count) and offset (kg) in $kg = g \cdot raw + o$. Subtract the first from the second:

$$12000\,g = 100 \;\Rightarrow\; g = 0.008333\ \frac{\text{kg}}{\text{count}} \qquad o = -2000\,g = -16.667\ \text{kg}$$

**Output:** $kg = 0.008333 \times raw - 16.667$. A raw reading of 8000 gives $0.008333 \times 8000 - 16.667 = 50$ kg, the midpoint, which confirms the result.

**Example 5: Intersection of two lines.** A heating ramp follows $T = 20 + 2t$ and a cooling reference follows $T = 140 - 4t$. They intersect when

$$20 + 2t = 140 - 4t \;\Rightarrow\; 6t = 120 \;\Rightarrow\; t = 20\ \text{min}, \quad T = 60\ °C$$

### Linear Interpolation

Interpolation estimates $y$ at an $x$ lying between two known points, assuming a straight line between them. It is the same two-point equation.

$$y = y_1 + \frac{x - x_1}{x_2 - x_1}\,(y_2 - y_1)$$

The fraction $f = \dfrac{x - x_1}{x_2 - x_1}$ is the normalized position, from 0 at $x_1$ to 1 at $x_2$, and $y = y_1 + f\,(y_2 - y_1)$.

**Example 6:** A table gives viscosity 40 cP at 20 °C and 25 cP at 30 °C. Estimate the viscosity at 23 °C.

$$f = \frac{23 - 20}{30 - 20} = 0.3 \qquad \eta = 40 + 0.3\,(25 - 40) = 35.5\ \text{cP}$$

**Extrapolation** applies the same formula outside $[x_1, x_2]$ ($f < 0$ or $f > 1$). It is less reliable, because real devices rarely stay linear beyond the calibrated range, so scaling code usually limits or flags out-of-range inputs.

### The Standard Scaling Formula

Scaling maps a value from an input range onto an output range. Given an input range $[X_{min}, X_{max}]$ and an output range $[Y_{min}, Y_{max}]$:

$$Y = Y_{min} + (X - X_{min}) \times \frac{Y_{max} - Y_{min}}{X_{max} - X_{min}}$$

Equal fractions of span correspond to each other:

$$\frac{Y - Y_{min}}{Y_{max} - Y_{min}} = \frac{X - X_{min}}{X_{max} - X_{min}}$$

| Quantity | Expression |
| --- | --- |
| Input span | $X_{max} - X_{min}$ |
| Output span | $Y_{max} - Y_{min}$ |
| Gain (slope) | $\dfrac{Y_{max} - Y_{min}}{X_{max} - X_{min}}$ |
| Offset (intercept) | $Y_{min} - X_{min} \times \text{gain}$ |
| Equivalent slope-intercept form | $Y = \text{gain} \times X + \text{offset}$ |

#### Scaling Relationships Used in PLC Work

| Conversion | Input range | Output range |
| --- | --- | --- |
| Analog input, current to EU | Raw counts for 4–20 mA | $E_{min}$ to $E_{max}$ |
| Analog output, EU to counts | $E_{min}$ to $E_{max}$ | Raw counts for 4–20 mA |
| Percent to EU | 0 to 100 % | $E_{min}$ to $E_{max}$ |
| EU to percent | $E_{min}$ to $E_{max}$ | 0 to 100 % |
| Setpoint to drive frequency | 0 to 100 % | $f_{min}$ to $f_{max}$ |
| Current to percent | 4 to 20 mA | 0 to 100 % |
| Celsius to Fahrenheit | 0 to 100 °C | 32 to 212 °F |

The Celsius-to-Fahrenheit conversion is itself a linear scaling: gain $9/5$, offset 32.

#### Raw Counts to Engineering Units

$$E = E_{min} + (R - R_{min})\,\frac{E_{max} - E_{min}}{R_{max} - R_{min}}$$

Raw ranges are specific to the analog module and its configuration. The values below are typical examples only, and the module datasheet gives the actual ranges.

| Signal | Typical raw range (varies by module) |
| --- | --- |
| 4–20 mA | 0 to 27648 (some Siemens modules), 6242 to 31208 (some Allen-Bradley modules), 0 to 32767 (many others) |
| 0–10 V | 0 to 27648 or 0 to 32767 |
| Bipolar ±10 V | -27648 to +27648 or -32768 to +32767 |

**Example 7:** A level transmitter spans 0 to 5 m (4–20 mA), and the module returns 0 to 27648 counts for 4–20 mA. The reading is 20736 counts.

$$E = 0 + 20736 \times \frac{5}{27648} = 3.75\ \text{m}$$

**Output:** 20736 counts is 75 % of the raw span, so the level is 75 % of 5 m, or 3.75 m.

**Example 8: Zero not at zero counts.** A module represents 4 mA as 6242 counts and 20 mA as 31208 counts. A reading of 14000 counts on a 0 to 150 °C transmitter:

$$E = 0 + (14000 - 6242) \times \frac{150}{31208 - 6242} = 7758 \times 0.0060083 = 46.61\ °C$$

The same formula applies, with different raw endpoints.

#### Engineering Units to Raw Counts

$$R = R_{min} + (E - E_{min})\,\frac{R_{max} - R_{min}}{E_{max} - E_{min}}$$

**Example 9:** A valve is commanded to 37.5 % open through a 4–20 mA output with raw range 0 to 27648.

$$R = 0 + 37.5 \times \frac{27648}{100} = 10368\ \text{counts}$$

Equivalent current: $4 + 16 \times 0.375 = 10\ \text{mA}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Two-Point Linear Scaling (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">Two-Point Linear Scaling (svg_diagram)</text>
<line x1="90" y1="300" x2="590" y2="300" stroke="#333333" stroke-width="2" />
<line x1="90" y1="300" x2="90" y2="50" stroke="#333333" stroke-width="2" />
<line x1="90" y1="300" x2="570" y2="70" stroke="#0066cc" stroke-width="3" />
<circle cx="90" cy="300" r="5" fill="#0066cc" />
<circle cx="570" cy="70" r="5" fill="#0066cc" />
<circle cx="378" cy="162" r="6" fill="#cc6600" />
<line x1="378" y1="162" x2="378" y2="300" stroke="#cc6600" stroke-width="2" stroke-dasharray="6 4" />
<line x1="378" y1="162" x2="90" y2="162" stroke="#cc6600" stroke-width="2" stroke-dasharray="6 4" />
<g font-family="monospace" font-size="12" fill="#111111">
<text x="90" y="320" text-anchor="middle">Xmin</text>
<text x="570" y="320" text-anchor="middle">Xmax</text>
<text x="378" y="320" text-anchor="middle">X (input)</text>
<text x="82" y="304" text-anchor="end">Ymin</text>
<text x="82" y="74" text-anchor="end">Ymax</text>
<text x="82" y="166" text-anchor="end">Y</text>
<text x="388" y="152">operating point (X, Y)</text>
<text x="330" y="346" text-anchor="middle">Y = Ymin + (X - Xmin) x (Ymax - Ymin) / (Xmax - Xmin)</text>
<text x="110" y="46">Output range</text>
<text x="410" y="260" fill="#0066cc">slope = (Ymax - Ymin) / (Xmax - Xmin)</text>
</g>
</svg>

### Reverse-Acting and Inverted Scaling

When $Y_{max} < Y_{min}$ (or $X_{max} < X_{min}$), the slope is negative and the same formula applies without change.

**Example 10:** An analog output drives a damper in which 4 mA means fully open (100 %) and 20 mA means fully closed (0 %). Scale a 0–100 % close command to current: input 0 to 100 % (closed fraction... stated here as "percent closed"), output 20 mA at 0 % closed.

Using 4 mA at 100 % open and 20 mA at 0 % open, the current for a given percent open $P$ is:

$$I = 20 + (P - 0)\,\frac{4 - 20}{100 - 0} = 20 - 0.16\,P$$

At $P = 50$ %, $I = 12$ mA. The slope is negative, so higher openings yield lower currents.

Reverse acting is used for fail-safe design: a failed (0 mA) loop then drives the actuator to the safe position, which depends on the actuator and process design, not on the scaling formula itself.

### Offset and Gain Calibration

Real sensors need trimming. Applying an offset and gain to a scaled value corrects zero and span errors.

$$E_{corrected} = G \times E_{measured} + O$$

**Procedure (two-point trim):**

1. Apply a known low reference value and record the measured reading $M_1$ against the true value $T_1$.
2. Apply a known high reference value and record $M_2$ against $T_2$.
3. Compute

$$G = \frac{T_2 - T_1}{M_2 - M_1} \qquad O = T_1 - G\,M_1$$

**Example 11:** A temperature channel reads 0.8 °C in an ice bath (true 0.0 °C) and 99.1 °C in boiling water at the local boiling point (taken as true 100.0 °C for this example).

$$G = \frac{100.0 - 0.0}{99.1 - 0.8} = 1.01729 \qquad O = 0.0 - 1.01729 \times 0.8 = -0.8138$$

Check: at $M = 99.1$, $E = 1.01729 \times 99.1 - 0.8138 = 100.0$.

[Inference] The true boiling point depends on local atmospheric pressure, so a precise calibration uses a certified reference or a calibrator rather than assuming 100 °C.

**Single-point offset trim.** When only the zero is wrong, correct with an offset only: $E_{corrected} = E_{measured} + O$ with $O = T_1 - M_1$. This leaves the gain unchanged, and any span error remains.

Calibration constants should be stored in retentive memory and recorded with date and procedure, and any change to calibration of a safety-related or custody-transfer measurement should go through the site's controlled calibration procedure.

### Clamping, Limiting, and Out-of-Range Handling

Scaling formulas are straight lines that extend beyond the range. A raw value beyond the module's valid range yields an engineering value outside $[E_{min}, E_{max}]$, which is often a symptom of a fault, not a legitimate reading.

| Raw condition (example, varies by module) | Likely meaning | Recommended handling |
| --- | --- | --- |
| Within $[R_{min}, R_{max}]$ | Valid | Use the scaled value |
| Slightly below $R_{min}$ | Noise at zero, or small calibration error | Clamp or allow a small negative margin |
| Well below $R_{min}$ (for example near 0 mA on a 4–20 mA loop) | Wire break or loss of power | Raise a fault and use a defined safe value or hold-last-value policy |
| Above $R_{max}$ | Over-range or short circuit | Raise a fault or clamp |

Many analog modules provide their own diagnostics (wire break, over-range, under-range flags) whose behavior is configurable, so consult the module manual.

```iecst
FUNCTION F_Limit : REAL
VAR_INPUT
    MinVal, X, MaxVal : REAL;
END_VAR

IF X < MinVal THEN
    F_Limit := MinVal;
ELSIF X > MaxVal THEN
    F_Limit := MaxVal;
ELSE
    F_Limit := X;
END_IF;
END_FUNCTION
```

The standard `LIMIT(MN, IN, MX)` function performs the same job on most IEC 61131-3 platforms.

### Structured Text Implementation

#### Reusable Scaling Function Block

```iecst
FUNCTION_BLOCK FB_Scale
VAR_INPUT
    X      : REAL;    // input value (raw counts converted to REAL, or any REAL input)
    XMin   : REAL;
    XMax   : REAL;
    YMin   : REAL;
    YMax   : REAL;
    Clamp  : BOOL;    // TRUE: limit the result to the output range
END_VAR
VAR_OUTPUT
    Y      : REAL;
    Fault  : BOOL;    // TRUE when the input span is zero, or X is outside the input range
END_VAR
VAR
    span   : REAL;
    gain   : REAL;
    result : REAL;
    lo, hi : REAL;
END_VAR

span := XMax - XMin;

IF ABS(span) < 0.000001 THEN
    Y     := YMin;
    Fault := TRUE;       // invalid configuration
ELSE
    gain   := (YMax - YMin) / span;
    result := YMin + (X - XMin) * gain;

    // Out-of-range detection uses the lower and upper of the two input limits
    IF XMin < XMax THEN
        lo := XMin;  hi := XMax;
    ELSE
        lo := XMax;  hi := XMin;
    END_IF;
    Fault := (X < lo) OR (X > hi);

    IF Clamp THEN
        IF YMin < YMax THEN
            result := LIMIT(YMin, result, YMax);
        ELSE
            result := LIMIT(YMax, result, YMin);
        END_IF;
    END_IF;

    Y := result;
END_IF;
END_FUNCTION_BLOCK
```

**Notes on this implementation:**

- Inputs are `REAL`. Convert integer raw values first, for example `INT_TO_REAL(RawIn)`. Conversion function names and implicit conversion rules vary by platform.
- The comparison `ABS(span) < 0.000001` guards against division by zero, and tests a `REAL` against a tolerance rather than using exact equality.
- The `Fault` output reports both a bad configuration and an out-of-range input, so the caller can raise an alarm.
- The ordering of limits handles reverse-acting ranges, where the "min" value may be numerically larger than the "max".

**Example 12: Usage for an analog input.**

```iecst
VAR
    PT101      : FB_Scale;
    Pressure_bar : REAL;
    PT101_Fault  : BOOL;
END_VAR

PT101(X := INT_TO_REAL(AI_PT101_Raw),
      XMin := 0.0,   XMax := 27648.0,
      YMin := 0.0,   YMax := 10.0,
      Clamp := FALSE);

Pressure_bar := PT101.Y;
PT101_Fault  := PT101.Fault;
```

#### Gain and Offset Form (Precomputed)

For many channels, or fast loops, compute gain and offset once and apply $Y = gX + o$ each scan.

```iecst
VAR
    Gain, Offset : REAL;
END_VAR

// Run once at start-up or when the range changes
Gain   := (YMax - YMin) / (XMax - XMin);
Offset := YMin - XMin * Gain;

// Run every scan
Y := Gain * X + Offset;
```

This reduces the per-scan work to one multiplication and one addition, and it makes calibration trimming straightforward, since the gain and offset are explicit values.

#### Integer-Only Scaling

On small PLCs without floating-point efficiency, or when the result is needed as an integer, integer scaling must avoid truncation and overflow.

**Example 13:** Scale raw 0–27648 to 0–1000 (tenths of a percent) with rounding, using a 32-bit intermediate:

```iecst
VAR
    Raw    : INT;
    Scaled : INT;
END_VAR

Scaled := DINT_TO_INT( (INT_TO_DINT(Raw) * 1000 + 13824) / 27648 );
```

**Output:** For `Raw = 13824`, `Scaled = 500`. The product $Raw \times 1000$ can reach $27{,}648{,}000$, which overflows a 16-bit `INT` (maximum 32767), so the intermediate is computed in `DINT`. Adding half the divisor (13824) before dividing rounds to nearest instead of truncating. Integer division behavior for negative values varies by platform, so test it if negative values are possible.

**Order of operations in integer math:** multiply first, then divide, so that precision is not lost. Dividing first (`Raw / 27648 * 1000`) yields 0 for every raw value below 27648.

#### Fixed-Point Representation

Fieldbus devices often send values as integers with an implied decimal point (for example 253 meaning 25.3 °C). The conversion is a linear equation with a documented gain:

$$E = \frac{\text{raw}}{10}$$

The scale factor must be documented with the tag, and the program converts to `REAL` before further calculation.

### Multi-Point (Piecewise Linear) Scaling

Real sensors and process relationships are often nonlinear. Examples include thermocouples, level in a horizontal cylindrical or conical tank, and valve flow characteristics. A piecewise linear approximation replaces the curve by straight segments between measured points. Accuracy improves with more points, at the cost of a larger table.

**Procedure:**

1. Obtain a table of input values $x_i$ (sorted in ascending order) and output values $y_i$.
2. Find the segment $[x_i, x_{i+1}]$ that contains the input.
3. Interpolate linearly within that segment.

**Example 14: Horizontal cylindrical tank (level to volume).** The relationship between level and volume is nonlinear, so a calibration table is used.

| Level (% of diameter) | Volume (% of total) |
| --- | --- |
| 0 | 0.0 |
| 25 | 19.6 |
| 50 | 50.0 |
| 75 | 80.4 |
| 100 | 100.0 |

For a level of 60 %, lying in the segment 50 to 75:

$$f = \frac{60 - 50}{75 - 50} = 0.4 \qquad V = 50.0 + 0.4\,(80.4 - 50.0) = 62.16\ \%$$

The exact geometric value is about 62.6 % (computed from the circular segment area), so this four-segment table carries an error of roughly 0.4 percentage points here. [Inference] A finer table reduces that error.

```iecst
FUNCTION F_Interp : REAL
VAR_INPUT
    X : REAL;
END_VAR
VAR
    XTab : ARRAY[0..4] OF REAL := [0.0, 25.0, 50.0, 75.0, 100.0];
    YTab : ARRAY[0..4] OF REAL := [0.0, 19.6, 50.0, 80.4, 100.0];
    i    : INT;
    f    : REAL;
    found: BOOL;
END_VAR

// Clamp to the table limits
IF X <= XTab[0] THEN
    F_Interp := YTab[0];
ELSIF X >= XTab[4] THEN
    F_Interp := YTab[4];
ELSE
    found := FALSE;
    i := 0;
    WHILE (i < 4) AND NOT found DO
        IF (X >= XTab[i]) AND (X <= XTab[i + 1]) THEN
            f := (X - XTab[i]) / (XTab[i + 1] - XTab[i]);
            F_Interp := YTab[i] + f * (YTab[i + 1] - YTab[i]);
            found := TRUE;
        ELSE
            i := i + 1;
        END_IF;
    END_WHILE;
END_IF;
END_FUNCTION
```

**Notes:** Table initialization syntax and whether `VAR` arrays in a function keep their values vary by IDE, and a function block or global constants are often preferred for tables. The $x$ table must be strictly increasing, otherwise the division can fail or select the wrong segment. Many platforms also provide ready-made lookup or curve instructions.

### Linearity, Error, and Accuracy

A real device deviates from its ideal line. The common ways of describing the deviation are:

| Term | Meaning |
| --- | --- |
| Linearity error | Maximum deviation from the best-fit or terminal-based straight line |
| Zero error | Output error at the lower range value |
| Span error | Gain error, which grows with the input |
| Hysteresis | Difference between upward and downward readings at the same point |
| Resolution | Smallest change in the digital value (one count) |
| Quantization error | Error of up to half a count from rounding to counts |

**Resolution of a scaled value.** One count corresponds to an engineering-unit step of:

$$\Delta E = \frac{E_{max} - E_{min}}{R_{max} - R_{min}}$$

**Example 15:** A 0 to 10 bar transmitter on a 0 to 27648 count range has a resolution of

$$\Delta E = \frac{10}{27648} = 0.000362\ \text{bar per count}$$

This is far finer than most sensors' accuracy, so the sensor, not the converter, normally limits accuracy. The effective resolution of a real module can be lower than its raw count range suggests because of noise, filtering, and the converter's true bit depth, so consult the module specification.

**Error propagation through a linear scale.** A raw error $\delta R$ becomes an engineering error $\delta E = \text{gain} \times \delta R$. A gain error of $\epsilon$ (relative) produces an engineering error of $\epsilon \times (E - E_{min})$ that grows toward full scale, while an offset error shifts every reading by the same amount.

### Linear Equations in Control and Motion

| Relationship | Linear equation | Notes |
| --- | --- | --- |
| Position from constant speed | $x = x_0 + vt$ | Constant velocity conveyor |
| Velocity from constant acceleration | $v = v_0 + at$ | Trapezoidal motion profile segments |
| Straight-line ramp setpoint | $SP(t) = SP_0 + r\,t$ | Ramp rate $r$ in EU per second |
| Pulses to distance | $d = N \times \dfrac{d_{rev}}{PPR}$ | Encoder counts to linear travel |
| Drive frequency from percent | $f = f_{min} + \dfrac{P}{100}(f_{max} - f_{min})$ | Speed reference scaling |
| Proportional controller | $u = K_p\,e + u_0$ | Output linear in error |
| Ohm's law | $V = IR$ | Linear in current |
| Thermal expansion (small range) | $L = L_0\,[1 + \alpha\,\Delta T]$ | Linear approximation |

**Example 16: Encoder to distance.** An encoder gives 2048 pulses per revolution (before any quadrature multiplication), on a roller with a circumference of 0.3 m, with a 1:1 coupling. After 5120 pulses:

$$d = 5120 \times \frac{0.3}{2048} = 0.75\ \text{m}$$

If the controller counts all four quadrature edges, the count per revolution is $4 \times 2048 = 8192$, so check which count the hardware reports.

**Example 17: Ramp generator.** A temperature setpoint ramps from 20 °C to 150 °C at 5 °C/min. The time required and a scan-based implementation:

$$t = \frac{150 - 20}{5} = 26\ \text{min}$$

```iecst
VAR
    SP_Final   : REAL := 150.0;
    RampRate   : REAL := 5.0;     // EU per minute
    SP_Current : REAL := 20.0;
    ScanSec    : REAL := 0.1;     // actual elapsed time per execution, in seconds
    Step       : REAL;
END_VAR

Step := RampRate / 60.0 * ScanSec;

IF SP_Current < SP_Final THEN
    SP_Current := MIN(SP_Current + Step, SP_Final);
ELSIF SP_Current > SP_Final THEN
    SP_Current := MAX(SP_Current - Step, SP_Final);
END_IF;
```

**Output:** `SP_Current` moves toward `SP_Final` at 5 °C/min, and the `MIN` and `MAX` functions prevent overshoot of the final value. The step depends on the real time between executions, so use a fixed-period task or measured elapsed time instead of an assumed scan time.

### Workflow for Building a Scaling Calculation

```mermaid
flowchart TD
    A["Identify the input range and the output range with units"] --> B["Confirm the raw range from the module datasheet and configuration"]
    B --> C["Choose the formula: Y = Ymin + (X - Xmin) x (Ymax - Ymin) / (Xmax - Xmin)"]
    C --> D{"Reverse acting or offset zero?"}
    D -->|"Yes"| E["Keep signed spans; use the same formula"]
    D -->|"No"| F["Use the standard form"]
    E --> G["Guard zero span; decide clamping and fault handling"]
    F --> G
    G --> H["Implement in REAL arithmetic, or wide integer math with multiply-before-divide"]
    H --> I["Test zero, 25 %, midscale, 75 %, full scale, and just outside the range"]
    I --> J{"Matches hand calculation?"}
    J -->|"No"| C
    J -->|"Yes"| K["Document range, units, and calibration constants"]
```

### Verification and Testing

| Check | Method |
| --- | --- |
| Endpoints | Input $X_{min}$ and $X_{max}$ and confirm the output equals $Y_{min}$ and $Y_{max}$ exactly (within rounding) |
| Midpoint | The midpoint of the input range must map to the midpoint of the output range |
| Intermediate points | Test 25 % and 75 % of span against hand calculations |
| Round trip | Scale forward and back, and confirm the original value returns within tolerance |
| Out-of-range | Test values just below the minimum and above the maximum, and check fault and clamp behavior |
| Reverse-acting | Confirm that increasing input gives decreasing output when intended |
| Zero span | Force $X_{min} = X_{max}$ in a test and confirm a safe fault, not a crash or a division error |
| Overflow | Run the largest raw and engineering values through every integer intermediate |
| Loop check | Inject a known signal (for example 4, 12, and 20 mA) at the field end and compare the HMI value |

**Example 18: Test record for a 0 to 10 bar channel.**

| Injected current | Expected % span | Expected pressure | Observed | Result |
| --- | --- | --- | --- | --- |
| 4 mA | 0 % | 0.00 bar |  |  |
| 8 mA | 25 % | 2.50 bar |  |  |
| 12 mA | 50 % | 5.00 bar |  |  |
| 16 mA | 75 % | 7.50 bar |  |  |
| 20 mA | 100 % | 10.00 bar |  |  |
| 3.2 mA | Below range | Under-range fault |  |  |

The test table is filled in during commissioning, and the record is kept with the loop documentation.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Scaled value is always 0 or stuck | Integer division truncation (for example `Span / RawRange` evaluates to 0) | Convert operands to `REAL`, or multiply before dividing in a wide integer type |
| Scaled value wraps or saturates | `INT` overflow in `value × span` | Use `DINT` for intermediate products |
| Reading at 4 mA is not zero | Raw range does not start at 0, or the wrong module scaling mode | Check the datasheet and the module configuration |
| Reading is off by a constant amount | Offset error (zero) | Trim the zero, or check live-zero handling |
| Error grows toward full scale | Gain (span) error | Perform a two-point trim |
| Wire break looks like a valid low reading | No under-range detection | Test raw values below the 4 mA count, and use the module diagnostics |
| Divide-by-zero fault | $X_{max} = X_{min}$ from an uninitialized or misconfigured range | Guard the span and initialize ranges to valid values |
| Output moves the wrong way | Reversed endpoints, or a reverse-acting actuator | Check the sign of the slope and the actuator's action |
| Value off by exactly 100 or 1000 | Percent convention (0–100 versus 0.0–1.0), or a unit prefix error | Standardize the convention and units |
| Readings are slightly different between channels | Different module ranges or a hard-coded constant | Use per-channel range constants |
| Curve-fit value is wrong between table points | Table not sorted, or wrong segment selected | Verify that the $x$ table is strictly increasing |
| Scaled value changes after a transmitter replacement | New instrument has a different calibrated range | Update the range constants, and re-verify the loop |
| Calibration constants lost after power cycle | Gain and offset not stored in retentive memory | Mark them retentive and back them up |
| Ramp or integration speed varies with scan time | An assumed scan time used in the step calculation | Use a fixed-period task or the measured elapsed time |
| Comparison of scaled values never matches | Exact equality tested on `REAL` | Compare with a tolerance |
| Square-root flow reads wrong | Linear scaling applied to a DP signal that needs square-root extraction | Check whether the transmitter linearizes the output |

### Best Practices

- Write down both ranges with units before coding, and identify which is the input and which is the output.
- Use the two-point scaling formula with named range constants, so a change of instrument range is a single edit.
- Perform calculations in `REAL` (or `LREAL`) with decimal-point constants, and in integer math multiply before dividing using a wider type for the intermediate result.
- Guard against zero span, and report an invalid configuration as a fault.
- Detect under-range, over-range, and wire-break conditions on analog inputs, and define the safe behavior for each.
- Choose clamping deliberately: clamp outputs sent to actuators, and flag (rather than hide) out-of-range inputs.
- Keep calibration gain and offset as explicit, retentive, documented values, and change them only through the site's calibration procedure.
- Use piecewise tables for nonlinear relationships, keep the $x$ values sorted, and check the approximation error against the required accuracy.
- Verify every scaled channel at zero, intermediate points, and full scale with a known injected signal, and keep the test record.
- Encode units in tag names (`Press_bar`, `Flow_Lpm`) so scaling mistakes are visible in the code.
- Keep safety-related scaling, limits, and trip points under controlled change management.

**Key Points**

- A linear equation $y = mx + b$ has a gain (slope) and an offset (intercept), and any two distinct points define the line.
- The standard scaling formula is $Y = Y_{min} + (X - X_{min})(Y_{max} - Y_{min})/(X_{max} - X_{min})$, and it maps equal fractions of span to each other.
- The inverse of a linear scaling is also linear, which lets the same constants convert raw to engineering units and back, provided the span is not zero.
- Reverse-acting ranges use the same formula with a negative slope.
- Two-point calibration gives $G = (T_2 - T_1)/(M_2 - M_1)$ and $O = T_1 - G\,M_1$, and a single-point trim corrects only the offset.
- Raw count ranges are specific to the analog module, so use the datasheet values and configuration, and treat readings well below the live-zero count as faults.
- Safe code uses `REAL` arithmetic, wide integer intermediates, multiply-before-divide in integer math, division guards, and range or clamp handling.
- Nonlinear relationships can be approximated by piecewise linear interpolation over a sorted table, with accuracy depending on the number of points.
- Verification at endpoints, the midpoint, intermediate points, and just outside the range catches most scaling errors.

**Conclusion**

Linear equations and scaling formulas turn raw module counts into meaningful engineering values and turn control decisions back into actuator commands. Reliable scaling comes from defining both ranges precisely, applying the two-point formula with attention to numeric types and zero-span guards, handling out-of-range and wire-break conditions explicitly, and proving each channel against known injected values.

**Related Topics**

- Unit Systems and Conversions
- Ratios, Percentages, and Proportional Reasoning
- Analog Input and Output Scaling
- Sensors, Transmitters, and 4–20 mA Signals
- Data Types, Ranges, and Overflow
- Floating-Point Arithmetic and Precision
- Nonlinear Functions and Lookup Tables
- Instrument Calibration and Error Analysis
- PID Control Fundamentals