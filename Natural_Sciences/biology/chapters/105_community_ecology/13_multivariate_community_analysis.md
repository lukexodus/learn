## Multivariate Community Analysis


### Overview

Multivariate community analysis encompasses the statistical methods used to analyze community data in which many species (variables) are measured simultaneously across many sites or samples (observations), allowing ecologists to summarize, visualize, and statistically test patterns of community composition, its relationship to environmental gradients, and differences among groups of sites — tasks that cannot be addressed by univariate diversity indices alone, since those metrics collapse an entire community's species-abundance matrix into a single number and discard information about which specific species drive observed differences.

### The Community Data Matrix

The starting point for essentially all multivariate community analysis is a **site-by-species matrix**: rows represent sampling units (sites, plots, samples, time points), columns represent species, and cell values represent abundance, biomass, cover, or presence/absence of each species at each site. Analyses may also incorporate a parallel **site-by-environment matrix**, recording measured environmental variables (e.g., soil pH, elevation, temperature, disturbance history) at each same set of sites, enabling direct testing of community-environment relationships.

```mermaid
flowchart TD
    A["Site-by-species matrix
    (rows: sites,
    columns: species,
    values: abundance)"] --> B["Resemblance/distance
    matrix calculation
    (e.g., Bray-Curtis)"]
    B --> C["Ordination methods:
    visualize community
    patterns in reduced
    dimensional space"]
    B --> D["Classification/clustering:
    group sites by
    community similarity"]
    B --> E["Hypothesis testing:
    PERMANOVA, ANOSIM,
    Mantel tests"]
    F["Site-by-environment
    matrix"] -.->|Constrained ordination,
    correlation with
    community axes| C
```

### Resemblance (Distance/Dissimilarity) Measures

Before most multivariate analyses can proceed, the site-by-species matrix is typically converted into a **resemblance matrix** — a square matrix of pairwise similarity or dissimilarity values between every pair of sites, calculated according to a chosen resemblance coefficient:

- **Bray-Curtis dissimilarity**: one of the most widely used measures for abundance data in community ecology; ranges from 0 (identical composition) to 1 (no shared species), calculated from the sum of absolute abundance differences across species relative to total abundance summed across both sites. It is not a true metric distance in the strict mathematical sense (it does not satisfy the triangle inequality in all cases), but is widely favored in ecology because it ignores joint absences (two sites both lacking a species does not contribute to their calculated similarity), which is generally considered ecologically desirable since shared absence is not meaningful evidence of similarity.
- **Jaccard index/dissimilarity**: commonly used for presence/absence data, based on the proportion of shared species relative to total species present across both sites combined; like Bray-Curtis, it excludes joint absences from the calculation.
- **Euclidean distance**: the straight-line distance in multidimensional species space; less commonly favored for raw community abundance data because it is sensitive to joint absences and to overall abundance/sample-size differences between sites unless data are appropriately standardized or transformed first.

**Key Points**

- Choice of resemblance measure is a substantive analytical decision, not a minor technical detail, since different measures can emphasize different aspects of community structure (e.g., dominant species abundance patterns versus rare species presence/absence patterns) and can, in some cases, lead to different substantive conclusions about which sites are most similar.
- Data transformation prior to resemblance calculation (e.g., square-root or fourth-root transformation of abundance data, or standardization/relativization by species maximum or site total) is commonly applied to reduce the disproportionate influence of a small number of highly abundant, dominant species on the resulting resemblance matrix, allowing rarer species to contribute more proportionally to the calculated community pattern.

### Ordination Methods

Ordination techniques reduce the high dimensionality of a community dataset (many species) down to a small number of synthetic axes that can be visualized (typically in two or three dimensions), while attempting to preserve as much of the original pattern of similarity/dissimilarity among sites as possible.

**Unconstrained (indirect gradient analysis) ordination**

Summarizes community pattern using only the site-by-species matrix itself, without reference to any environmental data, allowing patterns to emerge from the community data alone before (optionally) being related to environmental variables afterward.

- **Principal Component Analysis (PCA)**: an eigenvector-based method that identifies orthogonal axes of maximum variance in the (typically Euclidean-distance-based) data; historically used in community ecology but now less favored for raw abundance data specifically because of known distortions (the "horseshoe effect," in which strongly non-linear underlying gradients can produce artifactually curved ordination patterns) when applied directly to typical community abundance datasets, though it remains suitable and widely used for other data types (e.g., environmental variable summarization, morphometric data).
- **Non-metric Multidimensional Scaling (NMDS)**: an iterative ordination technique that arranges sites in a low-dimensional space to best preserve the *rank order* of pairwise dissimilarities from the chosen resemblance matrix (commonly Bray-Curtis), rather than attempting to preserve exact dissimilarity magnitudes; widely favored in contemporary community ecology because it can be paired with ecologically appropriate resemblance measures (avoiding the horseshoe-effect distortions associated with Euclidean-distance-based methods on typical community data) and makes fewer assumptions about the underlying data distribution.
- **Correspondence Analysis (CA) and Detrended Correspondence Analysis (DCA)**: eigenvector-based methods specifically designed for typically noisy, non-linear community abundance/presence-absence data; DCA specifically incorporates a detrending procedure intended to correct the horseshoe-effect distortion that can otherwise arise in standard CA.

**Constrained (direct gradient analysis) ordination**

Explicitly incorporates a parallel environmental data matrix, constraining the resulting ordination axes to represent variation in community composition that is directly explainable by the measured environmental variables, rather than simply summarizing overall community variation regardless of its relationship (or lack thereof) to environment.

