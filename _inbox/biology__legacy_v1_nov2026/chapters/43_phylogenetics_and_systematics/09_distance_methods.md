## Distance Methods


### Overview

**Distance methods** infer phylogenetic trees by first converting character data (aligned nucleotide, amino acid, or other discrete data) into a matrix of pairwise evolutionary distances between taxa, and then fitting a tree to that matrix. Unlike character-based methods (maximum parsimony, maximum likelihood, Bayesian inference), distance methods do not evaluate each site on each candidate tree. After the distance matrix is built, the original characters are discarded, which makes these methods fast and scalable but loses some information.

A distance method has two stages:

1. **Distance estimation:** compute a distance $d_{ij}$ for every pair of taxa $i, j$, ideally corrected for multiple substitutions at the same site.
2. **Tree construction:** use a clustering algorithm (UPGMA, WPGMA), an agglomerative or minimum-evolution algorithm (neighbor-joining, BIONJ, FastME), or an optimality criterion (least squares, minimum evolution) to build a tree with branch lengths whose path lengths approximate the observed distances.

**Key Points**

- Input is an $n \times n$ symmetric matrix of pairwise distances with zeros on the diagonal.
- The tree is a model of the distances: the sum of branch lengths along the path between $i$ and $j$ should approximate $d_{ij}$.
- Neighbor-joining (NJ) is the most widely used distance method and runs in $O(n^3)$ time (canonical version).
- UPGMA assumes a strict molecular clock and produces rooted ultrametric trees. NJ does not assume a clock and produces unrooted trees.
- Distance correction (for example Jukes–Cantor, Kimura, Tamura–Nei) is essential at moderate to high divergence because raw mismatch proportions underestimate true change.
- Distance methods are statistically consistent when distances are estimated under an adequate model and the tree-fitting method is appropriate. NJ is consistent given additive distances.

### Historical Context

| Contributor | Year | Contribution |
| --- | --- | --- |
| Sokal and Michener | 1958 | UPGMA clustering (originally for numerical taxonomy). |
| Cavalli-Sforza and Edwards | 1967 | Least-squares fitting of trees to distances. |
| Fitch and Margoliash | 1967 | Weighted least-squares tree fitting for protein distances. |
| Jukes and Cantor | 1969 | Simplest nucleotide substitution distance correction. |
| Buneman | 1971 | Four-point condition for additive distances. |
| Kimura | 1980 | Two-parameter distance separating transitions and transversions. |
| Saitou and Nei | 1987 | Neighbor-joining algorithm. |
| Rzhetsky and Nei | 1992 | Minimum evolution criterion. |
| Gascuel | 1997 | BIONJ, which improves NJ using variance of distance estimates. |
| Desper and Gascuel | 2002 | FastME, a fast balanced minimum evolution method. |
| Bruno et al. | 2000 | Weighbor, a weighted NJ variant. |

### Distance Matrices and Their Properties

A distance matrix $D = [d_{ij}]$ for $n$ taxa. Several mathematical classes of distance matrices are important for understanding when a method recovers the true tree.

#### Metric

A **metric** satisfies:

1. $d_{ij} \geq 0$ and $d_{ij} = 0 \iff i = j$ (positivity)
2. $d_{ij} = d_{ji}$ (symmetry)
3. $d_{ij} \leq d_{ik} + d_{kj}$ (triangle inequality)

Evolutionary distances estimated from data are not guaranteed to satisfy all of these exactly, because of sampling noise.

#### Additive Distances

A distance matrix is **additive** if there exists an unrooted tree with non-negative branch lengths such that $d_{ij}$ equals the sum of branch lengths on the path from $i$ to $j$. Additivity is characterized by the **four-point condition** (Buneman): for every quartet of taxa $i, j, k, l$, among the three sums

$$d_{ij} + d_{kl}, \qquad d_{ik} + d_{jl}, \qquad d_{il} + d_{jk}$$

the two largest are equal.

If the true distances are additive, NJ recovers the true tree exactly.

#### Ultrametric Distances

A matrix is **ultrametric** if for every triple $i, j, k$ the two largest of $d_{ij}, d_{ik}, d_{jk}$ are equal (the three-point condition). Ultrametric distances correspond to rooted trees in which all tips are equidistant from the root, which is the situation under a strict molecular clock. Every ultrametric matrix is additive, but not vice versa.

