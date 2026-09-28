## Predictive Maintenance for Pumps and Compressors


### Overview

Predictive maintenance for pumps and compressors addresses the domain-specific condition monitoring and diagnostic methods for fluid-handling rotating machinery, which introduces failure modes and diagnostic signals fundamentally tied to the fluid dynamics of the process medium alongside the mechanical (bearing, shaft) and, for motor-driven units, electrical failure modes already covered. Unlike bearings, gearboxes, or motors — where the diagnostic signal originates almost entirely from the mechanical or electrical domain — pumps and compressors introduce process-variable diagnostics (flow, pressure, temperature) as a first-class monitoring modality, since fluid-dynamic phenomena such as cavitation and surge are themselves primary failure mechanisms distinct from anything covered in the preceding rotating-machinery topics.

### Key Points

- Pumps and compressors share substantial diagnostic overlap with bearings, gearboxes, and motors for their common mechanical/electrical sub-components, but introduce fluid-dynamic-specific failure modes — cavitation (pumps), surge (compressors), seal failure, and impeller/blade damage — requiring distinct diagnostic approaches.
- **Cavitation** in pumps and **surge** in compressors are each recognizable by characteristic broadband, high-frequency vibration and acoustic signatures distinct from the discrete-frequency signatures (bearing fault frequencies, gear mesh sidebands) covered in prior domain topics, since both phenomena are fundamentally stochastic/turbulent rather than periodic in nature.
- [Inference] Process-variable monitoring (flow rate, discharge pressure, suction pressure, temperature) provides diagnostic information that is often available at low incremental cost in industrial settings, since these variables are frequently already instrumented for process control purposes independent of any predictive maintenance initiative — analogous to how MCSA leverages already-present current sensing for motors.
- Performance curve deviation analysis — comparing observed operating point (flow, head/pressure, efficiency) against the manufacturer's reference performance curve — is a pump/compressor-specific diagnostic technique without a direct analog in the bearing, gearbox, or motor domains, since it exploits a device-level input-output physical relationship rather than a vibration or current signature.
- Seal failure (mechanical seals in pumps, dry gas seals in compressors) constitutes a distinct failure mode category with its own monitoring approaches (seal chamber pressure, leakage detection), relevant to environmental and safety consequence assessment within the risk-based prioritization framework given the potential for process fluid leakage.

### Fluid-Dynamic Failure Modes

```mermaid
flowchart TD
    A[Pump/Compressor Failure Modes] --> B[Fluid-Dynamic]
    A --> C[Mechanical - shared with bearings/gearboxes]
    A --> D[Sealing]
    A --> E[Electrical - shared with motors, if motor-driven]
    B --> B1[Cavitation - pumps]
    B --> B2[Surge - compressors]
    B --> B3[Recirculation]
    B --> B4[Impeller/blade erosion or fouling]
    D --> D1[Mechanical seal wear/failure - pumps]
    D --> D2[Dry gas seal failure - compressors]
```

### Cavitation in Pumps

Cavitation occurs when local static pressure at the pump impeller inlet drops below the fluid's vapor pressure, causing vapor bubble formation and subsequent violent collapse (implosion) as pressure recovers downstream, producing mechanical erosion damage and a characteristic broadband, high-frequency, crackling/rattling vibration and acoustic signature:

$$NPSH_{available} = \frac{P_{suction}}{\rho g} - \frac{P_{vapor}}{\rho g} - h_{friction} > NPSH_{required}$$

where $NPSH$ (Net Positive Suction Head) available must exceed the pump manufacturer's required value (a function of pump design and flow rate) to avoid cavitation; monitoring the margin between available and required NPSH across operating conditions provides a physics-based leading indicator complementary to direct vibration/acoustic cavitation detection.

**Vibration signature**: cavitation characteristically produces elevated broadband high-frequency vibration and acoustic emission energy (often in the several-kHz range and above), in contrast to the discrete narrowband spectral peaks characteristic of bearing or gear faults, reflecting cavitation's origin in essentially random bubble collapse events rather than a periodic mechanical impact.

### Surge in Compressors

Surge is a compressor-specific instability phenomenon occurring when compressor discharge pressure exceeds what the compressor can sustain at the current flow rate, causing a rapid, often violent flow reversal through the compressor — a fundamentally different phenomenon from cavitation, though both share the broadband/stochastic (rather than discrete-frequency) vibration signature characteristic:

```mermaid
flowchart TD
    A[Compressor operating point approaches surge line] --> B[Flow reduces below stable minimum for current pressure ratio]
    B --> C[Flow reversal: surge event]
    C --> D[Severe vibration, thrust bearing loading, potential mechanical damage]
    D --> E[Surge control system: anti-surge valve, recycle line]
    E --> F[Restore flow above surge line]
```

Surge is typically managed proactively via an anti-surge control system referencing the compressor's surge line (a boundary on the pressure ratio vs. flow performance map), with predictive maintenance's role primarily in monitoring surge event frequency and severity as a health/stress indicator, and in detecting anti-surge control system degradation itself as a maintenance-relevant condition.

