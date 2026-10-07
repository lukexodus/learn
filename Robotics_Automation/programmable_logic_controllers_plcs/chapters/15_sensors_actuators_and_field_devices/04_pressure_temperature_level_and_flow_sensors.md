## Pressure, Temperature, Level, and Flow Sensors


Process variables (PV) such as pressure, temperature, level, and flow are the most common measurements a PLC acquires from an industrial process. Each sensor converts a physical quantity into an electrical signal (analog current or voltage, a resistance, a millivolt signal, a pulse train, or a digital bus value) that a PLC input module reads and converts to engineering units.

### Role of Process Sensors in a PLC System

A **sensor** (primary element) detects a physical quantity. A **transmitter** conditions that signal into a standardized output. The PLC's input module (analog, RTD, thermocouple, high-speed counter, or fieldbus interface) digitizes it. The control program scales the raw value, applies alarms and interlocks, and feeds the value to control logic such as PID loops.

```mermaid
flowchart LR
    A[Process Variable] --> B[Sensing Element]
    B --> C[Transmitter / Signal Conditioner]
    C --> D[Wiring: 4-20 mA / mV / Ω / Pulse / Bus]
    D --> E[PLC Input Module]
    E --> F[ADC and Raw Counts]
    F --> G[Scaling to Engineering Units]
    G --> H[Alarms, Interlocks, PID]
    H --> I[Output Module and Final Control Element]
```

### Common Signal Types

| Signal | Typical Range | Typical Use | Notes |
| --- | --- | --- | --- |
| Current loop | 4–20 mA | Transmitters (pressure, level, flow, temperature) | Live zero at 4 mA allows wire-break detection; resistant to noise and voltage drop |
| Voltage | 0–10 V, 1–5 V, ±10 V | Short runs, in-panel devices | More susceptible to noise and cable loss |
| Thermocouple | mV (type-dependent) | Temperature, high range | Requires cold-junction compensation |
| RTD | Ω (e.g., 100 Ω at 0 °C for Pt100) | Temperature, high accuracy | 2-, 3-, or 4-wire connection |
| Frequency/pulse | Hz or pulse count | Turbine, vortex, and some other flowmeters | Needs high-speed counter or frequency input |
| Digital bus | HART, Modbus, PROFIBUS PA, Foundation Fieldbus, IO-Link, Ethernet-based | Smart instruments | Adds diagnostics and configuration |
| Discrete | 24 VDC on/off | Switches (pressure, level, flow, temperature) | Simple limit detection |

### Scaling Analog Signals

For a 4–20 mA transmitter with range $EU_{min}$ to $EU_{max}$, the engineering value from current $I$ (mA) is:

$$EU = EU_{min} + \frac{(I - 4)}{16}\,(EU_{max} - EU_{min})$$

When the PLC reports raw counts (for example, a 0–32767 range representing 4–20 mA on many modules; the exact count range varies by manufacturer and module):

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})}\,(EU_{max} - EU_{min})$$

**Example**

A pressure transmitter spans 0–10 bar and outputs 4–20 mA. The PLC reads 12 mA.

$$P = 0 + \frac{(12 - 4)}{16}\,(10 - 0) = 5\ \text{bar}$$

Structured Text scaling function:

```iecst
FUNCTION_BLOCK FB_ScaleAnalog
VAR_INPUT
    RawIn    : INT;      // raw counts from module
    RawMin   : INT := 0;
    RawMax   : INT := 32767;
    EuMin    : REAL := 0.0;
    EuMax    : REAL := 10.0;
END_VAR
VAR_OUTPUT
    EuOut    : REAL;
    OutOfRng : BOOL;     // TRUE if signal outside valid range
END_VAR

// Under-range below RawMin indicates wire break for live-zero signals
// when RawMin corresponds to 4 mA (module-dependent)
IF RawIn < RawMin - 500 THEN
    OutOfRng := TRUE;
ELSIF RawIn > RawMax + 500 THEN
    OutOfRng := TRUE;
ELSE
    OutOfRng := FALSE;
END_IF;

EuOut := EuMin + (INT_TO_REAL(RawIn - RawMin) /
                  INT_TO_REAL(RawMax - RawMin)) * (EuMax - EuMin);
END_FUNCTION_BLOCK
```

