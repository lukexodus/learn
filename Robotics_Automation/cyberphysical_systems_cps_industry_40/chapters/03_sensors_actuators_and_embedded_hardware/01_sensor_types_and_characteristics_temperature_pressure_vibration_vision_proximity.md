## Sensor Types and Characteristics: Temperature, Pressure, Vibration, Vision, Proximity


### Overview

Sensors form the perceptual layer of any Cyber-Physical System, converting physical phenomena into electrical signals that can be digitized, transmitted, and acted upon. This section covers five foundational sensor classes used pervasively in Industry 4.0 applications, with emphasis on operating principles, key performance characteristics, and selection criteria relevant to system design.

### Universal Sensor Characteristics

Before examining specific sensor types, the following characteristics apply across all sensor classes and govern selection decisions:

- **Accuracy** — closeness of a measurement to the true value, typically expressed as ±% of full scale (FS) or ±% of reading
- **Precision/Repeatability** — consistency of repeated measurements under identical conditions, independent of accuracy
- **Resolution** — smallest detectable change in the measured quantity
- **Range** — the span between minimum and maximum measurable values
- **Response time** — time required for the sensor output to reach a specified percentage (commonly 63.2%, i.e., one time constant $\tau$, or 90%/95%) of its final value following a step change in input
- **Drift** — change in sensor output over time under constant input, often thermally or aging-induced
- **Linearity** — deviation of the actual output curve from an ideal straight-line response across the range
- **Hysteresis** — difference in output for a given input depending on whether that input was approached from above or below

$$\text{Full Scale Accuracy Error} = \frac{|\text{measured} - \text{true}|}{\text{FS range}} \times 100\%$$

### Temperature Sensors

**Thermocouples**

Operate on the Seebeck effect: a junction of two dissimilar metals generates a voltage proportional to the temperature difference between the junction and a reference point.

$$V = \alpha \cdot (T_{junction} - T_{reference})$$

where $\alpha$ is the Seebeck coefficient (type-dependent, typically 40–60 µV/°C).

- **Types**: K (chromel-alumel, wide range −200°C to +1350°C, most common industrial type), J (iron-constantan, −40°C to +750°C), T (copper-constantan, high accuracy at low temperatures), N, R, S, B (high-temperature, noble-metal types for furnace applications)
- **Characteristics**: wide range, rugged, low cost, but nonlinear response (requires linearization via lookup table or polynomial), moderate accuracy (typically ±1–2°C without calibration), requires cold-junction compensation

**Resistance Temperature Detectors (RTDs)**

Exploit the near-linear increase in electrical resistance of pure metals (typically platinum) with temperature.

$$R_T = R_0 (1 + \alpha T + \beta T^2)$$

- **Common type**: Pt100 (100 Ω at 0°C), Pt1000
- **Characteristics**: high accuracy (±0.1°C achievable), excellent long-term stability, good linearity, but slower response than thermocouples, higher cost, requires excitation current (self-heating error must be managed), typically limited to approximately −200°C to +850°C

**Thermistors**

Semiconductor devices (metal oxide) exhibiting large resistance change with temperature, following an exponential rather than linear relationship.

$$R_T = R_0 \, e^{\beta \left(\frac{1}{T} - \frac{1}{T_0}\right)}$$

- **Types**: NTC (Negative Temperature Coefficient, resistance decreases with temperature — most common) and PTC (Positive Temperature Coefficient, used often for overcurrent/overtemperature protection rather than precision sensing)
- **Characteristics**: high sensitivity over a narrow range, low cost, fast response, but strongly nonlinear (requires compensation), limited range (typically −50°C to +150°C for standard NTC types)

**IR (Infrared) Temperature Sensors / Pyrometers**

Non-contact measurement via detection of blackbody radiation emitted by the target.

- **Characteristics**: enables measurement of moving, hazardous, or inaccessible targets; response affected by target emissivity ($\varepsilon$), which must be known or calibrated per material; susceptible to ambient reflection interference

### Pressure Sensors

**Strain-gauge based (piezoresistive)**

A diaphragm deflects under applied pressure, straining an attached or diffused resistive element (often in a Wheatstone bridge configuration) whose resistance changes proportionally to strain.

$$\frac{\Delta R}{R} = GF \times \varepsilon$$

where $GF$ is the gauge factor and $\varepsilon$ is mechanical strain.

- **Characteristics**: good linearity, widely used across industrial ranges, moderate cost, temperature-sensitive (requires compensation circuitry), available in absolute, gauge, and differential configurations

