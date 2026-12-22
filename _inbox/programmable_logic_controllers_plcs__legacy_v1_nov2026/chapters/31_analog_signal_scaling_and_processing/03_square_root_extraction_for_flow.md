## Square Root Extraction for Flow


### Overview

**Square root extraction** is the signal-processing step that converts the output of a **differential pressure (DP) flow transmitter** into a value proportional to **volumetric or mass flow rate**. DP flow elements (orifice plates, venturi tubes, flow nozzles, pitot tubes, averaging pitot tubes, wedge elements) generate a pressure drop that is proportional to the *square* of the flow. A linear scaling of the DP signal therefore gives a value proportional to $\Delta P$, not to flow. Taking the square root recovers a signal proportional to flow.

Many modern DP transmitters can perform square root extraction internally and output a signal that is already linear with flow. Many PLC-based systems instead receive the raw DP signal and perform extraction in the program. Either approach is valid, but the extraction must be performed in **exactly one place** or the flow reading will be wrong.

**Key Points**

- DP flow elements follow a square-law relationship: $Q \propto \sqrt{\Delta P}$.
- Extraction is applied to the **linearly scaled DP value** (or its normalized fraction), not to the raw count in isolation unless the count range starts at zero DP.
- A **low-flow cutoff** is required because the square root has very high gain near zero, which amplifies noise into large apparent flow.
- Never extract twice (once in the transmitter and again in the PLC), and never skip extraction when the transmitter outputs raw DP.
- Compensation for density, temperature, and pressure may be needed for gas and steam, or for accurate mass flow.
- Transmitter configuration, count ranges, and fault encodings differ between products and modules. Confirm them in the manufacturer documentation.

### The Physics Behind the Square Law

For incompressible flow through a restriction, Bernoulli's principle and the continuity equation give the standard relationship for volumetric flow:

$$Q = C_d \, E \, A_o \sqrt{\frac{2\,\Delta P}{\rho}}$$

where:

- $Q$ is the volumetric flow rate
- $C_d$ is the discharge coefficient
- $E = \dfrac{1}{\sqrt{1 - \beta^4}}$ is the velocity-of-approach factor, with $\beta = d/D$ the ratio of throat (bore) diameter to pipe diameter
- $A_o$ is the cross-sectional area of the restriction (throat)
- $\Delta P$ is the differential pressure
- $\rho$ is the fluid density

For a fixed element and fluid, all factors except $\Delta P$ are constant, so this simplifies to:

$$Q = k \sqrt{\Delta P}$$

Expressed relative to the maximum calibrated values, the working relationship used in PLCs is:

$$\frac{Q}{Q_{max}} = \sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

or

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

[Inference] The constant $k$ and the effective $C_d$ can vary with Reynolds number, so the simple form is most accurate within the flow range for which the element was calibrated and sized.

### The Conversion Chain

```mermaid
flowchart LR
    A[Pipe flow Q] --> B[DP element<br/>orifice, venturi, nozzle]
    B --> C[DP transmitter<br/>proportional to Q squared]
    C --> D[4 to 20 mA signal]
    D --> E[Analog input module<br/>raw count]
    E --> F[Validity check]
    F --> G[Linear scaling<br/>count to DP fraction or DP units]
    G --> H[Square root extraction]
    H --> I[Low-flow cutoff]
    I --> J[Flow in engineering units]
    J --> K[Totalizer, control, alarms, HMI]
```

| Stage | Quantity | Relationship to flow |
| --- | --- | --- |
| Process | Flow $Q$ | Reference |
| DP transmitter output | Signal (mA) | Proportional to $Q^2$ |
| Raw count | Integer | Proportional to $Q^2$ |
| Normalized DP fraction | 0.0 to 1.0 | Proportional to $Q^2$ |
| After square root | 0.0 to 1.0 | Proportional to $Q$ |
| Flow value | Engineering units | Linear with $Q$ |

### Signal Relationship: Percent DP Versus Percent Flow