**Key Points**

- Use the 4 mA live zero to distinguish a true zero reading from a broken wire or failed transmitter.
- Always clamp or flag out-of-range values before using them in control logic.
- Raw count ranges, under-range and over-range behavior, and fault reporting vary by PLC module. Consult the module datasheet.

### Loop Configurations for 4–20 mA Devices

- **2-wire (loop-powered):** Power and signal share the same pair. The transmitter draws 4–20 mA from a 24 VDC supply. Most common for field transmitters.
- **3-wire:** Separate supply, signal, and common conductors. Signal may be current or voltage.
- **4-wire (externally powered):** Separate power and signal pairs. Used for devices with higher power requirements (some magnetic flowmeters, analyzers).

Input modules may be **sourcing** (provide loop power) or **sinking** (require external loop supply). Matching the module type and wiring diagram is essential.

### Pressure Sensors

Pressure is force per unit area:

$$P = \frac{F}{A}$$

#### Pressure Reference Types

| Type | Reference | Example Use |
| --- | --- | --- |
| Gauge (barg, psig) | Atmospheric pressure | Tank and pipeline pressure |
| Absolute (bara, psia) | Perfect vacuum | Vacuum processes, barometric measurement |
| Differential (ΔP) | Second process pressure | Filter condition, flow via orifice, level via hydrostatic head |
| Vacuum | Below atmospheric | Vacuum packaging |
| Sealed gauge | Fixed sealed reference | Some high-pressure applications |

#### Sensing Technologies

| Technology | Principle | Characteristics |
| --- | --- | --- |
| Strain gauge (bonded/thin-film) | Resistance change in a deformed diaphragm | Widely used, good accuracy |
| Piezoresistive (silicon) | Resistance change in silicon diaphragm | Compact, cost-effective |
| Capacitive | Diaphragm deflection changes capacitance | High accuracy, good low-range performance |
| Piezoelectric | Charge generated under dynamic pressure | Dynamic pressure and pulsation, not static |
| Resonant | Change in vibration frequency | High stability and accuracy |
| Pressure switch | Mechanical or electronic setpoint | Discrete on/off protection |

#### Practical Installation Considerations

- Use **impulse lines** and **isolation (root) valves** for maintenance access; use **manifolds** for differential transmitters.
- Use **diaphragm seals** (remote seals) for corrosive, viscous, or high-temperature media.
- Use **siphons (pigtails)** on steam service to protect the sensor from high temperature.
- Use **snubbers** to damp pressure pulsation.
- Mount above or below the tap depending on whether the medium is gas or liquid, to avoid trapped liquid or gas in impulse lines.
- Zero the transmitter after installation (**zero trim**), since mounting position can shift the zero.

#### Rangeability and Turndown

Turndown is the ratio of maximum calibrated range to the minimum calibrated span:

$$\text{Turndown} = \frac{URL}{\text{Calibrated Span}}$$

Here $URL$ is the upper range limit of the sensor. Smart transmitters commonly support turndown of 100:1 or more, but accuracy generally degrades at high turndown (manufacturer-specific).

### Temperature Sensors

#### Thermocouples (TC)

A thermocouple produces a millivolt output from the junction of two dissimilar metals (Seebeck effect). Output is small and nonlinear, so the PLC input module or transmitter linearizes it and applies **cold-junction compensation (CJC)**.

