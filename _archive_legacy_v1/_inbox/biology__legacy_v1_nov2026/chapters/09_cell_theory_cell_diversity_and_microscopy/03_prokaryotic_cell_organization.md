## Prokaryotic Cell Organization


### Overview

**Prokaryotic cells** are cells that lack a membrane-bound nucleus and lack most membrane-bound organelles. They comprise two domains of life: **Bacteria** and **Archaea**. The term "prokaryote" (Greek *pro*, before; *karyon*, kernel) is a descriptive grouping rather than a single evolutionary lineage, because Bacteria and Archaea are separate domains. Despite their structural simplicity, prokaryotes are highly organized: their DNA, proteins and metabolic reactions are spatially arranged by mechanisms that do not rely on a nuclear envelope.

**Key Points**

- Prokaryotic cells are typically small (about 0.2–10 µm), with a high surface area to volume ratio that supports rapid exchange and growth.
- The genetic material is concentrated in a region called the **nucleoid**, not enclosed by a membrane.
- Ribosomes are smaller (70S) than the cytosolic ribosomes of eukaryotes (80S).
- Most bacteria have a **cell wall**, and many have a capsule, flagella, pili and plasmids.
- Prokaryotes have a **cytoskeleton** (homologs of actin, tubulin and intermediate filaments) and some contain protein-bound or lipid-bound **microcompartments**, so "no organelles" is an oversimplification.
- Bacteria and Archaea differ in membrane lipids, cell wall chemistry, ribosomal RNA and several molecular machines.

### Overall Architecture

