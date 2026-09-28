## Organelle Biogenesis and Inheritance


### Overview

Organelle biogenesis refers to the mechanisms by which cells generate new organelles — whether by growth and division of pre-existing organelles, de novo synthesis from other membrane sources, or a combination of both. Organelle inheritance refers to how these organelles are partitioned between daughter cells during division, ensuring that no daughter cell is born without essential compartments. These two processes are tightly linked: an organelle's biogenesis mode fundamentally constrains how it must be inherited, and cells have evolved distinct strategies depending on whether an organelle carries its own genome (semi-autonomous organelles) or is entirely dependent on nuclear-encoded, ER-derived machinery.

### Two Fundamental Biogenesis Strategies

**Key Points**

- **Semi-autonomous organelle biogenesis** (mitochondria, chloroplasts/plastids): these organelles contain their own genome and translation machinery, and propagate primarily by **growth and division of pre-existing organelles**, never fully de novo. This principle, formalized as **Palade's dictum** ("omnis cellula e cellula" applied at the organelle level — "membrana e membrana"), reflects their evolutionary origin via endosymbiosis and means a cell cannot manufacture a mitochondrion or chloroplast from scratch if it loses all copies
- **Endomembrane system biogenesis** (ER, Golgi, lysosomes, peroxisomes, vacuoles): these organelles lack their own genome; all their proteins are nuclear-encoded and synthesized on cytosolic or ER-bound ribosomes. They form and maintain themselves through a combination of continuous membrane flow from the ER, vesicular budding/fusion, and (for some) division of pre-existing structures, giving them more biogenesis flexibility, including partial de novo formation capacity in some cases (e.g., peroxisomes, as covered separately)

```mermaid
flowchart TD
    A[Organelle Biogenesis Strategies] --> B[Semi-autonomous<br/>own genome + ribosomes]
    A --> C[Endomembrane-derived<br/>fully nuclear-encoded]
    B --> D[Mitochondria]
    B --> E[Chloroplasts/plastids]
    B --> F[Propagate ONLY by growth + division<br/>of pre-existing organelle]
    C --> G[ER, Golgi, lysosomes,<br/>peroxisomes, vacuoles]
    C --> H[ER-derived membrane flow +<br/>vesicular budding/fusion +<br/>partial de novo capacity]
```

### Mitochondrial Biogenesis

**Key Points**

- New mitochondria arise exclusively by fission of pre-existing mitochondria, mediated by the dynamin-related GTPase **DRP1**, recruited to constriction sites that are pre-marked by ER tubule wrapping (an ER–mitochondria contact site function)
- Mitochondrial mass and network remodeling are controlled by a continuous balance of **fission** (DRP1-mediated) and **fusion** (mediated by outer membrane fusogens MFN1/MFN2 and inner membrane fusogen OPA1), rather than fission alone dictating organelle number
- **Biogenesis is coordinated, not autonomous**: mitochondrial DNA (mtDNA) encodes only a small fraction of mitochondrial proteins (13 proteins in humans, all core oxidative phosphorylation subunits); the vast majority (>1,000 proteins) are nuclear-encoded, synthesized in the cytosol, and imported via the **TOM/TIM translocon system**, meaning mitochondrial growth is fundamentally dependent on coordinated nuclear and mitochondrial gene expression
- The master transcriptional regulator **PGC-1α** coordinates this nuclear-mitochondrial biogenesis program, activating nuclear respiratory factors (NRF-1, NRF-2) that in turn upregulate **TFAM** (mitochondrial transcription factor A), which drives mtDNA replication and transcription — linking cellular energy demand (e.g., exercise, cold exposure) to increased mitochondrial biogenesis
- mtDNA replicates independently of the nuclear cell cycle and independently of mitochondrial fission timing, meaning mtDNA copy number per organelle is not fixed and mitochondrial division does not require prior mtDNA replication in strict lockstep

