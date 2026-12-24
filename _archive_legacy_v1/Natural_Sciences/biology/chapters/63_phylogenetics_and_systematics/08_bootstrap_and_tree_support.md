## Bootstrap and Tree Support

### Overview

Bootstrap analysis and related resampling techniques are the standard statistical framework for quantifying confidence in the branches (clades) of an estimated phylogenetic tree. Because a phylogeny is inferred from a finite sample of characters (sites), any given tree topology carries statistical uncertainty; bootstrap support values, along with alternative measures like the Bayesian posterior probability and Bremer support, provide a way to express how strongly the data support each node in the tree.

**Key Points**

- Tree support measures answer the question: "How much confidence should be placed in this particular clade, given the data?"
- The nonparametric bootstrap (Felsenstein 1985) is the most widely used method, applicable to parsimony, distance, and ML frameworks alike.
- Bayesian posterior probabilities serve an analogous support role within Bayesian tree inference but are computed and interpreted differently.
- No single support measure is universally agreed to be the "correct" one; each carries different statistical assumptions and interpretations.

---

### The Nonparametric Bootstrap

#### Rationale

Introduced to phylogenetics by Felsenstein (1985), the bootstrap treats the observed character matrix (aligned sites) as an empirical estimate of the "true" underlying distribution of characters, and asks: if we could resample new datasets from that same underlying process, how often would we recover the same clades?

#### Algorithm

1. From the original alignment of $n$ characters (sites), generate a **pseudo-replicate** dataset by resampling $n$ characters **with replacement** from the original matrix. Some original sites may appear multiple times in a replicate; others may be excluded entirely.
2. Perform the full phylogenetic analysis (parsimony, distance, or ML tree search) on this pseudo-replicate dataset, generating a bootstrap tree.
3. Repeat steps 1–2 many times (typically 100–1000+ replicates, depending on computational budget and the required precision of support values).
4. For each clade observed in the original (best) tree, calculate the proportion of bootstrap replicate trees in which that same clade appears — the **bootstrap support value** (often expressed as a percentage).

```mermaid
flowchart TD
    A[Original Character Matrix<br/>n sites] --> B[Resample n Sites<br/>With Replacement]
    B --> C[Pseudo-Replicate Dataset]
    C --> D[Full Tree Search<br/>Parsimony / ML / Distance]
    D --> E[Bootstrap Replicate Tree]
    E --> F{Repeat 100-1000+ times}
    F --> G[Tabulate Clade Frequencies<br/>Across All Replicate Trees]
    G --> H[Bootstrap Support Values<br/>on Original Best Tree]
```

#### Summarizing Bootstrap Trees

The set of bootstrap replicate trees is typically summarized as a **majority-rule consensus tree**, with each clade annotated by the percentage of replicate trees in which it appeared. This annotated consensus (or the original best tree annotated with bootstrap values at each node) is the standard way bootstrap support is reported and visualized.

**Example**

A node reported as "Clade (A,B,C): BS = 87" indicates that the monophyletic group containing taxa A, B, and C appeared in 87% of the bootstrap pseudo-replicate trees.

---

### Interpreting Bootstrap Values

#### Conventional Thresholds

- **≥ 95–100%**: generally regarded as strong support.
- **70–94%**: moderate support.
- **< 70%**: weak or equivocal support; such clades are often treated cautiously or collapsed in a reduced/consensus tree.

[Inference] These percentage thresholds are widely used heuristics in the literature rather than statistically derived universal cutoffs; the appropriate threshold for concluding a clade is "well-supported" can depend on dataset size, substitution model, and the specific analytical context, so treating them as strict, universally applicable rules should be done cautiously.

#### Known Statistical Properties

