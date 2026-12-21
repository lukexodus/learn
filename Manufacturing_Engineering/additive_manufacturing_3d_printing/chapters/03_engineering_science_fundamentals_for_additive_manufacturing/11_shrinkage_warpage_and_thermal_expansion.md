## Shrinkage, Warpage and Thermal Expansion


### Overview

Shrinkage, warpage, and thermal expansion are three coupled dimensional phenomena that limit accuracy in every Additive Manufacturing (AM) process family. **Thermal expansion** is the reversible, temperature-driven change in dimension of a material. **Shrinkage** is the net, usually irreversible, reduction in dimension or volume that occurs as material solidifies, crystallizes, cures, sinters, or cools. **Warpage** is the non-uniform, out-of-plane or bending distortion that results when shrinkage is unevenly distributed or constrained.

**Key Points**

- Shrinkage is a *material and process* property (how much the material wants to contract); warpage is a *structural* response (how the part and its constraints redistribute non-uniform contraction).
- Thermal expansion governs both reversible dimensional change in service and the driving strain for cooling-induced shrinkage.
- Every AM process has a dominant shrinkage source: cooling contraction (material extrusion, powder bed fusion), crystallization (semi-crystalline polymers), polymerization (vat photopolymerization, material jetting), or sintering densification (binder jetting, metal/ceramic extrusion, ceramic vat printing).
- Shrinkage is typically **anisotropic** in AM because of layerwise deposition, directional scanning, and filament or raster orientation.
- Reported shrinkage values are strongly dependent on material grade, machine, parameters, and geometry. Numbers quoted here are illustrative orders of magnitude [Unverified] and should be calibrated per system.

---

### Thermal Expansion Fundamentals

#### Linear and Volumetric Coefficients

The linear coefficient of thermal expansion (CTE) $\alpha$ relates fractional length change to temperature change:

$$\alpha = \frac{1}{L_0}\frac{dL}{dT}$$

For a finite temperature interval with a mean coefficient:

$$\frac{\Delta L}{L_0} = \bar{\alpha}\,\Delta T$$

For isotropic materials, the volumetric coefficient is approximately three times the linear coefficient for small strains:

$$\beta \approx 3\alpha$$

For anisotropic materials (fiber-filled polymers, textured metals, extruded rasters), $\alpha$ is a tensor with distinct values along the principal directions $\alpha_x$, $\alpha_y$, $\alpha_z$.

#### Physical Origin

Thermal expansion arises from the asymmetry (anharmonicity) of the interatomic potential well. As vibrational energy rises with temperature, the mean atomic separation increases. Stiff, strongly bonded materials (ceramics, refractory metals, Invar-type alloys with magnetovolume compensation) show low CTE; weakly bonded polymers show high CTE.

#### Representative CTE Values (Illustrative)

| Material | Approx. CTE ($\times10^{-6}\,\mathrm{K^{-1}}$) | Notes |
| --- | --- | --- |
| ABS | 70 to 100 | Amorphous; high warping sensitivity |
| PLA | 40 to 70 | Low shrinkage but glass transition near 60 °C |
| PA12 (nylon) | 80 to 120 | Semi-crystalline; crystallization shrinkage adds |
| PEEK | 45 to 60 | High-temperature, high crystallization shrinkage |
| AlSi10Mg | ~21 to 24 | High CTE; high distortion tendency |
| 316L stainless steel | ~16 to 17 | Austenitic |
| Ti-6Al-4V | ~8.6 to 9.5 | Low CTE, low conductivity |
| Inconel 718 | ~12 to 14 | Precipitation-hardened nickel alloy |
| Invar 36 | ~1 to 2 (near room temperature) | Useful for low-distortion tooling |
| Alumina (Al2O3) | ~7 to 8 | Ceramic |
| Zirconia (3Y-TZP) | ~10 to 11 | Ceramic |
| Carbon fiber reinforced polymer (along fibers) | ~0 or slightly negative | Strongly anisotropic |

