## Sequence Evolution and Substitution Models


### Overview

Sequence evolution refers to the process by which DNA, RNA, and protein sequences accumulate changes over evolutionary time through mutation, genetic drift, and selection. Substitution models are mathematical/statistical frameworks that describe the probability of one character state changing to another over a given period of evolutionary time, forming the essential quantitative foundation for molecular phylogenetics (Maximum Likelihood and Bayesian Inference), molecular clock analysis, and the detection of selection acting on genes.

**Key Points**

- A substitution model specifies the relative rates at which each character state (nucleotide, amino acid, or codon) changes to every other state.
- Models range from very simple (equal rates, equal frequencies) to highly parameterized (unequal rates and frequencies, rate heterogeneity across sites, distinct models for different codon positions).
- Model choice materially affects distance estimation, tree topology inference, and downstream conclusions such as divergence time and selection intensity.
- Substitution models are built on the mathematical framework of continuous-time Markov chains.

---

### The Continuous-Time Markov Chain Framework

#### Rate Matrices

Nucleotide (or amino acid/codon) substitution is modeled as a continuous-time Markov process, described by an instantaneous rate matrix $Q$, where each off-diagonal entry $q_{ij}$ gives the instantaneous rate of change from state $i$ to state $j$, and diagonal entries are set such that each row sums to zero:

$$q_{ii} = -\sum_{j \neq i} q_{ij}$$

#### Transition Probabilities

The probability of observing state $j$ at time $t$, given starting state $i$, is obtained from the matrix exponential of $Q$ scaled by $t$:

$$P(t) = e^{Qt}$$

