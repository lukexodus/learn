## Polymer Structure Across Thermoplastics, Thermosets and Elastomers


### Overview

Polymers are macromolecules built from repeating units (monomers) joined by covalent bonds. Their properties are governed by **chain chemistry, molecular weight, architecture, crystallinity, and crosslinking**. In Additive Manufacturing (AM), polymer structure determines which process can be used (melt extrusion, powder bed fusion, vat photopolymerization, jetting), how the material solidifies, how layers bond, how much it shrinks and warps, and what final mechanical, thermal, and chemical performance the part achieves.

The three classical families are distinguished by how chains are connected:

- **Thermoplastics:** linear or branched chains held by secondary (physical) interactions; they soften on heating and can be re-melted and reshaped repeatedly.
- **Thermosets:** chains joined by a dense, permanent covalent network; they cure irreversibly and do not melt on reheating, degrading instead.
- **Elastomers:** lightly crosslinked (chemically or physically) networks of flexible chains with a glass transition well below service temperature; they undergo large, reversible deformation.

**Key Points**

- Structure controls **processing behavior** (viscosity, solidification mechanism) and **service properties** (modulus, strength, toughness, thermal resistance, chemical resistance).
- The dominant AM link to polymer structure is the transition from liquid or rubbery state to a load-bearing solid: **cooling and crystallization** (thermoplastics), **chemical network formation** (thermosets, photopolymers), or **physical or chemical crosslinking of a soft network** (elastomers).
- Interlayer strength in melt-based AM depends on **chain interdiffusion** across interfaces, which is a chain-structure and temperature-history phenomenon.
- Numerical values are typical orders of magnitude [Unverified] and depend on grade, processing, and test method.

```mermaid
flowchart TD
    P["Polymers"] --> TP["Thermoplastics<br/>linear/branched chains<br/>reprocessable"]
    P --> TS["Thermosets<br/>dense covalent network<br/>irreversible cure"]
    P --> EL["Elastomers<br/>light crosslinking<br/>reversible large strain"]
    TP --> AM["Amorphous<br/>(ABS, PC, PS)"]
    TP --> SC["Semi-crystalline<br/>(PA12, PP, PEEK)"]
    TS --> PH["Photopolymer resins<br/>(acrylate, epoxy)"]
    EL --> TPE["Thermoplastic elastomers<br/>(TPU, TPE)"]
    EL --> XE["Chemically crosslinked<br/>(silicone, photocurable rubbers)"]
```

---

### Molecular Fundamentals

#### Monomers, Repeat Units, and Degree of Polymerization

A polymer chain consists of $n$ repeat units. The **degree of polymerization** $DP$ and molecular weight $M$ relate as:

$$M=DP\times M_0$$

where $M_0$ is the repeat-unit molar mass. Typical engineering polymers have $M$ from roughly $10^4$ to $10^6$ g/mol [Unverified].

#### Molecular Weight Averages and Dispersity

Real polymers have a distribution of chain lengths. Common averages:

$$M_n=\frac{\sum N_iM_i}{\sum N_i},\qquad M_w=\frac{\sum N_iM_i^2}{\sum N_iM_i}$$

The **dispersity** (polydispersity index) is:

$$\text{Đ}=\frac{M_w}{M_n}\ge1$$

| Quantity | Sensitive to | Typical measurement |
| --- | --- | --- |
| $M_n$ | Short chains (colligative properties) | Osmometry, end-group analysis, GPC/SEC |
| $M_w$ | Long chains (melt viscosity, toughness) | Light scattering, GPC/SEC |
| Đ | Breadth of distribution | GPC/SEC |

**Example:** A sample has two fractions: 50 mol% at 20,000 g/mol and 50 mol% at 100,000 g/mol.

$$M_n=0.5(20{,}000)+0.5(100{,}000)=60{,}000$$



$$M_w=\frac{0.5(20{,}000)^2+0.5(100{,}000)^2}{0.5(20{,}000)+0.5(100{,}000)}=\frac{2\times10^8+5\times10^9}{60{,}000}\approx86{,}700$$



$$\text{Đ}=\frac{86{,}700}{60{,}000}\approx1.44$$

**Output:** $M_n=60{,}000$, $M_w\approx86{,}700$, Đ $\approx1.44$. Long chains dominate $M_w$, which is why melt viscosity and toughness track $M_w$.

**Molecular weight effects:**

- Above a critical molecular weight $M_c$ (the entanglement threshold), chains entangle and mechanical strength and melt viscosity rise sharply.
- Zero-shear melt viscosity scales approximately as:

$$\eta_0\propto\begin{cases}M_w & M_w<M_c\\ M_w^{3.4} & M_w>M_c\end{cases}$$

The 3.4 exponent is an empirical value for many linear polymers [Unverified for specific systems]. Consequently, small changes in $M_w$ (for example from thermal degradation or powder aging) produce large viscosity changes, affecting extrusion flow and coalescence in powder sintering.

