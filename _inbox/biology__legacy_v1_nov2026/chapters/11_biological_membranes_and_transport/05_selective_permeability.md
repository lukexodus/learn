## Selective Permeability


### Overview

**Selective permeability** (also called semipermeability or differential permeability) is the property of a biological membrane that allows some substances to cross it readily while restricting or blocking others. It is the physical basis for maintaining distinct chemical compositions in the cytosol, organelles, and extracellular space, and therefore for sustaining the gradients that drive energy conversion, signaling, nutrient uptake, and cell volume control.

Selectivity arises from two complementary sources:

- **The lipid bilayer itself**, which acts as a hydrophobic barrier that is highly permeable to small nonpolar molecules and poorly permeable to ions and large polar molecules.
- **Membrane proteins** (channels, carriers, pumps, and porins), which provide regulated, specific pathways for substances that cannot cross the bilayer efficiently.

A membrane is not simply "open" or "closed" to a substance. Permeability is a quantitative property, expressed as a **permeability coefficient** $P$ with units of cm/s or m/s, and values for different solutes span more than ten orders of magnitude across a pure phospholipid bilayer.

**Key Points**

- The hydrophobic core of the bilayer excludes charged and highly polar species because of the large energy cost of dehydration and desolvation.
- Small, uncharged, lipophilic molecules cross by simple diffusion and the rate correlates with lipid solubility and inversely with size.
- Ions, sugars, amino acids, and nucleotides cross at physiologically useful rates only through specific proteins.
- Selectivity is dynamic. Cells regulate it by gating channels, altering lipid composition, and controlling transporter expression and activity.

---

### Physical Basis of the Barrier

#### Structure of the Barrier

A phospholipid bilayer has a hydrophobic core roughly 3 nm thick, flanked by polar headgroup regions. The dielectric constant of the core ($\varepsilon \approx 2$) is far lower than that of water ($\varepsilon \approx 80$). Moving a charged species into the core removes its hydration shell and exposes it to a low-dielectric medium.

#### Born Energy of Ion Transfer

The electrostatic work of transferring an ion of charge $q = ze$ and radius $r$ from water ($\varepsilon_w$) into a medium of dielectric constant $\varepsilon_m$ is described by the Born equation:

$$\Delta G_{Born} = \frac{(ze)^2}{8\pi\varepsilon_0 r}\left(\frac{1}{\varepsilon_m} - \frac{1}{\varepsilon_w}\right)$$

For a monovalent ion such as $\text{Na}^+$ ($r \approx 0.1$ nm), the Born energy for transfer into a medium with $\varepsilon_m = 2$ is on the order of 300 kJ/mol (about 120 $k_BT$ at 310 K). This is an approximate continuum estimate. Real bilayers permit water defects, interfacial effects, and local polarization that reduce the effective barrier, but the barrier remains enormous, which explains why bilayer permeability to small ions is extremely low.

#### Solubility–Diffusion Model

