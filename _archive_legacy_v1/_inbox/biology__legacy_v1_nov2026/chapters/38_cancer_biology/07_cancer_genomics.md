## Cancer Genomics


Cancer genomics is the systematic study of the DNA and RNA alterations that arise in tumor cells, the processes that generate them, and how they shape tumor behavior, evolution, diagnosis, and treatment. It integrates sequencing technologies, statistical genetics, bioinformatics, and clinical oncology. Large consortia such as The Cancer Genome Atlas (TCGA), the International Cancer Genome Consortium (ICGC), the Pan-Cancer Analysis of Whole Genomes (PCAWG), and the Hartwig Medical Foundation have cataloged the somatic landscape of tens of thousands of tumors. This reference covers the types of genomic alteration, sequencing and analysis methods, driver identification, mutational processes, tumor evolution, multi-omic and non-coding layers, clinical genomics, public resources, and current limitations.

### Overview and Scope

**Key Points**

- Cancer is a genetic disease of somatic evolution: cells accumulate alterations, and those that confer selective advantage (**driver** alterations) are positively selected, while most alterations are **passengers** with little or no fitness effect.
- Alteration classes include single-nucleotide variants (SNVs), small insertions and deletions (indels), copy-number alterations (CNAs), structural variants (SVs), gene fusions, extrachromosomal DNA (ecDNA), mitochondrial variants, viral integration, and epigenomic changes.
- A typical solid tumor carries from tens to thousands of coding somatic mutations, with extremes of well over 100 mutations per megabase in ultramutated tumors. Pediatric and some hematologic cancers carry far fewer. Values vary by tumor type and assay.
- Only a few dozen to a few hundred genes are recurrently driven across cancers, and each tumor typically harbors a small number of driver events (commonly cited as roughly 2 to 8 coding drivers per tumor; exact counts depend on method and tumor type).
- Oncogenic pathway convergence is common: diverse lesions deregulate a limited set of pathways (RTK-RAS-MAPK, PI3K-AKT, cell cycle, p53, TGF-β, WNT, NOTCH, Hippo, chromatin modification, DNA repair, and others).
- Genomics now directly informs therapy selection, prognosis, minimal residual disease monitoring, and hereditary risk assessment. Approved indications and guideline recommendations change frequently; verify current information before clinical or applied use.

(svg_diagram) The workflow below summarizes a typical tumor-normal genomic analysis pipeline.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Tumor-Normal Genomic Analysis Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="960" height="400" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Tumor-Normal Genomic Analysis Pipeline (svg_diagram)</text>
<rect x="20" y="55" width="150" height="70" rx="8" fill="#dbeafe" stroke="#3b82f6" />
<text x="95" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1. Samples</text>
<text x="95" y="103" text-anchor="middle" font-size="11" fill="#111111">Tumor + matched normal</text>
<text x="95" y="117" text-anchor="middle" font-size="11" fill="#111111">(FFPE, fresh, cfDNA)</text>
<rect x="195" y="55" width="150" height="70" rx="8" fill="#dcfce7" stroke="#22c55e" />
<text x="270" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">2. Sequencing</text>
<text x="270" y="103" text-anchor="middle" font-size="11" fill="#111111">Panel, WES, WGS,</text>
<text x="270" y="117" text-anchor="middle" font-size="11" fill="#111111">RNA-seq, long reads</text>
<rect x="370" y="55" width="150" height="70" rx="8" fill="#fef9c3" stroke="#eab308" />
<text x="445" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">3. Alignment + QC</text>
<text x="445" y="103" text-anchor="middle" font-size="11" fill="#111111">Reference genome,</text>
<text x="445" y="117" text-anchor="middle" font-size="11" fill="#111111">duplicate marking, BQSR</text>
<rect x="545" y="55" width="150" height="70" rx="8" fill="#fae8ff" stroke="#a855f7" />
<text x="620" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">4. Variant calling</text>
<text x="620" y="103" text-anchor="middle" font-size="11" fill="#111111">SNV, indel, CNA, SV,</text>
<text x="620" y="117" text-anchor="middle" font-size="11" fill="#111111">fusions, MSI</text>
<rect x="720" y="55" width="210" height="70" rx="8" fill="#ffedd5" stroke="#f97316" />
<text x="825" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">5. Filtering + annotation</text>
<text x="825" y="103" text-anchor="middle" font-size="11" fill="#111111">Panel of normals, germline</text>
<text x="825" y="117" text-anchor="middle" font-size="11" fill="#111111">filters, consequence, databases</text>
<line x1="170" y1="90" x2="195" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arrg)" />
<line x1="345" y1="90" x2="370" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arrg)" />
<line x1="520" y1="90" x2="545" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arrg)" />
<line x1="695" y1="90" x2="720" y2="90" stroke="#333333" stroke-width="1.5" marker-end="url(#arrg)" />
<path d="M825,125 L825,160 L480,160 L480,185" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#arrg)" />
<rect x="30" y="190" width="200" height="90" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="130" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Driver analysis</text>
<text x="130" y="232" text-anchor="middle" font-size="11" fill="#111111">Recurrence, dN/dS, hotspot</text>
<text x="130" y="248" text-anchor="middle" font-size="11" fill="#111111">and cluster tests,</text>
<text x="130" y="264" text-anchor="middle" font-size="11" fill="#111111">functional annotation</text>
<rect x="260" y="190" width="200" height="90" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="360" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Mutational signatures</text>
<text x="360" y="232" text-anchor="middle" font-size="11" fill="#111111">SBS, DBS, ID, CN, SV</text>
<text x="360" y="248" text-anchor="middle" font-size="11" fill="#111111">signatures; TMB;</text>
<text x="360" y="264" text-anchor="middle" font-size="11" fill="#111111">HRD and MSI status</text>
<rect x="490" y="190" width="200" height="90" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="590" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Clonal architecture</text>
<text x="590" y="232" text-anchor="middle" font-size="11" fill="#111111">Purity, ploidy, cancer cell</text>
<text x="590" y="248" text-anchor="middle" font-size="11" fill="#111111">fraction, subclones,</text>
<text x="590" y="264" text-anchor="middle" font-size="11" fill="#111111">phylogenetic trees</text>
<rect x="720" y="190" width="210" height="90" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="825" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Clinical interpretation</text>
<text x="825" y="232" text-anchor="middle" font-size="11" fill="#111111">Tiered classification,</text>
<text x="825" y="248" text-anchor="middle" font-size="11" fill="#111111">therapy matching,</text>
<text x="825" y="264" text-anchor="middle" font-size="11" fill="#111111">germline follow-up</text>
<rect x="30" y="310" width="900" height="50" rx="8" fill="#f1f5f9" stroke="#94a3b8" />
<text x="480" y="332" text-anchor="middle" font-size="12" fill="#111111">Integration layer: transcriptomics, methylation, proteomics, immune profiling, single-cell and spatial data</text>
<text x="480" y="350" text-anchor="middle" font-size="11" fill="#444444">Schematic only; real pipelines differ by assay, tumor type, and purpose.</text>
</svg>