```mermaid
flowchart TD
    A["Prokaryotic cell"] --> B["Cell envelope"]
    A --> C["Cytoplasm"]
    A --> D["Appendages"]
    B --> B1["Capsule or slime layer"]
    B --> B2["Cell wall: peptidoglycan, outer membrane, S-layer, or pseudomurein"]
    B --> B3["Plasma membrane"]
    C --> C1["Nucleoid with chromosome"]
    C --> C2["Plasmids"]
    C --> C3["70S ribosomes"]
    C --> C4["Inclusions and storage granules"]
    C --> C5["Microcompartments and magnetosomes"]
    C --> C6["Cytoskeletal proteins"]
    D --> D1["Flagella or archaella"]
    D --> D2["Pili and fimbriae"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1f2937">Generalized Bacterial Cell (svg_diagram)</text>
<ellipse cx="330" cy="205" rx="250" ry="130" fill="#fef3c7" stroke="#b45309" stroke-width="3" />
<text x="330" y="90" text-anchor="middle" font-size="11" fill="#92400e">Capsule</text>
<ellipse cx="330" cy="205" rx="238" ry="118" fill="#fde68a" stroke="#92400e" stroke-width="4" />
<ellipse cx="330" cy="205" rx="228" ry="108" fill="#d1fae5" stroke="#047857" stroke-width="2" />
<ellipse cx="330" cy="205" rx="220" ry="100" fill="#ecfeff" stroke="#0e7490" stroke-width="2" />
<ellipse cx="320" cy="205" rx="85" ry="48" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" stroke-dasharray="5 3" />
<path d="M265 205 C285 170 300 240 320 205 C340 170 355 240 375 205" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<circle cx="440" cy="170" r="14" fill="none" stroke="#7c3aed" stroke-width="2" />
<circle cx="445" cy="235" r="11" fill="none" stroke="#7c3aed" stroke-width="2" />
<circle cx="200" cy="165" r="4" fill="#dc2626" /><circle cx="215" cy="180" r="4" fill="#dc2626" />
<circle cx="190" cy="215" r="4" fill="#dc2626" /><circle cx="215" cy="245" r="4" fill="#dc2626" />
<circle cx="240" cy="150" r="4" fill="#dc2626" /><circle cx="410" cy="215" r="4" fill="#dc2626" />
<circle cx="395" cy="135" r="4" fill="#dc2626" /><circle cx="270" cy="265" r="4" fill="#dc2626" />
<rect x="380" y="250" width="22" height="16" fill="#f59e0b" stroke="#b45309" />
<path d="M580 205 C610 170 640 240 670 205 C700 170 720 225 745 205" fill="none" stroke="#374151" stroke-width="3" />
<line x1="75" y1="150" x2="40" y2="130" stroke="#374151" stroke-width="1.5" />
<line x1="75" y1="180" x2="38" y2="172" stroke="#374151" stroke-width="1.5" />
<line x1="75" y1="235" x2="40" y2="250" stroke="#374151" stroke-width="1.5" />
<g font-size="11" fill="#111827">
<text x="320" y="209" text-anchor="middle">Nucleoid</text>
<text x="445" y="152" text-anchor="middle">Plasmid</text>
<text x="205" y="280" text-anchor="middle">70S ribosomes</text>
<text x="392" y="282" text-anchor="middle">Storage granule</text>
<text x="660" y="190" text-anchor="middle">Flagellum</text>
<text x="25" y="124" text-anchor="start">Pili</text>
</g>
<g font-size="11" fill="#374151">
<text x="610" y="270" text-anchor="start">Envelope layers, outside in:</text>
<text x="610" y="286" text-anchor="start">Capsule, cell wall, plasma</text>
<text x="610" y="302" text-anchor="start">membrane, cytoplasm</text>
</g>
</svg>

### Size and Shape

| Feature | Typical prokaryotes | Typical eukaryotes |
| --- | --- | --- |
| Diameter | About 0.2–5 µm (many bacteria 1–2 µm) | About 10–100 µm |
| Volume | About 1 µm³ for *E. coli*-scale cells | Often 1000–10,000 µm³ or more |
| Surface area to volume ratio | High | Lower |

Size extremes exist. *Mycoplasma* species are among the smallest free-living cells (about 0.2–0.3 µm), while *Thiomargarita magnifica* reaches the centimeter scale (reported in 2022).

#### Common Morphologies

| Shape | Term | Examples |
| --- | --- | --- |
| Spherical | Coccus | *Staphylococcus*, *Streptococcus* |
| Rod | Bacillus | *Escherichia coli*, *Bacillus subtilis* |
| Curved rod | Vibrio | *Vibrio cholerae* |
| Spiral | Spirillum (rigid), spirochete (flexible) | *Treponema pallidum*, *Borrelia burgdorferi* |
| Filamentous or branching | Filament | *Streptomyces*, cyanobacterial filaments |
| Pleomorphic or other | Variable | *Mycoplasma*, *Haloquadratum* (flat square archaeon) |

**Arrangements** arise from division planes and cell adhesion: diplococci (pairs), streptococci (chains), staphylococci (irregular clusters), tetrads and sarcinae (cubes of eight). Shape is maintained by the cell wall and by cytoskeletal proteins such as MreB.

### Cell Envelope

The **cell envelope** is the multilayered boundary comprising the plasma membrane, the cell wall (in most species) and, where present, an outer membrane and capsule.

#### Plasma Membrane

- Bacterial membranes are a phospholipid bilayer with embedded proteins, containing **ester-linked** fatty acid chains. Many bacteria use hopanoids (sterol-like molecules) for membrane stability. Most bacterial membranes lack cholesterol.
- Archaeal membranes use **ether-linked** isoprenoid chains attached to glycerol-1-phosphate. Some archaea form **tetraether monolayers** that span the membrane, which is associated with stability at extreme temperature and acidity.
- The membrane carries out functions that eukaryotes allocate to organelles:
  - Selective transport (channels, permeases, ABC transporters) and maintenance of the **proton motive force**.
  - ATP synthesis through the electron transport chain and ATP synthase (in respiratory species).
  - Photosynthesis in some groups (photosynthetic membranes or thylakoids in cyanobacteria).
  - Protein secretion, lipid synthesis, and attachment sites for the chromosome during division.

The proton motive force is the sum of an electrical and a chemical gradient across the membrane:

$$\Delta p = \Delta\psi - \frac{2.303\,RT}{F}\,\Delta\text{pH}$$

where $\Delta\psi$ is the membrane potential, $R$ is the gas constant, $T$ is temperature, and $F$ is the Faraday constant. At 25 °C, the factor $\frac{2.303RT}{F}$ is about 59 mV per pH unit.

#### Cell Wall

The cell wall resists internal turgor pressure (osmotic pressure) and maintains shape. Most bacteria have a wall of **peptidoglycan** (murein), a polymer of alternating N-acetylglucosamine (NAG) and N-acetylmuramic acid (NAM) sugars cross-linked by short peptides.

| Feature | Gram-positive bacteria | Gram-negative bacteria |
| --- | --- | --- |
| Peptidoglycan layer | Thick (about 20–80 nm), multilayered | Thin (a few nm), often one or a few layers |
| Outer membrane | Absent | Present |
| Teichoic and lipoteichoic acids | Present | Absent |
| Lipopolysaccharide (LPS) | Absent | Present in outer leaflet of outer membrane |
| Periplasmic space | Narrow | Well-defined, contains enzymes and binding proteins |
| Gram stain result | Purple (retains crystal violet) | Pink or red (counterstain safranin) |
| Sensitivity to penicillin | Often high | Often lower because of the outer membrane barrier |
| Examples | *Staphylococcus aureus*, *Bacillus* | *E. coli*, *Pseudomonas aeruginosa* |

**Details:**

- **Porins** in the outer membrane form water-filled channels that allow small hydrophilic molecules to pass.
- **LPS** has a lipid A portion (endotoxin activity) anchoring it to the membrane.
- **Acid-fast bacteria** (*Mycobacterium*) have mycolic acids in the wall, which gives a waxy, impermeable envelope.
- **Mycoplasma** lack a cell wall and are therefore resistant to wall-targeting antibiotics.
- **Archaeal walls** do not contain peptidoglycan. They may contain **pseudomurein** (in some methanogens), polysaccharides or glycoproteins, and many have a protein **S-layer** as the only wall component.
- **S-layers** are crystalline arrays of protein or glycoprotein found in many bacteria and most archaea.

**Gram stain procedure (steps):**

1. Apply crystal violet to a heat-fixed smear.
2. Add iodine (mordant) to form a crystal violet-iodine complex.
3. Decolorize with alcohol or acetone.
4. Counterstain with safranin.

**Example (interpretation):** A purple rod after staining indicates a Gram-positive bacillus, such as *Bacillus subtilis*. A pink rod indicates a Gram-negative bacillus, such as *E. coli*.

The Gram stain is a differential technique based on wall structure and is not a measure of phylogeny.

#### Antibiotic Targets in the Envelope

- **Beta-lactams** (penicillins, cephalosporins) inhibit the transpeptidases that cross-link peptidoglycan, weakening the wall.
- **Vancomycin** binds the D-Ala-D-Ala terminus of peptidoglycan precursors.
- **Polymyxins** disrupt the outer membrane of Gram-negative bacteria.
- **Lysozyme** (in tears, saliva) cleaves the glycosidic bond between NAG and NAM.

Behavior and susceptibility vary by species, strain and resistance mechanisms.

#### Capsule and Slime Layer

| Structure | Description | Functions |
| --- | --- | --- |
| **Capsule** | Well-organized, firmly attached polysaccharide (sometimes polypeptide) layer | Evades phagocytosis, resists desiccation, aids attachment |
| **Slime layer** | Loosely attached, less organized layer | Adhesion, protection |
| **Glycocalyx** | General term for the polysaccharide-rich coating | Biofilm formation and adhesion |

Examples: *Streptococcus pneumoniae* is virulent largely because of its capsule, and *Bacillus anthracis* has a poly-D-glutamic acid capsule.

### Genetic Material

#### Nucleoid

- The **nucleoid** is an irregular region of the cytoplasm that contains the chromosome. It has no nuclear envelope.
- Most bacteria have a **single circular chromosome** (for example, *E. coli* has about 4.6 Mb, encoding roughly 4,300 genes). Exceptions include linear chromosomes (*Borrelia*, *Streptomyces*) and multiple chromosomes (*Vibrio cholerae* has two).
- The chromosome is compacted about 1000-fold by **supercoiling** (introduced by DNA gyrase and topoisomerases) and by **nucleoid-associated proteins** (HU, H-NS, IHF, Fis). Bacteria do not use eukaryotic histones, whereas many archaea have histone-like proteins and form nucleosome-like structures.
- The chromosome is organized into macrodomains, and replication, segregation and transcription are spatially coordinated.

**Replication** begins at a single origin (*oriC*) in bacteria and proceeds bidirectionally to a terminus. Many archaea use multiple origins.

For a fast-growing bacterium such as *E. coli*, the replication time of the chromosome (about 40 minutes under typical lab conditions) can exceed the doubling time (about 20 minutes in rich medium). This is possible because of **multifork replication**: new rounds begin before the previous round has finished, so a newborn cell can inherit a partly replicated chromosome.

#### Plasmids

- **Plasmids** are small, usually circular, extrachromosomal DNA molecules that replicate independently.
- They often carry accessory genes: antibiotic resistance, virulence factors, metabolic pathways, or conjugation machinery (the F plasmid).
- They are transferred horizontally by **conjugation** and are widely used in molecular biology as cloning vectors.

#### Gene Organization and Expression

- Genes with related functions are frequently grouped in **operons** (such as the *lac* operon) and transcribed as a single polycistronic mRNA.
- Transcription and translation are **coupled**: ribosomes begin translating an mRNA while it is still being transcribed, because there is no nuclear boundary.
- Prokaryotic mRNA generally lacks introns (introns are rare in bacteria and occur in some archaea) and has a short half-life, often minutes.
- Bacterial **RNA polymerase** requires a **sigma factor** for promoter recognition. Archaeal transcription machinery resembles a simplified version of the eukaryotic one.

### Cytoplasm and Internal Structures

#### Ribosomes

- Prokaryotic ribosomes are **70S** (sedimentation coefficient), composed of a **30S** small subunit (16S rRNA plus proteins) and a **50S** large subunit (23S and 5S rRNA plus proteins).
- Svedberg units are not additive, because they depend on shape and mass: $30\text{S}+50\text{S}\rightarrow70\text{S}$.
- Several antibiotics selectively target bacterial ribosomes: aminoglycosides and tetracyclines (30S), macrolides, chloramphenicol and lincosamides (50S).
- The 16S rRNA gene is widely used as a marker for bacterial and archaeal classification and identification.

#### Cytoskeleton

| Protein | Eukaryotic analog | Function in prokaryotes |
| --- | --- | --- |
| **FtsZ** | Tubulin | Forms the Z-ring at the division site, recruits division proteins (divisome) |
| **MreB** | Actin | Directs cell wall synthesis and maintains rod shape |
| **ParM** | Actin | Segregates plasmids |
| **Crescentin** | Intermediate filaments | Maintains the curved shape in *Caulobacter crescentus* |

#### Inclusion Bodies and Storage Granules

| Inclusion | Contents | Role |
| --- | --- | --- |
| **Glycogen granules** | Glycogen | Carbon and energy reserve |
| **Polyhydroxyalkanoates (PHA, PHB)** | Lipid-like polyester | Carbon reserve |
| **Polyphosphate (volutin) granules** | Inorganic phosphate polymer | Phosphate and energy storage |
| **Sulfur globules** | Elemental sulfur | Energy or electron source in sulfur-oxidizing bacteria |
| **Gas vesicles** | Protein-bounded gas-filled structures | Buoyancy regulation in aquatic species |
| **Magnetosomes** | Magnetite or greigite crystals within membrane vesicles | Magnetic orientation (magnetotaxis) |

#### Microcompartments and Specialized Structures

Prokaryotes can enclose enzymes without a lipid bilayer:

- **Carboxysomes** are protein-shell compartments in cyanobacteria and some chemoautotrophs that concentrate Rubisco and carbonic anhydrase, increasing the local CO₂ concentration for carbon fixation.
- **Bacterial microcompartments** (for example, propanediol utilization) are protein-shelled structures that sequester reactions with toxic intermediates.
- **Encapsulins** are protein nanocompartments that hold cargo enzymes.
- **Anammoxosomes** in anammox bacteria (phylum Planctomycetota) are membrane-bound compartments for anaerobic ammonium oxidation. Some Planctomycetota and related groups also show internal membrane partitioning, which challenges a strict "no internal membranes" description.
- **Thylakoid membranes** in cyanobacteria host the photosynthetic apparatus, and **chlorosomes** in green sulfur bacteria are light-harvesting structures.

### External Appendages

#### Flagella

**Bacterial flagella** are rotary motors made of three parts:

1. **Filament** (helical flagellin polymer).
2. **Hook** (flexible joint).
3. **Basal body** (rotor and stator embedded in the envelope), powered by the proton motive force (or sodium motive force in some species).

| Arrangement | Term | Example |
| --- | --- | --- |
| One flagellum at one pole | Monotrichous | *Vibrio cholerae* |
| Tuft at one or both poles | Lophotrichous / amphitrichous | *Pseudomonas fluorescens* (lophotrichous) |
| Flagella all over the surface | Peritrichous | *E. coli* |

**Chemotaxis:** Bacteria such as *E. coli* swim in "runs" (counterclockwise rotation bundles flagella and moves the cell forward) and "tumbles" (clockwise rotation scatters the bundle and reorients the cell). By lengthening runs when moving toward attractants, the cell biases its random walk toward favorable conditions.

**Archaella** (archaeal flagella) are structurally distinct and are evolutionarily related to type IV pili. They are driven by ATP hydrolysis rather than directly by a proton gradient.

**Axial filaments** (endoflagella) in spirochetes lie within the periplasm and rotate to produce corkscrew motion.

#### Pili and Fimbriae

| Structure | Function |
| --- | --- |
| **Fimbriae** | Short, numerous protein filaments that mediate adhesion to surfaces and host cells |
| **Conjugation (sex) pili** | Longer pili that connect donor and recipient cells during DNA transfer |
| **Type IV pili** | Enable twitching motility, adhesion, DNA uptake and biofilm formation |

### Endospores

Some Gram-positive bacteria, such as *Bacillus* and *Clostridium*, form **endospores** under nutrient starvation. An endospore is a dormant, highly resistant structure containing a copy of the chromosome, a dehydrated core with dipicolinic acid and small acid-soluble proteins (SASPs), a cortex of modified peptidoglycan and a protein coat.

- Endospores resist heat, desiccation, radiation and many chemicals, so they survive routine boiling and require sterilization methods such as autoclaving (commonly 121 °C under pressure for a validated time).
- Sporulation is not a reproductive process, since one vegetative cell produces one spore, which later germinates into one cell.

```mermaid
flowchart LR
    A["Vegetative cell, nutrients limited"] --> B["Chromosome replicates and axial filament forms"]
    B --> C["Asymmetric division: forespore and mother cell"]
    C --> D["Engulfment of forespore"]
    D --> E["Cortex and coat formation"]
    E --> F["Mother cell lyses, endospore released"]
    F --> G["Germination when conditions improve"]
    G --> A
