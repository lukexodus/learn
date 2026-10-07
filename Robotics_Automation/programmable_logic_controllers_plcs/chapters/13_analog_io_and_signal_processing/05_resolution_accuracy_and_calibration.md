## Resolution, Accuracy, and Calibration

<syllabot_broad_topic/>

### Overview

A PLC analog channel reports a number, and that number is only useful if the user knows **how finely it can distinguish changes** (resolution), **how close it is to the true value** (accuracy), and **how that closeness is established and maintained over time** (calibration). These three ideas are related but distinct, and confusing them is one of the most common mistakes in instrumentation and control design.

- **Resolution** is the smallest change in the input that the channel can represent. It is a property of the converter word length and the range.
- **Accuracy** is the closeness of the reported value to the true value. It is limited by offset, gain, nonlinearity, drift, noise, and the sensor and wiring around the module.
- **Calibration** is the documented comparison of an instrument against a more accurate reference, under specified conditions, so that its error is known (and, if necessary, adjusted) and traceable.

**Key Points**

- A high-resolution module is **not** automatically an accurate one. A 16-bit module specified at ±0.1 % of full scale is accurate to only about 10 bits.
- Accuracy statements are meaningful only with their **reference basis** (percent of full scale, of span, or of reading), **conditions** (temperature, warm-up), and **time frame** (initial versus long-term).
- The **whole measurement loop** (sensor, transmitter, wiring, module, program scaling) determines the real-world accuracy, so calibration is often best performed end-to-end.
- Calibration reduces and characterizes **systematic** error; it does not remove random noise or fix a fundamentally unsuitable sensor.

### Terminology

| Term | Meaning | Typical PLC-context example |
| --- | --- | --- |
| Range / span | Difference between the upper and lower limits of measurement | 0–250 psi has a span of 250 psi |
| Full scale (FS) | Upper limit of the specified range | 250 psi, 10 V, 20 mA |
| Resolution | Smallest distinguishable input change (one code step) | 2.44 mV per count on a 12-bit, 0–10 V input |
| Sensitivity | Output change per unit input change | Counts per psi |
| Accuracy | Closeness of a reading to the true value | ±0.1 % of full scale |
| Precision (repeatability) | Closeness of repeated readings to one another under the same conditions | Readings scatter within ±0.02 % |
| Error | Reading minus true value | +0.32 psi |
| Offset (zero) error | Error when the input is at its minimum | +0.1 psi at 0 psi |
| Gain (span) error | Error in the slope of the transfer characteristic | +0.45 % of span at full scale |
| Linearity (INL) | Deviation from the ideal straight-line characteristic | ±2 LSB |
| Hysteresis | Difference between readings taken with the input rising versus falling | 0.06 psi at midscale |
| Drift | Change of an error term with time or temperature | 30 ppm/°C |
| Stability | Ability to maintain performance over time | Change of 0.05 % per year |
| Uncertainty | Quantified doubt about a measurement result | ±0.076 % (k = 2) |
| Traceability | Unbroken chain of comparisons to a recognized standard | Calibrator traced to a national standard |
| As-found / as-left | Instrument condition before / after calibration work | Recorded on each calibration record |

**Accuracy versus precision:** an instrument can be precise (repeatable) but inaccurate (consistently offset), accurate on average but imprecise (large scatter), both, or neither. Calibration can correct the first case; it cannot repair the second.

### Resolution

#### Bits, Codes, and Step Size

An $N$-bit converter produces $2^N$ distinct codes. The size of one code step (one least significant bit, LSB) is:

$$\text{LSB} = \frac{V_{FS}}{2^N}$$

As a fraction of full-scale range:

$$\text{Resolution}_{\%FS} = \frac{100}{2^N}$$

| Bits | Codes | Step on 0–10 V | Step on 0–20 mA | Resolution (% of FS) |
| --- | --- | --- | --- | --- |
| 10 | 1,024 | 9.77 mV | 19.5 µA | 0.0977 % |
| 12 | 4,096 | 2.44 mV | 4.88 µA | 0.0244 % |
| 14 | 16,384 | 0.610 mV | 1.22 µA | 0.00610 % |
| 16 | 65,536 | 0.153 mV | 0.305 µA | 0.00153 % |

For a **bipolar** range such as ±10 V, the span is 20 V, so a 12-bit converter yields a step of $\frac{20}{4096} \approx 4.88\ \text{mV}$.

#### Resolution in Engineering Units

Resolution matters to the process only when expressed in the measured quantity:

$$\Delta EU = \frac{EU_{max} - EU_{min}}{\text{number of usable codes across the span}}$$

