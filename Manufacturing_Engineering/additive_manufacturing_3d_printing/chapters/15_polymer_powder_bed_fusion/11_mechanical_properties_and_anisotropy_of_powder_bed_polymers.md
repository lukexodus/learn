## Mechanical Properties and Anisotropy of Powder Bed Polymers


### Scope and Definitions

**Polymer Powder Bed Fusion (PBF)** builds parts by spreading thin layers of polymer powder (typically 0.08–0.15 mm) and selectively fusing each layer, using a CO₂ laser (laser sintering, LS/SLS) or a lamp or infrared source combined with radiation-absorbing fluids (High Speed Sintering, HSS; Multi Jet Fusion, MJF; Selective Absorption Fusion, SAF). The bed is held just below the polymer's melting onset, so only a small additional energy input is needed to coalesce particles.

**Anisotropy** is the dependence of a property on the direction of measurement relative to the build coordinate system. Isotropic bulk-molded polymers are the reference. Powder bed parts show orientation-dependent behavior because they are assembled layer by layer, with directional thermal gradients, flattened porosity, and sometimes aligned fillers.

This reference covers:

- the microstructural origins of properties,
- representative property data,
- the physics and mathematics of anisotropy,
- test methods,
- process and material effects,
- design and mitigation strategies.

**Key Points**

- In well-processed neat polyamide (PA12, PA11), stiffness is nearly isotropic, strength is mildly anisotropic, and elongation at break is the most orientation-sensitive property.
- The weakest direction is usually Z (loading across layer interfaces).
- Anisotropy depends on the process (laser vs. lamp-based fusing), material, powder age, energy input, and build position. Datasheet values are representative only and behavior varies between machines and lots.

---

### Process-to-Property Fundamentals

#### Particle Coalescence and Neck Growth

Mechanical integrity depends on how completely powder particles melt and coalesce. For a Newtonian viscous melt, early-stage coalescence of two spheres follows the Frenkel relation:

$$\left(\frac{x}{a}\right)^2=\frac{3}{2}\,\frac{\gamma t}{\eta a}$$

where $x$ is the neck radius, $a$ the particle radius, $\gamma$ the surface tension, $\eta$ the melt viscosity, and $t$ the time above the melting point. Real polymer melts are viscoelastic, and viscoelastic extensions of this model (for example Bellehumeur-type models) predict slower coalescence. Low melt viscosity and long time above melting favor dense parts, but excess heat degrades the polymer and causes dimensional growth.

#### Energy Density

A common process descriptor for laser systems is the volumetric energy density:

$$E_v=\frac{P}{v\,h\,t}$$

with laser power $P$ (W), scan speed $v$ (mm/s), hatch spacing $h$ (mm), and layer thickness $t$ (mm). The areal form (Andrew number) is $E_a=\frac{P}{v\,h}$.

**Example:** $P=30$ W, $v=3000$ mm/s, $h=0.25$ mm, $t=0.1$ mm gives $E_v=\frac{30}{3000\times0.25\times0.1}=0.4$ J/mm³.

Typical trends (values vary by machine and material):

- Too low: unmolten particle cores, interconnected porosity, low strength, low elongation, high Z-direction weakness.
- Optimal window: high relative density, strength plateau.
- Too high: thermal degradation (yellowing, chain scission or crosslinking), excess dimensional growth, loss of detail, sometimes reduced elongation.

Lamp-based processes do not use $E_v$ directly. Equivalent control comes from lamp power, fusing/detailing agent deposition, and bed temperature profiles.

#### Thermal History and Crystallinity

Semi-crystalline powders (PA12, PA11, PP, PEEK) exhibit a **sintering window**, the gap between the onset of melting on heating and the onset of crystallization on cooling. Virgin precipitated PA12 powder shows a higher-melting crystal form that disappears on first melting, so it behaves differently from re-solidified material in DSC. Key microstructural consequences:

- Parts typically reach about 30–50% crystallinity for PA12 (depends on cooling history).
- Crystallinity and crystal form vary through the build because each layer is reheated by overlying layers and cools slowly inside the powder cake.
- Higher crystallinity raises modulus and yield strength and generally lowers elongation at break.
- Interior regions cool more slowly than surface regions, creating gradients.

#### Interlayer Healing