#### Hierarchy of Distance Classes

```mermaid
flowchart TD
    A["All symmetric non-negative matrices"] --> B["Metric (triangle inequality)"]
    B --> C["Additive (four-point condition)"]
    C --> D["Ultrametric (three-point condition)"]
    D --> E["UPGMA recovers the exact tree"]
    C --> F["NJ recovers the exact tree"]
```

### Evolutionary Distance Estimation

#### The Problem of Multiple Hits

The **p-distance** (proportion of differing sites) is:

$$p = \frac{n_d}{L}$$

where $n_d$ is the number of differing sites among $L$ compared sites. As sequences diverge, some sites change more than once (multiple hits), reverse, or converge, so $p$ plateaus (saturates) and underestimates the true number of substitutions per site. For four-state nucleotide data under equal rates, $p$ cannot exceed 0.75 at saturation.

Corrected distances use a substitution model to estimate the expected number of substitutions per site, $d$, from observed differences.

#### Jukes–Cantor (JC69)

Assumes equal base frequencies and equal substitution rates among all nucleotides.

$$d_{JC} = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

Defined only for $p < 0.75$. The variance is approximately:

$$\operatorname{Var}(d_{JC}) \approx \frac{p(1-p)}{L\,(1 - \tfrac{4}{3}p)^2}$$

#### Kimura Two-Parameter (K80)

Distinguishes transitions (A↔G, C↔T) from transversions. Let $P$ be the proportion of sites differing by a transition and $Q$ the proportion differing by a transversion.

$$d_{K80} = -\frac{1}{2}\ln(1 - 2P - Q) - \frac{1}{4}\ln(1 - 2Q)$$

#### Tajima–Nei (TN84) and Tamura (T92)

- **Tajima–Nei** relaxes the equal base frequency assumption of JC69.
- **Tamura (1992)** allows a transition/transversion bias and unequal GC content.

#### F81, HKY85, Tamura–Nei (TN93), and General Time-Reversible (LogDet/Paralinear)

- **F81 distance:** unequal base frequencies, equal exchange rates.
- **HKY85 and TN93 distances:** unequal base frequencies and distinct transition rates (TN93 separates purine and pyrimidine transitions).
- **LogDet / paralinear distance:** based on the determinant of the divergence matrix. It is designed to remain consistent when base composition differs among lineages, a case in which standard time-reversible distances can be biased.

$$d_{\text{LogDet}} = -\frac{1}{4}\left[\ln\det F_{ij} - \frac{1}{2}\ln\left(\det \Pi_i \cdot \det \Pi_j\right)\right]$$

where $F_{ij}$ is the $4 \times 4$ matrix of joint site-pattern proportions for taxa $i$ and $j$, and $\Pi_i$, $\Pi_j$ are diagonal matrices of the base frequencies in each sequence. The exact scaling constant depends on the formulation, so consult the original paper or the software documentation.

#### Gamma-Distributed Rate Heterogeneity

Real data show rate variation among sites. A common correction models site rates with a gamma distribution with shape parameter $\alpha$ (small $\alpha$ means strong heterogeneity). For JC69 with gamma rates:

$$d_{JC+\Gamma} = \frac{3}{4}\alpha\left[\left(1 - \frac{4}{3}p\right)^{-1/\alpha} - 1\right]$$

Ignoring rate heterogeneity underestimates distances, with the greatest effect on deep divergences.

#### Protein Distances

- **Poisson correction:** $d = -\ln(1 - p)$, assuming equal replacement rates among all 20 amino acids.
- **Gamma-corrected Poisson:** adds rate heterogeneity.
- **Empirical-matrix distances:** use maximum likelihood estimation under empirical matrices such as JTT, WAG, or LG to estimate pairwise distances.

#### Other Distance Types

- **Gene content / gene order distances:** based on shared orthologs or breakpoints.
- **Genome-scale alignment-free distances:** for example, k-mer based Mash distance and related sketching measures, which approximate sequence divergence without alignment.
- **Morphological or phenotypic distances:** for example, Gower's coefficient for mixed data types.
- **Immunological and DNA–DNA hybridization distances:** historical measures, mostly of historical interest now.

