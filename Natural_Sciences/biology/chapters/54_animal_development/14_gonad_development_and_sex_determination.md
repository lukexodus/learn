## Gonad Development and Sex Determination


### Definition and Overview

**Sex determination** is the process by which the developmental fate of the bipotential gonad is directed toward testis or ovary. **Sex differentiation** is the downstream process in which the gonad's endocrine and paracrine output shapes the rest of the body (internal ducts, external genitalia, brain, secondary sexual characteristics). **Gonad development** encompasses the formation of the gonadal primordium, colonization by germ cells, and differentiation into functional gonads.

**Key Points**

- The gonad is unusual among organs because it initially develops as a **bipotential primordium** that can follow either of two fates.
- The **primary trigger** for sex determination varies widely among animals: chromosomal (XY, ZW, X:A ratio, haplodiploidy), environmental (temperature), or behavioral/social.
- Within a given taxon, the trigger is often variable, but the **downstream regulatory network** shows deep conservation of some components (for example, *DMRT* family genes across metazoans).
- In mammals, sex determination is a **mutually antagonistic** contest between pro-testis (SOX9/FGF9) and pro-ovary (WNT4/RSPO1/FOXL2) pathways. [Inference] This antagonism is often described as a bistable switch, though quantitative models are still debated.

### Modes of Primary Sex Determination

| System | Mechanism | Examples |
| --- | --- | --- |
| XX/XY | Male-determining factor on Y; males heterogametic | Most mammals, *Drosophila* (X:A ratio, not Y) in a different mechanism |
| ZZ/ZW | Females heterogametic; dosage of Z-linked *DMRT1* important | Birds, many snakes, some fish, Lepidoptera |
| X:A ratio | Ratio of X chromosomes to autosome sets | *Drosophila melanogaster*, *Caenorhabditis elegans* |
| Haplodiploidy | Fertilized eggs (diploid) develop as females; unfertilized (haploid) as males | Hymenoptera (bees, wasps, ants) |
| Temperature-dependent (TSD) | Incubation temperature during a critical window | Many turtles, crocodilians, some lizards and fish |
| Environmental/social | Social cues, population density | Some fish (sequential hermaphrodites such as clownfish, wrasses), *Bonellia* |

Note that these categories are not perfectly discrete. Some species show mixed systems in which genetic and environmental factors interact (for example, certain lizards and fish where temperature can override sex chromosomes; the extent varies by species).

### Bipotential Gonad Formation in Mammals

#### Origin of the Genital Ridge

The gonad arises from the **urogenital ridge**, a thickening of intermediate mesoderm on the medial side of the mesonephros. The **genital ridge** (gonadal primordium) is formed by proliferation of coelomic epithelium. Key transcription factors required for its formation include:

- **WT1** (Wilms tumor 1)
- **SF1 / NR5A1** (steroidogenic factor 1)
- **LHX9**
- **GATA4 / FOG2 (ZFPM2)**
- **EMX2**, **CBX2**, and others

Loss of these genes commonly results in **gonadal agenesis** or severe dysgenesis, showing they act before sex-specific differentiation.

#### Cell Lineages of the Bipotential Gonad

The early gonad contains:

- **Supporting cell precursors** (coelomic-epithelium derived) → **Sertoli cells** (testis) or **granulosa cells** (ovary)
- **Steroidogenic precursors** → **Leydig cells** (testis) or **theca cells** (ovary)
- **Primordial germ cells (PGCs)** → sperm or oocytes
- Stromal, endothelial, and immune components

The supporting cell lineage is the first to commit and is considered the primary decision-maker: it directs the fate of the other lineages.

#### Primordial Germ Cell Development

PGCs are specified in the proximal epiblast in response to **BMP4** and **BMP8b** signaling (mouse embryonic day ~6.25), express markers such as **BLIMP1 (PRDM1)**, **PRDM14**, and **STELLA (DPPA3)**, and migrate via the hindgut and dorsal mesentery to the genital ridges (mouse ~E10.5–11.5; human weeks ~4–6). Migration is guided by chemotactic cues such as the **SDF1 (CXCL12)/CXCR4** axis and **Steel factor (KITLG)/KIT** signaling.

