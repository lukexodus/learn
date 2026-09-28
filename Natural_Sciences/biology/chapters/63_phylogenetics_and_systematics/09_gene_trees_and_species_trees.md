## Gene Trees and Species Trees

### Overview

A central conceptual and methodological distinction in modern phylogenetics is between a **gene tree** — the evolutionary history of a single locus or genomic region — and a **species tree** — the evolutionary history of the populations/species themselves. While gene trees are often treated as direct proxies for species relationships, evolutionary processes such as incomplete lineage sorting, gene duplication/loss, and horizontal gene transfer can cause individual gene trees to differ from each other and from the true species tree. Reconciling this discordance is a major focus of contemporary phylogenomics.

**Key Points**

- A gene tree describes the coalescent history of alleles/sequences at a single locus; a species tree describes the branching history of populations or species.
- Gene tree/species tree discordance is expected under standard population genetic theory, not merely a product of estimation error.
- The multispecies coalescent (MSC) provides the standard statistical framework for modeling this discordance and estimating species trees from multiple gene trees.
- Other biological processes (duplication/loss, hybridization/introgression, horizontal gene transfer) also produce discordance and require distinct modeling approaches.

---

### Why Gene Trees and Species Trees Differ

#### Incomplete Lineage Sorting (ILS)

The most fundamental and well-studied cause of gene tree discordance. When speciation events occur in rapid succession (short internal branches in the species tree), ancestral polymorphism at a locus may fail to sort into reciprocally monophyletic lineages by the time of subsequent speciation events — alleles can coalesce (share a common ancestor) further back in time than the most recent speciation event, in a pattern inconsistent with the species tree topology.

**Key Points**

- ILS is more likely when the time between successive speciation events (in coalescent units) is short and/or effective population size ($N_e$) is large.
- The probability of a discordant gene tree topology under the standard coalescent model for three taxa with a short internal branch is expressed in terms of the branch length $T$ in coalescent units:

$$P(\text{concordant topology}) = 1 - \frac{2}{3}e^{-T}$$



$$P(\text{each discordant topology}) = \frac{1}{3}e^{-T}$$

- The **anomaly zone** refers to species tree regions (specific combinations of short internal branch lengths) where the most probable gene tree topology is actually different from (anomalous to) the true species tree topology — meaning that simply taking the most common gene tree topology across many loci can be statistically misleading in these cases.

```mermaid
flowchart TD
    A[Species Tree: ((X,Y),Z)<br/>Short Internal Branch] --> B[Ancestral Population<br/>Polymorphism at Locus]
    B --> C{Coalescence Timing}
    C -->|Coalesces before<br/>first speciation| D[Gene Tree Matches<br/>Species Tree]
    C -->|Coalesces after<br/>first speciation<br/>deep coalescence| E[Gene Tree Discordant<br/>from Species Tree]
```

#### Gene Duplication and Loss

When a gene duplicates within a lineage, subsequent speciation events produce multiple copies (paralogs) across descendant species. If some copies are subsequently lost in different lineages, the surviving gene copies analyzed can yield a "gene tree" that reflects the duplication/loss history rather than the species branching pattern, unless orthology is carefully established.

- **Orthologs**: genes related by a speciation event (most useful for species tree inference).
- **Paralogs**: genes related by a duplication event.
- Failing to distinguish orthologs from paralogs ("hidden paralogy") is a significant source of error in gene tree-based species tree inference.

#### Horizontal Gene Transfer (HGT) and Introgression/Hybridization

- **Horizontal gene transfer**: the movement of genetic material between distantly related lineages (common in prokaryotes, but also documented in eukaryotes), producing a gene tree that reflects transfer events rather than vertical inheritance.
- **Hybridization and introgression**: gene flow between related but distinct lineages after initial divergence can introduce alleles from one lineage into another, producing gene trees discordant with the predominant species-level branching pattern for the affected loci.

[Inference] Distinguishing ILS from introgression as the cause of a specific instance of gene tree discordance can be statistically challenging in some empirical systems, and typically requires specialized methods (e.g., examining the frequency and genomic distribution of discordant topologies, or using formal tests such as the ABBA-BABA/D-statistic) rather than inspection of a single gene tree alone.

#### Estimation Error

Beyond true biological discordance, gene trees estimated from limited sequence data (especially short loci) can also show apparent discordance purely due to statistical noise/estimation uncertainty in the inferred gene tree itself, independent of any underlying biological process.

---

### The Multispecies Coalescent (MSC) Model

#### Conceptual Framework