```

### Reproduction and Genetic Exchange

#### Binary Fission

Prokaryotes divide by **binary fission**, an asexual process that produces two genetically similar daughter cells.

1. The cell elongates and the chromosome replicates from *oriC*.
2. The two chromosome copies segregate toward opposite ends of the cell.
3. **FtsZ** assembles into the Z-ring at midcell, recruiting the divisome.
4. The membrane constricts and new cell wall (septum) forms.
5. The cell divides into two daughter cells.

During exponential growth, the number of cells follows:

$$N_t=N_0\times 2^{n}\qquad n=\frac{t}{g}$$

where $N_0$ is the initial number of cells, $n$ is the number of generations, $t$ is elapsed time, and $g$ is the generation (doubling) time.

**Example:** A culture begins with $N_0=1000$ cells and has a generation time of 30 minutes. After 3 hours:

$$n=\frac{180}{30}=6\qquad N_t=1000\times 2^{6}=64{,}000\text{ cells}$$

**Output:** 64,000 cells, assuming ideal exponential growth with no lag phase or limiting conditions (real cultures vary).

The generation time can be found from two counts:

$$g=\frac{t\,\log 2}{\log N_t-\log N_0}$$

#### Horizontal Gene Transfer

| Mechanism | Description |
| --- | --- |
| **Transformation** | Uptake of free DNA from the environment by competent cells |
| **Transduction** | Transfer of DNA by a bacteriophage |
| **Conjugation** | Direct transfer of DNA (often a plasmid) through a pilus-mediated cell contact |

These processes generate genetic variation without sexual reproduction and spread traits such as antibiotic resistance.

### Bacteria vs Archaea

| Feature | Bacteria | Archaea |
| --- | --- | --- |
| Nucleus | Absent | Absent |
| Cell wall | Peptidoglycan (most) | No peptidoglycan; pseudomurein, S-layer or other |
| Membrane lipids | Ester-linked, unbranched fatty acids | Ether-linked, branched isoprenoids; some monolayers |
| Ribosomes | 70S | 70S (some features resemble eukaryotic ribosomes) |
| Histones | Absent (nucleoid proteins instead) | Present in many species |
| RNA polymerase | One simple type with sigma factor | Multi-subunit, resembling eukaryotic RNA pol II |
| Initiator amino acid | Formylmethionine | Methionine |
| Introns | Rare | Present in some genes (tRNA, rRNA, some mRNA) |
| Antibiotic sensitivity | Many bacterial-targeting antibiotics effective | Generally insensitive to many of them |
| Examples | *E. coli*, *Bacillus* | *Methanococcus*, *Halobacterium*, *Sulfolobus* |

Archaea include extremophiles such as thermophiles, halophiles and methanogens, but are also common in moderate environments such as soil, oceans and the human gut.

### Prokaryotic vs Eukaryotic Cells

| Feature | Prokaryotic | Eukaryotic |
| --- | --- | --- |
| Nucleus | No nuclear envelope; nucleoid | Membrane-bound nucleus |
| DNA | Usually single circular chromosome plus plasmids | Multiple linear chromosomes with histones |
| Organelles | No classic membrane-bound organelles (some microcompartments) | Mitochondria, ER, Golgi, lysosomes, chloroplasts (in plants and algae) |
| Ribosomes | 70S | 80S in cytosol (70S in mitochondria and chloroplasts) |
| Cell division | Binary fission | Mitosis and meiosis |
| Cytoskeleton | FtsZ, MreB, others | Microtubules, microfilaments, intermediate filaments |
| Typical size | 0.2–5 µm | 10–100 µm |
| Gene expression | Coupled transcription and translation | Transcription in nucleus, translation in cytoplasm |
| Cell wall | Peptidoglycan or other (bacteria) | Cellulose (plants), chitin (fungi), none in animals |
| Respiration site | Plasma membrane | Mitochondria |
| Origin | Earliest cells | Evolved later, with endosymbiotic organelles |

### Metabolic Diversity

Prokaryotes occupy nearly every habitat because of their metabolic range:

| Category | Energy / Carbon source | Example |
| --- | --- | --- |
| Photoautotroph | Light / CO₂ | Cyanobacteria |
| Photoheterotroph | Light / organic carbon | Purple non-sulfur bacteria |
| Chemoautotroph | Inorganic chemicals / CO₂ | Nitrifying bacteria, *Sulfolobus* |
| Chemoheterotroph | Organic compounds / organic carbon | *E. coli*, *Bacillus* |

Prokaryotes carry out key ecological processes, including nitrogen fixation, nitrification, denitrification, decomposition and methanogenesis.

### Observing Prokaryotic Cells

| Technique | Use |
| --- | --- |
| Simple and differential staining (Gram, acid-fast, endospore stains) | Shape, arrangement and wall type |
| Phase-contrast and dark-field microscopy | Live, unstained cells and motility |
| Fluorescence microscopy | Labeled structures, such as FtsZ rings and DNA (DAPI stain) |
| Electron microscopy (TEM, SEM) | Ultrastructure, pili, flagella, envelope layers |
| Cryo-electron tomography | Near-native 3D organization of envelope and machines |

### Common Misconceptions

- **"Prokaryotes are primitive and unorganized."** They have a precisely organized cytoplasm, cytoskeleton, polar localization of proteins and microcompartments.
- **"Prokaryotes have no organelles at all."** They lack membrane-bound organelles in the eukaryotic sense, but some have membrane-bound or protein-bound compartments (magnetosomes, carboxysomes, anammoxosomes).
- **"All bacteria have the same cell wall."** Gram-positive, Gram-negative, acid-fast and wall-less (*Mycoplasma*) bacteria differ significantly, and archaea lack peptidoglycan.
- **"Archaea are a type of bacteria."** They are a distinct domain.
- **"All prokaryotes have a single circular chromosome."** Linear and multiple chromosomes exist.
- **"Endospore formation is reproduction."** It is a survival mechanism that produces one dormant cell per vegetative cell.
- **"All prokaryotes are harmful."** Most are harmless or beneficial (nutrient cycling, digestion, food production).
- **"Prokaryotes divide by mitosis."** They divide by binary fission.

### Self-Check Questions

1. Name the region of a prokaryotic cell that contains the chromosome, and state whether it is membrane-bound.

   *Answer:* The nucleoid; it is not membrane-bound.
2. Why does a Gram-negative bacterium often resist penicillin better than a Gram-positive bacterium?

   *Answer:* Its outer membrane limits antibiotic access to the thin peptidoglycan layer, among other factors such as porin selectivity and efflux pumps.
3. Which cytoskeletal protein forms the ring that drives binary fission?

   *Answer:* FtsZ, the tubulin homolog.
4. A culture of 500 cells has a generation time of 20 minutes. How many cells exist after 2 hours under ideal exponential growth?

   *Answer:* $n=120/20=6$, $N=500\times2^{6}=32{,}000$ cells.
5. List two differences between bacterial and archaeal membranes.

   *Answer:* Bacterial lipids are ester-linked with unbranched fatty acids; archaeal lipids are ether-linked with branched isoprenoid chains (and may form monolayers).
6. What is the function of a carboxysome?

   *Answer:* It concentrates CO₂ around Rubisco to enhance carbon fixation.
7. Name three ways bacteria exchange genetic material.

   *Answer:* Transformation, transduction and conjugation.

**Conclusion**

Prokaryotic cells are compact, structurally sophisticated units built around a cell envelope, a nucleoid-organized genome, 70S ribosomes and a dynamic cytoskeleton. Their organization differs between Bacteria and Archaea in wall composition, membrane lipids and gene expression machinery. The absence of a nucleus and classical organelles does not imply a lack of internal order, because spatial organization is achieved through protein scaffolds, microcompartments and membrane-associated systems. Their small size, rapid division and metabolic versatility explain their ecological dominance and their central role in medicine, biotechnology and global nutrient cycles.

**Related Topics**

- Eukaryotic cell organization and organelles
- Endosymbiotic theory and the origin of mitochondria and chloroplasts
- Bacterial growth curves and quantitative microbiology
- Gram staining and bacterial classification
- Horizontal gene transfer and antibiotic resistance
- Biofilms and quorum sensing
- Archaeal biology and extremophiles
- Viruses and bacteriophages
- Microscopy techniques for observing prokaryotes