Once in the gonad, PGC fate is determined by the somatic environment rather than by the chromosomal sex of the germ cell itself: in XY gonads, germ cells enter mitotic arrest (prospermatogonia), whereas in XX gonads they enter meiosis. **Retinoic acid (RA)** promotes meiotic entry via **STRA8**; in the fetal testis, **CYP26B1** degrades RA and **FGF9** helps prevent meiotic entry.

### Mammalian Sex Determination Molecular Network

#### The Y Chromosome and SRY

The mammalian Y chromosome carries **SRY** (sex-determining region Y), a single-exon gene encoding an HMG-box transcription factor. SRY is the **testis-determining factor** in most therapian mammals. Key evidence includes:

- XX individuals carrying an *Sry* transgene develop as males (mouse experiments).
- XY individuals with loss-of-function *SRY* mutations develop female external genitalia and streak gonads (Swyer syndrome; note that not all cases carry SRY mutations).
- Rare XX males carry translocated *SRY*.

**Timing** is critical: SRY expression in Sertoli precursors is transient and must exceed a threshold within a narrow window (mouse ~E10.5–12.5; human ~weeks 6–7).

#### SRY → SOX9 → Testis

SRY works together with SF1 to activate **SOX9** via a testis-specific enhancer (TESCO). SOX9 is the central effector of Sertoli-cell differentiation and testis cord formation. Once activated, SOX9 is maintained through positive feedback loops:

- **SOX9 → FGF9 → FGFR2 → SOX9** (a feed-forward loop that also blocks pro-ovarian signaling)
- **SOX9 → PGD2** (prostaglandin D2) → further SOX9 upregulation
- **SOX9 → AMH** (anti-Müllerian hormone)

$$\text{SRY} + \text{SF1} \rightarrow \text{SOX9} \rightarrow \text{FGF9, PGD2, AMH}$$

Other pro-testis factors include **SOX8**, **DMRT1**, **GATA4/FOG2**, **WT1**, and **DHH** (Desert hedgehog).

#### Pro-Ovary Pathway

In the absence of SRY, the ovarian pathway proceeds actively rather than by default:

- **RSPO1** and **WNT4** stabilize β-catenin (**CTNNB1**) signaling
- **FOXL2** maintains granulosa cell identity (also in adults)
- **FST** (follistatin) and **BMP2** contribute
- **GATA4**, **WT1**, and **NR5A1** remain required as shared factors

**Antagonism**: WNT4/β-catenin/FOXL2 repress SOX9, while SOX9/FGF9 repress WNT4. Disturbing this balance can lead to sex reversal. Postnatal **conditional knockout** of *Foxl2* in mouse granulosa cells causes transdifferentiation toward Sertoli-like cells, and conditional loss of *Dmrt1* in Sertoli cells causes transdifferentiation toward granulosa-like cells (mouse findings; relevance to humans is inferred), demonstrating that sexual fate must be **actively maintained** throughout life.

```mermaid
flowchart TD
    A[Bipotential gonad: WT1, SF1, GATA4, LHX9] --> B{SRY present and above threshold?}
    B -->|Yes: XY typical| C[SRY + SF1 activate SOX9]
    C --> D[Positive loops: FGF9, PGD2]
    D --> E[Sertoli cells: testis cords, AMH]
    E --> F[Leydig cells: testosterone, INSL3]
    B -->|No: XX typical| G[RSPO1 / WNT4 / beta-catenin]
    G --> H[FOXL2, FST maintain granulosa fate]
    H --> I[Ovary: follicle formation]
    D -. represses .-> G
    G -. represses .-> C
```

### Differentiation of the Gonad

#### Testis Differentiation

