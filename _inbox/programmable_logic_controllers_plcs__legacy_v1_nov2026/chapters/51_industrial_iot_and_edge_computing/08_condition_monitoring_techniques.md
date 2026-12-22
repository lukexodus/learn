## Condition Monitoring Techniques


### Overview

**Condition monitoring (CM)** is the continuous or periodic measurement of physical parameters that indicate the health of machinery (vibration, temperature, current, pressure, lubricant state, cycle timing) so that developing faults are detected before they cause functional failure. It is the data-acquisition and diagnosis foundation of **condition-based maintenance (CBM)** and **predictive maintenance (PdM)**.

A **Programmable Logic Controller (PLC)** is a deterministic industrial controller that scans inputs, executes logic, and updates outputs in a cyclic task. In a condition monitoring architecture the PLC already sits next to the machine, owns many of the relevant signals (drive data, temperatures, positions, pressures, step timings), and can act immediately on a detected fault (warn, derate, or trip). **Edge computing** extends this by adding a nearby computing node (an industrial PC, gateway, or container host) that performs heavier analytics (FFT, envelope analysis, machine learning) and forwards compact results to enterprise systems (Industrial IoT, IIoT).

**Key Points**

- CM answers four questions: *Is something changing?* (detection), *What is changing?* (diagnosis), *How bad is it?* (severity), *How long until it matters?* (prognosis).
- No single technique covers all failure modes. Vibration excels for rotating machinery, oil analysis for lubricated wear, thermography for electrical and thermal faults, motor current for electrical and load faults, and process-signature monitoring for valves, actuators, and pneumatic or hydraulic systems.
- The PLC is best used for deterministic, low-latency feature extraction, limit checks, and protection. The edge node is best used for spectral analysis, adaptive baselines, and ML. The cloud or enterprise layer is best used for fleet-level analytics, long-term storage, and work-order generation.
- Sending features and events instead of raw waveforms keeps bandwidth and storage manageable. Raw data should be captured on demand (event-triggered with a pre-trigger buffer).
- Thresholds only make sense relative to an operating state (speed, load, product), so condition data must be gated or normalized by machine state.

### Maintenance Strategies and the P-F Curve

| Strategy | Trigger for maintenance | Strength | Weakness |
| --- | --- | --- | --- |
| Reactive (run-to-failure) | Failure occurs | No monitoring cost | Unplanned downtime, secondary damage, safety risk |
| Preventive (time or usage based) | Calendar or runtime counter | Predictable scheduling | Over-maintenance, infant-mortality induced by intervention |
| Condition-based | Measured condition crosses a limit | Maintenance on actual need | Requires sensors, baselines, and discipline |
| Predictive | Model-estimated remaining useful life (RUL) | Optimal planning window | Needs data history and validated models |

The **P-F curve** describes equipment condition over time. **P** (potential failure) is the earliest point at which a developing fault becomes detectable. **F** (functional failure) is the point at which the asset can no longer perform its function. The **P-F interval** is the time between them. A monitoring technique is only useful if its sampling interval is comfortably shorter than the P-F interval (a common rule of thumb is to inspect at no more than half the P-F interval).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-labelledby="pf-title">
<title id="pf-title">P-F Curve and Detection Windows (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">P-F Curve and Detection Windows (svg_diagram)</text>
<line x1="80" y1="300" x2="860" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#pfarr)" />
<line x1="80" y1="300" x2="80" y2="45" stroke="#333333" stroke-width="2" marker-end="url(#pfarr)" />
<text x="850" y="320" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">Time</text>
<text x="30" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 30 175)">Equipment condition</text>
<line x1="80" y1="270" x2="860" y2="270" stroke="#aa3333" stroke-width="1" stroke-dasharray="6,4" />
<text x="95" y="262" font-family="sans-serif" font-size="11" fill="#aa3333">Functional failure threshold</text>
<path d="M 80 70 C 300 68, 420 75, 500 110 C 570 140, 640 215, 740 270" fill="none" stroke="#1f5fa8" stroke-width="3" />
<circle cx="500" cy="110" r="6" fill="#e8a317" stroke="#333333" />
<circle cx="740" cy="270" r="6" fill="#cc2222" stroke="#333333" />
<text x="470" y="95" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">P: fault first detectable</text>
<text x="755" y="250" font-family="sans-serif" font-size="12" fill="#111111">F: functional failure</text>
<line x1="500" y1="116" x2="500" y2="345" stroke="#777777" stroke-dasharray="3,3" />
<line x1="740" y1="276" x2="740" y2="345" stroke="#777777" stroke-dasharray="3,3" />
<line x1="505" y1="340" x2="735" y2="340" stroke="#333333" stroke-width="1.5" marker-start="url(#pfarr)" marker-end="url(#pfarr)" />
<text x="620" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">P-F interval</text>
<rect x="590" y="45" width="285" height="92" fill="#f4f4f4" stroke="#999999" />
<text x="600" y="63" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Typical detection order (earliest to latest)</text>
<text x="600" y="80" font-family="sans-serif" font-size="11" fill="#111111">1. Oil debris, ultrasound, envelope vibration</text>
<text x="600" y="96" font-family="sans-serif" font-size="11" fill="#111111">2. Overall vibration velocity, current signature</text>
<text x="600" y="112" font-family="sans-serif" font-size="11" fill="#111111">3. Temperature rise, thermography</text>
<text x="600" y="128" font-family="sans-serif" font-size="11" fill="#111111">4. Audible noise, smell, smoke</text>
</svg>

### Role of the PLC in Condition Monitoring

The PLC contributes in five ways:

1. **Signal source:** analog inputs (4-20 mA vibration transmitters, RTD/thermocouple modules, pressure and flow transmitters), IEPE or high-speed modules, drive telemetry over fieldbus (motor current, torque estimate, speed, drive temperature), and discrete position feedback.
2. **Context provider:** machine state (running, ramping, idle), recipe or product, speed setpoint, load, and ambient conditions. These are essential for state-gated analysis.
3. **Local feature extraction and limit checking:** RMS, peak, crest factor, rate of change, moving averages, and counters executed in the PLC task.
4. **Protection and response:** alarm annunciation, derating, safe stop, and interlocks. Safety functions must remain in the certified safety logic, not in analytic code.
5. **Data publisher:** exposes health tags through OPC UA, MQTT, or vendor protocols to the edge and enterprise layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img" aria-labelledby="arch-title">
<title id="arch-title">Condition Monitoring Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Condition Monitoring Data Flow (svg_diagram)</text>
<rect x="20" y="50" width="185" height="210" rx="6" fill="#e6f0fa" stroke="#1f5fa8" />
<text x="112" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Machine and Sensors</text>
<text x="32" y="105" font-family="sans-serif" font-size="12" fill="#111111">Accelerometers (IEPE/MEMS)</text>
<text x="32" y="129" font-family="sans-serif" font-size="12" fill="#111111">RTD / thermocouples</text>
<text x="32" y="153" font-family="sans-serif" font-size="12" fill="#111111">Current transformers</text>
<text x="32" y="177" font-family="sans-serif" font-size="12" fill="#111111">Drive telemetry</text>
<text x="32" y="201" font-family="sans-serif" font-size="12" fill="#111111">Pressure / flow / position</text>
<rect x="245" y="50" width="185" height="210" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="337" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC (deterministic)</text>
<text x="257" y="105" font-family="sans-serif" font-size="12" fill="#111111">High-speed / IEPE input</text>
<text x="257" y="129" font-family="sans-serif" font-size="12" fill="#111111">RMS, peak, crest factor</text>
<text x="257" y="153" font-family="sans-serif" font-size="12" fill="#111111">Limits, rate of change</text>
<text x="257" y="177" font-family="sans-serif" font-size="12" fill="#111111">Machine-state gating</text>
<text x="257" y="201" font-family="sans-serif" font-size="12" fill="#111111">Alarm, derate, trip logic</text>
<rect x="470" y="50" width="185" height="210" rx="6" fill="#fff4e0" stroke="#e08a00" />
<text x="562" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge Gateway / IPC</text>
<text x="482" y="105" font-family="sans-serif" font-size="12" fill="#111111">FFT, envelope analysis</text>
<text x="482" y="129" font-family="sans-serif" font-size="12" fill="#111111">Baselines, anomaly models</text>
<text x="482" y="153" font-family="sans-serif" font-size="12" fill="#111111">Store-and-forward buffer</text>
<text x="482" y="177" font-family="sans-serif" font-size="12" fill="#111111">OPC UA to MQTT bridge</text>
<text x="482" y="201" font-family="sans-serif" font-size="12" fill="#111111">Event-triggered raw capture</text>
<rect x="695" y="50" width="185" height="210" rx="6" fill="#f3e8fa" stroke="#7b3fa0" />
<text x="787" y="75" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise / Cloud</text>
<text x="707" y="105" font-family="sans-serif" font-size="12" fill="#111111">Historian, dashboards</text>
<text x="707" y="129" font-family="sans-serif" font-size="12" fill="#111111">Fleet analytics, RUL</text>
<text x="707" y="153" font-family="sans-serif" font-size="12" fill="#111111">CMMS work orders</text>
<text x="707" y="177" font-family="sans-serif" font-size="12" fill="#111111">Model training, versioning</text>
<text x="707" y="201" font-family="sans-serif" font-size="12" fill="#111111">Reporting, audit trail</text>
<line x1="205" y1="155" x2="245" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#archarr)" />
<line x1="430" y1="155" x2="470" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#archarr)" />
<line x1="655" y1="155" x2="695" y2="155" stroke="#333333" stroke-width="2" marker-end="url(#archarr)" />
<text x="225" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">analog / fieldbus</text>
<text x="450" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">OPC UA / vendor API</text>
<text x="675" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MQTT / HTTPS</text>
</svg>

**Workload Allocation Across Layers**

| Task | PLC | Edge | Cloud |
| --- | --- | --- | --- |
| Overall RMS, peak, crest factor | Yes | Optional | No |
| Limit checks, alarm latching, trip | Yes | No | No |
| FFT, order tracking, envelope spectrum | Limited (vendor-dependent) | Yes | Optional |
| Adaptive baselines, anomaly detection | Rare | Yes | Yes (training) |
| RUL estimation, fleet comparison | No | Optional | Yes |
| Work-order generation | No | No | Yes (CMMS) |

### ISO 13374 Processing Model

**ISO 13374** defines a functional architecture for condition monitoring data processing and communication. Its six blocks map cleanly onto PLC, edge, and enterprise layers:

- **Data Acquisition (DA):** sensor signals converted to digital values.
- **Data Manipulation (DM):** filtering, feature extraction, spectra.
- **State Detection (SD):** comparison with baselines and limits, producing normal/abnormal indications.
- **Health Assessment (HA):** diagnosis of the fault type and severity.
- **Prognostics Assessment (PA):** projection of future health and RUL.
- **Advisory Generation (AG):** maintenance recommendations and work orders.

```mermaid
flowchart LR
    S[Sensors and Transducers] --> DA[Data Acquisition]
    DA --> DM[Data Manipulation]
    DM --> SD[State Detection]
    SD --> HA[Health Assessment]
    HA --> PA[Prognostics Assessment]
    PA --> AG[Advisory Generation]
    CTX[Machine State and Process Context] --> SD
    CTX --> HA
    AG --> CMMS[CMMS and Operator HMI]
```

### Technique Catalog

#### Vibration Analysis

Vibration monitoring is the most widely applied technique for rotating machinery (motors, pumps, fans, compressors, gearboxes, spindles) because most mechanical faults change the dynamic forces on bearings and housings.

**Measurement quantities**

For a sinusoidal component at frequency $f$, acceleration $a$, velocity $v$, and displacement $d$ are related by:

$$v = \frac{a}{2\pi f}, \qquad d = \frac{v}{2\pi f}$$

| Quantity | Best frequency range | Typical use |
| --- | --- | --- |
| Displacement (µm) | Below about 10 Hz to 1 kHz | Shaft motion on sleeve-bearing machines (proximity probes) |
| Velocity (mm/s RMS) | About 10 Hz to 1 kHz | General machine severity (ISO 20816 family) |
| Acceleration (g) | Above about 1 kHz | Rolling-element bearings, gear mesh, impacting |

**Sensor options**

| Sensor | Output | Notes |
| --- | --- | --- |
| IEPE (ICP) piezoelectric accelerometer | Voltage, powered by a constant-current source | Wide bandwidth and low noise. Needs an IEPE-capable input and a dynamic (kHz-range) sampling path. |
| MEMS accelerometer | Digital (SPI/I2C) or analog | Low cost, good for low-to-mid frequencies. Bandwidth and noise floor depend on the part. |
| Eddy-current proximity probe | Voltage, gap-proportional | Measures relative shaft motion and position, mainly on sleeve-bearing turbomachinery. |
| Vibration transmitter | 4-20 mA proportional to RMS velocity | Easy PLC integration on a standard analog card. No spectrum, so only an overall value. |
| Smart wireless or IO-Link vibration sensor | Digital features (RMS, temperature, sometimes spectrum) | Features are computed in the sensor and delivered over IO-Link or a wireless gateway. Available features vary by product. |

**Time-domain features**

For $N$ samples $x_i$ with mean $\mu$ and standard deviation $\sigma$:

$$x_{rms} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$



$$CF = \frac{\max|x_i|}{x_{rms}}$$



$$K = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i-\mu)^4}{\sigma^4}$$

- RMS tracks overall energy (unbalance, misalignment, looseness, advanced bearing wear).
- Crest factor and kurtosis are sensitive to impulsive content. A healthy random signal has $K \approx 3$ (Gaussian), and rising kurtosis often indicates early bearing damage. Both can fall again as damage becomes widespread, so they should not be used alone.

**Frequency-domain analysis**

The FFT converts a time record into a spectrum. Key relationships:

$$\Delta f = \frac{f_s}{N}, \qquad f_{max} \approx \frac{f_s}{2.56}$$

where $f_s$ is the sampling rate and $N$ is the record length. Example: $f_s = 25600$ Hz and $N = 8192$ give $\Delta f \approx 3.125$ Hz and a usable band of about 10 kHz.

Common fault signatures (with $f_r$ = shaft rotational frequency):