| Type | Approx. Range (typical) | Notes |
| --- | --- | --- |
| J | −210 to 760 °C | Iron/constantan; avoid oxidizing atmospheres at high temp |
| K | −270 to 1372 °C | Most common general-purpose type |
| T | −270 to 400 °C | Good for low temperature, moisture-tolerant |
| E | −270 to 1000 °C | Highest output per degree among common types |
| N | −270 to 1300 °C | Better stability than K at high temperature |
| R/S/B | up to about 1700–1800 °C | Platinum-based, high temperature, expensive |

Ranges are approximate and depend on wire gauge and standard tolerances.

**Key Points**

- Use matching **thermocouple extension wire** (same type) and matching connectors up to the input module; using copper cable introduces error.
- Grounded, ungrounded, and exposed junctions differ in response time and noise immunity.
- Burnout detection (upscale or downscale) is configurable on many modules.

#### Resistance Temperature Detectors (RTD)

An RTD's resistance increases with temperature. The common **Pt100** is 100 Ω at 0 °C. Over a limited range, resistance follows the approximation:

$$R_T = R_0\,(1 + \alpha\,T)$$

with $\alpha \approx 0.00385\ \Omega/\Omega/°C$ for standard platinum (IEC 60751). Precise conversion uses the Callendar–Van Dusen equation, normally handled by the input module.

| Wiring | Lead-Resistance Compensation | Use |
| --- | --- | --- |
| 2-wire | None | Short runs only, lowest accuracy |
| 3-wire | Partial (assumes equal leads) | Most common industrial choice |
| 4-wire | Full | Highest accuracy, laboratory and critical processes |

#### Thermistors

Thermistors (NTC and PTC) have a large, nonlinear resistance change over a narrow range. They suit compact, high-sensitivity measurements at limited ranges. The Steinhart–Hart equation is commonly used to model NTC behavior.

#### Comparison

| Attribute | Thermocouple | RTD (Pt100) | Thermistor |
| --- | --- | --- | --- |
| Typical range | Very wide | About −200 to 850 °C | Narrow |
| Accuracy | Moderate | High | High within range |
| Response | Fast (small junction) | Slower | Fast |
| Linearity | Nonlinear | Nearly linear | Highly nonlinear |
| Cost | Low | Moderate | Low |
| Signal | mV | Ω | Ω |

#### Thermowells and Installation

- Use a **thermowell** to protect the sensor and allow replacement without draining the process. Thermowells add thermal lag.
- Insert to sufficient depth (commonly guided by immersion-length rules of thumb) so the tip measures process temperature rather than pipe wall temperature.
- Consider thermowell wake-frequency calculations in high-velocity flow (ASME PTC 19.3 TW is a common reference).
- Use thermal paste or fill in dry wells where applicable to improve heat transfer.

### Level Sensors

Level measurement can be **continuous** (analog output proportional to level) or **point** (discrete detection at a specific height).

#### Continuous Level Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Hydrostatic (pressure/ΔP) | Pressure at bottom proportional to liquid head | Simple, low cost | Depends on density; needs reference for pressurized tanks |
| Ultrasonic | Time of flight of sound pulse | Non-contact | Affected by foam, vapor, dust, temperature |
| Guided-wave radar (GWR) | Time-domain reflectometry along a probe | Density-independent, reliable | Probe buildup, dielectric constant requirements |
| Non-contact radar | Microwave time of flight | Handles vapor and temperature variations | Higher cost, installation geometry matters |
| Capacitance | Capacitance changes with level in probe | Compact | Sensitive to product property changes and buildup |
| Magnetostrictive | Float position sensed on a waveguide | Very accurate | Contact, float compatibility required |
| Displacer / float-and-tape | Buoyancy or mechanical position | Established technology | Moving parts, maintenance |
| Load cells | Weight of vessel contents | Works for solids and slurries | Requires mechanical isolation of the vessel |

#### Hydrostatic Level Calculation

For an open tank:

$$P = \rho\,g\,h \quad\Rightarrow\quad h = \frac{P}{\rho\,g}$$