Strength of the bond between layers depends on chain interdiffusion across the melt interface. Within the reptation theory of polymer welding, strength recovery scales approximately as:

$$\frac{\sigma(t)}{\sigma_\infty}\propto\left(\frac{t}{\tau_{rep}}\right)^{1/4}\quad (t<\tau_{rep})$$

where $\tau_{rep}$ is the reptation (chain disentanglement) time. Complete healing needs enough time above the melting point. In PBF the laser or lamp melt depth normally exceeds one layer thickness, so the previous layer is partially remelted, which gives high but not perfect interlayer bonding.

#### Powder Aging and Refresh

Repeated thermal exposure of unfused powder (especially PA12) causes solid-state post-condensation, which raises molecular weight and melt viscosity. Consequences:

- Poorer coalescence, rough "orange peel" surfaces, and higher porosity.
- Reduced elongation at break, with the largest effect in Z.
- Shifted dimensional behavior.

Refresh strategies (blending virgin powder with used powder at machine-specific ratios, commonly in the range of roughly 20–50% virgin content depending on vendor and material) are used to stabilize properties. Exact ratios are vendor-specific.

---

### Reference Coordinate System and Specimen Orientation

ISO/ASTM 52921 defines a build-based coordinate system: X and Y lie in the build plane, and Z is the build (layering) direction. For specimens, orientation codes describe the long axis (first letter) and the second axis (second letter, often the direction of the width or thickness). Common designations:

- **XY / XZ**: long axis along X, part lying flat or on its edge. Loading is parallel to layers.
- **ZX / ZY**: long axis along Z, part standing upright. Loading is perpendicular to layers (across interfaces).

