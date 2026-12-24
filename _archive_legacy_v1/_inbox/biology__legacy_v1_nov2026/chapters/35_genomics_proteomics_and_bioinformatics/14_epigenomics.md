## Epigenomics


### Overview

**Epigenetics** is the study of heritable (through cell division, and in some cases across generations) changes in gene regulation that do not involve changes to the underlying DNA sequence. **Epigenomics** is the genome-wide study of these regulatory layers. The complete set of epigenetic marks in a cell is its **epigenome**.

The same genome can produce hundreds of distinct cell types (neurons, hepatocytes, T cells) because each type uses a different regulatory program. The epigenome is a major carrier of that program: it records which genes are accessible, which are silenced, and which regulatory elements are active.

**Key Points**

- Epigenomic information is stored in several interacting layers: **DNA methylation**, **histone modifications and variants**, **chromatin accessibility**, **three-dimensional genome architecture**, and **non-coding RNAs**.
- Unlike the genome, the epigenome differs between cell types, changes with development, age, environment and disease, and is potentially reversible.
- Assays measure marks in bulk tissue (an average over many cells) or, increasingly, in single cells. Bulk data from mixed tissues can reflect changes in cell-type composition rather than within-cell changes.
- Most epigenomic data are **correlative**: a mark associated with expression does not by itself prove it causes expression. Causal tests require perturbation (for example epigenome editing).
- Interpretation depends on the reference genome build, the assay's resolution, normalization, and the statistical treatment of replicates.

---

### Prerequisites

**We need these first because** every assay and analysis below reads, maps or counts features defined by these concepts.

#### DNA, chromatin and the nucleosome

- DNA in eukaryotes is packaged with proteins into **chromatin**. The basic repeating unit is the **nucleosome**: about 147 base pairs of DNA wrapped around a core of eight **histone** proteins (two each of H2A, H2B, H3 and H4). Histone **H1** (the linker histone) binds DNA between nucleosomes.
- Histone proteins have flexible N-terminal **tails** that protrude from the nucleosome and carry chemical modifications.
- **Euchromatin** is generally open, gene-rich and transcriptionally permissive. **Heterochromatin** is generally compact, gene-poor and repressive. These are tendencies along a continuum, not strict categories.

#### Gene regulation vocabulary

- A **promoter** is the DNA region near a gene's start where transcription initiates. An **enhancer** is a distal regulatory element that increases transcription of target genes, often over tens to hundreds of kilobases. A **transcription factor (TF)** is a protein that binds specific DNA sequences (**motifs**) to regulate transcription.
- A **CpG dinucleotide** is a cytosine followed by a guanine in the 5′→3′ direction. A **CpG island** is a region of elevated CpG density, typically found at many gene promoters.

#### Sequencing basics

- **Reads** from high-throughput sequencing are aligned (mapped) to a reference genome. **Coverage** (depth) at a position is the number of reads overlapping it. **Peaks** are genomic regions with significantly more reads than background.
- A **bisulfite** conversion chemically changes unmethylated cytosines to uracil (read as thymine after PCR) while leaving methylated cytosines unchanged. This is the chemical basis of classical methylation sequencing.

---

### The Core Idea: One Genome, Many Epigenomes

**Concrete before abstract.** Consider a gene, *GENE-X*, that is active in liver cells and silent in neurons. Both cell types carry the identical *GENE-X* sequence. What can differ:

| Layer | Liver cell (active) | Neuron (silent) |
| --- | --- | --- |
| Promoter DNA methylation | Low | High |
| Histone marks at promoter | H3K4me3 present (activating) | H3K27me3 present (repressive) |
| Chromatin accessibility | Open (accessible to TFs) | Closed |
| Enhancer state | H3K27ac present, contacts promoter | Inactive, no contact |

No change in sequence is needed to explain the difference in expression. Epigenomics maps each of these layers across the whole genome to infer which elements are active in a given cell type, how regulation changed in disease, or how it responds to exposure.

---

### Layer 1: DNA Methylation

#### Biochemistry

- **5-methylcytosine (5mC)** is cytosine with a methyl group added at carbon 5. In mammals it occurs mainly at CpG sites. About 70–80% of CpGs in typical somatic cells are methylated, with CpG islands usually unmethylated. In some cell types (for example neurons and embryonic stem cells) non-CpG methylation (CpA, CpT, CpC) is also notable.
- **DNA methyltransferases (DNMTs)** add methyl groups:

| Enzyme | Main role |
| --- | --- |
| **DNMT1** | **Maintenance** methylation: copies the methylation pattern onto the new strand after replication (recognizes hemimethylated CpGs, with UHRF1) |
| **DNMT3A, DNMT3B** | ***De novo*** methylation: establishes new patterns (development, differentiation) |
| **DNMT3L** | Regulatory cofactor lacking catalytic activity |