where $\rho$ is fluid density (kg/m³), $g$ is gravitational acceleration (about 9.81 m/s²), and $h$ is liquid height (m).

**Example**

A pressure transmitter at the bottom of an open water tank reads 29.43 kPa. With $\rho = 1000\ \text{kg/m}^3$:

$$h = \frac{29430}{1000 \times 9.81} = 3.0\ \text{m}$$

For a closed pressurized tank, a differential transmitter compares the bottom pressure with the vapor-space pressure, and the result is $h = \Delta P / (\rho g)$.

#### Point-Level Devices

- **Float switches:** Mechanical, simple, low cost.
- **Vibrating fork switches:** Detect a damping change when the fork is covered.
- **Conductive probes:** Detect conductive liquids; risk of fouling and corrosion.
- **Capacitive/RF admittance switches:** Handle a range of media.
- **Optical/ultrasonic gap switches:** Non-intrusive detection of liquid presence.

Point-level switches are commonly used for **high-high and low-low protection**, independent of the continuous measurement.

#### Practical Considerations

- Verify the tank geometry (**strapping table**) if the vessel is not a simple cylinder, so that level converts correctly to volume.
- Provide stilling wells or bypass chambers where turbulence or foam interferes.
- Choose materials compatible with the process fluid.
- Use an independent point-level switch for overfill protection rather than relying only on the continuous transmitter.

### Flow Sensors

Flow can be expressed as **volumetric flow** $Q$ or **mass flow** $\dot{m}$, related by density:

$$\dot{m} = \rho\,Q$$

#### Flowmeter Technologies

| Technology | Principle | Output | Notes |
| --- | --- | --- | --- |
| Differential pressure (orifice, venturi, flow nozzle, Pitot/averaging) | Pressure drop across a restriction | 4–20 mA (ΔP) | Established, requires square-root extraction |
| Turbine | Rotor speed proportional to velocity | Pulse | Clean, low-viscosity fluids; moving parts |
| Positive displacement | Fixed-volume chambers counted | Pulse | Viscous fluids, good accuracy |
| Electromagnetic (magmeter) | Faraday's law of induction | 4–20 mA, pulse, bus | Conductive liquids only; no moving parts |
| Vortex | Vortex shedding frequency behind a bluff body | Pulse, 4–20 mA | Steam, gas, liquid; needs adequate Reynolds number |
| Ultrasonic (transit-time / Doppler) | Time difference or frequency shift | 4–20 mA, bus | Clamp-on options available |
| Coriolis | Tube deflection due to Coriolis force | 4–20 mA, pulse, bus | Direct mass flow and density; higher cost |
| Thermal mass | Heat transfer to flowing gas | 4–20 mA, bus | Gas flow, especially low flow |
| Variable area (rotameter) | Float position in tapered tube | Local, some with output | Simple indication |

#### Differential Pressure Flow

For a restriction such as an orifice plate, flow is proportional to the square root of differential pressure:

$$Q = k\,\sqrt{\Delta P}$$

where $k$ is a constant including discharge coefficient, geometry, and fluid density. Because of this relationship, a linear 4–20 mA ΔP signal must be **square-root extracted** either in the transmitter or in the PLC.

Normalized square-root scaling, where $x$ is the fraction of ΔP span (0–1):

$$\text{Flow fraction} = \sqrt{x}$$

**Example**

Orifice flow range is 0–100 m³/h with a ΔP span of 0–250 mbar. The transmitter outputs 12 mA (50% of span).

$$x = \frac{12-4}{16} = 0.5, \qquad Q = 100 \times \sqrt{0.5} \approx 70.7\ \text{m}^3/\text{h}$$

Structured Text with a low-flow cutoff (a square root near zero is very sensitive to noise):