**Example**

Two sequences of length $L = 500$ differ at 75 sites, giving $p = 0.15$.

$$d_{JC} = -\frac{3}{4}\ln\left(1 - \frac{4}{3}(0.15)\right) = -0.75\ln(0.8) \approx 0.1674$$

The corrected distance (about 0.167 substitutions per site) is larger than the raw $p$ (0.15).

#### Choosing a Distance

| Situation | Reasonable choice |
| --- | --- |
| Very closely related sequences (low divergence) | p-distance or JC69 |
| Transition/transversion bias evident | K80, T92, HKY85, or TN93 |
| Unequal base composition | Tajima–Nei, F81, TN93, or LogDet |
| Compositional heterogeneity across lineages | LogDet / paralinear |
| Strong among-site rate variation | Add gamma correction |
| Proteins | Poisson, or ML distances under JTT, WAG, or LG |
| Very large datasets and genomes | Alignment-free (for example Mash) |

Model choice can be guided by model-selection tools (for example ModelTest-NG, ModelFinder, or jModelTest), whose output is then used to select the corresponding distance.

### Handling Gaps and Missing Data

- **Pairwise deletion:** use only sites with valid data in both sequences for each pair. This retains more information but can produce distances computed from different site subsets, which may violate triangle-inequality-related properties.
- **Complete deletion:** remove every column containing a gap or ambiguity in any sequence. This keeps a consistent site set but may discard much of the alignment.
- **Gap as fifth state:** possible but rarely appropriate for correction models.
- **Undefined distances:** when $p$ exceeds the model's saturation limit, the logarithm's argument becomes non-positive. Implementations return infinity or an error, and the pair must be handled (for example, with a different model or by removing the taxon).

### Tree-Building Algorithms

#### Clustering Methods: UPGMA and WPGMA

**UPGMA** (Unweighted Pair Group Method with Arithmetic Mean) is an agglomerative hierarchical clustering algorithm that produces a rooted, ultrametric tree.

**Algorithm**

1. Start with each taxon as its own cluster.
2. Find the pair of clusters $A, B$ with the smallest distance $d_{AB}$.
3. Merge them into a new cluster $(AB)$. Place the new node at height $h = d_{AB}/2$.
4. Update distances from the new cluster to every other cluster $C$:

$$d_{(AB),C} = \frac{|A|\,d_{AC} + |B|\,d_{BC}}{|A| + |B|}$$

5. Repeat until one cluster remains.

The branch length from a node to its parent is the difference in node heights.

**WPGMA** (Weighted PGMA) uses the unweighted average $d_{(AB),C} = (d_{AC} + d_{BC})/2$, so each merged sub-cluster has equal weight regardless of size.

**Assumption.** UPGMA assumes a constant rate of evolution across all lineages (strict molecular clock). If rates differ among lineages, UPGMA can return the wrong topology even with perfect distances.

**Worked example: UPGMA**

Distance matrix for four taxa:

|  | A | B | C | D |
| --- | --- | --- | --- | --- |
| A | 0 | 4 | 10 | 10 |
| B | 4 | 0 | 10 | 10 |
| C | 10 | 10 | 0 | 6 |
| D | 10 | 10 | 6 | 0 |

- Smallest distance is $d_{AB} = 4$. Merge A and B at height 2.
- Update: $d_{(AB),C} = (1 \cdot 10 + 1 \cdot 10)/2 = 10$, and $d_{(AB),D} = 10$.
- The new smallest distance is $d_{CD} = 6$. Merge C and D at height 3.
- Update: $d_{(AB),(CD)} = (2 \cdot 10 + 2 \cdot 10)/4 = 10$.
- Final merge of $(AB)$ and $(CD)$ at height 5.

Resulting rooted tree (Newick, branch lengths shown):



```
((A:2,B:2):3,(C:3,D:3):2);
```

Every tip is at distance 5 from the root, confirming the tree is ultrametric.

#### Neighbor-Joining (NJ)

**Neighbor-joining** (Saitou and Nei, 1987) is an agglomerative algorithm that builds an unrooted tree without assuming a molecular clock. At each step it joins the pair of nodes that minimizes a corrected criterion intended to identify true neighbors (taxa that are separated by a single internal node in the true tree).