### Classes of Somatic Genomic Alteration

#### Single-Nucleotide Variants and Indels

- **Missense** substitutions change one amino acid. In oncogenes they cluster at hotspots (for example *KRAS* G12/G13/Q61, *BRAF* V600, *PIK3CA* E542/E545/H1047, *IDH1* R132, *TP53* R175/R248/R273).
- **Nonsense, frameshift, and splice-site** variants are typical of tumor suppressor loss of function (*APC*, *RB1*, *PTEN*, *ARID1A*, *KMT2D*).
- **Synonymous and non-coding variants** are usually passengers, with exceptions (for example *TERT* promoter mutations C228T and C250T that create ETS-factor binding sites and upregulate telomerase).
- Oncogenes tend to show recurrent, activating changes at specific residues, whereas tumor suppressors tend to show distributed truncating variants. This asymmetry is the basis of the "20/20 rule" heuristic for classifying genes (an inference-based rule of thumb rather than a strict criterion).

#### Copy-Number Alterations

- **Focal amplifications** (*ERBB2*, *MYC*, *CCND1*, *CCNE1*, *EGFR*, *MDM2*, *MYCN*) raise oncogene dosage.
- **Homozygous deletions** (*CDKN2A*, *PTEN*, *RB1*) remove tumor suppressors.
- **Arm-level and whole-chromosome gains and losses** (for example gain of 1q, loss of 3p, 17p including *TP53*) are widespread, and many tumors show aneuploidy.
- **Whole-genome doubling (WGD)** is observed in roughly a third of tumors in pan-cancer studies and is associated with chromosomal instability and, often, *TP53* loss.
- **Loss of heterozygosity (LOH)**, including copy-neutral LOH from mitotic recombination, is the usual "second hit" at tumor suppressors.

#### Structural Variants and Fusions

- **Deletions, duplications, inversions, translocations** and complex rearrangements are detected from paired-end, split-read, or long-read data.
- **Oncogenic fusions** include *BCR::ABL1* (chronic myeloid leukemia), *EML4::ALK* (lung), *TMPRSS2::ERG* (prostate), *NTRK* fusions (tissue-agnostic), *FGFR2/3* fusions, and *PML::RARA*.
- **Complex events:**
  - **Chromothripsis:** massive localized shattering and reassembly of chromosome segments.
  - **Chromoplexy:** chained translocations involving several chromosomes.
  - **Breakage-fusion-bridge cycles:** repeated dicentric chromosome breakage producing amplification.
  - **Kataegis:** localized hypermutation clusters often attributed to APOBEC activity.

#### Extrachromosomal DNA (ecDNA)

ecDNA consists of circular, acentric DNA elements that carry amplified oncogenes (*MYC*, *EGFR*, *MYCN*, *CDK4*). They lack centromeres and therefore segregate unevenly at mitosis, giving rise to rapid copy-number heterogeneity and high oncogene expression owing to open chromatin and enhancer hijacking. ecDNA is associated with aggressive disease and therapy resistance in several tumor types, and is under active investigation as a therapeutic target.

#### Mitochondrial, Viral, and Transposable Element Alterations

- **Mitochondrial DNA** carries somatic variants whose functional impact is context-dependent and often unclear.
- **Viral integration** (HPV in cervical and oropharyngeal cancer, HBV in hepatocellular carcinoma, EBV, Merkel cell polyomavirus) can disrupt host genes or amplify viral oncogenes.
- **Retrotransposition** (LINE-1 insertions) occurs in many epithelial tumors, particularly colorectal and esophageal cancers.