The multispecies coalescent extends standard coalescent theory (which models the genealogy of alleles within a single population) to a tree of populations/species. Under the MSC, the probability distribution of gene tree topologies and coalescence times is a function of the species tree topology, its branch lengths (in coalescent units, i.e., generations divided by effective population size), and the coalescent process operating within each population branch.

**Key Points**

- Branch lengths in the species tree are measured in **coalescent units** ($\tau = t / N_e$, where $t$ is time in generations and $N_e$ is effective population size), rather than raw calendar time or substitutions per site.
- Shorter coalescent-unit branch lengths correspond to a higher probability of ILS-driven discordance.
- The MSC treats each gene tree as an independent, probabilistic outcome of the underlying species tree and coalescent process — providing the statistical foundation for jointly modeling many loci to infer a single best-supported species tree.

---

### Species Tree Estimation Methods

#### Concatenation ("Supermatrix") Approach

Combines sequence data from multiple loci into a single concatenated alignment, then applies standard tree-building methods (ML, Bayesian, parsimony) directly to the combined matrix, treating the result as an estimate of the species tree.

**Limitation**: concatenation implicitly assumes that all loci share the same underlying tree topology (no ILS or other discordance), which can lead to strongly supported but statistically inconsistent (i.e., systematically incorrect) species tree estimates in the anomaly zone, since concatenation does not explicitly model the coalescent process.

#### Summary/Two-Step Coalescent Methods

Rather than concatenating sequences, these approaches first estimate individual gene trees separately for each locus, then use those gene trees (or gene tree distributions) as input to infer the best-fitting species tree under the MSC.

- **ASTRAL**: a widely used method that finds the species tree topology maximizing the number of quartet topologies shared with the input set of individual gene trees; statistically consistent under the MSC and computationally efficient, making it feasible for large phylogenomic datasets (many loci, many taxa).
- **MP-EST**: estimates the species tree by maximizing a pseudo-likelihood function based on the distribution of gene tree topologies among triplets of taxa.
- **NJst / STAR**: distance-based summary methods that use gene tree topology information to compute distances subsequently used in tree-building algorithms such as neighbor-joining.

#### Full Bayesian Co-estimation ("*BEAST" approach)

Methods such as *BEAST (implemented within the BEAST2 framework) jointly and simultaneously estimate gene trees and the species tree (along with branch lengths, population sizes, and other parameters) within a single Bayesian MCMC framework, propagating uncertainty in gene tree estimation directly into the species tree estimate.

**Key Points**

- Generally considered more statistically rigorous than two-step summary methods, since gene tree estimation error is explicitly modeled rather than treated as fixed input.
- Substantially more computationally intensive, limiting practical application to smaller numbers of loci and/or taxa compared to summary methods like ASTRAL.

```mermaid
flowchart TD
    A[Multi-Locus Sequence Data] --> B{Species Tree<br/>Estimation Strategy}
    B --> C[Concatenation<br/>Supermatrix]
    B --> D[Summary Coalescent Methods]
    B --> E[Full Bayesian Co-estimation]
    C --> C1[Single Combined Alignment<br/>-> ML/Bayesian/Parsimony Tree]
    D --> D1[Estimate Individual<br/>Gene Trees per Locus]
    D1 --> D2[Combine via MSC-based<br/>Method: ASTRAL, MP-EST, NJst]
    E --> E1[Joint MCMC:<br/>Gene Trees + Species Tree<br/>e.g., *BEAST]
    C1 --> F[Species Tree Estimate]
    D2 --> F
    E1 --> F
```

---

### Detecting and Quantifying Gene Tree Discordance

#### Concordance Factors

Rather than relying on a single summary statistic like bootstrap support, **concordance factors** quantify what proportion of the genome (loci) actually supports a given branch in the species tree:

- **Gene Concordance Factor (gCF)**: the percentage of individual gene trees that contain the branch/clade found in the species tree.
- **Site Concordance Factor (sCF)**: the percentage of individual alignment sites (informative sites) supporting the branch, providing a finer-grained measure than gCF, especially useful when individual gene trees themselves are poorly resolved.

**Key Points**

- Concordance factors can reveal a branch that is strongly statistically supported (e.g., high bootstrap or posterior probability) in the species tree estimate, yet has a low gCF — indicating that while the estimation method confidently resolves the branch, most individual loci actually disagree with (or are uninformative about) that resolution. This distinction highlights that node support and genomic concordance are addressing different questions.

#### Quartet-Based Discordance Measures