**Algorithm**

For $r$ current nodes (initially $r = n$):

1. Compute the net divergence of each node:

$$R_i = \sum_{k} d_{ik}$$

2. Compute the Q-matrix for all pairs $i \neq j$:

$$Q_{ij} = (r - 2)\,d_{ij} - R_i - R_j$$

3. Select the pair $(i, j)$ with the minimum $Q_{ij}$.
4. Create a new node $u$ joining $i$ and $j$. Compute the branch lengths:

$$\delta_{iu} = \frac{1}{2}d_{ij} + \frac{R_i - R_j}{2(r - 2)}, \qquad \delta_{ju} = d_{ij} - \delta_{iu}$$

5. Compute distances from $u$ to every other node $k$:

$$d_{uk} = \frac{1}{2}\left(d_{ik} + d_{jk} - d_{ij}\right)$$

6. Remove $i$ and $j$ from the matrix, add $u$, set $r \leftarrow r - 1$, and repeat until three nodes remain. Then join the last three nodes with a star topology, using:

$$\delta_{iu} = \frac{1}{2}\left(d_{ij} + d_{ik} - d_{jk}\right)$$

and the analogous expressions for the other two branches.

**Properties**

- Time complexity is $O(n^3)$ for the canonical algorithm. Faster implementations (for example, RapidNJ) reduce practical running time by pruning search space, though worst-case behavior may still be cubic.
- Output is unrooted. A root is usually imposed afterward using an outgroup or by midpoint rooting.
- NJ can produce negative branch lengths when distances are noisy or non-additive. These are often set to zero or interpreted as indicating uncertainty.
- NJ is a greedy heuristic and is not guaranteed to find the tree minimizing a global criterion on non-additive data. For additive distances it reconstructs the true tree.
- NJ can be viewed as a greedy approximation to balanced minimum evolution (Gascuel and Steel, 2006).

**Worked example: Neighbor-joining**

Use the following additive distance matrix for five taxa:

|  | A | B | C | D | E |
| --- | --- | --- | --- | --- | --- |
| A | 0 | 5 | 9 | 9 | 8 |
| B | 5 | 0 | 10 | 10 | 9 |
| C | 9 | 10 | 0 | 8 | 7 |
| D | 9 | 10 | 8 | 0 | 3 |
| E | 8 | 9 | 7 | 3 | 0 |

**Step 1.** Net divergences with $r = 5$:

- $R_A = 5 + 9 + 9 + 8 = 31$
- $R_B = 5 + 10 + 10 + 9 = 34$
- $R_C = 9 + 10 + 8 + 7 = 34$
- $R_D = 9 + 10 + 8 + 3 = 30$
- $R_E = 8 + 9 + 7 + 3 = 27$

**Step 2.** $Q_{ij} = 3\,d_{ij} - R_i - R_j$. Selected values:

- $Q_{AB} = 15 - 31 - 34 = -50$
- $Q_{DE} = 9 - 30 - 27 = -48$
- $Q_{AC} = 27 - 31 - 34 = -38$
- $Q_{CD} = 24 - 34 - 30 = -40$
- $Q_{CE} = 21 - 34 - 27 = -40$

The minimum is $Q_{AB} = -50$, so A and B are joined first (new node $u$).

**Step 3.** Branch lengths:

$$\delta_{Au} = \frac{5}{2} + \frac{31 - 34}{2 \cdot 3} = 2.5 - 0.5 = 2.0, \qquad \delta_{Bu} = 5 - 2.0 = 3.0$$

**Step 4.** Distances from $u$:

- $d_{uC} = \tfrac{1}{2}(9 + 10 - 5) = 7$
- $d_{uD} = \tfrac{1}{2}(9 + 10 - 5) = 7$
- $d_{uE} = \tfrac{1}{2}(8 + 9 - 5) = 6$

The matrix now has four nodes ($u$, C, D, E). The algorithm continues by recomputing $R$ and $Q$ with $r = 4$, joining D and E next, and finally resolving the last three nodes. The recovered tree has the split $\{A,B\} | \{C,D,E\}$ with D and E as sisters. Remaining branch lengths are not derived here because they follow the same formulas.

