## Ratios, Percentages, and Proportional Reasoning


Ratios, percentages, and proportional reasoning are the arithmetic backbone of PLC and process-control work. A ratio compares two quantities, a percentage expresses a quantity as a fraction of 100, and proportionality describes how one quantity changes when another changes. They appear everywhere in automation: percent-of-span for 4–20 mA signals, gear and pulley ratios, blend and dosing ratios, valve and drive percent output, PID gain and percent-of-range calculations, efficiency, tolerance, accuracy specifications, and scaling between raw counts and engineering units. Errors in this area (wrong base for a percentage, integer truncation, inverted ratios, mixing percent and percentage points) are a common source of wrong setpoints and unstable control, so each topic below includes both the mathematics and its safe implementation in IEC 61131-3 Structured Text.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Ratio | A comparison of two quantities by division, written $a:b$ or $a/b$ |
| Rate | A ratio of two quantities with different units (L/min, parts/hour) |
| Proportion | A statement that two ratios are equal: $a/b = c/d$ |
| Constant of proportionality | The fixed factor $k$ linking two proportional quantities |
| Direct proportion | One quantity increases in the same ratio as the other: $y = kx$ |
| Inverse proportion | One quantity decreases as the other increases: $y = k/x$ |
| Percentage | A ratio expressed per hundred, using the symbol % |
| Percentage point | The arithmetic difference between two percentages |
| Base (reference) value | The quantity that equals 100 % in a percentage calculation |
| Span | The difference between the upper and lower limits of a range |
| Percent of span | A value's position within its range, from 0 % to 100 % |
| Percent of reading | An error or tolerance expressed relative to the current measured value |
| Percent of full scale (FS) | An error or tolerance expressed relative to the maximum of the range |
| Turndown ratio | The ratio of maximum to minimum usable value of an instrument |
| Normalized value | A value mapped to a standard range, commonly 0.0 to 1.0 |

### Ratios

A ratio compares two quantities of the same kind (a dimensionless ratio) or of different kinds (a rate). It can be written in three equivalent ways.

| Notation | Example | Reading |
| --- | --- | --- |
| Colon | 3:1 | "three to one" |
| Fraction | 3/1 or 3 | three divided by one |
| Decimal | 3.0 | the quotient |

**Order matters.** The ratio of $a$ to $b$ is $a/b$, and the ratio of $b$ to $a$ is its reciprocal $b/a$. Writing "water to concentrate = 4:1" and "concentrate to water = 4:1" describe very different mixes, so state which quantity is first.

**Simplifying and scaling.** Multiplying or dividing both parts by the same non-zero number does not change a ratio:

$$a:b = ka:kb \qquad 12:8 = 3:2$$

#### Part-to-Part and Part-to-Whole Ratios

A ratio of 3 parts A to 2 parts B (3:2) has 5 parts in total.

$$\text{fraction of A} = \frac{3}{3+2} = 0.6 = 60\,\% \qquad \text{fraction of B} = \frac{2}{5} = 40\,\%$$

**Example 1:** A batch needs 3 parts base to 2 parts additive by volume, for a total of 500 L.

$$V_{base} = 500 \times \frac{3}{5} = 300\ \text{L} \qquad V_{additive} = 500 \times \frac{2}{5} = 200\ \text{L}$$

**Output:** 300 L base and 200 L additive, which sum to 500 L.

#### Ratios with Units: Rates

A rate has a unit that is itself a ratio, and unit cancellation (dimensional analysis) verifies the result.

**Example 2:** A filler runs at 90 bottles per minute. How many bottles in 8 hours?

$$90\ \frac{\text{bottles}}{\text{min}} \times 60\ \frac{\text{min}}{\text{h}} \times 8\ \text{h} = 43{,}200\ \text{bottles}$$

#### Common Ratios in Automation

