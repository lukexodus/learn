## Metal Crystal Structure, Phases and Phase Diagrams


### Overview

The mechanical, thermal, and corrosion behavior of any metal is set by its **crystal structure** (how atoms are arranged on a lattice), its **phases** (homogeneous regions with distinct structure and composition), and the **phase diagram** (the map of which phases are stable at a given temperature, composition, and pressure). In Additive Manufacturing (AM), these concepts matter more than in conventional processing, because the material is melted and re-solidified at cooling rates of roughly $10^3$ to $10^6$ K/s, then repeatedly reheated by subsequent layers. Equilibrium diagrams therefore serve as a **reference frame**, while actual microstructures are dictated by non-equilibrium solidification, solid-state transformations, and in-situ thermal cycling.

**Key Points**

- Crystal structure (FCC, BCC, HCP) determines slip systems, ductility, anisotropy, diffusion rates, and solubility of interstitials such as C, N, O, and H.
- Phase diagrams give equilibrium phase fractions and compositions, but rapid solidification in AM shifts these via **solute trapping**, undercooling, metastable phases (martensite, supersaturated solid solutions), and strong segregation at cell boundaries.
- Solidification range (liquidus minus solidus) and the freezing path control hot cracking susceptibility, columnar versus equiaxed grain growth, and texture.
- Numerical values are typical orders of magnitude [Unverified] and depend on alloy grade, composition, and source.

```mermaid
flowchart TD
    A["Composition and thermal history"] --> B["Phase diagram<br/>(equilibrium reference)"]
    A --> C["Kinetics<br/>(cooling rate, diffusion)"]
    B --> D["Expected phases and fractions"]
    C --> E["Non-equilibrium effects<br/>solute trapping, metastable phases, segregation"]
    D --> F["As-built microstructure"]
    E --> F
    F --> G["Properties:<br/>strength, ductility, anisotropy, corrosion"]
    F --> H["Post-processing design:<br/>stress relief, HIP, solution, aging"]
```

---

### Crystal Structure Fundamentals

#### Lattice, Unit Cell, and Coordination

A crystal is a periodic array of atoms described by a **Bravais lattice** plus a basis. The unit cell is defined by lattice parameters $a$, $b$, $c$ and angles $\alpha$, $\beta$, $\gamma$. Most engineering metals adopt one of three close-packed or near-close-packed structures.

| Structure | Atoms per cell | Coordination number | Atomic packing factor | Relation of $a$ to atomic radius $r$ |
| --- | --- | --- | --- | --- |
| Face-centered cubic (FCC) | 4 | 12 | 0.74 | $a=2\sqrt2\,r$ |
| Body-centered cubic (BCC) | 2 | 8 | 0.68 | $a=\dfrac{4r}{\sqrt3}$ |
| Hexagonal close-packed (HCP) | 6 (hexagonal cell) | 12 | 0.74 (ideal $c/a$) | $a=2r$, ideal $c/a=\sqrt{8/3}\approx1.633$ |

**Example: Theoretical Density of Nickel (FCC)**

Nickel has atomic mass $A=58.69$ g/mol and lattice parameter $a=0.3524$ nm. The density from crystallography:

$$\rho=\frac{nA}{V_cN_A}=\frac{4\times58.69}{(0.3524\times10^{-7}\ \mathrm{cm})^3\times6.022\times10^{23}}$$



$$V_c=(3.524\times10^{-8})^3=4.376\times10^{-23}\ \mathrm{cm^3}$$



$$\rho=\frac{234.76}{4.376\times10^{-23}\times6.022\times10^{23}}=\frac{234.76}{26.35}\approx8.91\ \mathrm{g/cm^3}$$

**Output:** about 8.91 g/cm$^3$, consistent with the accepted density of pure nickel (about 8.9 g/cm$^3$).

#### Representative Metals in AM by Crystal Structure

| Structure | Elements and alloys relevant to AM | Notes |
| --- | --- | --- |
| FCC | Al (AlSi10Mg), Ni (IN718, IN625), Cu, austenitic stainless steel (316L), Co-Cr, $\gamma$-Fe | Many slip systems, high ductility, strong $\langle001\rangle$ texture along build direction |
| BCC | $\alpha$-Fe (ferritic steel, martensite as distorted BCC/BCT), Cr, Mo, W, Ta, Nb, $\beta$-Ti | Ductile-to-brittle transition, interstitial solubility effects |
| HCP | $\alpha$-Ti (Ti-6Al-4V), Mg, Zn, Co (low temperature), Zr | Fewer slip systems, strong plastic anisotropy |
| BCT | Martensite in carbon steels and tool steels | Tetragonal distortion from trapped carbon |

#### Miller Indices, Planes, and Directions

Planes are designated $(hkl)$, families $\{hkl\}$, directions $[uvw]$, families $\langle uvw\rangle$. The interplanar spacing in a cubic crystal:

$$d_{hkl}=\frac{a}{\sqrt{h^2+k^2+l^2}}$$

Planar and linear densities determine which planes and directions are close-packed and therefore preferred for slip:

| Structure | Close-packed planes | Close-packed directions | Slip systems |
| --- | --- | --- | --- |
| FCC | $\{111\}$ | $\langle1\bar10\rangle$ | 12 |
| BCC | No truly close-packed plane; $\{110\}$ densest | $\langle111\rangle$ | 12 (up to 48 including $\{112\}$, $\{123\}$ planes) |
| HCP | Basal $(0001)$ | $\langle11\bar20\rangle$ | 3 basal (plus prismatic and pyramidal, which are harder to activate) |

