## DNA Methylation


### Overview

**DNA methylation** is the covalent addition of a methyl group to DNA, most commonly at the carbon-5 position of cytosine to form **5-methylcytosine (5mC)**. It is a heritable, reversible epigenetic mark that influences gene expression, genome stability, genomic imprinting, X-chromosome inactivation, and cell identity without altering the DNA sequence.

The methyl donor is **S-adenosylmethionine (SAM)**, which is converted to S-adenosylhomocysteine (SAH) in the reaction. Methylation is catalyzed by **DNA methyltransferases (DNMTs)**.

**Key Points**

- In mammals, 5mC occurs mainly at **CpG dinucleotides**. Roughly 70–80% of CpG sites in somatic cells are methylated, though the fraction varies by cell type and genomic context.
- CpG islands (CGIs) at promoters are usually unmethylated in normal cells, even when the associated gene is silent. Methylation of a promoter CGI is typically associated with stable silencing.
- Methylation is maintained through replication by **DNMT1** and established *de novo* by **DNMT3A/DNMT3B** with the regulatory cofactor **DNMT3L**.
- Demethylation occurs passively (loss through replication) or actively (through **TET** enzymes and base excision repair).
- Aberrant methylation patterns are hallmarks of cancer, aging, and several developmental disorders, and are used as biomarkers.
- The relationship between methylation and expression is context-dependent. Promoter methylation generally represses, whereas gene-body methylation is often positively correlated with transcription.

### Chemistry and Forms of Methylated DNA

| Form | Description | Notes |
| --- | --- | --- |
| **5-methylcytosine (5mC)** | Methyl group at C5 of cytosine | The predominant and best-characterized mark in vertebrates |
| **5-hydroxymethylcytosine (5hmC)** | Oxidation product of 5mC by TET enzymes | Enriched in neurons, embryonic stem cells, and gene bodies; also an intermediate in demethylation |
| **5-formylcytosine (5fC)** | Further oxidation product | Can be excised by TDG |
| **5-carboxylcytosine (5caC)** | Further oxidation product | Can be excised by TDG |
| **N6-methyladenine (6mA)** | Methylation of adenine | Abundant in bacteria; reported at low levels in some eukaryotes, and its function and even prevalence in mammals remain debated **[Unverified]** |
| **N4-methylcytosine (4mC)** | Methylation of the exocyclic amine of cytosine | Primarily in prokaryotes |

#### Why CpG Is Special

Cytosine in a CpG context is symmetric: the complementary strand also reads 5′-CpG-3′. This symmetry allows a methylation pattern on the parental strand to template the daughter strand after replication.

5mC is chemically prone to **spontaneous deamination** to thymine, producing a T:G mismatch that can be mutagenic if not repaired. Over evolutionary time this causes CpG depletion in methylated genomes, which is why CpG dinucleotides occur at only about 20–25% of their expected frequency in the human genome. CpG islands escape this depletion because they are mostly unmethylated.

The observed-to-expected CpG ratio is:

$$\text{CpG}_{o/e} = \frac{N_{CpG} \times L}{N_C \times N_G}$$

where $N_{CpG}$ is the number of CpG dinucleotides, $N_C$ and $N_G$ are the counts of cytosine and guanine, and $L$ is the sequence length.

### CpG Islands and Genomic Context

A **CpG island** is a region of DNA, typically at least 200 bp long, with elevated GC content (often above 50%) and a high observed-to-expected CpG ratio (commonly above 0.6). Different algorithms use somewhat different thresholds (for example, the Gardiner-Garden and Frommer criteria and the stricter Takai–Jones criteria).

| Region | Definition | Typical methylation behavior |
| --- | --- | --- |
| **CpG island** | GC-rich, CpG-dense region, often at promoters | Usually unmethylated; methylated in silencing (imprinting, X inactivation, cancer) |
| **CpG shore** | Up to 2 kb flanking a CpG island | Variable; tissue-specific methylation is often concentrated here |
| **CpG shelf** | 2–4 kb flanking the island | Intermediate variability |
| **Open sea** | Remaining CpG-poor genome | Mostly methylated |
| **Gene body** | Exons and introns | Often methylated in expressed genes |
| **Enhancers** | Distal regulatory elements | Usually hypomethylated when active; dynamic across cell types |
| **Transposable elements and repeats** | LINE-1, Alu, ERVs | Heavily methylated to suppress transposition |

About 60–70% of human gene promoters are associated with CpG islands.

### The DNA Methyltransferases

