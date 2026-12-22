## Cyanobacteria


### Overview

**Cyanobacteria** (current ICNP/LPSN phylum name: **Cyanobacteriota**; historically "blue-green algae" or Cyanophyta) are a phylum of Gram-negative-type bacteria that perform **oxygenic photosynthesis**: they use light energy to split water, releasing molecular oxygen (O₂) and fixing carbon dioxide (CO₂) into organic matter. They are the only bacteria known to carry out this process, and their ancestors are credited with producing the oxygen that transformed Earth's atmosphere during the **Great Oxidation Event (GOE)**, roughly 2.4 billion years ago.

A cyanobacterial ancestor also gave rise to the **plastid** (chloroplast) of algae and plants through **primary endosymbiosis**. Cyanobacteria are therefore central to the history of life, to present-day global carbon and nitrogen cycles, to aquatic ecology (including harmful blooms), and to biotechnology.

**Key Points**

- Cyanobacteria carry out oxygenic photosynthesis with **photosystem II (PSII)** and **photosystem I (PSI)** in series, using chlorophyll *a* and **phycobilisome** antenna complexes.
- Their photosynthetic membranes are **thylakoids**, which are internal membrane sheets separate from the plasma membrane in most species.
- Many fix atmospheric N₂ with **nitrogenase**, which is oxygen-sensitive; they protect it by **temporal separation** (night-time fixation) or **spatial separation** (specialized **heterocysts**).
- **Carboxysomes** (protein-shelled microcompartments containing RuBisCO) and a **CO₂-concentrating mechanism (CCM)** raise CO₂ around RuBisCO.
- A circadian clock built from the proteins **KaiA, KaiB, and KaiC** is the best-characterized prokaryotic clock.
- Some species form **harmful algal blooms (cyanoHABs)** and produce toxins such as microcystins, anatoxins, saxitoxins, and cylindrospermopsin.
- *Prochlorococcus* and *Synechococcus* are among the most abundant photosynthetic organisms in the oceans.
- Details vary by strain, and taxonomy differs between databases (LPSN, GTDB, and the botanical-style system of Komárek and colleagues).

---

### Taxonomy and Phylogeny

#### Nomenclature

Cyanobacteria are classified under the **ICNP** (bacteriological code) in some schemes and under the **ICN** (botanical code) in others, which has led to duplicate names. Traditional morphology-based sections are still widely used for teaching, while modern classification uses genome-based phylogeny.

| Traditional morphological group (Rippka et al., 1979) | Morphology | Examples |
| --- | --- | --- |
| **Section I** | Unicellular, divide by binary fission | *Synechococcus*, *Synechocystis*, *Prochlorococcus*, *Gloeocapsa* |
| **Section II** | Unicellular, divide by multiple fission (baeocytes) | *Pleurocapsa*, *Stanieria* |
| **Section III** | Filamentous, non-heterocystous, trichomes | *Oscillatoria*, *Arthrospira* (*Spirulina*), *Lyngbya*, *Trichodesmium* |
| **Section IV** | Filamentous, heterocyst-forming, unbranched | *Nostoc*, *Anabaena*, *Cylindrospermopsis*, *Aphanizomenon* |
| **Section V** | Filamentous, heterocyst-forming, branching (true or false) | *Fischerella*, *Stigonema* |

These sections are not all monophyletic, and genomic analyses show that morphology often does not match phylogeny. [Inference: ongoing genome-based revisions will continue to rename and regroup lineages.]

#### Related Lineages

- **Prochlorophytes** (*Prochlorococcus*, *Prochloron*, *Prochlorothrix*) contain chlorophyll *b* (or divinyl chlorophylls) and lack phycobilisomes in most cases; they are phylogenetically nested within cyanobacteria.
- **Melainabacteria (Vampirovibrionia) and Sericytochromatia** are non-photosynthetic relatives of cyanobacteria, found in the gut and in the environment; they are sometimes placed in the same phylum or in sister phyla, depending on the classification used.
- The **plastid lineage** branches inside the cyanobacteria; its closest living relatives are debated (candidate lineages include early-branching freshwater N₂-fixing cyanobacteria). [Inference: the exact sister group remains uncertain.]

---

### Cell Structure

#### Envelope

