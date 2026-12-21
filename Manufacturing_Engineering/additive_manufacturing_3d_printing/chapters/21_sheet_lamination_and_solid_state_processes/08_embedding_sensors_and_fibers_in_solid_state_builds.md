## Embedding Sensors and Fibers in Solid State Builds


### Overview

Solid-state additive manufacturing processes bond material **below its melting point**. The principal examples are Ultrasonic Additive Manufacturing (UAM, also called ultrasonic consolidation), Laminated Object Manufacturing (LOM) and its adhesive-bonded relatives, cold spray, and Additive Friction Stir Deposition (AFSD). Because bonding occurs at low bulk temperatures, these processes can embed delicate components (optical fibers, strain gauges, thermocouples, shape memory alloy wires, ceramic reinforcing fibers, and small electronics) that would be destroyed by the molten pool of a fusion process such as Laser Powder Bed Fusion (L-PBF) or Directed Energy Deposition (DED).

This topic covers the physical principles, process design, sensor and fiber selection, interface mechanics, signal interpretation, quality assurance, and failure modes of embedding in solid-state builds. The strongest and most widely documented examples come from UAM and sheet lamination, so most of the detail below is centered on them.

**Key Points**

- Embedding in solid-state builds is possible because peak bulk temperatures typically stay well below the melting point of the matrix. Reported UAM interface temperatures are commonly around 30–50% of the absolute melting temperature (varies by alloy and parameters).
- Embedding is made practical by **layer-by-layer access**: the build can be paused, a cavity machined, the component placed, and a new foil layer bonded over it.
- Embedded sensors turn passive parts into **smart structures** that report strain, temperature, vibration, or damage from inside the part.
- Fibers can serve as sensors (optical fibers), reinforcements (SiC, carbon, boron), or actuators (shape memory alloy wires, piezoelectric fibers).
- The major technical challenges are fiber survival under ultrasonic loading, void formation around the embedded element, strain transfer from the matrix to the sensor, and signal egress through the part surface.

---

### 1. Why Solid State Processes Suit Embedding

#### 1.1 Thermal comparison

| Process | Peak local temperature | Embedding of fragile sensors |
| --- | --- | --- |
| L-PBF / DED (fusion) | Above the melting point of the metal (for example, above 660 °C for aluminum) | Very difficult. Silica fibers soften and polymer coatings burn. |
| UAM | Interface temperatures well below melting (a fraction of the absolute melting temperature) | Practical with metallized or coated fibers |
| Cold spray | Substrate near ambient to a few hundred °C; particles are heated in the gas stream | Limited. Particle impact is the main hazard. |
| AFSD | Roughly 70–90% of the melting temperature in the stir zone | Limited. Large plastic strains and stirring. |
| LOM (paper, plastic, or adhesive-bonded sheet) | Adhesive cure or hot-roll temperature (typically below about 200 °C) | Easy for many sensors |

[Inference] Exact temperature fractions depend on alloy, parameters, and measurement method, so the values above should be treated as indicative rather than guaranteed.

#### 1.2 Mechanical access

Sheet lamination and UAM build in discrete foil layers. Hybrid UAM systems combine additive bonding with CNC milling in the same machine. This allows a **pause-and-embed workflow**:

1. Bond foil layers to the required height.
2. Mill a channel or pocket for the sensor.
3. Place the sensor or fiber.
4. Bond covering foil over it, plastically deforming the foil around the embedded object.

---

### 2. Fundamentals of Ultrasonic Additive Manufacturing

#### 2.1 Process principle

In UAM, a rolling cylindrical **sonotrode** (ultrasonic horn) presses a thin metal foil against the previously bonded substrate under normal force while oscillating at about 20 kHz parallel to the foil surface. The oscillation does three things:

- It breaks up and disperses surface oxide films and contaminants at the faying interface.
- It generates localized frictional heating and acoustic softening (a transient reduction in flow stress under ultrasonic excitation).
- It produces plastic deformation of surface asperities, which brings clean metal into intimate contact so atomic bonds form (a solid-state weld).