```iecst
FUNCTION_BLOCK FB_SqrtFlow
VAR_INPUT
    DpPercent   : REAL;         // 0.0 to 100.0 % of DP span
    FlowMax     : REAL := 100.0; // m3/h at 100 % DP
    CutoffPct   : REAL := 1.0;   // low-flow cutoff in % of DP span
END_VAR
VAR_OUTPUT
    Flow        : REAL;
END_VAR

IF DpPercent <= CutoffPct THEN
    Flow := 0.0;
ELSE
    Flow := FlowMax * SQRT(DpPercent / 100.0);
END_IF;
END_FUNCTION_BLOCK
```

#### Pulse and Frequency Flow Signals

For turbine, vortex, and positive-displacement meters, flow rate is proportional to pulse frequency using the meter's **K-factor** (pulses per unit volume):

$$Q = \frac{f}{K}$$

Total volume is the pulse count divided by $K$:

$$V = \frac{N_{pulses}}{K}$$

**Example**

A turbine meter has $K = 500$ pulses/L. The PLC measures 250 Hz.

$$Q = \frac{250}{500} = 0.5\ \text{L/s} = 30\ \text{L/min}$$

Pulse signals above a few hundred Hz generally need **high-speed counter (HSC)** or dedicated frequency input modules, since normal scan-based digital inputs can miss pulses.

#### Totalization

Flow totalization integrates rate over time. In PLC code, this is typically performed at a fixed, deterministic interval (for example, in a periodic task):

$$V_{total} = \sum Q_i \,\Delta t$$

Store totals in retentive memory, and handle counter or register rollover.

**Key Points**

- Choose a flowmeter based on fluid type (conductive, gas, steam, slurry), viscosity, required accuracy, and available straight pipe.
- Many meters require specified upstream and downstream straight-run lengths to achieve rated accuracy.
- Pulse-output meters demand suitable input hardware; sampling-based reading is generally unreliable.

### Sensor Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Range and span | What are normal and extreme values? Adequate turndown? |
| Accuracy and repeatability | What precision does the control or custody-transfer requirement demand? |
| Process compatibility | Wetted materials, temperature, pressure, chemical exposure, hygiene (e.g., sanitary fittings) |
| Response time | Fast loops (pressure, flow) vs slow loops (temperature, level) |
| Environment | Hazardous area classification (e.g., ATEX, IECEx, Class/Division), ingress protection, vibration, EMI |
| Output and communication | 4–20 mA, HART, fieldbus, pulse, IO-Link, compatibility with PLC hardware |
| Power | Loop-powered vs external supply |
| Safety | SIL rating if used in a safety instrumented function |
| Maintenance | Calibration interval, accessibility, diagnostics |

### Hazardous Areas

Devices in explosive atmospheres must be certified for the location. Two common approaches are **intrinsic safety (IS)**, which limits energy using barriers or isolators, and **explosion-proof/flameproof enclosures**. Certification schemes and marking vary by region (ATEX/IECEx in many regions; NEC/CEC Class-Division or Zone in North America).

### Wiring, Shielding, and Noise Immunity

- Use **shielded twisted-pair** cable for analog signals.
- Ground the shield at **one end** (typically the panel end) to avoid ground loops, unless the manufacturer specifies otherwise.
- Separate analog signal cables from power and VFD cables; cross them at right angles when they must cross.
- Use **signal isolators** when sharing loops between devices or where ground potential differences exist.
- Configure module **input filtering** to reject 50/60 Hz noise, balancing noise rejection against response time.

### Diagnostics and Fault Handling

| Fault | Typical Symptom | PLC Handling |
| --- | --- | --- |
| Wire break (4–20 mA) | Current below about 3.6 mA (NAMUR NE43 suggests thresholds around 3.6 and 21 mA, with values outside signaling failure) | Under-range alarm, bad-quality flag, fallback value |
| Short circuit | Current above about 21–22 mA | Over-range alarm |
| Sensor drift | Slow deviation from reference | Calibration schedule, cross-checks with redundant sensors |
| Stuck/frozen signal | Value does not change despite process changes | Rate-of-change or variance monitoring |
| Noise | Fluctuating reading | Filtering, shielding, grounding review |

