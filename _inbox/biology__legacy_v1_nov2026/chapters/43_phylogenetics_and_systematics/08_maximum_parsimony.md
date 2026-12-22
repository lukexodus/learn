## Maximum Parsimony

### Overview

**Maximum Parsimony (MP)** is a character-based, optimality-criterion method for inferring phylogenetic trees. Among all candidate trees for a set of taxa, it prefers the tree that requires the smallest total number of evolutionary changes (character-state transformations) to explain the observed data. It applies Ockham's razor to evolutionary history: unless the data demand it, do not postulate extra changes.

Formally, for a character matrix with $n$ taxa and $m$ characters, MP seeks:

$$T^{*} = \arg\min_{T \in \mathcal{T}_n} L(T)$$

where the tree length is:

$$L(T) = \sum_{j=1}^{m} w_j \sum_{(u,v) \in E(T)} c_j\big(s_j(u),\, s_j(v)\big)$$

- $\mathcal{T}_n$ is the set of all candidate tree topologies on $n$ taxa.
- $w_j$ is the weight of character $j$ (equal weighting sets $w_j = 1$).
- $E(T)$ is the set of edges (branches) of tree $T$.
- $s_j(u)$ is the state of character $j$ at node $u$, with internal nodes assigned states that minimize total cost.
- $c_j(a,b)$ is the cost of a change from state $a$ to state $b$ (1 for $a \neq b$ and 0 otherwise, under unit costs).

MP is used with morphological, molecular (nucleotide, amino acid, indel), and presence/absence data (for example, retrotransposon insertions or gene content).

**Key Points**

- MP minimizes the total number of character-state changes across all characters.
- Only **parsimony-informative** characters can discriminate between topologies.
- Scoring one tree is computationally cheap (polynomial time), but searching tree space is NP-hard.
- MP makes no explicit probabilistic model of evolution. It can be statistically inconsistent under certain conditions, notably long-branch attraction.
- Multiple equally parsimonious trees (MPTs) are common, and results are usually summarized by consensus trees.

### Historical and Philosophical Foundations

| Contributor | Year | Contribution |
| --- | --- | --- |
| Willi Hennig | 1950/1966 | Founded phylogenetic systematics (cladistics). Only shared derived characters (synapomorphies) indicate common ancestry. |
| Camin and Sokal | 1965 | Irreversible (Camin–Sokal) parsimony. |
| Kluge and Farris | 1969 | Formalized quantitative parsimony and the Wagner method for ordered characters. |
| Farris | 1970 | Wagner parsimony as an optimization procedure. |
| Fitch | 1971 | Algorithm for unordered multistate characters. |
| Sankoff | 1975 | Dynamic programming for arbitrary cost matrices. |
| Hendy and Penny | 1982 | Branch-and-bound exact search. |
| Foulds and Graham | 1982 | Showed the Steiner-tree formulation of parsimony is NP-hard. |
| Felsenstein | 1978, 1985 | Identified long-branch attraction as a source of inconsistency, and introduced the phylogenetic bootstrap. |
| Bremer | 1988, 1994 | Decay index (Bremer support). |
| Goloboff | 1993 | Implied weighting. |
| Nixon | 1999 | Parsimony ratchet. |

**Philosophical justification.** Proponents argue parsimony is justified because:

- It minimizes ad hoc auxiliary hypotheses of homoplasy (convergence, parallelism, reversal).
- It operates without commitment to a specific stochastic model.
- Some formulations tie it to hypothesis corroboration.

Critics argue that evolution is not necessarily parsimonious and that explicit models handle rate heterogeneity better. This is an ongoing methodological debate, not a settled question.

### Key Terminology