| Enzyme | Main role | Key features |
| --- | --- | --- |
| **DNMT1** | Maintenance methylation | Prefers hemimethylated CpG; partners with UHRF1 and PCNA at replication forks; contains CXXC, BAH1/2, and catalytic domains |
| **DNMT3A** | *De novo* methylation | PWWP domain reads H3K36me2/3; ADD domain reads unmodified H3K4 |
| **DNMT3B** | *De novo* methylation | Important for methylation of pericentromeric repeats and some gene bodies; mutations cause ICF syndrome |
| **DNMT3L** | Regulatory cofactor | Catalytically inactive; stimulates DNMT3A/B; important in germline imprinting |
| **DNMT2 (TRDMT1)** | tRNA methyltransferase | Despite its name, primarily methylates RNA (tRNA-Asp C38) rather than DNA |

#### Catalytic Mechanism

DNMTs use a base-flipping mechanism. The target cytosine is rotated out of the helix into the catalytic pocket, where a conserved cysteine (in the PC motif) performs a nucleophilic attack on C6 of cytosine, forming a covalent intermediate. SAM then transfers a methyl group to C5, and β-elimination releases the enzyme and the methylated base.

### Establishment and Maintenance

#### Maintenance Methylation

After DNA replication, each CpG site is hemimethylated: the parental strand is methylated and the new strand is not. The maintenance pathway restores symmetrical methylation:

1. **UHRF1** recognizes hemimethylated CpG through its SRA domain and binds H3K9me2/3 and unmodified H3R2 through its TTD and PHD domains.
2. UHRF1 ubiquitinates histone H3 (and PAF15), creating a docking site for DNMT1.
3. **DNMT1** is recruited and methylates the daughter strand.

Maintenance is highly, but not perfectly, accurate. Fidelity is often estimated at about 95–99.9% per CpG per division, and the residual error contributes to epigenetic drift.

#### *De Novo* Methylation

*De novo* methylation occurs in two major windows: in the germline (gametogenesis) and in the early embryo after implantation. DNMT3A/B are guided by histone marks (H3K36me2/3 through PWWP domains), by transcription factors, and by the absence of H3K4 methylation, which blocks the ADD domain. Small RNAs in the piRNA pathway guide methylation of transposons in the male germline. In plants, the RNA-directed DNA methylation (RdDM) pathway uses 24-nt siRNAs, Pol IV and Pol V, and DRM2.

```mermaid
flowchart TD
    A["Parental DNA: fully methylated CpG"] --> B["DNA replication"]
    B --> C["Daughter DNA: hemimethylated CpG"]
    C --> D["UHRF1 SRA domain binds hemimethylated CpG"]
    D --> E["UHRF1 ubiquitinates H3 and PAF15"]
    E --> F["DNMT1 recruited"]
    F --> G["Methylation of new strand"]
    G --> H["Fully methylated daughter DNA"]
    C --> I["If not maintained: passive demethylation over divisions"]
```

### DNA Demethylation

| Pathway | Mechanism |
| --- | --- |
| **Passive** | Failure or inhibition of DNMT1-dependent maintenance during replication dilutes 5mC by half each division |
| **Active (TET–TDG–BER)** | TET1/2/3 oxidize 5mC → 5hmC → 5fC → 5caC. Thymine DNA glycosylase (TDG) excises 5fC and 5caC, and base excision repair restores unmethylated cytosine |
| **Replication-dependent dilution of 5hmC** | 5hmC is poorly recognized by DNMT1/UHRF1, so it is lost passively during replication |
| **Plants** | DNA glycosylases ROS1 and DME directly excise 5mC |

**TET enzymes** are Fe(II)- and α-ketoglutarate-dependent dioxygenases. Their activity is inhibited by 2-hydroxyglutarate (produced by mutant IDH1/2), succinate, and fumarate, which connects metabolism to DNA methylation. Vitamin C enhances TET activity.

### Readers of DNA Methylation

| Reader class | Examples | Function |
| --- | --- | --- |
| **MBD proteins** | MeCP2, MBD1, MBD2, MBD3 (in NuRD, but binds methylated DNA weakly), MBD4 | Bind methylated CpG; recruit HDACs and corepressors |
| **Zinc finger proteins** | ZBTB33 (Kaiso), ZFP57 | Bind methylated sequence-specific motifs; ZFP57 protects imprinted loci |
| **SRA-domain proteins** | UHRF1, UHRF2 | Recognize hemimethylated DNA |
| **CXXC-domain proteins** | KDM2B, CFP1, TET1/3 | Bind unmethylated CpG, protecting islands |
| **Transcription factors** | Many (for example, CTCF is blocked by methylation; some homeodomain factors bind methylated sites) | Methylation can inhibit or promote binding depending on the factor |