#### Germline Contribution

Roughly 5 to 10% of cancer patients carry a pathogenic germline variant in a cancer predisposition gene (*BRCA1/2*, *TP53*, *ATM*, *CHEK2*, *PALB2*, mismatch repair genes, and others); the percentage depends on tumor type and cohort ascertainment. Tumor-only sequencing can reveal variants that are possibly germline, and confirmation requires testing of normal tissue.

### Sequencing Technologies and Study Design

| Approach | Coverage | Strengths | Limitations |
| --- | --- | --- | --- |
| Targeted gene panel | Tens to hundreds of genes, very high depth (often several hundred to thousands of ×) | Cost-effective, sensitive for low-allele-fraction variants, clinically established | Limited discovery; TMB and signature estimates are less precise |
| Whole-exome sequencing (WES) | About 1 to 2% of the genome (coding regions), typically 100 to 200× | Captures coding drivers genome-wide; good for TMB | Misses non-coding and most SVs |
| Whole-genome sequencing (WGS) | Entire genome, typically 30 to 100× | Complete SV, CNA, non-coding, and signature analysis | Cost, storage, and computing demand |
| RNA sequencing | Transcriptome | Expression, fusions, splicing, allele-specific expression, immune profiling | RNA quality in FFPE; indirect for DNA changes |
| Long-read sequencing (PacBio HiFi, Oxford Nanopore) | Entire genome or targeted | Resolves complex SVs, haplotypes, repeats, and native methylation | Higher per-base error (platform- and chemistry-dependent), cost |
| Single-cell DNA/RNA sequencing | Individual cells | Resolves intra-tumor heterogeneity and cell states | Allelic dropout, amplification bias, cost |
| Bisulfite or enzymatic methylation sequencing, array-based methylation | CpG methylation | Epigenetic subtyping, cell-of-origin, cfDNA classification | Tumor purity and cell-mixture confounding |
| ATAC-seq, ChIP-seq, Hi-C | Chromatin accessibility, histone marks, 3D structure | Non-coding regulatory and enhancer analyses | Technical complexity |
| Circulating tumor DNA (ctDNA) assays | Plasma cfDNA | Non-invasive, tracks clonal evolution and residual disease | Low tumor fraction limits sensitivity in early-stage disease |

**Design considerations:**

- **Matched normal** tissue (blood or adjacent normal) is the best way to separate somatic from germline variants. Tumor-only analyses depend on population databases (gnomAD) and panels of normals and are less specific.
- **Tumor purity** (fraction of cancer cells) and **ploidy** strongly influence sensitivity and copy-number inference.
- **Sample type:** formalin-fixed paraffin-embedded (FFPE) material produces cytosine deamination artifacts (C>T) and fragmentation, so artifact filtering is essential.
- **Sequencing depth** requirements scale inversely with the variant allele fraction (VAF) one hopes to detect. For subclonal variants at about 5% VAF, higher depth is needed than for clonal heterozygous variants at about 50% (assuming a diploid, pure sample).

**Sensitivity example.** If a variant is present at VAF $f$ and the depth is $d$, the number of variant reads is approximately binomial with parameters $d$ and $f$. The probability of observing at least $k$ variant reads is:

$$P(X \ge k) = 1 - \sum_{i=0}^{k-1} \binom{d}{i} f^{i} (1-f)^{d-i}$$

For $f = 0.05$ and $d = 100$, the expected number of variant reads is 5, so a caller requiring $k = 4$ would miss a nontrivial fraction of such variants (roughly one in four by this model). Real callers also account for base quality, mapping quality, and strand bias.

### Bioinformatics Workflow

#### From Reads to Variants

1. **Quality control:** assess read quality, adapter content, and contamination (FastQC, fastp, tools for sample cross-contamination and sample swap checks).
2. **Alignment** to a reference genome (GRCh38 is common; T2T-CHM13 is an emerging alternative) using BWA-MEM or minimap2 for long reads.
3. **Post-alignment processing:** duplicate marking, base quality score recalibration where applicable.
4. **Somatic variant calling:**
   - SNVs and indels: Mutect2, Strelka2, VarDict, VarScan, and consensus approaches that combine callers.
   - Copy number: GATK CNV, CNVkit, FACETS, Sequenza, ASCAT, PURPLE, ABSOLUTE.
   - Structural variants: Manta, GRIDSS, DELLY, SvABA, LUMPY, with tools for linking events.
   - Fusions (RNA): STAR-Fusion, Arriba, FusionCatcher.
   - MSI: MSIsensor, MANTIS.
5. **Filtering:** panel of normals, strand bias, mapping quality, germline resource filters, oxidative (OxoG) and FFPE artifact filters, minimum VAF and depth thresholds.
6. **Annotation:** variant effect predictors (VEP, ANNOVAR, SnpEff) and databases (ClinVar, COSMIC, OncoKB, CIViC, gnomAD, dbNSFP, AlphaMissense and other pathogenicity predictors).

