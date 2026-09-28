## Data Visualization for Biology


### Overview

Data visualization translates quantitative biological data into graphical form to reveal patterns, communicate findings, and support inference. Effective visualization choices depend on data type (continuous, categorical, count, compositional), the number of variables being related, and the intended audience (exploratory analysis vs. publication figure). Poor visualization choices can obscure real patterns, exaggerate noise, or misrepresent statistical significance; the goal of this domain is matching an appropriate graphical form to the underlying data structure and the question being asked.

### Foundational Principles

**Key Points**

- **Data-ink ratio** (Tufte): maximize the proportion of visual elements that convey actual information; minimize decorative, non-informative "chartjunk."
- **Show the data, not just summary statistics**: bar charts of means alone can obscure underlying distributions, sample size, and variability — a documented issue often called the "bar chart problem" in biological journals.
- **Match encoding to data type**: position and length are perceived most accurately; color hue and area are perceived least accurately (per Cleveland & McGill's hierarchy of graphical perception).
- **Preserve statistical honesty**: axes should not be truncated in ways that exaggerate differences unless clearly indicated; error bars must be explicitly defined (SD, SEM, or CI).

### Choosing a Plot Type by Data Structure

```mermaid
flowchart TD
    A[What is the data structure?] --> B{Comparing groups?}
    B -->|Yes, few groups, show distribution| C[Box plot / Violin plot / Dot plot]
    B -->|Yes, categorical counts| D[Bar chart with individual points]
    A --> E{Relationship between 2 continuous vars?}
    E -->|Yes| F[Scatter plot / Regression line]
    A --> G{Trend over time?}
    G -->|Yes| H[Line plot / Time series]
    A --> I{Many variables, high dimensional?}
    I -->|Yes| J[Heatmap / PCA plot / t-SNE / UMAP]
    A --> K{Composition of a whole?}
    K -->|Yes| L[Stacked bar / avoid pie chart]
    A --> M{Paired significance + effect size across many tests?}
    M -->|Yes| N[Volcano plot]
    A --> O{Survival / time-to-event data?}
    O -->|Yes| P[Kaplan-Meier curve]
```

### Comparing Groups: Beyond the Bar Chart

**Key Points**

- Bar charts showing only mean $\pm$ error bar hide the underlying distribution shape, sample size, outliers, and multimodality.
- **Box plots** display median, interquartile range (IQR), and outliers (typically points beyond $1.5 \times \text{IQR}$ from the quartiles), providing a robust five-number summary.
- **Violin plots** overlay a kernel density estimate on the box plot structure, revealing distribution shape (e.g., bimodality) that a box plot alone cannot show.
- **Dot plots / strip plots / jittered scatter** show every individual data point, which is essential and increasingly required for small-$n$ biological experiments (e.g., $n < 10$ per group), since summary statistics on tiny samples can be highly misleading.
- Best practice for small-$n$ group comparisons: superimpose individual data points on the box/violin/bar representation.

**Example (conceptual data structure for a grouped comparison)**



```
Group      Individual values (n=6 each)
Control:   [12.1, 13.4, 11.8, 12.9, 13.0, 12.5]
Treated:   [18.2, 9.1, 17.5, 16.9, 8.8, 17.1]

Both groups could show similar means (~12.6 vs ~14.6), but the
treated group is clearly bimodal (two subpopulations near 9 and 17.5).
A bar chart of means would completely hide this bimodality; a
violin or dot plot would immediately reveal it.
```

### Box Plot Anatomy (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 350">
<text x="250" y="25" text-anchor="middle" font-size="16" font-weight="bold">Box Plot Anatomy (svg_diagram)</text>
<line x1="100" y1="300" x2="400" y2="300" stroke="black" stroke-width="2" />
<line x1="250" y1="60" x2="250" y2="100" stroke="black" stroke-width="2" />
<circle cx="250" cy="55" r="4" fill="#dc2626" />
<text x="270" y="58" font-size="11" fill="#dc2626">Outlier (&gt;1.5*IQR)</text>
<line x1="250" y1="100" x2="250" y2="140" stroke="black" stroke-width="2" />
<text x="270" y="115" font-size="11">Whisker (max non-outlier)</text>
<rect x="180" y="140" width="140" height="100" fill="#93c5fd" stroke="black" stroke-width="2" />
<line x1="180" y1="190" x2="320" y2="190" stroke="#1e3a8a" stroke-width="3" />
<text x="330" y="145" font-size="11">75th percentile (Q3)</text>
<text x="330" y="195" font-size="11" fill="#1e3a8a">Median</text>
<text x="330" y="245" font-size="11">25th percentile (Q1)</text>
<line x1="250" y1="240" x2="250" y2="270" stroke="black" stroke-width="2" />
<text x="270" y="260" font-size="11">Whisker (min non-outlier)</text>
<line x1="230" y1="60" x2="270" y2="60" stroke="black" stroke-width="2" />
<line x1="230" y1="270" x2="270" y2="270" stroke="black" stroke-width="2" />
</svg>

### Relationships Between Continuous Variables

- **Scatter plots**: the standard tool for two continuous variables; should typically include individual points rather than only a fitted line.
- **Regression/trend lines**: overlay a fitted model (linear, LOESS/locally weighted smoothing, or polynomial) with a confidence band, but the raw points should generally still be visible underneath.
- **Bland-Altman plots**: used specifically to assess agreement between two measurement methods (e.g., two assays measuring the same analyte), plotting the difference between methods against their mean.
- **Correlation matrices / pair plots**: for many continuous variables simultaneously, a grid of pairwise scatter plots (or a correlation heatmap) shows all pairwise relationships at once.

### High-Dimensional Data Visualization

Biological datasets (transcriptomics, proteomics, single-cell data) frequently have far more variables (genes, proteins, cells) than can be shown in a simple 2D plot, requiring dimensionality reduction or aggregation.

#### Heatmaps

Standard for visualizing expression matrices (genes × samples) or correlation/distance matrices.

**Key Points**

- Color intensity encodes a continuous value (e.g., normalized expression, z-score, correlation coefficient).
- Typically paired with **hierarchical clustering** (dendrograms) on rows and/or columns to group similar genes/samples together.
- Color scale choice matters: **diverging** color scales (e.g., blue-white-red) are appropriate for data centered on a meaningful midpoint (e.g., z-scored expression, log fold-change); **sequential** color scales (e.g., light-to-dark single hue) are appropriate for data with a natural minimum (e.g., raw counts, p-values).
- [Inference] Rainbow/jet color scales are increasingly discouraged in the visualization literature because they are not perceptually uniform (equal numeric steps do not appear as equal visual steps) and are not colorblind-accessible; perceptually uniform scales (e.g., viridis, magma) are generally preferred.

#### Principal Component Analysis (PCA) Plots

Projects high-dimensional data onto the axes of maximum variance (principal components), typically visualized as a 2D scatter of PC1 vs. PC2.

$$\text{Variance explained by PC}_i = \frac{\lambda_i}{\sum_j \lambda_j}$$

where $\lambda_i$ are the eigenvalues of the covariance (or correlation) matrix. PCA plots are commonly used for quality control in RNA-seq (checking that samples cluster by expected biological group rather than by batch) and for population genetics (individuals clustering by ancestry).

#### t-SNE and UMAP

Nonlinear dimensionality reduction methods, dominant in single-cell RNA-seq visualization for showing cell-type clusters in 2D.

| Aspect | t-SNE | UMAP |
| --- | --- | --- |
| Preserves | Local structure (neighboring points) well; global structure poorly | Local and, comparatively, more global structure |
| Computational cost | Higher, scales poorly to very large datasets | Generally faster, scales better to large datasets |
| Reproducibility | Sensitive to perplexity parameter and random seed | Sensitive to n_neighbors and min_dist parameters and random seed |
| Common pitfall | Cluster sizes and inter-cluster distances are not meaningfully interpretable | Similarly, inter-cluster distances and densities should not be over-interpreted |

[Inference] Both methods are widely used for visual exploration of single-cell clusters, but neither preserves true global distances or densities faithfully; apparent cluster separation or tightness in a t-SNE/UMAP plot should not be treated as a quantitative measure of biological similarity without a separate statistical test on the underlying data (e.g., clustering validation statistics).

### Statistical Integration: Volcano Plots

Combines effect size (x-axis, typically $\log_2$ fold-change) with statistical significance (y-axis, typically $-\log_{10}$ adjusted p-value), standard in differential expression and proteomics analysis.

```mermaid
flowchart LR
    A[Per-gene log2 fold-change] --> C[x-axis]
    B[Per-gene -log10 adjusted p-value] --> D[y-axis]
    C --> E[Volcano Plot]
    D --> E
    E --> F[Upper-left / upper-right = significant + large effect]
    E --> G[High y, near x=0 = significant but negligible magnitude]
```

(See "Multiple Testing and Effect Size" for full mathematical detail on the underlying statistics.)

### Survival Data: Kaplan-Meier Curves

The standard visualization for time-to-event data (e.g., patient survival, disease-free interval, time to relapse), showing the estimated survival probability over time with step-function drops at each event.

**Key Points**

- The curve steps downward at each observed event; **censored observations** (subjects who left the study or reached the end of follow-up without the event) are marked as tick marks on the curve.
- The **log-rank test** is the standard statistical test comparing survival curves between groups.
- **Median survival time**: the time at which the survival probability first drops to 0.50.
- Confidence bands (shaded region) around the curve represent uncertainty in the survival estimate, which widens over time as fewer subjects remain at risk.
- A **risk table** below the x-axis (showing number of subjects still at risk at each time point) is considered essential accompanying information, since apparent late-curve differences based on very few remaining subjects can be misleading.

### Kaplan-Meier Curve (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380">
<text x="300" y="25" text-anchor="middle" font-size="16" font-weight="bold">Kaplan-Meier Survival Curve (svg_diagram)</text>
<line x1="70" y1="320" x2="560" y2="320" stroke="black" stroke-width="2" />
<line x1="70" y1="320" x2="70" y2="60" stroke="black" stroke-width="2" />
<text x="315" y="355" text-anchor="middle" font-size="13">Time (months)</text>
<text x="30" y="190" text-anchor="middle" font-size="13" transform="rotate(-90 30 190)">Survival Probability</text>
<path d="M 70 70 L 150 70 L 150 110 L 220 110 L 220 150 L 300 150 L 300 200 L 400 200 L 400 260 L 560 260" stroke="#2563eb" stroke-width="3" fill="none" />
<text x="450" y="245" font-size="12" fill="#2563eb">Treatment</text>
<path d="M 70 70 L 110 70 L 110 140 L 180 140 L 180 200 L 250 200 L 250 250 L 320 250 L 320 300 L 560 300" stroke="#dc2626" stroke-width="3" fill="none" />
<text x="450" y="295" font-size="12" fill="#dc2626">Control</text>
<line x1="220" y1="150" x2="225" y2="145" stroke="#2563eb" stroke-width="1" />
<line x1="220" y1="150" x2="225" y2="155" stroke="#2563eb" stroke-width="1" />
<text x="580" y="70" font-size="10">1.0</text>
<text x="580" y="320" font-size="10">0.0</text>
</svg>

### Compositional Data

- **Stacked bar charts**: show proportions across categories (e.g., cell-type composition per sample); acceptable when comparing a small number of categories across a small number of groups.
- **Pie charts**: generally discouraged in scientific visualization, since humans judge angular/area comparisons less accurately than linear position (per Cleveland & McGill); a bar chart of the same proportions is almost always more accurately interpretable.
- **Treemaps**: an alternative for hierarchical compositional data with many categories.

### Genomics-Specific Visualization Types

| Plot Type | Use Case |
| --- | --- |
| Manhattan plot | GWAS results: genomic position (x-axis) vs. $-\log_{10}(p)$ (y-axis), organized by chromosome |
| Circos plot | Circular genome-wide visualization of structural variants, synteny, or multi-omic layers |
| Sequence logo | Position-specific nucleotide/amino acid frequency (e.g., transcription factor binding motifs), letter height proportional to information content |
| Read pileup / coverage track | Sequencing read depth across a genomic region, standard in genome browsers (IGV, UCSC Genome Browser) |
| Phylogenetic tree | Evolutionary relationships; branch length may encode time or genetic distance |
| Ideogram | Chromosome-level schematic showing banding patterns and feature locations |

### Manhattan Plot (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Manhattan Plot (svg_diagram)</text>
<line x1="60" y1="300" x2="660" y2="300" stroke="black" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="50" stroke="black" stroke-width="2" />
<text x="360" y="330" text-anchor="middle" font-size="13">Chromosome / Genomic Position</text>
<text x="25" y="180" text-anchor="middle" font-size="13" transform="rotate(-90 25 180)">-log10(p-value)</text>
<line x1="60" y1="90" x2="660" y2="90" stroke="#dc2626" stroke-dasharray="5,3" />
<text x="600" y="85" font-size="11" fill="#dc2626">Genome-wide significance</text>
<g fill="#2563eb">
<circle cx="80" cy="280" r="3" /><circle cx="100" cy="270" r="3" /><circle cx="120" cy="290" r="3" />
<circle cx="150" cy="260" r="3" /><circle cx="170" cy="200" r="3" /><circle cx="190" cy="150" r="3" />
<circle cx="200" cy="80" r="3" /><circle cx="210" cy="60" r="3" /><circle cx="220" cy="140" r="3" />
</g>
<g fill="#ea580c">
<circle cx="260" cy="285" r="3" /><circle cx="280" cy="275" r="3" /><circle cx="300" cy="290" r="3" />
<circle cx="320" cy="265" r="3" /><circle cx="340" cy="280" r="3" />
</g>
<g fill="#2563eb">
<circle cx="400" cy="280" r="3" /><circle cx="420" cy="270" r="3" /><circle cx="440" cy="285" r="3" />
<circle cx="460" cy="260" r="3" />
</g>
<g fill="#ea580c">
<circle cx="500" cy="290" r="3" /><circle cx="520" cy="275" r="3" /><circle cx="540" cy="265" r="3" />
<circle cx="560" cy="120" r="3" /><circle cx="565" cy="70" r="3" /><circle cx="580" cy="280" r="3" />
</g>
</svg>

Alternating colors typically distinguish adjacent chromosomes; points above the significance threshold line (Bonferroni or genome-wide significance, conventionally $p < 5 \times 10^{-8}$ for human GWAS) represent candidate associated loci.

### Color and Accessibility

**Key Points**

- Approximately 8% of males and 0.5% of females of Northern European descent have some form of color vision deficiency (most commonly red-green); figures relying solely on red/green distinctions can be inaccessible to a meaningful fraction of readers.
- **Colorblind-safe palettes**: recommended alternatives include the Okabe-Ito palette and ColorBrewer's colorblind-safe schemes.
- **Perceptually uniform sequential/diverging colormaps** (viridis, magma, cividis) are preferred over rainbow/jet scales for continuous data, both for accessibility and because they avoid introducing artificial perceptual boundaries in continuous data.
- Redundant encoding (combining color with shape, pattern, or direct labeling) improves both accessibility and print/grayscale reproducibility.

### Statistical Annotation on Plots

**Key Points**

- Significance brackets/asterisks (`*` = p<0.05, `**` = p<0.01, `***` = p<0.001) are common in biology figures but should specify which test and correction method was used, typically in the caption.
- Error bars must be explicitly labeled as standard deviation (SD), standard error of the mean (SEM), or confidence interval (CI) — these have different meanings and magnitudes, and ambiguity is a common and well-documented source of misinterpretation in the biological literature.
- SEM is often smaller than SD by a factor of $\sqrt{n}$ ($\text{SEM} = \text{SD}/\sqrt{n}$), and using SEM to visually suggest greater precision than SD without stating this is considered a form of visually misleading practice.

### Common Tools by Environment

| Environment | Library/Tool | Notes |
| --- | --- | --- |
| R | `ggplot2` | Grammar-of-graphics approach; the dominant tool in academic biology publishing |
| R | `pheatmap`, `ComplexHeatmap` | Specialized heatmap generation with clustering and annotation tracks |
| R | `survminer` | Kaplan-Meier and survival curve plotting built on `survival` package output |
| Python | `matplotlib`, `seaborn` | General-purpose and statistical plotting |
| Python | `plotnine` | ggplot2-style grammar of graphics in Python |
| Python | `scanpy` | Single-cell RNA-seq visualization (UMAP, t-SNE, violin, dot plots) built on `matplotlib`/`seaborn` |
| Genome browsers | IGV, UCSC Genome Browser | Interactive visualization of sequencing reads, annotations, coverage tracks |
| Circular genome plots | Circos, `circlize` (R) | Structural variants, synteny, multi-omic circular layouts |
| GWAS-specific | `qqman` (R), `manhattan_plot` libraries | Manhattan and Q-Q plots for GWAS summary statistics |

### Common Pitfalls in Biological Data Visualization

1. **Truncated y-axes**: starting a bar chart y-axis above zero visually exaggerates relative differences between groups; generally discouraged for bar charts (though acceptable for line/scatter plots showing trends where the absolute zero is not meaningful).
2. **Dynamite plots** (bar + single-directional error bar): widely criticized because they hide the actual data distribution, cannot show bimodality, and visually imply symmetry around the mean that may not exist; superseded by box/violin/dot plots in current best practice.
3. **3D plots for 2D data**: adding an unnecessary third dimension for visual effect distorts perceived magnitudes and is generally discouraged.
4. **Overplotting**: dense scatter plots where points overlap heavily, obscuring density; addressed via transparency (alpha blending), jittering, hexbin plots, or 2D density contours.
5. **Inconsistent axis scales across panels**: when comparing multiple panels meant to be visually compared, mismatched axis ranges can create misleading visual impressions of different magnitudes.
6. **Cherry-picked color scale ranges**: setting a heatmap's color scale limits to exaggerate apparent differences between conditions.
7. **Uninterpretable cluster distances in t-SNE/UMAP**: treating visual proximity/separation in these plots as directly quantitative, when only local neighborhood relationships are reliably preserved.

**Conclusion**

Effective data visualization in biology requires matching the graphical form to the underlying data structure — showing full distributions rather than summary statistics alone for small-$n$ comparisons, using appropriate dimensionality reduction and clustering for high-dimensional omics data, and applying visualization types developed specifically for biological data structures such as survival curves, Manhattan plots, and sequence logos. Beyond selecting the correct plot type, rigor in visualization requires transparent statistical annotation (clearly labeled error bars, explicit multiple-testing correction), colorblind-accessible and perceptually uniform color choices, and avoidance of common distortions such as truncated axes, dynamite plots, and misleading 3D effects.

**Related Topics**

- Multiple Testing and Effect Size (volcano plot construction)
- Dimensionality reduction methods (PCA, t-SNE, UMAP) — mathematical foundations
- Single-cell RNA-seq analysis workflows
- Survival analysis and the Cox proportional hazards model
- GWAS methodology and Manhattan/Q-Q plot interpretation
- Grammar of graphics (ggplot2 design philosophy)
- Reproducible figure generation and version-controlled analysis pipelines