### Mechanisms of Gene Regulation

1. **Direct interference**: Methylation of a recognition site blocks binding of some transcription factors (for example, CTCF at imprinted loci, and many CpG-containing motifs).
2. **Recruitment of repressors**: MBD proteins bind 5mC and recruit HDACs, chromatin remodelers, and H3K9 methyltransferases.
3. **Crosstalk with histone marks**: DNMT3A/B recognize H3K36me2/3, and UHRF1 reads H3K9me2/3. Conversely, DNA methylation reinforces H3K9 methylation and heterochromatin. H3K4me3 and DNA methylation tend to be mutually exclusive.
4. **Gene-body methylation**: Positively associated with transcription in many cell types, and thought to suppress cryptic intragenic transcription initiation and influence splicing.
5. **Mutational effects**: Because 5mC deaminates to T, methylated CpGs are mutation hotspots (C→T transitions), contributing to cancer mutations such as those in *TP53*.

### Biological Roles

#### Genomic Imprinting

Imprinted genes are expressed from only one parental allele, controlled by **differentially methylated regions (DMRs)** that carry methylation on one parental allele. Examples include *H19/IGF2* and *KCNQ1OT1*. Imprints are established in the germline, resist the genome-wide demethylation after fertilization (protected by ZFP57 and DNMT1 maintenance), and are erased in primordial germ cells. Imprinting disorders include Prader–Willi, Angelman, and Beckwith–Wiedemann syndromes.

#### X-Chromosome Inactivation

On the inactive X, promoter CpG islands become methylated late in the process, locking in silencing. Methylation is considered a maintenance and stabilizing layer rather than the initiator, which is *Xist* RNA.

#### Transposon and Genome Defense

Methylation of LINE-1, Alu, and endogenous retroviral sequences reduces their transcription and mobilization. Loss of methylation can derepress them and cause genome instability.

#### Development and Cell Identity

Global methylation is erased and reset twice in mammals: in primordial germ cells and in the pre-implantation embryo. Lineage commitment is accompanied by locus-specific methylation changes, particularly at enhancers and CpG shores. Pluripotency genes such as *OCT4* and *NANOG* are silenced by promoter methylation upon differentiation.

#### Genome Stability

Methylation of pericentromeric repeats supports heterochromatin integrity and suppresses recombination between repeats.

```mermaid
flowchart LR
    A["Gametes: methylation reprogramming in germline"] --> B["Fertilization"]
    B --> C["Zygote and early embryo: genome-wide demethylation"]
    C --> D["Imprinted DMRs protected"]
    C --> E["Implantation: de novo methylation by DNMT3A/B"]
    E --> F["Somatic tissues: stable tissue-specific patterns"]
    F --> G["Primordial germ cells: second demethylation wave and imprint erasure"]
    G --> A
```

### DNA Methylation in Other Organisms

| Organism | Features |
| --- | --- |
| **Mammals** | Mostly CpG, globally high methylation, with unmethylated CpG islands |
| **Plants** | CG, CHG, and CHH contexts (H = A, C, or T); maintained by MET1, CMT3, CMT2, and DRM2; RdDM pathway |
| ***Drosophila*** | Very low 5mC; its existence and role are limited and debated |
| ***C. elegans*** | Little or no canonical 5mC; 6mA reported |
| **Yeast** (*S. cerevisiae*, *S. pombe*) | Generally lack DNA methylation |
| **Honeybee and some insects** | Mosaic methylation concentrated in gene bodies, linked to caste differentiation in some reports |
| **Bacteria** | 6mA, 4mC, 5mC in restriction–modification systems, Dam methylation (GATC) for mismatch repair and replication timing, and Dcm |

### Methods for Detection and Analysis

