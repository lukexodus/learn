## Analog Signal Types and Scaling


### Overview

Unlike discrete I/O, which represents only two states (on/off), analog I/O represents a continuously variable process value — temperature, pressure, flow, level, speed — as a proportional electrical signal. Analog signal handling in PLC systems involves both the electrical characteristics of standard industrial signal types and the mathematical scaling required to convert a raw analog-to-digital converter (ADC) count into a meaningful engineering-unit value the control program can use.

### Standard Analog Signal Types

**Voltage Signals**

| Range | Common Application |
| --- | --- |
| 0–10V DC | General-purpose analog sensors, speed references, some level/position transmitters |
| 0–5V DC | Some legacy sensors, certain low-power devices |
| -10V to +10V DC | Bidirectional signals (e.g., a speed reference that can command forward and reverse) |

**Current Signals**

| Range | Common Application |
| --- | --- |
| 4–20mA DC | The dominant industrial process signal standard: temperature, pressure, flow, level transmitters |
| 0–20mA DC | Less common; lacks the live-zero fault-detection benefit of 4–20mA |

**Key Points**

- The 4–20mA current loop is the dominant standard in industrial process instrumentation due to several practical advantages: current signals are inherently far less susceptible to electrical noise and voltage drop over long cable runs than voltage signals, and the "live zero" (4mA representing 0% of range, rather than 0mA) allows a broken wire or a powered-off transmitter to be distinguished from a legitimate zero-value reading, since a broken/dead circuit reads 0mA — clearly distinguishable from the minimum valid signal of 4mA.
- Voltage signals, while simpler to generate and requiring no loop power considerations, are more susceptible to signal degradation over long cable distances and to electrical noise pickup, making them generally better suited to shorter cable runs or less electrically noisy environments.
- Resistance Temperature Detectors (RTDs) and thermocouples represent additional specialized analog signal types with their own distinct characteristics (a variable resistance for RTDs, a small self-generated millivolt signal for thermocouples), typically requiring dedicated, purpose-built input modules rather than generic voltage/current analog input cards.

### The Live-Zero Advantage of 4-20mA

**Key Points**

- Because 4mA represents the defined 0% (minimum) point of the signal range rather than 0mA, a 4–20mA loop provides an inherent, built-in fault-detection capability: if the signal reads exactly 0mA, this indicates a broken wire, a disconnected transmitter, or a loss of loop power — a genuine fault condition — rather than a legitimately low process value, since the true minimum process value is represented by 4mA, not 0mA.
- This live-zero characteristic is frequently leveraged directly in control logic: a program can distinguish a genuine "process at minimum" condition (reading near 4mA/0%) from a "signal fault" condition (reading at or near 0mA, below the valid 4mA minimum) using a simple low-range comparison, providing an inexpensive built-in diagnostic capability without requiring additional wiring or hardware.

### Analog-to-Digital Conversion and Raw Counts

**Key Points**

- An analog input module's ADC converts the incoming continuous voltage or current signal into a discrete digital number (raw count) with a resolution determined by the ADC's bit depth — a common 12-bit ADC provides 4096 discrete levels (0–4095), while higher-resolution modules (e.g., 16-bit) provide correspondingly finer resolution (65536 levels).
- The raw count range corresponding to the signal's electrical minimum and maximum varies by platform and module configuration — some platforms map the signal's minimum electrical value (e.g., 4mA or 0V) to a raw count of zero, while others map it to a nonzero starting value, and the specific mapping must be confirmed in the module's documentation before writing scaling logic. [Inference — raw count mapping conventions vary significantly by platform and module configuration]

### The Linear Scaling Equation

**Behavior**

Converting a raw ADC count into a meaningful engineering-unit value is accomplished with a standard linear scaling (interpolation) equation:

$$EngineeringValue = \left(\frac{RawCount - RawMin}{RawMax - RawMin}\right) \times (EUMax - EUMin) + EUMin$$

Where `RawMin`/`RawMax` are the raw count values corresponding to the signal's defined electrical minimum and maximum, and `EUMin`/`EUMax` are the corresponding engineering-unit values (e.g., 0 and 100 PSI) that those electrical extremes represent.

**Example: Scaling a 4-20mA Pressure Transmitter**

Given: a 4–20mA signal represents 0–150 PSI, with the module's raw count range for 4–20mA being 0–32000 (illustrative, platform-dependent):



```
PressurePSI := ((RawCount - 0) / (32000 - 0)) * (150 - 0) + 0;
```