| Ratio | Definition | Typical use |
| --- | --- | --- |
| Gear ratio | $i = \dfrac{n_{in}}{n_{out}} = \dfrac{z_{out}}{z_{in}}$ | Output speed and torque from a gearbox |
| Pulley or sprocket ratio | $\dfrac{d_{driven}}{d_{driver}}$ | Belt and chain drives |
| Mix (blend) ratio | $\dfrac{Q_{A}}{Q_{B}}$ | Ratio control of two flows |
| Air-fuel ratio | $\dfrac{\dot m_{air}}{\dot m_{fuel}}$ | Burner control |
| Duty cycle | $\dfrac{t_{on}}{t_{on}+t_{off}}$ | PWM outputs, valve pulsing |
| Compression or reduction ratio | Input over output | Press and mechanical systems |
| Turndown ratio | $\dfrac{Q_{max}}{Q_{min}}$ | Flow meters, control valves |
| Signal-to-noise ratio | $\dfrac{P_{signal}}{P_{noise}}$ | Instrument quality |
| Ratio of sample counts | Rejects to total | Quality statistics |

**Example 3: Gear ratio.** A motor turns at 1450 rpm into a gearbox with ratio $i = 20:1$ (input to output). The output speed and torque (ignoring losses) are:

$$n_{out} = \frac{n_{in}}{i} = \frac{1450}{20} = 72.5\ \text{rpm} \qquad \tau_{out} = \tau_{in} \times i \times \eta$$

For an input torque of 5 N·m and an efficiency $\eta = 0.92$:

$$\tau_{out} = 5 \times 20 \times 0.92 = 92\ \text{N·m}$$

**Output:** Speed drops by the ratio and torque rises by the ratio, reduced by efficiency losses. Efficiency values vary by gearbox type and load.

**Example 4: Turndown.** A flow meter measures 5 to 500 m³/h accurately.

$$\text{turndown} = \frac{500}{5} = 100:1$$

### Proportions and Direct Proportional Reasoning

A direct proportion has the form $y = kx$, where $k$ is constant. Its graph is a straight line through the origin. When two ratios are equal:

$$\frac{a}{b} = \frac{c}{d} \;\Rightarrow\; ad = bc \;\Rightarrow\; d = \frac{bc}{a}$$

**Procedure for solving a proportion:**

1. Identify the two quantities and confirm they are directly proportional (doubling one doubles the other).
2. Write both ratios with the same quantity in the numerator.
3. Cross-multiply and solve.
4. Check units and plausibility.

**Example 5:** A pump delivers 240 L in 8 minutes. How long to deliver 750 L at the same rate?

$$\frac{240}{8} = \frac{750}{t} \;\Rightarrow\; t = \frac{750 \times 8}{240} = 25\ \text{min}$$

**Example 6: Chemical dosing proportional to flow.** A dosing pump adds 12 mL of additive per 100 L of process water. For a flow of 3500 L/h:

$$Q_{dose} = 3500\ \frac{\text{L}}{\text{h}} \times \frac{12\ \text{mL}}{100\ \text{L}} = 420\ \frac{\text{mL}}{\text{h}}$$

```iecst
VAR
    Flow_Lph       : REAL;   // process flow, L/h
    DoseRatio_mLpL : REAL := 0.12;  // 12 mL per 100 L = 0.12 mL/L
    DoseRate_mLph  : REAL;
END_VAR

DoseRate_mLph := Flow_Lph * DoseRatio_mLpL;
```

**Output:** `DoseRate_mLph` follows the flow exactly in proportion, which is the basis of flow-proportional (ratio) dosing.

#### Inverse Proportion

In an inverse proportion, the product stays constant: $xy = k$.

**Example 7:** Two identical pumps fill a tank in 30 minutes. How long with three pumps?

$$\text{pumps} \times \text{time} = k \;\Rightarrow\; 2 \times 30 = 3 \times t \;\Rightarrow\; t = 20\ \text{min}$$

Inverse relationships also appear in speed-torque at constant power ($\tau \propto 1/n$), in fill time versus flow, and in frequency versus period ($f = 1/T$).

#### Proportional Relationships in Physical Systems

