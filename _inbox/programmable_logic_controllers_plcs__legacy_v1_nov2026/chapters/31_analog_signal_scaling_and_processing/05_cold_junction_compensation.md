## Cold Junction Compensation


### Overview

**Cold junction compensation (CJC)** is the correction applied to a thermocouple measurement to account for the temperature of the **reference (cold) junction**, the point where the thermocouple wires connect to the measuring instrument. A thermocouple does not measure absolute temperature. It produces a voltage that depends on the *difference* between the temperature at the measuring (hot) junction and the temperature at the reference junction. Standard thermocouple tables and polynomials assume the reference junction is held at exactly 0 °C. In real installations the terminals sit at ambient temperature, which varies, so the instrument must measure that temperature and correct for it.

Without CJC, the indicated temperature moves up and down with the temperature of the terminal block or control cabinet, even when the process temperature is constant.

**Key Points**

- A thermocouple output voltage reflects $T_{hot} - T_{ref}$ (through a nonlinear function), not $T_{hot}$ alone.
- Standard reference data (IEC 60584, NIST ITS-90 tables) assume a reference junction at 0 °C.
- CJC measures the actual reference junction temperature, converts it to an equivalent thermocouple voltage, and adds it to the measured voltage **before** converting to temperature.
- Compensation must be performed in the **voltage domain**. Adding the cold junction temperature directly to the converted temperature is only an approximation.
- Most PLC thermocouple input modules and temperature transmitters implement CJC internally. Verify configuration and documentation before adding program-level compensation.
- Compensation must be applied in **exactly one place**. Applying it twice, or not at all, produces errors that vary with ambient temperature.
- Module behavior, reporting format, and fault encodings differ between products. Confirm them in the manufacturer documentation.

### The Thermocouple Principle and the Reference Junction

#### Seebeck Effect

When two dissimilar metals are joined at two points held at different temperatures, a voltage develops. For a thermocouple circuit with hot junction at $T_{hot}$ and reference junction at $T_{ref}$, the output voltage is:

$$E_{meas} = E(T_{hot}) - E(T_{ref})$$

where $E(T)$ is the standard thermocouple voltage function for the given type, defined relative to 0 °C. The function $E(T)$ is nonlinear and different for each thermocouple type (J, K, T, E, N, R, S, B).

#### Why a Reference Junction Exists

Every connection of the thermocouple circuit to copper wiring or instrument terminals forms additional junctions. In a practical measurement, the thermocouple (or its extension wire) terminates at the input terminals of the instrument. The temperature at those terminals defines the reference junction temperature.

```mermaid
flowchart LR
    A[Hot junction<br/>process temperature T_hot] --> B[Thermocouple wire<br/>or extension wire]
    B --> C[Reference junction<br/>terminal block at T_ref]
    C --> D[Copper wiring]
    D --> E[Voltage measurement<br/>E_meas = E of T_hot minus E of T_ref]
```

#### Effect of Ignoring CJC

If the reference junction is at 25 °C and the instrument assumes 0 °C, the measured voltage corresponds to $E(T_{hot}) - E(25\,°C)$. Converting this voltage directly using a table that assumes 0 °C returns a temperature lower than the true hot junction temperature by roughly 25 °C (the exact error depends on the thermocouple type and temperature, because of the nonlinearity).

### The Compensation Principle

The corrected total voltage that corresponds to a 0 °C reference is:

$$E(T_{hot}) = E_{meas} + E(T_{ref})$$

The process temperature is then obtained from the inverse function:

$$T_{hot} = E^{-1}\big(E_{meas} + E(T_{ref})\big)$$

This is known as the **law of intermediate temperatures** applied to thermocouples. Steps:

1. Measure the thermocouple voltage $E_{meas}$.
2. Measure the reference junction temperature $T_{ref}$ with an auxiliary sensor (RTD, thermistor, or integrated circuit sensor).
3. Convert $T_{ref}$ to the equivalent thermocouple voltage $E(T_{ref})$ using the forward polynomial or table for the same thermocouple type.
4. Add: $E_{total} = E_{meas} + E(T_{ref})$.
5. Convert $E_{total}$ to temperature using the inverse polynomial or table.