| Fault | Typical spectral signature |
| --- | --- |
| Unbalance | Dominant $1\times f_r$, radial |
| Angular or parallel misalignment | $1\times$, strong $2\times f_r$, axial component |
| Mechanical looseness | Multiple harmonics, sometimes sub-harmonics ($0.5\times$) |
| Rolling-element bearing defect | Bearing fault frequencies (and harmonics) in the envelope spectrum, high-frequency resonance excitation |
| Gear wear or tooth damage | Gear mesh frequency $GMF = N_{teeth}\times f_r$ with sidebands at $f_r$ spacing |
| Blade or vane problems | Blade-pass frequency $= N_{blades}\times f_r$ |
| Electrical (rotor or stator) | Components at line frequency or twice line frequency, slip-related sidebands |

**Bearing fault frequencies**

For a rolling-element bearing with $N_b$ rolling elements, ball (roller) diameter $B_d$, pitch diameter $P_d$, contact angle $\phi$, and shaft frequency $f_r$:

$$BPFO = \frac{N_b}{2} f_r\left(1-\frac{B_d}{P_d}\cos\phi\right)$$



$$BPFI = \frac{N_b}{2} f_r\left(1+\frac{B_d}{P_d}\cos\phi\right)$$



$$BSF = \frac{P_d}{2B_d} f_r\left(1-\left(\frac{B_d}{P_d}\cos\phi\right)^2\right)$$



$$FTF = \frac{f_r}{2}\left(1-\frac{B_d}{P_d}\cos\phi\right)$$

BPFO is the ball pass frequency of the outer race, BPFI of the inner race, BSF the ball spin frequency, and FTF the cage (fundamental train) frequency.

**Example**

A deep-groove bearing with $N_b=9$, $B_d=7.94$ mm, $P_d=39.04$ mm, $\phi=0$ on a 4-pole motor at 1800 RPM ($f_r=30$ Hz). Here $B_d/P_d \approx 0.2034$:

- $BPFO \approx 4.5 \times 30 \times 0.7966 \approx 107.5$ Hz
- $BPFI \approx 4.5 \times 30 \times 1.2034 \approx 162.5$ Hz
- $BSF \approx 70.7$ Hz
- $FTF \approx 11.95$ Hz

Real bearings exhibit slip, so measured frequencies deviate slightly (commonly a few percent) from the kinematic values. Search windows rather than exact bins should be used.

**Envelope (demodulation) analysis**

Early bearing defects produce short impacts that excite structural resonances in the kHz range. The technique is:

1. Band-pass filter the signal around a resonance (for example 3-10 kHz).
2. Rectify and compute the envelope, typically via the Hilbert transform.
3. Remove the mean and compute the FFT of the envelope.
4. Look for peaks at BPFO, BPFI, BSF, or FTF and their harmonics.

**Severity evaluation (ISO 20816 / ISO 10816 family)**

The standards classify broadband vibration velocity (RMS, 10-1000 Hz) into evaluation zones: **A** (newly commissioned), **B** (acceptable for unrestricted long-term operation), **C** (acceptable only for a limited period), and **D** (damage likely). The values below are representative boundary values for non-rotating-part measurements on industrial machines (ISO 10816-3 values, carried into the 20816-3 revision). Confirm them against the licensed edition applicable to the machine class before use.

| Machine group | Foundation | A/B | B/C | C/D (mm/s RMS) |
| --- | --- | --- | --- | --- |
| Group 2 (15-300 kW) | Rigid | 1.4 | 2.8 | 4.5 |
| Group 2 (15-300 kW) | Flexible | 2.3 | 4.5 | 7.1 |
| Group 1 (above 300 kW) | Rigid | 2.3 | 4.5 | 7.1 |
| Group 1 (above 300 kW) | Flexible | 3.5 | 7.1 | 11.0 |

#### Temperature Monitoring

Temperature is simple to measure and highly PLC-friendly. It detects friction (bearings, couplings), electrical resistance (loose terminations, overloaded windings), cooling failures, and process drift.

- **Sensors:** Pt100/Pt1000 RTDs (IEC 60751) for accuracy and stability, thermocouples (types K, J, T) for wide range, embedded winding RTDs or PTC thermistors in motors, and IR or fiber sensors for non-contact needs.
- **Features:** absolute value, rise over ambient $T_{rise} = T_{meas} - T_{amb}$, rate of rise $dT/dt$, phase-to-phase difference (three-phase equipment), and differential between inlet and outlet (heat exchangers).
- **Insulation aging heuristic:** a widely quoted rule of thumb says winding insulation life roughly halves for every 10 °C above the rated temperature [Inference: an Arrhenius-based approximation, not a guarantee for a specific insulation system].
- **Practical points:** compensate for ambient and load. Use averaging or filtering for noisy channels. Treat open-circuit and out-of-range readings (sensor faults) as a separate diagnostic from true high temperature.

#### Motor Current and Electrical Signature Analysis

**Motor current signature analysis (MCSA)** uses the stator current as a non-intrusive sensor. The motor acts as a transducer for rotor, load, and driven-equipment problems.

For a motor on line frequency $f_s$ with slip $s = \frac{n_s - n_r}{n_s}$, broken rotor bars create sidebands around the supply frequency at:

$$f_{sb} = f_s(1 \pm 2s)$$

**Example:** a 4-pole motor on a 60 Hz supply has synchronous speed 1800 RPM. At 1764 RPM the slip is $s = 0.02$, so sidebands appear at $60(1\pm0.04)$, which is 57.6 Hz and 62.4 Hz. The amplitude of these sidebands relative to the line component (in dB) is the key indicator. Resolving sidebands this close to the line frequency requires a fine frequency resolution and a steady load.

Additional electrical indicators that a PLC can monitor directly:

- **Current unbalance:** $\%\,unbalance = \frac{\max|I_k - I_{avg}|}{I_{avg}}\times 100$
- **Power factor and kW trend** versus load or throughput
- **Total harmonic distortion (THD)** of current and voltage
- **Insulation resistance** (periodic megger or online insulation monitors)
- **Partial discharge** on medium- and high-voltage assets (specialized sensors)

For variable frequency drives (VFDs), the drive already measures current, torque estimate, DC bus voltage, and heat-sink temperature. Reading these over the fieldbus gives "free" condition data without extra sensors. Drive-based estimates are typically less detailed than a dedicated analyzer.

#### Oil and Lubricant Analysis

Lubricant condition reveals wear, contamination, and oil degradation in gearboxes, hydraulics, compressors, and engines.

| Parameter | What it indicates | Method |
| --- | --- | --- |
| Particle count (ISO 4406 code, for example 18/16/13) | Contamination and wear debris | Lab or online particle counter |
| Ferrous/non-ferrous debris | Wear mode and component | Inductive debris sensor, wear-metal spectroscopy |
| Viscosity | Oil degradation, wrong oil, dilution | Lab or inline viscometer |
| Water content (ppm or % saturation) | Seal leaks, condensation | Capacitive humidity sensor, Karl Fischer (lab) |
| Total acid number (TAN) / oxidation | Lubricant aging | Lab analysis |
| Filter differential pressure | Filter loading | Pressure sensors on filter |