| Method | Principle | Notes |
| --- | --- | --- |
| **Bisulfite sequencing (WGBS, RRBS)** | Bisulfite deaminates unmethylated C to U (read as T); 5mC and 5hmC are protected | Gold standard; cannot distinguish 5mC from 5hmC; DNA degradation is a limitation |
| **oxBS-seq, TAB-seq** | Distinguish 5hmC from 5mC by oxidation or protection | Used with bisulfite data to infer 5hmC |
| **EM-seq (enzymatic methyl-seq)** | Enzymatic conversion instead of harsh bisulfite | Less DNA damage and often better coverage in GC-rich regions |
| **Methylation arrays (Illumina 450K, EPIC, EPICv2)** | Probe hybridization at preselected CpGs | Widely used in epigenome-wide association studies and epigenetic clocks |
| **MeDIP, MBD-seq** | Antibody or MBD protein enrichment | Lower resolution, enrichment-based |
| **Nanopore and PacBio SMRT sequencing** | Detect modifications directly from signal | Long reads, can resolve haplotypes and repeats; accuracy is evolving |
| **Methylation-sensitive restriction enzymes (HpaII/MspI)** | Differential cutting by methylation | Low-throughput, targeted |
| **Pyrosequencing, MSP, MS-HRM** | Targeted locus-specific quantification | Used in clinical assays |
| **Mass spectrometry (LC-MS/MS)** | Global quantification of 5mC and 5hmC | Does not provide position |

#### Quantifying Methylation

The **beta value** at a CpG is the fraction of methylated molecules:

$$\beta = \frac{M}{M + U + \alpha}$$

where $M$ and $U$ are the methylated and unmethylated signal intensities (or read counts), and $\alpha$ is a small offset (often 100 on arrays) that stabilizes low-intensity values. The **M-value** is often preferred for statistical testing because it is closer to homoscedastic:

$$M_{\text{value}} = \log_2\left(\frac{M}{U}\right) = \log_2\left(\frac{\beta}{1-\beta}\right)$$

**Example**

Suppose a CpG has 80 methylated reads and 20 unmethylated reads in bisulfite sequencing.

$$\beta = \frac{80}{80 + 20} = 0.80$$



$$M_{\text{value}} = \log_2\left(\frac{80}{20}\right) = \log_2(4) = 2.0$$

The following Python script computes both metrics and also the CpG observed-to-expected ratio for a sequence.

```python
import math


def beta_value(methylated, unmethylated, offset=0):
    return methylated / (methylated + unmethylated + offset)


def m_value(methylated, unmethylated, pseudocount=1):
    return math.log2((methylated + pseudocount) / (unmethylated + pseudocount))


def cpg_oe(seq):
    seq = seq.upper()
    n_cpg = seq.count("CG")
    n_c = seq.count("C")
    n_g = seq.count("G")
    if n_c == 0 or n_g == 0:
        return 0.0
    return (n_cpg * len(seq)) / (n_c * n_g)


print(f"beta = {beta_value(80, 20):.2f}")
print(f"M-value (with pseudocount 1) = {m_value(80, 20):.2f}")

island = "CGCGGCGCCGATCGGCGCGCCGGCTACGCG"
open_sea = "ATTATGCATAGCTAATCGTTAAGCATTACG"
print(f"CpG o/e (GC-rich seq) = {cpg_oe(island):.2f}")
print(f"CpG o/e (AT-rich seq) = {cpg_oe(open_sea):.2f}")
```

**Output**



```
beta = 0.80
M-value (with pseudocount 1) = 1.98
CpG o/e (GC-rich seq) = 1.55
CpG o/e (AT-rich seq) = 1.36
```

The CpG ratios for such short, artificial sequences are only illustrative. The AT-rich string happens to contain two CG dinucleotides in only 30 bases, which gives a misleadingly high ratio, and real island calling uses sliding windows over hundreds of base pairs together with GC content.

### Epigenetic Clocks and Biomarkers

- **Epigenetic clocks** (for example, Horvath's multi-tissue clock, Hannum's clock, PhenoAge, GrimAge, DunedinPACE) are regression models that predict chronological age or aging-related risk from methylation at a few hundred CpGs. Deviation between predicted and chronological age ("age acceleration") is associated with mortality risk and disease in population studies. Whether clock shifts are causes or consequences of aging processes is unresolved.
- **Cancer detection**: Circulating tumor DNA methylation signatures are used for multi-cancer early detection tests and for tissue-of-origin classification. Specific tests include *SEPT9* methylation for colorectal cancer and *MGMT* promoter methylation for predicting temozolomide response in glioblastoma. Performance and regulatory status vary by test and should be checked against current sources.
- **Diagnostics for syndromes**: Methylation "episignatures" classify many neurodevelopmental disorders caused by chromatin regulator mutations.
- **Forensics and tissue identification**: Tissue-specific methylation markers help identify body fluids, and age estimation uses methylation markers.

### DNA Methylation in Disease