```mermaid
flowchart TD
    A[Measure thermocouple voltage E_meas] --> D[Add voltages<br/>E_total = E_meas + E_cjc]
    B[Measure reference junction temperature T_ref<br/>with auxiliary sensor] --> C[Convert T_ref to voltage E_cjc<br/>forward function for the same TC type]
    C --> D
    D --> E[Convert E_total to temperature<br/>inverse polynomial or table]
    E --> F[Process temperature in engineering units]
```

### Voltage-Domain Versus Temperature-Domain Compensation

| Approach | Method | Accuracy | Comment |
| --- | --- | --- | --- |
| Voltage-domain (correct) | Convert $T_{ref}$ to $E(T_{ref})$, add to $E_{meas}$, then convert total to temperature | High | Consistent with the law of intermediate temperatures |
| Temperature-domain (approximate) | Convert $E_{meas}$ to a temperature $T_{apparent}$ using the 0 °C table, then add $T_{ref}$ | Reduced | Error arises from nonlinearity of $E(T)$ |

The temperature-domain shortcut is exact only if the thermocouple is perfectly linear. For a hot junction at high temperature and a reference junction near ambient, the error may be small for some types but is not negligible for high-accuracy work. [Inference] The size of the error depends on the thermocouple type, temperature range, and reference temperature, so it should be evaluated for the specific application.

#### Worked Example: Voltage-Domain Compensation

**Example**

A type K thermocouple measures a furnace. The terminal block is at 25.0 °C. The measured voltage is $E_{meas} = 16.397$ mV. The standard type K voltage at 25.0 °C (relative to 0 °C) is approximately 1.000 mV.

$$E_{total} = 16.397 + 1.000 = 17.397\ \text{mV}$$

Converting 17.397 mV with the type K inverse function gives approximately 427 °C. If the instrument had assumed a 0 °C reference, converting 16.397 mV would give approximately 403 °C, which is about 24 °C too low.

[Inference] Voltage values in this example are rounded and illustrative. Use the current standard tables or polynomial coefficients from IEC 60584 or NIST for real calculations.

#### Worked Example: Temperature-Domain Approximation

Using the same data, the approximate method converts $E_{meas}$ to 403 °C (apparent) and adds 25 °C, giving 428 °C. The difference from the voltage-domain result is small here (about 1 °C), but the discrepancy grows when thermocouple sensitivity changes strongly between 0 °C and the reference temperature, or across types with strong nonlinearity at low temperature (for example type B, where output near 0 °C is almost zero). [Inference]

### Thermocouple Sensitivity (Seebeck Coefficient)

The sensitivity is the slope of the voltage function:

$$S(T) = \frac{dE}{dT}$$

Approximate typical sensitivities near room temperature (orientation only):

| Type | Approximate sensitivity near 25 °C (µV/°C) | Typical use |
| --- | --- | --- |
| K | about 40 | General industrial |
| J | about 51 | General industrial, reducing atmospheres |
| T | about 41 | Low temperature, food and cryogenic |
| E | about 61 | High output, low temperature |
| N | about 26 | High temperature, improved stability |
| R, S | about 6 | High temperature, precious metal |
| B | below 1 | Very high temperature |

[Unverified] Values are approximate and vary with temperature. Use the standard for exact values.

The impact of an error $\delta T_{ref}$ in the reference junction temperature on the indicated hot junction temperature is approximately:

$$\delta T_{hot} \approx \frac{S(T_{ref})}{S(T_{hot})}\,\delta T_{ref}$$

For types with low sensitivity at the reference temperature (R, S, B), the CJC error has a small effect on the result, which is why type B can sometimes be used without compensation over limited ranges. [Inference] This depends on the accuracy required and the reference temperature range.

### Methods of Cold Junction Compensation

| Method | Principle | Accuracy | Typical use |
| --- | --- | --- | --- |
| Ice bath / 0 °C reference | Reference junction physically held at 0 °C | Highest | Laboratories, calibration |
| Electronic reference cell (0 °C reference) | Temperature-controlled reference chamber | High | Calibrators, precision instruments |
| Measured reference with auxiliary sensor (software CJC) | Sensor at terminals, calculation in module or PLC | Good to high, depends on sensor placement and thermal design | PLC input modules, transmitters |
| Hardware analog compensation | Compensating voltage from a bridge or IC circuit | Moderate | Legacy and simple instruments |
| Fixed (assumed) reference temperature | Constant value entered in configuration | Low unless the reference is truly stable | Temperature-controlled enclosures, remote reference box |
| External reference (remote CJC box) | Thermocouple wire runs to a separate compensated box | Depends on box | Long runs, distributed junctions |

