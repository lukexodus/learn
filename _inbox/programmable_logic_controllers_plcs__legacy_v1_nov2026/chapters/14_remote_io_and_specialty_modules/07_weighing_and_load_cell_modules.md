## Weighing and Load Cell Modules


### Overview

A **weighing module** (also called a load cell module, weigh module, or weighing electronics) is a PLC I/O or technology module that powers one or more **load cells**, measures their very small analog output, and converts it into a stable weight value. A **load cell** is a force transducer that converts mechanical load into an electrical signal, most commonly using strain gauges bonded to a deformable metal element.

A standard analog input module cannot do this job well. A typical load cell produces only a few millivolts at full load, so the signal needs a precision excitation supply, a low-noise high-resolution analog-to-digital converter, filtering, and calibration functions. Weighing modules provide these, plus tare, zero, span, and often legal-for-trade features.

**Key Points**

- Strain-gauge load cells output a **ratiometric** signal, typically expressed in mV/V (for example 2 mV/V), meaning the output at full load is proportional to the excitation voltage.
- A weighing module supplies excitation, measures the millivolt signal with a high-resolution ADC, filters it, and scales it to weight.
- Calibration (zero and span) and tare are mandatory steps that define the relationship between signal and weight.
- Wiring (4-wire versus 6-wire), cable shielding, junction boxes, and mechanical installation affect accuracy at least as much as the electronics.
- Applications include tank and hopper weighing, batching, checkweighing, platform scales, and force or tension measurement.
- Behavior, limits, data formats, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual.

### Load Cell Fundamentals

#### Strain Gauge Principle

A strain gauge is a thin foil resistor whose resistance changes when it is stretched or compressed. The fractional resistance change is proportional to strain:

$$\frac{\Delta R}{R} = GF \cdot \varepsilon$$

where $GF$ is the gauge factor (about 2 for common metal-foil gauges) and $\varepsilon$ is strain.

Four gauges are connected as a **Wheatstone bridge**. Two gauges go into tension and two into compression as the element bends, so the bridge unbalance is maximized and temperature effects largely cancel. The bridge output voltage for a given excitation $V_{ex}$ is:

$$V_{out} = V_{ex} \cdot S \cdot \frac{F}{F_{rated}}$$

where $S$ is the rated sensitivity (output) in V/V (for example 0.002 for 2 mV/V), $F$ is the applied load, and $F_{rated}$ is the rated capacity.

**Example**

A 5000 kg load cell with a 2.0 mV/V rated output is excited at 10 V.

- Full-scale signal: $10 \cdot 0.002 = 0.020\ \text{V} = 20\ \text{mV}$
- At 1250 kg (25% of capacity): $20 \cdot 0.25 = 5\ \text{mV}$
- If the application needs a resolution of 1 kg out of 5000 kg, one count is $\frac{20\ \text{mV}}{5000} = 4\ \mu\text{V}$ of signal.

This microvolt-level signal is why dedicated electronics are required.

