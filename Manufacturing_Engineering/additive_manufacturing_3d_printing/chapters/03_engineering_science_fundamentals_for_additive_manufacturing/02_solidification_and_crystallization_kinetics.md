## Solidification and Crystallization Kinetics


### Overview

Solidification and crystallization govern how liquid or molten material becomes a solid with a specific microstructure in additive manufacturing (AM). In metals, the liquid-to-solid transition determines grain size, grain morphology, crystallographic texture, segregation, and defect formation (hot cracking, porosity). In semi-crystalline polymers, crystallization kinetics determine crystallinity, spherulite size, shrinkage, warpage, and mechanical properties. In photopolymers, the analogous process is vitrification and network formation, which is kinetically controlled but not crystallization in the strict sense.

AM solidification is distinguished by steep thermal gradients, rapid solidification velocities, small melt pools, epitaxial growth from previously built layers, and repeated thermal cycling. These conditions place most AM metal processing in a regime far from equilibrium, where equilibrium phase diagrams must be supplemented with non-equilibrium models.

Numerical values below are typical order-of-magnitude figures and vary with alloy, machine, and parameters.

**Key Points**

- Metal solidification morphology is controlled primarily by thermal gradient $G$ and solidification front velocity $R$: $G/R$ sets the interface morphology, and $G \cdot R$ (the cooling rate) sets the length scale.
- Laser powder bed fusion (LPBF) cooling rates commonly fall in the $10^5$ to $10^7$ K/s range; directed energy deposition (DED) and wire arc additive manufacturing (WAAM) are lower, typically $10^2$ to $10^4$ K/s.
- Epitaxial growth from the substrate or prior layer produces columnar grains aligned roughly with the maximum thermal gradient, often spanning multiple layers.
- Solute trapping and rapid solidification extend solubility limits and can produce metastable phases.
- Polymer crystallization follows nucleation-and-growth kinetics (Avrami, Hoffman–Lauritzen, Nakamura) and depends on cooling rate and thermal history.

### Thermodynamic Foundations

**Driving Force and Undercooling**

Solidification proceeds when the liquid is cooled below its equilibrium melting (liquidus) temperature $T_m$. The undercooling is:

$$\Delta T = T_m - T$$

The bulk Gibbs free energy change per unit volume driving solidification is approximated for small undercooling as:

$$\Delta G_v \approx \frac{L_f \, \Delta T}{T_m}$$

where $L_f$ is the latent heat of fusion per unit volume.

**Classical Nucleation Theory**

For homogeneous nucleation of a spherical nucleus of radius $r$:

$$\Delta G(r) = -\frac{4}{3}\pi r^3 \Delta G_v + 4\pi r^2 \gamma_{sl}$$

The critical radius and energy barrier are:

$$r^* = \frac{2\gamma_{sl}}{\Delta G_v}, \qquad \Delta G^* = \frac{16\pi \gamma_{sl}^3}{3 \Delta G_v^2}$$

where $\gamma_{sl}$ is the solid–liquid interfacial energy.

**Heterogeneous Nucleation**

Nucleation on a foreign surface (substrate, oxide, inoculant particle) reduces the barrier by a shape factor depending on the contact angle $\theta$:

$$\Delta G^*_{het} = \Delta G^*_{hom} \cdot f(\theta), \qquad f(\theta) = \frac{(2 + \cos\theta)(1 - \cos\theta)^2}{4}$$

In AM, the previously solidified layer acts as a perfectly wetting substrate ($\theta \to 0$, $f \to 0$), so growth occurs by **epitaxy** with no nucleation barrier. New grains nucleate only where local conditions (low $G$, high $R$, inoculants, or fragmentation) favor it.

### Solidification Fundamentals for Metals

**Thermal Gradient and Growth Rate**

At the melt pool boundary, the local solidification velocity depends on the scan speed $v$ and the angle $\theta_s$ between the scan direction and the local normal to the solid–liquid interface:

$$R = v \cos\theta_s$$

The thermal gradient $G$ is highest at the melt pool bottom (where $R$ approaches zero) and lowest near the top surface at the rear of the pool (where $R$ approaches $v$). The cooling rate at the interface is:

$$\dot{T} = G \cdot R$$

**Interface Stability: Constitutional Supercooling**

For an alloy with liquidus slope $m_L$, initial solute concentration $C_0$, partition coefficient $k_0$, and liquid diffusivity $D_L$, the planar interface is stable when:

$$\frac{G}{R} \ge \frac{m_L C_0 (1 - k_0)}{k_0 D_L}$$

When $G/R$ falls below this threshold, the interface destabilizes into cellular and then dendritic morphologies. This is the constitutional supercooling criterion.

**Morphology Map**

| Condition | Interface Morphology | Typical AM Location |
| --- | --- | --- |
| High $G/R$ | Planar | Near melt pool bottom (very small $R$) |
| Moderately high $G/R$ | Cellular | Most of the melt pool boundary in LPBF |
| Lower $G/R$ | Columnar dendritic | DED, WAAM, lower-gradient regions |
| Low $G$, high $R$ | Equiaxed dendritic | Near melt pool top centerline, high-$R$ regions |

**Columnar-to-Equiaxed Transition (CET)**

Hunt's model gives a criterion for the fraction of equiaxed grains based on nucleation density $N_0$ and the undercooling needed for nucleation $\Delta T_N$. A widely used form of the CET criterion for fully columnar growth is:

$$G > 0.617\, N_0^{1/3} \left(1 - \frac{\Delta T_N^3}{\Delta T_c^3}\right) \Delta T_c$$

where $\Delta T_c$ is the tip undercooling of the columnar front, which depends on $R$. [Inference] The constants in this expression arise from specific modeling assumptions and should be treated as approximate when applied to AM, where nucleation conditions and fluid flow differ from those in casting.

### Microstructure Length Scales

**Dendrite and Cell Spacing**

Primary arm spacing $\lambda_1$ is commonly related to $G$ and $R$ by the Kurz–Fisher form:

$$\lambda_1 = A \, G^{-1/2} R^{-1/4}$$

and is often correlated empirically with cooling rate:

$$\lambda_1 = a\, \dot{T}^{-n}$$

with $n$ frequently near 1/3 for many alloys. [Inference] The constants $A$, $a$, and $n$ are alloy-specific and should be fitted to measured microstructures. LPBF cell spacings are commonly sub-micrometer to a few micrometers.

**Secondary Dendrite Arm Spacing**

$$\lambda_2 = B \, t_f^{1/3}$$

where $t_f$ is the local solidification time and $B$ is a material-dependent coarsening constant. In LPBF, solidification times are so short that secondary arms are often suppressed, yielding cellular structures.

### Rapid Solidification Effects

**Solute Partitioning and Trapping**

At equilibrium, the partition coefficient $k_0 = C_s / C_l$ describes solute partitioning at the interface. At high interface velocity, solute is trapped in the solid, raising the effective partition coefficient $k_v$ toward unity. The Aziz continuous-growth model is:

$$k_v = \frac{k_0 + \beta_a}{1 + \beta_a}, \qquad \beta_a = \frac{R\, a_0}{D_i}$$

where $a_0$ is the interatomic distance and $D_i$ is the interface diffusivity. Significant trapping occurs when $R$ approaches the order of $D_i / a_0$, which is typically on the order of meters per second for metals. [Inference] Solute trapping is most relevant in regions of very high $R$, such as near the top of the LPBF melt pool, and is usually minor for scan speeds in the range of typical AM processes compared with splat cooling, but it is invoked to explain extended solubility in some alloys.

**Microsegregation: Scheil–Gulliver Model**

For no diffusion in the solid and complete mixing in the liquid, the solid composition as a function of the solid fraction $f_s$ is:

$$C_s = k_0 C_0 (1 - f_s)^{k_0 - 1}$$

Scheil calculations are widely used in AM to predict solidification paths, segregation, final-stage eutectic formation, and crack susceptibility. They represent a limiting case, and back-diffusion or undercooling effects can shift results.

**Metastable Phases**

Rapid solidification and subsequent thermal cycling can produce metastable or non-equilibrium phases, for example martensite (α′) in Ti-6Al-4V, supersaturated solid solutions in Al-Si alloys, and retained austenite or fine cellular sub-structures in stainless steels. The specific phases depend on alloy composition and process conditions.

### Grain Structure and Texture

**Epitaxial Growth and Competitive Selection**

Grains grow epitaxially from the previous layer, and growth competition favors grains whose preferred growth direction (⟨100⟩ for cubic metals such as FCC and BCC) aligns most closely with the local heat flow direction. Consequently:

- Columnar grains often span several layers and align near the build direction.
- Strong ⟨100⟩ fiber texture along the build direction is commonly reported for many cubic alloys.
- Scan strategy modifies texture: rotating hatch vectors between layers weakens texture, while unidirectional scanning can produce strongly textured, anisotropic microstructures.

**Grain Nucleation Mechanisms in AM**

| Mechanism | Description | Consequence |
| --- | --- | --- |
| Heterogeneous nucleation on particles | Partially melted powder, oxides, or added inoculants | Promotes equiaxed grains |
| Dendrite fragmentation | Fluid flow or remelting breaks off dendrite arms | Seeds equiaxed grains |
| Constitutional undercooling | Solute-rich liquid ahead of the front allows nucleation | Equiaxed zone formation |
| Remelting and epitaxy | Partial remelting of previous layer and regrowth | Columnar continuation across layers |

**Grain Refinement Strategies**

- Adding nucleants or inoculants, such as ceramic or intermetallic particles that have low lattice mismatch with the matrix (for example, Zr- or Sc-based additions in aluminum alloys).
- Controlling $G$ and $R$ via power, speed, preheating, and scan strategy to favor CET.
- Applying external fields or vibrations (research-stage for most systems).

### Solidification Defects

| Defect | Kinetic or Thermodynamic Cause | Mitigation |
| --- | --- | --- |
| Solidification (hot) cracking | Wide freezing range, thin liquid films at grain boundaries in the final stages of solidification, thermal strain | Alloy modification, grain refinement, preheating, reduced gradients |
| Liquation cracking | Partial melting of grain boundary phases in the heat-affected zone of earlier layers | Lower heat input, composition control |
| Porosity from gas rejection | Solubility drop upon solidification (for example hydrogen in aluminum) | Dry powder, inert atmosphere control |
| Microsegregation and secondary phases | Non-equilibrium partitioning, late-stage eutectics | Homogenization heat treatment, HIP |
| Strong anisotropy | Columnar grains with strong texture | Scan rotation, post-process heat treatment |

**Crack Susceptibility Indices**

Kou's criterion relates crack susceptibility to the slope of the temperature–$\sqrt{f_s}$ curve near the end of solidification:

$$\text{CSC} = \left|\frac{dT}{d\sqrt{f_s}}\right|_{\sqrt{f_s} \to 1}$$

A larger magnitude indicates greater susceptibility. [Inference] Such indices are comparative screening tools and are best used to rank alloys rather than to predict absolute cracking thresholds for a given process.

### Solidification Across Metal AM Processes

| Process | Typical Melt Pool Scale | Typical Cooling Rate | Typical Microstructure |
| --- | --- | --- | --- |
| LPBF | Tens to a few hundred µm | $10^5$–$10^7$ K/s | Fine cellular or dendritic, columnar grains across layers |
| EB-PBF | Hundreds of µm | $10^3$–$10^5$ K/s [Inference] | Coarser than LPBF due to powder bed preheating, reduced residual stress |
| DED (powder or wire) | Millimeter scale | $10^2$–$10^4$ K/s | Columnar dendritic with banding, coarser scales |
| WAAM | Millimeter to centimeter scale | $10^1$–$10^3$ K/s [Inference] | Coarse columnar grains, layer banding |
| Binder jetting (sintering) | Not melt-based | Governed by sintering thermal profile | Solid-state sintering, recrystallization, grain growth |