where $P_{ij}(t)$ is the entry of the resulting matrix giving the probability of transitioning from $i$ to $j$ over time $t$. This transition probability matrix is the quantity directly used in likelihood calculations (see Felsenstein's pruning algorithm under Maximum Likelihood and Bayesian Inference).

#### Time-Reversibility

Most commonly used nucleotide substitution models are constructed to be **time-reversible**, satisfying the detailed balance condition:

$$\pi_i q_{ij} = \pi_j q_{ji}$$

where $\pi_i$ and $\pi_j$ are the equilibrium frequencies of states $i$ and $j$. Time-reversibility is a mathematically convenient property (it allows the likelihood of an unrooted tree to be computed without needing to specify the position of the root) and is a standard assumption in most widely used models, though it is a simplification that may not perfectly reflect all real evolutionary processes.

---

### Nucleotide Substitution Models

#### Jukes-Cantor (JC69)

The simplest possible nucleotide substitution model, assuming equal base frequencies ($\pi_A = \pi_C = \pi_G = \pi_T = 0.25$) and a single equal substitution rate between every pair of nucleotides.

$$Q_{JC69} = \begin{pmatrix} - & \mu & \mu & \mu \\ \mu & - & \mu & \mu \\ \mu & - & \mu & \mu \\ \mu & \mu & \mu & - \end{pmatrix}$$

The corrected genetic distance under JC69 (already introduced under Distance Methods) is:

$$d_{JC} = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

#### Kimura 2-Parameter (K80)

Introduces a distinction between **transition** rates ($\alpha$: purine↔purine or pyrimidine↔pyrimidine, i.e., A↔G and C↔T) and **transversion** rates ($\beta$: purine↔pyrimidine), reflecting the widely observed empirical pattern that transitions occur more frequently than transversions in most biological sequence data, while retaining the assumption of equal base frequencies.

$$Q_{K80} = \begin{pmatrix} - & \beta & \alpha & \beta \\ \beta & - & \beta & \alpha \\ \alpha & \beta & - & \beta \\ \beta & \alpha & \beta & - \end{pmatrix}$$

The transition/transversion rate ratio is commonly denoted $\kappa = \alpha/\beta$.

#### Felsenstein 1981 (F81)

Extends JC69 by allowing unequal base frequencies ($\pi_A, \pi_C, \pi_G, \pi_T$ estimated from the data or specified) while retaining a single substitution rate for all changes (no transition/transversion distinction).

#### Hasegawa-Kishino-Yano (HKY85)

Combines the key features of K80 and F81: unequal base frequencies **and** a distinct transition/transversion rate ratio ($\kappa$). HKY85 is widely used as a reasonably realistic yet still relatively simple general-purpose nucleotide model.

#### Tamura-Nei (TN93)

Extends HKY85 by further distinguishing the two classes of transitions from one another — separate rates for A↔G transitions versus C↔T transitions — in addition to unequal base frequencies, while transversions remain grouped under a single rate.

#### General Time-Reversible (GTR)

The most heavily parameterized time-reversible nucleotide model in common use, allowing each of the six possible substitution types (A↔C, A↔G, A↔T, C↔G, C↔T, G↔T) to have its own independent rate parameter, in addition to unequal base frequencies.

$$Q_{GTR} = \begin{pmatrix} - & a\pi_C & b\pi_G & c\pi_T \\ a\pi_A & - & d\pi_G & e\pi_T \\ b\pi_A & d\pi_C & - & f\pi_T \\ c\pi_A & e\pi_C & f\pi_G & - \end{pmatrix}$$

**Key Points**

- GTR has 4 free base-frequency parameters (3 independent, since they sum to 1) plus 6 rate parameters (5 independent, since rates are typically normalized), totaling 8 free parameters — the maximum number of free parameters possible while retaining time-reversibility for a 4-state nucleotide model.
- All the simpler models described above (JC69, K80, F81, HKY85, TN93) are special cases (nested submodels) of GTR obtained by constraining certain parameters to be equal, which is why likelihood ratio tests can be used to formally compare them.

```mermaid
flowchart TD
    A[JC69<br/>Equal rates, equal freq] --> B[K80<br/>+ Transition/Transversion Rates]
    A --> C[F81<br/>+ Unequal Base Frequencies]
    B --> D[HKY85<br/>Unequal Freq + Ts/Tv Ratio]
    C --> D
    D --> E[TN93<br/>+ Separate Transition Rates]
    D --> F[GTR<br/>All 6 Rates Independent]
    E --> F
```

---

### Rate Heterogeneity Across Sites

Real sequence alignments virtually always show variation in substitution rate from site to site, reflecting differing levels of functional/selective constraint (e.g., a structurally critical amino acid position evolves more slowly than a neutral site).

#### Gamma-Distributed Rate Variation (+G)

Models among-site rate variation using a gamma distribution, typically discretized into a small number of rate categories (commonly 4) for computational tractability, each with an associated rate multiplier and equal prior probability of a given site falling into that category.

$$f(r) = \frac{\beta^\alpha r^{\alpha - 1} e^{-\beta r}}{\Gamma(\alpha)}, \quad \text{with mean rate constrained to 1}$$

**Key Points**

- The shape parameter $\alpha$ controls the degree of rate heterogeneity: small $\alpha$ (e.g., < 1) indicates strong heterogeneity (most sites evolve slowly, a small proportion evolve very fast); large $\alpha$ approaches a nearly uniform rate across sites (approximating no rate heterogeneity).
- $\alpha$ is typically estimated from the data via maximum likelihood alongside the other model parameters.

#### Proportion of Invariant Sites (+I)

Models a discrete proportion of sites ($p_{inv}$) as entirely incapable of varying (invariant, e.g., due to extremely strong functional constraint), with the remaining sites evolving according to the chosen substitution model (with or without additional gamma-distributed rate variation among the variable sites).

#### Combined Models (+G+I)

Many analyses combine both gamma-distributed rate variation and a proportion of invariant sites, though [Inference] some methodological literature has noted that jointly estimating both $\alpha$ and $p_{inv}$ from the same dataset can, in some circumstances, produce parameter non-identifiability or estimation instability (since a strong gamma shape with low $\alpha$ can partially mimic the effect of invariant sites), so model adequacy and parameter estimates under combined +G+I models are sometimes checked carefully against the specific dataset and software behavior.

```mermaid
flowchart LR
    A[Alignment Site] --> B{Site Evolutionary<br/>Constraint}
    B -->|Very high constraint| C[Invariant<br/>proportion p_inv]
    B -->|Variable constraint| D[Gamma-Distributed<br/>Rate Categories]
    D --> D1[Rate Category 1<br/>slowest]
    D --> D2[Rate Category 2]
    D --> D3[Rate Category 3]
    D --> D4[Rate Category 4<br/>fastest]
```

---

### Amino Acid Substitution Models

For protein-coding sequence analysis at the amino acid level (rather than nucleotide level), substitution is modeled using empirically derived rate matrices reflecting observed patterns of amino acid interchangeability, since the 20×20 space of possible amino acid substitutions is too large to parameterize freely for typical dataset sizes.

- **PAM (Point Accepted Mutation) matrices**: among the earliest empirical amino acid substitution matrices, derived from comparisons of closely related protein sequences.
- **BLOSUM (BLOck SUbstitution Matrix) matrices**: derived from conserved blocks in more divergent protein sequence alignments; different BLOSUM matrices (e.g., BLOSUM62) are calibrated for different levels of sequence divergence.
- **WAG, LG, and other model families**: empirically derived general amino acid substitution matrices commonly used in modern phylogenetic software, estimated from large curated protein alignment databases, often considered improvements over older PAM/BLOSUM matrices for phylogenetic likelihood calculations specifically (as opposed to pairwise alignment scoring, where PAM/BLOSUM remain standard).

[Unverified] The relative performance of specific amino acid model variants (e.g., LG versus WAG versus more recent alternatives) can differ depending on the taxonomic group and gene(s) analyzed; current model selection tools and benchmarking literature should be consulted when choosing among them for a specific dataset.

---

### Codon Substitution Models

For protein-coding DNA sequences, codon-based models operate on the 61 sense codons (excluding stop codons) as the unit of character state, allowing explicit estimation of the relative rates of **synonymous** (silent, not changing the encoded amino acid) versus **nonsynonymous** (changing the encoded amino acid) substitutions — a powerful tool for detecting the action of natural selection at the molecular level.

#### The dN/dS (ω) Ratio

The central parameter of codon models is $\omega = dN/dS$, the ratio of the nonsynonymous substitution rate to the synonymous substitution rate:

- $\omega = 1$: substitutions accumulate at the same rate regardless of amino acid change, consistent with **neutral evolution** at the protein level.
- $\omega < 1$: nonsynonymous changes are removed more often than synonymous ones, consistent with **purifying (negative) selection** constraining protein sequence change.
- $\omega > 1$: nonsynonymous changes accumulate faster than synonymous ones, consistent with **positive (diversifying) selection** favoring amino acid change.

#### The Goldman-Yang / Muse-Gaut Framework

The standard codon substitution model framework (Goldman & Yang 1994; Muse & Gaut 1994) defines the instantaneous rate of change between codon $i$ and codon $j$ typically as:

$$q_{ij} = \begin{cases} 0 & \text{if } i, j \text{ differ at more than one position} \\ \pi_j & \text{synonymous transversion} \\ \kappa\pi_j & \text{synonymous transition} \\ \omega\pi_j & \text{nonsynonymous transversion} \\ \omega\kappa\pi_j & \text{nonsynonymous transition} \end{cases}$$

where $\kappa$ is the transition/transversion ratio and $\pi_j$ reflects the equilibrium frequency of the target codon (or, in simpler variants, of its constituent nucleotides).

**Key Points**

- Most codon models disallow instantaneous changes at more than one nucleotide position simultaneously within a codon, since such multi-nucleotide-position codon changes are treated as requiring two sequential single-nucleotide substitutions.
- Site models (e.g., the M1a/M2a, M7/M8 model pairs used in tools such as PAML/codeml) allow $\omega$ to vary across codon sites within a gene, enabling detection of a subset of sites under positive selection even when the gene-wide average $\omega$ is well below 1.
- Branch-site models further allow $\omega$ to vary both across sites and across specific lineages (foreground branches of interest versus background branches), used to test for episodic positive selection restricted to particular lineages.

```mermaid
flowchart TD
    A[Codon-Based Alignment] --> B[Estimate dN and dS<br/>per Site/Branch/Combination]
    B --> C{omega = dN/dS}
    C -->|omega less than 1| D[Purifying Selection]
    C -->|omega approx 1| E[Neutral Evolution]
    C -->|omega greater than 1| F[Positive/Diversifying<br/>Selection]
```

---

### Model Selection

#### Comparing Nested Models: Likelihood Ratio Test

Since simpler models (e.g., JC69) are nested within more complex ones (e.g., GTR), a likelihood ratio test can formally assess whether the additional parameters of the more complex model provide a statistically significant improvement in fit:

$$LRT = 2(\ln L_{complex} - \ln L_{simple}) \sim \chi^2_{df}$$

where $df$ is the difference in the number of free parameters between the two models.

#### Information Criteria for Non-Nested Comparisons

- **AIC**: $AIC = -2\ln L + 2k$
- **BIC**: $BIC = -2\ln L + k\ln(n)$, where $n$ is sample size (commonly, the number of aligned sites)
- **AICc**: a small-sample-corrected version of AIC, recommended when the ratio of sample size to number of parameters is relatively low.

These criteria penalize model complexity (the number of free parameters $k$) against the improvement in log-likelihood, allowing comparison even among non-nested models, and are the standard approach implemented in model selection software such as jModelTest, ModelTest-NG, and PartitionFinder (the latter also handling partitioned datasets, e.g., assigning different models to different genes or codon positions within a combined alignment).

---

### Substitution Saturation

At sufficiently large evolutionary distances, multiple substitutions can occur repeatedly at the same site (multiple hits), causing the observed proportion of differences (p-distance) to underestimate the true number of substitutions and eventually to plateau or even decline for extremely divergent sequence comparisons — a phenomenon known as **saturation**.

**Key Points**

- Saturation particularly affects rapidly evolving sites (e.g., third codon positions in protein-coding genes, or certain non-coding regions) at deep phylogenetic timescales.
- Substitution models with appropriate correction for multiple hits (as described above) are specifically designed to counteract saturation, but severe saturation can still erode phylogenetic signal to the point where accurate branch length and topology estimation becomes difficult regardless of model sophistication.
- Saturation plots (observed p-distance plotted against model-corrected genetic distance) are a common diagnostic tool: a strong plateauing pattern indicates that a locus or codon position may carry limited useful phylogenetic signal for deep-level relationships, even though it may remain informative for more recent divergences.

```mermaid
flowchart LR
    A[True Evolutionary<br/>Distance] --> B[Observed p-distance]
    B -->|Low divergence| C[p-distance tracks<br/>true distance closely]
    B -->|High divergence| D[Multiple Hits Accumulate<br/>p-distance plateaus:<br/>Saturation]
```

---

### Worked Example: Model Selection Workflow

**Example**

For a multi-gene alignment intended for phylogenetic analysis:

1. Partition the alignment by gene and, within protein-coding genes, potentially by codon position (1st+2nd vs. 3rd), since substitution dynamics often differ substantially between these partitions.
2. For each partition, evaluate candidate models (JC69 through GTR, with and without +G and +I) using a tool such as ModelTest-NG.
3. Select the best-fitting model per partition based on AICc or BIC (balancing fit against overparameterization risk, especially for smaller partitions).
4. Optionally, test whether a partitioned analysis (separate model parameters per partition) significantly improves fit over an unpartitioned analysis, again using AIC/BIC-based comparison.
5. Proceed to tree estimation (ML or Bayesian) using the selected, potentially partitioned, model scheme.

**Output**

A typical model selection report might indicate: "GTR+G+I selected for the 1st+2nd codon position partition (AICc = 24,531.2); HKY+G selected for the 3rd codon position partition (AICc = 31,204.7), reflecting the generally higher substitution rate and reduced selective constraint typical of synonymous third-position sites."

---

### Comparison of Common Substitution Models

| Model | Base Frequencies | Ts/Tv Distinction | Free Parameters | Typical Use |
| --- | --- | --- | --- | --- |
| JC69 | Equal | No | 0 | Simple baseline; rarely optimal for real data |
| K80 | Equal | Yes (1 ratio) | 1 | Closely related sequences with clear Ts/Tv bias |
| F81 | Unequal | No | 3 | Compositional bias without rate distinction |
| HKY85 | Unequal | Yes (1 ratio) | 4 | Common general-purpose default |
| TN93 | Unequal | Yes (2 transition rates) | 5 | Finer transition rate resolution |
| GTR | Unequal | Yes (6 rates) | 8 | Most flexible; standard for phylogenomic analyses |

---

### Strengths and Limitations

**Key Points**

Strengths:

- Provides a rigorous, testable statistical foundation for phylogenetic inference, distance estimation, and molecular clock analysis.
- Codon-based dN/dS models offer a direct, quantitative window into the action of natural selection on protein-coding sequences, widely used across evolutionary and biomedical research.
- Model selection procedures (LRT, AIC, BIC) provide principled, standardized ways to balance model fit against overparameterization across highly varied datasets.

Limitations:

- All commonly used models are simplifications of the true underlying mutational and selective processes; time-reversibility, in particular, is a mathematical convenience that may not perfectly hold for all real sequence evolution.
- Model misspecification (using an inadequate model for the true underlying process) can bias branch length estimates, tree topology inference, and divergence time estimates.
- Codon-based selection tests (dN/dS) average signal across a gene or site class and can have limited power to detect selection acting on very few sites or over very short evolutionary timescales, and are sensitive to recombination and alignment quality.
- Rate heterogeneity models (+G, +I) improve realism but add parameters that must be reliably estimated, which can be challenging with limited sequence data or a limited number of taxa.

---

### Applications

- Foundation for essentially all modern molecular phylogenetic tree-building (see Maximum Likelihood and Bayesian Inference, Distance Methods).
- Molecular clock calibration and divergence time estimation, where accurate branch-length (substitution accumulation) modeling is essential.
- Detecting genes or specific codon sites under positive selection in evolutionary and biomedical research (e.g., host-pathogen coevolution, immune gene evolution, drug resistance evolution).
- Estimating mutation rates and comparing them across genomic regions, lineages, or taxa.
- Informing sequence alignment scoring systems (particularly amino acid substitution matrices) used broadly across bioinformatics beyond phylogenetics specifically.

---

**Next Steps**

- Maximum Likelihood and Bayesian Inference methodology
- Molecular clocks and divergence time estimation
- Detecting selection: dN/dS methods and site/branch-site models (PAML, HyPhy)
- Codon usage bias and its evolutionary causes
- Genome evolution: gene duplication, gene family evolution, and pseudogenes
- Neutral theory and nearly-neutral theory of molecular evolution
- Multiple sequence alignment methods and their impact on substitution model inference
- Partitioned phylogenetic analysis and mixture models