## Amorphous versus Semicrystalline Polymer Behavior


### Overview

Thermoplastic polymers solidify into one of two fundamental morphologies: **amorphous** (a disordered, glassy or rubbery arrangement of random-coil chains) or **semicrystalline** (ordered crystalline lamellae embedded in an amorphous matrix). This distinction is among the most consequential in polymer Additive Manufacturing (AM), because it governs thermal transitions, melt and solidification behavior, shrinkage and warpage, interlayer bonding, mechanical response, chemical resistance, optical appearance, and the process window for each technology.

- **Amorphous polymers** (ABS, PC, PS, PMMA, PETG, PEI/Ultem, PSU/PPSU, amorphous PLA) have a single primary thermal transition, the glass transition temperature $T_g$, and soften gradually.
- **Semicrystalline polymers** (PA6, PA11, PA12, PP, PE, POM, PEEK, PEKK, PLA in crystallizable grades, PET, PBT, TPU hard segments) have both $T_g$ (of the amorphous fraction) and a melting temperature $T_m$ (of the crystals), and they soften abruptly near $T_m$.

**Key Points**

- Crystals act as physical crosslinks and reinforcing filler: above $T_g$, a semicrystalline polymer retains much of its stiffness until near $T_m$, while an amorphous polymer loses stiffness by orders of magnitude.
- Crystallization is a **kinetic** process. The degree of crystallinity $X_c$ depends on cooling rate, nucleation, and thermal history, so the same resin can produce different morphologies in different AM processes or at different locations in one part.
- Crystallization contraction adds to thermal contraction, so semicrystalline polymers shrink and warp more than amorphous ones.
- Crystallinity ranges and property values in this document are typical orders of magnitude [Unverified] and depend on grade, processing history, and test method.

```mermaid
flowchart TD
    M["Molten thermoplastic"] --> Q{"Chain regularity and cooling rate"}
    Q -->|"Irregular chains or fast quench"| A["Amorphous glass<br/>single T_g, gradual softening"]
    Q -->|"Regular chains and adequate time<br/>between T_m and T_g"| S["Semicrystalline solid<br/>lamellae + amorphous phase<br/>T_g and T_m"]
    A --> A1["Low shrinkage, transparent,<br/>solvent stress cracking risk"]
    S --> S1["Higher shrinkage and warpage,<br/>opaque, chemical resistance,<br/>retained stiffness above T_g"]
```

---

### Molecular Basis of Crystallizability

A chain crystallizes only if it can pack into a regular three-dimensional lattice. Crystallizability is promoted by:

| Factor | Promotes crystallization | Suppresses crystallization |
| --- | --- | --- |
| Chain regularity | Linear, stereoregular (isotactic, syndiotactic) | Atactic, random copolymers, irregular branching |
| Side groups | Small or none (PE, POM) | Bulky (atactic PS, PMMA) |
| Backbone flexibility | Flexible enough to fold (aliphatic chains) | Very rigid or very bulky units that cannot fold |
| Intermolecular forces | Hydrogen bonds aligning chains (polyamides) | Weak, nondirectional interactions with irregular spacing |
| Copolymer content | Homopolymers, block copolymers with crystallizable blocks | Random comonomer units disrupt packing (PETG contains CHDM comonomer, making it amorphous) |
| Molecular weight | Moderate (mobility for ordering) | Very high (entanglement slows organization) |

**Examples:** Isotactic polypropylene crystallizes readily, whereas atactic polypropylene is amorphous and tacky. Polystyrene is atactic in commodity grades and therefore amorphous, whereas syndiotactic polystyrene is semicrystalline. PLA comprises stereoisomers: high-L-lactide content grades crystallize, while grades with significant D-lactide content remain amorphous.

---

### Structure of Semicrystalline Polymers

#### Hierarchy of Structure

```mermaid
flowchart LR
    C["Chain segments<br/>folded or extended"] --> L["Lamellae<br/>~5-20 nm thick crystals"]
    L --> St["Lamellar stacks<br/>alternating crystal and amorphous layers"]
    St --> Sp["Spherulites<br/>micrometer to hundreds of micrometers"]
    Sp --> B["Bulk part<br/>tie molecules connect lamellae"]
```