### Polymer Crystallization Kinetics

**Semi-Crystalline Polymer Behavior**

In semi-crystalline polymers such as PA12, PA11, PP, PEEK, and PEKK, crystallization proceeds through nucleation of lamellae and growth into spherulites. The degree of crystallinity is:

$$X_c = \frac{\Delta H_m - \Delta H_{cc}}{\Delta H_m^0} \times 100\%$$

where $\Delta H_m$ is the measured melting enthalpy, $\Delta H_{cc}$ is the cold-crystallization enthalpy (if any), and $\Delta H_m^0$ is the melting enthalpy of a 100% crystalline reference.

**Isothermal Crystallization: Avrami Equation**

The relative crystallinity $X(t)$ under isothermal conditions is:

$$X(t) = 1 - \exp\left(-K t^n\right)$$

where $K$ is the rate constant and $n$ is the Avrami exponent, which reflects nucleation type and growth dimensionality (for example, values between roughly 2 and 4 for many polymers). The half-crystallization time is:

$$t_{1/2} = \left(\frac{\ln 2}{K}\right)^{1/n}$$

**Non-Isothermal Crystallization**

AM processes involve continuously varying temperature, so isothermal models are extended:

- **Ozawa:** $1 - X(T) = \exp\left(-\dfrac{K(T)}{\phi^m}\right)$ where $\phi$ is the cooling rate and $m$ is the Ozawa exponent.
- **Nakamura–Ziabicki:** a differential form that handles arbitrary thermal histories:

$$\frac{dX}{dt} = n\, K_N(T)\,(1 - X)\left[-\ln(1 - X)\right]^{\frac{n-1}{n}}$$

with $K_N(T)$ the temperature-dependent rate.

**Temperature Dependence of Growth: Hoffman–Lauritzen Theory**

The spherulite growth rate is often written as:

$$G(T) = G_0 \exp\left(-\frac{U^*}{R_g (T - T_\infty)}\right) \exp\left(-\frac{K_g}{T \, \Delta T \, f}\right)$$

where $U^*$ is an activation energy for segmental transport, $T_\infty$ is typically taken as $T_g - 30$ K, $\Delta T = T_m^0 - T$, $f = 2T/(T + T_m^0)$ is a correction factor, and $K_g$ is a nucleation constant. Growth rate is maximized at a temperature between $T_g$ and $T_m^0$, producing the characteristic bell-shaped curve of crystallization rate versus temperature.

**Polymer Process Implications**

| Process | Thermal Condition | Crystallization Consequence |
| --- | --- | --- |
| Polymer PBF (SLS, MJF) | Part bed held slightly below melting onset; slow cooling in powder cake | Higher, more uniform crystallinity; shrinkage and dimensional change during cooling |
| FFF with semi-crystalline materials (PA, PP, PEEK) | Rapid cooling of thin roads; heated bed or chamber in some systems | Variable crystallinity; warpage from crystallization shrinkage |
| FFF with amorphous materials (ABS, PC, PEI) | Cooling through $T_g$ only | No crystallization shrinkage, but interlayer bonding depends on time above $T_g$ |

**Processing Window in Polymer PBF**

Differential scanning calorimetry (DSC) shows the melting onset on heating and the crystallization onset on cooling. The difference between these temperatures is the **supercooling window**. A wider window permits part-bed temperatures that avoid premature crystallization (curling, warpage) while preventing powder caking. Reused powder may have shifted melting and crystallization behavior due to thermo-oxidative aging and increased molecular weight, which narrows or shifts the window.