Common program-level protections:

- **Quality flag** on every analog PV, propagated to alarms and control logic.
- **Deviation alarm** between redundant sensors (for example, 2oo3 voting for critical measurements).
- **Rate-of-change limit** to reject physically impossible jumps.
- **First-order filter** for noisy signals:

$$y_k = y_{k-1} + \alpha\,(x_k - y_{k-1}), \qquad 0 < \alpha \le 1$$

```iecst
FUNCTION_BLOCK FB_LowPass
VAR_INPUT
    X     : REAL;
    Alpha : REAL := 0.1;  // smaller = heavier filtering
END_VAR
VAR_OUTPUT
    Y     : REAL;
END_VAR
VAR
    Init  : BOOL := FALSE;
END_VAR

IF NOT Init THEN
    Y := X;
    Init := TRUE;
ELSE
    Y := Y + Alpha * (X - Y);
END_IF;
END_FUNCTION_BLOCK
```

### Calibration and Maintenance

- **Zero and span trim** adjusts transmitter output to match a known reference at 0% and 100%.
- **Loop check** verifies the entire signal path from sensor to PLC display by injecting a known signal (for example, using a loop calibrator).
- Use traceable reference instruments (deadweight testers, temperature dry-block calibrators, reference RTDs) at defined intervals.
- Record as-found and as-left data to track drift.
- Smart transmitters support configuration through HART communicators or asset management software.

**Example Loop Check Procedure**

1. Isolate the loop and notify operations.
2. Inject 4, 8, 12, 16, and 20 mA at the transmitter terminals with a loop calibrator.
3. Confirm the PLC raw value and engineering-unit value at each point.
4. Verify alarms, scaling, and HMI display.
5. Restore the loop and document results.

### Worked Example: Tank Filling Control

A water tank has a hydrostatic level transmitter (0–4 m, 4–20 mA), an inlet flowmeter (magnetic, pulse output), a discharge pressure transmitter, and a temperature RTD.

```iecst
PROGRAM PRG_TankControl
VAR
    LevelScaler   : FB_ScaleAnalog;
    PressScaler   : FB_ScaleAnalog;
    LevelM        : REAL;
    PressBar      : REAL;
    HighLevelSW   : BOOL;   // independent point-level switch
    InletValveCmd : BOOL;
    PumpRun       : BOOL;
    LevelBad      : BOOL;
END_VAR

LevelScaler(RawIn := AI_Level_Raw, EuMin := 0.0, EuMax := 4.0);
PressScaler(RawIn := AI_Press_Raw, EuMin := 0.0, EuMax := 10.0);

LevelM   := LevelScaler.EuOut;
PressBar := PressScaler.EuOut;
LevelBad := LevelScaler.OutOfRng;

// Fill logic with hysteresis
IF LevelBad OR HighLevelSW THEN
    InletValveCmd := FALSE;          // fail-safe
ELSIF LevelM < 1.0 THEN
    InletValveCmd := TRUE;
ELSIF LevelM > 3.5 THEN
    InletValveCmd := FALSE;
END_IF;

// Pump protection: require minimum level
PumpRun := (LevelM > 0.5) AND NOT LevelBad;
END_PROGRAM
```

**Output**

With the transmitter at 12 mA, the level reads 2.0 m, the inlet valve keeps its previous state within the 1.0–3.5 m hysteresis band, and the pump is permitted to run. If the loop current falls below the under-range threshold, `LevelBad` becomes TRUE, the inlet valve closes, and the pump stops. Actual behavior depends on module configuration and program implementation.