[Unverified] Values depend on temperature range, grade, processing history, and fiber or filler content; consult datasheets for design use.

#### Temperature Dependence and the Glass Transition

For polymers, CTE increases discontinuously at the glass transition temperature $T_g$ (roughly a 2x to 3x step for many amorphous polymers), because free volume expands faster above $T_g$:

$$\alpha_{rubbery} > \alpha_{glassy}$$

Stress accumulation during cooling is therefore dominated by the glassy-state contraction below $T_g$ (amorphous polymers) or below the crystallization temperature (semi-crystalline polymers), where the material becomes rigid enough to store elastic stress.

#### Coefficient Mismatch and Thermal Stress

When two materials with different CTE are bonded (multi-material AM, part-on-baseplate, coating, or composite fibers in matrix), a temperature change produces a mismatch strain and a biaxial thermal stress:

$$\sigma \approx \frac{E\,(\alpha_1-\alpha_2)\,\Delta T}{1-\nu}$$

where $E$ is Young's modulus and $\nu$ is Poisson's ratio of the constrained layer.

**Example: Bimetallic Interface**

A 316L layer ($\alpha_1 = 16.5\times10^{-6}\,\mathrm{K^{-1}}$) is deposited on a Ti-6Al-4V substrate ($\alpha_2 = 9\times10^{-6}\,\mathrm{K^{-1}}$), cooling by $\Delta T = 500$ K, with $E = 190$ GPa, $\nu=0.3$:

$$\sigma \approx \frac{(190\times10^{3})(7.5\times10^{-6})(500)}{0.7} \approx 1018\ \mathrm{MPa}$$

**Output:** the elastic-only estimate of roughly 1 GPa exceeds the yield strength of 316L, indicating plastic deformation, cracking, or delamination risk. Real stress is bounded by yield and modified by interlayer formation of intermetallics (Fe-Ti brittle phases), which is a known issue in this combination [Unverified for specific process conditions].

---

### Shrinkage Mechanisms Across AM Processes

```mermaid
flowchart TD
    S["Shrinkage Sources in AM"] --> T["Thermal contraction<br/>(cooling from melt/process temperature)"]
    S --> X["Crystallization<br/>(semi-crystalline polymers)"]
    S --> P["Polymerization / cure<br/>(photopolymers, thermosets)"]
    S --> D["Sintering densification<br/>(binder jet, MEX metal/ceramic, VPP ceramic)"]
    S --> SO["Solidification shrinkage<br/>(liquid to solid in metals)"]
    S --> V["Volatile and binder loss<br/>(debinding, moisture, solvents)"]
    T --> W["Warpage when non-uniform<br/>or constrained"]
    X --> W
    P --> W
    D --> W
    SO --> W
```

#### 1. Thermal (Cooling) Contraction

Material deposited or melted at high temperature contracts when it cools toward ambient. The unconstrained free thermal strain is:

$$\varepsilon_{th} = \int_{T_{ref}}^{T_{0}} \alpha(T)\,dT$$

where $T_{ref}$ is the temperature below which the material can support stress (the *stress-free* or *solidification/setting* temperature) and $T_0$ is ambient. For polymers, $T_{ref}$ is approximately $T_g$ (amorphous) or the crystallization temperature (semi-crystalline); for metals, it is near or somewhat below the solidus, and effectively lower when high-temperature plasticity relaxes stress.

**Example: Free Shrinkage of ABS**

Using $T_{ref} \approx T_g = 105$ °C, ambient $T_0=25$ °C, $\alpha = 90\times10^{-6}\,\mathrm{K^{-1}}$:

$$\varepsilon_{th} = 90\times10^{-6}\times 80 = 0.0072 \;(0.72\%)$$

**Output:** about 0.7% free linear shrinkage, consistent with the commonly observed sub-1% shrinkage of ABS in fused filament fabrication. [Unverified] Measured values vary with bed/chamber temperature and geometry.

