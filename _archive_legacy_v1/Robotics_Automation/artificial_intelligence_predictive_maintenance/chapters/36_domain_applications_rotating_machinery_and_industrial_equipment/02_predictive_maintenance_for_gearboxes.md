## Predictive Maintenance for Gearboxes


### Overview

Predictive maintenance for gearboxes addresses the domain-specific condition monitoring and diagnostic methods applied to gear transmission systems, which present distinct signal-processing and failure-mode characteristics relative to the bearing diagnostics covered previously. Gearboxes are structurally more complex than individual bearings — comprising multiple meshing gear pairs, shafts, and often the bearings themselves as sub-components — producing a richer and more complex vibration signature that requires specialized analytical techniques (particularly synchronous/order-domain analysis) distinct from, though complementary to, standard bearing envelope analysis.

### Key Points

- Gear mesh vibration is fundamentally characterized by the **Gear Mesh Frequency (GMF)** and its harmonics and sidebands, an analytically-derivable quantity directly determined by shaft speed and tooth count, providing the same strong physics-based foundation for gearbox diagnostics that fault characteristic frequencies provide for bearings.
- Gear faults characteristically produce **sidebands** around the gear mesh frequency and its harmonics, rather than (or in addition to) energy at the fault's own characteristic frequency directly — a modulation phenomenon distinct from the amplitude-modulation pattern exploited in bearing envelope analysis, requiring gear-specific interpretation.
- [Inference] Because gearboxes often contain both gears and their supporting bearings within the same housing, practical gearbox condition monitoring frequently must simultaneously apply both gear-mesh/sideband analysis and bearing fault-frequency analysis to the same vibration signal, distinguishing which failure mode a given spectral feature indicates — a more complex diagnostic task than either domain considered in isolation.
- Given that gearboxes typically operate at multiple shaft speeds simultaneously (input shaft, intermediate shafts, output shaft, each potentially different due to gear ratios), a gearbox vibration spectrum is inherently more crowded with characteristic frequencies than a single-shaft bearing application, increasing diagnostic complexity.
- Time-synchronous averaging (TSA) is a foundational and gearbox-specific signal-processing technique, exploiting the periodicity of gear meshing relative to shaft rotation to substantially improve signal-to-noise ratio beyond what standard FFT analysis achieves.

### Gear Mesh Frequency and Sideband Theory

The fundamental gear mesh frequency is determined by shaft rotational speed and the number of teeth on the meshing gear:

$$GMF = f_{shaft} \times N_{teeth}$$

where $f_{shaft}$ is the shaft rotational frequency and $N_{teeth}$ is the number of teeth on that shaft's gear. For a healthy gear pair, vibration energy concentrates at GMF and its harmonics ($2\times GMF$, $3\times GMF$, etc.), with relatively low sideband energy.

**Sideband formation from localized faults**

A localized gear fault (a chipped or cracked tooth) introduces amplitude and/or frequency modulation at the shaft rotational frequency, producing sidebands spaced at multiples of the faulty gear's shaft speed around the gear mesh frequency and its harmonics:

$$f_{sideband} = GMF \pm k \cdot f_{shaft,faulty gear}, \quad k = 1, 2, 3, \dots$$

The specific sideband spacing identifies *which* shaft's gear carries the fault, since sidebands appear at multiples of that particular shaft's rotational frequency rather than a generic "gear fault frequency."

```mermaid
flowchart TD
    A[Gear Mesh Vibration Signal] --> B[Carrier: Gear Mesh Frequency and harmonics]
    A --> C[Modulation: sidebands around GMF]
    C --> D[Sideband spacing = faulty gear's shaft rotational frequency]
    D --> E[Identifies which shaft/gear carries localized fault]
    B --> F{Healthy gear}
    C --> G{Faulted gear: chipped tooth, crack, wear}
```

