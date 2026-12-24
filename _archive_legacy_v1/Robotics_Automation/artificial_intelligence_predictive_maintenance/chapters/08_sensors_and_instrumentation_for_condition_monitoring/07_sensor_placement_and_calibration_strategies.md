## Sensor Placement and Calibration Strategies


### Overview

Sensor placement and calibration determine whether the physical signals a condition monitoring system captures actually represent the fault mechanisms of interest with sufficient fidelity. Even a technically excellent sensor produces unreliable diagnostics if mounted at a location with poor signal transmission path, or if left uncalibrated against drift — placement and calibration strategy is therefore as consequential to PdM system performance as sensor selection itself, and errors here are a well-documented source of both missed detections and false alarms in industrial condition monitoring programs.

### General Placement Principles

#### Proximity to the Fault Source

**Key Points**

- Signal energy generally attenuates with distance and across structural discontinuities (bolted joints, bearing housing interfaces, casing walls) between the fault source and the sensor, so placement as close as physically practical to the expected fault origin improves signal-to-noise ratio (SNR) for a given fault severity.
- This principle applies with varying strength across sensing modalities: high-frequency signals (acoustic emission, high-frequency vibration components used in bearing envelope analysis) attenuate more severely with distance and joints than low-frequency signals (overall vibration, temperature), making proximity considerations proportionally more critical for AE and high-frequency vibration sensing than for temperature or low-frequency vibration trending.

#### Load Path and Transmission Path Considerations

**Key Points**

- For vibration sensing, mounting locations should be selected along the most direct mechanical transmission path from the fault source to the sensor — typically the bearing housing itself rather than the machine's outer casing, since intervening structural elements (housings, mounting brackets, casings) act as low-pass mechanical filters that attenuate higher-frequency fault signatures.
- Radial sensor orientation (horizontal and vertical) captures different fault signatures than axial orientation: radial faults (imbalance, misalignment in the radial plane, most bearing defects) are best captured radially, while thrust bearing faults and certain misalignment types (angular misalignment) are better captured axially — a single-axis sensor at a single location can therefore miss fault types oriented differently from its sensing axis.

#### Redundancy and Multi-Point Sensing

**Key Points**

- For gearboxes with multiple gear meshes and bearing locations, single-sensor monitoring at one location (e.g., the input shaft bearing only) risks under-detecting faults occurring at more distant internal locations (intermediate shaft bearings, output-stage gear mesh) due to transmission path attenuation across the gear train.
- **[Inference]** The number of sensor points needed for adequate fault coverage scales with mechanical complexity (number of shafts, bearings, and meshes) and criticality of the asset, though the specific point count is generally determined through engineering judgment and, where available, comparison against established best-practice guidelines for the specific machine class (per API 670 for critical machinery, for example) rather than a fixed universal formula.

### Modality-Specific Placement Considerations

#### Vibration Sensor Placement

- Mount at each bearing housing, in both horizontal and vertical radial directions plus axial where thrust or angular misalignment monitoring is required.
- Avoid mounting on non-structural covers, guards, or thin sheet-metal panels that will resonate independently of the underlying machine structure, introducing spurious resonance peaks unrelated to actual machine condition.
- Ensure consistent mounting torque (for stud-mounted sensors) and surface preparation (flat, clean, free of paint buildup) to maintain a repeatable, high mounted-resonant-frequency mechanical interface.

#### Temperature Sensor Placement

- For embedded winding RTDs, placement per motor manufacturer design (typically in the stator slot between windings) is fixed at manufacture; retrofit surface-mounted temperature sensors should be placed at the bearing housing location closest to the actual bearing, not on a remote casing surface, to minimize thermal lag and spatial averaging error.
- For infrared thermography, camera or sensor angle relative to the target surface should minimize reflection artifacts (viewing angle as close to perpendicular to the surface as practical) and account for atmospheric path length/humidity for longer-distance measurements.

#### Acoustic Emission and Ultrasonic Sensor Placement

- AE sensor placement is particularly sensitive to transmission path attenuation given the high frequencies involved; placement directly on the bearing housing (with acoustic couplant) as close as possible to the load zone is strongly preferred over more remote locations.
- For multi-sensor AE arrays used in source-location applications, sensor spacing and geometry must satisfy the array's triangulation requirements (sufficient sensors, known propagation velocity, adequate spatial coverage of the structure being monitored).

#### Current/Electrical Signature Sensor Placement

- Current transformers are typically placed at the motor control center (MCC) or switchgear level rather than at the motor itself, leveraging existing protection/metering infrastructure — a key practical advantage of MCSA-based monitoring for motors in hard-to-access locations.
- CT accuracy and phase-matching across all three phases should be verified during installation, since MCSA sideband detection relies on precise waveform fidelity relative to the fundamental.

### Environmental and Installation Factors

**Key Points**

- Ambient temperature extremes, humidity, and vibration at the sensor mounting location itself (not just at the monitored machine) can affect sensor and cabling longevity and signal integrity; sensor and cable ratings should be matched to the actual installation environment, not just the nominal process conditions.
- Electromagnetic interference (EMI) from nearby variable frequency drives (VFDs), high-current conductors, or switching equipment can corrupt low-level analog sensor signals (particularly piezoelectric charge-mode signals and thermocouple millivolt signals); shielded, properly grounded cabling and adequate physical separation from EMI sources are standard mitigation practices.
- Cable routing and strain relief affect long-term reliability, particularly for sensors on rotating or vibrating equipment where cable fatigue at connection points is a common field-failure mode independent of the sensor element itself.

### Calibration Fundamentals

#### Calibration vs. Verification