- **Lamellae:** Thin platelet crystals formed by chain folding. Lamellar thickness $l$ depends on undercooling, with thicker lamellae forming at lower undercooling (higher crystallization temperature).
- **Amorphous interlamellar layers:** Contain chain folds, cilia (dangling ends), loops, and **tie molecules** that bridge adjacent lamellae.
- **Spherulites:** Radially growing lamellar aggregates that impinge to fill space. Spherulite size is controlled by nucleation density: few nuclei yield large spherulites (brittle, hazy), many nuclei yield fine spherulites (tougher, clearer).
- **Tie molecules and entanglements:** Their density governs toughness, slow crack growth resistance, and fatigue. Low molecular weight and slow crystallization reduce tie-molecule density and embrittle the material.

#### Degree of Crystallinity

The mass fraction crystallinity from density or differential scanning calorimetry (DSC):

$$X_c=\frac{\rho_c(\rho-\rho_a)}{\rho(\rho_c-\rho_a)}\qquad\text{(density method)}$$



$$X_c=\frac{\Delta H_m-\Delta H_{cc}}{\Delta H_m^{0}\,w_p}\times100\%\qquad\text{(DSC method)}$$

where $\rho_c$ and $\rho_a$ are crystalline and amorphous densities, $\Delta H_m$ is the measured melting enthalpy, $\Delta H_{cc}$ is any cold-crystallization enthalpy observed on heating, $\Delta H_m^0$ is the enthalpy of fusion of a hypothetical 100% crystalline polymer, and $w_p$ is the polymer weight fraction (for filled grades).

**Example: Crystallinity of an FFF-Printed PEEK Part**

A printed PEEK sample shows $\Delta H_{cc}=18$ J/g (cold crystallization on heating) and $\Delta H_m=45$ J/g. With $\Delta H_m^0\approx130$ J/g for PEEK [Unverified literature value; values between roughly 130 and 140 J/g are reported]:

$$X_c=\frac{45-18}{130}\times100\%\approx20.8\%$$

**Output:** About 21% crystallinity, which is lower than typical values for well-annealed PEEK (around 30 to 35%). The presence of cold crystallization indicates the part was quenched faster than crystallization could complete during printing, so the sample remained partly amorphous as built [Inference]. Annealing above $T_g$ would raise $X_c$ and stiffness, at the cost of shrinkage.

#### Two-Phase and Three-Phase Models

The simplest description treats the material as crystalline plus amorphous. A refinement recognizes a **rigid amorphous fraction (RAF)**: amorphous chain segments constrained at crystal surfaces that do not devitrify at $T_g$ but mobilize at higher temperatures. The mobile amorphous fraction (MAF) follows:

$$X_{MAF}=1-X_c-X_{RAF}$$

The RAF helps explain why the heat capacity step at $T_g$ in semicrystalline polymers is smaller than a simple $(1-X_c)$ scaling predicts.

---

### Structure of Amorphous Polymers

Amorphous polymers adopt random-coil chain conformations with no long-range order. Flory's random-coil hypothesis holds that chain dimensions in the melt and glass approximate unperturbed dimensions, with mean-square end-to-end distance:

$$\langle R^2\rangle=C_\infty n\,l^2$$

where $n$ is the number of backbone bonds, $l$ the bond length, and $C_\infty$ the characteristic ratio (chain stiffness). Despite lacking long-range order, amorphous polymers may exhibit short-range local order and nodular or domain-like packing on the nanometer scale [Inference].

Below $T_g$, the amorphous glass is out of thermodynamic equilibrium and undergoes **physical aging**: slow densification and relaxation toward equilibrium, raising modulus and yield stress while reducing ductility and toughness over time.

---

### Thermal Transitions

#### Glass Transition

The glass transition is a kinetic transition in which cooperative segmental motion (involving roughly 10 to 50 backbone atoms) freezes on the experimental timescale. Observable effects at $T_g$ include:

- A step change in heat capacity (measured by DSC).
- A change in slope of specific volume versus temperature (increase in CTE above $T_g$, commonly about two to three times).
- A drop in storage modulus $E'$ and a peak in $\tan\delta$ (measured by DMA).

The **Fox equation** for $T_g$ of a compatible blend or copolymer with weight fractions $w_i$:

$$\frac{1}{T_g}=\frac{w_1}{T_{g,1}}+\frac{w_2}{T_{g,2}}$$