- Felsenstein and others have noted that bootstrap proportions in phylogenetics are generally **conservative** — that is, a bootstrap support value of, e.g., 70% does not necessarily correspond to a 70% probability that the clade is "true," and simulation studies have found the nonparametric bootstrap can, in some conditions, underestimate the true confidence level relative to a nominal frequentist interpretation.
- Bootstrap support is sensitive to the amount and quality of phylogenetic signal in the data: short internal branches (representing rapid past speciation events) tend to receive low bootstrap support regardless of overall dataset size, since little data separate the alternative resolutions.
- Systematic error (e.g., long-branch attraction, model misspecification) can produce **high bootstrap support for an incorrect clade**, since the same bias affecting the original analysis is replicated consistently across bootstrap pseudo-replicates. High bootstrap support therefore reflects consistency/precision of the signal in the data under the assumed model, not necessarily the accuracy (true correctness) of the inferred relationship.

---

### Variants and Related Resampling Methods

#### Jackknife Resampling

Rather than resampling with replacement, the jackknife removes a random subset of characters (commonly ~37%, corresponding to a "delete-half" or similar jackknife scheme) **without replacement** in each pseudo-replicate, then reanalyzes the reduced dataset. Clade frequencies across jackknife replicates are interpreted analogously to bootstrap support.

#### Rapid Bootstrap Approximations

Because standard bootstrapping requires a full independent tree search for every pseudo-replicate (computationally expensive for large datasets under ML), several faster approximations have been developed:

- **RAxML rapid bootstrap**: uses a fast heuristic search algorithm optimized specifically for generating many bootstrap replicates efficiently under ML.
- **Ultrafast Bootstrap (UFBoot, implemented in IQ-TREE)**: approximates the bootstrap support calculation using a different algorithmic strategy, producing support values that are designed to more directly approximate the probability that a clade is correct (less conservative than the classic Felsenstein bootstrap), while running substantially faster.

[Unverified] The precise statistical properties and recommended interpretation thresholds for UFBoot values relative to classic bootstrap values are the subject of ongoing methodological refinement; consulting the current IQ-TREE documentation and relevant benchmarking literature is advisable when interpreting specific UFBoot output.

#### Approximate Likelihood Ratio Test (aLRT) and SH-aLRT

An alternative, faster approach to assessing branch support under ML: tests whether the likelihood of the ML tree is significantly better than the likelihood of the best alternative topology differing only by the resolution of that one branch (essentially testing whether the branch length for that internal edge is significantly greater than zero). The **SH-aLRT** (Shimodaira-Hasegawa-like aLRT) applies a resampling-based correction to this test for improved reliability, and is commonly reported alongside UFBoot values in modern ML software output.

---

### Bayesian Posterior Probability as a Support Measure

Within Bayesian phylogenetic inference, node support is expressed directly as the **posterior probability** of a clade — the proportion of trees in the MCMC-sampled posterior distribution that contain that clade (see the Maximum Likelihood and Bayesian Inference topic for the underlying MCMC methodology).

**Key Points**

- Posterior probabilities are interpreted as direct probabilities that a clade is correct, given the specified model and priors — a different interpretation than the bootstrap's resampling-based frequentist logic.
- Bayesian posterior probabilities have, in various empirical comparisons, been observed to be numerically higher than bootstrap support values for the same clades on the same dataset.
- [Inference] Some methodological studies have argued that posterior probabilities can be anti-conservative (overconfident) under certain conditions such as model misspecification, though the generality and magnitude of this effect across different datasets and models remains a topic of ongoing discussion in the literature rather than a fully settled matter.

---

### Bremer Support (Decay Index)

Specific to parsimony analysis: rather than a resampling-based frequency, Bremer support (also called the decay index) measures how many **additional steps** must be tolerated (i.e., how much longer a suboptimal tree must be allowed to be) before a given clade is no longer present in the strict consensus of all trees within that step range.

$$\text{Bremer support for clade } X = L_{\text{constrained (no clade X)}} - L_{\text{optimal}}$$

where $L_{\text{optimal}}$ is the length of the most parsimonious tree(s) and $L_{\text{constrained}}$ is the length of the shortest tree(s) in which clade $X$ is constrained to be absent (not monophyletic).

