## Load Cells and Weighing


### Overview

A **load cell** is a force transducer that converts mechanical force (weight under gravity) into a proportional electrical signal. In PLC-based automation, load cells are the primary sensing element for:

- Tank, hopper, and silo inventory (level by weight)
- Batching and blending (gain-in-weight and loss-in-weight)
- Checkweighing and sorting
- Platform, truck, and rail scales
- Belt scales and conveyor totalizing
- Tension and force monitoring (web tension, crane overload, press force)

A weighing loop consists of mechanical structure, load cells, a junction box, a signal conditioner (weight transmitter or analog input module), the PLC, and the HMI. Accuracy depends on the electrical chain and, equally, on the mechanical installation.

### Measurement Principle

#### Strain Gauge Operation

Most industrial load cells use a metal-foil **strain gauge** bonded to an elastic spring element (alloy steel, stainless steel, or aluminum). Under load the element deforms slightly, the gauge's resistance changes, and a Wheatstone bridge converts that change to a voltage.

The **gauge factor** relates relative resistance change to strain:

$$GF = \frac{\Delta R / R}{\varepsilon}$$

where $\varepsilon$ is strain (dimensionless) and $GF$ is typically about 2.0 for metal foil gauges.

#### Full Wheatstone Bridge

Load cells use four gauges. Two sit in tension and two in compression, arranged so that their effects add while temperature effects and many off-axis effects cancel. The output is ratiometric to the excitation voltage:

$$V_{out} = S \cdot V_{exc} \cdot \frac{F}{F_{rated}}$$

where:

- $S$ = rated output (sensitivity) in mV/V, commonly 1 to 3 mV/V, with 2 mV/V the most typical
- $V_{exc}$ = excitation voltage, commonly 5 to 15 VDC
- $F / F_{rated}$ = fraction of rated capacity applied

**Example**: A 1000 kg cell rated 2 mV/V with 10 V excitation, loaded with 500 kg:

$$V_{out} = 2 \times 10 \times \frac{500}{1000} = 10\ \text{mV}$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 330" width="600" height="330" role="img">
<title>Full Wheatstone Bridge Load Cell (svg_diagram)</title>
<text x="300" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Full Wheatstone Bridge Load Cell (svg_diagram)</text>
<polygon points="300,70 440,170 300,270 160,170" fill="none" stroke="currentColor" stroke-width="2" />
<g transform="translate(230,120) rotate(-35.5)"><rect x="-30" y="-11" width="60" height="22" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" /></g>
<g transform="translate(370,120) rotate(35.5)"><rect x="-30" y="-11" width="60" height="22" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" /></g>
<g transform="translate(230,220) rotate(35.5)"><rect x="-30" y="-11" width="60" height="22" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" /></g>
<g transform="translate(370,220) rotate(-35.5)"><rect x="-30" y="-11" width="60" height="22" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" /></g>
<circle cx="300" cy="70" r="5" fill="currentColor" />
<circle cx="440" cy="170" r="5" fill="currentColor" />
<circle cx="300" cy="270" r="5" fill="currentColor" />
<circle cx="160" cy="170" r="5" fill="currentColor" />
<g font-family="sans-serif" font-size="13" fill="currentColor">
<text x="300" y="56" text-anchor="middle">+EXC</text>
<text x="300" y="292" text-anchor="middle">-EXC</text>
<text x="146" y="175" text-anchor="end">-SIG</text>
<text x="454" y="175" text-anchor="start">+SIG</text>
<text x="200" y="100" text-anchor="end">R1 (tension)</text>
<text x="400" y="100" text-anchor="start">R2 (compression)</text>
<text x="200" y="250" text-anchor="end">R3 (compression)</text>
<text x="400" y="250" text-anchor="start">R4 (tension)</text>
<text x="300" y="168" text-anchor="middle">Vout = S x Vexc x F/Frated</text>
<text x="300" y="186" text-anchor="middle">(S in mV/V)</text>
<text x="300" y="318" text-anchor="middle" font-size="11">Opposite arms change in the same direction; adjacent arms in opposite directions.</text>
</g>
</svg>

### Load Cell Types