and the **Flory-Fox relation** for molecular weight dependence:

$$T_g=T_{g,\infty}-\frac{K_{FF}}{M_n}$$

Plasticizers, moisture, and low molecular weight species lower $T_g$. For example, moisture absorbed by polyamides acts as a plasticizer and can lower the effective $T_g$ substantially.

#### Melting of Crystals

Melting is a first-order thermodynamic transition characterized by a melting enthalpy. Because polymer crystals are small and imperfect, melting occurs over a range, and the observed melting temperature depends on lamellar thickness (Gibbs-Thomson):

$$T_m=T_m^0\left(1-\frac{2\sigma_e}{\Delta H_v\,l}\right)$$

where $T_m^0$ is the equilibrium melting temperature, $\sigma_e$ the fold-surface free energy, $\Delta H_v$ the volumetric enthalpy of fusion, and $l$ the lamellar thickness. Thicker lamellae (from slow crystallization or annealing) melt at higher temperatures. The **Hoffman-Weeks** analysis extrapolates measured $T_m$ versus crystallization temperature $T_c$ to $T_m=T_c$ to estimate $T_m^0$.

**Representative transition temperatures** [Unverified; grade dependent]:

| Polymer | Class | $T_g$ (°C) | $T_m$ (°C) |
| --- | --- | --- | --- |
| ABS | Amorphous | ~100 to 110 | none |
| PC | Amorphous | ~145 to 150 | none |
| PETG | Amorphous | ~75 to 85 | none |
| PEI (Ultem) | Amorphous | ~215 | none |
| PSU / PPSU | Amorphous | ~185 / ~220 | none |
| PLA (amorphous grade) | Amorphous | ~55 to 65 | none |
| PLA (crystallizable) | Semicrystalline | ~55 to 65 | ~150 to 175 |
| PA12 | Semicrystalline | ~40 to 50 | ~175 to 185 |
| PA6 | Semicrystalline | ~50 | ~220 |
| PP | Semicrystalline | ~-10 to 0 | ~160 to 170 |
| PEEK | Semicrystalline | ~143 | ~343 |
| PEKK | Semicrystalline | ~155 to 165 | ~305 to 360 (grade-dependent) |

#### Key Characteristic Temperatures for Process Design

| Polymer class | Temperature that governs processing | Safe service limit |
| --- | --- | --- |
| Amorphous | $T_g$ (softening); process well above $T_g$ with viscosity control | Well below $T_g$ (heat deflection temperature near $T_g$ minus a margin) |
| Semicrystalline | $T_m$ (melting) and crystallization onset $T_c$ on cooling | Can exceed $T_g$ and approach $T_m$ at reduced load, with creep limits |

---

### Thermomechanical Behavior

#### Modulus versus Temperature

```mermaid
flowchart LR
    G["Glassy region<br/>E ~ 1-4 GPa<br/>both classes"] --> T["Glass transition T_g<br/>amorphous: E drops 2-3 decades<br/>semicrystalline: drops ~1 decade, crystals retain stiffness"]
    T --> R["Rubbery plateau<br/>amorphous: narrow, flows soon after<br/>semicrystalline: extended plateau"]
    R --> F["Terminal flow / melt<br/>amorphous: viscous flow above T_g + ~50-100 K<br/>semicrystalline: abrupt at T_m"]
```

In DMA, an amorphous polymer shows a sharp drop in $E'$ at $T_g$, a short rubbery plateau whose extent depends on molecular weight and entanglement density, then flow. A semicrystalline polymer shows a smaller drop at $T_g$ (scaled by amorphous fraction) and retains a substantial modulus up to $T_m$, where it collapses abruptly.

An approximate mixing-rule view for the modulus of a semicrystalline polymer treats crystals as stiff inclusions in a softer matrix. For a simple parallel (Voigt) bound:

$$E\approx X_cE_c+(1-X_c)E_a$$

[Inference] The Voigt bound overestimates stiffness because stress transfer through tie molecules and lamellar orientation is imperfect, and actual behavior lies between the Voigt and Reuss (series) bounds, with lamellar orientation and morphology dominating.

**Heat deflection temperature (HDT):** For unfilled amorphous polymers, HDT is close to $T_g$. For unfilled semicrystalline polymers, HDT can be well below $T_m$ and depends on $X_c$; fiber reinforcement raises HDT substantially in semicrystalline grades (for example glass-filled PA, with HDT approaching the melting range), because the fibers and crystals together maintain stiffness above $T_g$ [Unverified for specific grades].

