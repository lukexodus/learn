## Temperature and Thermal Imaging Sensors

### Overview

Temperature sensing is a foundational condition-monitoring modality, since elevated or abnormal temperature is both a direct failure indicator (insulation aging, bearing lubricant breakdown, electrical connection degradation) and a leading indicator of many mechanical and electrical fault mechanisms before they manifest as vibration or electrical signature changes. Sensing technologies range from point-contact sensors (thermocouples, RTDs) to non-contact spot pyrometers and full thermal imaging cameras, each with distinct trade-offs in accuracy, spatial resolution, and installation requirements.

### Contact Temperature Sensors

#### Thermocouples

Thermocouples exploit the Seebeck effect: a junction of two dissimilar metals generates a voltage proportional to the temperature difference between the junction and a reference point.

$$V = S \cdot (T_{junction} - T_{reference})$$

where $S$ is the Seebeck coefficient, specific to the metal pair.

**Key Points**

- Standard thermocouple types (Type K, J, T, E, N, R, S, B) differ in metal pairing, temperature range, and accuracy; **Type K** (chromel-alumel) is the most common general-purpose industrial type, covering roughly -200°C to +1260°C.
- Requires **cold-junction compensation** — either a physical reference junction held at a known temperature or, more commonly, electronic compensation using a secondary temperature sensor at the measurement instrument's terminal block.
- Relatively low accuracy (typically ±1–2°C or worse) compared to RTDs, but low cost, wide temperature range, and fast thermal response make them suitable for high-temperature or rapidly changing processes.

#### Resistance Temperature Detectors (RTDs)

RTDs measure temperature via the predictable change in electrical resistance of a pure metal (typically platinum) with temperature, per a defined resistance-temperature relationship (e.g., the Callendar-Van Dusen equation for platinum RTDs).

**Key Points**

- **Pt100** (100Ω at 0°C) and **Pt1000** (1000Ω at 0°C) are the most common industrial RTD standards, per IEC 60751.
- Higher accuracy and long-term stability than thermocouples (typically ±0.1–0.3°C for precision-grade RTDs), but narrower usable temperature range (typically -200°C to +850°C) and slower thermal response due to larger thermal mass.
- Wiring configuration affects accuracy: **2-wire** RTDs are subject to lead-wire resistance error; **3-wire** configurations compensate for lead resistance assuming matched lead lengths; **4-wire** configurations fully eliminate lead-wire resistance error via a Kelvin (four-terminal) sensing arrangement, used where highest accuracy is required.

#### Thermistors

Thermistors use a semiconductor ceramic material with a strongly temperature-dependent resistance, typically **NTC (Negative Temperature Coefficient)** — resistance decreases as temperature increases — following an approximately exponential relationship.

**Key Points**

- Higher sensitivity than RTDs over a narrow temperature range, making them well-suited to precision measurement within a limited band (e.g., motor winding hot-spot monitoring near rated temperature), but a much narrower usable range (typically -50°C to +150°C for standard NTC types) than RTDs or thermocouples.
- Non-linear response requires linearization (via lookup table, Steinhart-Hart equation, or bridge-circuit compensation) in signal conditioning.

### Non-Contact Infrared Temperature Sensing

#### Physical Principle: Planck's Law and Emissivity

All objects above absolute zero emit thermal (infrared) radiation, with spectral radiance governed by Planck's law. Non-contact sensors infer surface temperature from measured infrared radiation intensity, but must account for **emissivity** ($\varepsilon$) — the ratio of an object's actual radiated energy to that of an ideal blackbody at the same temperature ($0 \le \varepsilon \le 1$):

$$M = \varepsilon \sigma T^4$$

(Stefan-Boltzmann law for total radiant emittance $M$, with Stefan-Boltzmann constant $\sigma$).

**Key Points**

- Incorrect emissivity settings are the most common source of infrared temperature measurement error; shiny/reflective metal surfaces (low emissivity, ~0.1–0.3) are particularly prone to error and often require surface treatment (matte tape, paint) or emissivity correction for accurate readings.
- Reflected ambient radiation from nearby hot or cold sources can also introduce error, particularly for low-emissivity targets, since a larger fraction of the sensor's reading originates from reflected rather than emitted radiation.

#### Spot Infrared Pyrometers

Single-point non-contact sensors measuring the average temperature over a defined field-of-view (FOV) determined by the sensor's distance-to-spot-size ratio (D:S ratio).

**Key Points**

- Suitable for fixed-point continuous monitoring of a known hotspot location (e.g., a specific bearing housing or electrical connection), often integrated directly into a PLC/SCADA alarm loop.
- D:S ratio must be matched to the target size and mounting distance — an undersized target relative to the sensor's spot size at that distance will pick up background temperature, diluting the reading.

#### Thermal Imaging (Infrared Cameras)

Thermal cameras use a **microbolometer** focal plane array (most common uncooled detector technology for industrial use) to capture a full 2D temperature map of a scene, rendering it as a false-color thermal image.

**Key Points**

- Enables spatial temperature comparison across a component or scene in a single capture — critical for identifying localized hotspots (loose electrical connections, uneven bearing heating, insulation breakdown points) that a single-point sensor would miss entirely.
- **Uncooled microbolometer** arrays dominate industrial and handheld thermal cameras due to lower cost and no cryogenic cooling requirement, at the cost of somewhat lower sensitivity (Noise Equivalent Temperature Difference, NETD) compared to cooled detector arrays used in high-end scientific/military applications.
- Fixed-mounted thermal cameras integrated into continuous PdM systems (as opposed to handheld inspection cameras) enable automated, continuous hotspot trending and alarming without requiring a technician to walk a route.

