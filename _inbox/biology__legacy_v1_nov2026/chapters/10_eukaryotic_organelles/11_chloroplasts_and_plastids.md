## Chloroplasts and Plastids


### Overview

**Plastids** are a family of double-membrane-bound (in primary lineages), semi-autonomous organelles found in plants and algae. They descend from a cyanobacterial endosymbiont, keep their own small genome (the **plastome**) and a bacterial-type gene-expression machinery, and carry out a large share of the cell's biosynthesis in addition to photosynthesis. The **chloroplast** is the photosynthetic plastid. It contains chlorophyll-bearing thylakoid membranes where light energy is converted into chemical energy (ATP and NADPH), and a stroma where CO₂ is fixed into carbohydrate.

**Key Points**

- Plastids arose by **endosymbiosis** of a cyanobacterium by a heterotrophic eukaryote. Endosymbiosis is the process in which one cell comes to live permanently inside another and becomes an organelle.
- All plastids share one origin but differentiate into types (chloroplast, chromoplast, amyloplast, etioplast, etc.) according to tissue, developmental stage, and environmental signals.
- Roughly 3,000 distinct proteins function in a typical plant plastid. Only about 80–90 are encoded by the plastome. The rest are encoded in the nucleus and imported post-translationally.
- Plastids make fatty acids, amino acids, nucleotides, tetrapyrroles (chlorophyll, heme), isoprenoids (carotenoids, plastoquinone, hormone precursors), and starch. They also host sulfur and nitrogen assimilation.
- Plastids divide by binary fission using a ring of FtsZ proteins inherited from the cyanobacterial ancestor. They never form de novo.
- Most angiosperms transmit plastids maternally, but inheritance patterns vary across lineages.

---

### Evolutionary Origin

#### Endosymbiotic Theory

**Primary endosymbiosis** is the engulfment and retention of a free-living cyanobacterium by a eukaryotic host. It happened once in the ancestor of **Archaeplastida** (glaucophytes, red algae, and green algae plus land plants). Molecular-clock estimates for the event are broad, commonly in the range of roughly 1.0–1.6 billion years ago, and depend on calibration choices.

**Supporting evidence**

| Evidence | Observation |
| --- | --- |
| Membrane architecture | Two envelope membranes. The inner membrane is bacterial-like in lipid composition (galactolipids, with no cholesterol). |
| Genome | Circular-mapping, polyploid genome organized in nucleoids, with operon-like gene clusters. |
| Ribosomes | 70S ribosomes with 16S, 23S, 5S, and 4.5S rRNAs. They are sensitive to antibiotics such as spectinomycin, streptomycin, and chloramphenicol. |
| Phylogenetics | Plastid genes group within cyanobacteria. Nuclear genes of cyanobacterial origin are found throughout Archaeplastida. |
| Cell-wall remnants | Glaucophyte plastids (cyanelles) retain a peptidoglycan layer. Some mosses and other plants retain peptidoglycan-synthesis genes. |
| Division | FtsZ and Min-system homologs divide plastids. |
| Photosynthetic machinery | PSII, PSI, cytochrome b₆f, and ATP synthase are homologous to cyanobacterial complexes. |

**Endosymbiotic gene transfer (EGT)** is the movement of genes from the organelle genome to the host nucleus. It reduced a cyanobacterial genome of several thousand genes to a plastome of about 100–130 genes in most land plants. Products of transferred genes are returned to the plastid through the protein import system.

**Secondary and tertiary endosymbiosis** occur when a eukaryote engulfs another eukaryote that already contains a plastid. This produces plastids with three or four surrounding membranes in many algal groups. In some lineages a vestigial nucleus, the **nucleomorph**, persists.

```mermaid
flowchart TD
    A["Heterotrophic eukaryote host"] -->|"engulfs"| B["Free-living cyanobacterium"]
    B -->|"primary endosymbiosis"| C["Archaeplastida ancestor with two-membrane plastid"]
    C --> D["Glaucophytes: cyanelle with peptidoglycan"]
    C --> E["Red algae: rhodoplast"]
    C --> F["Green algae and land plants: chloroplast"]
    E -->|"secondary endosymbiosis"| G["Cryptophytes, haptophytes, stramenopiles: four-membrane plastid"]
    E -->|"secondary endosymbiosis"| H["Dinoflagellates peridinin type: three membranes"]
    E -->|"secondary endosymbiosis"| I["Apicomplexa: non-photosynthetic apicoplast"]
    F -->|"secondary endosymbiosis"| J["Euglenids: three membranes"]
    F -->|"secondary endosymbiosis"| K["Chlorarachniophytes: four membranes with nucleomorph"]
    G -->|"tertiary endosymbiosis"| L["Some dinoflagellates with replaced plastids"]
```

#### Plastid Lineage Summary

| Lineage | Plastid name | Surrounding membranes | Origin | Notable pigments |
| --- | --- | --- | --- | --- |
| Glaucophytes | Cyanelle (muroplast) | 2 (plus peptidoglycan layer) | Primary | Chlorophyll a, phycobilisomes |
| Red algae | Rhodoplast | 2 | Primary | Chlorophyll a, phycoerythrin, phycocyanin |
| Green algae, land plants | Chloroplast | 2 | Primary | Chlorophyll a and b |
| Euglenids | Chloroplast | 3 | Secondary (green alga) | Chlorophyll a and b |
| Chlorarachniophytes | Chloroplast | 4 (with nucleomorph) | Secondary (green alga) | Chlorophyll a and b |
| Cryptophytes | Chloroplast | 4 (with nucleomorph) | Secondary (red alga) | Chlorophyll a, c, phycobiliproteins |
| Haptophytes | Chloroplast | 4 | Secondary (red alga) | Chlorophyll a, c |
| Diatoms, brown algae | Chloroplast | 4 | Secondary (red alga) | Chlorophyll a, c, fucoxanthin |
| Dinoflagellates (peridinin type) | Chloroplast | 3 | Secondary (red alga) | Chlorophyll a, c₂, peridinin |
| Apicomplexa (*Plasmodium*, *Toxoplasma*) | Apicoplast | 4 | Secondary (red alga) | None (non-photosynthetic) |
| *Paulinella* | Chromatophore | 2 | Independent primary event | Cyanobacterial pigments |

---

### Plastid Diversity and Interconversion

Plastids are developmentally plastic. A single plant genome can generate many plastid forms, and several are interconvertible.