| Context | Features |
| --- | --- |
| **Cancer** | Global hypomethylation (genomic instability, activation of repeats and oncogenes) with focal CpG island hypermethylation of tumor suppressors (*MLH1*, *BRCA1*, *CDKN2A*, *RB1*). The CpG island methylator phenotype (CIMP) occurs in colorectal and other cancers. *DNMT3A*, *TET2*, and *IDH1/2* mutations occur in hematologic malignancies. |
| **Imprinting disorders** | Prader–Willi, Angelman, Beckwith–Wiedemann, and Silver–Russell syndromes |
| **ICF syndrome** | Immunodeficiency, centromeric instability, facial anomalies; *DNMT3B*, *ZBTB24*, *CDCA7*, or *HELLS* mutations |
| **Rett syndrome** | *MECP2* mutations; impaired reading of methylation in neurons |
| **Fragile X syndrome** | CGG repeat expansion leads to hypermethylation and silencing of *FMR1* |
| **Neurodegeneration and psychiatric disease** | Altered methylation reported in many studies, but causality is generally difficult to establish |
| **Environmental exposures** | Smoking, diet, and early-life stress are associated with methylation changes at specific loci; effects are tissue- and context-dependent, and some are reversible |
| **Metabolic disease and aging** | Methylation drift and clock changes |

### Therapeutic and Experimental Modulation

- **Hypomethylating agents**: The nucleoside analogs **5-azacytidine (azacitidine)** and **decitabine (5-aza-2′-deoxycytidine)** are incorporated into DNA and covalently trap DNMTs, causing their degradation and passive demethylation. They are used to treat myelodysplastic syndromes and some acute myeloid leukemias. Effects are not locus-specific.
- **Non-nucleoside inhibitors**: Compounds such as GSK3685032 (a selective DNMT1 inhibitor) and others are in preclinical or early clinical development; their status should be verified.
- **Epigenome editing**: dCas9 fused to DNMT3A (or DNMT3A–DNMT3L) or to TET1 catalytic domain can write or erase methylation at targeted loci, allowing causal tests. Persistence of edits varies by locus and context.
- **Metabolic and dietary modulation**: SAM availability (through methionine, folate, vitamin B12, choline, and betaine) and TET cofactors (vitamin C, α-ketoglutarate) influence methylation capacity.

### Common Misconceptions

- **"Methylation always silences genes."** Promoter CpG island methylation is strongly repressive, but gene-body methylation correlates with expression, and effects on enhancers and insulators vary.
- **"CpG islands are methylated."** Most are unmethylated in normal somatic tissue. Their methylation is the exception and is associated with stable silencing.
- **"Bisulfite sequencing measures 5mC only."** It cannot distinguish 5mC from 5hmC without additional chemistry.
- **"DNA methylation is permanent."** It is stable through divisions but actively reprogrammed in development and dynamically altered at enhancers.
- **"DNMT2 is a DNA methyltransferase."** Despite the name, its major substrate is tRNA.
- **"Epigenetic clocks measure biological age definitively."** They are correlated predictors, and their biological meaning remains under investigation.
- **"Methylation changes in disease are always causal."** Many are consequences of cell composition shifts or other processes, so cell-type heterogeneity must be accounted for in analyses.

**Conclusion**

DNA methylation is a chemically stable, heritable modification, chiefly 5mC at CpG sites in vertebrates, installed by DNMT3A/B, maintained by DNMT1 with UHRF1, and removed by passive dilution or TET-mediated oxidation. It cooperates with histone modifications and readers such as MBD proteins to regulate gene expression, silence transposons, enforce imprinting, stabilize X inactivation, and define cell identity. Its disruption is a hallmark of cancer and underlies several developmental disorders, and it provides measurable biomarkers, from epigenetic clocks to cancer detection assays. Open questions include the prevalence and function of non-CpG and adenine methylation in animals, the causal role of methylation changes in aging and complex disease, and the durability of targeted epigenome edits.

**Related Topics**

- DNMT structure and catalytic mechanism
- TET enzymes and oxidized cytosine derivatives
- CpG islands and promoter regulation
- Genomic imprinting and imprinting disorders
- X-chromosome inactivation
- Epigenetic reprogramming in germline and early embryo
- MBD proteins and MeCP2
- Crosstalk between DNA methylation and histone modifications
- RNA-directed DNA methylation in plants
- Bisulfite sequencing and EM-seq analysis pipelines
- Epigenetic clocks and aging
- Cancer epigenetics and hypomethylating agents
- Epigenome editing (dCas9–DNMT3A and dCas9–TET1)
- Cell-free DNA methylation for liquid biopsy
- Transgenerational epigenetic inheritance