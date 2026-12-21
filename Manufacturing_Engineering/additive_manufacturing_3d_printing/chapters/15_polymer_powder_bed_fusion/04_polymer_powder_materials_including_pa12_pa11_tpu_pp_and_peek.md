## Polymer Powder Materials Including PA12, PA11, TPU, PP and PEEK


### Overview

Polymer Powder Bed Fusion (PBF) builds parts by spreading a thin layer of polymer powder (typically 80–120 µm), selectively fusing a cross-section with a laser (Selective Laser Sintering, SLS) or with a fusing agent plus infrared lamp (HP Multi Jet Fusion, Farsoon high-speed sintering and similar), and repeating layer by layer. The powder bed itself supports the part, so no support structures are needed. The material is the dominant factor in what the process can achieve, because the powder must satisfy conflicting requirements at once: flow like a fluid when recoated, stay solid at bed temperature, melt and coalesce quickly when energy is applied, and recrystallize in a controlled way on cooling.

This reference covers the five polymer families most relevant to industrial polymer PBF:

| Family | Class | Typical role |
| --- | --- | --- |
| PA12 (Polyamide 12) | Semi-crystalline thermoplastic | Industry workhorse, general-purpose functional parts |
| PA11 (Polyamide 11) | Semi-crystalline, bio-based thermoplastic | Ductile, impact-resistant parts, lower carbon footprint |
| TPU (Thermoplastic polyurethane) | Thermoplastic elastomer | Flexible, elastic, damping parts |
| PP (Polypropylene) | Semi-crystalline polyolefin | Low-density, chemically resistant, low-cost parts |
| PEEK (Polyether ether ketone) | High-performance semi-crystalline thermoplastic | High-temperature, high-strength aerospace and medical parts |

**Key Points**

- Semi-crystalline polymers dominate PBF because their sharp melting transition and delayed crystallization create a usable processing window. Amorphous polymers soften gradually and tend to produce porous, weak, dimensionally poor parts.
- Powder quality (particle size distribution, shape, flowability, thermal behavior, aging state) is as important as the machine parameters.
- Most of the cost and sustainability performance of a PBF process depends on how much unfused powder can be reused (the refresh rate).
- Property values below are typical datasheet-level ranges. Actual values vary with supplier, machine, build orientation, parameters, powder age, and test method.

---

### Fundamental Material Requirements for PBF

#### Thermal Behavior and the Sintering Window

The powder bed is held just below the melting point so that the laser (or fusing agent and lamp) only needs to add a small amount of energy to fuse a layer. This only works if the material shows supercooling: it melts at a higher temperature than it recrystallizes. The gap between the two is the **sintering window** (also called the processing window).

$$\Delta T_{sw} = T_{m,onset} - T_{c,onset}$$

where $T_{m,onset}$ is the onset of melting on heating and $T_{c,onset}$ is the onset of crystallization on cooling, both measured by Differential Scanning Calorimetry (DSC, ISO 11357). The build chamber (bed) temperature $T_{bed}$ is typically set within this window:

$$T_{c,onset} < T_{bed} < T_{m,onset}$$

- If $T_{bed}$ is too low, the fused layer crystallizes during the build, shrinks, and curls, causing warping and recoater crashes.
- If $T_{bed}$ is too high, unfused powder near the part sinters (caking), reducing powder reusability and part accuracy.

#### Particle Characteristics

| Property | Typical target | Why it matters |
| --- | --- | --- |
| Median particle size $D_{50}$ | ~45–70 µm (commonly 50–60 µm for PA12) | Sets the minimum layer thickness and feature resolution |
| Size distribution | Narrow-to-moderate, with limited fines below ~20 µm | Fines cause cohesion and dust. Oversize particles cause surface defects |
| Shape | Near-spherical or potato-shaped | Improves flow and packing density |
| Bulk density | ~0.4–0.5 g/cm³ for PA12 | Sets powder bed packing and part density |
| Flowability | Hausner ratio below ~1.25 is generally desirable | Determines recoating quality |
| Moisture | Low and controlled | Moisture causes porosity, spitting, and degradation |

The **Hausner ratio** characterizes flowability:

$$HR = \frac{\rho_{tapped}}{\rho_{bulk}}$$