Typical (indicative, machine- and alloy-dependent) parameter ranges:

| Parameter | Typical range |
| --- | --- |
| Frequency | about 20 kHz |
| Oscillation amplitude | about 10–40 µm |
| Normal force | hundreds to a few thousand newtons |
| Foil thickness | about 100–150 µm |
| Foil width | about 25 mm (1 inch) |
| Sonotrode travel speed | tens of mm/s |
| Substrate preheat | ambient to about 150 °C |

A useful bonding quality metric is **Linear Weld Density (LWD)**:

$$LWD=\frac{L_{bonded}}{L_{total}}\times 100\%$$

where $L_{bonded}$ is the length of interface that is metallurgically bonded and $L_{total}$ is the total interface length measured on a polished cross-section. Well-optimized UAM builds in aluminum alloys report high LWD values, but LWD typically drops near embedded objects because voids form in the shadow of the inclusion.

#### 2.2 Materials commonly used

- **Matrix foils:** Aluminum alloys (for example 1100, 3003, 6061), copper, titanium, nickel, stainless steel, and dissimilar combinations.
- Aluminum alloys are by far the most common matrix for embedding, because their low flow stress eases plastic deformation around inclusions.

---

### 3. Categories of Embedded Elements

#### 3.1 Optical fiber sensors

The most studied embedded sensor in solid-state metal builds is the **Fiber Bragg Grating (FBG)**, a periodic refractive index modulation inscribed in the core of a single-mode silica fiber. It reflects a narrow band of light at the Bragg wavelength:

$$\lambda_B = 2\,n_{eff}\,\Lambda$$

where $n_{eff}$ is the effective refractive index of the guided mode and $\Lambda$ is the grating period.

The wavelength shift under axial strain $\varepsilon$ and temperature change $\Delta T$ is:

$$\frac{\Delta\lambda_B}{\lambda_B}=(1-p_e)\,\varepsilon+(\alpha_\Lambda+\alpha_n)\,\Delta T$$

where $p_e$ is the effective photo-elastic coefficient (about 0.22 for silica), $\alpha_\Lambda$ is the thermal expansion coefficient of the fiber, and $\alpha_n$ is the thermo-optic coefficient.

For a free silica fiber at 1550 nm:

- Strain sensitivity: about $1550\ \text{nm}\times0.78\approx1.2$ pm per microstrain.
- Temperature sensitivity: about 10 pm/°C (typical order of magnitude).

**Other optical approaches:**

- **Distributed sensing** (Rayleigh backscatter, Brillouin scattering) using a continuous embedded fiber for spatially resolved strain and temperature.
- **Extrinsic Fabry-Pérot interferometers (EFPI)**, which are often used for high-temperature or high-strain applications.
- **Regenerated or chemical-composition gratings**, which are reported to survive much higher temperatures than standard Type I gratings.

**Survival requirements for FBGs in UAM:**

- Bare silica is brittle and the ultrasonic oscillation can crack it. A **metal coating** (commonly nickel, sometimes gold or copper) is used to provide a mechanical and metallurgical interface.
- The polymer jacket (acrylate or polyimide) is removed or replaced because it cannot survive and cannot bond to the matrix.
- The fiber is placed inside a channel, rather than directly under the rolling sonotrode, so that the foil bridges over it and plastic flow fills the remaining void.

#### 3.2 Reinforcing fibers

Continuous ceramic fibers (for example silicon carbide) can be embedded in metal foils to create **Metal Matrix Composites (MMCs)**. SiC fibers of about 100–140 µm diameter are used in the literature. Goals:

- Increased stiffness and specific strength along the fiber axis.
- Tailored coefficient of thermal expansion (CTE).
- Reduced weight for equivalent stiffness.

The rule of mixtures gives a first estimate of the longitudinal modulus:

$$E_c=V_fE_f+(1-V_f)E_m$$

where $V_f$ is the fiber volume fraction, and $E_f$ and $E_m$ are the fiber and matrix moduli.

**Example:** For SiC fiber ($E_f\approx400$ GPa) in aluminum ($E_m\approx70$ GPa) at $V_f=0.10$:

$$E_c=0.10(400)+0.90(70)=40+63=103\ \text{GPa}$$

This is an ideal upper estimate that assumes perfect load transfer and no voids. Real UAM composites typically fall short, particularly where bonding is incomplete.

#### 3.3 Shape memory alloy (SMA) wires

NiTi wires embedded in an aluminum matrix create **active composites**. On heating, the wire recovers a prestrain, which generates compressive stress in the matrix. The effects include:

- Tunable natural frequency.
- Reduced thermal expansion (a negative-CTE contribution).
- Adaptive stiffness.

The wire must survive the process without losing its transformation behavior. [Inference] Because UAM is low-temperature, transformation temperatures are generally expected to be preserved, but this should be verified with Differential Scanning Calorimetry (DSC) for each build.

#### 3.4 Thermocouples and wire sensors

Fine-gauge thermocouple wires (for example Type K) and resistance temperature detectors can be laid in a channel and bonded over. Advantages:

- Wire is robust and tolerant of deformation.
- Insulation (polyimide or ceramic) must be selected to survive pressure and any contact heating.
- Junction placement can be precise, enabling measurement of internal temperature gradients, such as inside a heat exchanger or a mold.

#### 3.5 Foil-type and MEMS-type sensors

- **Strain gauges and thin-film sensors** can be placed between foils. [Inference] Backing and adhesives limit their use at high temperature, and the normal force can damage unprotected grids.
- **MEMS dies and piezoelectric elements** need pockets with controlled clearances and encapsulation. They are sensitive to the ultrasonic energy, which can produce chip fracture or charge generation.
- **RFID and wireless tags** can be embedded for traceability, but metal matrices shield radio-frequency signals. This typically requires a non-metallic window or a specific antenna design.

#### 3.6 Comparison table

| Element | Typical purpose | Key risk in solid-state build | Mitigation |
| --- | --- | --- | --- |
| Ni-coated FBG | Strain and temperature | Fiber fracture; peak shift or chirp from non-uniform strain | Channel, coating, low-force parameters |
| SiC fiber | Reinforcement | Fiber breakage; void formation | Foil thickness selection, fiber spacing |
| NiTi wire | Active composite | Loss of transformation behavior; poor bond | Surface prep, DSC check |
| Thermocouple | Temperature | Insulation damage; junction short | Ceramic or polyimide insulation, strain relief |
| MEMS / piezo | Vibration, pressure | Fracture from ultrasonic loading | Pocket, potting, isolation |
| Heat pipe or fluid channel | Thermal management | Collapse of channel | Support, filler material |

---

### 4. Embedding Workflow

```mermaid
flowchart TD
    A[Define sensing or reinforcement goal] --> B[Select element and coating]
    B --> C[Design channel or pocket geometry]
    C --> D[Bond foil layers to channel height]
    D --> E[CNC mill channel or pocket]
    E --> F[Clean and inspect cavity]
    F --> G[Place and tension fiber or sensor]
    G --> H[Bond covering foil with tuned parameters]
    H --> I{Additional layers?}
    I -- Yes --> J[Continue build or machine again]
    I -- No --> K[Final machining and fiber egress]
    J --> D
    K --> L[Connectorization and calibration]
    L --> M[Inspection: CT, metallography, functional test]
```

#### 4.1 Channel design

The channel geometry controls void formation and fiber survival. Guidelines (indicative):