The standard quantitative description of passive permeation through a homogeneous bilayer is the **solubility–diffusion model** (Overton's rule extended by Finkelstein and others). A solute must first partition into the hydrophobic core, then diffuse across it:

$$P = \frac{K \, D_m}{d}$$

where $K$ is the membrane/water partition coefficient of the solute, $D_m$ is the solute's diffusion coefficient within the membrane, and $d$ is the membrane thickness. The partition coefficient is usually approximated by an oil/water coefficient such as octanol/water or hexadecane/water:

$$K = \frac{[S]_{membrane}}{[S]_{water}}$$

**Overton's rule** states that permeability of non-electrolytes correlates with lipid solubility. More refined treatments use the inhomogeneous solubility–diffusion model, in which both $K$ and $D_m$ vary with position $z$ across the membrane:

$$\frac{1}{P} = \int_{0}^{d} \frac{e^{\Delta G(z)/k_BT}}{D(z)}\, dz$$

where $\Delta G(z)$ is the free energy profile of the solute at depth $z$. This form is the basis for molecular dynamics calculations of permeability.

#### Flux Under Passive Diffusion

For a solute crossing a membrane under a concentration difference, the net flux $J$ (mol/(cm²·s)) is given by Fick's first law integrated across the membrane:

$$J = P\,(C_{out} - C_{in})$$

For a charged solute in the presence of a transmembrane potential $\Delta\psi$, the **Goldman–Hodgkin–Katz (GHK) flux equation** applies:

$$J = P\,\frac{zF\Delta\psi}{RT}\cdot\frac{C_{in} - C_{out}\,e^{-zF\Delta\psi/RT}}{1 - e^{-zF\Delta\psi/RT}}$$

This equation assumes a constant electric field across the membrane and independent movement of ions. It is a standard approximation, and real channels can deviate from it.

---

### Relative Permeability of Solutes Through a Pure Bilayer

| Class of solute | Examples | Approx. permeability through a protein-free bilayer | Notes |
| --- | --- | --- | --- |
| Gases | $\text{O}_2$, $\text{CO}_2$, $\text{N}_2$, NO | Very high ($10^{-1}$ to $10^{1}$ cm/s) | Small, nonpolar or weakly polar; may also move via channels in specific cells |
| Small hydrophobic molecules | Benzene, steroid hormones | High | Fast, limited by unstirred layers |
| Small uncharged polar molecules | Water, urea, glycerol, ethanol | Moderate to low ($10^{-4}$ to $10^{-2}$ cm/s for water) | Water permeates the bilayer without channels but slowly relative to aquaporin-expressing cells |
| Large uncharged polar molecules | Glucose, sucrose | Very low ($\sim10^{-8}$ to $10^{-10}$ cm/s) | Require carriers |
| Ions | $\text{Na}^+$, $\text{K}^+$, $\text{Cl}^-$, $\text{H}^+$, $\text{Ca}^{2+}$ | Extremely low ($\sim10^{-12}$ to $10^{-14}$ cm/s for most) | Require channels, carriers, or pumps |
| Charged macromolecules | Proteins, nucleic acids | Essentially zero | Require specialized transport, vesicular traffic, or pores |

The values above are approximate ranges drawn from model membrane studies. Measured numbers vary with lipid composition, temperature, and method, and protons and hydroxide often show anomalously high apparent permeability because of water-wire and surface-mediated mechanisms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img">
<title>Relative Permeability Across a Lipid Bilayer (svg_diagram)</title>
<text x="350" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Relative Permeability Across a Lipid Bilayer (svg_diagram)</text>
<rect x="270" y="50" width="160" height="40" fill="#cfe3f7" />
<rect x="270" y="90" width="160" height="180" fill="#fdf1d6" />
<rect x="270" y="270" width="160" height="40" fill="#cfe3f7" />
<text x="350" y="75" font-size="11" text-anchor="middle" fill="currentColor">Outer headgroups</text>
<text x="350" y="185" font-size="11" text-anchor="middle" fill="currentColor">Hydrophobic core</text>
<text x="350" y="295" font-size="11" text-anchor="middle" fill="currentColor">Inner headgroups</text>
<g stroke="#2e7d32" stroke-width="3" fill="none">
<line x1="60" y1="120" x2="270" y2="120" /><polyline points="255,110 270,120 255,130" />
<line x1="270" y1="120" x2="430" y2="120" stroke-dasharray="1,0" />
<line x1="430" y1="120" x2="640" y2="120" /><polyline points="625,110 640,120 625,130" />
</g>
<text x="60" y="108" font-size="11" fill="currentColor">O2, CO2, steroids: cross freely</text>
<g stroke="#f9a825" stroke-width="3" fill="none">
<line x1="60" y1="170" x2="270" y2="170" />
<path d="M270 170 L330 190" stroke-dasharray="6,4" />
<path d="M370 190 L430 170" stroke-dasharray="6,4" />
<line x1="430" y1="170" x2="640" y2="170" /><polyline points="625,160 640,170 625,180" />
</g>
<text x="60" y="158" font-size="11" fill="currentColor">H2O, urea, glycerol: cross slowly</text>
<g stroke="#c62828" stroke-width="3" fill="none">
<line x1="60" y1="240" x2="262" y2="240" />
<line x1="262" y1="228" x2="262" y2="252" />
<line x1="438" y1="228" x2="438" y2="252" />
<line x1="438" y1="240" x2="640" y2="240" />
</g>
<text x="60" y="228" font-size="11" fill="currentColor">Na+, K+, Cl-, glucose: blocked</text>
<rect x="520" y="60" width="26" height="250" rx="12" fill="#7b5ea7" fill-opacity="0.75" stroke="#4b2e83" />
<text x="533" y="335" font-size="11" text-anchor="middle" fill="currentColor">Channel or</text>
<text x="533" y="349" font-size="11" text-anchor="middle" fill="currentColor">carrier protein</text>
<text x="350" y="370" font-size="11" text-anchor="middle" fill="currentColor">Arrows: relative ease of passage through the bilayer; protein pathways provide regulated access (svg_diagram)</text>
</svg>

---

### Factors Modulating Bilayer Permeability

```mermaid
flowchart TD
    A["Membrane permeability to a solute"] --> B["Solute properties"]
    A --> C["Membrane properties"]
    A --> D["Environmental conditions"]
    B --> B1["Size and shape"]
    B --> B2["Lipophilicity (partition coefficient)"]
    B --> B3["Charge and hydrogen bonding"]
    B --> B4["Ionization state (pKa vs pH)"]
    C --> C1["Acyl chain length"]
    C --> C2["Degree of unsaturation"]
    C --> C3["Cholesterol content"]
    C --> C4["Phase state (gel, Ld, Lo)"]
    C --> C5["Headgroup type and charge"]
    C --> C6["Embedded proteins and defects"]
    D --> D1["Temperature"]
    D --> D2["Membrane potential"]
    D --> D3["pH and ionic strength"]
    D --> D4["Membrane tension and curvature"]
```

#### Solute Properties

- **Size.** Within a class of similar polarity, diffusion coefficient in the membrane falls steeply with molecular volume, so larger solutes cross more slowly.
- **Lipophilicity.** Higher partition coefficient $K$ increases permeability. A useful approximation is a linear relation between $\log P$ and $\log K$ for a series of homologous compounds.
- **Hydrogen bonding capacity.** Each hydrogen-bond donor or acceptor that must be desolvated lowers permeability, which is the physical rationale behind rules such as Lipinski's rule of five for oral drug absorption.
- **Ionization.** Weak acids and bases cross predominantly in their neutral form. The fraction of the neutral species depends on pH through the Henderson–Hasselbalch relation. For a weak acid HA:

$$f_{neutral} = \frac{1}{1 + 10^{\,\text{pH} - \text{p}K_a}}$$

and for a weak base B:

$$f_{neutral} = \frac{1}{1 + 10^{\,\text{p}K_a - \text{pH}}}$$

This leads to **ion trapping**, in which weak bases accumulate in acidic compartments such as lysosomes (pH about 4.5–5) because the protonated form cannot cross back.

#### Membrane Composition

| Variable | Effect on permeability | Mechanism |
| --- | --- | --- |
| Longer saturated acyl chains | Decreases | Thicker, more tightly packed core |
| Cis-unsaturation | Increases | More free volume and looser packing |
| Cholesterol (above $T_m$) | Decreases for small polar solutes | Condensing effect reduces free volume |
| Gel phase | Lower than fluid phase in general, though maxima can occur near $T_m$ | Dense packing; coexisting domain boundaries create defects near transitions |
| Anionic headgroups | Modulates ion permeability | Alters surface potential and local ion concentrations |
| Archaeal ether and tetraether lipids | Very low proton and ion permeability | Branched isoprenoid chains and monolayer structure support survival at high temperature and low pH |
| Lipid peroxidation | Increases | Polar groups and defects introduced into the core |

Permeability to water is also sensitive to temperature, with an activation energy for pure bilayers on the order of 10–15 kcal/mol (about 40–60 kJ/mol), compared with about 4–5 kcal/mol for aquaporin-mediated flow [Inference: values vary across lipid systems]. This difference is used as an experimental diagnostic for channel-mediated versus bilayer-mediated water transport.

---

### Protein-Mediated Selectivity

#### Passive and Active Pathways

| Mechanism | Energy source | Direction relative to gradient | Saturable | Examples |
| --- | --- | --- | --- | --- |
| Simple diffusion | None (thermal) | Down | No | $\text{O}_2$, $\text{CO}_2$, steroid hormones |
| Channel-mediated facilitated diffusion | None | Down electrochemical gradient | Weakly (at high concentrations for selective channels) | $\text{K}^+$ channels, aquaporins |
| Carrier-mediated facilitated diffusion | None | Down | Yes | GLUT glucose transporters |
| Primary active transport | ATP hydrolysis, light, or redox energy | Against | Yes | $\text{Na}^+/\text{K}^+$-ATPase, SERCA, V-type ATPase |
| Secondary active transport | Ion gradient | Against (cotransport or exchange) | Yes | SGLT1 ($\text{Na}^+$-glucose), $\text{Na}^+/\text{Ca}^{2+}$ exchanger, lactose permease |
| Vesicular transport | ATP and GTP | Bulk movement | Regulated | Endocytosis, exocytosis |

#### Mechanisms of Selectivity in Channels and Carriers

- **Size exclusion.** A narrow pore sterically excludes larger solutes. Porins in outer bacterial membranes have size cutoffs of about 600 Da.
- **Charge selectivity.** Rings of charged residues at pore entrances and within the pore repel ions of like charge and attract those of opposite charge. For instance, cation-selective channels such as nicotinic acetylcholine receptors have negatively charged residue rings.
- **Dehydration and coordination.** In the $\text{K}^+$ channel selectivity filter (sequence TVGYG), backbone carbonyl oxygens replace the water molecules of the hydration shell of $\text{K}^+$ and fit its ionic radius (about 1.33 Å). The smaller $\text{Na}^+$ (about 0.95 Å) cannot be coordinated as favorably, giving selectivity of roughly 1000:1 for $\text{K}^+$ over $\text{Na}^+$ (approximate and channel-dependent).
- **Substrate binding and conformational change.** Carriers bind substrate at a specific site and alternate between inward-facing and outward-facing states (the alternating-access mechanism), giving stereospecificity and saturability.
- **Single-file water wire with electrostatic exclusion of protons.** Aquaporins pass about $10^9$ water molecules per second per monomer while excluding protons. The conserved NPA motifs and the aromatic/arginine constriction region reorient water dipoles and impose an electrostatic barrier to $\text{H}^+$.
- **Gating.** Channels open and close in response to voltage (voltage-gated $\text{Na}^+$, $\text{K}^+$, $\text{Ca}^{2+}$ channels), ligands (ligand-gated channels), mechanical force (Piezo, MscL, MscS), temperature (TRP channels), or phosphorylation and lipid binding.

#### Kinetics of Carrier-Mediated Transport

Carrier-mediated transport shows saturation kinetics analogous to enzyme catalysis. The initial transport rate $v$ is:

$$v = \frac{V_{max}\,[S]}{K_m + [S]}$$

where $V_{max}$ is the maximum transport rate (proportional to the number of carriers and their turnover number) and $K_m$ is the substrate concentration at half-maximal rate. Competitive inhibitors raise the apparent $K_m$, and the transporter displays stereospecificity. Channels, by contrast, often show near-linear flux at low driving force and have much higher maximal rates (up to $10^7$–$10^8$ ions per second per channel, compared with $10^2$–$10^4$ s⁻¹ for many carriers).

#### Thermodynamics of Transport

The free energy change for transporting an uncharged solute $S$ from side 1 to side 2 is:

$$\Delta G = RT\ln\frac{[S]_2}{[S]_1}$$

For an ion of charge $z$, the **electrochemical potential difference** includes a membrane potential term:

$$\Delta \tilde{\mu} = RT\ln\frac{[S]_2}{[S]_1} + zF\Delta\psi$$

The **Nernst equation** gives the equilibrium (reversal) potential for a single permeant ion:

$$E_{S} = \frac{RT}{zF}\ln\frac{[S]_{out}}{[S]_{in}}$$

At 37 °C, $RT/F \approx 26.7$ mV, so for a monovalent cation:

$$E_S \approx 61.5\ \text{mV}\times\log_{10}\frac{[S]_{out}}{[S]_{in}}$$

When several ions are permeant, the resting potential is described by the **Goldman–Hodgkin–Katz voltage equation**:

$$V_m = \frac{RT}{F}\ln\!\left(\frac{P_K[\text{K}^+]_{out} + P_{Na}[\text{Na}^+]_{out} + P_{Cl}[\text{Cl}^-]_{in}}{P_K[\text{K}^+]_{in} + P_{Na}[\text{Na}^+]_{in} + P_{Cl}[\text{Cl}^-]_{out}}\right)$$

This equation shows that the membrane potential is a weighted average of the Nernst potentials, with weights set by the relative permeabilities. In resting neurons, $P_K \gg P_{Na}$, so $V_m$ is close to $E_K$. During an action potential, $P_{Na}$ transiently exceeds $P_K$, driving $V_m$ toward $E_{Na}$. This is a direct illustration of how changes in selective permeability produce biological signals.

---

### Water Permeability and Osmosis

Water crosses membranes by simple diffusion through the bilayer and, in many cell types, through aquaporins. The net volume flow driven by an osmotic or hydrostatic difference is described by the **Starling-type** relation:

$$J_v = L_p\,\left(\Delta P - \sigma\,\Delta \Pi\right)$$

where $J_v$ is volume flux per unit area, $L_p$ is the hydraulic conductivity, $\Delta P$ is the hydrostatic pressure difference, $\Delta\Pi$ is the osmotic pressure difference, and $\sigma$ is the **reflection coefficient** ($\sigma = 1$ for a solute that is entirely impermeant, $\sigma = 0$ for a solute that crosses as freely as water).

The van 't Hoff relation gives the osmotic pressure of a dilute solution:

$$\Pi = i\,C\,RT$$

with $C$ the molar concentration and $i$ the van 't Hoff factor (the number of particles each solute unit dissociates into, ideal case).

**Tonicity** refers to the effect of a solution on cell volume and depends only on **effective osmoles**, meaning those that do not cross the membrane. Urea is an osmole but not an effective osmole for most cells because it is membrane permeant (though $\sigma$ is not exactly zero for tissues expressing urea transporters).

---

### Selective Permeability in Specific Membranes

| Membrane | Characteristic selectivity features |
| --- | --- |
| Plasma membrane of animal cells | Low passive $\text{Na}^+$ permeability, higher resting $\text{K}^+$ permeability through leak channels, $\text{Na}^+/\text{K}^+$-ATPase maintains gradients |
| Gram-negative outer membrane | Asymmetric lipopolysaccharide outer leaflet that is poorly permeable to hydrophobic molecules, porins permit hydrophilic solutes below about 600 Da |
| Gram-negative inner membrane | Standard phospholipid bilayer with transporters and a proton motive force |
| Inner mitochondrial membrane | Highly impermeable to ions and protons (apart from uncoupling proteins), enabling a proton motive force of about 150–200 mV |
| Outer mitochondrial membrane | Permeable to solutes below about 5 kDa via VDAC |
| Nuclear envelope | Nuclear pore complexes allow passive diffusion of small molecules (below about 40 kDa) and selective, receptor-mediated transport of larger cargo via FG-nucleoporins |
| Blood–brain barrier | Tight junctions, low pinocytosis, efflux pumps (P-glycoprotein), and specific carriers (GLUT1, LAT1) |
| Intestinal epithelium | Apical and basolateral membranes with different transporters, selective paracellular pathway set by claudins at tight junctions |
| Renal tubule epithelium | Segment-specific aquaporins, urea transporters, and salt transporters create the concentration gradient |
| Red blood cell membrane | High water permeability (AQP1), $\text{Cl}^-/\text{HCO}_3^-$ exchange via band 3, GLUT1 glucose carrier |
| Thylakoid membrane | Impermeable to protons except through ATP synthase, allowing light-driven proton gradient formation |
| Archaeal membranes | Ether-linked isoprenoid lipids provide extreme low proton leakage |

#### Epithelial Paracellular Selectivity

Epithelia have two routes: the **transcellular** route through apical and basolateral membranes, and the **paracellular** route between cells through **tight junctions**. Claudin proteins determine paracellular ion selectivity; for example, claudin-2 forms cation- and water-selective pores in the proximal tubule, whereas claudin-4 and claudin-8 tighten the barrier. The degree of tightness is measured by **transepithelial electrical resistance (TEER)**.

---

### Measuring Permeability

| Technique | System | Readout |
| --- | --- | --- |
| Stopped-flow light scattering | Vesicles or cells | Volume change after osmotic shock gives $P_f$ (osmotic water permeability) |
| Radioisotope uptake | Cells, vesicles, proteoliposomes | Accumulation of labeled solute over time |
| Fluorescent dye leakage (calcein, carboxyfluorescein) | Liposomes | Dequenching upon release |
| pH-sensitive dyes (pyranine, ACMA) | Liposomes | Proton movement across the bilayer |
| Patch-clamp electrophysiology | Single cells, excised patches | Ionic currents through channels at single-molecule resolution |
| Planar lipid bilayers (black lipid membranes) | Reconstituted channels | Single-channel conductance |
| Parallel artificial membrane permeability assay (PAMPA) | Lipid-infused filter | Passive permeability for drug candidates |
| Caco-2 monolayer assays | Cultured intestinal epithelium | Apparent permeability $P_{app}$ for drug absorption |
| Ussing chamber | Epithelial tissue | Short-circuit current and resistance |
| Molecular dynamics simulation | Atomistic or coarse-grained | Free energy profile and permeability |

#### Key Calculations

**Apparent permeability coefficient** from a transport assay such as Caco-2 or PAMPA:

$$P_{app} = \frac{dQ/dt}{A\,C_0}$$

where $dQ/dt$ is the steady-state rate of solute appearance in the receiver compartment, $A$ is the membrane area, and $C_0$ is the initial donor concentration.

**Osmotic water permeability** from stopped-flow measurements for a vesicle of surface area $A$ and molar volume of water $V_w$, with an osmotic gradient $\Delta C_{osm}$:

$$\frac{dV}{dt} = P_f\,A\,V_w\,\Delta C_{osm}$$

**Single-channel conductance** $\gamma$ from patch-clamp recordings, using Ohm's law:

$$\gamma = \frac{i}{V_m - E_{rev}}$$

where $i$ is the unitary current and $E_{rev}$ is the reversal potential.

**Ion flux through a single channel:**

$$\text{Ions per second} = \frac{i}{ze}$$



---

### Worked Examples

**Example: Comparing GHK-weighted resting potential**

A neuron at 37 °C has the following approximate concentrations (mM): $[\text{K}^+]_{out} = 5$, $[\text{K}^+]_{in} = 140$, $[\text{Na}^+]_{out} = 145$, $[\text{Na}^+]_{in} = 12$, $[\text{Cl}^-]_{out} = 110$, $[\text{Cl}^-]_{in} = 10$. Relative permeabilities are $P_K : P_{Na} : P_{Cl} = 1 : 0.04 : 0.45$.

Numerator:

$$1(5) + 0.04(145) + 0.45(10) = 5 + 5.8 + 4.5 = 15.3$$

Denominator:

$$1(140) + 0.04(12) + 0.45(110) = 140 + 0.48 + 49.5 = 189.98$$



$$V_m = 26.7\ \text{mV}\times\ln\left(\frac{15.3}{189.98}\right) = 26.7\times(-2.519) \approx -67\ \text{mV}$$

This is close to typical resting potentials of about −60 to −70 mV and lies near $E_K$ because of the dominant $\text{K}^+$ permeability.

**Example: Ion trapping of a weak base**

A weak base with $\text{p}K_a = 9.0$ is distributed between the cytosol (pH 7.2) and a lysosome (pH 4.7), assuming only the neutral form crosses the membrane and the neutral concentration equilibrates. The ratio of total concentrations is:

$$\frac{C_{total,lys}}{C_{total,cyt}} = \frac{1 + 10^{\text{p}K_a - \text{pH}_{lys}}}{1 + 10^{\text{p}K_a - \text{pH}_{cyt}}} = \frac{1 + 10^{4.3}}{1 + 10^{1.8}} \approx \frac{19{,}953}{64.1} \approx 311$$

The base accumulates roughly 300-fold in the lysosome, which illustrates why lysosomotropic drugs concentrate in acidic organelles.

**Example: Nernst potential for $\text{K}^+$**

For $[\text{K}^+]_{out} = 5$ mM and $[\text{K}^+]_{in} = 140$ mM at 37 °C:

$$E_K = 61.5\ \text{mV}\times\log_{10}\frac{5}{140} = 61.5\times(-1.447) \approx -89\ \text{mV}$$

**Example: Number of ions through a channel**

A single channel passes a current of 2 pA of monovalent cations:

$$\text{Ions per second} = \frac{2\times10^{-12}\ \text{A}}{1.602\times10^{-19}\ \text{C}} \approx 1.25\times10^{7}\ \text{ions/s}$$

**Example: Python calculation of GHK potential and ion trapping**

```python
import math

R = 8.314
F = 96485.0

def ghk_voltage(T_c, perms, conc_out, conc_in, charges):
    """GHK voltage equation in mV. Cations use out/in as numerator/denominator;
    anions are swapped."""
    T = T_c + 273.15
    num = 0.0
    den = 0.0
    for p, co, ci, z in zip(perms, conc_out, conc_in, charges):
        if z > 0:
            num += p * co
            den += p * ci
        else:
            num += p * ci
            den += p * co
    return (R * T / F) * math.log(num / den) * 1000.0

def nernst(T_c, z, c_out, c_in):
    T = T_c + 273.15
    return (R * T / (z * F)) * math.log(c_out / c_in) * 1000.0

def trap_ratio_base(pka, ph_a, ph_b):
    """Total conc ratio of a weak base, compartment A / compartment B."""
    return (1 + 10 ** (pka - ph_a)) / (1 + 10 ** (pka - ph_b))

perms = [1.0, 0.04, 0.45]
c_out = [5.0, 145.0, 110.0]
c_in = [140.0, 12.0, 10.0]
z = [1, 1, -1]

print(f"GHK Vm       = {ghk_voltage(37, perms, c_out, c_in, z):.1f} mV")
print(f"E_K          = {nernst(37, 1, 5, 140):.1f} mV")
print(f"E_Na         = {nernst(37, 1, 145, 12):.1f} mV")
print(f"Trap ratio   = {trap_ratio_base(9.0, 4.7, 7.2):.0f}")
```

**Output**

```plaintext
GHK Vm       = -67.4 mV
E_K          = -89.0 mV
E_Na         = 66.5 mV
Trap ratio   = 311
```

Values are rounded and will vary slightly with the constants used.

---

### Regulation and Dynamic Control of Permeability

- **Gating of channels** responds within microseconds to milliseconds to voltage, ligand, force, or temperature.
- **Post-translational modification** such as phosphorylation, palmitoylation, or lipid binding (for instance PI(4,5)P₂ regulation of Kir channels) adjusts transporter and channel activity over seconds to minutes.
- **Trafficking and insertion.** Antidiuretic hormone (vasopressin) triggers cAMP/PKA signaling that inserts AQP2-containing vesicles into the apical membrane of renal collecting duct cells, raising water permeability within minutes. Insulin triggers insertion of GLUT4 into adipocyte and muscle plasma membranes.
- **Transcriptional regulation** changes expression levels of transporters over hours to days (for example, upregulation of efflux pumps in drug-resistant bacteria and cancer cells).
- **Lipid remodeling** by homeoviscous adaptation or sterol regulation modifies bilayer permeability on longer time scales.
- **Membrane damage and pore formation.** Complement membrane attack complex, perforin, gasdermins, and bacterial pore-forming toxins create nonselective pores and are used in immunity and pathogenesis. Mechanical stress and electroporation transiently increase permeability.

---

### Biological and Clinical Significance

| Context | Role of selective permeability |
| --- | --- |
| Nerve signaling | Voltage-gated changes in $\text{Na}^+$ and $\text{K}^+$ permeability produce action potentials |
| Muscle contraction | Regulated $\text{Ca}^{2+}$ release and reuptake across the sarcoplasmic reticulum membrane |
| Energy metabolism | Impermeable inner mitochondrial and thylakoid membranes retain proton gradients for ATP synthesis |
| Nutrient uptake | Specific carriers and symporters accumulate sugars and amino acids |
| Osmoregulation | Aquaporins and ion transporters control cell volume and tissue water balance |
| Drug delivery | Passive permeability, efflux transporters, and uptake carriers determine oral absorption and brain penetration |
| Antibiotic action and resistance | Outer membrane permeability, porin loss, and efflux pumps influence susceptibility. Polymyxins and daptomycin act by disrupting membrane integrity |
| Cystic fibrosis | Defective CFTR chloride channel alters epithelial ion and water movement |
| Diabetes insipidus | Defective vasopressin signaling or AQP2 reduces renal water permeability |
| Cell death | Loss of permeability barrier (necrosis, pyroptosis, mitochondrial permeability transition) leads to ion imbalance and swelling |
| Plant physiology | Aquaporin regulation, guard cell ion fluxes, and root selective uptake control water and nutrient balance |

---

### Common Misconceptions

- **"Selective permeability means the membrane only lets certain things through physically."** Selectivity arises from energetics (partitioning, dehydration cost) and specific protein recognition, not only from size sieving.
- **"Water cannot cross a lipid bilayer without aquaporins."** Water crosses bilayers by simple diffusion at a measurable rate. Aquaporins greatly increase the rate in cells that need rapid water flux.
- **"Passive transport requires no proteins."** Facilitated diffusion uses channels or carriers, and still follows the electrochemical gradient.
- **"Ion channels are open all the time."** Most channels are gated and spend most of their time closed, apart from leak channels.
- **"Membrane potential comes from the Na⁺/K⁺ pump alone."** The pump maintains the gradients, but the potential arises mainly from selective $\text{K}^+$ permeability across those gradients. The pump's direct electrogenic contribution is typically a few millivolts.
- **"Higher concentration gradients always mean faster transport."** Carrier-mediated transport saturates at $V_{max}$, whereas simple diffusion scales linearly with the gradient.
- **"Selective permeability is a fixed property."** Cells continuously tune it through gating, trafficking, lipid composition, and expression changes.

---

**Key Points**

- Selective permeability stems from the hydrophobic bilayer barrier combined with specific membrane proteins that admit particular solutes.
- Solubility–diffusion theory ($P = K D_m / d$) explains why lipophilic and small uncharged solutes cross readily, while ions face a very large dehydration and Born energy barrier.
- Channels, carriers, and pumps provide selective, saturable, regulated pathways, with selectivity achieved by size, charge, dehydration and coordination, and conformational cycling.
- The Nernst and Goldman–Hodgkin–Katz equations link relative permeabilities to membrane potential, so changes in permeability generate electrical signals.
- Permeability is measured with vesicle, bilayer, electrophysiological, and monolayer assays, and is regulated through gating, trafficking, expression, and lipid composition.

**Conclusion**

Selective permeability is the foundation of cellular compartmentalization. The lipid bilayer provides a baseline barrier whose permeability to each solute is dictated by partitioning and diffusion in a hydrophobic medium, while proteins create specific, regulated routes that let cells admit nutrients, expel wastes, and maintain ion gradients. Quantitative tools, including the solubility–diffusion model, the Nernst and GHK equations, and saturation kinetics, connect molecular features to physiological outcomes such as resting potential, osmotic balance, drug absorption, and signaling. Because both the lipid and protein components can be modulated, selective permeability is a dynamic property that cells adjust to environmental and developmental demands.

**Related Topics**

- Passive transport: simple and facilitated diffusion
- Ion channels, gating, and electrophysiology
- Primary and secondary active transport
- Aquaporins and osmoregulation
- Membrane potential and the action potential
- Osmosis, tonicity, and cell volume regulation
- ABC transporters and multidrug efflux
- Nuclear pore complex transport
- Tight junctions and epithelial barriers
- Drug permeability models (PAMPA, Caco-2, Lipinski's rule of five)