Since unrooted trees for four taxa reduce to exactly three possible quartet topologies, examining the frequency distribution of the three alternative quartet topologies across many loci or genomic windows provides a direct way to assess whether observed discordance is consistent with ILS alone (which predicts specific expected frequency ratios under the MSC) or suggests other processes such as introgression (which can produce skewed, unequal frequencies between the two "discordant" topologies).

#### Formal Tests for Introgression

- **ABBA-BABA test (D-statistic)**: compares the frequency of two specific discordant site patterns across a four-taxon (plus outgroup) dataset; a significant asymmetry between the two discordant patterns is interpreted as evidence of introgression rather than ILS alone (which predicts equal frequencies for both).
- **$f$-statistics and related admixture tests**: extend this logic to estimate the proportion of the genome affected by introgression.

---

### Worked Example: Interpreting Discordance

**Example**

Suppose phylogenomic analysis of 500 loci for three closely related species (X, Y, Z) yields:

- 300 gene trees supporting topology ((X,Y),Z)
- 100 gene trees supporting topology ((X,Z),Y)
- 100 gene trees supporting topology ((Y,Z),X)

Because the two "discordant" topologies occur at equal frequency (100 each), this pattern is consistent with ILS alone under the MSC (which predicts equal frequencies for the two discordant topologies when no introgression is occurring), with ((X,Y),Z) inferred as the majority/most probable species tree topology. If instead the discordant topologies were markedly unequal (e.g., 300 / 150 / 50), this asymmetry would be suggestive of introgression between one pair of lineages rather than ILS alone, warranting further investigation with formal introgression tests.

---

### Species Tree Methods vs. Concatenation: Comparison

| Feature | Concatenation | Summary Coalescent (e.g., ASTRAL) | Full Bayesian Co-estimation (e.g., *BEAST) |
| --- | --- | --- | --- |
| Models ILS explicitly | No | Yes | Yes |
| Statistically consistent under MSC | Not guaranteed (can fail in anomaly zone) | Yes (for topology, under standard assumptions) | Yes |
| Computational cost | Moderate (scales with total data) | Low–moderate (efficient even with many loci) | Very high |
| Accounts for gene tree estimation error | No (treats concatenated data as one signal) | Partially (uses point-estimate gene trees as input) | Yes (fully propagates uncertainty) |
| Scalability (taxa × loci) | Good | Excellent | Limited |

---

### Strengths and Limitations

**Key Points**

Strengths:

- The MSC framework provides a coherent, statistically grounded explanation for widely observed gene tree discordance, replacing earlier ad hoc treatments of "conflicting" gene trees as simply estimation error.
- Summary methods like ASTRAL make coalescent-aware species tree estimation computationally tractable for large phylogenomic datasets.
- Concordance factors and quartet frequency analyses provide interpretable, genome-wide measures of support that complement traditional node support statistics.

Limitations:

- Two-step summary methods depend on the accuracy of the individually estimated input gene trees; poorly resolved gene trees (e.g., from short or low-signal loci) can degrade species tree accuracy.
- Distinguishing ILS from introgression/hybridization as the source of discordance often requires additional targeted analyses beyond a basic species tree estimation pipeline.
- Full Bayesian co-estimation methods, while statistically rigorous, are often computationally prohibitive for phylogenomic-scale datasets (hundreds to thousands of loci).
- The anomaly zone phenomenon means that naive approaches (e.g., simple majority-rule summary of gene tree topologies without an explicit coalescent model) can, in principle, be statistically misleading for certain species tree shapes.

---

### Applications in Systematics

- Resolving historically difficult phylogenetic relationships characterized by rapid radiations and short internodes (e.g., placental mammal orders, modern bird orders, cichlid fish radiations).
- Detecting and characterizing hybridization and introgression events in the evolutionary history of a group, informing hypotheses about reticulate (non-treelike) evolution.
- Distinguishing true species-level relationships from gene-family-specific patterns caused by ancient duplication/loss events (paralogy-aware phylogenomics).
- Informing appropriate locus selection and orthology assessment in phylogenomic study design.
- Reconciling conflicting results between single-gene (e.g., traditional Sanger-sequencing based) phylogenies and modern multi-locus phylogenomic analyses of the same taxa.

---

**Related Topics**

- Coalescent theory and population genetics foundations
- Maximum Likelihood and Bayesian Inference methodology
- Introgression and hybridization detection (ABBA-BABA, D-statistics)
- Orthology and paralogy assessment in comparative genomics
- Phylogenomic dataset assembly and locus selection
- The anomaly zone and statistical consistency of species tree methods
- Network-based (reticulate) phylogenetic methods
- Molecular clocks and coalescent-unit branch length interpretation