- **Active demethylation:** **TET enzymes** (TET1, TET2, TET3) oxidize 5mC to **5-hydroxymethylcytosine (5hmC)**, then 5-formylcytosine (5fC) and 5-carboxylcytosine (5caC). These are removed by thymine DNA glycosylase (TDG) with base excision repair, restoring unmodified cytosine. **Passive demethylation** occurs when maintenance fails across replication rounds.

#### Functional roles

- Methylation at promoters is generally associated with **stable gene silencing**. Methylation within gene bodies is often positively correlated with expression in many datasets, and its role is debated.
- Key processes: **genomic imprinting** (parent-of-origin-specific expression), **X-chromosome inactivation** in female mammals, **silencing of transposable elements**, and cell-type specification.
- In cancer, a common pattern is **global hypomethylation** (genomic instability, transposon activation) together with **focal hypermethylation** at CpG island promoters of tumor suppressor genes.

#### Methylation metrics

For a given CpG covered by $n_{\text{total}}$ reads, with $n_{\text{meth}}$ reads reporting methylation:

$$\beta = \frac{n_{\text{meth}}}{n_{\text{total}}}$$

On microarrays, a closely related $\beta$ value is computed from methylated ($M$) and unmethylated ($U$) probe intensities:

$$\beta = \frac{M}{M + U + \alpha}$$

where $\alpha$ is a small offset (commonly 100) that stabilizes low-intensity probes. The **M-value** is better behaved statistically for differential testing:

$$M\text{-value} = \log_2\!\left(\frac{M + \alpha}{U + \alpha}\right)$$

**Worked example.** At one CpG, 18 of 30 reads show methylation:

$$\beta = \frac{18}{30} = 0.60$$

A cell population with $\beta = 0.60$ means 60% of the sampled DNA molecules are methylated at that site. It does not tell us whether this reflects a mixture of fully methylated and unmethylated cells, or partial methylation in every cell.

#### Assays

| Method | Principle | Coverage / resolution | Notes |
| --- | --- | --- | --- |
| **WGBS** (whole-genome bisulfite sequencing) | Bisulfite conversion, then sequence the whole genome | Nearly all CpGs, single base | Comprehensive, higher cost and DNA damage; cannot distinguish 5mC from 5hmC |
| **RRBS** (reduced-representation bisulfite sequencing) | Restriction digest (for example MspI) enriches CpG-rich regions | A subset (CpG islands, promoters) | Lower cost, biased coverage |
| **Targeted bisulfite sequencing / capture** | Capture probes select regions | Chosen regions | Efficient for defined panels |
| **Infinium methylation arrays** (for example 450K, EPIC) | Hybridization to probes at defined CpGs | Hundreds of thousands to roughly a million or more predefined CpGs | Inexpensive for large cohorts; limited to the array design; widely used for epigenetic clocks |
| **EM-seq** (enzymatic methyl-seq) | Enzymatic conversion in place of bisulfite | Genome-wide | Gentler on DNA; comparable output to WGBS |
| **oxBS-seq, TAB-seq** | Distinguish 5mC from 5hmC | Single base | Require additional chemistry or subtraction |
| **MeDIP / MBD-seq** | Antibody or protein enrichment of methylated DNA | Regional (hundreds of bases) | No single-base resolution, copy-number and CpG-density bias |
| **Nanopore and PacBio direct detection** | Detect modified bases from signal without conversion | Single molecule, long reads | Phased methylation with haplotypes and repeats; accuracy depends on model and chemistry version |

**Data caveat:** bisulfite converts unmethylated C to T on one strand, which reduces sequence complexity and complicates alignment. Specialized aligners (for example Bismark, bwa-meth) are used. Incomplete conversion produces false-positive methylation calls, so a fully unmethylated spike-in (for example lambda phage DNA) is commonly included to estimate the conversion rate.

#### Analysis

1. **Quality control:** conversion efficiency, coverage distribution, bias in read position (M-bias).
2. **Alignment** with bisulfite-aware aligners, then **methylation calling** per cytosine (for example Bismark methylation extractor, MethylDackel).
3. **Filtering** by minimum coverage (for example ≥ 5–10 reads per CpG is a common convention rather than a universal rule).
4. **Differential methylation:**
   - **DMPs** (differentially methylated positions): individual CpGs.
   - **DMRs** (differentially methylated regions): contiguous CpGs that change together, which are generally more robust and biologically interpretable. Tools include methylKit, DSS, bsseq, dmrseq, and (for arrays) minfi, limma and DMRcate.
5. **Array-specific steps:** background correction, normalization (for example functional normalization, SWAN, noob), probe filtering (cross-reactive probes, probes overlapping SNPs), and batch correction.
6. **Cell-type composition correction:** in blood and other mixed tissues, estimate cell proportions (reference-based methods such as Houseman deconvolution, or reference-free methods) and include them as covariates.
7. **Annotation:** relative to genes, CpG islands, shores (up to about 2 kb from islands), shelves, enhancers and other regulatory regions.