| Relationship | Form | Meaning |
| --- | --- | --- |
| Ohm's law | $V = IR$ | Voltage proportional to current for fixed $R$ |
| Motor speed and frequency (induction motor, ideal) | $n_s = 120 f / p$ | Synchronous speed proportional to supply frequency |
| Volumetric flow and pump speed (centrifugal affinity laws) | $Q \propto n$ | Flow proportional to speed |
| Head and pump speed | $H \propto n^2$ | Head proportional to speed squared |
| Power and pump speed | $P \propto n^3$ | Power proportional to speed cubed |
| DP flow measurement | $Q \propto \sqrt{\Delta P}$ | Flow proportional to square root of differential pressure |
| Heat loss | proportional to temperature difference | Basis of thermal models |

The affinity laws are idealized relationships for centrifugal pumps and fans, and real systems deviate because of system curve shape, efficiency changes, and static head.

**Example 8: Affinity law.** A pump at 50 Hz delivers 100 m³/h. At 40 Hz (80 % speed), assuming the affinity laws and a purely frictional system:

$$Q_2 = 100 \times \frac{40}{50} = 80\ \frac{\text{m}^3}{\text{h}} \qquad P_2 = P_1 \times \left(\frac{40}{50}\right)^3 = 0.512\,P_1$$

**Output:** Flow drops 20 % while power drops about 49 %, which is why variable-speed control of pumps and fans saves energy. Treat the result as an estimate, since measured performance depends on the pump and system curves.

**Example 9: Square-root relationship.** A differential-pressure transmitter spans 0 to 100 mbar, corresponding to a flow of 0 to 400 m³/h. At a measured $\Delta P$ of 25 mbar:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}} = 400 \times \sqrt{0.25} = 200\ \frac{\text{m}^3}{\text{h}}$$

A quarter of the pressure span corresponds to half of the flow span. Whether the PLC must apply the square root depends on whether the transmitter already linearizes its output, so check the instrument configuration.

### Percentages

A percentage expresses a ratio relative to 100.

$$p\,\% = \frac{p}{100} \qquad \text{part} = \text{base} \times \frac{p}{100}$$

| Question | Formula |
| --- | --- |
| What is $p\,\%$ of $B$? | $\text{part} = B \times p/100$ |
| What percent is $A$ of $B$? | $p = \dfrac{A}{B} \times 100$ |
| What is the base if $A$ is $p\,\%$ of it? | $B = \dfrac{A}{p/100} = \dfrac{100\,A}{p}$ |

**Always identify the base.** "20 % of what?" decides the answer. In process work the base is usually the span, the full scale, the setpoint, or the current reading, and the choice changes the result.

**Example 10:** A tank holds 2400 L at a level of 65 %. How many liters is that, and what is the remaining free volume?

$$V = 2400 \times 0.65 = 1560\ \text{L} \qquad V_{free} = 2400 - 1560 = 840\ \text{L}\ (35\,\%)$$

#### Percent Change

$$\%\text{change} = \frac{\text{new} - \text{old}}{\text{old}} \times 100$$

**Example 11:** Production rose from 480 to 540 units per hour.

$$\frac{540 - 480}{480} \times 100 = 12.5\,\%\ \text{increase}$$

**Successive percentage changes are not additive.** An increase of 20 % followed by a decrease of 20 % does not return to the start:

$$1.20 \times 0.80 = 0.96 \quad\Rightarrow\quad \text{a net decrease of 4 \%}$$

#### Percent versus Percentage Points

A move from 40 % to 50 % is an increase of 10 percentage points, and a relative increase of 25 %.

| Description | Calculation | Result |
| --- | --- | --- |
| Difference in percentage points | $50 - 40$ | 10 points |
| Relative percent change | $(50 - 40)/40 \times 100$ | 25 % |

Confusing the two is a common mistake in specifications such as "increase valve opening by 10 %", which can mean 10 percentage points (for example 40 % to 50 %) or 10 % relative (40 % to 44 %). State which is meant.

#### Percent of Span for Analog Signals

Instrumentation expresses a signal's position within its range as percent of span.

$$\%\text{span} = \frac{x - x_{min}}{x_{max} - x_{min}} \times 100$$

For a 4–20 mA loop:

$$\%\text{span} = \frac{I - 4}{16} \times 100 \qquad I = 4 + 16 \times \frac{\%\text{span}}{100}$$

