## Resin Formulation with Monomers, Oligomers, Diluents and Additives


### Overview

A vat photopolymerization resin is a liquid mixture that converts to a crosslinked solid when exposed to light of a suitable wavelength. Almost every commercial resin for stereolithography (SLA), digital light processing (DLP) and masked SLA (mSLA) is built from the same four component families:

1. **Oligomers**: medium-molecular-weight reactive chains that form the polymer backbone.
2. **Monomers (reactive diluents)**: small reactive molecules that lower viscosity and become part of the network.
3. **Photoinitiators (PIs)**: molecules that absorb light and generate the reactive species (free radicals or acid) that start polymerization.
4. **Additives**: light absorbers, inhibitors, pigments, fillers, surfactants, defoamers, toughening agents and so on, each tuning one property.

Formulation means balancing competing requirements: low viscosity for recoating versus high molecular weight for toughness, fast cure versus controlled cure depth, high crosslink density for stiffness versus brittleness and shrinkage stress.

**Key Points**

- Photopolymerization is a chain-growth reaction. Light creates initiating species, which add to reactive double bonds (acrylate, methacrylate) or ring-opening groups (epoxide, oxetane), forming a three-dimensional network.
- Oligomers largely determine the final mechanical properties. Monomers largely determine liquid-state viscosity and network density.
- The photoinitiator absorption spectrum must match the printer's light source (for example 365, 385, 405 nm).
- Light absorbers and inhibitors exist to control where polymerization happens, which sets print resolution and stability.
- Typical values quoted here vary by supplier and grade. Verify against the technical data sheet (TDS) and safety data sheet (SDS) of the actual raw materials.

(svg_diagram) of the four-component architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-labelledby="resinTitle">
<title id="resinTitle">Photopolymer Resin Composition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#f8f9fa" />
<text x="380" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Photopolymer Resin Composition (svg_diagram)</text>
<rect x="20" y="55" width="165" height="190" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="102" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Oligomers</text>
<text x="102" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1e40af">30–60 wt%</text>
<text x="102" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Polymer backbone</text>
<text x="102" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sets toughness, Tg,</text>
<text x="102" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">modulus, adhesion</text>
<text x="102" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Urethane / epoxy /</text>
<text x="102" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">polyester acrylates</text>
<rect x="205" y="55" width="165" height="190" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="287" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Reactive Diluents</text>
<text x="287" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#166534">20–60 wt%</text>
<text x="287" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Mono- and multi-</text>
<text x="287" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">functional monomers</text>
<text x="287" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Tune viscosity,</text>
<text x="287" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">crosslink density,</text>
<text x="287" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">shrinkage</text>
<rect x="390" y="55" width="165" height="190" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="472" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Photoinitiators</text>
<text x="472" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#854d0e">0.2–3 wt%</text>
<text x="472" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Absorb light and</text>
<text x="472" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">generate radicals</text>
<text x="472" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(or acid) to start</text>
<text x="472" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">chain growth</text>
<rect x="575" y="55" width="165" height="190" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="1.5" />
<text x="657" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Additives</text>
<text x="657" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#9d174d">0.01–5 wt%</text>
<text x="657" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Light absorbers,</text>
<text x="657" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">inhibitors, pigments,</text>
<text x="657" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">fillers, surfactants,</text>
<text x="657" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">defoamers</text>
<line x1="102" y1="245" x2="102" y2="298" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="287" y1="245" x2="287" y2="298" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="472" y1="245" x2="472" y2="298" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="657" y1="245" x2="657" y2="298" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="300" width="720" height="70" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="380" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Mixed liquid resin</text>
<text x="380" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Light exposure (about 365–460 nm) leads to a crosslinked polymer network</text>
</svg>

### Photopolymerization Fundamentals

#### Free-radical chain growth

Most vat photopolymer resins cure by free-radical polymerization of acrylate or methacrylate groups. The mechanism has four stages:

1. **Initiation**: the PI absorbs a photon and fragments (Type I) or abstracts hydrogen from a co-initiator (Type II), producing radicals that add to a C=C bond.
2. **Propagation**: the growing radical adds further C=C bonds. In multifunctional systems this builds branches and crosslinks.
3. **Termination**: radicals combine, disproportionate or become trapped in the increasingly rigid network.
4. **Inhibition**: dissolved oxygen scavenges radicals to form unreactive peroxy radicals. Added stabilizers do the same on purpose.