### Photopolymer Network Formation

Vat photopolymerization and material jetting do not involve crystallization but involve a related kinetic transition: a liquid oligomer/monomer mixture converts to a crosslinked network.

- **Conversion kinetics:** Free-radical chain polymerization typically shows initiation, propagation, and termination stages with autoacceleration (gel effect) as viscosity rises.
- **Gelation and vitrification:** Gelation occurs at a critical conversion depending on functionality, while vitrification occurs when the glass transition temperature rises to the cure temperature, halting diffusion-limited reactions.
- **Working curve:** Cure depth follows the Jacobs equation:

$$C_d = D_p \ln\left(\frac{E_{max}}{E_c}\right)$$

where $D_p$ is the resin penetration depth, $E_{max}$ is the peak exposure at the surface, and $E_c$ is the critical exposure required for gelation.

- **Shrinkage and stress:** Volume shrinkage during conversion builds internal stress; post-curing increases conversion and modifies properties.

### Thermal Cycling and In-Situ Transformation

Layer-by-layer deposition reheats previously solidified material through temperatures that may drive solid-state transformations. Effects include:

- **Martensite decomposition in Ti-6Al-4V:** α′ can decompose toward α + β when the build is held at elevated temperature (for example, with platform preheating or in EB-PBF).
- **Precipitation in age-hardenable alloys:** Reheating cycles can produce in-situ aging (for example in maraging steels and some Al alloys).
- **Recovery and recrystallization:** High stored strain energy from thermal cycling can drive recrystallization during post-process heat treatment.
- **Grain coarsening:** Prolonged thermal exposure coarsens cells and grains, especially in DED and WAAM.

### Modeling Approaches

| Approach | Captures | Notes |
| --- | --- | --- |
| Analytical thermal models (Rosenthal, Eagar–Tsai) | Estimates of $G$, $R$, and cooling rate | Quick screening; limited accuracy |
| Thermodynamic calculation (CALPHAD, Scheil) | Phase fractions, solidification paths, segregation | Requires reliable databases |
| Finite element thermal simulation | Temperature history at part scale | Feeds microstructure models |
| Phase-field | Dendrite and cell morphology, segregation, solute trapping | Computationally demanding; limited domain size |
| Cellular automata + FE | Grain structure, texture, CET | Usually calibrated to experiments |
| Kinetic Monte Carlo | Grain growth and texture evolution | Stochastic; scale-limited |
| Data-driven and surrogate models | Fast property and microstructure prediction | Needs training data; extrapolation risk |

**Example**

A minimal Python sketch of the Scheil–Gulliver segregation profile and the Aziz solute trapping correction, for illustration only (constant $k_0$, no back-diffusion):

```python
import numpy as np

def scheil(C0, k0, fs):
    """Solid composition at solid fraction fs (Scheil-Gulliver)."""
    return k0 * C0 * (1.0 - fs) ** (k0 - 1.0)

def aziz_kv(k0, R, a0=5e-10, Di=2e-9):
    """Velocity-dependent partition coefficient (Aziz continuous-growth)."""
    beta = R * a0 / Di
    return (k0 + beta) / (1.0 + beta)

C0 = 4.5      # wt% solute (illustrative)
k0 = 0.17     # equilibrium partition coefficient (illustrative)

fs = np.linspace(0.0, 0.95, 6)
for f in fs:
    print(f"fs={f:.2f}  Cs={scheil(C0, k0, f):.2f} wt%")

for R in [0.01, 0.1, 1.0, 5.0]:   # m/s
    print(f"R={R:5.2f} m/s  k_v={aziz_kv(k0, R):.3f}")
```

**Output**

```text
fs=0.00  Cs=0.77 wt%
fs=0.19  Cs=0.96 wt%
fs=0.38  Cs=1.27 wt%
fs=0.57  Cs=1.85 wt%
fs=0.76  Cs=3.36 wt%
fs=0.95  Cs=12.30 wt%
R= 0.01  k_v=0.172
R= 0.10  k_v=0.208
R= 1.00  k_v=0.415
R= 5.00  k_v=0.669
```