#### Ice Bath and Electronic 0 °C Reference

Holding the reference junction at 0 °C removes the need for calculation, because the table assumptions are satisfied directly. Used for calibration and laboratory work but impractical for most plant installations.

#### Software (Measured-Reference) CJC

The dominant approach in PLC systems. An auxiliary temperature sensor mounted at or very near the input terminals measures $T_{ref}$. Common sensor choices include a thermistor, a small RTD, or a semiconductor temperature sensor. The module firmware performs the voltage-domain calculation. Accuracy depends on how well the sensor represents the actual terminal temperature.

#### Fixed Reference Temperature

Some modules allow entering a constant reference temperature (for example 0 °C, 20 °C, or 50 °C). This is valid only if the actual reference junction temperature is truly stable at that value, for example in a thermostatted enclosure. [Inference] In an uncontrolled cabinet, a fixed value gives an error that follows ambient changes.

#### External Reference Junction

If thermocouple extension wire is brought to a remote junction box where the connection to copper takes place, the reference junction is in that box, not at the PLC terminals. The compensation must be applied for the temperature of the box. Options include a reference temperature sensor in the box with its value sent to the PLC (for example a Pt100 on a separate input), or a dedicated transmitter in the box.

### Thermal Considerations for Accurate CJC

The accuracy of software CJC depends mainly on whether the auxiliary sensor temperature equals the temperature of the actual junctions.

- **Isothermal terminal block:** terminal blocks and the sensor should be thermally coupled by good conductors (copper or aluminum) so all terminals and the sensor share one temperature.
- **Thermal gradients:** heat from neighboring modules, power supplies, drives, and sunlight can create gradients across a module. A gradient causes the sensor reading to differ from the terminals.
- **Airflow and orientation:** drafts through a cabinet and vertical temperature stratification can create differences between channels.
- **Transient changes:** when the cabinet temperature changes quickly, the sensor and terminals may respond at different rates, producing temporary errors.
- **Shielded or covered terminals:** use manufacturer-supplied covers or compensation terminal blocks so the junctions equilibrate.
- **Avoid disturbances:** do not remove terminal covers or open doors during sensitive measurements, and keep heat sources away.

Where the reference junction is outside the module (as with a remote junction box), the module's built-in CJC sensor does not represent the true reference junction, and a different method must be used.

### Wiring and Extension Cable Considerations

- **Use the correct wire type to the reference junction.** Thermocouple (or matching extension or compensating) cable must be carried all the way to the reference junction. Using copper wire in the middle of the run creates additional thermocouple junctions with their own temperature dependence.
- **Extension grade versus compensating cable:** extension cable uses the same alloys as the thermocouple (or close equivalents) over a limited temperature range, and compensating cable uses different alloys that mimic the thermocouple's output over a limited range, typically used for noble-metal types. Both are only valid over the cable's rated temperature range.
- **Polarity:** reversed polarity at connections causes large, sign-dependent errors that CJC cannot correct.
- **Connectors and terminals:** use connectors made of thermocouple alloy where available. Standard copper connectors introduce unintended junctions.
- **Shielding and grounding:** thermocouple signals are in the millivolt range and sensitive to noise. Follow the module and sensor grounding recommendations to avoid ground loops and common-mode problems.

```mermaid
flowchart LR
    A[Hot junction] -->|Thermocouple cable| B[Remote junction box]
    B -->|Copper wire<br/>reference junction here| C[PLC input terminals]
    B -.->|Ref junction temperature<br/>from Pt100 in box| D[Separate RTD input]
    D --> E[PLC program<br/>CJC calculation]
    C --> E
    E --> F[Compensated temperature]
```

In the case shown, the correct reference junction is the box. If the thermocouple cable runs on to the PLC terminals (without copper in between), the reference junction is at the PLC terminals. The location where thermocouple metal meets copper defines the reference junction.

### Module and Transmitter Internal CJC

Many PLC thermocouple modules and head-mounted or rail-mounted temperature transmitters implement CJC internally and report temperature directly, commonly in fixed-point format such as tenths of a degree.

