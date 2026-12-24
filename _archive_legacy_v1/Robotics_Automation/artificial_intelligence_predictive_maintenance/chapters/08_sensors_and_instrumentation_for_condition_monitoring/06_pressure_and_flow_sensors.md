## Pressure and Flow Sensors

### Overview

Pressure and flow sensors monitor fluid-system parameters — hydraulic circuits, pneumatic systems, pumps, compressors, and process piping — that directly reflect mechanical wear, blockage, cavitation, and seal degradation. Unlike vibration or thermal sensing, which observe secondary physical effects of a fault, pressure and flow deviations often represent the most direct available measurement of a fluid system's functional performance, making them central to condition monitoring for rotating fluid machinery (pumps, compressors, hydraulic power units) and static fluid-handling systems (filters, valves, heat exchangers).

### Pressure Sensing

#### Transduction Technologies

- **Strain gauge (piezoresistive) pressure transducers**: pressure deflects a diaphragm, straining a bonded or diffused strain gauge bridge circuit; resistance change is proportional to applied pressure. The dominant industrial pressure sensing technology due to good accuracy, ruggedness, and moderate cost.
- **Capacitive pressure sensors**: pressure-induced diaphragm deflection changes capacitance between the diaphragm and a fixed electrode; offer high sensitivity and good stability, common in precision and low-pressure applications.
- **Piezoelectric pressure sensors**: generate charge proportional to dynamic pressure changes (analogous to piezoelectric accelerometers); well-suited to fast transient/dynamic pressure measurement (combustion pressure, pressure pulsation, water hammer events) but, like piezoelectric accelerometers, cannot measure true static/DC pressure due to inherent AC coupling.
- **Resonant pressure sensors**: pressure changes the resonant frequency of a mechanical element (often a vibrating quartz or silicon structure); offer very high accuracy and stability, used in precision/reference-grade applications (e.g., custody transfer metering).

**Key Points**

- Sensor selection depends critically on whether **static** (steady-state) or **dynamic** (transient/pulsating) pressure is the diagnostic target — piezoelectric sensors excel at the latter but are unsuitable for the former.
- **Gauge pressure** (relative to ambient atmospheric pressure) versus **absolute pressure** (relative to a true vacuum reference) versus **differential pressure** (difference between two points) must be matched to the diagnostic application; differential pressure sensing in particular is foundational to filter condition monitoring and flow measurement (see below).

#### Differential Pressure (DP) for Filter Condition Monitoring

Differential pressure across a filter element increases as the filter accumulates trapped contaminant, providing a direct, physically intuitive indicator of filter loading state.

**Key Points**

- DP-based filter condition monitoring is standard practice in hydraulic and lubrication systems, typically with a defined DP alarm threshold indicating the filter requires replacement before bypass valve opening (which would allow unfiltered fluid to bypass the filter element under excessive DP).
- **[Inference]** DP trend rate (not just absolute value) can provide useful early warning of abnormal contamination ingestion rate, since a rapidly rising DP trend may indicate an upstream contamination source requiring root cause investigation, distinct from the expected gradual DP rise of normal filter loading over its service life.

#### Pump and Compressor Discharge/Suction Pressure Monitoring

**Key Points**

- Declining discharge pressure (at constant speed/load) for centrifugal pumps and compressors is a classic indicator of internal wear (impeller wear, wear ring clearance increase, valve leakage in reciprocating compressors) reducing the machine's ability to develop head/pressure.
- Suction pressure monitoring is critical for **cavitation** detection and prevention: suction pressure dropping toward or below the fluid's vapor pressure at the operating temperature creates conditions for cavitation (vapor bubble formation and violent collapse), a highly damaging failure mode for pump impellers and can often be corroborated with a characteristic broadband high-frequency vibration/acoustic signature.
- Discharge pressure pulsation analysis (often via a piezoelectric dynamic pressure sensor) is used in reciprocating compressor diagnostics to detect valve faults, since a failing suction or discharge valve alters the characteristic pressure-time waveform shape within each compression cycle.

### Flow Sensing

#### Differential Pressure Flow Meters

Based on the Bernoulli principle: a flow restriction (orifice plate, venturi tube, flow nozzle) creates a pressure drop proportional to the square of the flow rate:

$$Q = C_d A \sqrt{\frac{2\Delta P}{\rho}}$$

where $Q$ is volumetric flow rate, $C_d$ is a discharge coefficient (empirically or standard-derived, e.g., per ISO 5167), $A$ is the restriction's cross-sectional area, $\Delta P$ is the measured differential pressure, and $\rho$ is fluid density.

**Key Points**

- Well-established, standardized (ISO 5167), and robust technology, but the square-root relationship compresses low-flow measurement resolution and accuracy, and installation requires specified straight-pipe run lengths upstream/downstream to ensure fully developed flow profile for accuracy.
- Orifice plates are subject to wear and edge erosion over time, which shifts the discharge coefficient and introduces measurement drift, requiring periodic inspection/replacement for sustained accuracy — itself sometimes a target of condition monitoring in critical metering applications.

#### Turbine Flow Meters

A rotor with blades spins at a rate proportional to fluid velocity; rotational speed (sensed via a magnetic pickup counting blade passages) is converted to volumetric flow.

**Key Points**

- Good accuracy for clean fluids at moderate-to-high flow rates; bearing wear in the turbine rotor itself is a documented failure/drift mechanism, making the meter's own mechanical condition a monitoring consideration in critical metering applications.
- Performance degrades with fluid viscosity changes and is sensitive to upstream flow disturbances, similar to differential pressure meters, requiring adequate straight-run piping or flow conditioning.

#### Ultrasonic Flow Meters

Measure flow velocity via the transit-time difference (or Doppler shift, for particle/bubble-laden flows) of ultrasonic pulses transmitted with and against the flow direction.

**Key Points**

- **Clamp-on (non-invasive) ultrasonic flow meters** mount externally on the pipe wall without requiring process penetration, offering significant installation advantages for retrofit condition monitoring applications where process shutdown for invasive sensor installation is costly or impractical.
- **Transit-time** ultrasonic meters require relatively clean fluid (few entrained particles/bubbles that would scatter the acoustic signal); **Doppler-type** ultrasonic meters instead rely on such particles/bubbles to generate a measurable signal, making them better suited to slurries or aerated flows where transit-time types would struggle.
- No moving parts and no flow obstruction, generally offering good long-term reliability and lower maintenance burden compared to mechanical (turbine, positive displacement) flow meters.

#### Coriolis Mass Flow Meters

Measure mass flow directly (rather than inferring mass flow from volumetric flow and a separately measured or assumed density) by detecting the Coriolis-effect-induced phase shift or deflection in a vibrating tube through which the fluid flows.

**Key Points**

- Provides simultaneous mass flow and fluid density measurement from a single instrument, valued for high accuracy and insensitivity to fluid viscosity and flow profile compared to differential-pressure or turbine methods.
- Higher cost than most alternative flow technologies, generally reserved for high-value or high-accuracy-critical metering and process applications rather than routine condition-monitoring flow trending.

#### Positive Displacement (PD) Flow Meters

Mechanically partition flow into discrete, known volumes (via rotating gears, pistons, or oscillating pistons) and count the number of partitions to determine total volume.

**Key Points**

- High accuracy, particularly for viscous fluids (e.g., fuel oil, lubricants) where differential-pressure and turbine meters perform relatively poorly.
- Mechanical wear of the internal displacement elements over time is itself a monitored degradation mode, since wear increases internal slip/leakage past the moving elements, causing under-registration of actual flow that develops gradually and can go unnoticed without periodic calibration verification.

### Pressure/Flow Sensor Selection Summary

| Technology | Fluid Type Suitability | Accuracy | Invasiveness | Key PdM Application |
| --- | --- | --- | --- | --- |
| Strain gauge pressure | General purpose | Good | Invasive (wetted diaphragm) | General static pressure trending, pump/compressor discharge |
| Piezoelectric pressure | Dynamic/transient only | High (dynamic) | Invasive | Pulsation analysis, valve fault detection (reciprocating compressors) |
| DP orifice/venturi flow | Clean liquids/gases | Moderate-Good | Invasive | Standardized process flow measurement |
| Turbine flow | Clean liquids | Good | Invasive | Flow trending, lubrication oil flow verification |
| Ultrasonic (clamp-on) | General purpose, retrofit-friendly | Good | Non-invasive | Retrofit condition monitoring, cooling water flow verification |
| Coriolis mass flow | General purpose, high-value process | High | Invasive | High-accuracy mass flow + density, custody transfer |
| Positive displacement | Viscous fluids | High | Invasive | Lubricant/fuel flow metering |

