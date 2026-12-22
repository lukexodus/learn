## Archaeal Cell Features


### Overview

**Archaea** are prokaryotic microorganisms that form one of the three domains of life, alongside Bacteria and Eukarya. They lack a membrane-bound nucleus and organelles, as bacteria do, but they differ from bacteria in membrane chemistry, cell envelope composition, information-processing machinery, and metabolism. Many archaea inhabit extreme environments (hot springs, hypersaline lakes, acidic mines, anoxic sediments), but they are also abundant in soils, oceans, and the animal gut, so "extremophile" is not a defining feature of the domain.

Archaeal cells combine a bacteria-like cell organization (single circular chromosome, no nucleus, 70S-type ribosomes) with eukaryote-like molecular machinery for transcription, translation initiation, and DNA replication. This mosaic is central to their evolutionary significance: eukaryotes are thought to have emerged from within or alongside an archaeal lineage (the Asgard archaea are the closest known relatives).

**Key Points**

- Archaeal membranes use **ether-linked** isoprenoid lipids with **glycerol-1-phosphate** backbones; bacteria and eukaryotes use **ester-linked** fatty acids on **glycerol-3-phosphate**.
- Many archaea form **tetraether monolayer** membranes, which are exceptionally stable at high temperature and extreme pH.
- Archaeal cell walls lack bacterial **peptidoglycan**. Most species have a protein **S-layer**, and some have **pseudomurein**, methanochondroitin, or heteropolysaccharide walls.
- Transcription (RNA polymerase, TBP, TFB/TFIIB-like factors) and replication proteins resemble eukaryotic systems.
- Archaeal histones package DNA, and some form extended "hypernucleosomes."
- Motility uses the **archaellum**, which is structurally related to the bacterial type IV pilus, not to the bacterial flagellum.
- Archaeal cell division uses FtsZ-based machinery in many Euryarchaeota and the **Cdv (ESCRT-III)** system in many Crenarchaeota (TACK/Thermoproteota).
- No archaeal species is currently established as a human pathogen, though some are associated with microbiome states (for example methanogens in the gut).

---

### Taxonomic Context

| Group (traditional name) | Current phylum-level name (examples) | Representative features |
| --- | --- | --- |
| Euryarchaeota | Methanobacteriota, Halobacteriota, Thermoplasmatota | Methanogens, extreme halophiles, thermophiles (*Pyrococcus*), thermoacidophiles without cell walls (*Thermoplasma*) |
| Crenarchaeota | Thermoproteota | Hyperthermophiles and thermoacidophiles (*Sulfolobus*), ammonia-oxidizing archaea (Nitrososphaeria) |
| Thaumarchaeota | Within Thermoproteota (Nitrososphaeria) | Ammonia oxidizers abundant in oceans and soil |
| Korarchaeota, Nanoarchaeota, others (DPANN) | Various | Often small cells and reduced genomes; many are symbionts or ectoparasites (*Nanoarchaeum equitans* on *Ignicoccus*) |
| Asgard archaea | Promethearchaeati / Asgardarchaeota (Lokiarchaeota, Thorarchaeota, Heimdallarchaeota, and relatives) | Eukaryote-like signature proteins (actin- and ubiquitin-related, small GTPases) |

Archaeal taxonomy is under active revision, and names differ among databases (for example GTDB versus NCBI). Treat group names as version-dependent.

---

### Cell Morphology and Size

- Shapes include cocci, rods, spirals, irregular lobed cells (*Sulfolobus*), plates, and, notably, **flat square or rectangular cells** (*Haloquadratum walsbyi*, thin and about 2–5 µm across).
- Most cells are 0.5–5 µm in diameter or length. DPANN cells can be very small (on the order of 0.2–0.5 µm), while some archaea form filaments.
- Because the cell envelope is simple and often stiffened by an S-layer, many archaea tolerate osmotic and mechanical stress and adopt unusual shapes.
- Cell shape in haloarchaea can depend on environmental conditions and on the S-layer and cytoskeletal proteins (for example, tubulin-like **CetZ** controls rod versus disc shape in *Haloferax volcanii*).