#### 2. Crystallization Shrinkage (Semi-Crystalline Polymers)

Crystalline regions pack more densely than amorphous regions. Polymers such as PA12, PA6, PP, PEEK, and PEKK therefore shrink substantially on crystallizing, beyond thermal contraction. The volumetric shrinkage approximately scales with degree of crystallinity $X_c$:

$$\left(\frac{\Delta V}{V}\right)_{cryst} \approx X_c\left(1-\frac{\rho_a}{\rho_c}\right)$$

where $\rho_a$ and $\rho_c$ are the amorphous and crystalline densities. This relation is an idealized two-phase approximation; real kinetics depend on cooling rate and nucleation.

In **polymer powder bed fusion (PBF-LB/P)**, the part-bed temperature is held just below the melting onset so that crystallization occurs slowly and uniformly. A narrow gap between melting onset and crystallization onset (the *sintering window*) raises warpage and curling risk.

#### 3. Polymerization Shrinkage (Vat Photopolymerization, Material Jetting)

Conversion of monomer to polymer replaces van der Waals distances with shorter covalent bonds, reducing volume. Volumetric polymerization shrinkage scales with monomer functionality and conversion $C$:

$$\left(\frac{\Delta V}{V}\right)_{poly} \approx -\Delta V_{mol}\cdot \phi_{reactive}\cdot C$$

where $\phi_{reactive}$ is the concentration of reactive groups. A commonly cited range for acrylate and epoxy photopolymers is a few percent volumetric shrinkage [Unverified; resin-dependent]. Epoxy (cationic) chemistries typically shrink less than acrylates. Key consequences:

- **Gelation-point stress:** Stress develops after the gel point, when the network can carry load but the material continues to contract.
- **Layer-to-layer stress:** Each new layer bonds to the previous, partly-cured layer and pulls it, producing curl.
- **Post-cure shrinkage:** UV or thermal post-curing drives residual conversion and additional shrinkage and warpage, especially in thin or asymmetric features.

#### 4. Solidification Shrinkage (Metals)

Liquid-to-solid transformation reduces volume because solids are generally denser than liquids:

$$\beta_{sol} = \frac{\rho_s-\rho_l}{\rho_l}$$

Typical values are a few percent by volume. In PBF and DED, this is compensated by liquid feeding in the melt pool but contributes to porosity (shrinkage voids), hot cracking in susceptible alloys, and residual stress.

#### 5. Sintering Shrinkage (Binder Jetting, Metal and Ceramic MEX, Ceramic VPP)

The green part has significant porosity that is eliminated during sintering. For isotropic shrinkage with green relative density $\rho_g$ and final relative density $\rho_f$:

$$\frac{\Delta L}{L_0} = 1-\left(\frac{\rho_g}{\rho_f}\right)^{1/3}$$

**Example:** A binder-jetted stainless steel part with $\rho_g = 0.52$ sintered to $\rho_f = 0.98$:

$$\frac{\Delta L}{L_0}=1-\left(\frac{0.52}{0.98}\right)^{1/3}=1-(0.5306)^{1/3}=1-0.8097\approx0.190$$

**Output:** about 19% linear shrinkage, so the CAD model must be scaled by about $1/(1-0.190)\approx 1.235$ before printing. [Inference] In practice, scaling factors are determined per axis from calibration coupons because shrinkage is anisotropic.

For metal and ceramic feedstocks with a large binder fraction (e.g., bound-metal extrusion), shrinkage is dominated by binder removal and subsequent densification, and commonly falls in the range of roughly 12% to 20% linearly [Unverified; depends on solids loading and sintering schedule].

---

### Volumetric vs Linear Shrinkage

For small strains, the linear shrinkage $s_L$ and volumetric shrinkage $s_V$ are related by:

$$s_V \approx 3 s_L$$

For larger strains (sintering), use the exact form:

$$s_V = 1-(1-s_L)^3$$

