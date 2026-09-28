## CRISPR Screens

### Overview and Rationale

CRISPR screens are functional genomics techniques that use pooled libraries of guide RNAs to systematically perturb thousands of genes in parallel across a cell population, allowing unbiased, genome-scale identification of genes contributing to a phenotype of interest. By coupling the specificity of CRISPR-based perturbation with high-throughput sequencing readouts, these screens have become a central tool for gene discovery in cancer biology, immunology, drug resistance, and basic cell biology.

**Key Points**

- Screens can be genome-wide (covering essentially all protein-coding genes) or focused (targeting a curated gene subset, such as a specific pathway or gene family)
- Three principal modalities exist, corresponding to the three functional applications of engineered Cas9: knockout (CRISPR-KO), interference (CRISPRi), and activation (CRISPRa)
- Readouts are typically based on changes in the relative abundance of cells carrying each guide RNA before and after a selective pressure or phenotypic sort

### Core Screening Modalities

#### CRISPR Knockout (CRISPR-KO) Screens

Uses active Cas9 with a pooled sgRNA library to generate loss-of-function mutations (via NHEJ-induced indels) across many genes simultaneously, identifying genes whose disruption affects the phenotype under study.

#### CRISPRi (Interference) Screens

Uses catalytically dead Cas9 (dCas9) fused to a transcriptional repressor domain (commonly KRAB), targeted to gene promoters or transcription start sites to reduce (rather than eliminate) gene expression, without altering the underlying DNA sequence.

#### CRISPRa (Activation) Screens

Uses dCas9 fused to a transcriptional activator (e.g., VP64, or the tripartite VPR activator), targeted to gene promoters/enhancers to upregulate gene expression, allowing gain-of-function screening.

**Key Points**

- CRISPR-KO is best suited to identifying genes required for a phenotype through complete loss of function, but is generally uninformative for essential genes in viability-based screens (since complete knockout is often lethal, complicating interpretation) and cannot easily interrogate non-coding regulatory elements
- CRISPRi/CRISPRa avoid introducing DNA double-strand breaks, offer tunable, reversible, and dose-dependent modulation of expression, and are well suited to studying essential genes (via partial knockdown) or investigating non-coding regulatory elements when guides are tiled across regulatory regions
- CRISPRi is generally considered more specific and reproducible than CRISPR-KO for many applications since it avoids the variable and unpredictable indel outcomes of NHEJ repair

### Library Design

**Key Points**

- Pooled sgRNA libraries typically include multiple independent guides per gene (commonly 4–10) to account for variable per-guide efficiency and to improve statistical confidence in the resulting gene-level score
- Libraries include non-targeting control guides (no genomic match) and, in some designs, safe-harbor-targeting controls, to establish a baseline distribution for genes with no true phenotypic effect
- Guide RNA sequences are synthesized as oligonucleotide pools and cloned into a lentiviral vector backbone, allowing stable, single-copy integration into the host genome per cell

### General Screening Workflow

```mermaid
flowchart TD
    A[Design/select pooled sgRNA library] --> B[Clone library into lentiviral vector]
    B --> C[Produce lentivirus and transduce target cell population]
    C --> D[Select for transduced cells - antibiotic resistance marker]
    D --> E[Confirm low multiplicity of infection - one guide per cell]
    E --> F[Apply selective pressure or experimental condition]
    F --> G[Collect cells at defined timepoints or sort by phenotype]
    G --> H[Extract genomic DNA and PCR-amplify integrated sgRNA sequences]
    H --> I[High-throughput sequencing of amplicons]
    I --> J[Count sgRNA abundance per sample]
    J --> K[Statistical analysis - compare abundance across conditions]
    K --> L[Identify enriched/depleted genes]
```

**Key Points**

- A low multiplicity of infection (MOI, typically ~0.3) during lentiviral transduction ensures that the large majority of cells receive at most a single integrated guide RNA, preserving a clear genotype-phenotype link at the single-cell level
- Maintaining sufficient library representation (cell coverage, commonly several hundred-fold per guide) throughout the screen is critical to avoid stochastic guide dropout unrelated to true biological effect
- The integrated sgRNA sequence itself serves as a stable, PCR-amplifiable "barcode" identifying which gene was perturbed in each cell or cell population

### Screen Formats by Readout Type

#### Proliferation/Dropout Screens

Cells are cultured over an extended period, and guide RNA abundance is compared between an early and late timepoint. Guides targeting genes required for cell fitness or proliferation become depleted ("dropout") over time relative to non-targeting controls, while guides targeting genes that suppress proliferation may become enriched.

**Key Points**