(svg_diagram) Wheatstone bridge of a strain-gauge load cell:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Load Cell Wheatstone Bridge (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" />
<text x="350" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Load Cell Wheatstone Bridge (svg_diagram)</text>
<polygon points="350,60 470,180 350,300 230,180" fill="none" stroke="#1e3a8a" stroke-width="3" />
<rect x="388" y="98" width="46" height="22" transform="rotate(45 411 109)" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<rect x="388" y="240" width="46" height="22" transform="rotate(-45 411 251)" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<rect x="266" y="240" width="46" height="22" transform="rotate(45 289 251)" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<rect x="266" y="98" width="46" height="22" transform="rotate(-45 289 109)" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="440" y="100" font-family="Arial, sans-serif" font-size="12" fill="#111111">R1 (tension)</text>
<text x="440" y="270" font-family="Arial, sans-serif" font-size="12" fill="#111111">R2 (compression)</text>
<text x="160" y="270" font-family="Arial, sans-serif" font-size="12" fill="#111111">R3 (tension)</text>
<text x="150" y="100" font-family="Arial, sans-serif" font-size="12" fill="#111111">R4 (compression)</text>
<circle cx="350" cy="60" r="6" fill="#991b1b" />
<text x="350" y="50" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">EXC+</text>
<circle cx="350" cy="300" r="6" fill="#111111" />
<text x="350" y="320" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">EXC-</text>
<circle cx="230" cy="180" r="6" fill="#1e3a8a" />
<text x="215" y="184" font-family="Arial, sans-serif" font-size="12" text-anchor="end" fill="#111111">SIG-</text>
<circle cx="470" cy="180" r="6" fill="#166534" />
<text x="485" y="184" font-family="Arial, sans-serif" font-size="12" fill="#111111">SIG+</text>
</svg>

#### Load Cell Types

| Type | Description | Typical use |
| --- | --- | --- |
| Shear beam | Bending beam sensing shear strain, single or double ended | Platform scales, tank and hopper weighing |
| Compression (canister) | Column or canister under compressive load | Large tanks, silos, truck scales |
| Bending beam | Beam with strain gauges at the bending region | Small platforms, bench scales |
| Single-point (platform) | Tolerates off-center loading | Retail and bench scales, packaging |
| S-type (Z-type) | Tension or compression, S-shaped | Hanging scales, tension measurement |
| Tension link / load pin | Measures tension or shear in a pin or link | Cranes, hoists |
| Torque and multi-axis cells | Measure torque or multiple force components | Test rigs |
| Digital load cell | Built-in ADC and microcontroller with a serial or fieldbus output | Systems needing long cable runs or diagnostics |

#### Key Load Cell Specifications

| Specification | Meaning |
| --- | --- |
| Rated capacity $E_{max}$ | Maximum load the cell is designed to measure |
| Rated output (sensitivity) | Output at capacity, mV/V |
| Safe overload | Load that can be applied without permanent change (often 150% of capacity) |
| Ultimate overload | Load that risks structural failure (often 200% or more) |
| Non-linearity / hysteresis / repeatability | Accuracy contributions, usually given as % of rated output |
| Creep | Output drift under constant load over time |
| Temperature effect on zero and span | Output change per degree Celsius |
| Input and output resistance | Typically 350 ohm or 700 ohm input resistance for analog cells |
| Recommended excitation | Often 5 to 15 V DC |
| Accuracy class | For legal-for-trade, classes such as OIML C3 or NTEP III [classification applies to certified systems] |
| Ingress protection and material | Stainless steel, hermetically sealed, ATEX variants |

### Weighing Module Architecture

| Block | Function |
| --- | --- |
| Excitation supply | Stable, low-noise DC voltage (commonly 5 V) to the bridge |
| Sense inputs | Measure the voltage that actually reaches the bridge (6-wire connection) |
| Signal input | Differential, low-noise, high-gain amplifier |
| ADC | High-resolution (often 24-bit sigma-delta), with selectable conversion rate |
| Digital filter | Averaging, low-pass, notch (mains frequency), and vibration filters |
| Calibration and scaling | Converts ADC counts into weight using stored zero and span values |
| Non-volatile memory | Stores calibration, tare, and parameters |
| Backplane or fieldbus interface | Exchanges weight and status data with the PLC |
| Digital inputs and outputs | Optional, used for fast setpoint switching, tare input, and zero input |
| Isolation | Protects the electronics and prevents ground loops |

Some modules also provide **setpoint comparators** with hardware outputs, which allow a fast cutoff at a target weight independent of the PLC scan.

### Wiring and Installation

#### 4-Wire and 6-Wire Connections

- **4-wire:** two excitation wires and two signal wires. The cable resistance reduces the excitation voltage that reaches the bridge, so the output changes with cable temperature and length.
- **6-wire:** adds two **sense** wires that return the actual bridge excitation voltage to the module. The module compensates for the cable voltage drop, which improves accuracy for long cables or temperature variation.

Because the output is ratiometric, the module measures the signal relative to the (sensed) excitation:

$$\text{ratio} = \frac{V_{sig}}{V_{sense}}$$

**Example**

Each excitation lead has 5 ohm of resistance. The bridge has 350 ohm input resistance and the module supplies 10 V.

- Total series resistance: $2 \cdot 5 = 10\ \Omega$
- Voltage reaching the bridge: $10 \cdot \frac{350}{350 + 10} \approx 9.72\ \text{V}$
- Error in the (uncompensated) 4-wire case: $\frac{10 - 9.72}{10} \approx 2.8\%$
- With 6-wire sensing, the module measures about 9.72 V and the ratiometric result is largely unaffected.

If the lead resistance changes with temperature, the 4-wire error also changes over time.

#### Multiple Load Cells and Junction Boxes

Multi-cell systems (for example a tank on three or four load cells) connect the cells in **parallel** at a junction box, so the module sees a single summed signal. The junction box contains trim potentiometers or fixed resistors to balance the cell outputs, called **corner adjustment** or **corner trimming**.

For $n$ identical cells in parallel, the bridge input resistance seen by the module is:

$$R_{in,total} = \frac{R_{in}}{n}$$

**Example**

Four 350 ohm cells at 10 V excitation.

- Combined input resistance: $\frac{350}{4} = 87.5\ \Omega$
- Excitation current: $\frac{10}{87.5} \approx 114\ \text{mA}$

Check the module's maximum excitation current. Most modules specify a minimum bridge resistance and a maximum number of 350 ohm cells (commonly four to eight) [product-specific].

The module's signal is the average of the cell outputs, so the effective sensitivity (mV/V) is that of one cell, and the capacity is the sum of the cell capacities:

$$E_{total} = n \cdot E_{cell}$$

Digital systems that read each cell separately with its own ADC avoid trimming and allow per-cell diagnostics.

(svg_diagram) Four-cell tank weighing layout:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 300" width="860" height="300" role="img">
<title>Tank Weighing With Four Load Cells (svg_diagram)</title>
<rect x="0" y="0" width="860" height="300" fill="#ffffff" />
<text x="430" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Tank Weighing With Four Load Cells (svg_diagram)</text>
<rect x="60" y="50" width="200" height="110" rx="10" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="160" y="110" font-family="Arial, sans-serif" font-size="14" text-anchor="middle" fill="#111111">Tank / hopper</text>
<rect x="70" y="170" width="30" height="26" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<rect x="115" y="170" width="30" height="26" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<rect x="175" y="170" width="30" height="26" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<rect x="220" y="170" width="30" height="26" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="160" y="214" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Load cells 1 to 4</text>
<line x1="85" y1="196" x2="85" y2="240" stroke="#111111" stroke-width="2" />
<line x1="130" y1="196" x2="130" y2="240" stroke="#111111" stroke-width="2" />
<line x1="190" y1="196" x2="190" y2="240" stroke="#111111" stroke-width="2" />
<line x1="235" y1="196" x2="235" y2="240" stroke="#111111" stroke-width="2" />
<line x1="85" y1="240" x2="235" y2="240" stroke="#111111" stroke-width="2" />
<line x1="160" y1="240" x2="320" y2="240" stroke="#111111" stroke-width="2" />
<rect x="320" y="215" width="140" height="50" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="390" y="238" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Junction box</text>
<text x="390" y="254" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">sums and trims</text>
<line x1="460" y1="240" x2="520" y2="240" stroke="#111111" stroke-width="2" />
<text x="490" y="232" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">6-wire</text>
<rect x="520" y="215" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="595" y="238" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Weighing module</text>
<text x="595" y="254" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">excitation, ADC, filter</text>
<line x1="670" y1="240" x2="720" y2="240" stroke="#111111" stroke-width="2" />
<rect x="720" y="215" width="110" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="775" y="238" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">PLC</text>
<text x="775" y="254" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">weight, status</text>
</svg>

#### Cable and Grounding Practice

- Use shielded multi-core load cell cable, and keep it separate from power and motor cables.
- Avoid splicing cables. Where extension is needed, use a junction box or a 6-wire connection with sense lines.
- Connect the shield according to the manufacturer's scheme, commonly at the module end or the junction box.
- Do not shorten or cut load cell cables carelessly, because cable resistance is part of the factory trimming on some cells.
- Protect against moisture ingress at connectors and junction boxes.
- Protect load cells from welding currents and lightning with proper grounding paths, and bypass the cells with a heavy ground strap when welding on or near the vessel.

#### Mechanical Installation

Mechanical errors are often larger than electrical errors.

- Mount cells level, with load applied along the sensitive axis, using the manufacturer's mounting hardware (for example load buttons or self-aligning mounts).
- Use flexible pipe connections, and keep rigid piping, conduits, and cables from carrying part of the load.
- Provide check rods or stops that limit lateral movement and uplift without bearing normal load.
- Keep the structure rigid and level, since a soft base causes drift and uneven load sharing.
- Avoid wind, vibration, and thermal gradients where possible, or shield the weighing structure.

### Signal Processing and Scaling

#### Resolution and Noise

A 24-bit ADC has a theoretical range of $2^{24} = 16{,}777{,}216$ counts, but **effective** resolution is far lower because of noise.

$$N_{eff} = \log_2\left(\frac{\text{signal range}}{\text{peak-to-peak noise}}\right)$$

The count resolution is limited by electrical noise, mechanical vibration, and the conversion rate. Slower conversion rates give lower noise but a slower response.

**Example**

A module has a measuring range of $\pm 20\ \text{mV}$ and a peak-to-peak noise of 0.3 µV at a 10 Hz update rate.

- Range: $40\ \text{mV}$ = $40{,}000\ \mu\text{V}$
- Noise-free counts: $\frac{40{,}000}{0.3} \approx 133{,}000$
- Effective resolution: $\log_2(133{,}000) \approx 17.0\ \text{bits}$

With a 20 mV full-scale signal and a 0.3 µV noise floor, about $\frac{20}{0.0003} \approx 66{,}700$ stable counts are available across the load cell's full span. These figures are illustrative, since actual noise performance depends on the module and update rate.

#### Filtering

| Filter | Purpose | Trade-off |
| --- | --- | --- |
| Averaging (moving average) | Reduces random noise | Slower response |
| Low-pass (IIR, cutoff frequency) | Suppresses vibration and process noise | Phase lag, slower step response |
| Notch (50 or 60 Hz) | Removes mains-frequency interference | Applies at specific frequencies |
| Median or outlier rejection | Removes spikes | May hide short real events |
| Motion detection / stability filter | Flags when the weight is stable | Needed for tare, zero, and checkweigh decisions |
| Adaptive filtering | Applies stronger filtering when stable, lighter filtering when changing | Behavior is vendor-specific |

For dynamic weighing (checkweighers, filling machines), the filter must be fast enough to produce a value within the available measurement window, so the trade-off between speed and accuracy is explicit.

#### Zero, Tare, and Span

| Term | Meaning |
| --- | --- |
| Zero (dead load) | Reading with the empty scale, which includes the weight of the vessel or platform |
| Tare | A subtracted value used to display net weight, for example the weight of a container |
| Gross weight | Total weight on the scale |
| Net weight | Gross minus tare |
| Span | The scale factor that relates signal to weight |
| Initial zero range / zero tracking | Automatic correction of small zero drifts, used in many commercial scales |

$$W_{net} = W_{gross} - W_{tare}$$

The module converts the filtered signal to weight using a two-point linear relationship:

$$W = W_{cal} \cdot \frac{S - S_{zero}}{S_{cal} - S_{zero}}$$

where $S$ is the present signal (or ADC count), $S_{zero}$ is the signal at zero load, $S_{cal}$ is the signal at the known calibration weight, and $W_{cal}$ is the calibration weight.

### Calibration

Calibration establishes zero and span.

#### Methods

| Method | Description | Accuracy |
| --- | --- | --- |
| **Test-weight (live) calibration** | Apply certified weights and record the signal | Best accuracy |
| **Theoretical (electronic) calibration** | Compute span from the load cell rated output (mV/V), capacity, and installed dead load, with no weights | Lower accuracy, depends on mechanical effects and cell tolerances |
| **Material substitution** | Use a known quantity of the process material or a reference weighed on another certified scale | Good where large test weights are impractical |
| **Linearization (multi-point)** | Calibrate at several loads to correct non-linearity | Improves accuracy across the range |

**Example: Theoretical Calibration**

A tank is supported by four 2500 kg cells, each rated 2.000 mV/V, with 10 V excitation. The nominal capacity is $4 \cdot 2500 = 10{,}000\ \text{kg}$.

- Full-scale signal: $10 \cdot 0.002 = 20\ \text{mV}$ (equivalent to 2.000 mV/V)
- If the module's input is set to 2.000 mV/V for a capacity of 10,000 kg, the scale factor is $\frac{10{,}000\ \text{kg}}{2.000\ \text{mV/V}} = 5000\ \text{kg per mV/V}$.
- If the dead load of the empty tank is 3000 kg, the signal at dead load is $\frac{3000}{10{,}000} \cdot 2.000 = 0.6\ \text{mV/V}$. If the module is zeroed at this state, the measuring range for the product is $10{,}000 - 3000 = 7000\ \text{kg}$ before the cells reach their rated capacity.

Real systems are not ideal. Cell tolerance, mounting, piping forces, and trimming errors mean that theoretical calibration is generally treated as an approximation, and a live test with known weights verifies it.

**Example: Two-Point Test-Weight Calibration**

1. Empty the scale and wait for a stable reading, then **zero** the scale. The module records $S_{zero}$.
2. Apply a known weight of 2000 kg. After stability, enter 2000.0 as the calibration weight. The module records $S_{cal}$ and computes the span.
3. Remove the weight and confirm that the display returns to zero within the specified tolerance.
4. Apply intermediate weights (for example 500, 1000, 1500 kg) and check the linearity and the corner (load position) error.
5. Record all values, store the calibration, and protect it from unauthorized change.

**Corner (shift) test:** place the same test weight on each support point in turn, and compare the readings. Differences show unequal cell trimming or mechanical problems.

#### Calibration Security

Calibration data and parameters affect measurement accuracy and, in trade applications, legal compliance.

- Use a **calibration switch**, seal, password, or lock-bit that must be set to change legally relevant parameters.
- Keep an audit trail, including date, user, and a parameter checksum, where required.
- Back up the calibration data and the module parameters to the project and to an external record.

### Legal-for-Trade Considerations

Where weight values are used to determine price, charges, or legal quantities, the weighing system generally has to be approved and verified by the relevant authority (for example under OIML R76 and R51 recommendations, or NTEP in the United States, or similar national schemes) [requirements depend on jurisdiction].

Typical requirements include:

- Approved modules and load cells, with certified accuracy classes and a minimum verification interval.
- Defined resolution, stability criteria, and zero or tare behavior.
- Sealing of calibration parameters.
- Restrictions on how weight data is displayed and recorded.

Whether a PLC-based weighing module can be used in a legal-for-trade system depends on the product's certification and the way it is applied. Always confirm with the manufacturer and the local weights-and-measures authority.

### PLC Interface

#### Process Data

| Direction | Typical content |
| --- | --- |
| Inputs to PLC | Gross weight, net weight, tare value, raw ADC value or mV/V, stability (motion) flag, zero flag, over-range and under-range flags, setpoint comparator states, diagnostic and error codes, calibration status |
| Outputs from PLC | Command bits (tare, clear tare, zero, start calibration, store calibration), setpoint and hysteresis values, filter selection, output enable, parameter write requests |

The weight value is generally provided as a 32-bit integer in the unit of the minimum display increment, or as a scaled real value. The data format, scaling, and decimal position differ between modules.

**Command handshake:** commands such as tare or zero normally use a request/acknowledge or edge-triggered scheme, and only execute when the weight is stable. The program must wait for the confirmation, and must not issue a tare command during motion.

**Fieldbus-based weighing:** digital load cells and weighing transmitters may connect directly through PROFINET, EtherNet/IP, PROFIBUS, Modbus, or similar networks. In these cases the PLC reads weight from the process image like any other device, and calibration is performed with the device's own tool or web page.

#### Weight Units and Scaling in the PLC

If the module reports an integer count with a decimal-point setting, the program must convert it correctly.

$$W_{real} = \frac{W_{int}}{10^{d}}$$

where $d$ is the number of decimal places.

**Example: Structured Text for Stable Net Weight and Tare**

The function block below converts an integer weight to engineering units, detects stability over a time window, and generates a tare command only when the scale is stable. Variable names are illustrative. The source of the weight, stability, and command bits depends on the platform and module.

```pascal
FUNCTION_BLOCK FB_WeighInterface
VAR_INPUT
    RawWeight      : DINT;          // weight from module (integer increments)
    DecimalPlaces  : INT := 1;      // module-reported decimal position
    MotionFlag     : BOOL;          // TRUE = module reports motion (unstable)
    TareRequest    : BOOL;          // operator or sequence request
    TareAck        : BOOL;          // module acknowledge of tare command
    StableTime     : TIME := T#2S;  // minimum stable time before accepting
    WeightOK       : BOOL;          // module health (no fault, no over-range)
END_VAR
VAR_OUTPUT
    Weight         : REAL;          // weight in engineering units
    Stable         : BOOL;
    TareCmd        : BOOL;          // command bit to the module
    TareDone       : BOOL;
    TareTimeout    : BOOL;
END_VAR
VAR
    tStable        : TON;
    rtTare         : R_TRIG;
    tTareWatch     : TON;
    Scale          : REAL;
    TareBusy       : BOOL;
    i              : INT;
END_VAR

// Scale factor from decimal places (limited range for illustration)
Scale := 1.0;
FOR i := 1 TO DecimalPlaces DO
    Scale := Scale * 10.0;
END_FOR;

IF WeightOK THEN
    Weight := DINT_TO_REAL(RawWeight) / Scale;
END_IF;

// Stability: module motion flag must stay low for StableTime
tStable(IN := WeightOK AND NOT MotionFlag, PT := StableTime);
Stable := tStable.Q;

// Tare command only when stable
rtTare(CLK := TareRequest);

IF rtTare.Q AND Stable AND NOT TareBusy THEN
    TareCmd     := TRUE;
    TareBusy    := TRUE;
    TareDone    := FALSE;
    TareTimeout := FALSE;
END_IF;

tTareWatch(IN := TareBusy, PT := T#2S);

IF TareBusy THEN
    IF TareAck THEN
        TareCmd  := FALSE;
        TareBusy := FALSE;
        TareDone := TRUE;
    ELSIF tTareWatch.Q THEN
        TareCmd     := FALSE;
        TareBusy    := FALSE;
        TareTimeout := TRUE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The command and acknowledgment bit semantics, the timing of the acknowledgment, and the way the module defines "stable" differ between products. Many modules refuse a tare command during motion, and some require the command bit to be cleared before the next command is accepted.

### Batching and Process Weighing

#### Fill (Loss-in-Weight and Gain-in-Weight)

| Mode | Description | Use |
| --- | --- | --- |
| **Gain-in-weight (filling)** | Material is added to a weigh vessel, and the weight increases to a setpoint | Batching, formulation, packing |
| **Loss-in-weight** | Material is discharged from a feeder or hopper, and the weight loss rate defines the feed rate | Continuous dosing and feeders |
| **Checkweighing** | Items on a moving belt are weighed dynamically and sorted against limits | Packaging inspection |
| **Tank inventory** | Level and quantity from total weight | Silos and tanks |
| **Force/tension monitoring** | Peak or continuous force from load cells | Presses, web tension |

#### Batching With In-Flight Compensation

Closing a feed valve takes time, and material already in the air or in the pipe continues to arrive. The cutoff setpoint is therefore set below the target weight:

$$W_{cutoff} = W_{target} - W_{inflight}$$

$W_{inflight}$ combines the material in the stream and the valve closing delay, and it varies with feed rate. A typical routine uses **fast feed**, then **slow (dribble) feed** near the target to improve accuracy, then closes the valve.

**Example**

Target: 100.0 kg.

- Fast feed until 90.0 kg, then dribble to the cutoff.
- Measured in-flight weight at the dribble rate: 0.15 kg.
- Cutoff setpoint: $100.0 - 0.15 = 99.85\ \text{kg}$.
- After the valve closes, wait for stability and record the final weight. If the final weight is 100.04 kg, the in-flight value is updated to 0.19 kg for the next batch (self-learning or *auto-tuning* of the in-flight value) [implementation is vendor- or program-specific].

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> TareScale : "start batch"
    TareScale --> FastFeed : "tare done, stable"
    FastFeed --> SlowFeed : "weight >= fast cutoff"
    SlowFeed --> Settling : "weight >= cutoff setpoint"
    Settling --> Verify : "stable"
    Verify --> Discharge : "within tolerance"
    Verify --> Alarm : "outside tolerance"
    Discharge --> Idle : "empty, zero check done"
    Alarm --> Idle : "operator reset"
```

**Example: Batch Controller (Structured Text)**

```pascal
PROGRAM Batcher
VAR
    Step           : INT := 0;
    StartCmd       : BOOL;
    Weight         : REAL;        // net weight from the weighing interface
    Stable         : BOOL;
    Target         : REAL := 100.0;
    FastCutoff     : REAL := 90.0;
    InFlight       : REAL := 0.15;
    Tol            : REAL := 0.20;
    FeedFast       : BOOL;
    FeedSlow       : BOOL;
    Discharge      : BOOL;
    TareRequest    : BOOL;
    TareDone       : BOOL;
    BatchOK        : BOOL;
    BatchAlarm     : BOOL;
    FinalWeight    : REAL;
    tSettle        : TON;
    tTimeout       : TON;
END_VAR

tTimeout(IN := (Step >= 10 AND Step <= 30), PT := T#10M);

CASE Step OF
    0:  // idle
        FeedFast := FALSE; FeedSlow := FALSE; Discharge := FALSE;
        TareRequest := FALSE;
        IF StartCmd THEN
            BatchOK := FALSE; BatchAlarm := FALSE;
            Step := 5;
        END_IF;

    5:  // tare once the scale is stable
        IF Stable THEN
            TareRequest := TRUE;
            IF TareDone THEN
                TareRequest := FALSE;
                Step := 10;
            END_IF;
        END_IF;

    10: // fast feed
        FeedFast := TRUE; FeedSlow := FALSE;
        IF Weight >= FastCutoff THEN
            FeedFast := FALSE;
            Step := 20;
        END_IF;

    20: // slow (dribble) feed
        FeedSlow := TRUE;
        IF Weight >= (Target - InFlight) THEN
            FeedSlow := FALSE;
            Step := 25;
        END_IF;

    25: // wait for the stream to settle and the weight to stabilize
        tSettle(IN := TRUE, PT := T#1500MS);
        IF tSettle.Q AND Stable THEN
            tSettle(IN := FALSE);
            FinalWeight := Weight;
            IF ABS(FinalWeight - Target) <= Tol THEN
                BatchOK := TRUE;
            ELSE
                BatchAlarm := TRUE;
            END_IF;
            Step := 30;
        END_IF;

    30: // hold for result handling (discharge sequence not shown)
        IF BatchOK OR BatchAlarm THEN
            Step := 0;
        END_IF;
END_CASE;

// Fault handling: timeout closes all feeds
IF tTimeout.Q THEN
    FeedFast := FALSE; FeedSlow := FALSE;
    BatchAlarm := TRUE;
    Step := 0;
END_IF;
END_PROGRAM
```

The program is simplified. It omits discharge, interlocks, valve feedback, over-weight protection independent of the PLC, and recipe handling. For speed-critical cutoffs, use the module's hardware setpoint outputs, because scan time and network delay add uncertainty to the cutoff moment.

### Dynamic and Checkweighing

Dynamic weighing measures a moving item. The module must capture the weight during the short interval when the item is fully on the platform.

$$t_{window} = \frac{L_{platform} - L_{item}}{v_{belt}}$$

**Example**

A platform is 400 mm long, the item is 150 mm long, and the belt speed is 1.0 m/s.

- $t_{window} = \frac{0.400 - 0.150}{1.0} = 0.25\ \text{s}$
- At a 250 ms window and a module update rate of 200 Hz, about 50 samples are available for averaging.

Accuracy depends on mechanical vibration, belt dynamics, and filter settings. The weighing module normally provides a **triggered measurement** mode that starts the sample window from a photoelectric sensor. The result is then evaluated against the target, with accept, under, and over limits. For high throughput, the reject decision and actuator timing must be synchronized with the product position, using a tracking or shift-register approach.

### Accuracy and Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Electrical noise and EMI | Unstable reading | Shielded cable, good grounding, 6-wire connection, noise filter |
| Temperature changes (cell, cable, electronics) | Zero and span drift | Temperature-compensated cells, shade the structure, use zero tracking where permitted |
| Creep and hysteresis | Slow drift under constant load, load history effects | Use quality cells, and allow stabilization time |
| Non-linearity | Error across the range | Multi-point calibration or linearization |
| Corner (off-center) error | Different readings by load position | Corner trim, correct mounting |
| Mechanical interference | Piping, hoses, and cables carrying part of the load | Flexible connectors, free-hanging cables |
| Wind, vibration, and air currents | Noise and offset | Shields, filtering, rigid base |
| Moisture and corrosion | Leakage, drift, damage | Sealed cells, sealed junction boxes, drip loops |
| Load cell overload | Permanent offset or damage | Mechanical stops, overload protection, monitoring of peak load |
| Incorrect wiring or damaged cable | Wrong or noisy signal | Check the colors, shield, and continuity |
| Gravity and buoyancy variations | Small systematic error | Calibrate in place with test weights |
| Material build-up | Zero shift | Clean periodically, re-zero where permitted |

**Resolution and Accuracy**

Resolution (the smallest displayed or reported step) is not the same as accuracy. A module that resolves 1 part in 100,000 can still have a system accuracy of only 1 part in 2000 because of mechanical and cell errors.

**Combined error estimate** (assuming independent random errors):

$$\varepsilon_{total} = \sqrt{\varepsilon_{1}^{2} + \varepsilon_{2}^{2} + \cdots + \varepsilon_{n}^{2}}$$

**Example**

Independent contributions of 0.02% (cell non-linearity), 0.03% (temperature effect), 0.04% (module accuracy), and 0.05% (mechanical effects):

$$\varepsilon_{total} = \sqrt{0.02^2 + 0.03^2 + 0.04^2 + 0.05^2} = \sqrt{0.0004 + 0.0009 + 0.0016 + 0.0025} = \sqrt{0.0054} \approx 0.073\%$$

This is the root-sum-square method, which assumes the errors are independent and random. Systematic errors may add directly.

### Diagnostics

Typical diagnostic conditions:

- **Over-range or under-range** of the signal or the ADC
- **Load cell wire break** or open circuit (including broken sense or signal lines)
- **Short circuit** or excessive load on the excitation supply
- **Excitation or sense voltage out of range**
- **Calibration data invalid or checksum error**
- **Zero drift beyond limits** (zero deviation monitoring)
- **Unstable signal or excessive noise**
- **Individual cell fault** (in systems with digital cells or per-cell measurement)
- **Communication or parameter error**

Reporting uses status bits and error codes in the process image, PLC diagnostic alarms, module LEDs, and the vendor tool. Some systems provide **load cell diagnostics** that compare the individual cell signals or monitor their output for drift, so a failing cell can be found without removing the load.

**Fail-safe behavior:** on loss of communication or module fault, the weight value can be flagged invalid, held, or set to a safe value. The PLC logic must not continue filling or dosing based on an invalid weight, and the independent high-level protection (for example an overfill switch) should remain active, since overfilling can have safety, environmental, or financial consequences.

### Commissioning Workflow

```mermaid
flowchart TD
    A["Mechanical installation: mounts, check rods, flexible piping"] --> B["Wire cells, junction box, shield, 6-wire sense"]
    B --> C["Check cell and cable resistance and insulation"]
    C --> D["Configure module: cell sensitivity, capacity, resolution, units"]
    D --> E["Set filters and update rate"]
    E --> F["Zero the empty scale"]
    F --> G["Apply test weights, perform span calibration"]
    G --> H["Check linearity and corner shift"]
    H --> I{"Within specification?"}
    I -- "No" --> J["Adjust trimming, check mechanics and wiring"]
    J --> F
    I -- "Yes" --> K["Test tare, zero, stability, and setpoint outputs"]
    K --> L["Test fault and power-loss behavior"]
    L --> M["Seal or lock calibration, document, back up parameters"]
```

**Example: Pre-Commissioning Electrical Checks**

1. Disconnect the load cell cable from the module and measure the resistance across the excitation pair and across the signal pair. Compare with the cell data sheet (for example about 350 ohm input and 350 ohm output, with differences for parallel junction boxes).
2. Measure the insulation resistance between the cable conductors and the shield or ground, using a low-voltage test where the cell manufacturer allows it (usually well above 1000 megohm for healthy cells and cables).
3. With the cells unloaded and connected, measure the unbalanced zero signal in mV at the module input, and check that it is within the cell's zero-balance specification.
4. Apply a known load and check that the signal moves in the right direction and by approximately the expected amount.

Use only the test voltage and method recommended by the cell manufacturer, because some tests can damage the cell.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Reading drifts continuously | Temperature change, moisture in the junction box or cable, cell creep, mechanical binding | Check the cable and junction box, check for mechanical friction or build-up |
| Reading is unstable or noisy | EMI, poor grounding, vibration, damaged cable, filter too light | Check shielding and routing, increase filtering, check mechanical stability |
| Weight is negative or moves the wrong way | Signal wires reversed, wrong polarity, wrong cell orientation | Swap the signal pair, and check the cell arrow and mounting direction |
| Reading is zero or does not change | Open circuit, missing excitation, load path bypassed by piping or supports | Check the excitation voltage, continuity, and mechanical load path |
| Wrong span after calibration | Wrong cell capacity or mV/V entry, wrong test weight value, mechanical bypass | Re-enter the data, repeat the test with verified weights |
| Large corner (shift) error | Unbalanced cells, uneven support, piping force | Trim at the junction box and check the mechanics |
| Overload or over-range alarm | Load exceeds capacity, wrong range setting, shorted wiring | Check the load, range, and wiring |
| Tare or zero command rejected | Scale in motion, outside the allowed range, calibration switch locked | Wait for stability, check the range, and check the lock state |
| Reading jumps after valves or pumps start | Vibration, electrical interference, pipe forces | Add filtering, flexible connectors, isolate the noise source |
| Batch weights vary | Variable in-flight material, valve timing, feed rate changes, unstable measurement | Use dribble feed, learn the in-flight value, and wait for stability before the result |
| Calibration lost after power cycle | Calibration not stored, memory error | Store the calibration according to the module procedure and check the memory diagnostics |
| Weight changes when a welding or heavy load machine runs nearby | Stray current through the cells | Bypass the cells with a ground strap, and check the earthing |

### Selection Checklist

- Number of load cells and the total sensor capacity, with the correct mV/V and input resistance supported.
- Excitation voltage and current capability, including the number of 350 ohm cells the module can drive.
- 4-wire or 6-wire connection support.
- ADC resolution, noise performance, update rate, and filter options.
- Required accuracy class and whether legal-for-trade approval is needed.
- Interface to the PLC: backplane, fieldbus, or serial, with the process data layout and function block support.
- Setpoint comparators and fast outputs for batching.
- Calibration functions, including theoretical calibration, test-weight calibration, and linearization.
- Calibration lock or seal capabilities, and audit features.
- Diagnostics: wire-break detection, per-cell monitoring, drift monitoring.
- Environmental ratings, hazardous-area approvals (ATEX or IECEx) if the cells or electronics are in classified zones, and the need for intrinsically safe barriers.
- Mounting hardware, junction boxes, and the cell type suited to the application and vessel structure.
- Support, documentation, and long-term availability.

### Best Practices

- Treat the mechanical design as part of the weighing system. Use proper mounts, check rods, flexible piping, and a rigid, level base.
- Use 6-wire connection for long cable runs or wide temperature ranges.
- Keep load cell cables continuous and separate from power cabling.
- Use true test-weight calibration when accuracy matters, and do corner and linearity checks.
- Choose the filter and update rate from the process dynamics, and do not apply filtering that hides real events.
- Request tare and zero only when the scale is stable, and confirm the command was accepted.
- Use hardware setpoint outputs for fast cutoffs, and use in-flight compensation or learning to maintain accuracy.
- Add independent overfill and overload protection that does not depend on the weighing module or PLC program.
- Monitor module and cell diagnostics, and treat a bad weight as invalid in the program.
- Lock and seal calibration, and keep records and parameter backups.
- Recheck the calibration periodically using certified weights, according to the application and regulatory requirements.
- Protect cells from lightning, welding currents, moisture, and chemical exposure.

**Conclusion**

Weighing and load cell modules let a PLC measure mass accurately by supplying precision excitation, amplifying microvolt-level bridge signals, filtering them, and converting them into calibrated weight values with tare, zero, and stability functions. Dependable weighing depends on correct mechanical installation, proper wiring and shielding, a calibration performed with real test weights, filter settings matched to the process, correct handling of stability, tare, and commands in the PLC program, independent protection against overfill or overload, and regular verification of accuracy.

**Related Topics**

- Strain-gauge theory and bridge signal conditioning
- Digital load cells and fieldbus weighing transmitters
- Loss-in-weight feeder control
- Checkweigher and dynamic weighing design
- Legal-for-trade standards (OIML R76, NTEP) and sealing practices
- Tank and silo inventory weighing and hazardous-area (ATEX) installations
- Calibration procedures, test-weight selection, and uncertainty analysis
- Vibration isolation and mechanical design for weigh structures
- Batching recipes and in-flight compensation algorithms
- Force and tension measurement with load cells