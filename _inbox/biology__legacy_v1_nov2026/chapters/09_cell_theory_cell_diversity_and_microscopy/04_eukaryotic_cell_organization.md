## Eukaryotic Cell Organization


### Overview

**Eukaryotic cells** (Greek *eu*, true; *karyon*, kernel) are cells whose genetic material is enclosed in a membrane-bound **nucleus** and whose cytoplasm is divided into specialized membrane-bound compartments called **organelles**. Eukaryotes include animals, plants, fungi and a large, diverse group of mostly unicellular organisms called protists. They form the domain **Eukarya**. Eukaryotic cells are typically about 10–100 µm across, with a total volume often 1,000 to 10,000 times that of a bacterium. Compartmentalization is what makes this size workable, because it separates incompatible reactions, concentrates enzymes and multiplies the membrane area available for chemistry.

**Key Points**

- The defining features are a **nucleus** with a double-membrane envelope, an **endomembrane system**, **mitochondria** and a dynamic **cytoskeleton**.
- Cytosolic ribosomes are 80S, whereas mitochondrial and plastid ribosomes are bacteria-like and differ from them.
- Mitochondria and plastids descend from bacteria through **endosymbiosis** and retain a small genome of their own.
- Proteins reach the correct compartment through **sorting signals** and vesicular or channel-mediated transport.
- Organization is not only membranous. **Membraneless condensates** (for example the nucleolus) also concentrate molecules, though the physical mechanisms are still being studied.
- Cell types differ: animal, plant, fungal and protist cells share a core plan but vary in walls, vacuoles, plastids and extracellular structures.

### Overall Architecture