- Commonly used to identify essential genes, tumor suppressors, or genes required for growth under a specific condition (e.g., a particular nutrient, drug, or stress)
- Comparing dropout screens across many cancer cell lines has been used to build genome-wide essentiality maps, distinguishing broadly essential ("core essential") genes from context-specific dependencies

#### Selection-Based (Positive Selection) Screens

Cells are exposed to a strong selective pressure (e.g., a drug, toxin, or pathogen) under which only cells with a specific genetic perturbation survive or proliferate. Surviving cell guide RNA composition is compared to the initial library representation.

**Key Points**

- Well suited to identifying genes involved in drug resistance mechanisms or required host factors for pathogen/toxin susceptibility, since the phenotype (survival) provides strong enrichment and a large dynamic range
- Fewer cells are typically required compared to dropout screens, since the selective pressure provides strong signal amplification

#### FACS-Based (Sorting) Screens

Cells are labeled for a phenotype of interest (e.g., a fluorescent reporter, surface marker, or intracellular staining) and sorted by fluorescence-activated cell sorting (FACS) into populations representing different phenotypic states (e.g., high vs. low reporter expression). Guide RNA representation is compared between sorted populations.

**Key Points**

- Enables screening for continuous or graded phenotypes rather than simple binary survival/death outcomes
- Throughput is generally lower than proliferation or selection-based screens due to the practical limits of cell sorting speed and capacity

#### Single-Cell CRISPR Screens (e.g., Perturb-seq/CRISPR-seq)

Combines pooled CRISPR perturbation with single-cell RNA sequencing, allowing simultaneous capture of both the genetic perturbation identity (via a detectable guide barcode) and a rich transcriptomic readout for each individual cell.

**Key Points**

- Provides much richer phenotypic information (genome-wide expression changes) per perturbation compared to simple survival- or reporter-based bulk screens
- Substantially higher cost and computational complexity than pooled bulk screens, generally limiting the number of perturbations and cells that can be practically profiled per experiment

### Data Analysis

**Key Points**

- Raw sequencing reads are processed to count the abundance of each guide RNA sequence in each sample
- Guide-level fold-changes (e.g., late timepoint vs. early timepoint, or treatment vs. control) are calculated and then aggregated to a gene-level score, typically combining the signal from multiple independent guides targeting the same gene
- Dedicated analysis software (e.g., MAGeCK) applies statistical models to rank genes by significance of enrichment or depletion, accounting for variable per-guide efficiency and controlling for false discovery rate across thousands of simultaneously tested genes
- Non-targeting control guide distributions establish the expected null (no true effect) distribution against which true hits are statistically distinguished

### Validation of Screen Hits

**Key Points**

- Individual candidate genes identified from a pooled screen are typically validated with arrayed (one gene per well) follow-up experiments using independent guide RNAs, to confirm the phenotype is not a pooled-screen artifact
- Orthogonal knockdown/knockout methods (e.g., RNAi, independent CRISPR reagents) and rescue experiments (re-expressing the gene to confirm phenotype reversal) further strengthen causal interpretation
- Off-target effects of the specific guides used remain a relevant confounder, particularly for hits supported by only a small number of the guides included in the pooled library

### Comparison of Screen Modalities

| Modality | Mechanism | Best Suited For | Key Limitation |
| --- | --- | --- | --- |
| CRISPR-KO | Cas9-induced indels (loss of function) | Non-essential gene knockout phenotypes | Poor for essential genes; unpredictable indel outcomes |
| CRISPRi | dCas9-repressor (partial knockdown) | Essential genes, regulatory element mapping | Knockdown, not complete loss of function |
| CRISPRa | dCas9-activator (overexpression) | Gain-of-function, resistance mechanisms | Effect depends on baseline expression/chromatin state |
| Single-cell (Perturb-seq) | Any of the above + scRNA-seq readout | Rich, genome-wide transcriptomic phenotyping | High cost, lower throughput, complex analysis |

### Applications

- Identifying essential genes and genetic dependencies across cancer cell lines (informing potential drug targets)
- Mapping mechanisms of drug resistance and sensitivity
- Discovering host factors required for viral or bacterial infection
- Dissecting gene regulatory networks and non-coding regulatory element function (via CRISPRi/a tiling screens)
- Identifying synthetic lethal genetic interactions relevant to targeted cancer therapy

### Related Topics

- CRISPR-Cas9 engineering and Cas9 variant design (dCas9, CRISPRi/CRISPRa)
- Lentiviral vector design and production
- Single-cell RNA sequencing methodologies
- Off-target effects and delivery methods
- Statistical methods for high-throughput genomic data analysis
- Functional genomics and gene essentiality mapping
- Synthetic lethality and cancer drug target discovery