**Example:** $s_L = 0.15 \Rightarrow s_V = 1-0.85^3 = 1-0.614 = 0.386$ (38.6%), whereas the linear approximation gives 45%, showing why the approximation fails at large shrinkage.

For anisotropic shrinkage with different linear shrinkages along each axis:

$$s_V = 1-(1-s_x)(1-s_y)(1-s_z)$$



---

### Anisotropy of Shrinkage

Shrinkage in AM rarely equals in all directions.

| Process | Typical anisotropy behavior | Cause |
| --- | --- | --- |
| FFF/FDM | Higher contraction along raster (filament) direction than across; Z often differs | Molecular orientation, bead-to-bead bonding, cooling history |
| PBF-LB/P (polymer) | Z-direction shrinkage commonly exceeds XY | Powder packing density and layer stacking |
| VPP | Lateral vs vertical differences depending on layer cure and peel | Layer adhesion, exposure dose, anisotropic stress |
| PBF-LB/M | Longitudinal (scan direction) tensile contraction | Directional thermal contraction along scan vectors |
| Binder jetting | Z vs XY differences after sintering | Green density gradient and binder distribution through layers |
| Fiber-filled feedstocks | Much lower shrinkage along fiber orientation | Fibers resist contraction |

Practical implication: a single isotropic scale factor often leaves residual dimensional error; axis-specific compensation is required.

---

### Warpage Mechanics

#### From Differential Shrinkage to Bending

Warpage results from a **through-thickness or in-plane gradient in free strain** that is not relaxed by the constraints. The simplest model is a bilayer strip, in which two layers have different free strains (from different CTE or temperature history).

For two bonded layers of equal width with thicknesses $t_1, t_2$, moduli $E_1,E_2$, and free strain mismatch $\Delta\varepsilon$, the curvature (Timoshenko bimetal strip) is:

$$\kappa=\frac{6\,\Delta\varepsilon\,(1+m)^2}{h\left[3(1+m)^2+(1+mn)\left(m^2+\frac{1}{mn}\right)\right]}$$

with $h=t_1+t_2$, $m=t_1/t_2$, and $n=E_1/E_2$. For equal thickness and equal modulus ($m=n=1$) this reduces to:

$$\kappa=\frac{3\,\Delta\varepsilon}{2h}$$

**Example: Warped Plate**

A 2 mm thick plate with an effective through-thickness free-strain mismatch of $\Delta\varepsilon=0.002$ (0.2%, for example from differential cooling between first and last layers):

$$\kappa=\frac{3(0.002)}{2(2\ \mathrm{mm})}=1.5\times10^{-3}\ \mathrm{mm^{-1}}$$

Radius of curvature: $R=1/\kappa\approx 667$ mm. The mid-span deflection (sagitta) of a 100 mm long strip:

$$\delta \approx \frac{\kappa L^2}{8}=\frac{(1.5\times10^{-3})(100)^2}{8}\approx 1.9\ \mathrm{mm}$$

**Output:** a bow of nearly 2 mm over 100 mm, significant relative to typical AM tolerances of ±0.1 to ±0.3 mm. The bimetal formula is a simplified idealization; real parts have stress gradients and geometric nonlinearity [Inference].

#### Corner Lift and Curl

```mermaid
flowchart TD
    A["Top layers deposited hot"] --> B["Top layers cool and contract"]
    B --> C["Lower layers already cool, stiff, resist contraction"]
    C --> D["Interfacial shear stress at layer bond"]
    D --> E["Bending moment at free edges"]
    E --> F["Corner lift or curl away from build plate"]
    F --> G["Bed adhesion failure, recoater strike, dimensional error"]
```

The key features are:

- **Edge concentration:** Shear stress between contracting layer and rigid base peaks at free edges and corners, so edges lift first.
- **Scale effect:** Larger footprint yields larger accumulated contraction and higher peeling stress; stress also scales with deposited height.
- **Bed adhesion:** When bonding forces to the bed or baseplate are weaker than the peeling stress, the part detaches. When they are stronger, stress stays in the part and transfers to distortion after removal.

