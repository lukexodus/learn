## Aquaporins


### Overview

**Aquaporins (AQPs)** are a family of integral membrane channel proteins that facilitate the rapid, passive movement of water, and in some isoforms small uncharged solutes such as glycerol, urea, ammonia, hydrogen peroxide, and certain gases, across biological membranes. They belong to the **major intrinsic protein (MIP)** superfamily. Aquaporins increase membrane water permeability by one to two orders of magnitude relative to a protein-free lipid bilayer, while excluding protons and other ions.

The existence of water channels was predicted from the observation that red blood cells and renal tubule epithelia have water permeabilities too high to be explained by simple diffusion through lipid. In 1988 Peter Agre's group isolated a 28 kDa protein from red cell membranes (initially called CHIP28, now **AQP1**). In 1992 Agre and colleagues showed that expression of AQP1 in *Xenopus laevis* oocytes caused rapid osmotic swelling and lysis in hypotonic buffer. Agre shared the 2003 Nobel Prize in Chemistry with Roderick MacKinnon (for potassium channel structure and mechanism).

Aquaporins do not pump water. They provide a low-resistance pathway, and the direction of net flow is set by the osmotic and hydrostatic pressure differences across the membrane (see the Starling–Kedem–Katchalsky relation below).

**Key Points**

- Aquaporins are tetrameric channels in which each monomer forms an independent single-file water pore.
- Selectivity arises from steric constriction (the aromatic/arginine region) and electrostatic reorientation of water dipoles (the NPA motifs), which together block protons.
- Orthodox aquaporins conduct only water; aquaglyceroporins also conduct glycerol, urea, and other small neutral solutes; some isoforms conduct $\text{NH}_3$, $\text{H}_2\text{O}_2$, $\text{CO}_2$, or metalloids.
- Activity is regulated by gating, phosphorylation, pH, and trafficking, and defects cause diseases such as nephrogenic diabetes insipidus and cataract.

---

### Historical Development

| Year | Milestone |
| --- | --- |
| 1957 | Solomon and colleagues propose water-filled pores based on red cell permeability measurements |
| 1970s | Macey and Farmer show mercurial inhibition of red cell water permeability, implying a protein pathway |
| 1988 | Agre isolates the 28 kDa Rh-associated contaminant later identified as CHIP28 (AQP1) |
| 1992 | Preston, Agre, and colleagues demonstrate water channel function of CHIP28 in *Xenopus* oocytes |
| 1994–1997 | Electron crystallography of AQP1 reveals tetrameric architecture and an hourglass fold |
| 2000 | Atomic structure of AQP1 (Murata et al.) and the *E. coli* glycerol facilitator GlpF (Fu et al.) |
| 2001–2002 | Molecular dynamics simulations reveal the single-file water chain and proton exclusion mechanism |
| 2003 | Nobel Prize in Chemistry awarded to Peter Agre (aquaporins) and Roderick MacKinnon (ion channels) |
| 2000s onward | Structures of many isoforms (AQP0, AQP4, AQP5, SoPIP2;1, AqpZ, AQP7, AQP10) and gating studies |

---

### Molecular Architecture

#### Tetrameric Assembly

Aquaporins assemble as **homotetramers** in the membrane (heterotetramers are reported for some plant PIPs). Each monomer is approximately 270 amino acids (about 28–30 kDa) and contains its own independent water pore. The central pore formed at the four-fold axis of the tetramer is hydrophobic and is generally not a water pathway, though it has been proposed to conduct gases or ions in some isoforms and conditions [Inference: the physiological relevance is debated].

#### Monomer Fold

Each monomer contains:

- **Six transmembrane α-helices** (H1–H6) connected by five loops (A–E).
- **Two short half-helices** (HB and HE) formed by the hydrophobic loops B and E, each carrying the conserved **asparagine–proline–alanine (NPA)** motif at its tip.
- **Intracellular N- and C-termini**, which are variable in length and often involved in regulation.

The two NPA-bearing half-helices dip into the membrane from opposite sides and meet in the middle of the bilayer, producing the characteristic **hourglass** topology. The monomer displays internal pseudo-two-fold symmetry (the N-terminal and C-terminal halves are structurally related by a 180° rotation about an axis in the membrane plane), consistent with gene duplication in evolution.

The channel is about 20 Å long and narrow, with a minimum diameter of about 2.8 Å at the narrowest point, comparable to the 2.8 Å diameter of a water molecule.