Values near 1.0–1.25 indicate good flow, and values above about 1.4 indicate poor flow and cohesive behavior. These thresholds are guidelines, not hard limits.

#### Optical and Energy Absorption

Most laser sintering systems use a CO₂ laser at 10.6 µm, which polymers absorb strongly through molecular vibration, so most natural polymers sinter without absorbers. Fiber and diode laser systems (around 1 µm) are poorly absorbed by natural polymers, so these systems require added absorbers such as carbon black. In Multi Jet Fusion and high-speed sintering, an infrared-absorbing ink or fusing agent applied to the powder provides selective absorption, which is why those parts are typically gray or black.

#### Coalescence and Densification

Once melted, particles coalesce by viscous flow driven by surface tension. The classical Frenkel model for the neck growth between two identical spheres is:

$$\left(\frac{x}{r}\right)^2 = \frac{3\gamma t}{2\eta r}$$

where $x$ is the neck radius, $r$ is the particle radius, $\gamma$ is the surface tension, $\eta$ is the melt viscosity, and $t$ is the time above the melting point. Low melt viscosity (high melt flow rate) favors dense, fully coalesced parts, while high melt viscosity (as in PEEK and aged PA12) slows coalescence and leaves porosity. This is a simplified model, and real polymer melts are viscoelastic and non-isothermal.

#### Volumetric Energy Density

A common first-order parameter for laser sintering is the volumetric energy density:

$$E_v = \frac{P}{v \cdot h \cdot t}$$

where $P$ is laser power (W), $v$ is scan speed (mm/s), $h$ is hatch spacing (mm), and $t$ is layer thickness (mm), giving $E_v$ in J/mm³. Too low an $E_v$ leaves unmolten particles and porous parts. Too high an $E_v$ degrades the polymer and produces "orange peel" surface texture, dimensional growth, and excess powder adhesion.

---