| Term | Definition |
| --- | --- |
| Character | A heritable, comparable attribute (a nucleotide position, a bone shape, presence of a gene). |
| Character state | The alternative conditions of a character (for example A, C, G, T). |
| Homology | Similarity due to inheritance from a common ancestor. MP assumes characters are coded as homologous (primary homology). |
| Plesiomorphy | An ancestral character state relative to the group considered. |
| Apomorphy | A derived character state. |
| Synapomorphy | A shared derived state that supports a clade. |
| Symplesiomorphy | A shared ancestral state, which is not informative for grouping. |
| Autapomorphy | A derived state unique to one terminal taxon (not informative for grouping). |
| Homoplasy | Similarity not due to common ancestry: convergence, parallelism, or reversal. |
| Outgroup | A taxon (or taxa) outside the group of interest, used to root the tree and polarize characters. |
| Step | One inferred state change on one branch for one character. |
| MPT | Most parsimonious tree: a tree with the minimum length. |

### Character Data and Coding

#### Character Types

- **Binary** characters: two states (presence/absence, 0/1).
- **Multistate** characters: three or more states (for example, nucleotide identity or the number of vertebrae classes).
- **Unordered (non-additive)**: any state can change to any other in one step.
- **Ordered (additive)**: states lie on a linear series (0 → 1 → 2), so a change from 0 to 2 costs two steps.
- **Continuous** characters: can be discretized, but the choice of discretization is a known source of subjectivity.

#### Molecular Data

- Each aligned nucleotide column is a character with states A, C, G, and T.
- Amino acid sequences use 20 states, optionally with a cost matrix (for example, based on the minimum number of nucleotide changes between codons).
- Insertions and deletions (gaps) can be treated as a fifth state, as missing data, or coded as separate presence/absence characters (simple indel coding).
- Third codon positions are often saturated in deep comparisons, so they are sometimes down-weighted or excluded.

#### Missing and Inapplicable Data

- Missing data (`?`) are treated as any state, so the observed set is the full state set.
- Inapplicable data (`-`) arise when a character cannot logically exist in a taxon (for example, tail color when there is no tail). Standard implementations treat inapplicable entries as missing, which can produce spurious extra steps. Algorithms that handle inapplicable data explicitly exist in some software.

#### Polarity

Character polarity (which state is ancestral) can be determined by outgroup comparison. Fitch and Sankoff parsimony with symmetric costs do not require polarity to compute tree length, since length is independent of root placement. Rooting is applied afterward.

### Parsimony-Informative Characters

A character contributes to choosing among topologies only if it is **parsimony-informative**: at least two different states each occur in at least two taxa.

- **Constant** characters (one state) require zero steps on every tree.
- **Singleton** (autapomorphic) characters, with a state present in only one taxon, require the same number of steps on every tree.
- Only informative characters can change the relative lengths of trees.

Four-taxon example: a binary pattern such as 0011 is informative, while 1000 and 0000 are not.

### Models of Character Change

| Model | Cost rules | Typical use |
| --- | --- | --- |
| **Fitch** (unordered) | Any change costs 1 and is reversible | Nucleotides, unordered morphological states |
| **Wagner** (ordered) | Changes between adjacent states cost 1, and reversals are allowed | Ordered morphological series |
| **Camin–Sokal** | $0 \to 1$ allowed but $1 \to 0$ forbidden | Irreversible characters |
| **Dollo** | A derived state can arise only once, but can be lost multiple times | Complex characters, gene or retroposon presence/absence |
| **Sankoff** (generalized) | Arbitrary cost matrix $c(a,b)$ | Transition/transversion weighting, amino acid matrices |

### Tree Space

The number of distinct bifurcating tree topologies grows super-exponentially with the number of taxa.

For unrooted trees:

$$N_{\text{unrooted}}(n) = (2n-5)!! = \frac{(2n-4)!}{2^{\,n-2}\,(n-2)!}$$

For rooted trees:

$$N_{\text{rooted}}(n) = (2n-3)!! = \frac{(2n-2)!}{2^{\,n-1}\,(n-1)!}$$

| Taxa ($n$) | Unrooted topologies | Rooted topologies |
| --- | --- | --- |
| 4 | 3 | 15 |
| 5 | 15 | 105 |
| 6 | 105 | 945 |
| 7 | 945 | 10,395 |
| 8 | 10,395 | 135,135 |
| 10 | 2,027,025 | 34,459,425 |
| 20 | ≈ $2.2 \times 10^{20}$ | ≈ $8.2 \times 10^{21}$ |

This growth explains why exhaustive search is practical only for small datasets (roughly up to 10 to 12 taxa), and why heuristic search is the norm.