- **Sertoli cells** aggregate around germ cells to form **testis (sex) cords**, precursors of seminiferous tubules.
- **Leydig cells** differentiate in the interstitium (fetal Leydig cells, then a distinct adult population postnatally) and produce **testosterone** and **INSL3**.
- **Vascularization**: a coelomic vessel forms in the testis, a male-specific vascular pattern, driven partly by migration of mesonephric endothelial cells.
- **Tunica albuginea** forms, and cell migration from the mesonephros is male-specific.

#### Ovary Differentiation

- Germ cells enter meiosis and arrest in **prophase I (dictyate stage)**.
- Pre-granulosa cells surround oocytes to form **primordial follicles** (in humans, from about mid-gestation; in mice, largely after birth).
- Theca cells form later, and the ovary lacks the coelomic vessel of the testis.
- Ovarian development requires no fetal ovarian hormone output for the ducts to develop along female lines.

#### Comparison of Gonadal Development

| Feature | Testis | Ovary |
| --- | --- | --- |
| Key initiators | SRY, SOX9, FGF9 | RSPO1, WNT4, FOXL2 |
| Supporting cell | Sertoli | Granulosa |
| Steroidogenic cell | Leydig | Theca |
| Germ cell state | Mitotic arrest (G0/G1) | Meiotic prophase I entry |
| Structural pattern | Testis cords | Follicles |
| Hormones (fetal) | Testosterone, AMH, INSL3 | Minimal functional requirement for duct development |

### Secondary Sex Differentiation: Ducts and Genitalia

After gonadal sex is established, gonadal hormones direct differentiation of the internal reproductive tract and external genitalia in the **Jost paradigm**: chromosomes determine gonad, and gonad determines phenotype.

- **Wolffian ducts** (mesonephric) → epididymis, vas deferens, seminal vesicles; **maintained by testosterone** (and its action via androgen receptor). In the absence of testosterone they regress.
- **Müllerian ducts** (paramesonephric) → oviducts, uterus, upper vagina; **regressed by AMH** acting through **AMHR2** in males. In the absence of AMH they persist.
- **External genitalia**: **dihydrotestosterone (DHT)**, generated from testosterone by **5α-reductase type 2 (SRD5A2)**, masculinizes the urogenital sinus and genital tubercle (prostate, penis, scrotum). Without DHT, the default female pattern (clitoris, labia, lower vagina) develops.
- **Testicular descent**: INSL3/RXFP2 and androgens regulate gubernacular development and descent.

**Key Points**

- Wolffian ducts require **testosterone**; external masculinization requires **DHT**.
- Failures at different steps produce distinct clinical presentations, so the timing and location of the defect define the phenotype.

#### Clinical Correlates (Differences of Sex Development)

| Condition | Cause | Typical outcome |
| --- | --- | --- |
| Complete androgen insensitivity syndrome (CAIS) | Loss-of-function *AR* (X-linked) | 46,XY with testes; female external genitalia; Wolffian ducts regress, Müllerian ducts regress from AMH |
| 5α-reductase 2 deficiency | *SRD5A2* mutations | 46,XY; undervirilized genitalia at birth; variable virilization at puberty |
| Persistent Müllerian duct syndrome | *AMH* or *AMHR2* mutations | 46,XY males with Müllerian derivatives |
| Congenital adrenal hyperplasia (21-hydroxylase deficiency) | *CYP21A2* mutations | 46,XX with androgen excess, virilized genitalia |
| Swyer syndrome | *SRY* or other pro-testis gene defects | 46,XY gonadal dysgenesis; female phenotype |
| 46,XX testicular DSD | *SRY* translocation or other pathway activation | 46,XX individuals with testes |
| Turner syndrome | 45,X | Streak or dysgenetic ovaries; ovarian failure |
| Klinefelter syndrome | 47,XXY | Testes with germ-cell loss; hypogonadism |

Nomenclature and clinical categories are updated over time; clinical management is individualized and beyond the scope of this reference.

### Sex Chromosomes and Dosage Compensation