```mermaid
flowchart TD
    A["Eukaryotic cell"] --> B["Plasma membrane and surface"]
    A --> C["Nucleus"]
    A --> D["Cytoplasm"]
    A --> E["Cytoskeleton"]
    B --> B1["Cell wall in plants, fungi, many protists"]
    B --> B2["Extracellular matrix and junctions in animals"]
    C --> C1["Nuclear envelope and pores"]
    C --> C2["Chromatin and nucleolus"]
    D --> D1["Cytosol and 80S ribosomes"]
    D --> D2["Endomembrane system: ER, Golgi, lysosomes, vesicles, vacuoles"]
    D --> D3["Energy organelles: mitochondria, chloroplasts"]
    D --> D4["Peroxisomes and other compartments"]
    E --> E1["Microfilaments"]
    E --> E2["Intermediate filaments"]
    E --> E3["Microtubules, centrosome, cilia and flagella"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 490" width="820" height="490" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="820" height="490" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1f2937">Generalized Animal Cell (svg_diagram)</text>
<ellipse cx="410" cy="250" rx="290" ry="190" fill="#f0fdfa" stroke="#0e7490" stroke-width="4" />
<circle cx="400" cy="240" r="85" fill="#dbeafe" stroke="#1d4ed8" stroke-width="3" />
<circle cx="395" cy="236" r="22" fill="#93c5fd" stroke="#1d4ed8" stroke-width="1" />
<text x="395" y="239" text-anchor="middle" font-size="9" fill="#1e3a8a">Nucleolus</text>
<path d="M350 285 C370 265 380 305 400 285 C420 265 430 305 450 280" fill="none" stroke="#1e3a8a" stroke-width="2" />
<path d="M475 215 C520 205 540 235 500 250 C540 262 545 295 495 305 C520 318 510 330 470 328" fill="none" stroke="#7c3aed" stroke-width="3" />
<circle cx="512" cy="212" r="2.5" fill="#dc2626" /><circle cx="530" cy="225" r="2.5" fill="#dc2626" />
<circle cx="528" cy="268" r="2.5" fill="#dc2626" /><circle cx="530" cy="290" r="2.5" fill="#dc2626" />
<circle cx="512" cy="318" r="2.5" fill="#dc2626" />
<path d="M565 185 Q600 195 635 185" fill="none" stroke="#b45309" stroke-width="5" />
<path d="M565 198 Q600 208 635 198" fill="none" stroke="#b45309" stroke-width="5" />
<path d="M565 211 Q600 221 635 211" fill="none" stroke="#b45309" stroke-width="5" />
<path d="M565 224 Q600 234 635 224" fill="none" stroke="#b45309" stroke-width="5" />
<circle cx="555" cy="245" r="5" fill="#fde68a" stroke="#b45309" />
<circle cx="650" cy="238" r="5" fill="#fde68a" stroke="#b45309" />
<ellipse cx="210" cy="340" rx="38" ry="18" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<path d="M185 340 q5 -10 10 0 t10 0 t10 0 t10 0 t10 0" fill="none" stroke="#c2410c" stroke-width="1.5" />
<ellipse cx="560" cy="345" rx="38" ry="18" fill="#fed7aa" stroke="#c2410c" stroke-width="2" />
<path d="M535 345 q5 -10 10 0 t10 0 t10 0 t10 0 t10 0" fill="none" stroke="#c2410c" stroke-width="1.5" />
<circle cx="300" cy="160" r="14" fill="#fecaca" stroke="#b91c1c" stroke-width="2" />
<circle cx="540" cy="158" r="10" fill="#fde68a" stroke="#a16207" stroke-width="2" />
<rect x="280" y="224" width="22" height="8" fill="#6b7280" />
<rect x="287" y="236" width="8" height="22" fill="#6b7280" />
<line x1="292" y1="232" x2="175" y2="180" stroke="#16a34a" stroke-width="1.5" />
<line x1="292" y1="232" x2="170" y2="290" stroke="#16a34a" stroke-width="1.5" />
<line x1="292" y1="232" x2="250" y2="385" stroke="#16a34a" stroke-width="1.5" />
<circle cx="360" cy="348" r="2.5" fill="#dc2626" /><circle cx="380" cy="358" r="2.5" fill="#dc2626" />
<circle cx="345" cy="362" r="2.5" fill="#dc2626" /><circle cx="430" cy="362" r="2.5" fill="#dc2626" />
<circle cx="450" cy="348" r="2.5" fill="#dc2626" />
<g stroke="#6b7280" stroke-width="1">
<line x1="80" y1="64" x2="335" y2="205" />
<line x1="95" y1="114" x2="288" y2="155" />
<line x1="100" y1="232" x2="278" y2="232" />
<line x1="110" y1="390" x2="195" y2="350" />
<line x1="100" y1="170" x2="172" y2="180" />
<line x1="716" y1="114" x2="550" y2="156" />
<line x1="716" y1="204" x2="637" y2="210" />
<line x1="716" y1="290" x2="535" y2="272" />
<line x1="716" y1="380" x2="656" y2="350" />
<line x1="716" y1="440" x2="600" y2="352" />
<line x1="110" y1="440" x2="350" y2="352" />
</g>
<g font-size="12" fill="#111827">
<text x="20" y="62">Nucleus</text>
<text x="20" y="112">Lysosome</text>
<text x="20" y="168">Microtubules</text>
<text x="20" y="236">Centrosome</text>
<text x="20" y="394">Mitochondrion</text>
<text x="20" y="444">Free ribosomes</text>
<text x="722" y="112">Peroxisome</text>
<text x="722" y="208">Golgi apparatus</text>
<text x="722" y="294">Rough ER</text>
<text x="722" y="384">Plasma membrane</text>
<text x="722" y="444">Mitochondrion</text>
</g>
<text x="410" y="480" text-anchor="middle" font-size="11" fill="#6b7280">Schematic, not to scale. Smooth ER, endosomes and many other structures are omitted.</text>
</svg>

### Compartmentalization and Its Rationale

| Benefit | Explanation | Example |
| --- | --- | --- |
| **Separation of incompatible reactions** | Opposing or hazardous reactions occur in different places | Peroxisomal oxidases generate H₂O₂ inside a compartment that holds catalase |
| **Concentration of reactants** | Enzymes and substrates are held at high local concentration | Matrix enzymes of the citric acid cycle |
| **Distinct chemical environments** | Each compartment keeps its own pH, ion and redox conditions | Lysosomal lumen pH about 4.5–5 versus cytosol about 7.2 |
| **Gradient formation** | Membranes allow energy-storing ion gradients | Proton gradient across the inner mitochondrial membrane |
| **Protection of the genome** | The nuclear envelope separates DNA from cytoplasmic processes | Transcription in the nucleus, translation in the cytoplasm |
| **Regulation by trafficking** | Movement between compartments controls activity | Transcription factors imported into the nucleus on signaling |
| **Large membrane area** | Internal membranes provide surface for synthesis and transport | Extensive ER and cristae |

#### Relative Volumes of Compartments

In a typical mammalian liver cell (hepatocyte), approximate fractions of cell volume are as follows. Values vary with cell type, method and physiological state.

| Compartment | Approximate share of cell volume |
| --- | --- |
| Cytosol | about 54% |
| Mitochondria | about 22% |
| Rough ER | about 9% |
| Smooth ER and Golgi | about 6% |
| Nucleus | about 6% |
| Peroxisomes, lysosomes, endosomes | about 1% each |

**Example (membrane area from mitochondria, simplified model):** Take a spherical cell of radius 10 µm and 1,000 mitochondria, each modeled as a cylinder of length 2 µm and radius 0.25 µm.

$$SA_{\text{cell}}=4\pi(10)^2\approx 1257\ \mu\text{m}^2$$



$$SA_{\text{mito}}=2\pi r L+2\pi r^2=2\pi(0.25)(2)+2\pi(0.25)^2\approx 3.53\ \mu\text{m}^2$$



$$1000\times 3.53\approx 3530\ \mu\text{m}^2\ \text{(outer membranes only)}$$



$$V_{\text{mito, total}}\approx 1000\times\pi(0.25)^2(2)\approx 393\ \mu\text{m}^3\quad\text{versus}\quad V_{\text{cell}}\approx 4189\ \mu\text{m}^3$$

**Output:** The outer mitochondrial membranes alone have about 2.8 times the area of the plasma membrane while occupying only about 9% of the cell volume. The inner membrane, folded into cristae, adds substantially more area. Compartmentalization therefore raises the total membrane area far above that of the cell surface.

### Plasma Membrane

The **plasma membrane** is a phospholipid bilayer, about 5–10 nm thick, with embedded and peripheral proteins. It is described by the **fluid mosaic model**.

- **Lipids:** phospholipids, glycolipids and, in animal cells, **cholesterol**, which modulates fluidity. Plants contain phytosterols, and fungi contain ergosterol.
- **Proteins:** channels, carriers, pumps, receptors, enzymes and anchoring proteins.
- **Carbohydrates:** glycoproteins and glycolipids form the glycocalyx on the outer face, which functions in recognition and protection.
- **Domains:** lipid and protein composition varies across the membrane. Whether "lipid rafts" exist as stable structures in living cells remains debated [Unverified in its strongest forms].
- **Functions:** selective permeability, transport (including active transport by pumps such as the Na⁺/K⁺-ATPase), signal reception, cell-cell recognition, adhesion, and endocytosis and exocytosis.

### The Nucleus

#### Structure

| Component | Description | Function |
| --- | --- | --- |
| **Nuclear envelope** | Two lipid bilayers (inner and outer membranes) separated by the perinuclear space. The outer membrane is continuous with the ER. | Separates genome from cytoplasm |
| **Nuclear pore complexes (NPCs)** | Large protein assemblies (many copies of about 30 different nucleoporins) spanning both membranes | Regulated nucleocytoplasmic transport |
| **Nuclear lamina** | Meshwork of lamins (intermediate filament proteins) on the inner face | Mechanical support, chromatin organization |
| **Chromatin** | DNA complexed with histones and other proteins | Genome packaging and gene regulation |
| **Nucleolus** | Non-membrane-bound region where rRNA genes are transcribed and ribosomal subunits begin assembly | Ribosome biogenesis |
| **Nucleoplasm** | Fluid matrix including nuclear bodies and speckles | Houses transcription and RNA processing machinery |

#### Chromatin Organization

- **Nucleosome:** about 147 base pairs of DNA wrapped around a **histone octamer** (two copies each of H2A, H2B, H3 and H4). Histone H1 binds the linker DNA.
- **Euchromatin** is less condensed and generally more transcriptionally active, whereas **heterochromatin** is more condensed and generally transcriptionally silent.
- Chromatin is organized hierarchically into loops, domains and chromosome territories, and is highly condensed into visible **chromosomes** during mitosis.
- Eukaryotic chromosomes are **linear** and have **telomeres** (end protection and replication) and a **centromere** (spindle attachment).

**Example (packing problem):** The human haploid genome has about $3.1\times10^{9}$ base pairs. At 0.34 nm per base pair, one copy of the genome would be about $1.05$ m long, and a diploid nucleus holds about 2 m of DNA in a nucleus only about 6–10 µm in diameter.

$$L=3.1\times10^{9}\ \text{bp}\times0.34\ \text{nm/bp}\approx1.05\times10^{9}\ \text{nm}\approx1.05\ \text{m}$$

**Output:** A packing ratio on the order of $10^{5}$ (length of DNA to length of the nucleus) is achieved by hierarchical chromatin compaction.

#### Nucleocytoplasmic Transport

- Small molecules and proteins below roughly 40 kDa (approximate) can diffuse through NPCs. Larger cargo requires **transport receptors**.
- Import cargo carries a **nuclear localization signal (NLS)** recognized by **importins**. Export cargo carries a **nuclear export signal (NES)** recognized by **exportins**.
- Directionality is set by the small GTPase **Ran**: Ran-GTP is high in the nucleus and Ran-GDP is high in the cytoplasm, so importins release cargo in the nucleus and exportins load cargo there.
- mRNA is processed (5′ capping, splicing, 3′ polyadenylation) in the nucleus before export. Eukaryotic genes commonly contain **introns**.

**Key Points**

- Transcription (nucleus) and translation (cytoplasm) are physically separated in eukaryotes, allowing extra regulation such as splicing, mRNA quality control and nuclear retention.
- Nuclear envelope breakdown at mitosis in many eukaryotes (open mitosis) lets spindle microtubules reach chromosomes. Some fungi and protists undergo closed mitosis.

### Ribosomes

| Feature | Eukaryotic cytosolic ribosome |
| --- | --- |
| Sedimentation coefficient | 80S |
| Small subunit | 40S (18S rRNA plus about 33 proteins) |
| Large subunit | 60S (28S, 5.8S and 5S rRNA in mammals, plus about 46–47 proteins) |
| Location | Free in the cytosol, or bound to the rough ER and outer nuclear membrane |
| Assembly | rRNA transcribed and processed in the nucleolus, subunits exported to the cytoplasm |

Free ribosomes make cytosolic, nuclear, mitochondrial, peroxisomal and chloroplast proteins. Ribosomes become ER-bound when they synthesize proteins carrying an ER signal sequence. Svedberg units are not additive ($40\text{S}+60\text{S}\rightarrow80\text{S}$), because they depend on shape as well as mass.

### Endomembrane System

The endomembrane system is a set of related membranes exchanging material by vesicle budding and fusion, or by direct continuity. It includes the nuclear envelope, ER, Golgi, endosomes, lysosomes, secretory vesicles, vacuoles and the plasma membrane. Mitochondria, plastids and peroxisomes are not part of it, because they acquire proteins and lipids by other routes.

```mermaid
flowchart LR
    R["Ribosome on rough ER"] --> ER["ER lumen: folding and N-glycosylation"]
    ER -- "COPII vesicles" --> G1["Golgi cis"]
    G1 --> G2["Golgi medial"]
    G2 --> G3["Golgi trans and trans-Golgi network"]
    G3 -- "Secretory vesicles" --> PM["Plasma membrane: exocytosis"]
    G3 -- "Mannose-6-phosphate pathway" --> EN["Late endosome"]
    EN --> LY["Lysosome"]
    PM -- "Endocytosis" --> EE["Early endosome"]
    EE --> EN
    G1 -. "COPI retrograde vesicles" .-> ER