| Plastid type | Typical location | Defining features | Main function |
| --- | --- | --- | --- |
| Proplastid | Meristems, embryos | Small, few internal membranes, undifferentiated | Precursor to other types |
| Etioplast | Dark-grown (etiolated) seedlings | Prolamellar body, a paracrystalline lipid–protein lattice containing protochlorophyllide and POR enzyme | Prepares for rapid greening on illumination |
| Chloroplast | Leaves, stems, green tissues | Grana, stroma lamellae, chlorophyll | Photosynthesis, biosynthesis |
| Chromoplast | Ripe fruit, petals, carrot root | Carotenoid-rich plastoglobuli, crystals, or membranes | Pigmentation for pollinator or disperser attraction |
| Amyloplast | Roots, tubers, cereal endosperm, root-cap columella cells | Large starch granules | Starch storage, gravity sensing |
| Elaioplast | Tapetum, some seeds | Lipid-rich plastoglobuli | Lipid storage |
| Proteinoplast | Some storage tissues | Protein crystals or inclusions | Protein storage |
| Gerontoplast | Senescing leaves | Thylakoid breakdown, enlarged plastoglobuli | Nutrient remobilization |
| Leucoplast | Non-green tissues (general term) | Colorless | Umbrella term for non-pigmented plastids |

```mermaid
flowchart LR
    P["Proplastid"] -->|"light"| C["Chloroplast"]
    P -->|"darkness"| E["Etioplast"]
    E -->|"illumination: de-etiolation"| C
    P --> A["Amyloplast"]
    P --> L["Elaioplast"]
    P --> PR["Proteinoplast"]
    C -->|"fruit ripening"| CH["Chromoplast"]
    C -->|"senescence"| G["Gerontoplast"]
    A -->|"light exposure"| C
    A --> CH
    CH -->|"re-greening in some species"| C
```

**Key Points**

- Plastid type is determined by both nuclear gene expression programs and signals from the plastid itself. Light, hormones (especially cytokinin), sugar status, and developmental programs all contribute.
- Some conversions are reversible, such as amyloplast ↔ chloroplast on illumination and chromoplast → chloroplast during re-greening of citrus fruit. Gerontoplast formation is generally treated as a terminal stage.

---

### Chloroplast Ultrastructure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" font-family="Arial, Helvetica, sans-serif" font-size="14">
<title>Chloroplast Ultrastructure (svg_diagram)</title>
<rect width="960" height="470" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1b5e20">Chloroplast Ultrastructure (svg_diagram)</text>
<ellipse cx="480" cy="240" rx="300" ry="165" fill="#c8e6c9" stroke="#1b5e20" stroke-width="4" />
<ellipse cx="480" cy="240" rx="290" ry="155" fill="#e8f5e9" stroke="#388e3c" stroke-width="3" />
<polyline points="326,200 400,148" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<polyline points="326,205 390,298" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<polyline points="476,148 540,207" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<polyline points="466,286 540,230" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<polyline points="578,247 620,294" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<polyline points="466,310 600,318" fill="none" stroke="#2e7d32" stroke-width="4" stroke-linecap="round" />
<g transform="translate(250 170)"><g>
<rect x="0" y="0" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="12" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="24" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="36" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="48" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
</g>
</g><g transform="translate(400 120)"><g>
<rect x="0" y="0" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="12" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="24" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="36" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="48" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
</g>
</g><g transform="translate(540 190)"><g>
<rect x="0" y="0" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="12" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="24" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="36" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="48" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
</g>
</g><g transform="translate(390 270)"><g>
<rect x="0" y="0" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="12" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="24" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="36" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="48" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
</g>
</g><g transform="translate(600 290)"><g>
<rect x="0" y="0" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="12" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="24" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="36" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
<rect x="0" y="48" width="76" height="9" rx="4.5" fill="#43a047" stroke="#1b5e20" stroke-width="1.2" />
</g>
</g><ellipse cx="680" cy="180" rx="30" ry="18" fill="#ffffff" stroke="#9e9e9e" stroke-width="2" />
<circle cx="310" cy="300" r="6" fill="#ff9800" stroke="#e65100" />
<circle cx="352" cy="305" r="5" fill="#ff9800" stroke="#e65100" />
<circle cx="250" cy="262" r="5" fill="#ff9800" stroke="#e65100" />
<ellipse cx="330" cy="335" rx="36" ry="17" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="650" cy="250" r="2.5" fill="#424242" />
<circle cx="662" cy="262" r="2.5" fill="#424242" />
<circle cx="640" cy="266" r="2.5" fill="#424242" />
<circle cx="672" cy="246" r="2.5" fill="#424242" />
<circle cx="655" cy="276" r="2.5" fill="#424242" />
<g stroke="#616161" stroke-width="1" fill="none">
<line x1="170" y1="108" x2="230" y2="149" />
<line x1="170" y1="173" x2="215" y2="177" />
<line x1="170" y1="228" x2="252" y2="199" />
<line x1="170" y1="298" x2="304" y2="300" />
<line x1="170" y1="358" x2="294" y2="338" />
<line x1="790" y1="104" x2="477" y2="128" />
<line x1="790" y1="152" x2="510" y2="177" />
<line x1="790" y1="200" x2="709" y2="186" />
<line x1="790" y1="250" x2="678" y2="248" />
<line x1="790" y1="300" x2="702" y2="300" />
<line x1="790" y1="350" x2="701" y2="347" />
</g>
<g fill="#212121">
<text x="165" y="112" text-anchor="end">Outer membrane</text>
<text x="165" y="177" text-anchor="end">Inner membrane</text>
<text x="165" y="232" text-anchor="end">Thylakoid membrane</text>
<text x="165" y="302" text-anchor="end">Plastoglobule</text>
<text x="165" y="362" text-anchor="end">Nucleoid (cpDNA)</text>
<text x="795" y="108">Granum (thylakoid stack)</text>
<text x="795" y="156">Stroma lamella</text>
<text x="795" y="204">Starch granule</text>
<text x="795" y="254">70S ribosomes</text>
<text x="795" y="304">Stroma</text>
<text x="795" y="354">Intermembrane space</text>
</g>
<text x="480" y="455" text-anchor="middle" font-size="12" fill="#616161">Schematic only: proportions and counts are not to scale.</text>
</svg>

#### Size, Shape, and Number

In higher-plant mesophyll cells, chloroplasts are typically lens-shaped, about 4–10 µm in diameter and 1–3 µm thick, with tens of copies per cell (a range of roughly 10 to over 100, depending on species, cell type, and conditions). Algal chloroplasts range from one large cup-shaped or ribbon-like plastid per cell (*Chlamydomonas*, *Spirogyra*) to many small discoid plastids (diatoms).

#### Envelope

