## Maximum Likelihood


### Overview

**Maximum Likelihood (ML)** is a statistical, model-based method for inferring phylogenetic trees. Given an alignment of sequences (or other discrete characters), an explicit probabilistic model of character evolution, and a candidate tree with branch lengths, ML computes the probability of observing the data. The ML estimate is the tree topology, branch lengths, and model parameters that make the observed data most probable.

Formally, for data $D$ (an alignment), tree topology $\tau$, branch lengths $\mathbf{t}$, and substitution model parameters $\theta$:

$$\hat{\tau}, \hat{\mathbf{t}}, \hat{\theta} = \arg\max_{\tau, \mathbf{t}, \theta} \; P(D \mid \tau, \mathbf{t}, \theta)$$

In practice, the log-likelihood is used:

$$\ell(\tau, \mathbf{t}, \theta) = \ln P(D \mid \tau, \mathbf{t}, \theta) = \sum_{s=1}^{L} \ln P(D_s \mid \tau, \mathbf{t}, \theta)$$

where the sum runs over $L$ alignment sites. Sites are assumed to evolve independently given the model, so the total likelihood is the product of per-site likelihoods.

**Key Points**

- ML uses all site patterns and an explicit substitution model, which makes it more statistically efficient than distance methods and generally more robust than parsimony to multiple substitutions and unequal branch lengths.
- Computing the likelihood of a fixed tree is polynomial in time (Felsenstein's pruning algorithm), but searching tree space is NP-hard (the ML tree problem has been shown to be computationally hard).
- Model choice matters. A misspecified model can bias topology and branch lengths.
- ML is statistically consistent when the model is adequate.
- Branch support is usually assessed with the bootstrap, ultrafast bootstrap, or approximate likelihood-ratio tests, none of which are direct posterior probabilities.
- Widely used programs include RAxML-NG, IQ-TREE, PhyML, FastTree (approximate ML), and PAML or HyPhy for specialized likelihood analyses.

### Historical Context

| Contributor | Year | Contribution |
| --- | --- | --- |
| R. A. Fisher | 1912-1922 | Formalized maximum likelihood estimation. |
| Edwards and Cavalli-Sforza | 1964 | Early likelihood-style approaches to trees from gene frequencies. |
| Neyman | 1971 | Likelihood treatment of phylogeny for molecular sequences. |
| Felsenstein | 1973 | Showed ML can be applied to phylogeny and discussed consistency relative to parsimony. |
| Felsenstein | 1981 | Pruning algorithm and practical ML tree inference for DNA. |
| Jukes and Cantor | 1969 | JC69 substitution model (later used within ML). |
| Kimura | 1980 | K80 model. |
| Hasegawa, Kishino, and Yano | 1985 | HKY85 model. |
| Yang | 1993-1994 | Gamma-distributed rate variation among sites; discrete gamma approximation. |
| Tavare | 1986 | General time-reversible (GTR) parametrization. |
| Guindon and Gascuel | 2003 | PhyML, fast hill-climbing ML search. |
| Stamatakis | 2006 | RAxML. |
| Nguyen et al. | 2015 | IQ-TREE. |
| Minh et al. | 2013 | Ultrafast bootstrap approximation (UFBoot). |

### Probabilistic Foundations

#### Markov Model of Substitution

Along each branch, the state of a site changes according to a continuous-time Markov chain with instantaneous rate matrix $Q$. Entry $Q_{ij}$ ($i \neq j$) is the instantaneous rate of change from state $i$ to state $j$, and the diagonal entries are set so that each row sums to zero:

$$Q_{ii} = -\sum_{j \neq i} Q_{ij}$$

The transition probability matrix for a branch of length $t$ (in expected substitutions per site) is:

$$P(t) = e^{Qt}$$

where $P_{ij}(t)$ is the probability that state $i$ at the start of the branch becomes state $j$ at the end.

#### Standard Assumptions

- **Site independence:** sites evolve independently of each other (given the model and tree).
- **Lineage independence:** after a speciation event, descendant lineages evolve independently.
- **Time-reversibility (typical):** $\pi_i Q_{ij} = \pi_j Q_{ji}$, where $\pi$ is the stationary distribution. This makes the likelihood independent of root placement (the pulley principle), so unrooted trees can be evaluated.
- **Stationarity and homogeneity (typical):** base composition is constant over time and the same $Q$ applies across the whole tree. Relaxations exist.
- **Branch length scaling:** $Q$ is normalized so that $t$ equals the expected number of substitutions per site.

Behavior depends on whether these assumptions hold. Violations (for example compositional heterogeneity) can bias results.

### Nucleotide Substitution Models

#### The GTR Family

The **General Time-Reversible (GTR)** model for nucleotides has the rate matrix (order A, C, G, T):

$$Q = \begin{pmatrix}
\cdot & a\pi_C & b\pi_G & c\pi_T \\
a\pi_A & \cdot & d\pi_G & e\pi_T \\
b\pi_A & d\pi_C & \cdot & f\pi_T \\
c\pi_A & e\pi_C & f\pi_G & \cdot
\end{pmatrix}$$

with diagonal entries set so that rows sum to zero. It has six exchangeability parameters ($a$ through $f$, five free after normalization) and four base frequencies (three free).

All other common nucleotide models are special cases:

| Model | Base frequencies | Exchange rates | Free parameters (excluding branch lengths and rate heterogeneity) |
| --- | --- | --- | --- |
| **JC69** | Equal | All equal | 0 |
| **K80 (K2P)** | Equal | Transition/transversion ratio $\kappa$ | 1 |
| **F81** | Unequal | All equal | 3 |
| **HKY85** | Unequal | $\kappa$ | 4 |
| **TN93** | Unequal | Separate purine and pyrimidine transition rates, one transversion rate | 5 |
| **SYM** | Equal | Six rates | 5 |
| **GTR** | Unequal | Six rates | 8 |

#### Closed-Form Transition Probabilities: JC69

For JC69 with branch length $t$ in expected substitutions per site:

$$P_{ii}(t) = \frac{1}{4} + \frac{3}{4}e^{-\frac{4}{3}t}, \qquad P_{ij}(t) = \frac{1}{4} - \frac{1}{4}e^{-\frac{4}{3}t} \;\; (i \neq j)$$

For more complex models, $P(t)$ is computed by eigendecomposition: $Q = U \Lambda U^{-1}$, so $P(t) = U e^{\Lambda t} U^{-1}$.

#### Model Features Added to the Base Model

| Extension | Notation | Purpose |
| --- | --- | --- |
| Discrete gamma rate variation | `+G` or `+G4` | Models among-site rate heterogeneity with $K$ (commonly 4) discrete categories drawn from a gamma distribution with shape $\alpha$. |
| Proportion of invariable sites | `+I` | A fraction of sites is assumed unable to change. |
| FreeRate | `+R` | Rate categories and weights estimated without assuming a gamma shape. |
| Empirical frequencies | `+F` | Base or amino acid frequencies set to observed frequencies. |
| Partitioned models |  | Different substitution models and rates for different data subsets (for example codon positions or genes). |
| Mixture models | for example `C10`-`C60`, `LG4M` | Several profiles of site-specific composition combined to capture heterogeneity. |

A note on `+I` and `+G` together: the two parameters can be strongly correlated, and some authors advise against combining them. This is a methodological recommendation, and practice varies.

#### Gamma Rate Heterogeneity

Site rates $r$ are drawn from a gamma distribution with mean 1 and shape $\alpha$:

$$f(r;\alpha) = \frac{\alpha^{\alpha}}{\Gamma(\alpha)}\, r^{\alpha - 1} e^{-\alpha r}$$

Small $\alpha$ (for example below 1) indicates strong rate heterogeneity (many nearly invariant sites and a few fast sites). Large $\alpha$ approaches rate homogeneity. In the discrete approximation, the likelihood at a site is the average over $K$ categories with rates $r_1, \dots, r_K$:

$$L_s = \frac{1}{K}\sum_{k=1}^{K} L_s(r_k)$$

### Amino Acid and Codon Models

- **Empirical amino acid matrices:** JTT, WAG, LG, Dayhoff, mtREV, cpREV, and others. Each is a fixed exchangeability matrix estimated from large curated datasets. They are often combined with `+F` and `+G`.
- **Codon models:** a 61-state model (sense codons under the standard genetic code), such as the Goldman-Yang (GY94) and Muse-Gaut (MG94) families. They allow estimation of the nonsynonymous/synonymous rate ratio $\omega = d_N/d_S$, with parameter counts growing quickly.
- **Binary and multistate morphological models:** the **Mk** model (Lewis, 2001) assumes equal rates among states, with an ascertainment bias correction for variable-only data (Mkv).
- **Secondary-structure and RNA models:** paired-site models for stems in rRNA.

### Computing the Likelihood on a Fixed Tree

#### Per-Site Likelihood

For a rooted binary tree with root $r$, let $L_v(x)$ denote the **conditional likelihood** of the data at the tips below node $v$, given that node $v$ is in state $x$. The site likelihood is:

$$L_s = \sum_{x} \pi_x \, L_r(x)$$

where $\pi_x$ is the equilibrium frequency (or root prior) of state $x$.

#### Felsenstein's Pruning Algorithm

The algorithm computes conditional likelihoods from the tips toward the root.

1. **Initialization at tips.** If the tip has an observed state $s$: $L_v(x) = 1$ if $x = s$, and $0$ otherwise. For ambiguous or missing data, $L_v(x) = 1$ for all states consistent with the observation.
2. **Recursion at an internal node $v$ with children $l$ and $r$, with branch lengths $t_l$ and $t_r$.**

$$L_v(x) = \left[\sum_{y} P_{xy}(t_l)\, L_l(y)\right] \left[\sum_{z} P_{xz}(t_r)\, L_r(z)\right]$$

3. **Termination at the root.** $L_s = \sum_x \pi_x L_{\text{root}}(x)$, and $\ell = \sum_s \ln L_s$.

**Complexity.** For $n$ taxa, $L$ sites, $k$ states, and $K$ rate categories, evaluating one tree takes $O(n \, L \, K \, k^2)$ operations. Identical alignment columns (site patterns) are compressed so that each unique pattern is computed once and weighted by its count, which is a major practical speed-up.

**Numerical underflow.** Conditional likelihoods can become extremely small on large trees. Implementations rescale values at internal nodes (or work in log space) and keep track of the scaling factors.

#### Worked Example: Tiny Tree Under JC69

Consider the rooted tree $((A, B), C)$ with a single site observed as A = `A`, B = `A`, C = `C`. Suppose the branch lengths are: $t_A = t_B = 0.1$, internal branch $t_{AB} = 0.1$, and $t_C = 0.2$, all in substitutions per site, with equal base frequencies $\pi_x = 0.25$.

Compute the JC69 probabilities:

- At $t = 0.1$: $e^{-\frac{4}{3}(0.1)} = e^{-0.1333} \approx 0.8752$
  - $P_{\text{same}}(0.1) = 0.25 + 0.75(0.8752) \approx 0.9064$
  - $P_{\text{diff}}(0.1) = 0.25 - 0.25(0.8752) \approx 0.0312$ (for each specific different state)
- At $t = 0.2$: $e^{-\frac{4}{3}(0.2)} = e^{-0.2667} \approx 0.7659$
  - $P_{\text{same}}(0.2) \approx 0.8244$
  - $P_{\text{diff}}(0.2) \approx 0.0585$

For the internal node $u = (A,B)$, with both tips in state `A`:

$$L_u(x) = P_{xA}(0.1)^2$$

- $L_u(A) = 0.9064^2 \approx 0.8216$
- $L_u(x \neq A) = 0.0312^2 \approx 0.000973$ (same for each of C, G, T)

Now the root $r$ joins $u$ (via a branch of length 0.1) and tip C (via a branch of length 0.2):

$$L_r(x) = \left[\sum_y P_{xy}(0.1)L_u(y)\right]\cdot P_{xC}(0.2)$$

First compute the bracketed term $B(x) = \sum_y P_{xy}(0.1) L_u(y)$:

- $B(A) = 0.9064(0.8216) + 3(0.0312)(0.000973) \approx 0.7447 + 0.0000911 \approx 0.7448$
- $B(C) = 0.0312(0.8216) + 0.9064(0.000973) + 2(0.0312)(0.000973) \approx 0.02563 + 0.000882 + 0.0000607 \approx 0.02657$
- $B(G) = B(T)$: each equals $0.0312(0.8216) + 0.9064(0.000973) + 2(0.0312)(0.000973) \approx 0.02657$

Multiply by $P_{xC}(0.2)$:

- $L_r(A) = 0.7448 \times 0.0585 \approx 0.04357$
- $L_r(C) = 0.02657 \times 0.8244 \approx 0.02190$
- $L_r(G) = L_r(T) = 0.02657 \times 0.0585 \approx 0.001554$

Site likelihood with $\pi = 0.25$:

$$L_s = 0.25(0.04357 + 0.02190 + 0.001554 + 0.001554) \approx 0.25(0.06858) \approx 0.01715$$



$$\ln L_s \approx -4.066$$

Values are rounded, so the last digits can differ slightly with more precision.

### Optimizing Parameters

Maximizing the likelihood for a fixed topology involves two levels:

1. **Branch lengths:** found by iterative numerical optimization, typically Newton-Raphson or Brent's method, one branch at a time (with likelihood re-evaluated efficiently by caching partial likelihoods) or jointly with quasi-Newton methods (such as L-BFGS).
2. **Substitution model parameters:** exchangeabilities, base frequencies (if not empirical), gamma shape $\alpha$, and proportion of invariable sites, optimized by numerical routines (for example Brent, BFGS), often alternating with branch length optimization until convergence.

The likelihood surface can have multiple local optima, particularly with respect to topology. Parameter optimization on a fixed topology is generally better behaved.

### Tree Space Search

The number of unrooted bifurcating tree topologies for $n$ taxa is:

$$N(n) = (2n-5)!!$$

This is about $2 \times 10^{20}$ for $n = 20$ and astronomically larger for realistic datasets, so exhaustive evaluation is impractical beyond very small sets.

#### Starting Trees

- **Stepwise addition** (maximum parsimony or likelihood based).
- **Neighbor-joining** or BIONJ trees from corrected distances.
- **Random trees.**
- **Parsimony trees** (for example the randomized stepwise addition parsimony trees used by RAxML).

#### Topological Rearrangements

| Move | Description | Neighborhood size (per tree, $n$ taxa) |
| --- | --- | --- |
| **NNI** (nearest-neighbor interchange) | Swaps two subtrees across an internal branch. | $2(n-3)$ |
| **SPR** (subtree prune and regraft) | Prunes a subtree and regrafts it elsewhere. | $O(n^2)$ |
| **TBR** (tree bisection and reconnection) | Splits the tree into two subtrees and rejoins them at any pair of branches. | $O(n^3)$ |

#### Search Strategies

- **Hill climbing:** accept an improving rearrangement, repeat until none improves the score (PhyML, RAxML, IQ-TREE).
- **Lazy SPR and fast evaluation:** score regrafts approximately (for example, without full branch-length re-optimization), then refine the best candidates.
- **Stochastic perturbation:** IQ-TREE perturbs the current tree with random NNIs and re-optimizes, accepting improvements, which helps escape local optima.
- **Genetic algorithms:** for example GARLI.
- **Multiple independent starts:** run searches from many starting trees (often 10 to 20 or more) and keep the best-scoring tree. RAxML-NG commonly uses a mix of parsimony and random starts.
- **Approximate ML:** FastTree uses heuristics and approximations to scale to very large datasets, trading some accuracy for speed.

A single run may converge on a locally optimal tree, so multiple starts are standard practice.

```mermaid
flowchart TD
    A["Input alignment"] --> B["Select substitution model: ModelFinder, ModelTest-NG, or partition scheme"]
    B --> C["Build starting trees: parsimony, NJ, or random"]
    C --> D["Optimize branch lengths and model parameters"]
    D --> E["Propose rearrangements: NNI, SPR, or TBR"]
    E --> F{"Likelihood improved?"}
    F -- "Yes" --> D
    F -- "No" --> G["Local optimum reached"]
    G --> H{"More independent starts?"}
    H -- "Yes" --> C
    H -- "No" --> I["Select best-scoring ML tree"]
    I --> J["Assess support: bootstrap, UFBoot, SH-aLRT"]
    J --> K["Root, annotate, and report"]
```

### Model Selection

Choosing the substitution model is part of the analysis. Models are compared by their maximized log-likelihood, penalized for the number of parameters.

#### Likelihood Ratio Test (LRT)

For **nested** models, the statistic is:

$$\Lambda = 2\left(\ell_1 - \ell_0\right)$$

where $\ell_1$ is the log-likelihood of the more complex model and $\ell_0$ that of the simpler model. Under regularity conditions, $\Lambda$ is approximately $\chi^2$ distributed with degrees of freedom equal to the difference in free parameters. Caveats: the approximation can fail at parameter boundaries (for example testing $+I$ against none or the number of rate categories), and the LRT cannot compare non-nested models.

#### Information Criteria

$$\text{AIC} = -2\ell + 2k$$



$$\text{AICc} = \text{AIC} + \frac{2k(k+1)}{N - k - 1}$$



$$\text{BIC} = -2\ell + k\ln N$$

where $k$ is the number of free parameters and $N$ is the sample size (commonly the alignment length, although the appropriate definition is debated). Lower values indicate a preferred model. BIC penalizes complexity more heavily than AIC, and the two often disagree, in which case BIC tends to favor simpler models.

**Practical notes**

- Branch lengths are counted as parameters in some implementations, and the counting convention can alter scores slightly.
- Tools such as ModelFinder (IQ-TREE), ModelTest-NG, and jModelTest automate the comparison.
- Selecting the best-fit model does not guarantee the model is adequate in absolute terms. Posterior predictive or other adequacy tests can examine this.

**Example: LRT between JC69 and K80**

Suppose, for a fixed tree, $\ell_{JC} = -4520.3$ and $\ell_{K80} = -4498.1$.

$$\Lambda = 2(-4498.1 - (-4520.3)) = 44.4$$

K80 has one extra parameter ($\kappa$), so df = 1. The critical value of $\chi^2_1$ at $p = 0.05$ is about 3.84, and $44.4$ far exceeds it. The data significantly favor K80 over JC69 (under the stated approximations).

### Partitioned Analysis

Different parts of an alignment often evolve under different processes. A **partitioned analysis** assigns each partition (a gene, codon position, or structural region) its own substitution model parameters and a rate multiplier.

- **Linked branch lengths with scaled rates (proportional model):** all partitions share the same tree and relative branch lengths, with a per-partition rate scaling factor. Common default.
- **Unlinked branch lengths:** each partition has independent branch lengths. More flexible but with many more parameters.
- **Partition-finding:** programs such as PartitionFinder and the merge procedures in IQ-TREE evaluate whether partitions can be merged to reduce over-parameterization.
- **Concatenation vs coalescent:** concatenated ML assumes all loci share one tree and can be misleading in the presence of strong incomplete lineage sorting. Coalescent-based summary methods (for example ASTRAL on ML gene trees) are an alternative, discussed in separate topics.

### Assessing Support

#### Nonparametric Bootstrap

1. Resample alignment columns with replacement to build a pseudoreplicate of the same length.
2. Infer an ML tree for each pseudoreplicate.
3. Compute the proportion of replicates containing each clade of the reference ML tree.

Standard bootstrap with full ML searches is computationally expensive. Common choices are 100 to 1000 replicates. Bootstrap proportions measure the stability of a clade under resampling. They are not the probability that the clade is correct, and their interpretation (for example, thresholds of 70% or 95%) depends on convention and context.

#### Ultrafast Bootstrap (UFBoot / UFBoot2)

An approximation that reuses likelihood evaluations from the search across resampled datasets. It is much faster than a standard bootstrap, though its values are not numerically equal to standard bootstrap values and are interpreted with different conventions (a common recommendation is to treat values of 95% or more as strong support). UFBoot2 includes a correction for model violations through optional options such as `-bnni`.

#### SH-aLRT and aLRT

- **aLRT** (approximate likelihood-ratio test) compares the best tree with the best alternative resolution of a branch (the two nearest NNI neighbors).
- **SH-aLRT** applies a Shimodaira-Hasegawa correction for multiple testing, with a conventional threshold of about 80% for reliability. IQ-TREE users often require both SH-aLRT $\geq$ 80% and UFBoot $\geq$ 95%.

#### Transfer Bootstrap Expectation (TBE)

Counts partial agreement of a branch with a bootstrap tree (distance-based) rather than all-or-nothing, which gives more informative support values for large trees with unstable taxa.

#### Topology Tests

Used to compare competing trees on the same data:

| Test | Idea |
| --- | --- |
| **KH** (Kishino-Hasegawa) | Paired test of log-likelihood differences, valid for two a priori specified trees. |
| **SH** (Shimodaira-Hasegawa) | Conservative test for comparing a set of trees including the ML tree. |
| **AU** (Approximately Unbiased) | Multiscale bootstrap approach, less conservative than SH. |
| **ELW** (Expected Likelihood Weights) | Gives a confidence set of trees based on weights. |

The appropriate test depends on whether trees were specified before looking at the data.

### Statistical Properties

- **Consistency:** under a correctly specified model and regularity conditions, ML estimates converge to the true tree as the number of sites grows. Felsenstein (1978) showed that parsimony may be inconsistent in the Felsenstein zone, where ML with an adequate model remains consistent.
- **Efficiency:** ML makes full use of the data under the model and is generally statistically efficient.
- **Model misspecification:** if the model is inadequate, ML can be inconsistent. Some well-documented cases involve long-branch attraction under oversimplified models, compositional heterogeneity, and site-heterogeneous processes.
- **Nonidentifiability:** some parameter combinations may be non-identifiable or weakly identifiable, especially with extensive model extensions.
- **Branch length bias:** branch lengths are typically estimated with small bias but can be sensitive to rate heterogeneity assumptions.
- **Root:** reversible models do not identify the root. An outgroup, a clock model, or a non-reversible model is needed to root the tree.

### Relationship to Other Methods

| Aspect | Maximum Likelihood | Maximum Parsimony | Distance Methods | Bayesian Inference |
| --- | --- | --- | --- | --- |
| Explicit substitution model | Yes | No | Via distance correction | Yes |
| Uses all site patterns | Yes | Yes | No (pairwise only) | Yes |
| Output | Point estimate (tree plus branch lengths) | Minimum-length tree(s) | Tree from matrix | Posterior distribution of trees |
| Support | Bootstrap, aLRT, UFBoot | Bootstrap, jackknife, Bremer | Bootstrap | Posterior probabilities |
| Computational cost | High | Moderate | Low | Highest |
| Priors | None | None | None | Required |
| Major risk | Model misspecification, local optima | Long-branch attraction | Distance model dependence | Prior sensitivity, MCMC convergence |

Under the "no common mechanism" model (Tuffley and Steel, 1997), the ML tree can coincide with the maximum parsimony tree. This links the two criteria theoretically.

### Extensions of the Likelihood Framework

- **Molecular clock models:** a strict clock enforces a single rate across the tree so that the tree is ultrametric. Relaxed clocks allow rates to vary across lineages. Likelihood-based dating can be done with tools such as MEGA, RelTime, or treePL (penalized likelihood), and Bayesian approaches are common for dating.
- **Selection analysis:** codon models fit with $\omega$ varying across sites or branches (site models, branch models, branch-site models in PAML and HyPhy) to detect positive selection. The likelihood ratio test compares nested codon models.
- **Ancestral sequence reconstruction:** marginal or joint reconstruction of ancestral states at internal nodes, computed from conditional likelihoods.
- **Non-reversible and non-stationary models:** allow root placement from data and lineage-specific composition, at the cost of added parameters.
- **Phylogenetic networks:** likelihood-based inference under reticulation (for example, pseudolikelihood approaches in PhyloNet and SNaQ).
- **Mixture and site-heterogeneous models:** such as CAT-like profile mixtures, used to reduce long-branch attraction caused by site-specific amino acid preferences in deep phylogenies.

### Implementation Examples

#### Pure Python: Felsenstein Pruning Under JC69

```python
import math

STATES = "ACGT"
IDX = {s: i for i, s in enumerate(STATES)}

def jc_p(t):
    e = math.exp(-4.0 * t / 3.0)
    same = 0.25 + 0.75 * e
    diff = 0.25 - 0.25 * e
    return same, diff

def p_matrix(t):
    same, diff = jc_p(t)
    return [[same if i == j else diff for j in range(4)] for i in range(4)]

def tip_vector(state):
    v = [0.0] * 4
    v[IDX[state]] = 1.0
    return v

def prune(node, data):
    """
    node: taxon name (str) or tuple (left, t_left, right, t_right)
    data: dict taxon -> state for this site
    """
    if isinstance(node, str):
        return tip_vector(data[node])
    left, t_l, right, t_r = node
    L_l = prune(left, data)
    L_r = prune(right, data)
    P_l, P_r = p_matrix(t_l), p_matrix(t_r)
    out = []
    for x in range(4):
        a = sum(P_l[x][y] * L_l[y] for y in range(4))
        b = sum(P_r[x][z] * L_r[z] for z in range(4))
        out.append(a * b)
    return out

def site_log_likelihood(tree, data):
    root = prune(tree, data)
    return math.log(sum(0.25 * v for v in root))

# ((A:0.1, B:0.1):0.1, C:0.2)
tree = (("A", 0.1, "B", 0.1), 0.1, "C", 0.2)
site = {"A": "A", "B": "A", "C": "C"}
print(f"ln L = {site_log_likelihood(tree, site):.4f}")
```

**Output**



```
ln L = -4.0657
```

This agrees with the manual calculation above (approximately -4.066). The value matches to the displayed precision, though slight rounding differences can occur across platforms.

#### Pure Python: Likelihood Over Many Sites and a Branch-Length Scan

```python
def alignment_log_likelihood(tree_builder, alignment, params):
    n_sites = len(next(iter(alignment.values())))
    total = 0.0
    for i in range(n_sites):
        site = {taxon: seq[i] for taxon, seq in alignment.items()}
        total += site_log_likelihood(tree_builder(*params), site)
    return total

alignment = {
    "A": "ACGTACGTAC",
    "B": "ACGTACGAAC",
    "C": "ACGAACGAAC",
}

def build(t):
    # star-like balanced tree with a common branch length t
    return (("A", t, "B", t), t, "C", 2 * t)

best = max(
    ((alignment_log_likelihood(build, alignment, (t,)), t)
     for t in [0.01 * k for k in range(1, 100)]),
    key=lambda x: x[0],
)
print(f"Best t = {best[1]:.2f}, lnL = {best[0]:.3f}")
```

This is a one-parameter grid search shown for illustration. Real software optimizes all branch lengths and model parameters jointly with gradient-based or Brent-type methods.

#### IQ-TREE

```bash
# Automatic model selection, ML tree search, and ultrafast bootstrap with SH-aLRT
iqtree2 -s alignment.fasta -m MFP -B 1000 -alrt 1000 -T AUTO

# Specify a model explicitly
iqtree2 -s alignment.fasta -m GTR+F+G4 -B 1000 -T 4

# Partitioned analysis with model merging
iqtree2 -s alignment.fasta -p partitions.nex -m MFP+MERGE -B 1000 -T AUTO

# Standard nonparametric bootstrap
iqtree2 -s alignment.fasta -m MFP -b 100 -T AUTO

# Test competing topologies (KH, SH, AU, ELW and others)
iqtree2 -s alignment.fasta -m GTR+G -z candidate_trees.nwk -zb 10000 -au
```

Option names and defaults may vary by version, so check `iqtree2 --help`.

#### RAxML-NG

```bash
# Check the alignment
raxml-ng --check --msa alignment.fasta --model GTR+G

# Full analysis: 20 ML searches (10 random and 10 parsimony starts), 
# then bootstrap until convergence
raxml-ng --all --msa alignment.fasta --model GTR+G --tree pars{10},rand{10} \
         --bs-trees autoMRE --threads 4 --seed 12345

# Map support values onto the best tree
raxml-ng --support --tree best.tree --bs-trees bootstraps.tree
```

#### PhyML and FastTree

```bash
# PhyML: DNA, GTR, gamma with 4 categories, 100 bootstrap replicates, SPR search
phyml -i alignment.phy -d nt -m GTR -a e -c 4 -s SPR -b 100

# FastTree: approximate ML, nucleotide, GTR with CAT approximation
FastTree -nt -gtr -gamma < alignment.fasta > tree.nwk
```

FastTree is much faster than the other programs but its likelihood values come from an approximate procedure and accuracy may be lower on difficult data.

#### R (phangorn)

```r
library(phangorn)
library(ape)

dat <- read.phyDat("alignment.fasta", format = "fasta", type = "DNA")

# Starting tree from NJ
tre <- NJ(dist.ml(dat))

# Fit initial model and compute likelihood
fit <- pml(tre, data = dat)

# Model comparison (GTR + Gamma + Invariant)
fit_gtr <- optim.pml(fit, model = "GTR", optGamma = TRUE, optInv = TRUE,
                     rearrangements = "stochastic")
logLik(fit_gtr)
AIC(fit_gtr)

# Bootstrap
bs <- bootstrap.pml(fit_gtr, bs = 100, optNni = TRUE, multicore = TRUE)
plotBS(fit_gtr$tree, bs, type = "phylogram")

# Model test
mt <- modelTest(dat, tree = tre)
```

Function arguments may differ across phangorn versions.

#### Biopython

Biopython does not include a full ML tree-search implementation. A common workflow calls an external program and reads the result:

```python
import subprocess
from Bio import Phylo

subprocess.run(
    ["iqtree2", "-s", "alignment.fasta", "-m", "MFP", "-B", "1000", "-T", "AUTO"],
    check=True,
)

tree = Phylo.read("alignment.fasta.treefile", "newick")
Phylo.draw_ascii(tree)
```

### Interpreting Output

A typical ML program reports:

- **Log-likelihood** of the best tree: a negative number, with higher (less negative) values indicating a better fit. Values are comparable only for the same data, and for the same model when comparing topologies.
- **Estimated model parameters:** base frequencies, exchangeabilities (for example $\kappa$ or GTR rates), gamma shape $\alpha$, proportion of invariable sites.
- **Branch lengths:** expected substitutions per site.
- **Support values:** bootstrap, UFBoot, SH-aLRT, or others, written as node labels in the Newick tree (for example `0.95/98` for SH-aLRT/UFBoot in IQ-TREE when both are requested, with the exact formatting depending on the program version).
- **Consensus tree:** a majority-rule summary of bootstrap trees, with potentially different topology from the maximum-likelihood tree.
- **Warnings:** identical sequences, sequences with too many gaps, or model composition tests (for example the chi-square test of base composition homogeneity in IQ-TREE).

**Example reading of a result**

An ML tree with $\ell = -12{,}340.5$, $\alpha = 0.42$, and a proportion of invariable sites near zero (for example $I \approx 0.01$) would indicate:

- strong among-site rate variation (small $\alpha$),
- little evidence for a separate class of invariable sites once gamma is included (consistent with the parameter correlation noted above).

### Best Practices

- Check the alignment quality before inference: misaligned regions, paralogs, contamination, and chimeric sequences can cause artifacts.
- Select the substitution model by information criteria or LRT and report which criterion and software version was used.
- Include rate heterogeneity (`+G` or `+R`) in almost all real analyses.
- Run multiple independent tree searches and compare final likelihoods, since topology search is heuristic.
- Use partitioned models when different genes or codon positions evolve at different rates.
- Report support values with the method name and thresholds used (for example UFBoot $\geq$ 95% and SH-aLRT $\geq$ 80%).
- Test for compositional heterogeneity and saturation, particularly in deep-divergence or third-codon-position analyses.
- Consider site-heterogeneous mixture models for protein datasets at deep divergences.
- Root the tree using an outgroup, midpoint rooting with caution, or a clock model, and state the method.
- Record random seeds, software versions, and full command lines for reproducibility.

### Common Pitfalls

- Treating bootstrap or UFBoot values as probabilities that a clade is correct.
- Comparing log-likelihoods across different alignments or different data treatments.
- Choosing an over-simple model (JC69, K80) for real data because it is the default.
- Ignoring local optima by running a single search.
- Using the LRT for non-nested models or at parameter boundaries without correction.
- Reading branch lengths as time without a clock or calibration.
- Interpreting a well-supported branch as evidence of correctness when the model is clearly misspecified: high support can reflect systematic error rather than true signal.
- Concatenating loci with conflicting histories without considering coalescent methods.
- Assuming the position of the root is estimated by a reversible model.
- Forgetting that identical sequences or extremely short branches can create zero-length branches and numerical issues.

### Applications in Biology

- **Species and higher-level phylogenetics:** standard method for multigene and phylogenomic trees across the tree of life.
- **Molecular epidemiology:** phylogenies of viral or bacterial genomes (for example SARS-CoV-2, influenza, HIV, and bacterial outbreaks) typically use ML trees as the basis for dating and transmission inference.
- **Detecting selection:** codon-model likelihood ratio tests for positive selection on genes.
- **Gene family evolution:** reconstruction of gene trees for orthology, paralogy, and duplication-loss inference.
- **Ancestral sequence reconstruction:** resurrecting ancestral proteins for experimental study.
- **Microbial ecology and metagenomics:** placing short reads or environmental sequences onto reference trees (for example, phylogenetic placement tools such as pplacer and EPA-ng use likelihood computations).
- **Comparative methods:** ML trees with branch lengths are inputs to phylogenetic comparative analyses of trait evolution.
- **Cancer and somatic evolution:** ML-based lineage inference from mutation data, subject to model suitability for the mutation process.

**Conclusion**

Maximum likelihood evaluates how probable the observed data are under an explicit model of character evolution, and searches for the tree, branch lengths, and parameters that maximize that probability. Felsenstein's pruning algorithm makes likelihood evaluation tractable for a given tree, while tree search relies on heuristics such as NNI, SPR, and multiple starting points. Reliable inference depends on appropriate model selection, careful alignment, repeated searches, and honest interpretation of support values. ML underlies most modern molecular phylogenetic analyses and serves as a foundation for dating, selection analysis, and ancestral reconstruction.

**Related Topics**

- Substitution Models of Nucleotide, Amino Acid, and Codon Evolution
- Felsenstein's Pruning Algorithm
- Model Selection: AIC, BIC, and Likelihood Ratio Tests
- Rate Heterogeneity: Gamma, Invariable Sites, and FreeRate
- Tree Search Heuristics: NNI, SPR, and TBR
- Bootstrap, Ultrafast Bootstrap, and SH-aLRT
- Topology Tests: KH, SH, AU
- Partitioned and Mixture Models
- Bayesian Phylogenetic Inference
- Molecular Clocks and Divergence Time Estimation
- Codon Models and Detection of Positive Selection
- Ancestral Sequence Reconstruction
- Phylogenetic Placement and Metagenomics
- Species Tree Inference and the Multispecies Coalescent