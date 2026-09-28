## Differential Expression Analysis

### Overview

Differential expression (DE) analysis identifies genes, transcripts, or proteins whose abundance differs significantly between experimental conditions (e.g., treatment vs. control, disease vs. healthy, across time points). In the RNA-seq context, DE analysis operates on count matrices derived from read quantification and applies statistical models designed to handle the discrete, overdispersed nature of sequencing count data.

### Statistical Foundations

**Key Points**

- **Count data properties**: RNA-seq counts are non-negative integers exhibiting overdispersion — variance exceeding the mean — which violates the equidispersion assumption of a simple Poisson model.
- **Negative binomial model**: The standard distributional choice for RNA-seq DE tools (DESeq2, edgeR), parameterized by a mean and a dispersion parameter that captures biological variability beyond Poisson (technical) noise.
- **Dispersion estimation and shrinkage**: Gene-wise dispersion estimates are noisy with small sample sizes, so tools apply empirical Bayes shrinkage, pooling information across genes toward a fitted mean-dispersion trend to stabilize estimates.
- **Generalized linear models (GLMs)**: Expression is modeled as a function of experimental design variables (condition, batch, covariates) via a log-link negative binomial GLM, allowing complex multi-factor designs.

$$\log(\mu_{ij}) = \beta_0 + \beta_1 x_{1j} + \beta_2 x_{2j} + \dots + \log(s_j)$$

Where $\mu_{ij}$ is the expected count for gene $i$ in sample $j$, the $\beta$ terms are design-matrix coefficients (e.g., condition effect), and $s_j$ is the sample-specific size factor (offset) correcting for sequencing depth and composition.

### Common Analytical Tools

**Key Points**

- **DESeq2**: Uses median-of-ratios normalization to compute size factors, negative binomial GLMs, and Wald or likelihood-ratio tests for significance; applies log-fold-change shrinkage (`apeglm`, `ashr`, or `normal` shrinkage estimators) to stabilize fold-change estimates for low-count genes.
- **edgeR**: Uses trimmed mean of M-values (TMM) normalization, negative binomial GLMs with quasi-likelihood F-tests (`glmQLFit`/`glmQLFTest`) or classic exact tests for simpler two-group designs.
- **limma-voom**: Transforms RNA-seq counts (via `voom`) to log-CPM values with associated precision weights, enabling use of the limma linear modeling framework (originally built for microarray data) with empirical Bayes moderation of variance.
- [Inference] Across well-powered standard two-group comparisons, DESeq2, edgeR, and limma-voom tend to produce broadly overlapping gene rankings, though the degree of concordance can vary with sample size, dispersion characteristics, and effect size distribution, and no single tool is universally optimal across all study designs.

### Analysis Workflow

**Example**

1. **Input preparation**: Raw gene-level (or transcript-level) count matrix from quantification (featureCounts, HTSeq, Salmon/kallisto with tximport aggregation).
2. **Sample and gene filtering**: Remove genes with negligible expression across all samples (e.g., minimum count/CPM threshold) to reduce multiple-testing burden and improve dispersion estimation.
3. **Normalization**: Compute size factors (DESeq2's median-of-ratios) or normalization factors (edgeR's TMM) to account for sequencing depth and library composition differences.
4. **Design matrix specification**: Define the experimental design formula, including the primary variable of interest and any covariates or batch terms to adjust for (e.g., `~ batch + condition`).
5. **Dispersion estimation**: Fit gene-wise dispersions and apply shrinkage toward a fitted trend.
6. **Model fitting and hypothesis testing**: Fit the GLM and test the coefficient(s) of interest via Wald test, likelihood-ratio test, or quasi-likelihood F-test.
7. **Multiple testing correction**: Apply Benjamini-Hochberg FDR correction (or alternatives) across all tested genes.
8. **Log-fold-change shrinkage** (optional but recommended): Stabilize noisy fold-change estimates, particularly for low-count genes, improving downstream ranking and interpretability.
9. **Results filtering and interpretation**: Apply significance thresholds (e.g., adjusted p-value < 0.05) and optionally a fold-change cutoff to define the final DE gene set.

### Multiple Testing Correction

**Key Points**

- **Family-wise error rate (FWER) vs. false discovery rate (FDR)**: FWER methods (e.g., Bonferroni) control the probability of any false positive across all tests and are typically overly conservative for genome-wide analyses; FDR methods control the expected proportion of false positives among rejected hypotheses, which is the standard approach in DE analysis.
- **Benjamini-Hochberg (BH) procedure**: The most widely used FDR correction method in DE tools, ranking p-values and applying a step-up procedure to determine the significance threshold.
- **Independent filtering**: DESeq2 automatically filters low-count genes prior to correction based on mean expression, improving statistical power by reducing the number of tests with little chance of significance.

### Design Considerations

**Key Points**

- **Biological replicates**: A minimum of 3 biological replicates per condition is broadly recommended, though statistical power and the ability to detect smaller effect sizes both increase with more replicates.
- **Batch effects**: Known technical covariates (processing batch, sequencing lane) should be included in the design formula when possible, rather than corrected post hoc, to properly propagate uncertainty through the statistical model.
- **Paired/blocked designs**: When samples are paired (e.g., pre/post treatment from the same subject), the design formula should include a subject/pairing term to account for individual-level variation.
- **Confounding**: Care must be taken that the variable of interest is not confounded with a technical covariate (e.g., all treatment samples processed in one batch, all controls in another), which can make true biological signal statistically inseparable from technical artifact.

