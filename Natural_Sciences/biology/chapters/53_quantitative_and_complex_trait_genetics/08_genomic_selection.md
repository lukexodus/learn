## Genomic Selection

### Overview

Genomic selection (GS) is a breeding methodology that predicts an individual's breeding value directly from genome-wide molecular marker data, using a statistical model trained on a reference population with both genotypes and phenotypes. Unlike marker-assisted selection, which targets a small number of validated major-effect loci, genomic selection uses all markers simultaneously — typically thousands to millions of SNPs — to capture the cumulative effect of many small-effect loci across the genome, making it particularly well-suited to highly polygenic traits.

**Key Points**

- GS estimates a Genomic Estimated Breeding Value (GEBV) for each individual, without requiring identification of individual causal loci
- GS relies on genome-wide linkage disequilibrium between markers and causal variants, not on validating specific marker-QTL associations
- GS enables selection at very young ages (even pre-phenotype, e.g., at birth or seedling stage), substantially shortening generation intervals

### Core Statistical Framework

The foundational GS model (Meuwissen, Hayes, and Goddard, 2001) predicts phenotype as a linear function of genome-wide marker genotypes:

$$y_i = \mu + \sum_{j=1}^{M} x_{ij} \, g_j + e_i$$

Where:

- $y_i$ = phenotype of individual $i$
- $\mu$ = population mean
- $M$ = total number of markers genome-wide
- $x_{ij}$ = genotype (allele dosage: 0, 1, 2) of individual $i$ at marker $j$
- $g_j$ = estimated effect of marker $j$
- $e_i$ = residual error

The Genomic Estimated Breeding Value for a candidate (with phenotype unknown) is then:

$$GEBV_i = \sum_{j=1}^{M} x_{ij} \, \hat{g}_j$$

Because the number of markers ($M$) vastly exceeds the number of phenotyped individuals in the training population ($N$) — the classic "$p \gg n$" problem — ordinary least squares regression is not directly applicable, and specialized statistical approaches are required.

### Training Population and the Reference-Candidate Structure

```mermaid
flowchart TD
    A["Training/Reference Population<br/>(genotypes AND phenotypes known)"] --> B["Fit Genomic Prediction Model<br/>(estimate marker effects g_j)"]
    B --> C["Prediction Equation<br/>GEBV = sum(x_ij * g_hat_j)"]
    D["Candidate Population<br/>(genotypes ONLY, no phenotype yet)"] --> C
    C --> E["Ranked GEBVs"]
    E --> F["Select Top Candidates<br/>as Parents"]
    F -->|"Update over generations"| A
```

The accuracy of GEBVs depends critically on the **genetic relatedness** between the training population and candidates being predicted, the **size of the training population**, the **heritability of the trait**, and the **marker density** relative to the extent of LD in the population (governed by effective population size).

### Statistical Methods for Estimating Marker Effects

#### 1. GBLUP (Genomic Best Linear Unbiased Prediction)

Reformulates the marker-based model using a **genomic relationship matrix (GRM)**, computed directly from genome-wide SNP data, in place of the pedigree-based relationship matrix used in traditional BLUP:

$$\mathbf{y} = \mathbf{X}\boldsymbol{\beta} + \mathbf{Zu} + \mathbf{e}, \quad \mathbf{u} \sim N(0, \mathbf{G}\sigma_u^2)$$

Where $\mathbf{G}$ is the genomic relationship matrix built from SNP genotypes (e.g., via the VanRaden method), replacing the pedigree-derived $\mathbf{A}$-matrix. GBLUP assumes all markers have equal, small variance contributions — appropriate for highly polygenic traits with no single large-effect locus.

#### 2. Bayesian Methods (BayesA, BayesB, BayesCπ)

Allow marker effect variances to differ across the genome, better accommodating traits influenced by a mixture of large- and small-effect loci:

- **BayesA**: assumes all markers have an effect, but effect sizes follow a heavy-tailed (scaled-t) distribution, allowing some markers larger effects than under GBLUP's equal-variance assumption
- **BayesB**: assumes a proportion $\pi$ of markers have zero effect (sparsity), with the remainder following BayesA-like heavy-tailed effects — better suited when a trait has a mix of major and minor QTLs
- **BayesCπ**: similar to BayesB but estimates $\pi$ (the proportion of markers with nonzero effect) from the data itself rather than fixing it a priori

#### 3. Machine Learning Approaches

Random forests, gradient boosting, and neural network-based methods have also been applied to genomic prediction, potentially capturing non-additive (epistatic) effects that linear models miss, though [Inference] their advantage over well-tuned linear Bayesian methods is often modest and trait/dataset-dependent in empirical comparisons to date.

### Prediction Accuracy

Genomic prediction accuracy ($r_{GEBV}$) — the correlation between GEBV and true breeding value — depends on:

$$r_{GEBV} \approx \sqrt{\frac{N \, h^2}{N \, h^2 + M_{eff}}}$$

