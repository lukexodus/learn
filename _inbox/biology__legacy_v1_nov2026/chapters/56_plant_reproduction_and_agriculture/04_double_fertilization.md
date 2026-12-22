## Double Fertilization


### Overview

**Double fertilization** is the defining reproductive process of flowering plants (angiosperms). Two sperm cells, delivered together by a single pollen tube, fuse with two different female gametophyte cells:

1. One sperm fuses with the **egg cell** (**syngamy**), forming the diploid **zygote**, which develops into the embryo.
2. The second sperm fuses with the **central cell** (**central cell fertilization**, sometimes called triple fusion when two polar nuclei are involved), forming the **primary endosperm nucleus**, which develops into the nutritive **endosperm**.

The process was discovered independently by **Sergei Nawaschin** (1898, in *Lilium* and *Fritillaria*) and **Léon Guignard** (1899). Double fertilization couples the initiation of the nutritive tissue to the occurrence of fertilization, so the plant invests resources in endosperm only when an embryo is formed. Related double-fertilization-like events have been reported in some gymnosperms (*Ephedra* and *Gnetum*), but in those cases the second fertilization product is typically an additional, non-nutritive embryo and not a persistent endosperm [interpretation of the evolutionary relationship to angiosperm double fertilization is debated].

**Key Points**

- Two sperm cells are required, and the **male germ unit** carries both to the embryo sac.
- The mature *Polygonum*-type embryo sac contains the egg cell, two synergids, a central cell with two polar nuclei (or one fused diploid secondary nucleus), and three antipodals.
- Typical outcomes: zygote (2n, 1 maternal + 1 paternal genome) and endosperm (3n, 2 maternal + 1 paternal genome).
- Pollen tube **guidance**, **reception**, and **gamete fusion** are controlled by peptide ligands, receptor kinases, and gamete-specific fusogens (such as HAP2/GCS1).
- Fusion of the sperm with each target cell is regulated so that **polyspermy** (more than one sperm fusing with one gamete) is blocked.
- Endosperm ploidy and parent-of-origin gene expression (**genomic imprinting**) have major consequences for seed development, hybridization barriers, and breeding.

---

### Prerequisites: The Gametophytes

Double fertilization depends on two haploid structures, each a **gametophyte** (the haploid, gamete-producing generation in the plant life cycle).

| Gametophyte | Mature structure (typical) | Gametes or relevant cells |
| --- | --- | --- |
| **Male (pollen grain, then pollen tube)** | Vegetative cell and generative cell that divides into **two sperm cells** (tricellular at shedding in *Arabidopsis*, maize, and Brassicaceae; bicellular in lily and tobacco, in which division occurs in the tube) | Two sperm cells (n each), linked to the vegetative nucleus as the **male germ unit** |
| **Female (embryo sac, *Polygonum*-type)** | 7 cells, 8 nuclei | Egg cell (n), central cell (two polar nuclei, or one diploid secondary nucleus), two synergids (n), three antipodals (n) |

The two sperm cells within a pollen grain are generally genetically identical (they derive from one mitosis of the generative cell), though they can differ in cytoplasmic content and in preference for the egg or central cell in some species [the degree of dimorphism is species-dependent and still studied].

---

### Stage-by-Stage Process

```mermaid
flowchart TD
    A["Pollen lands on compatible stigma"] --> B["Hydration and germination"]
    B --> C["Tube growth through stigma and transmitting tract"]
    C --> D["Funicular guidance toward ovule"]
    D --> E["Micropylar guidance: LURE peptides from synergids"]
    E --> F["Tube enters receptive synergid"]
    F --> G["Tube rupture: release of two sperm cells"]
    G --> H["Sperm 1 reaches egg cell"]
    G --> I["Sperm 2 reaches central cell"]
    H --> J["Plasmogamy then karyogamy: zygote (2n)"]
    I --> K["Plasmogamy then karyogamy: primary endosperm nucleus (3n typical)"]
    J --> L["Embryo development"]
    K --> M["Endosperm development"]
    F --> N["Receptive synergid degenerates"]
    J --> O["Polyspermy block and synergid persistence control"]
```