#### Epigenetic clocks

An **epigenetic clock** is a regression model (typically penalized regression, for example elastic net) that predicts age from methylation at a set of CpGs. Examples include the Horvath multi-tissue clock, the Hannum blood clock, and "second-generation" clocks such as PhenoAge and GrimAge, which were trained to predict phenotypes or mortality-related risk.

$$\widehat{\text{age}} = \beta_0 + \sum_{k=1}^{K} \beta_k \, \text{meth}_k$$

**Age acceleration** is the residual of epigenetic age regressed on chronological age. Positive acceleration is associated in many cohort studies with higher risk of adverse health outcomes. [Inference] The associations are statistical and the causal meaning of age acceleration is not established; clock values can also shift with blood-cell composition and technical batch.

---

### Layer 2: Histone Modifications and Variants

#### Histone code concept

Specific amino acids on histone tails are covalently modified. The notation **H3K27me3** reads: histone **H3**, **lysine (K) at position 27**, **tri-methylated**. Common modification types:

| Modification | Abbreviation | Writer family | Eraser family |
| --- | --- | --- | --- |
| Acetylation | ac | HATs (histone acetyltransferases, for example p300/CBP) | HDACs (histone deacetylases) |
| Methylation (mono, di, tri) | me1, me2, me3 | HMTs (histone methyltransferases, for example EZH2, SETD2, MLL/KMT2 family) | KDMs (histone demethylases, for example LSD1, JmjC family) |
| Phosphorylation | ph | Kinases | Phosphatases |
| Ubiquitination | ub | E3 ligases (for example RNF20/40 for H2Bub, PRC1 for H2Aub) | Deubiquitinases |

**"Writers"** add marks, **"erasers"** remove them, and **"readers"** are proteins with domains that recognize specific marks (for example bromodomains bind acetyl-lysine, chromodomains bind methyl-lysine) and recruit further machinery.

#### Common marks and their typical associations

| Mark | Typical genomic location | Typical association |
| --- | --- | --- |
| **H3K4me3** | Active promoters (sharp peaks at transcription start sites) | Active or poised transcription |
| **H3K4me1** | Enhancers (broad around the element) | Enhancer, active or poised |
| **H3K27ac** | Active promoters and enhancers | Distinguishes **active** from poised enhancers |
| **H3K36me3** | Gene bodies of actively transcribed genes | Elongation, splicing, suppression of cryptic transcription |
| **H3K27me3** | Developmental gene promoters, broad domains | Polycomb-mediated repression (PRC2 deposits it) |
| **H3K9me3** | Constitutive heterochromatin, repeats | Stable repression (HP1 binds it) |
| **H3K9me2** | Large domains near the nuclear lamina | Repression |
| **H4K20me1, H3K79me2** | Gene bodies | Transcription-associated |
| **H2AK119ub** | Polycomb-repressed regions | PRC1-mediated repression |
| **γH2AX** (phosphorylated H2AX) | DNA double-strand breaks | DNA damage response |

These associations are **tendencies**. A bivalent promoter, for example, carries both H3K4me3 (activating) and H3K27me3 (repressive) and is common at developmental genes in embryonic stem cells, where it is thought to keep genes silent but ready for activation.

#### Histone variants

Histone variants replace canonical histones and alter nucleosome properties: **H2A.Z** (promoters, regulatory elements), **H3.3** (replication-independent deposition at active genes and regulatory regions), **CENP-A** (centromeres), **macroH2A** (associated with silenced regions including the inactive X), and **H2A.X** (DNA damage signaling).

#### Chromatin states

Hidden Markov or related models combine several marks into discrete **chromatin states**, for example "active promoter," "strong enhancer," "transcribed gene body," "Polycomb repressed," "heterochromatin," and "quiescent." Examples of tools are **ChromHMM** and **Segway**. The Roadmap Epigenomics and ENCODE projects released reference states for many human cell types.

#### Assays

| Method | What it measures | Key points |
| --- | --- | --- |
| **ChIP-seq** (chromatin immunoprecipitation sequencing) | Genomic locations of a histone mark or protein | Crosslink and fragment chromatin, immunoprecipitate with an antibody, sequence the DNA. Requires a high-quality, validated antibody and an input control. Needs relatively many cells |
| **CUT&RUN** | Antibody-directed cleavage by MNase fused to protein A/G | Low background, requires fewer cells, no crosslinking needed |
| **CUT&Tag** | Antibody-directed Tn5 insertion with adapters | Very low input, compatible with single-cell versions; histone marks work well, some transcription factors are harder |
| **Mass-spectrometry-based histone proteomics** | Abundance of modifications (including combinations) | Genome-wide totals but not positions |
| **Native versus cross-linked ChIP** | Histones (native, MNase digestion) vs transcription factors (cross-linked) | Matches sample preparation to target |