Configuration items to verify:

- Thermocouple type (J, K, T, E, N, R, S, B, and others as supported).
- **Reference junction source:** internal sensor of the module, external sensor on another channel or from a dedicated terminal, fixed value, or disabled.
- Temperature unit (°C, °F, K) and reporting resolution.
- Burnout or wire-break detection direction and encoding.
- Filtering or averaging settings.
- Whether compensation covers each channel individually or the whole module.

**Example**

A thermocouple module configured for type K with internal CJC reports 4273. With a reporting format of tenths of a degree Celsius, the value corresponds to:

$$T = \frac{4273}{10} = 427.3\ °C$$

The program only performs a unit conversion:

```iecst
TC1_Temp_C := INT_TO_REAL(TC1_Raw) / 10.0;
```

[Unverified] The reporting format (tenths, hundredths, or another scale) depends on the module model and configuration. Confirm in the manufacturer documentation.

**Important:** when internal CJC is enabled, do **not** add further compensation in the program. Doing so applies the correction twice.

### Program-Level CJC Implementation

Program-level compensation is used when the module reports raw millivolts (or a raw voltage count) and a separate temperature input provides $T_{ref}$, or when a validated library is available. It requires standard functions for the forward function $E(T)$ and the inverse function $T(E)$.

#### Calculation Sequence

1. Validate the raw count of the thermocouple channel (wire break, overrange, module fault).
2. Scale the count to millivolts using the module's documented range.
3. Obtain $T_{ref}$ from the reference sensor and validate it (range check, fault check).
4. Compute $E_{cjc} = E(T_{ref})$ using the forward polynomial or table for the same thermocouple type.
5. Compute $E_{total} = E_{meas} + E_{cjc}$.
6. Compute $T_{hot} = E^{-1}(E_{total})$ using the inverse polynomial or table.
7. Clamp or flag out-of-range values, optionally filter, and publish with a quality flag.

#### Structured Text Skeleton

**Example**

The polynomial functions `FC_TcForward` (temperature to millivolts) and `FC_TcInverse` (millivolts to temperature) are placeholders that must implement the standard coefficients for the chosen type, obtained from the current IEC 60584 or NIST documentation.

```iecst
FUNCTION_BLOCK FB_TcWithCjc
VAR_INPUT
    rawCount    : INT;          // Thermocouple channel raw count
    rawMin      : REAL := -27648.0;   // Placeholder: set from module documentation
    rawMax      : REAL :=  27648.0;   // Placeholder: set from module documentation
    mvMin       : REAL := -80.0;      // Placeholder: module range low, mV
    mvMax       : REAL :=  80.0;      // Placeholder: module range high, mV
    tRefC       : REAL;         // Reference junction temperature, deg C
    tRefValid   : BOOL;         // TRUE if reference sensor reading is good
    rawFaultLow : INT := -29000;      // Placeholder: set from module documentation
    rawFaultHigh: INT :=  29000;      // Placeholder: set from module documentation
    tcType      : INT := 1;     // Selects coefficient set, for example 1 = type K
END_VAR
VAR_OUTPUT
    tHotC       : REAL;
    quality     : BOOL;
    faultLow    : BOOL;
    faultHigh   : BOOL;
    cjcFault    : BOOL;
    cfgError    : BOOL;
END_VAR
VAR
    span     : REAL;
    eMeas    : REAL;     // mV
    eCjc     : REAL;     // mV
    eTotal   : REAL;     // mV
    lastGood : REAL;
END_VAR

span     := rawMax - rawMin;
cfgError := ABS(span) < 1.0E-9;
faultLow := rawCount < rawFaultLow;
faultHigh:= rawCount > rawFaultHigh;
cjcFault := NOT tRefValid;
quality  := NOT (faultLow OR faultHigh OR cjcFault OR cfgError);

IF quality THEN
    // Step 2: counts to millivolts (linear scaling)
    eMeas := mvMin + ((INT_TO_REAL(rawCount) - rawMin) / span) * (mvMax - mvMin);

    // Step 4: reference junction temperature to equivalent voltage
    eCjc := FC_TcForward(tRefC, tcType);       // Placeholder function

    // Step 5: voltage-domain compensation
    eTotal := eMeas + eCjc;

    // Step 6: voltage to temperature
    tHotC := FC_TcInverse(eTotal, tcType);     // Placeholder function

    lastGood := tHotC;
ELSE
    tHotC := lastGood;   // Hold last good value; pair with a latched alarm
END_IF;
END_FUNCTION_BLOCK
```