### Scoring a Fixed Tree (the Small Parsimony Problem)

Given a topology and a character matrix, computing the minimum number of changes is the **small parsimony problem**. It is solvable in polynomial time.

#### Fitch Algorithm (Unordered, Unit Costs)

For each character independently, on a rooted binary tree:

1. **Post-order (tips to root) pass.**
   - Each leaf receives the set containing its observed state.
   - For an internal node with child sets $S_L$ and $S_R$:

$$S_v = \begin{cases} S_L \cap S_R & \text{if } S_L \cap S_R \neq \emptyset \\ S_L \cup S_R & \text{otherwise (and add 1 to the length)} \end{cases}$$

2. **Pre-order (root to tips) pass.** This assigns one possible ancestral state per node.
   - Choose any state from the root set.
   - For each child, if the parent's assigned state is in the child's set, use it. Otherwise, choose any state from the child's set.

The pre-order pass yields one most parsimonious reconstruction (MPR). The set of all MPRs requires additional rules.

Complexity is $O(nm)$ per tree for $n$ taxa and $m$ characters, which makes evaluating many candidate trees fast.

#### Sankoff Algorithm (Arbitrary Cost Matrix)

For a node $v$ with children $l$ and $r$, let $S_v(s)$ be the minimum cost of the subtree under $v$ if $v$ has state $s$.

$$S_v(s) = \min_{a}\big[c(s,a) + S_l(a)\big] + \min_{b}\big[c(s,b) + S_r(b)\big]$$

- Leaves are initialized so that $S_v(s) = 0$ if $s$ is the observed state and $\infty$ otherwise.
- The tree length for the character is $\min_s S_{\text{root}}(s)$.
- Complexity is $O(n\,m\,k^2)$ for $k$ states.
- With asymmetric cost matrices (as in Camin–Sokal or Dollo-like costs), root placement affects the length.

### Worked Example: Four Taxa

Consider four taxa (A, B, C, D) and six binary characters.

| Taxon | Ch1 | Ch2 | Ch3 | Ch4 | Ch5 | Ch6 |
| --- | --- | --- | --- | --- | --- | --- |
| A | 0 | 0 | 0 | 1 | 0 | 0 |
| B | 0 | 0 | 1 | 0 | 0 | 1 |
| C | 1 | 1 | 0 | 0 | 0 | 1 |
| D | 1 | 1 | 1 | 0 | 0 | 0 |

**Classification of characters**

- Ch1 and Ch2 (pattern AB|CD): informative.
- Ch3 (AC|BD): informative.
- Ch4 (singleton in A): uninformative.
- Ch5 (constant): uninformative.
- Ch6 (AD|BC): informative.

**Three possible unrooted topologies**