**Schmid's law** gives the resolved shear stress on a slip system:

$$\tau_{RSS}=\sigma\cos\phi\cos\lambda$$

where $\phi$ is the angle between the loading axis and the slip-plane normal, and $\lambda$ is the angle between the loading axis and the slip direction. Slip begins when $\tau_{RSS}$ reaches the **critical resolved shear stress** $\tau_{CRSS}$. Because AM produces strong crystallographic texture, the Schmid factor varies with loading direction, so yield strength and ductility are **anisotropic**.

#### X-ray Diffraction Basis

Bragg's law relates diffraction angle to lattice spacing:

$$n\lambda=2d_{hkl}\sin\theta$$

Combined with cubic $d_{hkl}$, this allows phase identification and lattice parameter measurement. Extinction rules distinguish structures: FCC shows reflections only when $h,k,l$ are all odd or all even; BCC requires $h+k+l$ even.

---

### Crystal Defects

Real crystals contain defects that govern deformation and diffusion.

| Defect class | Examples | Role in AM metals |
| --- | --- | --- |
| Point (0D) | Vacancies, interstitials, substitutional solutes | Diffusion, solid solution strengthening, supersaturation from rapid cooling |
| Line (1D) | Edge, screw, mixed dislocations | Plastic flow; high dislocation density (of order $10^{14}$ to $10^{15}$ m$^{-2}$ [Unverified]) in as-built PBF-LB/M parts forms cellular sub-structures |
| Planar (2D) | Grain boundaries, twins, stacking faults, phase boundaries | Strength via Hall-Petch, crack paths, segregation sites |
| Volume (3D) | Pores, inclusions, precipitates | Fatigue initiation, strengthening (precipitates), embrittlement |

**Equilibrium vacancy concentration:**

$$\frac{n_v}{N}=\exp\left(-\frac{Q_v}{k_BT}\right)$$

with vacancy formation energy $Q_v$. Rapid quenching freezes in vacancy concentrations well above equilibrium, increasing diffusivity and affecting precipitation during subsequent thermal cycles.

**Strengthening relations relevant to AM:**

- **Hall-Petch (grain boundary strengthening):**

$$\sigma_y=\sigma_0+k_yd^{-1/2}$$

- **Taylor hardening (dislocation strengthening):**

$$\Delta\sigma_{\rho}=M\alpha G b\sqrt{\rho}$$

where $M$ is the Taylor factor, $\alpha\approx0.2$ to $0.5$, $G$ is shear modulus, $b$ is Burgers vector magnitude, and $\rho$ is dislocation density.

- **Solid solution strengthening** scales with solute concentration $c$ (commonly $\Delta\sigma\propto c^{1/2}$ to $c^{2/3}$, [Unverified]).
- **Precipitation (Orowan) strengthening:**

$$\Delta\sigma_{Or}=\frac{0.4\,MGb}{\pi\sqrt{1-\nu}}\frac{\ln(2\bar r/b)}{\lambda_p}$$

where $\lambda_p$ is inter-particle spacing and $\bar r$ particle radius.

**Example: Hall-Petch Estimate**

For 316L with $\sigma_0=150$ MPa and $k_y=0.3$ MPa$\cdot$m$^{1/2}$ [Unverified illustrative values], a grain size of $d=20\ \mu\mathrm{m}$:

$$\sigma_y=150+0.3\times(20\times10^{-6})^{-1/2}=150+0.3\times223.6\approx217\ \mathrm{MPa}$$

**Output:** about 217 MPa from grain size and lattice friction. As-built PBF-LB/M 316L commonly exceeds 450 MPa yield because dislocation cell structure and solute segregation add strengthening [Inference].

---

### Phases and Thermodynamic Foundations

#### Definitions

