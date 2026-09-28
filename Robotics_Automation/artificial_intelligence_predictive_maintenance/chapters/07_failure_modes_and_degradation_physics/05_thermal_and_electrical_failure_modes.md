## Thermal and Electrical Failure Modes

### Overview

Thermal and electrical failure modes represent the dominant degradation pathways in rotating machinery, power electronics, and electrical infrastructure monitored by predictive maintenance (PdM) systems. These failure modes are governed by well-characterized physics-of-failure (PoF) models that relate stressors (temperature, voltage, current) to time-to-failure, enabling both threshold-based and physics-informed machine learning (ML) approaches to remaining useful life (RUL) estimation.

### Thermal Failure Mechanisms

#### Arrhenius-Driven Insulation Degradation

Electrical insulation (windings, cable dielectrics) degrades chemically as a function of temperature. The Arrhenius equation models the reaction rate of thermal aging:

$$k = A e^{-\frac{E_a}{k_B T}}$$

where $k$ is the degradation rate, $A$ is a pre-exponential factor, $E_a$ is activation energy, $k_B$ is Boltzmann's constant, and $T$ is absolute temperature.

A practical corollary used in motor and transformer maintenance is the **10-degree rule** (Montsinger's rule): insulation life approximately halves for every 8–10°C rise above rated operating temperature. This is [Inference] an approximation valid within typical operating ranges (roughly 80–140°C for Class B/F/H insulation systems); it degrades in accuracy near phase transitions or decomposition thresholds of the insulating material.

**Key Points**

- Sustained overtemperature is cumulative and largely irreversible — thermal aging does not "reset."
- Hotspot temperature (not average winding temperature) governs local insulation life; hotspots arise from uneven cooling, blocked ventilation, or localized eddy current concentration.
- IEEE and IEC thermal classes (A, B, F, H) define maximum continuous operating temperatures (105°C, 130°C, 155°C, 180°C respectively) with a defined thermal margin.

#### Thermal Cycling and Fatigue

Repeated heating/cooling cycles induce mechanical fatigue in bonded and laminated structures — solder joints in power electronics, brazed connections, and laminated stator cores — due to coefficient of thermal expansion (CTE) mismatch between dissimilar materials.

The Coffin-Manson relation models cycles-to-failure under thermal cycling:

$$N_f = C (\Delta T)^{-n}$$

where $N_f$ is cycles to failure, $\Delta T$ is the temperature swing per cycle, and $C$, $n$ are material-specific empirical constants.

**Example**: In IGBT power modules, thermal cycling from load transients causes solder fatigue between the die and substrate, eventually producing voids that increase thermal resistance — a self-accelerating failure loop, since higher thermal resistance raises junction temperature for the same power dissipation, which increases the next cycle's damage rate.

#### Hotspot Formation and Thermal Runaway

Thermal runaway occurs when heat generation exceeds heat dissipation capacity, and the excess heat itself increases the generation rate (e.g., resistance changes, increased leakage current), creating positive feedback. Common precursors:

- Bearing friction increase from lubricant breakdown → localized frictional heating → further lubricant degradation
- Loose electrical connections → increased contact resistance ($P = I^2R$) → localized heating → oxidation → further resistance increase
- Battery cells: exothermic decomposition reactions above a threshold temperature, self-sustaining once initiated

**[Inference]** The rate of runaway progression is highly system-dependent and is generally difficult to predict precisely without a calibrated thermal model of the specific asset; qualitative early-warning indicators (rate-of-rise in temperature, rather than absolute temperature) are more broadly reliable for PdM sensing.

### Electrical Failure Mechanisms

#### Partial Discharge (PD)

Partial discharge is a localized electrical breakdown that does not fully bridge the insulation between conductors, occurring in voids, delaminations, or surface contamination within high-voltage insulation systems (motors, transformers, cables above ~3.3 kV, though it can occur at lower voltages in degraded insulation).

PD activity is cumulative and erosive: each discharge event carbonizes and erodes a small amount of insulating material, progressively enlarging the void and increasing local electric field concentration until dielectric breakdown occurs.

**Key Points**

- Measured via PD sensors (capacitive couplers, high-frequency current transformers, UHF antennas) reporting apparent charge in picocoulombs (pC).
- PD patterns (phase-resolved PD, or PRPD) distinguish discharge types: internal void discharge, surface discharge, and corona, each with characteristic phase-angle signatures relative to the AC waveform.
- PD trending (magnitude and repetition rate over time) is a leading indicator used in condition-based maintenance for medium- and high-voltage assets.

#### Dielectric Breakdown

Complete failure of insulating material under electric stress, characterized by the breakdown voltage $V_{bd}$, related to dielectric strength $E_{bd}$ (V/mm) and insulation thickness $d$:

$$V_{bd} = E_{bd} \cdot d$$

Breakdown mechanisms include:

- **Intrinsic breakdown**: field-driven electron avalanche in the dielectric bulk (rare in practice; theoretical upper bound)
- **Thermal breakdown**: dielectric losses generate heat faster than it dissipates, reducing resistivity and accelerating current flow (analogous to thermal runaway)
- **Electrochemical/treeing breakdown**: moisture and PD-driven degradation create branching conductive paths ("trees") through the insulation over time

#### Arc Faults

Arcing occurs when current flows through ionized air across a gap, typically initiated by insulation failure, loose connections, or contamination bridging conductors. Arc faults are characterized by:

- High-frequency broadband electrical noise, detectable via current/voltage waveform analysis
- Extremely high localized temperatures (often exceeding 3,000°C), causing rapid secondary damage
- Series arc faults (in-line with load, current-limited) versus parallel arc faults (line-to-line or line-to-ground, often higher energy)

**Example**: In switchgear, a loose bus bar connection develops increasing contact resistance; resistive heating oxidizes the contact surface further, and eventually intermittent arcing develops audible/ultrasonic signatures and characteristic harmonic distortion in current waveforms — both are common PdM sensing targets (ultrasonic acoustic sensors, current signature analysis).

#### Electrical Overstress and Surge Damage

Transient overvoltage events (switching transients, lightning-induced surges, capacitor bank switching) can cause instantaneous dielectric puncture or accelerate latent PD sites. Repetitive fast transients (e.g., from variable frequency drives, VFDs) impose non-sinusoidal voltage stress on motor windings, concentrating voltage across the first few turns of the winding due to unequal impedance distribution at high frequency — a well-documented failure mode in VFD-fed induction motors.

### Combined Electro-Thermal Failure: Bearing Currents

A canonical example of coupled thermal-electrical failure is **electrical discharge machining (EDM) damage** in VFD-driven motor bearings. Common-mode voltage from PWM switching induces a shaft voltage; when this exceeds the dielectric strength of the lubricant film, it discharges through the bearing, causing:

1. Localized micro-melting of the raceway (electrical erosion)
2. Fluting patterns (washboard-like surface damage) from repetitive discharge
3. Lubricant carbonization, increasing friction and generating additional heat
4. Accelerated mechanical wear from the now-degraded raceway surface, eventually presenting as a classical bearing fault in vibration spectra

This illustrates why PdM systems increasingly fuse electrical (current/voltage), thermal, and vibration sensing — a purely thermal or purely vibrational model may detect this failure mode late, after mechanical damage is already advanced.

### Sensing and Feature Extraction for PdM

| Failure Mode | Primary Sensors | Key Features |
| --- | --- | --- |
| Insulation thermal aging | RTDs, thermocouples, infrared thermography | Hotspot temperature, temperature trend rate, thermal image asymmetry |
| Partial discharge | HFCT, UHF antenna, capacitive couplers | Apparent charge (pC), PRPD pattern, discharge repetition rate |
| Arc faults | Current transformers, ultrasonic/acoustic sensors | High-frequency current harmonics, arcing signature spectral bands |
| Bearing EDM currents | Shaft voltage probes, current transformers, vibration accelerometers | Shaft voltage peak, discharge current pulses, vibration sidebands at bearing fault frequencies |
| Thermal cycling fatigue | Junction temperature sensors (power electronics), thermal cameras | $\Delta T$ per cycle, cycle count, rainflow-counted cycle histograms |

### Failure Progression Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380">
<text x="450" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Coupled Thermal-Electrical Degradation Path (svg_diagram)</text>
<rect x="20" y="60" width="160" height="60" rx="6" fill="#fde2e2" stroke="#b33" />
<text x="100" y="85" font-size="12" text-anchor="middle">Initial Stressor</text>
<text x="100" y="102" font-size="11" text-anchor="middle">(overvoltage / overtemp)</text>
<rect x="240" y="60" width="160" height="60" rx="6" fill="#fde2e2" stroke="#b33" />
<text x="320" y="85" font-size="12" text-anchor="middle">Localized</text>
<text x="320" y="102" font-size="11" text-anchor="middle">Insulation/Contact Defect</text>
<rect x="460" y="60" width="160" height="60" rx="6" fill="#fde2e2" stroke="#b33" />
<text x="540" y="85" font-size="12" text-anchor="middle">Partial Discharge /</text>
<text x="540" y="102" font-size="11" text-anchor="middle">Resistive Heating</text>
<rect x="680" y="60" width="180" height="60" rx="6" fill="#fde2e2" stroke="#b33" />
<text x="770" y="85" font-size="12" text-anchor="middle">Positive Feedback</text>
<text x="770" y="102" font-size="11" text-anchor="middle">(thermal/electrical runaway)</text>
<rect x="350" y="220" width="200" height="60" rx="6" fill="#e2f0fd" stroke="#357" />
<text x="450" y="245" font-size="12" text-anchor="middle">Dielectric Breakdown /</text>
<text x="450" y="262" font-size="11" text-anchor="middle">Bearing / Insulation Failure</text>
<rect x="350" y="310" width="200" height="50" rx="6" fill="#e2fde5" stroke="#373" />
<text x="450" y="340" font-size="12" text-anchor="middle">Detectable via Sensor Fusion</text>
<line x1="180" y1="90" x2="238" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="90" x2="458" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="620" y1="90" x2="678" y2="90" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="770" y1="120" x2="500" y2="218" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="450" y1="280" x2="450" y2="308" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
</svg>

### Failure Mode Interaction Model

```mermaid
flowchart TD
    A[Electrical Stressor: Overvoltage / Harmonics] --> B[Insulation Micro-Defect]
    C[Thermal Stressor: Overload / Poor Cooling] --> B
    B --> D[Partial Discharge Activity]
    B --> E[Localized Resistive Heating]
    D --> F[Treeing / Erosion]
    E --> G[Thermal Runaway Feedback Loop]
    F --> H[Dielectric Breakdown]
    G --> H
    G --> I[Bearing Lubricant Breakdown]
    I --> J[EDM Bearing Currents]
    J --> K[Mechanical Wear / Vibration Signature]
    H --> L[Insulation Failure Event]
    K --> M[Bearing Failure Event]
    L --> N[PdM Sensor Fusion Detection]
    M --> N
```

### Practical PdM Modeling Implications

- **Feature engineering** should combine rate-of-change features (dT/dt, dV/dt) with absolute thresholds, since runaway conditions are better characterized by acceleration than by static level.
- **Physics-informed ML models** (e.g., Arrhenius-weighted degradation indices as input features to gradient-boosted RUL regressors) generally outperform purely data-driven models when historical failure data is sparse, since the physical relationship constrains the hypothesis space. [Inference] The magnitude of this improvement is dataset- and asset-specific and should be validated empirically per deployment.
- **Sensor fusion** across thermal, electrical, and vibration domains is standard practice for assets prone to coupled failure modes (motors, transformers, power electronics), since single-domain monitoring frequently detects these failures only after cross-domain propagation has occurred.

**Related Topics**

- Bearing Fault Frequencies and Vibration Signature Analysis
- Physics-of-Failure Models for Power Electronics (IGBT/MOSFET)
- Infrared Thermography for Condition Monitoring
- Partial Discharge Pattern Recognition with Machine Learning
- Remaining Useful Life (RUL) Estimation Using Arrhenius-Weighted Degradation Models
- VFD-Induced Motor Winding and Bearing Degradation