#### Yield, Drawing, and Toughness

- **Amorphous glassy polymers** often fail by **crazing** (formation of fibrillated voids bridged by load-bearing fibrils, leading to brittle fracture at low strain) or by shear yielding. Polystyrene crazes readily, PC yields in shear and is notably tough, and ABS toughness arises from rubber particle-induced crazing and shear banding.
- **Semicrystalline polymers** yield by crystal slip, lamellar fragmentation, and **cold drawing** (necking with chain alignment and fibrillar transformation), often with high elongation at break.
- **Environmental stress cracking (ESC):** Amorphous polymers are more susceptible because solvents penetrate the open amorphous structure and plasticize craze fibrils. Crystals in semicrystalline polymers act as impermeable barriers, increasing chemical resistance.

| Property | Amorphous | Semicrystalline |
| --- | --- | --- |
| Stiffness above $T_g$ | Low (falls sharply) | Retained (crystals) |
| Strength and modulus at room temperature | Good in glassy state | Good to excellent, increases with $X_c$ |
| Impact and toughness | Variable; brittle crazing or tough (PC) | Often tough above $T_g$; brittle if $X_c$ high and $T<T_g$ |
| Wear and fatigue resistance | Moderate | Generally better (lubricity, crystals) |
| Creep | Increases sharply near $T_g$ | Lower above $T_g$, but significant over long times |
| Chemical and solvent resistance | Lower (ESC) | Higher |
| Optical clarity | Transparent (if unfilled) | Translucent to opaque (light scattering at crystal boundaries) |
| Shrinkage | ~0.4 to 0.8% | ~1 to 3% or higher |
| Moisture uptake | Depends on chemistry | Crystals are impermeable; uptake occurs in the amorphous phase |

[Unverified] Values are illustrative and grade-dependent.

---

### Crystallization Kinetics

#### Nucleation and Growth

Crystallization proceeds through **nucleation** (primary: homogeneous or heterogeneous; secondary: surface nucleation on existing crystals) followed by **growth** of lamellae. The growth rate $G$ follows the Hoffman-Lauritzen expression:

$$G=G_0\exp\left[-\frac{U^*}{R(T_c-T_\infty)}\right]\exp\left[-\frac{K_g}{T_c\,\Delta T\,f}\right]$$

where $U^*$ is the activation energy for chain transport, $T_\infty=T_g-30$ K (a common approximation), $\Delta T=T_m^0-T_c$ is the undercooling, $f=2T_c/(T_m^0+T_c)$ is a correction factor, and $K_g$ is a nucleation constant. The first exponential (mobility) dominates near $T_g$, while the second (nucleation driving force) dominates near $T_m$, producing a **bell-shaped growth-rate curve** with a maximum at a temperature typically between $T_g$ and $T_m$ (roughly $0.8$ to $0.9\,T_m$ in kelvin, [Unverified]).

#### Overall Transformation Kinetics

Isothermal bulk crystallization follows the Avrami equation:

$$X(t)=1-\exp\left(-k\,t^{n}\right)$$

with rate constant $k$ and Avrami exponent $n$ (related to nucleation type and growth dimensionality). The half-time of crystallization:

$$t_{1/2}=\left(\frac{\ln2}{k}\right)^{1/n}$$

For non-isothermal AM cooling, the **Nakamura** model generalizes Avrami:

$$X(t)=1-\exp\left[-\left(\int_0^t K(T(\tau))\,d\tau\right)^{n}\right]$$

where $K(T)$ is a temperature-dependent rate parameter; the **Ozawa** and **Mo** methods analyze DSC cooling-rate series [Inference].

**Example: Half-Time of Crystallization**

For a polyamide with $k=0.05\ \mathrm{min^{-n}}$ and $n=2.5$ at a given isothermal temperature:

$$t_{1/2}=\left(\frac{0.693}{0.05}\right)^{1/2.5}=(13.86)^{0.4}=\exp[0.4\ln(13.86)]=\exp[0.4\times2.629]\approx2.86\ \text{min}$$