[Inference] The adequacy of statistical power in a given DE study depends jointly on replicate number, sequencing depth, and the underlying biological effect size and variability, and cannot be reliably estimated from replicate count alone without power analysis specific to the dataset.

### Interpreting and Visualizing Results

**Key Points**

- **Volcano plots**: Plot log2 fold-change (x-axis) against −log10(adjusted p-value) (y-axis) to visualize the magnitude and significance of expression changes simultaneously.
- **MA plots**: Plot log fold-change against mean expression, useful for diagnosing intensity-dependent bias and assessing shrinkage effects.
- **Heatmaps**: Visualize expression patterns of significant DE genes across samples, often with hierarchical clustering.
- **PCA plots**: Assess overall sample clustering and identify potential outliers or batch structure prior to or alongside DE testing.

### Downstream Functional Analysis

**Key Points**

- **Over-representation analysis (ORA)**: Tests whether a DE gene list is enriched for genes in predefined functional categories (e.g., GO terms, KEGG pathways) relative to a background gene set, typically via hypergeometric or Fisher's exact test.
- **Gene set enrichment analysis (GSEA)**: Uses the full ranked gene list (not just a significance-thresholded subset) to test whether a predefined gene set shows coordinated enrichment at the extremes of the ranking, avoiding an arbitrary significance cutoff.
- **Pathway databases**: Common reference sets include Gene Ontology (GO), KEGG, Reactome, and MSigDB collections (Hallmark, curated gene sets).

### Diagram: DE Analysis Statistical Workflow (svg_diagram)

```mermaid
flowchart TD
    A[Raw count matrix] --> B[Gene/sample filtering]
    B --> C[Normalization: size factors / TMM]
    C --> D[Design matrix specification]
    D --> E[Dispersion estimation with shrinkage]
    E --> F[GLM fitting: negative binomial]
    F --> G[Hypothesis testing: Wald/LRT/QL-F test]
    G --> H[Multiple testing correction: BH-FDR]
    H --> I[Log-fold-change shrinkage]
    I --> J[Significant DE gene list]
    J --> K[Volcano/MA plot visualization]
    J --> L[Functional enrichment: ORA/GSEA]
```

### Diagram: Volcano Plot Interpretation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Volcano Plot (svg_diagram)</text>

<line x1="70" y1="300" x2="580" y2="300" stroke="#333" stroke-width="2" />
<line x1="325" y1="300" x2="325" y2="50" stroke="#333" stroke-width="2" />

<text x="325" y="325" text-anchor="middle" font-size="13" fill="#333">log2 Fold Change</text>

<text x="25" y="175" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 25 175)">-log10(adj p-value)</text>


<line x1="70" y1="180" x2="580" y2="180" stroke="#999" stroke-dasharray="5,4" />
<text x="540" y="175" font-size="10" fill="#999">FDR = 0.05</text>

<circle cx="300" cy="270" r="4" fill="#bdc3c7" />
<circle cx="340" cy="280" r="4" fill="#bdc3c7" />
<circle cx="310" cy="250" r="4" fill="#bdc3c7" />
<circle cx="360" cy="260" r="4" fill="#bdc3c7" />
<circle cx="290" cy="290" r="4" fill="#bdc3c7" />
<circle cx="330" cy="230" r="4" fill="#bdc3c7" />

<circle cx="450" cy="120" r="5" fill="#e74c3c" />
<circle cx="480" cy="90" r="5" fill="#e74c3c" />
<circle cx="420" cy="140" r="5" fill="#e74c3c" />
<circle cx="500" cy="70" r="5" fill="#e74c3c" />
<circle cx="460" cy="100" r="5" fill="#e74c3c" />

<circle cx="200" cy="110" r="5" fill="#3498db" />
<circle cx="170" cy="90" r="5" fill="#3498db" />
<circle cx="220" cy="140" r="5" fill="#3498db" />
<circle cx="150" cy="70" r="5" fill="#3498db" />

<text x="470" y="60" font-size="11" fill="`#e74c3c`">Upregulated</text>

<text x="130" y="60" font-size="11" fill="`#3498db`">Downregulated</text>

<text x="325" y="315" text-anchor="middle" font-size="10" fill="#333">0</text>

</svg>

### Conclusion

Differential expression analysis translates raw sequencing counts into biologically interpretable gene lists through a statistically rigorous pipeline: normalization to correct technical bias, negative binomial GLM modeling to accommodate count overdispersion, hypothesis testing on design-matrix coefficients, and FDR correction to control false discoveries across genome-wide testing. Thoughtful experimental design — adequate replication, proper batch handling, and avoidance of confounding — is as critical to valid DE results as the choice of statistical tool.

### Related Topics

- Gene set enrichment analysis (GSEA) and pathway databases
- Batch effect correction methods (ComBat-seq, RUVSeq, SVA)
- Time-course and multi-factor differential expression designs
- Differential transcript usage and isoform-level DE
- Single-cell differential expression methods (pseudobulk, MAST)
- Power analysis for RNA-seq experimental design
- Proteomic and metabolomic differential abundance analysis