- A **higher Bremer support value** indicates the clade is only lost after tolerating a comparatively large number of extra steps, suggesting stronger relative support from the character data.
- Unlike bootstrap or posterior probability, Bremer support is not a probability or percentage, but an integer count of extra steps, making direct comparison across different datasets or matrices less straightforward.

---

### Comparison of Support Measures

| Measure | Framework | Basis | Output Scale | Typical Interpretation |
| --- | --- | --- | --- | --- |
| Nonparametric Bootstrap | Any (parsimony, ML, distance) | Resampling characters with replacement | 0–100% | Frequency of clade recovery across replicates (often conservative) |
| Jackknife | Any | Resampling characters without replacement (deletion) | 0–100% | Similar to bootstrap |
| UFBoot | ML | Fast approximate resampling | 0–100% | Approximates probability of clade correctness; less conservative than classic bootstrap |
| SH-aLRT | ML | Likelihood ratio test on branch length | 0–100 (as a test statistic-derived percentage) | Statistical test of whether branch length differs from zero |
| Bayesian Posterior Probability | Bayesian (MCMC) | Frequency of clade in posterior sample | 0–1 (or 0–100%) | Direct probability of clade given model + priors |
| Bremer Support (Decay Index) | Parsimony | Extra steps needed to lose the clade | Integer (steps) | Relative strength of character support for the clade |

---

### Practical Considerations for Bootstrap Analysis

**Key Points**

- **Number of replicates**: while 100 replicates was historically common, current recommendations and computational capacity generally favor 500–1000+ replicates (or use of fast approximations like UFBoot) for more stable support value estimates.
- **Computational cost scales with dataset size and search thoroughness**: full bootstrap under exhaustive or thorough heuristic search settings can be prohibitively slow for large phylogenomic datasets, motivating the rapid/ultrafast approximations described above.
- **Support values do not validate the substitution model or overall alignment quality**: high bootstrap support reflects internal consistency of signal in the data as analyzed, not correctness of the underlying alignment or appropriateness of the evolutionary model chosen.
- **Reporting practice**: it is standard in publications to display bootstrap percentages (and/or posterior probabilities) directly on tree figures at each internal node, often only labeling nodes above a chosen threshold (e.g., only values ≥ 50%) to reduce visual clutter.

```mermaid
flowchart LR
    A[Phylogenetic Tree Support Measures] --> B[Resampling-Based]
    A --> C[Model/Likelihood-Based]
    A --> D[Parsimony-Specific]
    B --> B1[Nonparametric Bootstrap]
    B --> B2[Jackknife]
    B --> B3[UFBoot]
    C --> C1[SH-aLRT]
    C --> C2[Bayesian Posterior Probability]
    D --> D1[Bremer Support / Decay Index]
```

---

### Applications in Systematics

- Standard reporting requirement in nearly all published molecular phylogenetic studies, providing readers with a measure of confidence for each clade in a proposed tree.
- Identifying weakly supported nodes that may warrant additional data (more loci, more taxa) or alternative analytical approaches (e.g., coalescent-based species tree methods) before being treated as established relationships.
- Distinguishing hard polytomies (true simultaneous divergence) from soft polytomies (unresolved relationships due to insufficient data/signal) by examining patterns of low support across alternative resolutions.
- Comparing the relative robustness of competing phylogenetic hypotheses when combined with formal topology tests (e.g., using bootstrap-based approaches like the Shimodaira-Hasegawa test).

---

**Related Topics**

- Consensus tree methods (strict, majority-rule, Adams)
- Maximum Likelihood and Bayesian Inference methodology
- Long-branch attraction and systematic error in phylogenetics
- Topology hypothesis testing (SH test, AU test, Bayes factors)
- Multispecies coalescent methods and gene tree/species tree discordance
- Phylogenomic dataset assembly and locus/partition selection
- Model selection and model adequacy testing in phylogenetics
- Molecular clocks and divergence time estimation