| Component | Properties |
| --- | --- |
| Outer envelope membrane | Contains porin-like β-barrel proteins that allow passage of small solutes (roughly up to 10 kDa). It carries the TOC protein-import complex and enzymes of galactolipid synthesis such as DGD1 (digalactosyldiacylglycerol synthase). |
| Intermembrane space | Narrow compartment with limited metabolite exchange and import-related chaperones. |
| Inner envelope membrane | Selectively permeable. It carries specific transporters (for example, the triose-phosphate/phosphate translocator, TPT), the TIC import complex, and MGD1 (monogalactosyldiacylglycerol synthase). |

**Stromules** are thin, dynamic, stroma-filled tubules extending from plastids. They are best seen when stroma-targeted fluorescent proteins are imaged in living cells. They increase under stress and in non-green tissues, and their roles in plastid–nucleus and plastid–organelle contact are an area of active research. Evidence linking stromules to immune signaling is emerging [Inference].

#### Stroma

The **stroma** is the aqueous matrix between the inner envelope and the thylakoid membranes. It contains:

- The enzymes of the Calvin–Benson–Bassham (CBB) cycle, including **Rubisco** (ribulose-1,5-bisphosphate carboxylase/oxygenase).
- Starch granules (transitory starch accumulates during the day).
- Nucleoids (DNA–protein complexes), 70S ribosomes, tRNAs, and the plastid transcription machinery.
- Plastoglobuli, lipoprotein particles that store lipids such as prenylquinones, carotenoids, and tocopherols. They contain plastoglobulin (PGL) proteins and enzymes in the ABC1K kinase family.
- Enzymes for fatty acid, amino acid, and isoprenoid biosynthesis.

#### Thylakoid System

**Thylakoids** are flattened membrane sacs enclosing a lumen. In land plants they are differentiated into:

- **Grana**: stacks of tightly appressed thylakoid discs, typically about 300–600 nm in diameter and often 5–20 discs high (species and light-condition dependent).
- **Stroma lamellae**: unstacked thylakoids connecting different grana.
- **Grana margins**: curved edges that serve as the transition zone.

The thylakoid lumen is a single continuous compartment. Its pH drops during illumination (to roughly 5.8–6.5 depending on light intensity, with the stroma rising to about 7.8–8.0). This ΔpH is a major component of the driving force for ATP synthesis.

**Thylakoid lipids** are dominated by galactolipids. Their approximate proportions are MGDG (monogalactosyldiacylglycerol, about half), DGDG (digalactosyldiacylglycerol, about a quarter to a third), plus smaller amounts of SQDG (sulfoquinovosyldiacylglycerol) and PG (phosphatidylglycerol). Phospholipids are scarce, which is a major difference from most eukaryotic membranes. Exact proportions vary with species, growth conditions, and measurement method.

#### Comparison with Mitochondria

| Feature | Chloroplast | Mitochondrion |
| --- | --- | --- |
| Ancestor | Cyanobacterium | α-Proteobacterium |
| Membranes | 2 (primary plastids) | 2 |
| Internal membrane system | Thylakoids (separate from inner envelope in mature organelle) | Cristae (continuous with inner membrane) |
| Energy conversion | Light → ATP, NADPH | Oxidation of reduced carbon → ATP |
| Proton gradient direction | H⁺ pumped into the thylakoid lumen | H⁺ pumped into the intermembrane space |
| Genome size (typical land plant) | ~120–160 kb | ~200 kb to >10 Mb (highly variable) |
| Division machinery | FtsZ-based plus dynamin-like ARC5 | Dynamin-like Drp/Dnm1-based, with FtsZ in some algae |

---

### Thylakoid Membrane Organization and Photosynthetic Complexes

#### Major Protein Complexes

| Complex | Core function | Notable features |
| --- | --- | --- |
| Photosystem II (PSII) | Light-driven water oxidation and plastoquinone reduction | Dimeric core with D1 (PsbA) and D2 (PsbD), oxygen-evolving complex (OEC, a Mn₄CaO₅ cluster), P680 reaction center |
| Cytochrome b₆f | Plastoquinol oxidation, plastocyanin reduction, proton translocation via the Q-cycle | Contains cytochrome f, cytochrome b₆, Rieske Fe-S protein, subunit IV |
| Photosystem I (PSI) | Light-driven reduction of ferredoxin | P700 reaction center, Fe-S clusters (Fₓ, F_A, F_B), PsaA/PsaB heterodimer |
| ATP synthase (CF₁CF₀) | ATP synthesis driven by proton-motive force | c-ring in spinach has 14 subunits, giving 14 H⁺ per 3 ATP (about 4.67 H⁺ per ATP) |
| Light-harvesting complexes (LHCII, LHCI) | Antenna pigment–protein complexes | Bind chlorophyll a, b and xanthophylls |
| NDH complex | Cyclic electron flow around PSI | Homologous to respiratory Complex I |

#### Lateral Heterogeneity

The complexes are not uniformly distributed across the thylakoid membrane.

- **PSII** (and LHCII) is concentrated in appressed grana stacks.
- **PSI** and **ATP synthase** are excluded from the appressed regions because their stromal-facing domains would not fit between stacked membranes. They are located in stroma lamellae and grana margins.
- **Cytochrome b₆f** is distributed across both regions.

This separation is thought to reduce spillover of excitation energy from PSII to PSI. Grana stacking is promoted by interactions between LHCII trimers on adjacent membranes and by electrostatic screening by cations. CURT1 (CURVATURE THYLAKOID 1) proteins promote membrane curvature at grana margins.

---

### Light-Dependent Reactions

#### Linear Electron Flow

In **linear (non-cyclic) electron flow**, electrons move from water to NADP⁺. The route is often drawn as the "Z-scheme" because of the zigzag of redox potentials, with two photon-driven uphill steps at PSII and PSI.

```mermaid
flowchart LR
    H2O["2 H2O"] -->|"oxygen-evolving complex"| PSII["PSII P680"]
    PSII -->|"pheophytin, QA, QB"| PQ["Plastoquinone pool"]
    PQ --> B6F["Cytochrome b6f"]
    B6F --> PC["Plastocyanin"]
    PC --> PSI["PSI P700"]
    PSI --> FD["Ferredoxin"]
    FD --> FNR["FNR"]
    FNR --> NADPH["NADPH"]
    FD -.->|"cyclic flow via PGR5/PGRL1 or NDH"| PQ
```

The net reaction for four electrons moved from water to NADP⁺ is:

$$2H_2O + 2NADP^+ + 8\,h\nu \rightarrow O_2 + 2NADPH + 2H^+$$

The minimum theoretical requirement is therefore 8 absorbed photons per O₂ (2 photons per electron, 4 electrons). Measured values in whole leaves are typically higher.

#### Photon Energy