| Current | % of span |
| --- | --- |
| 4 mA | 0 % |
| 8 mA | 25 % |
| 12 mA | 50 % |
| 16 mA | 75 % |
| 20 mA | 100 % |

**Example 12:** A level transmitter spans 0 to 5 m on 4–20 mA. The loop current is 14.4 mA.

$$\%\text{span} = \frac{14.4 - 4}{16} \times 100 = 65\,\% \qquad h = 0 + 0.65 \times 5 = 3.25\ \text{m}$$

#### Percent Output and Normalized Values

Many controllers and PID blocks work with 0 to 100 % (or 0.0 to 1.0) values, so signals are normalized and then scaled to the final range.

$$x_{norm} = \frac{x - x_{min}}{x_{max} - x_{min}} \qquad x = x_{min} + x_{norm}\,(x_{max} - x_{min})$$

```iecst
FUNCTION F_Normalize : REAL
VAR_INPUT
    X, XMin, XMax : REAL;
END_VAR
VAR
    span : REAL;
END_VAR

span := XMax - XMin;
IF span = 0.0 THEN
    F_Normalize := 0.0;       // invalid span; the caller should also flag a fault
ELSE
    F_Normalize := (X - XMin) / span;
END_IF;
END_FUNCTION

FUNCTION F_Denormalize : REAL
VAR_INPUT
    Norm, XMin, XMax : REAL;
END_VAR

F_Denormalize := XMin + Norm * (XMax - XMin);
END_FUNCTION
```

**Example 13:** Convert a PID output of 62.5 % into a 4–20 mA analog output command, and into raw counts for a module using 0 to 27648.

$$I = 4 + 16 \times 0.625 = 14\ \text{mA} \qquad \text{counts} = 27648 \times 0.625 = 17280$$

Raw ranges are module specific and the datasheet gives the actual values.

### Percentages in Accuracy and Tolerance Specifications

Instrument accuracy is quoted against different bases, and the base changes the real error enormously.

| Specification | Error formula | Behavior |
| --- | --- | --- |
| % of full scale (FS) | $e = \dfrac{p}{100} \times FS$ | Constant absolute error across the range |
| % of span | $e = \dfrac{p}{100} \times (x_{max} - x_{min})$ | Constant absolute error across the range |
| % of reading (RDG) | $e = \dfrac{p}{100} \times x_{measured}$ | Error shrinks as the reading shrinks |
| % of setpoint | $e = \dfrac{p}{100} \times SP$ | Used for control accuracy |

**Example 14:** A pressure transmitter (0 to 10 bar) is specified at ±0.5 % of full scale.

$$e = 0.005 \times 10 = \pm 0.05\ \text{bar}$$

At a reading of 1 bar, that is an error of

$$\frac{0.05}{1} \times 100 = 5\,\%\ \text{of the reading}$$

**Output:** A ±0.5 % FS device is relatively imprecise at the low end of its range, so size the instrument range so that normal operation is in the upper part of the span.

**Example 15: Combining several error sources.** For independent random error sources, a common estimate is the root-sum-square (RSS), whereas worst-case stacking adds them directly.

$$e_{RSS} = \sqrt{e_1^2 + e_2^2 + e_3^2} \qquad e_{worst} = |e_1| + |e_2| + |e_3|$$

For $e_1 = 0.05$, $e_2 = 0.03$, $e_3 = 0.02$ bar:

$$e_{RSS} = \sqrt{0.0025 + 0.0009 + 0.0004} = \sqrt{0.0038} = 0.0616\ \text{bar} \qquad e_{worst} = 0.10\ \text{bar}$$

The choice of method depends on the assumptions about the error sources, and the instrument and application standards specify which to use.

### Percent-Based Calculations in Control

#### Deadband and Hysteresis as a Percent

A deadband of 2 % on a 0 to 200 °C span is:

$$\text{DB} = 0.02 \times 200 = 4\ °C$$

```iecst
VAR
    PV, SP, SpanEU : REAL;
    DeadbandPct    : REAL := 2.0;
    DeadbandEU     : REAL;
    HeatOn         : BOOL;
END_VAR

DeadbandEU := SpanEU * DeadbandPct / 100.0;

IF PV < (SP - DeadbandEU / 2.0) THEN
    HeatOn := TRUE;
ELSIF PV > (SP + DeadbandEU / 2.0) THEN
    HeatOn := FALSE;
END_IF;
```