```mermaid
flowchart TD
    A["Aquaporin tetramer"] --> B["Four independent monomers"]
    B --> C["Each monomer: 6 TM helices + 2 half-helices"]
    C --> D["Single-file water pore"]
    D --> E["Extracellular vestibule"]
    D --> F["Aromatic/arginine (ar/R) selectivity filter"]
    D --> G["NPA motifs at the pore center"]
    D --> H["Cytoplasmic vestibule"]
    A --> I["Central tetrameric pore (hydrophobic)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img">
<title>Aquaporin Monomer Pore Architecture (svg_diagram)</title>
<text x="350" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Aquaporin Monomer Pore Architecture (svg_diagram)</text>
<rect x="150" y="70" width="400" height="40" fill="#cfe3f7" />
<rect x="150" y="110" width="400" height="200" fill="#fdf1d6" />
<rect x="150" y="310" width="400" height="40" fill="#cfe3f7" />
<text x="130" y="95" font-size="11" text-anchor="end" fill="currentColor">Extracellular</text>
<text x="130" y="335" font-size="11" text-anchor="end" fill="currentColor">Cytoplasmic</text>
<text x="130" y="215" font-size="11" text-anchor="end" fill="currentColor">Lipid core</text>
<path d="M265 70 C265 150 305 175 305 210 C305 245 265 270 265 350 L435 350 C435 270 395 245 395 210 C395 175 435 150 435 70 Z" fill="#7b5ea7" fill-opacity="0.35" stroke="#4b2e83" stroke-width="2" />
<path d="M305 100 C305 150 335 175 335 210 C335 245 305 270 305 330 L395 330 C395 270 365 245 365 210 C365 175 395 150 395 100 Z" fill="#a9cdf0" fill-opacity="0.8" stroke="none" />
<g fill="#1565c0">
<circle cx="350" cy="130" r="5" />
<circle cx="350" cy="160" r="5" />
<circle cx="350" cy="190" r="5" />
<circle cx="350" cy="230" r="5" />
<circle cx="350" cy="260" r="5" />
<circle cx="350" cy="290" r="5" />
</g>
<line x1="350" y1="125" x2="350" y2="295" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="3,3" />
<line x1="365" y1="165" x2="520" y2="165" stroke="currentColor" stroke-width="1" />
<text x="525" y="162" font-size="11" fill="currentColor">ar/R filter (Phe, His, Arg)</text>
<text x="525" y="176" font-size="11" fill="currentColor">~2.8 Å, steric and H-bond selection</text>
<line x1="365" y1="210" x2="520" y2="210" stroke="currentColor" stroke-width="1" />
<text x="525" y="207" font-size="11" fill="currentColor">NPA motifs (Asn-Pro-Ala)</text>
<text x="525" y="221" font-size="11" fill="currentColor">dipole reorientation, proton block</text>
<text x="350" y="385" font-size="11" text-anchor="middle" fill="currentColor">Blue dots: water molecules in single file; water flips orientation at the NPA region (svg_diagram)</text>
</svg>

---

### Mechanism of Selectivity

#### Water Conduction in Single File

Water molecules traverse the pore in single file, forming transient hydrogen bonds with backbone carbonyl oxygens along the channel wall and with the side-chain amides of the two conserved asparagine residues in the NPA motifs. Because water–channel hydrogen bonds replace water–water hydrogen bonds, the energy barrier for entry is low and conduction is rapid, on the order of $10^8$–$10^9$ water molecules per second per monomer under physiological gradients (values vary by isoform and method).

The **permeability ratio** $P_f/P_d$ is a diagnostic. $P_f$ is the osmotic permeability (net volume flow) and $P_d$ is the diffusive permeability measured with labeled water. In a bulk-like pore, $P_f/P_d \approx 1$. In a single-file pore, collective motion makes $P_f/P_d$ greater than 1 and approximately equal to the number of water molecules in the single-file region, roughly 12–13 in some analyses for AQP1 [Inference: depends on the model and measurement].

#### Two Filters Against Non-Water Solutes

1. **Aromatic/arginine (ar/R) constriction.** Located near the extracellular side, this region is formed by an arginine, a histidine (in many isoforms), and aromatic residues. Its diameter of about 2.8 Å imposes steric exclusion of larger solutes, and the positively charged arginine repels cations. In aquaglyceroporins, the constriction is wider and more hydrophobic, which allows glycerol and similar molecules to pass.
2. **NPA region.** The two asparagine side chains at the center of the pore donate hydrogen bonds to the water oxygen, forcing the dipole of the water in the middle of the channel to point sideways and reorient as water moves from one half of the pore to the other.

#### Proton Exclusion

Protons are normally conducted rapidly through water wires by the **Grotthuss mechanism**, which requires successive water molecules to be oriented with their oxygens pointing the same way. Aquaporins block this through two reinforcing effects:

- **Electrostatic barrier.** The positive charge of the ar/R arginine and the partial positive charge from the helix dipoles of HB and HE create an electrostatic barrier to $\text{H}^+$ and $\text{H}_3\text{O}^+$.
- **Dipole reorientation.** The asparagine side chains at the NPA motifs break the continuous hydrogen-bond alignment needed for Grotthuss hopping, so the water chain is discontinuous with respect to proton transfer.

Exclusion of protons is essential, because a proton leak would dissipate the proton motive force and membrane potential. Several MD studies indicate that both the electrostatic barrier and the water dipole reorientation contribute, and their relative importance remains a subject of research [Inference].

#### Energetics

The activation energy of water permeation provides an experimental diagnostic for channel-mediated transport:

| Pathway | Typical activation energy $E_a$ |
| --- | --- |
| Lipid bilayer (solubility–diffusion) | Roughly 10–15 kcal/mol (about 40–60 kJ/mol) |
| Aquaporin-mediated | Roughly 3–5 kcal/mol (about 12–21 kJ/mol) |

Aquaporin water permeability is also **reversibly inhibited by mercury** ($\text{Hg}^{2+}$ binds to a cysteine near the pore in AQP1, Cys189) in many isoforms, but not in all. Mercury-insensitive aquaporins include AQP4. Mercury is toxic and is used only as a research tool.

---

### Classification

#### Subfamilies in Animals

Mammals have 13 aquaporins (AQP0–AQP12), grouped by pore selectivity.

| Group | Isoforms | Permeants | Features |
| --- | --- | --- | --- |
| Orthodox (classical) aquaporins | AQP0, AQP1, AQP2, AQP4, AQP5, AQP6, AQP8 | Water (AQP8 also $\text{NH}_3$ and $\text{H}_2\text{O}_2$; AQP6 also anions in acidic conditions) | Narrow ar/R filter |
| Aquaglyceroporins | AQP3, AQP7, AQP9, AQP10 | Water, glycerol, urea, other small solutes; some arsenite | Wider pore; lipid metabolism and hydration roles |
| Unorthodox or superaquaporins | AQP11, AQP12 | Intracellular localization, poorly defined | Divergent NPA motifs; ER location |

AQP6 is distinct in that it is largely intracellular, is gated by low pH, and conducts anions (including nitrate) in addition to water.

#### Plant Aquaporins

Plants contain large aquaporin families (for example, about 35 in *Arabidopsis thaliana* and more than 50 in some crops). Subfamilies include:

| Subfamily | Name | Localization | Typical role |
| --- | --- | --- | --- |
| PIPs | Plasma membrane intrinsic proteins (PIP1, PIP2) | Plasma membrane | Root water uptake, leaf hydraulics, $\text{CO}_2$ transport (some PIP1s) |
| TIPs | Tonoplast intrinsic proteins | Vacuolar membrane | Water exchange between cytoplasm and vacuole, ammonia and urea transport |
| NIPs | Nodulin 26-like intrinsic proteins | Plasma membrane, ER, symbiosome | Boric acid, silicic acid, arsenite, lactic acid |
| SIPs | Small basic intrinsic proteins | ER | Poorly characterized |
| XIPs | X intrinsic proteins | Plasma membrane | Found in some non-brassica dicots, mosses; transport of small solutes |
| GIPs, HIPs | GlpF-like and hybrid intrinsic proteins | Mosses and some lineages | Specialized functions |

#### Microbial Aquaporins

- **AqpZ** in *E. coli* is a water-specific channel, and **GlpF** is the glycerol facilitator.
- Yeast aquaporins (Aqy1, Aqy2) are linked to freeze tolerance and spore water efflux, and Fps1 is an aquaglyceroporin that mediates glycerol efflux in the high-osmolarity glycerol response.
- Protozoan parasites such as *Plasmodium* express an aquaglyceroporin (PfAQP) important for glycerol uptake and osmoregulation.

---

### Mammalian Isoforms: Function and Tissue Distribution

| Isoform | Major locations | Principal functions | Notable associations |
| --- | --- | --- | --- |
| AQP0 | Lens fiber cells | Water permeability, membrane adhesion between lens fibers | Mutations cause congenital cataract |
| AQP1 | Red blood cells, proximal tubule and thin descending limb, choroid plexus, endothelia | Rapid water flux, urine concentration, CSF production, possible $\text{CO}_2$ transport | Colton blood group antigen; AQP1-null individuals have impaired urine concentration under water deprivation |
| AQP2 | Apical membrane and vesicles of collecting duct principal cells | Vasopressin-regulated water reabsorption | Nephrogenic diabetes insipidus (mutations); water retention disorders |
| AQP3 | Basolateral membrane of collecting duct, skin epidermis, gut | Water and glycerol transport, skin hydration | Skin elasticity, wound healing |
| AQP4 | Astrocyte endfeet at the blood–brain interface, kidney basolateral membrane, skeletal muscle | Water movement in brain, glymphatic fluid flow | Neuromyelitis optica spectrum disorder (autoantibodies); cerebral edema |
| AQP5 | Salivary, lacrimal, and sweat glands, alveolar type I cells, cornea | Fluid secretion | Sjögren syndrome (altered localization) |
| AQP6 | Intracellular vesicles of kidney intercalated cells | Acid-activated anion and water permeability | Acid–base handling [Inference] |
| AQP7 | Adipocytes, testis, kidney | Glycerol efflux from fat cells | Lipolysis and glycerol metabolism |
| AQP8 | Pancreas, liver, testis, mitochondria | Water, $\text{NH}_3$, $\text{H}_2\text{O}_2$ | Hepatic ammonia handling |
| AQP9 | Liver (sinusoidal membrane), leukocytes | Glycerol uptake for gluconeogenesis, also urea and arsenite | Hepatic glycerol metabolism |
| AQP10 | Small intestine | Glycerol, water | Poorly defined |
| AQP11, AQP12 | ER of kidney, liver, pancreas | Intracellular water movement | AQP11 knockout produces polycystic kidney phenotype in mice |

---

### Regulation

```mermaid
flowchart TD
    A["Regulation of aquaporin activity"] --> B["Trafficking and expression"]
    A --> C["Gating"]
    A --> D["Post-translational modification"]
    A --> E["Protein interactions"]
    B --> B1["Vasopressin: AQP2 vesicle insertion"]
    B --> B2["Hypertonicity: transcriptional upregulation (for example via TonEBP/NFAT5)"]
    B --> B3["Endocytosis and degradation"]
    C --> C1["pH (plant PIPs: His protonation)"]
    C --> C2["Divalent cations (Ca2+) in plant SoPIP2;1"]
    C --> C3["Cytoplasmic loop D capping"]
    D --> D1["Phosphorylation (PKA, PKC, CaMKII)"]
    D --> D2["Ubiquitination"]
    D --> D3["Glycosylation, methylation"]
    E --> E1["Calmodulin binding (AQP0, AQP4)"]
    E --> E2["Heteromerization (PIP1/PIP2)"]
    E --> E3["Orthogonal array formation (AQP4)"]