### Illustration: Gear Mesh Spectrum with Sidebands (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Gear Mesh Frequency Spectrum with Sidebands (svg_diagram)</text>
<line x1="60" y1="250" x2="600" y2="250" stroke="#333" stroke-width="1" />
<line x1="60" y1="250" x2="60" y2="40" stroke="#333" stroke-width="1" />
<text x="330" y="275" text-anchor="middle" font-size="12" font-family="sans-serif">frequency</text>
<text x="30" y="145" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 30 145)">amplitude</text>
<line x1="300" y1="250" x2="300" y2="60" stroke="#1e3a8a" stroke-width="3" />
<text x="300" y="50" text-anchor="middle" font-size="10" font-family="sans-serif" fill="#1e3a8a">GMF</text>
<line x1="240" y1="250" x2="240" y2="200" stroke="#dc2626" stroke-width="2" />
<line x1="270" y1="250" x2="270" y2="170" stroke="#dc2626" stroke-width="2" />
<line x1="330" y1="250" x2="330" y2="170" stroke="#dc2626" stroke-width="2" />
<line x1="360" y1="250" x2="360" y2="200" stroke="#dc2626" stroke-width="2" />

<text x="255" y="215" text-anchor="middle" font-size="8" font-family="sans-serif" fill="`#dc2626`">GMF-2fr</text>

<text x="270" y="185" text-anchor="middle" font-size="8" font-family="sans-serif" fill="`#dc2626`">GMF-fr</text>

<text x="330" y="185" text-anchor="middle" font-size="8" font-family="sans-serif" fill="`#dc2626`">GMF+fr</text>

<text x="360" y="215" text-anchor="middle" font-size="8" font-family="sans-serif" fill="`#dc2626`">GMF+2fr</text>

<text x="150" y="270" text-anchor="middle" font-size="9" font-family="sans-serif" fill="`#7f1d1d`">sideband spacing = faulty shaft speed (fr)</text>

<line x1="240" y1="255" x2="270" y2="255" stroke="`#7f1d1d`" stroke-width="1" />

</svg>

### Time-Synchronous Averaging (TSA)

The foundational gearbox-specific preprocessing technique, averaging vibration signal segments aligned to a shaft revolution (using a tachometer or angular resampling), which suppresses non-synchronous noise and vibration from other components while reinforcing the periodic gear mesh signature:

$$TSA(\theta) = \frac{1}{M}\sum_{m=1}^{M} x\big(\theta + m \cdot 2\pi\big)$$

where $x(\theta)$ is the angularly-resampled vibration signal and $M$ is the number of revolutions averaged. TSA substantially improves the signal-to-noise ratio for gear diagnostics, since noise and non-gear-related vibration components (uncorrelated with shaft angle) tend to cancel across the averaging window while the periodic gear mesh signal reinforces.

```python
import numpy as np
from scipy.interpolate import interp1d

def time_synchronous_average(vibration_signal, tacho_pulses, samples_per_rev=1024):
    """
    tacho_pulses: sample indices marking each shaft revolution (once-per-rev pulse)
    """
    n_revs = len(tacho_pulses) - 1
    tsa_accumulator = np.zeros(samples_per_rev)

    for i in range(n_revs):
        start, end = tacho_pulses[i], tacho_pulses[i + 1]
        segment = vibration_signal[start:end]
        # Resample segment to fixed angular resolution
        original_angle = np.linspace(0, 2 * np.pi, len(segment))
        target_angle = np.linspace(0, 2 * np.pi, samples_per_rev)
        interpolator = interp1d(original_angle, segment, kind="cubic")
        tsa_accumulator += interpolator(target_angle)

    return tsa_accumulator / n_revs
```

### Derived Diagnostic Indicators from TSA

Once a TSA signal is obtained, several specialized indicators extract fault-relevant information beyond a simple spectrum:

**Residual signal**: the TSA signal with the gear mesh frequency and its harmonics removed (via notch filtering or regression), isolating fault-induced sideband and impulsive content that would otherwise be masked by the dominant gear mesh energy.