**Output:** `HeatOn` turns on below $SP - 2\,°C$ and off above $SP + 2\,°C$, and holds its state in between (an unintended hold is intentional here, since this is hysteresis). The `IF/ELSIF` without a final `ELSE` retains the previous value, which creates the memory behavior.

#### Proportional Control and Percent Output

A proportional controller computes output as a percentage of the output range from the error. With a proportional band $PB$ (in %), the gain is:

$$K_p = \frac{100}{PB}$$



$$\text{OUT}\,(\%) = K_p \times e\,(\%\text{ of span}) + \text{bias}$$

Controllers express error either in engineering units or as percent of span, and the gain meaning changes with the choice, so check the block's documentation.

**Example 16:** A temperature loop has a span of 0 to 200 °C, a proportional band of 20 % ($K_p = 5$), and a bias of 50 %. The setpoint is 100 °C and the measured value is 96 °C.

$$e = \frac{100 - 96}{200} \times 100 = 2\,\% \qquad \text{OUT} = 5 \times 2 + 50 = 60\,\%$$

#### Ratio Control

In ratio control, a controlled flow (the follower) is held at a set ratio to a wild flow (the leader).

$$SP_{follower} = R \times PV_{leader}$$

```iecst
VAR
    FlowA_Lpm     : REAL;   // wild (leader) flow
    BlendRatio    : REAL := 0.25;  // follower per leader, dimensionless on L/min basis
    FlowB_SP_Lpm  : REAL;
    FlowB_Max_Lpm : REAL := 100.0;
END_VAR

FlowB_SP_Lpm := FlowA_Lpm * BlendRatio;

// Limit the calculated setpoint to the equipment range
IF FlowB_SP_Lpm > FlowB_Max_Lpm THEN
    FlowB_SP_Lpm := FlowB_Max_Lpm;
ELSIF FlowB_SP_Lpm < 0.0 THEN
    FlowB_SP_Lpm := 0.0;
END_IF;
```

**Output:** The follower setpoint tracks the leader at a 1:4 ratio and is clamped to the follower's range. A ratio can be defined on a mass, volume, or percentage basis, and the basis must match across the leader and follower measurements.

**Example 17: Percentage-based blending.** Three components must be blended as 50 %, 30 %, and 20 % by volume for a 1000 L batch. Check that the percentages sum to 100 before use.

```iecst
VAR
    Pct         : ARRAY[1..3] OF REAL := [50.0, 30.0, 20.0];
    BatchSize_L : REAL := 1000.0;
    Vol_L       : ARRAY[1..3] OF REAL;
    SumPct      : REAL;
    RecipeFault : BOOL;
    i           : INT;
END_VAR

SumPct := 0.0;
FOR i := 1 TO 3 DO
    SumPct := SumPct + Pct[i];
END_FOR;

RecipeFault := ABS(SumPct - 100.0) > 0.01;

IF NOT RecipeFault THEN
    FOR i := 1 TO 3 DO
        Vol_L[i] := BatchSize_L * Pct[i] / 100.0;
    END_FOR;
END_IF;
```

**Output:** Volumes are 500, 300, and 200 L. A recipe whose percentages do not total 100 raises `RecipeFault` and no volumes are calculated. Array initialization syntax varies by IDE.

### Proportional Reasoning with Scaling and Ranges

Linear scaling between two ranges is proportional reasoning applied to a span.

$$\frac{E - E_{min}}{E_{max} - E_{min}} = \frac{R - R_{min}}{R_{max} - R_{min}}$$

Equal fractions of span in both ranges correspond to each other, so the position of the value within each range is the same.

**Example 18:** A valve position of 35 % open on a 0 to 90 degree actuator is:

$$\theta = 0.35 \times 90 = 31.5°$$

Frequency reference for a drive scaled from 0 to 100 %, for a drive limited to 10 to 50 Hz:

$$f = 10 + 0.60 \times (50 - 10) = 34\ \text{Hz}\quad\text{(at 60 \% command)}$$

### Implementation Cautions in PLC Code

| Topic | Guidance |
| --- | --- |
| Integer division | In integer arithmetic, `1 / 4` is 0 and `75 / 100` is 0. Use `REAL` operands with decimal points, such as `75.0 / 100.0` |
| Operation order | Multiply before dividing in integer math to preserve precision, using a wider type (`DINT`) for the intermediate result |
| Overflow | A product of two 16-bit values can exceed 32767, so convert to `DINT` before multiplying |
| Division by zero | Test denominators (spans, base values, process variables) before dividing |
| Rounding | Integer division truncates toward zero, and adding half the divisor first gives rounding to nearest |
| Percent representation | Decide on a convention (0–100 or 0.0–1.0) and apply it throughout, because mixing them gives a factor-of-100 error |
| Floating-point equality | Avoid `=` on computed `REAL` values, and compare with a tolerance |
| Fixed-point values | Fieldbus values with implied decimals (for example 653 meaning 65.3 %) need a documented scale factor |
| Clamping | Limit percent outputs to the valid range (usually 0 to 100) |
| Initial values | Initialize denominators and ratios to safe nonzero values |

**Example 19: Safe percent calculation with a guard against division by zero.**

```iecst
FUNCTION F_PercentOf : REAL
VAR_INPUT
    Part, Base : REAL;
END_VAR

IF ABS(Base) < 0.000001 THEN
    F_PercentOf := 0.0;               // define a safe fallback; the caller should also report a fault
ELSE
    F_PercentOf := Part / Base * 100.0;
END_IF;
END_FUNCTION
```

**Example 20: Integer percentage with rounding.** Compute 37 % of a count of 250 using integers.

```iecst
VAR
    Count   : DINT := 250;
    Pct     : DINT := 37;
    Result  : DINT;
END_VAR

Result := (Count * Pct + 50) / 100;    // adding 50 gives rounding to nearest; Result = 93
```

**Output:** $250 \times 0.37 = 92.5$, and the rounding term yields 93. Integer division behavior for negative numbers varies by platform, so test it if negative values are possible.

**Example 21: Clamp a percent output.**

```iecst
FUNCTION F_ClampPct : REAL
VAR_INPUT
    X : REAL;
END_VAR

IF X < 0.0 THEN
    F_ClampPct := 0.0;
ELSIF X > 100.0 THEN
    F_ClampPct := 100.0;
ELSE
    F_ClampPct := X;
END_IF;
END_FUNCTION
```

Many platforms provide `LIMIT(MN, IN, MX)` as a standard function that does the same job in one call.

### Statistical and Efficiency Percentages

| Measure | Formula | Use |
| --- | --- | --- |
| Efficiency | $\eta = \dfrac{P_{out}}{P_{in}} \times 100\,\%$ | Motors, drives, pumps |
| Yield | $\dfrac{\text{good units}}{\text{total units}} \times 100\,\%$ | Production quality |
| Reject rate | $\dfrac{\text{rejects}}{\text{total}} \times 100\,\%$ | Quality monitoring |
| Availability | $\dfrac{\text{run time}}{\text{planned production time}}$ | Overall equipment effectiveness (OEE) |
| Performance | $\dfrac{\text{actual rate}}{\text{ideal rate}}$ | OEE |
| Quality | $\dfrac{\text{good count}}{\text{total count}}$ | OEE |
| OEE | Availability × Performance × Quality | Plant performance |
| Load factor | $\dfrac{P_{actual}}{P_{rated}} \times 100\,\%$ | Motor loading |

**Example 22: OEE.** Planned time 480 min, run time 400 min, ideal rate 60 parts/min, total parts 21,600, good parts 21,000.

$$A = \frac{400}{480} = 0.8333 \quad P = \frac{21600/400}{60} = \frac{54}{60} = 0.90 \quad Q = \frac{21000}{21600} = 0.9722$$



$$\text{OEE} = 0.8333 \times 0.90 \times 0.9722 = 0.7292 \approx 72.9\,\%$$

