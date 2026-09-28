## Distance Methods


### Overview

Distance methods are a class of phylogenetic tree-building approaches that convert character data (typically aligned molecular sequences) into a matrix of pairwise dissimilarities (distances) between taxa, then use algorithmic or optimality-based clustering procedures to construct a tree that best represents those distances. Unlike character-based methods (parsimony, likelihood, Bayesian inference), distance methods discard the original character-by-character information after computing distances, working only with the summarized pairwise dissimilarity matrix.

**Key Points**

- Two-step process: (1) compute a distance matrix from raw data, (2) build a tree from the distance matrix.
- Computationally fast relative to character-based methods, making them suitable for large datasets or rapid preliminary analyses.
- Tree-building can be **clustering-based** (e.g., UPGMA, NJ) or **optimality-based** (e.g., Minimum Evolution, Least Squares).
- Sensitive to the accuracy of the underlying distance/substitution model used to correct raw dissimilarities.

---

### Step 1: Computing Genetic Distances

#### Observed (p-distance)

The simplest measure — the proportion of sites that differ between two aligned sequences:

$$p = \frac{n_d}{n}$$

where $n_d$ is the number of differing sites and $n$ is the total number of compared sites (excluding gaps/missing data, depending on treatment).

**Limitation**: p-distance underestimates the true number of substitutions at larger evolutionary distances due to unobserved multiple hits (superimposed substitutions at the same site), leading to saturation.

#### Corrected Distances (Substitution Models)

To account for multiple hits, various models correct the observed distance to estimate the true number of substitutions per site:

**Jukes-Cantor (JC69)** — assumes equal base frequencies and equal substitution rates:

$$d_{JC} = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

**Kimura 2-Parameter (K80)** — distinguishes transition ($P$) and transversion ($Q$) rates:

$$d_{K80} = \frac{1}{2}\ln\left(\frac{1}{1-2P-Q}\right) + \frac{1}{4}\ln\left(\frac{1}{1-2Q}\right)$$

**Tamura-Nei (TN93)** — allows unequal base frequencies and distinguishes two types of transitions from transversions; commonly used as a well-parameterized general model.

**LogDet/Paralinear distance** — corrects for heterogeneous base composition across lineages, useful when compositional bias could otherwise mislead simpler models.

[Inference] The choice of substitution model can measurably affect the resulting tree topology when sequence divergence is high or when base composition varies substantially among lineages; model selection procedures (e.g., likelihood-ratio tests, AIC/BIC comparisons) are typically recommended to justify the chosen correction.

#### Distance Matrix Example

For 4 taxa, a distance matrix is symmetric with zero diagonal:

|  | A | B | C | D |
| --- | --- | --- | --- | --- |
| A | 0 | 0.12 | 0.35 | 0.38 |
| B | 0.12 | 0 | 0.36 | 0.39 |
| C | 0.35 | 0.36 | 0 | 0.15 |
| D | 0.38 | 0.39 | 0.15 | 0 |

This matrix suggests A and B are closely related, as are C and D, with deeper divergence between these two pairs.

---

### Step 2: Tree-Building Algorithms

#### UPGMA (Unweighted Pair Group Method with Arithmetic Mean)

A simple sequential clustering algorithm:

1. Identify the pair of taxa/clusters with the smallest distance.
2. Join them into a new cluster; the branch point is placed at half the distance between them (assumes equal evolutionary rates from the branch point to each descendant tip).
3. Recompute distances from the new cluster to all remaining taxa as the arithmetic mean of distances between constituent members.
4. Repeat until all taxa are joined.

**Critical assumption**: UPGMA assumes a constant molecular clock (equal rates of evolution across all lineages). When this assumption is violated, UPGMA can produce an incorrect topology, since it forces ultrametricity (all tips equidistant from the root) regardless of the true branch-length variation.

```mermaid
flowchart TD
    Root --> N1[Node 1]
    Root --> N2[Node 2]
    N1 --> A
    N1 --> B
    N2 --> C
    N2 --> D
```

#### Neighbor-Joining (NJ)

Developed by Saitou and Nei (1987), NJ does not assume a molecular clock and produces an unrooted tree by minimizing total branch length at each clustering step.

**Algorithm outline**:

1. Compute a **Q-matrix** that adjusts pairwise distances based on their divergence from all other taxa:

$$Q(i,j) = (r-2)d_{ij} - \sum_{k=1}^{r} d_{ik} - \sum_{k=1}^{r} d_{jk}$$

where $r$ is the number of taxa currently in the matrix.

2. Select the pair $(i,j)$ with the minimum $Q(i,j)$ value to join as neighbors.
3. Calculate branch lengths from the new node to $i$ and $j$.
4. Compute distances from the new composite node to all remaining taxa.
5. Repeat until only a few taxa remain, resolving as an unrooted tree.

**Key Points**

- NJ is statistically consistent under most standard evolutionary models, provided distances are estimated accurately.
- Produces a single tree (not multiple equally optimal solutions like parsimony).
- Extremely fast — commonly used for exploratory analysis, guide trees in multiple sequence alignment, or bootstrap replicate summarization due to its speed.

#### Minimum Evolution (ME)

An optimality-criterion-based method (not purely algorithmic/clustering): it searches among candidate topologies for the tree with the minimum total sum of branch lengths, given the distance matrix. NJ can be viewed as a fast heuristic approximation to the minimum evolution criterion.

#### Fitch-Margoliash (Least Squares) Method

Minimizes the weighted sum of squared deviations between the observed pairwise distances $d_{ij}$ and the distances implied by the tree $\hat{d}_{ij}$ (patristic distances, i.e., sum of branch lengths along the path connecting two tips):