### Diagram: Sensor Signal Path

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 220" width="720" height="220" font-family="sans-serif" font-size="12">
<title>Sensor Signal Path (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-size="14" font-weight="bold">Sensor Signal Path (svg_diagram)</text>
<rect x="10" y="60" width="110" height="60" fill="#e8f0fe" stroke="#333" />
<text x="65" y="85" text-anchor="middle">Process</text>
<text x="65" y="102" text-anchor="middle">Variable</text>
<rect x="150" y="60" width="110" height="60" fill="#fef3e0" stroke="#333" />
<text x="205" y="85" text-anchor="middle">Sensing</text>
<text x="205" y="102" text-anchor="middle">Element</text>
<rect x="290" y="60" width="120" height="60" fill="#e6f4ea" stroke="#333" />
<text x="350" y="85" text-anchor="middle">Transmitter</text>
<text x="350" y="102" text-anchor="middle">4-20 mA / Bus</text>
<rect x="440" y="60" width="120" height="60" fill="#fce8e6" stroke="#333" />
<text x="500" y="85" text-anchor="middle">PLC Input</text>
<text x="500" y="102" text-anchor="middle">Module (ADC)</text>
<rect x="590" y="60" width="120" height="60" fill="#f3e8fd" stroke="#333" />
<text x="650" y="85" text-anchor="middle">Scaling +</text>
<text x="650" y="102" text-anchor="middle">Control Logic</text>
<line x1="120" y1="90" x2="150" y2="90" stroke="#333" marker-end="url(#a)" />
<line x1="260" y1="90" x2="290" y2="90" stroke="#333" marker-end="url(#a)" />
<line x1="410" y1="90" x2="440" y2="90" stroke="#333" marker-end="url(#a)" />
<line x1="560" y1="90" x2="590" y2="90" stroke="#333" marker-end="url(#a)" />
<text x="360" y="170" text-anchor="middle">Wiring, shielding, and isolation apply between transmitter and PLC input</text>
</svg>

### Quick Selection Guide

| Measurement | Common First Choices | Consider Alternatives When |
| --- | --- | --- |
| Pressure | Piezoresistive or capacitive transmitter | Corrosive media (diaphragm seal), pulsation (snubber), dynamic events (piezoelectric) |
| Temperature | Pt100 RTD (up to about 500 °C), Type K thermocouple (wider or hotter) | Very fast response (small TC), compact high sensitivity (thermistor) |
| Level | Guided-wave radar, hydrostatic transmitter | Foam or vapor (radar), solids (load cells, radar), overfill protection (independent switch) |
| Flow | Magmeter (conductive liquids), Coriolis (mass, high accuracy), vortex (steam) | Budget with DP flow (orifice), clean liquids (turbine), clamp-on retrofit (ultrasonic) |

### Common Pitfalls

- Forgetting square-root extraction on DP flow signals, or applying it twice when the transmitter already extracts it.
- Using thermocouple input modules with non-matching thermocouple type configuration.
- Ignoring cold-junction compensation errors from terminal temperature gradients.
- Using 2-wire RTDs over long cable runs.
- Assuming hydrostatic level readings are independent of density and temperature changes.
- Sampling pulse outputs with standard digital inputs.
- Grounding analog shields at both ends and creating ground loops.
- Using a single sensor for both control and safety protection.

### Conclusion

Pressure, temperature, level, and flow sensors form the measurement backbone of PLC-based control. Reliable systems depend on choosing a technology that matches the process, wiring and scaling the signal correctly, diagnosing faults in the PLC program, and calibrating on a defined schedule. Specifications and behavior vary by manufacturer and model, so device datasheets and module manuals remain the authority for ranges, accuracy, and fault thresholds.

**Related Topics**

- Analog input module configuration and resolution
- HART and smart transmitter diagnostics
- IO-Link sensor integration
- PID loop tuning for pressure, temperature, level, and flow
- Intrinsic safety barriers and hazardous area classification
- Safety instrumented functions and SIL-rated sensors
- Sensor redundancy and voting logic (2oo3)
- Signal conditioning, filtering, and isolators
- High-speed counter configuration
- Control valve sizing and actuator selection