| Type | Typical Capacity | Typical Applications | Notes |
| --- | --- | --- | --- |
| Bending beam | 5 kg to 5 t | Small platforms, hoppers, conveyors | Low profile, cost-effective |
| Shear beam | 100 kg to 50 t | Tank/hopper legs, floor scales | Good side-load tolerance, widely used |
| Single-point (platform) | 1 kg to 500 kg | Bench scales, checkweighers, packaging | Tolerates off-center loads within platform limits |
| S-type (Z-type) | 10 kg to 10 t | Tension and hanging scales, material testing | Works in tension and compression |
| Compression canister | 1 t to 1000+ t | Truck scales, silos, large tanks | High capacity, often self-aligning mounts |
| Double-ended shear beam | 5 t to 100+ t | Truck and rail scales | High stiffness |
| Tension/suspension | 100 kg to 50 t | Crane scales, hanging hoppers | Rated for pull |
| Hydraulic | Very large | Hazardous or lightning-prone areas | No electrical output at the cell |
| Digital load cell | Various | Truck scales, networked systems | Built-in ADC and microcontroller |
| Capacitive / piezoelectric / vibrating wire | Application-specific | Specialized, dynamic, or geotechnical | Less common in general PLC weighing |

### Key Specifications

| Specification | Meaning | Typical Considerations |
| --- | --- | --- |
| Rated capacity ($E_{max}$) | Maximum load for specified performance | Size above max live load plus dead load |
| Rated output (sensitivity) | Output at rated capacity per volt of excitation | Often 2.0 mV/V, matched across cells in a system |
| Nonlinearity | Deviation of output from a straight line | Often given as % of rated output |
| Hysteresis | Output difference at the same load on increasing vs decreasing load | Affects batching accuracy |
| Repeatability | Output variation for repeated identical loads | Critical for filling processes |
| Creep | Output drift under constant load over time | Typically specified over 20–30 minutes |
| Temperature effect on zero / span | Drift per degree | Specified per 10 K or per K |
| Safe overload | Overload with no permanent shift | Often 150% of rated capacity |
| Ultimate overload | Overload before mechanical failure | Often 200–300% [varies by manufacturer] |
| Input / output resistance | Bridge impedance | Commonly 350 Ω, 700 Ω, or 1000 Ω |
| Ingress protection | Environmental sealing | IP67, IP68, IP69K (washdown) |
| Hazardous-area approval | ATEX/IECEx/FM | Required in classified zones |

Approval and accuracy classes are defined by standards such as **OIML R 60** (cell classes such as C3, with up to 3000 verification intervals, and C6, up to 6000) and **NTEP** in the US (for example Class III scales).

### Weighing System Architecture

```mermaid
flowchart LR
    A["Load Cells 1..n"] --> B["Junction / Summing Box"]
    B --> C["Weight Transmitter or Strain Gauge Input Module"]
    C -->|"4-20 mA / 0-10 V"| D["PLC Analog Input"]
    C -->|"Fieldbus: PROFINET, EtherNet/IP, Modbus"| E["PLC Controller"]
    D --> E
    E --> F["HMI / SCADA"]
    E --> G["Valves, Feeders, Gates"]
    E --> H["Printer / Recipe / Data Logging"]
```

### Electrical Connection

#### Wiring Configurations

- **4-wire**: EXC+, EXC-, SIG+, SIG-. The excitation lead resistance directly reduces the voltage across the bridge.
- **6-wire**: adds SENSE+ and SENSE- lines that let the instrument measure the actual voltage at the cell and compensate for lead resistance and its temperature drift.
- Wire color codes differ between manufacturers. Verify against the cell datasheet and calibration certificate before connecting.

**Example (cable-length effect on a 4-wire connection)**: A 350 Ω bridge is connected with 100 m of 0.25 mm² copper cable. Copper resistivity is approximately $0.0175\ \Omega\cdot mm^2/m$.

$$R_{cable} = 0.0175 \times \frac{200}{0.25} = 14\ \Omega$$



$$\frac{V_{cell}}{V_{exc}} = \frac{350}{350 + 14} \approx 0.962$$

The span is about 3.8% low. A one-time calibration with test weights absorbs the static portion, but temperature-induced cable resistance changes still cause drift. Use 6-wire connections with sense lines for long runs.

#### Multiple Cells and Summing

Multiple cells are connected in parallel through a **junction (summing) box**. With equal cells, the combined signal equals the average output of the cells, so the system rated output (in mV/V) equals that of a single cell at full system capacity.

Input load seen by the instrument with $n$ cells of resistance $R$ in parallel:

$$R_{total} = \frac{R}{n}$$

**Example**: Four 350 Ω cells in parallel present 87.5 Ω. At 10 V excitation this draws about 114 mA, which must be within the transmitter's excitation drive capability. Check the instrument datasheet for the maximum number of cells.

Junction boxes include **corner trim potentiometers** (or fixed-resistor trim) to equalize each cell's sensitivity so that the reading does not depend on where the load sits. Digital systems instead use per-cell **corner (shift) adjustment** in software.

#### Shielding, Grounding, and Protection

- Use shielded twisted-pair cable and ground the shield at a single point (usually at the instrument end) following the instrument manual.
- Separate load cell cables from power and VFD cables. Cross them at right angles where unavoidable.
- Do not cut or splice cell cables carelessly. If cable length must be altered, use the junction box.
- Add lightning and surge protection and a low-impedance ground path (a ground strap around each cell) so welding or lightning currents do not pass through the cell body.
- In hazardous areas, use approved cells and intrinsically safe barriers rated for bridge sensors, or an approved Ex instrument.

### Mechanical Installation

Mechanical errors often exceed electrical errors. The best instrumentation cannot compensate for a binding or misaligned structure.

| Topic | Guidance |
| --- | --- |
| Cell count | Three cells give a statically determinate support; four cells are common and require rigid, level mounting points |
| Mounting hardware | Use manufacturer mounting kits (self-aligning, with load buttons or elastomer pads) |
| Lateral restraint | Use check rods or stay rods to resist wind, seismic, or agitator forces without taking load |
| Piping and conduits | Fit flexible connectors; rigid piping adds parasitic force |
| Thermal expansion | Allow structure expansion; use sliding or pendulum mountings |
| Dead load | The empty structure weight uses part of the cell capacity |
| Leveling | Cells should be vertical and mounting surfaces coplanar |
| Foreign contact | Keep clearance from walls, ladders, hoses, and buildup of material |
| Vibration | Isolate from agitators, pumps, and conveyors; add filtering |
| Welding | Fit a bypass strap before welding and never pass current through a cell |

**Capacity selection example**: A vessel weighs 800 kg empty and holds up to 2000 kg of product, supported on four cells of 1000 kg each.

- System capacity: $4 \times 1000 = 4000$ kg
- Maximum total load: $800 + 2000 = 2800$ kg, which is 70% utilization
- Live-load signal at full content at 2 mV/V and 10 V excitation: $\frac{2000}{4000} \times 20 = 10$ mV
- The dead load consumes 800/4000 × 20 = 4 mV of the signal range, which the zero (tare) setting removes

Typical practice sizes the system to roughly 1.25 to 1.5 times the maximum load to cover shock, uneven distribution, and wind. Oversizing reduces the usable signal and the resolution.

### PLC Interface Options

| Method | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Analog output transmitter (4–20 mA, 0–10 V) | Dedicated weight transmitter outputs scaled weight | Simple, works with any PLC | Resolution limited by the PLC ADC, DAC conversions add error, no digital diagnostics |
| Dedicated weigh module in the PLC rack | Strain-gauge input card with weighing firmware (for example the Siemens SIWAREX family) | Tight integration, high resolution, calibration through PLC | Platform-specific |
| Fieldbus weight indicator/transmitter | Digital data over PROFINET, EtherNet/IP, Modbus TCP/RTU, PROFIBUS, DeviceNet | High resolution, status bits, remote calibration | Cycle time and data mapping needed |
| Digital load cells | Each cell has an ADC and communicates digitally (RS-485, CANopen, or proprietary) | Per-cell diagnostics, no analog summing, easier replacement | Needs a compatible controller |
| Raw strain-gauge input card | PLC input that measures mV directly | Compact | PLC does filtering and scaling; verify resolution |

**Why avoid low-resolution analog conversion for precision weighing**: A 16-bit analog input gives 65,536 counts over 4–20 mA. After subtracting dead load and allowing for noise, the usable live-load counts can fall to a few thousand. A dedicated transmitter or digital connection typically provides far better effective resolution.

#### Typical Fieldbus Data Map