```mermaid
flowchart TD
    A["Raw reads (FASTQ)"] --> B["QC and trimming"]
    B --> C["Alignment to reference (BWA-MEM / minimap2)"]
    C --> D["Duplicate marking and recalibration"]
    D --> E1["SNV / indel calling"]
    D --> E2["Copy-number calling"]
    D --> E3["SV calling"]
    A --> E4["RNA-seq: fusions and expression"]
    E1 --> F["Artifact and germline filtering"]
    E2 --> F
    E3 --> F
    E4 --> F
    F --> G["Annotation (VEP, ClinVar, COSMIC, OncoKB)"]
    G --> H["Driver, signature, clonality, TMB, HRD, MSI analysis"]
    H --> I["Report and tiered interpretation"]
```

#### Tumor Mutational Burden

TMB is the number of somatic coding mutations per megabase of sequenced territory:

$$\text{TMB} = \frac{N_{\text{eligible somatic mutations}}}{L_{\text{covered coding Mb}}}$$

Definitions vary by assay (whether synonymous variants are counted, which variants are filtered, the panel footprint), so values from different panels are not directly interchangeable without harmonization. A threshold of 10 mutations per megabase has been used in some clinical contexts for immunotherapy selection, but its utility differs across tumor types.

### Identifying Cancer Driver Genes and Mutations

Driver discovery distinguishes mutations under positive selection from background mutation processes.

**Core approaches:**

- **Recurrence above background:** MutSig2CV, OncodriveFML, and similar methods test whether a gene is mutated more often than expected given gene length, expression, replication timing, and local mutation rate.
- **Selection-based inference (dN/dS):** the ratio of nonsynonymous to synonymous substitution rates, estimated with trinucleotide-context correction (for example dNdScv). A ratio greater than 1 indicates positive selection, less than 1 negative (purifying) selection.

$$\omega = \frac{dN}{dS}$$

- **Hotspot and clustering methods:** OncodriveCLUSTL, 3D protein-structure clustering, and methods that test recurrent residues.
- **Functional impact scoring:** CHASM, CADD, REVEL, AlphaMissense, and others (predictions only, not proof of function).
- **Copy-number driver discovery:** GISTIC2 identifies recurrently amplified or deleted regions by scoring amplitude and frequency, then determines significant peaks.
- **Pathway- and network-level approaches** detect enrichment of mutations within pathways even when individual genes are rare.
- **Functional screening** (CRISPR knockout, CRISPRi/a, base editing screens, deep mutational scanning) provides experimental validation.

**Long tail.** After removing the well-known drivers, a "long tail" of infrequently mutated genes remains. Distinguishing rare drivers from passengers requires larger cohorts and functional follow-up. The number of cancer genes reported in curated lists (for example the COSMIC Cancer Gene Census) continues to grow as additional cohorts are analyzed.

**Gene roles:**

| Role | Alteration pattern | Examples |
| --- | --- | --- |
| Oncogene | Recurrent missense hotspots, amplification, activating fusions | *KRAS*, *BRAF*, *PIK3CA*, *EGFR*, *MYC*, *ERBB2*, *ALK* |
| Tumor suppressor | Truncating mutations, deletions, LOH, methylation silencing | *TP53*, *RB1*, *PTEN*, *APC*, *CDKN2A*, *NF1*, *BRCA1/2* |
| Dual or context-dependent | Tissue-specific role | *NOTCH1*, *EZH2*, *KMT2D* |

### Mutational Processes and Signatures

A **mutational signature** is a characteristic pattern of mutation types left by a specific mutational process. For single-base substitutions, mutations are classified into 96 trinucleotide contexts (6 pyrimidine-reference substitution classes times 16 flanking-base combinations). Signatures are extracted by non-negative matrix factorization:

$$M \approx P \times E$$

where $M$ is the $96 \times G$ matrix of mutation counts across $G$ genomes, $P$ is the $96 \times K$ signature matrix, and $E$ is the $K \times G$ exposure matrix. COSMIC catalogs SBS (single-base substitution), DBS (doublet-base substitution), ID (indel), CN (copy-number), and SV signatures.

| Process | Representative signatures (COSMIC v3 numbering) | Interpretation |
| --- | --- | --- |
| Aging (clock-like) | SBS1, SBS5 | Spontaneous 5-methylcytosine deamination; SBS5 etiology less certain |
| APOBEC3A/B | SBS2, SBS13 | Cytosine deamination at TCW motifs; kataegis |
| HR deficiency | SBS3, ID6 | BRCA1/2 and related HR defects |
| Tobacco smoking | SBS4 (and ID3, DBS2) | Benzo[a]pyrene adducts |
| Mismatch repair deficiency | SBS6, SBS15, SBS21, SBS26, SBS44 | MSI, indel enrichment at repeats |
| UV light | SBS7a/b/c/d, DBS1 | C>T at dipyrimidines and CC>TT doublets |
| POLE/POLD1 proofreading defects | SBS10a/b, SBS14 | Ultramutation |
| Aristolochic acid | SBS22 | Adenine adducts |
| Aflatoxin | SBS24 | Guanine adducts in liver cancer |
| Chemotherapy exposure | SBS11 (temozolomide), SBS31/35 (platinum) | Therapy-induced mutagenesis |

Signature assignments are statistical associations, and many signatures have uncertain or multiple etiologies. Confident signature attribution requires adequate mutation counts (WGS is preferred; WES and small panels have limited resolution).

**Mutation timing and strand biases.** Transcriptional strand asymmetry, replication strand asymmetry, and replication-timing correlations provide clues to the underlying process (for example, transcription-coupled repair leaves strand bias for bulky-adduct signatures).