**Capacitive pressure sensors**

Pressure-induced diaphragm deflection changes the gap (and thus capacitance) between two conductive plates.

$$C = \frac{\varepsilon_0 \varepsilon_r A}{d}$$

- **Characteristics**: high sensitivity, good for low-pressure ranges, lower temperature sensitivity than piezoresistive types, but generally more nonlinear response requiring signal-conditioning compensation

**Piezoelectric pressure sensors**

Certain crystals (quartz, PZT ceramics) generate a charge proportional to applied mechanical stress.

- **Characteristics**: excellent for dynamic pressure measurement (rapidly changing pressures, e.g., combustion pressure, blast events); cannot measure true static/DC pressure since the charge dissipates over time (high-pass characteristic inherent to the sensing mechanism); very high frequency response and durability

**Configuration types** (applies across pressure sensor technologies):

- **Absolute pressure** — referenced to a sealed vacuum
- **Gauge pressure** — referenced to ambient atmospheric pressure
- **Differential pressure** — measures the difference between two applied pressure ports (used extensively for flow measurement via orifice plates/Venturi devices, and filter clog detection)

### Vibration Sensors

**Piezoelectric accelerometers**

Dominant technology for industrial vibration monitoring, exploiting the same piezoelectric effect: a seismic mass exerts force on a piezoelectric crystal proportional to acceleration, generating a proportional charge or (with integrated electronics) voltage output.

- **IEPE (Integrated Electronics Piezoelectric)** types include built-in charge amplifiers, simplifying cabling (standard coaxial cable, constant-current excitation) versus older charge-mode accelerometers requiring low-noise cable and external charge amplifiers
- **Characteristics**: wide frequency range (typically Hz to tens of kHz depending on model), rugged, self-generating (no external power needed for charge-mode variants), but cannot measure true DC/static acceleration (high-pass characteristic, same underlying limitation as piezoelectric pressure sensors)

**MEMS (Micro-Electro-Mechanical Systems) accelerometers**

Capacitive or piezoresistive sensing implemented at silicon-chip scale.

- **Characteristics**: low cost, small size, can measure DC/static acceleration (useful for tilt/orientation sensing in addition to vibration), lower dynamic range and typically lower frequency response ceiling than high-end piezoelectric types, increasingly used in low-cost condition-monitoring IIoT deployments given cost/integration advantages

**Key vibration analysis parameters**:

- **Time domain**: peak, RMS (Root Mean Square), crest factor $= \frac{\text{peak}}{\text{RMS}}$ — an early indicator of impacting/bearing defects
- **Frequency domain**: FFT-derived spectral analysis identifies characteristic fault frequencies (e.g., bearing defect frequencies, gear mesh frequencies, imbalance at 1× running speed)

$$\text{Crest Factor} = \frac{x_{peak}}{x_{RMS}}$$

[Fact] Vibration analysis is foundational to condition-based and predictive maintenance programs, since specific frequency signatures correlate with specific mechanical fault modes (bearing wear, misalignment, imbalance, looseness), enabling diagnosis prior to failure.

### Vision Sensors (Machine Vision)

**Sensor technologies**

- **CCD (Charge-Coupled Device)** — historically dominant for high image quality/low noise; charge is transferred serially across the sensor to a readout register, generally slower and higher power than CMOS
- **CMOS (Complementary Metal-Oxide-Semiconductor)** — now dominant in industrial vision due to lower cost, lower power, faster readout (each pixel has integrated readout circuitry), and continually improving noise performance; used in the overwhelming majority of current industrial cameras

**Key vision system characteristics**:

- **Resolution** — pixel count, determines minimum resolvable feature size given field of view
- **Frame rate** — frames per second, critical for high-speed inspection lines
- **Global shutter vs. rolling shutter** — global shutter captures all pixels simultaneously (essential for imaging fast-moving objects without motion distortion); rolling shutter exposes rows sequentially (cheaper, but introduces skew artifacts on moving subjects)
- **Spectral sensitivity** — visible RGB, monochrome (higher effective resolution/sensitivity for inspection tasks not requiring color discrimination), or extended into near-infrared (NIR) for specific material inspection tasks
- **3D vision technologies**:
  - **Stereo vision** — triangulation from two offset camera views, analogous to binocular depth perception
  - **Structured light** — projects a known pattern onto the object; deformation of the pattern encodes depth
  - **Time-of-Flight (ToF)** — measures the round-trip time of emitted light (typically infrared) to compute depth directly
  - **Laser triangulation / laser profilometry** — widely used for high-precision dimensional inspection on production lines