```

#### Endoplasmic Reticulum (ER)

The ER is a continuous network of membrane-enclosed tubules and flattened sacs (cisternae) whose lumen is continuous with the perinuclear space. In many animal cells it is the largest membrane system.

| Feature | Rough ER | Smooth ER |
| --- | --- | --- |
| Ribosomes | Studded with ribosomes | None |
| Shape | Mainly flattened sheets | Mainly tubules |
| Main roles | Synthesis of secretory, membrane and lysosomal proteins, N-glycosylation, protein folding and quality control | Lipid and steroid synthesis, detoxification (cytochrome P450 enzymes), Ca²⁺ storage |
| Abundant in | Pancreatic acinar cells, plasma cells | Hepatocytes, steroid-producing cells, muscle (sarcoplasmic reticulum) |

**Co-translational targeting (summary):**

1. A hydrophobic **signal peptide** emerges from the ribosome.
2. The **signal recognition particle (SRP)** binds it and pauses translation.
3. SRP docks the ribosome onto the **Sec61 translocon** through the SRP receptor.
4. The polypeptide enters the ER lumen (or is inserted into the membrane) as translation resumes.
5. Signal peptidase removes the signal peptide, chaperones such as **BiP** assist folding, and a core oligosaccharide is attached to asparagine residues (N-glycosylation).
6. Misfolded proteins trigger the **unfolded protein response** and may be sent to **ER-associated degradation**.

**Output:** Proteins that fold correctly are packaged into COPII-coated vesicles and exit toward the Golgi. Proteins carrying a **KDEL** C-terminal motif are retrieved to the ER by COPI vesicles.

#### Golgi Apparatus

- A stack of flattened cisternae with distinct faces: **cis** (receiving, facing the ER), **medial**, and **trans** (shipping), followed by the **trans-Golgi network (TGN)** for sorting.
- Functions include modification of N-linked glycans, O-glycosylation, proteoglycan synthesis, sulfation, proteolytic processing and sorting.
- **Cisternal maturation** is the leading model for forward transport in many cells, in which cisternae progress from cis to trans while resident enzymes are recycled backward by COPI vesicles. Details differ among cell types and are still studied.
- Lysosomal enzymes receive a **mannose-6-phosphate** tag in the Golgi that directs them to lysosomes.
- In plants, the Golgi also synthesizes many cell wall polysaccharides.

#### Lysosomes

- Membrane-bound compartments containing about 50 or more **acid hydrolases** (proteases, lipases, nucleases, glycosidases), active at pH about 4.5–5. The low pH is maintained by a proton-pumping **V-type ATPase**.
- Functions: degradation of material from endocytosis and phagocytosis, **autophagy** (turnover of the cell's own components), and recycling of macromolecules.
- **Lysosomal storage diseases** result from deficiency of specific hydrolases (for example, Tay-Sachs disease from hexosaminidase A deficiency), causing accumulation of undigested substrate.
- Plant and fungal vacuoles carry out several lysosome-like functions.

#### Vacuoles and Vesicles

| Structure | Cell type | Function |
| --- | --- | --- |
| **Central vacuole** (membrane: tonoplast) | Mature plant cells, can occupy up to about 80–90% of cell volume | Turgor pressure, storage of ions, sugars, pigments and waste, degradation |
| **Fungal vacuole** | Yeast and fungi | Storage, pH and ion homeostasis, degradation |
| **Contractile vacuole** | Freshwater protists | Expels excess water |
| **Food vacuole** | Phagocytic protists and cells | Digestion of ingested particles |
| **Transport and secretory vesicles** | All eukaryotes | Carry cargo between compartments |

### Mitochondria

#### Structure

- Surrounded by two membranes: a permeable **outer membrane** (containing porins) and a selectively permeable **inner membrane** folded into **cristae**.
- The **intermembrane space** lies between the two membranes. The **matrix** is enclosed by the inner membrane.
- The inner membrane carries the electron transport chain complexes and **ATP synthase**. The matrix contains enzymes of the citric acid cycle and fatty acid β-oxidation, mitochondrial DNA (mtDNA) and mitoribosomes.

#### Functions

| Function | Location |
| --- | --- |
| Pyruvate oxidation and citric acid cycle | Matrix |
| Oxidative phosphorylation (electron transport and chemiosmosis) | Inner membrane |
| Fatty acid β-oxidation | Matrix |
| Iron-sulfur cluster and heme synthesis (parts) | Matrix and inner membrane |
| Calcium buffering, apoptosis signaling (release of cytochrome *c*) | Intermembrane space and membranes |
| Heat production in brown fat (UCP1 uncoupling) | Inner membrane |

Oxidative phosphorylation couples electron flow to proton pumping, producing a proton motive force across the inner membrane that drives ATP synthase:

$$\Delta p=\Delta\psi-\frac{2.303RT}{F}\Delta\text{pH}$$

At 25 °C, $\frac{2.303RT}{F}\approx59$ mV per pH unit. Complete oxidation of one glucose molecule yields about 30–32 ATP per glucose in current estimates (older textbooks quote 36–38).

#### Genome and Biogenesis

- Human mtDNA is a circular molecule of about 16.6 kb encoding 13 proteins (all components of respiratory complexes or ATP synthase), 22 tRNAs and 2 rRNAs.
- Most mitochondrial proteins (on the order of 1,000 or more) are encoded in the nucleus, synthesized in the cytosol and imported through TOM and TIM complexes using N-terminal **presequences** and other signals.
- Mitochondria divide by **fission**, fuse with each other, and are inherited cytoplasmically (maternal inheritance in humans). Their number per cell varies from one to thousands depending on energy demand.
- Mitochondria form dynamic networks, and contact sites with the ER mediate lipid and Ca²⁺ exchange.
- Some anaerobic eukaryotes have reduced mitochondrion-related organelles (**hydrogenosomes**, **mitosomes**). At least one eukaryote (*Monocercomonoides*) is reported to lack them entirely.

### Plastids

Plastids are organelles of plants, algae and some other eukaryotes. Their types are interconvertible in many cases.

| Plastid | Features | Function |
| --- | --- | --- |
| **Chloroplast** | Double envelope, internal **thylakoids** stacked into **grana**, fluid **stroma** | Photosynthesis |
| **Chromoplast** | Pigment-rich (carotenoids) | Color of fruits and flowers |
| **Amyloplast** | Starch granules | Starch storage, gravity sensing in roots |
| **Leucoplast** (general) | Non-pigmented | Storage, biosynthesis |
| **Etioplast** | Prolamellar body, in dark-grown seedlings | Precursor of chloroplast |

**Chloroplast details:**

- Light reactions occur in the thylakoid membrane (photosystems II and I, electron transport, ATP synthase) and the Calvin cycle occurs in the stroma.
- The chloroplast genome is circular and about 120–160 kb in most land plants (for example about 154 kb in *Arabidopsis*). Most chloroplast proteins are nucleus-encoded and imported.
- Chloroplasts divide by fission and, like mitochondria, are semi-autonomous.

### Endosymbiotic Origin of Mitochondria and Plastids

- **Mitochondria** arose from an engulfed **alphaproteobacterium**. **Primary plastids** arose from an engulfed **cyanobacterium**. **Secondary endosymbiosis** (a eukaryote engulfing a photosynthetic eukaryote) produced plastids in many algal lineages, and these often have three or four envelope membranes.
- Supporting evidence:

| Evidence | Observation |
| --- | --- |
| Double membranes | Inner membrane resembles the bacterial plasma membrane |
| Own circular DNA | Genome organized like a bacterial chromosome and reduced in size |
| Bacteria-like ribosomes and translation | Sensitive to certain bacterial translation inhibitors |
| Binary-fission-like division | Divide by fission, not de novo |
| Phylogenetic analyses | Genes group with alphaproteobacteria (mitochondria) and cyanobacteria (plastids) |
| Gene transfer | Many original bacterial genes now reside in the nucleus |

- Current evidence places the host cell within the **Archaea** (the Asgard archaea are the closest known relatives), but the exact sequence of events in eukaryogenesis is still debated.

### Peroxisomes

- Single-membrane organelles with a granular matrix, formed by growth and division of existing peroxisomes and by ER-derived vesicles.
- Enzymes: **oxidases** that generate hydrogen peroxide (H₂O₂) and **catalase** that decomposes it:

$$2\,\text{H}_2\text{O}_2\xrightarrow{\text{catalase}}2\,\text{H}_2\text{O}+\text{O}_2$$

- Functions: β-oxidation of very-long-chain fatty acids, synthesis of plasmalogens (an ether phospholipid), detoxification reactions (notably in liver and kidney), and in plants photorespiration and, in germinating seeds, **glyoxysomes** (the glyoxylate cycle).
- Proteins are imported post-translationally using peroxisomal targeting signals (**PTS1**, a C-terminal tripeptide such as SKL).
- Disorders of peroxisome biogenesis, such as Zellweger spectrum disorders, cause severe developmental and metabolic problems.

### Cytoskeleton

The cytoskeleton is a dynamic network of protein filaments that provides shape, mechanical strength, intracellular transport, motility and division.

| Feature | Microfilaments (actin) | Intermediate filaments | Microtubules |
| --- | --- | --- | --- |
| Diameter | about 7 nm | about 10 nm | about 25 nm (hollow tube) |
| Subunit | G-actin (globular) | Fibrous proteins (keratins, vimentin, lamins, neurofilaments) | α/β-tubulin heterodimer |
| Polarity | Polar (plus and minus ends) | Non-polar | Polar (plus and minus ends) |
| Energy | ATP bound to actin | No nucleotide hydrolysis in assembly | GTP bound to β-tubulin |
| Motors | Myosins | None | Kinesins (mostly toward plus end) and dyneins (toward minus end) |
| Main roles | Cell shape and cortex, cytokinesis (contractile ring), muscle contraction, amoeboid movement, microvilli | Mechanical strength, nuclear lamina, anchoring organelles | Spindle, vesicle and organelle transport, cilia and flagella, cell polarity |

**Key behaviors:**

- **Dynamic instability:** microtubules grow and shrink stochastically at the plus end, switching between growth and rapid shrinkage (catastrophe and rescue). Hydrolysis of GTP in the polymer is central to this behavior.
- **Treadmilling:** actin filaments can add subunits at the plus end while losing them at the minus end.
- **Microtubule organizing centers (MTOCs):** the **centrosome** in animal cells (containing a pair of **centrioles**, each with nine triplet microtubules, surrounded by pericentriolar material), **spindle pole bodies** in yeast, and diffuse nucleation sites in higher plants (which lack centrioles).
- **Motor transport:** kinesin-1 carries cargo toward microtubule plus ends (commonly outward in neurons to axon terminals), and cytoplasmic dynein carries cargo toward minus ends (commonly toward the cell center).

**Example (sperm and ciliated cells):** The microtubule-based **axoneme** of motile cilia and eukaryotic flagella has a **9+2 arrangement** (nine outer doublets and a central pair). Dynein arms slide the doublets, bending the structure using ATP. **Basal bodies** (nine triplets) anchor the axoneme. Primary cilia are generally non-motile (often 9+0) and act as sensory antennae. Eukaryotic flagella are structurally and mechanically unrelated to bacterial flagella.

### Cell Surface, Walls and Extracellular Matrix

| Cell type | Surface structure | Composition and role |
| --- | --- | --- |
| Plant | **Cell wall** | Primary wall: cellulose microfibrils with hemicelluloses and pectins. Secondary wall: thickened, often with lignin. Provides support and resists turgor. |
| Fungi | **Cell wall** | Chitin and glucans, gives rigidity |
| Many algae and protists | Walls or protective coverings | Cellulose, silica (diatoms), calcium carbonate, or protein pellicles, depending on group |
| Animal | **Extracellular matrix (ECM)** | Collagens, proteoglycans, fibronectin, laminin, linked to cells through **integrins** |

#### Cell Junctions and Communication

| Junction | Cell type | Function |
| --- | --- | --- |
| **Tight junctions** | Animal epithelia | Seal the space between cells, limit paracellular leakage |
| **Adherens junctions and desmosomes** | Animal | Mechanical attachment (linked to actin and intermediate filaments respectively) |
| **Hemidesmosomes** | Animal | Anchor cells to the basal lamina |
| **Gap junctions** | Animal | Channels (connexons) allowing passage of ions and small molecules (below about 1 kDa) |
| **Plasmodesmata** | Plant | Cytoplasmic channels through the wall connecting neighboring cells |

### Cytosol and Membraneless Organization

- The **cytosol** is the aqueous, protein-rich fluid of the cytoplasm outside organelles. It hosts glycolysis, many aspects of protein synthesis and signaling. It is **crowded**, with protein concentrations in the range of a few hundred mg/mL, which slows diffusion and affects reaction rates.
- Many structures lack a surrounding membrane yet are organized: the **nucleolus**, **Cajal bodies**, **P-bodies**, **stress granules** and centrosomal material. Many of these behave as **biomolecular condensates** formed by weak multivalent interactions, and in some cases by liquid-liquid phase separation. How general this mechanism is, and how condensates function in vivo, remains an active research question [Unverified as a universal principle].

### Protein Sorting

Eukaryotic proteins are made on ribosomes and directed by **sorting signals**.

```mermaid
flowchart TD
    A["Polypeptide synthesis begins on free cytosolic ribosome"] --> B{"Signal present?"}
    B -- "No signal" --> C["Stays in cytosol"]
    B -- "N-terminal ER signal peptide" --> D["Co-translational entry into ER via Sec61"]
    D --> E["Golgi, then secretion, plasma membrane, lysosome or ER retention"]
    B -- "Nuclear localization signal" --> F["Imported through nuclear pore by importins"]
    B -- "Mitochondrial presequence" --> G["Imported by TOM and TIM complexes"]
    B -- "Peroxisomal targeting signal" --> H["Imported into peroxisome after folding"]
    B -- "Chloroplast transit peptide" --> I["Imported by TOC and TIC complexes"]