Under steady-state assumptions, the polymerization rate of a radical system is approximately:

$$R_p = k_p [M] \left(\frac{\Phi I_a}{k_t}\right)^{1/2}$$

where $k_p$ is the propagation rate constant, $[M]$ the reactive group concentration, $\Phi$ the initiation quantum yield, $I_a$ the absorbed light intensity (in mol photons per liter per second) and $k_t$ the termination rate constant. In densely crosslinked acrylates, termination becomes diffusion-limited and the ideal square-root dependence only holds approximately. Experimental rates often deviate from it.

#### Cationic ring-opening polymerization

Epoxides, oxetanes and vinyl ethers polymerize through photogenerated strong acids. Cationic cure has three characteristic features:

- It is not inhibited by oxygen.
- It is slower to start and sensitive to moisture and basic contaminants.
- It shows "dark cure" (continued reaction after light is removed) and typically lower shrinkage.

Hybrid resins combine acrylates and epoxides in an interpenetrating or hybrid network to trade off cure speed against shrinkage and toughness.

#### Gelation, vitrification and conversion

As conversion increases, the liquid passes a **gel point** (an infinite network forms) and later **vitrifies** (the glass transition temperature $T_g$ of the growing network rises to the cure temperature). Mobility then collapses and the reaction effectively stops with residual unreacted C=C groups, so final conversion in multifunctional acrylates is often well below 100%. Post-cure (additional light and heat after printing) raises conversion and properties.

### Oligomers

Oligomers are reactive prepolymers, typically 500–5000 g/mol, terminated with (meth)acrylate groups. They are usually viscous (thousands to hundreds of thousands of mPa·s at 25 °C) and cannot be used alone in a vat. They set the backbone chemistry and therefore most mechanical behavior.

| Oligomer class | Typical strengths | Typical drawbacks |
| --- | --- | --- |
| Aliphatic urethane (meth)acrylates | Toughness, flexibility, abrasion resistance, low yellowing; tunable by soft-segment choice | High viscosity from hydrogen bonding; can absorb water |
| Aromatic urethane acrylates | Fast cure, hardness, strength | Yellowing and weathering sensitivity |
| Epoxy acrylates (for example bisphenol-A based) | High modulus, hardness, chemical resistance, fast cure | Brittle; high viscosity; aromatic yellowing |
| Polyester acrylates | Can be low-viscosity, hard, good pigment wetting | Hydrolytic sensitivity depending on structure |
| Polyether acrylates (for example PEG-based) | Flexibility, hydrophilicity, low viscosity | Water uptake; lower strength |
| Silicone acrylates | Low surface energy, flexibility, oxygen permeability | Poor compatibility with many monomers; expensive |
| Polybutadiene (meth)acrylates | Hydrophobicity, low water uptake, elastomeric behavior | Odor, oxidative sensitivity, compatibility |
| Acrylic (acrylated acrylic) oligomers | Weatherability, adhesion, comparatively low shrinkage | Lower functionality; can lack toughness |
| Hyperbranched or dendritic acrylates | High functionality at relatively low viscosity, fast cure | Brittleness; high cost |
| Cycloaliphatic epoxides and oxetanes (cationic) | Low shrinkage, good accuracy, high stiffness | Slower cure; moisture sensitive; need cationic PI |

#### Design variables for oligomers

- **Functionality ($f$)**: the number of reactive groups per chain. Difunctional oligomers give a modest crosslink density. Higher $f$ gives stiffer, more brittle networks.
- **Molecular weight between reactive groups**: longer chains produce lower crosslink density, higher elongation and lower modulus. They also produce higher viscosity.
- **Soft-segment type**: polyether soft segments give flexibility and hydrophilicity. Polyester segments give strength with some hydrolytic risk. Polycarbonate segments give better hydrolytic and thermal stability. Polybutadiene segments give hydrophobicity.
- **Hard-segment content (urethane/urea)**: increases hydrogen bonding, strength and viscosity.

### Monomers and Reactive Diluents

Reactive diluents are low-molecular-weight (meth)acrylates that dissolve into the oligomer, lowering viscosity to the printable range, and then copolymerize into the network. Unlike inert solvents, they do not need to be removed.

#### Monofunctional monomers

