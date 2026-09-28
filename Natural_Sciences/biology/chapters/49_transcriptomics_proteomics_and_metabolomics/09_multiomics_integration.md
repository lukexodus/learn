## Multiomics Integration


### Overview

Multiomics integration is the computational and statistical practice of combining data from two or more omics layers — genomics, transcriptomics, proteomics, metabolomics, lipidomics, glycomics, epigenomics, and microbiomics — to construct a unified model of biological state that no single layer can provide alone. The central premise is that biological phenotypes emerge from interactions across molecular layers, so analyzing them in isolation loses information encoded in cross-layer correlations.

### Rationale for Integration

#### Key Points

- **Central Dogma limitations**: mRNA abundance correlates imperfectly with protein abundance (typical Spearman correlations of roughly 0.4-0.6 in many datasets), due to post-transcriptional regulation, translation efficiency, and protein degradation kinetics. [Inference: exact correlation values are highly dataset- and organism-dependent]
- **Emergent phenotypes**: Disease states (e.g., cancer subtypes) often manifest as coordinated shifts across genome, transcriptome, and proteome rather than in a single layer.
- **Noise reduction**: Signals consistent across independent omics layers are less likely to be technical artifacts than a signal present in only one layer.
- **Mechanistic resolution**: Integration can distinguish whether a phenotype arises from genetic variation, transcriptional regulation, or post-translational control.

### Data Layer Characteristics

| Layer | Typical Platform | Dimensionality | Data Type |
| --- | --- | --- | --- |
| Genomics | WGS/WES | ~3 x 10⁹ bp (human) | Discrete (variants) |
| Transcriptomics | RNA-seq | ~20,000 genes | Count/continuous |
| Proteomics | LC-MS/MS | ~10,000-20,000 proteins | Continuous, missing-value-prone |
| Metabolomics | LC-MS, NMR | Hundreds-thousands of features | Continuous |
| Epigenomics | ATAC-seq, WGBS | Genome-wide | Continuous/binary |
| Microbiome | 16S/shotgun metagenomics | Hundreds-thousands of taxa | Compositional |

This heterogeneity in scale, distribution, and missingness is the core technical obstacle that integration methods must resolve.

### Integration Strategies

#### 1. Early (Concatenation-Based) Integration

All omics matrices are combined into a single feature matrix prior to modeling.

$$X_{combined} = [X_{genomics} \, | \, X_{transcriptomics} \, | \, X_{proteomics}]$$

- **Advantage**: Simple; allows any standard ML method to be applied directly.
- **Disadvantage**: Feature scale disparities dominate the model unless rigorously normalized; the "curse of dimensionality" is compounded (samples often number in the hundreds while combined features number in the tens of thousands).

#### 2. Late (Model-Based) Integration

Each omics layer is modeled independently, and the resulting predictions or embeddings are combined at a final decision stage (e.g., ensemble voting, meta-learner).

- **Advantage**: Each layer's model can use algorithms suited to its data type; missing layers per sample are easier to handle.
- **Disadvantage**: Cross-layer interactions are not learned directly, only inferred post hoc.

#### 3. Intermediate (Joint) Integration

Methods that learn a shared latent representation across layers simultaneously, capturing cross-omics covariance structure directly.

- **Matrix factorization approaches**: Multi-Omics Factor Analysis (MOFA/MOFA+) decomposes each omics matrix into a shared factor matrix and layer-specific loading matrices:

$$Y_m = Z W_m^T + \epsilon_m$$

where $Y_m$ is the data matrix for omics layer $m$, $Z$ is the shared latent factor matrix across all layers, $W_m$ is the layer-specific loading matrix, and $\epsilon_m$ is layer-specific noise.

- **Network-based approaches**: Similarity Network Fusion (SNF) builds a patient-similarity network per omics layer, then iteratively fuses them into a single consensus network using message-passing updates.
- **Deep learning approaches**: Multi-modal autoencoders and variational autoencoders (e.g., MOVE, OmiVAE) learn a joint nonlinear latent embedding across omics inputs.

### Integration Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400">
<text x="450" y="20" font-size="16" text-anchor="middle" font-weight="bold">Multiomics Integration Strategies (svg_diagram)</text>
<rect x="20" y="50" width="140" height="40" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="75" font-size="11" text-anchor="middle">Genomics</text>
<rect x="20" y="110" width="140" height="40" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="90" y="135" font-size="11" text-anchor="middle">Transcriptomics</text>
<rect x="20" y="170" width="140" height="40" rx="5" fill="#fef9c3" stroke="#854d0e" />
<text x="90" y="195" font-size="11" text-anchor="middle">Proteomics</text>
<rect x="20" y="230" width="140" height="40" rx="5" fill="#fce7f3" stroke="#9d174d" />
<text x="90" y="255" font-size="11" text-anchor="middle">Metabolomics</text>

<text x="220" y="80" font-size="12" font-weight="bold">Early:</text>

<line x1="160" y1="70" x2="300" y2="145" stroke="#888" stroke-width="1.5" marker-end="url(#arrow2)" />

<line x1="160" y1="130" x2="300" y2="150" stroke="#888" stroke-width="1.5" marker-end="url(#arrow2)" />