#### ChIP-seq analysis workflow

1. **QC and trimming** of reads.
2. **Alignment** (for example Bowtie2, BWA) to the reference genome, removal of duplicates and blacklisted regions (problematic regions with anomalous signal, curated by ENCODE).
3. **Peak calling** against input or IgG control (for example MACS2/MACS3 for narrow marks, with broad-peak mode for H3K27me3 and H3K9me3; SICER2, epic2 as alternatives).
4. **Replicate assessment:** reproducibility by Irreproducible Discovery Rate (IDR), correlation between replicates, **FRiP** (fraction of reads in peaks) as a signal-to-noise indicator.
5. **Signal tracks:** normalized coverage as bigWig, viewed in a genome browser (IGV, UCSC).
6. **Differential binding or occupancy:** DiffBind, csaw, DESeq2/edgeR on read counts in consensus peaks.
7. **Annotation and enrichment:** nearest genes, motif analysis (HOMER, MEME), GO/pathway enrichment (with the caveat that nearest-gene assignment is imperfect).
8. **Normalization considerations:** because standard normalization assumes most regions do not change, global shifts in a mark (for example after inhibiting a writer enzyme) can be hidden. **Spike-in controls** (for example *Drosophila* chromatin added in a fixed ratio) allow quantitative comparison.

**Enrichment (signal over background) fold:**

$$\text{fold enrichment} = \frac{\text{normalized signal}_{\text{IP}}}{\text{normalized signal}_{\text{input}}}$$



---

### Layer 3: Chromatin Accessibility

**Accessible (open) chromatin** is DNA relatively free of nucleosomes and available to TFs and the transcription machinery. Regulatory elements (promoters, enhancers, insulators) are typically accessible when active.

| Method | Principle | Notes |
| --- | --- | --- |
| **ATAC-seq** (assay for transposase-accessible chromatin) | Hyperactive Tn5 transposase inserts sequencing adapters preferentially into open DNA | Few cells (tens of thousands, or single cells), fast protocol. Highly popular |
| **DNase-seq** | DNase I cuts open DNA, hypersensitive sites are sequenced | Established in ENCODE. Requires more material |
| **MNase-seq** | Micrococcal nuclease digests linker DNA; protected fragments reveal nucleosome positions | Maps nucleosome occupancy and spacing |
| **FAIRE-seq** | Formaldehyde-assisted isolation of nucleosome-depleted DNA | Lower signal-to-noise |
| **NOMe-seq, Fiber-seq, SMF** | Methyltransferase footprinting on single molecules | Combine nucleosome and TF footprints on individual DNA molecules |

#### ATAC-seq details

- Paired-end sequencing yields **fragment size distribution** with a nucleosome-free peak (below about 100 bp) and periodic peaks corresponding to mono-, di-, and tri-nucleosomes. A clear periodicity is a QC indicator.
- **Transcription start site (TSS) enrichment** (signal at TSSs relative to flanks) is a standard quality metric. Mitochondrial read fraction is often high and wasted. Reads are shifted by +4/−5 bp to reflect the Tn5 insertion offset.
- **Footprinting** infers TF occupancy from short protected dips within accessible regions. [Inference] Footprint detection is influenced by Tn5 sequence bias and sequencing depth, so footprint-based TF activity should be treated as a hypothesis unless validated.
- Peaks are called with MACS2/MACS3 or similar. Differential accessibility is tested with DiffBind, DESeq2 or edgeR. Motif enrichment in differential peaks suggests which TFs drive differences (chromVAR extends this to single cells).

---

### Layer 4: Three-Dimensional Genome Architecture

The linear genome folds in the nucleus, bringing distant elements into contact.

#### Hierarchy of organization

| Level | Typical scale | Description |
| --- | --- | --- |
| **Chromosome territories** | Whole chromosomes | Each chromosome occupies a preferred nuclear region |
| **A/B compartments** | Megabase | **A** compartments are generally active and gene-rich. **B** compartments are generally inactive and gene-poor |
| **TADs** (topologically associating domains) | Hundreds of kilobases to ~1–2 Mb | Self-interacting domains with boundaries enriched for CTCF and cohesin. Contacts occur preferentially within a domain |
| **Loops** | Tens of kilobases to megabases | Contacts between specific anchors, often convergent CTCF sites, including enhancer-promoter loops |

**Loop extrusion model:** cohesin is thought to extrude a chromatin loop until it is stopped by CTCF bound in a convergent orientation. [Inference] This model explains many observations but remains an active area of research, and details may vary by locus and cell type.

#### Assays