### Intratumor Heterogeneity and Clonal Evolution

Tumors are populations of genetically distinct cells that evolve under selection, drift, and therapy.

- **Clonal mutations** are present in all cancer cells (they arose before the last clonal expansion). **Subclonal mutations** are present in only a fraction.
- **Cancer cell fraction (CCF)** estimates the proportion of cancer cells carrying a mutation, derived from VAF, purity, and local copy number. For a mutation present in a single copy per cell:

$$\text{VAF} = \frac{\text{CCF} \cdot \rho \cdot m}{\rho \cdot N_{T} + (1-\rho) \cdot 2}$$

where $\rho$ is tumor purity, $m$ is the number of mutated copies per cancer cell, and $N_T$ is the total tumor copy number at the locus. Tools such as PyClone-VI, SciClone, CCube, and PhyloWGS use such models to cluster mutations into subclones and infer phylogenies.

- **Evolutionary models:** linear, branched, neutral (Big Bang), and punctuated evolution have been proposed. Evidence for neutral evolution in some tumors coexists with evidence for strong selection in others.
- **Early events:** pan-cancer timing analyses suggest many driver events (such as *APC* loss in colorectal cancer, *KRAS* in pancreatic cancer, and some CNAs) occur early, sometimes years to decades before diagnosis, while WGD and some structural events are later. Timing estimates are model-dependent and involve assumptions about mutation rates (an inference from molecular clock analyses).
- **Metastasis:** metastases frequently share truncal drivers with the primary tumor but can diverge by seeding from distinct subclones and can show polyclonal seeding. Cross-metastatic seeding is also described.
- **Therapy-driven evolution:** treatment selects pre-existing or newly arising resistant clones (for example *EGFR* T790M and C797S after EGFR inhibition; *BRCA* reversion mutations after PARP inhibitor therapy; *KRAS* and *EGFR* alterations after anti-EGFR therapy in colorectal cancer).
- **Spatial and single-cell approaches** reveal that clones can be spatially structured, with implications for the representativeness of a single biopsy.
- **Normal-tissue somatic evolution:** phenotypically normal tissues (skin, esophagus, endometrium, blood) harbor clones with driver mutations (for example clonal hematopoiesis involving *DNMT3A*, *TET2*, *ASXL1*). This indicates that driver mutations alone are not sufficient for malignancy.

### Pan-Cancer Landscape and Molecular Subtypes

Pan-cancer studies (TCGA PanCancer Atlas, PCAWG) have produced several broadly accepted observations:

- Tumors cluster better by **tissue or cell of origin** than by pathway alterations alone, although some "pan-cancer" molecular groups cross organ boundaries (for example squamous-like tumors from different organs; *HER2*-amplified cancers).
- **Mutation burden** varies by more than three orders of magnitude between tumor types, from very low in pediatric tumors such as rhabdoid tumors to very high in melanoma, lung, and MMR-deficient or POLE-mutant cancers.
- Representative tumor-type genomic features:

| Tumor | Common genomic features |
| --- | --- |
| Lung adenocarcinoma | *EGFR*, *KRAS*, *STK11*, *KEAP1*, *ALK* and *ROS1* fusions, *MET* exon 14 skipping, *TP53* |
| Colorectal | *APC*, *TP53*, *KRAS*, *BRAF* V600E, *PIK3CA*; MSI-high subset; CpG island methylator phenotype |
| Breast | *PIK3CA*, *TP53*, *GATA3*, *CDH1*, *ERBB2* amplification, *ESR1* ligand-binding domain mutations on endocrine therapy |
| Prostate | *TMPRSS2::ERG*, *SPOP*, *PTEN*, *AR* alterations, *BRCA2*, *TP53*; neuroendocrine transdifferentiation with *RB1* and *TP53* loss |
| Glioblastoma (IDH-wildtype) | *EGFR* amplification, *PTEN*, *CDKN2A/B*, *TERT* promoter mutation, chromosome 7 gain/10 loss |
| Melanoma | *BRAF* V600E, *NRAS*, *NF1*; UV signature; high TMB |
| Pancreatic ductal adenocarcinoma | *KRAS* (about 90%), *TP53*, *CDKN2A*, *SMAD4* |
| Chronic myeloid leukemia | *BCR::ABL1* |
| Ovarian high-grade serous | *TP53* (near-universal), HR deficiency, *CCNE1* amplification, extensive copy-number alterations |

Frequencies are approximate and vary between cohorts, ancestries, and annotation methods.

- **Pediatric cancers** have fewer point mutations, a higher proportion of fusion, structural, and epigenetic drivers, and more germline predisposition.
- **Ancestry** affects variant frequencies (for example *EGFR* mutation rates in lung cancer among East Asian populations), and under-representation of non-European ancestries in reference datasets limits variant interpretation and polygenic risk modeling.

### Oncogenic Pathways Revealed by Genomics