Monofunctional monomers lower viscosity efficiently and extend chains without adding crosslinks, which tends to improve toughness and reduce shrinkage stress per unit mass. They give lower crosslink density and may reduce stiffness and heat resistance.

| Monomer | Abbreviation | Approx. molar mass (g/mol) | Typical role |
| --- | --- | --- | --- |
| Isobornyl acrylate | IBOA | 208.3 | Hardness, high $T_g$ contribution, low viscosity |
| Tetrahydrofurfuryl acrylate | THFA | 156.2 | Low viscosity, solvency, flexibility |
| 2-Phenoxyethyl acrylate | 2-PEA | 192.2 | Low viscosity, high refractive index, adhesion |
| Acryloylmorpholine | ACMO | 141.2 | Fast cure, hydrophilic, adhesion |
| Hydroxyethyl methacrylate | HEMA | 130.1 | Hydrophilicity, hydrogen bonding, slower cure |
| Lauryl acrylate | LA | 240.4 | Flexibility, hydrophobicity |
| 2-Ethylhexyl acrylate | 2-EHA | 184.3 | Flexibility, low $T_g$ |

#### Difunctional monomers

| Monomer | Abbreviation | Approx. molar mass (g/mol) | Notes |
| --- | --- | --- | --- |
| 1,6-Hexanediol diacrylate | HDDA | 226.3 | Very low viscosity, fast cure, notable skin irritant |
| Tripropylene glycol diacrylate | TPGDA | 300.3 | Moderate flexibility, low viscosity |
| Dipropylene glycol diacrylate | DPGDA | 242.3 | Low viscosity, fast cure |
| Neopentyl glycol diacrylate | NPGDA | 212.2 | Hardness, low viscosity |
| Poly(ethylene glycol) diacrylate | PEGDA (for example 400 g/mol) | about 508 (depends on grade) | Hydrophilic, flexible, water-absorbing |
| Ethoxylated bisphenol-A dimethacrylate | Bis-EMA type | grade-dependent | Stiffness, lower shrinkage, slower cure |

#### Tri- and higher-functional monomers

| Monomer | Abbreviation | Approx. molar mass (g/mol) | Notes |
| --- | --- | --- | --- |
| Trimethylolpropane triacrylate | TMPTA | 296.3 | High crosslink density, hardness, brittleness |
| Pentaerythritol triacrylate | PETA | about 298 | Fast cure; hydroxyl content raises viscosity |
| Ethoxylated TMPTA | TMP(EO)TA | grade-dependent | Lower shrinkage and brittleness than TMPTA |
| Dipentaerythritol hexaacrylate | DPHA | about 524 | Very high crosslink density, scratch resistance, high viscosity |

#### Acrylates versus methacrylates

- Acrylates are generally more reactive and cure faster. They are more often skin sensitizers and tend toward higher shrinkage rate and stress.
- Methacrylates cure slower, produce stiffer chains, shrink less per mole of group and are generally less irritating. They suit dental and some biocompatible-oriented formulations (which still require validated processing and regulatory testing).
- Methacrylate-heavy blends often require more PI or longer exposure.

#### Functionality and network structure

For a blend of reactive molecules, the number-average functionality is:

$$\bar{f} = \frac{\sum_i n_i f_i}{\sum_i n_i}$$

where $n_i$ is the moles and $f_i$ the number of reactive groups of component $i$. The reactive-group equivalent weight is $\text{EEW} = M/f$ for a single component, or the batch mass divided by total moles of reactive groups for a blend.

| Higher monomer functionality tends to... | Lower monomer functionality tends to... |
| --- | --- |
| Increase modulus, hardness, $T_g$, solvent resistance | Increase elongation, impact toughness |
| Speed gelation | Slow gelation, delay vitrification |
| Increase brittleness and shrinkage stress | Reduce brittleness and stress |
| Reduce ultimate conversion through early vitrification | Allow higher conversion |

**Note:** these are trends. Actual behavior depends on the interplay with the oligomer, light dose and temperature, and may vary.

### Photoinitiators

#### Selection logic

The PI must absorb at the printer's emission wavelength. Common light-source classes are about 365 nm (UV LED or older lasers), 385–405 nm (the dominant range for consumer and professional DLP/mSLA) and occasionally 450–470 nm (visible-light systems). Absorption at the source wavelength sets both cure speed and penetration depth.