Because flow is the square root of the DP fraction, small DP signals correspond to much larger flow fractions.

| DP (% of span) | Signal (mA, 4 to 20) | Flow (% of max) |
| --- | --- | --- |
| 0 | 4.00 | 0.0 |
| 1 | 4.16 | 10.0 |
| 4 | 4.64 | 20.0 |
| 9 | 5.44 | 30.0 |
| 16 | 6.56 | 40.0 |
| 25 | 8.00 | 50.0 |
| 36 | 9.76 | 60.0 |
| 49 | 11.84 | 70.0 |
| 64 | 14.24 | 80.0 |
| 81 | 16.96 | 90.0 |
| 100 | 20.00 | 100.0 |

The signal current for a given DP fraction $N_{dp}$ is:

$$I = 4 + 16\,N_{dp}\ \text{mA}$$

**Key observation:** a flow of 10 percent of maximum produces only 1 percent of DP span. A transmitter with $\pm 0.1\%$ of span accuracy therefore has an uncertainty of roughly:

$$\frac{\delta Q}{Q} \approx \frac{1}{2}\,\frac{\delta(\Delta P)}{\Delta P}$$

At 10 percent flow, $\Delta P$ is 1 percent of span, so a $0.1\%$ of span DP error is a 10 percent relative DP error and about a 5 percent relative flow error. This is why **turndown** of DP flow measurement is typically limited (commonly cited as about 3:1 to 5:1 for a single transmitter, with higher figures possible with modern high-accuracy transmitters). [Unverified] Achievable turndown depends on the transmitter, element, and required accuracy.

### Sensitivity Near Zero

The derivative of the extracted flow fraction with respect to the DP fraction $x$ is:

$$\frac{d}{dx}\sqrt{x} = \frac{1}{2\sqrt{x}}$$

This derivative grows without bound as $x \to 0$. A small noise component in the DP signal is therefore strongly amplified at low flow. For example, at $x = 0.0001$ (0.01 percent of DP span), $\sqrt{x} = 0.01$ (1 percent of flow). A noise level of only 0.01 percent DP span would produce a flow fluctuation on the order of 1 percent of maximum flow, even when the true flow is zero.

```mermaid
flowchart TD
    A[Noise on DP signal near zero] --> B[Square root has very high gain near zero]
    B --> C[Apparent flow when there is none]
    C --> D[Totalizer accumulates false volume]
    D --> E[Mitigation:<br/>low-flow cutoff, filtering, hysteresis]
```

### Core Computation Steps in the PLC

Given the raw count $R$ from an analog input channel:

1. **Validate** the count (wire break, overrange, module fault).
2. **Scale linearly** to the DP fraction $x$ or to the DP engineering value.
3. **Clamp** the DP fraction at or above zero so that the square root argument is never negative.
4. **Apply low-flow cutoff** (on the DP fraction or on the flow result).
5. **Extract the square root**.
6. **Scale** to flow engineering units.
7. **Compensate** if required (density, temperature, pressure).
8. **Filter** and publish with a quality flag.

#### Step 2: DP Fraction

$$x = \frac{R - R_{min}}{R_{max} - R_{min}}$$

where $R_{min}$ and $R_{max}$ are the counts for 4 mA and 20 mA for the module configuration in use.

#### Step 5 and 6: Flow

$$Q = Q_{min} + \sqrt{x}\,(Q_{max} - Q_{min})$$

For a standard DP transmitter calibrated from zero DP to maximum DP, $Q_{min} = 0$, so:

$$Q = Q_{max}\sqrt{x}$$

If the transmitter is ranged with a non-zero lower DP value (rare for flow), apply the linear scaling to engineering DP first, then extract.

### Worked Examples

#### Example 1: Basic Extraction with Nominal Count Range

**Example**

An orifice plate flow transmitter is ranged 0 to 250 mbar and corresponds to a maximum flow of 120 m³/h. The module reports 0 to 27648 counts for 4 to 20 mA (Siemens-style nominal range).