### Mitochondrial Inheritance and Uniparental Transmission

**Key Points**

- In most animals, mitochondria (and mtDNA) are inherited **strictly maternally**: sperm mitochondria are actively eliminated after fertilization via ubiquitin-mediated proteasomal and autophagic degradation (mitophagy) of paternal mitochondria, though the precise degree and universality of this elimination mechanism varies somewhat across species
- This uniparental inheritance pattern underlies the widespread use of mtDNA in population genetics and phylogenetic tracing of maternal lineages
- Within a single cell, mitochondria are partitioned between daughter cells during mitosis largely by stochastic/passive segregation of the mitochondrial population (aided by cytoskeletal tethering and distribution mechanisms that prevent asymmetric depletion), rather than by an active, chromosome-like segregation apparatus
- **Heteroplasmy**: cells and individuals can carry a mixture of mutant and wild-type mtDNA molecules simultaneously; the proportion can drift between generations and between cell lineages during development, and mitochondrial disease severity is often correlated with the fraction of mutant mtDNA exceeding a threshold

### Chloroplast/Plastid Biogenesis and Inheritance

**Key Points**

- Plastids divide by binary fission using the FtsZ-ring/plastid-dividing-ring machinery (covered in detail under Chloroplasts), a mechanism directly homologous to bacterial cell division, reflecting cyanobacterial ancestry
- All plastid types (chloroplast, chromoplast, amyloplast, etc.) derive developmentally from a common **proplastid** pool present in meristematic cells, meaning plastid "biogenesis" in a differentiated cell is largely plastid *differentiation and division* rather than creation from an undifferentiated precursor pool each time
- Plastid inheritance patterns are more variable across plant species than mitochondrial inheritance: many angiosperms show **maternal plastid inheritance** (plastids excluded from generative/sperm cells during pollen development), but a substantial number of species exhibit **biparental** plastid inheritance, and some show paternal-only inheritance — a taxonomically variable pattern [Unverified] the precise mechanistic basis of which differs across the specific exclusion or dilution mechanisms characterized in different plant lineages

### Peroxisome Biogenesis (Dual-Pathway Model)

**Key Points**

- Peroxisomes represent an important exception to the strict semi-autonomous/endomembrane dichotomy: they have **no genome of their own** yet can form partially **de novo**
- **Growth and division pathway**: existing peroxisomes elongate (mediated by PEX11 family proteins) and divide via fission, using the dynamin-related protein DRP1/DLP1 — mechanistically parallel to mitochondrial fission, sharing some of the same fission GTPase machinery
- **De novo pathway**: peroxisomal membrane proteins can be synthesized and inserted directly into the ER, forming pre-peroxisomal vesicles that bud off, subsequently fuse with each other, and mature by import of matrix proteins (via the PTS1/PTS2-PEX5/PEX7 system) to become functional peroxisomes — demonstrated experimentally in yeast and mammalian cells lacking any pre-existing peroxisomes (e.g., in PEX-deficient cell models that regain peroxisomes upon reintroduction of missing PEX genes)
- [Inference] This dual capacity is generally interpreted as evidence that peroxisomes occupy an intermediate evolutionary/mechanistic position — genetically fully dependent on the nucleus like endomembrane organelles, but retaining an organelle-autonomous division capacity reminiscent of semi-autonomous organelles

```mermaid
flowchart TD
    A[Peroxisome Biogenesis] --> B[Growth & Division Pathway]
    A --> C[De Novo Pathway]
    B --> D[Existing peroxisome elongates<br/>PEX11-mediated]
    D --> E[Fission via DRP1/DLP1]
    C --> F[PMPs inserted into ER]
    F --> G[Pre-peroxisomal vesicle buds from ER]
    G --> H[Vesicle fusion + matrix protein import<br/>via PEX5/PEX7-PTS1/PTS2]
    E --> I[Mature Peroxisome Population]
    H --> I
```