#### Chain Architecture

| Architecture | Description | Consequence |
| --- | --- | --- |
| Linear | Unbranched backbone | Good packing, crystallizable (for regular chains) |
| Branched (short-chain) | Side groups or short branches | Lower crystallinity and density (e.g., LDPE vs HDPE) |
| Long-chain branched | Branches long enough to entangle | Strain hardening, higher melt strength |
| Star, comb, dendritic | Multi-arm or hyperbranched | Lower viscosity at equal $M_w$, tailored rheology |
| Crosslinked network | Chains joined by covalent bonds | No melt flow; swelling instead of dissolution |
| Block copolymer | Distinct segments covalently joined | Microphase separation (used in TPU, SBS) |

#### Tacticity and Copolymer Sequence

- **Tacticity** describes stereochemistry of side groups along the chain: isotactic, syndiotactic (ordered, crystallizable), and atactic (random, typically amorphous). Isotactic polypropylene is semi-crystalline while atactic polypropylene is amorphous and soft.
- **Copolymers** may be random, alternating, block, or graft. Sequence control tunes $T_g$, crystallinity, and phase behavior.

---

### Intermolecular Forces and Chain Conformation

#### Bonding Hierarchy

| Interaction | Strength (approximate) | Relevance |
| --- | --- | --- |
| Covalent backbone bonds | ~300 to 400 kJ/mol | Chain integrity; thermal degradation limit |
| Hydrogen bonding | ~10 to 40 kJ/mol | Polyamides, polyurethanes, PVA; raises $T_m$ and moisture uptake |
| Dipole-dipole | ~5 to 25 kJ/mol | Polar polymers (PVC, PMMA) |
| Van der Waals / dispersion | ~1 to 10 kJ/mol | Polyolefins, all polymers |
| Ionic | Variable | Ionomers |

[Unverified] Values are order-of-magnitude.

Thermoplastics rely on these secondary interactions and on entanglements, so they lose stiffness when thermal energy overcomes them. Thermosets rely on covalent crosslinks, so their stiffness persists to high temperature until chemical degradation.

#### Chain Conformation

An ideal flexible chain in a melt or theta solvent adopts a random coil. The mean-square end-to-end distance for a freely jointed chain of $N$ segments of length $b$:

$$\langle R^2\rangle=Nb^2$$

Real chains include a characteristic ratio $C_\infty$ to account for bond-angle and rotational restrictions:

$$\langle R^2\rangle=C_\infty nl^2$$

where $n$ is the number of backbone bonds and $l$ the bond length. Chain stiffness (large $C_\infty$, rigid aromatic rings) raises $T_g$ and $T_m$.

**Reptation and entanglement:** In entangled melts, chains move along a tube defined by neighbors (de Gennes reptation). The terminal relaxation (reptation) time scales as:

$$\tau_{rep}\propto M^{3}$$

[Unverified] Experimental exponents are often near 3.4. This relaxation time controls **interlayer healing** in melt AM, since bond strength develops as chains diffuse across the interface.

---

### Thermoplastics

#### Amorphous vs Semi-Crystalline

**Amorphous thermoplastics** (ABS, PS, PC, PMMA, PEI/Ultem, PSU) have random coil chains with no long-range order. They soften progressively above the glass transition temperature $T_g$, have a broad processing window, low and relatively isotropic shrinkage, and typically good transparency (when not filled or pigmented).

**Semi-crystalline thermoplastics** (PA6, PA11, PA12, PP, PE, POM, PEEK, PEKK, PLA in crystallizable grades, PET) contain ordered lamellar crystals embedded in an amorphous matrix. They show a sharp melting point $T_m$, higher chemical resistance, higher stiffness above $T_g$, greater shrinkage, and opacity (from light scattering at crystal boundaries).

| Property | Amorphous | Semi-crystalline |
| --- | --- | --- |
| Thermal transition | $T_g$ only | $T_g$ and $T_m$ |
| Softening | Gradual above $T_g$ | Abrupt near $T_m$ |
| Shrinkage | Low (~0.4 to 0.8%) | Higher (~1 to 3% or more) |
| Chemical resistance | Lower (solvent stress cracking) | Higher |
| Above-$T_g$ modulus | Drops sharply | Retained by crystals up to $T_m$ |
| Warpage tendency | Moderate | High (crystallization contraction) |
| Examples in AM | ABS, PC, PEI, PSU, PLA (amorphous) | PA12, PP, PEEK, PEKK, TPU (hard segment) |

[Unverified] Shrinkage ranges depend on grade and process.

#### Crystal Structure: Lamellae and Spherulites