- **Width:** slightly larger than the element diameter (for example fiber diameter plus a small clearance) so that the fiber seats without pre-load.
- **Depth:** about one foil thickness or less, so that the covering foil plastically deforms into the remaining space rather than bridging it.
- **Shape:** rectangular or slightly rounded. Sharp corners can trap voids.
- **Edge radius:** a small radius at the channel edge promotes material flow.

A first-pass fill estimate compares the channel cross-section area to the element area:

$$f_{void}=\frac{A_{channel}-A_{element}}{A_{channel}}$$

**Example:** A 150 µm wide by 120 µm deep rectangular channel containing a 125 µm diameter metallized fiber (about 140 µm with coating).

- $A_{channel}=150\times120=18{,}000\ \mu m^2$
- Coated fiber diameter 140 µm gives $A_{element}=\pi(70)^2\approx15{,}394\ \mu m^2$
- $f_{void}=(18{,}000-15{,}394)/18{,}000\approx14.5\%$

The covering foil must flow plastically to fill this remaining void space. If the foil is too stiff, too thin, or the force is too low, a void remains. [Inference] Most designs aim for a small residual void fraction at the shoulders of the channel rather than complete fill.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" aria-label="Cross-section of a fiber embedded in a UAM channel (svg_diagram)">
<title>Fiber Embedded in a UAM Channel Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Fiber Embedded in a UAM Channel (svg_diagram)</text>

<rect x="200" y="46" width="240" height="40" rx="8" fill="#9ec5fe" stroke="#1d4ed8" />
<text x="320" y="71" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Sonotrode (about 20 kHz, lateral oscillation)</text>
<line x1="320" y1="128" x2="320" y2="92" stroke="#dc2626" stroke-width="2" />
<polygon points="314,98 326,98 320,90" fill="#dc2626" />
<text x="335" y="116" font-family="sans-serif" font-size="12" fill="#dc2626">Normal force</text>

<rect x="100" y="130" width="440" height="30" fill="#fde68a" stroke="#b45309" />
<text x="320" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Covering foil (plastically deformed over the channel)</text>

<rect x="100" y="160" width="440" height="30" fill="#fcd34d" stroke="#b45309" />
<rect x="100" y="190" width="440" height="30" fill="#fde68a" stroke="#b45309" />
<text x="120" y="209" font-family="sans-serif" font-size="12" fill="#111">Bonded foil layers</text>

<rect x="280" y="160" width="80" height="30" fill="#ffffff" stroke="#6b7280" stroke-dasharray="4 3" />

<circle cx="320" cy="175" r="12" fill="#a7f3d0" stroke="#047857" stroke-width="2" />
<circle cx="320" cy="175" r="5" fill="#34d399" stroke="#047857" />
<text x="320" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Metallized fiber (silica core and cladding, Ni coating)</text>
<line x1="320" y1="236" x2="320" y2="190" stroke="#047857" stroke-width="1.5" />

<ellipse cx="290" cy="184" rx="5" ry="4" fill="#e5e7eb" stroke="#6b7280" />
<text x="228" y="290" font-family="sans-serif" font-size="12" fill="#111">Residual void at channel shoulder</text>
<line x1="262" y1="280" x2="288" y2="188" stroke="#6b7280" stroke-width="1.2" />

<rect x="100" y="220" width="440" height="40" fill="#e5e7eb" stroke="#6b7280" />
<text x="320" y="324" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Substrate / baseplate (the build rests on this)</text>
<line x1="320" y1="312" x2="320" y2="262" stroke="#6b7280" stroke-width="1.2" />
</svg>

#### 4.2 Parameter adaptation for covering layers

Typical adjustments when bonding over an embedded element (indicative, must be validated experimentally):

- **Lower normal force** over the sensor to reduce crushing, balanced against the need to flow foil into the channel.
- **Higher amplitude** or slower speed to increase plastic flow and oxide disruption at the interface.
- **Thicker foil or multiple passes** to bridge the channel and fill the voids.
- **Preheating** the substrate to lower flow stress.

#### 4.3 Fiber placement and egress