Design notes:

- The fault thresholds, count range, and millivolt range are placeholders. Set them from the module documentation for the configured input range.
- Holding the last good value hides a failed sensor if not paired with a latched alarm and a timeout.
- The reference temperature must be expressed in the same unit as the forward function expects (typically °C).
- Use `REAL` carefully. Thermocouple polynomials can have large dynamic range in their coefficients, so `LREAL` is preferable where supported. [Inference]
- Execute the block at a fixed interval if filtering is added.

#### Approximate Linear CJC (Limited Use)

Over a small range of ambient temperatures, the forward function can be approximated by a straight line through the sensitivity at the reference temperature:

$$E(T_{ref}) \approx S_{ref} \cdot T_{ref}$$

where $S_{ref}$ is the average sensitivity between 0 °C and $T_{ref}$. This can be adequate for rough monitoring but is less accurate than the standard polynomial. [Inference] The suitability depends on the accuracy requirement and the type of thermocouple used.

### Reference Sensor Selection and Accuracy

The reference sensor contributes directly to the total error.

| Reference sensor | Typical characteristics | Considerations |
| --- | --- | --- |
| Thermistor (NTC) | High sensitivity, nonlinear | Needs linearization, good over narrow ranges |
| Pt100 / Pt1000 RTD | Accurate, stable, standard curve | More costly, needs a precise measurement channel |
| Semiconductor (IC) sensor | Linear output, compact | Limited temperature range, self-heating considerations |

The error contribution to the final reading from the reference sensor is approximately the sensor error scaled by the sensitivity ratio (see the sensitivity relation above). In an uncertainty budget it is combined with other independent contributions:

$$u_{total} = \sqrt{u_{TC}^2 + u_{ADC}^2 + u_{lin}^2 + u_{CJC}^2 + u_{gradient}^2 + \dots}$$

where $u_{CJC}$ includes the reference sensor error and its conversion, and $u_{gradient}$ represents the difference between the sensor temperature and the actual terminal temperature. In well-designed modules $u_{gradient}$ is often the dominant CJC contribution. [Unverified] Module specifications typically state a CJC accuracy figure (for example in °C) and any additional conditions. Consult the data sheet.

### Interaction With Other Signal Processing Steps

- **Linearization:** CJC is performed together with thermocouple linearization (the forward and inverse polynomial or table functions). The two cannot be separated if accuracy is required.
- **Filtering:** apply filtering to the thermocouple signal after validation. A slow filter on the reference temperature is acceptable because ambient temperature changes slowly, and it reduces noise from the reference sensor.
- **Scaling:** counts are first converted to a physical voltage using linear scaling, then CJC and linearization turn voltage into temperature.
- **Burnout detection:** a broken thermocouple should be flagged before compensation. CJC does not fix a wire break.

```mermaid
flowchart TD
    A[Raw count] --> B{Valid?<br/>wire break, overrange, module fault}
    B -- No --> X[Fault strategy<br/>quality = bad]
    B -- Yes --> C[Scale to millivolts]
    R[Reference temperature] --> S{Reference valid?}
    S -- No --> X
    S -- Yes --> T[Forward function<br/>T_ref to E_cjc]
    C --> D[Add E_meas and E_cjc]
    T --> D
    D --> E[Inverse function<br/>E_total to temperature]
    E --> F[Clamp, filter]
    F --> G[Publish value and quality]
```

### Special Cases

#### Multiple Thermocouples With One Reference

One reference sensor can serve all channels of a module when all terminals are isothermal. Each channel applies the forward function for its own thermocouple type, so channels with different types are still compensated correctly.

#### Differential and Averaging Arrangements

When thermocouples are connected in series (thermopile) or parallel (averaging), the number of junctions and the reference arrangement must be considered. [Inference] Compensation calculations for these arrangements require the arrangement's voltage relationships, and are best handled using the manufacturer's recommendations.

#### Ungrounded and Grounded Junctions