The following register layout is illustrative [register addresses and formats vary by device; consult the manufacturer's manual]:

| Direction | Item | Data Type |
| --- | --- | --- |
| Device → PLC | Gross weight | DINT (scaled by decimal point setting) |
| Device → PLC | Net weight | DINT |
| Device → PLC | Status word (stable, zero, over/under-range, error, tare active) | WORD |
| Device → PLC | Raw ADC counts or mV/V | DINT/REAL |
| PLC → Device | Command word (zero, tare, clear tare, calibrate) | WORD |
| PLC → Device | Setpoints and limits | DINT |

Use pulse-and-acknowledge handshakes for commands. Hold a command bit until the status feedback confirms execution, then clear it. Check byte and word order when reading 32-bit values.

### Scaling and Calibration

#### Linear Scaling

Two-point calibration maps raw counts to weight:

$$W = \frac{(C - C_{0})}{(C_{s} - C_{0})} \cdot W_{s}$$

where:

- $C$ = current raw counts
- $C_0$ = raw counts at the empty (zero) condition
- $C_s$ = raw counts with the calibration weight applied
- $W_s$ = value of the calibration weight

#### Resolution

The displayed resolution should not be finer than the noise-free resolution. Noise-free counts:

$$N_{eff} = \frac{V_{span}}{V_{noise,pp}}$$

**Example**: Live-load signal span of 10 mV with 0.2 µV peak-to-peak noise gives $N_{eff} = 10 / 0.0002 = 50{,}000$ counts. A division size giving 10,000 divisions is justified, while 100,000 divisions would show noise.

Averaging $N$ samples reduces random noise by approximately $\sqrt{N}$.

#### Calibration Methods

1. **Calibration with test weights (preferred)**: Apply certified weights; this includes the structure, mounting effects, and cable errors.
2. **Theoretical (electronic) calibration**: Enter the cell capacities and mV/V values from the certificates. Useful when weights cannot be applied, but it cannot account for mechanical effects. Treat accuracy as lower than test-weight calibration [Inference: typically a few tenths of a percent to a few percent depending on the structure].
3. **Substitution calibration**: Use material of known mass (for example a weighed batch, or a reference tank from a flow meter) when large weights are impractical.

**Procedure outline (test-weight calibration)**:

1. Confirm the mechanical installation is free of binding and the system is level.
2. Power on and warm up the instrument per the manual.
3. Set the capacity, division size, decimal point, and units.
4. With the scale empty (dead load only), capture the zero.
5. Apply a known weight, as large as practical (manufacturers often recommend a significant fraction of capacity, such as 50–100% of live capacity), and capture the span.
6. Verify linearity at intermediate loads (for example 25%, 50%, 75%, 100%) and on the way down to check hysteresis.
7. Perform a **corner (shift) test**: place the same test load over each cell position and adjust trim until readings agree.
8. Record the final calibration constants and back them up.

### Filtering, Stability, Zero, and Tare

#### Digital Filtering

First-order low-pass (exponential) filter:

$$y_n = y_{n-1} + \alpha\,(x_n - y_{n-1}), \qquad \alpha = \frac{\Delta t}{\tau + \Delta t}$$

A step change settles to within about 1% after roughly $4.6\,\tau$. A longer time constant gives a quieter reading but a slower response, which delays batching cutoffs. Dynamic or high-speed processes use shorter filters, adaptive filters, or notch filters tuned to the vibration frequency.

#### Stability (Motion) Detection

A weight is **stable** when it has remained within a small band for a minimum time. Operations such as tare, zero, data capture, and legal-for-trade printing are normally allowed only when the reading is stable.

#### Zero and Tare

- **Zero**: resets the gross reading to zero for the empty scale and is limited to a small percentage of capacity.
- **Zero tracking**: slowly follows small drift (for example from temperature or buildup) within a narrow band. Disable or restrict it in applications where material builds up slowly, because it can hide real weight.
- **Tare**: stores the container weight so that net weight is displayed:

$$W_{net} = W_{gross} - W_{tare}$$

### PLC Programming Examples

The examples use IEC 61131-3 Structured Text.

#### Weight Scaling, Filter, Tare, and Stability Function Block

```iecst
FUNCTION_BLOCK FB_WeighScale
VAR_INPUT
    RawValue      : DINT;   // Raw counts from analog input or weigh module
    RawZero       : DINT;   // Counts at calibrated empty condition
    RawSpan       : DINT;   // Counts with calibration weight applied
    SpanWeight    : REAL;   // Calibration weight value (kg)
    RawFaultLow   : DINT;   // Counts below this indicate wire break / underrange
    RawFaultHigh  : DINT;   // Counts above this indicate overrange
    FilterTauSec  : REAL;   // Filter time constant (s)
    CycleSec      : REAL;   // Execution period (s)
    StableBand    : REAL;   // Allowed variation (kg) for stable condition
    StableTime    : TIME;   // Time within band to declare stable
    TareCmd       : BOOL;   // Rising edge stores tare
    ClearTareCmd  : BOOL;   // Rising edge clears tare
END_VAR
VAR_OUTPUT
    Gross  : REAL;
    Net    : REAL;
    Tare   : REAL;
    Stable : BOOL;
    Fault  : BOOL;
END_VAR
VAR
    rTare     : R_TRIG;
    rClear    : R_TRIG;
    tonStable : TON;
    Filtered  : REAL;
    StableRef : REAL;
    TareValue : REAL;
    Alpha     : REAL;
    Instant   : REAL;
    Primed    : BOOL;
END_VAR

Fault := (RawValue < RawFaultLow) OR (RawValue > RawFaultHigh) OR (RawSpan = RawZero);

IF NOT Fault THEN
    Instant := DINT_TO_REAL(RawValue - RawZero) * SpanWeight
               / DINT_TO_REAL(RawSpan - RawZero);

    // First-order low-pass filter
    Alpha := CycleSec / (FilterTauSec + CycleSec);
    IF NOT Primed THEN
        Filtered  := Instant;
        StableRef := Instant;
        Primed    := TRUE;
    ELSE
        Filtered := Filtered + Alpha * (Instant - Filtered);
    END_IF;

    Gross := Filtered;

    // Tare handling
    rTare(CLK := TareCmd);
    rClear(CLK := ClearTareCmd);
    IF rTare.Q THEN
        TareValue := Gross;
    END_IF;
    IF rClear.Q THEN
        TareValue := 0.0;
    END_IF;
    Tare := TareValue;
    Net  := Gross - TareValue;

    // Stability detection
    IF ABS(Filtered - StableRef) > StableBand THEN
        StableRef := Filtered;
        tonStable(IN := FALSE, PT := StableTime);
    ELSE
        tonStable(IN := TRUE, PT := StableTime);
    END_IF;
    Stable := tonStable.Q;
ELSE
    Stable := FALSE;
    Primed := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

#### Gain-in-Weight Batching with Adaptive Pre-Act

Pre-act (in-flight compensation) closes the valve before the target to allow for material still falling. If the final weight overshoots, pre-act increases; if it undershoots, pre-act decreases.

$$P_{new} = P_{old} + \beta\,(W_{final} - W_{target})$$

A gain $\beta$ between 0.3 and 0.8 is a common starting range [Inference: tune per process; larger values react faster but can oscillate].

```iecst
FUNCTION_BLOCK FB_GainInWeightBatch
VAR_INPUT
    Start         : BOOL;
    Abort         : BOOL;
    NetWeight     : REAL;
    WeightStable  : BOOL;
    Target        : REAL;   // kg
    FastCutoffPct : REAL;   // % of target where dribble begins, e.g. 85.0
    Tolerance     : REAL;   // kg
    AdaptGain     : REAL;   // beta, e.g. 0.5
    MaxFillTime   : TIME;
END_VAR
VAR_IN_OUT
    Preact        : REAL;   // kg, retained by caller and adapted after each batch
END_VAR
VAR_OUTPUT
    BulkValve     : BOOL;
    DribbleValve  : BOOL;
    TareReq       : BOOL;
    Done          : BOOL;
    OutOfTol      : BOOL;
    Fault         : BOOL;
    FinalWeight   : REAL;
    WeightError   : REAL;
END_VAR
VAR
    State : INT;  // 0 Idle, 10 Tare, 20 Bulk, 30 Dribble, 40 Settle
    tonFill : TON;
    rStart  : R_TRIG;
END_VAR

rStart(CLK := Start);
tonFill(IN := (State = 20) OR (State = 30), PT := MaxFillTime);

IF Abort THEN
    State := 0;
    Fault := FALSE;
END_IF;

CASE State OF
    0: // Idle
        BulkValve := FALSE;
        DribbleValve := FALSE;
        TareReq := FALSE;
        IF rStart.Q THEN
            Done := FALSE;
            OutOfTol := FALSE;
            Fault := FALSE;
            TareReq := TRUE;
            State := 10;
        END_IF;

    10: // Tare: wait until net reads zero and is stable
        IF WeightStable AND (ABS(NetWeight) <= Tolerance) THEN
            TareReq := FALSE;
            State := 20;
        END_IF;

    20: // Bulk and dribble valves open
        BulkValve := TRUE;
        DribbleValve := TRUE;
        IF NetWeight >= Target * FastCutoffPct / 100.0 THEN
            BulkValve := FALSE;
            State := 30;
        ELSIF tonFill.Q THEN
            Fault := TRUE;
            State := 0;
        END_IF;

    30: // Dribble only
        BulkValve := FALSE;
        DribbleValve := TRUE;
        IF NetWeight >= (Target - Preact) THEN
            DribbleValve := FALSE;
            State := 40;
        ELSIF tonFill.Q THEN
            Fault := TRUE;
            DribbleValve := FALSE;
            State := 0;
        END_IF;

    40: // Settle, record, adapt
        IF WeightStable THEN
            FinalWeight := NetWeight;
            WeightError := FinalWeight - Target;
            Preact := MAX(0.0, Preact + AdaptGain * WeightError);
            OutOfTol := ABS(WeightError) > Tolerance;
            Done := TRUE;
            State := 0;
        END_IF;
END_CASE;

IF Fault THEN
    BulkValve := FALSE;
    DribbleValve := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Tare: Start
    Tare --> Bulk: Net zero and stable
    Bulk --> Dribble: Net >= Target x FastCutoff
    Bulk --> Fault: Fill timeout
    Dribble --> Settle: Net >= Target - Preact
    Dribble --> Fault: Fill timeout
    Settle --> Idle: Stable, record result, adapt Preact
    Fault --> Idle: Abort or reset
```

**Output** (illustrative batch log for a 100.0 kg target, tolerance 0.3 kg, $\beta = 0.5$):

| Batch | Preact Used (kg) | Final Weight (kg) | Error (kg) | Next Preact (kg) |
| --- | --- | --- | --- | --- |
| 1 | 1.00 | 101.20 | +1.20 | 1.60 |
| 2 | 1.60 | 100.40 | +0.40 | 1.80 |
| 3 | 1.80 | 100.05 | +0.05 | 1.825 |

### Process Weighing Applications

#### Gain-in-Weight (Filling)

Material is added to a vessel while the weight is monitored until the target is reached. Typical techniques are two-speed (bulk then dribble) feeding, pre-act compensation, and a settle-time check before capture.

#### Loss-in-Weight (Feeding)

A hopper and feeder rest on load cells and the weight loss rate gives the feed rate:

$$\dot{m} = -\frac{dW}{dt}$$

The controller adjusts feeder speed to hold $\dot{m}$ at the setpoint. During hopper **refill**, the weight signal is disturbed, so the PLC typically freezes the feeder at its last speed (volumetric mode) and resumes gravimetric control once the weight settles after refill.

#### Level-by-Weight (Inventory)

Weight is independent of material shape, foaming, and dielectric properties, which makes it suited to opaque or difficult materials. Inventory is calculated as the net weight after subtracting the tare of the empty vessel.

#### Checkweighing

Products pass over a weigh-conveyor and the PLC compares each weight to limits (under, accept, over) and triggers a reject. Weight is captured when the product is centered on the platform, often triggered by a photoeye. Filters and conveyor speed must be tuned to give sufficient settling time per item.

#### Belt Scales

Weight per unit length and belt speed give the flow rate, which is totalized:

$$\dot{m} = w \cdot v, \qquad M = \int \dot{m}\, dt$$

where $w$ is the weight per unit length (kg/m) and $v$ is the belt speed (m/s). Accuracy depends on belt tension, tracking, idler alignment, and speed sensor quality.

#### Force and Tension

S-type and tension cells monitor web tension, crane loads, and press force. A PLC overload alarm can stop machine motion when force exceeds a limit.

### Accuracy and Error Budget

Key contributors:

- Load cell: nonlinearity, hysteresis, repeatability, creep, temperature
- Mechanical: binding, side loads, piping forces, uneven support, wind, buildup
- Electrical: excitation drift, cable resistance changes, noise, ground loops, ADC resolution
- Process: vibration, material impact, air currents, temperature gradients

For independent random contributions, a combined estimate is commonly formed by root-sum-square:

$$\varepsilon_{total} \approx \sqrt{\varepsilon_{NL}^2 + \varepsilon_{H}^2 + \varepsilon_{R}^2 + \varepsilon_{T}^2 + \varepsilon_{mech}^2}$$

Mechanical errors are frequently systematic rather than random, so the RSS method can underestimate the real error [Inference].

### Legal-for-Trade Considerations

When weight is used for commercial transactions, the system must comply with local weights-and-measures regulations (for example OIML R 76 or NIST Handbook 44 and NTEP certification, depending on region). Typical requirements include:

- Approved load cells, indicator, and verified system
- Sealed calibration parameters and a hardware or software audit trail
- Division size and class limits (for example Class III with a maximum number of divisions)
- Weight capture only under stable conditions
- Periodic inspection and recalibration

Process-control weighing that does not support commerce usually has no such requirement, but regulated industries (pharmaceutical, food) may require documented calibration and traceability.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Reading drifts continuously | Moisture in cable or junction box, temperature gradient, creep, bad connection | Measure insulation resistance, inspect junction box, check cell temperature |
| Reading unstable or noisy | Vibration, EMI, ground loop, loose shield, filter too short | Add filtering, reroute cables, verify shield grounding |
| Zero does not return after load removal | Mechanical binding, debris, overload damage, check rod touching | Inspect mounting, clearances, and piping |
| Different readings depending on load position | Cells not trimmed, uneven mounting, one cell damaged | Run corner test, compare per-cell outputs |
| Reading is stuck at maximum or minimum | Open or shorted signal wire, missing excitation | Measure excitation voltage and bridge resistance |
| Nonlinear response | Side loads, binding, cell overload, wrong calibration | Verify with test weights at several points |
| Span error | Incorrect mV/V entry, excitation drop in long 4-wire cable | Recheck settings, use sense lines |
| Slow response during batching | Excessive filtering, low sampling rate | Reduce filter time, increase update rate |
| Weight changes when pump or agitator runs | Piping force or vibration coupling | Fit flexible connections and filters |

**Basic electrical checks** (power off and cell disconnected from the instrument where required):

- Input resistance (EXC+ to EXC-) and output resistance (SIG+ to SIG-) compared to the certificate
- Insulation resistance between the bridge wires and the cell body (typically very high, in the gigaohm range [verify against the datasheet])
- Excitation voltage at the cell terminals
- Output in mV at no load (zero balance within specification) and with a known load

### Safety and Best Practices

- Support structures must be rated for the full load, including dynamic and fault conditions, and use mechanical overload stops where needed.
- Lock out equipment before working under or on suspended vessels.
- Document calibration data, mV/V values, and test weight certificates.
- Keep spare cells matched to the system sensitivity or use digital cells, which can be replaced without re-trimming.
- Keep an external span check routine (periodic test weights) in the maintenance plan.
- Behavior of filters, zero tracking, and command handshakes can vary between instrument models and firmware versions, so verify against the manufacturer documentation.

**Key Points**

- A load cell is a strain-gauge bridge whose output is ratiometric: $V_{out} = S \cdot V_{exc} \cdot F/F_{rated}$.
- Choose capacity to cover dead load plus maximum live load with margin, without sacrificing resolution.
- Use 6-wire connections for long cable runs and a junction box with trim for multi-cell systems.
- Mechanical installation quality (alignment, check rods, flexible piping) strongly determines accuracy.
- Prefer dedicated weigh modules or digital fieldbus transmitters over low-resolution analog conversion for precision work.
- Calibrate with test weights wherever possible, verify linearity, hysteresis, and corner errors.
- Use stability detection before capturing tare, zero, or final batch weights.
- Pre-act and adaptive correction compensate for in-flight material in batching.

**Related Topics**

- Strain gauge theory and Wheatstone bridge signal conditioning
- Analog input scaling and ADC resolution in PLCs
- Digital filtering and noise reduction techniques
- Batching, blending, and recipe control
- Loss-in-weight feeder control algorithms
- Industrial fieldbus integration (PROFINET, EtherNet/IP, Modbus) for weighing devices
- Legal-for-trade metrology (OIML, NIST Handbook 44, NTEP)
- Hazardous-area instrumentation and intrinsically safe barriers
- Flow measurement and weigh-belt feeders
- Force, torque, and tension sensors