Simplified: `PressurePSI := (RawCount / 32000.0) * 150.0;`

### Implementing Scaling in Ladder Logic

**Using Chained Arithmetic Instructions**



```
—| |———[SUB: RawCount, RawMin, Temp1]———[MUL: Temp1, EUSpan, Temp2]———[DIV: Temp2, RawSpan, ScaledValue]———
 AlwaysOn
```

Where `EUSpan = (EUMax - EUMin)` and `RawSpan = (RawMax - RawMin)` are pre-calculated constants.

**Using a Dedicated SCALE Instruction**

**Key Points**

- Many platforms provide a dedicated `SCALE` or `SCP` (Scale with Parameters) instruction that performs this entire linear interpolation calculation internally given the raw value and the four defining range parameters (`RawMin`, `RawMax`, `EUMin`, `EUMax`), avoiding the need to manually chain multiple individual arithmetic instructions and reducing the risk of an error in manually decomposing the scaling formula.

### Out-of-Range and Fault Handling

**Key Points**

- A raw count value below the expected minimum (e.g., below the count corresponding to 4mA) or above the expected maximum (above the count corresponding to 20mA) typically indicates either a genuine process excursion beyond the transmitter's calibrated range, or a signal fault condition (broken wire, disconnected transmitter, module fault) — well-designed scaling logic includes explicit range-checking to flag and appropriately handle out-of-range conditions rather than blindly extrapolating the scaling formula beyond its valid input range.
- Some platforms provide dedicated status/diagnostic bits per analog channel indicating an out-of-range, open-circuit, or module-fault condition directly, independent of the raw analog value itself, which is generally more reliable for fault detection than inferring a fault purely from the scaled value falling near an extreme. [Inference — diagnostic bit availability varies by platform and module type]

### Diagram: Analog Signal Path from Field to Engineering Value

```mermaid
flowchart LR
    A[Field Transmitter: 4-20mA Signal] --> B[Analog Input Module: ADC Conversion]
    B --> C[Raw Digital Count]
    C --> D{Range Check: Within Valid Bounds?}
    D -->|Valid| E[Linear Scaling Calculation]
    D -->|Invalid| F[Fault Flag / Diagnostic Bit]
    E --> G[Engineering Unit Value: e.g., PSI]
    G --> H[Control Logic Uses Scaled Value]
```

### Practical Considerations

**Key Points**

- Confirming the exact raw count range corresponding to a module's signal type (which can vary not only between manufacturers but sometimes between different module families from the same manufacturer) is an essential first step before implementing any scaling logic — using an incorrect assumed raw range produces a scaled value that is systematically wrong across the entire range, often not obviously so at a glance.
- Where possible, using a `REAL` (floating-point) data type for the scaled engineering value avoids the integer truncation issues discussed under Math and Arithmetic Instructions, since engineering values (temperatures, pressures, flow rates) are frequently non-integer.
- Documenting each analog channel's signal type, raw range, and engineering-unit range clearly (e.g., in a configuration table or comments) is important both for initial commissioning and for future troubleshooting or module replacement.

### Common Errors and Pitfalls

**Key Points**

- **Incorrect assumed raw count range**: Using a raw count range that does not actually match the specific module's real conversion range produces systematically incorrect scaled values across the board — this is a frequent commissioning error, particularly when reusing scaling logic across different module types without re-verifying their specific raw ranges.
- **Treating 0mA as a valid minimum reading**: Failing to leverage the 4-20mA live-zero fault-detection capability, by not distinguishing a 0mA fault condition from a legitimate near-minimum process reading, forfeits a valuable and low-cost diagnostic capability.
- **Integer truncation in scaling calculations**: Performing the scaling calculation using integer arithmetic rather than floating-point, particularly in the intermediate division step, can introduce significant rounding errors, especially when the raw and engineering-unit spans do not divide evenly.
- **Missing out-of-range handling**: Blindly applying the linear scaling formula to a raw value that is genuinely outside the expected valid range (rather than checking bounds first) produces a scaled value that extrapolates beyond the transmitter's calibrated, meaningful range, without flagging that the calculation may not be trustworthy under overrange or fault conditions.

**Next Steps**

- Comparison Instructions
- Math and Arithmetic Instructions
- Discrete I/O Wiring Fundamentals
- Sourcing vs Sinking Configurations
- PID Control Function Blocks
- Grounding and Electrical Noise Mitigation