ISO 4406 reports counts of particles larger than 4, 6, and 14 µm per mL on a logarithmic scale, so each code number increase roughly doubles the particle count. Online sensors and filter differential pressure switches integrate directly into PLC inputs. Laboratory results are typically entered manually or through the CMMS.

#### Acoustic Emission and Ultrasound

Airborne and structure-borne ultrasound (roughly 20-100 kHz) captures friction, impacting, and turbulence that vibration may miss, especially on very slow machines.

- Slow-speed bearings (below about 100 RPM), where vibration energy is weak.
- Lubrication management (amplitude changes as grease film breaks down).
- Compressed-air, steam, and vacuum leaks; steam trap functionality.
- Electrical corona, tracking, and arcing in switchgear.

Sensors often output a heterodyned (frequency-shifted) audible signal and an overall dB level. The dB level, or a 4-20 mA scaled value, can be trended in the PLC.

#### Process and Performance-Based Monitoring

This category uses signals the PLC already has and is often the cheapest and fastest to deploy.

**Pumps and fans:** compare measured flow, head, and power against the reference curve. Hydraulic efficiency:

$$\eta = \frac{\rho\, g\, Q\, H}{P_{shaft}}$$

where $\rho$ is fluid density, $g$ gravitational acceleration, $Q$ volumetric flow, $H$ head, and $P_{shaft}$ shaft power. A falling $\eta$ at a given operating point indicates wear, fouling, or recirculation. Suction/discharge pressure noise plus high-frequency vibration can indicate cavitation.

**Valves and actuators:** stroke time, breakaway pressure/current, and position-versus-command deviation (positioner diagnostics over HART or fieldbus).

**Pneumatic and hydraulic cylinders:** travel time between end-position sensors, pressure decay (leak test), and cycle air or oil consumption.

**Sequence step timing (PLC-native):** the PLC measures the time between a command and its confirming feedback for each step. A slow drift in step time is an early indicator of friction, wear, leakage, or supply degradation.

**Conveyors, mixers, and spindles:** motor current versus load or product, belt slip (speed versus drive reference), and torque ripple.

**Energy and power quality:** energy per unit of output (kWh/unit) is a sensitive aggregate health metric. A creeping increase often precedes mechanical failure.

#### Infrared Thermography

Thermal imaging provides a surface temperature map and quickly locates hot spots in electrical panels, motor and bearing housings, couplings, steam lines, refractories, and insulation. It is traditionally a periodic, route-based inspection, but fixed thermal cameras and line-scan or spot sensors can be integrated for continuous monitoring of critical points (for example, busbar joints). Accuracy depends on emissivity setting, reflected temperature, distance, and load at the time of inspection.

#### Other Techniques

- **Torque and strain monitoring:** strain-gauge torque transducers or torsional vibration for shafts and couplings.
- **Machine vision:** wear, leaks, belt tracking, and product-quality indicators that correlate with machine health.
- **Shaft position and axial thrust:** proximity probes for thrust-bearing wear.
- **Noise (audible) analysis:** microphone-based anomaly detection as a low-cost complement.
- **Corrosion and thickness monitoring:** ultrasonic thickness sensors on pipes and vessels.

### Technique Selection Matrix

| Technique | Primary failure modes detected | Typical lead time | Integration effort with PLC/edge | Key limitations |
| --- | --- | --- | --- | --- |
| Vibration (overall) | Unbalance, misalignment, looseness, late-stage bearing wear | Weeks to days | Low (4-20 mA) to medium (IEPE module) | Overall value is insensitive to early bearing faults |
| Vibration (spectrum/envelope) | Bearing, gear, shaft faults | Months to weeks | Medium to high (edge) | Needs speed reference, expertise, mounting quality |
| Temperature | Overload, friction, cooling loss, loose connections | Hours to days | Low | Late indicator for mechanical faults |
| MCSA / drive data | Rotor bars, eccentricity, load changes, phase unbalance | Weeks to days | Low to medium | Needs steady load for fine resolution |
| Oil analysis | Wear, contamination, lubricant degradation | Months | Low (online) to manual (lab) | Sample representativeness, slow cadence |
| Ultrasound | Slow-speed bearings, leaks, electrical discharge | Months to weeks | Low to medium | Signal interpretation, background noise |
| Thermography | Electrical hot spots, insulation, blockages | Weeks | Low (periodic) to medium (fixed) | Line-of-sight, emissivity, load dependence |
| Process/step timing | Actuator friction, leakage, wear, supply faults | Weeks to days | Very low (already in PLC) | Indirect, less specific diagnosis |

Practical selection should begin with a **criticality and failure mode analysis (FMEA/FMECA)**: monitor what fails, what costs the most, and what has a detectable precursor.

### Signal Acquisition and Conditioning

**Sampling and aliasing**

The sampling theorem requires $f_s > 2 f_{max}$. In practice an anti-aliasing low-pass filter is applied before the ADC, and the usable analysis band is set by $f_s/2.56$. Without anti-aliasing, high-frequency energy folds into the spectrum as false low-frequency peaks.

**Windowing and averaging**

- Apply a window (Hann is a common general-purpose choice, flat-top for amplitude accuracy) to reduce spectral leakage.
- Average several spectra (linear or RMS averaging) to reduce variance.
- Use sufficient record length so that $\Delta f$ resolves the closest components of interest (for example, sidebands separated by $2sf_s$).

**Speed reference and order analysis**

On variable-speed machines, express spectra in **orders** (multiples of $f_r$) rather than Hz, using a tachometer or encoder signal, so that fault features remain at a fixed order as speed changes.

**IEPE and analog wiring**

- IEPE sensors require a constant-current supply (commonly 2-10 mA) and have a bias voltage. The input must be AC-coupled and rated for IEPE.
- Use shielded twisted-pair cable, ground the shield at one end, and keep cables away from VFD output cables.
- Check bias voltage diagnostics to detect open or short circuits in the sensor path.

**PLC-specific acquisition constraints**

- A standard PLC task (for example 1-10 ms) cannot reconstruct kHz waveforms sample by sample. Use hardware that samples faster than the task (oversampling terminals, distributed clock synchronization) or a dedicated condition monitoring module that returns buffered blocks or computed features.
- Timestamp data at the acquisition source, not when the PLC reads it, to avoid scan jitter corrupting phase and spectra.
- Run feature calculations in a lower-priority task so that they never delay the control task. FFT cost scales as $O(N\log N)$, and a long FFT can occupy a PLC CPU for milliseconds or more [Inference: depends on CPU, runtime, and data type].
- Verify behavior against the specific controller and firmware, as supported function blocks, data types, and timing differ between vendors.

### Feature Extraction and Statistical Methods

**Baselining**

A baseline is the statistical description of a healthy machine in a defined operating state. It is learned over a representative period (several load levels, product types, ambient conditions) and then frozen. The mean $\mu_0$ and standard deviation $\sigma_0$ define normal behavior. Baselines should be stored per operating state.

**Z-score**

$$z = \frac{x - \mu_0}{\sigma_0}$$

A common deviation criterion is $|z| > 3$ for a statistically significant departure. Always add a time-persistence condition to avoid single-sample false alarms.