#### Stage 1: Pollen Germination and Tube Growth

After compatible pollen hydrates on the stigma, it forms a **pollen tube**, a single-cell, tip-growing extension of the vegetative cell. Tip growth depends on:

- A tip-focused **Ca²⁺** gradient and oscillating cytosolic Ca²⁺.
- Polarized secretion of cell wall material (pectin, then callose behind the tip).
- An actin cytoskeleton that directs vesicle traffic.
- **ROP GTPase** signaling and reactive oxygen species at the tip.

Tubes can grow rapidly (in some species, over 1 cm per hour in vivo) through the **transmitting tract** of the style, toward the ovary.

#### Stage 2: Guidance to the Ovule

Guidance occurs in phases:

| Phase | Region | Cues |
| --- | --- | --- |
| **Preovular (sporophytic) guidance** | Stigma, style, transmitting tract, septum | Extracellular matrix components, small molecules such as GABA gradients, pistil-derived peptides and signaling molecules |
| **Funicular guidance** | Surface of the funiculus | Ovule-derived signals directing the tube from the septum to the ovule |
| **Micropylar (gametophytic) guidance** | Near the micropyle | **LURE** peptides (cysteine-rich defensin-like peptides) secreted by the **synergids** |

**LUREs and receptors.** In *Arabidopsis*, **AtLURE1** peptides are secreted from the synergid cells and perceived by pollen tube receptor kinases, including **PRK6** (with MIK1, MIK2, and other co-receptors in the complex), **PRK3**, and **PRK8**, and by **POLLEN-SPECIFIC RECEPTOR-LIKE KINASE** relatives, to attract the tube. In *Torenia fournieri*, whose embryo sac protrudes from the ovule and is accessible for experiments, **TfLURE1** and **TfLURE2** were identified as species-specific attractants in cut-and-grow experiments, with the species specificity serving as a reproductive barrier among closely related species [specificity levels vary among species].

#### Stage 3: Pollen Tube Reception

When the tube reaches the micropyle, it enters one of the two synergids, the **receptive synergid**. The synergids contain a **filiform apparatus**, a thickened and folded wall at the micropylar end that increases membrane area for signal exchange.

The interaction depends on:

| Component | Location | Role |
| --- | --- | --- |
| **FERONIA (FER)** | Receptor-like kinase in the synergid plasma membrane, enriched at the filiform apparatus | Pollen tube reception, rupture control; generates ROS |
| **LORELEI (LRE) and LRE-like GPI-anchored proteins** | Synergid and pollen tube | Co-receptors with FER; LRE-like proteins (such as LLG2 and LLG3) function in the pollen tube |
| **RALF peptides** (such as RALF4 and RALF19 from the pollen tube) | Pollen tube | Ligands that keep the tube integrity and interact with LLG-FER and ANX/BUPS receptors in the tube |
| **NORTIA (NTA, a MLO-family protein)** | Synergid | Calcium channel-related regulation of Ca²⁺ in the synergid upon tube arrival |
| **ANXUR1/2 and BUPS1/2** | Pollen tube receptor kinases | Maintain tube integrity until arrival, whereupon ovule-derived signals trigger rupture |
| **Ca²⁺ signaling** | Synergid | A characteristic Ca²⁺ elevation upon tube arrival |

Loss of FER function produces a **tube overgrowth** phenotype (*feronia* or *sirène*), where the tube continues to grow in the synergid without bursting, so no sperm are released.

#### Stage 4: Tube Rupture and Sperm Release

Rupture is triggered by the interaction between the tube and the receptive synergid, aided by the sequential changes in cell wall integrity signals. The pollen tube bursts at its tip and discharges its cytoplasm, including the **two sperm cells**, into the synergid cytoplasm. The receptive synergid is destroyed by **programmed cell death** during or soon after this event, which cannot be a mere consequence of the rupture; the synergid's death is part of a controlled process in which nuclear degeneration occurs upon pollen tube contact (this is distinct from the persistent synergid in some species) [details differ among species].

#### Stage 5: Sperm Movement and Cell Recognition