The energy of a photon is:

$$E = \frac{hc}{\lambda}$$

At 680 nm (the red absorption maximum associated with P680), $E \approx 2.92 \times 10^{-19}$ J per photon, which is about 176 kJ per mole of photons. At 700 nm it is about 171 kJ per mole of photons.

#### Proton-Motive Force and ATP Synthesis

Proton translocation into the lumen has two sources: water oxidation at PSII releases protons into the lumen, and the cytochrome b₆f **Q-cycle** moves additional protons across the membrane. For four electrons passing through linear flow, roughly 12 H⁺ are accumulated in the lumen (4 from water oxidation plus about 8 from the Q-cycle).

The proton-motive force in the thylakoid can be written in terms of its two components:

$$\Delta p = \Delta\Psi + 59\,\Delta pH \quad (\text{mV at } 25^\circ\text{C})$$

where $\Delta\Psi$ is the electrical potential difference across the membrane and $\Delta pH = pH_{stroma} - pH_{lumen}$. In chloroplasts the ΔpH component typically dominates, because counter-ion movements (Mg²⁺, K⁺, Cl⁻) dissipate much of the electrical component.

**Example: ATP/NADPH budget**

For 4 electrons in linear flow (producing 2 NADPH) with a c₁₄-ring ATP synthase (14 H⁺ per 3 ATP, so 4.67 H⁺ per ATP):

- ATP made ≈ 12 H⁺ ÷ 4.67 H⁺ per ATP ≈ 2.57 ATP.
- ATP:NADPH ≈ 2.57 ÷ 2 ≈ 1.29.

The CBB cycle consumes 3 ATP and 2 NADPH per CO₂ fixed (an ATP:NADPH ratio of 1.5). Linear flow therefore leaves an ATP shortfall, which is thought to be made up by **cyclic electron flow** around PSI (no NADPH produced, additional ATP made), the Mehler-type water–water cycle, and export of reducing equivalents through the malate valve. The exact contributions vary with species and conditions.

#### Cyclic Electron Flow

In **cyclic electron flow (CEF)**, electrons from ferredoxin return to the plastoquinone pool instead of reducing NADP⁺. Two routes are recognized: a PGR5/PGRL1-dependent route and an NDH-dependent route. CEF contributes to ΔpH formation and ATP production without net NADPH formation, and it helps regulate photoprotection.

#### Photoprotection and Regulation

| Mechanism | Description |
| --- | --- |
| Non-photochemical quenching (NPQ), energy-dependent component (qE) | Lumen acidification protonates PsbS and activates violaxanthin de-epoxidase (VDE), converting violaxanthin to zeaxanthin and dissipating excess excitation as heat. |
| Xanthophyll cycle | VDE converts violaxanthin → antheraxanthin → zeaxanthin in high light. Zeaxanthin epoxidase (ZEP) reverses it in low light. |
| State transitions | The STN7 kinase phosphorylates a mobile pool of LHCII when the plastoquinone pool is reduced, redistributing it toward PSI. TAP38/PPH1 dephosphorylates it. |
| PSII repair cycle | Photodamaged D1 protein is degraded (FtsH and Deg proteases) and replaced with newly synthesized D1 in a cycle involving partial PSII disassembly. |
| Antioxidant systems | Ascorbate peroxidase, superoxide dismutase, glutathione, tocopherols, and carotenoids detoxify reactive oxygen species (ROS), including singlet oxygen (¹O₂) formed at PSII and superoxide from PSI. |
| Thioredoxin regulation | Light-reduced ferredoxin reduces thioredoxins via ferredoxin–thioredoxin reductase, activating CBB enzymes and other redox-regulated targets. |

**Key Points**

- Photosynthetic light harvesting is regulated on timescales from seconds (qE, state transitions) to hours or days (changes in antenna size, pigment content, and protein composition).
- Engineering faster NPQ relaxation has been reported to improve biomass in field-grown tobacco in some trials. Such results are species- and environment-dependent.

---

### Carbon Fixation and Stromal Metabolism

#### Calvin–Benson–Bassham Cycle

The **CBB cycle** is the pathway that fixes CO₂ into triose phosphates in the stroma. It has three phases:

1. **Carboxylation**: Rubisco adds CO₂ to ribulose-1,5-bisphosphate (RuBP), producing two molecules of 3-phosphoglycerate (3-PGA).
2. **Reduction**: 3-PGA is phosphorylated by ATP (phosphoglycerate kinase) and reduced by NADPH (glyceraldehyde-3-phosphate dehydrogenase) to glyceraldehyde-3-phosphate (G3P).
3. **Regeneration**: Most G3P is rearranged through transketolase, aldolase, SBPase, and other enzymes to regenerate RuBP, using ATP (phosphoribulokinase).

Simplified net stoichiometry (protons and water omitted) for the synthesis of one net G3P:

$$3\,CO_2 + 9\,ATP + 6\,NADPH \rightarrow G3P + 9\,ADP + 8\,P_i + 6\,NADP^+$$

#### Rubisco

- Form I Rubisco in plants is an L₈S₈ hexadecamer (about 560 kDa): eight large subunits encoded by the plastid *rbcL* gene and eight small subunits encoded by a nuclear *RbcS* gene family.
- Assembly requires chaperonin Cpn60/Cpn20 and dedicated assembly factors (for example RbcX, Raf1, Raf2, BSD2).
- Rubisco is slow (turnover on the order of a few s⁻¹ per active site in C₃ plants) and can react with O₂ as well as CO₂. It is often cited as the most abundant protein on Earth, and in C₃ leaves it can account for roughly half of soluble protein.
- **Rubisco activase** uses ATP to remove inhibitory sugar phosphates from the active site.

The relative rates of carboxylation ($v_c$) and oxygenation ($v_o$) depend on the enzyme's specificity factor $S_{c/o}$ and the local gas concentrations:

$$\frac{v_c}{v_o} = S_{c/o}\,\frac{[CO_2]}{[O_2]}$$

**Example: Oxygenation fraction**

Using illustrative values of $S_{c/o} = 90$, $[CO_2] = 8\ \mu M$, and $[O_2] = 260\ \mu M$:

- $v_c/v_o = 90 \times 8 / 260 \approx 2.77$.
- Oxygenation fraction $= 1/(1 + 2.77) \approx 0.27$, so roughly one in four catalytic events is an oxygenation under these assumed conditions.

Real values depend on temperature, species, and the CO₂ concentration at Rubisco.

#### Photorespiration

When Rubisco oxygenates RuBP it produces one 3-PGA and one 2-phosphoglycolate (2-PG), which inhibits several chloroplast enzymes. **Photorespiration** is the multi-organelle salvage pathway that converts 2-PG back to 3-PGA:

1. In the chloroplast, 2-PG is dephosphorylated to glycolate.
2. In the peroxisome, glycolate is oxidized to glyoxylate and converted to glycine.
3. In the mitochondrion, two glycines are converted to serine, releasing CO₂ and NH₃.
4. In the peroxisome, serine is converted to glycerate.
5. In the chloroplast, glycerate is phosphorylated to 3-PGA.

Photorespiration releases previously fixed carbon and nitrogen, costs energy, and also contributes to redox and signaling networks. Synthetic bypasses that metabolize glycolate within the chloroplast have been reported to increase biomass in field-grown tobacco (an increase of about 40% was reported in one study), but results depend on species and environment.

#### CO₂-Concentrating Mechanisms

| Mechanism | Where | Outline |
| --- | --- | --- |
| C₄ photosynthesis | Many grasses, some eudicots | Initial fixation by PEP carboxylase in mesophyll cells. Malate or aspartate is shuttled to bundle-sheath cells, where decarboxylation raises CO₂ around Rubisco. Bundle-sheath chloroplasts are often structurally distinct (for example, agranal in NADP-ME species like maize). |
| CAM | Succulents, many epiphytes | Temporal separation: nighttime CO₂ uptake, storage as malate in the vacuole, and daytime decarboxylation behind closed stomata. |
| Pyrenoid-based | Many algae and hornworts | A Rubisco-rich proteinaceous body. In *Chlamydomonas*, the linker protein EPYC1 helps condense Rubisco into a phase-separated matrix, supported by carbonic anhydrase and bicarbonate transporters. |

(Cyanobacteria use **carboxysomes**, which are protein-shell compartments rather than plastid structures.)

#### Regulation of the CBB Cycle

- **Light activation** via the ferredoxin–thioredoxin system (fructose-1,6-bisphosphatase, sedoheptulose-1,7-bisphosphatase, phosphoribulokinase, and others).
- **Stromal pH and Mg²⁺**: illumination raises stromal pH (about 7 to 8) and Mg²⁺, favoring Rubisco and FBPase activity.
- **Metabolite feedback**: for example, 3-PGA activates ADP-glucose pyrophosphorylase, linking carbon supply to starch synthesis.
- **Protein-protein regulation**: for example, CP12 forms a complex with GAPDH and phosphoribulokinase to inactivate them in the dark.

#### Starch and Sugar Export

- **Triose phosphates** are exported through the **TPT**, which exchanges them with inorganic phosphate. In the cytosol they feed sucrose synthesis.
- **Transitory starch** is synthesized in the stroma by ADP-glucose pyrophosphorylase (AGPase), starch synthases, and branching enzymes.
- At night, starch is degraded by glucan-water dikinase (GWD), phosphoglucan-water dikinase (PWD), β-amylases (such as BAM3), and debranching enzymes (such as ISA3). Maltose is exported through MEX1, and glucose through the plastidic glucose transporter.
- In many conditions Arabidopsis adjusts the rate of starch degradation so that reserves are nearly exhausted by dawn, a regulation tied to the circadian clock.

---

### Other Biosynthetic Roles

| Pathway | Key plastid features |
| --- | --- |
| **Fatty acid synthesis** | De novo synthesis occurs entirely in plastids. A heteromeric acetyl-CoA carboxylase (ACCase, with the plastid-encoded *accD* subunit in most dicots) and a type II fatty acid synthase (FAS II) act on acyl carrier protein (ACP)-bound intermediates. Products (mainly 16:0 and 18:1) are exported or used for plastid lipid synthesis. |
| **Glycerolipid synthesis** | A "prokaryotic" pathway inside the plastid and an "eukaryotic" pathway involving ER-derived lipid transfer both contribute to galactolipid pools. Plants differ in how much each pathway contributes (so-called 16:3 versus 18:3 plants). |
| **Isoprenoids (MEP pathway)** | The methylerythritol 4-phosphate (MEP) pathway makes isopentenyl and dimethylallyl diphosphate for carotenoids, chlorophyll phytyl tails, plastoquinone, tocopherols, gibberellin and cytokinin side-chain precursors, and abscisic acid precursors. |
| **Carotenoids** | Phytoene synthase (PSY) is a key regulatory step. Desaturation and isomerization steps lead to lycopene, then cyclization to α- and β-carotene, and hydroxylation/epoxidation to xanthophylls. |
| **Tetrapyrroles** | Glutamate → 5-aminolevulinic acid → protoporphyrin IX. Mg-chelatase directs the chlorophyll branch and ferrochelatase the heme branch. In angiosperms the final reduction of protochlorophyllide to chlorophyllide is light-dependent (POR). Gymnosperms, algae, and cyanobacteria also have a light-independent version (DPOR). |
| **Amino acids** | Ferredoxin-dependent nitrite reductase, glutamine synthetase (GS2), and Fd-GOGAT assimilate nitrogen. Aromatic amino acids are made by the shikimate pathway (EPSPS is a herbicide target). Branched-chain and several other amino acid pathways are also plastidial. |
| **Sulfur assimilation** | Sulfate is activated and reduced to sulfite and sulfide in the plastid, then incorporated into cysteine. |
| **Nucleotides and cofactors** | Purine, pyrimidine, and several vitamin and cofactor pathways are at least partly plastidial. |
| **Hormone and signaling precursors** | Early steps of jasmonate synthesis occur in plastids, as does synthesis of precursors for strigolactone, ABA, and others. |

The inner envelope houses transporters that connect plastid and cytosolic metabolism, including TPT, glucose-6-phosphate/phosphate translocator (GPT), phosphoenolpyruvate/phosphate translocator (PPT), xylulose-5-phosphate translocator (XPT), nucleotide transporters (NTT), and ion transporters such as KEA3 (a K⁺/H⁺ antiporter that helps tune ΔpH).

---

### Plastid Genome and Gene Expression

#### Genome Architecture

- In most land plants the plastome is a circular-mapping molecule (in vivo forms include linear and branched molecules) of about 120–160 kb. Examples include *Marchantia polymorpha* at about 121 kb, *Arabidopsis thaliana* at about 154 kb, and *Nicotiana tabacum* at about 156 kb.
- A typical plastome has a **large single-copy (LSC)** region and a **small single-copy (SSC)** region separated by two **inverted repeats (IRA and IRB)**, each typically 20–28 kb. Repeat copies tend to stay identical through copy correction.
- Tobacco-like plastomes encode roughly 110–120 unique genes: about 80 proteins, about 30 tRNAs, and 4 rRNAs.
- Plastomes are polyploid. Copy number per cell typically ranges from hundreds to several thousand and often declines with leaf age. Estimates vary with the method used.