```

#### Vasopressin Regulation of AQP2

Water reabsorption in the renal collecting duct is controlled by **antidiuretic hormone (arginine vasopressin, AVP)**:

1. AVP binds the V2 receptor (a Gs-coupled GPCR) on the basolateral surface of principal cells.
2. Adenylyl cyclase raises intracellular cAMP, activating protein kinase A (PKA).
3. PKA phosphorylates AQP2 at serine 256 (human numbering) and related sites, promoting trafficking of AQP2-containing vesicles to the apical plasma membrane.
4. Apical AQP2 allows water to enter the cell from the lumen, driven by the hypertonic medullary interstitium. Basolateral AQP3 and AQP4 allow water to exit.
5. When vasopressin falls, AQP2 is endocytosed, and apical water permeability decreases within tens of minutes.

Long-term vasopressin exposure also upregulates AQP2 gene expression and abundance over hours to days.

#### Gating

- **Plant PIPs.** The spinach PIP2;1 structure (SoPIP2;1) shows a **loop D** that can fold into the cytoplasmic entrance and occlude the pore in the closed state. Dephosphorylation of conserved serines, low pH (protonation of a conserved histidine), and binding of $\text{Ca}^{2+}$ favor the closed conformation. Phosphorylation, high pH, and low $\text{Ca}^{2+}$ favor the open state. This gating allows plants to reduce water permeability during flooding, anoxia, and drought.
- **AQP0** is gated by $\text{Ca}^{2+}$/calmodulin and has a lower intrinsic permeability than AQP1.
- **AQP4** arranges into **orthogonal arrays of particles (OAPs)** in astrocyte membranes, whose size depends on the ratio of the M1 and M23 isoforms. Whether AQP4 undergoes physiologic gating is debated [Inference].

---

### Physiological Roles

#### Kidney

The kidney filters about 180 L/day of plasma but excretes about 1.5 L/day of urine. Approximately 65–70% of the filtered water is reabsorbed in the proximal tubule, with AQP1 on both apical and basolateral membranes enabling rapid isosmotic reabsorption. AQP1 in the thin descending limb contributes to countercurrent concentration. Collecting duct AQP2, AQP3, and AQP4 provide hormonally regulated water permeability, producing urine up to about 1200 mOsm/kg in humans.

#### Brain and Central Nervous System

AQP4, concentrated at astrocyte endfeet and the glia limitans, supports water movement between the blood, brain parenchyma, and cerebrospinal fluid. The **glymphatic system** is a proposed perivascular clearance route in which cerebrospinal fluid flows along perivascular spaces and exchanges with interstitial fluid via AQP4. Its mechanisms and the precise role of AQP4 remain areas of active investigation and debate [Inference]. AQP4 contributes to both formation of cytotoxic edema (water entry into swelling astrocytes) and clearance of vasogenic edema, so its inhibition may be beneficial or harmful depending on the phase and type of edema.

#### Eye

AQP0 forms the principal water channel and adhesive junction in lens fiber cells and is essential for lens transparency. AQP1 in corneal endothelium and ciliary epithelium contributes to corneal deturgescence and aqueous humor secretion. AQP5 contributes to corneal and lacrimal gland function.

#### Secretory Glands, Lung, and Skin

AQP5 supports saliva, tear, and sweat secretion. In lung, AQP1 (endothelium), AQP3 (airway epithelium), AQP4, and AQP5 (alveolar type I cells) are involved in fluid homeostasis. AQP3 in epidermal keratinocytes transports glycerol and water, supporting hydration and barrier function.

#### Metabolism

AQP7 in adipocytes allows glycerol release during lipolysis, and AQP9 in hepatocytes allows glycerol uptake for gluconeogenesis. The coordinated regulation of these aquaglyceroporins in fasting and insulin signaling links them to glucose and lipid homeostasis [Inference: roles in human metabolic disease remain under study].

#### Plants

- **Root hydraulic conductivity** is controlled in part by PIPs. Root water uptake responds to nutrient status, anoxia, salinity, and diurnal rhythm through changes in aquaporin abundance and gating.
- **Leaf hydraulics and stomatal function.** Aquaporins affect water flow in the leaf vascular tissue and mesophyll, and some PIP1 isoforms facilitate $\text{CO}_2$ diffusion into chloroplasts, affecting photosynthesis.
- **Nutrient transport.** NIPs carry boric acid (for example NIP5;1) and silicic acid (for example Lsi1 in rice), and TIPs transport urea and ammonia.
- **Seed germination and growth.** TIPs are abundant in vacuolar membranes and accompany cell expansion.

#### Microorganisms

Aquaporins and aquaglyceroporins contribute to osmotic stress tolerance, freeze tolerance in yeast, glycerol uptake in bacteria and parasites, and rapid volume recovery after osmotic shock.

---

### Quantitative Description

#### Osmotic and Diffusive Permeability

The volume flux across a membrane is:

$$J_v = L_p\left(\Delta P - \sigma\,\Delta\Pi\right)$$

where $L_p$ is hydraulic conductivity, $\Delta P$ is the hydrostatic pressure difference, $\Delta\Pi$ is the osmotic pressure difference, and $\sigma$ is the reflection coefficient.

The osmotic water permeability $P_f$ (cm/s) links vesicle volume change to the osmotic driving force:

$$\frac{dV}{dt} = P_f\,A\,V_w\,\Delta C_{osm}$$

where $A$ is membrane area, $V_w \approx 18\ \text{cm}^3/\text{mol}$ is the molar volume of water, and $\Delta C_{osm}$ is the osmolarity difference (mol/cm³). The hydraulic conductivity and osmotic permeability are related by:

$$L_p = \frac{P_f\,V_w}{RT}$$

#### Single-Channel Permeability

The **single-channel osmotic permeability** $p_f$ (cm³/s per channel) is obtained by dividing the total increase in $P_f$ by the density of channels:

$$p_f = \frac{\left(P_f^{AQP} - P_f^{0}\right) A}{N}$$

where $P_f^{AQP}$ is the permeability of aquaporin-expressing membrane, $P_f^{0}$ is the baseline permeability, $A$ is the area, and $N$ is the number of functional monomers. For AQP1, reported $p_f$ values are on the order of $10^{-13}\ \text{cm}^3/\text{s}$ per monomer (about $3\times10^{9}$ water molecules per second), with variation across studies.

The conversion from $p_f$ to water molecules per second is:

$$\text{Rate} = \frac{p_f\,\Delta C_{osm}}{V_w}\cdot N_A \cdot V_w \cdots$$

The simplest practical form, using the relation $dV/dt = p_f V_w \Delta C_{osm}$ for one channel with $\Delta C_{osm}$ in mol/cm³ and $V_w$ in cm³/mol, is:

$$\frac{dN_w}{dt} = p_f\,\Delta C_{osm}\,N_A$$

where $N_A$ is Avogadro's number and $dN_w/dt$ is the net number of water molecules crossing per second.

**Example: Water molecules per second through one AQP1 monomer**

With $p_f = 6\times10^{-14}\ \text{cm}^3/\text{s}$ and an osmotic gradient of 200 mOsm/L (which is $2\times10^{-4}\ \text{mol/cm}^3$):

$$\frac{dN_w}{dt} = (6\times10^{-14})(2\times10^{-4})(6.022\times10^{23}) \approx 7.2\times10^{6}\ \text{water molecules per second}$$

This is a net flux at a modest osmotic gradient. The values in the literature of about $10^9$ s⁻¹ refer to the unidirectional (diffusive) exchange rate under equilibrium and the large osmotic driving forces used in some simulations or experiments. Net flux depends on the gradient, and the unidirectional exchange rate is much larger than net flux. Reported numbers vary by method and should be treated as order-of-magnitude values.

#### Stopped-Flow Analysis

In stopped-flow light scattering, vesicles or cells in an isoosmotic buffer are rapidly mixed with a hyperosmotic solution. Water efflux shrinks the vesicles and increases scattered light. The time course is fit by a single exponential with rate constant $k$:

$$I(t) = I_\infty + \left(I_0 - I_\infty\right)e^{-kt}$$

For a spherical vesicle of radius $r$ the osmotic permeability is approximated by:

$$P_f = \frac{k\,r}{3\,V_w\,C_{osm,out}}$$

where $C_{osm,out}$ is the final external osmolarity (a simplified expression valid for small osmotic perturbations).

**Example: Calculating $P_f$**

A proteoliposome of radius $r = 50$ nm = $5\times10^{-6}$ cm shrinks with $k = 300\ \text{s}^{-1}$ after a jump to a final external osmolarity of $C_{osm,out} = 4\times10^{-4}\ \text{mol/cm}^3$ (400 mOsm/L):

$$P_f = \frac{(300)(5\times10^{-6})}{3\,(18)\,(4\times10^{-4})} = \frac{1.5\times10^{-3}}{2.16\times10^{-2}} \approx 0.069\ \text{cm/s}$$

This is within the range of $P_f$ values reported for aquaporin-containing membranes (about 0.01–0.1 cm/s or higher), and it is much greater than that typical of a pure lipid bilayer (about $10^{-3}$ cm/s or less, depending on composition and temperature).

---

### Experimental Approaches

| Technique | Purpose |
| --- | --- |
| *Xenopus laevis* oocyte swelling assay | Express AQP cRNA and measure swelling rate in hypotonic buffer to determine $P_f$ |
| Stopped-flow light scattering on proteoliposomes | Compare vesicles with and without reconstituted protein |
| Planar lipid bilayers and electrophysiology | Test for ion leak and for gated solute conductance (for example AQP6, AQP1 as cGMP-activated cation channel in some reports, which remains controversial) |
| Isotopic water exchange ($\text{D}_2\text{O}$, $^3\text{H}_2\text{O}$) | Measure diffusive permeability $P_d$ and calculate $P_f/P_d$ |
| Fluorescence volume imaging (calcein quenching) in cells | Track cell volume responses |
| Site-directed mutagenesis (Cys189, ar/R residues, NPA) | Link residues to selectivity and inhibition |
| Knockout and knock-in mice | Define physiological roles (AQP1, AQP2, AQP3, AQP4, AQP5, AQP7, AQP9) |
| X-ray crystallography, electron crystallography, cryo-EM | Determine structure and conformations |
| Molecular dynamics simulations | Water permeation, proton exclusion, gating, energetics |
| Immunolocalization and proteomics | Tissue and subcellular distribution, interactions |
| Pharmacological probes | $\text{HgCl}_2$ (toxic), TEA, acetazolamide, and other claimed inhibitors, many of which lack validated specificity |

---

### Worked Examples

**Example: Estimating $P_f$ ratio between aquaporin-expressing and control cells**

An oocyte injected with AQP1 cRNA has an initial volume swelling rate corresponding to $P_f = 2.0\times10^{-2}$ cm/s, whereas water-injected controls have $P_f = 1.0\times10^{-3}$ cm/s. The enhancement is:

$$\frac{P_f^{AQP1}}{P_f^{control}} = \frac{2.0\times10^{-2}}{1.0\times10^{-3}} = 20$$

The oocyte swells about 20 times faster, consistent with channel-mediated water transport. Because oocytes lack endogenous aquaporins and have a low-permeability membrane, expression produces a large measurable difference.

**Example: Inferring a channel-mediated route from the Arrhenius activation energy**

Water permeability of vesicles is measured at several temperatures, and the logarithm of $P_f$ is plotted against $1/T$. The slope gives $-E_a/R$:

$$\ln P_f = \ln A - \frac{E_a}{R}\cdot\frac{1}{T}$$

Suppose the slope is $-2000\ \text{K}$. Then:

$$E_a = (2000\ \text{K})(1.987\ \text{cal/(mol·K)}) \approx 3.97\ \text{kcal/mol}$$

An activation energy below about 5 kcal/mol suggests channel-mediated water transport, whereas about 10–15 kcal/mol suggests transport through lipid.

**Example: Hydraulic conductivity conversion**

For $P_f = 0.05$ cm/s at $T = 310$ K, with $V_w = 18\ \text{cm}^3/\text{mol}$ and $R = 82.06\ \text{cm}^3\text{·atm/(mol·K)}$:

$$L_p = \frac{P_f V_w}{RT} = \frac{(0.05)(18)}{(82.06)(310)} = \frac{0.9}{25{,}439} \approx 3.5\times10^{-5}\ \text{cm/(s·atm)}$$

**Example: Time constant for cell volume equilibration**

A spherical cell of radius $r = 10\ \mu\text{m} = 1\times10^{-3}$ cm has $P_f = 0.01$ cm/s. For small osmotic perturbations, the exponential rate constant is:

$$k = \frac{3\,P_f\,V_w\,C_{osm}}{r}$$

with $C_{osm} = 3\times10^{-4}\ \text{mol/cm}^3$ (300 mOsm/L):

$$k = \frac{3\,(0.01)(18)(3\times10^{-4})}{1\times10^{-3}} = 0.162\ \text{s}^{-1}$$

The time constant is $\tau = 1/k \approx 6.2$ s. With a ten-fold higher $P_f$, $\tau$ falls to about 0.6 s, which shows how aquaporins allow cells to equilibrate volume within seconds.

**Example: Python calculations**

```python
import math