| Method | Principle | Output |
| --- | --- | --- |
| **3C** | Crosslink, digest, ligate, quantify one-versus-one contact by PCR | Targeted contact |
| **4C** | One-versus-all | Contacts of one viewpoint |
| **5C** | Many-versus-many | Targeted region matrix |
| **Hi-C** | All-versus-all with biotin pulldown | Genome-wide contact matrix |
| **Micro-C** | Hi-C using MNase digestion | Nucleosome-resolution contacts |
| **HiChIP, PLAC-seq, ChIA-PET** | Hi-C combined with protein enrichment (for example H3K27ac, cohesin) | Protein-centered loops, higher signal at active elements |
| **Capture Hi-C** | Hi-C with promoter or region capture | High-resolution promoter contacts |
| **Imaging (FISH, multiplexed methods)** | Direct visualization in single cells | Heterogeneity of structures |
| **DamID, SPRITE, GAM** | Alternative proximity or lamina-association strategies | Lamina-associated domains (LADs) and multiway contacts |

#### Hi-C analysis

1. Map read pairs, filter, and assign each to genomic **bins** (for example 5–100 kb depending on depth).
2. Build a **contact matrix** $C_{ij}$ (number of read pairs between bins $i$ and $j$).
3. **Normalize** to remove biases (for example iterative correction, ICE, or Knight–Ruiz balancing), which assumes equal visibility of all loci.
4. **Contact frequency decays with genomic distance** $s$, roughly as a power law:

$$P(s) \propto s^{-\alpha}$$

The exponent $\alpha$ depends on organism, cell type and scale. Observed/expected normalization divides each contact by the expected value at that distance.

5. **Call compartments** (principal component analysis of the correlation matrix), **TADs** (insulation score, directionality index), and **loops** (for example HiCCUPS, Mustache, Chromosight).

**Resolution caveat:** the achievable bin size depends on sequencing depth. Calling loops at high resolution requires very deep libraries.

---

### Layer 5: Non-Coding RNAs

- **Long non-coding RNAs (lncRNAs)** (over about 200 nucleotides) can scaffold chromatin-modifying complexes. Well-known examples: ***XIST***, which coats and silences one X chromosome in female mammals through recruitment of repressive complexes, and ***HOTAIR***, reported to guide PRC2 to targets.
- **Small RNAs:** **piRNAs** guide silencing of transposons in the germline (via PIWI proteins and DNA methylation in mammals), **siRNAs** and **miRNAs** act mostly post-transcriptionally, although siRNA-directed heterochromatin formation is well characterized in yeast and plants (RNA-directed DNA methylation in plants).
- **Enhancer RNAs (eRNAs)**: transcripts produced at active enhancers, whose transcription is often used as a marker of enhancer activity. Whether eRNAs themselves have functions or are by-products of enhancer activity is debated.

---

### Integrating the Layers

```mermaid
flowchart TD
    A["DNA sequence and TF motifs"] --> B["Transcription factor binding"]
    B --> C["Recruitment of writers, erasers, remodelers"]
    C --> D["Histone modifications and variants"]
    C --> E["DNA methylation changes"]
    C --> F["Nucleosome positioning and accessibility"]
    D --> G["Chromatin state"]
    E --> G
    F --> G
    G --> H["3D contacts: loops, TADs, compartments"]
    G --> I["Gene expression output"]
    H --> I
    I --> J["Cell identity and phenotype"]
    J --> K["Environment, signaling, metabolism"]
    K --> C
```

**Reading the diagram:** layers influence each other in loops rather than a single linear chain. TFs recruit enzymes that modify chromatin, chromatin state in turn affects which TFs can bind, and metabolism supplies cofactors for the enzymes (for example acetyl-CoA for histone acetylation, S-adenosylmethionine for methylation, α-ketoglutarate for TET and JmjC demethylase activity).

#### Chromatin remodelers

ATP-dependent **chromatin remodeling complexes** slide, evict or restructure nucleosomes. Main families: **SWI/SNF (BAF)**, **ISWI**, **CHD** and **INO80**. Mutations in remodeling genes (for example *ARID1A* in the BAF complex) are frequent in some cancers.

#### Combining assays

| Question | Typical combination |
| --- | --- |
| Which enhancers are active? | ATAC-seq + H3K27ac ChIP/CUT&Tag + H3K4me1 |
| Which genes does an enhancer regulate? | Hi-C/HiChIP/Capture-C + expression (RNA-seq) + CRISPR perturbation |
| Which TFs drive a state change? | ATAC-seq motif analysis + TF ChIP + RNA-seq of the TF |
| Is silencing stable? | DNA methylation + H3K9me3/H3K27me3 + expression |
| What regulates a disease variant? | GWAS variant overlap with accessible regions + eQTL/caQTL + allele-specific analysis |

---

### Single-Cell Epigenomics

Bulk assays average over cells. Single-cell methods resolve cell types, states and heterogeneity:

| Method | Measures |
| --- | --- |
| **scATAC-seq** | Accessibility per cell |
| **scCUT&Tag / scCUT&RUN** | Histone marks or TF binding per cell (sparser) |
| **scBS-seq, snmC-seq** | DNA methylation per cell |
| **sc Hi-C** | 3D contacts in single cells |
| **Multiome (joint RNA + ATAC)**, **SHARE-seq**, **sci-CAR** | Expression and accessibility from the same cell |
| **Spatial epigenomics** | Marks in tissue with spatial coordinates |

**Challenges:** single-cell epigenomic data are extremely **sparse** (each cell has only two copies of a locus, so each region is usually observed as 0, 1 or 2 events), so analyses aggregate across regions or cells. Typical steps include QC (fragments per cell, TSS enrichment), **dimensionality reduction** (latent semantic indexing, topic modeling), clustering, gene-activity score estimation, peak-to-gene linking, and integration with scRNA-seq. Common toolkits: ArchR, Signac, SnapATAC2, cisTopic.

---

### Epigenomics in Development, Aging and Disease

**Development and cell identity.** Gametes and early embryos undergo large-scale **epigenetic reprogramming** (genome-wide DNA demethylation followed by remethylation), with imprinted loci protected. Differentiation involves progressive silencing of pluripotency genes and activation of lineage-specific enhancers. **Induced pluripotent stem cells (iPSCs)** are produced by reprogramming somatic cells with factors (OCT4, SOX2, KLF4, MYC), which erases many but not all somatic epigenetic marks.

**Imprinting disorders.** Loss or gain of methylation at imprinted loci causes syndromes such as Beckwith-Wiedemann (11p15 region), Prader-Willi and Angelman (15q11–q13) syndromes.

**Cancer.** Recurrent features include promoter CpG island hypermethylation of tumor suppressors, global hypomethylation, altered histone-modifying enzyme genes (*EZH2*, *KMT2D*, *KDM6A*, *SETD2*), mutations in *IDH1/2* that produce 2-hydroxyglutarate (an inhibitor of α-KG-dependent enzymes, giving a hypermethylator phenotype), and oncohistone mutations (for example H3 K27M in diffuse midline gliomas). Epigenetic therapies already in clinical use include DNA methyltransferase inhibitors (azacitidine, decitabine) and HDAC inhibitors (for example vorinostat) for certain hematologic malignancies, and EZH2 inhibitors (tazemetostat) for selected tumors.

**Liquid biopsy.** Tumor-derived cell-free DNA (cfDNA) carries methylation patterns that can indicate tumor presence and tissue of origin, and methylation-based multi-cancer detection tests are under evaluation. [Unverified] Performance (sensitivity, specificity, and stage dependence) varies across studies and tests, so claims should be checked against current clinical evidence.

**Aging.** DNA methylation drifts in characteristic ways with age (epigenetic clocks), histone marks and 3D organization change, and heterochromatin loss is proposed as part of aging.

**Environmental and lifestyle exposures.** Smoking leaves a reproducible methylation signature (for example at *AHRR*). Diet, stress and toxicants have associations with methylation in observational studies. **Epigenome-wide association studies (EWAS)** test for methylation differences linked to traits, and they are vulnerable to confounding (cell composition, batch, genetic variation, reverse causation).

**Transgenerational inheritance.** In plants and some animals (for example *C. elegans*), epigenetic states can be transmitted across generations. In mammals, most marks are erased in germline and early embryo, and evidence for transgenerational transmission in humans is limited and contested. [Speculation] Whether and how often it occurs in humans remains uncertain and is difficult to separate from shared environment and genetics.

**Genetic influence on the epigenome.** Genetic variants can alter methylation (**meQTLs**), accessibility (**caQTLs**) or histone marks (**hQTLs**). Most disease-associated GWAS variants lie in non-coding regions, many overlapping regulatory elements in relevant cell types, so epigenomic maps help interpret them.

---

### Epigenome Editing and Perturbation

| Approach | Mechanism | Use |
| --- | --- | --- |
| **Small-molecule inhibitors** (DNMTi, HDACi, EZH2i, BET inhibitors such as JQ1) | Block enzymes or readers | Test function, therapy |
| **dCas9-effector fusions** | Catalytically dead Cas9 targets an effector to a locus |  |
| dCas9-DNMT3A / DNMT3L | Targeted methylation | Silencing |
| dCas9-TET1 | Targeted demethylation | Activation |
| dCas9-p300 core | Targeted acetylation | Enhancer activation |
| dCas9-KRAB (CRISPRi) | Recruits repressive H3K9me3 machinery | Silencing |
| dCas9-VP64 and relatives (CRISPRa) | Recruit activators | Activation |
| **CRISPR deletion or base editing of regulatory elements** | Changes the DNA | Test necessity of elements |

These tools support causal tests of whether a mark at a given site changes expression, though persistence of an engineered mark after the editor is removed varies by locus and system.