- A **Gram-negative-type** envelope: inner membrane, a peptidoglycan layer (thicker than in many Gram-negatives, with high cross-linking in some species), and an **outer membrane** that contains LPS (with some distinctive features, such as the lack of 2-keto-3-deoxyoctonate (KDO) in some lipid A variants).
- A **sheath**, capsule, or slime layer of polysaccharides often surrounds cells or filaments; it contributes to desiccation resistance, UV protection, and gliding motility.
- Filamentous forms have a **continuous periplasm** along the trichome, and septal junctions (**septosomes**, microplasmodesmata) allow exchange of metabolites and signals between cells.

#### Thylakoid Membranes

- **Thylakoids** house the photosynthetic and respiratory electron transport complexes. Unlike chloroplast thylakoids, cyanobacterial thylakoids generally do not form grana stacks.
- Arrangement varies: parallel layers around the periphery (*Synechocystis*), radial, or irregular. The deep-branching *Gloeobacter violaceus* lacks thylakoids and carries out photosynthesis in the plasma membrane with phycobilisomes in "bundle" arrangements.
- The lipid composition of thylakoids resembles that of chloroplasts: monogalactosyldiacylglycerol (MGDG), digalactosyldiacylglycerol (DGDG), sulfoquinovosyldiacylglycerol (SQDG), and phosphatidylglycerol (PG).

#### Phycobilisomes

- **Phycobilisomes** are large, water-soluble antenna complexes attached to the cytoplasmic surface of thylakoids. They are built from **phycobiliproteins** carrying linear tetrapyrrole chromophores (**bilins**).

| Phycobiliprotein | Typical color | Absorption (approx.) |
| --- | --- | --- |
| **Allophycocyanin (APC)** | Blue-green | ~650 nm (core) |
| **Phycocyanin (PC)** | Blue | ~620 nm |
| **Phycoerythrin (PE)** | Red | ~565 nm (and ~495 nm) |
| **Phycoerythrocyanin (PEC)** | Variable | ~575 nm |

- The energy flow runs from PE (or PC) in the rods to APC in the core and then to PSII or PSI, so light in the "green gap" where chlorophyll absorbs poorly can be harvested.
- **Complementary chromatic adaptation** (CCA): in some strains, the ratio of PC to PE changes with the color of available light, controlled by the Rcp phytochrome-like system and response regulators (for example in *Fremyella diplosiphon*), giving red or green cells.
- **Far-red light photoacclimation (FaRLiP)**: some cyanobacteria synthesize chlorophylls *d* and *f* and remodel photosystems to use far-red light, expanding photosynthesis beyond 700 nm.

#### Inclusions and Compartments

| Structure | Function |
| --- | --- |
| **Carboxysomes** | Polyhedral protein-shelled microcompartments containing RuBisCO and carbonic anhydrase (α- and β-carboxysomes in different lineages) |
| **Gas vesicles** | Protein-walled, gas-filled cylinders providing buoyancy control in planktonic species (bloom formers such as *Microcystis*) |
| **Cyanophycin granules** | Nitrogen storage polymer of aspartate and arginine (multi-L-arginyl-poly-L-aspartic acid) |
| **Polyphosphate granules** | Phosphate storage |
| **Glycogen granules** | Carbon and energy storage |
| **Lipid bodies** | Storage lipids |
| **Magnetosome-like and intracellular calcium carbonate inclusions** | Reported in some species (for example intracellular carbonate formation in *Gloeomargarita*) |

---

### Oxygenic Photosynthesis

#### Light Reactions

Cyanobacteria use the same linear electron transport scheme as plants:

1. **PSII** absorbs light (P680) and oxidizes water at the **oxygen-evolving complex (OEC)**, a Mn₄CaO₅ cluster, releasing electrons, protons, and O₂.
2. Electrons move to **plastoquinone (PQ)**, which becomes plastoquinol, then through the **cytochrome *b₆f* complex**, which pumps protons into the thylakoid lumen.
3. A soluble carrier (**plastocyanin** or, in iron-limited conditions, **cytochrome *c₆***) transfers electrons to **PSI** (P700).
4. PSI reduces **ferredoxin**, and **ferredoxin–NADP⁺ reductase (FNR)** reduces NADP⁺ to NADPH.
5. The proton-motive force across the thylakoid membrane drives **ATP synthase** to make ATP.

The overall reaction of oxygenic photosynthesis is:

$$6\,\text{CO}_2 + 12\,\text{H}_2\text{O} \xrightarrow{\text{light}} \text{C}_6\text{H}_{12}\text{O}_6 + 6\,\text{O}_2 + 6\,\text{H}_2\text{O}$$

and the water-splitting step can be written:

$$2\,\text{H}_2\text{O} \rightarrow \text{O}_2 + 4\,\text{H}^+ + 4\,e^-$$

- **Cyclic electron flow** around PSI (through NDH-1 or PGR5-like pathways) produces extra ATP without NADPH.
- **Photoprotection**: Cyanobacteria use the **orange carotenoid protein (OCP)** for non-photochemical quenching of phycobilisome energy. OCP is photoactivated by blue-green light and binds the phycobilisome to dissipate excess energy as heat; the **fluorescence recovery protein (FRP)** resets it.
- **Respiration** shares the thylakoid membrane and the plastoquinone pool with photosynthesis in many species, which creates a unique crosstalk between respiratory and photosynthetic electron flow.

#### Carbon Fixation and CCM

- Carbon is fixed by the **Calvin–Benson–Bassham (CBB) cycle**, in which **RuBisCO** carboxylates ribulose-1,5-bisphosphate:

$$\text{RuBP} + \text{CO}_2 + \text{H}_2\text{O} \rightarrow 2\ \text{3-phosphoglycerate}$$

- RuBisCO also has an oxygenase activity that produces 2-phosphoglycolate, so cyanobacteria use a **CO₂-concentrating mechanism (CCM)** to favor carboxylation:
  - Active uptake of CO₂ (via NDH-1 complexes, NDH-I₃ and NDH-I₄, with CupA/CupB) and bicarbonate (via transporters such as BCT1, SbtA, BicA).
  - Intracellular bicarbonate accumulates and is converted to CO₂ by **carbonic anhydrase** inside carboxysomes, near RuBisCO.
- Carboxysome gene regulation, assembly (shell proteins CcmK, CcmL, CcmO, CcmM), and size control are active research topics.