**Exponentially weighted moving average (EWMA)**

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}, \qquad 0 < \lambda \le 1$$

Smaller $\lambda$ gives more smoothing and better sensitivity to small sustained shifts. EWMA control limits:

$$\mu_0 \pm L\,\sigma_0\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]}$$

**CUSUM (cumulative sum)**

$$S_t^{+} = \max\left(0,\; S_{t-1}^{+} + x_t - \mu_0 - k\right)$$

An alarm is raised when $S_t^{+}$ exceeds a decision threshold $h$. The allowance $k$ (often half the shift to be detected) and the threshold $h$ are tuned from the desired detection speed and acceptable false-alarm rate.

**Rate of change**

$$\dot{x}_t \approx \frac{x_t - x_{t-n}}{n\,\Delta t}$$

Rate-of-change checks catch fast developing faults (for example, a bearing temperature rising quickly) even when absolute limits are not yet reached.

**Multivariate indicators**

When several features are correlated (for example vibration, temperature, current), multivariate methods such as PCA with Hotelling's $T^2$ and squared prediction error (SPE) can detect abnormal combinations that no single limit would flag.

### Alarm Strategy and Thresholds

**Threshold levels**

| Level | Meaning | Typical action |
| --- | --- | --- |
| Alert (pre-warning) | Deviation from baseline, still acceptable | Log, notify maintenance, schedule inspection |
| Alarm | Significant degradation | Plan intervention, increase monitoring frequency |
| Trip / protection | Imminent damage or safety risk | Automatic derate or stop (via validated protection logic) |

**Threshold sources**

1. Standards (for example ISO 20816 zones for vibration severity).
2. Manufacturer limits (temperature class, maximum current, bearing limits).
3. Statistical baselines (for example baseline mean plus a multiple of standard deviation).
4. Heuristics, such as alert at around 1.25-1.5 times and alarm at around 2 times the healthy baseline level [Inference: a field rule of thumb that must be validated per machine type].

**Design practices**

- Use **hysteresis** (deadband) so the alarm clears only after the value falls below the limit minus a margin.
- Use **on-delay (debounce)** timers to ignore transients such as start-up, load steps, or sensor spikes.
- **Gate by machine state:** disable or relax limits during starting, ramping, and idle periods.
- Latch trip conditions and require an explicit reset.
- Prevent alarm floods by prioritizing, grouping, and suppressing consequential alarms, following alarm management principles such as ISA-18.2 / IEC 62682.
- Separate **sensor-fault diagnostics** (open circuit, stuck value, out of range) from machine-fault alarms.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Alert: value above alert limit for delay time
    Alert --> Normal: value below alert limit minus hysteresis
    Alert --> Alarm: value above alarm limit for delay time
    Alarm --> Alert: value below alarm limit minus hysteresis
    Alarm --> Trip: value above trip limit for delay time
    Trip --> Normal: operator reset and value healthy
```

### Health Index and Remaining Useful Life

**Health index (HI)**

A health index consolidates several condition indicators into one score for dashboards and prioritization. A weighted normalized formulation with indicators $x_i$, baseline $x_{i,base}$, limit $x_{i,lim}$ and weights $w_i$ ($\sum w_i = 1$):

$$HI = 100\left(1 - \sum_i w_i \min\left(1, \max\left(0, \frac{x_i - x_{i,base}}{x_{i,lim} - x_{i,base}}\right)\right)\right)$$

A score of 100 means as new and 0 means at the limit. A "worst-of" variant (taking the maximum normalized deviation instead of the weighted sum) is more conservative, because a single severe indicator cannot be averaged away.

**Remaining useful life (RUL)**

For a roughly linear degradation with slope $\dot{x}$:

$$RUL = \frac{x_{lim} - x_{now}}{\dot{x}}$$

For exponential-type degradation $x(t)=x_0 e^{\beta t}$:

$$RUL = \frac{1}{\beta}\ln\frac{x_{lim}}{x_{now}}$$

For population-level reliability, the Weibull model describes survival probability:

$$R(t) = \exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

where $\eta$ is the characteristic life and $\beta$ the shape parameter ($\beta<1$ early failures, $\beta\approx1$ random failures, $\beta>1$ wear-out). RUL estimates carry uncertainty, so they should be reported as ranges or confidence intervals and updated as new data arrives.

### PLC Implementation

The following IEC 61131-3 Structured Text examples illustrate the core patterns. Behavior varies between platforms: array and data-type limits, available conversion functions (for example `TIME_TO_REAL`), and task timing differ across vendors and versions, so test each block on the target controller.

#### Asset Health Data Structure

```iecst
TYPE ST_AssetHealth :
STRUCT
    // Context
    bRunning        : BOOL;
    bSteadyState    : BOOL;     // gating flag: speed/load stable
    rSpeed_rpm      : REAL;
    // Features
    rVibRMS_mms     : REAL;     // overall velocity RMS
    rVibCrest       : REAL;
    rVibKurtosis    : REAL;
    rBearingTemp_C  : REAL;
    rTempRise_C     : REAL;
    rMotorCurrent_A : REAL;
    rCurrentUnbal_pct : REAL;
    // Diagnostics and status
    nState          : INT;      // 0 normal, 1 alert, 2 alarm, 3 trip
    bSensorFault    : BOOL;
    rHealthIndex    : REAL;     // 0..100
    // Usage counters
    dwStartCount    : UDINT;
    tRunTime        : TIME;
END_STRUCT
END_TYPE
```

#### Time-Domain Vibration Features

This block computes AC-coupled RMS, peak, crest factor, and kurtosis from a block of samples that a high-speed input, condition monitoring module, or buffered acquisition function delivers.

```iecst
FUNCTION_BLOCK FB_VibrationFeatures
VAR_INPUT
    bExecute  : BOOL;           // rising edge starts one calculation
    nSamples  : UINT := 1024;   // valid samples (2..1024)
END_VAR
VAR_IN_OUT
    aSamples  : ARRAY[0..1023] OF REAL;
END_VAR
VAR_OUTPUT
    rMean     : REAL;
    rRMS      : REAL;           // AC RMS (mean removed)
    rPeak     : REAL;           // max |x - mean|
    rCrest    : REAL;
    rKurtosis : REAL;
    bDone     : BOOL;           // one-scan pulse
END_VAR
VAR
    fbTrig    : R_TRIG;
    i         : UINT;
    lrX       : LREAL;
    lrSum     : LREAL;
    lrMean    : LREAL;
    lrM2      : LREAL;
    lrM4      : LREAL;
    lrVar     : LREAL;
    lrAbs     : LREAL;
    lrPeak    : LREAL;
END_VAR

bDone := FALSE;
fbTrig(CLK := bExecute);