---

### Public Resources and Data Standards

| Resource | Content |
| --- | --- |
| **ENCODE** | Reference epigenomic assays across human and mouse cell types |
| **Roadmap Epigenomics** | Reference epigenomes for human tissues and cell types |
| **IHEC** (International Human Epigenome Consortium) | Coordinated reference epigenomes |
| **Blueprint, 4D Nucleome, GTEx** | Hematopoietic epigenomes, 3D genome data, tissue expression |
| **GEO, SRA, ENA** | Raw and processed data archives |
| **UCSC Genome Browser, WashU Epigenome Browser, IGV** | Visualization |
| **EWAS Atlas / EWAS Catalog** | Curated EWAS results |

**File formats:** FASTQ (reads), BAM/CRAM (alignments), bedGraph/bigWig (signal), BED/narrowPeak/broadPeak (regions), `.hic` / `.cool` / `.mcool` (contact matrices), IDAT (Illumina array raw intensities).

---

### Quality Control Summary

| Assay | Key QC metrics |
| --- | --- |
| **Bisulfite / EM-seq** | Conversion rate (spike-in), mapping rate, coverage distribution, M-bias |
| **Methylation arrays** | Detection p-values, control probes, sex-prediction check, probe filtering |
| **ChIP-seq / CUT&Tag** | Library complexity, FRiP, strand cross-correlation (NSC, RSC), IDR, input/IgG control |
| **ATAC-seq** | TSS enrichment, fragment size periodicity, mitochondrial fraction, duplicate rate |
| **Hi-C** | Fraction of valid cis pairs, long-range cis versus trans ratio, distance-decay curve |
| **Single-cell** | Fragments per cell, TSS enrichment per cell, doublet detection, batch integration |

---

### Python Example: Methylation $\beta$ Values and a Simple DMR Scan

The script simulates CpG-level read counts for two groups, computes $\beta$ and M-values, and applies a sliding-window summary to flag candidate regions. It is a teaching illustration, not a replacement for dedicated tools such as `bsseq` or `DSS`. Random output depends on the NumPy version and seed.

```python
import numpy as np

rng = np.random.default_rng(42)

n_cpg = 40
n_rep = 4
true_diff = np.zeros(n_cpg)
true_diff[15:25] = 0.35          # a region with higher methylation in group B

base = rng.uniform(0.2, 0.8, n_cpg)
cov = rng.integers(15, 40, size=(n_cpg, 2 * n_rep))   # read coverage per CpG per sample


def simulate(group_offset):
    p = np.clip(base + group_offset, 0.01, 0.99)
    meth = rng.binomial(cov[:, : n_rep], p[:, None])
    return meth, cov[:, : n_rep]


meth_a, cov_a = simulate(np.zeros(n_cpg))
meth_b = rng.binomial(cov[:, n_rep:], np.clip(base + true_diff, 0.01, 0.99)[:, None])
cov_b = cov[:, n_rep:]

beta_a = meth_a / cov_a
beta_b = meth_b / cov_b
mean_a, mean_b = beta_a.mean(axis=1), beta_b.mean(axis=1)
delta = mean_b - mean_a


def m_value(meth, total, alpha=0.5):
    return np.log2((meth + alpha) / (total - meth + alpha))


mv_a, mv_b = m_value(meth_a, cov_a), m_value(meth_b, cov_b)

# Per-CpG Welch t statistic on M-values
num = mv_b.mean(axis=1) - mv_a.mean(axis=1)
den = np.sqrt(mv_a.var(axis=1, ddof=1) / n_rep + mv_b.var(axis=1, ddof=1) / n_rep)
t = num / den

# Sliding window of 5 CpGs: flag windows with consistent, large differences
win = 5
flags = []
for i in range(n_cpg - win + 1):
    d = delta[i : i + win]
    if np.all(d > 0.15):
        flags.append((i, i + win - 1, round(float(d.mean()), 3)))

print("Mean delta-beta in true DMR (CpG 15-24):", round(delta[15:25].mean(), 3))
print("Mean delta-beta outside DMR:", round(np.delete(delta, np.arange(15, 25)).mean(), 3))
print("Candidate windows (start, end, mean delta):")
for f in flags:
    print(f)
```

**Output** (illustrative; exact values vary with seed and library version)

```text
Mean delta-beta in true DMR (CpG 15-24): 0.35
Mean delta-beta outside DMR: 0.0
Candidate windows (start, end, mean delta):
(15, 19, 0.35)
(16, 20, 0.35)
(17, 21, 0.35)
(18, 22, 0.35)
(19, 23, 0.35)
(20, 24, 0.35)
```

Overlapping flagged windows are normally merged into a single DMR. Real tools model the binomial sampling, biological variability and multiple testing, instead of using a fixed delta-beta threshold.

---