**Gene content by functional class (land plants, approximate)**

| Class | Examples |
| --- | --- |
| Photosynthesis | *psaA*, *psaB*, *psbA* (D1), *psbD*, *petB*, *petD*, *atpA*, *atpB*, *rbcL*, *ndh* genes |
| Transcription | *rpoA*, *rpoB*, *rpoC1*, *rpoC2* (core of the plastid-encoded RNA polymerase) |
| Translation | Ribosomal protein genes (*rps*, *rpl*), rRNAs, tRNAs, *infA* in some species |
| Other | *clpP* (protease), *accD*, *matK* (intron maturase), *ycf1* (also called *Tic214*), *ycf2* |

Gene loss is common in particular lineages. Parasitic plants show drastic reduction (for example, *Epifagus virginiana* has a plastome of about 70 kb), and non-photosynthetic plastids such as the apicoplast (about 35 kb) retain genes mainly for housekeeping and a few metabolic functions.

#### Inheritance

Most angiosperms show **uniparental maternal inheritance** of plastids. Paternal inheritance is typical in many conifers, and biparental transmission occurs in some species. Mixed plastid populations (**heteroplasmy**) can sort out into homoplasmic lineages during cell divisions.

#### Transcription

Two classes of RNA polymerase transcribe plastid genes:

- **PEP (plastid-encoded RNA polymerase)**: a bacterial-type multisubunit enzyme (RpoA, RpoB, RpoC1, RpoC2) that uses nuclear-encoded sigma factors (SIG1–SIG6 in Arabidopsis) and associates with PEP-associated proteins (PAPs). It transcribes most photosynthesis genes.
- **NEP (nuclear-encoded polymerase)**: a single-subunit, phage T3/T7-like polymerase. It transcribes many housekeeping genes and is important during early plastid development.

Genes are grouped in operon-like units, and many are transcribed as polycistronic messages that are processed.

#### RNA Processing

- **Splicing** of group II introns (several require nuclear-encoded splicing factors), including *trans*-splicing of *rps12*.
- **RNA editing**: C-to-U conversion at specific sites (about 30–40 in typical angiosperms) directed by pentatricopeptide repeat (PPR) proteins with E/DYW domains. Editing frequency varies greatly across lineages.
- **Processing and stabilization** of transcript ends by PPR and other RNA-binding proteins.

#### Translation

Plastid translation uses 70S ribosomes, Shine–Dalgarno-like motifs, and bacterial-type initiation factors. Synthesis of key proteins is co-regulated with assembly (for example, "control by epistasy of synthesis" for some photosynthetic subunits) and with light (for example, *psbA* translation for D1 repair).

#### Plastid Transformation and Engineering

Plastid transformation is usually done by biolistic delivery and **homologous recombination** into a defined insertion site, with a selectable marker such as *aadA* (spectinomycin/streptomycin resistance). Selection is repeated until **homoplasmy** is reached. Reported advantages include high transgene expression, absence of position effects, and, in species with maternal plastid inheritance, reduced pollen-mediated transgene spread. Limitations include species-dependence and the lack of eukaryotic post-translational modification systems such as glycosylation.

---

### Protein Import and Targeting

About 95% or more of plastid proteins are encoded in the nucleus and synthesized in the cytosol as **preproteins** with an N-terminal **transit peptide**. Transit peptides are typically 40–100 amino acids, rich in hydroxylated residues (Ser, Thr) and poor in acidic residues, and are cleaved after import by the **stromal processing peptidase (SPP)**.

```mermaid
flowchart TD
    A["Nuclear gene"] --> B["Cytosolic preprotein with N-terminal transit peptide"]
    B --> C["Cytosolic chaperones: Hsp70, 14-3-3"]
    C --> D["TOC complex in outer membrane: Toc159, Toc34, Toc75"]
    D --> E["TIC complex in inner membrane: Tic20, Tic110, Tic214 and others"]
    E --> F["Stroma: Hsp93 and Hsp70 motors, SPP removes transit peptide"]
    F --> G["Mature stromal protein"]
    F --> H["Thylakoid targeting signal exposed"]
    H --> I["Sec pathway: unfolded proteins"]
    H --> J["TAT pathway: folded proteins, uses delta pH"]
    H --> K["cpSRP pathway: LHCP membrane proteins"]
```

| Component | Role |
| --- | --- |
| Toc159 and Toc34 | GTP-dependent receptors at the outer membrane that recognize transit peptides. |
| Toc75 | β-barrel channel of the Omp85 family. It forms the translocation pore in the outer membrane. |
| Tic20 and related proteins | Proposed inner-membrane channel components. A large "1 MDa" complex including Tic20, Tic56, Tic100, and Tic214 has been described. |
| Tic110 | Inner membrane scaffold that binds incoming preproteins and recruits chaperones. |
| Hsp93 (ClpC) and stromal Hsp70 | ATP-driven motors that pull preproteins into the stroma. A Ycf2–FtsHi motor complex has also been proposed. The relative contributions of these systems are debated. |
| SPP | Cleaves the transit peptide. |

**Thylakoid targeting pathways**

- **Sec pathway**: translocates unfolded proteins (for example, plastocyanin and cytochrome f) across the thylakoid membrane using a bacterial-type SecA/SecY system.
- **TAT (twin-arginine translocation)**: moves fully folded proteins using the ΔpH. Components include cpTatC, Hcf106, and Tha4. Substrates carry a twin-arginine motif.
- **cpSRP pathway**: the chloroplast signal recognition particle (cpSRP43 and cpSRP54) targets light-harvesting chlorophyll-binding proteins (LHCPs) to the membrane integrase Alb3.
- **Spontaneous insertion**: some small hydrophobic proteins insert without dedicated machinery.

**Additional pathways and quality control**

- Some proteins reach plastids through the **endomembrane system** (for example, certain glycosylated proteins such as an α-type carbonic anhydrase), bypassing the standard TOC/TIC route.
- **CHLORAD (chloroplast-associated protein degradation)** uses an outer-membrane E3 ubiquitin ligase (SP1) to ubiquitinate TOC components for removal, which is thought to help reprogram the import machinery during development and stress.
- **Plastid proteases** (Clp, FtsH, Deg, Lon-type) maintain proteostasis within the organelle.

---

### Biogenesis, Division, Movement, and Signaling

#### Development and Greening