#### Warpage in Metal Processes

In PBF-LB/M and DED, warpage is the macroscopic consequence of residual stress (tensile near the top, balanced by compression below) being released upon support or baseplate removal. A two-stage pattern is common:

1. **In-build warp**, upward curling of thin or wide features, which can cause recoater collisions.
2. **Post-release springback**, distortion after cutting from the baseplate or after support removal.

#### Warpage in Sintered Parts

In sintering-based AM, warpage arises from:

- **Gravity-driven sagging and creep** of unsupported spans at temperature.
- **Friction between part and setter**, which resists uniform shrinkage and drags the underside.
- **Density gradients in the green part** (binder migration, depowdering damage, layer compaction variation).
- **Thermal gradients in the furnace** producing differential densification.

A gravity sag estimate for a viscously deforming cantilever can use the ratio of gravitational stress to sintering stress:

$$\Lambda=\frac{\rho g L}{\sigma_s}$$

where $\rho$ is bulk density, $g$ gravitational acceleration, $L$ the characteristic unsupported length, and $\sigma_s$ the sintering stress. Larger $\Lambda$ implies greater susceptibility to sag.

---

### Process-Specific Behavior

#### Fused Filament Fabrication (FFF/FDM)

- Deposited bead is above $T_g$ at extrusion and cools rapidly toward the chamber temperature.
- Stress accumulates from the moment the bead drops below $T_g$ (amorphous) or crystallizes (semi-crystalline).
- Warpage is worst for high-shrinkage, high-$T_g$ materials (ABS, ASA, PC, PA, PEEK, PEKK) and for large flat parts.
- Controls: heated bed (near or slightly below $T_g$ for first layer adhesion), heated enclosure or actively heated chamber, brims and rafts, reduced part-cooling fan speed for amorphous polymers, adhesion promoters, corner radii, and mouse ears.

**Example G-code-level strategy (illustrative)**

```gcode
; ABS on enclosed printer (illustrative parameters, verify per material/printer)
M140 S100      ; set bed temperature (degC)
M104 S245      ; set nozzle temperature (degC)
M141 S45       ; set chamber temperature (degC), if supported
M106 S0        ; part cooling fan off for initial layers
; ... first layers printed with brim enabled in slicer, fan ramped up gradually
```

[Unverified] Parameter values depend on the exact polymer grade and machine. Treat as a starting template.

#### Polymer Powder Bed Fusion (PBF-LB/P)

- Semi-crystalline polymers (PA12, PA11, TPU, PP) are processed with the bed held slightly below melt onset so the part cools slowly and crystallizes uniformly.
- Shrinkage is primarily thermal plus crystallization.
- **Curling** occurs when a layer crystallizes before the next is sintered on top (premature crystallization).
- Z-direction shrinkage is typically larger than XY; scaling factors are machine-calibrated.
- Uneven cooling in the build chamber (corner vs center) produces position-dependent shrinkage.

#### Vat Photopolymerization (SLA, DLP, LCD)

- Dominated by polymerization shrinkage plus post-cure shrinkage.
- Layer peel forces in bottom-up systems add mechanical stress.
- **Controls:** supports that hold geometry through post-cure, hollowing with drain holes, thermal and UV post-cure schedules, reduced exposure and layer-wise dose control, resins with low-shrinkage chemistry, and scaling per axis.

#### Material Jetting and Binder Jetting

- Material jetting: polymerization shrinkage with supports and gel-like support removal; dimensional accuracy is often high but thin features are vulnerable to curl.
- Binder jetting: green part shrinkage is minimal (binder cure); sintering shrinkage dominates and is the major dimensional compensation step.

#### Metal Powder Bed Fusion and DED