---

### Cell Membrane Chemistry

#### Distinctive Lipid Features

| Feature | Archaea | Bacteria and Eukarya |
| --- | --- | --- |
| Linkage between glycerol and hydrocarbon | **Ether** bond | **Ester** bond |
| Hydrocarbon chains | Branched **isoprenoid** (phytanyl, 20 carbons; biphytanyl, 40 carbons) | Mostly straight-chain fatty acids |
| Glycerol stereochemistry | **sn-glycerol-1-phosphate** (G1P) | **sn-glycerol-3-phosphate** (G3P) |
| Membrane architecture | Bilayer (diether lipids) and/or **monolayer** (tetraether lipids) | Bilayer |

(Exceptions exist: some bacteria such as *Thermotoga* and certain anaerobes contain ether lipids, and some bacteria can make branched or ether-linked membrane lipids, so the distinction is a general pattern, not an absolute rule.)

#### Lipid Types

- **Diether lipids (archaeol, 20-carbon chains)**: two phytanyl chains linked to glycerol by ether bonds, forming a bilayer; common in halophiles and methanogens.
- **Tetraether lipids (glycerol dialkyl glycerol tetraethers, GDGTs)**: two glycerol heads joined by two 40-carbon biphytanyl chains that span the whole membrane, forming a **monolayer**. These are typical of thermophiles and acidophiles.
- **Cyclopentane rings**: GDGTs can contain 0–8 cyclopentane (and in thaumarchaeal crenarchaeol, a cyclohexane) rings. More rings pack lipids more tightly, so the number of rings generally rises as growth temperature rises.
- Polar head groups (sugars, phosphoglycerol, phosphoinositol, phosphoethanolamine) decorate the outer and inner faces.

#### Functional Consequences

- Ether bonds are chemically more resistant than ester bonds to hydrolysis (acid, base, heat) and to some phospholipases.
- Branched isoprenoid chains reduce membrane permeability, especially to protons and sodium ions, which is important for maintaining energy-conserving ion gradients at high temperature and extreme pH.
- Monolayer membranes cannot separate into leaflets and so withstand extreme heat.
- GDGT composition in sediments is used in paleoclimatology (for example the **TEX₈₆** proxy, which relates ring distributions of thaumarchaeal GDGTs to past sea surface temperature). Interpretations depend on calibration and context.