For a raw count $R = 13824$:

$$x = \frac{13824}{27648} = 0.5$$



$$Q = 120 \times \sqrt{0.5} = 120 \times 0.7071 = 84.85\ \text{m}^3/\text{h}$$

**Output**

| Raw count | Signal (mA) | DP fraction | DP (mbar) | Flow (m³/h) |
| --- | --- | --- | --- | --- |
| 0 | 4.0 | 0.0000 | 0.0 | 0.00 |
| 2765 | 4.4 | 0.1000 | 25.0 | 37.95 |
| 6912 | 8.0 | 0.2500 | 62.5 | 60.00 |
| 13824 | 12.0 | 0.5000 | 125.0 | 84.85 |
| 20736 | 16.0 | 0.7500 | 187.5 | 103.92 |
| 27648 | 20.0 | 1.0000 | 250.0 | 120.00 |

#### Example 2: Common Mistake, Linear Scaling of a DP Signal

**Example**

Using the same instrument at the mid-scale signal of 12 mA, a linear scaling to flow would give:

$$Q_{wrong} = 120 \times 0.5 = 60\ \text{m}^3/\text{h}$$

The correct value is 84.85 m³/h. The error is about 25 m³/h, or roughly 21 percent of full scale. Skipping extraction produces a reading that is correct only at 0 and 100 percent.

#### Example 3: Double Extraction

**Example**

If the transmitter is already configured to output a square-root-extracted signal (linear with flow), and the PLC extracts again, then at 50 percent signal ($x = 0.5$):

$$Q_{wrong} = 120 \times \sqrt{0.5} = 84.85\ \text{m}^3/\text{h}$$

whereas the true flow is $60\ \text{m}^3/\text{h}$ (50 percent of maximum). Always confirm in the transmitter configuration whether the output is "linear" (proportional to DP) or "square root" (proportional to flow).

#### Example 4: Inverting to Estimate Signal From Flow

To size or test the system, the DP fraction needed for a given flow is:

$$x = \left(\frac{Q}{Q_{max}}\right)^2$$

For $Q = 30$ m³/h and $Q_{max} = 120$ m³/h:

$$x = \left(\frac{30}{120}\right)^2 = 0.0625$$

The corresponding signal is $4 + 16 \times 0.0625 = 5.0$ mA, which is a useful value to inject with a loop calibrator during testing.

### Low-Flow Cutoff

A **low-flow cutoff** (also called a *drop-out* or *zero cutoff*) forces the output to zero when the DP is below a threshold. It prevents noise and small offsets from producing false flow and from accumulating in totalizers.

Typical practice is to set the cutoff on the DP fraction or on the flow percentage:

- Cutoff in flow terms: a typical choice is on the order of 1 to 5 percent of maximum flow. [Inference] The suitable value depends on transmitter noise, element sizing, and measurement requirements.
- Equivalent DP fraction: $x_{cut} = \left(\dfrac{Q_{cut}}{Q_{max}}\right)^2$. A cutoff at 2 percent of flow corresponds to $x_{cut} = 0.0004$, or 0.04 percent of DP span.

To avoid chatter around the threshold, use **hysteresis** with separate on and off thresholds.

```mermaid
flowchart TD
    A[DP fraction x] --> B{Cutoff active?}
    B -- Yes --> C{x above x_on?}
    C -- Yes --> D[Deactivate cutoff<br/>compute sqrt]
    C -- No --> E[Output flow = 0]
    B -- No --> F{x below x_off?}
    F -- Yes --> G[Activate cutoff<br/>output flow = 0]
    F -- No --> H[Compute sqrt]
```

Typically $x_{on} > x_{off}$. For example, cutoff engages below $x_{off} = 0.0004$ and releases above $x_{on} = 0.0009$.

Some implementations replace the hard cutoff with a **linear or smoothed region** near zero (a "soft knee") to avoid a discontinuity in the flow signal. This is useful for control loops. [Inference] A common approach is to blend linearly between zero and the square-root curve below a transition point.