Sperm cells are non-motile (they have no flagella). Following release, they are transported toward the **boundary between the egg cell and the central cell**, apparently by an actin-based mechanism in the female cells [the proposed participation of the actin cytoskeleton comes from live-imaging studies, mainly in *Arabidopsis*, and some details are debated]. Sperm cells lie in the **cleft** between the egg cell and the central cell. In this location, the two sperm cells are each close to one target gamete.

Live imaging in *Arabidopsis* shows that after the sperm cells are released, they remain apart from the target cells for a short time, then become associated with the plasma membranes of the egg and central cell, and fuse in order. The sequence in which fusion occurs can vary [observations of sequence differ among studies and ovules].

#### Stage 6: Gamete Activation and Fusion

Fusion of a sperm with a female gamete involves two sequential steps:

1. **Plasmogamy:** fusion of the plasma membranes and cytoplasmic mixing.
2. **Karyogamy:** fusion of the nuclei.

**Molecular components:**

| Factor | Origin | Function |
| --- | --- | --- |
| **HAP2/GCS1 (GENERATIVE CELL SPECIFIC 1)** | Sperm cell membrane | A conserved class II fusogen-like membrane protein, required for gamete fusion. *hap2* mutant sperm reach the female gametes but fail to fuse. Homologs exist in protists (*Chlamydomonas*, *Plasmodium*) and animals |
| **DMP8 and DMP9 (DOMAIN OF UNKNOWN FUNCTION 679 membrane proteins)** | Sperm cell | Required for efficient gamete fusion and also affect the fusion rate with the egg cell |
| **GEX2** | Sperm cell | Sperm-expressed protein involved in sperm–gamete attachment |
| **EC1 family peptides** | Stored in egg cell vesicles | Released upon sperm arrival; trigger relocation of HAP2/GCS1 to the sperm surface (**sperm activation**) |
| **ECS1 and ECS2 (egg cell-specific endopeptidases)** | Egg cell | Cleave **ZmPME or ECS-dependent** targets to prevent polyspermy through proteolytic cleavage of **LURE1** and related peptides, in effect terminating pollen tube attraction [a proposed model, in *Arabidopsis* mutants] |
| **Gamete-specific cytoplasmic Ca²⁺ elevation** | Egg and central cell | Marks successful gamete fusion; Ca²⁺ transients have been observed in egg cells at fusion |

Following plasmogamy, the sperm nucleus enters the female cell and moves toward the female nucleus. In egg cells, nuclear fusion (karyogamy) proceeds, restoring the diploid state. In the central cell, the male nucleus associates with the two polar nuclei (or the secondary nucleus), and fusion yields a typically triploid primary endosperm nucleus.

#### Stage 7: Post-Fertilization Events

- **Zygote activation:** the zygote undergoes elongation (it is polarized, in *Arabidopsis* elongating about threefold), followed by an asymmetric division that forms a small **apical cell** (embryo proper) and a larger **basal cell** (suspensor). Activation involves the **YODA (YDA) MAP kinase pathway** and the transcription factor **WRKY2** and **WOX8/WOX9**, with the paternal contribution of **SHORT SUSPENSOR (SSP)** from sperm in *Arabidopsis* [SSP acts as a paternally-derived transcript or protein, and the extent of its role in other species is unclear].
- **Endosperm initiation:** the primary endosperm nucleus enters rapid, typically **free-nuclear** mitoses (in *Arabidopsis*, nuclei divide without cytokinesis) before cellularization.
- **Synergid persistence:** the second synergid (**persistent synergid**) remains and may fuse with the central cell to help terminate pollen tube attraction [the process differs among species, and has been studied in *Arabidopsis*].
- **Seed coat and fruit development:** fertilization triggers signaling (auxin synthesis and other hormones) that induces development of integuments into the seed coat and the ovary into fruit.

---

### Preventing Polyspermy and Incorrect Fusion

Because the ovule can receive multiple tubes, plants use several layers of control:

| Mechanism | Description |
| --- | --- |
| **Termination of attraction** | After fertilization, the synergid degeneration and the proteolysis of LURE peptides decrease attraction of additional tubes |
| **Egg-cell-derived endopeptidases** | ECS1 and ECS2 cleave attractant peptides |
| **Persistent synergid fusion** | Fusion of the persistent synergid with the endosperm is thought to dilute attractants [mechanism discussed in *Arabidopsis* studies] |
| **Fertilization recovery** | If a first tube fails to deliver functional sperm, a second tube can be attracted to the ovule, so reproduction is still ensured |
| **Polyspermy mutants** | Mutants and unusual genotypes show polytubey and polyspermy, in some cases producing triploid zygotes that can give rise to higher-ploidy offspring [observed in experimental conditions] |

---

### Genetic Consequences of the Two Fusions

The two products have different genome compositions.

| Product | Maternal contribution | Paternal contribution | Ploidy |
| --- | --- | --- | --- |
| **Zygote** | 1 egg genome (1m) | 1 sperm genome (1p) | 2n = 1m:1p |
| **Endosperm (typical, *Polygonum*)** | 2 polar nuclei (2m) | 1 sperm genome (1p) | 3n = 2m:1p |

A "**2m:1p**" dosage is a major reason for the strong effects of **ploidy and parent-of-origin** on endosperm.

**Chromosome count example.** In a diploid species with $2n = 10$, the gametes have $n = 5$ chromosomes, the zygote has $2n = 10$, and the endosperm has $3n = 15$.

**Endosperm ploidy across embryo sac types.**

$$\text{Endosperm ploidy} = (\text{number of central-cell nuclei}) + 1$$

where the "+1" is the single sperm nucleus (assuming each nucleus is haploid):

| Embryo sac type | Central cell nuclei | Endosperm ploidy |
| --- | --- | --- |
| ***Polygonum* (most angiosperms)** | 2 | 3n |
| ***Oenothera*-type** | 1 | 2n |
| ***Allium*-type (bisporic, 8 nuclei)** | 2 (diploid ×... in some types the polar nuclei derive from two megaspores) | 3n (genetic composition differs) |
| ***Fritillaria*-type (tetrasporic)** | 3 (with one haploid and two diploid-derived nuclei, depending on pattern) | Commonly 5n |
| **Basal angiosperms (such as *Nymphaea*, *Amborella*)** | Variable | 2n or other values |

[Endosperm ploidy values depend on how many haploid nuclei fuse in the central cell, and the exact genetic composition varies for bisporic and tetrasporic embryo sacs.]

---

### Endosperm Development and Genomic Imprinting

#### Endosperm Types

| Type | Description | Example |
| --- | --- | --- |
| **Nuclear (free-nuclear)** | Repeated nuclear divisions without cell wall formation, followed by cellularization | *Arabidopsis*, cereals, coconut ("coconut milk" is liquid endosperm) |
| **Cellular** | Walls form after each division | Many Asteridae (such as tomato, petunia) |
| **Helobial** | Intermediate between nuclear and cellular | Alismatales and some monocots |

The endosperm acts as a **nutrient reservoir**, accumulating starch (cereals), oil and protein (many dicots), and cell wall storage polysaccharides (such as the mannans of date palm). In cereals, it is the principal part of the grain consumed and constitutes the main yield component. In maize, the **aleurone layer** (outer endosperm layer) secretes hydrolytic enzymes upon germination under gibberellin control. In many dicot species, the endosperm is largely consumed by the developing embryo and the cotyledons become the major storage organs.

#### Genomic Imprinting

**Genomic imprinting** is epigenetic marking that makes a gene expressed from only one parental allele. It occurs mainly in the endosperm (and some in the embryo).

- **Maternally expressed genes (MEGs)** and **paternally expressed genes (PEGs)** have been identified in *Arabidopsis*, rice, and maize.
- Imprinting is established through DNA demethylation in the central cell, mediated by the DNA glycosylase **DEMETER (DME)**, and through **Polycomb Repressive Complex 2 (PRC2)** histone H3K27me3 marking.
- **PRC2 components in *Arabidopsis*:** **FIS2, MEA (MEDEA), FIE, and MSI1** (the FIS-PRC2 complex). Mutations in these genes cause autonomous endosperm development, in which the central cell proliferates in the absence of fertilization, followed by seed abortion without paternal contribution.
- **Parental conflict hypothesis (kinship theory):** because maternal resources are shared among progeny, paternal alleles are selected for resource extraction, while maternal alleles are selected for limited allocation. The imprinting pattern therefore reflects antagonistic selection on parental alleles [a hypothesis, supported by some observations but not universally accepted].