- Shrinkage arises from solidification and cooling contraction; constrained by baseplate.
- In-situ warping can strike the recoater; post-release distortion is often the dominant accuracy loss.
- **Controls:** baseplate heating, island scanning, rotated scan vectors, support design, stress-relief heat treatment before part removal, and inherent-strain-based geometric compensation.

---

### Quantifying Shrinkage

#### Definitions

Linear shrinkage relative to the nominal (CAD) dimension $L_{nom}$ and measured dimension $L_{meas}$:

$$s_L=\frac{L_{nom}-L_{meas}}{L_{nom}}\times100\%$$

The corresponding **scale factor** for compensation is:

$$S=\frac{L_{nom}}{L_{meas}}\approx\frac{1}{1-s_L}$$

**Example:** A nominal 100.00 mm calibration feature measures 98.70 mm after a build:

$$s_L=\frac{100-98.70}{100}=1.30\%,\qquad S=\frac{100}{98.70}=1.0132$$

Scale the CAD by 1.0132 (in the affected axis) to target the nominal dimension, then verify on a second build.

#### Python Example: Axis-Specific Scale Factors from Calibration Coupons

```python
import numpy as np

# Nominal and measured coupon dimensions (mm), averaged over N coupons
nominal = {"x": 100.0, "y": 100.0, "z": 50.0}
measured = {
    "x": np.array([98.72, 98.68, 98.75]),
    "y": np.array([98.95, 98.91, 98.99]),
    "z": np.array([48.90, 48.85, 48.93]),
}

scale = {}
shrink_pct = {}
for ax in nominal:
    m_mean = measured[ax].mean()
    m_std = measured[ax].std(ddof=1)  # sample standard deviation
    scale[ax] = nominal[ax] / m_mean
    shrink_pct[ax] = 100.0 * (nominal[ax] - m_mean) / nominal[ax]
    print(f"{ax}: mean={m_mean:.3f} mm, sd={m_std:.3f} mm, "
          f"shrinkage={shrink_pct[ax]:.2f} %, scale={scale[ax]:.4f}")

# Volumetric shrinkage from the three axis values
sv = 1 - np.prod([1 - shrink_pct[a] / 100 for a in ("x", "y", "z")])
print(f"Volumetric shrinkage = {100 * sv:.2f} %")
```

**Output (computed from the sample inputs above):**



```
x: mean=98.717 mm, sd=0.035 mm, shrinkage=1.28 %, scale=1.0130
y: mean=98.950 mm, sd=0.040 mm, shrinkage=1.05 %, scale=1.0106
z: mean=48.893 mm, sd=0.040 mm, shrinkage=2.21 %, scale=1.0225
Volumetric shrinkage = 4.47 %
```

Z shrinks more than X and Y in this illustrative dataset, which is a common pattern in powder and photopolymer processes.

---

### Measurement Techniques

| Technique | Measures | Notes |
| --- | --- | --- |
| Calipers / micrometers | Linear dimensions | Quick; limited to accessible features |
| Coordinate Measuring Machine (CMM) | Precise feature positions | High accuracy; contact or scanning probe |
| 3D optical / structured-light scanning | Full-surface deviation vs CAD | Color deviation maps, warpage mapping |
| X-ray micro-CT | Internal and external geometry, porosity | Non-destructive; resolution tied to part size |
| Dilatometry (push-rod, optical) | CTE, sintering shrinkage vs temperature | Standard method for $\alpha(T)$ and $\Delta L/L_0$ |
| Thermomechanical analysis (TMA) | CTE, $T_g$ | Small samples; ASTM E831 is commonly used for linear CTE of solids |
| DSC | $T_g$, melting, crystallization, crystallinity | Identifies sintering window |
| Digital Image Correlation (DIC) | Full-field strain during build or cool-down | In-situ warp observation |
| Flatness / bridge / cantilever test coupons | Warpage and residual stress proxy | Benchmarks for process comparison |

---

### Compensation and Mitigation Strategies