CJC is independent of whether the hot junction is grounded or ungrounded. However, grounded junctions can introduce ground-loop currents and common-mode noise that affect the measured millivolt signal. This is a measurement integrity issue rather than a compensation issue.

#### Thermocouples With Very Low Output at Ambient (R, S, B)

Because the output voltage of noble-metal types is very small at ambient temperatures, CJC corrections are small in millivolt terms. However, for accurate measurement they are still required. In some applications with a stable reference temperature and a limited accuracy requirement, a fixed reference value may be adequate. [Inference] Whether this is acceptable depends on the required accuracy.

### Commissioning and Verification Procedure

1. Identify the thermocouple type, the cable type, and the physical location of the reference junction (module terminals or remote box).
2. Confirm module or transmitter configuration: thermocouple type, CJC source, temperature units, filtering, and burnout detection.
3. Verify that thermocouple or matching extension cable runs all the way to the reference junction and that polarity is correct.
4. Allow the module and terminals to reach thermal equilibrium after power-up and after installation (many manufacturers recommend a warm-up period). [Unverified] The required warm-up time depends on the module. Consult the data sheet.
5. Check the reference temperature reading against a calibrated thermometer placed near the terminals, if the module exposes it.
6. Apply a known temperature using a thermocouple simulator or calibrator set to the same type, with its own compensation mode configured appropriately (see below), at several points across the range.
7. Compare displayed values with the expected values, and record deviations.
8. Test fault behavior: open circuit (burnout), reversed polarity if relevant, and overrange.
9. Observe stability while the cabinet temperature changes (for example door open briefly, or load changes) to check sensitivity to ambient variations.
10. Verify HMI units, ranges, and alarm limits.
11. Record results on the loop check sheet.

**Calibrator and simulator note:** thermocouple calibrators can often operate with either an internal reference junction compensation (they add the equivalent of ambient) or with a 0 °C reference assumption. If the calibrator's output mode does not match the PLC module's CJC expectation, the result will be wrong. Match the calibrator's mode and connection method to the test (for example connect with the correct thermocouple-alloy leads, and select the compensation mode specified in the calibrator manual). [Unverified] Available modes and recommended procedures vary by calibrator model.

**Example: Verification Record**

| Applied temperature (simulated, type K) | Expected (°C) | Displayed (°C) | Deviation (°C) | Result |
| --- | --- | --- | --- | --- |
| 0 | 0.0 | 0.2 | 0.2 | Pass |
| 100 | 100.0 | 100.1 | 0.1 | Pass |
| 250 | 250.0 | 250.2 | 0.2 | Pass |
| 400 | 400.0 | 400.3 | 0.3 | Pass |
| Open circuit | Fault | Fault flag | n/a | Pass |

[Inference] Values are idealized for illustration. Acceptable deviation is defined by the module specification and the project requirements.

### Simulation and Automated Testing

For program-level CJC, test the calculation in a simulator by writing the measured voltage (or raw count) and the reference temperature directly, and comparing the output with reference values computed offline.

| Test | Inputs | Expected output | Purpose |
| --- | --- | --- | --- |
| Zero reference | $T_{ref} = 0$, known $E_{meas}$ | Same as uncompensated conversion | Confirms $E(0) = 0$ handling |
| Elevated reference | $T_{ref} = 25$, $E_{meas}$ for a known hot junction | Hot junction temperature from offline calculation | Core voltage-domain correctness |
| Reference change at constant hot junction | Vary $T_{ref}$, adjust $E_{meas}$ accordingly | Constant temperature output | Compensation consistency |
| Reference sensor fault | `tRefValid = FALSE` | `cjcFault` TRUE, last good value | Fault handling |
| Wire break | Raw count below fault threshold | `faultLow` TRUE | Validation |
| Overrange | Raw count above fault threshold | `faultHigh` TRUE | Validation |
| Invalid configuration | `rawMax = rawMin` | `cfgError` TRUE | Configuration check |
| Wrong type selected | Type mismatch | Large deviation | Detects configuration errors in test |