#### Endosperm Balance Number (EBN) and Hybridization Barriers

Crosses between plants with different ploidy often fail because of endosperm failure. The **endosperm balance number** concept explains this: successful seed development requires a 2:1 maternal to paternal EBN ratio in the endosperm.

**Triploid block.** In *Arabidopsis*, crosses of a diploid mother with a tetraploid father produce excess paternal genomes in the endosperm (2m:2p), which leads to delayed cellularization and seed abortion. This is attributed in part to dosage-sensitive PEGs and imprinting. Interploidy and interspecific crosses can sometimes be rescued by altering the DNA methylation or by mutations in genes such as *ADMETOS* or components of the paternal epigenetic pathway, so that the barrier is partly an imprinting-based effect [details vary by species].

---

### Evolutionary Perspectives

- **Origin of endosperm:** one prominent hypothesis proposes that endosperm evolved from a second embryo, derived from a double fertilization in the common ancestors of angiosperms and gymnosperms, subsequently modified to function as a nutritive tissue (**the "sexual twin" hypothesis**) [Inference: the available comparative evidence is incomplete].
- **Basal angiosperms:** in *Amborella*, *Nymphaea* and Austrobaileyales, the female gametophyte has four cells with four nuclei (or 8-nucleate variants), producing a **diploid endosperm** in some groups. This supports the view that the triploid endosperm is a later condition.
- **Gymnosperm comparison:** in *Ephedra* and *Gnetum*, a double fertilization produces two zygotes (but only one survives in many cases), while in conifers the female gametophyte (the nutritive tissue) is haploid and pre-formed before fertilization.
- **Fertilization economy:** angiosperm double fertilization makes the nutritive tissue **conditional on fertilization**, which saves resources, and a short pollination-to-fertilization interval (hours to days in many species, compared to months in many gymnosperms) shortens the reproductive cycle [typical timings vary widely among species].

---

### Deviations and Special Cases

| Phenomenon | Description |
| --- | --- |
| **Apomixis (pseudogamy)** | Embryo forms without egg fertilization, but pollen may be needed to fertilize the central cell for endosperm |
| **Parthenogenesis and autonomous endosperm** | Embryo or endosperm develops without fertilization (such as in FIS-class mutants for endosperm) |
| **Heterofertilization** | In some species, the two sperm cells differ in function (for example, one preferentially fuses with the egg). In maize, a trait causes sperm pairs with unequal DNA and cytoplasm, and fusion with the egg or central cell can show bias [results are species- and condition-dependent] |
| **Polyspermy (experimental)** | Fusion of two sperm cells with the egg, giving triploid zygotes; seen in mutants such as *gcs1/hap2* variants or in cultured systems |
| **Haploid induction** | Maize haploid inducer lines (using *MATRILINEAL/ZmPLA1* or *NLD* variants) produce kernels where the paternal genome is lost after fertilization, giving maternal haploids; **CENH3-mediated** genome elimination is a related approach |
| **Double fertilization with abnormal gametes** | Fusion of unreduced gametes can lead to polyploid zygotes and endosperms with unusual genome ratios |

---

### Experimental Methods

#### Imaging and Cell Biology

- **Semi-in vivo pollen tube guidance assays:** pollinated pistils are cut and ovules are arranged on culture medium so that tubes emerge and grow toward the ovules, permitting direct observation.
- **Live-cell imaging of fertilization:** fluorescent markers for sperm nuclei, egg nuclei, central cell nuclei, and calcium sensors (such as GCaMP or yellow cameleon types) have shown the sequence of events in *Arabidopsis* ovules.
- **Cleared whole-mount ovules:** staining with aniline blue shows tubes (callose), and DIC microscopy shows embryo sacs.
- **Marker lines:** sperm-specific promoters (such as *HTR10* or *MGH3* driving fluorescent proteins) and egg-specific promoters (*EC1* family) label gametes.