```mermaid
flowchart LR
    RTK["RTK amplification or mutation: EGFR, ERBB2, MET, FGFR"] --> RAS["RAS-RAF-MEK-ERK"]
    RTK --> PI3K["PI3K-AKT-mTOR"]
    RAS --> PROL["Proliferation and survival"]
    PI3K --> PROL
    PTEN["PTEN loss"] --> PI3K
    CC["Cell cycle: CDKN2A, RB1, CCND1, CDK4/6, CCNE1"] --> PROL
    P53["TP53 pathway: TP53, MDM2, ATM, CHEK2"] --> GI["Genome instability and survival of damaged cells"]
    WNT["WNT: APC, CTNNB1"] --> PROL
    CHR["Chromatin and epigenetics: ARID1A, KMT2D, DNMT3A, IDH1/2, EZH2"] --> TX["Transcriptional reprogramming"]
    DDR["DNA repair: BRCA1/2, MMR genes, POLE"] --> GI
    TX --> PROL
    GI --> PROL
```

### Non-Coding and Regulatory Genomics

Roughly 98% of the genome is non-coding. Findings from WGS include:

- **Promoter mutations:** recurrent *TERT* promoter variants in melanoma, glioma, bladder, and others.
- **Enhancer hijacking:** structural rearrangements that reposition enhancers near oncogenes (for example *GATA2* enhancer repositioning near *MECOM* in inv(3)/t(3;3) leukemia; *MYC* enhancer relocation).
- **Non-coding RNAs and splicing:** recurrent splicing factor mutations (*SF3B1*, *U2AF1*, *SRSF2*) in myeloid neoplasms and some solid tumors alter splicing patterns.
- **Topologically associating domain (TAD) boundary disruption** (for example *IDH*-mutant gliomas with CTCF-site hypermethylation that disrupts insulation around *PDGFRA*).
- **Challenges:** background mutation rates vary with chromatin state, replication timing, and local sequence context, which produces false-positive recurrence signals. Experimental validation is typically required.

### Epigenomics and Transcriptomics in Cancer Genomics

- **DNA methylation:** promoter hypermethylation silences tumor suppressors (*MLH1*, *CDKN2A*, *BRCA1*, *MGMT*); global hypomethylation contributes to genomic instability. The CpG island methylator phenotype (CIMP) defines subsets of colorectal cancer and glioma. Methylation profiles are used for CNS tumor classification and for cell-of-origin inference.
- **Histone and chromatin regulators** (*KMT2C/D*, *ARID1A*, *SMARCA4*, *EZH2*, *H3F3A* K27M and G34R/V) are mutated in many cancers, defining entities such as H3 K27-altered diffuse midline glioma.
- **Oncometabolites:** *IDH1/2* mutations produce 2-hydroxyglutarate, which inhibits α-ketoglutarate-dependent demethylases and drives hypermethylation. *SDH* and *FH* mutations cause analogous effects via succinate and fumarate.
- **Expression subtyping:** PAM50 in breast cancer, consensus molecular subtypes in colorectal cancer, and other classifiers stratify tumors by transcriptional programs.
- **Immune genomics:** neoantigen prediction, HLA typing and HLA loss of heterozygosity, T-cell receptor repertoire sequencing, and immune deconvolution of bulk expression are used to characterize the tumor microenvironment. Genomic correlates of immune evasion include *B2M* and *JAK1/2* loss, and *PTEN* loss in some contexts.
- **Proteogenomics:** integration of mass-spectrometry proteomics and phosphoproteomics (for example CPTAC) shows that mRNA and protein levels are only partly correlated, and that downstream kinase signaling can reveal dependencies not visible from DNA alone.

### Clinical Cancer Genomics

#### Actionable Alterations and Matched Therapy

| Alteration | Therapy class (examples) | Context |
| --- | --- | --- |
| *EGFR* sensitizing mutations (exon 19 deletion, L858R) | EGFR tyrosine kinase inhibitors | Non-small cell lung cancer |
| *ALK*, *ROS1*, *RET*, *NTRK* fusions | Matched kinase inhibitors | Lung and tissue-agnostic (*NTRK*) |
| *BRAF* V600E | BRAF ± MEK inhibitors (with an EGFR inhibitor in colorectal cancer) | Melanoma, colorectal, others |
| *ERBB2* amplification | HER2-directed antibodies, antibody-drug conjugates, tyrosine kinase inhibitors | Breast, gastric, others |
| *KRAS* G12C | KRAS G12C inhibitors | Lung, colorectal (indications vary) |
| *BRCA1/2* and other HR gene alterations | PARP inhibitors; platinum agents | Ovarian, breast, prostate, pancreatic |
| MSI-high or dMMR, high TMB | Immune checkpoint inhibitors | Tissue-agnostic for MSI-high/dMMR |
| *PIK3CA* mutations | PI3Kα inhibitors with endocrine therapy | HR-positive breast cancer |
| *IDH1* mutations | IDH1 inhibitors | Acute myeloid leukemia, cholangiocarcinoma, some gliomas |
| *FGFR2* fusions, *FGFR3* alterations | FGFR inhibitors | Cholangiocarcinoma, urothelial |
| *MET* exon 14 skipping or amplification | MET inhibitors | Lung |
| *BCR::ABL1* | ABL tyrosine kinase inhibitors | CML, Ph-positive ALL |

Approvals and guideline status change over time and differ by country and regulator. Use curated knowledge bases (OncoKB, CIViC, the ESCAT scale from ESMO, AMP/ASCO/CAP tiers) and current guidelines for decisions.

#### Variant Interpretation Frameworks