```mermaid
flowchart TD
    M["Dimensional Control"] --> A["Material"]
    M --> B["Process parameters"]
    M --> C["Geometry and orientation"]
    M --> D["Thermal management"]
    M --> E["Compensation"]
    A --> A1["Low-CTE or filled grades"]
    A --> A2["Low-shrinkage resin chemistry"]
    A --> A3["Higher solids loading (sintering)"]
    B --> B1["Scan / raster strategy"]
    B --> B2["Layer thickness and exposure"]
    C --> C1["Orientation to balance anisotropy"]
    C --> C2["Uniform wall thickness, fillets"]
    C --> C3["Supports, brims, rafts"]
    D --> D1["Heated bed / chamber"]
    D --> D2["Controlled cooling"]
    D --> D3["Stress-relief anneal"]
    E --> E1["Axis-specific scale factors"]
    E --> E2["Simulation-based pre-deformation"]
    E --> E3["Closed-loop iterative scanning"]
```

#### Material Selection

- Lower-CTE and lower-shrinkage grades: glass or carbon-fiber filled polymers, mineral-filled nylons, amorphous polymers with lower crystallization tendency.
- For sintering: higher solids loading and higher green density reduce shrinkage and distortion.
- For multi-material builds: match CTE at interfaces or use graded transitions.

#### Geometric Design Rules

- Avoid large flat areas and long straight edges parallel to the build plane; add ribs or corrugations for stiffness.
- Use **rounded corners** (fillets) and **mouse ears or brims** to spread peeling stress.
- Maintain **uniform wall thickness** to equalize cooling and shrinkage.
- Avoid abrupt mass transitions.
- Orient critical features so the direction of highest shrinkage aligns with the tolerance that matters least.
- Provide **symmetry** where possible; asymmetric shapes produce asymmetric contraction and twisting.

#### Thermal Management

- Heated build platform and heated chamber to reduce the temperature differential between deposited material and the part.
- Controlled cool-down ramps (slow, uniform cooling) after build completion, since removal from a hot chamber causes rapid, uneven contraction.
- Annealing of polymer parts above $T_g$ can relieve residual stress but causes additional shrinkage and potential distortion unless the part is constrained in a fixture [Inference].

#### Compensation Workflow

1. Print a calibration artifact containing known features in X, Y, and Z at several positions on the build plate.
2. Measure with CMM or scanner; compute per-axis shrinkage.
3. Apply scale factors (and, where needed, position-dependent or geometry-dependent compensation) to the CAD/STL.
4. Rebuild and verify.
5. For complex parts, use simulation (inherent strain, thermomechanical, or sintering models) to compute a displacement field $\mathbf{u}$ and offset the geometry by $-\lambda\mathbf{u}$, iterating until the error is within tolerance.

$$\mathbf{x}^{(k+1)}_{comp}=\mathbf{x}^{(k)}_{comp}-\lambda\left(\mathbf{x}^{(k)}_{meas}-\mathbf{x}_{target}\right),\quad \lambda\in(0,1]$$

[Inference] Compensation tends to work best when build-to-build repeatability is high; poor repeatability limits the benefit of any fixed compensation.

---

### Simulation Approaches

| Approach | Use | Fidelity / Cost |
| --- | --- | --- |
| Analytical (bimetal, free strain) | Quick design estimates | Low cost, low fidelity |
| Inherent strain FEM | Part-scale distortion prediction for metal PBF/DED | Medium; requires calibration |
| Sequentially coupled thermomechanical FEM | Detailed stress and distortion, scan-strategy studies | High cost |
| Cure-kinetics plus viscoelastic FEM | Photopolymer shrinkage and warpage | Needs resin kinetic data |
| Crystallization-kinetics models (e.g., Nakamura / Avrami-type) | Polymer crystallization shrinkage | Needs DSC-derived kinetics |
| Sintering continuum models (Skorohod-Olevsky viscous sintering) | Shrinkage, sag, and distortion in sintered parts | Needs viscosity and sintering-stress data |