- Fibers are normally laid in a straight, slightly slack configuration inside the channel to avoid unintended pre-strain.
- The exit path (where the fiber leaves the part) is a frequent failure point. Common solutions:
  - Route the fiber to an edge and leave it through a milled slot, with strain relief such as a capillary tube, epoxy potting, or a metal ferrule.
  - Use a **sacrificial extension** area that is machined after embedding to expose a short pigtail.
- Bend radius must be controlled. Silica fibers have a minimum recommended bend radius (commonly on the order of centimeters for bare telecom fibers), and tight bends cause optical loss and breakage.

---

### 5. Interface Mechanics and Strain Transfer

#### 5.1 Why strain transfer matters

An embedded sensor reports the strain at **its own location**, not necessarily the matrix strain. The difference arises from the intermediate layers (coating, bond, voids) and from the sensor's finite length.

For a fiber bonded through a coating of shear modulus $G_c$ and thickness $t_c$, a simple shear-lag model gives a strain transfer coefficient that approaches 1 only over a sufficiently long bonded length:

$$\varepsilon_{fiber}(x)=\varepsilon_{matrix}\left[1-\frac{\cosh(kx)}{\cosh(kL/2)}\right]$$

where $x$ is the position along the gauge length measured from its center, $L$ is the bonded length, and $k$ is a shear-lag parameter that increases with the stiffness of the coating and decreases with its thickness. Interpretation:

- A stiff, thin, well-bonded coating (for example a metallurgically bonded Ni layer) gives high $k$ and near-complete strain transfer.
- A compliant polymer coating or a debonded interface reduces transfer and introduces hysteresis.

#### 5.2 Residual stress from the thermal mismatch

Silica has a very low CTE (about 0.5 ppm/°C) compared with aluminum (about 23 ppm/°C). When a part cools after a warm build or experiences service temperature changes, the matrix constrains the fiber and induces compressive stress. An estimate of the thermally induced fiber strain for a fully coupled fiber is:

$$\varepsilon_{th}\approx(\alpha_m-\alpha_f)\,\Delta T$$

**Example:** Aluminum matrix, silica fiber, $\Delta T=-20\ ^\circ C$:

$$\varepsilon_{th}\approx(23.6-0.55)\times10^{-6}\times(-20)=-461\ \mu\varepsilon$$

This is an upper estimate for ideal coupling. It is substantial compared with typical mechanical strains of interest, so the thermal contribution must be separated from the mechanical contribution.

#### 5.3 Birefringence and peak splitting

Non-uniform transverse stress around an embedded FBG can induce birefringence, which splits the reflected peak into two components. This is a diagnostic signal in its own right and can be used to estimate transverse loading, but it complicates peak tracking if the spectrum analysis is not designed for it.

---

### 6. Signal Interpretation

#### 6.1 Temperature-strain cross-sensitivity

A single FBG responds to both strain and temperature. Standard decoupling approaches:

- **Dual-grating method:** one grating is strain-coupled to the matrix, a second is strain-isolated (for example in a loose capillary) so that it responds mainly to temperature.
- **Co-located thermocouple** to measure temperature independently.
- **Hybrid gratings** with different sensitivities, such as two gratings written at different wavelengths with different coatings.

The dual-grating model is a linear system:

$$\begin{bmatrix}\Delta\lambda_1\\ \Delta\lambda_2\end{bmatrix}=\begin{bmatrix}K_{\varepsilon1}&K_{T1}\\ K_{\varepsilon2}&K_{T2}\end{bmatrix}\begin{bmatrix}\varepsilon\\ \Delta T\end{bmatrix}$$

The sensitivity matrix $K$ must be determined by calibration. It is solved with the matrix inverse, provided that $K$ is well conditioned (the two gratings must have meaningfully different strain-to-temperature sensitivity ratios).

#### 6.2 Worked example