### Combined Pressure-Flow Diagnostics: Pump Performance Curve Monitoring

A centrifugal pump's operating point (flow rate vs. discharge head) should trace a known performance curve established at commissioning. Deviation from this curve — e.g., reduced head at a given flow rate, or reduced flow at a given head — is a well-established, physically direct indicator of internal wear (impeller erosion, wear ring clearance growth, internal recirculation).

**Example**: A boiler feedwater pump's discharge pressure at a fixed, metered flow rate declines by 8% over six months of operation at constant speed. Cross-referencing against the pump's original performance curve indicates wear-ring clearance growth consistent with normal erosive wear from feedwater treatment chemistry, providing a quantifiable degradation trend directly comparable to the manufacturer's original curve, distinct from and complementary to any vibration-based bearing or impeller imbalance diagnosis on the same machine.

### Pressure and Flow Sensing Signal Chain

```mermaid
flowchart TD
    A[Process Fluid System] --> B{Measurement Type}
    B -->|Static/Steady-State Pressure| C[Strain Gauge / Capacitive Pressure Sensor]
    B -->|Dynamic/Pulsating Pressure| D[Piezoelectric Pressure Sensor]
    B -->|Flow Rate| E{Flow Meter Technology}
    E -->|Clean Fluid, Standardized| F[DP Orifice / Venturi]
    E -->|Retrofit, Non-Invasive| G[Clamp-On Ultrasonic]
    E -->|High Accuracy Mass Flow| H[Coriolis Meter]
    E -->|Viscous Fluid| I[Positive Displacement]
    C --> J[Discharge/Suction Pressure Trending]
    D --> K[Pulsation / Valve Fault Analysis]
    F --> L[Volumetric Flow Trend]
    G --> L
    H --> M[Mass Flow + Density Trend]
    I --> L
    J --> N[Pump/Compressor Performance Curve Comparison]
    L --> N
    M --> N
    K --> O[PdM Feature Store / Alarming]
    N --> O
```

### Pump Performance Curve Deviation Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Pump Head-Flow Curve: Baseline vs Worn (svg_diagram)</text>
<line x1="80" y1="270" x2="720" y2="270" stroke="#333" stroke-width="2" />
<line x1="80" y1="270" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="300" font-size="12" text-anchor="middle">Flow Rate (Q)</text>
<text x="35" y="160" font-size="12" text-anchor="middle" transform="rotate(-90,35,160)">Discharge Head</text>
<path d="M 90,80 Q 300,100 400,150 Q 550,220 700,260" stroke="#357" stroke-width="2.5" fill="none" />
<text x="600" y="150" font-size="11" fill="#357">Baseline (commissioning) curve</text>
<path d="M 90,110 Q 300,140 400,190 Q 550,250 690,268" stroke="#b33" stroke-width="2.5" fill="none" stroke-dasharray="6,4" />
<text x="580" y="260" font-size="11" fill="#b33">Worn impeller / wear-ring curve</text>
<line x1="400" y1="150" x2="400" y2="190" stroke="#666" stroke-width="1.5" />
<text x="420" y="172" font-size="10" fill="#666">Head deficit at fixed flow</text>
</svg>

**Related Topics**

- ISO 5167 Differential Pressure Flow Measurement Standards
- Centrifugal Pump Performance Curve Analysis and Wear Ring Clearance Monitoring
- Cavitation Detection via Suction Pressure and Acoustic/Vibration Signatures
- Reciprocating Compressor Valve Fault Diagnosis via Dynamic Pressure Analysis
- Hydraulic System Contamination Control and Differential Pressure Filter Monitoring
- Sensor Fusion of Flow, Pressure, Vibration, and Oil Analysis for Rotating Fluid Machinery