- **X inactivation** in female mammals silences one X chromosome via the lncRNA ***XIST***, equalizing X-linked gene dosage (some genes escape inactivation).
- **Dosage-sensitive genes** on the X (for example, *DAX1/NR0B1*) can act as anti-testis factors when duplicated, causing XY sex reversal in some cases.
- Other taxa use different compensation strategies: *Drosophila* upregulates the male X (via the MSL complex, roX RNAs), *C. elegans* downregulates both X chromosomes in hermaphrodites (dosage compensation complex related to condensin), and birds show incomplete dosage compensation. [Inference] The evolutionary pressures behind these differences are debated.

### Sex Determination in Other Model Organisms

#### *Drosophila melanogaster*

Sex is determined **cell-autonomously** by the ratio of X chromosomes to autosomal sets (X:A). Numerator genes on the X (for example, *sisA*, *sisB/scute*, *runt*) activate ***Sex-lethal (Sxl)*** in XX embryos. SXL protein controls splicing of ***transformer (tra)*** pre-mRNA, yielding functional TRA in females. TRA and TRA2 direct female-specific splicing of ***doublesex (dsx)*** (DSX-F), while default splicing yields DSX-M in males. DSX proteins are DM-domain transcription factors that control sex-specific differentiation, and ***fruitless (fru)*** splicing regulates courtship behavior circuits.

```mermaid
flowchart LR
    A[X:A ratio = 1.0 in XX] --> B[Sxl ON]
    B --> C[SXL protein]
    C --> D[tra female splicing]
    D --> E[TRA + TRA2]
    E --> F[dsx female isoform DSX-F]
    G[X:A ratio = 0.5 in XY] --> H[Sxl OFF]
    H --> I[tra default: non-functional]
    I --> J[dsx default isoform DSX-M]
```

#### *Caenorhabditis elegans*

The X:A ratio determines sex: XX animals are hermaphrodites, and XO animals are males. **XOL-1** (XO lethal) acts as the primary switch, regulating dosage compensation and downstream **SDC** proteins, which repress ***her-1***. HER-1 signals through the TRA-2 receptor to control TRA-1, the terminal transcription factor (a Gli-family protein) that promotes hermaphrodite fate.

#### Birds

Birds use ZZ (male) / ZW (female). The **dosage of Z-linked *DMRT1*** appears central to testis development in chickens (two copies in ZZ males), and knockdown of *DMRT1* in ZZ embryos leads to feminization of gonads. A W-linked gene has been proposed but the dosage model is better supported. [Inference] Some details of avian sex determination remain unresolved.

#### Fish and Reptiles

- **Medaka** (*Oryzias latipes*): Y-linked ***dmy* (dmrt1bY)**, a duplicated copy of *dmrt1*, determines sex.
- **Zebrafish** (laboratory strains): sex determination is polygenic and does not rely on a single well-defined sex chromosome; germ cells influence ovary maintenance.
- **Temperature-dependent sex determination (TSD)** in turtles and crocodilians: temperature during a thermosensitive window (roughly the middle third of development) modulates gene expression, for example of *Aromatase (CYP19A1)*, *Sox9*, *Dmrt1*, and epigenetic regulators such as the histone demethylase *Kdm6b* (a finding reported in *Trachemys scripta*). Aromatase converts androgens to estrogens and is generally associated with ovarian development in species that have been studied.
- **Sequential hermaphroditism** in some fishes (for example, protogyny in wrasses, protandry in clownfish) involves social cues, stress-axis signaling, and changes in aromatase activity.

#### Haplodiploidy

In Hymenoptera, sex is often determined by ploidy and, in many species, by allelic state at a **complementary sex determiner (*csd*)** locus: heterozygous *csd* produces females; hemizygous or homozygous *csd* produces males (homozygous males are typically diploid and often sterile or inviable). Specific mechanisms differ among species.

### Epigenetic and Non-Genetic Regulation