**Application categories**: presence/absence detection, dimensional/gauging inspection, surface defect detection, optical character recognition (OCR)/code reading, robotic guidance (pick-and-place, bin picking)

### Proximity Sensors

**Inductive proximity sensors**

Detect metallic objects via disruption of a high-frequency electromagnetic field generated by an internal coil (eddy currents induced in the target dampen the oscillator).

- **Characteristics**: no physical contact required, fast response, highly durable (no moving parts, sealed construction common), but limited to detecting **metallic** targets only; sensing range strongly dependent on target material and size (ferrous metals typically detected at greater range than non-ferrous)

**Capacitive proximity sensors**

Detect changes in capacitance caused by the presence of a target (conductive or non-conductive, including liquids, granular solids, and plastics) near the sensor's active face.

- **Characteristics**: can detect non-metallic materials (unlike inductive types), useful for level detection through container walls, but generally more susceptible to environmental interference (humidity, dust) than inductive types

**Photoelectric (optical) proximity sensors**

Use a light source (typically infrared or visible LED) and a receiver, detecting presence via interruption or reflection of the light beam.

- **Through-beam** — separate emitter and receiver, longest range and most reliable, requires alignment of two separate units
- **Retroreflective** — emitter/receiver combined in one housing, light bounces off a separate reflector, simpler installation than through-beam but shorter range
- **Diffuse (proximity mode)** — emitter/receiver combined, detects light reflected directly off the target itself, no separate reflector needed but range and reliability are strongly target-color/surface-dependent

**Ultrasonic proximity sensors**

Emit high-frequency sound waves and measure the time-of-flight of the echo to determine distance.

$$d = \frac{v_{sound} \times t}{2}$$

- **Characteristics**: detects virtually any material regardless of color or transparency (unlike photoelectric types, which can be fooled by clear/transparent or very dark targets), effective for liquid level sensing, but slower response than photoelectric/inductive types and sensitive to temperature (speed of sound in air varies with temperature) and target surface angle (soft or angled surfaces can scatter the return echo)

### Comparative Selection Summary

| Sensor Class | Best For | Key Limitation |
| --- | --- | --- |
| Thermocouple | Wide-range, rugged temperature sensing | Nonlinear, needs cold-junction compensation |
| RTD | High-accuracy, stable temperature sensing | Slower response, higher cost |
| Thermistor | Fast, low-cost, narrow-range temperature sensing | Highly nonlinear, limited range |
| Piezoresistive pressure | General industrial pressure sensing | Temperature-sensitive |
| Piezoelectric pressure | Dynamic/transient pressure events | Cannot measure static pressure |
| Piezoelectric accelerometer | Wide-bandwidth vibration/condition monitoring | Cannot measure DC acceleration |
| MEMS accelerometer | Low-cost IIoT vibration + tilt sensing | Lower dynamic range/bandwidth |
| CMOS vision | General industrial imaging, high-speed inspection | Requires adequate, controlled lighting |
| Inductive proximity | Fast, rugged metallic target detection | Metals only |
| Capacitive proximity | Non-metallic/liquid level detection | Environmentally sensitive |
| Photoelectric proximity | Long-range, precise presence detection | Affected by target color/transparency |
| Ultrasonic proximity | Material-agnostic distance/level sensing | Slower, temperature/angle sensitive |

### Sensor Selection Decision Flow

```mermaid
flowchart TD
    A[Define measurand: temp / pressure / vibration / presence / dimension] --> B{Contact or non-contact required?}
    B -- Contact OK --> C[Thermocouple / RTD / Thermistor / Strain gauge]
    B -- Non-contact required --> D{Target material known?}
    D -- Metallic only --> E[Inductive proximity]
    D -- Any material --> F{Static or dynamic measurement?}
    F -- Static/DC --> G[MEMS accelerometer / Capacitive / IR pyrometer]
    F -- Dynamic/transient --> H[Piezoelectric accelerometer or pressure sensor]
    D -- Visual/dimensional inspection --> I[Machine vision: CMOS + appropriate 3D method]
```

**Related Topics**

- Signal conditioning: amplification, filtering, and analog-to-digital conversion
- Sensor fusion and multi-sensor data integration architectures
- FFT-based vibration analysis and bearing fault frequency calculation
- Machine vision lighting techniques and lens selection
- IEC 62443 considerations for sensor network security
- Wireless sensor networks and IIoT sensor node power budgeting
- Calibration standards and traceability (NIST-traceable calibration)