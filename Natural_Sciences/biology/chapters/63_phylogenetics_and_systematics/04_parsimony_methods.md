## Parsimony Methods

### Overview

Parsimony methods are a class of phylogenetic tree-building approaches based on the principle of maximum parsimony (MP): the preferred hypothesis of evolutionary relationships is the one that requires the fewest number of character state changes (evolutionary events) to explain the observed data. This is a direct application of Occam's razor to systematics — among competing explanations, the simplest (requiring the least ad hoc homoplasy) is favored.

**Key Points**

- Parsimony is a character-based (not distance-based) method — it uses the full discrete character matrix rather than reducing data to pairwise distances.
- The optimality criterion is tree length (total number of steps/changes across all characters).
- The method searches for the tree(s) with the minimum possible length: the most parsimonious tree(s) (MPTs).
- Multiple equally parsimonious trees can result; these are typically summarized using consensus trees.

---

### Theoretical Basis

#### The Optimality Criterion

For a given tree topology $T$ and a character matrix, parsimony reconstructs ancestral states at internal nodes to minimize the number of state changes along the branches. The **tree length** $L$ is:

$$L = \sum_{i=1}^{n} l_i$$

where $l_i$ is the minimum number of steps required for character $i$ on tree $T$, and $n$ is the total number of characters.

The tree(s) minimizing $L$ across all possible topologies are the most parsimonious trees.

#### Homoplasy and Parsimony

Parsimony is fundamentally a method for minimizing inferred **homoplasy** — convergence, parallelism, and reversal. It does not assume homoplasy is rare in nature; rather, it treats congruence among characters as evidence of shared ancestry, and treats conflicting characters as instances of homoplasy that must be minimized to produce the most economical explanation.

---

### Types of Characters Used

- **Binary characters**: two states (0/1), e.g., presence/absence of a trait.
- **Multistate characters**: more than two states (e.g., 0, 1, 2), which may be:
  - **Unordered** (Fitch parsimony): any state can change to any other state in one step.
  - **Ordered** (Wagner/Dollo parsimony): states must pass through intermediate states.
- **Molecular characters**: aligned nucleotide or amino acid positions, each site treated as an independent character.

#### Character Weighting

- **Equal weighting**: all characters contribute equally to tree length (the default/standard approach).
- **Differential weighting**: characters may be weighted by presumed reliability (e.g., downweighting third codon positions due to higher saturation).
- **Successive weighting**: characters are reweighted iteratively based on their fit (consistency) to trees found in previous rounds.

---

### Major Parsimony Algorithms

#### 1. Fitch Parsimony (Unordered, Unweighted)

Used for characters with no assumed order between states (e.g., unordered multistate morphological characters, most molecular data under simple parsimony).

**Fitch's Algorithm** (bottom-up/top-down pass):

1. **Downpass (postorder traversal)**: For each internal node, compute the set of possible ancestral states as the intersection of its descendants' state sets, if non-empty; otherwise, take the union and add one step to the tree length.
2. **Uppass (preorder traversal)**: Resolve ambiguous ancestral states using the parent's assigned state where possible, refining the reconstruction.

$$S(v) = 
\begin{cases}
S(L) \cap S(R) & \text{if } S(L) \cap S(R) \neq \emptyset \\
S(L) \cup S(R), \; \text{steps} +1 & \text{otherwise}
\end{cases}$$

where $S(v)$ is the state set of internal node $v$ with children $L$ and $R$.

#### 2. Wagner Parsimony (Ordered, Reversible)

Assumes characters are ordered and reversible — state changes must proceed through intermediate states, but can reverse (e.g., 0→1→2 or 2→1→0).

#### 3. Dollo Parsimony

Assumes a derived character state can only be gained once on the tree (irreversibility of complex innovations), but can be lost multiple times independently. Commonly applied to:

- Restriction site data
- Gene presence/absence
- Complex morphological synapomorphies unlikely to evolve convergently

#### 4. Camin-Sokal Parsimony

Assumes characters are irreversible — once a derived state is gained, it cannot revert to the ancestral state. Rarely used for real biological data due to the strong and often unrealistic assumption of irreversibility, but of historical/theoretical importance as one of the earliest formalized parsimony criteria.

#### 5. Transversion Parsimony

A weighting scheme for molecular data where transversions (purine↔pyrimidine) are weighted more heavily than transitions (purine↔purine, pyrimidine↔pyrimidine), reflecting the empirical observation that transitions occur more frequently and are more prone to saturation/homoplasy.

---

### Tree Search Strategies