**Example: Pressure, 0–250 psi**

| Converter | Usable codes across span | $\Delta EU$ |
| --- | --- | --- |
| 12-bit | 4,096 | 0.061 psi |
| 16-bit | 65,536 | 0.0038 psi |

#### Codes Consumed by Live Zero and Headroom

A 4–20 mA signal spans only 80 % of a 0–20 mA converter's range, so the usable codes for the measurement are fewer than $2^N$:

$$\text{Usable codes} \approx 0.8 \times 2^N \quad (\text{4–20 mA on a 0–20 mA converter})$$

For a 12-bit converter that is about 3,277 codes, giving $\frac{250}{3277} \approx 0.076\ \text{psi}$ per code for a 0–250 psi transmitter. Modules that present a normalized range (for example 0 to 27648 across 4–20 mA) may also reserve headroom beyond the nominal range for over/under-range detection. **The number presented to the program is not necessarily the number of real converter codes.**

#### Presented Counts Versus Real Resolution

Two channels can both present values in a 16-bit word while having very different real resolution:

- A 12-bit converter whose result is left-justified into a 16-bit word changes in steps of 16 counts.
- A module that scales internally may present a numeric range (for example 0–27648) larger than the real number of converter steps.
- Averaging or oversampling in the module may produce fine-looking counts whose true information content is limited by noise.

The data sheet normally states the converter resolution (bits) separately from the data format. Use the converter resolution and effective resolution, not the width of the data word, when judging capability.

#### Effective Resolution and Noise

Real converters are limited by noise and distortion. Two common measures are:

**Effective number of bits (ENOB):**

$$\text{ENOB} = \frac{\text{SINAD}_{dB} - 1.76}{6.02}$$

For example, a SINAD of 74 dB gives $\text{ENOB} = \frac{74 - 1.76}{6.02} \approx 12.0$ bits, even if the converter is nominally 16-bit.

**Noise-free (flicker-free) resolution:** the number of bits that remain stable when the input is constant. A common estimate treats peak-to-peak noise as about 6.6 times the RMS noise $\sigma$:

$$\text{Noise-free bits} \approx N - \log_2(6.6\,\sigma_{LSB})$$

where $\sigma_{LSB}$ is the RMS noise expressed in LSBs.

**Example:** A 16-bit converter with RMS noise of 1.5 LSB has peak-to-peak noise of about 9.9 LSB, so noise-free resolution is $16 - \log_2(9.9) \approx 12.7$ bits.

**Key Point:** When noise exceeds one LSB, the low-order bits fluctuate randomly, and quoting the raw word length overstates the useful resolution. Filtering can improve stable resolution at the cost of response speed.

#### Output Resolution (DAC)

An analog output with an $N$-bit DAC moves in steps of $\frac{FS}{2^N}$. Considerations:

- The **actuator's own resolution and deadband** (stiction in a control valve, deadband in a VFD reference) often limits achievable positioning more than the DAC does.
- **Monotonicity** (output never moves the wrong way when the code increases) is important to control-loop behavior; it is a specified property of the DAC.
- Fine control of a slow process may need more resolution than a coarse actuator can use; avoid paying for bits the final element cannot exploit.

#### Why Resolution Matters for Control

- A coarse input makes the process variable move in visible steps, so a PID with derivative action can produce spurious output "kicks" from quantization steps.
- Resolution coarser than the required control band prevents tight regulation (for example holding temperature within ±0.05 °C requires resolution comfortably finer than that).
- Finer resolution than the sensor's accuracy or noise provides little practical benefit.

### Accuracy

#### How Accuracy Is Specified

| Specification style | Meaning | Error at low readings |
| --- | --- | --- |
| % of full scale (FS) | Error band fixed at a percentage of the top of range | Same absolute error everywhere; large in percent of reading at low values |
| % of span | Like FS, but relative to the calibrated span (upper minus lower) | Same absolute error everywhere |
| % of reading | Error band scales with the reading | Small at low readings; grows with the reading |
| Absolute (for example ±0.5 °C) | Fixed value in units | Constant |
| Composite ("% of reading + N counts") | Proportional part plus fixed offset in LSBs | Offset dominates at low readings |

**Example: Comparing two specifications on a 0–100 EU range**

| Reading | Spec A: ±0.1 % FS | Spec B: ±0.5 % of reading |
| --- | --- | --- |
| 10 EU | ±0.10 EU (±1.0 % of reading) | ±0.05 EU |
| 50 EU | ±0.10 EU | ±0.25 EU |
| 100 EU | ±0.10 EU | ±0.50 EU |