### Illustration: Compressor Performance Map with Surge Line (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340">
<text x="280" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Compressor Performance Map (svg_diagram)</text>
<line x1="70" y1="290" x2="500" y2="290" stroke="#333" stroke-width="1" />
<line x1="70" y1="290" x2="70" y2="40" stroke="#333" stroke-width="1" />
<text x="285" y="315" text-anchor="middle" font-size="12" font-family="sans-serif">flow rate</text>
<text x="35" y="165" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 35 165)">pressure ratio</text>
<path d="M 100,60 Q 200,70 500,100" fill="none" stroke="#dc2626" stroke-width="2.5" stroke-dasharray="5,4" />
<text x="400" y="85" font-size="10" font-family="sans-serif" fill="#dc2626">Surge Line</text>
<path d="M 130,270 Q 250,150 480,120" fill="none" stroke="#1e3a8a" stroke-width="2" />
<text x="450" y="140" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#1e3a8a">Speed curve N1</text>
<path d="M 160,270 Q 280,170 500,150" fill="none" stroke="#3b82f6" stroke-width="2" />
<text x="470" y="170" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#3b82f6">Speed curve N2</text>
<circle cx="270" cy="180" r="6" fill="#16a34a" />
<text x="270" y="200" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#16a34a">Normal operating point</text>
<circle cx="200" cy="95" r="6" fill="#dc2626" />
<text x="200" y="80" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#dc2626">Approaching surge</text>
<rect x="90" y="55" width="410" height="235" fill="#fca5a5" opacity="0.15" />
<text x="130" y="70" font-size="9" font-family="sans-serif" fill="#7f1d1d">Surge region (above/left of surge line)</text>
</svg>

### Performance Curve Deviation Analysis

Comparing the pump or compressor's currently observed operating point against its manufacturer-supplied reference performance curve provides a physics-grounded health indicator distinct from vibration or current signature methods:

$$\Delta\eta(t) = \eta_{observed}(Q(t)) - \eta_{reference}(Q(t))$$

where $\eta_{observed}$ is the currently observed efficiency at flow rate $Q(t)$ and $\eta_{reference}$ is the manufacturer's reference efficiency at that same flow rate — a growing negative deviation indicates progressive internal degradation (impeller wear, internal recirculation losses, fouling) even in the absence of any acute vibration-detectable fault.

```python
import numpy as np
from scipy.interpolate import interp1d

def performance_deviation(flow_observed, head_observed, power_observed,
                            reference_curve_flow, reference_curve_head,
                            reference_curve_efficiency, fluid_density=1000, g=9.81):

    ref_head_interp = interp1d(reference_curve_flow, reference_curve_head,
                                 fill_value="extrapolate")
    ref_eff_interp = interp1d(reference_curve_flow, reference_curve_efficiency,
                                fill_value="extrapolate")

    expected_head = ref_head_interp(flow_observed)
    expected_efficiency = ref_eff_interp(flow_observed)

    hydraulic_power = fluid_density * g * flow_observed * head_observed
    observed_efficiency = hydraulic_power / power_observed if power_observed > 0 else 0

    return {
        "head_deviation_pct": (head_observed - expected_head) / expected_head * 100,
        "efficiency_deviation_pct": (observed_efficiency - expected_efficiency) / expected_efficiency * 100,
    }
```

### Illustration: Performance Curve Degradation Trend (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 300">
<text x="300" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Pump Performance Curve Degradation Over Time (svg_diagram)</text>
<line x1="60" y1="250" x2="560" y2="250" stroke="#333" stroke-width="1" />
<line x1="60" y1="250" x2="60" y2="40" stroke="#333" stroke-width="1" />
<text x="310" y="275" text-anchor="middle" font-size="12" font-family="sans-serif">flow rate</text>
<text x="30" y="145" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 30 145)">head / pressure</text>
<path d="M 80,80 Q 250,90 500,200" fill="none" stroke="#16a34a" stroke-width="2.5" />
<text x="480" y="185" font-size="9" font-family="sans-serif" fill="#16a34a">Reference (new)</text>
<path d="M 80,100 Q 250,120 500,230" fill="none" stroke="#f59e0b" stroke-width="2.5" stroke-dasharray="5,4" />
<text x="480" y="242" font-size="9" font-family="sans-serif" fill="#f59e0b">1 year in service</text>
<path d="M 80,130 Q 250,160 480,245" fill="none" stroke="#dc2626" stroke-width="2.5" stroke-dasharray="2,3" />
<text x="380" y="255" font-size="9" font-family="sans-serif" fill="#dc2626">3 years, worn impeller</text>
</svg>

### Seal Monitoring

Mechanical seals (pumps) and dry gas seals (compressors) constitute a distinct failure category, monitored via dedicated approaches beyond vibration analysis:

- **Seal chamber/barrier fluid pressure monitoring**: for dual/tandem mechanical seals with a barrier fluid system, monitoring barrier fluid pressure and level provides direct indication of primary seal condition, since seal degradation typically manifests as barrier fluid pressure or level anomalies before catastrophic leakage occurs.
- **Leak detection**: direct or indirect (e.g., via seal pot level trending, or emissions monitoring for compressor dry gas seals) detection of process fluid leakage past the seal, directly relevant to the environmental and safety consequence dimensions of risk-based prioritization given potential hazardous fluid release.
- **Acoustic emission**: seal face wear and rubbing can produce distinct high-frequency acoustic signatures detectable via acoustic emission sensors, complementary to pressure/leak-based monitoring.

### Combined Diagnostic Architecture

```mermaid
flowchart TD
    A[Pump/Compressor Monitoring] --> B[Vibration monitoring]
    A --> C[Process variable monitoring]
    A --> D[Seal monitoring]
    A --> E[Motor monitoring, if motor-driven]
    B --> B1[Bearing faults - bearing predictive maintenance methods]
    B --> B2[Cavitation / surge broadband signature]
    C --> C1[Performance curve deviation]
    C --> C2[NPSH margin tracking]
    D --> D1[Barrier fluid pressure, leak detection]
    E --> E1[MCSA, thermal - motor predictive maintenance methods]
    B1 --> F[Integrated health assessment]
    B2 --> F
    C1 --> F
    C2 --> F
    D1 --> F
    E1 --> F
    F --> G[Feed into RUL estimation, risk prioritization, scheduling]
```

### Machine Learning Applications

| Approach | Input | Application |
| --- | --- | --- |
| Broadband vibration/acoustic energy classifier | High-frequency vibration/acoustic RMS trends | Cavitation/surge onset detection |
| Performance curve regression + residual monitoring | Flow, head, power operating data | Internal wear / fouling detection via curve deviation |
| Multivariate process anomaly detection | Combined flow, pressure, temperature, vibration time series | General-purpose anomaly detection, less dependent on device-specific physics |
| Seal barrier fluid trend model | Barrier fluid pressure/level time series | Seal degradation RUL estimation |

[Inference] Multivariate process anomaly detection approaches, drawing on the same general anomaly-detection and RUL-estimation methodology covered elsewhere in this curriculum, are particularly valuable for pumps and compressors given the richness of already-instrumented process variables relative to purely mechanical components, potentially detecting degradation patterns that neither vibration-only nor performance-curve-only analysis would isolate independently.

### Domain-Specific Considerations

- **Operating point dependency**: unlike bearing fault frequencies (which depend only on shaft speed and geometry), cavitation and performance deviation are strongly dependent on the current operating point (flow rate) relative to the pump/compressor's design best-efficiency point, meaning diagnostic thresholds should be operating-point-aware rather than fixed absolute values.
- **Multi-stage centrifugal compressors**: introduce multiple impeller stages, each potentially exhibiting independent fouling, erosion, or fault progression, adding a per-stage diagnostic dimension analogous to the per-shaft complexity noted for multi-stage gearboxes.
- **Process fluid characteristics**: abrasive, corrosive, or multiphase process fluids introduce erosion and corrosion failure modes with their own degradation-rate dependencies on fluid composition, a domain-specific covariate relevant to the covariate-dependent degradation modeling referenced in condition-based maintenance content.

### Limitations and Caveats

- [Inference] Performance curve deviation analysis assumes the reference performance curve accurately reflects the specific installed unit's as-built characteristics; manufacturing tolerances, prior repairs, or impeller trimming can shift the true reference curve from the generic manufacturer catalog curve, potentially causing performance-deviation analysis to flag a false degradation signal against an inaccurate baseline unless the reference curve is validated or re-baselined against the specific unit's commissioning-time performance.
- Broadband cavitation/surge vibration signatures, being less spectrally distinctive than discrete-frequency bearing or gear fault signatures, can be more susceptible to confusion with other sources of broadband vibration (e.g., general flow turbulence, unrelated process noise), potentially requiring higher diagnostic threshold conservatism or corroboration from process-variable indicators (NPSH margin, surge-line proximity) to avoid false alarms.
- Seal monitoring approaches vary substantially by seal type and configuration (single vs. dual/tandem seals, wet vs. dry gas seals), and the specific monitoring architecture described here should be adapted to the actual seal system design present on a given unit rather than applied generically.
- As with the other rotating-machinery domains covered in this chapter, publicly available benchmark data for pump/compressor-specific faults (cavitation, seal degradation) is comparatively less standardized than bearing or gear fault datasets, and model development for this domain often relies more heavily on deployment-specific historical data or first-principles physics modeling than on established public benchmarks.

**Related Topics**

- Predictive Maintenance for Bearings
- Predictive Maintenance for Electric Motors
- Multivariate Anomaly Detection for Process Systems
- Condition Based Maintenance Policies
- Risk Based Maintenance Prioritization
- Physics-Informed Machine Learning for Mechanical Systems
- Digital Twins for Coupled Production-Maintenance Simulation