### Implementation in IEC 61131-3

#### Basic Function (Structured Text)

**Example**

```iecst
FUNCTION FC_SqrtFlow : REAL
VAR_INPUT
    rawCount : INT;
    rawMin   : REAL;   // Count at 4 mA
    rawMax   : REAL;   // Count at 20 mA
    qMax     : REAL;   // Flow at 100 percent DP
END_VAR
VAR
    span : REAL;
    x    : REAL;
END_VAR

span := rawMax - rawMin;

IF ABS(span) < 1.0E-9 THEN
    FC_SqrtFlow := 0.0;     // Invalid configuration
    RETURN;
END_IF;

x := (INT_TO_REAL(rawCount) - rawMin) / span;

// Prevent negative argument to SQRT
IF x < 0.0 THEN
    x := 0.0;
END_IF;

FC_SqrtFlow := qMax * SQRT(x);
END_FUNCTION
```

#### Full Function Block with Cutoff, Hysteresis, Quality, and Filtering

**Example**

```iecst
FUNCTION_BLOCK FB_FlowSqrt
VAR_INPUT
    rawCount     : INT;
    rawMin       : REAL := 0.0;
    rawMax       : REAL := 27648.0;
    qMax         : REAL := 100.0;       // Flow at 100 percent DP, engineering units
    cutoffOffPct : REAL := 2.0;         // Cutoff engages below this flow percent
    cutoffOnPct  : REAL := 3.0;         // Cutoff releases above this flow percent
    rawFaultLow  : INT  := -1;          // Placeholder: set from module documentation
    rawFaultHigh : INT  := 29000;       // Placeholder: set from module documentation
    filterTime   : TIME := T#1s;        // 0 = no filter
    cycleTime    : TIME := T#10ms;      // Execution interval of this block
END_VAR
VAR_OUTPUT
    flow         : REAL;                // Engineering units
    flowPct      : REAL;                // Percent of qMax
    cutoffActive : BOOL;
    quality      : BOOL;                // TRUE = good
    faultLow     : BOOL;
    faultHigh    : BOOL;
    cfgError     : BOOL;
END_VAR
VAR
    span       : REAL;
    x          : REAL;
    xOff       : REAL;
    xOn        : REAL;
    qFrac      : REAL;
    qRaw       : REAL;
    alpha      : REAL;
    tsSec      : REAL;
    tfSec      : REAL;
    filtered   : REAL;
    lastGood   : REAL;
END_VAR

span     := rawMax - rawMin;
cfgError := (ABS(span) < 1.0E-9) OR (qMax <= 0.0) OR (cutoffOnPct < cutoffOffPct);
faultLow := rawCount < rawFaultLow;
faultHigh:= rawCount > rawFaultHigh;
quality  := NOT (faultLow OR faultHigh OR cfgError);

IF quality THEN
    // Linear scaling to DP fraction, clamped to 0..1.x
    x := (INT_TO_REAL(rawCount) - rawMin) / span;
    IF x < 0.0 THEN x := 0.0; END_IF;
    IF x > 1.0 THEN x := 1.0; END_IF;     // Optional: clamp slight overrange

    // Convert flow-percent thresholds to DP-fraction thresholds
    xOff := (cutoffOffPct / 100.0) * (cutoffOffPct / 100.0);
    xOn  := (cutoffOnPct  / 100.0) * (cutoffOnPct  / 100.0);

    // Hysteresis for cutoff
    IF cutoffActive THEN
        IF x > xOn THEN cutoffActive := FALSE; END_IF;
    ELSE
        IF x < xOff THEN cutoffActive := TRUE; END_IF;
    END_IF;

    // Square root extraction
    IF cutoffActive THEN
        qFrac := 0.0;
    ELSE
        qFrac := SQRT(x);
    END_IF;

    qRaw := qFrac * qMax;

    // First-order low-pass filter (applied to flow)
    tsSec := TIME_TO_REAL(cycleTime) / 1000.0;
    tfSec := TIME_TO_REAL(filterTime) / 1000.0;
    IF tfSec > 0.0 THEN
        alpha    := tsSec / (tfSec + tsSec);
        filtered := filtered + alpha * (qRaw - filtered);
    ELSE
        filtered := qRaw;
    END_IF;

    lastGood := filtered;
    flow     := filtered;
ELSE
    flow := lastGood;    // Hold last good value; pair with an alarm
END_IF;

flowPct := (flow / qMax) * 100.0;
END_FUNCTION_BLOCK
```