R_CAL = 1.987          # cal/(mol K)
R_CM3ATM = 82.06       # cm^3 atm/(mol K)
NA = 6.022e23
VW = 18.0              # cm^3/mol

def activation_energy_kcal(slope_K):
    """Ea from Arrhenius slope (-Ea/R) in K."""
    return abs(slope_K) * R_CAL / 1000.0

def hydraulic_conductivity(pf_cm_s, temp_K):
    return pf_cm_s * VW / (R_CM3ATM * temp_K)

def pf_from_stopped_flow(k_s, radius_cm, c_osm_out):
    return k_s * radius_cm / (3.0 * VW * c_osm_out)

def volume_rate_constant(pf, radius_cm, c_osm):
    return 3.0 * pf * VW * c_osm / radius_cm

def water_rate_per_channel(pf_single, delta_c_osm):
    """Net water molecules per second through one channel."""
    return pf_single * delta_c_osm * NA

print(f"Ea (slope -2000 K) = {activation_energy_kcal(-2000):.2f} kcal/mol")
print(f"Lp at Pf=0.05 cm/s, 310 K = {hydraulic_conductivity(0.05, 310):.2e} cm/(s atm)")
print(f"Pf from stopped-flow = {pf_from_stopped_flow(300, 5e-6, 4e-4):.3f} cm/s")
k = volume_rate_constant(0.01, 1e-3, 3e-4)
print(f"Volume rate constant k = {k:.3f} 1/s; tau = {1/k:.1f} s")
print(f"Net water/s per channel = {water_rate_per_channel(6e-14, 2e-4):.2e}")
```

**Output**

```plaintext
Ea (slope -2000 K) = 3.97 kcal/mol
Lp at Pf=0.05 cm/s, 310 K = 3.54e-05 cm/(s atm)
Pf from stopped-flow = 0.069 cm/s
Volume rate constant k = 0.162 1/s; tau = 6.2 s
Net water/s per channel = 7.22e+06
```

Values are rounded and depend on the constants used.

---

### Aquaporins in Disease and Medicine

| Condition | Aquaporin involvement |
| --- | --- |
| Nephrogenic diabetes insipidus | Loss-of-function mutations in AQP2 (autosomal recessive and dominant forms) or the V2 receptor impair urine concentration, causing polyuria and polydipsia |
| Neuromyelitis optica spectrum disorder (NMOSD) | Autoantibodies (NMO-IgG) target AQP4 on astrocytes, causing complement- and cell-mediated inflammatory demyelinating lesions of the optic nerve and spinal cord |
| Cataract | Mutations in AQP0 cause congenital cataract, which highlights its structural and permeability roles in lens fibers |
| Cerebral edema | AQP4 participates in both formation and resolution of brain edema after stroke, trauma, and infection |
| Hydrocephalus and CSF production | AQP1 in choroid plexus contributes to CSF secretion |
| Dry mouth and dry eye | Altered AQP5 expression or localization is reported in Sjögren syndrome |
| Cancer | Several AQPs (AQP1, AQP3, AQP5, AQP9) are overexpressed in some tumors and have been implicated in cell migration, proliferation, and angiogenesis [Inference: mechanisms and causal roles vary by tumor type] |
| Obesity and diabetes | AQP7 and AQP9 variants and expression changes are associated with altered glycerol flux and lipid metabolism [Inference] |
| Heart failure and water retention | Increased vasopressin signaling elevates AQP2 abundance, contributing to hyponatremia; vasopressin receptor antagonists (vaptans) reduce AQP2 insertion |
| Malaria and parasitic infection | Parasite aquaglyceroporins are being investigated as drug targets |
| Skin conditions | AQP3 modulates hydration, elasticity, and wound healing |

Development of small-molecule aquaporin inhibitors and activators has been challenging because of the narrow, highly conserved pore and the lack of validated, selective compounds. Many reported inhibitors have been disputed in independent studies, and treatment strategies often target upstream regulators such as the V2 receptor instead.

---

### Biotechnology and Applications

- **Biomimetic membranes.** Aquaporin-based biomimetic membranes (for example AqpZ incorporated in polymer vesicles or thin-film composite membranes) are explored for water purification and desalination. Performance claims depend on membrane preparation and scale-up, and practical durability remains an open engineering challenge [Inference].
- **Crop improvement.** Altering PIP and TIP expression has been used experimentally to modify drought tolerance, root hydraulics, and photosynthesis.
- **Cryopreservation.** Aquaporin expression or glycerol permeability can influence cell tolerance to freezing and cryoprotectant loading.
- **Imaging and diagnostics.** AQP4 antibody assays are a standard diagnostic component for NMOSD.
- **Protein engineering.** Aquaporins serve as templates to study the principles of selective transport and to engineer channels for new solutes.

---

### Common Misconceptions

- **"Aquaporins pump water."** They are passive channels. The direction and rate of net flow depend on osmotic and hydrostatic gradients.
- **"Water cannot cross membranes without aquaporins."** Water permeates the lipid bilayer by solubility–diffusion at measurable rates. Aquaporins greatly increase permeability in cells that need rapid water flux, and some cells with low water flux requirements express few aquaporins.
- **"Aquaporins conduct protons because water does."** They block proton conduction through electrostatic and dipole-orientation mechanisms, which preserves the proton motive force and membrane potential.
- **"All aquaporins transport only water."** Aquaglyceroporins transport glycerol, urea, and other solutes, and several isoforms conduct $\text{NH}_3$, $\text{H}_2\text{O}_2$, metalloids, or ions.
- **"The tetramer has one pore."** Each monomer has its own functional water pore, and the central tetrameric pore is separate and has uncertain function.
- **"Mercury is a specific aquaporin inhibitor."** Mercury inhibits some isoforms by binding a pore-lining cysteine, but it is nonspecific, toxic, and ineffective on others such as AQP4.
- **"More aquaporins always mean more net water flow."** Net flow still requires an osmotic or hydrostatic driving force, and other transporters set the gradients.
- **"AQP4 inhibition would simply reduce brain edema."** Because AQP4 contributes to both edema formation and clearance, the effect depends on edema type and timing.

---

**Key Points**

- Aquaporins are tetrameric MIP-family channels whose monomers each form a narrow, single-file water pore with a roughly 2.8 Å constriction.
- Selectivity depends on the ar/R filter and NPA motifs, which exclude larger solutes and block proton transport through electrostatic and dipole reorientation effects.
- Mammals express 13 aquaporins, divided into orthodox water channels, aquaglyceroporins, and intracellular unorthodox isoforms, each with distinct tissue roles.
- Activity is regulated by trafficking (AQP2 and vasopressin), phosphorylation, gating by pH and $\text{Ca}^{2+}$ (plant PIPs), and expression control.
- Water flux is quantified through $P_f$, $L_p$, and $P_f/P_d$, and the activation energy distinguishes channel-mediated from bilayer transport.
- Aquaporin dysfunction is linked to nephrogenic diabetes insipidus, cataract, NMOSD, and altered fluid and glycerol homeostasis.

**Conclusion**

Aquaporins solve a fundamental biophysical problem: how to move water across hydrophobic membranes at high rates without compromising ion and proton gradients. Their hourglass fold, single-file pore, ar/R constriction, and NPA dipole-reorienting motif combine steric and electrostatic selection to achieve fast, selective water permeation. Differences among isoforms in pore geometry, regulation, and localization tailor water and small-solute flux to the needs of kidney, brain, eye, glands, adipose tissue, plants, and microbes. Quantitative tools such as $P_f$, $L_p$, $P_f/P_d$, and Arrhenius analysis allow experimenters to connect molecular function to physiological water balance.

**Related Topics**

- Osmosis and tonicity
- Simple and facilitated diffusion
- Selective permeability and the solubility–diffusion model
- Renal physiology: countercurrent multiplication and vasopressin signaling
- Aquaglyceroporins and glycerol metabolism
- Glymphatic system and brain fluid homeostasis
- Plant water relations and root hydraulic conductivity
- Proton exclusion and the Grotthuss mechanism in channels
- Structural biology of MIP-family proteins
- Biomimetic aquaporin membranes for water purification