- **Redundancy Analysis (RDA)**: the constrained analog of PCA, appropriate when the underlying community-environment relationship is assumed to be reasonably linear.
- **Canonical Correspondence Analysis (CCA)**: the constrained analog of correspondence analysis, appropriate for the typically non-linear (unimodal, "hump-shaped") species response curves along environmental gradients that are common in real community ecological data, and generally preferred over RDA when species show strong turnover (many species absent at one extreme of the sampled environmental gradient).

**Key Points**

- The choice between linear-response-assuming methods (PCA, RDA) and unimodal-response-assuming methods (CA/DCA, CCA) should, in principle, be informed by the length of the underlying environmental gradient sampled (short gradients tend to produce more linear species responses; long gradients tend to produce unimodal responses with substantial species turnover), a consideration formally assessed via gradient-length diagnostics (e.g., examining DCA axis lengths in standard deviation units) before selecting a subsequent constrained ordination method. [Inference] The specific diagnostic thresholds and decision rules for this choice, while widely taught, involve some degree of judgment and are not a fully mechanical, unambiguous procedure in every dataset.

### Classification (Cluster Analysis)

Classification methods group sites into discrete clusters based on community similarity, in contrast to ordination's continuous, gradient-based representation:

- **Hierarchical agglomerative clustering**: begins with each site as its own cluster and iteratively merges the most similar clusters (using a chosen linkage method — e.g., single, complete, average, or Ward's linkage) until all sites are merged into a single cluster, typically visualized as a **dendrogram** showing the hierarchical merging sequence and the dissimilarity level at which each merge occurred.
- **k-means and other partitioning methods**: assign sites to a pre-specified number of clusters by minimizing within-cluster dissimilarity, requiring the number of clusters to be specified in advance (in contrast to hierarchical methods, which produce a full hierarchy that can be cut at any desired number of groups after the fact).

**Key Points**

- Ordination and classification are complementary rather than competing approaches: ordination is generally preferred when community variation is expected to be primarily continuous/gradient-like (as is common along most natural environmental gradients), while classification is more appropriate when discrete, genuinely distinct community types are expected or of specific management interest (e.g., formal habitat/vegetation classification systems).

### Hypothesis Testing on Multivariate Community Data

Because standard univariate statistical tests (ANOVA, t-tests) are not directly applicable to a multivariate resemblance matrix, specialized permutation-based methods have been developed:

- **PERMANOVA (Permutational Multivariate Analysis of Variance)**: tests whether community composition (as summarized by a chosen resemblance matrix) differs significantly among predefined groups of sites (e.g., treatment versus control, or among habitat types), using a permutation-based approach to generate a null distribution rather than relying on the parametric assumptions (e.g., multivariate normality) that standard MANOVA requires.
- **ANOSIM (Analysis of Similarities)**: a related, somewhat older permutation-based test of whether within-group community dissimilarity is smaller than between-group dissimilarity, producing a test statistic (R) and associated permutation-based p-value.
- **Mantel test**: tests for correlation between two independently calculated resemblance/distance matrices (e.g., a community dissimilarity matrix and a geographic distance matrix, to formally test for a distance-decay relationship, or a community dissimilarity matrix and an environmental distance matrix), using a permutation-based approach to account for the non-independence of pairwise distance values within a single matrix.
- **SIMPER (Similarity Percentage analysis)**: identifies which specific species contribute most to an observed dissimilarity between two groups of sites, providing an interpretive follow-up to a significant PERMANOVA or ANOSIM result by identifying the taxonomic drivers of the detected compositional difference, rather than only confirming that a difference exists.

### Applied and Interpretive Significance

- **Biomonitoring and environmental impact assessment**: multivariate community analysis is widely used to detect and characterize community-level responses to environmental disturbance, pollution, or management interventions, often in combination with the univariate diversity indices covered elsewhere in this chapter, since the two approaches provide complementary information (a univariate index can indicate that community diversity/structure has changed, while multivariate analysis can reveal what specifically has changed and along which environmental correlates).
- **Vegetation and habitat classification**: classification-based multivariate methods underlie many formal vegetation and habitat classification systems used in conservation planning, land management, and reserve-design applications.
- **Caution in interpretation**: ordination diagrams and cluster dendrograms are visualizations of statistical pattern reduction, not direct depictions of causal ecological process; apparent groupings or gradients must still be interpreted cautiously and, where possible, validated using appropriate hypothesis-testing procedures (PERMANOVA, Mantel tests) rather than relying on visual pattern inspection of an ordination plot alone. [Inference]

**Conclusion**

Multivariate community analysis provides the statistical toolkit necessary to work directly with full site-by-species community data matrices, preserving information about which specific species drive observed patterns that univariate diversity indices necessarily discard. Ordination methods (NMDS, CA/DCA, and their environmentally constrained analogs RDA/CCA) summarize and visualize community gradients, classification methods identify discrete community groupings, and permutation-based hypothesis tests (PERMANOVA, ANOSIM, Mantel tests) provide formal statistical inference on multivariate community patterns — together forming the standard methodological framework underlying contemporary community ecology, biomonitoring, and vegetation classification research.

**Related Topics**

- Diversity indices and species richness/evenness
- Community structure and diversity
- Beta diversity and distance-decay relationships
- Biomonitoring and bioindicator species
- Community assembly and environmental filtering
- Habitat and vegetation classification systems
- Disturbance and stability (community-level impact detection)