Design notes:

- The fault thresholds are placeholders. Set them from the module documentation for the configured range.
- `TIME_TO_REAL` and the unit of the `TIME` conversion are platform-dependent. [Unverified] Some platforms return milliseconds, others require a different conversion method. Verify in the documentation, or pass sample time and filter constant as `REAL` seconds to avoid ambiguity.
- The function block assumes it is called at a fixed interval equal to `cycleTime`. Place it in a cyclic interrupt task for deterministic filtering.
- Holding the last good value hides a failed instrument if not paired with a latched alarm and a timeout.

#### Using Vendor Instructions

Many platforms provide a square root instruction or a scaling instruction that can include extraction. Names and behavior differ.

| Platform | Typical approach (orientation only) |
| --- | --- |
| Siemens TIA Portal | `NORM_X`, `SQRT`, `SCALE_X` combination; classic libraries may provide dedicated blocks |
| Rockwell Studio 5000 | `SQR` or `SQRT` instruction, `SCL`/`SCP` for scaling, or the instruction set of the module |
| CODESYS | `SQRT` function with user-defined scaling |
| Omron | `SQRT` instruction with `SCL` family for scaling |
| Mitsubishi | `SQRT`/`SQR` instructions, series-dependent |

**Example (Siemens-style pseudocode)**

```iecst
norm   := NORM_X(MIN := 0, VALUE := FT101_Raw, MAX := 27648);   // DP fraction 0.0 to 1.0
IF norm < 0.0 THEN norm := 0.0; END_IF;
flowFr := SQRT(norm);                                            // Flow fraction
FT101_m3h := SCALE_X(MIN := 0.0, VALUE := flowFr, MAX := 120.0);
```

[Unverified] Instruction names, argument order, and clamping behavior vary by vendor and software version.

### Where to Perform the Extraction

| Location | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| In the transmitter | Transmitter outputs a signal linear with flow | No PLC code, local indicator shows flow | Cannot change the extraction later without reconfiguring the instrument, cutoff behavior is device-specific, harder to audit |
| In the PLC | Transmitter outputs a signal linear with DP | Transparent, testable, can add compensation and diagnostics | Requires correct code and documented parameters |
| In the HMI/SCADA | Display layer applies square root | Quick to implement | Control logic does not see flow, mismatch risk, not recommended |

Recommended practice is to choose one location and document it on the instrument datasheet, loop sheet, and PLC functional specification. Commissioning checklists should explicitly record the transmitter output mode ("linear" or "square root").

```mermaid
flowchart TD
    A{Transmitter output mode?} -- Linear DP --> B[PLC performs square root extraction]
    A -- Square root --> C[PLC uses linear scaling only]
    B --> D[Document in loop sheet and function specification]
    C --> D
```

### Compensation for Fluid Conditions

The simple relationship $Q = Q_{max}\sqrt{\Delta P/\Delta P_{max}}$ is valid at the **design conditions** (density, temperature, pressure) used when the element was sized. When actual conditions differ, compensation may be needed.

#### Mass Flow

$$\dot{m} = C_d \, E \, A_o \sqrt{2\,\rho\,\Delta P}$$

Mass flow depends on the product $\rho\,\Delta P$ under the root, so density changes directly affect the result.

#### Density Compensation (General Form)

If the transmitter and element were sized for design density $\rho_d$ and actual density is $\rho$:

$$Q_{actual} = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}\cdot\frac{\rho_d}{\rho}}$$