**Output:** Half-time of about 2.9 minutes. In AM, local cooling occurs over seconds to tens of seconds for extruded beads, so crystallization is often incomplete unless the chamber or bed is held at an optimal crystallization temperature. [Inference] In PBF-LB/P, the bed is held near the crystallization window so that material stays in the crystallization regime long enough to complete.

#### Cooling Rate and Morphology

| Cooling condition | Result |
| --- | --- |
| Very fast quench (below $T_g$ quickly) | Mostly amorphous; possible **cold crystallization** on reheating |
| Moderate cooling through the crystallization window | Partial crystallinity, small spherulites |
| Slow cooling or isothermal hold near the rate maximum | High $X_c$, thicker lamellae, larger spherulites |
| Annealing above $T_g$ | Raises $X_c$, perfects crystals, increases density and stiffness, causes shrinkage |

Nucleating agents raise nucleation density, shorten crystallization time, and refine spherulite size. Shear and extensional flow during extrusion can produce **flow-induced crystallization**, forming oriented shish-kebab structures that raise modulus and strength along the flow direction [Inference].

---

### Shrinkage and Warpage

Semicrystalline polymers exhibit greater shrinkage than amorphous polymers because crystalline regions are denser than amorphous regions. Total volumetric change on cooling includes thermal contraction plus crystallization contraction:

$$\left(\frac{\Delta V}{V}\right)_{cryst}\approx X_c\left(1-\frac{\rho_a}{\rho_c}\right)$$

**Example: Crystallization Contraction of PA12**

Assume $\rho_a=1.01$ g/cm³, $\rho_c=1.10$ g/cm³ [Unverified illustrative values], and $X_c=0.30$:

$$\left(\frac{\Delta V}{V}\right)_{cryst}\approx0.30\left(1-\frac{1.01}{1.10}\right)=0.30\times0.0818\approx0.0245$$

**Output:** About 2.5% volumetric contraction from crystallization alone, equivalent to roughly 0.8% linear shrinkage ($\approx\Delta V/3V$), in addition to thermal contraction. The figure reflects why semicrystalline parts need larger compensation factors and heated environments.

Amorphous polymers contract thermally from about $T_g$ downward (below $T_g$, the material becomes rigid enough to store stress). Their free thermal strain is approximately:

$$\varepsilon_{th}\approx\alpha\,(T_g-T_0)$$

Warpage arises from differential contraction and gradients in crystallinity, for instance between a hot interior and a cooler exterior, or between first and later layers. Consequently, amorphous polymers are comparatively forgiving, but they show high residual stress and sensitivity to ESC, while semicrystalline polymers require tighter thermal control.

---

### Process-Specific Behavior in AM

#### Material Extrusion (FFF/FDM)

| Aspect | Amorphous | Semicrystalline |
| --- | --- | --- |
| Bed and chamber | Bed near or slightly below $T_g$ (for ABS ~100 to 110 °C); heated chamber helps reduce warping | Heated bed and often heated chamber; for PEEK and PEKK, chamber and bed temperatures of order 100 to 250 °C [Unverified] to control crystallization |
| Nozzle temperature | Above $T_g$ with sufficient flow (ABS ~230 to 250 °C) | Above $T_m$ (PA12 ~250 to 270 °C; PEEK ~370 to 400 °C) |
| Solidification | Gradual stiffening on cooling through $T_g$ | Sharp solidification and crystallization exotherm near $T_c$ |
| Bonding | Good chain interdiffusion while above $T_g$; wide processing window | Bonding requires the interface to remain molten (above $T_m$ or $T_c$ onset) long enough; rapid crystallization can freeze a weak interface |
| Warpage | Moderate | High; countered by enclosure, slower cooling, brims |
| Mechanical result | Isotropic-ish, lower interlayer strength | Anisotropic; annealing can improve properties |

The interlayer healing relation (reptation-based):

$$D_h(t)=\left(\frac{t}{t_w(T)}\right)^{1/4}\le1$$

[Inference] In semicrystalline polymers, the effective welding time at the interface is truncated when crystallization begins, because crystal formation immobilizes chains. For amorphous polymers, it is truncated when temperature drops below $T_g$.

#### Polymer Powder Bed Fusion (PBF-LB/P)

PBF-LB/P relies strongly on semicrystalline polymers, particularly PA12 and PA11, because their sharp melting transition and supercooled melt region create a usable **sintering window**:

$$\Delta T_{window}=T_{m,onset}-T_{c,onset}$$

The bed is held inside this window: warm enough that powder is just below melt onset (so the laser adds a small energy increment), and above the crystallization onset of the already-melted material (so it stays molten until the layer is complete and does not curl).

```mermaid
flowchart TD
    B["Bed held between T_c onset and T_m onset"] --> L["Laser supplies energy to exceed T_m locally"]
    L --> Co["Coalescence of melted particles<br/>viscous flow"]
    Co --> Cool["Controlled cooling after build"]
    Cool --> Cr["Crystallization in the part cake"]
    Cr --> Out["Final part: semicrystalline, dimensionally stable when cooling is slow and uniform"]
    B -.-> W["Narrow window: premature crystallization causes curl and delamination"]
```

**Why amorphous polymers are difficult in PBF-LB/P:** Without a sharp melting point, they soften gradually, so the bed must be kept well below $T_g$ to avoid caking, yet the laser must raise the temperature far above $T_g$ for coalescence; the viscous flow of amorphous melts is also very high, which gives poor coalescence and porosity. Amorphous powders (PS, PC, PMMA) are therefore used mainly in low-density, investment-casting, or lost-pattern applications, where porosity is acceptable [Inference].

**Coalescence of semicrystalline particles:** Modeled by Frenkel-Eshelby viscous sintering with neck growth:

$$\frac{x}{a}=\sqrt{\frac{3\gamma}{2\eta_0a}\,t}$$

where $x$ is the neck radius, $a$ the particle radius, $\gamma$ the surface tension, and $\eta_0$ the zero-shear viscosity. High-molecular-weight or aged powder has higher $\eta_0$, which slows coalescence, leading to porosity and orange-peel surfaces.

#### Vat Photopolymerization and Jetting

Photopolymers form crosslinked networks and are thermosets rather than thermoplastics, so the amorphous versus semicrystalline distinction applies mainly to their crosslinked, amorphous networks. Crosslinked photopolymer networks are amorphous, with $T_g$ controlled by crosslink density. Semicrystalline behavior appears rarely in photopolymer AM, through crystallizable segments (for example polycaprolactone-based or certain urethane-acrylate resins) that provide shape-memory or thermally switchable stiffness [Inference].

---

### Mechanical Property Anisotropy and Orientation

Molecular orientation during flow (extrusion, recoating shear) aligns chains. In semicrystalline polymers, orientation also aligns lamellae, increasing modulus and strength along the flow direction. In amorphous polymers, frozen-in orientation relaxes upon heating above $T_g$, producing **shrinkage along the orientation direction** and distortion on annealing.

**Stress-strain behavior summary**

| Feature | Amorphous (glassy) | Semicrystalline |
| --- | --- | --- |
| Yield | Well-defined yield, often strain softening (from physical aging) | Yield with necking and cold drawing |
| Post-yield | Strain softening, then hardening (or brittle fracture via crazing) | Stable neck propagation, strain hardening by chain alignment |
| Ductility | Variable (PC high, PS low) | Often high above $T_g$ |
| Rate and temperature sensitivity | Strong near $T_g$ | Strong near $T_g$ and $T_m$ |

---

### Annealing and Post-Processing

| Treatment | Amorphous | Semicrystalline |
| --- | --- | --- |
| Annealing below $T_g$ | Relieves residual stress partially; physical aging raises yield stress and embrittles over long times | Mobile amorphous phase relaxes partially; mild property change |
| Annealing above $T_g$ | Relaxes stress and orientation; risks distortion and shrinkage; not constrained means loss of shape | Promotes cold crystallization and crystal perfection, raising $X_c$, stiffness, HDT, and chemical resistance; increases shrinkage |
| Solvent vapor smoothing | Effective (ABS with acetone vapor) | Often ineffective due to chemical resistance |
| Fixture during anneal | Recommended to maintain shape | Strongly recommended to limit warpage and shrinkage |

**Example: Annealing Shrinkage Estimate**

If annealing raises $X_c$ from 0.20 to 0.35 in a PEEK part with $\rho_a=1.26$ g/cm³ and $\rho_c=1.40$ g/cm³ [Unverified illustrative values]:

$$\Delta\left(\frac{\Delta V}{V}\right)\approx(0.35-0.20)\left(1-\frac{1.26}{1.40}\right)=0.15\times0.100=0.015$$

**Output:** About 1.5% additional volumetric shrinkage (roughly 0.5% linear), which must be accounted for in dimensional tolerances of annealed parts.

---

### Characterization Methods

| Technique | What it reveals | Distinguishing amorphous from semicrystalline |
| --- | --- | --- |
| DSC | $T_g$, $T_c$, $T_m$, $\Delta H_m$, $\Delta H_{cc}$ | Melting endotherm and crystallization exotherm appear only in semicrystalline samples; amorphous samples show only a $T_g$ step |
| Modulated DSC | Reversing vs non-reversing heat flow | Separates $T_g$ from enthalpic relaxation and cold crystallization |
| DMA | $E'$, $E''$, $\tan\delta$ vs $T$ | Magnitude of modulus drop at $T_g$; extended rubbery plateau in semicrystalline polymers |
| XRD / WAXS | Crystal structure, $X_c$ | Sharp Bragg peaks plus amorphous halo (semicrystalline) vs broad halo only (amorphous) |
| SAXS | Long period (lamellar stack spacing) | Periodic scattering peak from lamellar stacks |
| Polarized light microscopy | Spherulite morphology | Birefringent Maltese-cross spherulites vs featureless dark field |
| Density | Bulk density | Higher density implies higher crystallinity |
| FTIR / Raman | Conformational and crystallinity-sensitive bands | Crystalline bands appear or intensify |
| TMA / dilatometry | CTE, $T_g$, shrinkage | Change in CTE slope at $T_g$; shrinkage at crystallization |
| Optical clarity / haze | Light scattering | Transparent vs opaque |

**Example: Classifying a Sample from a DSC Run (Python)**

```python
import numpy as np

def classify_dsc(T, hf, mass_mg, beta_K_per_min, dHm0):
    """Crude classification of a DSC heating curve (heat flow in mW, endotherm up).
    Returns crystallinity estimate or a note for amorphous behavior.
    Intended for illustration; real analysis needs calibrated baselines."""
    beta = beta_K_per_min / 60.0                # K/s
    # Smooth and find the largest positive excursion over a linear baseline
    k = 15
    hf_s = np.convolve(hf, np.ones(k) / k, mode="same")
    base = np.linspace(hf_s[:50].mean(), hf_s[-50:].mean(), len(hf_s))
    excess = hf_s - base
    peak_idx = np.argmax(excess)
    # Treat a peak that is large relative to noise as a melting endotherm
    noise = excess[:100].std()
    if excess[peak_idx] < 8 * noise:
        return "No clear melting endotherm: behavior consistent with amorphous"
    area_mJ = np.trapz(np.clip(excess, 0, None), T) / beta
    dHm = area_mJ / mass_mg                     # J/g
    Xc = 100.0 * dHm / dHm0
    return f"Melting endotherm near {T[peak_idx]:.0f} C, dHm = {dHm:.1f} J/g, Xc ~ {Xc:.1f} %"

# Usage: classify_dsc(T, hf, mass_mg=10, beta_K_per_min=10, dHm0=209.3)
```

[Unverified] The heuristic threshold and baseline handling are illustrative. Cold crystallization exotherms must be subtracted from $\Delta H_m$ to avoid overestimating $X_c$ in quenched samples.

---

### Moisture, Aging, and Environmental Behavior

- **Moisture absorption** occurs in the amorphous phase; crystals are impermeable. Hygroscopic semicrystalline polymers (PA6, PA12, PA11, TPU) absorb water that plasticizes the amorphous phase, lowering $T_g$ and modulus, increasing ductility, and causing dimensional swelling. Polyamide water uptake and its dependence on $X_c$ can be approximated as proportional to the amorphous fraction:

$$M_{sat}\approx M_{sat,a}\,(1-X_c)$$

[Inference] This is a first-order approximation and ignores the RAF and crystal-surface effects.

- **Physical aging** affects glassy amorphous polymers and the amorphous phase of semicrystalline polymers below $T_g$: slow densification that increases stiffness and reduces toughness.
- **Thermal and thermo-oxidative aging** causes chain scission or crosslinking. In PBF-LB/P, aged recycled powder often shows increased molecular weight via solid-state post-condensation, raised melt viscosity, a shifted melting and crystallization behavior, and poor coalescence. Controlled refresh rates are used to maintain consistency.
- **Environmental stress cracking** occurs primarily in amorphous polymers (PC, PS, ABS) in contact with solvents, oils, and some cleaning agents, and is accelerated by residual stress.