- **Histone modifications**: H3K27me3 demethylation by KDM6B in TSD; H3K9 methylation and *Cbx2* (a Polycomb component) required for mammalian gonad formation and SRY expression.
- **Chromatin remodeling** at the *Sox9* locus (regulatory landscape spanning a large gene desert), where enhancer mutations or rearrangements can cause sex reversal.
- **Non-coding RNA and DNA methylation** modulate germ cell reprogramming: PGCs undergo genome-wide DNA demethylation and later sex-specific remethylation, which is required for imprinting.
- **Endocrine-disrupting chemicals** can alter gonadal development in several taxa (for example, feminization of male fish by environmental estrogens); effects depend on compound, dose, timing, and species.

### Experimental Approaches

| Approach | Purpose |
| --- | --- |
| Transgenic or knockout mice (for example, *Sry*, *Sox9*, *Wnt4*, *Foxl2*) | Test gene necessity and sufficiency |
| Conditional and inducible knockouts (Cre-lox, Tamoxifen-inducible) | Assess adult maintenance of gonadal identity |
| Gonadal organ culture | Manipulate signaling pathways ex vivo |
| Single-cell RNA-seq of fetal gonads | Resolve lineage trajectories and supporting-cell commitment |
| Lineage tracing | Follow supporting-cell and steroidogenic progenitors |
| ChIP-seq and ATAC-seq | Map SRY, SOX9, and enhancer occupancy and accessibility |
| Genome sequencing in DSD cohorts | Identify novel variants and regulatory-region rearrangements |
| Temperature-shift experiments in TSD reptiles | Define the thermosensitive window |

**Example**

A classic mouse experiment shows sex reversal from a transgene: injecting a genomic fragment containing *Sry* into fertilized XX mouse eggs produces XX transgenic animals that develop testes and male external phenotypes, though they are sterile because the XX germ cells cannot complete spermatogenesis without Y-linked genes (results depend on strain background and transgene expression level).

### Evolutionary Perspectives

- **Turnover of sex-determination mechanisms**: sex chromosomes have evolved independently many times, with frequent transitions between XY, ZW, and environmental systems, especially in fishes, amphibians, and reptiles.
- **Sex chromosome evolution**: recombination suppression around the sex-determining locus leads to Y or W degeneration and gene loss (the classical model; details and rates vary between lineages). [Inference] Some lineages, such as certain frogs, show "young" homomorphic sex chromosomes maintained by occasional recombination.
- **Conserved downstream genes**: *DMRT* genes appear repeatedly as sex-determining or sex-differentiating factors across arthropods, nematodes, fish, birds, and mammals, suggesting a deep ancestral role for DM-domain proteins in sexual development.
- **Sexual antagonism and genomic conflict** are proposed to drive the accumulation of sex-biased genes near sex-determining regions. [Speculation] The relative weight of these forces versus neutral processes is still debated.

### Conclusion

Gonad development and sex determination illustrate how a single bipotential organ can be directed along two alternative developmental trajectories by a genetic or environmental switch, then stabilized by feedback loops and maintained throughout life. In mammals, transient SRY expression triggers SOX9 and a self-reinforcing testis program, while an antagonistic WNT4/RSPO1/FOXL2 network drives ovary formation. Downstream, gonadal hormones (testosterone, DHT, AMH) coordinate differentiation of ducts and genitalia. Across animals, the diversity of primary triggers contrasts with partial conservation of downstream effectors such as DMRT genes, making this topic central to understanding development, endocrinology, genetics, and evolution.

### Related Topics

- Primordial germ cell specification and epigenetic reprogramming
- Meiosis and gametogenesis (spermatogenesis and oogenesis)
- Hormonal regulation of the hypothalamic–pituitary–gonadal axis
- Sex chromosome evolution and dosage compensation
- X-chromosome inactivation and *XIST* biology
- Differences of sex development (clinical genetics)
- Genomic imprinting
- Temperature-dependent sex determination and climate change
- Sexual differentiation of the brain and behavior
- Endocrine-disrupting chemicals and reproductive development