IF fbTrig.Q AND (nSamples > 1) AND (nSamples <= 1024) THEN
    // Pass 1: mean
    lrSum := 0.0;
    FOR i := 0 TO nSamples - 1 DO
        lrSum := lrSum + REAL_TO_LREAL(aSamples[i]);
    END_FOR
    lrMean := lrSum / UINT_TO_LREAL(nSamples);

    // Pass 2: central moments and peak
    lrM2 := 0.0;
    lrM4 := 0.0;
    lrPeak := 0.0;
    FOR i := 0 TO nSamples - 1 DO
        lrX := REAL_TO_LREAL(aSamples[i]) - lrMean;
        lrM2 := lrM2 + lrX * lrX;
        lrM4 := lrM4 + lrX * lrX * lrX * lrX;
        lrAbs := ABS(lrX);
        IF lrAbs > lrPeak THEN
            lrPeak := lrAbs;
        END_IF
    END_FOR

    lrM2 := lrM2 / UINT_TO_LREAL(nSamples);
    lrM4 := lrM4 / UINT_TO_LREAL(nSamples);
    lrVar := lrM2;

    rMean := LREAL_TO_REAL(lrMean);
    rRMS  := LREAL_TO_REAL(SQRT(lrM2));
    rPeak := LREAL_TO_REAL(lrPeak);

    IF rRMS > 0.000001 THEN
        rCrest    := rPeak / rRMS;
        rKurtosis := LREAL_TO_REAL(lrM4 / (lrVar * lrVar));
    ELSE
        rCrest    := 0.0;
        rKurtosis := 0.0;
    END_IF
    bDone := TRUE;
END_IF
```

#### Limit Monitor with Hysteresis, Delay, and Latched Trip

```iecst
FUNCTION_BLOCK FB_LimitMonitor
VAR_INPUT
    bEnable    : BOOL := TRUE;   // gate with machine state
    rValue     : REAL;
    rAlertHi   : REAL;
    rAlarmHi   : REAL;
    rTripHi    : REAL;
    rHyst      : REAL;           // deadband for clearing
    tDelay     : TIME := T#3S;   // debounce time
    bReset     : BOOL;
END_VAR
VAR_OUTPUT
    bAlert     : BOOL;
    bAlarm     : BOOL;
    bTrip      : BOOL;           // latched
    nState     : INT;            // 0..3
END_VAR
VAR
    tonAlert   : TON;
    tonAlarm   : TON;
    tonTrip    : TON;
END_VAR

tonAlert(IN := bEnable AND (rValue >= rAlertHi), PT := tDelay);
tonAlarm(IN := bEnable AND (rValue >= rAlarmHi), PT := tDelay);
tonTrip (IN := bEnable AND (rValue >= rTripHi),  PT := tDelay);

// Alert: set after delay, clear below limit minus hysteresis
IF tonAlert.Q THEN
    bAlert := TRUE;
ELSIF (NOT bEnable) OR (rValue < (rAlertHi - rHyst)) THEN
    bAlert := FALSE;
END_IF

// Alarm
IF tonAlarm.Q THEN
    bAlarm := TRUE;
ELSIF (NOT bEnable) OR (rValue < (rAlarmHi - rHyst)) THEN
    bAlarm := FALSE;
END_IF

// Trip: latched, explicit reset when value is healthy again
IF tonTrip.Q THEN
    bTrip := TRUE;
ELSIF bReset AND (rValue < (rAlarmHi - rHyst)) THEN
    bTrip := FALSE;
END_IF

IF bTrip THEN
    nState := 3;
ELSIF bAlarm THEN
    nState := 2;
ELSIF bAlert THEN
    nState := 1;
ELSE
    nState := 0;
END_IF
```

The trip output of this block indicates a condition-monitoring trip request. If the trip protects people or critical equipment, route it through the validated machine protection or safety function and not solely through analytic code.

#### EWMA Smoothing

```iecst
FUNCTION_BLOCK FB_EWMA
VAR_INPUT
    bInit    : BOOL;          // re-initialize to current input
    bUpdate  : BOOL;          // call once per new sample
    rX       : REAL;
    rLambda  : REAL := 0.2;   // 0 < lambda <= 1
END_VAR
VAR_OUTPUT
    rZ       : REAL;
END_VAR
VAR
    fbTrig   : R_TRIG;
    bFirst   : BOOL := TRUE;
END_VAR

fbTrig(CLK := bUpdate);
IF bInit THEN
    bFirst := TRUE;
END_IF

IF fbTrig.Q THEN
    IF bFirst THEN
        rZ := rX;
        bFirst := FALSE;
    ELSE
        rZ := rLambda * rX + (1.0 - rLambda) * rZ;
    END_IF
END_IF
```

#### Step Time Drift Monitor (PLC-Native Technique)

This block measures the time between a command and its feedback, learns the baseline mean and standard deviation over a number of healthy cycles (Welford's online algorithm), and then flags statistical deviations.

```iecst
FUNCTION_BLOCK FB_StepTimeMonitor
VAR_INPUT
    bStart        : BOOL;          // command issued
    bDone         : BOOL;          // end-position feedback reached
    bRelearn      : BOOL;          // restart baseline learning
    nLearnCycles  : UINT := 50;
    rZLimit       : REAL := 3.0;
    tTimeout      : TIME := T#60S;
END_VAR
VAR_OUTPUT
    rLast_ms      : REAL;
    rMean_ms      : REAL;
    rStdDev_ms    : REAL;
    rZ            : REAL;
    bLearning     : BOOL;
    bDeviation    : BOOL;          // outside z-limit on last cycle
    bTimeout      : BOOL;
END_VAR
VAR
    fbStart       : R_TRIG;
    fbDone        : R_TRIG;
    tonStep       : TON;
    bRunning      : BOOL;
    nCount        : UINT;
    lrMean        : LREAL;
    lrM2          : LREAL;
    lrX           : LREAL;
    lrDelta       : LREAL;
    lrStd         : LREAL;
END_VAR

fbStart(CLK := bStart);
fbDone(CLK := bDone);

IF bRelearn THEN
    nCount := 0; lrMean := 0.0; lrM2 := 0.0;
    bDeviation := FALSE; rZ := 0.0;
END_IF

IF fbStart.Q THEN
    bRunning := TRUE;
    bTimeout := FALSE;
END_IF

tonStep(IN := bRunning, PT := tTimeout);
IF tonStep.Q THEN
    bTimeout := TRUE;
    bRunning := FALSE;
END_IF

IF fbDone.Q AND bRunning THEN
    // TIME_TO_REAL returns milliseconds on many CODESYS-based runtimes;
    // confirm the conversion semantics on the target platform.
    lrX := REAL_TO_LREAL(TIME_TO_REAL(tonStep.ET));
    rLast_ms := LREAL_TO_REAL(lrX);
    bRunning := FALSE;

    IF nCount < nLearnCycles THEN
        // Welford online mean/variance update
        nCount  := nCount + 1;
        lrDelta := lrX - lrMean;
        lrMean  := lrMean + lrDelta / UINT_TO_LREAL(nCount);
        lrM2    := lrM2 + lrDelta * (lrX - lrMean);
    ELSE
        IF nCount > 1 THEN
            lrStd := SQRT(lrM2 / UINT_TO_LREAL(nCount - 1));
        END_IF
        IF lrStd > 0.001 THEN
            rZ := LREAL_TO_REAL((lrX - lrMean) / lrStd);
        ELSE
            rZ := 0.0;
        END_IF
        bDeviation := ABS(rZ) > rZLimit;
    END_IF
END_IF