```mermaid
flowchart TD
    A["Light"] --> B["Phycobilisome + PSII: water splitting, O2 release"]
    B --> C["Plastoquinone pool"]
    C --> D["Cytochrome b6f: proton pumping"]
    D --> E["Plastocyanin or cytochrome c6"]
    E --> F["PSI: light-driven reduction of ferredoxin"]
    F --> G["FNR: NADPH production"]
    D --> H["Proton-motive force: ATP synthase makes ATP"]
    G --> I["Calvin-Benson cycle in cytosol and carboxysome"]
    H --> I
    I --> J["Glycogen, biomass"]
    K["CO2 and HCO3- uptake (CCM)"] --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Cyanobacterial Cell Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Cyanobacterial Cell Architecture (svg_diagram)</text>
<ellipse cx="300" cy="190" rx="230" ry="120" fill="#f0fff4" stroke="#2f855a" stroke-width="3" />
<ellipse cx="300" cy="190" rx="212" ry="102" fill="#ffffff" stroke="#2f855a" stroke-width="2" />
<g fill="none" stroke="#2b6cb0" stroke-width="3">
<ellipse cx="300" cy="190" rx="190" ry="82" />
<ellipse cx="300" cy="190" rx="165" ry="62" />
<ellipse cx="300" cy="190" rx="140" ry="44" />
</g>
<g fill="#c05621" stroke="#7b341e" stroke-width="1">
<polygon points="260,185 275,175 290,185 290,200 275,210 260,200" />
<polygon points="330,180 345,170 360,180 360,195 345,205 330,195" />
</g>
<g fill="#b7791f">
<circle cx="300" cy="195" r="6" /><circle cx="315" cy="205" r="5" /><circle cx="285" cy="168" r="5" />
</g>
<g font-family="sans-serif" font-size="11" fill="#222">
<text x="545" y="90">Outer membrane + peptidoglycan</text>
<line x1="540" y1="86" x2="508" y2="120" stroke="#555" stroke-width="1" />
<text x="545" y="130">Thylakoid membranes (blue rings)</text>
<line x1="540" y1="126" x2="468" y2="170" stroke="#555" stroke-width="1" />
<text x="545" y="200">Carboxysomes (orange polyhedra)</text>
<line x1="540" y1="196" x2="362" y2="190" stroke="#555" stroke-width="1" />
<text x="545" y="250">Storage granules (cyanophycin,</text>
<text x="545" y="264">polyphosphate, glycogen)</text>
<line x1="540" y1="248" x2="322" y2="200" stroke="#555" stroke-width="1" />
<text x="545" y="310">Phycobilisomes sit on the thylakoid surface (not drawn)</text>
</g>
<text x="20" y="342" font-family="sans-serif" font-size="11" fill="#444">Schematic only: thylakoid arrangement and inclusions vary among species; not to scale.</text>
</svg>

---

### Nitrogen Fixation

Many cyanobacteria fix N₂ using **nitrogenase** (a Mo-Fe enzyme; some species have V- or Fe-only alternatives):

$$\text{N}_2 + 8\,\text{H}^+ + 8\,e^- + 16\,\text{ATP} \rightarrow 2\,\text{NH}_3 + \text{H}_2 + 16\,\text{ADP} + 16\,\text{P}_i$$

Nitrogenase is irreversibly inactivated by O₂, which creates a conflict with oxygenic photosynthesis. Cyanobacteria resolve it in several ways:

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| **Spatial separation** | Differentiation of specialized cells called **heterocysts** | *Anabaena* / *Nostoc* (Section IV), *Fischerella* (Section V) |
| **Temporal separation** | N₂ fixation at night; photosynthesis by day, regulated by the circadian clock | *Cyanothece*, some *Synechococcus* strains |
| **Spatial plus temporal within colonies** | Fixation in specific cells of aggregates or at low O₂ microzones | *Trichodesmium* (non-heterocystous marine colonies) |
| **Endosymbiotic or symbiotic UCYN-A lineage** | Unicellular cyanobacterial symbiont of a haptophyte alga; lacks PSII and CO₂ fixation, importing fixed carbon | UCYN-A (*Candidatus* Atelocyanobacterium thalassa) |

#### Heterocysts

- Heterocysts differentiate from vegetative cells in response to **combined nitrogen deprivation**, a pattern that appears at roughly every 10th cell along the filament (a semi-regular pattern, controlled by the transcription factor **HetR**, the signaling peptide **PatS**, and the master regulator **NtcA**; 2-oxoglutarate acts as a nitrogen-status signal).
- Features that exclude oxygen:
  - A thick **envelope** with an inner glycolipid layer (heterocyst-specific glycolipids, HGL) and an outer polysaccharide layer.
  - **No PSII activity** (so no O₂ evolution), but PSI remains for ATP production by cyclic electron flow.
  - Elevated respiration to consume residual O₂.
  - Fixed nitrogen exported as **glutamine**, with vegetative cells supplying **sucrose** (carbon) to heterocysts.
- A multicellular filament with division of labor is a classic example of prokaryotic multicellularity and cell differentiation. Some cyanobacteria also form **akinetes** (resistant spore-like cells) and **hormogonia** (short motile filaments for dispersal and symbiosis).

```mermaid
flowchart LR
    A["Combined nitrogen available"] --> B["Vegetative filament: photosynthesis"]
    C["Combined nitrogen starvation"] --> D["2-oxoglutarate rises, NtcA activates"]
    D --> E["HetR and PatS patterning"]
    E --> F["Heterocyst differentiation: thick envelope, PSII loss"]
    F --> G["Nitrogenase fixes N2 to NH3 in anoxic cell"]
    G --> H["Glutamine exported to vegetative cells"]
    B --> I["Sucrose exported to heterocysts"]
    I --> G