```

| Destination | Typical signal or mechanism |
| --- | --- |
| ER lumen retention | KDEL (C-terminal) |
| Nucleus | NLS (basic amino acid clusters), imported via importin α/β |
| Mitochondrial matrix | N-terminal amphipathic presequence |
| Peroxisome | PTS1 (C-terminal SKL-type) or PTS2 (N-terminal) |
| Chloroplast | N-terminal transit peptide |
| Lysosome | Mannose-6-phosphate on N-glycans |
| Secretion | Default pathway from the Golgi for soluble proteins (constitutive), or regulated storage in secretory granules |

### Comparison of Eukaryotic Cell Types

| Feature | Animal | Plant | Fungal | Typical protist |
| --- | --- | --- | --- | --- |
| Nucleus | Yes | Yes | Yes | Yes (one or several) |
| Mitochondria | Yes | Yes | Yes | Most (some reduced) |
| Chloroplasts | No | Yes | No | Some (algae) |
| Cell wall | No | Cellulose | Chitin | Varies |
| Large central vacuole | No (small vacuoles) | Yes | Yes (often) | Contractile or food vacuoles in many |
| Centrioles | Yes | Absent in higher plants | Spindle pole bodies | Varies |
| Lysosomes | Yes | Vacuole performs similar roles | Vacuole | Yes in many |
| Cytokinesis | Contractile ring | Cell plate | Septum or constriction | Varies |
| Storage carbohydrate | Glycogen | Starch | Glycogen | Varies |
| Intercellular channels | Gap junctions | Plasmodesmata | Septal pores | Not applicable |

### Prokaryotic vs Eukaryotic Organization (Brief Contrast)

| Feature | Prokaryotic cell | Eukaryotic cell |
| --- | --- | --- |
| Genome location | Nucleoid, no envelope | Membrane-enclosed nucleus |
| Typical size | 0.2–5 µm | 10–100 µm |
| Chromosomes | Usually one circular | Multiple linear, with histones |
| Cytosolic ribosomes | 70S | 80S |
| Internal membranes | Few (specialized cases) | Extensive endomembrane system |
| Energy organelles | None (membrane-based) | Mitochondria, chloroplasts |
| Cell division | Binary fission | Mitosis and cytokinesis |
| Transcription and translation | Coupled | Spatially separated |

### Studying Eukaryotic Cell Organization

| Technique | Use |
| --- | --- |
| Light microscopy (brightfield, phase contrast, DIC) | Cell shape, nuclei, large organelles |
| Fluorescence microscopy and confocal microscopy | Labeled proteins and organelles (GFP fusions, DAPI for DNA, MitoTracker for mitochondria) |
| Electron microscopy (TEM, SEM) | Ultrastructure: membranes, cristae, nuclear pores |
| Cryo-electron tomography | Near-native 3D organization |
| **Cell fractionation** | Separation of organelles by centrifugation for biochemical analysis |

**Example (differential centrifugation):** Cells are gently homogenized in an isotonic, buffered medium and the homogenate is spun at increasing speeds. The sedimentation rate depends on particle mass, density, shape and the medium:

$$s=\frac{m\left(1-\bar{v}\rho\right)}{f}$$

where $m$ is particle mass, $\bar{v}$ its partial specific volume, $\rho$ the medium density and $f$ the frictional coefficient.

**Output (approximate, varies with protocol):**

| Spin | Typical pellet | Supernatant carried forward |
| --- | --- | --- |
| Low speed (about 1,000 × g) | Nuclei, unbroken cells | Cytoplasm and smaller organelles |
| Medium speed (about 10,000–20,000 × g) | Mitochondria, lysosomes, peroxisomes | Microsomes and cytosol |
| High speed (about 100,000 × g) | Microsomes (ER and Golgi fragments), plasma membrane fragments | Cytosol |

Density-gradient centrifugation further separates organelles by buoyant density. Marker enzymes (for example cytochrome *c* oxidase for mitochondria, catalase for peroxisomes, acid phosphatase for lysosomes) confirm purity.

### Common Misconceptions

- **"Plant cells lack mitochondria."** Plant cells have both mitochondria and chloroplasts, because respiration occurs in the dark and in non-green tissue.
- **"Animal cells have no vacuoles."** They have small vacuoles and vesicles. They lack the large central vacuole typical of mature plant cells.
- **"The nucleus is the only place DNA exists in a eukaryotic cell."** Mitochondria and plastids contain their own DNA.
- **"Ribosomes are organelles bounded by membranes."** Ribosomes are ribonucleoprotein complexes with no membrane.
- **"Organelles are fixed, rigid structures."** Mitochondria fuse and divide, the ER reshapes continuously, and vesicles move constantly.
- **"The ER and Golgi are unrelated."** They form a connected pathway linked by vesicle traffic.
- **"Eukaryotic flagella are like bacterial flagella."** They differ in structure (9+2 axoneme vs helical filament), mechanism (dynein-driven bending vs rotary motor) and evolutionary origin.
- **"All eukaryotic cells are large and multicellular."** Many eukaryotes are unicellular, and some eukaryotic cells (for example picoplankton such as *Ostreococcus*) are only about 1 µm across.
- **"Membrane-bound compartments are the only form of organization."** Membraneless condensates and the cytoskeleton also structure the cytoplasm.

### Self-Check Questions

1. Name the structures that make up the nuclear envelope and the channels through which molecules cross it.

   *Answer:* Two lipid bilayers (inner and outer nuclear membranes), perforated by nuclear pore complexes.
2. A protein carries an N-terminal signal peptide recognized by SRP. Where is it first inserted, and through what pathway might it ultimately reach the plasma membrane?

   *Answer:* It enters the ER through the Sec61 translocon, then travels via COPII vesicles to the Golgi and on to the plasma membrane through secretory vesicles.
3. Which compartment keeps a pH of about 4.5–5, and what maintains it?

   *Answer:* The lysosome, maintained by a V-type proton ATPase.
4. State three lines of evidence that mitochondria originated from bacteria.

   *Answer:* Double membranes, own circular DNA, bacteria-like ribosomes and division by fission (also phylogenetic grouping of their genes with alphaproteobacteria).
5. Compare microtubules and microfilaments in diameter, subunit and motor proteins.

   *Answer:* Microtubules are about 25 nm hollow tubes of α/β-tubulin with kinesin and dynein motors. Microfilaments are about 7 nm filaments of actin with myosin motors.
6. A cell of radius 10 µm contains 500 mitochondria, each with an outer membrane area of 3.5 µm². How does their total outer membrane area compare with the plasma membrane area?

   *Answer:* $500\times3.5=1750\ \mu\text{m}^2$ versus $4\pi(10)^2\approx1257\ \mu\text{m}^2$, so about 1.4 times the plasma membrane area.
7. Why can plant cells maintain turgor pressure without bursting in dilute media, while a wall-less animal cell may lyse?

   *Answer:* The rigid cell wall resists the internal pressure, whereas an animal cell lacks a wall and depends on osmoregulation and its environment.

**Conclusion**

Eukaryotic cells achieve their large size and functional complexity through compartmentalization: a nucleus that protects and regulates the genome, an endomembrane system that synthesizes, modifies and sorts proteins and lipids, mitochondria and plastids that generate energy, and a cytoskeleton that organizes and moves the cell's contents. Sorting signals and vesicle trafficking connect these compartments into a coordinated whole, while membraneless condensates add another layer of organization. The endosymbiotic origin of mitochondria and plastids explains their bacteria-like features, and differences in walls, vacuoles, plastids and matrices distinguish animal, plant, fungal and protist cells while preserving a shared underlying plan.

**Related Topics**

- Prokaryotic cell organization
- Endosymbiotic theory and eukaryogenesis
- Cell membrane structure and transport
- Protein synthesis, folding and trafficking
- Mitochondrial bioenergetics and oxidative phosphorylation
- Photosynthesis and chloroplast function
- Cytoskeleton dynamics, motor proteins and cell motility
- Cell cycle, mitosis and meiosis
- Autophagy and lysosomal storage disorders
- Light and electron microscopy and cell fractionation