### Comparison of Temperature Sensing Technologies

| Technology | Accuracy | Range | Response Time | Contact Required | Typical PdM Application |
| --- | --- | --- | --- | --- | --- |
| Thermocouple | ±1–2°C | -200 to 1260°C+ | Fast | Yes | High-temp process monitoring, exhaust gas |
| RTD | ±0.1–0.3°C | -200 to 850°C | Slow-Moderate | Yes | Precision bearing/winding temperature, motor protection |
| Thermistor | High (narrow range) | -50 to 150°C | Fast | Yes | Motor winding hotspot, narrow-band precision |
| Spot IR Pyrometer | ±1–2% of reading (typical) | Wide (model-dependent) | Fast | No | Fixed hotspot monitoring, rotating shaft surfaces |
| Thermal Imaging Camera | ±2°C or ±2% (typical) | Wide (model-dependent) | Fast | No | Electrical panel inspection, spatial hotspot detection, insulation surveys |

**[Inference]** The specific accuracy and range figures above are representative of typical industrial-grade instruments; actual specifications vary meaningfully by manufacturer and model tier, and should be confirmed against the specific instrument's datasheet for any application with tight tolerance requirements.

### Sensor Selection and Placement Considerations

**Key Points**

- Contact sensors (RTD/thermocouple) are preferred where direct, continuous, single-point measurement is needed and physical access for permanent mounting exists (embedded motor winding RTDs, bearing housing RTDs).
- Non-contact sensors are preferred for rotating or inaccessible surfaces (shaft temperature, rotating electrical contacts) where contact sensors cannot be mounted, or where spatial/scene-level temperature distribution matters more than a single point value.
- For electrical switchgear and panel inspection, thermal imaging is the industry-standard method for detecting loose connections and overloaded circuits, since these faults manifest as spatially localized hotspots that a fixed point sensor would likely miss unless placed at the exact fault location.

### Thermal Imaging Feature Extraction for PdM

Beyond simple max-temperature alarming, thermal imaging data can be processed into richer PdM features:

1. **Delta-T analysis**: comparing the temperature difference between a component and a reference point (ambient, or an equivalent healthy phase/component) — per common electrical inspection standards (e.g., NETA/IEEE guidelines classify severity by delta-T above ambient or above a matched reference phase, rather than absolute temperature alone).
2. **Thermal gradient/asymmetry**: comparing temperature distribution symmetry across nominally identical components (e.g., three-phase busbars), where asymmetry indicates a developing fault in one phase.
3. **Time-series hotspot tracking**: automated image registration and hotspot region tracking across successive thermal captures to trend a specific fault location's temperature rise rate over time, rather than relying on a single snapshot.
4. **[Inference]** Computer-vision-based automated hotspot detection and classification (e.g., CNN-based thermal anomaly detection) is an increasingly common approach for fixed-camera continuous monitoring systems, though model performance is highly dependent on training data representative of the specific asset class and thermal camera resolution/sensitivity being used.

### Temperature Sensing Signal Chain

```mermaid
flowchart TD
    A[Thermal Energy Source] --> B{Sensing Method}
    B -->|Direct Contact| C[Thermocouple / RTD / Thermistor]
    B -->|Non-Contact Radiative| D[Infrared Detector]
    C --> E[Signal Conditioning: Cold-Junction Compensation / Bridge Circuit]
    D --> F[Emissivity Correction]
    F --> G{Spatial Resolution}
    G -->|Single Point| H[Spot Pyrometer Reading]
    G -->|Full Scene| I[Thermal Image / Microbolometer Array]
    E --> J[Digitized Temperature Value]
    H --> J
    I --> K[Delta-T / Gradient / Hotspot Analysis]
    J --> L[Threshold Alarming / Trending]
    K --> L
    L --> M[PdM Feature Store / Model Input]
```

### Emissivity Error Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Infrared Reading Error vs Emissivity Setting (svg_diagram)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="280" font-size="12" text-anchor="middle">Assumed Emissivity Setting (0.1 to 1.0)</text>
<text x="35" y="150" font-size="12" text-anchor="middle" transform="rotate(-90,35,150)">Measurement Error</text>
<path d="M 100,60 Q 300,90 400,160 Q 550,220 700,245" stroke="#b33" stroke-width="2.5" fill="none" />
<text x="140" y="55" font-size="11" fill="#b33">Low true emissivity (shiny metal, e=0.2)</text>
<path d="M 100,180 Q 300,190 400,210 Q 550,235 700,247" stroke="#59c" stroke-width="2.5" fill="none" />
<text x="140" y="200" font-size="11" fill="#59c">High true emissivity (painted/oxidized, e=0.9)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#7a7" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="650" y="265" font-size="11" fill="#7a7">Zero error (correct emissivity match)</text>
</svg>

**Related Topics**

- Motor Winding Insulation Thermal Classes and RTD/Thermocouple Embedding Practices
- Delta-T Severity Classification Standards for Electrical Thermography (NETA/IEEE)
- Microbolometer Sensor Technology and NETD Specifications
- Sensor Fusion: Combining Thermal, Vibration, and Electrical Signatures
- Fixed vs. Handheld Thermal Imaging Program Design for PdM
- Cold-Junction Compensation and Thermocouple Signal Conditioning Circuits