Assume a strain-coupled grating in aluminum, with calibrated sensitivities $K_{\varepsilon1}=1.21$ pm/µε and $K_{T1}=38.9$ pm/°C (the strain-coupled thermal sensitivity is elevated by the host expansion; [Inference] this value is an estimate and calibration should replace it), and a strain-isolated reference grating with $K_{\varepsilon2}=0$ and $K_{T2}=11.0$ pm/°C.

Measured shifts: $\Delta\lambda_1=580$ pm, $\Delta\lambda_2=110$ pm.

1. Temperature from the reference grating: $\Delta T=110/11.0=10.0\ ^\circ C$.
2. Remove the thermal part from the first grating: $580-38.9\times10.0=191$ pm.
3. Convert to strain: $\varepsilon=191/1.21\approx158\ \mu\varepsilon$.

#### 6.3 Reference implementation

```python
import numpy as np

# Calibrated sensitivity matrix (pm per microstrain, pm per degC)
# Row 1: strain-coupled FBG in the matrix
# Row 2: strain-isolated reference FBG
K = np.array([
    [1.21, 38.9],
    [0.00, 11.0],
])

def decouple(d_lambda_pm):
    """Return (strain_microstrain, delta_T_degC) from wavelength shifts in pm."""
    cond = np.linalg.cond(K)
    if cond > 1e3:
        raise ValueError(f"Ill-conditioned sensitivity matrix (cond={cond:.1e})")
    eps, d_temp = np.linalg.solve(K, np.asarray(d_lambda_pm, dtype=float))
    return eps, d_temp

eps, dT = decouple([580.0, 110.0])
print(f"Strain: {eps:.1f} microstrain, dT: {dT:.1f} degC")
```

**Output**

```text
Strain: 157.9 microstrain, dT: 10.0 degC
```

#### 6.4 Interrogation hardware

- **Spectrometer-based or swept-laser interrogators** read FBG wavelengths with picometer-scale resolution.
- **Optical Frequency Domain Reflectometry (OFDR)** interrogates a continuous fiber for distributed strain or temperature at millimeter-scale spatial resolution.
- **Thermocouples and resistive sensors** use standard data-acquisition front-ends with cold-junction compensation.

---

### 7. Applications

- **Structural health monitoring:** embedded FBG arrays in aluminum structures to track strain history, overloads, and fatigue-related changes.
- **Thermal management:** embedded thermocouples and fluid channels in heat exchangers and cold plates, taking advantage of UAM's ability to create internal channels.
- **Smart tooling and molds:** internal temperature and pressure sensing in dies.
- **Active composites:** NiTi-aluminum structures with tunable stiffness or thermal expansion.
- **Metal matrix composites:** SiC-reinforced aluminum with directional stiffness.
- **Traceability and anti-counterfeiting:** embedded identification elements inside sealed parts.
- **Aerospace and energy:** components that require in-service monitoring where external sensors are impractical.

---

### 8. Defects, Failure Modes, and Mitigation

| Defect / failure | Cause | Detection | Mitigation |
| --- | --- | --- | --- |
| Void at channel shoulder | Insufficient plastic flow | CT, metallography | Increase amplitude, add preheat, adjust channel width |
| Fiber fracture | Excess normal force; stiff bridging; sharp bend | Loss of optical signal; OTDR | Lower force; coated fiber; larger bend radius |
| Debonding at the fiber-matrix interface | Poor coating adhesion; contamination | Pull-out or push-out test; hysteresis in sensor response | Surface cleaning; metallization; interface optimization |
| Peak splitting or chirp | Non-uniform transverse stress | Spectral shape analysis | Re-position channel; reduce force; use polarization-aware analysis |
| Thermal drift or hysteresis | Residual stress; creep of bond | Thermal cycling calibration | Anneal, then re-calibrate |
| Fiber damage at the exit | Stress concentration at egress | Visual, optical loss | Strain relief, ferrule, potting |
| Sensor corrosion | Dissimilar metal contact (for example Ni coating in aluminum) | Long-term monitoring | Material selection, barrier layers |
| Matrix delamination near inclusion | Low LWD around the embedded element | Ultrasonic C-scan, CT | Parameter tuning, additional passes |