Because the number of possible unrooted bifurcating trees grows super-exponentially with taxon number,

$$N_{\text{trees}} = \frac{(2n-5)!}{2^{n-3}(n-3)!}, \quad n \geq 3$$

exhaustive search is only feasible for small datasets (typically $n \leq 10-12$). Larger datasets require heuristic strategies.

#### Exact Methods

- **Exhaustive search**: Evaluates all possible topologies; guarantees finding the global optimum. Computationally intractable beyond ~10 taxa.
- **Branch-and-bound**: Systematically excludes classes of trees that cannot be shorter than the current best tree, guaranteeing the optimal solution while avoiding a full enumeration. Feasible for moderate taxon numbers (~20–30).

#### Heuristic Methods

1. **Stepwise addition**: Taxa are added sequentially to a growing tree, at the position that minimizes length at each step (may use random, simple, or "as-is" addition order).
2. **Branch swapping** (local rearrangement, used to escape local optima):
   - **NNI (Nearest-Neighbor Interchange)**: swaps adjacent subtrees across an internal branch; least thorough, fastest.
   - **SPR (Subtree Pruning and Regrafting)**: detaches a subtree and reattaches it elsewhere on the tree; more thorough.
   - **TBR (Tree Bisection and Reconnection)**: splits the tree into two parts and reconnects them at all possible branch pairs; most thorough, most computationally expensive.
3. **Random addition sequence + multiple replicates**: Runs many independent heuristic searches with randomized starting points to reduce the chance of being trapped in local optima (tree islands).

**Example**

For 5 taxa (A, B, C, D, E) with the following simplified binary matrix:

| Taxon | Char1 | Char2 | Char3 | Char4 |
| --- | --- | --- | --- | --- |
| A | 0 | 0 | 0 | 0 |
| B | 1 | 0 | 0 | 1 |
| C | 1 | 1 | 0 | 1 |
| D | 1 | 1 | 1 | 0 |
| E | 0 | 0 | 1 | 0 |

Using A as the outgroup (all-0 ancestral state assumed), a parsimony search would evaluate candidate topologies and calculate tree length for each using Fitch's algorithm, selecting the topology (or topologies) requiring the fewest total state changes across all four characters.

---

### Evaluating Character Fit and Tree Support

#### Consistency Index (CI)

Measures the amount of homoplasy in a character (or the whole matrix) relative to a theoretical minimum:

$$CI = \frac{m}{s}$$

where $m$ is the minimum possible number of steps for a character (if it fit the tree perfectly with no homoplasy) and $s$ is the actual (observed) number of steps required on the given tree. $CI = 1$ indicates no homoplasy; $CI < 1$ indicates homoplasy is present.

An **ensemble CI** for a whole matrix on a tree is:

$$CI_{ensemble} = \frac{\sum m_i}{\sum s_i}$$

#### Retention Index (RI)

Corrects a known weakness of CI (autapomorphies inflate/deflate it artificially) by measuring how well a character's similarity is "retained" as synapomorphy on the tree:

$$RI = \frac{g - s}{g - m}$$

where $g$ is the maximum possible number of steps (on the worst possible tree).

#### Rescaled Consistency Index (RC)

$$RC = CI \times RI$$

#### Bootstrap and Jackknife Support

- **Bootstrap resampling**: characters are resampled with replacement to generate pseudo-replicate matrices; parsimony analysis is repeated on each, and the frequency with which each clade appears across replicates gives a support value (bootstrap proportion).
- **Jackknife resampling**: a random subset of characters is deleted (without replacement) in each replicate, similarly summarized as clade support frequencies.
- **Decay index (Bremer support)**: measures how many extra steps must be added to the tree length before a given clade collapses (i.e., is no longer supported in the strict consensus of near-optimal trees).

---

### Consensus Trees

When multiple equally parsimonious trees (MPTs) are found, a consensus method summarizes shared relationships:

- **Strict consensus**: retains only clades present in *all* MPTs; unresolved relationships collapse into polytomies.
- **Majority-rule consensus**: retains clades present in more than 50% of MPTs, often annotated with the percentage of trees supporting each clade.
- **Adams consensus**: preserves nested relationships even when taxa are unstable ("wildcard" taxa) across MPTs, useful when strict consensus is overly conservative due to a few rogue taxa.

```mermaid
flowchart TD
    A[Character Matrix] --> B[Tree Search: Heuristic/Exact]
    B --> C{Multiple Equally<br/>Parsimonious Trees?}
    C -->|Yes| D[Consensus Tree<br/>Strict / Majority-rule / Adams]
    C -->|No| E[Single Most Parsimonious Tree]
    D --> F[Assess Support:<br/>Bootstrap, Jackknife, Bremer]
    E --> F
    F --> G[Assess Fit:<br/>CI, RI, RC]
```