### Statistical Considerations

- **Replicates:** use biological replicates. Too few replicates make variance estimates unreliable.
- **Multiple testing:** with thousands to millions of tested sites, control the false discovery rate, for example Benjamini–Hochberg. With $m$ tests and ordered $p$-values $p_{(1)}\le\cdots\le p_{(m)}$, reject up to the largest $i$ such that:

$$p_{(i)} \le \frac{i}{m}\,\alpha$$

- **Effect size matters:** report $\Delta\beta$ (difference in methylation) alongside significance. A tiny methylation difference can be statistically significant in a large cohort without biological relevance.
- **Confounders:** cell-type composition, age, sex, smoking, batch, genotype, technical covariates. Surrogate variable analysis or similar methods can capture hidden structure.
- **Inflation:** check the genomic inflation factor (for example with QQ plots) in EWAS. Bacon or similar methods can adjust for residual inflation.
- **Peak-based differential analysis:** read counts in peaks are modeled with negative binomial models (DESeq2, edgeR). Defining a consensus peak set affects results.

---

### Common Pitfalls

1. **Treating bulk results as cell-intrinsic.** A methylation or accessibility change may reflect altered cell proportions.
2. **Assuming a mark causes the expression change.** Most data are correlative.
3. **Interpreting bisulfite methylation as pure 5mC.** Standard bisulfite does not separate 5mC from 5hmC.
4. **Poor antibody validation in ChIP-seq.** Nonspecific antibodies create false peaks. Use validated antibodies and appropriate controls.
5. **Ignoring input controls and blacklist regions** in peak calling.
6. **Normalizing away real global changes.** Use spike-ins when a global shift is expected.
7. **Nearest-gene assignment** for enhancers, which often skip the closest gene.
8. **Underpowered designs and unadjusted batch effects** in EWAS.
9. **Not reporting reference genome build, software versions and parameters**, which prevents reproduction.
10. **Over-reading footprints and single-cell sparsity** as precise TF occupancy or absence of signal.
11. **Using the term "epigenetic" for any regulatory change.** Transient transcription-factor-driven states are not necessarily self-propagating or heritable.
12. **Assuming epigenetic marks are always reversible or always stable.** Stability varies widely by mark, locus and context.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow.

1. What does "H3K27me3" denote, and what is its typical functional association?
2. At a CpG, 24 of 40 bisulfite reads show methylation. What is $\beta$?
3. Why does standard bisulfite sequencing fail to distinguish 5mC from 5hmC?
4. Why are spike-in controls useful in ChIP-seq or CUT&Tag when comparing conditions?
5. What distinguishes an active enhancer from a poised enhancer in histone mark terms?
6. Why might a blood methylation difference between cases and controls not reflect within-cell changes?
7. What does ATAC-seq actually measure, and which quality metric reflects signal enrichment at gene starts?

**Answers**

1. Histone H3, lysine 27, trimethylated. It is deposited by PRC2 (EZH2) and is typically associated with Polycomb-mediated gene repression.
2. $\beta = 24/40 = 0.60$.
3. Both 5mC and 5hmC resist bisulfite deamination, so both are read as "methylated." Methods such as oxBS-seq or TAB-seq are needed to separate them.
4. Standard normalization assumes most regions do not change. If a treatment shifts a mark globally, spike-in chromatin from another species provides a fixed reference that preserves the true global change.
5. Both carry H3K4me1. Active enhancers also carry H3K27ac, whereas poised enhancers typically lack H3K27ac (and are often marked by H3K27me3).
6. Blood is a mixture of cell types with distinct methylation profiles. A shift in cell proportions between groups can change the average methylation even if no cell changed.
7. ATAC-seq measures chromatin accessibility via Tn5 transposase insertion preferentially into open DNA. TSS enrichment reflects signal enrichment at transcription start sites relative to flanking regions.

---

### Conclusion

Epigenomics maps the layers of regulatory information built on top of the DNA sequence: DNA methylation, histone modifications and variants, chromatin accessibility, 3D genome organization and non-coding RNAs. These layers interact, differ between cell types, and change in development, aging and disease. Reliable work depends on choosing an assay matched to the question, rigorous quality control, awareness of cell-type composition and other confounders, appropriate statistics, and caution in moving from correlation to causation. Perturbation tools, single-cell methods and long-read modification detection are extending what can be measured and tested.

**Related Topics**

- Transcriptomics and RNA-seq analysis
- Gene regulatory networks and transcription factor biology
- Chromatin remodeling and Polycomb/Trithorax biology
- Genomic imprinting and X-chromosome inactivation
- Epigenetic clocks and aging biology
- Cancer epigenetics and epigenetic therapy
- Single-cell multi-omics integration
- 3D genome modeling and imaging
- Epigenome editing and CRISPR tools
- Epigenome-wide association studies and Mendelian randomization