### Endoplasmic Reticulum and Golgi Biogenesis

**Key Points**

- The ER is continuous with the nuclear envelope outer membrane and expands by direct lipid synthesis within its own membrane (the ER is itself a major site of phospholipid biosynthesis) coupled with insertion of newly translated integral membrane and secretory proteins
- During mitosis in animal cells (open mitosis), the nuclear envelope and much of the ER fragment and are inherited by both daughter cells through direct partitioning of the continuous ER network combined with random/diffusive distribution, rather than by a dedicated segregation mechanism
- Golgi biogenesis remains debated between two long-standing models: the **vesicular shuttle/de novo model** (Golgi cisternae reform from ER-derived vesicles each cycle, particularly relevant during mitotic Golgi fragmentation and reassembly) versus the **cisternal maturation model** (existing cisternae progressively mature and move forward through the stack) — most current evidence favors cisternal maturation as the primary steady-state transport mechanism, though the Golgi does undergo characteristic fragmentation and vesiculation during mitosis, requiring reassembly (via GRASP65/55 and other tethering factors) in each daughter cell after division
- Because the ER can template new Golgi membrane, the Golgi is not strictly obligated to derive materially from a pre-existing Golgi in the same absolute sense as mitochondria are obligated to derive from pre-existing mitochondria — cells depleted of Golgi structure by experimental disruption can reform Golgi stacks from ER-derived membrane

### Lysosome and Vacuole Biogenesis Recap (Contact With Broader Framework)

**Key Points**

- Lysosomes form continuously through convergence of the biosynthetic pathway (ER → Golgi → mannose-6-phosphate-tagged vesicles) and the endocytic/autophagic pathway (late endosome maturation), rather than by division of pre-existing lysosomes as a primary mechanism — though lysosome populations can also undergo fission events (lysosome reformation from autolysosomes, a process termed autophagic lysosome reformation, ALR) to regenerate a lysosome pool following extensive autophagic fusion
- Plant vacuoles are inherited through direct partitioning of the large central vacuole during cytokinesis, coordinated with cell plate formation; smaller pre-vacuolar compartments are also distributed via the standard endomembrane inheritance logic

### Organelle Partitioning During Cell Division: General Mechanisms

**Key Points**

- Because most organelles (other than the single nucleus and centrosome/centriole pair) exist as multiple copies per cell, faithful inheritance generally relies on **stochastic partitioning of a sufficiently large population**, rather than an active, chromosome-segregation-like apparatus — a cell with hundreds of mitochondria or a fragmented ER/Golgi network distributed throughout the cytoplasm will, on average, pass a functional complement to each daughter simply through even cytoplasmic distribution before cytokinesis
- Cytoskeletal elements (actin and microtubule networks, along with motor proteins) actively distribute organelles throughout the cytoplasm prior to division, reducing the risk of stochastic asymmetric loss, rather than leaving inheritance to pure diffusion
- The single-copy nucleus and centrosome are exceptions requiring dedicated, high-fidelity segregation machinery (the mitotic spindle for chromosomes; centriole duplication and separation for centrosomes) precisely because they cannot rely on population-level averaging the way multi-copy organelles can
- [Inference] This distinction — single-copy organelles requiring dedicated segregation machinery versus multi-copy organelles relying on statistical partitioning — is a recurring organizing principle used to explain why cell biology invests disproportionate molecular machinery in chromosome and centrosome segregation specifically

### Related Topics

- Mitochondrial dynamics: fission/fusion balance and mitophagy
- Endosymbiotic theory and organelle genome reduction
- ER–organelle contact sites and division-site marking
- Cell cycle regulation and cytokinesis mechanics
- Mitochondrial disease and heteroplasmy threshold effects
- Golgi apparatus structure and cisternal maturation model
- Peroxisome biogenesis disorders (Zellweger spectrum)
- Cytoskeletal motor proteins and organelle transport