for volumetric flow, and

$$\dot{m}_{actual} = \dot{m}_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}\cdot\frac{\rho}{\rho_d}}$$

for mass flow.

#### Gas Compensation

For an ideal gas, density is approximately:

$$\rho = \frac{P\,M}{Z\,R\,T}$$

where $P$ is absolute pressure, $M$ is molar mass, $Z$ is the compressibility factor, $R$ is the universal gas constant, and $T$ is absolute temperature. A common PLC compensation factor relative to design conditions (neglecting changes in $Z$) is:

$$\frac{\rho}{\rho_d} = \frac{P}{P_d}\cdot\frac{T_d}{T}$$

with all pressures and temperatures in **absolute** units (for example kPa absolute and kelvin). Using gauge pressure or Celsius in this expression is a frequent error.

[Inference] Real gas behavior (compressibility, expansion factor $\varepsilon$ for compressible flow through the element) may require more detailed equations, for example those in ISO 5167 and AGA standards, when high accuracy is required. The simplified correction is adequate only when conditions stay near design values and accuracy requirements are moderate.

**Example**

Design conditions: 600 kPa absolute and 293.15 K. Actual conditions: 540 kPa absolute and 303.15 K. Design maximum mass flow 500 kg/h. Measured DP fraction $x = 0.36$.

$$\frac{\rho}{\rho_d} = \frac{540}{600}\cdot\frac{293.15}{303.15} = 0.9 \times 0.9670 = 0.8703$$



$$\dot{m} = 500\sqrt{0.36 \times 0.8703} = 500\sqrt{0.3133} = 500 \times 0.5597 = 279.9\ \text{kg/h}$$

Without compensation the result would be $500 \times 0.6 = 300$ kg/h, a difference of about 7 percent.

#### Steam and Liquids

- Liquids: density changes with temperature are usually small over narrow ranges, but for hydrocarbons or large temperature swings, compensation can be significant.
- Saturated steam: density can be derived from pressure using steam tables or polynomial approximations.
- Superheated steam: density depends on both pressure and temperature, and typically requires a table or industry equation implementation.

[Unverified] Applicable equations and tolerances depend on the process, the standards in force, and any custody-transfer requirements. Consult the relevant standard and the instrument manufacturer.

### Totalization

A flow totalizer integrates flow over time to produce a volume or mass. For a sample time $T_s$:

$$V_k = V_{k-1} + Q_k \cdot T_s$$

Practical considerations:

- Integrate only valid flow (use the quality flag and the low-flow cutoff).
- Use a high-precision accumulator. A 32-bit `REAL` loses small increments once the total is large (about 7 significant digits), so use `LREAL`, split units (for example separate counters for units and thousands), or a `DINT` pulse-count style accumulator. [Inference] The exact point of precision loss depends on the increment size and magnitude of the total.
- Store totals in retentive memory.
- Use a consistent time base. If the block runs in a cyclic interrupt of fixed period, $T_s$ is constant. If it runs in the main cycle, measure actual elapsed time.

**Example**

```iecst
// Totalizer using LREAL; Q in m3/h, Ts in seconds, total in m3
total_m3 := total_m3 + (flow_m3h / 3600.0) * tsSec;
```

For a flow of 120 m³/h and $T_s = 0.1$ s, each step adds $120/3600 \times 0.1 = 0.003333$ m³.

### Alarms and Control Considerations

- **Alarm limits** should be defined on the extracted flow value, not on the DP signal, to match operator expectations.
- Apply **deadband** to avoid alarm chatter near thresholds.
- **PID flow control** uses the extracted flow as the process variable. Because the DP signal is non-linear with flow, using raw DP as the PV makes the loop gain vary with the operating point (the process gain of $\Delta P$ with respect to valve position changes with flow). Using extracted flow gives a more linear loop. [Inference] Tuning generally still depends on valve characteristics and process dynamics.
- Filtering adds lag, so the filter time constant should be small compared to the loop time constant.