```

---

### Circadian Clock

- Cyanobacteria (notably *Synechococcus elongatus* PCC 7942) possess a **post-translational oscillator** with three core proteins: **KaiA**, **KaiB**, and **KaiC**. KaiC autophosphorylates and dephosphorylates in a roughly 24-hour cycle in the presence of ATP, and the cycle can be reconstituted *in vitro* with only the three purified proteins and ATP.
- KaiC phosphorylation state is read out by the **SasA–RpaA** two-component system, which controls global gene expression and the timing of cell division; **CikA** resets the clock by light-dependent input.
- The clock gates cell division and regulates chromosome compaction and, at the population level, the timing of metabolism such as nitrogen fixation in *Cyanothece*.
- Because cyanobacteria can divide faster than 24 hours, the clock persists across multiple generations, which is notable in a prokaryote.

---

### Motility and Surface Behavior

- **Gliding motility** in filamentous species (for example *Oscillatoria*) and hormogonia uses type IV pili and slime secretion through junctional pore complexes, with no flagella involved.
- **Phototaxis**: Unicellular *Synechocystis* sp. PCC 6803 moves toward or away from light via type IV pili and photoreceptors (for example PixJ1/TaxD1 and the UV-A receptor UirS); individual cells act as microscopic lenses to sense light direction.
- Planktonic species regulate buoyancy using **gas vesicles** and carbohydrate ballast, moving vertically in the water column to optimize light and nutrient exposure.
- Cyanobacteria generally lack flagella, though some marine *Synechococcus* swim using a non-flagellar mechanism that involves surface proteins (for example SwmA and SwmB) and remains incompletely understood.

---

### Ecology and Habitats

| Habitat | Examples and roles |
| --- | --- |
| **Open ocean (picoplankton)** | *Prochlorococcus* (≈0.5–0.8 µm, among the smallest and most abundant photosynthetic cells; high-light and low-light ecotypes) and *Synechococcus* together contribute a large share of marine primary production |
| **Nitrogen-fixing marine** | *Trichodesmium*, UCYN-A, and others supply new nitrogen to oligotrophic oceans |
| **Freshwater lakes** | *Microcystis*, *Dolichospermum*, *Aphanizomenon*: bloom-forming, buoyant species |
| **Soil crusts and deserts** | *Microcoleus vaginatus* and *Nostoc* stabilize soil and fix N and C |
| **Hot springs** | Thermophilic *Synechococcus* (for example in Yellowstone), up to about 70–73 °C |
| **Polar and glacial environments** | Mats of *Phormidium*, *Leptolyngbya*, tolerant of freezing and desiccation |
| **Hypersaline and alkaline lakes** | *Arthrospira*, *Euhalothece* |
| **Cryptoendolithic and cave habitats** | Rock-dwelling communities protected from UV |
| **Symbioses** | Lichens (with fungi; *Nostoc* as photobiont), cycads (coralloid roots), the water fern *Azolla* (*Nostoc azollae*), diatoms (*Richelia*), sponges, corals, and some animals |
| **Stromatolites and microbial mats** | Layered laminated structures built by trapping sediments and precipitating carbonate; the fossil record goes back more than 3 billion years (the oldest purported cyanobacterial evidence is debated) |

- **Global significance**: Marine cyanobacteria are responsible for a substantial portion of ocean primary production, and cyanobacterial N₂ fixation is a major source of fixed nitrogen in tropical and subtropical seas. [Inference: reported fractions vary by estimate and method.]

---

### Harmful Algal Blooms and Cyanotoxins

**Cyanobacterial harmful algal blooms (cyanoHABs)** occur in nutrient-rich, warm, stratified, and calm water. Drivers include phosphorus and nitrogen loading from agriculture and wastewater (eutrophication), rising temperatures, and altered hydrology. Their consequences include oxygen depletion when blooms decay, taste and odor compounds (**geosmin**, **2-methylisoborneol**), and toxin production. The exact toxin profile varies by strain, and toxin production is not always present in a bloom.

| Toxin | Class | Mechanism / target | Producers (examples) |
| --- | --- | --- | --- |
| **Microcystins** (and nodularins) | Cyclic heptapeptides (nodularin is a pentapeptide) | Inhibit protein phosphatases PP1 and PP2A, causing hepatotoxicity and tumor-promoting effects | *Microcystis*, *Dolichospermum*, *Planktothrix*; nodularin from *Nodularia* |
| **Cylindrospermopsin** | Alkaloid | Inhibits protein synthesis, hepatotoxic and cytotoxic | *Raphidiopsis (Cylindrospermopsis) raciborskii*, *Aphanizomenon* |
| **Anatoxin-a** (and homoanatoxin-a) | Alkaloid | Nicotinic acetylcholine receptor agonist, neurotoxic | *Dolichospermum*, *Cuspidothrix*, *Tychonema* |
| **Anatoxin-a(S)** | Organophosphate-like | Acetylcholinesterase inhibitor | *Dolichospermum* |
| **Saxitoxins (paralytic shellfish toxins)** | Alkaloids | Block voltage-gated sodium channels | *Aphanizomenon*, *Dolichospermum*, *Raphidiopsis* |
| **BMAA** (β-N-methylamino-L-alanine) | Non-proteinogenic amino acid | Proposed neurotoxin; its role in neurodegenerative disease is controversial and unresolved [Unverified] | Various cyanobacteria |
| **Lyngbyatoxins, aplysiatoxins** | Dermatotoxins | Protein kinase C activation | Marine *Moorena* (formerly *Lyngbya*) |
| **LPS endotoxins** | Lipopolysaccharides | Irritant and inflammatory effects | Many |

- **Exposure routes**: drinking water, recreational contact, ingestion of contaminated fish or supplements, inhalation of aerosols. Animal poisonings (dogs, livestock) are well documented.
- **Management**: nutrient reduction (especially phosphorus, and in some systems nitrogen), mixing or aeration, monitoring with cell counts, chlorophyll *a*, phycocyanin fluorescence, and toxin assays (ELISA, LC-MS/MS), plus water treatment steps (coagulation, activated carbon, oxidation) designed to remove cells intact and toxins. Guideline values (for example for microcystin-LR in drinking water) are set by regulatory bodies and are revised over time, so consult current local guidance.

---

### Genetics and Genomics

- Genome sizes range from about **1.6 Mb** (*Prochlorococcus*, streamlined) to over **12 Mb** (some filamentous heterocystous species), with GC content varying widely.
- Cyanobacteria are **polyploid** in several model strains (for example *Synechococcus elongatus* PCC 7942 and *Synechocystis* PCC 6803 carry multiple chromosome copies per cell, varying with growth phase), which affects genetic manipulation and segregation.
- Many strains are **naturally transformable** (*Synechocystis* PCC 6803, *S. elongatus*), and genetic tools (conjugation, CRISPR-based editing, synthetic promoters) are well developed in model strains, while many other strains remain genetically intractable.
- **Model organisms**: *Synechocystis* sp. PCC 6803 (first phototroph with a fully sequenced genome, 1996), *Synechococcus elongatus* PCC 7942 (circadian clock), *Anabaena/Nostoc* sp. PCC 7120 (heterocyst development), *Prochlorococcus marinus* (ocean ecology and genome streamlining), *Thermosynechococcus elongatus* (structural biology of photosystems).
- **Genome streamlining** in *Prochlorococcus*: gene loss correlates with small cell size and adaptation to nutrient-poor waters, with a large flexible pangenome around a small core genome.
- **Cyanophages** (viruses infecting cyanobacteria) often carry **auxiliary metabolic genes** for photosynthesis (for example *psbA*, *psbD*), which they may use to maintain host photosynthesis during infection.

---

### Evolutionary Significance

1. **Oxygenation of Earth**: Oxygenic photosynthesis evolved in cyanobacterial ancestors, and the atmosphere became permanently oxygenated about 2.4 billion years ago (GOE). Geochemical evidence includes the disappearance of mass-independent sulfur isotope fractionation and the rise in oxidized minerals. The timing of the origin of oxygenic photosynthesis relative to the GOE is debated. [Speculation: some analyses propose an origin hundreds of millions of years earlier.]
2. **Plastid origin**: Primary endosymbiosis of a cyanobacterium by a eukaryotic host produced the **Archaeplastida** (glaucophytes, red algae, green algae and plants). The chromatophore of *Paulinella chromatophora* represents a second, much more recent primary endosymbiosis of an alpha-cyanobacterium (*Synechococcus/Prochlorococcus* relatives).
3. **Genome reduction in organelles**: Plastid genomes retain about 100–200 genes, and most plastid proteins are encoded in the nucleus after **endosymbiotic gene transfer**.
4. **Biogeochemical engineering**: Photosynthetic carbon fixation, carbonate precipitation in stromatolites, and N₂ fixation by cyanobacteria shaped ocean chemistry and sedimentary records.

---

### Biotechnology and Applications

| Application | Details |
| --- | --- |
| **Food and supplements** | *Arthrospira* (*Spirulina*) and *Aphanizomenon flos-aquae*; *Spirulina* is cultivated in open raceway ponds for protein and phycocyanin (a natural blue food colorant). Product quality control for toxins is important. |
| **Biofuels and chemicals** | Engineered *Synechocystis* and *Synechococcus* produce ethanol, isobutanol, fatty acids, alkanes, isoprene, and hydrogen directly from CO₂ and light; yields remain generally below commercial thresholds. |
| **Biofertilizers** | *Nostoc*, *Anabaena*, and *Azolla–Anabaena* symbioses used in rice paddies to add nitrogen. |
| **Synthetic biology chassis** | Light-driven cell factories; *Synechococcus elongatus* UTEX 2973 (fast-growing) and PCC 7942 are common choices. |
| **Pharmaceutical leads** | Cryptophycins, cyanovirin-N (anti-HIV lectin), and other bioactive natural products from filamentous strains. |
| **Bioremediation and wastewater** | Nutrient uptake and metal biosorption. |
| **Space and closed-loop life support** | Proposed as oxygen and food sources; experiments on the International Space Station have tested cyanobacterial growth in microgravity. |
| **Research tools** | Phycobiliproteins are used as fluorescent labels in flow cytometry and immunoassays. |

---

### Methods and Measurement

| Method | Purpose |
| --- | --- |
| **Light microscopy** | Morphology, heterocysts, akinetes, filament form |
| **Epifluorescence and autofluorescence** | Phycoerythrin (orange) and chlorophyll (red) autofluorescence to identify picocyanobacteria |
| **Flow cytometry** | Counting and sorting *Prochlorococcus* and *Synechococcus* by chlorophyll and phycoerythrin signals |
| **Spectrophotometry** | Chlorophyll *a*, phycocyanin, and carotenoid pigment estimation |
| **Chlorophyll fluorescence (PAM fluorometry)** | Photosynthetic efficiency via $F_v/F_m$ |
| **Oxygen evolution (Clark electrode or optode)** | Photosynthetic rate measurement |
| **¹⁴C or ¹³C uptake; acetylene reduction assay (ARA)** | Carbon fixation; nitrogenase activity (acetylene converted to ethylene) |
| **16S rRNA and *nifH* gene sequencing, metagenomics** | Community structure and N₂-fixing potential |
| **LC-MS/MS and ELISA** | Cyanotoxin quantification |

Maximum quantum yield of PSII is calculated from dark-adapted fluorescence:

$$\frac{F_v}{F_m} = \frac{F_m - F_0}{F_m}$$

where $F_0$ is minimal fluorescence and $F_m$ is maximum fluorescence; healthy plants and algae often show about 0.6–0.8, though values in cyanobacteria can be lower because of phycobilisome and PSI fluorescence contributions and need careful interpretation.

---

**Example**

The script below analyzes a hypothetical *Synechococcus* batch culture. It fits exponential growth, calculates doubling time, estimates volumetric chlorophyll *a* from absorbance using the Ritchie-type equation for methanol extracts (coefficient values vary between equations, so treat them as illustrative), and calculates $F_v/F_m$ from fluorescence values. All data are invented for illustration.

```python
import math
import numpy as np