Because the recoater travels in a fixed direction (commonly the X axis) and scan vectors have a preferred orientation, X and Y properties are not strictly identical, especially for fiber-filled materials.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Build Orientation and Loading Direction (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Build Orientation and Loading Direction (svg_diagram)</text>
<rect x="60" y="50" width="220" height="250" fill="none" stroke="#868e96" stroke-width="1.5" />
<g stroke="#adb5bd" stroke-width="1">
<line x1="60" y1="70" x2="280" y2="70" /><line x1="60" y1="90" x2="280" y2="90" />
<line x1="60" y1="110" x2="280" y2="110" /><line x1="60" y1="130" x2="280" y2="130" />
<line x1="60" y1="150" x2="280" y2="150" /><line x1="60" y1="170" x2="280" y2="170" />
<line x1="60" y1="190" x2="280" y2="190" /><line x1="60" y1="210" x2="280" y2="210" />
<line x1="60" y1="230" x2="280" y2="230" /><line x1="60" y1="250" x2="280" y2="250" />
<line x1="60" y1="270" x2="280" y2="270" /><line x1="60" y1="290" x2="280" y2="290" />
</g>
<rect x="95" y="171" width="150" height="18" fill="#4c6ef5" fill-opacity="0.65" stroke="#364fc7" />
<line x1="95" y1="180" x2="66" y2="180" stroke="#d9480f" stroke-width="2.5" marker-end="url(#loadArrow)" />
<line x1="245" y1="180" x2="274" y2="180" stroke="#d9480f" stroke-width="2.5" marker-end="url(#loadArrow)" />
<rect x="360" y="50" width="220" height="250" fill="none" stroke="#868e96" stroke-width="1.5" />
<g stroke="#adb5bd" stroke-width="1">
<line x1="360" y1="70" x2="580" y2="70" /><line x1="360" y1="90" x2="580" y2="90" />
<line x1="360" y1="110" x2="580" y2="110" /><line x1="360" y1="130" x2="580" y2="130" />
<line x1="360" y1="150" x2="580" y2="150" /><line x1="360" y1="170" x2="580" y2="170" />
<line x1="360" y1="190" x2="580" y2="190" /><line x1="360" y1="210" x2="580" y2="210" />
<line x1="360" y1="230" x2="580" y2="230" /><line x1="360" y1="250" x2="580" y2="250" />
<line x1="360" y1="270" x2="580" y2="270" /><line x1="360" y1="290" x2="580" y2="290" />
</g>
<rect x="461" y="85" width="18" height="150" fill="#4c6ef5" fill-opacity="0.65" stroke="#364fc7" />
<line x1="470" y1="85" x2="470" y2="56" stroke="#d9480f" stroke-width="2.5" marker-end="url(#loadArrow)" />
<line x1="470" y1="235" x2="470" y2="264" stroke="#d9480f" stroke-width="2.5" marker-end="url(#loadArrow)" />
<line x1="320" y1="290" x2="320" y2="215" stroke="#868e96" stroke-width="2" marker-end="url(#axisArrow)" />
<text x="320" y="205" text-anchor="middle" font-size="13" fill="currentColor">Z</text>

<text x="170" y="326" text-anchor="middle" font-size="12" fill="currentColor">Flat (XY): load parallel to layers</text>

<text x="470" y="326" text-anchor="middle" font-size="12" fill="currentColor">Upright (Z): load across layers</text>

<text x="170" y="344" text-anchor="middle" font-size="12" fill="currentColor">Typically higher elongation</text>

<text x="470" y="344" text-anchor="middle" font-size="12" fill="currentColor">Typically lower elongation</text>

<text x="320" y="368" text-anchor="middle" font-size="11" fill="currentColor">Horizontal lines = powder layers; Z = build direction</text>

</svg>

---

### Representative Mechanical Properties

The tables below give approximate, representative values drawn from typical manufacturer-style datasheets and published studies. Actual values depend on machine, parameters, powder age, conditioning, specimen geometry, and test speed. Always verify against current datasheets and your own qualification data.

#### Typical As-Built Properties (XY Orientation)

| Material | Tensile modulus (MPa) | Tensile strength (MPa) | Elongation at break (%) |
| --- | --- | --- | --- |
| PA12, laser sintering | 1600–1800 | 45–50 | 15–25 |
| PA12, MJF | 1700–1850 | 46–50 | 15–25 |
| PA11 | 1500–1700 | 48–52 | 35–50 |
| PA12 + glass beads | 2500–3500 | 30–50 | 4–10 |
| PA12 + carbon fiber | ≈4000–7000 (highly formulation dependent) | ≈50–80 | 1–4 |
| Polypropylene (PP) | 1200–1600 | 25–32 | 15–25 (varies widely) |
| TPU (Shore A ≈80–90 class) | tens of MPa | 8–12 | 200–450 |
| PEEK | 3500–4500 | 85–100 | 2–5 |

#### Other Typical Properties for PA12

| Property | Approximate range |
| --- | --- |
| Flexural modulus | 1500–1700 MPa |
| Notched Charpy impact | 3–5 kJ/m² |
| Unnotched Charpy impact | 25–55 kJ/m² |
| Shore D hardness | 75–80 |
| Part density | 0.93–1.01 g/cm³ (depends on method and vendor) |
| Heat deflection temperature, 0.45 MPa | ≈160–175 °C |
| Heat deflection temperature, 1.8 MPa | ≈85–95 °C |

#### Orientation Dependence (Illustrative Vendor-Style Data)

| System | Property | XY | Z | Z/XY |
| --- | --- | --- | --- | --- |
| Laser-sintered PA12 | Tensile modulus (MPa) | ≈1650 | ≈1650 | ≈1.0 |
| Laser-sintered PA12 | Tensile strength (MPa) | ≈48 | ≈42 | ≈0.88 |
| Laser-sintered PA12 | Elongation at break (%) | ≈18 | ≈4 | ≈0.22 |
| MJF PA12 | Tensile strength (MPa) | ≈48 | ≈48 | ≈1.0 |
| MJF PA12 | Elongation at break (%) | ≈20 | ≈15 | ≈0.75 |

MJF datasheets generally report smaller Z/XY knockdowns than laser sintering for PA12. Real-world results depend on machine calibration, powder refresh, and build packing, so treat these as indicative.

**Key Points**

- Modulus: least sensitive to orientation (often within about 5–10%).
- Ultimate strength: moderately sensitive (roughly 0–20% lower in Z).
- Elongation at break and toughness: most sensitive, with Z values often a fraction of XY values.
- Scatter is larger for Z specimens, especially in elongation.

---

### Origins of Anisotropy

```mermaid
flowchart TD
    A["Energy input per layer"] --> B["Melt depth vs layer thickness"]
    A --> C["Thermal history and cooling rate"]
    B --> D["Interlayer coalescence quality"]
    C --> E["Crystallinity gradient"]
    F["Powder state: aging, shape, filler"] --> G["Degree of particle melt and porosity"]
    D --> H["Oblate pores and weak interfaces normal to Z"]
    G --> H
    E --> I["Layered microstructure"]
    H --> J["Lower Z elongation and strength"]
    I --> J
    K["Recoater shear and filler alignment"] --> L["In-plane X vs Y differences"]
    J --> M["Orientation-dependent properties"]
    L --> M
```

Principal contributors:

1. **Interlayer interfaces.** Each layer is fused while the layer below is cooler or partially solidified. Incomplete remelting or insufficient interdiffusion leaves weaker planes normal to Z.
2. **Pore morphology.** Voids tend to be flattened and elongated in the XY plane (between hatch lines and layers). A load along Z opens these voids like cracks, causing early failure. Loads in XY see them as small, less critical defects.
3. **Unmolten particle cores.** Partially melted particles at layer boundaries act as stress concentrators and nucleate cracks.
4. **Thermal gradients and layered microstructure.** Different cooling and reheating history per layer produces periodic variations in crystallinity and spherulite size.
5. **Scan strategy.** Hatch direction, contour scans, and alternating rotation between layers affect in-plane X/Y differences and fusion between adjacent vectors.
6. **Filler alignment.** The recoater blade aligns short fibers and platelets in the recoating direction; spherical fillers (glass beads) do not.
7. **Surface roughness and stair-stepping.** Surface notches depend on orientation and especially affect fatigue and elongation.
8. **Crystalline texture.** Strong chain orientation is unlikely because melt flow during coalescence is small, so texture is probably a minor contributor for neat polymers [Inference].
9. **Anisotropic shrinkage.** Shrinkage on cooling differs between XY and Z, so machines apply axis-specific scaling factors. This also creates residual stresses.

---

### Quantifying Anisotropy

#### Simple Metrics

For a property $P$ measured in XY and Z:

$$R=\frac{P_Z}{P_{XY}},\qquad A=\frac{P_{XY}-P_Z}{P_{XY}}\times100\%$$

#### Transversely Isotropic Elasticity

Because X and Y behave similarly in many neat polymers, parts are often modeled as **transversely isotropic** with Z as the symmetry axis. Only five independent constants are needed: in-plane modulus $E_p$, out-of-plane modulus $E_z$, in-plane Poisson's ratio $\nu_p$, out-of-plane Poisson's ratio $\nu_{pz}$ (strain in Z caused by load in plane), and out-of-plane shear modulus $G_z$.

$$\begin{bmatrix}\varepsilon_{1}\\\varepsilon_{2}\\\varepsilon_{3}\\\gamma_{23}\\\gamma_{13}\\\gamma_{12}\end{bmatrix}=
\begin{bmatrix}
\frac{1}{E_p} & -\frac{\nu_p}{E_p} & -\frac{\nu_{pz}}{E_p} & 0 & 0 & 0\\
-\frac{\nu_p}{E_p} & \frac{1}{E_p} & -\frac{\nu_{pz}}{E_p} & 0 & 0 & 0\\
-\frac{\nu_{pz}}{E_p} & -\frac{\nu_{pz}}{E_p} & \frac{1}{E_z} & 0 & 0 & 0\\
0 & 0 & 0 & \frac{1}{G_z} & 0 & 0\\
0 & 0 & 0 & 0 & \frac{1}{G_z} & 0\\
0 & 0 & 0 & 0 & 0 & \frac{2(1+\nu_p)}{E_p}
\end{bmatrix}
\begin{bmatrix}\sigma_1\\\sigma_2\\\sigma_3\\\tau_{23}\\\tau_{13}\\\tau_{12}\end{bmatrix}$$

Directions 1 and 2 are in the XY plane and direction 3 is Z. If $E_p\approx E_z$ (as for many neat polyamides) the elastic response is essentially isotropic, even if failure behavior is not.

#### Off-Axis Strength (Tsai–Hill Approximation)

For loading at angle $\theta$ between the load axis and the XY plane, with in-plane strength $X$, Z-direction strength $Y$, and shear strength $S$:

$$\frac{1}{\sigma_\theta^2}=\frac{\cos^4\theta}{X^2}+\left(\frac{1}{S^2}-\frac{1}{X^2}\right)\cos^2\theta\sin^2\theta+\frac{\sin^4\theta}{Y^2}$$

This criterion was developed for fiber composites. Applying it to PBF polymers is an engineering approximation that should be validated with off-axis coupons.

#### Porosity Effects

Common empirical forms relate property to porosity $P$:

$$E=E_0(1-P)^n,\qquad \sigma=\sigma_0\,e^{-bP}$$

where $n$ and $b$ are fitted constants. **Example (assumed constants):** with $P=0.03$, $n=2$, $b=4$, the modulus falls to $0.94E_0$ (6% drop) and strength to $0.887\sigma_0$ (about 11% drop). Elongation at break typically falls much faster than either, which is why porosity drives ductility anisotropy.

#### Statistical Scatter

Brittle-like Z failures are often described with a two-parameter Weibull distribution:

$$P_f=1-\exp\left[-\left(\frac{\sigma}{\sigma_0}\right)^m\right]$$

where $m$ is the Weibull modulus (lower $m$ means more scatter) and $\sigma_0$ the characteristic strength.

**Example**

```python
import numpy as np

# Illustrative XY vs Z data (laser-sintered PA12 class)
props = {
    "UTS_MPa":        (48.0, 42.0),
    "Modulus_MPa":    (1650.0, 1650.0),
    "Elongation_pct": (18.0, 4.0),
}
for name, (xy, z) in props.items():
    print(f"{name}: Z/XY = {z/xy:.2f}, anisotropy = {(xy - z)/xy*100:.1f}%")

def tsai_hill_off_axis(theta_deg, X, Y, S):
    """Strength for a load axis at theta degrees from the XY plane."""
    th = np.radians(theta_deg)
    c, s = np.cos(th), np.sin(th)
    inv_sq = c**4/X**2 + (1/S**2 - 1/X**2)*c**2*s**2 + s**4/Y**2
    return 1.0/np.sqrt(inv_sq)

X, Y = 48.0, 42.0
S = X/np.sqrt(3)          # assumed shear strength (von Mises estimate)
for th in (0, 45, 90):
    print(f"theta={th:>2} deg -> {tsai_hill_off_axis(th, X, Y, S):.1f} MPa")
```

**Output**

```plaintext
UTS_MPa: Z/XY = 0.88, anisotropy = 12.5%
Modulus_MPa: Z/XY = 1.00, anisotropy = 0.0%
Elongation_pct: Z/XY = 0.22, anisotropy = 77.8%
theta= 0 deg -> 48.0 MPa
theta=45 deg -> 46.3 MPa
theta=90 deg -> 42.0 MPa
```

---

### Property-by-Property Behavior

#### Tensile Behavior

- XY specimens typically show yielding, cold drawing, and substantial plastic strain.
- Z specimens fail earlier, often after yield or with limited necking, producing the large elongation knockdown.
- Modulus is governed mostly by crystallinity and density and changes little with orientation.

#### Flexural Behavior

Flexural strength and modulus are moderately sensitive to orientation and depend on whether layers lie parallel or perpendicular to the beam axis. The outer fibers see the highest stress, so surface roughness and near-surface porosity matter. Flexural values often show less scatter than tensile elongation.

#### Compression

Compressive modulus and yield are less affected by interlayer defects because voids close under compression. Anisotropy is generally smaller than in tension [Inference].

#### Impact and Fracture Toughness

- Notched impact values are low (a few kJ/m²) because PA12 is notch-sensitive.
- Unnotched impact in XY can be high, while Z values drop substantially.
- Crack propagation along layer boundaries lowers fracture toughness for cracks that grow in the layer plane.

#### Fatigue

Fatigue life depends on stress ratio, surface finish, porosity, and orientation. Basquin's relation is commonly used for high-cycle S–N data:

$$\sigma_a=\sigma_f'\,(2N_f)^b$$

Reported fatigue strengths vary widely between studies and finishing methods. Surface-notch and pore effects usually reduce Z-oriented fatigue life, and smoothing processes can improve it [Inference].

#### Creep and Viscoelasticity

PA12 and other thermoplastics creep significantly under sustained load. A power-law (Findley) model is often used:

$$\varepsilon(t)=\varepsilon_0+m\,t^{n}$$

Creep depends on temperature relative to the glass transition, moisture content, and crystallinity, and is usually less orientation-sensitive than failure properties.

#### Hardness

Shore D hardness varies little with orientation but changes with surface condition and moisture.

---

### Effect of Material Class

**Neat polyamides (PA12, PA11).** PA11 is more ductile than PA12 (higher elongation) and generally shows a smaller absolute ductility penalty in Z. Both are sensitive to powder aging.

**Glass-bead-filled PA12.** Spherical particles stiffen the matrix almost isotropically, but they reduce ductility and add stress concentrations at the particle–matrix interface. Absolute elongation is low in all directions.

**Fiber-filled polyamides (glass or carbon fiber).** The recoater and melt flow orient short fibers preferentially along the recoating direction, creating X vs. Y vs. Z differences. A useful orientation-efficiency model (Krenchel) for composite modulus is:

$$E_c=\eta_o\,\eta_l\,V_f\,E_f+(1-V_f)\,E_m$$

where $\eta_o$ is the orientation efficiency factor (1 for fully aligned, 3/8 for random in-plane, 1/5 for random 3D), $\eta_l$ the length efficiency, $V_f$ the fiber volume fraction, and $E_f$, $E_m$ the fiber and matrix moduli. The Halpin–Tsai equations offer an alternative for aligned short fibers:

$$\frac{E}{E_m}=\frac{1+\zeta\eta V_f}{1-\eta V_f},\qquad \eta=\frac{E_f/E_m-1}{E_f/E_m+\zeta}$$

with $\zeta=2(l/d)$ for longitudinal modulus and $\zeta=2$ for transverse modulus, where $l/d$ is the fiber aspect ratio. Fiber breakage during powder reuse reduces aspect ratio and therefore reinforcement efficiency.

**Thermoplastic polyurethane (TPU).** Elastomeric TPU tolerates large strains; anisotropy shows up mostly in tear strength, elongation, and fatigue. The material is highly viscoelastic and rate-dependent.

**Polypropylene (PP).** High shrinkage and crystallinity changes make dimensional and mechanical anisotropy sensitive to bed temperature control.

**High-performance polymers (PEEK, PEKK).** Processed at much higher bed temperatures (approximately 300 °C or above). Crystallinity and thermal gradients strongly affect Z strength and ductility, and interlayer bonding is more demanding. Z-direction knockdowns can be larger than for PA12 [Inference]; consult material-specific qualification data.

---

### Effect of Process Variants

| Aspect | Laser sintering (CO₂) | Lamp-based (MJF, HSS, SAF) |
| --- | --- | --- |
| Energy delivery | Point-wise raster scan | Area-wise, agent-assisted |
| Thermal profile | Scan-vector-related gradients | More uniform fusing per layer |
| Typical Z elongation knockdown | Often substantial | Often smaller (vendor-reported) |
| Color / additive effects | Natural white to off-white | Absorbing agents darken parts (e.g., grey from carbon-based agents) |
| In-plane X/Y differences | From scan strategy and recoating | From carriage direction and agent printing |

Lamp-based processes tend to give more uniform melting and thus more isotropic behavior, but results depend on agent deposition density, fusing lamp settings, and bed temperature [Unverified for any specific machine; verify per system].

---

### Position, Packing, and Build-Level Variation

Properties can vary with location within the build volume:

- **XY position:** Laser incidence angle, local bed temperature, and gas flow vary across the bed.
- **Z height:** Parts near the bottom spend longer in the hot powder cake, while those near the top cool faster in the build.
- **Packing density:** Dense nesting can cause heat accumulation, thermal cross-talk between parts, and different cooling.
- **Powder cake cooldown:** Slow, uniform cooldown increases crystallinity and dimensional stability, and fast removal can leave residual stress.

Quality plans typically place witness coupons in multiple XY locations and Z heights. Observed property variation of several percent across a build is common [Inference], with greater variation in elongation.

---

### Environmental Conditioning

- **Moisture:** Polyamides absorb water (PA12 on the order of 0.5–1.0% at 23 °C/50% RH; PA11 similar or somewhat higher). Water plasticizes amorphous regions, lowering the glass transition temperature, reducing modulus and yield strength, and raising elongation. Test specimens should be conditioned per a defined standard (for example ISO 291 or ASTM D618) before comparison.
- **Temperature:** Stiffness and strength decrease with temperature and fall off sharply near the glass transition and toward the heat deflection temperature.
- **Strain rate:** Higher rates raise modulus and yield strength and may reduce elongation; test speed must be reported.
- **Chemicals, UV, and aging:** Long-term oxidation and UV exposure cause embrittlement, particularly at surfaces.

---

### Post-Processing Effects

| Process | Typical mechanical effect |
| --- | --- |
| Depowdering / bead blasting | Removes loose powder, peens surface; modest effect on fatigue and surface notches |
| Tumbling / vibratory finishing | Smooths surfaces; may reduce dimensions slightly |
| Chemical vapor smoothing | Seals surface porosity; may improve elongation and fatigue by removing surface notches; can change dimensions |
| Dyeing | Hot dye baths can affect crystallinity and moisture; small mechanical changes |
| Annealing (below melting) | Relieves residual stress, may raise crystallinity and stiffness while lowering ductility |
| Coatings / infiltration | Seal porosity, improve water and chemical resistance; effect on strength depends on system |

Post-processing effects on mechanical properties are material- and process-specific and should be validated experimentally.

---

### Testing and Characterization

#### Standards and Specimens

- **ISO/ASTM 52900:** Additive manufacturing terminology.
- **ISO/ASTM 52921:** Coordinate systems and test orientations.
- **ASTM F3091/F3091M:** Specification for PBF of plastic materials.
- **Tensile:** ISO 527-2 (Type 1A or 1BA) or ASTM D638 (Type I or IV).
- **Flexural:** ISO 178 or ASTM D790.
- **Impact:** ISO 179 (Charpy), ISO 180 or ASTM D256 (Izod).
- **Hardness:** ISO 868 or ASTM D2240.
- **Conditioning:** ISO 291 or ASTM D618.

#### Good Practice

- Print specimens in at least XY and Z orientations, ideally also ZX and multiple build positions.
- Use at least five specimens per condition; Z specimens may need more because of scatter.
- Use an extensometer or digital image correlation (DIC) for modulus; crosshead-based modulus overestimates compliance.
- Report test speed, temperature, humidity, conditioning time, powder age or refresh ratio, and print parameters.
- Machine all gauge surfaces consistently, or report as-built surface.

#### Microstructure and Material Characterization

| Technique | Use |
| --- | --- |
| Archimedes density (ISO 1183) | Overall part density |
| Micro-CT | 3D pore size, shape, and orientation |
| SEM fractography | Unmolten particles, fracture mode |
| DSC (ISO 11357) | Crystallinity, melting behavior, powder history |
| Melt flow (ISO 1133) / solution viscosity (ISO 307) | Powder aging and molecular weight |
| DMA (ISO 6721) | Viscoelastic transitions, modulus vs temperature |
| Optical microscopy of thin sections | Layer interfaces, degree of particle melt |

---

### Failure Analysis

Typical fracture observations:

- **XY tensile fracture:** Necking, fibrillated surface, ductile features; unmolten particles are minor.
- **Z tensile fracture:** Flat fracture along or near layer boundaries, visible unmolten particles and pores, limited plasticity.
- **Fiber-filled materials:** Fiber pullout and debonding; fracture preferentially follows fiber-matrix interfaces and layer boundaries.
- **Fatigue:** Cracks initiate at surface roughness features or sub-surface pores and grow along layer interfaces when loaded in Z.

**Diagnostic checklist:**

1. Is the elongation low only in Z? Suspect interlayer bonding or powder aging.
2. Low in all directions? Suspect low energy density, degraded powder, or wrong conditioning.
3. Large specimen-to-specimen scatter? Suspect inconsistent thermal conditions, packing density, or porosity.
4. Yellowing, brittleness, or surface blistering? Suspect over-heating or degraded powder.

---

### Strategies to Reduce Anisotropy

**Process side**

- Operate in the optimized energy density window; avoid both under- and over-melting.
- Maintain bed temperature close to (but below) the onset of melting, with uniform thermal distribution.
- Use thinner layers where throughput allows, which increases layer overlap and remelting.
- Apply scan strategies with contours, rotating hatch directions, and sufficient overlap.
- Control powder aging with consistent refresh ratios and monitor powder with melt viscosity or DSC checks.
- Pack consistently and leave sufficient spacing to avoid heat accumulation.

**Material side**

- Choose more ductile grades (for example PA11) or optimized PA12 grades for Z-loaded parts.
- Prefer spherical fillers (glass beads) over fibers if isotropy is preferred, accepting lower ductility.

**Design side**

- Orient critical load paths within the XY plane.
- Provide generous fillets and avoid sharp notches at layer-interface-critical features.
- Apply orientation-specific design allowables with safety factors.

**Post-process side**

- Use vapor smoothing or surface finishing for fatigue-critical parts, after validation.
- Control humidity conditioning for consistent mechanical behavior.

---

### Design Guidance

#### Orientation Selection Workflow

```mermaid
flowchart TD
    A["Identify primary load paths"] --> B{"Is peak or impact load along Z?"}
    B -->|Yes| C["Reorient so load lies in the XY plane"]
    B -->|No| D["Check ductility and fatigue needs"]
    C --> E{"Can the part be reoriented?"}
    E -->|Yes| D
    E -->|No| F["Apply Z knockdown factor and thicken or rib the section"]
    D --> G["Check surface finish, fillets, and notch locations"]
    F --> G
    G --> H["Validate with orientation-matched coupons"]
```

#### Design Rules

| Guideline | Rationale |
| --- | --- |
| Align snap fits, hinges, and clips so bending strain lies within the XY plane | Avoids loading layer interfaces in tension |
| Avoid thin, tall features loaded in bending about layer planes | Z-direction tensile stresses at the base |
| Add fillets (radius ≥ 0.5–1 mm, depending on section) | Reduces notch-induced failure in notch-sensitive polyamides |
| Prefer ribs and gussets over thickening | Reduces mass, thermal accumulation, and shrinkage |
| Specify orientation on drawings or build files | Property data are orientation-specific |
| Use design values derived from coupon statistics (mean minus a multiple of the standard deviation) | Accounts for scatter, especially in Z |
| Verify moisture state | Mechanical response changes with water content |

**Example**

A bracket must carry 400 N in tension through a 6 mm² cross-section, giving a stress of about 67 MPa. That exceeds the PA12 tensile strength in any orientation (≈42–48 MPa), so the cross-section must be enlarged. With a safety factor of 2 on a Z-direction strength of 42 MPa, the allowable stress is 21 MPa, so the cross-section needs about $\frac{400}{21}\approx19$ mm². If the part can be reoriented so the load lies in XY (strength about 48 MPa and much higher ductility), the same safety factor needs about $\frac{400}{24}\approx17$ mm², and the improved ductility also improves damage tolerance.

---

### Common Pitfalls

- Treating datasheet XY values as valid for all orientations.
- Comparing specimens with different moisture content or test speed.
- Ignoring powder age when interpreting low ductility results.
- Using crosshead displacement to compute modulus.
- Testing only one build location and assuming uniformity.
- Assuming that X and Y are identical in filled materials.
- Neglecting that surface-finishing changes can alter measured elongation and fatigue behavior.
- Applying composite failure criteria without experimental validation.

---

**Conclusion**

Powder bed polymers deliver stiffness that is largely orientation-independent but strength and especially ductility that depend on loading direction relative to layer interfaces. Anisotropy arises from interlayer bonding quality, flattened porosity, thermal history, filler alignment, and powder condition, and it varies by process, material, and build position. Robust use of these materials requires orientation-matched testing, controlled powder management, appropriate design allowables, and orientation-aware part design. All quantitative values here are representative and should be confirmed with current datasheets and qualification data for the specific machine and material system.

**Related Topics**

- Powder characterization and reuse (particle size distribution, flowability, aging, refresh strategies)
- Process parameter optimization and design of experiments for energy density windows
- Crystallization kinetics and DSC analysis of polyamides
- Dimensional accuracy, shrinkage compensation, and warpage
- Fatigue and fracture mechanics of PBF polymers
- Composite PBF materials and short-fiber orientation modeling
- Finite element modeling with anisotropic and viscoelastic material models
- Surface finishing and chemical smoothing methods
- Qualification standards and statistical design allowables for AM parts
- High-temperature PBF of PEEK and PEKK