When a dark-grown seedling is illuminated, etioplasts convert to chloroplasts. The prolamellar body disperses as protochlorophyllide is photoreduced by POR, and thylakoids form. Light signaling through phytochromes and cryptochromes inactivates the COP1/DET1 repressor system and stabilizes transcription factors such as HY5, while PIF transcription factors that promote skotomorphogenesis are degraded. Transcription factors including **GLK1/GLK2 (GOLDEN2-LIKE)** and **GNC/CGA1** promote chloroplast development, while cytokinin signaling promotes greening and chloroplast number.

Thylakoid biogenesis involves lipid delivery from the envelope, vesicle-like transport proteins, and the ESCRT-III-related protein **VIPP1 (vesicle-inducing protein in plastids 1)**.

#### Plastid Division

Plastids multiply by **binary fission**. The key machinery includes:

- **Stromal FtsZ ring** (FtsZ1 and FtsZ2, descended from the bacterial division protein FtsZ), positioned by the **Min system** (MinD, MinE, and ARC3) and tethered by ARC6.
- **PDV1 and PDV2** in the outer envelope, which recruit the dynamin-related GTPase **ARC5 (DRP5B)**.
- **Plastid-dividing (PD) rings** on the stromal and cytosolic faces that contract during constriction.

Chloroplast number per cell is controlled during leaf development and varies with cell size, genotype, and environment.

#### Chloroplast Movement

In low light, chloroplasts accumulate along cell surfaces perpendicular to the light to maximize capture. In high light they move to the side walls (avoidance) to reduce photodamage. The responses are mediated by the **phototropins** (phot1 and phot2) and require actin-based machinery, including CHUP1 and short chloroplast-actin (cp-actin) filaments.

#### Retrograde and Anterograde Signaling

- **Anterograde signaling** is nucleus-to-plastid control, for example, nuclear regulation of plastid gene expression and import components.
- **Retrograde signaling** informs the nucleus of plastid status. Candidate signals include ROS (singlet oxygen signaling involving EXECUTER proteins), the isoprenoid intermediate MEcPP, the nucleotide PAP (3′-phosphoadenosine 5′-phosphate), β-cyclocitral, and tetrapyrrole intermediates. The *gun* (genomes uncoupled) mutants, including *gun1*, defined key components. The precise role of Mg-protoporphyrin IX as a signal has been contested, so interpretations vary.

#### Senescence

During leaf senescence, chloroplasts convert to **gerontoplasts**. Chlorophyll is degraded through the pheophorbide a oxygenase (PAO) pathway, with STAY-GREEN (SGR) proteins initiating chlorophyll a dismantling. Proteins (including Rubisco) are degraded within plastids and by autophagy-related routes (for example, Rubisco-containing bodies and chlorophagy), and nitrogen is remobilized to other tissues.

---

### Non-Photosynthetic Plastids

**Chromoplasts** accumulate carotenoids in specialized sub-structures, which gives color to ripe tomato (lycopene crystals), pepper, carrot root, and many petals. Carotenoid sequestration involves plastoglobuli and fibrillin proteins, and regulators such as the **Orange (OR)** protein influence chromoplast biogenesis. Phytoene synthase is a major control point for flux.

**Amyloplasts** accumulate starch in storage organs such as potato tubers and cereal endosperm. In root-cap columella cells, dense sedimenting amyloplasts (statoliths) help plants sense gravity.

**Elaioplasts** store lipids and are prominent in the tapetum of anthers, where they contribute pollen coat components.

**Etioplasts** are discussed above in the context of greening.

**Proteinoplasts** store protein inclusions in specific tissues.

Even non-green plastids retain most metabolic roles of the family, including amino acid, fatty acid, and isoprenoid synthesis. Their supply of energy and reducing power comes from imported sugars via the oxidative pentose phosphate pathway rather than from light.

---

### Plastids Across Eukaryotes

#### Algal Features

- **Pyrenoids** (Rubisco-rich bodies) are common in green algae and hornworts and are linked to carbon-concentrating mechanisms. *Chlamydomonas reinhardtii* has a single cup-shaped chloroplast, a pyrenoid, and an eyespot (a light-sensing structure of pigment granules).
- **Red algal** and **cryptophyte** plastids carry phycobilisomes or phycobiliproteins.
- **Diatom** plastids have four membranes, with the outermost continuous with the host endoplasmic reticulum.

#### Apicoplast

The **apicoplast** of *Plasmodium* and *Toxoplasma* is a four-membrane, non-photosynthetic plastid with a ~35 kb genome. It is essential for parasite survival and hosts fatty acid synthesis (FAS II), the MEP pathway, parts of heme synthesis, and Fe–S cluster assembly. Its bacterial-like processes make it a drug target. Antibiotics such as doxycycline and clindamycin (which inhibit translation) and fosmidomycin (which inhibits the MEP pathway enzyme DXR) act on apicoplast functions, though their efficacy as antimalarials varies with the agent and stage.

#### Kleptoplasty

Some organisms retain plastids from ingested algae. Examples include sacoglossan sea slugs (such as *Elysia chlorotica*) and certain dinoflagellates (such as *Dinophysis*). The extent to which stolen plastids remain functional depends on the species and is an active topic of research.

#### Independent Primary Endosymbiosis

The amoeba *Paulinella chromatophora* acquired a photosynthetic organelle, the **chromatophore**, from an α-cyanobacterium (*Synechococcus*/*Prochlorococcus* lineage), in an event independent of the one that produced Archaeplastida and estimated to be much more recent (on the order of 100 million years or less). The chromatophore genome is about 1 Mb, much larger than a typical plastome, which makes it a model for early stages of organellogenesis.

#### Loss of Photosynthesis

Plastids persist even after photosynthesis is lost, because they remain essential for other metabolism. Examples include *Euglena longa* (a colorless euglenid), the green alga *Polytomella*, and many parasitic plants and algae.

---

### Experimental Methods

#### Isolation and Characterization

| Method | Purpose and notes |
| --- | --- |
| Differential centrifugation and Percoll gradients | Isolate intact chloroplasts from leaf homogenates. Intactness is assessed by ferricyanide-dependent O₂ evolution before and after osmotic rupture. |
| Hill reaction (for example, DCPIP reduction at 600 nm) | Measures light-driven electron transport using an artificial acceptor. |
| Oxygen electrode | Measures O₂ evolution or consumption. |
| Gas exchange (infrared gas analyzer) | Measures net CO₂ assimilation and stomatal conductance. A/Cᵢ curves are fit with the Farquhar–von Caemmerer–Berry model to estimate Rubisco and electron-transport-limited rates. |
| Chlorophyll fluorescence (PAM) | Non-invasive probe of PSII efficiency and photoprotection. |
| Blue-native PAGE | Resolves intact thylakoid protein complexes. |
| Microscopy | Chlorophyll autofluorescence (roughly 650–720 nm emission), stroma-targeted fluorescent proteins for stromules, transmission electron microscopy for ultrastructure, and cryo-electron tomography for native membrane architecture. |
| In vitro import assays | Radiolabeled or tagged precursors are incubated with isolated chloroplasts to follow import and processing. |
| Genome methods | Plastome assembly from short- and long-read data, with tools such as GetOrganelle and NOVOPlasty. Plastid transformation for reverse genetics. |
| Mutant analysis | Albino and pale-green mutants, variegation mutants (for example, *var2*/FtsH2 and *immutans*), chlorophyll-biosynthesis and import mutants. |