#### Genetic Approaches

- **Reciprocal crosses** and segregation analysis to detect gametophytic defects (distorted transmission through male or female sides).
- **Mutant screens** for pollen tube guidance (*lre*, *fer*, *nta*, and others) and fertilization (*hap2/gcs1*, *dmp8 dmp9*) phenotypes.
- **Double-fertilization reporters** using differently-colored sperm nuclei markers to distinguish fusion with the egg and central cell, and to detect **single** fertilization events (where only the egg or only the central cell is fertilized).
- **CRISPR/Cas9** editing of candidate genes, such as *DMP*-family genes, to generate haploid inducers.
- **In vitro fertilization (IVF):** isolated sperm and egg cells have been fused in maize, rice, and wheat to follow zygote development.

#### Omics

- **Egg cell, central cell, synergid and sperm cell transcriptomes** from isolated cells.
- **Single-nucleus and parent-of-origin RNA-seq** in hybrid crosses to identify imprinted genes (use of SNPs to assign reads to maternal or paternal alleles).
- **Bisulfite sequencing** to map DNA methylation differences between maternal and paternal genomes.

---

### Practical Examples

**Example: Tracking genome contributions**

A diploid wheat relative has a haploid chromosome number of $n = 7$. A flower is pollinated, and double fertilization occurs normally.

- Egg nucleus: 7 chromosomes. Sperm: 7 chromosomes. Zygote: 14 chromosomes.
- Two polar nuclei: 7 + 7 = 14 chromosomes. Sperm: 7. Primary endosperm nucleus: 21 chromosomes (3n).

**Output**

| Structure | Ploidy | Chromosomes |
| --- | --- | --- |
| Zygote | 2n | 14 |
| Primary endosperm nucleus | 3n | 21 |
| Mature embryo cells | 2n | 14 |
| Mature endosperm cells (before endoreduplication) | 3n | 21 |

Endosperm cells in cereals commonly undergo **endoreduplication** (replication without division), so the actual DNA content per nucleus is higher than the 3C baseline.

**Example: Predicting seed outcome from an interploidy cross**

A diploid ($2x$) *Arabidopsis* plant is crossed as the mother with a tetraploid ($4x$) father.

- Egg: $1x$. Sperm: $2x$. Zygote: $1x + 2x = 3x$ (the embryo).
- Central cell: $2 \times 1x = 2x$ (two maternal haploid nuclei). Sperm: $2x$. Endosperm: $4x$.
- Maternal to paternal genome ratio in endosperm: $2:2$ instead of the normal $2:1$.

The prediction is endosperm over-proliferation or abnormal development, typically leading to seed abortion or reduced viability, consistent with the triploid or paternal excess block. The expected endosperm ratio can be expressed as

$$R = \frac{\text{maternal genome copies}}{\text{paternal genome copies}}$$

Normal $R = 2$. For this cross $R = 2/2 = 1$, which is deviant. The reverse cross ($4x$ mother × $2x$ father) gives $R = 4/1 = 4$, which also deviates, with different (often less severe) seed phenotypes. The severity of each depends on species and on genotype [phenotypes vary].

**Example: Interpreting a fertilization mutant**

A mutant line is crossed as a pollen donor to wild-type ovules. Pollen tubes grow normally and reach the ovules, the receptive synergids degenerate, and sperm cells are released and are located adjacent to the egg and central cell. However, no zygote or endosperm develops.

Interpretation: guidance and reception are normal, so the defect is probably in gamete fusion. This phenotype matches *hap2/gcs1* mutants, in which sperm reach but cannot fuse with the female gametes. A second diagnostic is whether the fusion defect affects both targets. Mutants such as *dmp8 dmp9* partly impair fusion, and cause a higher frequency of *single* fertilization, in which only the central cell or only the egg is fertilized, giving seeds with an abnormal embryo-endosperm combination.

**Example: Seed set in single-fertilization events**