# --- 1. Growth: OD750 over time (hours) ---
t = np.array([0, 6, 12, 18, 24, 30], dtype=float)
od750 = np.array([0.02, 0.035, 0.062, 0.110, 0.195, 0.345])

slope, intercept = np.polyfit(t, np.log(od750), 1)   # natural log
mu = slope                                            # per hour
g = math.log(2) / mu                                  # doubling time in hours
print(f"mu = {mu:.4f} 1/h, doubling time = {g:.2f} h")

# --- 2. Chlorophyll a from methanol extract (illustrative coefficients) ---
# Commonly cited form: Chl a (ug/mL) = 12.9447 * (A665 - A720)
A665, A720 = 0.412, 0.011
chl_a = 12.9447 * (A665 - A720)
print(f"Chl a = {chl_a:.2f} ug/mL of extract")

# --- 3. PSII maximum quantum yield ---
F0, Fm = 310.0, 1050.0
fv_fm = (Fm - F0) / Fm
print(f"Fv/Fm = {fv_fm:.3f}")

# --- 4. Net oxygen evolution per cell (toy numbers) ---
o2_rate_umol_per_L_per_h = 36.0
cells_per_L = 2.0e10
fmol_O2_per_cell_per_h = o2_rate_umol_per_L_per_h * 1e9 / cells_per_L
print(f"O2 evolution = {fmol_O2_per_cell_per_h:.2f} fmol per cell per h")
```

**Output**



```
mu = 0.0980 1/h, doubling time = 7.07 h
Chl a = 5.19 ug/mL of extract
Fv/Fm = 0.705
O2 evolution = 1.80 fmol per cell per h
```

**Interpretation**: The culture doubles about every 7 hours under the simulated conditions, which is typical of moderate-light batch growth for a freshwater or marine *Synechococcus* (doubling times vary widely with light, temperature, and strain). An $F_v/F_m$ near 0.7 suggests a physiologically healthy culture in this idealized dataset, although in cyanobacteria the fluorescence signal is affected by phycobilisomes and PSI, so absolute values need caution. All numbers are illustrative.

---

### Cyanobacteria Compared with Other Phototrophs

| Feature | Cyanobacteria | Purple bacteria (Pseudomonadota) | Green sulfur bacteria (Chlorobiota) | Algae and plants (chloroplast) |
| --- | --- | --- | --- | --- |
| Photosynthesis type | Oxygenic | Anoxygenic | Anoxygenic | Oxygenic |
| Electron donor | H₂O | H₂S, H₂, organic compounds | H₂S, S⁰ | H₂O |
| Photosystems | PSII and PSI | One type II reaction center | One type I reaction center | PSII and PSI |
| Main pigments | Chlorophyll *a*, phycobilins | Bacteriochlorophyll *a/b* | Bacteriochlorophyll *a/c/d/e* | Chlorophyll *a/b* (and others) |
| Antenna | Phycobilisomes | LH1/LH2 | Chlorosomes | LHCII and related |
| Carbon fixation | Calvin–Benson cycle | Calvin–Benson cycle | Reverse TCA cycle | Calvin–Benson cycle |
| Photosynthetic membrane | Thylakoids | Intracytoplasmic membranes | Cytoplasmic membrane and chlorosomes | Thylakoids (in chloroplasts) |

---

### Common Pitfalls

- **Calling them "blue-green algae" and treating them as eukaryotic algae**: Cyanobacteria are prokaryotes without a nucleus or membrane-bound organelles; the term is outdated, though it persists in public health notices.
- **Assuming all cyanobacteria fix nitrogen or produce toxins**: Both traits are strain-specific. Presence of a bloom does not prove toxicity, and absence of visible scum does not prove safety.
- **Confusing heterocysts with akinetes**: Heterocysts are N₂-fixing differentiated cells, while akinetes are dormant, resistant cells.
- **Treating chloroplast thylakoids and cyanobacterial thylakoids as identical**: Cyanobacteria use phycobilisomes and generally lack grana.
- **Ignoring polyploidy in genetics**: Mutant segregation requires repeated selection to reach homozygosity across chromosome copies.
- **Overinterpreting OD or chlorophyll alone as biomass**: Pigment content per cell changes with light and nutrient status (photoacclimation), so calibrate against cell counts or dry weight.
- **Misreading the GOE timeline**: The origin of oxygenic photosynthesis and the time oxygen accumulated in the atmosphere are not necessarily the same event.
- **Using a fixed $F_v/F_m$ benchmark across organisms**: Interpretation depends on species, pigments, and instrument settings.

---

**Conclusion**

Cyanobacteria are the only bacteria that perform oxygenic photosynthesis, and they have shaped Earth's atmosphere, ocean chemistry, and the evolution of eukaryotic algae and plants through the plastid endosymbiosis. Their cell biology includes thylakoids, phycobilisomes, carboxysomes, heterocysts, and a post-translational circadian clock, and their ecological reach spans open-ocean picoplankton, soil crusts, hot springs, lichens, and freshwater blooms. They matter practically as nitrogen-fixing biofertilizers, as sources of food and natural products, as engineered photosynthetic chassis, and as the cause of toxin-producing blooms that threaten water supplies. Species-level traits differ widely, and classification continues to be revised using genomic data.

**Related Topics**

- Oxygenic photosynthesis: photosystems II and I, and the cytochrome *b₆f* complex
- Carboxysomes, RuBisCO, and carbon-concentrating mechanisms
- Heterocyst differentiation and bacterial multicellularity
- Nitrogenase structure and biological nitrogen fixation
- The KaiABC circadian oscillator
- Great Oxidation Event and stromatolites
- Primary endosymbiosis and the origin of chloroplasts
- *Prochlorococcus* ecology and genome streamlining
- Cyanotoxins, harmful algal blooms, and water treatment
- Cyanophages and viral auxiliary metabolic genes
- Synthetic biology and metabolic engineering in cyanobacteria
- Other phototrophic bacteria: purple bacteria, green sulfur and non-sulfur bacteria