**Difference signal**: further removes the first-order shaft rotational harmonic from the residual, specifically to reveal localized tooth-fault impacts, which the TSA process makes visible as discrete spikes at the angular position of a damaged tooth.

**FM0, FM4, NA4 indices**: statistical indicators computed from the TSA and residual signals, standard in the gearbox diagnostics literature as scalar health indicators trackable over time, feeding directly into the condition-based maintenance threshold framework:

$$FM4 = \frac{N \sum_{i=1}^{N}(r_i - \bar{r})^4}{\left[\sum_{i=1}^{N}(r_i - \bar{r})^2\right]^2}$$

where $r_i$ is the residual signal, sensitive to localized faults producing kurtotic (spiky) residual behavior distinct from healthy-gear residual characteristics.

### Gearbox Fault Types

| Fault Type | Vibration Signature | Notes |
| --- | --- | --- |
| Tooth wear (distributed) | Elevated GMF harmonic amplitudes, gradual sideband growth | Progressive, relatively slow-developing |
| Tooth crack / chip (localized) | Prominent sidebands, residual/difference signal spikes at fault angular position | Can progress rapidly to tooth fracture if undetected |
| Tooth fracture | Severe broadband vibration increase, often audible | Late-stage failure, may cause secondary damage to mating gear |
| Eccentricity / misalignment | Sidebands at shaft rotational frequency, often independent of localized tooth condition | Can be installation-related rather than wear-related |
| Backlash / looseness | Impacting/rattling signature, often speed- and load-dependent | May indicate bearing wear or mounting issue rather than gear fault per se |

### Machine Learning Approaches for Gearbox Diagnostics

```mermaid
flowchart TD
    A[Raw vibration + tachometer signal] --> B[Time-synchronous averaging]
    B --> C[Residual / difference signal extraction]
    C --> D[Feature domain choice]
    D --> E[Classical: FM4, NA4, kurtosis, energy ratio features to classical ML classifier]
    D --> F[Deep learning: TSA/residual signal or spectrogram to CNN/RNN/Transformer]
    E --> G[Fault classification / RUL estimation]
    F --> G
```

[Inference] Deep learning approaches for gearbox diagnostics benefit particularly from being trained on TSA-preprocessed or residual signals rather than raw vibration directly, since the physics-informed preprocessing step removes much of the non-gear-related signal complexity that would otherwise require the model to learn to disregard — an instance of the broader hybrid physics-informed pattern noted for bearing diagnostics, arguably even more pronounced for gearboxes given TSA's substantial noise-suppression value.

### Illustration: TSA Signal Processing Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">TSA-Based Gearbox Diagnostic Pipeline (svg_diagram)</text>
<rect x="30" y="60" width="120" height="50" fill="#93c5fd" rx="4" />
<text x="90" y="90" text-anchor="middle" font-size="9" font-family="sans-serif">Raw vibration +</text>
<text x="90" y="102" text-anchor="middle" font-size="9" font-family="sans-serif">tachometer signal</text>
<rect x="190" y="60" width="120" height="50" fill="#60a5fa" rx="4" />
<text x="250" y="90" text-anchor="middle" font-size="9" font-family="sans-serif">Angular resampling</text>
<text x="250" y="102" text-anchor="middle" font-size="9" font-family="sans-serif">+ TSA</text>
<rect x="350" y="60" width="120" height="50" fill="#3b82f6" rx="4" />
<text x="410" y="90" text-anchor="middle" font-size="9" fill="white" font-family="sans-serif">Remove GMF</text>
<text x="410" y="102" text-anchor="middle" font-size="9" fill="white" font-family="sans-serif">harmonics: residual</text>
<rect x="510" y="60" width="120" height="50" fill="#1e3a8a" rx="4" />
<text x="570" y="90" text-anchor="middle" font-size="9" fill="white" font-family="sans-serif">FM4/NA4 indices</text>
<text x="570" y="102" text-anchor="middle" font-size="9" fill="white" font-family="sans-serif">or ML model input</text>
<line x1="150" y1="85" x2="190" y2="85" stroke="#333" stroke-width="1.5" />
<line x1="310" y1="85" x2="350" y2="85" stroke="#333" stroke-width="1.5" />
<line x1="470" y1="85" x2="510" y2="85" stroke="#333" stroke-width="1.5" />