bLearning  := nCount < nLearnCycles;
rMean_ms   := LREAL_TO_REAL(lrMean);
rStdDev_ms := LREAL_TO_REAL(lrStd);
```

**Example**

Wiring the blocks together for a pump skid:

```iecst
// Gate by machine state: running, ramp finished, speed within +/-2% of setpoint
Asset.bSteadyState := Asset.bRunning
                      AND tonRampDone.Q
                      AND (ABS(Asset.rSpeed_rpm - rSpeedSetpoint) < 0.02 * rSpeedSetpoint);

fbVibMon(bEnable := Asset.bSteadyState,
         rValue  := Asset.rVibRMS_mms,
         rAlertHi := 2.8, rAlarmHi := 4.5, rTripHi := 7.1,
         rHyst := 0.2, tDelay := T#5S, bReset := bOperatorReset);
```

#### Run-Time and Start Counters

Usage-based counters complement condition data (for example, for bearing re-greasing intervals or motor start limits).

```iecst
fbStartTrig(CLK := Asset.bRunning);
IF fbStartTrig.Q THEN
    Asset.dwStartCount := Asset.dwStartCount + 1;
END_IF

tonOneMin(IN := Asset.bRunning AND NOT tonOneMin.Q, PT := T#1M);
IF tonOneMin.Q THEN
    Asset.tRunTime := Asset.tRunTime + T#1M;
END_IF
```

Counters used for maintenance must be declared retentive or persistent so they survive power cycles.

### Data Modeling and Transport

**Tag and naming conventions**

A consistent hierarchy prevents integration problems, for example `Plant/Line1/Pump01/Health/VibRMS_mms`. Each tag should carry engineering units, scaling, quality (good/bad/uncertain), and a timestamp.

**OPC UA**

- Expose health structures as an information model (objects with variables for features, states, and alarms) rather than flat tag lists. The OPC UA companion specifications for machinery provide standardized building blocks for monitoring and identification data.
- Configure subscriptions with sensible **sampling and publishing intervals** and **deadbands** (absolute or percent) so only meaningful changes are transmitted.
- Use certificate-based authentication and message signing/encryption.

**MQTT**

MQTT is a lightweight publish/subscribe protocol well suited to edge-to-cloud links. Typical elements:

- Topic hierarchy, for example `plantA/line1/pump01/cm/features`.
- QoS 1 for features and events (at-least-once delivery), retained messages for last-known state.
- **Sparkplug B** defines a standardized topic namespace (`spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}`), birth/death certificates for state awareness, and a protobuf payload format.

**Example**

A feature message published by the edge node (plain JSON for illustration):

```json
{
  "asset": "Pump01",
  "ts": "2026-11-17T08:15:30.250Z",
  "state": {"running": true, "steady": true, "speed_rpm": 1792},
  "features": {
    "vib_rms_mms": 2.1,
    "vib_crest": 3.4,
    "vib_kurtosis": 3.1,
    "bpfo_env_snr": 1.8,
    "bearing_temp_c": 58.4,
    "motor_current_a": 41.7
  },
  "health_index": 87.5,
  "alarm_state": 0,
  "quality": "good"
}
```

**Data reduction strategy**

- Publish features at a fixed interval (for example every 1-60 s) and on significant change.
- Capture raw waveforms only on trigger (alarm, anomaly score, or scheduled snapshot), including a pre-trigger buffer.
- Buffer locally (store-and-forward) so network outages do not lose data, and preserve acquisition timestamps.

### Edge Analytics

An edge node (industrial PC, gateway, or containerized host) runs the compute-intensive stages: spectra, envelope analysis, order tracking, and models.

**Typical stack**

- Data collection: OPC UA client or PLC-native API, plus MQTT broker or client.
- Processing: Python (NumPy/SciPy), a flow-based tool such as Node-RED for orchestration, or vendor edge runtimes.
- Packaging: containers with pinned dependencies, health checks, and remote update.
- Storage: local time-series store for short-term retention.

**Example**

The following Python example computes an envelope spectrum, measures energy at the bearing fault frequencies, and publishes the result via MQTT. It assumes `numpy`, `scipy`, and `paho-mqtt` 2.x are installed. The `CallbackAPIVersion` argument is specific to paho-mqtt 2.x.

```python
import json
import time
import numpy as np
from scipy.signal import butter, sosfiltfilt, hilbert
import paho.mqtt.client as mqtt

FS = 25600.0  # sampling rate in Hz


def bandpass(x, fs, lo, hi, order=4):
    sos = butter(order, [lo, hi], btype="band", fs=fs, output="sos")
    return sosfiltfilt(sos, x)


def envelope_spectrum(x, fs, band=(3000.0, 10000.0)):
    """Band-pass, Hilbert envelope, then windowed FFT of the envelope."""
    x = x - np.mean(x)
    xf = bandpass(x, fs, *band)
    env = np.abs(hilbert(xf))
    env = env - np.mean(env)
    n = env.size
    win = np.hanning(n)
    spec = np.abs(np.fft.rfft(env * win)) * 2.0 / np.sum(win)
    freqs = np.fft.rfftfreq(n, d=1.0 / fs)
    return freqs, spec


def fault_amplitude(freqs, spec, f0, rel_tol=0.03, harmonics=3):
    """Sum of peak amplitudes near f0 and its harmonics (search windows)."""
    total = 0.0
    for h in range(1, harmonics + 1):
        fc = f0 * h
        mask = (freqs >= fc * (1 - rel_tol)) & (freqs <= fc * (1 + rel_tol))
        if mask.any():
            total += float(spec[mask].max())
    return total


def analyze(x, fs, fault_freqs):
    freqs, spec = envelope_spectrum(x, fs)
    floor_mask = (freqs > 5.0) & (freqs < 500.0)
    floor = float(np.median(spec[floor_mask])) + 1e-12  # reference level
    result = {}
    for name, f0 in fault_freqs.items():
        result[name + "_env_snr"] = fault_amplitude(freqs, spec, f0) / floor
    return result


def synth(fs=FS, duration=2.0, fr=30.0, bpfo=107.5):
    """Synthetic signal: shaft tone plus outer-race impacts ringing at 6 kHz."""
    n = int(fs * duration)
    t = np.arange(n) / fs
    base = 0.05 * np.sin(2 * np.pi * fr * t) + 0.02 * np.random.randn(n)
    impulses = np.zeros(n)
    idx = (np.arange(0, duration, 1.0 / bpfo) * fs).astype(int)
    impulses[idx[idx < n]] = 1.0
    k = np.arange(int(0.005 * fs)) / fs
    ring = np.exp(-k / 0.0005) * np.sin(2 * np.pi * 6000.0 * k)
    return base + 0.5 * np.convolve(impulses, ring, mode="same")


if __name__ == "__main__":
    fr = 30.0
    faults = {"bpfo": 107.5, "bpfi": 162.5, "bsf": 70.7, "ftf": 11.95}

    x = synth(fr=fr, bpfo=faults["bpfo"])
    features = analyze(x, FS, faults)

    payload = {
        "asset": "Pump01",
        "ts": time.time(),
        "features": {k: round(v, 2) for k, v in features.items()},
    }

    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="edge-cm-01")
    client.connect("broker.local", 1883, keepalive=60)
    client.loop_start()
    client.publish("plantA/line1/pump01/cm/features",
                   json.dumps(payload), qos=1)
    client.loop_stop()
    client.disconnect()
    print(payload)