### Illustration: Sintering Window

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="swTitle">
<title id="swTitle">Sintering Window Schematic (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Sintering Window Schematic (svg_diagram)</text>
<line x1="60" y1="290" x2="600" y2="290" stroke="#333" stroke-width="2" />
<line x1="60" y1="290" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="330" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111">Temperature (increasing to the right)</text>
<text x="20" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111" transform="rotate(-90 20 170)">Heat flow</text>
<path d="M 80 230 Q 200 225 300 215 Q 380 205 410 120 Q 430 70 450 110 Q 470 215 520 235" fill="none" stroke="#c0392b" stroke-width="3" />
<path d="M 520 270 Q 440 270 400 262 Q 360 215 330 190 Q 300 170 270 255 Q 200 268 80 268" fill="none" stroke="#2471a3" stroke-width="3" />
<rect x="330" y="55" width="75" height="225" fill="#27ae60" fill-opacity="0.18" stroke="#27ae60" stroke-dasharray="5,4" />
<line x1="330" y1="55" x2="330" y2="285" stroke="#2471a3" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="405" y1="55" x2="405" y2="285" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="330" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2471a3">T_c,onset</text>
<text x="405" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">T_m,onset</text>
<text x="367" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e8449">Bed</text>
<text x="367" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1e8449">window</text>
<text x="500" y="200" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Heating (melting)</text>
<text x="130" y="255" font-family="Arial, sans-serif" font-size="12" fill="#2471a3">Cooling (crystallization)</text>
</svg>

---

### PA12 (Polyamide 12)

#### Description

PA12 (nylon 12) is the benchmark material for polymer PBF and accounts for the majority of industrial laser sintering volume. It is produced from laurolactam, which is polymerized and then converted to powder, typically by dissolution and controlled precipitation (the Evonik process) or, in some products, by cryogenic grinding. Precipitated PA12 powder has a nearly spherical or potato-like morphology with excellent flow and a wide sintering window.

#### Typical Properties

Values are indicative for unfilled PA12 (such as EOS PA 2200, HP 3D HR PA 12, Evonik Vestosint grades, and similar) and vary by supplier, process, and orientation.

| Property | Typical value |
| --- | --- |
| Melting point (DSC peak) | ~176–185 °C |
| Crystallization temperature (peak) | ~140–150 °C |
| Part density | ~0.95–1.02 g/cm³ |
| Tensile strength (XY) | ~45–50 MPa |
| Tensile modulus (XY) | ~1,500–1,800 MPa |
| Elongation at break (XY) | ~10–25 % (Z lower) |
| Heat deflection temperature (0.45 MPa) | ~165–175 °C |
| Water absorption | Low among polyamides |

#### Advantages

- Wide processing window and robust, well-understood parameters
- Good balance of strength, stiffness, and chemical resistance (oils, fuels, many solvents)
- Mature supply chain, qualified grades, and large process knowledge base
- Good surface finish and fine detail with a ~60 µm $D_{50}$ powder

#### Limitations

- Powder aging (see below) forces a refresh rate when the powder is reused
- Anisotropy: elongation in the Z direction is lower than in XY
- Not elastomeric and not suited to sustained temperatures above ~100–120 °C under load

#### Powder Aging and Refresh Strategy

During a build, unfused powder sits for hours at a temperature close to its melting point. The terminal groups of the polyamide chains continue to react (post-condensation), which raises molecular weight and melt viscosity and can yellow the powder. The effects appear as:

- Reduced coalescence and a rougher "orange peel" surface
- Lower elongation at break and poorer layer bonding
- Reduced melt flow rate (MFR) and increased solution viscosity

Powder is therefore blended with fresh powder. Two common strategies:

1. **Constant refresh**: a fixed percentage of fresh powder (often in the range of 30–50 % for traditional laser sintering) is added every build.
2. **Batch or "high reusability"** approaches: some systems and materials (for example, the MJF "high reusability" grades) are specified for much lower refresh rates, such as 20 % fresh. Actual values depend on the supplier and the powder grade [Inference: vendor-specified ratios are the most reliable reference and should be confirmed in the current datasheet].

**Example**

A simple mass-balance sketch for an average powder age across a repeated-use cycle, assuming a constant refresh fraction $f$ and that all used powder is returned to the pool. The steady-state fraction of powder that is "new" in the pool each cycle is $f$. The expected number of cycles a given powder particle has experienced follows approximately a geometric distribution:

$$\bar{n} \approx \frac{1}{f}$$

For $f = 0.5$ the mean powder exposure is about 2 builds, and for $f = 0.2$ about 5 builds. This is a simplification: it ignores differences in thermal exposure between powder near the part and powder far from it, and it ignores overflow powder, which is usually recycled differently.

#### Fillers and Variants

| Variant | Additive | Effect |
| --- | --- | --- |
| PA12 GF | Glass beads or glass fibers | Higher stiffness and heat deflection, lower elongation, higher abrasive wear on recoater |
| PA12 CF | Carbon fiber | High stiffness-to-weight, anisotropic, conductive |
| PA12 AF (aluminum-filled) | Aluminum powder | Metallic appearance, higher stiffness and thermal conductivity |
| PA12 FR | Flame retardant | Meets flammability requirements for aerospace and rail interiors |
| PA12 MD (mineral/other) | Fillers | Improved dimensional stability |

---

### PA11 (Polyamide 11)

#### Description

PA11 is derived from castor oil (11-aminoundecanoic acid) and is therefore commonly marketed as a bio-based polymer. It is chemically similar to PA12 but has one fewer methylene unit between amide groups, which changes crystal structure and properties. PA11 powders for PBF are produced by precipitation or cryogenic processes depending on the supplier (for example, Arkema's Rilsan Invent / Rilsamid products and several EOS and HP grades).

#### Typical Properties

| Property | Typical value |
| --- | --- |
| Melting point | ~185–202 °C (grade dependent) |
| Part density | ~1.00–1.04 g/cm³ |
| Tensile strength (XY) | ~45–55 MPa |
| Tensile modulus (XY) | ~1,400–1,700 MPa |
| Elongation at break | Often higher than PA12, commonly 30–50 % or more in XY |
| Impact resistance | Generally higher than PA12, especially at low temperature |

#### Comparison with PA12

| Aspect | PA12 | PA11 |
| --- | --- | --- |
| Feedstock | Petrochemical (laurolactam) | Bio-based (castor oil) |
| Ductility | Good | Typically higher |
| Z-direction elongation | Lower | Often closer to XY values |
| Moisture uptake | Lower | Slightly higher |
| Cost and availability | Broad, mature | Narrower supplier base |
| Typical applications | General-purpose parts, housings | Snap-fits, living hinges, impact parts, sports gear, prosthetic and orthotic components |

[Inference: PA11's elevated Z-direction ductility is frequently attributed to better layer coalescence and a more favorable crystalline microstructure. The precise mechanism depends on the grade and process.]

#### Practical Notes

- Process temperatures are slightly higher than for PA12, so machine bed temperature capability must be checked.
- Aging behaves like PA12 (post-condensation), and PA11 is sometimes reported to tolerate recycling well [Unverified: reuse tolerance depends on the specific grade and supplier data].
- Bio-based claims relate to carbon origin and are not a statement about biodegradability. PA11 is not biodegradable under typical conditions.

---

### TPU (Thermoplastic Polyurethane)

#### Description

TPU is a block copolymer made of alternating hard segments (diisocyanate plus chain extender, which crystallize and act as physical crosslinks) and soft segments (polyester or polyether polyols, which provide elasticity). In PBF, TPU enables rubber-like parts such as gaskets, seals, shoe midsoles, grips, and dampers. Common PBF grades include Lubrizol Estane 3D TPU, BASF Ultrasint TPU grades (for example, TPU01), EOS TPU 1301, and HP 3D High Reusability TPU grades.

#### Typical Properties

| Property | Typical value |
| --- | --- |
| Hardness | ~Shore 80A–90A (grade dependent) |
| Melting/softening range | Broad, often ~120–180 °C [Inference: TPU shows a wide, multi-peak melting range due to the hard-segment crystal distribution] |
| Tensile strength | ~5–15 MPa |
| Elongation at break | ~200–500 % or higher |
| Part density | ~1.1–1.2 g/cm³ |
| Tear resistance | Good |

#### Processing Challenges

- **Narrow or ill-defined sintering window**: Because the hard-segment melting is gradual, the temperature control demands are tight. Too high a bed temperature causes caking and powder that is hard to recycle.
- **Powder cohesion and flow**: Elastomeric powders are sticky and flow poorly. Recoating can require adjusted recoater speed, flow aids, or heated feed systems.
- **Humidity sensitivity**: TPU is hygroscopic, and moisture leads to hydrolytic degradation (especially polyester TPUs), bubbling, and foaming during sintering. Powder should be dried and stored in sealed containers with desiccant.
- **Warping and shrinkage**: Thin, flat geometries tend to curl. Part orientation and lattice or structural design choices matter.
- **Depowdering**: Soft flexible parts are easily damaged by aggressive blasting. Compressed air, soft media, or gentle tumbling is typically used.

#### Design Considerations

- Wall thickness commonly ≥ ~1 mm to maintain integrity
- Lattice structures (gyroid, diamond, and similar) are widely used to tune effective stiffness and cushioning
- Compression and fatigue behavior should be validated per application, because datasheet static values do not describe cyclic performance

**Example**

A shoe midsole uses a TPU gyroid lattice. The effective stiffness can be tuned by varying the lattice unit cell size and strut thickness. Because the lattice relative density $\bar{\rho}$ controls stiffness, a first-order estimate for a bending-dominated lattice is:

$$\frac{E^*}{E_s} \approx C \bar{\rho}^{2}$$

where $E^*$ is the effective lattice modulus, $E_s$ is the solid material modulus, and $C$ is a geometry-dependent constant near 1. This is an approximate scaling law for bending-dominated cellular solids, and actual TPU behavior is nonlinear and rate dependent.

---

### PP (Polypropylene)

#### Description

PP is a low-density, chemically resistant semi-crystalline polyolefin that is attractive for low-cost, watertight, and lightweight parts. It has been historically difficult in PBF due to large crystallization shrinkage, a narrow sintering window, and poor laser absorption in some wavelength ranges. Commercial offerings include HP 3D High Reusability PP, BASF Ultrasint PP grades, and Evonik and other suppliers' PP powders.

#### Typical Properties

| Property | Typical value |
| --- | --- |
| Melting point | ~140–165 °C (grade and copolymer dependent) |
| Part density | ~0.89–0.95 g/cm³ |
| Tensile strength | ~25–35 MPa |
| Tensile modulus | ~1,000–1,500 MPa |
| Elongation at break | ~10–30 % or higher (grade dependent) |
| Chemical resistance | Excellent against acids, bases, and many solvents |
| Water absorption | Very low |

#### Processing Challenges

- **High crystallization shrinkage**: PP crystallizes strongly and rapidly, which produces higher volumetric shrinkage (commonly in the range of a few percent) and a greater risk of warping than polyamides.
- **Narrow sintering window**: The temperature gap between melting and crystallization is small, so thermal uniformity is critical.
- **Powder production**: PP does not precipitate into spherical powder as easily as polyamides, so powder shape and flow often require special manufacturing and additives.
- **Adhesion and finishing**: Low surface energy makes PP difficult to bond or paint without surface treatment (plasma, corona, or primers).

#### Strengths

- Low density (parts float in water), good fatigue resistance, and good living-hinge behavior
- Watertight, chemically resistant parts for fluid handling, tubing, containers, and automotive components
- Potentially lower material cost than PA12 [Speculation: cost depends on market conditions and supplier]

---

### PEEK (Polyether Ether Ketone)

#### Description

PEEK is a high-performance semi-crystalline thermoplastic in the polyaryletherketone (PAEK) family, with outstanding mechanical strength, chemical resistance, and thermal stability. It is used in aerospace, medical implants (spinal, cranial, and orthopedic devices, subject to regulatory qualification), oil and gas, and semiconductor applications. PEEK powder requires specialized high-temperature PBF systems, such as the EOS EOSINT P 800 and comparable platforms from other manufacturers.

#### Typical Properties

| Property | Typical value |
| --- | --- |
| Glass transition temperature $T_g$ | ~143 °C |
| Melting point $T_m$ | ~340–343 °C |
| Part density | ~1.28–1.32 g/cm³ |
| Tensile strength | ~85–100 MPa (PBF parts commonly toward the lower end) |
| Tensile modulus | ~3,500–4,200 MPa |
| Elongation at break | ~2–10 % for PBF parts [Inference: lower than injection-molded PEEK due to residual porosity and microstructure] |
| Continuous use temperature | ~250 °C (neat resin) |
| Chemical and radiation resistance | Excellent |

#### Processing Requirements

- **Very high bed and chamber temperatures**: Typically in the range of ~300 °C or higher at the powder bed surface, with additional heating of the chamber and recoater components. Standard polyamide machines cannot reach these temperatures.
- **High laser power and tight thermal control**: PEEK has high melt viscosity, so full coalescence needs careful energy input.
- **Oxidation control**: Extended exposure to high temperature can degrade or crosslink PEEK, and inert gas atmosphere requirements vary by machine and powder [Unverified: specific atmosphere requirements depend on the manufacturer].
- **Limited powder reuse**: Thermal aging of unfused powder is more severe than with polyamides, and reuse strategies are conservative.
- **Crystallinity control**: Cooling rate controls crystallinity (typically ~25–35 % for processed parts), which governs stiffness, strength, and dimensional stability. Post-build annealing can raise crystallinity and relieve residual stress.

#### Medical and Regulatory Context

PEEK is used for implants, but a medical-grade powder, a validated process, and regulatory approval of the finished device are all required. Material grade alone does not make a part implantable, and quality management, traceability, and biocompatibility testing apply.

---

### Comparative Summary

| Property | PA12 | PA11 | TPU | PP | PEEK |
| --- | --- | --- | --- | --- | --- |
| Typical $T_m$ | ~176–185 °C | ~185–202 °C | Broad, ~120–180 °C | ~140–165 °C | ~340 °C |
| Density (part) | ~1.0 g/cm³ | ~1.0 g/cm³ | ~1.1–1.2 g/cm³ | ~0.9 g/cm³ | ~1.3 g/cm³ |
| Tensile strength | ~45–50 MPa | ~45–55 MPa | ~5–15 MPa | ~25–35 MPa | ~85–100 MPa |
| Stiffness | Medium | Medium | Low (elastomeric) | Medium | High |
| Elongation | Moderate | High | Very high | Moderate–high | Low |
| Process difficulty | Low | Low–moderate | High | High | Very high |
| Machine requirement | Standard PBF | Standard PBF (check temperature) | Standard PBF with tuning | Standard PBF with tuning | High-temperature PBF |
| Reusability | Good with refresh | Good with refresh | Limited, grade dependent | Grade dependent | Conservative |
| Main application | General functional parts | Ductile, impact parts | Flexible parts, seals | Lightweight, chemical-resistant parts | High-temperature structural parts |

---

### Material Selection Workflow

```mermaid
flowchart TD
    A[Define part requirements] --> B{Flexible or elastomeric?}
    B -- Yes --> C[TPU]
    B -- No --> D{Service temperature above 150 C or high strength needed?}
    D -- Yes --> E[PEEK on high-temperature PBF system]
    D -- No --> F{Lightweight, chemical-resistant, low cost?}
    F -- Yes --> G[PP]
    F -- No --> H{High ductility or impact resistance?}
    H -- Yes --> I[PA11]
    H -- No --> J[PA12]
    C --> K[Validate on machine and powder lot]
    E --> K
    G --> K
    I --> K
    J --> K
```

---

### Powder Handling, Storage, and Quality Control

#### Storage and Handling

- Store powder in sealed containers in a temperature- and humidity-controlled environment. Polyamides and TPU are hygroscopic, so moisture uptake causes poor surface finish, porosity, and degraded mechanical properties.
- Dry powder per supplier recommendations when it has been exposed to humid conditions.
- Use grounded equipment and conductive containers, because fine polymer powders can accumulate static charge.
- Label powder lots, track build history, and track refresh ratios for traceability.

#### Safety

- Fine organic powders are **combustible dusts** and can form explosible dust clouds. Follow the machine manufacturer's guidance and applicable regulations (for example, NFPA 652 and NFPA 660 in the United States or ATEX in the European Union).
- Use respiratory protection, gloves, and appropriate ventilation or dust extraction during powder handling and depowdering.
- Avoid ignition sources, and use explosion-rated vacuums where required.
- PEEK processing involves very high surface temperatures, so additional thermal safety measures apply.

#### Powder Characterization Methods

| Test | Standard or method | Purpose |
| --- | --- | --- |
| Particle size distribution | Laser diffraction (ISO 13320) | $D_{10}$, $D_{50}$, $D_{90}$ and fines content |
| Melting and crystallization | DSC (ISO 11357) | $T_m$, $T_c$, sintering window, crystallinity |
| Melt flow rate | ISO 1133 | Indirect indicator of viscosity and aging |
| Solution viscosity | ISO 307 (polyamides) | Molecular weight and aging tracking |
| Flowability | Hausner ratio, Hall flow, rotating drum, shear cell | Recoating behavior |
| Bulk and tapped density | ISO 60 / ISO 3953 style methods | Packing and flow |
| Moisture content | Karl Fischer titration, loss on drying | Degradation and porosity risk |
| Mechanical testing | ISO 527 / ASTM D638 | Part tensile properties |
| Material specification for PBF plastics | ASTM F3091 | Powder bed fusion of plastic materials |

**Example**

A short Python script for computing the volumetric energy density, the sintering window, and the Hausner ratio from measured data:

```python
def energy_density(power_w, scan_speed_mm_s, hatch_mm, layer_mm):
    """Volumetric energy density in J/mm^3."""
    return power_w / (scan_speed_mm_s * hatch_mm * layer_mm)

def sintering_window(t_melt_onset_c, t_cryst_onset_c):
    """Sintering window in degrees C from DSC onset temperatures."""
    return t_melt_onset_c - t_cryst_onset_c

def hausner_ratio(tapped_density, bulk_density):
    """Dimensionless flowability indicator."""
    return tapped_density / bulk_density

# Illustrative inputs (not a validated parameter set)
ev = energy_density(power_w=30, scan_speed_mm_s=5000, hatch_mm=0.3, layer_mm=0.1)
sw = sintering_window(t_melt_onset_c=175, t_cryst_onset_c=150)
hr = hausner_ratio(tapped_density=0.58, bulk_density=0.47)

print(f"Energy density: {ev:.3f} J/mm^3")
print(f"Sintering window: {sw} C")
print(f"Hausner ratio: {hr:.2f}")
```

**Output**

```text
Energy density: 0.200 J/mm^3
Sintering window: 25 C
Hausner ratio: 1.23
```

The numbers are illustrative only. Real parameters must be developed and validated for the specific machine, powder lot, and geometry.

---

### Common Defects and Troubleshooting

| Defect | Likely causes | Typical corrective actions |
| --- | --- | --- |
| Orange peel surface | Aged powder, excessive energy, overly high bed temperature | Increase fresh powder fraction, reduce energy density, adjust temperature |
| Warping and curling | Bed temperature too low, large flat sections, high shrinkage (especially PP and TPU) | Raise bed temperature within the window, reorient parts, add stabilizing geometry |
| Porosity | Insufficient energy, wet powder, high melt viscosity (aged powder, PEEK) | Increase energy, dry powder, refresh powder |
| Caking and powder adhesion | Bed temperature too high, long build duration | Lower bed temperature, shorten thermal exposure |
| Poor recoating or streaks | Poor flow, humid powder, static, worn recoater | Dry powder, adjust recoater speed, check blade condition |
| Dimensional inaccuracy | Shrinkage, thermal growth, packing density variation | Apply scaling factors per axis, validate with test builds |
| Yellowing or discoloration | Thermo-oxidative aging | Refresh powder, reduce build duration, check atmosphere |
| Weak Z-direction strength | Poor layer bonding, aged powder | Increase energy at layer interfaces, refresh powder, use more ductile material (such as PA11) |

---

### Post-Processing

- **Depowdering**: Brushing, compressed air, and bead blasting. TPU and thin parts need gentle methods.
- **Surface finishing**: Bead blasting, tumbling, vapor smoothing (chemical, supplier-specific), and dyeing (particularly effective for polyamides).
- **Coatings and sealing**: Painting, lacquering, and infiltration for water tightness. PP needs surface activation before coating.
- **Annealing**: Used on PEEK to raise crystallinity and relieve stress. Parameters are supplier and geometry specific.
- **Machining and joining**: Drilling, tapping, and ultrasonic or adhesive joining where the material is compatible.

---

### Applications Mapped to Materials

| Application | Preferred material | Rationale |
| --- | --- | --- |
| Functional prototypes, housings, brackets | PA12 | Balance of cost, strength, and detail |
| Snap-fits, hinges, orthotics, impact components | PA11 | Higher ductility and impact resistance |
| Gaskets, seals, footwear, grips, damping | TPU | Elasticity and tear resistance |
| Fluid-handling parts, lightweight containers, ducting | PP | Chemical resistance, low density, watertightness |
| Aerospace brackets, high-temperature structural parts, qualified medical devices | PEEK | High strength, temperature, and chemical resistance |

---

### Sustainability and Economics

- Powder reuse is the main lever for cost and waste. Part cost is driven by powder price, refresh rate, machine time, and post-processing.
- PA11's bio-based origin lowers fossil carbon content, but life-cycle impact still depends on processing energy and reuse rates.
- High-reusability powders from some suppliers are designed to reduce waste, but results depend on build conditions.
- PEEK is a high-cost material with conservative reuse, so it is typically justified by performance, part consolidation, or low-volume critical applications rather than commodity production.

**Conclusion**

PA12 remains the default polymer PBF material because of its wide sintering window and robust powder behavior, while PA11 provides higher ductility, TPU adds elastomeric capability, PP offers lightweight chemical-resistant parts, and PEEK extends polymer PBF into high-temperature structural use. Selecting among them requires matching part requirements to three things: the material's thermal behavior (sintering window), the powder's physical quality (particle size, flow, aging state), and the machine's capability (temperature, laser or agent system). Quantitative values vary by supplier, process, and test method, so datasheets and test builds on the target system are the authoritative reference.

**Related Topics**

- Differential Scanning Calorimetry for sintering window determination
- Powder aging mechanisms and refresh rate optimization
- Multi Jet Fusion versus Selective Laser Sintering material behavior
- Filled and composite powders (glass, carbon fiber, aluminum, flame-retardant systems)
- Powder production methods (precipitation, cryogenic grinding, melt emulsification)
- High-temperature PBF systems and PAEK family materials (PEKK, PEEK variants)
- Mechanical anisotropy and build orientation effects
- Post-processing methods for polymer PBF parts (dyeing, vapor smoothing, coatings)
- Powder handling safety and combustible dust management
- Lattice design for elastomeric TPU parts