**Output:** The product of three fractions gives overall effectiveness. Definitions of OEE categories vary between organizations, so follow the site's convention.

**Example 23: Motor loading.** A 15 kW motor draws 11.4 kW of shaft power.

$$\text{load} = \frac{11.4}{15} \times 100 = 76\,\%$$

### Proportional Reasoning Workflow

```mermaid
flowchart TD
    A["State the problem and identify the quantities"] --> B{"What kind of relationship?"}
    B -->|"Doubling one doubles the other"| C["Direct proportion: y = kx"]
    B -->|"Doubling one halves the other"| D["Inverse proportion: xy = k"]
    B -->|"Part of a whole"| E["Percentage: identify the base"]
    B -->|"Position within a range"| F["Percent of span or normalization"]
    B -->|"Other (square, square root, cube)"| G["Use the physical law: affinity, DP flow"]
    C --> H["Set up equal ratios and solve"]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I["Check units and plausibility"]
    I --> J["Implement with REAL arithmetic, guards, and clamping"]
    J --> K["Verify at zero, midpoint, and full scale"]
```

### Visual Reference: Percent of Span

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 230" width="640" height="230" role="img">
<title>Percent of Span on a 4-20 mA Loop (svg_diagram)</title>
<rect width="640" height="230" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="monospace" font-size="15" font-weight="bold" fill="#111111">Percent of Span on a 4-20 mA Loop (svg_diagram)</text>
<rect x="60" y="70" width="520" height="34" fill="#cfe2ff" stroke="#333333" stroke-width="2" />
<rect x="60" y="70" width="338" height="34" fill="#d4edda" stroke="#333333" stroke-width="2" />
<g stroke="#333333" stroke-width="2">
<line x1="60" y1="104" x2="60" y2="118" />
<line x1="190" y1="104" x2="190" y2="118" />
<line x1="320" y1="104" x2="320" y2="118" />
<line x1="450" y1="104" x2="450" y2="118" />
<line x1="580" y1="104" x2="580" y2="118" />
</g>
<g font-family="monospace" font-size="12" fill="#111111" text-anchor="middle">
<text x="60" y="134">4 mA</text>
<text x="190" y="134">8 mA</text>
<text x="320" y="134">12 mA</text>
<text x="450" y="134">16 mA</text>
<text x="580" y="134">20 mA</text>
<text x="60" y="152">0 %</text>
<text x="190" y="152">25 %</text>
<text x="320" y="152">50 %</text>
<text x="450" y="152">75 %</text>
<text x="580" y="152">100 %</text>
</g>
<line x1="398" y1="60" x2="398" y2="104" stroke="#cc6600" stroke-width="3" />
<text x="398" y="52" text-anchor="middle" font-family="monospace" font-size="12" fill="#cc6600">14.4 mA = 65 %</text>
<g font-family="monospace" font-size="12" fill="#111111">
<text x="60" y="186">%span = (I - 4) / 16 x 100</text>
<text x="60" y="206">Green fill shows 65 % of the 0-5 m span, which is a level of 3.25 m</text>
</g>
</svg>

### Verification and Testing

| Check | Method |
| --- | --- |
| Known points | Test zero, 25 %, 50 %, 75 %, and full scale with simulated inputs and compare with hand calculations |
| Round trip | Convert engineering units to percent and back, and confirm the original value returns within tolerance |
| Boundary cases | Zero span, zero base, negative values, values beyond 0 and 100 % |
| Unit and base review | Confirm that every percentage states its base (span, reading, setpoint, full scale) |
| Sum checks | Confirm recipe or blend percentages total 100 % |
| Overflow checks | Test the largest raw and engineering values through every integer intermediate |
| Rate checks | Compare totalized values over a known time with an independent measurement |