---

### Long-Branch Attraction (LBA)

A well-documented statistical inconsistency of parsimony under certain conditions: when two or more lineages evolve rapidly (long branches) relative to others, parsimony can incorrectly group them together due to convergent character states accumulated by chance, rather than shared ancestry — even given an infinite amount of data. This is the central theoretical critique of parsimony as an inconsistent estimator under certain models of evolution (e.g., the Felsenstein zone).

[Inference] The severity of LBA in a given empirical dataset cannot be assessed from parsimony analysis alone and typically requires comparison with model-based methods (maximum likelihood, Bayesian inference) and/or simulation studies, since the true tree is unknown for real biological data.

```mermaid
flowchart LR
    subgraph True Tree
    X1[Long Branch A] --- R1[Root]
    R1 --- S1[Short Branch B]
    R1 --- S2[Short Branch C]
    S2 --- X2[Long Branch D]
    end
    subgraph Parsimony Inference risk
    X1b[Long Branch A] -.incorrectly grouped.- X2b[Long Branch D]
    end
```

---

### Strengths and Limitations

**Key Points**

Strengths:

- Conceptually simple and intuitive optimality criterion.
- Does not require an explicit model of evolution, making it broadly applicable, including to morphological data where robust substitution models are harder to specify.
- Directly interpretable in terms of character transformations (useful for reconstructing ancestral character states and mapping trait evolution).
- Computationally less intensive than full likelihood-based methods for a given tree evaluation (though tree search itself remains NP-hard).

Limitations:

- Statistically inconsistent under some conditions (LBA, particularly with high rates of evolution and unequal branch lengths).
- Does not explicitly model differing rates of change, back-mutation probabilities, or base composition biases inherent in molecular evolution.
- Ignores information in branch length probabilities in the way that likelihood/Bayesian frameworks do.
- Can yield large numbers of equally parsimonious trees, complicating interpretation.
- Character weighting decisions (equal vs. differential) can be subjective, especially for morphological matrices.

---

### Parsimony vs. Other Phylogenetic Methods

| Feature | Parsimony (MP) | Distance-based (e.g., NJ) | Maximum Likelihood (ML) | Bayesian Inference |
| --- | --- | --- | --- | --- |
| Data type | Discrete characters | Pairwise distances | Discrete characters | Discrete characters |
| Explicit evolutionary model | No | Yes (for distance correction) | Yes | Yes |
| Statistical consistency | Not guaranteed (LBA) | Model-dependent | Consistent (correct model) | Consistent (correct model) |
| Computational cost | Moderate–high (NP-hard search) | Low | High | Very high |
| Output | One or more MPTs | Single tree | Single ML tree | Posterior tree distribution |
| Best suited for | Morphological data, combined datasets | Quick preliminary trees | Molecular data with model selection | Molecular data with uncertainty quantification |

---

### Applications in Systematics

- Morphological phylogenetics (fossil taxa, where molecular data is unavailable).
- Total-evidence analyses combining morphological and molecular character matrices.
- Ancestral state reconstruction under a parsimony criterion.
- Cladistic classification and identification of synapomorphies supporting taxonomic groupings.
- Historical biogeography reconstructions (e.g., Dollo parsimony for gene family evolution, Brooks Parsimony Analysis for biogeographic patterns).

---

### Common Software Implementations

- **PAUP*** — comprehensive parsimony, distance, and likelihood analyses.
- **TNT (Tree analysis using New Technology)** — optimized for large-scale parsimony analysis, particularly efficient heuristic searches.
- **Mesquite** — character evolution visualization and parsimony-based ancestral reconstruction.
- **PHYLIP** — includes classic Fitch, Wagner, Dollo, and Camin-Sokal parsimony programs.

[Unverified] Exact current version numbers, licensing terms, and feature sets of these tools should be checked against their official documentation, as software capabilities are updated periodically.

---

**Related Topics**

- Maximum Likelihood phylogenetic inference
- Bayesian phylogenetics and Markov Chain Monte Carlo (MCMC)
- Distance-based methods (Neighbor-Joining, UPGMA)
- Character homology and homoplasy assessment
- Ancestral state reconstruction
- Long-branch attraction and phylogenetic model misspecification
- Tree topology support measures (bootstrap, Bayesian posterior probability, Bremer support)
- Molecular clock models and divergence time estimation
- Total-evidence and supermatrix phylogenetic approaches