- $T_1 = ((A,B),(C,D))$
- $T_2 = ((A,C),(B,D))$
- $T_3 = ((A,D),(B,C))$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" role="img" font-family="sans-serif" font-size="14">
<title>Three unrooted topologies for four taxa with parsimony lengths (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Candidate Topologies and Parsimony Lengths (svg_diagram)</text>
<g stroke="currentColor" stroke-width="3" fill="none" stroke-linecap="round">
<line x1="80" y1="120" x2="160" y2="120" />
<line x1="80" y1="120" x2="40" y2="80" />
<line x1="80" y1="120" x2="40" y2="160" />
<line x1="160" y1="120" x2="200" y2="80" />
<line x1="160" y1="120" x2="200" y2="160" />
</g>
<g fill="currentColor">
<text x="32" y="84" text-anchor="end">A</text>
<text x="32" y="168" text-anchor="end">B</text>
<text x="208" y="84" text-anchor="start">C</text>
<text x="208" y="168" text-anchor="start">D</text>
<text x="120" y="205" text-anchor="middle">((A,B),(C,D))</text>
<text x="120" y="227" text-anchor="middle" font-weight="bold">T1: Length = 7 (MP)</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" stroke-linecap="round">
<line x1="320" y1="120" x2="400" y2="120" />
<line x1="320" y1="120" x2="280" y2="80" />
<line x1="320" y1="120" x2="280" y2="160" />
<line x1="400" y1="120" x2="440" y2="80" />
<line x1="400" y1="120" x2="440" y2="160" />
</g>
<g fill="currentColor">
<text x="272" y="84" text-anchor="end">A</text>
<text x="272" y="168" text-anchor="end">C</text>
<text x="448" y="84" text-anchor="start">B</text>
<text x="448" y="168" text-anchor="start">D</text>
<text x="360" y="205" text-anchor="middle">((A,C),(B,D))</text>
<text x="360" y="227" text-anchor="middle">T2: Length = 8</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" stroke-linecap="round">
<line x1="560" y1="120" x2="640" y2="120" />
<line x1="560" y1="120" x2="520" y2="80" />
<line x1="560" y1="120" x2="520" y2="160" />
<line x1="640" y1="120" x2="680" y2="80" />
<line x1="640" y1="120" x2="680" y2="160" />
</g>
<g fill="currentColor">
<text x="512" y="84" text-anchor="end">A</text>
<text x="512" y="168" text-anchor="end">D</text>
<text x="688" y="84" text-anchor="start">B</text>
<text x="688" y="168" text-anchor="start">C</text>
<text x="600" y="205" text-anchor="middle">((A,D),(B,C))</text>
<text x="600" y="227" text-anchor="middle">T3: Length = 8</text>
</g>
</svg>

**Fitch scoring on $T_1$**

| Char | States (A,B,C,D) | Set at node (A,B) | Set at node (C,D) | Root set | Steps |
| --- | --- | --- | --- | --- | --- |
| 1 | 0,0,1,1 | {0} | {1} | {0,1} | 1 |
| 2 | 0,0,1,1 | {0} | {1} | {0,1} | 1 |
| 3 | 0,1,0,1 | {0,1} | {0,1} | {0,1} | 2 |
| 4 | 1,0,0,0 | {0,1} | {0} | {0} | 1 |
| 5 | 0,0,0,0 | {0} | {0} | {0} | 0 |
| 6 | 0,1,1,0 | {0,1} | {0,1} | {0,1} | 2 |
| **Total** |  |  |  |  | **7** |

**Per-character lengths on all three trees**

| Char | Pattern | $T_1$ | $T_2$ | $T_3$ |
| --- | --- | --- | --- | --- |
| 1 | 0011 | 1 | 2 | 2 |
| 2 | 0011 | 1 | 2 | 2 |
| 3 | 0101 | 2 | 1 | 2 |
| 4 | 1000 | 1 | 1 | 1 |
| 5 | 0000 | 0 | 0 | 0 |
| 6 | 0110 | 2 | 2 | 1 |
| **Total** |  | **7** | **8** | **8** |

$T_1$ is the single most parsimonious tree. Ch1 and Ch2 support the AB|CD split, and each of the other informative characters (Ch3 and Ch6) supports a different alternative.

### Workflow of a Parsimony Analysis

```mermaid
flowchart TD
    A["Select taxa and outgroup"] --> B["Assess primary homology: alignment or character coding"]
    B --> C["Build character matrix"]
    C --> D["Choose character model: Fitch, Wagner, Camin-Sokal, Dollo, Sankoff"]
    D --> E["Choose weighting scheme: equal, successive, implied"]
    E --> F["Tree search: exact or heuristic"]
    F --> G{"More than one MPT?"}
    G -- "Yes" --> H["Consensus: strict or majority-rule"]
    G -- "No" --> I["Single MPT"]
    H --> J["Support: bootstrap, jackknife, Bremer"]
    I --> J
    J --> K["Homoplasy metrics: CI, RI, RC"]
    K --> L["Character optimization: ACCTRAN or DELTRAN"]
    L --> M["Interpretation and reporting"]
```

### Tree Search Strategies (the Large Parsimony Problem)

Finding the best topology is the **large parsimony problem**. It is NP-hard, so no known algorithm guarantees an optimum in polynomial time for arbitrary data.

#### Exact Methods

- **Exhaustive search:** score every topology (feasible only for small $n$).
- **Branch-and-bound** (Hendy and Penny): build trees by stepwise addition, and prune any partial tree whose length already exceeds an upper bound (a known tree length). It guarantees the optimum and is feasible up to roughly 20 taxa depending on data structure (this range depends on the dataset's homoplasy and is only a rough guide).

#### Heuristic Methods

**Starting trees**

- **Stepwise addition**: add taxa one at a time at the position minimizing length.
- **Random addition sequence (RAS)**: randomize taxon order, repeated over many replicates to explore different starting points.
- **Distance-based (for example, neighbor-joining)**: a quick start.

**Branch-swapping rearrangements**

| Operation | Description | Neighborhood size |
| --- | --- | --- |
| **NNI** (nearest-neighbor interchange) | Swap subtrees around an internal branch | Smallest |
| **SPR** (subtree pruning and regrafting) | Prune a subtree and regraft elsewhere | Intermediate |
| **TBR** (tree bisection and reconnection) | Cut the tree into two parts and reconnect at any pair of branches | Largest |

**Escaping local optima**

- **Parsimony ratchet** (Nixon): reweight a random subset of characters, search, then return to original weights and repeat.
- **Tree drifting:** accept suboptimal trees probabilistically during search.
- **Sectorial search:** analyze subregions of the tree and re-insert improved sectors.
- **Tree fusing:** exchange subtrees between independently found trees to produce better ones.

**Tree islands.** Equally parsimonious trees often cluster into "islands" connected by branch swapping, with different islands separated by suboptimal trees. Multiple random-addition replicates help detect several islands.

### Interpreting Multiple Most Parsimonious Trees

#### Consensus Trees

- **Strict consensus:** includes only clades present in all MPTs. Conflicting parts collapse into polytomies.
- **Majority-rule consensus:** includes clades present in more than 50% of the trees.
- **Adams consensus:** summarizes the relative positions of taxa without requiring identical clades. It is less commonly used.

**Example**

- MPT 1 (rooted): $(((A,B),C),D)$
- MPT 2 (rooted): $(((A,B),D),C)$
- Strict consensus: $((A,B),C,D)$, with the C/D relationship left unresolved.

### Measures of Fit and Homoplasy

Let $s$ be the observed tree length, $m$ the sum of minimum possible changes over all characters (each character needs at least one fewer step than its number of states), and $g$ the sum of the maximum steps each character could require (the length on a maximally uninformative star-like topology).

$$\text{CI} = \frac{m}{s} \qquad \text{HI} = 1 - \text{CI}$$



$$\text{RI} = \frac{g - s}{g - m} \qquad \text{RC} = \text{CI} \times \text{RI}$$

**Worked values for $T_1$ in the example**

- $m = 5$ (five variable characters, each needing at least one step)
- $s = 7$
- $g = 9$ (maximum steps: 2, 2, 2, 1, 0, 2)

$$\text{CI} = \frac{5}{7} \approx 0.714$$



$$\text{RI} = \frac{9-7}{9-5} = 0.5$$



$$\text{RC} \approx 0.357$$

**Cautions**

- CI tends to decrease as the number of taxa increases, so it is not comparable across datasets of different sizes.
- RI is less sensitive to taxon number but still depends on dataset structure.
- Low CI means more homoplasy but does not by itself invalidate a tree.

### Measures of Branch Support

#### Bootstrap

Resample characters with replacement to form pseudoreplicate matrices of the same size, infer an MP tree (or trees) for each, and record the percentage of replicates that contain each clade. Bootstrap proportions measure the stability of a grouping under resampling of the data. They are not direct probabilities that a clade is true.

#### Jackknife

Delete a fixed proportion of characters (commonly about 37%) without replacement, then analyze the reduced matrices and tally clade frequencies.

#### Bremer Support (Decay Index)

$$B(\text{clade}) = L_{\text{best tree lacking clade}} - L_{\text{MP}}$$

Bremer support is the number of extra steps needed to lose a clade from the set of retained trees.

**Example.** In the four-taxon dataset, the best tree not containing the split AB|CD has length 8, so the Bremer support for that split is $8 - 7 = 1$.

### Character Weighting

| Scheme | Description |
| --- | --- |
| **Equal weighting** | All characters and change types count equally. |
| **A priori weighting** | Weight by known properties, for example transversions > transitions, or by codon position. |
| **Successive approximations (Farris)** | Analyze, compute each character's fit (for example RC), reweight, and repeat until stable. |
| **Implied weighting (Goloboff)** | Down-weights characters that show more homoplasy during the search itself. |

**Implied weighting.** For character $j$ with $e_j$ extra steps (observed minus minimum), the fit is:

$$f_j = \frac{k}{k + e_j}$$

The search maximizes the summed fit $\sum_j f_j$. The concavity constant $k$ controls how strongly homoplasy is penalized.

### Ancestral State Reconstruction and Optimization

When several most parsimonious reconstructions exist at a node, the choice of optimization determines where changes are placed:

- **ACCTRAN** (accelerated transformation): pushes changes toward the root, favoring early gains and later parallelism or reversal.
- **DELTRAN** (delayed transformation): pushes changes toward the tips, favoring independent origins over reversals.

Branch lengths in an MP tree are usually expressed as the number of inferred steps (with averaging or optimization-dependent rules for ambiguous cases). They tend to underestimate true change along long branches because multiple substitutions at the same site are not counted.

### Limitations and Statistical Properties

#### Long-Branch Attraction (Felsenstein Zone)

When two non-sister lineages have long branches (many changes) and the other branches are short, parallel changes on the long branches can create more shared-state sites than the true internal signal provides. A rough heuristic: parallel-change sites supporting the wrong grouping scale with the square of the long-branch change probability, while true signal scales with the (small) probability of change on the short internal branch. As the number of sites increases, the wrong tree becomes ever more strongly supported. This makes MP statistically inconsistent in the Felsenstein zone.

**Mitigations**

- Add taxa that break up long branches.
- Remove or reduce fast-evolving characters or taxa, where defensible.
- Use implied weighting.
- Compare with model-based methods (maximum likelihood, Bayesian inference).

#### Other Limitations

- It does not model unequal rates among sites, among lineages, or among substitution types, unless weights are imposed.
- Saturation (multiple hits) causes underestimation of true change.
- Inapplicable and missing data can create artifacts.
- Search is heuristic for realistic datasets, so the global optimum is not guaranteed.

#### Relationship to Maximum Likelihood

Under the "no common mechanism" model, in which each site has its own independent set of branch-specific parameters, the maximum likelihood tree coincides with the maximum parsimony tree (Tuffley and Steel, 1997). Parsimony can therefore be viewed as a likelihood method under a very parameter-rich model. Whether that model is biologically reasonable is a matter of debate.

### Comparison with Other Phylogenetic Methods

| Aspect | Maximum Parsimony | Distance Methods (NJ, UPGMA) | Maximum Likelihood | Bayesian Inference |
| --- | --- | --- | --- | --- |
| Input | Character matrix | Pairwise distance matrix | Character matrix | Character matrix |
| Explicit evolutionary model | No | Via distance correction | Yes | Yes |
| Optimality criterion | Minimum steps | Minimum evolution / clustering rule | Maximum likelihood | Posterior probability |
| Handles morphology | Yes (native) | Indirectly | Yes (Mk model) | Yes (Mk model) |
| Speed | Fast per tree, hard search | Very fast | Slow | Slowest |
| Typical weakness | Long-branch attraction | Information loss from distances | Model misspecification | Prior and convergence sensitivity |

### Implementation Examples

#### Pure Python: Fitch Parsimony and Informative Sites

```python
from typing import Dict, Tuple, Union

Tree = Union[str, Tuple["Tree", "Tree"]]

def fitch_length(tree: Tree, states: Dict[str, str]) -> int:
    """Fitch length of one character on a rooted binary tree."""
    def post_order(node):
        if isinstance(node, str):
            return {states[node]}, 0
        left, right = node
        s_l, c_l = post_order(left)
        s_r, c_r = post_order(right)
        inter = s_l & s_r
        if inter:
            return inter, c_l + c_r
        return s_l | s_r, c_l + c_r + 1
    return post_order(tree)[1]

def tree_length(tree: Tree, matrix: Dict[str, str]) -> int:
    n_sites = len(next(iter(matrix.values())))
    total = 0
    for i in range(n_sites):
        states = {taxon: seq[i] for taxon, seq in matrix.items()}
        total += fitch_length(tree, states)
    return total

def is_informative(column) -> bool:
    counts = {}
    for s in column:
        counts[s] = counts.get(s, 0) + 1
    return sum(1 for c in counts.values() if c >= 2) >= 2

matrix = {
    "A": "000100",
    "B": "001001",
    "C": "110001",
    "D": "111000",
}

candidates = {
    "T1": (("A", "B"), ("C", "D")),
    "T2": (("A", "C"), ("B", "D")),
    "T3": (("A", "D"), ("B", "C")),
}

for name, tree in candidates.items():
    print(f"{name}: {tree_length(tree, matrix)}")

n_sites = len(matrix["A"])
informative = [i + 1 for i in range(n_sites)
               if is_informative([matrix[t][i] for t in matrix])]
print("Informative sites (1-based):", informative)
```

**Output**



```
T1: 7
T2: 8
T3: 8
Informative sites (1-based): [1, 2, 3, 6]
```

#### Pure Python: Sankoff with Weighted Transitions and Transversions

```python
INF = float("inf")
STATES = "ACGT"

def cost(a, b):
    if a == b:
        return 0
    if {a, b} in ({"A", "G"}, {"C", "T"}):  # transition
        return 1
    return 2                                  # transversion

def sankoff(node, obs):
    if isinstance(node, str):
        return {s: (0 if s == obs[node] else INF) for s in STATES}
    left, right = node
    sl, sr = sankoff(left, obs), sankoff(right, obs)
    return {
        s: min(cost(s, a) + sl[a] for a in STATES)
         + min(cost(s, b) + sr[b] for b in STATES)
        for s in STATES
    }

tree = (("W", "X"), ("Y", "Z"))
obs = {"W": "A", "X": "G", "Y": "C", "Z": "T"}
root_vec = sankoff(tree, obs)
print(root_vec)
print("Length:", min(root_vec.values()))
```

**Output**



```
{'A': 4, 'C': 4, 'G': 4, 'T': 4}
Length: 4
```

The length of 4 reflects one transition between W and X (cost 1), one transition between Y and Z (cost 1), and one transversion joining the purine pair to the pyrimidine pair (cost 2).

#### Biopython

```python
from Bio import AlignIO, Phylo
from Bio.Phylo.TreeConstruction import (
    ParsimonyScorer, NNITreeSearcher, ParsimonyTreeConstructor
)

aln = AlignIO.read("alignment.phy", "phylip")

scorer = ParsimonyScorer()                 # Fitch by default
searcher = NNITreeSearcher(scorer)         # NNI branch swapping

# If no starting tree is supplied, the constructor builds one internally.
constructor = ParsimonyTreeConstructor(searcher)
pars_tree = constructor.build_tree(aln)

print("Parsimony score:", scorer.get_score(pars_tree, aln))
Phylo.draw_ascii(pars_tree)
```

Behavior (the starting tree, search results, and scores) may vary by Biopython version and input data. Biopython's searcher uses only NNI, which can be trapped in local optima.

#### R (phangorn)

```r
library(phangorn)
library(ape)

dat <- read.phyDat("alignment.fasta", format = "fasta", type = "DNA")

start <- NJ(dist.hamming(dat))
parsimony(start, dat)                      # Fitch parsimony score

best <- optim.parsimony(start, dat, method = "fitch", rearrangements = "SPR")

# Parsimony ratchet, returning all trees found
mpt <- pratchet(dat, minit = 100, all = TRUE, trace = 0)
strict <- consensus(mpt, p = 1)

# Branch lengths, homoplasy indices
best <- acctran(best, dat)
CI(best, dat)
RI(best, dat)

# Bootstrap support
bs <- bootstrap.phyDat(dat, function(x) pratchet(x, trace = 0), bs = 100)
plotBS(midpoint(best), bs, type = "phylogram")
```

Function arguments may differ across phangorn versions, so consult the installed version's documentation.

#### PAUP* Command Block



```
begin paup;
    set criterion=parsimony;
    hsearch addseq=random nreps=100 swap=tbr;
    contree all / strict=yes majrule=yes;
    bootstrap nreps=1000 search=heuristic;
end;
```

For small datasets, `bandb;` runs an exact branch-and-bound search.

#### TNT Command Sketch



```
mxram 500;
hold 10000;
xmult = level 5;
nelsen *;
```

TNT command syntax and options vary by version, so use the built-in help for the exact parameters (including resampling and Bremer support commands).

#### PHYLIP Programs

- `dnapars`: parsimony for DNA sequences.
- `pars`: parsimony for discrete characters with multistate coding.
- `mix`, `move`: Wagner and Camin–Sokal parsimony, with an interactive tree mover.
- `dollop`, `dolpenny`: Dollo parsimony.
- `penny`, `dnapenny`: branch-and-bound searches.

### Best Practices

- Document homology decisions (alignment method, character definitions) before running the search.
- Use many random-addition replicates (or a ratchet) and report the number of MPTs and whether islands were found.
- Report the search strategy, weighting scheme, character treatment (ordered or unordered), and treatment of gaps and missing data.
- Report support values (bootstrap or jackknife and Bremer) alongside the consensus tree.
- Compare parsimony results with model-based analyses, especially when long branches are suspected.
- Consider an outgroup that is close enough to polarize characters but not so distant that it introduces long-branch artifacts.
- Examine character-state optimization to see which characters support each clade, rather than trusting the topology alone.

### Common Pitfalls

- Treating the strict consensus as one of the MPTs (it may be longer than every MPT).
- Treating bootstrap percentages as probabilities that a clade is correct.
- Ignoring long branches and attributing a strongly supported grouping to true relationship.
- Running a single search replicate on a large dataset and trusting the result.
- Comparing CI values between datasets with different taxon counts.
- Coding the same underlying feature as multiple characters, which artificially inflates its weight.
- Treating inapplicable states as true states without considering the consequences.

### Applications in Biology

- **Morphological phylogenetics and paleontology:** fossil taxa have only morphological data, and parsimony remains a standard method for it.
- **Molecular systematics:** nucleotide, amino acid, and indel characters, particularly when datasets are modest and rates are relatively homogeneous.
- **Rare genomic changes:** retrotransposon insertions, gene order rearrangements, and gene presence/absence, often with Dollo-type or irreversible models.
- **Ancestral state reconstruction:** inferring ancestral traits such as habitat, diet, or life-history strategies.
- **Biogeography and cophylogeny:** event-based parsimony (for example, dispersal-vicariance analysis and host–parasite reconciliation) minimizes inferred events such as dispersals or cospeciation failures.
- **Gene tree–species tree reconciliation:** minimizes duplication and loss events.
- **Viral and tumor evolution:** parsimony-based lineage reconstruction from mutations, especially where model assumptions are hard to justify. Suitability depends on mutation rate and sampling.

**Conclusion**

Maximum Parsimony is a conceptually transparent, fast-to-score method for phylogenetic inference, grounded in minimizing total evolutionary change. Its strengths are its explicit connection to Hennigian character analysis and its natural fit for morphological and rare-genomic data. Its weaknesses are the NP-hard search problem and susceptibility to long-branch attraction and saturation. Rigorous use pairs thorough heuristic searching, explicit support assessment, and comparison with model-based approaches.

**Related Topics**

- Cladistics and Hennigian Argumentation
- Fitch and Sankoff Algorithms (Small Parsimony)
- Tree Search Heuristics (NNI, SPR, TBR, Ratchet)
- Consensus Trees and Supertrees
- Bootstrap, Jackknife, and Bremer Support
- Homoplasy, CI, and RI
- Long-Branch Attraction and Phylogenetic Inconsistency
- Maximum Likelihood Phylogenetics
- Bayesian Phylogenetic Inference
- Distance-Based Methods (Neighbor-Joining, UPGMA)
- Ancestral State Reconstruction
- Total-Evidence Dating and Morphological Clock Models
- Dollo Parsimony and Rare Genomic Changes
- Event-Based Biogeography and Cophylogeny