### Resolution and Accuracy Consequences

The scaled resolution in flow terms varies with the operating point. The change in flow fraction per count is:

$$\frac{\Delta Q}{Q_{max}} = \sqrt{x + \Delta x} - \sqrt{x} \approx \frac{\Delta x}{2\sqrt{x}}$$

with $\Delta x = 1 / (R_{max} - R_{min})$.

For $R_{max} - R_{min} = 27648$, $\Delta x \approx 3.617 \times 10^{-5}$:

| Flow (% of max) | $x$ | Resolution per count (% of max flow, approx.) |
| --- | --- | --- |
| 100 | 1.0000 | 0.0018 |
| 50 | 0.2500 | 0.0036 |
| 10 | 0.0100 | 0.0181 |
| 5 | 0.0025 | 0.0362 |
| 1 | 0.0001 | 0.1808 |

Resolution degrades rapidly at low flow. The overall accuracy is dominated by the transmitter and primary element uncertainty rather than by count resolution, but both effects are largest at low flow. [Inference] Where a wide flow range must be measured accurately, consider two DP transmitters with different ranges (a "stacked" or "dual-range" arrangement) and switch between them with hysteresis.

### Commissioning and Verification Procedure

1. Confirm the primary element data sheet: maximum flow, maximum DP, fluid, design conditions.
2. Confirm the transmitter configuration: DP range, units, **output mode (linear or square root)**, damping, and low-flow cutoff if any.
3. Confirm the module channel configuration and the count range.
4. Enter the parameters in the PLC and document them.
5. Inject test signals with a loop calibrator at the DP fractions that correspond to useful flow points (for example 1, 4, 25, 56.25, and 100 percent DP, giving 10, 20, 50, 75, and 100 percent flow).
6. Compare the displayed flow to the expected value.
7. Test cutoff behavior and hysteresis by sweeping the signal slowly through the thresholds in both directions.
8. Test fault conditions: open loop, overrange, and module fault.
9. Verify the totalizer against a known flow or a calculated value.
10. Verify the HMI units, ranges, and alarm limits.

**Example: Verification Record**

Range: 0 to 120 m³/h. Module count range 0 to 27648.

| Flow point (% of max) | Required DP fraction | Applied signal (mA) | Expected flow (m³/h) | Displayed (m³/h) | Result |
| --- | --- | --- | --- | --- | --- |
| 0 | 0.0000 | 4.00 | 0.0 | 0.0 | Pass |
| 10 | 0.0100 | 4.16 | 12.0 | 12.0 | Pass |
| 25 | 0.0625 | 5.00 | 30.0 | 30.0 | Pass |
| 50 | 0.2500 | 8.00 | 60.0 | 60.0 | Pass |
| 75 | 0.5625 | 13.00 | 90.0 | 90.0 | Pass |
| 100 | 1.0000 | 20.00 | 120.0 | 120.0 | Pass |

[Inference] The values are idealized for illustration. Real readings typically show small deviations, especially at low flow.

### Simulation and Automated Testing

In a simulator or on a test CPU, write raw counts directly to the input word and observe results in a watch table. Suggested test cases for a block configured with `qMax = 100`, `rawMin = 0`, `rawMax = 27648`, `cutoffOffPct = 2`, `cutoffOnPct = 3`, and filter disabled:

| Test | rawCount | Expected flow | Expected flags |
| --- | --- | --- | --- |
| Zero | 0 | 0.0 | cutoffActive TRUE |
| Below cutoff | 8 | 0.0 | cutoffActive TRUE |
| Just above release | 30 (with prior cutoff active) | about 3.3 | cutoffActive FALSE |
| 1 percent DP | 276 | about 10.0 | quality good |
| 25 percent DP | 6912 | 50.0 | quality good |
| 100 percent DP | 27648 | 100.0 | quality good |
| Negative noise | -50 (above fault threshold) | 0.0 | quality good, x clamped |
| Wire break | -500 | last good value | faultLow |
| Overrange fault | 30000 | last good value | faultHigh |
| Invalid configuration | rawMax = rawMin | last good value or 0 | cfgError |

