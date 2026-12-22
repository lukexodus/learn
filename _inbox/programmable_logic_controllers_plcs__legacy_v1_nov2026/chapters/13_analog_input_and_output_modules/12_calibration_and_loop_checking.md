## Calibration and Loop Checking


### Overview

In a PLC system, **calibration** and **loop checking** are two related verification activities that together ensure an analog signal chain reports and controls the physical process correctly.

- **Calibration** compares a device's reading or output against a more accurate, traceable reference standard and, if necessary, adjusts the device so its error falls within a defined tolerance.
- **Loop checking** (also called *loop testing*, *point-to-point testing*, or *end-to-end testing*) verifies that an entire instrument loop is wired correctly, configured correctly, scaled correctly, and behaves correctly from the field device through the analog I/O module and PLC logic to the HMI/SCADA display and final control element.

Calibration answers "Is this device accurate?" Loop checking answers "Is this entire loop connected and configured correctly, and does it do what the design says?"

An analog loop typically has the following links, and each can contribute error or a fault:

1. Process sensor (pressure cell, RTD, thermocouple, flow element)
2. Transmitter (signal conditioning and 4–20 mA output)
3. Field wiring, junction boxes, barriers or isolators, marshalling terminals
4. Analog input (AI) module: input circuitry, filter, analog-to-digital converter (ADC)
5. PLC scaling logic and alarm logic
6. HMI/SCADA display, historian, and alarms
7. For outputs: PLC scaling, analog output (AO) module digital-to-analog converter (DAC), wiring, positioner/I/P converter, and final control element (valve, VFD)

**Key Points**

- Calibration corrects *accuracy*; loop checking confirms *integrity, configuration, and behavior*.
- Always record **as-found** data (before any adjustment) and **as-left** data (after adjustment).
- Calibrate against a standard that is traceable and meaningfully more accurate than the device under test (typically a test uncertainty ratio of 4:1 or better).
- Test at multiple points across the span (commonly 0, 25, 50, 75, 100 %), both rising and falling, to expose linearity and hysteresis errors.
- Use a "divide and conquer" approach: inject or simulate signals at known points in the chain to isolate which link is faulty.
- Loop checks need safety controls (lockout/tagout, permits, interlock management, restoring forces and simulations).

### Signal Chain and Test Points

