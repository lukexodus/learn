## Analog-to-Digital and Digital-to-Analog Conversion


### Overview

A Programmable Logic Controller (PLC) is a digital machine: its CPU manipulates integers and bits. The physical processes it controls (temperature, pressure, flow, level, speed, position) are **continuous** quantities. **Analog-to-digital conversion (ADC)** and **digital-to-analog conversion (DAC)** form the bridge between these two worlds.

- **ADC (analog input module):** converts a continuous field signal (e.g., 4–20 mA from a pressure transmitter) into an integer "raw count" that the CPU stores in a register or tag.
- **DAC (analog output module):** converts an integer written by the program (e.g., a PID output) into a continuous signal (e.g., 0–10 V) that drives a valve positioner, VFD speed reference, or similar actuator.

**Key Points**

- Conversion introduces **quantization** (finite resolution), **sampling** (finite update rate), and **error** (offset, gain, linearity, noise).
- A PLC analog channel is a *signal chain*, not just a converter chip: sensor → wiring → input conditioning → filter → multiplexer → ADC → backplane → CPU → scaling → program logic → DAC → output driver → wiring → actuator.
- Correct engineering-unit results depend on knowing the module's **raw count range**, **signal type**, **resolution**, and **conversion time**.

### Signal Chain Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, sans-serif" font-size="12">
<title>PLC Analog Signal Chain (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold">PLC Analog Signal Chain (svg_diagram)</text>
<text x="20" y="60" font-weight="bold">Input path (ADC)</text>
<rect x="20" y="70" width="110" height="50" fill="#e8f0fe" stroke="#333" />
<text x="75" y="92" text-anchor="middle">Transmitter</text>
<text x="75" y="108" text-anchor="middle">4-20 mA</text>
<rect x="165" y="70" width="110" height="50" fill="#e8f0fe" stroke="#333" />
<text x="220" y="92" text-anchor="middle">Input Circuit</text>
<text x="220" y="108" text-anchor="middle">Shunt / Filter</text>
<rect x="310" y="70" width="110" height="50" fill="#fff3cd" stroke="#333" />
<text x="365" y="92" text-anchor="middle">MUX + S/H</text>
<text x="365" y="108" text-anchor="middle">Channel select</text>
<rect x="455" y="70" width="110" height="50" fill="#fff3cd" stroke="#333" />
<text x="510" y="92" text-anchor="middle">ADC</text>
<text x="510" y="108" text-anchor="middle">N-bit counts</text>
<rect x="600" y="70" width="110" height="50" fill="#d4edda" stroke="#333" />
<text x="655" y="92" text-anchor="middle">Isolation +</text>
<text x="655" y="108" text-anchor="middle">Backplane</text>
<rect x="745" y="70" width="110" height="50" fill="#d4edda" stroke="#333" />
<text x="800" y="92" text-anchor="middle">CPU Tag</text>
<text x="800" y="108" text-anchor="middle">Raw integer</text>
<line x1="130" y1="95" x2="163" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="275" y1="95" x2="308" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="420" y1="95" x2="453" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="565" y1="95" x2="598" y2="95" stroke="#333" marker-end="url(#arr)" />
<line x1="710" y1="95" x2="743" y2="95" stroke="#333" marker-end="url(#arr)" />
<text x="20" y="200" font-weight="bold">Output path (DAC)</text>
<rect x="20" y="210" width="110" height="50" fill="#d4edda" stroke="#333" />
<text x="75" y="232" text-anchor="middle">CPU Tag</text>
<text x="75" y="248" text-anchor="middle">Raw integer</text>
<rect x="165" y="210" width="110" height="50" fill="#d4edda" stroke="#333" />
<text x="220" y="232" text-anchor="middle">Backplane +</text>
<text x="220" y="248" text-anchor="middle">Isolation</text>
<rect x="310" y="210" width="110" height="50" fill="#fff3cd" stroke="#333" />
<text x="365" y="232" text-anchor="middle">DAC</text>
<text x="365" y="248" text-anchor="middle">N-bit to analog</text>
<rect x="455" y="210" width="110" height="50" fill="#e8f0fe" stroke="#333" />
<text x="510" y="232" text-anchor="middle">Output Driver</text>
<text x="510" y="248" text-anchor="middle">V or I stage</text>
<rect x="600" y="210" width="110" height="50" fill="#e8f0fe" stroke="#333" />
<text x="655" y="232" text-anchor="middle">Field Wiring</text>
<text x="655" y="248" text-anchor="middle">Shielded pair</text>
<rect x="745" y="210" width="110" height="50" fill="#e8f0fe" stroke="#333" />
<text x="800" y="232" text-anchor="middle">Actuator</text>
<text x="800" y="248" text-anchor="middle">Valve / VFD</text>
<line x1="130" y1="235" x2="163" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="275" y1="235" x2="308" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="420" y1="235" x2="453" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="565" y1="235" x2="598" y2="235" stroke="#333" marker-end="url(#arr)" />
<line x1="710" y1="235" x2="743" y2="235" stroke="#333" marker-end="url(#arr)" />
</svg>

### Fundamentals of Analog Signals in PLCs

#### Common Signal Types

| Signal Type | Typical Range | Advantages | Limitations |
| --- | --- | --- | --- |
| Current loop | 4–20 mA | Noise-immune, long cable runs, live-zero detects wire break | Requires loop power, shunt resistor at input |
| Current loop (legacy) | 0–20 mA | Simple | No live zero; broken wire indistinguishable from 0 |
| Voltage | 0–10 V, ±10 V | Simple, low cost | Susceptible to noise and voltage drop over distance |
| Voltage | 0–5 V, 1–5 V | Common in older instrumentation | Same as above |
| Thermocouple | mV range (type-dependent) | Direct temperature measurement | Needs cold-junction compensation, linearization |
| RTD | Resistance (e.g., Pt100) | Accurate, stable | Needs excitation current, lead-wire compensation |
| Strain gauge / load cell | mV/V | Force/weight measurement | Needs excitation and very low-noise amplification |

**Key Points**

- **4–20 mA** is the dominant industrial standard. The 4 mA "live zero" allows the PLC to distinguish a true 0% reading from a broken loop (current ≈ 0 mA), which enables out-of-range/wire-break diagnostics.
- Current signals are preferred over long distances because a current loop is largely insensitive to cable resistance and induced voltage noise.
- Thermocouple and RTD modules include dedicated conditioning and linearization; many report values directly in tenths of a degree rather than raw counts.

#### Signal Connection Topologies

- **Single-ended:** each channel measures voltage against a shared common. Cheaper, higher channel density, more susceptible to common-mode noise and ground potential differences.
- **Differential:** each channel uses two inputs and measures their difference, rejecting common-mode noise. Preferred for low-level or noisy environments.
- **Loop-powered (2-wire) transmitter:** power and signal share the same two wires; the PLC or an external supply powers the loop.
- **Externally powered (4-wire) transmitter:** separate power and signal pairs.

### Analog-to-Digital Conversion

#### Core Concepts

**Sampling.** The ADC measures the analog input at discrete time instants. The **sample rate** $f_s$ determines how quickly changes can be tracked.

**Quantization.** The continuous input range is divided into a finite number of discrete levels. An $N$-bit converter yields $2^N$ distinct codes.

**Resolution (LSB size).** The smallest input change the converter can represent:

$$\text{LSB} = \frac{V_{FS}}{2^N}$$

where $V_{FS}$ is the full-scale span. For a unipolar 0–10 V range with a 12-bit converter:

$$\text{LSB} = \frac{10\ \text{V}}{4096} \approx 2.44\ \text{mV}$$

**Quantization error.** Ideal maximum quantization error is $\pm\tfrac{1}{2}\,\text{LSB}$. This is an inherent limit separate from other error sources.

**Dynamic range / ideal SNR.** For an ideal $N$-bit converter with a full-scale sine wave input:

$$\text{SNR}_{\text{ideal}} \approx 6.02N + 1.76\ \text{dB}$$

Real modules achieve fewer **effective number of bits (ENOB)** due to noise and distortion.

#### Nyquist Sampling Theorem and Aliasing

To reconstruct a signal without ambiguity, the sampling frequency must exceed twice the highest frequency component:

$$f_s > 2 f_{max}$$

If not, higher-frequency components fold back into the measured band as false lower-frequency signals (**aliasing**). PLC modules address this with **analog input filters** (an anti-aliasing role) before the ADC.

**Practical note:** In PLC applications, the *effective* update rate is usually limited by the module scan/conversion time and the CPU scan, not only by the ADC chip. Process signals such as temperature change slowly, so aliasing is rarely the dominant problem there; it matters more for vibration or fast-varying signals.

#### Common ADC Architectures

| Architecture | Principle | Speed | Resolution | Typical PLC Use |
| --- | --- | --- | --- | --- |
| Successive Approximation (SAR) | Binary search using an internal DAC and comparator | Medium–fast | 12–16 bit | General-purpose analog input modules |
| Sigma-Delta (ΔΣ) | Oversampling with noise shaping and digital filtering | Slower | 16–24 bit | High-resolution, thermocouple/RTD, load-cell modules |
| Dual-slope integrating | Integrates input over a fixed time, then discharges | Slow | High | Precision, strong 50/60 Hz rejection |
| Flash | Parallel comparators | Very fast | Low (≤8 bit) | Rare in PLC modules; high-speed specialty |

**Key Points**

- **SAR** converters are the workhorse of general-purpose modules and are typically multiplexed across channels.
- **Sigma-delta** converters trade speed for resolution and inherent digital filtering, and are common where line-frequency noise rejection is important. Many sigma-delta modules offer selectable **filter settings** (e.g., 50 Hz vs 60 Hz rejection), where a lower cutoff yields better noise rejection but slower update.

#### Successive Approximation Process

The SAR ADC determines each bit from the most significant bit (MSB) to the least significant bit (LSB) by comparing the input to a trial voltage from an internal DAC.

```mermaid
flowchart TD
    A[Sample and hold captures input Vin] --> B[Set MSB = 1, other bits = 0]
    B --> C[Internal DAC produces trial voltage Vtrial]
    C --> D{Vin >= Vtrial?}
    D -- Yes --> E[Keep current bit = 1]
    D -- No --> F[Clear current bit to 0]
    E --> G{More bits remain?}
    F --> G
    G -- Yes --> H[Move to next lower bit and set it to 1]
    H --> C
    G -- No --> I[Output N-bit digital code]
```

An $N$-bit SAR conversion requires $N$ comparison cycles.

**Example: 4-bit SAR, 0–10 V range, input 6.5 V**

- LSB = 10/16 = 0.625 V
- Trial 1 (MSB, 8 → 5.0 V): 6.5 ≥ 5.0 → keep 1
- Trial 2 (4 → 5.0 + 2.5 = 7.5 V): 6.5 < 7.5 → clear 0
- Trial 3 (2 → 5.0 + 1.25 = 6.25 V): 6.5 ≥ 6.25 → keep 1
- Trial 4 (1 → 6.25 + 0.625 = 6.875 V): 6.5 < 6.875 → clear 0

**Output:** binary `1010` = 10 decimal, representing 10 × 0.625 V = 6.25 V (quantization error of 0.25 V, within one LSB).

#### Multiplexing and Sample-and-Hold

Most PLC analog input modules use one ADC shared among several channels through an **analog multiplexer (MUX)**. A **sample-and-hold (S/H)** circuit freezes the input voltage during conversion.

- Total module update time ≈ (per-channel conversion time) × (number of enabled channels), plus any filter settling time.
- **Disabling unused channels** shortens the update cycle on many modules.
- Some high-end modules use one ADC per channel (simultaneous sampling), which is important when the phase relationship between channels matters.

#### Data Word Formats

Modules present the converted value to the CPU as an integer in a defined format. Typical formats include:

- **Unipolar, right-justified:** e.g., 0–65535 or 0–32767 for 0–10 V or 4–20 mA.
- **Bipolar, signed two's complement:** e.g., −32768 to +32767 for ±10 V.
- **Left-justified:** converter bits occupy the upper bits of a 16-bit word and unused low bits are zero.
- **Engineering-unit or percent-of-range formats:** some modules scale internally.

**Example: Common raw count ranges (vendor-dependent)**

| Vendor Family Style | 4–20 mA Raw Range | ±10 V Raw Range |
| --- | --- | --- |
| Siemens S7 (analog "normalized") | 0 to 27648 (4–20 mA) | −27648 to +27648 |
| Rockwell (Allen-Bradley) 1756/1769 style | Configurable (e.g., 3277–16384 raw for 4–20 mA in one common 0–20 mA/16384 scheme) | Configurable |
| Generic 12-bit right-justified | 0 to 4095 | −2048 to +2047 (signed variants) |

*Behavior varies by vendor, module family, and configuration. Always confirm the raw range in the module's data sheet or hardware configuration.*

### Digital-to-Analog Conversion

#### Core Concepts

The DAC converts an $N$-bit digital code $D$ into an analog output:

$$V_{out} = V_{ref} \cdot \frac{D}{2^N}$$

For a 0–10 V, 12-bit output ($V_{FS} = 10$ V), writing code 2048 produces:

$$V_{out} = 10 \cdot \frac{2048}{4096} = 5.0\ \text{V}$$

The output step size (LSB) is the same as for an ADC: $V_{FS} / 2^N$.

#### Common DAC Architectures

| Architecture | Principle | Notes |
| --- | --- | --- |
| Binary-weighted resistor | Resistors weighted by powers of two sum currents | Simple concept; poor matching at high resolution |
| R-2R ladder | Repeating two-value resistor network | Much better matching; widely used |
| Sigma-delta / PWM with filter | Pulse-density or PWM stream low-pass filtered to analog | Low cost; requires filtering, slower response |
| Current-steering | Switches current sources | High speed |

```mermaid
flowchart LR
    A[CPU writes raw integer to output tag] --> B[Backplane and isolation barrier]
    B --> C[Output register latches code]
    C --> D[DAC converts code to voltage or current]
    D --> E[Output driver amplifier]
    E --> F{Output mode}
    F -- Voltage --> G[0-10 V or plus/minus 10 V to load]
    F -- Current --> H[4-20 mA to load through loop compliance]
```

#### Voltage vs. Current Outputs

- **Voltage outputs** require a minimum load resistance (e.g., ≥1 kΩ typical) to avoid overloading the driver. Long cables introduce voltage drop and noise pickup.
- **Current outputs** must drive within the module's **compliance voltage**. The maximum load resistance is limited:

$$R_{L,max} = \frac{V_{compliance}}{I_{max}}$$

For example, with an assumed 12 V compliance at 20 mA, $R_{L,max} = 600\ \Omega$. An excessive loop resistance (long wire plus multiple series devices) prevents the output from reaching 20 mA.

#### Output Behavior on Fault and STOP

Analog output modules typically provide configurable behavior when the CPU faults, enters STOP/PROGRAM mode, or communication is lost:

- **Hold last value**
- **Go to a defined safe value** (e.g., 0 mA, 4 mA, or a chosen percentage)
- **Zero/minimum output**

**Key Points**

- Choose the fail-state according to the process. A control valve may need to fail closed, open, or hold position; this should match the valve's mechanical fail-safe action and the safety analysis.
- Configure this behavior in the module's hardware configuration. Defaults vary by product.

### Scaling: Between Raw Counts and Engineering Units

The program almost always converts raw integer counts to engineering units (EU) on input, and EU to raw counts on output. Linear scaling uses the two-point line equation.

#### Input Scaling (Counts → EU)

$$EU = EU_{min} + \left(\frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\right)\left(EU_{max} - EU_{min}\right)$$

#### Output Scaling (EU → Counts)

$$Raw = Raw_{min} + \left(\frac{EU - EU_{min}}{EU_{max} - EU_{min}}\right)\left(Raw_{max} - Raw_{min}\right)$$

**Example: Pressure transmitter, 0–250 psi mapped to 4–20 mA, module raw range 0–27648 for 4–20 mA**

Given a raw reading of 13824 (the midpoint):

$$EU = 0 + \left(\frac{13824 - 0}{27648 - 0}\right)(250 - 0) = 125\ \text{psi}$$

The midpoint of the span corresponds to 12 mA, which is 50% of the 4–20 mA range, matching 125 psi.

**Example: Scaling in Structured Text (IEC 61131-3)**

```iecst
// Input scaling: raw counts to engineering units
FUNCTION_BLOCK FB_ScaleIn
VAR_INPUT
    RawIn   : INT;     // raw counts from module
    RawMin  : REAL := 0.0;
    RawMax  : REAL := 27648.0;
    EUMin   : REAL := 0.0;
    EUMax   : REAL := 250.0;
END_VAR
VAR_OUTPUT
    EUOut   : REAL;
    Fault   : BOOL;
END_VAR
VAR
    span    : REAL;
END_VAR

span := RawMax - RawMin;
IF span = 0.0 THEN
    Fault := TRUE;
    EUOut := EUMin;
ELSE
    EUOut := EUMin + ((INT_TO_REAL(RawIn) - RawMin) / span) * (EUMax - EUMin);
    // Optional: flag under/over-range beyond a tolerance
    Fault := (INT_TO_REAL(RawIn) < RawMin - 1382.0) OR
             (INT_TO_REAL(RawIn) > RawMax + 1382.0);
END_IF;
END_FUNCTION_BLOCK
```

**Example: Output scaling with clamping**

```iecst
FUNCTION_BLOCK FB_ScaleOut
VAR_INPUT
    EUIn    : REAL;    // e.g., PID output 0.0 - 100.0 %
    EUMin   : REAL := 0.0;
    EUMax   : REAL := 100.0;
    RawMin  : REAL := 0.0;
    RawMax  : REAL := 27648.0;
END_VAR
VAR_OUTPUT
    RawOut  : INT;
END_VAR
VAR
    clamped : REAL;
    result  : REAL;
END_VAR

clamped := LIMIT(EUMin, EUIn, EUMax);
result  := RawMin + ((clamped - EUMin) / (EUMax - EUMin)) * (RawMax - RawMin);
RawOut  := REAL_TO_INT(result);
END_FUNCTION_BLOCK
```

Many PLC platforms provide built-in scaling instructions (for example, `SCL`/`SCP`, `NORM_X`/`SCALE_X`, `SCALE`), and their exact function names and argument order differ by vendor.

#### Ladder Logic Approach

```plaintext
Rung 1:  Scale raw AI to engineering units
|--[ ALWAYS ON ]--[ SCALE  Src: AI_Raw  RawMin: 0  RawMax: 27648
|                          EUMin: 0.0  EUMax: 250.0  Dest: Pressure_PSI ]--|

Rung 2:  Detect out-of-range / wire-break
|--[ AI_Raw < 1000 ]------------------------------( AI_WireBreak )--|
```

*(The ladder above is a generic illustration. The instruction names and parameters are vendor-specific.)*

#### Non-Linear Sensors

Some signals are not linear with respect to the measured variable:

- **Thermocouples and RTDs:** typically linearized inside the module using standard tables/polynomials.
- **Differential-pressure flow transmitters:** flow is proportional to $\sqrt{\Delta P}$, so a square-root extraction step is often required:

$$Q = Q_{max}\sqrt{\frac{\Delta P}{\Delta P_{max}}}$$

- **Tank level in irregular vessels:** use a strapping table or piecewise-linear interpolation.

### Error Sources and Accuracy

#### Converter Specifications

| Specification | Meaning |
| --- | --- |
| Resolution | Number of bits (e.g., 12, 14, 16) |
| Offset error | Nonzero output when input is at its minimum |
| Gain (span) error | Deviation of the slope from ideal |
| Integral nonlinearity (INL) | Maximum deviation from the ideal straight-line transfer curve |
| Differential nonlinearity (DNL) | Deviation of step widths from 1 LSB; DNL beyond ±1 LSB can produce missing codes |
| Monotonicity | Output never decreases when the input increases |
| Temperature drift | Change of offset/gain with temperature (e.g., ppm/°C) |
| Accuracy | Overall error, usually as % of full scale or % of reading, at a stated temperature |
| Repeatability | Consistency of repeated measurements |
| Conversion time / update time | Time to produce a new value |

**Key Points**

- **Resolution is not accuracy.** A 16-bit module may only be accurate to ±0.1% of full scale, corresponding to about 10–11 effective bits.
- Module accuracy ratings often apply at 25 °C and degrade over the full operating temperature range.
- Total system error includes the **sensor/transmitter error**, wiring, and the module, and is commonly estimated by combining independent errors with a root-sum-square approach:

$$E_{total} = \sqrt{E_{sensor}^2 + E_{module}^2 + E_{other}^2}$$

**Example: Resolution in engineering units**

A 0–250 psi transmitter on a module giving 0–27648 counts across 4–20 mA has an EU resolution per count of:

$$\frac{250\ \text{psi}}{27648} \approx 0.00904\ \text{psi/count}$$

The actual usable resolution is limited by the underlying converter bit depth, which may be lower than the number of counts in the presented range, and by noise.

#### Noise and Interference

- **Electromagnetic interference (EMI)** from VFDs, contactors, and power cables couples into analog wiring.
- **Ground loops** arise when different ground potentials drive current through signal shields or commons.
- **Line-frequency (50/60 Hz) pickup** is common; filter settings on the module can reject it.

Mitigation techniques:

- Use **twisted, shielded pair** cable; terminate the shield at **one end only** (typically at the PLC/panel end) unless the manufacturer specifies otherwise.
- Separate analog cables from power and motor cables; cross them at right angles when crossing is unavoidable.
- Use **isolated** modules or external **signal isolators** to break ground loops.
- Prefer **current** signals and **differential** inputs in noisy environments.
- Enable the module's **input filter** and consider adding **software filtering** (moving average, first-order low-pass).

#### Software Filtering Example

First-order digital low-pass (exponential moving average):

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \quad 0 < \alpha \le 1$$

A smaller $\alpha$ gives heavier filtering and slower response. The approximate time constant for scan time $T_s$ is:

$$\tau \approx \frac{T_s}{\alpha} \quad (\text{for small } \alpha)$$

```iecst
// Exponential moving average filter, executed once per cyclic task
Filtered := Filtered + Alpha * (Measured - Filtered);
```

### Timing: Module Update vs. CPU Scan

Analog values are refreshed asynchronously from the program scan on many platforms:

```mermaid
sequenceDiagram
    participant Field as Field Signal
    participant ADC as Module ADC and MUX
    participant BP as Backplane
    participant CPU as CPU Program Scan
    Field->>ADC: Continuous analog voltage or current
    loop Every module update cycle
        ADC->>ADC: Convert channel 0, 1, 2 ... N
        ADC->>BP: Update input image buffer
    end
    loop Every CPU scan
        BP->>CPU: Input image read at start of scan
        CPU->>CPU: Execute logic using latest available value
        CPU->>BP: Write output image
    end
```

**Key Points**

- The value your logic sees can be stale by up to one module update period plus one CPU scan.
- For fast loops, use a **periodic/cyclic task** with fixed interval so sampling in the PID and filters is deterministic.
- Some platforms support **synchronized** or **isochronous** analog I/O, or dedicated high-speed analog modules, for time-critical applications.
- Total loop delay contributes to control loop phase lag and affects PID tuning limits.

### Module Configuration Checklist

When commissioning an analog channel, verify each item:

1. **Signal type and range:** current vs. voltage; 0–20 mA, 4–20 mA, 0–10 V, ±10 V (via jumpers, DIP switches, or software configuration, depending on the module).
2. **Wiring type:** 2-wire, 3-wire, or 4-wire transmitter; loop power source; single-ended vs. differential.
3. **Data format:** raw counts, scaled, or engineering units; signed or unsigned.
4. **Filter setting:** rejection frequency and update-rate trade-off.
5. **Channel enable/disable:** disable unused channels to speed updates and avoid spurious faults.
6. **Diagnostics:** wire-break, over-range, under-range alarms; short-circuit detection on outputs.
7. **Fail-state (outputs):** hold, safe value, or zero on fault/STOP.
8. **Scaling limits in program:** raw and EU min/max match the transmitter's calibrated range.
9. **Calibration:** module or loop calibration if required (see below).

### Calibration and Verification

- **Loop check:** inject a known simulated signal (e.g., 4, 8, 12, 16, 20 mA using a loop calibrator) at the field end and confirm the PLC value at each point.
- **Output check:** force a known raw value or percentage to an output and measure the resulting mA or V at the actuator end with a calibrated meter.
- **Five-point check** (0, 25, 50, 75, 100% of span) exposes both offset and gain errors and shows nonlinearity.
- Record **as-found** and **as-left** readings for maintenance records.
- Some modules support user calibration of offset and gain; many are factory-calibrated only. Consult the module documentation.

**Example: Five-point check for a 4–20 mA input mapped to 0–100 psi**

| Injected (mA) | Expected (psi) | Reading (psi) | Error (% span) |
| --- | --- | --- | --- |
| 4.00 | 0.0 | 0.1 | +0.1 |
| 8.00 | 25.0 | 25.1 | +0.1 |
| 12.00 | 50.0 | 50.1 | +0.1 |
| 16.00 | 75.0 | 75.1 | +0.1 |
| 20.00 | 100.0 | 100.1 | +0.1 |

A constant +0.1 psi at all points indicates a pure **offset error**, which can be corrected by zero adjustment or a software offset.

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Reading pinned at minimum, raw near 0 with 4–20 mA signal | Wire break, blown loop fuse, missing loop power, reversed polarity | Measure loop current with a meter; check terminals and supply |
| Reading pinned at maximum (over-range) | Transmitter fault, saturation, wrong range configuration, shorted signal | Verify transmitter output; compare module range setting |
| Noisy, jumping value | EMI, poor shield termination, ground loop, unused channel floating | Inspect shielding; enable filter; terminate unused inputs per manual |
| Consistent offset or gain error | Incorrect scaling limits, calibration drift, wrong transmitter range | Perform multi-point check; confirm EU min/max |
| Output does not reach 20 mA | Loop resistance exceeds compliance, supply issue | Measure loop voltage and total resistance |
| Output value differs from commanded | Scaling mismatch, wrong data format, channel mapped incorrectly | Force raw value; measure output |
| Slow response of analog value | Slow filter setting, many channels enabled, heavy software filtering | Review filter and update time settings |
| Values erratic after motor start | VFD noise coupling | Separate cabling; add isolators; verify grounding |

**Key Points**

- Unconnected, unterminated voltage inputs can float and show arbitrary values. Follow the vendor's guidance for terminating or shorting unused channels.
- With 4–20 mA inputs, a raw value substantially below the 4 mA count is a strong wire-break indicator; use this in alarm logic.

### Worked Example: Tank Level Control Loop

**Scenario:** A 0–5 m tank level transmitter outputs 4–20 mA. The PLC analog input module reports 0–27648 counts across 4–20 mA. A PID controller drives a 4–20 mA control valve positioner through an analog output module with the same raw range.

**Step 1: Input scaling.** Raw = 20736.

$$Level = 0 + \frac{20736}{27648}(5 - 0) = 3.75\ \text{m}$$

**Step 2: Corresponding current.**

$$I = 4 + \frac{20736}{27648}(16) = 16\ \text{mA}$$

**Step 3: PID computation.** With setpoint 4.0 m, the PID calculates a required output of 62.5%.

**Step 4: Output scaling.**

$$Raw_{out} = 0 + \frac{62.5}{100}(27648) = 17280$$

**Step 5: DAC conversion.** The module converts 17280 to approximately:

$$I_{out} = 4 + \frac{17280}{27648}(16) = 14\ \text{mA}$$

**Output:** The valve positioner receives 14 mA, corresponding to 62.5% of its travel span.

**Structured Text implementation:**

```iecst
// Cyclic task, e.g., every 100 ms
LevelEU := EUMin + (INT_TO_REAL(AI_Level_Raw) / 27648.0) * (5.0 - EUMin);

// Wire-break and range supervision
LevelFault := (AI_Level_Raw < -1000) OR (AI_Level_Raw > 28500);

IF NOT LevelFault THEN
    PID_Inst(PV := LevelEU, SP := 4.0, OUT => ValvePct);
ELSE
    ValvePct := SafeValvePct;    // defined safe position on fault
END_IF;

AO_Valve_Raw := REAL_TO_INT(LIMIT(0.0, ValvePct, 100.0) / 100.0 * 27648.0);
```

*The raw ranges, tag names, and function block interfaces are illustrative. Actual behavior depends on the PLC platform and module configuration.*

### Advanced Topics

#### Oversampling and Averaging

Averaging $M$ independent samples reduces uncorrelated noise by a factor of about $\sqrt{M}$. Oversampling by a factor of $4^k$ can theoretically add $k$ bits of resolution when noise is suitably random and the signal is adequately dithered. [Inference] Real-world gains depend on the noise characteristics of the specific module and may be smaller than the theoretical value.

#### Ratiometric Measurement

Sensors such as load cells and potentiometers output a signal proportional to their excitation voltage. **Ratiometric** conversion uses the excitation voltage as the ADC reference, so excitation drift cancels out of the measurement.

#### Isolation

Analog modules may provide **channel-to-channel**, **channel-to-backplane**, or **group** isolation. Isolation prevents ground loops and protects the CPU from surges, but isolation ratings and topology vary by module; check the data sheet.

#### HART Over 4–20 mA

The **HART** protocol superimposes a low-amplitude frequency-shift-keyed digital signal on the 4–20 mA loop. This allows configuration and diagnostics without disturbing the analog signal. HART-capable analog modules can read the digital variables; standard modules simply ignore the superimposed signal, although filters and loop conditions should be checked for compatibility.

#### Digital Alternatives

Fieldbus protocols (PROFIBUS PA, FOUNDATION Fieldbus, IO-Link, PROFINET, EtherNet/IP) and smart transmitters can transmit measurements directly as digital values. This moves the ADC into the field device and removes analog-wiring error sources, though device-internal conversion and timing considerations still apply.

#### Safety Considerations

Safety-rated analog modules used in SIL/PL applications include redundant conversion, cross-checking, and diagnostic coverage. Standard analog modules must not be assumed to meet safety-integrity requirements. Consult the applicable functional-safety documentation and standards for the specific application.

### Common Pitfalls

- Assuming the raw count range is 0–65535 or 0–4095 without checking the module documentation.
- Confusing resolution with accuracy.
- Scaling limits that do not match the transmitter's calibrated range.
- Ignoring wire-break detection and out-of-range diagnostics.
- Terminating cable shields at both ends, creating ground loops.
- Placing analog cables alongside VFD output cables.
- Neglecting the module's fail-state configuration for outputs.
- Excessive filtering that slows the control loop response.
- Ignoring loop compliance limits on current outputs with long cabling or multiple series devices.
- Using integer arithmetic for scaling and losing precision through truncation; convert to `REAL` before dividing.

### Conclusion

ADC and DAC conversion are the interface between digital control logic and continuous physical processes. Reliable analog performance depends on choosing the right signal type, understanding resolution, sample timing, and accuracy limits, applying correct scaling with proper range handling, protecting the signal from noise, and configuring diagnostics and output fail-states deliberately. Verified by loop checks and clear documentation, a well-designed analog signal chain gives the PLC a trustworthy view of the process and a predictable means of acting on it.

**Related Topics**

- Analog input scaling and normalization instructions on specific PLC platforms
- Thermocouple and RTD signal conditioning and cold-junction compensation
- PID control implementation and loop tuning
- Signal filtering techniques (moving average, low-pass, median)
- Grounding, shielding, and EMC practices for instrumentation
- HART communication and smart instrumentation
- High-speed counters and pulse-train I/O
- Safety-rated analog I/O and functional safety
- Loop calibration procedures and instrument maintenance