- **Component:** chemically independent constituent (for example Fe, C).
- **Phase:** physically distinct, homogeneous portion with uniform structure and composition.
- **Microconstituent:** identifiable feature of the microstructure (pearlite, eutectic mixture), which may contain several phases.
- **Solid solution:** substitutional (similar atomic size, Hume-Rothery rules) or interstitial (small atoms such as C, N, H, O in octahedral or tetrahedral sites).
- **Intermetallic compound:** ordered phase of fixed stoichiometry (for example $\gamma'$ Ni$_3$Al, $\gamma''$ Ni$_3$Nb, $\delta$ Ni$_3$Nb, Ti$_3$Al, Laves phases).

**Hume-Rothery rules for extensive substitutional solubility:** atomic size difference below about 15%, same crystal structure, similar electronegativity, and similar valence.

#### Gibbs Phase Rule

$$F=C-P+N$$

where $F$ is degrees of freedom, $C$ components, $P$ phases, and $N$ is the number of non-compositional variables (usually $N=1$ for temperature at constant pressure, giving the condensed phase rule $F=C-P+1$). At a binary eutectic point at fixed pressure ($C=2$, $P=3$): $F=2-3+1=0$ (invariant).

#### Free Energy and Equilibrium

At constant temperature and pressure, equilibrium corresponds to a minimum of the Gibbs free energy:

$$G=H-TS$$

For a binary solution, the free energy of mixing (regular solution model):

$$\Delta G_{mix}=\Omega\,x_A x_B+RT\left(x_A\ln x_A+x_B\ln x_B\right)$$

with interaction parameter $\Omega$. Positive $\Omega$ (repulsion) drives clustering and miscibility gaps, while negative $\Omega$ promotes ordering and compound formation. Two-phase equilibrium is determined by the **common tangent construction**: the compositions at which the tangent to the free-energy curve touches both phase curves define the phase boundaries, because the chemical potentials of each component are equal in both phases.

```mermaid
flowchart LR
    G["Free energy curves G(x) at fixed T<br/>for phases alpha and liquid"] --> T["Common tangent construction"]
    T --> E["Equal chemical potentials of A and B in both phases"]
    E --> C["Boundary compositions x_alpha, x_liquid"]
    C --> D["Plotted vs T gives the phase diagram"]
```

#### Gibbs-Thomson and Nucleation

The free energy change for forming a spherical nucleus of radius $r$:

$$\Delta G(r)=-\frac{4}{3}\pi r^3\Delta G_v+4\pi r^2\gamma$$

The critical radius and barrier:

$$r^*=\frac{2\gamma}{\Delta G_v},\qquad \Delta G^*=\frac{16\pi\gamma^3}{3\Delta G_v^2}$$

For solidification, $\Delta G_v\approx L_v\Delta T/T_m$ with latent heat $L_v$ and undercooling $\Delta T$, so $r^*\propto1/\Delta T$. **Heterogeneous nucleation** on the substrate or previous layer has a reduced barrier $\Delta G^*_{het}=\Delta G^*_{hom}\,f(\theta)$, with $f(\theta)=(2+\cos\theta)(1-\cos\theta)^2/4$. In PBF and DED, epitaxial growth from the previous layer's grains (contact angle effectively zero) dominates, which produces **columnar grains** spanning many layers.

---

### Binary Phase Diagrams

#### Reading a Binary Diagram

A binary diagram plots temperature versus composition (weight or atomic percent). Key features:

| Feature | Meaning |
| --- | --- |
| Liquidus | Boundary above which the alloy is fully liquid |
| Solidus | Boundary below which the alloy is fully solid |
| Solvus | Limit of solid solubility; below it a second phase precipitates |
| Tie line | Horizontal line in a two-phase field joining the equilibrium compositions |
| Invariant reactions | Eutectic, peritectic, eutectoid, peritectoid, monotectic (zero degrees of freedom) |

**Lever rule:** In a two-phase field with overall composition $C_0$ and phase boundary compositions $C_\alpha$ and $C_\beta$:

$$W_\alpha=\frac{C_\beta-C_0}{C_\beta-C_\alpha},\qquad W_\beta=\frac{C_0-C_\alpha}{C_\beta-C_\alpha}$$

#### Invariant Reactions

| Reaction | Form | Example |
| --- | --- | --- |
| Eutectic | $L\rightarrow\alpha+\beta$ | Al-Si at about 12.6 wt% Si, 577 °C |
| Peritectic | $L+\alpha\rightarrow\beta$ | Fe-C at about 1493 °C ($L+\delta\rightarrow\gamma$) |
| Eutectoid | $\gamma\rightarrow\alpha+\mathrm{Fe_3C}$ | Fe-C at 0.76 wt% C, 727 °C (pearlite) |
| Peritectoid | $\alpha+\beta\rightarrow\gamma$ (all solid) | Some Ti and Cu alloy systems |
| Monotectic | $L_1\rightarrow L_2+\alpha$ | Cu-Pb |

[Unverified] Temperatures and compositions above are commonly cited literature values and should be checked against a current assessed diagram.

**Example: Lever Rule in Al-Si**

For AlSi10Mg approximated as a binary Al-10 wt% Si alloy. At just below the eutectic temperature (about 577 °C), the equilibrium solid solubility of Si in Al is about 1.65 wt% and the Si phase is nearly pure (about 100 wt% Si). The fraction of Si-rich phase:

$$W_{Si}=\frac{C_0-C_\alpha}{C_{Si}-C_\alpha}=\frac{10-1.65}{100-1.65}\approx0.085$$

**Output:** about 8.5 wt% of the Si phase in the fully equilibrated condition. In as-built PBF-LB/M AlSi10Mg, cooling is so rapid that most Si remains **supersaturated in the $\alpha$-Al matrix**, with a fine eutectic Si network at cell boundaries (sub-micrometer), and subsequent heat treatment causes Si precipitation and coarsening [Inference].

#### Non-Equilibrium Solidification

Real solidification deviates from the lever rule. Two limiting models:

**Equilibrium (lever rule):** complete diffusion in both liquid and solid.

**Scheil-Gulliver (no diffusion in solid, complete mixing in liquid):**

$$C_s=k\,C_0\,(1-f_s)^{k-1},\qquad C_L=C_0\,f_L^{\,k-1}$$

where $k=C_s/C_L$ is the equilibrium partition coefficient, $C_0$ is the initial composition, $f_s$ and $f_L$ are solid and liquid fractions. For $k<1$ the solute enriches in the last liquid to freeze, producing interdendritic or intercellular segregation and, at sufficient enrichment, non-equilibrium eutectics or intermetallic phases.

AM solidification is far from either limit: the fast interface velocity $V$ leads to **solute trapping**, where the effective partition coefficient $k_e$ moves toward unity (Aziz model):

$$k_e=\frac{k+V/V_D}{1+V/V_D}$$

where $V_D$ is the diffusive speed (of the order of m/s for metals [Unverified]). At interface velocities near $V_D$, solute partitioning disappears and supersaturated solid solutions form.

**Constitutional undercooling** governs the stability of the solid-liquid interface. Planar growth is stable when:

$$\frac{G}{V}\ge\frac{\Delta T_0}{D_L}=\frac{m_L C_0(k-1)}{k\,D_L}$$

where $G$ is the thermal gradient, $V$ the growth velocity, $m_L$ the liquidus slope, and $D_L$ the solute diffusivity in liquid. The ratio $G/V$ controls morphology (planar, cellular, columnar dendritic, equiaxed dendritic) and $G\cdot V$ (the cooling rate) controls scale of the structure. In PBF-LB/M the combination of high $G$ and high $V$ generally yields fine **cellular** or cellular-dendritic structures with cell spacings around 0.3 to 1 µm.

```mermaid
flowchart TD
    GV["Solidification map: G and V"] --> P["High G/V<br/>planar front"]
    GV --> C["Intermediate G/V<br/>cellular"]
    GV --> CD["Lower G/V<br/>columnar dendritic"]
    GV --> EQ["Lowest G/V, high undercooling<br/>equiaxed dendritic"]
    GV --> SC["G·V high: finer spacing<br/>(cooling rate)"]
    SC --> S1["PBF-LB/M: cell spacing ~0.3-1 µm"]
    SC --> S2["DED / WAAM: coarser, dendritic arms"]
```

The primary arm or cell spacing follows a power-law dependence on cooling rate $\dot T$:

$$\lambda_1=A\,\dot T^{-n},\qquad n\approx\tfrac{1}{3}\ \text{(commonly fitted)}$$

[Unverified] The exponent and constant depend on alloy and regime (Kurz-Fisher and Hunt models yield related scalings). Finer cells give higher strength via Hall-Petch-like boundary strengthening.

#### Solidification Range and Hot Cracking

The **freezing range** $\Delta T_f=T_{liquidus}-T_{solidus}$ and the freezing path determine susceptibility to solidification cracking. A simple index uses the temperature interval over which a small liquid fraction (for example $0.01<f_L<0.1$) coexists with a nearly continuous solid skeleton. Alloys with wide freezing range and a long terminal liquid film stage, such as 2xxx and 7xxx aluminum alloys and some $\gamma'$-strengthened nickel superalloys, are difficult to process by PBF-LB/M; AlSi10Mg (near-eutectic), 316L, and IN718 are comparatively printable. Mitigations include grain-refining additions (Zr, Sc, Ti-B nucleants in aluminum), scan strategy, and preheating.

---

### Important Phase Diagrams for AM Alloys

#### Iron-Carbon and Steels

The Fe-C diagram underlies carbon and low-alloy steels, tool steels, and maraging steels.

| Phase | Structure | Notes |
| --- | --- | --- |
| $\alpha$ (ferrite) | BCC | Very low C solubility (max about 0.02 wt% at 727 °C) |
| $\gamma$ (austenite) | FCC | Dissolves up to about 2.1 wt% C at 1147 °C |
| $\delta$ (delta ferrite) | BCC | High-temperature ferrite, stabilized by Cr, Mo, Si |
| Fe$_3$C (cementite) | Orthorhombic | Hard, brittle carbide |
| Martensite ($\alpha'$) | BCT | Diffusionless transformation on rapid cooling |

[Unverified] Values are approximate literature numbers.

**Martensite start temperature (empirical, Andrews-type) for steels:**

$$M_s(^\circ\mathrm C)\approx539-423\,C-30.4\,Mn-17.7\,Ni-12.1\,Cr-7.5\,Mo$$

with compositions in wt%. [Unverified] Different empirical formulas exist and should be validated for the alloy class.

**Example: $M_s$ of 17-4PH-Like Composition**

For a steel with 0.04 wt% C, 0.5 wt% Mn, 4.5 wt% Ni, 16.5 wt% Cr, 0 Mo:

$$M_s\approx539-423(0.04)-30.4(0.5)-17.7(4.5)-12.1(16.5)=539-16.9-15.2-79.7-199.7\approx227\ ^\circ\mathrm C$$

**Output:** $M_s\approx230$ °C, so the austenite transforms to lath martensite on cooling in AM, which is consistent with the martensitic as-built microstructure of 17-4PH, and the alloy is then aged to precipitate Cu-rich phases (H900 to H1150 conditions). [Inference] The empirical formula is out of its calibrated range for high-Cr stainless steels, so the number is indicative only.

**Stainless steels:** The Fe-Cr-Ni system controls whether the structure is austenitic (316L: FCC, stable at room temperature because of Ni and N), ferritic (BCC), martensitic (17-4PH), or duplex. The **Schaeffler and WRC-1992** diagrams predict phase balance using chromium and nickel equivalents:

$$Cr_{eq}=Cr+Mo+1.5\,Si+0.5\,Nb,\qquad Ni_{eq}=Ni+30\,C+0.5\,Mn$$

(Schaeffler form; other diagrams use different coefficients, for example N weighting of 30 in DeLong.) The Creq/Nieq ratio predicts the solidification mode (austenite-first, ferrite-austenite, ferrite-first), which affects hot cracking tendency and ferrite content. Rapid cooling in AM tends to retain austenite and suppress $\sigma$-phase formation, which normally forms in 600 to 900 °C exposure in high-Cr, high-Mo grades [Inference].

#### Titanium: Ti-6Al-4V

Pure titanium has an allotropic transformation: HCP $\alpha$ below the **$\beta$-transus** (about 882 °C for pure Ti) and BCC $\beta$ above.

- **$\alpha$ stabilizers:** Al, O, N, C raise the $\beta$-transus.
- **$\beta$ stabilizers:** V, Mo, Nb, Fe, Cr lower the $\beta$-transus (isomorphous: V, Mo, Nb; eutectoid: Fe, Cr, Cu).
- **Neutral:** Zr, Sn.

The $\beta$-transus of Ti-6Al-4V is around 980 to 1000 °C, depending on interstitial (oxygen) content [Unverified].

**Aluminum equivalent and molybdenum equivalent** are used to estimate the stability of $\alpha$ and $\beta$:

$$[Al]_{eq}=Al+\frac{Zr}{6}+\frac{Sn}{3}+10\,O,\qquad [Mo]_{eq}=Mo+\frac{V}{1.5}+\frac{Nb}{3.6}+1.25\,Cr+1.25\,Ni+1.7\,Mn+2.5\,Fe$$

[Unverified] Coefficients vary between references.

**AM microstructure of Ti-6Al-4V:**

- In PBF-LB/M, cooling rates exceeding roughly $10^3$ K/s cause a **diffusionless (martensitic) $\beta\rightarrow\alpha'$ transformation**, giving fine acicular hexagonal martensite inside prior-$\beta$ columnar grains. The threshold cooling rate for martensite formation in Ti-6Al-4V is commonly cited near 410 K/s [Unverified].
- Higher-temperature processes (PBF-EB/M with bed temperatures of 600 to 750 °C, or DED) produce lamellar $\alpha+\beta$ through decomposition of martensite and slower cooling.
- Post-processing: stress relief (about 600 to 800 °C) and HIP (about 900 to 920 °C, below the $\beta$-transus, under 100 MPa or more) decompose $\alpha'$ into $\alpha+\beta$, raising ductility at some cost in strength.
- **Burgers orientation relationship** between parent $\beta$ and product $\alpha$: $(110)_\beta\parallel(0001)_\alpha$ and $[1\bar11]_\beta\parallel[11\bar20]_\alpha$, which allows up to 12 crystallographic variants from each parent grain and underlies variant selection and texture.

```mermaid
flowchart LR
    L["Liquid"] --> B["beta (BCC)<br/>columnar prior-beta grains"]
    B --> Q{"Cooling rate"}
    Q -->|"High (PBF-LB/M)"| M["alpha' martensite<br/>acicular, hard, low ductility"]
    Q -->|"Low (EBM, DED, anneal)"| A["alpha + beta lamellae<br/>ductile"]
    M --> T["Stress relief / HIP"]
    T --> A
```

#### Nickel Superalloys: Inconel 718 and 625

The primary matrix is $\gamma$ (FCC). IN718 is strengthened by coherent, metastable **$\gamma''$** (Ni$_3$Nb, BCT $D0_{22}$ ordered) and **$\gamma'$** (Ni$_3$(Al,Ti), FCC $L1_2$ ordered), with equilibrium $\delta$ (Ni$_3$Nb, orthorhombic) forming at grain boundaries on overaging (approximately 700 to 1000 °C).

| Phase | Structure | Role |
| --- | --- | --- |
| $\gamma$ | FCC matrix | Ductile solid solution |
| $\gamma'$ | FCC ordered ($L1_2$) | Principal strengthener in many superalloys |
| $\gamma''$ | BCT ordered ($D0_{22}$) | Principal strengthener in IN718 |
| $\delta$ | Orthorhombic Ni$_3$Nb | Grain boundary control, but consumes Nb and reduces $\gamma''$ if excessive |
| Laves | Hexagonal (Fe,Ni,Cr)$_2$(Nb,Mo,Ti) | Brittle Nb-rich interdendritic phase formed by microsegregation; detrimental |
| MC, M$_{23}$C$_6$ carbides | FCC | Grain boundary carbides, NbC/TiC |

**Nb segregation** is the critical AM issue: Nb partitions strongly to the interdendritic liquid ($k\approx0.5$ [Unverified]), forming Laves phase in the as-built state. Post-build **homogenization (solution treatment, about 1065 to 1100 °C)** dissolves Laves, followed by two-step aging (about 720 °C and 620 °C) to precipitate $\gamma''$ and $\gamma'$. Rapid solidification in PBF reduces Laves size relative to casting, but it is not eliminated.

**Mismatch strain** between $\gamma$ and $\gamma'$ controls coherency and coarsening:

$$\delta_{mis}=\frac{2(a_{\gamma'}-a_\gamma)}{a_{\gamma'}+a_\gamma}$$

Small misfit (under about 0.5% [Unverified]) favors spherical, coherent precipitates; larger misfit produces cuboidal or plate-like shapes.

#### Aluminum: Al-Si and Al-Mg-Sc/Zr Systems

- **Al-Si eutectic (AlSi10Mg):** low freezing range and good fluidity. As-built microstructure is cellular $\alpha$-Al surrounded by an interconnected eutectic Si network; heat treatment at about 300 °C (stress relief) breaks up the network into discrete Si particles and reduces strength while increasing ductility. T6 cycles involve solution (about 500 to 540 °C), quench, and age (Mg$_2$Si strengthening).
- **Sc and Zr additions (Scalmalloy, 5xxx-type):** form coherent Al$_3$(Sc,Zr) ($L1_2$) dispersoids that act as nucleants and pin grains and dislocations, refining equiaxed grains and enabling crack-free processing.
- **Hot-crack-prone alloys (6061, 7075, 2024):** wide freezing range. Modifying with Zr or Ti-B nucleants or blending with Si-rich powder introduces grain refinement and reduced cracking.

#### Copper, Cobalt, and Refractory Alloys

- **Cu:** pure copper is FCC with high reflectivity at infrared laser wavelengths (challenges absorptivity); Cu-Cr-Zr and GRCop alloys use precipitates (Cr$_2$Nb) for strength at high thermal conductivity.
- **Co-Cr-Mo:** FCC $\gamma$ is metastable at room temperature; it may partly transform to HCP $\varepsilon$ with deformation or aging. Carbides ($M_{23}C_6$) and $\sigma$ phase can form.
- **Refractory metals (W, Mo, Ta, Nb):** BCC with high melting points; oxygen and carbon impurities segregate at grain boundaries, and the ductile-to-brittle transition temperature (DBTT) is near or above room temperature for W, making AM cracking a major challenge [Inference].

---

### Ternary and Multicomponent Systems

Real alloys contain many components, so practical phase prediction uses **CALPHAD** (CALculation of PHAse Diagrams), which models the Gibbs energy of each phase as a function of composition and temperature, calibrated against experiments and ab initio data. The Gibbs energy of a solution phase:

$$G=G^{ref}+G^{id}+G^{xs}=\sum x_iG_i^0+RT\sum x_i\ln x_i+\sum_{i<j}x_ix_jL_{ij}+\cdots$$

where $L_{ij}$ are binary interaction parameters, commonly expressed in Redlich-Kister polynomial form:

$$L_{ij}=\sum_{k}{}^kL_{ij}\,(x_i-x_j)^k$$

Phase equilibria, solidification paths (Scheil), and precipitation are then computed by Gibbs energy minimization. Commercial tools (Thermo-Calc, Pandat, FactSage) and open-source tools (pycalphad, OpenCalphad) are widely used, while kinetic extensions (DICTRA, TC-PRISMA) simulate diffusion-controlled transformations and precipitation in AM thermal cycles.

**Ternary isothermal sections** are read on a Gibbs triangle; tie lines connect two-phase equilibria and tie triangles represent three-phase regions. The **liquidus projection** shows primary solidification fields and monovariant lines, which determines solidification paths and terminal reactions, critical for hot-cracking assessment.

**Example: Scheil Simulation with pycalphad (Illustrative)**

```python
# Illustrative workflow; requires a thermodynamic database (TDB file) for the alloy.
# Database and element choices must match the alloy of interest.
from pycalphad import Database, equilibrium, variables as v
import numpy as np

db = Database("Al-Si-Mg.tdb")                # user-supplied database file
comps = ["AL", "SI", "MG", "VA"]
phases = list(db.phases.keys())

# Equilibrium phase fractions vs temperature for Al-10Si-0.3Mg (wt% converted to mole fraction)
conds = {
    v.P: 101325,
    v.T: (500, 950, 5),
    v.N: 1,
    v.X("SI"): 0.0954,                        # approx. 10 wt% Si in mole fraction
    v.X("MG"): 0.0033,                        # approx. 0.3 wt% Mg in mole fraction
}
eq = equilibrium(db, comps, phases, conds)
# Inspect eq.NP (phase amounts) and eq.Phase to extract liquid fraction vs T.
# Scheil-Gulliver solidification can be computed with scheil-related packages
# (for example, the 'scheil' Python package built on pycalphad).
```

[Unverified] The mole fractions are approximate conversions, and the database must be validated for the composition range. Output quality depends entirely on the thermodynamic assessment.

---

### Phase Transformations and Kinetics

#### Diffusional Transformations

Diffusion follows Fick's laws, with the Arrhenius temperature dependence of the diffusion coefficient:

$$\frac{\partial C}{\partial t}=D\nabla^2C,\qquad D=D_0\exp\left(-\frac{Q}{RT}\right)$$

Diffusion length scales as $\sqrt{Dt}$, which explains why the very short time at high temperature in AM (milliseconds) suppresses long-range diffusion and preserves supersaturation, while repeated reheating by subsequent layers gives enough time at intermediate temperatures for **in-situ precipitation** and decomposition.

**Example: Diffusion Length**

Carbon in austenite near 1000 °C has $D\approx10^{-10}\ \mathrm{m^2/s}$ [Unverified]. Over a 1 ms thermal pulse:

$$x\approx\sqrt{Dt}=\sqrt{10^{-10}\times10^{-3}}=\sqrt{10^{-13}}\approx3.2\times10^{-7}\ \mathrm{m}\ (0.3\ \mu\mathrm m)$$

**Output:** about 0.3 µm of carbon diffusion in a 1 ms pulse, which is comparable to cell spacing. Substitutional elements (Cr, Ni, Nb) diffuse many orders of magnitude slower, so their segregation is retained [Inference].

#### Nucleation and Growth: TTT and CCT Diagrams

The **Johnson-Mehl-Avrami-Kolmogorov (JMAK)** equation describes the transformed fraction under isothermal conditions:

$$f(t)=1-\exp(-kt^n)$$

Time-Temperature-Transformation (TTT) diagrams plot the onset and completion of isothermal transformation as C-shaped curves; Continuous Cooling Transformation (CCT) diagrams describe transformations during cooling. A cooling path faster than the **critical cooling rate** that misses the nose of the C-curve yields martensite (steels) or $\alpha'$ (Ti-6Al-4V).

```mermaid
flowchart TD
    A["Austenite (FCC) at high T"] --> B{"Cooling rate"}
    B -->|"Very slow"| C["Ferrite + pearlite<br/>(diffusional)"]
    B -->|"Intermediate"| D["Bainite<br/>(mixed shear + diffusion)"]
    B -->|"Faster than critical rate"| E["Martensite (BCT)<br/>(diffusionless shear)"]
    E --> F["Tempering: carbide precipitation,<br/>softening, toughening"]
    E --> G["In AM: intrinsic heat treatment<br/>by subsequent layers"]
```

#### Diffusionless (Martensitic) Transformations

Martensite forms by coordinated shear with no composition change, at a rate approaching the speed of sound in the solid. The fraction transformed below $M_s$ follows the Koistinen-Marburger relation:

$$f_{\alpha'}=1-\exp\left[-\beta\,(M_s-T)\right],\qquad\beta\approx0.011\ \mathrm{K^{-1}}$$

[Unverified] The constant $\beta$ for steels is commonly quoted near 0.011 but varies with composition.

#### Precipitation and Coarsening

Precipitation strengthening peaks at a critical particle size (shear-to-bypass transition). Coarsening of particles at temperature follows the **Lifshitz-Slyozov-Wagner (LSW)** law:

$$\bar r^3-\bar r_0^3=K_{LSW}\,t$$

with $K_{LSW}\propto D\,\gamma\,C_\infty V_m^2/(RT)$. The cube-root time dependence governs overaging (for example $\gamma'$ and $\gamma''$ coarsening in service).

#### Intrinsic Heat Treatment in AM

As subsequent layers are deposited, the lower layers experience repeated thermal cycles reaching temperatures well above ambient. Consequences:

- **Tempering of martensite** in steels (formation of fine carbides).
- **Decomposition of $\alpha'$ martensite** in Ti-6Al-4V (especially in EB-PBF and DED).
- **Precipitation of $\gamma'$ or $\gamma''$**, and of Si from supersaturated Al.
- Microstructural gradients along the build direction (top layers are fresher, bottom layers more heat-treated).

These effects make AM microstructures **spatially inhomogeneous** and **history-dependent**.

---

### Texture and Anisotropy from Crystal Structure

Directional solidification in a steep thermal gradient favors growth of grains with their easy-growth direction aligned to the gradient. For cubic metals (FCC, BCC) the preferred growth direction is $\langle001\rangle$, so columnar grains develop a strong $\langle001\rangle$ fiber texture along the build direction (for typical scan strategies), sometimes with a $\langle011\rangle$ component depending on the scan pattern and $G$ direction. HCP materials such as Ti have a preferred $\langle11\bar20\rangle$ or basal texture inherited via the Burgers relation from the $\beta$ parent.

**Elastic anisotropy:** For cubic crystals, the Zener anisotropy ratio:

$$A=\frac{2C_{44}}{C_{11}-C_{12}}$$

with $A=1$ isotropic. Nickel has $A\approx2.5$ [Unverified], and copper $A\approx3.2$, so textured AM Ni and Cu show direction-dependent Young's modulus. The directional modulus for a cubic crystal:

$$\frac{1}{E_{hkl}}=S_{11}-2\left(S_{11}-S_{12}-\tfrac12S_{44}\right)\left(l_1^2l_2^2+l_2^2l_3^2+l_3^2l_1^2\right)$$

where $l_i$ are direction cosines and $S_{ij}$ are compliance constants. Along $\langle001\rangle$ in FCC metals, modulus is lowest (for $A>1$), which explains why the build direction (typically $\langle001\rangle$ textured) can show lower stiffness than the transverse directions.

Texture is characterized by **EBSD** (pole figures, inverse pole figures, orientation distribution function) and **XRD**. Scan strategy (bidirectional with rotation, island scanning) and energy input modulate texture strength; rotation strategies (for example 67° layer-to-layer) tend to weaken texture [Inference].

---

### Characterization of Crystal Structure and Phases

| Technique | Information | Typical AM use |
| --- | --- | --- |
| X-ray diffraction (XRD) | Phase identification, lattice parameter, texture, residual stress | Detect $\alpha'$ vs $\beta$, retained austenite, Laves |
| Electron backscatter diffraction (EBSD) | Grain size, orientation, texture, phase maps | Columnar grain and texture mapping |
| Scanning electron microscopy (SEM) with EDS | Morphology, composition of phases | Segregation and intermetallics |
| Transmission electron microscopy (TEM) | Dislocations, precipitates, cell walls, crystal structure | $\gamma''$, cell substructure, nanoscale oxides |
| Atom probe tomography (APT) | 3D atomic-scale composition | Solute segregation and clusters |
| Differential scanning calorimetry / DTA | Transformation temperatures, latent heat | Solidus, liquidus, $\gamma'$ solvus, precipitation onset |
| Dilatometry | Volume change vs temperature | Martensite start, transformation kinetics |
| Synchrotron / neutron diffraction | In-situ phase evolution, bulk strain | Real-time AM solidification and transformation studies |
| Optical metallography (etched) | Grain and phase morphology | Melt pool boundaries, prior-$\beta$ grains |

**Phase fraction from XRD (direct comparison, Miller method) for austenite and ferrite:**

$$\frac{V_\gamma}{V_\alpha}=\frac{I_\gamma/R_\gamma}{I_\alpha/R_\alpha}$$

with integrated intensities $I$ and material scattering factors $R$ for selected peaks, and $V_\gamma+V_\alpha=1$. **Retained austenite** in martensitic AM steels and **$\alpha'$ content** in Ti can be quantified this way, and Rietveld refinement is preferred for multi-phase accuracy.

---

### Process-Phase Relationship Summary for Major AM Alloys

| Alloy | Equilibrium phases (approx.) | As-built AM microstructure | Key post-processing |
| --- | --- | --- | --- |
| 316L | $\gamma$ (FCC), minor $\delta$ ferrite | Fully austenitic, cellular substructure with Cr, Mo segregation, high dislocation density | Stress relief; solution anneal; HIP |
| 17-4PH | $\alpha'$/BCC ferrite + Cu-rich precipitates | Martensite with retained austenite depending on atomization gas (N$_2$ stabilizes austenite) | Solution plus aging (H900 to H1150) |
| Maraging 18Ni300 | Fe-Ni martensite + Ni$_3$(Ti,Mo) and Fe$_2$Mo precipitates | Soft lath martensite, reverted austenite at cell boundaries | Aging at about 480 °C |
| Ti-6Al-4V | $\alpha$ (HCP) + $\beta$ (BCC) | $\alpha'$ martensite in prior-$\beta$ columns (PBF-LB/M); lamellar $\alpha+\beta$ (EBM) | Stress relief; HIP below $\beta$-transus |
| IN718 | $\gamma$ + $\gamma''$, $\gamma'$, $\delta$ | $\gamma$ with Nb-rich Laves in interdendritic regions | Homogenization, solution, double aging |
| IN625 | $\gamma$ with carbides, $\delta$ on overaging | Columnar $\gamma$ with segregation | Stress relief; solution anneal |
| AlSi10Mg | $\alpha$-Al + Si + Mg$_2$Si | Supersaturated cellular $\alpha$-Al with fine Si network | Stress relief at about 300 °C; T6 |
| Scalmalloy | $\alpha$-Al + Al$_3$(Sc,Zr) | Fine equiaxed and columnar grains with dispersoids | Direct aging at about 325 °C |
| CoCrMo | $\gamma$ (FCC), $\varepsilon$ (HCP), carbides | FCC with some HCP, fine carbides | Stress relief; HIP; solution |

[Unverified] Post-processing temperatures and structures are commonly cited; verify against current standards and supplier data.

---

### Practical Use of Phase Diagrams in AM Process Design

1. **Select compositions with narrow solidification ranges and benign terminal phases** to reduce hot cracking (for example Al-Si eutectic, 316L within ferrite-first or austenite-first windows).
2. **Identify temperature windows for stress relief and HIP** below critical transus or solvus temperatures that would coarsen microstructure.
3. **Design heat treatment cycles** using solvus, transus, and $M_s$ temperatures; consult TTT and CCT data to avoid unwanted phases ($\sigma$, $\delta$, Laves).
4. **Predict evaporation and composition change:** alloying elements with high vapor pressure (Mg, Zn, Al in Ti alloys) are preferentially lost from the melt pool, shifting composition and phase balance; the vapor pressure can be estimated with the Clausius-Clapeyron relation:

$$\ln p=-\frac{\Delta H_{vap}}{RT}+C$$

5. **Use CALPHAD and Scheil simulations** to screen alloys and powder blends, then verify by microscopy and DSC.
6. **Adjust thermal management** (preheating, scan strategy) to tune cooling rate relative to transformation thresholds (for example avoiding $\alpha'$ in Ti via bed temperature).
7. **Account for interstitial pickup** (O, N, H) that shifts phase boundaries (for example oxygen raising the $\beta$-transus and embrittling Ti).

---

### Common Microstructural Defects and Diagnosis

| Observation | Phase or structure cause | Remedy |
| --- | --- | --- |
| Brittle as-built Ti-6Al-4V | Acicular $\alpha'$ martensite | Stress relief or HIP to decompose $\alpha'$ |
| Low ductility in IN718 | Laves phase and Nb segregation | Homogenization plus aging |
| Hot cracks in high-strength Al | Wide freezing range, lack of grain refinement | Sc/Zr or Ti-B additions, preheating, alloy modification |
| Retained austenite in 17-4PH | Nitrogen pickup from gas atomization, high cooling rate | Use Ar-atomized powder, heat treat to control austenite |
| Sigma phase embrittlement | Long exposure at 600 to 900 °C in high-Cr, Mo stainless | Avoid the temperature window, solution anneal |
| Anisotropic stiffness and strength | Strong $\langle001\rangle$ texture | Rotate scan vectors, alter orientation, recrystallize by heat treatment |
| Grain coarsening after HIP | Excessive temperature or time near solvus | Lower HIP temperature, add grain boundary pinning phases |
| Porosity and oxide films | Not phase-related; process window | See defect control (energy density, atmosphere) |

---

### Conclusion

Crystal structure (FCC, BCC, HCP) sets the fundamental deformation, diffusion, and anisotropy characteristics of metals, while phases and phase diagrams define which microconstituents are thermodynamically stable for a given composition and temperature. In additive manufacturing, extreme cooling rates and repeated thermal cycling push microstructures far from equilibrium, producing supersaturated solid solutions, metastable phases (martensite, $\alpha'$), fine cellular substructures, strong segregation, and crystallographic texture. Equilibrium diagrams, CALPHAD tools, and Scheil-type models provide the baseline for predicting solidification paths, cracking susceptibility, and post-process heat treatments, while kinetic models (solute trapping, JMAK, TTT/CCT, LSW) explain how actual AM microstructures deviate from equilibrium. Mastery of these concepts allows informed alloy selection, process parameter design, and heat treatment planning for reliable AM metal components.

### Related Topics

- Rapid solidification, solute trapping, and cellular microstructure formation in PBF-LB/M
- CALPHAD thermodynamic modeling and Scheil-Gulliver solidification simulation
- Hot cracking mechanisms and criteria in AM alloys
- Martensitic transformations and tempering in AM steels
- Ti-6Al-4V $\alpha'$, $\alpha+\beta$ microstructure control and HIP
- Precipitation strengthening in nickel superalloys ($\gamma'$, $\gamma''$, $\delta$, Laves)
- Crystallographic texture development and EBSD analysis in AM
- Dislocation cell structures and strengthening in as-built alloys
- Grain refinement strategies (inoculants, Sc/Zr, Ti-B, process control)
- Heat treatment design for AM parts using TTT and CCT diagrams