**Key Points**

- **Calibration** is the formal process of comparing a sensor's output against a traceable reference standard across its operating range and adjusting or documenting any deviation; **verification** (or "calibration check") is a simpler comparison against a single reference point to confirm the sensor remains within acceptable tolerance, without necessarily adjusting the instrument.
- Calibration traceability to national/international measurement standards (e.g., through an accredited calibration laboratory, per ISO/IEC 17025) is required in regulated or quality-critical applications, and is good general practice for any measurement feeding safety or high-value maintenance decisions.

#### Calibration Intervals and Drift

**Key Points**

- Calibration intervals are typically established based on the sensor's demonstrated long-term drift characteristics (from calibration history), the criticality of the measurement, and manufacturer recommendations, rather than an arbitrary fixed schedule — a sensor with well-documented, minimal historical drift may justify calibration interval extension, while one showing progressive drift may warrant interval shortening.
- **[Inference]** A data-driven approach to calibration interval optimization — using historical as-found/as-left calibration data to statistically model drift rate and adjust intervals accordingly — is an established best practice in metrology and mature reliability programs, though implementation maturity varies considerably across organizations, and many facilities still default to fixed manufacturer-recommended or regulatory-mandated intervals.

#### In-Situ vs. Bench Calibration

- **Bench calibration**: sensor removed from service and calibrated against a reference standard in a controlled environment; generally offers the highest accuracy and cleanest reference comparison, but requires process downtime or a spare sensor for interim coverage.
- **In-situ calibration**: sensor calibrated in place, sometimes using a portable calibrator applied directly at the installation point (e.g., a pressure calibrator connected via a process isolation valve, or a temperature calibration bath applied to a removable-but-in-place RTD); reduces downtime but may not capture certain installation-specific errors that a full bench calibration would reveal.

#### Sensor Health Verification in Continuous Monitoring Systems

For continuously deployed PdM sensors (as opposed to periodic-route handheld instruments), verifying ongoing sensor health without physical intervention is a growing practical concern.

**Key Points**

- **Cross-validation against redundant or correlated sensors**: comparing readings from sensors expected to show correlated behavior (e.g., two vibration sensors on the same bearing housing, or temperature and current draw on the same motor) can flag a sensor exhibiting anomalous behavior inconsistent with its correlated counterparts, distinguishing a sensor fault from an actual asset fault.
- **Signal quality diagnostics**: some IEPE data acquisition systems can detect an open or shorted sensor circuit (via bias voltage monitoring) as a basic sensor health check, distinct from full metrological calibration but useful for catching gross sensor failures in continuous monitoring deployments.
- **[Inference]** As continuous wireless and IIoT sensor deployments scale to large numbers of sensor points, purely manual periodic calibration/verification becomes progressively less practical, and automated statistical health-check methods (drift detection against a sensor's own historical baseline, cross-sensor correlation checks) are an increasingly necessary complement to traditional metrology-based calibration for these deployments, though this is an evolving area of practice rather than a single settled methodology.

### Placement and Calibration Program Workflow

```mermaid
flowchart TD
    A[Identify Critical Failure Modes for Asset] --> B[Determine Required Sensing Modalities]
    B --> C[Select Sensor Locations by Fault Proximity and Transmission Path]
    C --> D[Assess Environmental Factors: EMI, Temperature, Access]
    D --> E[Install with Appropriate Mounting Method]
    E --> F[Establish Calibration Requirements and Intervals]
    F --> G{Deployment Type}
    G -->|Periodic Route-Based| H[Scheduled Bench/In-Situ Calibration]
    G -->|Continuous Fixed/Wireless| I[Automated Health Checks + Periodic Calibration]
    H --> J[As-Found/As-Left Data Logging]
    I --> K[Cross-Sensor Correlation Monitoring]
    J --> L[Drift Trend Analysis]
    K --> L
    L --> M{Interval Adjustment Warranted?}
    M -->|Yes| F
    M -->|No| N[Continue Program as Established]
```

### Signal Attenuation vs. Mounting Distance Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Signal Attenuation vs Distance from Fault Source (svg_diagram)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="2" />
<text x="400" y="280" font-size="12" text-anchor="middle">Distance / Structural Joints from Fault Source</text>
<text x="35" y="150" font-size="12" text-anchor="middle" transform="rotate(-90,35,150)">Signal Amplitude at Sensor</text>
<path d="M 90,70 Q 200,150 300,200 Q 400,235 500,245 Q 600,248 700,249" stroke="#b33" stroke-width="2.5" fill="none" />
<text x="550" y="220" font-size="11" fill="#b33">High-frequency (AE, envelope-band vibration)</text>
<path d="M 90,90 Q 250,120 400,150 Q 550,175 700,195" stroke="#59c" stroke-width="2.5" fill="none" />
<text x="550" y="180" font-size="11" fill="#59c">Low-frequency (overall vibration)</text>
<path d="M 90,100 L 700,115" stroke="#7a7" stroke-width="2.5" fill="none" />
<text x="550" y="130" font-size="11" fill="#7a7">Temperature (slow-diffusing, less path-sensitive)</text>
</svg>

**Related Topics**

- API 670 Machinery Protection System Standards for Critical Equipment Sensor Coverage
- ISO/IEC 17025 Calibration Laboratory Accreditation and Traceability
- Mounted Resonant Frequency and Its Impact on Usable Vibration Bandwidth
- Cross-Sensor Correlation Methods for Automated Sensor Health Monitoring
- EMI Mitigation and Shielded Cabling Practices for Low-Level Analog Sensor Signals
- Statistical Drift Modeling for Calibration Interval Optimization