Note that "Negative noise" assumes the `rawFaultLow` threshold of -1 is lowered or the module reports small negative counts. Set the fault thresholds consistent with the actual module behavior so that small negative noise near zero is treated as a valid reading, whereas a real wire break (typically well below the live zero) is a fault.

Also test the hysteresis by ramping the raw count up and then down, and confirming the cutoff engages and releases at different points.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Flow reads correct at 0 and 100 percent but too low in between | Square root extraction missing | Add extraction or confirm transmitter output mode |
| Flow reads too high in the middle of the range | Extraction applied twice | Remove one extraction |
| Flow jumps or shows value at zero flow | No low-flow cutoff, noise amplified | Add cutoff with hysteresis and filtering |
| Totalizer drifts at no flow | Noise or offset passes through square root | Apply cutoff, zero-trim the transmitter, integrate only when flow is valid |
| Negative DP causes fault or invalid math | Negative argument to `SQRT` | Clamp DP fraction at zero before extraction |
| Flow wrong by constant percentage | Wrong $Q_{max}$ or DP range in PLC compared to the primary element data | Verify against the sizing data sheet |
| Gas flow wrong when pressure or temperature changes | No compensation, or gauge pressure and Celsius used instead of absolute | Add compensation with absolute units |
| Noisy flow value in control loop | No filter, or filter too short | Add damping, check impulse lines and transmitter damping |
| Flow display disagrees with local transmitter indication | Different output mode or range configured | Align the configuration and document it |
| Readings differ between simulator and plant | Count convention or fault behavior differs | Re-verify with a loop calibrator on the real channel |
| Low-flow readings unstable | Impulse line problems (blockage, trapped gas or liquid), poor installation | Inspect the primary element installation and impulse lines |

### Best Practices Checklist

1. Record the transmitter output mode (linear or square root) in the loop sheet and PLC documentation.
2. Perform extraction in exactly one place.
3. Convert counts to `REAL` and clamp the DP fraction at or above zero before `SQRT`.
4. Implement a low-flow cutoff with hysteresis, and align it with the transmitter's own cutoff if one is enabled.
5. Use the extracted flow value for alarms, control, and totalization.
6. Apply density, pressure, and temperature compensation where the process conditions vary, using absolute units.
7. Validate counts (wire break, overrange, module fault) before extraction and provide a quality flag.
8. Use a cyclic task with a fixed sample time for filtering and totalization.
9. Use a high-precision accumulator for totals and store it retentively.
10. Verify at the DP points that correspond to useful flow points with a loop calibrator and record the results.
11. Re-verify after changing the transmitter, the primary element, or the ranges.

### Conclusion

Square root extraction converts the quadratic DP signal from an orifice, venturi, or similar primary element into a signal proportional to flow. The core operation is simple, $Q = Q_{max}\sqrt{\Delta P/\Delta P_{max}}$, but reliable results depend on supporting details: knowing whether the transmitter already extracts, clamping negative inputs, applying a low-flow cutoff with hysteresis, compensating for changing fluid conditions, handling the resolution loss at low flow, and verifying the whole chain with a calibrator. When these practices are followed, the PLC delivers a flow value suitable for control, alarming, and totalization.

### Related Topics

**Related Topics**

- Differential pressure flow elements (orifice plates, venturi tubes, flow nozzles, pitot tubes)
- ISO 5167 flow calculation fundamentals
- Density, temperature, and pressure compensation for gas and steam flow
- Flow totalization and batching logic
- Low-flow cutoff, hysteresis, and deadband design
- Analog filtering, damping, and noise rejection
- Linear scaling and engineering units
- Scaling raw counts to process values
- Piecewise-linear linearization and look-up tables
- Dual-range (stacked) transmitter strategies and turndown
- PID flow loop tuning and valve characterization
- Wire-break detection and NAMUR NE43 signal handling