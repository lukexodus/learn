## Fatigue Wear and Corrosion Mechanisms


### Overview

Fatigue, wear, and corrosion are three of the most fundamental material degradation mechanisms underlying mechanical component failure across virtually all classes of industrial equipment. While the rotating-equipment-specific failure signatures (bearings, gears, imbalance) describe how degradation manifests in vibration and other sensor data for that equipment class, fatigue, wear, and corrosion describe the underlying materials-science mechanisms actually driving that degradation at a physical level — understanding them is essential for correctly selecting degradation models, interpreting sensor signals physically rather than purely statistically, and anticipating how operating conditions (load, environment, temperature) will influence remaining useful life.

### Key Points

- **Fatigue** is progressive, localized structural damage caused by repeated cyclic loading, even at stress levels well below a material's static strength limit — a mechanism fundamentally different from failure under a single large overload event.
- **Wear** is the progressive removal of material from a surface due to mechanical action (friction, abrasion, contact stress) between interacting surfaces.
- **Corrosion** is the progressive degradation of a material, typically a metal, through chemical or electrochemical reaction with its environment.
- These three mechanisms frequently interact and compound one another (e.g., corrosion-assisted fatigue crack initiation, or wear debris accelerating further wear), making purely single-mechanism degradation models an approximation that may not capture combined-mechanism acceleration effects in all cases.

### Fatigue Mechanisms

**Key Points**