---

### Comparative Summary

| Feature | Amorphous | Semicrystalline |
| --- | --- | --- |
| Morphology | Random coils | Lamellae and spherulites in amorphous matrix |
| Thermal transitions | $T_g$ | $T_g$ and $T_m$ (plus $T_c$ on cooling) |
| Softening | Gradual over a broad range | Sharp near $T_m$ |
| Processing window | Broad | Narrow (sintering window in PBF; chamber control in MEX) |
| Shrinkage | Low | High |
| Warpage | Moderate | High |
| Stiffness above $T_g$ | Low | Retained |
| Chemical resistance | Lower (ESC) | Higher |
| Optical | Transparent | Opaque or translucent |
| Toughness | Variable | Generally good above $T_g$ |
| Fatigue and wear | Moderate | Generally better |
| Interlayer bonding (melt AM) | Good while above $T_g$ | Sensitive to crystallization onset |
| Typical AM processes | FFF (ABS, PC, PETG, PEI), some PBF for casting patterns | PBF-LB/P (PA12, PA11, PP, TPU), FFF (PA, PP, PEEK, PEKK) |
| Annealing effect | Stress relief, orientation relaxation | Increases crystallinity, stiffness, HDT |

[Unverified] Descriptions are general trends with grade-specific exceptions.

---

### Material Selection Guidelines

1. **Dimensional accuracy and ease of printing:** Favor amorphous grades (ABS, PETG, PC blends) for large or geometrically demanding parts on open or modestly heated machines.
2. **Chemical resistance, fatigue, wear, and living hinges:** Favor semicrystalline grades (PA12, PP, POM-like materials) and plan for warpage compensation.
3. **High-temperature structural parts:** PEEK and PEKK (semicrystalline) retain stiffness above $T_g$, PEI and PPSU (amorphous) offer flame retardance and dimensional stability up to their $T_g$; select based on whether chemical resistance or isotropic dimensional control matters more.
4. **Transparency:** Amorphous grades (PC, PMMA-like, PETG) for clarity; semicrystalline grades will be translucent or opaque.
5. **Powder bed fusion:** Use semicrystalline polymers with a wide sintering window, and manage powder aging and moisture.
6. **Post-annealing:** Decide whether the crystallinity increase (and accompanying shrinkage) is worth the stiffness and thermal gain; use fixtures.
7. **Verify structure on the printed part** with DSC (crystallinity, cold crystallization), DMA ($T_g$ and modulus), and dimensional checks, because process history changes $X_c$ relative to datasheet values.

---

### Conclusion

Amorphous and semicrystalline polymers differ fundamentally in molecular organization: random-coil glasses softening over a range around $T_g$, versus crystalline lamellae in an amorphous matrix that provide a sharp melting point, retained stiffness above $T_g$, and higher chemical resistance at the cost of greater shrinkage, warpage, and process sensitivity. Because crystallization is kinetically controlled, AM thermal history directly sets crystallinity, morphology, and therefore mechanical and dimensional outcomes. Semicrystalline polymers dominate powder bed fusion thanks to a usable sintering window, while amorphous polymers dominate accessible filament extrusion thanks to a broad, forgiving softening range. Understanding transitions ($T_g$, $T_m$, $T_c$), crystallization kinetics (Avrami, Nakamura), and characterization (DSC, DMA, XRD) allows targeted process design, compensation, and post-processing for reliable polymer AM.

### Related Topics

- Polymer crystallization kinetics: Avrami, Nakamura, and Hoffman-Lauritzen models
- Sintering window design and powder aging in PBF-LB/P
- Interlayer healing and reptation in fused filament fabrication
- Glass transition physics, physical aging, and time-temperature superposition
- Heat deflection temperature and creep of printed polymers
- Fiber and filler effects on crystallization and shrinkage
- Nucleating agents and flow-induced crystallization
- Annealing strategies for PEEK, PEKK, and polyamides
- Environmental stress cracking and chemical compatibility of amorphous polymers
- DSC, DMA, and X-ray diffraction of printed polymer parts