Flexible chains fold back and forth to form thin lamellar crystals (thickness roughly 5 to 20 nm) separated by amorphous regions. Lamellae organize into radial **spherulites** with sizes from micrometers to hundreds of micrometers, containing tie molecules that link lamellae and carry load. Tie-molecule density and entanglement in the amorphous phase strongly affect toughness and fatigue.

The **degree of crystallinity** by weight from density or calorimetry:

$$X_c=\frac{\rho_c(\rho-\rho_a)}{\rho(\rho_c-\rho_a)}\quad(\text{density method}),\qquad X_c=\frac{\Delta H_m-\Delta H_{cc}}{\Delta H_m^0}\times100\%\quad(\text{DSC})$$

where $\rho_c$ and $\rho_a$ are crystalline and amorphous densities, $\Delta H_m$ is measured melting enthalpy, $\Delta H_{cc}$ is cold-crystallization enthalpy (if present), and $\Delta H_m^0$ is the enthalpy of a 100% crystalline sample. For filled polymers, $\Delta H_m$ should be normalized by the polymer weight fraction.

**Example (DSC crystallinity):** A PA12 printed sample shows $\Delta H_m=55$ J/g with no cold crystallization. Using $\Delta H_m^0\approx209.3$ J/g for PA12 [Unverified literature value; other values are reported]:

$$X_c=\frac{55}{209.3}\times100\%\approx26\%$$

**Output:** about 26% crystallinity, typical of rapidly cooled or laser-sintered PA12 [Inference; depends on thermal history].

#### Glass Transition and Melting

The **glass transition** $T_g$ is a kinetic (non-equilibrium) transition in the amorphous phase where segmental mobility (cooperative motion of chain segments of roughly 10 to 50 backbone atoms) freezes. Below $T_g$ the polymer is glassy and stiff (modulus of order 1 to 3 GPa); above $T_g$ it is rubbery or viscous.

The **Fox equation** estimates $T_g$ of a compatible blend or random copolymer with weight fractions $w_i$:

$$\frac{1}{T_g}=\frac{w_1}{T_{g,1}}+\frac{w_2}{T_{g,2}}$$

The **Flory-Fox relation** links $T_g$ to molecular weight (chain-end free volume):

$$T_g=T_{g,\infty}-\frac{K_{FF}}{M_n}$$

with $T_{g,\infty}$ the high-molecular-weight limit and $K_{FF}$ a material constant. Plasticizers, absorbed moisture, and low-molecular-weight species lower $T_g$; stiffer backbones, bulky side groups, and crosslinking raise it.

The **melting temperature** follows the thermodynamic relation:

$$T_m=\frac{\Delta H_u}{\Delta S_u}$$

where $\Delta H_u$ and $\Delta S_u$ are enthalpy and entropy of fusion per repeat unit. Stiff chains (low $\Delta S_u$) and strong interactions (high $\Delta H_u$) raise $T_m$. Lamellar thickness $l$ reduces the observed melting point (Gibbs-Thomson):

$$T_m=T_m^0\left(1-\frac{2\sigma_e}{\Delta H_v\,l}\right)$$

with fold-surface free energy $\sigma_e$ and volumetric enthalpy of fusion $\Delta H_v$.

**Representative transition temperatures (illustrative)** [Unverified]:

| Polymer | $T_g$ (°C) | $T_m$ (°C) | Type |
| --- | --- | --- | --- |
| PLA | ~55 to 65 | ~150 to 175 | Semi-crystalline (slow crystallizer) |
| ABS | ~100 to 110 | none | Amorphous |
| PC | ~145 to 150 | none | Amorphous |
| PETG | ~75 to 85 | none (typically) | Amorphous |
| PA12 | ~40 to 50 | ~175 to 185 | Semi-crystalline |
| PA6 | ~50 | ~220 | Semi-crystalline |
| PP | ~-10 to 0 | ~160 to 170 | Semi-crystalline |
| PEEK | ~143 | ~343 | Semi-crystalline |
| PEI (Ultem) | ~215 | none | Amorphous |
| TPU | below ~-20 (soft segment) | ~150 to 220 (hard domains) | Segmented |

#### Crystallization Kinetics

Isothermal crystallization follows the Avrami equation:

$$X(t)=1-\exp\left(-kt^{n}\right)$$

where $k$ is a rate constant and $n$ the Avrami exponent (reflecting nucleation and growth dimensionality, typically 1 to 4). For non-isothermal AM cooling, the **Nakamura** extension or **Ozawa** approach is used, since cooling rate changes during solidification [Inference].

The crystallization rate has a bell-shaped temperature dependence: it is slow near $T_m$ (low nucleation driving force) and near $T_g$ (low mobility), and maximal in between. Rapid quenching (as in FFF without a heated chamber or at small beads) suppresses crystallization, leaving lower crystallinity than in slowly cooled bulk parts.