```mermaid
flowchart TD
    A["Archaeal membrane lipids"] --> B["Diether (archaeol)"]
    A --> C["Tetraether (GDGT)"]
    B --> D["Bilayer membrane: C20 phytanyl chains"]
    C --> E["Monolayer membrane: C40 biphytanyl chains spanning membrane"]
    D --> F["Common in mesophiles and halophiles"]
    E --> G["Common in thermophiles and acidophiles; rings increase packing"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Archaeal Membrane Architectures (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Archaeal Membrane Architectures (svg_diagram)</text>
<text x="180" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Diether bilayer</text>
<text x="540" y="60" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Tetraether monolayer</text>
<g fill="#2b6cb0">
<circle cx="70" cy="100" r="9" /><circle cx="110" cy="100" r="9" /><circle cx="150" cy="100" r="9" /><circle cx="190" cy="100" r="9" /><circle cx="230" cy="100" r="9" /><circle cx="270" cy="100" r="9" />
<circle cx="70" cy="240" r="9" /><circle cx="110" cy="240" r="9" /><circle cx="150" cy="240" r="9" /><circle cx="190" cy="240" r="9" /><circle cx="230" cy="240" r="9" /><circle cx="270" cy="240" r="9" />
</g>
<g stroke="#c05621" stroke-width="2" fill="none">
<path d="M66 109 L62 130 L70 150 L62 170" /><path d="M74 109 L78 130 L70 150 L78 170" />
<path d="M106 109 L102 130 L110 150 L102 170" /><path d="M114 109 L118 130 L110 150 L118 170" />
<path d="M146 109 L142 130 L150 150 L142 170" /><path d="M154 109 L158 130 L150 150 L158 170" />
<path d="M186 109 L182 130 L190 150 L182 170" /><path d="M194 109 L198 130 L190 150 L198 170" />
<path d="M226 109 L222 130 L230 150 L222 170" /><path d="M234 109 L238 130 L230 150 L238 170" />
<path d="M266 109 L262 130 L270 150 L262 170" /><path d="M274 109 L278 130 L270 150 L278 170" />
<path d="M66 231 L62 210 L70 190 L62 170" /><path d="M74 231 L78 210 L70 190 L78 170" />
<path d="M106 231 L102 210 L110 190 L102 170" /><path d="M114 231 L118 210 L110 190 L118 170" />
<path d="M146 231 L142 210 L150 190 L142 170" /><path d="M154 231 L158 210 L150 190 L158 170" />
<path d="M186 231 L182 210 L190 190 L182 170" /><path d="M194 231 L198 210 L190 190 L198 170" />
<path d="M226 231 L222 210 L230 190 L222 170" /><path d="M234 231 L238 210 L230 190 L238 170" />
<path d="M266 231 L262 210 L270 190 L262 170" /><path d="M274 231 L278 210 L270 190 L278 170" />
</g>
<g fill="#2b6cb0">
<circle cx="430" cy="100" r="9" /><circle cx="470" cy="100" r="9" /><circle cx="510" cy="100" r="9" /><circle cx="550" cy="100" r="9" /><circle cx="590" cy="100" r="9" /><circle cx="630" cy="100" r="9" />
<circle cx="430" cy="240" r="9" /><circle cx="470" cy="240" r="9" /><circle cx="510" cy="240" r="9" /><circle cx="550" cy="240" r="9" /><circle cx="590" cy="240" r="9" /><circle cx="630" cy="240" r="9" />
</g>
<g stroke="#c05621" stroke-width="2" fill="none">
<path d="M430 109 L430 231" /><path d="M470 109 L470 231" /><path d="M510 109 L510 231" /><path d="M550 109 L550 231" /><path d="M590 109 L590 231" /><path d="M630 109 L630 231" />
<path d="M438 109 L438 231" /><path d="M478 109 L478 231" /><path d="M518 109 L518 231" /><path d="M558 109 L558 231" /><path d="M598 109 L598 231" /><path d="M638 109 L638 231" />
</g>
<g font-family="sans-serif" font-size="11" fill="#444" text-anchor="middle">
<text x="170" y="300">Two leaflets; midplane between tails</text>
<text x="530" y="300">Biphytanyl chains span the membrane; no midplane</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#444">
<text x="20" y="324">Blue: polar head groups (glycerol). Orange: isoprenoid chains. Schematic only; not to scale.</text>
</g>
</svg>

---

### Cell Envelope and Surface Layers

#### S-Layer

- The most common archaeal envelope component is the **S-layer**: a two-dimensional crystalline array of (glyco)protein subunits anchored to the membrane, with hexagonal (p6), tetragonal (p4), or other symmetry.
- In many archaea (for example *Sulfolobus*, *Haloferax*, *Pyrococcus*) the S-layer is the sole structure outside the cytoplasmic membrane and acts as the exoskeleton, protecting against osmotic lysis and providing a molecular sieve.
- S-layer proteins are frequently heavily **N-glycosylated**, and the glycans contribute to stability at high salt or temperature. The proteins are anchored by lipid modification or transmembrane segments and are exported through the secretory machinery.
- The S-layer can also participate in cell shape determination, cell division, and interactions with surfaces or other cells.

#### Other Wall Types

| Wall type | Organisms | Notes |
| --- | --- | --- |
| **Pseudomurein (pseudopeptidoglycan)** | Some methanogens (Methanobacteriales, Methanopyrales) | N-acetylglucosamine and N-acetyltalosaminuronic acid linked by β-1,3 bonds, with peptide cross-links using only L-amino acids. Resistant to lysozyme, and sensitive to different agents than peptidoglycan; archaea are also insensitive to β-lactam antibiotics. |
| **Methanochondroitin** | Methanosarcina | Polysaccharide resembling chondroitin; allows colony formation |
| **Heteropolysaccharide** | Some halophiles, *Methanosarcina* | Sulfated polymers, stabilized by cations |
| **Glycoprotein (S-layer only)** | Many thermophiles and halophiles | As above |
| **Outer sheath (proteinaceous)** | *Methanospirillum* | Tube-like sheath enclosing chains of cells |
| **No wall** | *Thermoplasma* | Lacks cell wall; relies on a tetraether lipid membrane with lipoglycan |

Some archaea (for example *Ignicoccus*) have an additional outer membrane-like compartment, whose composition and evolutionary relationship to bacterial outer membranes differ from the Gram-negative arrangement. Archaeal staining behavior with the Gram stain does not reflect bacterial wall types and is not taxonomically informative.

---

### Genome and Chromosome Organization

- The genome is typically a single, circular chromosome (about 1–6 Mb, with a range from roughly 0.5 Mb in DPANN symbionts to over 5 Mb in some Methanosarcina), often accompanied by plasmids.
- **Replication origins**: Many archaea (for example, *Sulfolobus*) have **multiple origins** per chromosome, whereas bacteria generally use a single *oriC*. Origin recognition proteins (Orc1/Cdc6) are homologous to eukaryotic ORC/Cdc6.
- **Replication machinery** resembles eukaryotic components: MCM-family helicase, GINS/Cdc45-like proteins, DNA polymerase B (family B) and D (in Euryarchaeota), PCNA sliding clamp, Okazaki fragment processing by FEN1 and DNA ligase.
- **Archaeal histones** and chromatin: Euryarchaeota typically have histones that wrap about 60 bp of DNA in a "hypernucleosome" tetramer-based structure or extended polymeric forms. Some groups also use bacteria-like nucleoid proteins (Alba, Cren7, Sul7d) in place of histones.
- **Operons and gene order**: Genes are often organized in operons like those in bacteria, and mRNAs of some archaea lack 5′ UTR leaders and Shine–Dalgarno sequences (leaderless transcripts are common in some lineages).
- **Introns** occur in some archaeal tRNA and rRNA genes (removed by a splicing endonuclease), but protein-coding introns are rare.
- **Horizontal gene transfer** is significant: haloarchaea and others exchange DNA by conjugation-like processes and cell fusion, and thermophiles take up DNA by pili-based or other mechanisms.

---

### Information Processing Machinery

| Process | Archaeal features | Comparison |
| --- | --- | --- |
| **Transcription** | Single multi-subunit RNA polymerase with 11–13 subunits, homologous to eukaryotic RNA Pol II; TATA-binding protein (TBP) and TFB (TFIIB homolog) recognize a TATA box and BRE; TFE (TFIIE-like) | Bacteria use a simpler core enzyme plus a sigma factor |
| **Translation initiation** | Initiation factors (aIF1, aIF2, aIF5B, and others) resemble eukaryotic ones; initiator tRNA carries methionine (not formylmethionine) | Bacteria use fMet and IF-1/2/3 |
| **Ribosomes** | 70S in size, but proteins and rRNA are more eukaryote-like; sensitive to anisomycin and resistant to chloramphenicol and kanamycin in many species | Bacterial ribosomes are susceptible to many antibiotics that do not affect archaea |
| **Protein degradation** | Many archaea have a 20S proteasome (and PAN as a regulatory ATPase) | Bacteria use ClpP, Lon, and others (some actinobacteria also have proteasomes) |
| **DNA repair** | Mixture of eukaryote-like (NER-like XPB/XPD, Hef) and bacteria-like pathways |  |
| **Ubiquitin-like systems** | Small archaeal modifier proteins (SAMPs) and ubiquitin-like tagging in some archaea |  |

---

### Cytoskeleton and Cell Division

- **Cytoskeletal homologs**:
  - **FtsZ** (tubulin-like): used in cell division in most Euryarchaeota (often with paralogs FtsZ1/FtsZ2 and SepF).
  - **CetZ** (tubulin family): cell shape control in haloarchaea.
  - **Crenactin** (actin-like) and **archaeal actin** in Thermoproteota and relatives, and **arcadin** in related groups.
  - **Asgard archaeal actin, tubulin-like, and gelsolin-like proteins** that point to dynamic cytoskeleton elements, with regulatory proteins like those of eukaryotes. Their functions in vivo are still being worked out.
- **Cell division by FtsZ** (Euryarchaeota): a Z-ring at midcell recruits additional division proteins (for example SepF), and the ring constricts while the cell envelope is remodeled. Detailed regulatory components differ from bacterial divisomes.
- **Cdv system (ESCRT-III)** in Crenarchaeota such as *Sulfolobus*: CdvA binds DNA and membrane, **CdvB** (and paralogs CdvB1/CdvB2) is an ESCRT-III homolog that forms the contractile ring, and **CdvC** is a Vps4-like AAA+ ATPase. Controlled proteasome-mediated degradation of CdvB is part of the final constriction and abscission steps.
- **Cell cycle**: *Sulfolobus* shows a cell cycle with distinct G1, S, and G2 phases, with a short G1 and prolonged G2 and a defined segregation process, in contrast to the continuous replication of fast-growing bacteria.
- Genome segregation systems in archaea include SegAB (*Sulfolobus*) and ParA-like systems; the details are less established than those of bacteria. [Inference: the diversity of archaeal segregation mechanisms is probably under-sampled.]

---

### Motility and Appendages

| Structure | Features |
| --- | --- |
| **Archaellum** | A rotary motility structure powered by ATP hydrolysis (via the ATPase FlaI) and built from subunits called archaellins (FlaB). Archaellins are processed by a preflagellin peptidase (related to type IV pilin peptidase, PibD/FlaK). The filament is thinner (about 10–14 nm) than a bacterial flagellum (about 20 nm), and it is homologous to bacterial type IV pili rather than to the bacterial flagellum. |
| **Type IV–like pili** | Adhesion, surface sensing, biofilm formation, DNA uptake in some species |
| **Chemotaxis** | Archaeal chemotaxis systems resemble bacterial CheA/CheY histidine-kinase signaling, and Che proteins control archaellum rotation direction. |
| **Hami** | Grappling-hook-like surface appendages of the SM1 Euryarchaeon, used for attachment |
| **Cannulae** | Hollow tubes of *Pyrodictium* linking cells in a network |
| **Gas vesicles** | Protein-walled gas-filled structures in some haloarchaea that provide buoyancy |
| **Membrane vesicles and nanotubes** | Extracellular vesicles and tubes have been seen in several archaea and may carry DNA or proteins |

---

### Metabolism and Energy Conservation

- **Methanogenesis**: Exclusive to certain Euryarchaeota (and some relatives). Archaea reduce CO₂ (hydrogenotrophic), acetate (acetoclastic), or methylated compounds (methylotrophic) to methane using unique cofactors: methanofuran, tetrahydromethanopterin (H₄MPT), coenzyme M, coenzyme F₄₂₀, and coenzyme B. The terminal step is catalyzed by **methyl-coenzyme M reductase** with the nickel cofactor F₄₃₀. The key net reaction for hydrogenotrophic methanogens is:

$$\text{CO}_2 + 4\,\text{H}_2 \rightarrow \text{CH}_4 + 2\,\text{H}_2\text{O}$$

- **Anaerobic methane oxidation (ANME)**: Related archaea reverse the pathway, often in syntrophy with sulfate-reducing bacteria.
- **Ammonia oxidation**: Thaumarchaeota (Nitrososphaeria) oxidize ammonia to nitrite, with high-affinity enzymes suited to low ammonia, and use the 3-hydroxypropionate/4-hydroxybutyrate carbon fixation cycle.
- **Halophilic phototrophy** without chlorophyll: **Bacteriorhodopsin** is a light-driven proton pump, and **halorhodopsin** pumps chloride inward. Retinal is the chromophore; the proton gradient drives ATP synthesis. Sensory rhodopsins mediate phototaxis.
- **Sulfur metabolism and thermophily**: Many hyperthermophiles use sulfur or sulfate as an electron acceptor, fermentation, or lithoautotrophy with hydrogen and sulfur compounds.
- **Modified glycolytic pathways**: Archaea use modified Embden–Meyerhof and Entner–Doudoroff pathways with unusual enzymes (for example, ADP-dependent glucokinase in *Pyrococcus*, and a nonphosphorylated ED variant in some halophiles and Sulfolobales).
- **ATP synthase**: The archaeal **A-type (A₁A₀) ATP synthase** is structurally related to the eukaryotic vacuolar V-type ATPase and differs from the bacterial F₁F₀ enzyme, although all use ion-driven rotary catalysis.

---

### Adaptations to Extreme Conditions

| Condition | Adaptations (examples) |
| --- | --- |
| **High temperature (hyperthermophiles, up to about 110–122 °C reported)** | Tetraether monolayers with cyclopentane rings; reverse gyrase that introduces positive supercoils; Sul7d/Alba DNA-binding proteins; thermostable proteins with extra ion pairs and compact cores; compatible solutes such as di-myo-inositol phosphate (DIP) and cyclic 2,3-diphosphoglycerate |
| **High salt (extreme halophiles)** | "Salt-in" strategy: accumulate molar K⁺ and Cl⁻ internally; proteins are highly acidic, with excess aspartate and glutamate, and remain soluble and active at high salt; S-layer stabilization by salt |
| **Low pH (acidophiles)** | Tetraether membranes restrict proton leak; proton pumping; robust cytoplasmic pH homeostasis (internal pH near neutral); acid-stable surface proteins |
| **High pH (alkaliphiles)** | Cell envelope features such as acidic polymers and Na⁺/H⁺ antiporters |
| **Anaerobiosis** | Oxygen-sensitive enzymes; unique cofactors and radical chemistry |
| **Low temperature (psychrophiles)** | Cold-active enzymes and membranes with flexible lipids; less well characterized than bacterial counterparts |

The upper temperature limit of life is an active research question, and reported record values are subject to revision.

---

### Archaeal Features Compared with Bacteria and Eukaryotes

| Feature | Archaea | Bacteria | Eukarya |
| --- | --- | --- | --- |
| Nucleus | Absent | Absent | Present |
| Membrane-bound organelles | Absent | Generally absent | Present |
| Cell wall | S-layer, pseudomurein, others; no true peptidoglycan | Peptidoglycan (most) | Cellulose, chitin, or none |
| Membrane lipids | Ether-linked isoprenoids (G1P) | Ester-linked fatty acids (G3P) | Ester-linked fatty acids (G3P) |
| Chromosome | Typically circular, often multiple origins | Typically circular, single origin | Linear, multiple |
| Histones | Present in many | Generally absent | Present |
| RNA polymerase | Multi-subunit, Pol II-like | Multi-subunit, simpler | Pol I, II, III |
| Initiator amino acid | Methionine | Formylmethionine | Methionine |
| Introns | Rare | Rare | Common |
| Antibiotic sensitivity | Insensitive to many bacterial antibiotics | Sensitive to many | Varies |
| Methanogenesis | Yes | No | No |
| Chlorophyll-based photosynthesis | No | Yes (some) | Yes (some, through endosymbiosis) |

---

### Study Methods

- **Cultivation**: Many archaea require anaerobic, high-temperature, or high-salt media and slow growth; the majority of archaeal diversity is uncultured.
- **Culture-independent methods**: 16S rRNA amplicon sequencing (with archaea-compatible primers), metagenomics, and single-cell genomics reveal uncultured lineages (for example Asgard and DPANN).
- **Lipid biomarkers**: Analysis of intact polar lipids and GDGTs to detect archaea and track environmental conditions.
- **Cryo-electron microscopy and cryo-electron tomography**: Reveal S-layer structure, archaellum architecture, and cell shape.
- **Genetic tools**: Model systems such as *Haloferax volcanii*, *Sulfolobus acidocaldarius*, *Methanococcus maripaludis*, and *Thermococcus kodakarensis* have developed genetic systems. CRISPR-based tools are available for some species.

---

### Common Misconceptions

- **"Archaea are all extremophiles."** Many live in moderate environments (marine plankton, soils, the gut), and Thaumarchaeota are among the most abundant organisms in the oceans.
- **"Archaea are just a type of bacteria."** They are a separate domain, with distinct lipids, walls, and information-processing machinery.
- **"Archaeal cells have no cell walls."** Most have S-layers or other wall polymers; only some (like *Thermoplasma*) lack a defined wall.
- **"Ether lipids are unique to Archaea."** Some bacteria also make ether-linked lipids; what is distinctive is the combination of ether linkage, isoprenoid chains, and G1P stereochemistry.
- **"The archaellum is a flagellum."** It is functionally analogous to the bacterial flagellum but evolutionarily related to type IV pili.
- **"Archaea cause human disease."** No archaeal pathogen is firmly established; some are correlated with conditions such as periodontal disease or gut dysbiosis, but causality is unresolved. [Unverified: causal roles of specific archaea in human disease.]

---

**Example**

Classify an unknown isolate using the following observations, and predict its likely biology.

| Observation | Result |
| --- | --- |
| Cell shape | Irregular lobed coccus |
| Growth conditions | 80 °C, pH 2.5, aerobic, sulfur-rich hot spring |
| Cell wall | S-layer, no peptidoglycan |
| Membrane lipids | Tetraether lipids with cyclopentane rings |
| Antibiotic sensitivity | Resistant to penicillin and lysozyme |
| Cell division | Needs ESCRT-III homolog (CdvB) |

**Interpretation**: These observations are consistent with a thermoacidophilic crenarchaeon (Thermoproteota, order Sulfolobales, comparable to *Sulfolobus*). Tetraether monolayers explain stability at 80 °C and pH 2.5, the S-layer replaces peptidoglycan as the cell envelope (explaining resistance to penicillin and lysozyme), and Cdv/ESCRT-III-based division is characteristic of Crenarchaeota. Final classification would require 16S rRNA or genome-based phylogeny.

---

**Conclusion**

Archaeal cells combine a bacteria-like prokaryotic body plan with unique lipid chemistry (ether-linked, isoprenoid, G1P), distinctive cell envelopes (S-layers and non-peptidoglycan walls), and eukaryote-like machinery for DNA replication, transcription, and translation initiation. Their structural innovations (tetraether monolayers, archaella, Cdv-based division, A-type ATP synthases) and metabolic specializations (methanogenesis, ammonia oxidation, rhodopsin-based phototrophy) support life from boiling springs to ocean plankton. Because details vary across lineages and taxonomy is evolving, features should be described for specific groups rather than for "archaea" as a whole.

**Related Topics**

- Archaeal membrane lipid biosynthesis and the lipid divide
- S-layer structure and glycosylation
- Archaeal chromatin, histones, and DNA replication
- Archaeal transcription and translation machinery
- Archaellum structure and chemotaxis
- Cdv/ESCRT-III and FtsZ-based archaeal cell division
- Methanogenesis and anaerobic methane oxidation
- Thaumarchaeota and the global nitrogen cycle
- Extremophile adaptations: thermophily, halophily, acidophily
- Asgard archaea and the origin of eukaryotes
- DPANN archaea and symbiotic lifestyles
- Archaeal viruses and CRISPR systems