- **AMP/ASCO/CAP (2017) tiering of somatic variants:** Tier I (strong clinical significance), Tier II (potential clinical significance), Tier III (unknown significance), Tier IV (benign or likely benign).
- **ACMG/AMP classification for germline variants:** pathogenic, likely pathogenic, variant of uncertain significance (VUS), likely benign, benign.
- **ESCAT** (ESMO Scale for Clinical Actionability of molecular Targets) grades targets from I to X by level of evidence.
- A VUS must not be treated as pathogenic.

#### Liquid Biopsy and Minimal Residual Disease

- **Circulating tumor DNA (ctDNA)** is the fraction of cell-free DNA derived from tumor cells, often well under 1% in early-stage disease.
- Applications include genotyping when tissue is unavailable, detecting resistance mutations, monitoring treatment response, and detecting minimal residual disease (MRD) after curative-intent therapy (tumor-informed assays track patient-specific variants; tumor-naive assays use fixed panels, methylation, or fragmentomics).
- **Confounders:** clonal hematopoiesis variants in white blood cells can be mistaken for tumor variants (matched white-blood-cell sequencing helps).
- Multi-cancer early detection tests based on methylation and fragmentation patterns are under evaluation, and their clinical utility, sensitivity for early-stage disease, and false-positive rates remain active research questions.

#### Hereditary Testing

- Multigene germline panels are used for patients meeting family history or tumor-based criteria (for example *BRCA1/2* testing in pancreatic, ovarian, metastatic prostate, and certain breast cancers; MMR testing in colorectal and endometrial cancers).
- Tumor profiling may reveal incidental germline variants. Consent, counseling, and cascade testing of relatives are essential considerations.

#### Precision Oncology Trials

Basket, umbrella, and platform trials (for example NCI-MATCH, TAPUR, Lung-MAP, I-SPY2) test therapies matched to genomic features rather than organ of origin. Results show that actionability depends strongly on tumor context: for example, *BRAF* V600E inhibition works well in melanoma but has limited single-agent effect in colorectal cancer because of feedback EGFR activation.

### Public Data Resources and Tools

| Resource | Content |
| --- | --- |
| TCGA / GDC (Genomic Data Commons) | Multi-omic data for over 10,000 tumors across about 33 cancer types |
| ICGC / ICGC ARGO | International genomic and clinical datasets |
| PCAWG | About 2,600 whole genomes across tumor types |
| COSMIC | Curated somatic mutations, signatures, Cancer Gene Census |
| cBioPortal | Interactive exploration of cancer genomics datasets |
| OncoKB, CIViC, My Cancer Genome | Clinical-evidence knowledge bases |
| ClinVar, gnomAD | Variant-level clinical classifications and population frequencies |
| DepMap / CCLE | Cancer cell-line genomics, dependency maps from CRISPR and RNAi screens |
| GENIE (AACR Project GENIE) | Real-world clinical-grade sequencing data from many institutions |
| MSK-IMPACT, FoundationOne, and similar datasets | Clinical panel sequencing cohorts |
| Hartwig Medical Foundation | Metastatic cancer WGS with clinical outcomes |
| CPTAC | Proteogenomic data |
| Human Cell Atlas, Tumor Immune Cell Atlas, HTAN | Single-cell and spatial atlases |

Access policies (controlled versus open) and consent restrictions differ across resources.

### Worked Examples

**Example**

*Classifying a gene as an oncogene or tumor suppressor from mutation patterns.* Suppose a gene has 120 coding mutations across a cohort: 70 are missense variants concentrated at two residues, 5 are truncating, and the remainder are scattered missense variants. The hotspot concentration and low truncating fraction fit an oncogene pattern. If instead 65 of 120 were truncating and distributed along the gene, a tumor suppressor pattern would be inferred. This is a heuristic, and functional validation or pathway context is required for conclusions.

*Interpreting a tumor sequencing report.* A lung adenocarcinoma panel reports: *EGFR* exon 19 deletion (VAF 38%), *TP53* R273H (VAF 41%), *MET* amplification, TMB 4 mut/Mb, MSS. Interpretation:

- The *EGFR* exon 19 deletion is a Tier I alteration, with approved EGFR TKI therapy available in this tumor type.
- *TP53* R273H is a hotspot, likely clonal (similar VAF), and is generally prognostic rather than directly targetable.
- *MET* amplification may be a primary driver or an acquired resistance mechanism after EGFR TKI therapy, so the clinical history (treatment-naive or progression on a TKI) affects interpretation.
- Low TMB and MSS suggest limited benefit from immune checkpoint blockade as monotherapy (a probabilistic expectation, not a rule).

*Python: estimating tumor mutational burden and clonality from a toy variant table.*