The Avrami equation for isothermal crystallization, used to estimate transformed fraction $X(t)$:

$$X(t)=1-\exp\left(-k\,t^{n}\right)$$

with rate constant $k$ and Avrami exponent $n$ (related to nucleation and growth dimensionality). [Inference] Non-isothermal AM cooling requires non-isothermal extensions (e.g., Nakamura), and parameters must come from DSC on the actual material.

---

### Common Defects and Diagnosis

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Corner lift or bed detachment (FFF) | Large thermal gradient, weak adhesion | Raise bed/chamber temperature, add brim, reduce fan |
| Curling at part edges (PBF-LB/P) | Premature crystallization, uneven bed temperature | Adjust bed temperature, lower laser energy, add support or reposition |
| Oversized-looking parts after warmup vs cold | Thermal expansion vs shrinkage compensation mismatch | Standardize measurement temperature (e.g., 20 °C) |
| Dimensional drift across resin batches (VPP) | Resin lot or temperature sensitivity | Regulate resin temperature, recalibrate |
| Bowing after post-cure | Post-cure shrinkage with asymmetric geometry | Fixture during post-cure, adjust cure schedule |
| Sagging during sintering | Gravity vs sintering stress | Setters, supports, reorientation, pre-distortion |
| Distortion after wire-EDM removal (metal PBF) | Residual stress release | Stress-relief anneal before cutting |
| Layer delamination | Interlayer stress exceeding bond strength | Preheat, reduce layer cooling rate, optimize bonding parameters |

**Measurement temperature note:** Because dimensions change with temperature, inspection should be done at a controlled reference temperature. For a 200 mm aluminum part ($\alpha=23\times10^{-6}\,\mathrm{K^{-1}}$), a 10 K difference changes length by $200\times23\times10^{-6}\times10=0.046$ mm, which is a meaningful fraction of a ±0.1 mm tolerance.

---

### Design Implications of Thermal Expansion in Service

- **Fits and assemblies:** AM parts in multi-material assemblies need clearance for differential expansion:

$$\Delta g=L\,(\alpha_a-\alpha_b)\,\Delta T$$

- **Thermal cycling fatigue:** repeated expansion and contraction against constraint causes cyclic thermal stress and low-cycle fatigue, relevant for heat exchangers, tooling, and engine components.
- **Lattice and architected materials:** AM enables lattices with tailored effective CTE, including near-zero or negative expansion through bimaterial re-entrant unit cells. [Inference] Achievable CTE ranges depend on the constituent materials' CTE contrast and the resolution of the printed lattice.
- **Tooling:** low-CTE alloys (Invar) are used for composite layup tooling because they match carbon-fiber laminate expansion, and AM allows conformal cooling channels in such tooling.

---

### Conclusion

Thermal expansion sets the reversible dimensional response of AM materials, and shrinkage is the irreversible consequence of cooling contraction, crystallization, polymerization, solidification, or sintering densification. Warpage emerges when shrinkage is non-uniform or constrained, and is quantified through differential free strain and structural stiffness. Accurate dimensional control therefore requires identifying the dominant shrinkage mechanism for each process, measuring axis-specific scale factors, managing thermal gradients, designing geometry for uniform contraction, and applying iterative or simulation-based compensation.

### Related Topics

- Residual stress origins and inherent strain modeling in metal AM
- Sintering kinetics, densification, and Skorohod-Olevsky viscous sintering models
- Polymer crystallization kinetics and the sintering window in PBF-LB/P
- Photopolymer cure kinetics, gelation, and post-cure shrinkage
- Design for Additive Manufacturing (DfAM) rules for dimensional accuracy
- Calibration artifacts and geometric dimensioning and tolerancing for AM
- Support and brim design for warpage control
- Low-CTE and negative-CTE architected lattice materials
- Dimensional metrology: CMM, structured-light scanning, and X-ray CT for AM parts
- Stress-relief and stabilization heat treatments for AM parts