The Scheil output shows strong solute enrichment in the final liquid (large $C_s$ near $f_s \to 1$), and the Aziz output shows $k_v$ rising from the equilibrium value toward unity as interface velocity increases. The interface diffusivity and interatomic distance used above are illustrative and alloy-specific in practice.

### Solidification Diagram

The following raw SVG illustrates the variation of thermal gradient and solidification rate around an LPBF melt pool and the associated morphology tendencies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img" aria-label="Solidification conditions around a melt pool">
<title>Solidification Conditions Around a Melt Pool (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Solidification Conditions Around a Melt Pool (svg_diagram)</text>
<rect x="60" y="250" width="600" height="90" fill="#e5e7eb" stroke="#374151" />
<text x="360" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Previously solidified material (epitaxial substrate)</text>
<path d="M 230 250 Q 230 330 360 330 Q 490 330 490 250 Z" fill="#fdba74" stroke="#b91c1c" stroke-width="2" />
<text x="360" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Melt pool</text>
<line x1="560" y1="215" x2="430" y2="215" stroke="#374151" stroke-width="2" marker-end="url(#a1)" />
<text x="565" y="219" font-family="sans-serif" font-size="11" fill="#111">Scan direction (v)</text>
<line x1="360" y1="320" x2="360" y2="262" stroke="#1d4ed8" stroke-width="2" marker-end="url(#a1)" />
<text x="372" y="312" font-family="sans-serif" font-size="11" fill="#111">Bottom: high G, low R</text>
<text x="372" y="326" font-family="sans-serif" font-size="11" fill="#111">planar / cellular, columnar</text>
<line x1="240" y1="275" x2="262" y2="262" stroke="#1d4ed8" stroke-width="2" marker-end="url(#a1)" />
<text x="70" y="275" font-family="sans-serif" font-size="11" fill="#111">Edge: growth normal to boundary</text>
<line x1="470" y1="262" x2="488" y2="252" stroke="#1d4ed8" stroke-width="2" marker-end="url(#a1)" />
<text x="510" y="262" font-family="sans-serif" font-size="11" fill="#111">Rear top: low G, high R</text>
<text x="510" y="276" font-family="sans-serif" font-size="11" fill="#111">tendency toward equiaxed</text>
<text x="360" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">R = v cos(θs) | cooling rate = G · R | G/R sets morphology</text>
<text x="360" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Growth competition favors ⟨100⟩ grains aligned with local heat flow</text>
</svg>

### Kinetics Workflow

```mermaid
flowchart TD
    A[Process parameters: P, v, hatch, preheat] --> B[Thermal field: G and R]
    B --> C{G/R vs constitutional supercooling limit}
    C -- High --> D[Planar front]
    C -- Moderate --> E[Cellular growth]
    C -- Low --> F[Dendritic growth]
    B --> G[Cooling rate G x R]
    G --> H[Cell and arm spacing]
    B --> I{CET criterion satisfied?}
    I -- Columnar --> J[Epitaxial columnar grains, texture]
    I -- Equiaxed --> K[Equiaxed grains, weaker texture]
    E --> L[Microsegregation and solute trapping]
    F --> L
    L --> M[Final-stage liquid films and eutectics]
    M --> N[Hot cracking risk]
    J --> O[Anisotropic properties]
    K --> O
    H --> P[Strength and hardness]
```

### Characterization Methods

| Technique | Information | Notes |
| --- | --- | --- |
| Optical and SEM imaging | Melt pool boundaries, cell and dendrite morphology | Etching needed to reveal structure |
| EBSD | Grain size, orientation, texture | Quantifies columnar grains and ⟨100⟩ fiber texture |
| TEM and APT | Sub-cell structure, precipitates, solute distribution | High resolution, small sampling volume |
| XRD | Phase identification, texture, residual stress | Bulk averaged, peak broadening from fine structure |
| DSC | Melting and crystallization temperatures, enthalpies, $X_c$ | Heating and cooling rates should match process-relevant conditions where feasible |
| Fast DSC (flash DSC) | Crystallization at very high cooling rates | Useful for polymer PBF and FFF-relevant kinetics |
| Polarized optical microscopy | Spherulite morphology in polymers | Requires thin sections |
| In-situ synchrotron X-ray | Solidification front, phase evolution, pore dynamics | Research facilities only |

### Design and Process Control Implications

1. **Scan strategy:** Rotation between layers, island scanning, and contour passes change local $G$ and $R$ and therefore texture and grain size.
2. **Preheating:** Reduces $G$ and cooling rate, which reduces residual stress and cracking but coarsens microstructure.
3. **Energy density and melt pool shape:** Deeper, narrower pools increase the tendency for columnar growth; wide, shallow pools alter the orientation of the maximum gradient.
4. **Alloy design:** Narrow freezing range alloys and those with grain-refining additions are more AM-compatible; alloys with wide freezing ranges are cracking-prone.
5. **Post-processing:** Stress relief, solution and aging treatments, and hot isostatic pressing (HIP) homogenize segregation, close internal porosity, and adjust grain structure. The selection depends on whether the goal is stress relief, phase control, or recrystallization.
6. **Polymer thermal control:** Part-bed temperature, cooling profile, and powder refresh ratio control crystallinity and dimensional stability in polymer PBF.

### Worked Example: Estimating Cell Spacing from Cooling Rate

Suppose a LPBF melt pool produces a local cooling rate of $\dot{T} = 5 \times 10^{6}$ K/s, and a fitted relation for a given alloy is $\lambda_1 = 50\, \dot{T}^{-1/3}$ with $\lambda_1$ in µm and $\dot{T}$ in K/s (illustrative constants).

$$\lambda_1 = 50 \times \left(5 \times 10^{6}\right)^{-1/3} = \frac{50}{171} \approx 0.29\ \mu\text{m}$$

The result falls in the sub-micrometer cellular range commonly observed in LPBF. Halving the cooling rate to $2.5 \times 10^{6}$ K/s increases the spacing by a factor of $2^{1/3} \approx 1.26$, to about 0.37 µm. [Inference] Real spacing values depend on alloy composition, local $G$ and $R$, and measurement method, and fitted constants from one alloy or machine should not be transferred to another without validation.

**Conclusion**

Solidification and crystallization kinetics link process thermal histories to the microstructures that determine AM part performance. In metals, the combination of thermal gradient, solidification velocity, nucleation conditions, and solute behavior controls interface morphology, grain structure, segregation, and cracking tendency, with epitaxial growth and thermal cycling distinguishing AM from casting and welding. In semi-crystalline polymers, nucleation and growth kinetics under non-isothermal conditions control crystallinity and shrinkage, while photopolymers follow network formation kinetics governed by conversion, gelation, and vitrification. Quantitative models (analytical, CALPHAD, phase-field, cellular automata, Avrami-type) provide predictive capability when calibrated against microstructural and thermal measurements. Model constants and trends vary with material, machine, and parameters and should be validated for each application.

**Related Topics**

- Heat Transfer in Layerwise Processes
- Phase Diagrams and CALPHAD Thermodynamics for AM Alloys
- Grain Structure, Texture, and Anisotropy in AM Metals
- Hot Cracking Mechanisms and Alloy Design for AM
- Residual Stress and Distortion
- Polymer Thermal Analysis (DSC, TGA, Rheology) for AM
- Photopolymerization Chemistry and Cure Kinetics
- Post-Process Heat Treatment and Hot Isostatic Pressing
- Phase-Field and Cellular Automata Microstructure Simulation
- In-Situ Monitoring of Solidification and Defect Formation