**Note.** The matrix above is constructed to be additive for the topology $((A,B),C,(D,E))$ so NJ can reconstruct it exactly.

#### BIONJ

BIONJ (Gascuel, 1997) modifies the distance-update step of NJ to account for the variance and covariance of distance estimates. It keeps the same $O(n^3)$ complexity and typically gives better accuracy than NJ when distances are noisy, especially at higher divergences.

#### Weighbor and Other Weighted Variants

Weighted NJ variants (for example, Weighbor) use estimated variances of distances to down-weight long, noisy distances during joining. They can improve accuracy on difficult datasets at increased computational cost.

#### Distance Methods with Missing Distances

Algorithms such as NJ* and related approaches handle incomplete distance matrices where some pairwise distances could not be estimated, using only the available information.

### Optimality-Criterion Distance Methods

Instead of constructing a tree by a fixed algorithm, these methods define a criterion measuring how well a candidate tree $T$ (with branch lengths) fits the observed distances, and search tree space for the best-scoring tree.

Let $d_{ij}$ be observed distances and $\hat{d}_{ij}(T)$ the path-length distances implied by tree $T$.

#### Least Squares (LS)

$$SS(T) = \sum_{i<j} w_{ij}\,\big(d_{ij} - \hat{d}_{ij}(T)\big)^2$$

Common weighting schemes:

| Method | Weight $w_{ij}$ | Rationale |
| --- | --- | --- |
| Ordinary least squares (Cavalli-Sforza and Edwards) | $1$ | Simplest |
| Fitch–Margoliash | $1/d_{ij}^2$ | Variance grows approximately as $d^2$, so larger distances are less reliable |
| Beyer et al. | $1/d_{ij}$ | Intermediate weighting |

Branch lengths for a fixed topology are found by solving a linear least-squares problem. The topology search then proceeds with rearrangement strategies (NNI, SPR).

#### Minimum Evolution (ME)

For each topology, branch lengths are estimated (typically by least squares), and the tree with the smallest **total length** (the sum of all branch lengths) is selected:

$$L(T) = \sum_{e \in E(T)} \ell_e$$

Under certain conditions on the distance estimates, ME is statistically consistent.

**Balanced minimum evolution (BME)**, implemented in FastME, uses a balanced weighting of distances based on the tree topology. FastME combines fast NJ-like starting trees with SPR or NNI refinements and scales to very large taxon sets.

#### Comparison of Tree-Building Approaches

| Method | Rooted? | Clock required? | Type | Typical complexity | Notes |
| --- | --- | --- | --- | --- | --- |
| UPGMA | Yes | Yes | Clustering | $O(n^2)$ to $O(n^3)$ | Fast, but sensitive to rate variation |
| NJ | No | No | Greedy agglomerative | $O(n^3)$ | Standard, widely used |
| BIONJ | No | No | Greedy agglomerative | $O(n^3)$ | Variance-aware NJ |
| FastME | No | No | Optimality search | Depends on search | BME criterion, scalable |
| Least squares (FM) | No | No | Optimality search | Depends on search | Accounts for distance variance |

### Workflow of a Distance Analysis

```mermaid
flowchart TD
    A["Aligned sequences or character data"] --> B["Select substitution model"]
    B --> C["Compute pairwise corrected distances"]
    C --> D{"Any undefined or saturated distances?"}
    D -- "Yes" --> E["Adjust model, drop taxa, or use another method"]
    D -- "No" --> F["Choose tree-building method"]
    E --> C
    F --> G["UPGMA (clock-like data)"]
    F --> H["NJ or BIONJ (general)"]
    F --> I["FastME or LS (criterion-based)"]
    G --> J["Rooted ultrametric tree"]
    H --> K["Unrooted tree with branch lengths"]
    I --> K
    K --> L["Root with outgroup or midpoint"]
    J --> M["Assess support: bootstrap"]
    L --> M
    M --> N["Interpretation and reporting"]
```

### Tree Support and Assessment

#### Bootstrap

The phylogenetic bootstrap (Felsenstein, 1985) is the standard way to evaluate clade support for distance trees:

1. Resample alignment columns with replacement to produce a pseudoreplicate alignment of the same length.
2. Recompute the distance matrix and rebuild the tree.
3. Repeat (commonly 100 to 1000 times).
4. Report the proportion of replicates in which each clade of the original tree appears.

Bootstrap proportions measure the repeatability of a grouping under data resampling. They are not direct probabilities that a clade is correct. Interpretation thresholds (for example, 70%) are conventions and can be misleading.

#### Goodness-of-Fit Measures

- **Residuals:** differences $d_{ij} - \hat{d}_{ij}$ between observed and tree-implied distances.
- **Percent standard deviation** (for the Fitch–Margoliash criterion) and **correlation between observed and patristic distances** are used to evaluate how well the tree represents the data.
- A scatterplot of patristic distance against observed distance should lie close to the identity line when the tree fits well.

### Statistical Properties and Limitations

#### Strengths

- **Speed and scalability:** NJ and FastME handle thousands of taxa, making them practical for large datasets and as starting trees for other methods.
- **Flexible input:** any data type that can be converted to distances (sequences, gene content, k-mer profiles) can be used.
- **Statistical consistency:** with adequate models and additive expected distances, NJ and ME methods converge to the true tree as sequence length grows.
- **Starting trees:** NJ trees are routinely used to initialize maximum likelihood and parsimony searches.

#### Limitations

- **Information loss:** collapsing site patterns into pairwise distances discards information, so accuracy is generally lower than model-based character methods on difficult data (this is a general tendency, not a guarantee for every dataset).
- **Sensitivity to distance variance:** long distances have large variance, which can mislead joining decisions, particularly at high divergence.
- **Model dependence of distances:** an inappropriate substitution model biases distances and can bias the topology.
- **Negative branch lengths:** a symptom of noise or non-additivity.
- **UPGMA clock assumption:** wrong topology under heterogeneous rates.
- **Missing data:** pairwise deletion can create inconsistent distance matrices.
- **No direct handling of site heterogeneity beyond distance correction:** mixture models and partitioned analyses are more naturally handled by likelihood methods.
- **Long-branch attraction:** distance methods can also be affected by long branches. [Inference] The severity depends on the correction model and branch-length configuration, and explicit model-based approaches may mitigate it better in some settings.

### Comparison with Other Phylogenetic Methods

| Aspect | Distance Methods | Maximum Parsimony | Maximum Likelihood | Bayesian Inference |
| --- | --- | --- | --- | --- |
| Input | Distance matrix | Character matrix | Character matrix | Character matrix |
| Uses all site patterns directly | No | Yes | Yes | Yes |
| Explicit model | Via distance correction | No | Yes | Yes |
| Speed | Very fast | Fast per tree, hard search | Slow | Slowest |
| Typical use | Large datasets, starting trees, exploratory work | Morphology, rare genomic changes | Standard molecular phylogenetics | Complex models, divergence dating |
| Tree search | Algorithmic (NJ) or limited search | Heuristic | Heuristic | MCMC sampling |

### Implementation Examples

#### Pure Python: Distances and UPGMA/NJ Skeleton

```python
import math
from itertools import combinations

def p_distance(s1, s2):
    pairs = [(a, b) for a, b in zip(s1, s2) if a != "-" and b != "-"]
    return sum(a != b for a, b in pairs) / len(pairs)

def jc_distance(p):
    arg = 1 - (4.0 / 3.0) * p
    if arg <= 0:
        return float("inf")
    return -0.75 * math.log(arg)

seqs = {
    "A": "ACGTACGTACGTACGTACGT",
    "B": "ACGTACGTACGAACGTACGT",
    "C": "ACGTTCGTACGAACGAACGT",
    "D": "ACCTTCGTACGAACGAACTT",
}

names = list(seqs)
dist = {}
for i, j in combinations(names, 2):
    p = p_distance(seqs[i], seqs[j])
    dist[(i, j)] = dist[(j, i)] = jc_distance(p)

for i, j in combinations(names, 2):
    print(f"{i}-{j}: JC distance = {dist[(i, j)]:.4f}")
```

#### Pure Python: Neighbor-Joining