- Fatigue failure progresses through three characteristic phases: **crack initiation** (typically at a stress concentration point — a surface defect, inclusion, or geometric discontinuity), **crack propagation** (progressive, cycle-by-cycle growth of the initiated crack under continued cyclic loading), and **final fracture** (sudden, often brittle failure once the crack has grown to a critical size relative to the remaining cross-section's load-bearing capacity).
- The classic **S-N curve** (stress amplitude $S$ versus number of cycles to failure $N$) is the standard characterization tool for fatigue life, typically derived from standardized cyclic-loading laboratory testing across many specimens.
- Some materials (notably many steels) exhibit a **fatigue limit** (or endurance limit) — a stress amplitude below which the material can theoretically endure an effectively infinite number of load cycles without fatigue failure; other materials (notably most aluminum alloys) do not exhibit a true fatigue limit, and their S-N curve continues to decline (fatigue life continues to decrease) even at very low stress amplitudes.
- **Paris' Law** is the standard model for the crack propagation phase specifically, relating crack growth rate per cycle to the stress intensity factor range at the crack tip:

$$\frac{da}{dN} = C(\Delta K)^m$$

where $a$ is crack length, $N$ is cycle count, $\Delta K$ is the stress intensity factor range, and $C, m$ are material-specific empirical constants.

**Key Points**

- Paris' Law specifically models the propagation phase and does not describe crack initiation, which is governed by different (and generally more variable, less precisely predictable) mechanisms related to microstructural defects and local stress concentrations.
- Because crack propagation is a directly measurable physical process (via periodic non-destructive inspection: ultrasonic testing, dye penetrant, radiography), Paris' Law provides a physically grounded, mechanistic alternative or complement to purely statistical stochastic degradation models (Gamma process, Wiener process) for RUL estimation in fatigue-critical structural components once a crack has been detected and its initial size measured.

**Example**

```python
import numpy as np
from scipy.integrate import quad

def paris_law_cycles_to_critical(a0, a_critical, delta_stress, C, m, geometry_factor=1.0):
    """
    Estimate remaining fatigue cycles to reach critical crack length using Paris' Law,
    via numerical integration of da/dN = C * (delta_K)^m, where
    delta_K = geometry_factor * delta_stress * sqrt(pi * a).
    """
    def delta_K(a):
        return geometry_factor * delta_stress * np.sqrt(np.pi * a)

    def dN_da(a):
        dK = delta_K(a)
        return 1.0 / (C * dK ** m)  # inverse of da/dN, integrated over crack length

    cycles, _ = quad(dN_da, a0, a_critical)
    return cycles

# Illustrative example: steel component with an initial detected crack
remaining_cycles = paris_law_cycles_to_critical(
    a0=0.5e-3,           # initial crack length, meters (0.5 mm, just detected via inspection)
    a_critical=5e-3,     # critical crack length before fracture, meters
    delta_stress=150e6,  # cyclic stress range, Pascals
    C=3e-12,             # material constant (illustrative)
    m=3.0,               # material constant (illustrative, typical range for many steels)
)
print(f"Estimated remaining cycles to critical crack length: {remaining_cycles:,.0f}")
```

### Wear Mechanisms

**Key Points**

- **Adhesive wear** occurs when two surfaces in relative motion under load form localized micro-welds at contact points, which then shear and transfer material between surfaces — common in poorly lubricated sliding contacts.
- **Abrasive wear** occurs when hard particles (either embedded in one surface or present as loose contaminants) plow through and remove material from a softer surface — common in environments with particulate contamination.
- **Erosive wear** results from the impact of a fluid or gas stream carrying solid particles, progressively removing material from the impacted surface — common in equipment handling particulate-laden fluids (e.g., slurry pumps).
- **Fretting wear** occurs at contact surfaces experiencing very small-amplitude oscillatory relative motion (often from vibration), causing progressive surface damage even without significant overall relative displacement — a mechanism of particular concern at bolted or press-fit joints subject to vibration.
- The **Archard wear equation** is the standard simplified model relating wear volume to load, sliding distance, and material properties:

$$V = K\frac{F \cdot d}{H}$$

where $V$ is wear volume, $F$ is normal load, $d$ is sliding distance, $H$ is the softer material's hardness, and $K$ is an empirically determined wear coefficient specific to the material pair and conditions.

### Corrosion Mechanisms

**Key Points**

- **Uniform (general) corrosion** proceeds roughly evenly across an exposed surface, and is generally the most predictable and readily monitored corrosion type via simple thickness-loss measurement over time.
- **Pitting corrosion** produces localized, often deep cavities in an otherwise largely unaffected surface — considerably more difficult to detect via simple thickness measurement (since bulk material loss may appear minimal while a deep, structurally significant pit has formed) and often more dangerous as a result, given that pits can act as fatigue crack initiation sites.
- **Galvanic corrosion** occurs when two dissimilar metals are in electrical contact within a conductive electrolyte (e.g., moisture), causing accelerated corrosion of the more anodic (less noble) metal — relevant wherever dissimilar metal fasteners, fittings, or components are joined.
- **Stress Corrosion Cracking (SCC)** results from the combined action of tensile stress and a specific corrosive environment, producing crack growth at stress levels well below what would cause fatigue cracking from mechanical loading alone — a particularly insidious mechanism since it can occur under static (non-cyclic) loading, unlike classical fatigue.
- **Crevice corrosion**, similar in mechanism to pitting, occurs specifically within confined spaces (under gaskets, washers, or in tight geometric crevices) where a stagnant, oxygen-depleted electrolyte accelerates localized attack.

### Mechanism Comparison

| Mechanism | Physical Driver | Typical Detection Method | Key Distinguishing Trait |
| --- | --- | --- | --- |
| Fatigue | Cyclic mechanical loading | Ultrasonic/radiographic crack inspection, strain monitoring | Occurs below static strength limit; three-phase progression |
| Adhesive/Abrasive Wear | Relative surface motion under load/contamination | Oil analysis (wear debris), dimensional/clearance measurement | Progressive material removal at contact surfaces |
| Uniform Corrosion | Chemical/electrochemical reaction, broad exposure | Thickness (ultrasonic) measurement, visual inspection | Predictable, roughly uniform material loss rate |
| Pitting/Crevice Corrosion | Localized electrochemical attack in specific geometries | Visual inspection, specialized localized-corrosion monitoring | Deep, localized attack; misleading if only bulk thickness is measured |
| Stress Corrosion Cracking | Combined static tensile stress + specific corrosive environment | Specialized crack inspection in known susceptible material/environment combinations | Can occur under static (non-cyclic) load, unlike classical fatigue |

### Interaction Between Mechanisms

**Key Points**

- **Corrosion fatigue**: the combined action of cyclic loading and a corrosive environment can produce fatigue failure at a stress amplitude and cycle count well below what either mechanism would produce independently — the two mechanisms compound rather than simply add.
- **Fretting fatigue**: the small-amplitude relative motion of fretting wear can generate surface damage that acts as a stress concentration point, initiating fatigue cracks that would not have formed at that location under the nominal loading alone.
- **Wear debris**: wear particles generated by one degradation process (e.g., initial adhesive wear) can subsequently act as abrasive contaminants, accelerating further wear elsewhere in a lubricated system — a self-reinforcing degradation loop.
- These interaction effects are a key reason why purely single-mechanism, single-sensor degradation models can sometimes underestimate true degradation rate in real operating environments where multiple mechanisms are simultaneously active. [Inference: the magnitude of any specific interaction effect (e.g., how much corrosion accelerates fatigue crack initiation for a specific material/environment combination) is highly system-specific and generally requires either specialized testing or field data to quantify accurately, rather than being derivable from single-mechanism models alone.]

### Degradation Mechanism to Monitoring Approach Workflow

```mermaid
flowchart TD
    A[Identify dominant degradation mechanism for component] --> B{Mechanism type}
    B -->|Fatigue| C[Monitor via strain gauges, periodic NDT crack inspection]
    B -->|Wear| D[Monitor via oil analysis, dimensional/clearance checks]
    B -->|Uniform corrosion| E[Monitor via periodic ultrasonic thickness measurement]
    B -->|Pitting/Crevice/SCC| F[Targeted visual/specialized inspection at known susceptible locations]
    C --> G[Feed measurements into fatigue-specific RUL model, e.g. Paris Law]
    D --> H[Feed measurements into wear-rate degradation model]
    E --> I[Feed measurements into stochastic degradation process, e.g. Gamma process]
    F --> J[Assess against known critical defect size/geometry thresholds]
    G --> K[Integrate into overall asset RUL estimate]
    H --> K
    I --> K
    J --> K
```

### Relevance to Predictive Maintenance Model Selection

**Key Points**

- The choice between a Gamma process, Wiener process, or mechanistic model (Paris' Law, Archard equation) for a given component's RUL estimation should be informed by which degradation mechanism actually dominates for that component and operating environment, rather than defaulting to a generic statistical model without physical grounding.
- Monotonic mechanisms (uniform wear, uniform corrosion, most fatigue crack growth) align naturally with monotonic stochastic processes (Gamma, Inverse Gaussian); however, mechanisms prone to sudden, discontinuous acceleration (certain stress corrosion cracking scenarios, or crack propagation approaching final fracture) may be poorly represented by a smoothly monotonic stochastic process and may warrant a more specifically mechanistic (physics-based) modeling approach, especially as a component approaches its critical failure threshold.
- Understanding the specific dominant mechanism also directly informs which sensor modality is appropriate: vibration-based monitoring is well suited to mechanical mechanisms (fatigue, wear) producing detectable stiffness or clearance changes, but is generally poorly suited to detecting corrosion, which typically requires thickness measurement, visual inspection, or electrochemical monitoring techniques instead.

### Common Pitfalls

- Assuming a single dominant degradation mechanism when multiple interacting mechanisms (e.g., corrosion fatigue, fretting fatigue) are actually present, potentially underestimating true degradation rate and overestimating remaining useful life.
- Relying solely on bulk thickness measurement to monitor corrosion risk, missing localized pitting or crevice corrosion that can be structurally significant while contributing minimal average material loss.
- Applying vibration-based condition monitoring to a component whose dominant degradation mechanism is corrosion rather than a mechanical/wear process, when vibration analysis provides little diagnostic value for corrosion-dominated failure modes.
- Using Paris' Law or other mechanistic fatigue models without accounting for a genuinely corrosive operating environment, when corrosion-fatigue interaction can substantially accelerate crack growth beyond what the mechanical-loading-only model would predict.

**Related Topics**

- Common Failure Mechanisms in Rotating Equipment
- Stochastic Processes for Degradation Modeling
- Bathtub Curve and Failure Rate Analysis
- Non-Destructive Testing Techniques (Ultrasonic, Radiographic, Dye Penetrant)
- Extreme Value Theory for Failure Analysis
- Failure Mode and Effects Analysis
- Materials Selection and Design for Reliability