The test points available along an analog input chain determine how much of the loop each test verifies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="960" height="330" role="img">
<title>Analog Input Signal Chain and Test Points (svg_diagram)</title>
<rect width="960" height="330" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Analog Input Signal Chain and Test Points (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="15" y="60" width="130" height="70" rx="8" fill="#e8f1fb" stroke="#2b5c8a" stroke-width="1.5" />
<text x="80" y="90">Process</text><text x="80" y="108">variable</text>
<rect x="175" y="60" width="130" height="70" rx="8" fill="#e8f1fb" stroke="#2b5c8a" stroke-width="1.5" />
<text x="240" y="90">Sensor and</text><text x="240" y="108">transmitter</text>
<rect x="335" y="60" width="130" height="70" rx="8" fill="#fdf3dc" stroke="#9a6b00" stroke-width="1.5" />
<text x="400" y="90">Field wiring</text><text x="400" y="108">4-20 mA loop</text>
<rect x="495" y="60" width="130" height="70" rx="8" fill="#e6f5e9" stroke="#2f7d3b" stroke-width="1.5" />
<text x="560" y="90">AI module</text><text x="560" y="108">(ADC, filter)</text>
<rect x="655" y="60" width="130" height="70" rx="8" fill="#e6f5e9" stroke="#2f7d3b" stroke-width="1.5" />
<text x="720" y="90">PLC scaling</text><text x="720" y="108">and alarms</text>
<rect x="815" y="60" width="130" height="70" rx="8" fill="#f3e8fb" stroke="#6b2b8a" stroke-width="1.5" />
<text x="880" y="90">HMI / SCADA</text><text x="880" y="108">display</text>
</g>
<g stroke="#333333" stroke-width="1.5" marker-end="url(#arr)">
<line x1="145" y1="95" x2="173" y2="95" />
<line x1="305" y1="95" x2="333" y2="95" />
<line x1="465" y1="95" x2="493" y2="95" />
<line x1="625" y1="95" x2="653" y2="95" />
<line x1="785" y1="95" x2="813" y2="95" />
</g>
<g stroke="#666666" stroke-width="1.2" stroke-dasharray="5,4" fill="none">
<line x1="240" y1="130" x2="135" y2="220" />
<line x1="400" y1="130" x2="365" y2="220" />
<line x1="590" y1="130" x2="595" y2="220" />
<line x1="880" y1="130" x2="825" y2="220" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="30" y="220" width="210" height="80" rx="8" fill="#ffffff" stroke="#444444" stroke-width="1.3" />
<text x="135" y="245" font-weight="bold">TP-A: Apply known process</text><text x="135" y="263">input (pressure standard)</text><text x="135" y="282">Verifies sensor + transmitter</text>
<rect x="260" y="220" width="210" height="80" rx="8" fill="#ffffff" stroke="#444444" stroke-width="1.3" />
<text x="365" y="245" font-weight="bold">TP-B: Inject or measure mA</text><text x="365" y="263">at the field terminals</text><text x="365" y="282">Verifies wiring + module</text>
<rect x="490" y="220" width="210" height="80" rx="8" fill="#ffffff" stroke="#444444" stroke-width="1.3" />
<text x="595" y="245" font-weight="bold">TP-C: Read raw counts and</text><text x="595" y="263">scaled value in the PLC</text><text x="595" y="282">Verifies ADC + scaling</text>
<rect x="720" y="220" width="210" height="80" rx="8" fill="#ffffff" stroke="#444444" stroke-width="1.3" />
<text x="825" y="245" font-weight="bold">TP-D: Confirm value, units,</text><text x="825" y="263">and alarms on HMI/SCADA</text><text x="825" y="282">Verifies end-to-end</text>
</g>
</svg>

### Fundamental Terminology

| Term | Meaning |
| --- | --- |
| **Span** | Difference between the upper and lower range values, e.g., 0–10 bar has a span of 10 bar; 4–20 mA has a span of 16 mA. |
| **LRV / URV** | Lower Range Value and Upper Range Value: the process values assigned to 4 mA and 20 mA. |
| **Accuracy** | How close a reading is to the true value, usually expressed as % of span, % of reading, or engineering units. |
| **Resolution** | Smallest change an ADC or DAC can represent (a number-of-bits property, distinct from accuracy). |
| **Repeatability** | Agreement between repeated measurements under identical conditions. |
| **Hysteresis** | Difference in output at the same input depending on whether the input is rising or falling. |
| **Linearity** | Deviation of the response from an ideal straight line. |
| **Drift** | Slow change in calibration over time or with temperature. |
| **Zero error (offset)** | Error that is constant across the span. |
| **Span error (gain)** | Error that grows proportionally with the input. |
| **As-found / As-left** | Readings before and after any adjustment. |
| **Trim** | Adjusting a device so its reading matches a reference. This differs from *re-ranging*, which only changes the LRV/URV assignment. |
| **Traceability** | Unbroken chain of comparisons from the working standard to a national or international standard. |
| **Tolerance** | Maximum permitted error for the device or loop. |
| **TUR** | Test Uncertainty Ratio between the tolerance of the device under test and the uncertainty of the calibration standard. |

### Analog Signal Types and Scaling Mathematics

#### Common Signal Types

| Signal | Typical Use | Notes |
| --- | --- | --- |
| 4–20 mA | Most process transmitters | "Live zero" at 4 mA allows detection of wire break (about 0 mA). |
| 0–20 mA | Some drives and legacy devices | No live zero; open circuit is indistinguishable from 0 %. |
| 0–10 V / 1–5 V | Short runs, drives, panels | More noise-sensitive and subject to voltage drop over long wiring. |
| RTD (e.g., Pt100) | Temperature | Measured as resistance; 2-, 3-, or 4-wire configurations. |
| Thermocouple | Temperature | Millivolt signals; needs cold junction compensation. |

**NAMUR NE43** defines how devices signal failures on 4–20 mA loops: measurement information is carried between roughly 3.8 and 20.5 mA, while values at or below about 3.6 mA or at or above about 21 mA indicate a device failure. Exact alarm currents are configurable on many transmitters and vary by device. [Inference: loop checks should confirm the configured alarm direction rather than assume it.]

#### Percent of Span from Current

For a 4–20 mA signal:

$$\%\text{span} = \frac{I - 4}{16} \times 100$$

The current expected for a given process value is:

$$I = 4 + 16 \cdot \frac{PV - LRV}{URV - LRV}$$

#### Linear Scaling from Raw Counts to Engineering Units

If the AI module maps the lower signal limit to $Raw_{min}$ and the upper limit to $Raw_{max}$:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \cdot (EU_{max} - EU_{min})$$

The inverse (used for analog outputs) is:

$$Raw = Raw_{min} + \frac{EU - EU_{min}}{EU_{max} - EU_{min}} \cdot (Raw_{max} - Raw_{min})$$

Nominal count ranges are vendor- and module-specific. Some platforms use 0–27648 for 4–20 mA, others use 0–32767, 0–16383, or other values, and many modules also allow ranges beyond 100 % (overrange) and below 0 % (underrange). Always confirm the mapping in the specific module's manual and configuration. Behavior varies by vendor, module family, and firmware.

#### Resolution

For an $n$-bit converter over a span $S$:

$$LSB = \frac{S}{2^{n}}$$

For example, a 12-bit conversion of a 16 mA span gives $\frac{16}{4096} \approx 3.9\ \mu\text{A}$ per count. Resolution is not accuracy: a module with fine resolution can still carry a gain or offset error.

#### Percent-of-Span Error

$$e_{\%\text{span}} = \frac{\text{Measured} - \text{Expected}}{\text{Span}} \times 100$$

#### Combining Uncertainties

Independent error contributions are commonly combined using root-sum-square (RSS):

$$u_{total} = \sqrt{u_1^2 + u_2^2 + \dots + u_n^2}$$

For example, a transmitter at 0.10 % of span, an AI module at 0.10 %, and wiring/other effects at 0.05 % give:

$$u_{total} = \sqrt{0.10^2 + 0.10^2 + 0.05^2} = \sqrt{0.0225} = 0.15\ \%\text{ of span}$$

#### Test Uncertainty Ratio

$$TUR = \frac{\text{Tolerance of device under test}}{\text{Uncertainty of calibration standard}}$$

A TUR of at least 4:1 is a widely used guideline. Where it cannot be met, the measurement uncertainty should be accounted for in pass/fail decisions.

#### Loop Compliance Voltage

A 4–20 mA loop must remain within the loop power supply's capability at the highest current the loop can carry (often the high alarm current, e.g., 22 mA):

$$R_{max} = \frac{V_{supply} - V_{min,tx}}{I_{max}}$$

For a 24 V supply, a transmitter minimum operating voltage of 10.5 V, and $I_{max} = 22\ \text{mA}$:

$$R_{max} = \frac{24 - 10.5}{0.022} \approx 613.6\ \Omega$$

The total series resistance (field wiring, barrier or isolator, module input resistance or burden resistor, any HART resistor) must stay below this value. Exceeding it causes the output to saturate or clip near the top of the range, an error that only shows up at high signal levels.

### Calibration Concepts

#### Calibration Hierarchy and Traceability

Field instruments are calibrated with working standards (loop calibrators, pressure modules). Those are periodically calibrated against reference standards in a metrology lab, which in turn trace to national standards. Each calibration record should identify the standards used, their certificate numbers, and their due dates.

#### What Gets Calibrated

| Element | Typical Approach |
| --- | --- |
| Field transmitter | Apply a known physical input, measure the resulting mA output (and digital reading if HART/fieldbus). Trim as needed. |
| AI module | Inject precise known current/voltage at the module terminals and compare the PLC raw value against expected. |
| AO module | Command known values from the PLC and measure the output current/voltage at the module terminals under load. |
| Final control element | Stroke a valve through its range with known signals and check position feedback. |
| Whole loop (as-installed) | Apply the physical input, or a simulated input at the transmitter, and verify the displayed value. |

Many modern AI/AO modules are factory calibrated and provide limited or no user calibration; some perform self-calibration (auto-calibration) at power-up or periodically; some offer user-adjustable offset and gain per channel. Capabilities vary widely by vendor and module family, so consult the module documentation before planning field adjustments. In many facilities, an out-of-tolerance module is replaced or sent for lab calibration rather than adjusted in the field.

#### Zero, Span, and Linearity Errors

- **Zero (offset) error:** every point is shifted by the same amount. Correct with a zero trim.
- **Span (gain) error:** the error grows from zero at the lower end to a maximum at the upper end. Correct with a span trim after zero is correct.
- **Non-linearity and hysteresis:** typically cannot be corrected by zero/span adjustment. If errors exceed tolerance, the device may need repair or replacement.

#### Trim vs. Re-range

- **Re-ranging** changes which process values correspond to 4 mA and 20 mA (the LRV/URV) without calibrating against a reference. It requires a matching change to the PLC scaling.
- **Trimming** aligns the device's measurement or output with a known reference. Smart (HART) transmitters commonly distinguish a *sensor trim*, which adjusts how the sensor input is interpreted, from an *output (DAC) trim*, which adjusts the 4 and 20 mA current outputs. Terminology and menu structure vary by manufacturer.

A frequent mistake is to re-range a transmitter to "make the numbers match" when the real problem is a trim or scaling error elsewhere.

### Calibration Equipment

| Equipment | Purpose |
| --- | --- |
| Loop calibrator (mA source/measure, with loop power) | Source or simulate 4–20 mA, measure loop current, power a transmitter during bench tests. |
| Precision digital multimeter | Measure mA, V, and resistance. |
| Pressure calibrator, pump, or deadweight tester | Apply known pressure to a pressure transmitter. |
| Temperature dry-block or bath with reference probe | Apply known temperature to RTDs, thermocouples, and temperature transmitters. |
| Decade resistance box / RTD simulator | Simulate RTD resistance. |
| Thermocouple simulator or calibrator | Simulate thermocouple millivolt signals with cold junction compensation. |
| HART communicator or configuration software | Read device variables, trim, re-range, and read diagnostics. |
| Programming software and online access | Monitor raw counts and scaled values, use force tables. |

Equipment must be in calibration, appropriate to the range, and certified for the hazardous area classification of the work location when used in classified areas.

### Calibration Procedure for an Analog Input Loop

#### Step 1: Prepare

- Obtain the loop diagram, instrument datasheet, calibration procedure, and tolerance values.
- Confirm calibration equipment is within its calibration interval.
- Obtain work permits and arrange lockout/tagout and operations notification.
- Determine whether interlocks, trips, or controllers that depend on the signal must be bypassed, and follow the site bypass procedure.

#### Step 2: Pre-Checks

- Inspect for physical damage, moisture ingress, and correct tagging.
- Verify wiring continuity, insulation resistance where appropriate, polarity, and shield termination (grounded at one end per design).
- Verify loop power supply voltage and fuse status.
- Confirm the module channel type matches the device (e.g., current vs. voltage, 4–20 mA vs. 0–20 mA, 2-wire vs. 4-wire configuration).

#### Step 3: As-Found Test

Apply inputs at 0, 25, 50, 75, and 100 % of span in ascending order, then 100, 75, 50, 25, and 0 % in descending order (a five-point up/down test). Record the applied value, the measured output, and the error at every point. Do not adjust anything before recording as-found data. As-found data is the evidence that tells you whether previous measurements were valid.

#### Step 4: Evaluate and Adjust

- Compare each error against the tolerance. If all points pass, no adjustment is required, and as-left data equals as-found data.
- If points fail, determine whether the error pattern is zero, span, or non-linear.
- Apply zero trim first, then span trim, then re-check the points.
- If the device cannot be brought into tolerance, tag it out of service for repair or replacement.

#### Step 5: As-Left Test

Repeat the multipoint test after adjustment and record results. Verify any configuration (damping, units, failure mode) is restored to its approved values.

#### Step 6: Document and Restore

Complete the calibration record, apply the calibration label if the site uses one, and return the loop to service following the permit and restoration procedures.

```mermaid
flowchart TD
    A["Plan and prepare: loop sheet, tolerances, equipment, permits"] --> B["Isolate loop: LOTO, notify operations, manage interlock bypasses"]
    B --> C["Pre-checks: continuity, insulation, polarity, loop power, shield"]
    C --> D["As-found test: 0, 25, 50, 75, 100 percent up and down"]
    D --> E{"All points within tolerance?"}
    E -- "Yes" --> G["Record as-found data; as-left equals as-found"]
    E -- "No" --> F["Adjust: zero trim, span trim, module offset/gain, or fix scaling"]
    F --> H["As-left test: repeat all points"]
    H --> I{"All points within tolerance?"}
    I -- "No" --> F
    I -- "Yes" --> G
    G --> J["Loop check: PLC raw, EU value, HMI, alarms, fault diagnostics, control action"]
    J --> K["Restore: remove forces and simulations, verify normal operation"]
    K --> L["Document and sign off: certificate, loop check sheet, next due date"]
```

### Calibrating an Analog Input Module

To isolate the PLC input channel from the field device, disconnect the field wiring (following the lockout procedure) and connect a calibrator in source mode directly to the channel terminals. If the module requires loop power from the channel (some 2-wire configurations), configure the calibrator or an external supply per the module's wiring diagram.

**Example**

A module channel is configured for 4–20 mA with nominal raw range 0–27648, scaled to 0–10 bar. A tolerance of ±0.25 % of span is specified for the PLC measurement stage.

- Tolerance in current: $0.0025 \times 16\ \text{mA} = 0.04\ \text{mA}$
- Tolerance in counts: $0.0025 \times 27648 = 69.12$ counts
- Tolerance in pressure units: $0.0025 \times 10 = 0.025$ bar

**Output**

Illustrative as-found data (values are examples only, not from a specific device):

| Injected (mA) | Percent of Span | Expected Counts | Measured Counts | Error (counts) | Error (% span) | Pass/Fail |
| --- | --- | --- | --- | --- | --- | --- |
| 4.000 | 0 | 0 | 3 | +3 | +0.011 | Pass |
| 8.000 | 25 | 6912 | 6925 | +13 | +0.047 | Pass |
| 12.000 | 50 | 13824 | 13841 | +17 | +0.061 | Pass |
| 16.000 | 75 | 20736 | 20760 | +24 | +0.087 | Pass |
| 20.000 | 100 | 27648 | 27676 | +28 | +0.101 | Pass |

The errors grow with signal level, which suggests a small gain error. All points are well inside the ±0.25 % tolerance, so no adjustment is required and as-left equals as-found.

**Related checks on the AI channel**

- **Open-circuit/wire-break behavior:** disconnect the signal and confirm the module reports the configured fault state (underrange, wire-break diagnostic, or a defined value).
- **Over-range and under-range:** inject values slightly outside the span (e.g., 3.6 mA and 21 mA) and confirm the module flags them as designed.
- **Filter and update time:** confirm configured input filtering matches the design, since heavy filtering can mask rapid changes during testing.
- **Channel-to-channel isolation and cross-talk:** inject on one channel and verify adjacent channels are unaffected, where the module is non-isolated or shares a common.

### Calibrating an Analog Output Module

For an AO channel, the PLC commands a known value and a precision meter measures the actual output at the terminals.

1. Disconnect the field load (or measure in series with the load connected, per the procedure) and connect a precision milliammeter in series with an appropriate load resistance within the module's specified load range.
2. Force or command the output to 0, 25, 50, 75, and 100 % in turn, using the PLC's output forcing or a dedicated test routine.
3. Record the measured current at every point (ascending and descending) and compute the error against the expected values: 4, 8, 12, 16, and 20 mA.
4. Adjust module offset/gain if the module and platform support it; otherwise replace or return the module if it is out of tolerance.
5. Reconnect the field wiring and verify final-element behavior (see loop checking).

The expected current for a commanded percentage is:

$$I_{out} = 4 + 16 \cdot \frac{\%\text{command}}{100}$$

Commanded 37.5 % gives $I_{out} = 4 + 16 \times 0.375 = 10.0\ \text{mA}$.

### Loop Checking

#### Purpose and Scope

A loop check demonstrates that a complete instrument loop operates as specified in the design documents. Where calibration verifies a device's accuracy, a loop check verifies identity, wiring, configuration, scaling, direction, alarms, and presentation. A loop can pass calibration at every device yet fail a loop check, for example when two transmitters' cables are swapped at a marshalling cabinet, when a tag is mapped to the wrong PLC address, or when a valve is piped to fail open but is documented as fail closed.

Loop checks are performed at several stages:

- **Pre-commissioning / construction completion:** wiring, tags, and cable identification.
- **Commissioning:** full functional check including PLC and HMI.
- **After modification:** checks limited to the changed parts of the loop.
- **Periodic verification:** as part of preventive maintenance or proof testing.

#### Loop Documentation

Typical inputs include:

- **Loop diagram** (loop sheet) showing every terminal, cable, junction box, and device (ISA-5.4 style).
- **Instrument index** and datasheets with ranges, tags, and failure modes.
- **I/O list** mapping each tag to the PLC rack, slot, channel, and tag address.
- **Cause-and-effect** and alarm/trip setpoint lists.
- **P&ID** for process context and valve failure positions.

#### Analog Input Loop Check

1. Confirm the device tag, location, service description, and cable number against the documents.
2. Confirm loop power and polarity at the transmitter, and confirm the loop current is within 4–20 mA at rest.
3. Apply or simulate the input at the field device: use a pressure source, a transmitter test function, or a loop calibrator in simulate mode at the transmitter terminals.
4. Step through 0, 25, 50, 75, and 100 % (at minimum 0, 50, and 100 %) and verify at each step:
   - The measured mA value at the terminals
   - The raw count in the PLC
   - The scaled engineering value and units in the PLC data block or tag
   - The displayed value on the HMI/SCADA with correct tag, units, and decimal places
5. Verify alarms and trips: drive the value through each setpoint and confirm the alarm text, priority, and the cause-and-effect action. Verify deadband and acknowledge behavior.
6. Verify fault handling: open the loop (wire break), short the loop where applicable, and drive over-range and under-range. Confirm the PLC raises the designated fault, marks the value as bad quality, and any dependent control logic behaves safely (e.g., falls back to a safe state or holds the last good value as designed).
7. Verify the signal is archived or trended where required (historian tag, units, scaling).
8. Restore the loop, remove simulation, and record results.

#### Analog Output Loop Check

1. Confirm the final element tag, type, and failure mode (fail-open, fail-closed, fail-in-place).
2. With the process isolated and permits in place, put the output into a manual/test mode.
3. Command 0, 25, 50, 75, and 100 % from the PLC or HMI.
4. At each step verify:
   - The output current at the terminals
   - The actuator position (visual stroke, local indicator) and, where available, the position feedback value displayed in the PLC/HMI
   - The direction of action (direct vs. reverse) and the correct response to increasing command
   - The stroke time is reasonable and free of sticking or hunting
5. Test the failure behavior: remove the signal (open circuit) or de-energize the module as specified and verify the final element moves to its documented safe position.
6. Verify that controller output limits, rate limits, and manual/auto transfer behave per design.
7. Return the output to its normal controlled state.

#### Temperature Loops (RTD and Thermocouple)

- **RTD:** disconnect the sensor and connect a decade box or RTD simulator at the field junction (or transmitter input) to simulate known resistances. A Pt100 element is nominally 100 Ω at 0 °C and about 138.5 Ω at 100 °C. Verify the module sensor type and wire configuration (2-, 3-, or 4-wire).
- **Thermocouple:** use a thermocouple calibrator set to the correct type (K, J, etc.) and connect with the correct thermocouple extension wire or compensating cable. Verify cold junction compensation is configured and functioning.
- In both cases, test burnout/open-circuit behavior and confirm the configured upscale or downscale failure direction.

#### Reverse-Acting vs. Direct-Acting Verification

Control loops depend on correct action direction. Verify that increasing the process variable moves the controller output in the intended direction and that the final element's air-to-open/air-to-close arrangement is consistent with the documented controller action. An incorrect direction causes instability or runaway rather than a small measurement error.

### PLC Programming Support for Calibration and Loop Checking

Well-structured PLC code makes calibration and loop checks faster and safer. Good practices include:

- Keep **raw counts** visible alongside scaled values so that module issues can be separated from scaling issues.
- Scale in one standardized function block, with parameters (raw limits, engineering limits) exposed as configuration rather than buried in code.
- Provide **fault flags** (underrange, overrange, wire break, bad quality).
- Provide a **simulate/test mode** per loop with clear indication, permissions, and automatic timeout.
- Log changes to scaling constants and to test-mode activation.

#### Example: Analog Input Scaling Block (IEC 61131-3 Structured Text)

```iecst
FUNCTION_BLOCK FB_AI_Scale
VAR_INPUT
    RawIn         : INT;
    RawLow        : INT  := 0;        // Raw counts at lower signal limit
    RawHigh       : INT  := 27648;    // Raw counts at upper signal limit
    EuLow         : REAL := 0.0;      // Engineering value at lower limit
    EuHigh        : REAL := 10.0;     // Engineering value at upper limit (assumed > EuLow)
    UnderRawLimit : INT  := -500;     // Below this: underrange / fault
    OverRawLimit  : INT  := 28500;    // Above this: overrange / fault
    ClampOutput   : BOOL := TRUE;     // Clamp EU output to EuLow..EuHigh
END_VAR
VAR_OUTPUT
    EuOut      : REAL;
    Underrange : BOOL;
    Overrange  : BOOL;
    Fault      : BOOL;
END_VAR
VAR
    span  : DINT;
    ratio : REAL;
END_VAR

span := INT_TO_DINT(RawHigh) - INT_TO_DINT(RawLow);

Underrange := RawIn < UnderRawLimit;
Overrange  := RawIn > OverRawLimit;
Fault      := Underrange OR Overrange OR (span = 0);

IF span <> 0 THEN
    ratio := DINT_TO_REAL(INT_TO_DINT(RawIn) - INT_TO_DINT(RawLow))
             / DINT_TO_REAL(span);
    EuOut := EuLow + ratio * (EuHigh - EuLow);

    IF ClampOutput THEN
        IF EuOut < EuLow THEN
            EuOut := EuLow;
        END_IF;
        IF EuOut > EuHigh THEN
            EuOut := EuHigh;
        END_IF;
    END_IF;
ELSE
    EuOut := EuLow;
END_IF;
END_FUNCTION_BLOCK
```

Clamping hides out-of-range values in the engineering output, so the separate fault flags are what keep wire breaks and overranges visible. The valid raw limits, wire-break values, and diagnostic data differ by module and vendor, so set the limits from the specific module documentation. Data type conversion function names and overflow behavior also vary slightly between platforms.

#### Example: Analog Output Scaling Block

```iecst
FUNCTION_BLOCK FB_AO_Scale
VAR_INPUT
    EuIn    : REAL;
    EuLow   : REAL := 0.0;
    EuHigh  : REAL := 100.0;
    RawLow  : INT  := 0;
    RawHigh : INT  := 27648;
END_VAR
VAR_OUTPUT
    RawOut : INT;
END_VAR
VAR
    ratio : REAL;
    tmp   : REAL;
END_VAR

IF EuHigh <> EuLow THEN
    ratio := (EuIn - EuLow) / (EuHigh - EuLow);
ELSE
    ratio := 0.0;
END_IF;

IF ratio < 0.0 THEN
    ratio := 0.0;
END_IF;
IF ratio > 1.0 THEN
    ratio := 1.0;
END_IF;

tmp := INT_TO_REAL(RawLow) + ratio * (INT_TO_REAL(RawHigh) - INT_TO_REAL(RawLow));
RawOut := REAL_TO_INT(tmp);
END_FUNCTION_BLOCK
```

#### Example: Guided Analog Output Loop Check Sequencer

This block steps an output through 0, 25, 50, 75, and 100 % and waits for the technician to confirm each step. The surrounding program must select `TestPercent` as the output command only while `Active` is TRUE, and only when the equipment is in a permitted maintenance state.

```iecst
FUNCTION_BLOCK FB_AO_LoopCheck
VAR_INPUT
    Start : BOOL;   // Technician starts the test
    Ack   : BOOL;   // Technician confirms the current step is verified
    Abort : BOOL;   // Abort and release output to normal control
END_VAR
VAR_OUTPUT
    Active      : BOOL;
    TestPercent : REAL;
    Step        : INT;
    Done        : BOOL;
END_VAR
VAR
    startEdge : R_TRIG;
    ackEdge   : R_TRIG;
END_VAR

startEdge(CLK := Start);
ackEdge(CLK := Ack);

IF Abort THEN
    Step   := 0;
    Active := FALSE;
    Done   := FALSE;
ELSE
    CASE Step OF
        0:  // Idle
            IF startEdge.Q THEN
                Step   := 1;
                Active := TRUE;
                Done   := FALSE;
            END_IF;
        1:
            TestPercent := 0.0;
            IF ackEdge.Q THEN Step := 2; END_IF;
        2:
            TestPercent := 25.0;
            IF ackEdge.Q THEN Step := 3; END_IF;
        3:
            TestPercent := 50.0;
            IF ackEdge.Q THEN Step := 4; END_IF;
        4:
            TestPercent := 75.0;
            IF ackEdge.Q THEN Step := 5; END_IF;
        5:
            TestPercent := 100.0;
            IF ackEdge.Q THEN
                Done   := TRUE;
                Active := FALSE;
                Step   := 0;
            END_IF;
    END_CASE;
END_IF;
END_FUNCTION_BLOCK
```

Additional safeguards worth adding in production code include a timeout that aborts the test if no technician action occurs, interlock inputs that block the test when the process is running, an event log entry for each test, and a visible HMI banner while the test is active.

### Troubleshooting with Divide and Conquer

The aim is to find which link in the chain is wrong using the fewest tests.

| Symptom | Likely Cause | How to Isolate |
| --- | --- | --- |
| PLC value consistently offset by a constant at all points | Transmitter zero error, module offset, or scaling offset | Inject a known mA at the module terminals; compare transmitter output against the applied pressure. |
| Error grows with signal level (gain error) | Transmitter span trim, module gain, or wrong span in scaling | Check mA against reference at 0 % and 100 %; check scaling constants. |
| Value saturates near the top of the range | Loop resistance too high, supply voltage sagging, or transmitter overrange | Measure supply voltage under load; compute the maximum loop resistance. |
| PLC reads about 0 %, loop current about 0 mA | Open circuit, blown fuse, dead supply, wrong polarity | Measure loop voltage and continuity at each junction. |
| PLC shows underrange or fault only | Wire break, device in alarm (below 3.6 mA), or module channel type mismatch | Measure loop current; read HART diagnostics; check module configuration. |
| Readings noisy or unstable | Shielding/grounding fault, induced noise from drives, ground loop, heavy filtering absent | Check shield termination at one end only; check cable segregation from power cables; compare with a battery-powered calibrator. |
| HART PV matches the applied input, but the mA is wrong | Output (DAC) trim needed | Compare digital reading and measured mA. |
| mA output is correct, but the PLC reading is wrong | AI module calibration, channel configuration, or scaling error | Inject mA at the terminals and read raw counts. |
| Value correct in PLC but wrong on HMI | HMI scaling, units, wrong tag mapping | Compare PLC scaled value to HMI display; check tag address and units. |
| Wrong loop responds when testing a different tag | Cross-wired cables or marshalling error | Verify cable tags and terminal numbers at each junction. |
| Valve moves the opposite way to command | Wrong action (direct vs. reverse), positioner configuration, or air-to-open vs. air-to-close mix-up | Check the datasheet failure mode and positioner setup. |
| Output current correct but valve does not move | Positioner, air supply, I/P converter, or actuator fault | Check supply pressure and the positioner input signal. |
| 0–10 V or voltage-mode reading is wrong over a long run | Voltage drop in the cable, or a load/impedance mismatch | Measure voltage at both ends; consider 4–20 mA signaling. |

Common configuration errors worth checking before blaming hardware:

- Module channel configured as 0–20 mA when the device outputs 4–20 mA (offsets all readings by 25 %)
- Current vs. voltage mode set incorrectly in the hardware configuration or on the module's jumpers/switches
- Sink vs. source wiring mismatch for 2-wire (loop-powered) versus 4-wire (externally powered) devices
- Engineering limits in the PLC differing from the transmitter's configured LRV/URV
- Damping set high in the transmitter, giving slow response during testing
- A force or simulation left active from a previous test

### Safety, Hazardous Areas, and Safety Instrumented Systems

- **Lockout/tagout and permits:** testing loops that connect to operating plant equipment requires authorization. Forcing outputs or simulating inputs can start, stop, or move equipment.
- **Interlock and bypass management:** if a loop feeds a trip or interlock, apply the site's bypass procedure, keep the bypass time-limited, and record its removal.
- **Force tables:** remove all forces and simulations after testing. A forced value left in the PLC is a common cause of incidents. Many platforms display an indicator when forces are active, but behavior varies by vendor.
- **Hazardous areas:** only use calibrators and communicators certified for the area classification, and observe intrinsic safety rules (for example, not connecting non-intrinsically-safe equipment on the hazardous side of a barrier).
- **Safety Instrumented Systems (SIS):** loops that perform safety functions are subject to proof testing at defined intervals under standards such as IEC 61511. Proof tests are designed to reveal dangerous undetected failures and should follow the validated test procedure rather than ad hoc checks. Use only authorized procedures and personnel for these loops.
- **Stored energy:** actuators may move unexpectedly when air or hydraulic pressure is reapplied; verify safe positions of people and equipment before stroking.

### Calibration Intervals and Quality Management

Calibration intervals are generally set from a combination of:

- Manufacturer-specified stability (e.g., drift per year)
- Criticality of the measurement (safety, quality, custody transfer, environmental compliance)
- Historical as-found data (devices that repeatedly pass with margin can have intervals extended; those that repeatedly fail should have intervals shortened)
- Operating environment (temperature extremes, vibration, process fouling)
- Regulatory or contractual requirements

Regulated industries (e.g., pharmaceutical, food, energy) and quality systems such as ISO 9001 and ISO/IEC 17025 typically require documented, traceable calibration, defined out-of-tolerance handling, and impact assessment when as-found data is outside tolerance. Specific requirements depend on the site and jurisdiction.

#### Out-of-Tolerance Handling

If as-found data is out of tolerance, record it, tag the event, and assess whether product quality, safety, or compliance was affected since the last good calibration. Then adjust or replace the device and review the interval.

### Documentation Records

**Calibration record (certificate) typically includes:**

- Device tag, serial number, model, location, and range
- Date, technician, and procedure reference
- Calibration standard identification, certificate numbers, and due dates
- Ambient conditions where they matter
- As-found and as-left tables with applied value, measured value, error, and tolerance
- Pass/fail determination, adjustments made, and next due date
- Reviewer sign-off

**Loop check sheet typically includes:**

- Loop tag and description, with references to the loop diagram revision
- Cable, junction box, terminal, and I/O channel (rack/slot/channel) references
- Test points and results at 0, 25, 50, 75, 100 %
- Alarm and trip setpoint verification with actual activation values
- Fault test results (wire break, over/under-range)
- HMI/SCADA tag and display verification
- Redline markups for any as-built changes
- Technician, witness, and date sign-off; punch-list items and their closure

Keep records in a controlled system with revision history so later audits can reproduce what was tested and with which equipment.

### Vendor and Platform Notes

The generic methods apply across PLC platforms, but practical details differ:

- Raw count ranges and the representation of over/underrange vary by manufacturer and module.
- Wire-break detection on 4–20 mA inputs may be reported through diagnostic bits, an alarm event, or a special raw value, depending on module and configuration.
- Hardware configuration software typically exposes range selection, filter settings, diagnostic enablement, and limit values; changes made here may require a download and a controller restart.
- Some systems support module-level user calibration; others only factory calibration.
- Forcing and simulation features differ. Some platforms override at the I/O image level, others at the tag level, and some also expose an input simulation mode that is separate from forcing.

Always consult the module manual and platform documentation for the specific hardware revision in use.

### Best Practices and Common Pitfalls

**Best practices**

- Record as-found data before touching any adjustment.
- Test up and down the range, not just at the endpoints.
- Test from the point closest to the process that is practical, because that covers the most elements.
- Verify the **scaling and units** at the PLC and the HMI separately.
- Use a calibration standard with a suitable TUR and a current calibration certificate.
- Allow stabilization time at each point, especially for temperature and pressure.
- Check loop resistance and supply voltage during commissioning rather than only on failure.
- Document any change to ranges or scaling in both the instrument data and the PLC code.
- Perform a final restoration check: no forces, no simulations, no bypasses, normal control mode, and correct alarm states.

**Common pitfalls**

- Adjusting before recording as-found data
- Confusing re-ranging with calibration
- Testing only at 0 % and 100 %, missing mid-range non-linearity
- Assuming a 4–20 mA module channel is 4–20 mA without checking the configuration
- Leaving forces or simulation active
- Checking only the PLC raw value and not the HMI-displayed value
- Ignoring failure-mode behavior (wire break, bad quality) until it occurs in operation
- Using an uncertified calibrator in a hazardous area
- Not updating loop drawings or I/O lists after field changes

**Conclusion**

Calibration establishes that each analog device measures or outputs within a defined tolerance traceable to a standard. Loop checking proves the entire chain, from field device through wiring, I/O module, PLC logic, and operator interface, is connected, configured, scaled, and behaving as designed, including under fault conditions. Combining multipoint as-found/as-left calibration with a documented, safety-controlled loop check, and using the divide-and-conquer approach to isolate problems, delivers dependable analog measurement and control and a defensible record of the verification.

**Related Topics**

- 4–20 mA current loop theory, loop power, and compliance voltage
- HART communication, device diagnostics, and smart transmitter trim
- Analog input module configuration: ranges, filtering, and diagnostics
- Analog output module configuration and final control element positioners
- RTD and thermocouple input modules, cold junction compensation, and linearization
- Grounding, shielding, and noise reduction for analog signals
- Measurement uncertainty analysis and calibration interval optimization
- Loop diagrams (ISA-5.4), I/O lists, and as-built documentation
- Factory and Site Acceptance Testing (FAT/SAT) procedures
- Proof testing of safety instrumented functions (IEC 61511)
- PLC force tables, simulation modes, and test-mode design patterns
- Automated calibration management software and calibration records