```python
def neighbor_joining(names, d):
    """
    names: list of taxon labels
    d: dict {(i, j): distance}, symmetric, for all pairs
    Returns a Newick string (unrooted, written as a trifurcation at the end).
    """
    d = dict(d)
    nodes = list(names)
    newick = {n: n for n in nodes}
    counter = 0

    def get(i, j):
        return 0.0 if i == j else d[(i, j)]

    while len(nodes) > 3:
        r = len(nodes)
        R = {i: sum(get(i, k) for k in nodes if k != i) for i in nodes}

        best, pair = float("inf"), None
        for a in range(r):
            for b in range(a + 1, r):
                i, j = nodes[a], nodes[b]
                q = (r - 2) * get(i, j) - R[i] - R[j]
                if q < best:
                    best, pair = q, (i, j)

        i, j = pair
        d_iu = 0.5 * get(i, j) + (R[i] - R[j]) / (2 * (r - 2))
        d_ju = get(i, j) - d_iu

        counter += 1
        u = f"u{counter}"
        newick[u] = f"({newick[i]}:{d_iu:.4f},{newick[j]}:{d_ju:.4f})"

        for k in nodes:
            if k in (i, j):
                continue
            d_uk = 0.5 * (get(i, k) + get(j, k) - get(i, j))
            d[(u, k)] = d[(k, u)] = d_uk

        nodes = [n for n in nodes if n not in (i, j)] + [u]

    i, j, k = nodes
    d_i = 0.5 * (get(i, j) + get(i, k) - get(j, k))
    d_j = 0.5 * (get(i, j) + get(j, k) - get(i, k))
    d_k = 0.5 * (get(i, k) + get(j, k) - get(i, j))
    return (f"({newick[i]}:{d_i:.4f},{newick[j]}:{d_j:.4f},"
            f"{newick[k]}:{d_k:.4f});")

taxa = ["A", "B", "C", "D", "E"]
matrix = {
    ("A", "B"): 5, ("A", "C"): 9, ("A", "D"): 9, ("A", "E"): 8,
    ("B", "C"): 10, ("B", "D"): 10, ("B", "E"): 9,
    ("C", "D"): 8, ("C", "E"): 7, ("D", "E"): 3,
}
full = {}
for (i, j), v in matrix.items():
    full[(i, j)] = full[(j, i)] = v

print(neighbor_joining(taxa, full))
```

The function returns a Newick string. For the additive matrix above, the topology groups A with B, D with E, and C as a lineage joining the other two groups. Exact printed branch lengths depend on the order in which ties are broken and on floating-point formatting.

#### Biopython

```python
from Bio import AlignIO
from Bio.Phylo.TreeConstruction import DistanceCalculator, DistanceTreeConstructor
from Bio import Phylo

aln = AlignIO.read("alignment.fasta", "fasta")

calculator = DistanceCalculator("identity")   # simple identity-based distance
dm = calculator.get_distance(aln)

constructor = DistanceTreeConstructor()
nj_tree = constructor.nj(dm)
upgma_tree = constructor.upgma(dm)

Phylo.draw_ascii(nj_tree)
```

Behavior of built-in distance models and their naming may vary by Biopython version. The `identity` model gives uncorrected differences, so it does not correct for multiple hits.

#### Biopython Bootstrap with a Majority-Rule Consensus

```python
from Bio.Phylo.Consensus import bootstrap_trees, get_support, majority_consensus

constructor = DistanceTreeConstructor(calculator, "nj")
trees = list(bootstrap_trees(aln, 100, constructor))
target = constructor.build_tree(aln)

supported = get_support(target, trees)
consensus = majority_consensus(trees)
```

#### R (ape and phangorn)

```r
library(ape)
library(phangorn)

dat <- read.dna("alignment.fasta", format = "fasta")

# Corrected distances
d_jc  <- dist.dna(dat, model = "JC69")
d_k80 <- dist.dna(dat, model = "K80", gamma = 1)  # gamma correction with alpha = 1 (illustrative)
d_tn  <- dist.dna(dat, model = "TN93", pairwise.deletion = TRUE)

# Tree building
nj_tree    <- nj(d_k80)
bionj_tree <- bionj(d_k80)
fastme_bal <- fastme.bal(d_k80)
upgma_tree <- upgma(d_k80)            # phangorn

# Root with an outgroup
nj_rooted <- root(nj_tree, outgroup = "Outgroup_taxon", resolve.root = TRUE)

# Bootstrap support
bs <- boot.phylo(nj_tree, dat,
                 function(x) nj(dist.dna(x, model = "K80")),
                 B = 1000)
nj_tree$node.label <- bs
```