---

### 9. Quality Assurance and Characterization

1. **Optical verification:** measure the fiber transmission or reflection spectrum before embedding, after each embedding step, and after final machining.
2. **Metallography:** polished cross-sections to measure LWD and void fraction around the element.
3. **X-ray Computed Tomography (CT):** non-destructive confirmation of fiber position, voids, and continuity.
4. **Ultrasonic C-scan:** detects delamination in the foil stack.
5. **Mechanical testing:** tensile and fatigue tests with the embedded sensor compared against a reference extensometer or strain gauge.
6. **Calibration:** thermal cycling and quasi-static loading to determine the sensitivity matrix $K$ and repeatability. [Inference] Calibration performed on a coupon may not transfer exactly to a full-scale part if the thermal mass, constraint, or residual stress state differs.
7. **Process records:** log foil lot, machine parameters, channel dimensions, fiber lot, and placement tension for traceability.

---

### 10. Other Solid State Routes

#### 10.1 Sheet lamination with adhesives (LOM and variants)

- Paper, polymer, or composite sheets are bonded by adhesive and hot roller or press.
- Embedding is straightforward: components are placed in cut pockets before the next sheet is laminated.
- Temperatures are low enough for most sensors. Mechanical performance and sensor strain transfer depend on the adhesive modulus and thickness.

#### 10.2 Cold spray

- Particles accelerate to high velocity and deform on impact. The process is largely solid-state, but the high-velocity impact and gas flow endanger fragile elements.
- [Inference] Embedding is generally limited to robust objects or involves protective layers and masking, and published examples are less common than in UAM.

#### 10.3 Additive Friction Stir Deposition (AFSD)

- A rotating, consumable feedstock rod is forced through a tool to deposit plasticized material.
- The large plastic strains and stirring action are generally considered incompatible with fragile fibers. [Inference] Embedding in AFSD is more likely to focus on bulk functional inclusions than on fiber sensors.

---

### 11. Design Rules of Thumb

- Choose the matrix and foil thickness first, then size the channel to the element, not the reverse.
- Prefer ductile, low-flow-stress matrices (for example aluminum 3003) for fragile elements.
- Keep elements away from high-stress regions of the sonotrode path unless they are shielded.
- Plan the egress and connectorization during CAD, not after the build.
- Use a sacrificial region for the exit and machine it last.
- Always include a reference sensor (or a witness coupon) for temperature compensation.
- Test a coupon for every new combination of matrix, coating, and fiber lot before committing to a production part.

---

**Conclusion**

Embedding sensors and fibers in solid-state builds takes advantage of low process temperatures and layer-wise access to create parts that sense, reinforce, or actuate from within. UAM and sheet lamination have the most mature embedding workflows, supported by metallized fibers, machined channels, and tuned covering-layer parameters. Success depends on managing void formation, strain transfer, thermal mismatch, and fiber egress, and on rigorous calibration and inspection. Behavior varies by machine, alloy, and parameter set, so each configuration should be validated experimentally.

**Related Topics**

- Ultrasonic Additive Manufacturing Process Physics and Parameter Optimization
- Linear Weld Density Measurement and Interface Characterization
- Metal Matrix Composites by Ultrasonic Consolidation
- Fiber Bragg Grating Interrogation and Distributed Fiber Sensing
- Shape Memory Alloy Active Composites
- Hybrid Additive-Subtractive Manufacturing for Internal Channels
- Structural Health Monitoring with Embedded Sensors
- Cold Spray and Additive Friction Stir Deposition Fundamentals
- Embedded Electronics and Printed Sensors in Additive Manufacturing
- Calibration, Qualification, and Certification of Smart Additively Manufactured Parts