| Photoinitiator | Type | Typical absorption character | Notes |
| --- | --- | --- | --- |
| TPO (diphenyl(2,4,6-trimethylbenzoyl)phosphine oxide) | I (radical) | Tail extends to about 400 nm | Popular for 385–405 nm; photobleaches; solid with limited solubility in some blends; regulatory scrutiny (see below) |
| TPO-L (ethyl phenyl(2,4,6-trimethylbenzoyl)phosphinate) | I | Somewhat shorter-wavelength than TPO | Liquid at room temperature, easy to dissolve; often used as an alternative to TPO |
| BAPO (phenylbis(2,4,6-trimethylbenzoyl)phosphine oxide) | I | Extends further into the visible (to about 440 nm) | Efficient at 405 nm and above, even at low loadings; can add yellow color; low solubility |
| 1-Hydroxycyclohexyl phenyl ketone | I | Short-wavelength UV | Low yellowing; poor at 385–405 nm |
| 2-Hydroxy-2-methylpropiophenone | I | Short-wavelength UV | Liquid; low yellowing; poor at 405 nm |
| Camphorquinone with amine synergist | II | Blue light (about 470 nm) | Used in visible-light, dental-type systems; amine odor and yellowing |
| Benzophenone or ITX with amine | II | UV-A (ITX reaches into longer UV-A) | Amine also reduces oxygen inhibition; migration and odor concerns |
| Triarylsulfonium or diaryliodonium salts | Cationic | Short UV; sensitizers extend range | Needed for epoxide/oxetane cure; anion type (for example hexafluorophosphate, hexafluoroantimonate) influences speed |

**Regulatory note:** TPO is classified as toxic for reproduction (category 1B) under EU CLP, and some jurisdictions restrict it in certain consumer applications. Always verify current regulations and SDS data for the markets in which a formulation will be sold or used.

#### Loading

Typical loadings range from about 0.2 to 3 wt% (many vat resins sit around 0.5–2 wt%). Trade-offs:

- **Too low**: slow cure, poor layer adhesion, strong oxygen inhibition effects and tacky surfaces.
- **Too high**: shallow cure depth (strong absorption at the surface), residual PI and fragments that can yellow, migrate or leach, and a risk of incomplete through-cure.
- **Photobleaching PIs** (such as TPO and BAPO) become more transparent as they are consumed, so light penetrates deeper as cure proceeds. This makes effective cure depth somewhat dose-dependent.

#### Oxygen inhibition

Dissolved oxygen reacts with initiating and propagating radicals to form peroxy radicals that do not propagate efficiently. The result is a tacky or uncured surface layer and an induction period before polymerization takes off. Common mitigations:

- Raise light intensity or PI concentration.
- Add amine synergists or thiols, which regenerate reactive radicals from peroxy radicals.
- Post-cure submerged in water or glycerin, or under inert gas.
- Use oxygen-permeable windows in certain continuous printing processes, which deliberately creates an uncured "dead zone" at the window.

### Additives

#### Light absorbers (cure-depth control)

UV/visible absorbers (dyes or pigments that absorb at the printing wavelength without generating radicals) shorten the penetration depth $D_p$. This confines cure to the intended layer and limits the "overcure" that smears small features, especially in the Z direction. Typical loadings are about 0.01–0.5 wt%. Examples include benzotriazole and benzoxazole-based absorbers and certain organic dyes. Legacy azo dyes such as Sudan I are less favored because of toxicological and regulatory concerns.

Too much absorber can cause under-cure at the layer base and weak interlayer bonding, so absorber loading must be tuned together with exposure.

#### Inhibitors and stabilizers

- **Phenolic inhibitors** (for example MEHQ, hydroquinone, BHT) trap radicals to prevent premature gelation in storage. Many commercial monomers arrive already stabilized with MEHQ at roughly 100–1000 ppm. Added stabilizer must be accounted for in the total.
- **Phenolic inhibitors such as MEHQ need dissolved oxygen to work efficiently**, so storing resin in a completely oxygen-free headspace can paradoxically reduce shelf stability.
- **Other stabilizers**: phenothiazine, nitroxide (TEMPO-type) and nitrosamine-type inhibitors are used in various systems [Inference: choice depends on supplier and application].
- **Effect on printing**: more inhibitor means longer induction time, higher critical exposure $E_c$ and a shallower cure depth for a given dose.
- **Thermal and light stabilizers**: hindered amine light stabilizers (HALS) and UV stabilizers improve long-term outdoor or color stability of printed parts, but may interact with the PI and should be tested.