Argument names and defaults may differ across package versions, so consult the installed documentation.

#### Command-Line Tools



```
# FastME
fastme -i alignment.phy -d K -o tree.nwk -b 100 -s

# PHYLIP: distance then NJ
dnadist    # computes distances under a chosen model
neighbor   # NJ or UPGMA from the distance matrix
```

Options for command-line programs vary by version, so use each program's help output for exact flags.

### Best Practices

- Select a substitution model using a model-selection procedure, then use the corresponding distance rather than defaulting to uncorrected p-distance.
- Check the distance matrix for saturation or undefined values before tree building.
- Use UPGMA only when a clock-like evolutionary process is plausible. Otherwise prefer NJ, BIONJ, or FastME.
- Run bootstrap replicates and report support values with the tree.
- Inspect the tree for negative branch lengths and unusually long branches as indicators of model misfit or alignment problems.
- Compare patristic distances against the input distances to check goodness of fit.
- Use distance trees as starting points for more computationally intensive likelihood or Bayesian analyses when accuracy matters.
- State the distance model, gap treatment, tree-building algorithm, and software version in published methods.

### Common Pitfalls

- Using uncorrected p-distances at moderate to high divergence, which compresses deep branches.
- Applying UPGMA to data with heterogeneous evolutionary rates.
- Ignoring compositional heterogeneity across lineages when using time-reversible distance models.
- Treating bootstrap percentages as probabilities that a clade is true.
- Mixing pairwise deletion with algorithms that assume a mathematically consistent metric without checking for anomalies.
- Interpreting negative branch lengths literally.
- Treating the output of a single NJ run as the final, optimal tree for a global criterion.
- Forgetting to root the tree appropriately before interpreting ancestor–descendant or polarity relationships.

### Applications in Biology

- **Large-scale molecular phylogenetics:** quick trees for thousands of sequences, such as rRNA surveys and metagenomic marker genes.
- **Population genetics:** trees from allele-sharing or $F_{ST}$-based distances among populations or individuals.
- **Viral and pathogen epidemiology:** rapid clustering of isolates, outbreak investigation, and as starting trees for dated phylogenies.
- **Phylogenomics and genome comparison:** alignment-free distances (for example Mash) for taxonomic placement and clustering of genomes.
- **Gene family analysis:** preliminary trees to classify orthologs and paralogs.
- **Phylogenetic profiling and gene content phylogenies:** trees from shared gene presence/absence.
- **Molecular clock and divergence dating:** UPGMA-like or distance-based starting trees for rooted analyses under a clock.
- **DNA barcoding:** species identification using NJ trees and K2P distances, as in standard barcoding workflows.

**Conclusion**

Distance methods convert sequence or character data into pairwise distances and fit trees to them. UPGMA offers a simple clustering approach under a clock assumption, while NJ, BIONJ, and FastME provide fast, widely used unrooted tree estimation without a clock. Least squares and minimum evolution give optimality-criterion alternatives. Accuracy depends strongly on an appropriate distance correction and on how well the data satisfy additivity. Distance methods are valued for speed, scalability, and flexibility, and they are frequently used for exploratory analysis and as starting points for model-based inference.

**Related Topics**

- Substitution Models of Nucleotide and Amino Acid Evolution
- UPGMA and the Molecular Clock
- Neighbor-Joining and Its Variants (BIONJ, RapidNJ, FastME)
- Minimum Evolution and Least-Squares Tree Fitting
- Four-Point and Three-Point Conditions
- LogDet and Paralinear Distances
- Alignment-Free Phylogenetics and Mash Distances
- Bootstrap, Jackknife, and Branch Support
- Maximum Parsimony
- Maximum Likelihood Phylogenetics
- Bayesian Phylogenetic Inference
- DNA Barcoding and Species Delimitation
- Phylogenetic Network Methods (Split Decomposition, NeighborNet)