```mermaid
flowchart LR
    M["Melt above T_m"] --> C["Cooling"]
    C --> N["Nucleation<br/>(driving force rises)"]
    N --> G["Lamellar growth<br/>spherulite formation"]
    G --> X["Semi-crystalline solid<br/>X_c set by cooling rate"]
    C --> Q["Fast quench below T_g"]
    Q --> A["Amorphous glass<br/>low X_c, possible cold crystallization on reheat"]
```

**AM implications of crystallization:**

- **Polymer powder bed fusion (PBF-LB/P):** The bed is held slightly below melt onset so that crystallization is slow and uniform. A narrow gap between melt onset and crystallization onset (sintering window) causes curling and warpage.
- **FFF of semi-crystalline polymers (PA, PP, PEEK):** Crystallization shrinkage adds to thermal contraction, demanding heated beds and chambers.
- **Post-annealing:** heating above $T_g$ raises crystallinity (cold crystallization), increasing stiffness and heat deflection temperature but inducing further shrinkage and distortion.

#### Viscoelasticity and Melt Behavior

Thermoplastic melts are shear-thinning and viscoelastic. The zero-shear viscosity depends on molecular weight (see above), and temperature dependence follows Arrhenius behavior well above $T_g$:

$$\eta(T)=\eta_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right]$$

or WLF near $T_g$:

$$\log_{10}a_T=-\frac{C_1(T-T_{ref})}{C_2+(T-T_{ref})}$$

Because AM thermal cycles are fast and non-isothermal, the time-temperature superposition framework supports estimation of relaxation and welding times.

#### Interlayer Bonding in Thermoplastic AM

Bond formation requires interdiffusion of chains across the interface while the temperature exceeds $T_g$ (amorphous) or melting range (semi-crystalline). In reptation theory, bond strength grows with the interdiffusion depth. A commonly used approximation for the healing degree:

$$D_h(t)=\left(\frac{t}{t_w(T)}\right)^{1/4}\le1$$

where $t_w$ is the welding time at temperature $T$. [Inference] The exponent arises from reptation scaling and is approximate in practice. Bond strength therefore increases with higher interface temperature and longer time above $T_g$ or $T_m$, and decreases for higher $M_w$ at the same temperature (slower diffusion).

---

### Thermosets

#### Network Formation

Thermosets form by irreversible chemical reactions (polymerization and crosslinking) of multifunctional monomers or oligomers. As conversion increases, molecular weight rises until a macroscopic network forms at the **gel point**. According to Flory-Stockmayer theory for step-growth of a monomer with average functionality $f$, the critical conversion for gelation is:

$$p_c=\frac{1}{f-1}$$

for an idealized stoichiometric system (more generally $p_c=1/\sqrt{r(f_A-1)(f_B-1)}$ for unbalanced A-A/B-B systems with stoichiometric ratio $r$).

**Example:** A trifunctional monomer ($f=3$) gels at:

$$p_c=\frac{1}{3-1}=0.5$$

**Output:** gelation occurs at 50% conversion in the idealized case. Real systems gel later because of intramolecular cyclization and unequal reactivity [Inference].

At the gel point, viscosity diverges and the material transitions from liquid to a solid-like network; beyond this point, the **sol fraction** (unattached chains) declines as conversion approaches completion. Vitrification can occur when the evolving $T_g$ of the network rises to the cure temperature, which stops reaction diffusion-limited, leaving incomplete conversion unless post-cure at higher temperature is used.

#### Crosslink Density and Properties

The **crosslink density** $\nu_e$ (moles of network strands per volume) relates to molecular weight between crosslinks $M_c$:

$$\nu_e=\frac{\rho}{M_c}$$

Increasing crosslink density:

- Raises $T_g$ (DiBenedetto relation):

$$\frac{T_g-T_{g0}}{T_{g\infty}-T_{g0}}=\frac{\lambda x}{1-(1-\lambda)x}$$

where $T_{g0}$ is the uncrosslinked $T_g$, $T_{g\infty}$ the fully crosslinked $T_g$, $x$ is the crosslink conversion, and $\lambda$ a fitting parameter.

- Increases modulus (especially rubbery-plateau modulus) and solvent resistance.
- Decreases elongation at break and toughness (more brittle).
- Increases cure shrinkage (more bonds formed per volume).

The **rubbery plateau modulus** above $T_g$ is related to crosslink density by rubber elasticity theory:

$$E\approx3\nu_eRT$$

(for an ideal network; $G=\nu_eRT$ is the shear modulus). This enables estimating crosslink density from dynamic mechanical analysis above $T_g$.

**Example:** A cured resin shows a rubbery plateau modulus $E'=15$ MPa at $T=453$ K (180 °C).