<text x="340" y="160" text-anchor="middle" font-size="10" font-family="sans-serif" fill="`#64748b`">TSA suppresses non-synchronous noise, isolating gear-mesh-periodic signal</text>

<text x="340" y="180" text-anchor="middle" font-size="10" font-family="sans-serif" fill="`#64748b`">before fault indicators are computed or fed to a learned model</text>

</svg>

### Multi-Stage Gearbox Considerations

Industrial gearboxes frequently contain multiple gear stages (e.g., planetary/epicyclic configurations common in wind turbine and heavy industrial gearboxes), introducing additional diagnostic complexity beyond a single gear-pair mesh:

- **Planetary gear sets**: produce a more complex spectral signature since multiple planet gears mesh simultaneously with both a sun gear and ring gear, with characteristic mesh and sideband patterns that differ from a simple parallel-shaft gear pair and require specialized analytical treatment (e.g., accounting for the planet carrier's own rotational frequency).
- **Multi-stage transmission**: each stage contributes its own gear mesh frequency and shaft-speed-related sidebands, requiring the diagnostic system to disambiguate which stage a given spectral feature originates from, particularly challenging when stage mesh frequencies or their harmonics coincide numerically.
- [Inference] Given this compounding complexity, multi-stage and planetary gearbox diagnostics benefit particularly from vendor- or equipment-specific frequency calculation tools and domain expert involvement in initial diagnostic system setup, rather than relying purely on generic signal-processing pipelines without accounting for the specific gearbox kinematic configuration.

### Integration with Broader Predictive Maintenance Framework

```mermaid
flowchart LR
    A[TSA-derived health indicators: FM4, NA4, sideband energy ratio] --> B[RUL estimation model]
    B --> C[Uncertainty quantification layer]
    C --> D[Calibration]
    D --> E[CBM threshold policy or risk-based prioritization]
    E --> F[Maintenance scheduling formulation]
```

Gearbox-specific health indicators feed into the same downstream RUL estimation, uncertainty quantification, calibration, and scheduling machinery covered generally elsewhere in this curriculum; the gearbox-specific content in this topic concerns primarily the specialized signal acquisition and feature-extraction stage that produces the health indicator input to that general pipeline.

### Limitations and Caveats

- [Inference] Time-synchronous averaging's noise-suppression benefit depends on accurate shaft angular position information (from a tachometer or encoder); in installations lacking reliable tachometer signals, order-tracking approximation methods (e.g., using a dominant vibration harmonic as a speed proxy) introduce additional estimation error relative to direct angular measurement, and diagnostic reliability should be assessed accordingly.
- Sideband-based fault localization assumes a single dominant localized fault; multiple simultaneous gear faults, or a fault combined with a bearing fault in the same gearbox housing, can produce overlapping or confounding spectral signatures that complicate the clean diagnostic logic presented here.
- Planetary/epicyclic gear diagnostics involve substantially more complex kinematic and spectral analysis than covered in this overview-level treatment; production planetary gearbox diagnostic systems typically require configuration-specific frequency derivation beyond the simple parallel-shaft gear mesh formulas shown.
- As with bearing diagnostics, publicly available gearbox fault benchmark datasets are often generated under controlled/seeded-fault laboratory conditions, and diagnostic model performance validated on such benchmarks warrants re-validation against the specific deployment's operating conditions and gearbox configuration before production use.

**Related Topics**

- Predictive Maintenance for Bearings
- Vibration Analysis Fundamentals for Rotating Machinery
- Planetary/Epicyclic Gear Diagnostic Methods
- Order Tracking and Angular Resampling Techniques
- Remaining Useful Life Estimation Methods
- Uncertainty Quantification Methods
- Physics-Informed Machine Learning for Mechanical Systems