Record the test points and results during commissioning.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Result is exactly 0 or stuck | Integer division truncation (for example `75 / 100`) | Use `REAL` operands with decimal points |
| Result off by a factor of 100 | Mixing 0–100 and 0.0–1.0 percent conventions | Standardize and document the convention |
| Percent value wrong by a growing amount | Wrong base (reading versus full scale versus setpoint) | Identify the base used by the specification |
| "Increase by 10 %" gives an unexpected result | Percentage points versus relative percent | State the intent explicitly |
| Net change after +20 % then -20 % is not zero | Successive percentage changes multiply | Use multiplication of factors |
| Blend ratio is inverted | Order of ratio terms reversed (A:B versus B:A) | State which quantity is first and verify with a small example |
| Scaled value wraps or saturates | `INT` overflow in `value × span` | Use `DINT` for the intermediate product |
| Division-by-zero fault | Zero span, zero flow, or uninitialized denominator | Guard denominators and initialize them |
| Flow reading is wrong at low flow | Square-root relationship not applied, or applied twice | Check the DP transmitter output mode |
| Low-end accuracy is worse than expected | Specification is % of full scale | Convert to % of reading at the operating point |
| Output exceeds 100 % or goes negative | No clamping on a calculated percent | Clamp or use `LIMIT` |
| Totals do not add to 100 % | Rounding of displayed percentages, or an incomplete recipe | Calculate from unrounded values and check the sum |
| Efficiency above 100 % | Input and output measured on different bases, or sensor error | Verify the measurements and the formula |
| Ratio controller hunts or drifts | Leader signal noise acts directly on the follower setpoint | Filter the leader signal and clamp the rate of change |
| Gear ratio calculation is reversed | Input-to-output versus output-to-input definition | Confirm the convention and check that speed falls through a reduction gearbox |

### Best Practices

- State the base of every percentage (span, full scale, reading, setpoint), and the order of every ratio (A to B).
- Use one convention for percent (0–100 or 0.0–1.0) across the program, and document it in tag descriptions.
- Perform calculations in `REAL` (or `LREAL`), with decimal-point constants, and keep integer math only where it is intended and checked for truncation and overflow.
- Guard every division, and flag a fault instead of silently substituting a value where the condition indicates an instrument or configuration problem.
- Clamp calculated percent outputs and ratio-derived setpoints to the equipment's valid range.
- Verify scaling and ratio logic at zero, midpoint, and full scale, and keep the test record.
- Prefer named constants for ratios and spans so a change is made in one place.
- Distinguish percentage points from relative percent in specifications and operator interfaces.
- Choose instrument ranges so that the normal operating point is in the upper part of the span when accuracy is quoted as % of full scale.
- Keep safety-related limits, trip points, and ratios under controlled change management, and do not alter them without following the site's procedure.

**Key Points**

- A ratio compares two quantities, and its order matters, because $a/b$ and $b/a$ are reciprocals.
- A direct proportion is $y = kx$, an inverse proportion is $xy = k$, and many physical laws are squared, cubed, or square-root relationships (affinity laws, DP flow).
- A percentage is a ratio per hundred, and the base value must always be identified.
- Percentage points and relative percent change are different, and successive percentage changes multiply rather than add.
- Percent of span expresses a value's position in its range, so 4–20 mA maps to 0–100 % through $(I - 4)/16$.
- Accuracy stated as % of full scale gives a constant absolute error, which is a large percentage of the reading at the low end of the range.
- Ratio control sets a follower setpoint as $R \times PV_{leader}$, and the result should be clamped to the follower's range.
- Safe implementation requires `REAL` arithmetic, decimal constants, wider intermediate types, division guards, clamping, and a single percent convention.
- Verification at zero, midpoint, and full scale catches most scaling, ratio, and percentage errors.

**Conclusion**

Ratios, percentages, and proportional reasoning translate process requirements into the numbers a PLC uses: blend ratios into flow setpoints, signal positions into percent of span, and gear and pump relationships into speeds and capacities. Reliable results come from naming the base and the order of each ratio, choosing consistent conventions, using appropriate numeric types, guarding against zero and overflow, and testing the calculations at known points.

**Related Topics**

- Unit Systems and Conversions
- Analog Input and Output Scaling
- Linear Equations and Graphs
- Data Types, Ranges, and Overflow
- Floating-Point Arithmetic and Precision
- Ratio Control and Cascade Control
- PID Control Fundamentals
- Instrument Accuracy, Calibration, and Error Analysis
- Overall Equipment Effectiveness and Production Metrics