If the egg is fertilized but the central cell is not (and does not develop autonomously), the embryo lacks endosperm, and the seed typically aborts. If only the central cell is fertilized, endosperm initiates but there is no embryo, so no viable seed is produced. This is a reason why the efficiency of both fusion events together controls seed set.

---

### Agricultural and Biotechnological Applications

| Application | Link to double fertilization |
| --- | --- |
| **Grain yield and quality** | Endosperm is the main edible tissue in cereals, and its size and composition depend on fertilization success and endosperm development |
| **Heat- and drought-resilient seed set** | Stress at flowering can impair pollen tube growth, fertilization, and early endosperm development, reducing seed set |
| **Haploid induction and doubled haploid breeding** | Haploid inducer genetics (*MTL/ZmPLA1/NLD*, *DMP*-based CRISPR edits) exploit failures in sperm genome contribution after fertilization |
| **Wide hybridization and embryo rescue** | Hybrid embryos that fail due to endosperm abortion can be cultured *in vitro* (embryo rescue) |
| **Seedless fruit** | Triploid watermelon and banana rely on altered fertilization and ploidy, with pollen needed only to stimulate fruit set |
| **Apomixis engineering** | Combining parthenogenesis (egg activation without fertilization) with unreduced gamete formation to make clonal seed |
| **Imprinting and endosperm engineering** | Modifying imprinted genes and PRC2 components to overcome interploidy barriers or influence grain size |
| **Biofortification** | Targeting the endosperm for storage proteins, starch, or micronutrients (such as high-lysine maize, or provitamin A in endosperm of "Golden Rice") |

---

### Common Misconceptions

- **"Double fertilization means the egg is fertilized twice."** Two different cells are each fertilized once, the egg cell by one sperm, and the central cell by the other.
- **"Endosperm is always triploid."** Triploidy is typical for the *Polygonum* type, but endosperm ploidy varies with embryo sac type and species.
- **"Endosperm is part of the embryo."** Endosperm is a distinct fertilization product with its own genotype, and the embryo is derived from the zygote.
- **"The two sperm cells are different genotypes."** The two sperm cells from the same pollen grain are genetically identical, as they derive from a single mitosis.
- **"Sperm cells swim to the egg."** Angiosperm sperm are non-flagellated and non-motile, and move passively by cytoskeletal mechanisms of the female cells and by pollen tube discharge.
- **"Pollination and fertilization are the same."** Pollination is the transfer of pollen. Fertilization occurs only after the pollen tube has delivered sperm and the gametes fuse, which can occur hours to months after pollination.
- **"Gymnosperms also undergo true double fertilization like angiosperms."** Some gymnosperms (such as *Ephedra*) show a double fertilization-like event, but without a persistent endosperm that is a triploid nutritive tissue.
- **"The synergids are only passive support cells."** Synergids secrete attractant peptides, receive the pollen tube, and undergo regulated cell death.

---

### Conclusion

Double fertilization couples the formation of an embryo with the formation of its nutritive tissue in angiosperms. A pollen tube, guided by pistil-derived cues and by synergid-secreted LURE peptides, enters a receptive synergid through a FERONIA-dependent reception process and ruptures to release two non-motile sperm cells. One sperm cell fuses with the egg to form the diploid zygote, and the other fuses with the central cell to form the typically triploid endosperm, using sperm and egg-cell factors such as HAP2/GCS1, DMP8/9, and EC1 peptides. Layered mechanisms prevent polyspermy and terminate further tube attraction, and the parental genome dosage in endosperm, reinforced by genomic imprinting, shapes seed viability, interploidy barriers, and breeding strategies. Knowledge of these steps supports applications from grain yield improvement to haploid induction and engineering of clonal seed.

**Related Topics**

- Gametophyte development (pollen and embryo sac)
- Pollination mechanisms
- Pollen tube growth and guidance
- Self-incompatibility and pollen–pistil recognition
- Embryogenesis in angiosperms
- Endosperm development and cellularization
- Genomic imprinting and Polycomb repressive complexes
- Seed development, dormancy, and germination
- Apomixis and clonal seed production
- Haploid induction and doubled haploid technology
- Polyploidy and interploidy hybridization barriers
- Fruit development and hormonal control
- Evolution of the flower and the seed