The better specification depends on where the process normally operates.

Also confirm:

- The **temperature** at which the figure applies (frequently 25 °C) and whether a separate **full-temperature-range** figure is given.
- Whether the figure includes **linearity, noise, and reference error** or only some of them.
- The **time interval** the figure holds (for example one year after calibration).
- Whether it applies to the **module alone** or to the module plus a sensor type (thermocouple, RTD), and whether cold-junction compensation error is included.

#### Transfer-Function Errors

An ideal channel maps input to code along a straight line. Real channels deviate:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, sans-serif" font-size="12">
<title>Transfer Function Errors (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Transfer Function Errors (svg_diagram)</text>
<line x1="90" y1="300" x2="700" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="300" x2="90" y2="50" stroke="#333" stroke-width="1.5" />
<text x="395" y="335" text-anchor="middle">Input (analog signal)</text>
<text x="30" y="175" text-anchor="middle" transform="rotate(-90 30 175)">Output code</text>
<line x1="90" y1="300" x2="650" y2="60" stroke="#1a5fb4" stroke-width="2" />
<polyline fill="none" stroke="#5e5c64" stroke-width="1.5" points="90,300 146,300 146,276 202,276 202,252 258,252 258,228 314,228 314,204 370,204 370,180 426,180 426,156 482,156 482,132 538,132 538,108 594,108 594,84 650,84 650,60" />
<line x1="90" y1="285" x2="650" y2="85" stroke="#c01c28" stroke-width="2" stroke-dasharray="7,4" />
<line x1="110" y1="300" x2="110" y2="285" stroke="#c01c28" stroke-width="2" />
<text x="118" y="280" fill="#c01c28">Offset error</text>
<line x1="650" y1="60" x2="650" y2="85" stroke="#c01c28" stroke-width="2" />
<text x="600" y="50" fill="#c01c28">Gain error at full scale</text>
<text x="300" y="255" fill="#5e5c64">Quantization steps (1 LSB each)</text>
<line x1="480" y1="325" x2="510" y2="325" stroke="#1a5fb4" stroke-width="2" />
<text x="516" y="329">Ideal</text>
<line x1="570" y1="325" x2="600" y2="325" stroke="#c01c28" stroke-width="2" stroke-dasharray="7,4" />
<text x="606" y="329">Actual (offset + gain error)</text>
</svg>

| Error | Definition | Correctable by two-point adjustment? |
| --- | --- | --- |
| Offset (zero) error | Constant shift of the whole characteristic | Yes |
| Gain (span) error | Slope differs from ideal | Yes |
| Integral nonlinearity (INL) | Maximum deviation of the actual curve from the best straight line | No (needs multi-point or table correction) |
| Differential nonlinearity (DNL) | Deviation of each code width from 1 LSB; beyond ±1 LSB risks **missing codes** | No |
| Quantization error | Inherent ±½ LSB uncertainty of digitizing | No |
| Noise | Random variation of the reading at constant input | Only by filtering or averaging |
| Hysteresis | Rising versus falling difference | No |

#### Temperature Drift and Long-Term Drift

Offset and gain change with temperature; the change is specified as a **temperature coefficient** (for example in ppm/°C of full scale). The additional error over a temperature excursion $\Delta T$ from the calibration temperature is:

$$\varepsilon_T = TC \times \Delta T$$

**Example:** A module is specified at ±0.10 % FS at 25 °C with a drift of 30 ppm/°C. At 55 °C in a warm cabinet, $\Delta T = 30\ °C$:

$$\varepsilon_T = 30 \times 30 = 900\ \text{ppm} = 0.09\ \%\ \text{FS}$$

Worst-case (linear addition of the initial and drift terms): $0.10 + 0.09 = 0.19\ \%\ \text{FS}$.

**Long-term drift** (aging of references and components) is usually specified per year; it is the basis for choosing a recalibration interval. Also consider warm-up time; specifications generally apply only after the module has stabilized at operating temperature.

#### Other Error Sources Around the Module

| Source | Effect |
| --- | --- |
| Transmitter/sensor accuracy | Often the largest term in the budget |
| Shunt resistor tolerance and drift (current inputs) | Gain error on the current-to-voltage conversion |
| Input impedance loading (voltage inputs) | Voltage divider with source and cable resistance |
| Cable resistance and voltage drop | Error in voltage signals; compliance limits in current loops |
| Leakage and insulation resistance | Errors with high-impedance sources |
| Common-mode and ground-loop voltages | Offset or noise, limited by CMRR |
| Cold-junction compensation error (thermocouples) | Offset in the temperature reading |
| Lead-wire resistance (2-wire RTD) | Offset; reduced with 3-wire or 4-wire connection |
| Sensor self-heating and excitation error (RTD, bridge) | Offset or gain error |
| Program scaling constants | Systematic error if range constants do not match the instrument |

**Sensor-specific notes:**

- **RTD (Pt100, IEC 60751 tolerance classes):** Class A ±(0.15 + 0.002·|t|) °C and Class B ±(0.30 + 0.005·|t|) °C, where $t$ is temperature in °C. At 100 °C, Class A is about ±0.35 °C and Class B about ±0.80 °C. Lead-wire configuration (2-, 3-, 4-wire) strongly influences the module-side error.
- **Thermocouples:** tolerance is specified by type and grade in the applicable standard (for example, Type K standard-grade tolerance is commonly published as ±2.2 °C or ±0.75 % of reading, whichever is greater). The module's cold-junction compensation and linearization add to the sensor tolerance. Confirm the values in the standard and the module documentation.
- **Load cells / bridges:** accuracy depends on excitation stability, ratiometric measurement, and low-level amplifier offset drift.

#### Combining Errors: Error Budgets

Independent error contributions are usually combined by **root-sum-square (RSS)**, while a conservative **worst-case** analysis adds them arithmetically:

$$E_{RSS} = \sqrt{E_1^2 + E_2^2 + \dots + E_n^2}$$



$$E_{worst} = |E_1| + |E_2| + \dots + |E_n|$$

**Example: Pressure loop, 0–250 psi**

| Contributor | Error (% of span) |
| --- | --- |
| Transmitter | ±0.075 |
| Analog input module (including drift at operating temperature) | ±0.100 |
| Wiring, terminations, and other effects | ±0.050 |
| **RSS total** | $\sqrt{0.075^2 + 0.100^2 + 0.050^2} \approx \pm 0.135$ |
| **Worst-case total** | ±0.225 |

In engineering units: RSS ≈ ±0.34 psi; worst-case ≈ ±0.56 psi.

**Key Points**

- RSS assumes the errors are independent and random-like; systematic errors that share a common cause (for example a temperature swing affecting several parts identically) should be added directly.
- The accuracy needed at the point of use (a custody-transfer flow, a safety limit, a regulatory record) determines which contributor to improve. Improving the largest term is more effective than improving small ones.

#### Resolution Versus Accuracy in Bits

An accuracy of $\varepsilon$ (as a fraction of full scale) corresponds to roughly:

$$N_{accuracy} \approx \log_2\!\left(\frac{1}{\varepsilon}\right)$$

For $\varepsilon = 0.001$ (±0.1 %), $N_{accuracy} \approx 10$ bits. A 16-bit module with that specification presents 16 bits of resolution but delivers about 10 bits of accuracy. The extra bits still help by resolving small **changes** (good for control and trending) even though the **absolute** value carries a larger uncertainty.

### Repeatability, Hysteresis, and Stability

- **Repeatability:** scatter of repeated readings at the same point under identical conditions. High repeatability with poor accuracy is correctable by calibration; poor repeatability is not.
- **Hysteresis:** difference between rising and falling readings at the same true input, typical of mechanical elements such as pressure sensors, valves, and positioners. Detect it by calibrating **up and down** the range.
- **Drift and stability:** slow change of zero and span with time and temperature. Tracking as-found error across calibrations reveals drift rates and supports interval decisions.
- **Deadband / stiction** in final control elements limits achievable control accuracy independent of the analog channel.

### Calibration

#### Definitions and Related Activities

| Activity | Purpose | Modifies the instrument? |
| --- | --- | --- |
| **Calibration** | Determine the relationship between the instrument's indication and a reference, with documented uncertainty | Not necessarily |
| **Adjustment / trim** | Change the instrument (or correction constants) to reduce error | Yes |
| **Verification / check** | Confirm the instrument meets tolerance at selected points | No |
| **Loop check** | Confirm the signal path, scaling, alarms, and displays operate correctly end to end | No |
| **Functional test / proof test** | Confirm operation of a device or safety function | No |

In everyday plant language, "calibration" often includes adjustment. For audit and quality purposes, always record **as-found** data before any adjustment and **as-left** data after it.

#### Traceability

A calibration is meaningful only if the reference used is itself calibrated against a higher-level standard, forming an unbroken chain of comparisons with stated uncertainties.

```mermaid
flowchart TD
    A[National or international measurement standards] --> B[Accredited calibration laboratory reference standards]
    B --> C[Plant reference standards and precision calibrators]
    C --> D[Working calibrators and test equipment]
    D --> E[Field transmitters and PLC analog channels]
```

Practical requirements:

- The calibrator or meter used must have a **valid calibration certificate** and be within its calibration due date.
- The reference should be **significantly more accurate** than the device under test. A commonly used guideline is a **test uncertainty ratio (TUR) of about 4:1** or better (the reference's uncertainty is at most one quarter of the tolerance being verified). Requirements vary by industry and quality system.
- Keep records showing the reference used for each calibration.

#### Calibration Levels for a PLC Analog Channel

| Level | What is calibrated | Typical method |
| --- | --- | --- |
| Sensor / transmitter | The field instrument's input-to-output relationship (for example pressure to 4–20 mA) | Apply known physical input; measure output current |
| Analog input module | Converter, input circuit, and reference | Inject known electrical signal; read raw or scaled value; module calibration routine where provided |
| Analog output module | Output circuit accuracy | Command known value; measure output |
| **End-to-end loop** | Sensor to displayed/logged value | Apply physical input or simulate the sensor signal; compare the PLC/HMI value to expected |
| Program correction | Software gain and offset trim | Stored constants applied after scaling |

**Key Points**

- Module-only calibration does not detect sensor or scaling problems. Loop calibration does.
- Injecting a simulated electrical signal at the transmitter's output terminals tests wiring, module, and scaling, but not the sensor itself. Applying the real process variable (a pressure standard, a temperature bath) tests the entire chain.

### Calibration Procedure

```mermaid
flowchart TD
    A[Plan: identify loop, tolerance, range, references] --> B[Obtain permits, notify operations, bypass or secure interlocks]
    B --> C[Connect calibrator and reference standard]
    C --> D[Record as-found data: rising and falling points]
    D --> E{All points within tolerance?}
    E -- Yes --> F[Record as-left equals as-found]
    E -- No --> G[Adjust zero, then span]
    G --> H[Repeat check across the range]
    H --> I{Within tolerance now?}
    I -- Yes --> J[Record as-left data]
    I -- No --> K{Adjustment range exhausted or nonlinearity?}
    K -- Yes --> L[Repair or replace device, then recalibrate]
    K -- No --> G
    L --> C
    F --> M[Remove test equipment, restore wiring and interlocks]
    J --> M
    M --> N[Verify loop in service, sign off, set next due date]
```

#### Preparation

1. Identify the instrument, its range, its tolerance requirement, and the last calibration data.
2. Confirm the required **references** are in date and suitable (TUR).
3. Follow site safety practice: permits, lockout/tagout where needed, hazardous-area rules, and notification of operations.
4. **Secure or bypass** control actions, alarms, and safety functions that the test could trigger, using the site's management-of-change and bypass procedures. Record and restore them afterward.
5. Allow instruments to **warm up and reach ambient stability**.

#### Test Points

- A minimum check is **zero and span** (0 % and 100 %).
- A typical check uses **five points**: 0, 25, 50, 75, 100 % of span, applied **ascending and then descending** to reveal hysteresis.
- Use more points for nonlinear devices or where the tolerance is tight.
- For 4–20 mA loops the nominal currents are 4, 8, 12, 16, and 20 mA. Percent of span converts to current by:

$$I = 4 + 16\,\frac{\%}{100}\ \text{mA}$$

#### Error Calculation

$$\text{Error}_{\%span} = \frac{\text{Indicated} - \text{Expected}}{EU_{max} - EU_{min}} \times 100$$

Compare the result to the tolerance (for example ±0.25 % of span).

**Example: Five-point up/down check, 0–100 psi transmitter (tolerance ±0.25 % of span)**

| Point (% span) | Applied (mA) | Expected (psi) | As-found up (psi) | As-found down (psi) | Error up (% span) | Error down (% span) | Hysteresis (psi) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 4.00 | 0.0 | 0.10 | 0.14 | +0.10 | +0.14 | 0.04 |
| 25 | 8.00 | 25.0 | 25.21 | 25.27 | +0.21 | +0.27 | 0.06 |
| 50 | 12.00 | 50.0 | 50.32 | 50.38 | +0.32 | +0.38 | 0.06 |
| 75 | 16.00 | 75.0 | 75.44 | 75.47 | +0.44 | +0.47 | 0.03 |
| 100 | 20.00 | 100.0 | 100.55 | n/a | +0.55 | n/a | n/a |

**Analysis:**

- Zero error is about +0.10 % of span; full-scale error is +0.55 %. The difference indicates a **span (gain) error** of about +0.45 %.
- Points at 50, 75, and 100 % exceed the ±0.25 % tolerance, so adjustment is required.
- Adjust **zero** first, then **span**, then re-check across the range because the two adjustments interact on many devices.
- Hysteresis of up to 0.06 % of span is within tolerance and is not correctable by adjustment.

**As-left target:** all points within tolerance, ideally within a fraction (for example one half) of the tolerance to leave margin for drift before the next calibration.

#### Analog Output Calibration

1. Force the output to known values (0, 25, 50, 75, 100 % or raw equivalents) from the program or engineering tool, using a controlled test mode.
2. Measure the actual output current or voltage at the **actuator end** with a calibrated meter (with the real load connected).
3. Compare with expected values and record error.
4. Check the **compliance limit**: at 20 mA the loop resistance must not exceed the module's maximum load.
5. Verify the **fail-state** behavior (hold, safe value) as part of commissioning when relevant.

### Module Calibration and Self-Calibration

Behavior differs widely between vendors and module families; consult the module documentation.

- Many modules are **factory-calibrated only**, with no user adjustment available. If they fall out of tolerance, they are replaced or returned for service.
- Some modules offer **user calibration** through configuration software or a calibration routine, storing offset and gain constants in nonvolatile memory.
- Some sigma-delta and precision modules perform **automatic self-calibration** (at power-up, periodically, or on command) using internal references to remove offset and gain drift. Self-calibration compensates for internal drift but not for errors in the sensor or wiring.
- Allow the **warm-up time** specified by the manufacturer before calibrating or trusting precision readings.
- After module replacement, verify the channel with an injected signal; do not assume a replacement matches the old unit exactly within tight tolerances.

### Software Calibration (Trim) in the Program

A correction stage after scaling can compensate for repeatable offset and gain errors. Given the reading $y_1$ at true value $x_1$ and $y_2$ at true value $x_2$:

$$G = \frac{y_2 - y_1}{x_2 - x_1}, \qquad O = y_1 - G\,x_1$$



$$x_{corrected} = \frac{y - O}{G}$$

**Example:** True 0.0 reads 0.4 and true 100.0 reads 100.2. Then $G = \frac{100.2 - 0.4}{100 - 0} = 0.998$ and $O = 0.4 - 0.998 \times 0 = 0.4$. A reading of 50.3 corrects to $\frac{50.3 - 0.4}{0.998} = 50.0$.

**Structured Text: two-point trim with retained constants and sanity checks**

```iecst
FUNCTION_BLOCK FB_TwoPointTrim
VAR_INPUT
    MeasuredEU  : REAL;          // scaled value before correction (use a stable, filtered value)
    LowTrueEU   : REAL := 0.0;   // reference value applied at the low point
    HighTrueEU  : REAL := 100.0; // reference value applied at the high point
    CaptureLow  : BOOL;          // command: store current reading as the low point
    CaptureHigh : BOOL;          // command: store current reading as the high point
    ApplyCal    : BOOL;          // command: compute gain and offset from captured points
    ClearCal    : BOOL;          // command: restore gain = 1 and offset = 0
END_VAR
VAR_OUTPUT
    CorrectedEU : REAL;
    CalRejected : BOOL;          // computed gain outside the plausible window
END_VAR
VAR RETAIN
    Gain        : REAL := 1.0;
    Offset      : REAL := 0.0;
END_VAR
VAR
    rLow, rHigh, rApply, rClear : R_TRIG;
    LowMeas, HighMeas           : REAL;
    LowDone, HighDone           : BOOL;
    NewGain                     : REAL;
END_VAR

rLow(CLK := CaptureLow);   rHigh(CLK := CaptureHigh);
rApply(CLK := ApplyCal);   rClear(CLK := ClearCal);

IF rLow.Q  THEN LowMeas  := MeasuredEU; LowDone  := TRUE; END_IF;
IF rHigh.Q THEN HighMeas := MeasuredEU; HighDone := TRUE; END_IF;

IF rClear.Q THEN
    Gain := 1.0;  Offset := 0.0;  CalRejected := FALSE;
END_IF;

IF rApply.Q AND LowDone AND HighDone AND (HighTrueEU <> LowTrueEU) THEN
    NewGain := (HighMeas - LowMeas) / (HighTrueEU - LowTrueEU);
    IF (NewGain > 0.90) AND (NewGain < 1.10) THEN     // reject implausible corrections
        Gain := NewGain;
        Offset := LowMeas - Gain * LowTrueEU;
        CalRejected := FALSE;
    ELSE
        CalRejected := TRUE;                          // investigate the instrument instead
    END_IF;
END_IF;

CorrectedEU := (MeasuredEU - Offset) / Gain;
END_FUNCTION_BLOCK
```

Practices for software trim:

- Prefer fixing the **root cause** (transmitter range, scaling constants, wiring) before applying software correction.
- Limit the allowed correction (plausibility window) so a trim cannot hide a failing sensor.
- Store constants in **retentive** memory or a configuration store, protect them with access control, and record who changed them and when.
- Note in the calibration record that a software trim is applied; a later hardware recalibration must clear or reassess the trim to avoid double-correction.
- Trim compensates only repeatable **linear** errors. It does not correct noise, hysteresis, or nonlinearity.

### Drift Monitoring with Redundant Measurements

Where two measurements of the same variable exist, comparing them detects drift or failure between scheduled calibrations.

```iecst
// Two transmitters on the same process variable; execute in a fixed-interval task
Diff := ABS(PV_A - PV_B);
DevTimer(IN := (Diff > DevLimit), PT := T#10s);   // persistence avoids nuisance alarms
DeviationAlarm := DevTimer.Q;

// Optional: track slow divergence for maintenance
DriftEstimate := DriftEstimate + Alpha * ((PV_A - PV_B) - DriftEstimate);
```

Use the drift estimate for **maintenance scheduling**, not for silently correcting either instrument. Safety-related redundancy (voting, diagnostics) must follow the applicable functional-safety design rules.

### Calibration Uncertainty

Every calibration result carries uncertainty from the reference, the procedure, the environment, and the device. Following the common guide-to-uncertainty approach, independent standard uncertainties combine in quadrature:

$$u_c = \sqrt{u_1^2 + u_2^2 + \dots + u_n^2}$$

The **expanded uncertainty** at roughly 95 % coverage (coverage factor $k = 2$) is:

$$U = k\,u_c$$

**Example:** Standard uncertainties of 0.012 % (reference), 0.030 % (repeatability), and 0.020 % (resolution and environment) give:

$$u_c = \sqrt{0.012^2 + 0.030^2 + 0.020^2} \approx 0.038\ \%, \qquad U \approx 0.076\ \%$$

If the tolerance is ±0.25 % of span, the ratio of tolerance to $U$ is about 3.3:1, somewhat below a 4:1 guideline, so the calibration setup or tolerance decision may need review. Where a pass/fail decision depends on uncertainty, apply the site's decision rule (for example guard bands that tighten the acceptance limit by the uncertainty).

### Calibration Intervals

Choose intervals from evidence rather than habit:

- **Manufacturer recommendation** and stated long-term stability.
- **Criticality**: safety, quality, custody transfer, environmental compliance, and product-release measurements warrant shorter intervals and tighter tolerances.
- **Operating conditions**: temperature extremes, vibration, corrosive or dirty service, and process shocks accelerate drift.
- **History**: track as-found error for each instrument at each calibration.

Common interval-adjustment practice (site-specific):

| Observation from as-found history | Typical action |
| --- | --- |
| Consistently well inside tolerance (for example under a quarter of tolerance) across several cycles | Consider lengthening the interval |
| Near the tolerance limit but within it | Keep the interval; monitor |
| Frequently outside tolerance | Shorten the interval; investigate the cause (service conditions, sensor replacement, better model) |
| Out of tolerance with a process or product impact | Trigger a formal impact assessment |

When an instrument is found **out of tolerance**, assess the effect on measurements taken since the previous good calibration (batch quality, alarms, safety limits, reports) according to the quality system.

### Documentation and Compliance

A calibration record normally includes:

- Instrument tag, description, manufacturer, model, serial number, range, and location.
- Date, technician, and procedure or work-order reference.
- **Reference equipment** used with certificate identifiers and due dates.
- **As-found** and **as-left** data at each test point (up and down), tolerance, and pass/fail status.
- Adjustments performed, including any software trim constants.
- Environmental conditions where relevant.
- Uncertainty statement or TUR where required.
- Next due date and sign-off/approval.

Depending on industry, requirements come from quality and regulatory frameworks such as ISO 9001 (control of monitoring and measuring equipment), ISO/IEC 17025 (competence of calibration laboratories), ISO 10012 (measurement management systems), and sector rules such as good manufacturing practice (GMP) regulations in pharmaceuticals and food. Electronic calibration management systems (often integrated with maintenance management software) automate due-date tracking, record retention, and audit trails. Exact obligations vary by jurisdiction and sector; consult the applicable standards and the site's quality system.

### Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Constant error at all points | Offset error, wrong zero, or scaling minimum mismatch | Adjust zero; verify $Raw_{min}$ and $EU_{min}$ constants |
| Error grows proportionally with reading | Gain (span) error or wrong span in scaling | Adjust span; verify transmitter range versus scaling range |
| Error at midrange but correct at ends | Nonlinearity | Multi-point correction, table, or replace the device |
| Different readings rising versus falling | Hysteresis, mechanical friction | Service or replace the sensor; account for it in tolerance |
| Reading changes with cabinet temperature | Module or transmitter temperature drift | Improve cooling; use a module with lower drift; recalibrate at operating temperature |
| Readings step visibly in coarse increments | Resolution coarser than needed, or a presentation format with unused codes | Use a higher-resolution module or channel; confirm real bits versus data format |
| Readings jitter by several LSBs | Noise exceeds resolution | Fix wiring and shielding; enable module filtering; average |
| Channel passes calibration but the process value is wrong | Sensor installation, impulse lines, or process conditions | Perform end-to-end checks with the real process variable |
| Calibration will not hold | Failing sensor, aging component, loose termination | Inspect connections; replace the device |
| Correction constants seem wrong after a module swap | Old trim applied to a new module | Clear trim, recalibrate, and re-record constants |
| Output does not reach 20 mA | Loop resistance above compliance, supply issue | Measure loop voltage and resistance; reduce load |
| Test results inconsistent between technicians | Unstable references, poor connections, warm-up not observed | Standardize the procedure; verify references and settling time |

### Design Best Practices

- Specify **required accuracy and resolution at the process level** (in engineering units) first, then select instruments and modules that meet them with margin.
- Build an **error budget** covering sensor, transmitter, wiring, module, and scaling; improve the largest contributor first.
- Judge modules by **accuracy over the operating temperature range**, not only the 25 °C figure.
- Check **converter bits versus data-word width**, and account for the codes lost to live zero and headroom.
- Avoid over-specifying resolution beyond what the sensor accuracy, noise, and actuator can use.
- Calibrate **loops end to end** where practical, and record **as-found** before any adjustment.
- Use references with adequate **TUR** and valid certificates.
- Prefer **hardware correction and root-cause fixes** over hidden software trims; where trims are used, protect and document them.
- Keep scaling constants, trim constants, and calibration dates in **documented, version-controlled** locations.
- Track as-found history to set **evidence-based intervals**.
- For safety instrumented functions, follow the applicable functional-safety requirements for proof testing and calibration, which may be stricter than general practice.

### Common Pitfalls

- Equating a high bit count with high accuracy.
- Quoting accuracy without the reference basis (FS, span, reading) or the temperature.
- Ignoring the sensor and wiring, which often dominate the error.
- Assuming the module data word width equals the converter resolution.
- Forgetting that 4–20 mA uses only part of the converter range, and that scaling constants must use the 4 mA point.
- Adjusting an instrument before recording as-found data, losing the drift history.
- Calibrating only at zero and span and missing nonlinearity or hysteresis.
- Using a reference with insufficient accuracy or an expired calibration.
- Applying software trim to mask a failing sensor, or leaving an old trim in place after hardware recalibration.
- Calibrating a cold module before warm-up, or at a very different temperature from operating conditions.
- Leaving interlocks or alarms bypassed after calibration work.
- Setting one calibration interval for every instrument regardless of criticality and drift history.

### Conclusion

Resolution describes how finely a PLC analog channel can distinguish values, accuracy describes how close those values are to the truth, and calibration is the disciplined process that establishes and maintains that closeness against traceable references. A sound design starts from the accuracy and resolution the process really needs, builds an error budget across the entire loop, and selects hardware with suitable specifications over the operating temperature range. In service, well-planned calibrations that record as-found and as-left data, use appropriate references, distinguish zero, span, nonlinearity, and hysteresis, and feed a history-based interval strategy keep the measurement trustworthy over the life of the plant.

**Related Topics**

- Analog input module specifications and data-sheet interpretation
- Sensor and transmitter selection and range setting (LRV/URV)
- Measurement uncertainty analysis and guard banding
- Thermocouple and RTD measurement, cold-junction compensation, and lead-wire compensation
- Loop checks and instrument commissioning procedures
- Calibration management systems and audit trails
- Signal filtering and oversampling to improve effective resolution
- Proof testing and calibration of safety instrumented functions
- Environmental effects: temperature, humidity, vibration, and EMC on analog accuracy
- HART-based configuration and calibration of smart transmitters