$$SS = \sum_{i<j} w_{ij}(d_{ij} - \hat{d}_{ij})^2$$

Weighting schemes (e.g., $w_{ij} = 1/d_{ij}^2$) give greater importance to smaller, more reliably estimated distances, since larger distances have proportionally greater variance from multiple-hit correction.

---

### Comparing Distance-Building Algorithms

| Method | Assumes Molecular Clock? | Rooted Output? | Optimality Criterion | Speed |
| --- | --- | --- | --- | --- |
| UPGMA | Yes | Rooted (ultrametric) | Sequential clustering (no explicit criterion) | Very fast |
| Neighbor-Joining | No | Unrooted | Approximates Minimum Evolution | Very fast |
| Minimum Evolution | No | Unrooted | Minimizes total tree length | Moderate (requires tree search) |
| Fitch-Margoliash | No | Unrooted | Minimizes weighted squared deviation | Moderate–slow |

```mermaid
flowchart LR
    A[Character/Sequence Data] --> B[Compute Pairwise Distances<br/>p-distance or corrected model]
    B --> C[Distance Matrix]
    C --> D{Tree-Building Method}
    D --> E[UPGMA<br/>clock assumed]
    D --> F[Neighbor-Joining<br/>no clock assumed]
    D --> G[Minimum Evolution /<br/>Least Squares]
    E --> H[Phylogenetic Tree]
    F --> H
    G --> H
```

---

### Worked Example: Neighbor-Joining (Simplified)

Given the 4-taxon distance matrix above (A, B, C, D), NJ would:

1. Compute net divergence $u_i = \sum_j d_{ij}$ for each taxon.
2. Build the Q-matrix using the formula above.
3. Identify that A and B (smallest raw distance, 0.12) are likely neighbors once corrected for their divergence from C and D.
4. Join A+B into a composite node, calculate branch lengths to A and B separately (they need not be equal, unlike UPGMA).
5. Recompute distances from the composite (AB) node to C and D.
6. Join the remaining nodes to complete the unrooted tree.

**Output**

A typical resulting unrooted NJ topology:



```
        A
         \
          \___(AB)___
         /           \
        B             \___ root region
                       /
              (CD)____/
             /        \
            C          D
```

---

### Strengths and Limitations

**Key Points**

Strengths:

- Computationally efficient — scales well to hundreds or thousands of taxa, unlike exhaustive parsimony or likelihood searches.
- NJ specifically is provably statistically consistent given accurate distance estimates and enough data.
- Useful as a fast starting tree for more computationally intensive methods (ML, Bayesian), or for bootstrap/jackknife replicate summarization where speed matters.
- Simple, interpretable geometric/algebraic basis.

Limitations:

- Loss of information: converting raw characters into a single summary distance discards patterns of homoplasy and character-specific signal that character-based methods can exploit.
- Distance corrections rely on an assumed substitution model; model misspecification propagates error into the tree.
- UPGMA is highly sensitive to rate heterogeneity across lineages (unequal rates violate its clock assumption, producing systematic topological errors).
- Distance methods generally do not provide as rich a framework for ancestral state reconstruction as character-based approaches, since the character-level detail is not retained in the final tree-building step.
- Additivity violations: if actual evolutionary distances do not perfectly satisfy the four-point condition (additivity), computed trees may be only approximate, especially for divergent or saturated sequences.

#### The Four-Point Condition (Additivity)

For four taxa $A$, $B$, $C$, $D$, distances are considered "tree-additive" if, among the three possible sums of paired distances:

$$d_{AB} + d_{CD}, \quad d_{AC} + d_{BD}, \quad d_{AD} + d_{BC}$$

the two largest sums are equal. This condition underlies the theoretical justification for NJ's neighbor-selection procedure and is used diagnostically to assess how well a distance matrix conforms to a tree-like structure.

---

### Applications in Systematics

- Rapid exploratory phylogenetic analysis of large datasets (e.g., microbial community surveys, large multigene alignments).
- Generating guide trees for progressive multiple sequence alignment algorithms (e.g., ClustalW, MUSCLE).
- DNA barcoding studies, where simple distance-based clustering (often with p-distance or K2P) is used to delimit candidate species.
- Population genetics studies of relatedness (e.g., genetic distance-based dendrograms among populations).
- As a fast bootstrap-replicate tree-building step within larger resampling-based support analyses.

---

### Distance Methods vs. Character-Based Methods

| Feature | Distance Methods | Character-Based (Parsimony/ML/Bayesian) |
| --- | --- | --- |
| Input | Pairwise distance matrix | Full character matrix |
| Information retained | Summarized (lossy) | Complete per-character detail |
| Speed | Very fast | Slower (especially ML/Bayesian) |
| Ancestral state reconstruction | Limited | Well-supported |
| Statistical framework | Least squares / geometric | Optimality (parsimony) or probabilistic (ML/Bayesian) |
| Scalability to large datasets | Excellent | Variable (ML/Bayesian can be slow at scale) |

[Unverified] Relative performance rankings between NJ, ML, and Bayesian methods can vary considerably depending on dataset size, sequence divergence, and model fit; specific benchmarking claims should be verified against the primary simulation or empirical literature relevant to the dataset type in question.

---

**Next Steps**

- Maximum Likelihood phylogenetic inference
- Bayesian phylogenetics and MCMC
- Substitution model selection (JC69, K80, HKY85, GTR)
- Parsimony methods and character-based tree building
- Molecular clock hypothesis testing
- Bootstrap and jackknife support for distance trees
- Multiple sequence alignment algorithms and guide tree construction
- DNA barcoding and species delimitation methods