Where $N$ is training population size, $h^2$ is trait heritability, and $M_{eff}$ is the effective number of independent chromosome segments (related to effective population size and genome length). This shows accuracy increases with:

- Larger training population size ($N$)
- Higher trait heritability
- Closer genetic relationship between training and candidate populations
- Higher marker density relative to the extent of LD decay in the population

**Example**

A dairy cattle genomic selection program with a training population of 10,000 progeny-tested bulls achieves substantially higher GEBV accuracy for milk production traits than a program with only 1,000 reference animals, all else equal, illustrating why major dairy breeding organizations have invested heavily in expanding reference population size internationally through shared genomic databases. [Unverified — exact accuracy figures are program- and trait-specific]

### Impact on Annual Genetic Gain

Genomic selection's primary advantage is reducing **generation interval** ($L$) in the annual genetic gain equation:

$$\Delta G = \frac{i \, r_{GEBV} \, \sigma_A}{L}$$

In traditional progeny-testing dairy programs, generation interval could span 5–7 years (time to progeny-test a bull via daughter records). Genomic selection allows selection decisions at birth based on genotype alone, potentially cutting generation interval substantially and thereby increasing annual genetic gain even when per-generation prediction accuracy is somewhat lower than progeny testing. [Inference] This trade-off — accepting a modest accuracy reduction in exchange for a large generation-interval reduction — has been widely credited as the reason genomic selection produced such marked increases in annual genetic gain in dairy cattle breeding following its adoption in the late 2000s.

### Validation Strategies

- **Cross-validation within the reference population**: partitioning the training population into folds, masking phenotypes, and testing prediction accuracy against known values
- **Forward validation**: training on an earlier generation/cohort and validating predictions against phenotypes subsequently observed in a later, independent generation — considered more representative of real-world deployment accuracy than random cross-validation

### Genomic Selection vs. Marker-Assisted Selection

| Aspect | Genomic Selection | Marker-Assisted Selection |
| --- | --- | --- |
| Marker density | Genome-wide (thousands–millions) | Few, validated markers |
| Trait suitability | Polygenic traits (many small-effect loci) | Oligogenic traits (few large-effect loci) |
| QTL identification needed | No — statistical model captures effects without explicit QTL discovery | Yes — requires prior QTL mapping/GWAS validation |
| Model retraining | Requires periodic retraining as LD/allele frequencies shift across generations | Marker-trait association assumed stable, but can decay |

### Applications Across Species

- **Dairy cattle breeding**: the most mature and widely cited GS application, dramatically reducing generation interval and increasing the rate of genetic gain for milk yield, fertility, and health traits
- **Plant breeding**: genomic selection is increasingly used in maize, wheat, and other major crops to predict performance of breeding lines before extensive multi-environment field trials, accelerating breeding cycles
- **Aquaculture and other livestock**: applied in species such as salmon and pigs, particularly for traits difficult or costly to measure directly (e.g., disease resistance, carcass quality)
- **Human genetics parallel**: the polygenic score (PGS) methodology used in human genetics is methodologically closely related to genomic selection's GEBV framework, both aggregating genome-wide marker effects into a single predictive score

### Limitations and Challenges

- **Need for a large, representative, accurately phenotyped training population** — GS accuracy degrades substantially as genetic relatedness between training and candidate populations decreases
- **Model decay over generations**: as allele frequencies shift and recombination reshuffles LD patterns under continued selection, marker effect estimates become progressively less accurate, requiring periodic retraining with updated phenotypic/genotypic data
- **Non-additive genetic effects** (dominance, epistasis) are often not fully captured by standard additive GBLUP models, though extensions incorporating dominance and epistatic relationship matrices exist
- **Cost of genotyping**, though substantially reduced with modern SNP array and genotyping-by-sequencing technologies, remains a nontrivial ongoing expense at scale

### Common Misinterpretations

- **"Genomic selection eliminates the need for phenotyping."** GS fundamentally depends on an adequately sized, accurately phenotyped training/reference population; without ongoing phenotypic data collection to retrain and validate models, prediction accuracy will degrade over time.
- **"A GEBV is equivalent to a fully known breeding value."** GEBV is a statistical prediction with an associated accuracy/reliability, not a direct measurement of true genetic merit.
- **"Genomic selection accuracy is constant across all target populations."** Accuracy is highly dependent on genetic relatedness to the training population; applying a model trained in one breed, population, or environment to a genetically distant target population typically yields substantially reduced accuracy, directly analogous to the ancestry-portability problem seen in human polygenic scores.

### Related Topics

- Marker-assisted selection and QTL mapping
- Polygenic scores in human genetics (methodological parallel)
- The breeder's equation and annual genetic gain
- GBLUP and genomic relationship matrices
- Bayesian variable selection methods (BayesA/B/Cπ)
- Effective population size and linkage disequilibrium decay
- Multi-trait and multi-environment genomic prediction models