**Example: Pigment concentration and PAM fluorescence**

The equations below are for chlorophyll in 80% acetone (Porra et al. coefficients), with absorbances at 663.6 nm and 646.6 nm corrected against a blank and a baseline. Coefficients are solvent- and instrument-specific, so confirm them for your conditions.

```python
def porra_80_acetone(a_663_6: float, a_646_6: float) -> dict:
    """Chlorophyll concentrations (ug/mL) in 80% acetone."""
    chl_a = 12.25 * a_663_6 - 2.55 * a_646_6
    chl_b = 20.31 * a_646_6 - 4.91 * a_663_6
    return {
        "chl_a": chl_a,
        "chl_b": chl_b,
        "total": chl_a + chl_b,
        "a_over_b": chl_a / chl_b,
    }


def pam_parameters(f0, fm, fs, fm_prime, par,
                   absorptance=0.84, partition_psii=0.5):
    """Basic PAM fluorescence parameters."""
    fv_fm = (fm - f0) / fm                  # maximum PSII efficiency (dark-adapted)
    phi_psii = (fm_prime - fs) / fm_prime   # effective PSII quantum yield (light)
    npq = (fm - fm_prime) / fm_prime        # non-photochemical quenching
    etr = phi_psii * par * absorptance * partition_psii
    return fv_fm, phi_psii, npq, etr


# Pigment assay
res = porra_80_acetone(0.52, 0.25)
extract_ml, fresh_mass_g = 10.0, 0.100
chl_per_g = res["total"] * extract_ml / fresh_mass_g

print(f"Chl a: {res['chl_a']:.2f} ug/mL")
print(f"Chl b: {res['chl_b']:.2f} ug/mL")
print(f"Total Chl: {res['total']:.2f} ug/mL")
print(f"Chl a/b: {res['a_over_b']:.2f}")
print(f"Total Chl per g FW: {chl_per_g:.1f} ug/g")

# PAM measurement
fv_fm, phi, npq, etr = pam_parameters(
    f0=300, fm=1750, fs=800, fm_prime=1100, par=500
)
print(f"Fv/Fm: {fv_fm:.3f}")
print(f"PhiPSII: {phi:.3f}")
print(f"NPQ: {npq:.3f}")
print(f"ETR: {etr:.1f} umol electrons m-2 s-1")
```

**Output**

```text
Chl a: 5.73 ug/mL
Chl b: 2.52 ug/mL
Total Chl: 8.26 ug/mL
Chl a/b: 2.27
Total Chl per g FW: 825.7 ug/g
Fv/Fm: 0.829
PhiPSII: 0.273
NPQ: 0.591
ETR: 57.3 umol electrons m-2 s-1
```

Interpretation: A dark-adapted $F_v/F_m$ of about 0.83 is typical of healthy, unstressed leaves of many C₃ species, and lower values suggest photoinhibition or other stress. The ETR calculation assumes 84% light absorptance and equal excitation partitioning between photosystems, which is an approximation. Numerical output may differ slightly across Python versions and floating-point settings.

#### Chemical Probes and Herbicides

| Compound | Target and effect |
| --- | --- |
| DCMU (diuron) | Binds the Q_B site of PSII and blocks electron flow from Q_A. |
| Paraquat | Accepts electrons from PSI and generates superoxide. |
| Atrazine | PSII inhibitor binding at the Q_B site. |
| Glyphosate | Inhibits EPSPS in the shikimate pathway (plastid-localized). |
| Norflurazon | Inhibits phytoene desaturase, causing bleaching through carotenoid loss. |
| Fosmidomycin | Inhibits DXR in the MEP pathway. |
| Glufosinate | Inhibits glutamine synthetase. |
| Spectinomycin, streptomycin, chloramphenicol, lincomycin | Inhibit 70S plastid translation (bacterial-type sensitivity). |

---

### Applications and Biotechnology

- **Photosynthetic efficiency engineering**: faster NPQ relaxation, photorespiratory bypasses, improved Rubisco and Rubisco activase, introduction of CCMs (C₄ pathway engineering, pyrenoid-type components) into C₃ crops. Reported gains vary by species and environment, and field outcomes can differ from controlled-environment results.
- **Plastid transformation**: production of recombinant proteins (including vaccine antigens and enzymes), metabolic engineering, and experiments in plastid gene regulation.
- **Algal biotechnology**: production of lipids, pigments (carotenoids such as astaxanthin), and biofuel precursors.
- **Antiparasitic drug development**: apicoplast-targeted compounds for malaria and toxoplasmosis.
- **Synthetic biology**: reconstitution of thylakoid-driven reactions in vitro or in droplet-based systems to power synthetic carbon-fixation cycles.
- **Plant breeding**: chlorophyll content, stay-green traits, and carotenoid content are targets for crop improvement (for example, increasing provitamin A in staple crops).

---

### Conclusion

Chloroplasts and plastids are the product of an ancient endosymbiosis that was progressively integrated into the host cell through gene transfer, protein import, coordinated division, and signaling. Chloroplasts combine light capture, electron transport, and carbon fixation with extensive metabolism, while other plastid types specialize for storage, pigmentation, and sensing. Their semi-autonomous genetic system and multi-pathway import and signaling networks make them central both to plant physiology and to applied efforts in crop improvement, synthetic biology, and drug discovery.

---

**Related Topics**

- Endosymbiotic theory and organelle genome evolution
- Mitochondria and plastid–mitochondrial metabolic cooperation
- Photosystem structure and the Z-scheme
- Calvin–Benson–Bassham cycle and Rubisco enzymology
- C₄ and CAM photosynthesis
- Photorespiration and engineering of carbon-fixation pathways
- Chlorophyll and carotenoid biosynthesis
- Plastid gene expression, RNA editing, and PPR proteins
- Protein targeting and the TOC/TIC translocons
- Retrograde signaling and nuclear–organellar communication
- Chloroplast division and organelle inheritance
- Algal secondary endosymbiosis and the apicoplast
- Chloroplast transformation and synthetic biology of photosynthesis