```python
import pandas as pd

# Toy somatic variant table
variants = pd.DataFrame({
    "gene":   ["TP53", "KRAS", "APC", "PIK3CA", "NF1", "GENE_A", "GENE_B", "GENE_C"],
    "type":   ["missense", "missense", "nonsense", "missense", "frameshift",
               "synonymous", "missense", "missense"],
    "vaf":    [0.42, 0.40, 0.38, 0.12, 0.10, 0.41, 0.09, 0.43],
    "depth":  [180, 200, 160, 210, 190, 150, 175, 205],
})

panel_mb = 1.2  # covered coding territory in megabases (assumed)

# Count coding, non-synonymous variants toward TMB (a common but assay-specific choice)
eligible = variants[variants["type"] != "synonymous"]
tmb = len(eligible) / panel_mb

# Simple clonality heuristic: assume diploid, copy-neutral, purity 0.8, heterozygous clonal
purity = 0.8
expected_clonal_vaf = purity / 2.0  # = 0.40
eligible = eligible.assign(
    ccf=(eligible["vaf"] / expected_clonal_vaf).clip(upper=1.0)
)
eligible = eligible.assign(
    status=lambda d: d["ccf"].apply(lambda x: "clonal" if x >= 0.8 else "subclonal")
)

print(f"TMB = {tmb:.2f} mutations/Mb")
print(eligible[["gene", "vaf", "ccf", "status"]].round(2).to_string(index=False))
```

**Output**

```plaintext
TMB = 5.83 mutations/Mb
  gene  vaf  ccf   status
  TP53 0.42 1.00   clonal
  KRAS 0.40 1.00   clonal
   APC 0.38 0.95   clonal
PIK3CA 0.12 0.30 subclonal
   NF1 0.10 0.25 subclonal
GENE_B 0.09 0.22 subclonal
GENE_C 0.43 1.00   clonal
```

The heuristic treats every variant as a heterozygous, copy-neutral mutation in a diploid region. Real clonality analysis must incorporate local copy number, LOH, and uncertainty in purity, because the same VAF can correspond to very different CCFs in amplified or deleted regions. Behavior of such toy calculations will differ from production tools.

*Estimating the expected VAF of a clonal heterozygous mutation.* In a tumor with purity $\rho = 0.6$ at a diploid, copy-neutral locus, the expected VAF of a clonal heterozygous mutation (one mutated copy per cancer cell) is:

$$\text{VAF} = \frac{\rho \cdot 1}{\rho \cdot 2 + (1-\rho) \cdot 2} = \frac{\rho}{2} = 0.30$$

A clonal mutation at 30% VAF is therefore expected for a 60% pure sample, and a mutation at 15% VAF in the same sample would correspond to a subclone present in about half of the cancer cells (assuming the same copy-number state).

### Limitations, Pitfalls, and Ethical Considerations

- **Passenger versus driver confusion:** high-frequency mutations in long genes (*TTN*, *MUC16*) or late-replicating regions often reflect background mutation rates rather than selection.
- **Sampling bias:** a single biopsy may miss subclones, and metastatic sites can differ from the primary tumor.
- **Technical artifacts:** FFPE damage, sequencing errors, alignment ambiguity in repeats and segmental duplications, and index hopping can all produce false positives.
- **Low purity and ploidy errors** distort copy-number and clonality estimates.
- **Germline versus somatic misclassification** in tumor-only sequencing, including clonal hematopoiesis variants in blood-derived DNA.
- **Biomarker thresholds are context-specific:** TMB, HRD score, and MSI cutoffs are assay-dependent and tumor-type-dependent.
- **Reference bias and ancestry bias:** under-representation of non-European populations in cohorts leads to higher rates of VUS and miscalibrated predictions in under-represented groups.
- **Correlation does not equal causation:** a mutation associated with a phenotype is not necessarily causative, and many putative drivers lack functional evidence.
- **Multiple-testing burden:** genome-wide tests need stringent correction (for example false discovery rate control).
- **Data privacy and consent:** genomic data are inherently identifying. Policies on data sharing, return of results, incidental findings, and re-contact must be defined at the study design stage.
- **Equity and access:** access to comprehensive profiling and matched therapies is uneven across regions and health systems.
- **Reproducibility:** pipeline version, reference genome build, caller choice, and filter parameters can change results. Record provenance and use containerized, version-controlled workflows (Nextflow, Snakemake, WDL).

**Conclusion**

Cancer genomics has transformed cancer from an organ-defined set of diseases into a collection of molecularly defined entities arising from a limited repertoire of alterations, mutational processes, and evolutionary dynamics. Sequencing of tumors reveals driver genes and pathways, signatures that record past exposures and repair defects, clonal architecture that explains progression and resistance, and non-coding and epigenomic layers that regulate oncogenic programs. Clinically, genomic profiling guides targeted therapy, immunotherapy selection, hereditary risk assessment, and disease monitoring through ctDNA. Rigorous study design, appropriate matched normal controls, careful bioinformatics, awareness of artifacts and biases, and cautious interpretation of variants are central to extracting reliable conclusions. As long-read, single-cell, spatial, and multi-omic technologies mature, the field is moving toward integrated models of tumor ecosystems rather than lists of mutations.

**Related Topics**

- Oncogenes and tumor suppressor genes
- Cell cycle dysregulation and DNA repair defects in cancer
- Mutational signatures and mutational processes
- Tumor heterogeneity and clonal evolution
- Liquid biopsy, ctDNA, and minimal residual disease
- Precision oncology and targeted therapy resistance
- Cancer epigenetics and chromatin regulators
- Tumor immunology, neoantigens, and immunotherapy biomarkers
- Single-cell and spatial transcriptomics of tumors
- Hereditary cancer syndromes and genetic counseling
- Computational methods: variant calling, driver detection, and phylogenetic inference
- Clonal hematopoiesis and somatic evolution in normal tissues