#### Pigments and dyes

Pigments add color but also scatter and absorb light, shifting $D_p$ and $E_c$. Pigment dispersions require wetting and dispersing agents and must be milled and filtered to avoid agglomerates that clog or scatter. Dyes dissolve and absorb without scattering but can fade.

#### Fillers

Fillers raise stiffness, heat resistance, wear performance or enable ceramic and metal parts that are later debound and sintered. Examples include silica, alumina, zirconia, glass fiber and other mineral fillers.

Fillers increase viscosity and sedimentation risk, and they scatter light. For ceramic-loaded suspensions, a simplified Griffith–Halloran type relation describes the effective penetration depth:

$$D_p \approx \frac{2d}{3\,\phi\,Q}$$

where $d$ is the particle diameter, $\phi$ the solid volume fraction and $Q$ the scattering efficiency factor, which increases with the refractive-index contrast between particle and liquid. Matching refractive indices, selecting appropriate particle sizes and loading $\phi$ carefully extend $D_p$. This is a simplified model and real suspensions may deviate.

Dispersants are essential to hold high solid loadings (often 40–60 vol% in ceramic suspensions) at a printable viscosity.

#### Toughening and flexibilizing agents

- Elastomeric or long-chain oligomers (polyether, polybutadiene, aliphatic urethane).
- Core-shell rubber nanoparticles and other dispersed toughening phases.
- Thiol-ene chemistry, which delays gelation and yields more uniform networks with lower shrinkage stress.
- **Dual-cure systems**: a second thermally activated reaction (for example blocked isocyanate with polyol/amine, or epoxide with amine or anhydride) runs after printing. This produces tougher, more isotropic and often higher-performance parts.

#### Surface and processing additives

- **Surfactants and wetting agents**: improve pigment and filler wetting and substrate wetting.
- **Defoamers and air-release agents**: reduce trapped bubbles, which cause print defects. Excess defoamer can cause craters or reduced interlayer adhesion.
- **Adhesion promoters**: acid-functional monomers or silanes for improved bonding to filler or substrate.
- **Rheology modifiers**: fumed silica or similar agents for thixotropy in filled systems.
- **Plasticizers**: inert plasticizers can soften parts but may migrate out over time, so reactive flexibilizers are generally preferred.

### Quantitative Tools for Formulation

#### Beer–Lambert attenuation and the working curve

Light intensity decays with depth $z$ into the resin:

$$I(z) = I_0 e^{-z/D_p}$$

where $D_p$ is the **penetration depth** (the depth at which intensity falls to $1/e$ of its surface value). With a Napierian absorption coefficient $\alpha$ built from all absorbing species (PI, dyes, absorbers), $D_p = 1/\alpha$ and $\alpha = \ln(10)\sum_i \varepsilon_i c_i$, where $\varepsilon_i$ is the decadic molar absorptivity and $c_i$ the molar concentration of species $i$.

The **Jacobs working curve** relates cure depth $C_d$ to the exposure energy dose $E$ (in mJ/cm²):

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

where $E_c$ is the **critical exposure** below which no gel forms. Plotting $C_d$ against $\ln E$ gives a straight line with slope $D_p$ and an x-intercept at $\ln E_c$. Measuring $D_p$ and $E_c$ is the standard way to characterize and compare resins.

**Example**

Suppose a resin measures $D_p = 100\ \mu\text{m}$ and $E_c = 10\ \text{mJ/cm}^2$. At an exposure of $E = 50\ \text{mJ/cm}^2$:

$$C_d = 100\ \mu\text{m} \times \ln(5) \approx 161\ \mu\text{m}$$

For 50 µm layers, this means each exposure cures through roughly three layer thicknesses, which provides interlayer bonding but may also cause overcure. [Inference: a common rule of thumb is to target a cure depth of roughly 1.5–3 times the layer thickness, with the best value depending on the printer, resin and feature geometry.]

#### Viscosity of blends

A log-mixing (Arrhenius-type) rule gives a first estimate of the viscosity $\eta$ of a miscible liquid blend with weight fractions $w_i$:

$$\ln \eta = \sum_i w_i \ln \eta_i$$

This tends to be approximate. Strong hydrogen bonding, fillers and non-ideal mixing cause deviations, so always measure the real blend.

#### Glass transition estimate

The Fox equation approximates $T_g$ (in kelvin) for random copolymers:

$$\frac{1}{T_g} = \sum_i \frac{w_i}{T_{g,i}}$$

where $T_{g,i}$ is the homopolymer $T_g$ of component $i$. It is only a rough guide for crosslinked networks. Measure the real $T_g$ with dynamic mechanical analysis (DMA).

#### Crosslink density from the rubbery plateau

For a network above its $T_g$, the effective crosslink density $\nu_e$ (mol/m³) can be estimated from the storage modulus $E'$ in the rubbery plateau:

$$E' \approx 3\nu_e R T$$

where $R$ is the gas constant and $T$ is the absolute temperature. Heterogeneous acrylate networks and incomplete conversion make this an approximate estimate.

#### Shrinkage estimate

Polymerization converts van der Waals distances into covalent bonds, so volume shrinks in proportion to reacted double bonds. A commonly used approximation is about 20–23 cm³ of shrinkage per mole of reacted (meth)acrylate C=C. Volumetric shrinkage is then approximately:

$$\frac{\Delta V}{V_0} \approx \frac{p \cdot [C{=}C] \cdot \Delta v}{1}$$

where $p$ is the fractional conversion, $[C{=}C]$ the molar concentration of reactive groups per unit initial volume and $\Delta v$ the shrinkage per mole of reacted groups. This yields an upper-bound estimate. Real parts show lower effective shrinkage because gelation limits conversion and some stress is relieved.

### Worked Example: Rigid General-Purpose Resin

**Example**

A rigid, general-purpose 405 nm resin is formulated at 1 kg scale:

| Component | Role | wt% |
| --- | --- | --- |
| Aliphatic urethane diacrylate (about 1800 g/mol) | Oligomer backbone, toughness | 45.0 |
| Isobornyl acrylate (IBOA) | Monofunctional diluent, hardness | 26.0 |
| 1,6-Hexanediol diacrylate (HDDA) | Difunctional diluent | 15.0 |
| Trimethylolpropane triacrylate (TMPTA) | Trifunctional crosslinker | 12.0 |
| TPO | Photoinitiator | 1.5 |
| Visible-light absorber (for example benzoxazole type) | Cure-depth control | 0.3 |
| Pigment dispersion | Color | 0.2 |
| **Total** |  | **100.0** |

The script below calculates the reactive-group balance, mean functionality, equivalent weight, estimated viscosity and an upper-bound shrinkage estimate. Component viscosities are illustrative round numbers and should be replaced with supplier data.

```python
from math import log, exp

# name: (weight fraction, molar mass g/mol, functionality, viscosity mPa·s at 25 °C)
components = {
    "Aliphatic urethane diacrylate": (0.45, 1800.0, 2, 20000.0),
    "IBOA":                          (0.26,  208.3, 1,     9.0),
    "HDDA":                          (0.15,  226.3, 2,     8.0),
    "TMPTA":                         (0.12,  296.3, 3,   100.0),
}

batch_g = 1000.0      # 1 kg batch
density = 1.10        # g/cm3, assumed
dv_per_mol = 22.0     # cm3 shrinkage per mol reacted C=C, approximate

n_molecules = 0.0
n_groups = 0.0
for name, (w, mw, f, eta) in components.items():
    mass = w * batch_g
    n = mass / mw
    n_molecules += n
    n_groups += n * f
    print(f"{name}: {mass:.1f} g, {n:.3f} mol, {n * f:.3f} mol C=C")

f_avg = n_groups / n_molecules
eew = batch_g / n_groups

# Log-mixing viscosity over the four reactive components (weights renormalized)
w_total = sum(w for w, *_ in components.values())
ln_eta = sum((w / w_total) * log(eta) for w, _, _, eta in components.values())
eta_mix = exp(ln_eta)

volume_cm3 = batch_g / density
shrink_full = n_groups * dv_per_mol / volume_cm3 * 100
shrink_70 = 0.70 * shrink_full

print(f"Total C=C: {n_groups:.3f} mol/kg")
print(f"Mean functionality: {f_avg:.2f}")
print(f"C=C equivalent weight: {eew:.1f} g/eq")
print(f"Estimated viscosity: {eta_mix:.0f} mPa·s")
print(f"Shrinkage at 100% conversion: {shrink_full:.1f} %")
print(f"Shrinkage at 70% conversion: {shrink_70:.1f} %")
```

