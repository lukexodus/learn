## Wire Break and Out of Range Detection


### Overview

An analog input module converts a continuous field signal into a number. The PLC program has no direct way to know whether that number represents a real process value or the result of a failed circuit. A broken wire, a loose terminal, a failed transmitter, a short circuit, or a signal that exceeds the measuring range can all produce a value that looks plausible to the program. Acting on such a value can lead to incorrect control moves, false alarms, missed alarms, or unsafe process conditions.

**Wire break detection** (also called open-circuit, open-loop, or line-fault detection) identifies that the circuit between the sensor and the module has been interrupted. **Out of range detection** identifies that the measured signal lies outside the valid measuring range, either below the lower limit (underrange) or above the upper limit (overrange). Related diagnostics include short-circuit detection, sensor failure signaling by the transmitter, and plausibility checks in the program.

Detection can occur at four layers:

- **The signal standard itself**, such as the live zero of 4-20 mA and the NAMUR NE43 failure levels.
- **The input module hardware**, using bias currents, test currents, comparators, and ADC range monitoring.
- **The module firmware and process image**, which presents diagnostic bits, status words, and error codes.
- **The user program**, which applies limit checks, rate-of-change checks, and fail-safe handling.

**Key Points**

- A reading must be treated as valid only when diagnostics confirm it is valid; a numerical value alone is not proof of a healthy circuit.
- Current signals with a live zero (4-20 mA) detect wire breaks inherently; 0-20 mA, 0-10 V, and many low-level signals cannot distinguish a true zero from a break without extra measures.
- Overrange and underrange flags tell the program that the module has reached the limit of its measuring capability, which means the true value is unknown.
- Diagnostic capability, thresholds, and reporting differ between vendors, module families, and firmware versions; confirm in the module manual.
- The program's reaction (alarm, hold last value, substitute value, shutdown) is a process design decision tied to the safe state of the plant.

```mermaid
flowchart LR
    A["Field sensor or transmitter"] --> B["Wiring and terminals"]
    B --> C["Module input circuit"]
    C --> D["ADC and range monitoring"]
    D --> E["Module diagnostics: wire break, over, under, short"]
    E --> F["Process image: value plus status bits"]
    F --> G["PLC program: validity, limit, rate, plausibility checks"]
    G --> H["Response: alarm, substitute value, interlock, safe state"]
```

### Failure Modes

Understanding how a loop fails explains how each detection method works.

| Failure | Typical cause | Effect on a 4-20 mA loop | Effect on a 0-10 V input | Effect on a thermocouple input |
| --- | --- | --- | --- | --- |
| Open circuit (wire break) | Cut cable, loose or corroded terminal, connector pulled | Current falls to 0 mA | Floating input; reading drifts or sits near zero or a rail | Depends on burnout bias; goes upscale or downscale |
| Short circuit across signal pair | Damaged insulation, water ingress, terminal bridging | Loop current rises (limited by supply and resistance) | Reading falls to 0 V | Reading near the ambient (cold junction) temperature |
| Short to supply or foreign voltage | Wiring error, insulation failure near power conductors | Possible overrange or damage | Overrange or damage | Overrange or damage |
| Loss of loop power | Blown fuse, failed supply | 0 mA | Not applicable | Not applicable |
| Transmitter failure | Sensor fault, electronics failure | Transmitter drives to a failure current (for example below 3.8 mA or above 20.5 mA), or to 0 mA | Output may freeze, go to zero, or go to a rail | Sensor open or degraded |
| Reversed polarity | Wiring error | Reading near 0 mA | Negative reading | Reading moves opposite to the temperature |
| Intermittent connection | Vibration, thermal cycling, loose terminal | Short dropouts toward 0 mA | Spikes and dropouts | Spikes toward the burnout direction |
| Signal beyond the measuring range | Process excursion, wrong range configured, sensor saturation | Above 20 mA or at the transmitter limit | Above full scale | Above the sensor range |
| Excessive noise or interference | Poor shielding or routing | Fluctuating reading | Fluctuating reading | Fluctuating reading |

### Signal Standards and Built-In Fault Indication

#### Live Zero in 4-20 mA Loops

The 4 mA lower value is a **live zero**: the valid range starts above zero current, so a reading of 0 mA is outside the valid range and indicates an open loop, loss of power, or similar failure. The relationship between current and process value is:

$$PV = PV_{min} + \frac{I - 4}{16}\left(PV_{max} - PV_{min}\right)$$

A current of 0 mA would calculate as a value below the minimum:

$$PV_{0\,mA} = PV_{min} - \frac{4}{16}\left(PV_{max} - PV_{min}\right) = PV_{min} - 0.25\,\text{Span}$$

**Example**

A pressure range of 0 to 10 bar:

$$PV_{0\,mA} = 0 - 0.25 \times 10 = -2.5\ \text{bar}$$

The module would report an underrange of about 25 percent below the lower range value. A negative pressure is physically impossible for a gauge sensor that spans 0 to 10 bar, which makes this a reliable wire break indication.

#### NAMUR NE43 Failure Levels

[Unverified] The NAMUR recommendation NE43 reserves current values outside the normal measuring range for failure information. Commonly cited levels are:

| Current region | Meaning |
| --- | --- |
| Below about 3.6 mA | Failure signal (downscale) |
| About 3.6 to 3.8 mA | Underrange, but still a valid out-of-range measurement |
| About 3.8 to 20.5 mA | Normal measuring range, including limited overrange and underrange |
| About 20.5 to 21 mA | Overrange |
| Above about 21 mA | Failure signal (upscale) |

Many transmitters can be configured for upscale or downscale failure drive (commonly around 21 to 23 mA upscale, and 3.5 to 3.6 mA downscale). The exact values vary by transmitter and configuration, so consult the device documentation.

The sensible module and program thresholds are therefore:

- A reading near 0 mA indicates a wire break or loss of loop power.
- A reading below about 3.6 mA indicates a transmitter-reported failure or a break with leakage.
- A reading above about 21 mA indicates a transmitter-reported failure or a short or fault.

Because the failure level is configurable, the design must coordinate the transmitter setting, module diagnostic limits, and program limits. For safety-related loops, upscale versus downscale failure direction should be chosen according to which side is the safe state of the process.

#### Signals Without a Live Zero

| Signal | Zero value | Wire break distinguishable by value alone? |
| --- | --- | --- |
| 4-20 mA | 4 mA | Yes (0 mA is out of range) |
| 1-5 V | 1 V | Yes, if the receiver can read below 1 V reliably |
| 0-20 mA | 0 mA | No, because 0 mA is a valid zero |
| 0-10 V | 0 V | No, because 0 V is a valid zero |
| ±10 V | 0 V is mid-scale | No, because an open input may float to any value |
| Thermocouple (mV) | Depends on temperature | No, without bias current for burnout detection |
| RTD (resistance) | Depends on temperature | Yes, because an open circuit reads as extremely high resistance |

For signals without a live zero, wire break detection depends on module hardware features (bias or test currents) or on the program (for example, a secondary check or a separate signal).

### Hardware Detection Methods

#### Current Loop: Zero-Current Detection

The module measures the shunt voltage across its input resistor:

$$V_{shunt} = I \times R_{shunt}$$

With a 250 Ω shunt, 4-20 mA gives 1 to 5 V. An open loop gives 0 V. A comparator or the ADC reading compared with a low threshold (for example about 3.6 mA, or 0.9 V across 250 Ω) sets a wire break or underrange flag.

**Example**

With a 250 Ω shunt and a diagnostic threshold of 3.6 mA:

$$V_{threshold} = 0.0036 \times 250 = 0.90\ \text{V}$$

Any shunt voltage below 0.9 V sets the diagnostic. A transmitter operating at its minimum of 4 mA gives 1.0 V, so the threshold leaves a margin of 0.1 V (10 percent of the 1 V live zero voltage) for tolerance and noise.

#### Voltage Inputs: Bias Resistors and Pull Resistors

A voltage input with an open circuit floats and picks up noise. A high-value pull resistor holds the input at a known level when the sensor is disconnected. For example, a pull-down resistor from the input to common makes an open input read 0 V; a pull-up to a reference makes it read near the upper limit.

The resistor must be large enough not to load the source and small enough to dominate the input leakage and bias current:

$$V_{open} \approx I_{bias} \times R_{pull}$$

[Unverified] Appropriate values depend on the source impedance and the module's input bias current. Many modules include internal pull resistors for this purpose; do not add external resistors unless the module manual recommends them.

For a 0-10 V signal, a pull-down gives a reading of 0 V, which is a valid process value. To detect a break in such a loop, use a **live-zero voltage range** (for example 2-10 V), or an additional diagnostic technique.

#### Thermocouple Burnout Detection

A thermocouple module injects a small bias current (or applies a small bias voltage) into the sensor circuit. With the sensor intact, the thermocouple's low resistance makes the bias effect negligible. If the circuit opens, the bias drives the input to a defined extreme:

- **Upscale burnout:** the reading goes to the top of the range.
- **Downscale burnout:** the reading goes to the bottom of the range.

Most modules also set a dedicated open-wire status bit. The upscale direction is often preferred for over-temperature protection, because a break then looks like a high temperature and trips protective logic. The downscale direction is often preferred where an unnoticed false-low reading is acceptable and false trips are costly. The direction depends on the process safe state.

Lead resistance affects the break detection threshold. Very long or thin thermocouple leads can have enough resistance that the bias current produces a noticeable offset in a healthy circuit [Inference: the offset equals the bias current multiplied by the total loop resistance, so check the module's specified maximum lead resistance].

#### RTD Open and Short Detection

An RTD module passes a known excitation current through the sensor and measures the resulting voltage. Because the measured resistance is the ratio of voltage to current:

$$R = \frac{V}{I_{exc}}$$

- An **open** sensor or lead drives the measured voltage to the compliance limit, so the resistance appears very large and the module flags overrange or open circuit.
- A **short** circuit gives a resistance near zero, which is far below the lowest valid value for the sensor (for example a Pt100 at its minimum measurable temperature reads about 18.5 Ω at -200 °C), and the module flags underrange or short.
- In three-wire and four-wire connections, the module can also detect a break of an individual lead by comparing the extra voltage measurements, and report which conductor is faulty on some products.

**Example**

A Pt100 at 0 °C reads 100 Ω. With 1 mA excitation, the sense voltage is 100 mV. If a sensing lead breaks, the sense voltage in a four-wire connection can rail to the amplifier limit, which the module detects as an out-of-range condition. If the sensor shorts, the voltage falls toward 0 V and the module flags underrange.

#### Short-Circuit Detection

| Method | Description |
| --- | --- |
| Underrange on a live-zero signal | A short across the transmitter output can drive the loop current abnormally or drop the signal level; interpretation depends on the transmitter and the loop supply |
| Resistance threshold on RTDs | Resistance below the minimum plausible value |
| Overcurrent protection on the module | Current limiting or fuse in the input circuit |
| Supply monitoring | The 24 V sensor supply voltage dips or the supply trips on overcurrent |

For two-wire loops, a short across the transmitter generally causes a loop current limited by the supply and the series resistance, so it can appear as a high current (overrange) rather than a low one.

#### Range Monitoring in the ADC

The converter produces a code from 0 to its maximum. When the input exceeds the converter range, the output saturates. Modules typically define a measuring range with a **limited overrange and underrange margin** beyond nominal, before the flag is set.

| Region | Typical behavior |
| --- | --- |
| Nominal range | Valid value, no flag |
| Within the permitted over/underrange margin | Value reported and may continue to scale, with or without a warning |
| Beyond the margin | Value clamped to a fixed limit code, overrange or underrange flag set |
| Beyond the absolute input limit | Possible damage; input protection operates |

[Unverified] Exact margins vary. As a representative example, some platforms present 0 to 27648 counts for nominal 4-20 mA, allow overrange to roughly 32511 counts, and indicate a specific value such as 32767 (or an error code) for overflow or wire break. Other platforms use different count conventions and different error values. Always read the module manual.

#### Representative Count Mapping (Illustrative)

| Condition | Typical current | Illustrative raw value (one common convention) | Interpretation |
| --- | --- | --- | --- |
| Wire break or loop power loss | 0 mA | Large negative value or specific error code | Fault |
| Underrange | About 3.6 to 4 mA | Slightly below 0 | Below measuring range |
| Nominal | 4 to 20 mA | 0 to 27648 | Valid |
| Overrange | About 20 to 22 mA | Slightly above 27648 | Above measuring range |
| Overflow or upper fault | Above about 22 mA | Clamped at the upper limit or an error code | Fault |

The mapping above is illustrative of one common convention. It is [Unverified] for any specific module.

### Module Diagnostic Reporting

#### Reporting Mechanisms

| Mechanism | Description |
| --- | --- |
| Channel status bits in the input data | Each channel has underrange, overrange, and open-wire bits delivered cyclically with the value |
| Module status word | Summary of module and channel faults |
| Special values in the data word | A fixed code (for example a maximum value) indicating overflow or wire break |
| Diagnostic alarm / interrupt | The module triggers an event that starts a diagnostic organizational block or fault routine |
| Fault LEDs | Per-channel or per-module indicator |
| Asynchronous diagnostics read | The program or engineering tool reads detailed diagnostics on request |
| Fieldbus or network diagnostic frames | For distributed I/O, diagnostics may travel as device-level alarms |

#### Configurable Diagnostic Options

| Option | Purpose |
| --- | --- |
| Enable wire break diagnostic | Turns on detection; some modules disable it by default because it can add a small bias current or reduce accuracy |
| Enable underrange and overrange diagnostics | Generates flags or alarms when the limits are exceeded |
| Burnout direction | Selects upscale or downscale for thermocouples (platform dependent) |
| Substitute value behavior | Chooses what value the process image shows on a fault (last value, fixed value, or error value) |
| Alarm reporting | Selects whether diagnostics create asynchronous alarms |
| Limit values | Some modules allow configurable high and low limits, with alarms |

[Unverified] Enabling diagnostics on certain modules can slightly alter the input circuit, increase the update time, or reduce the usable range on some types of sensor. Review the manual before enabling.

```mermaid
flowchart TD
    A["Channel value read"] --> B{"Wire break flag set?"}
    B -->|"Yes"| X["Fault: circuit open or power lost"]
    B -->|"No"| C{"Overrange flag set?"}
    C -->|"Yes"| Y["Fault or limit: value above measuring range"]
    C -->|"No"| D{"Underrange flag set?"}
    D -->|"Yes"| Z["Fault or limit: value below measuring range"]
    D -->|"No"| E{"Program limits and rate check pass?"}
    E -->|"No"| W["Plausibility fault: noise, intermittent, or stuck signal"]
    E -->|"Yes"| V["Value is valid for control"]
    X --> R["Apply fail-safe response"]
    Y --> R
    Z --> R
    W --> R
```

### Out of Range: Underrange Versus Overrange

#### Meaning

- **Underrange:** the signal is below the lower limit of the measuring range. The true value may be anywhere below this limit, or the circuit may be faulty.
- **Overrange:** the signal is above the upper limit of the measuring range. The true value may be anywhere above this limit, or a fault such as a short may exist.

An out-of-range reading represents a **loss of information**: the module knows the value has crossed the limit but not by how much. A clamped value should therefore not be used as an accurate process value in calculations, totalizers, or PID control.

#### Process Excursion Versus Fault

The same flag can come from different causes.

| Flag | Possible process cause | Possible fault cause |
| --- | --- | --- |
| Overrange | Real process value above the sensor span (for example a pressure spike) | Short circuit, transmitter failure driven upscale, wrong range |
| Underrange | Real process value below the span (for example vacuum, empty tank) | Wire break, loss of power, transmitter failure driven downscale, reversed polarity |

The program can combine the flag with context (for example the value of related variables, a rate-of-change check, or a second sensor) to discriminate between a real excursion and a fault. When the process excursion itself must trigger action (for example, a pressure above the range), set the sensor range wide enough that normal and abnormal-but-expected values stay inside the measuring range, and rely on the failure levels for fault indication.

#### Choosing the Measuring Range

A range that is too narrow causes frequent overrange events during normal operation and hides real excursions. A range that is too wide reduces resolution. A common practice is to set the span so that the normal operating value lies in the middle portion and alarms and trips fall comfortably within the span [Inference: practice varies by application and standards].

### Program-Level Detection

Hardware diagnostics can be missed, disabled, or unavailable, and some faults (for example a stuck sensor or intermittent noise) do not trigger any flag. The program adds an independent layer.

#### Layers of Program Checks

| Check | Detects |
| --- | --- |
| Diagnostic bit evaluation | Wire break, overrange, underrange reported by the module |
| Raw value limit check | Counts outside the valid window (for example below the live-zero count) |
| Engineering value limit check | Values outside physically plausible limits |
| Rate-of-change check | Impossibly fast changes caused by intermittent connections or noise |
| Stuck-signal check (flatline) | A value that does not vary at all for a period when variation is expected |
| Redundancy or cross-check | Disagreement between two sensors or between a sensor and a model |
| Watchdog on the value update | Stale data when the module or network stops updating |

#### Raw-Value Window Check for 4-20 mA

For a module that maps 4-20 mA to 0-27648 counts, the raw count for a given current is:

$$Count = \frac{I - 4}{16} \times 27648$$

The count at 3.6 mA (a common underrange or failure threshold) is:

$$Count_{3.6} = \frac{3.6 - 4}{16} \times 27648 = -691$$

The count at 0 mA is:

$$Count_{0} = \frac{0 - 4}{16} \times 27648 = -6912$$

The count at 21 mA is:

$$Count_{21} = \frac{21 - 4}{16} \times 27648 = 29376$$

**Example**

A program threshold of -500 counts flags any reading below approximately 3.71 mA:

$$I = 4 + \frac{-500}{27648} \times 16 \approx 3.71\ \text{mA}$$

[Unverified] This count convention applies only to modules that use 0-27648 for 4-20 mA. Verify against the module documentation and adjust all thresholds accordingly.

#### Structured Text: Analog Signal Validation Block

```iecst
FUNCTION_BLOCK FB_AnalogValidate
VAR_INPUT
    RawIn        : INT;             // raw value from the module
    WireBreakBit : BOOL;            // module diagnostic, if available
    OverBit      : BOOL;            // module overrange flag
    UnderBit     : BOOL;            // module underrange flag
    RawLowFault  : INT  := -500;    // below this = wire break / failure
    RawHighFault : INT  := 29000;   // above this = failure
    RawMin       : REAL := 0.0;
    RawMax       : REAL := 27648.0;
    EuMin        : REAL := 0.0;
    EuMax        : REAL := 10.0;
    MaxRate      : REAL := 5.0;     // engineering units per second
    Ts           : REAL := 0.1;     // call period in seconds
    DelayTime    : TIME := T#500ms; // fault confirmation time
    HoldOnFault  : BOOL := TRUE;    // hold last good value on fault
    FailValue    : REAL := 0.0;     // used when HoldOnFault is FALSE
END_VAR
VAR_OUTPUT
    EuOut        : REAL;
    Valid        : BOOL;
    FaultWire    : BOOL;
    FaultOver    : BOOL;
    FaultUnder   : BOOL;
    FaultRate    : BOOL;
    AnyFault     : BOOL;
END_VAR
VAR
    tonFault  : TON;
    prevEu    : REAL;
    lastGood  : REAL;
    init      : BOOL := FALSE;
    eu        : REAL;
    rate      : REAL;
    rawFault  : BOOL;
END_VAR

// 1. Convert to engineering units
eu := EuMin + (INT_TO_REAL(RawIn) - RawMin) / (RawMax - RawMin) * (EuMax - EuMin);

// 2. Raw-value and module-flag evaluation
FaultWire  := WireBreakBit OR (RawIn < RawLowFault);
FaultUnder := UnderBit AND NOT FaultWire;
FaultOver  := OverBit OR (RawIn > RawHighFault);

// 3. Rate-of-change check
IF init THEN
    rate := ABS(eu - prevEu) / Ts;
    FaultRate := rate > MaxRate;
ELSE
    FaultRate := FALSE;
    init := TRUE;
END_IF;
prevEu := eu;

// 4. Confirm fault for a minimum time to avoid nuisance trips
rawFault := FaultWire OR FaultOver OR FaultUnder OR FaultRate;
tonFault(IN := rawFault, PT := DelayTime);
AnyFault := tonFault.Q;
Valid    := NOT AnyFault;

// 5. Output handling
IF Valid THEN
    lastGood := eu;
    EuOut := eu;
ELSE
    IF HoldOnFault THEN
        EuOut := lastGood;
    ELSE
        EuOut := FailValue;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Notes on the block:

- The fault confirmation timer rejects momentary glitches, but its delay adds to the response time of the fault detection and must stay compatible with the process safety time.
- The `FaultRate` condition is evaluated once per call, so call the block from a cyclic task so that `Ts` matches the actual call period.
- The block does not latch faults. Add a latch and a reset input if the plant requires acknowledgment.

**Output (illustrative)**

| Scenario | RawIn | Flags | Result |
| --- | --- | --- | --- |
| Normal | 13824 | None | Valid, EuOut = 5.0 |
| Wire break | -6912 | Module bit or low raw | FaultWire after the delay; EuOut holds last good value |
| Overrange | 30000 | Overrange | FaultOver after the delay |
| Spike from noise | 20000 then 13824 in one scan | None | FaultRate may pulse; ignored if shorter than the delay |
| Stuck low drift | 13824 constant for a long time | None | Not detected here; see the flatline check below |

#### Flatline (Stuck Signal) Detection

A transmitter that has frozen, a frozen network value, or a process that never changes can all appear as a constant reading. If variation is normally present, a lack of variation is itself a fault indication.

```iecst
FUNCTION_BLOCK FB_FlatlineCheck
VAR_INPUT
    Eu       : REAL;
    MinDelta : REAL := 0.01;        // minimum change considered as movement
    Window   : TIME := T#10m;       // observation window
END_VAR
VAR_OUTPUT
    Stuck : BOOL;
END_VAR
VAR
    ref      : REAL;
    tonStuck : TON;
    init     : BOOL := FALSE;
END_VAR

IF NOT init THEN
    ref  := Eu;
    init := TRUE;
END_IF;

IF ABS(Eu - ref) > MinDelta THEN
    ref := Eu;                       // movement detected, restart observation
    tonStuck(IN := FALSE, PT := Window);
ELSE
    tonStuck(IN := TRUE, PT := Window);
END_IF;

Stuck := tonStuck.Q;
END_FUNCTION_BLOCK
```

Use the flatline check only for signals that are expected to vary. A well-controlled process may legitimately hold a nearly constant value, so set the window and threshold carefully, and consider it as an advisory alarm rather than a trip.

#### Redundant and Voted Signals

For critical measurements, two or three independent transmitters reduce the risk of acting on a faulty value.

| Arrangement | Behavior |
| --- | --- |
| Two sensors, deviation check | Alarms when the difference exceeds a limit; cannot tell which one is wrong without more information |
| Two sensors, selection with fault flag | Uses the healthy one when the other has a diagnostic fault |
| Three sensors, median selection | The median value is used, which rejects one failed sensor |
| Mid-value select with deviation alarms | Median plus alarms on each sensor's deviation from the median |

**Example**

Three transmitters read 5.1, 5.0, and 12.8 bar. The median is 5.1 bar, so the failed third sensor does not affect control, and a deviation alarm on the third sensor flags it for maintenance.

#### Responding to a Fault

| Response strategy | Description | Typical use |
| --- | --- | --- |
| Alarm only | Annunciate, continue to use the value | Non-critical monitoring |
| Hold last good value | Freeze the value, alarm, and time-limit the hold | Short interruptions on slow processes |
| Substitute value | Use a safe default, a model-based estimate, or a second sensor | Loops that need a defined input |
| Switch to manual | Transfer the PID controller to manual with a defined output | Control loops |
| Fail to a safe output state | Drive the actuator to a defined safe state | Protective actions |
| Trip or shutdown | Execute interlock sequence | Safety-related measurements |

Holding the last value indefinitely is dangerous, because the process can drift while the controller sees no change. If hold is used, add a hold time limit after which a stronger response is applied.

[Inference] The appropriate response depends on a hazard and risk assessment of the process. Safety-related measurements and trips are normally implemented in a certified safety system following the applicable functional safety standard (for example IEC 61511 or IEC 61508), not in standard program logic.

#### PID Loop Behavior on a Bad Input

A PID controller that receives a faulty process variable can drive its output to a limit. Typical protective measures:

- Detect the fault and force the controller to manual mode with a safe output.
- Freeze the integral term to avoid windup during the fault.
- On recovery, use bumpless transfer to return to automatic.
- Do not allow the fault substitute to be interpreted as a valid setpoint-tracking value.

### Safety Considerations

- Standard analog input modules and standard program logic are generally not suitable for safety-related measurements unless the platform and module are certified for that purpose.
- Safety analog inputs use redundancy, cross-checking, and diagnostic coverage specified by the safety manufacturer, and the fault reaction times are part of the safety response time calculation.
- Do not disable wire break or range diagnostics on a loop used for protection without a documented risk assessment.
- Failure direction (upscale or downscale) must be consistent from the transmitter to the safety logic to the final element, and verified during validation testing.
- Detection delays, confirmation timers, and filtering must be included in the process safety time.

### Hazardous Areas and Barriers

Intrinsic safety barriers and isolators in a loop add series resistance and can alter line-fault behavior. Some isolators propagate a fault condition (for example a wire break on the field side) to the output by driving the loop to a defined failure current, which the PLC reads as a low or high out-of-range value. Other isolators pass the signal without a defined failure signal. Confirm the behavior in the isolator data sheet and align the PLC thresholds accordingly.

### Installation and Commissioning

#### Design and Wiring Practices

- Prefer 4-20 mA signaling for field measurements when line-fault detection is needed.
- Use a live-zero voltage range (for example 1-5 V or 2-10 V) when a voltage signal is unavoidable and wire break detection is required.
- Choose terminals and connectors that resist loosening from vibration (spring clamp, ferrules, locking connectors).
- Avoid unnecessary splices and junctions, since each one is a possible failure point.
- Use ferrules on stranded wires to reduce intermittent contact.
- Document the transmitter failure direction and the PLC diagnostic thresholds in the instrument index.

#### Commissioning Test Procedure

1. **Verify the configuration.** Confirm the signal type, range, diagnostic enables, burnout direction, and failure thresholds in the hardware configuration.
2. **Verify normal operation.** Apply 0, 25, 50, 75, and 100 percent of span with a calibrator and check the scaled values.
3. **Test the wire break.** With the loop de-energized under a safe lock-out procedure, or by opening the loop at a test terminal, confirm that the module sets the wire break flag, the program raises the alarm, and the substitute or safe-state behavior operates.
4. **Test underrange.** Inject a current below the lower limit (for example 3.0 mA) and verify the flag and the program response.
5. **Test overrange.** Inject a current above the upper limit (for example 22 mA) and verify the flag and the response.
6. **Test short circuit** where the design requires it, using a safe method and following the manufacturer's instructions.
7. **Test the transmitter failure mode.** Force the transmitter into its failure state through its test function, and verify that the PLC reacts as designed.
8. **Test fault recovery.** Restore the signal and confirm that the flag clears, the alarm resets as designed, and the controller returns to automatic operation without a disturbance.
9. **Measure the detection time.** Record the delay from the fault to the program reaction and compare it with the required time.
10. **Document the results.** Record the settings, test values, and results.

[Unverified] Injecting signals into a live loop or opening a loop in a hazardous area requires an approved procedure and appropriate equipment. Follow the site permit-to-work requirements and the manufacturer's instructions.

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Wire break flag with the sensor connected | Loose terminal, broken conductor, loop power lost, polarity reversed | Measure the loop current and the supply voltage; check continuity and polarity |
| No wire break flag even when the wire is disconnected | Diagnostic not enabled, signal type without live zero, bias path holding the input | Enable diagnostics in the configuration; use a live-zero range or additional check |
| Intermittent wire break alarms | Vibration, corrosion, thermal cycling, marginal connection | Re-terminate, add ferrules, replace the cable or connector; log the events |
| Overrange alarm during normal operation | Range set too narrow, wrong configured range, sensor scaling mismatch | Verify the transmitter and module ranges; widen the measuring span if appropriate |
| Underrange with a healthy loop | Process below the span (vacuum, empty vessel), transmitter zero shifted | Check the process condition and re-zero the transmitter |
| Reading stuck at the upper limit | Overrange, short circuit, transmitter in upscale failure | Check the transmitter diagnostics and loop current |
| Reading stuck at the lower limit | Wire break, downscale failure, loop power loss | Measure the current at the module and at the transmitter |
| Reading near 3.6 mA | Transmitter-reported failure (downscale) | Read the transmitter's diagnostics, for example with a HART communicator |
| Reading near 22 mA | Transmitter-reported failure (upscale) or a short | Read the diagnostics; check for water ingress |
| Thermocouple reads full scale after a sensor change | Open sensor with upscale burnout | Check for a broken wire or a loose terminal, then the sensor |
| RTD reading is extremely high or below minimum | Open RTD or lead (high), short (low) | Measure the resistance at the terminals with the sensor disconnected |
| Faults appear only when a drive runs | Noise or common-mode coupling causing false flags | Improve shielding and routing; review the filter and confirmation delay |
| Fault flag but no process effect | Program ignores the diagnostic bit | Review program logic and alarm handling |
| Fault flag clears but control remains in manual | Program requires an operator reset | Check the reset and bumpless-transfer logic |

#### Measuring the Loop

1. Place a milliammeter in series, or use the transmitter's test jack if provided. Never connect the meter across a voltage source.
2. Compare the measured current with the expected value and with the PLC reading.
3. If the measured current is correct but the PLC value is wrong, the problem is in the module configuration or scaling.
4. If the measured current is zero, trace the loop: supply voltage, fuses, terminals, and the transmitter.
5. If the measured current equals a failure level, interrogate the transmitter's diagnostics.

### Graphical Summary

The following illustration shows how a 4-20 mA signal maps to the valid, out-of-range, and failure regions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>4-20 mA Signal Regions and Fault Levels (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">4-20 mA Signal Regions and Fault Levels (svg_diagram)</text>
<line x1="40" y1="150" x2="740" y2="150" stroke="currentColor" stroke-width="1.5" />
<rect x="40" y="110" width="60" height="40" fill="#c92a2a" opacity="0.35" />
<rect x="100" y="110" width="60" height="40" fill="#f08c00" opacity="0.35" />
<rect x="160" y="110" width="440" height="40" fill="#2f9e44" opacity="0.35" />
<rect x="600" y="110" width="60" height="40" fill="#f08c00" opacity="0.35" />
<rect x="660" y="110" width="80" height="40" fill="#c92a2a" opacity="0.35" />

<text x="70" y="102" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Fault</text>

<text x="130" y="102" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Under</text>

<text x="380" y="102" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Normal measuring range</text>

<text x="630" y="102" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Over</text>

<text x="700" y="102" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Fault</text>

<line x1="40" y1="150" x2="40" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="100" y1="150" x2="100" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="160" y1="150" x2="160" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="600" y1="150" x2="600" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="660" y1="150" x2="660" y2="164" stroke="currentColor" stroke-width="1.5" />
<line x1="740" y1="150" x2="740" y2="164" stroke="currentColor" stroke-width="1.5" />

<text x="40" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">0 mA</text>

<text x="100" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">3.6 mA</text>

<text x="160" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">4 mA</text>

<text x="600" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">20 mA</text>

<text x="660" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">20.5 mA</text>

<text x="740" y="182" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">21+ mA</text>

<text x="70" y="220" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Wire break,</text>

<text x="70" y="234" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">power loss</text>

<text x="700" y="220" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">Upscale failure,</text>

<text x="700" y="234" text-anchor="middle" font-size="10" font-family="sans-serif" fill="currentColor">short circuit</text>

<text x="390" y="290" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Green: valid | Orange: out of range, value unreliable | Red: fault region</text>

<text x="390" y="308" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Thresholds follow NAMUR NE43 style levels; actual values depend on the transmitter and module</text>

</svg>

### Common Pitfalls

- **Treating a number as proof of health.** A scaled value that looks reasonable may come from a clamped, substituted, or stale input.
- **Leaving diagnostics disabled** in the module configuration, so no flags are ever produced.
- **Ignoring the diagnostic bits in the program** and relying on the scaled value alone.
- **Using signals without a live zero** (0-10 V, 0-20 mA) for measurements that need wire break detection, without an additional diagnostic.
- **Mismatched failure levels** between the transmitter, the module, and the program, so a failure signal is read as a valid process value.
- **Choosing the burnout or failure direction without considering the safe state** of the process.
- **Holding the last good value indefinitely** while the process drifts.
- **Using the clamped overrange value in calculations**, such as totalizers or PID, as though it were accurate.
- **Setting detection thresholds too close to the normal range**, causing nuisance alarms from noise and tolerance, or too far, missing real faults.
- **Omitting a confirmation delay**, which causes alarms from brief noise spikes, or using a delay long enough to violate the process safety time.
- **Assuming a short circuit always reads low.** In a two-wire loop it can read as high current.
- **Failing to account for barriers and isolators**, which may or may not propagate line faults.
- **Applying standard logic to safety functions** instead of using certified safety hardware and procedures.
- **Not testing fault behavior during commissioning**, so the response to a real fault is discovered in operation.
- **Neglecting recovery behavior**, which can cause a bump in the output when a faulty input returns to normal.

**Conclusion**

Wire break and out of range detection protect a control system from acting on measurements that do not represent the process. The 4-20 mA live zero and the NAMUR NE43 failure levels give current loops built-in fault visibility, while voltage signals, thermocouples, and RTDs rely on module features such as bias currents, excitation compliance limits, and range monitoring. Modules report conditions through status bits, special values, and diagnostic alarms, and the PLC program adds independent checks (limit, rate-of-change, flatline, and redundancy) together with a defined response such as an alarm, a substituted value, a manual transfer, or a safe-state action. Reliable implementation requires aligning the transmitter failure direction, module diagnostic configuration, and program thresholds, accounting for detection delay and process safety time, using certified safety systems for protective functions, and verifying every fault path by testing during commissioning.

**Related Topics**

- 4-20 mA current loops, live zero, and NAMUR NE43 failure signaling
- Two-wire, three-wire, and four-wire transmitters and loop power
- Thermocouple and RTD input modules, burnout detection, and lead compensation
- Analog input scaling, engineering units, and count conventions
- Resolution, accuracy, and sampling rate of analog modules
- Single-ended and differential inputs and bias paths for floating sources
- Signal isolation and conditioning, loop isolators, and intrinsic safety barriers
- Noise, filtering, and shield termination for analog signals
- HART diagnostics and transmitter condition monitoring
- PID loop fault handling, manual transfer, anti-windup, and bumpless transfer
- Functional safety analog inputs, diagnostic coverage, and IEC 61511 and IEC 61508 concepts