```

**Output**

Illustrative output for the synthetic outer-race fault (exact values vary with the random noise and parameters):

```text
{'asset': 'Pump01', 'ts': 1794903330.1, 'features': {'bpfo_env_snr': 38.52, 'bpfi_env_snr': 3.1, 'bsf_env_snr': 2.4, 'ftf_env_snr': 1.9}}
```

The `bpfo_env_snr` value is far above the other fault indicators, pointing to an outer-race defect. In practice, thresholds on this ratio are set from each machine's own baseline.

**Machine learning approaches**

| Approach | Use | Data requirement | Notes |
| --- | --- | --- | --- |
| Statistical baselines (z-score, EWMA, CUSUM) | Drift and shift detection | Healthy data only | Transparent, easy to validate, a good first stage |
| Isolation Forest, one-class SVM, autoencoders | Unsupervised anomaly detection | Healthy data only | Detects "something is different", not "what" |
| PCA with $T^2$/SPE | Multivariate monitoring | Healthy data only | Interpretable contribution plots |
| Supervised classifiers (random forest, CNN on spectrograms) | Fault-type diagnosis | Labeled fault data | Labeled failures are scarce and often transfer poorly between machines |
| Regression/sequence models (LSTM, degradation fitting) | RUL prediction | Run-to-failure histories | Expect wide uncertainty bands |

Detection and false-alarm performance depends heavily on data quality, operating-state coverage, and tuning [Unverified: published benchmark accuracy figures rarely transfer to a specific plant]. Models should be versioned, monitored for drift, and validated against recorded maintenance events before they drive automatic actions. Some PLC vendors provide runtimes that execute exported models (for example in ONNX format) inside the controller, but availability, supported operators, and timing behavior depend on the vendor and version, so verify them before relying on in-PLC inference.

### Implementation Workflow

1. **Criticality and FMEA/FMECA:** rank assets by consequence and probability of failure, and list failure modes with their detectable precursors.
2. **Technique and sensor selection:** match each failure mode to a technique (see the selection matrix). Choose sensor type, range, bandwidth, and mounting location.
3. **Baseline and operating state definition:** define states (stopped, starting, steady, loaded levels, product types) and the gating logic that identifies them in the PLC.
4. **Acquisition design:** define sampling rate, record length, averaging, anti-aliasing, and synchronization. Decide which layer computes which features.
5. **Tag and data model design:** define structures, units, scaling, timestamps, quality, and naming.
6. **Threshold and alarm design:** set alert, alarm, and trip levels, delays, hysteresis, and priorities. Define operator and maintenance responses.
7. **Commissioning and baseline capture:** record data on a known-healthy machine across the operating envelope. Validate sensor polarity, scaling, and mounting repeatability.
8. **Integration:** connect to HMI, historian, edge analytics, and CMMS. Verify the alarm-to-work-order path end to end.
9. **Validation:** test with simulated faults where possible (signal injection, sensor disconnection, shifted setpoints) and compare against portable-analyzer measurements.
10. **Review and tuning:** after the first months, review false alarms and missed detections, and update thresholds and models under change control.

### Common Pitfalls

- **Aliasing and wrong bandwidth:** missing or insufficient anti-aliasing produces phantom peaks. Confirm the sensor and module bandwidth matches the analysis band.
- **Poor sensor mounting:** loose, painted, or badly located sensors alter amplitude and frequency response. Stud mounting is preferred for permanent installations. Magnetic mounting reduces usable bandwidth.
- **Ignoring operating state:** unexplained alarms occur when start-up, load changes, or product changeovers are not excluded.
- **Scan-time jitter:** timestamping at the PLC read instead of the acquisition source corrupts spectra and phase.
- **Overloading the control task:** heavy math in the fast cyclic task can cause watchdog or jitter problems. Isolate analytics in a lower-priority task or on the edge.
- **Fixed thresholds on variable machines:** thresholds that ignore speed or load produce false alarms. Use state-dependent limits or normalization.
- **Alarm floods:** too many low-value alarms train operators to ignore them. Prioritize and rationalize.
- **Sensor failure treated as machine failure:** distinguish open-circuit or stuck-at values from real condition changes.
- **Raw data flooding the network:** transmit features and event-driven snapshots.
- **No closed loop:** data that never produces a maintenance action has no value. Define who responds to what and track the outcome.
- **Unvalidated models:** machine learning outputs should be compared with inspection findings before automatic actions are enabled.

### Security and Reliability Considerations

- Segment the network (operational technology versus information technology zones) and follow a security framework such as **IEC 62443** for zones, conduits, and secure development.
- Use authenticated, encrypted channels (OPC UA security modes, MQTT over TLS) and manage certificates deliberately.
- Restrict write access from the edge or cloud back to the PLC. Condition monitoring is normally read-only toward the control layer.
- Design for **graceful degradation:** if the edge or network fails, PLC-level limit checks and protection must keep working independently.
- Provide time synchronization (for example NTP or PTP) so events across devices can be correlated.
- Maintain version control and an audit trail for thresholds, PLC logic, and models.

### Standards Reference

| Standard | Scope |
| --- | --- |
| ISO 17359 | General guidelines for condition monitoring and diagnostics of machines |
| ISO 13374 | Data processing, communication, and presentation for condition monitoring |
| ISO 20816 series (formerly ISO 10816) | Evaluation of machine vibration by measurements on non-rotating (and rotating) parts |
| ISO 18436 series | Requirements for qualification and assessment of condition monitoring personnel |
| ISO 4406 | Hydraulic fluid power, code for fluid contamination level |
| IEC 60751 | Industrial platinum resistance thermometers |
| IEC 61131-3 | PLC programming languages |
| IEC 62443 | Industrial automation and control systems security |
| ISA-18.2 / IEC 62682 | Alarm management in the process industries |
| OPC UA (IEC 62541) | Unified architecture for industrial interoperability |

**Conclusion**

Effective condition monitoring combines the right measurement technique for each failure mode with disciplined signal acquisition, state-aware baselines, and a layered architecture. The PLC provides deterministic acquisition, context, simple feature extraction, and protection. The edge node performs spectral and statistical analytics, and the enterprise layer turns condition information into planned maintenance. Starting with a small set of critical assets, low-effort signals (temperature, drive data, step timing, overall vibration), and well-tuned alarms usually delivers value faster than a broad, uncalibrated deployment. Sophistication (envelope analysis, machine learning, RUL) can then be added where the P-F interval and the cost of failure justify it.

**Related Topics**

- Predictive maintenance workflows and CMMS integration
- Vibration analysis fundamentals: FFT, windowing, and order tracking
- Bearing and gear fault diagnosis
- Motor current signature analysis in depth
- OPC UA information modeling for machinery
- MQTT and Sparkplug B for edge-to-cloud data
- Edge analytics architectures and container deployment
- Anomaly detection and machine learning model deployment (ONNX)
- Remaining useful life estimation and reliability engineering (Weibull analysis)
- Alarm management and rationalization (ISA-18.2)
- Industrial cybersecurity for IIoT (IEC 62443)
- Data historians and time-series storage design