**Output**

```text
Aliphatic urethane diacrylate: 450.0 g, 0.250 mol, 0.500 mol C=C
IBOA: 260.0 g, 1.248 mol, 1.248 mol C=C
HDDA: 150.0 g, 0.663 mol, 1.326 mol C=C
TMPTA: 120.0 g, 0.405 mol, 1.215 mol C=C
Total C=C: 4.289 mol/kg
Mean functionality: 1.67
C=C equivalent weight: 233.2 g/eq
Estimated viscosity: 409 mPa·s
Shrinkage at 100% conversion: 10.4 %
Shrinkage at 70% conversion: 7.3 %
```

**Interpretation**

- The mean functionality of about 1.67 reflects a deliberate mix: a monofunctional diluent (IBOA) dilutes crosslink density, while TMPTA and HDDA provide network points.
- The estimated viscosity of about 400 mPa·s falls within a range often considered workable for many DLP and mSLA printers [Inference: acceptable viscosity depends on printer design, temperature and layer-recoating method]. Real measurements by cone-plate rheometer are required, since mixing rules are approximate.
- The shrinkage values are upper-bound estimates. Reducing TMPTA, replacing HDDA with a larger diluent, or increasing oligomer fraction would reduce reactive-group concentration and shrinkage.

### Formulation Development Workflow

```mermaid
flowchart TD
    A["Define target properties<br/>and printer light source"] --> B["Select oligomer class<br/>and molecular weight"]
    B --> C["Choose diluent blend<br/>mono and multifunctional"]
    C --> D{"Viscosity within<br/>printer window?"}
    D -- "No" --> C
    D -- "Yes" --> E["Select photoinitiator matched<br/>to wavelength, set loading"]
    E --> F["Add absorber, inhibitor,<br/>pigment, other additives"]
    F --> G["Measure working curve<br/>Dp and Ec"]
    G --> H{"Cure depth and<br/>resolution acceptable?"}
    H -- "No" --> F
    H -- "Yes" --> I["Print test geometries<br/>and post-cure"]
    I --> J["Mechanical, thermal,<br/>and dimensional testing"]
    J --> K{"Meets target<br/>specification?"}
    K -- "No" --> B
    K -- "Yes" --> L["Stability, safety and<br/>regulatory review"]
```

### Property Targets by Resin Type

| Resin type | Typical formulation strategy |
| --- | --- |
| Standard rigid | Aliphatic urethane or epoxy acrylate oligomer, IBOA and difunctional diluents, moderate TMPTA |
| Tough / engineering | Higher-molecular-weight urethane oligomers, more monofunctional monomers, possibly core-shell rubber or dual-cure network |
| Flexible / elastomeric | Long-chain polyether or polybutadiene urethane acrylates, low-$T_g$ monofunctional monomers (for example lauryl or 2-ethylhexyl acrylate), few crosslinkers |
| High temperature | High functionality and rigid monomers (for example DPHA, rigid cyclic acrylates), thermal post-cure, possible dual-cure |
| Castable (investment casting) | Formulated for clean burnout with low ash and controlled thermal expansion; resin selection driven by burnout behavior [Inference: specifics vary by foundry process] |
| Ceramic-filled | Low-viscosity base, dispersant, refractive-index-matched filler, enough PI to overcome scattering |
| Transparent | Low-absorbing PI and low pigment content, aliphatic oligomers, bubble control, optional low-level absorber for resolution |
| Biocompatible / dental | Methacrylate-rich systems with controlled residuals; requires validated post-processing and regulatory testing for the intended use |

### Characterization and Testing