<line x1="160" y1="190" x2="300" y2="155" stroke="#888" stroke-width="1.5" marker-end="url(#arrow2)" />

<line x1="160" y1="250" x2="300" y2="160" stroke="#888" stroke-width="1.5" marker-end="url(#arrow2)" />

<rect x="300" y="120" width="140" height="50" rx="5" fill="`#e0e7ff`" stroke="`#3730a3`" />

<text x="370" y="150" font-size="11" text-anchor="middle">Concatenated</text>

<text x="220" y="290" font-size="12" font-weight="bold">Intermediate:</text>

<rect x="300" y="270" width="140" height="50" rx="5" fill="`#f0fdf4`" stroke="`#15803d`" />

<text x="370" y="295" font-size="11" text-anchor="middle">Shared Latent Z</text>

<text x="370" y="308" font-size="9" text-anchor="middle">(MOFA+, SNF)</text>

<rect x="500" y="190" width="150" height="50" rx="5" fill="#fef2f2" stroke="#b91c1c" />
<text x="575" y="215" font-size="11" text-anchor="middle">Downstream</text>
<text x="575" y="228" font-size="10" text-anchor="middle">Model/Clustering</text>
<line x1="440" y1="145" x2="500" y2="205" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="440" y1="295" x2="500" y2="220" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="700" y="190" width="160" height="50" rx="5" fill="#faf5ff" stroke="#7e22ce" />
<text x="780" y="212" font-size="11" text-anchor="middle">Integrated</text>
<text x="780" y="225" font-size="10" text-anchor="middle">Phenotype Signature</text>
<line x1="650" y1="215" x2="698" y2="215" stroke="#333" stroke-width="2" marker-end="url(#arrow2)" />
</svg>

### Cross-Omics Correlation Networks

A common analytical goal is constructing correlation or co-expression networks that span layers, linking, for example, a genomic variant to a transcript, a transcript to a protein, and a protein to a metabolite — a "vertical" integration across the central dogma.

```mermaid
graph LR
    SNP[Genomic Variant / eQTL] --> RNA[Transcript Abundance]
    RNA --> PROT[Protein Abundance]
    PROT --> MET[Metabolite Level]
    MET --> PHENO[Phenotype / Disease State]
    EPI[Epigenetic Mark] --> RNA
    MICRO[Microbiome Composition] --> MET
```

### Statistical and Computational Considerations

**Key Points**

- **Batch effects**: Different omics layers are often generated at different times/facilities; correction methods (e.g., ComBat) must be applied per-layer before integration to avoid confounding biological signal with technical variation.
- **Missing data**: Proteomics and metabolomics frequently have non-random missingness (values below detection limit), requiring specialized imputation (e.g., left-censored missing-not-at-random models) distinct from standard mean/KNN imputation.
- **Feature selection**: Given $p \gg n$ (features far exceed samples) in most multiomics cohorts, regularization (LASSO, elastic net) or dimensionality reduction is typically required before or during integration.
- **Compositional data**: Microbiome and some metabolomics data are compositional (sum to a constant), requiring log-ratio transforms (e.g., centered log-ratio, CLR) to avoid spurious correlations.

### Common Tools and Frameworks

- **MOFA/MOFA+** — Bayesian factor analysis for unsupervised multiomics factor discovery
- **mixOmics (R)** — supervised and unsupervised multivariate methods (DIABLO for supervised multi-block integration)
- **Similarity Network Fusion (SNF)** — patient similarity network fusion, commonly used for cancer subtyping
- **iCluster/iClusterPlus** — joint latent variable model for integrative clustering
- **WGCNA** — weighted correlation network analysis, extendable across omics layers
- **Seurat / Signac** — single-cell multiomics integration (RNA + ATAC) in single-cell contexts

### Biological Applications

- **Cancer subtyping**: TCGA pan-cancer analyses integrate genomic, transcriptomic, and proteomic data to redefine tumor subtypes beyond histology alone.
- **Precision medicine**: Patient stratification combining germline variants, expression signatures, and metabolomic profiles to predict drug response.
- **Systems biology of disease**: Constructing multi-layer regulatory networks to identify driver genes versus passenger changes.
- **Single-cell multiomics**: Simultaneous profiling of chromatin accessibility and gene expression from the same cell (e.g., 10x Multiome) to link regulatory elements directly to transcriptional output.

### Validation Challenges

Because integrated models can overfit given high dimensionality and modest sample sizes, cross-validation schemes must account for the multi-block structure (e.g., holding out entire samples across all layers simultaneously rather than per-layer), and external cohort validation is considered the standard for claiming a robust integrated biomarker signature. [Inference: standards for validation rigor vary by field and journal, and this represents a best-practice norm rather than a universal requirement]

**Related Topics**

- Multi-Omics Factor Analysis (MOFA/MOFA+) mathematical foundations
- Single-cell multiomics (scRNA-seq + scATAC-seq joint profiling)
- Network biology and pathway enrichment analysis
- Batch effect correction methods (ComBat, limma)
- Precision oncology and multiomic patient stratification
- Compositional data analysis (CLR transforms)
- Bayesian latent variable models in biology