$$\nu_e=\frac{E'}{3RT}=\frac{15\times10^{6}}{3(8.314)(453)}\approx1.33\times10^{3}\ \mathrm{mol/m^3}$$

**Output:** $\nu_e\approx1.3\times10^{3}$ mol/m$^3$, and with $\rho\approx1100$ kg/m$^3$, $M_c=\rho/\nu_e\approx0.83$ kg/mol (about 830 g/mol). [Inference] Real networks deviate from ideal behavior because of entanglements and network defects, so this is an estimate.

#### Common Thermoset Chemistries in AM

| Chemistry | Cure mechanism | AM use | Characteristics |
| --- | --- | --- | --- |
| Acrylates / methacrylates | Free-radical chain-growth photopolymerization | SLA, DLP, PolyJet, LCD | Fast cure, high shrinkage, oxygen inhibition, often brittle |
| Epoxides (cationic) | Cationic ring-opening photopolymerization | SLA, DLP | Lower shrinkage, better dimensional accuracy, moisture sensitivity |
| Hybrid acrylate-epoxy (dual-cure) | Radical plus cationic | SLA and DLP | Combined speed and toughness |
| Thiol-ene | Step-growth radical | Research and some resins | Lower shrinkage, uniform networks, reduced oxygen inhibition |
| Polyurethane (dual-cure) | Photocure followed by thermal cure | Carbon DLS-type, high-performance parts | Two-stage network, tunable elastomeric to rigid |
| Epoxy (amine cure) | Thermal step-growth | Direct ink writing, composites | High strength and thermal resistance |
| Silicones (addition cure, platinum) | Hydrosilylation | DIW, jetting of elastomers | Elastomeric thermoset |
| Polyimides, cyanate esters, benzoxazines | Thermal cure | High-temperature research and DIW | High $T_g$ and thermal stability |
| Phenolics | Condensation | Sand binders, carbon precursors | Char yield |

#### Photopolymerization Kinetics

For free-radical photopolymerization, the polymerization rate is:

$$R_p=k_p[M]\sqrt{\frac{\phi\,I_a}{k_t}}$$

where $k_p$ and $k_t$ are propagation and termination rate constants, $[M]$ is monomer concentration, $\phi$ is initiation quantum yield, and $I_a$ is absorbed light intensity. Cure depth follows the Jacobs working curve:

$$C_d=D_p\ln\left(\frac{E}{E_c}\right)$$

where $D_p$ is the penetration depth, $E$ the exposure (energy per area), and $E_c$ the critical exposure for gelation. Network structure therefore depends on light dose, photoinitiator concentration, and temperature.

**Example: Cure Depth**

With $D_p=120\ \mu\mathrm{m}$, $E_c=10\ \mathrm{mJ/cm^2}$, and an exposure $E=40\ \mathrm{mJ/cm^2}$:

$$C_d=120\ln(4)=120\times1.386\approx166\ \mu\mathrm{m}$$

**Output:** about 166 µm of cure depth, sufficient to bond a 50 to 100 µm layer to the previous one (overcure beyond the layer thickness ensures interlayer adhesion).

#### Cure Shrinkage and Stress

Polymerization replaces van der Waals spacings with shorter covalent bonds, so volume contracts:

$$\left(\frac{\Delta V}{V}\right)_{cure}\approx\Delta V_{bond}\cdot\phi_{reactive}\cdot C$$

where $C$ is conversion and $\phi_{reactive}$ the concentration of reactive groups. Acrylates commonly show shrinkage of several percent by volume, epoxies lower [Unverified; resin-dependent]. Stress develops after gelation and leads to curl and residual stress in printed parts.

#### Thermal Behavior and Degradation

Thermosets do not melt. At elevated temperature they soften modestly at $T_g$ (modulus drops by one to three orders of magnitude) and then degrade (char, oxidize, or depolymerize) at higher temperature. Reprocessing is not possible by remelting, although **vitrimers** (covalent adaptable networks with associative exchange reactions) enable network rearrangement and reprocessing above a topology-freezing temperature $T_v$ and are an emerging research direction in AM [Inference].

---

### Elastomers

#### Network Structure and Rubber Elasticity

Elastomers are amorphous networks of flexible chains with $T_g$ well below ambient temperature and a low crosslink density, so chains between crosslinks can extend substantially. Elasticity is **entropic**: stretching reduces the number of chain conformations, and retraction is driven by entropy increase. The classical **neo-Hookean** (affine network) stress-strain relation in uniaxial extension with stretch ratio $\lambda$:

$$\sigma=G\left(\lambda-\frac{1}{\lambda^2}\right),\qquad G=\nu_eRT$$

where $\sigma$ is nominal stress (for incompressible material) and $G$ is the shear modulus. The modulus increases with temperature (unlike glassy or crystalline solids), a hallmark of entropic elasticity. Extended models include Mooney-Rivlin, Ogden, and Arruda-Boyce for large strains and strain stiffening near the limit of chain extensibility.

**Example:** An elastomer with $\nu_e=200$ mol/m$^3$ at $T=298$ K:

$$G=\nu_eRT=200\times8.314\times298\approx0.50\ \mathrm{MPa}$$



$$E\approx3G\approx1.5\ \mathrm{MPa}$$

**Output:** a shear modulus near 0.5 MPa and Young's modulus about 1.5 MPa, which is typical of soft silicone or lightly crosslinked rubber.

Elastomers are often nearly **incompressible** ($\nu\approx0.5$), which matters for lattice design, sealing, and FE modeling (hybrid formulations or hyperelastic models are required).

#### Classes of Elastomers Relevant to AM

| Class | Structure | AM processes | Notes |
| --- | --- | --- | --- |
| Thermoplastic polyurethane (TPU) | Segmented block copolymer: hard (urethane, crystalline or H-bonded) and soft (polyether or polyester) domains | FFF, PBF-LB/P, MJF | Physical crosslinking; re-meltable; wide hardness range (~60A to 80D) |
| Thermoplastic elastomers (TPE, TPC, TPA, SBS/SEBS) | Hard end blocks and soft midblocks | FFF, PBF | Reprocessable, often lower temperature capability |
| Silicone (PDMS) | Chemically crosslinked Si-O backbone | DIW, jetting, some vat | Very low $T_g$ (~-120 °C), biocompatible, high temperature stability |
| Photocurable elastomers | Low-$T_g$ acrylate or urethane-acrylate networks | SLA, DLP, PolyJet | Elastomeric thermosets; tear strength often limited |
| Natural and synthetic rubbers (NR, SBR, EPDM, nitrile) | Sulfur or peroxide vulcanized | Mostly conventional; emerging AM | Vulcanization difficult in standard AM |

#### Microphase Separation in Thermoplastic Elastomers

In segmented and block copolymers, thermodynamic incompatibility of hard and soft blocks drives **microphase separation** into nanoscale domains (spheres, cylinders, lamellae) rather than macroscopic phase separation, because blocks are covalently connected. The Flory-Huggins interaction parameter $\chi$ and total degree of polymerization $N$ determine segregation:

$$\chi N\gtrsim10.5\quad(\text{for symmetric diblock, order-disorder transition})$$

[Unverified for segmented multi-block systems, which have more complex phase behavior.] Hard domains act as **physical crosslinks** and filler, while soft domains provide elasticity. Above the hard-domain melting or softening temperature, the material flows (thermoplastic processing), and on cooling domains reform, recovering elastomeric properties. The hardness (Shore) depends on hard-segment weight fraction.

#### Mechanical Phenomena in Elastomers

- **Hysteresis and Mullins effect:** energy dissipation in the first stretching cycle from network rearrangement and filler-matrix breakdown; later cycles follow a softened stress-strain path.
- **Viscoelastic damping:** loss tangent $\tan\delta=E''/E'$ peaks near $T_g$, and damping varies with frequency.
- **Compression set and stress relaxation:** permanent deformation after sustained compression, significant in seals and gaskets; related to network breakdown and physical creep.
- **Strain-induced crystallization** in some rubbers (NR) gives high strength and tear resistance.
- **Tear strength and crack growth:** governed by the tearing energy $T=-\partial U/\partial A$ (Rivlin-Thomas); printed interlayer weak planes reduce tear resistance.

#### AM Implications for Elastomers

- **FFF of TPU:** flexible filament can buckle in Bowden systems, so direct-drive extruders and slow speeds are preferred. Bead-to-bead bonding is usually good because chains are mobile.
- **PBF-LB/P of TPU and TPE:** powder aging and moisture influence coalescence; high elasticity requires full coalescence, and porosity lowers fatigue and tear resistance.
- **Vat photopolymerization of elastomeric resins:** low-$T_g$ networks require careful cure control; viscosity and oxygen inhibition strongly influence success. Dual-cure systems offer improved toughness.
- **Lattices and architected structures:** elastomers enable soft lattices with tunable compressive stiffness; hyperelastic modeling is required.

---

### Comparative Summary

```mermaid
flowchart TD
    S["Connectivity of chains"] --> T1["Physical interactions only<br/>entanglements, crystals"]
    S --> T2["Dense covalent crosslinks"]
    S --> T3["Light crosslinks<br/>(chemical or physical domains)"]
    T1 --> R1["Thermoplastic<br/>melts and re-solidifies"]
    T2 --> R2["Thermoset<br/>does not melt, degrades"]
    T3 --> R3["Elastomer<br/>large reversible strain"]
    R1 --> A1["AM: MEX, PBF-LB/P"]
    R2 --> A2["AM: VPP, material jetting, DIW"]
    R3 --> A3["AM: TPU via MEX/PBF, silicone via DIW"]
```

| Attribute | Thermoplastic | Thermoset | Elastomer |
| --- | --- | --- | --- |
| Chain connectivity | Physical (entanglement, crystals, H-bonds) | Dense covalent network | Sparse covalent or physical crosslinks |
| Reprocessable by heat | Yes | No (degrades) | Thermoplastic elastomers yes; chemically crosslinked no |
| Response to heating | Softens at $T_g$ or melts at $T_m$ | Softens at $T_g$, then decomposes | Modulus rises slightly with $T$ (entropic); degrades at high $T$ |
| Solvent response | Dissolves (if not too crystalline) or stress cracks | Swells, does not dissolve | Swells |
| Typical modulus (room temperature) | ~1 to 4 GPa (glassy or semi-crystalline) | ~1 to 4 GPa (high crosslink), lower for flexible resins | ~1 to 100 MPa |
| Elongation at break | Variable (2% to over 500%) | Low (1% to 10%) typical for rigid resins | High (100% to over 1000%) |
| AM solidification | Cooling, crystallization, coalescence | Photopolymerization or thermal cure | Cooling (TPE), cure (silicone), or photocure |
| Key AM defect | Warpage, weak interlayer bonding | Cure shrinkage, brittleness, post-cure distortion | Buckling (filament), poor tear strength, porosity |
| Recyclability | Good (with degradation limits) | Difficult | Thermoplastic elastomers good; crosslinked difficult |

[Unverified] Property ranges are illustrative and grade-dependent.

---

### Characterization Techniques

| Technique | Measures | Structural information |
| --- | --- | --- |
| DSC | $T_g$, $T_m$, $T_c$, $\Delta H$, cure exotherm | Crystallinity, cure degree, sintering window |
| TGA | Mass loss vs temperature | Thermal stability, filler content, moisture |
| DMA | Storage and loss moduli, $\tan\delta$ vs $T$ or frequency | $T_g$, crosslink density, damping |
| Rheometry (oscillatory and rotational) | Viscosity, $G'$, $G''$, gel point | Processing window, cure kinetics, molecular weight effects |
| GPC/SEC | $M_n$, $M_w$, Đ | Molecular weight distribution, degradation |
| FTIR / Raman | Functional groups | Conversion of reactive groups, oxidation, chemistry identification |
| XRD / WAXS / SAXS | Crystal structure, long period, crystallinity | Crystal form (e.g., $\alpha$ vs $\gamma$ in PA12), lamellar spacing |
| NMR | Chain microstructure, tacticity, crosslink structure | Composition and sequence |
| Swelling test (Flory-Rehner) | Equilibrium swelling ratio | Crosslink density of networks |
| Polarized light microscopy | Spherulite morphology | Crystal texture |
| TMA and dilatometry | CTE, $T_g$, shrinkage | Dimensional behavior |
| Density (gradient or pycnometry) | Bulk density | Crystallinity and porosity |

The **Flory-Rehner** equation for swollen networks estimates crosslink density from the polymer volume fraction $\phi_2$ in the swollen state:

$$-\left[\ln(1-\phi_2)+\phi_2+\chi\phi_2^2\right]=V_1\nu_e\left(\phi_2^{1/3}-\frac{\phi_2}{2}\right)$$

with solvent molar volume $V_1$ and polymer-solvent interaction parameter $\chi$.

**Example: Identifying Thermal Transitions with Python (DSC curve processing)**

```python
import numpy as np

# Illustrative DSC heating curve: temperature (C), heat flow (mW, endo up)
T = np.linspace(20, 220, 2001)
# Synthetic baseline plus a melting peak near 178 C (for demonstration only)
baseline = 0.1 * (T - 20) / 200
peak = 8.0 * np.exp(-0.5 * ((T - 178.0) / 4.0) ** 2)
hf = baseline + peak

mass_mg = 10.0
beta = 10.0 / 60.0                      # heating rate, K/s

# Linear baseline under the peak between 160 and 195 C
mask = (T > 160) & (T < 195)
base_line = np.interp(T[mask], [160, 195],
                      [hf[T >= 160][0], hf[T <= 195][-1]])
# Enthalpy: integrate heat flow (mW = mJ/s) over time (dt = dT/beta)
area_mJ = np.trapz(hf[mask] - base_line, T[mask]) / beta
dHm = area_mJ / mass_mg                 # mJ/mg = J/g

dHm0 = 209.3                            # J/g (literature value for 100% crystalline PA12)
Xc = 100.0 * dHm / dHm0
print(f"Melting enthalpy = {dHm:.1f} J/g, crystallinity = {Xc:.1f} %")
```

[Unverified] The curve is synthetic; real analysis requires calibrated instrument data, consistent baselines, and verification of $\Delta H_m^0$ for the specific polymer.

---

### Structure-Processing-Property Relationships in AM

#### Melt-Based AM (Thermoplastics)

- **Flow and bonding** depend on $M_w$, entanglement density, and temperature history (reptation-based healing).
- **Dimensional stability** depends on crystallinity and $T_g$ relative to chamber temperature.
- **Anisotropy:** molecular orientation along the deposition direction (shear and extensional alignment) and incomplete interlayer healing make parts stronger along rasters than across layers.
- **Additives and fillers:** glass or carbon fibers reduce shrinkage and raise stiffness but create strongly anisotropic properties and alter melt rheology.

#### Photopolymer AM (Thermosets)

- **Network homogeneity** is affected by light dose, inhibition, and chain-growth heterogeneity (microgel formation); acrylates form heterogeneous networks with broad relaxation spectra, while step-growth thiol-ene systems are more uniform.
- **Post-cure** (UV and thermal) increases conversion and $T_g$ but also shrinkage and embrittlement.
- **Green vs final properties:** as-printed parts have incomplete conversion, lower modulus, and residual monomer that can leach; post-processing is essential for biocompatible and mechanical-critical parts.

#### Elastomer AM

- **Hard-segment fraction** sets modulus and melting characteristics in TPU and TPE.
- **Fusion quality** dominates tear and fatigue properties, since voids and weak interfaces are crack initiators.
- **Hyperelastic design:** anisotropy and large-strain behavior must be characterized with multiaxial tests.

---

### Environmental and Aging Effects

| Factor | Thermoplastics | Thermosets | Elastomers |
| --- | --- | --- | --- |
| Moisture | PA, TPU absorb water (plasticization, lower $T_g$, hydrolysis in polyester-based) | Epoxies absorb moisture and lose $T_g$; acrylates less so | Polyester TPU hydrolysis; silicones resist |
| UV and oxidation | Chain scission, yellowing, embrittlement | Yellowing, surface cracking | Cracking, hardening, ozone attack on unsaturated rubbers |
| Creep | Significant above $\sim0.3T_g$-ish; semi-crystalline polymers creep more below $T_g$ | Lower creep at given temperature | Stress relaxation and compression set |
| Thermal aging | Post-condensation, oxidation, molecular weight change (important for recycled powder) | Post-cure, oxidative degradation | Crosslink density change |
| Chemical exposure | Solvent stress cracking (amorphous), swelling | Generally resistant when highly crosslinked | Swelling |

[Inference] Aging of PBF-LB/P powder involves solid-state post-condensation that increases molecular weight and melt viscosity, degrading coalescence and surface quality (orange peel); controlling refresh rates is standard practice.

---

### Selection Guidelines

1. **Identify load and temperature requirements** and compare to $T_g$ and $T_m$ (service temperature should remain below $T_g$ for amorphous thermoplastics and thermosets, or below $T_m$ with attention to creep for semi-crystalline).
2. **Choose the structure class** to match function: thermoplastic for toughness and recyclability, thermoset for dimensional accuracy and thermal or chemical resistance, elastomer for flexibility and damping.
3. **Match process to structure:** MEX and PBF for thermoplastics and TPEs, VPP and jetting for photopolymer thermosets, DIW for silicones and thermoset pastes.
4. **Plan thermal management** for semi-crystalline polymers (heated bed and chamber, controlled cooling) and **post-cure** for photopolymers.
5. **Account for anisotropy, moisture uptake, and aging** in design allowables; test in the printed orientation and conditioned state.
6. **Verify structure with DSC, DMA, and FTIR** on printed parts, since process history alters crystallinity and cure degree relative to datasheet values.

---

### Conclusion

Polymer structure, defined by chain chemistry, molecular weight, architecture, crystallinity, and the nature and density of crosslinks, determines how materials behave in both processing and service. Thermoplastics are physically bonded and reprocessable, with amorphous or semi-crystalline morphologies that control shrinkage, warpage, and interlayer healing. Thermosets form permanent covalent networks whose cure kinetics, crosslink density, and shrinkage govern the accuracy and brittleness of photopolymerized and thermally cured AM parts. Elastomers rely on flexible, lightly crosslinked networks or microphase-separated physical crosslinks to provide entropic, large-strain elasticity. Understanding these structural distinctions, together with characterization by DSC, DMA, rheometry, and spectroscopy, allows rational selection of materials and process parameters for polymer AM.

### Related Topics

- Polymer crystallization kinetics and the sintering window in PBF-LB/P
- Reptation theory and interlayer healing in fused filament fabrication
- Photopolymer resin formulation, photoinitiators, and cure kinetics
- Vitrimers and covalent adaptable networks for reprocessable AM thermosets
- Thermoplastic polyurethane microstructure and processing in AM
- Fiber-reinforced and filled polymer composites for AM
- Viscoelasticity and time-temperature superposition for polymers
- Polymer aging, powder recycling, and refresh-rate strategies
- Hyperelastic modeling of elastomeric lattices
- Thermal analysis (DSC, DMA, TGA) of printed polymer parts