| Property | Method |
| --- | --- |
| Liquid viscosity and temperature dependence | Cone-and-plate or parallel-plate rheometer at 25 °C and print temperature |
| Cure kinetics | Photo-DSC (differential scanning calorimetry) and photo-rheology (gel point under irradiation) |
| Degree of conversion | FTIR (the acrylate C=C band near 810 cm⁻¹ or 1636 cm⁻¹ relative to a reference such as the carbonyl band near 1720 cm⁻¹) |
| Penetration depth and critical exposure | Working-curve measurement (single-layer exposures at varied dose, measure cured thickness) |
| $T_g$ and crosslink density | DMA (tan δ peak and rubbery plateau modulus) |
| Tensile properties | ASTM D638 or ISO 527 on printed and post-cured specimens |
| Heat deflection temperature | ASTM D648 or ISO 75 |
| Shrinkage and accuracy | Density measurement before and after cure; dimensional comparison of printed parts |
| Shelf stability | Viscosity monitoring and gel-time checks over weeks to months, under light-protected storage at defined temperatures |
| Residual monomer / extractables | Extraction followed by chromatography (important for medical or food-contact work) |

### Troubleshooting Guide

| Symptom | Likely formulation cause | Possible adjustment |
| --- | --- | --- |
| Print does not adhere to build plate, soft layers | Under-exposure; PI too low; absorber too high; inhibitor too high | Raise exposure or PI, reduce absorber or inhibitor |
| Loss of fine Z detail, bloated features | $D_p$ too large (overcure) | Add or increase light absorber; reduce exposure |
| Layer delamination or cracking | High shrinkage stress; too much multifunctional monomer | Lower TMPTA/DPHA, add flexible oligomer, improve post-cure protocol |
| Brittle parts | Crosslink density too high, $T_g$ too high | More monofunctional monomer, higher-molecular-weight oligomer, toughener |
| Peel failures or suction issues | Viscosity too high or strong adhesion to window film | Lower viscosity (diluent, warming), tune exposure and lift settings |
| Yellowing | Aromatic oligomers, PI photoproducts, BAPO | Use aliphatic backbones, lower PI loading, try alternative PI, add UV stabilizer |
| Tacky surface after cure | Oxygen inhibition | Post-cure in water or inert gas, add amine synergist, raise intensity |
| Premature gelation in the bottle | Insufficient inhibitor, light exposure, oxygen-starved headspace | Raise inhibitor, store in opaque containers with a normal air headspace and moderate temperature |
| Sedimentation or color separation | Pigment/filler settling | Add dispersant or rheology modifier, mix before use |
| Bubbles in printed parts | Entrained air, foam | Add defoamer, degas, let resin rest |

**Note:** troubleshooting outcomes depend on the specific printer, resin and environment and may vary.

### Safety and Handling

- Many acrylates and methacrylates are skin and eye irritants and skin sensitizers. Sensitization is cumulative and can become permanent. Use gloves selected for acrylate resistance, change them promptly after contact, and follow the SDS for each raw material. Thin disposable gloves can be permeated by some monomers.
- Work with adequate ventilation, and avoid inhalation of vapors and mists.
- Store resin in opaque, closed containers away from heat and light, following supplier shelf-life guidance.
- Cure waste resin and contaminated wipes with light before disposal, and follow local regulations for chemical and photopolymer waste.
- Fine powders (fillers, some PIs) and nano-sized materials require respiratory and dust controls.
- Formulating for food-contact, medical or dental use carries regulatory obligations (such as biocompatibility testing and quality systems), which are beyond the scope of raw formulation.

**Conclusion**

Formulating a photopolymer resin is a multivariable balancing act. Oligomers establish the backbone and ultimate mechanical behavior. Monomers adjust viscosity, crosslink density and shrinkage. The photoinitiator must match the light source and be loaded to give adequate cure without excessive absorption. Absorbers, inhibitors and other additives fine-tune cure depth, stability and processing. Quantitative tools such as the working curve, mixing rules and functionality calculations narrow the search, but measured data on real resins and real printers should decide the final recipe.

**Related Topics**

- Photoinitiator photochemistry and absorption spectra matching for 365, 385 and 405 nm light sources
- Working curve measurement procedures and exposure calibration
- Oxygen inhibition and dead-zone effects in continuous vat printing
- Cationic and hybrid epoxy-acrylate resin systems
- Dual-cure and thermally post-cured photopolymer networks
- Ceramic and metal-filled photopolymer suspensions, debinding and sintering
- Thiol-ene and other low-shrinkage photopolymer chemistries
- Post-processing: washing, post-cure protocols and property development
- Rheology of photopolymer resins and recoating behavior
- Safety, regulatory and biocompatibility considerations for photopolymer resins