Generate reference values with a spreadsheet or script using the same standard coefficients, so the PLC result can be compared point by point. Because simulator and real-module count conventions can differ, repeat a subset of tests with a thermocouple calibrator on the physical channel. [Inference] The degree of difference depends on the simulator and module.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Reading drifts with cabinet temperature | CJC disabled, wrong CJC source, or fixed reference value in an uncontrolled enclosure | Enable and verify the CJC source |
| Reading offset by roughly the ambient temperature | CJC missing or assumed 0 °C when it should be measured | Configure internal or external CJC |
| Reading too high or low by an amount that changes with ambient | CJC applied twice (module and program), or reference located elsewhere than assumed | Compensate in exactly one place, verify reference junction location |
| Differences between channels on the same module | Thermal gradient across terminal block, different cable types or connectors | Improve thermal coupling, remove nearby heat sources, use correct connectors |
| Error appears only when a remote junction box is used | Module CJC sensor does not represent the box temperature | Measure the box temperature separately and use external CJC, or run thermocouple cable to the PLC terminals |
| Large error at all temperatures | Wrong thermocouple type configured, reversed polarity | Verify type and polarity |
| Reading wrong with copper wire in the run | Unintended junctions created by copper in the thermocouple path | Use proper extension cable or alloy connectors up to the reference junction |
| Reading unstable or noisy | Poor shielding or grounding, no filtering | Improve shielding, add filtering |
| Calibration check disagrees with the calibrator | Calibrator CJC mode does not match the test arrangement | Match calibrator mode and connection to the module's CJC configuration |
| Slow drift after power-up | Module not yet at thermal equilibrium | Allow warm-up before verification |
| Reference temperature reading implausible | Reference sensor failure or wrong channel | Check the reference sensor, diagnostics, and wiring |
| Program calculation inaccurate | Temperature-domain shortcut instead of voltage-domain, or imprecise polynomial coefficients | Use voltage-domain compensation with coefficients from the standard |
| Value correct in simulator, wrong on plant | Count convention or CJC behavior differs | Re-verify with a calibrator on the real channel |

### Best Practices Checklist

1. Determine where the reference junction physically is, and use a CJC method that measures or controls that exact location.
2. Check whether the module or transmitter already performs CJC, and compensate in exactly one place.
3. Perform compensation in the voltage domain, using standards-based coefficients or tables from authoritative sources, not recalled values.
4. Carry thermocouple or proper extension cable all the way to the reference junction, and avoid unintended copper junctions.
5. Keep terminals isothermal: use manufacturer covers, avoid nearby heat sources, and avoid drafts across the terminals.
6. Select a reference sensor with accuracy appropriate to the required overall uncertainty.
7. Validate both the thermocouple channel and the reference temperature before computing, and provide a quality flag with the output.
8. Define a fault strategy (hold last value, substitute a safe value, switch to a redundant sensor, or trip) in the functional specification.
9. Allow warm-up and thermal equilibrium before verification.
10. Match calibrator or simulator mode to the module CJC configuration during testing.
11. Verify at multiple points across the range, and record the results with the module configuration and firmware version.
12. Re-verify after changing the thermocouple type, module, cabling, cabinet layout, or reference arrangement.

### Conclusion

Cold junction compensation corrects for the fact that a thermocouple signal depends on the temperature difference between the hot junction and the reference junction, while standard tables assume a 0 °C reference. The correct method measures the actual reference junction temperature, converts it to its equivalent thermocouple voltage, adds that voltage to the measured voltage, and converts the total to temperature. Reliable results depend on identifying the true location of the reference junction, keeping the terminals isothermal, using proper cable and connectors, compensating in exactly one place, using authoritative coefficients, validating both inputs, and verifying the complete chain with a calibrator. For most PLC applications, a thermocouple input module or temperature transmitter with internal CJC is the practical choice, with program-level compensation reserved for cases where the module reports raw millivolts or an external reference is used.

### Related Topics

**Related Topics**

- Thermocouple types, standards, and color codes
- Linearization of nonlinear sensors
- Thermocouple extension and compensating cables
- RTD measurement, wiring modes, and lead-resistance compensation
- Thermistor models and Steinhart-Hart calibration
- Temperature transmitters and head-mounted conversion
- Burnout and wire-break detection
- Isothermal terminal block and module thermal design
- Analog filtering, damping, and noise rejection
- Law of intermediate temperatures and law of intermediate metals
- Instrument calibration, loop checks, and measurement uncertainty
- Remote I/O and junction box reference arrangements