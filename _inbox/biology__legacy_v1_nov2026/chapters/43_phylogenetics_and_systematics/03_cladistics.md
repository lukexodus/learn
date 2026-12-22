## Cladistics

<syllabot_broad_topic/>

### Overview and Scope

**Cladistics** (phylogenetic systematics) is a method of biological classification and phylogenetic inference that groups organisms by **recency of common ancestry**, as evidenced by **shared derived characters**. It was formalized by the German entomologist Willi Hennig (*Grundzüge einer Theorie der phylogenetischen Systematik*, 1950; English revision *Phylogenetic Systematics*, 1966). The name comes from the Greek *klados* ("branch").

The central output of a cladistic analysis is a **cladogram**: a branching diagram representing a hypothesis of relationships among taxa. The central unit of classification is the **clade**, also called a **monophyletic group**: an ancestor and all of its descendants.

**Key Points**

- Cladistics asks one question: which taxa share a more recent common ancestor with each other than with any other taxon?
- Only **shared derived characters (synapomorphies)** are informative for grouping. Shared ancestral characters are not.
- A cladogram is a hypothesis about branching order. In its basic form, branch lengths carry no information about time or amount of change.
- Cladistic principles underlie most modern systematics, including parsimony, likelihood, and Bayesian approaches, which differ in the optimality criterion but share the requirement that groups be clades.

### Historical Context and Alternatives

| Approach | Grouping criterion | Relation to cladistics |
| --- | --- | --- |
| Phenetics (numerical taxonomy) | Overall similarity | Ignores whether similarity is ancestral or derived, so it can group by retained ancestral traits or convergence |
| Evolutionary systematics | Branching pattern plus degree of divergence | Accepts some paraphyletic groups as "grades" |
| Cladistics | Recency of common ancestry (branching order) | Accepts only monophyletic groups as formal taxa |
| Model-based phylogenetics | Statistical fit of an evolutionary model | Uses the same clade logic, with explicit models of change |

Hennig's key insights were that relationship means **genealogical** relationship, that relationships are best recovered from derived character states shared by taxa, and that classification should mirror the branching sequence. His work became widely known in the English-speaking world in the late 1960s and 1970s, and the "cladistic revolution" followed.

### Core Terminology

#### Character and Character State

A **character** is an observable, heritable attribute that can vary among taxa (for example, "presence of vertebral column" or the nucleotide at an aligned site). A **character state** is one of the alternative conditions of that character (for example, absent versus present, or A, C, G, T).

#### Ancestral and Derived States

- A **plesiomorphy** is an ancestral (primitive) character state relative to the group under study.
- An **apomorphy** is a derived (novel) character state.

These terms are **relative to a reference group**. A trait can be apomorphic at one level of the tree and plesiomorphic at another. Hair is derived for mammals relative to other vertebrates, but it is ancestral within mammals, where its presence cannot distinguish one mammal group from another.

#### The Informative Categories

| Term | Definition | Grouping value |
| --- | --- | --- |
| Synapomorphy | A derived state shared by two or more taxa and inherited from their most recent common ancestor | Informative: supports a clade |
| Symplesiomorphy | An ancestral state shared by taxa | Not informative for grouping: retained from deeper ancestors |
| Autapomorphy | A derived state unique to a single taxon | Not informative for grouping within the sampled set, though useful for diagnosing that taxon |
| Homoplasy | Similarity not due to inheritance from a common ancestor: convergence, parallelism, or reversal | Misleading if treated as homology |

#### Homology and Homoplasy

**Homology** is similarity due to inheritance from a common ancestor. **Homoplasy** is similarity that arose independently. Types include:

- **Convergence**: independent evolution of similar states in lineages that do not share them by descent (for example, wings of bats and birds as flight organs, or streamlined bodies in sharks and dolphins).
- **Parallelism**: independent evolution of the same change in related lineages, often via similar developmental routes.
- **Reversal**: a return to an ancestral state, which can mimic the absence of the derived trait.

Homology is a hypothesis tested by criteria such as similarity in position, structure, and developmental origin, and by congruence with other characters (Remane's criteria; Patterson's tests of similarity, conjunction, and congruence).

#### Clades, Grades, and Group Types

- **Monophyletic group (clade)**: contains an ancestor and **all** its descendants.
- **Paraphyletic group**: contains an ancestor and **some**, not all, descendants (for example, traditional "reptiles" excluding birds, or "fishes" excluding tetrapods).
- **Polyphyletic group**: contains members derived from separate ancestors, and does not include their most recent common ancestor (for example, "warm-blooded vertebrates" uniting birds and mammals, or "flying vertebrates").

#### Trees and Tree Parts

| Term | Meaning |
| --- | --- |
| Cladogram | Branching diagram of hypothesized relationships. Branch lengths are not meaningful in the basic form |
| Phylogram | Tree with branch lengths proportional to amount of change |
| Chronogram (time tree) | Tree with branch lengths proportional to time |
| Node | A branching point, representing a hypothetical ancestor |
| Branch (edge) | A line connecting nodes or a node and a tip |
| Tip (terminal) | An observed taxon at the end of a branch |
| Root | The most basal node of a rooted tree |
| Sister group (sister taxa) | The two taxa descended directly from a common node |
| Polytomy | A node with more than two descendant branches, reflecting unresolved (soft) or simultaneous (hard) divergence |
| Ingroup | The set of taxa of primary interest |
| Outgroup | A taxon or taxa outside the ingroup, used to root the tree and polarize characters |
| Crown group | The most recent common ancestor of living members of a clade and all its descendants |
| Stem group | Extinct lineages more closely related to a crown group than to any other crown group |

### Logic of Cladistic Inference

#### Why Only Synapomorphies Group Taxa

Suppose a vertebrate ancestor had a backbone. All its descendants inherit it, so having a backbone cannot tell mammals and lizards apart from each other, but it separates vertebrates from non-vertebrates. Characters that arose at a node and were inherited by all descendants of that node mark the clade defined by that node. A derived trait that evolved once in the common ancestor of a group is evidence that the group is a clade.

#### Character Polarization

**Polarization** is deciding which state is ancestral and which is derived. Methods:

1. **Outgroup comparison** (the standard approach): the state found in the outgroup(s) is inferred to be ancestral for the ingroup. Using several outgroups improves reliability.
2. **Ontogenetic criterion**: earlier developmental states may be ancestral (von Baer-style arguments), though this is less reliable and has many exceptions.
3. **Stratigraphic (fossil) evidence**: older fossils may show ancestral states, though incomplete records limit this.
4. **Rooting after the analysis**: unrooted analyses can be rooted later, for example with an outgroup, a molecular clock, or midpoint rooting (the latter assumes similar rates and can be misleading).

The outgroup method assumes the outgroup is outside the ingroup and that its states are representative of the ancestral condition. Distant outgroups can introduce long-branch problems in molecular data.

#### Parsimony

**Maximum parsimony** chooses the tree that requires the fewest character-state changes to explain the data. This minimizes the number of homoplasies that must be invoked. For a tree $T$ and $C$ characters, the **tree length** is:

$$L(T) = \sum_{c=1}^{C} \ell_c(T)$$

where $\ell_c(T)$ is the minimum number of state changes needed for character $c$ on $T$. Each character's minimum count comes from an optimization algorithm. The parsimony justification is usually framed in terms of Ockham's razor, and more formally as minimizing ad hoc auxiliary hypotheses of homoplasy (Farris, Kluge, Hennig).

Descriptive indices of fit:

| Index | Formula | Interpretation |
| --- | --- | --- |
| Consistency index (CI) | $CI = \dfrac{m}{s}$ | $m$ = minimum possible steps on any tree, $s$ = observed steps. $CI = 1$ means no homoplasy |
| Retention index (RI) | $RI = \dfrac{g - s}{g - m}$ | $g$ = maximum possible steps. Measures the fraction of apparent similarity retained as synapomorphy |
| Rescaled consistency index (RC) | $RC = CI \times RI$ | Combines the two |

The CI declines as the number of taxa increases, so it should not be compared directly among data sets of different size. The index values are descriptive and are not statistical tests.

### Parsimony Algorithms

#### Fitch Algorithm (Unordered Characters)

The **Fitch algorithm** counts the minimum steps for an unordered character on a rooted binary tree with a two-pass procedure.

1. **Bottom-up pass**: for each internal node, take the **intersection** of the state sets of its two children. If the intersection is empty, take the **union** and add one step.
2. **Top-down pass**: assign actual states from the root downward, preferring the state of the parent when it is in the node's set.

Fitch is a standard approach for unordered, equally weighted characters. Other algorithms (Wagner for ordered, Sankoff for weighted) handle different cost models.

**Example**

Four taxa with a single binary character (0 or 1) on the tree ((A,B),(C,D)):

| Taxon | State |
| --- | --- |
| A | 0 |
| B | 0 |
| C | 1 |
| D | 1 |

- Node (A,B): $\{0\} \cap \{0\} = \{0\}$, no step.
- Node (C,D): $\{1\} \cap \{1\} = \{1\}$, no step.
- Root: $\{0\} \cap \{1\} = \emptyset$, so take the union $\{0,1\}$ and add **1 step**.

Tree length for this character is 1. For the alternative tree ((A,C),(B,D)), each pair has a conflict, giving 2 steps, so the first tree is preferred.

#### Tree Search

The number of possible rooted binary trees for $n$ taxa is:

$$N_{\text{rooted}}(n) = \frac{(2n-3)!}{2^{\,n-2}(n-2)!}$$

and for unrooted binary trees it is $(2n-5)!!$ (double factorial). The count grows explosively: 15 rooted trees for 4 taxa, 105 for 5 taxa, 945 for 6, and about $2.2 \times 10^{20}$ for 20 taxa. This makes exhaustive search impractical beyond small data sets, and parsimony is NP-hard in general.

| Method | Guarantee | Typical use |
| --- | --- | --- |
| Exhaustive search | Optimal | Up to roughly 10 taxa |
| Branch and bound | Optimal | Up to roughly 20–25 taxa, depending on data |
| Heuristic search (stepwise addition plus branch swapping: NNI, SPR, TBR) | No guarantee, can become trapped in local optima | Larger data sets |
| Ratchet, tree drifting, tree fusing, sectorial searches | No guarantee, aids escape from local optima | Large data sets |

**Branch swapping** rearranges a tree: **NNI** (nearest-neighbor interchange), **SPR** (subtree pruning and regrafting), and **TBR** (tree bisection and reconnection), in increasing order of the number of rearrangements explored.

### Worked Example: Building a Cladogram

#### Character Matrix

**Example**

An outgroup (lamprey) and four ingroup taxa, coded with 0 = ancestral and 1 = derived:

| Taxon | Jaws | Lungs or lung-derived structures | Four limbs | Amniotic egg | Hair |
| --- | --- | --- | --- | --- | --- |
| Lamprey (outgroup) | 0 | 0 | 0 | 0 | 0 |
| Shark | 1 | 0 | 0 | 0 | 0 |
| Salamander | 1 | 1 | 1 | 0 | 0 |
| Lizard | 1 | 1 | 1 | 1 | 0 |
| Mouse | 1 | 1 | 1 | 1 | 1 |

Notes: Sharks lack lungs, and the matrix treats lungs as present in the common ancestor of the bony vertebrates in this simplified example. Real analyses use many more characters and care in coding homologous states.

#### Reading the Matrix

| Character | Taxa sharing the derived state | Interpretation |
| --- | --- | --- |
| Jaws | Shark, Salamander, Lizard, Mouse | Synapomorphy of jawed vertebrates |
| Lungs | Salamander, Lizard, Mouse | Synapomorphy of this subset |
| Four limbs | Salamander, Lizard, Mouse | Synapomorphy of tetrapods |
| Amniotic egg | Lizard, Mouse | Synapomorphy of amniotes |
| Hair | Mouse only | Autapomorphy of Mouse in this matrix, and uninformative for grouping |

The characters are nested without conflict, so the most parsimonious cladogram is fully resolved:

```mermaid
flowchart LR
    Root["Root"] --> Lamprey["Lamprey (outgroup)"]
    Root --> N1["Jaws"]
    N1 --> Shark["Shark"]
    N1 --> N2["Lungs and four limbs"]
    N2 --> Salamander["Salamander"]
    N2 --> N3["Amniotic egg"]
    N3 --> Lizard["Lizard"]
    N3 --> Mouse["Mouse (hair)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="clad-title">
<title id="clad-title">Cladogram with Synapomorphies (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cladogram with Synapomorphies (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="3" fill="none" stroke-linecap="round">
<line x1="30" y1="170" x2="70" y2="170" />
<line x1="70" y1="80" x2="70" y2="260" />
<line x1="70" y1="80" x2="360" y2="80" />
<line x1="70" y1="260" x2="130" y2="260" />
<line x1="130" y1="215" x2="130" y2="305" />
<line x1="130" y1="215" x2="360" y2="215" />
<line x1="130" y1="305" x2="200" y2="305" />
<line x1="200" y1="275" x2="200" y2="335" />
<line x1="200" y1="275" x2="360" y2="275" />
</g>
<g stroke="#555555" stroke-width="2">
<line x1="100" y1="248" x2="100" y2="272" />
<line x1="165" y1="293" x2="165" y2="317" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="370" y="85">Lamprey (outgroup)</text>
<text x="370" y="220">Shark</text>
<text x="370" y="280">Salamander</text>
</g>
<text x="30" y="160" font-family="Arial, sans-serif" font-size="12" fill="#333333">Root</text>
<text x="80" y="306" font-family="Arial, sans-serif" font-size="11" fill="#333333">(partial view)</text>
<text x="320" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Tick marks indicate synapomorphies mapped on internal branches; the figure is schematic</text>
</svg>

The schematic SVG above is simplified and shows only part of the tree. The Mermaid diagram gives the complete topology. A matrix that cleanly nests, as here, is unusually tidy. Real data typically contain homoplasy and conflict.

### Handling Conflict and Homoplasy

When characters disagree, parsimony chooses the tree minimizing total steps and treats the remaining conflicts as homoplasy.

**Example**

Add a character "wings" scored 1 for a bird and a bat but 0 for the other taxa in a data set containing both. If this single character conflicts with many others that group the bird with reptiles and the bat with mammals, the most parsimonious tree places the bird with reptiles and the bat with mammals and interprets wings as independent origins (convergence). The cost of one extra step (two origins instead of one) is outweighed by the many characters supporting the alternative grouping.

#### Character Weighting and Ordering

| Option | Description |
| --- | --- |
| Equal weighting | All characters count the same. The standard default |
| Successive approximations weighting | Reweights characters by their consistency on the current trees, then re-searches |
| Implied weighting (Goloboff) | Downweights characters that show more homoplasy, using a concavity function |
| Ordered (additive) characters | State changes must pass through intermediate states, for example 0↔1↔2 |
| Unordered (non-additive) characters | Any state can change directly to any other |
| Irreversible (Dollo, Camin–Sokal) characters | Restricts allowed transitions |

Choices of coding, ordering, and weighting can change the resulting trees, and best practice is to state the choices and test their effect.

### Assessing Support

A tree is a hypothesis, and the confidence in individual clades can be measured.

| Measure | Method | Interpretation |
| --- | --- | --- |
| **Bootstrap support** | Resample characters with replacement, rebuild trees, and record the percentage of replicates containing each clade (Felsenstein, 1985) | Higher values indicate that the clade is supported across resampled data. It is not a probability that the clade is true. Values such as 70% and above are often cited as moderate support, though thresholds are conventions |
| **Jackknife** | Resample by deleting a proportion of characters | Similar interpretation to bootstrap |
| **Bremer support (decay index)** | The number of extra steps needed to lose a clade, found by examining suboptimal trees | Larger values mean stronger support |
| **Posterior probability** | In Bayesian analysis, the posterior probability of a clade given the data and model | Can be higher than bootstrap values for the same clade, so values are not directly interchangeable |
| **Concordance factors** | Proportion of genes or sites supporting a clade | Helpful when gene trees conflict (gene concordance factor, site concordance factor) |

#### Consensus Trees

When multiple equally parsimonious trees exist, a **consensus tree** summarizes agreement.

- **Strict consensus**: includes only clades present in all trees. Conflicting nodes collapse into polytomies.
- **Majority-rule consensus**: includes clades present in more than 50% of the trees.
- **Adams consensus**: summarizes relationships among taxa based on nesting, retaining some information in conflicting trees.

The consensus tree is a summary of agreement, and it may not itself be one of the most parsimonious trees.

### Sources of Error and Limitations

| Issue | Description | Mitigation |
| --- | --- | --- |
| **Long-branch attraction** | Rapidly evolving lineages are grouped together because of chance similarity (homoplasy) | Increase taxon sampling, use model-based methods, remove fast-evolving sites, test with different outgroups |
| **Incorrect homology assessment** | Non-homologous states coded as the same state | Careful anatomical and developmental study, congruence tests |
| **Rooting error** | A distant or ingroup-nested outgroup can mis-polarize characters | Multiple outgroups, tests with alternative rootings |
| **Missing data** | Fossils and incomplete sequences have missing entries | Collect more data, examine the effect of incomplete taxa on resolution |
| **Gene-tree and species-tree discordance** | Incomplete lineage sorting, gene duplication and loss, horizontal gene transfer, and introgression give gene trees that differ from the species tree | Multi-locus data, coalescent-based species-tree methods (for example, ASTRAL) |
| **Reticulate evolution** | Hybridization and lateral transfer do not produce a strictly bifurcating history | Network methods, tests for introgression |
| **Character non-independence** | Correlated characters can inflate support | Careful character definition |
| **Search limitations** | Heuristic searches can miss optimal trees | Multiple random starts, tree-fusing, diagnostics for convergence |

The result of any analysis depends on the quality of data, the coding and model choices, and the search. A cladogram should be reported with its data, methods, and support values so that others can evaluate and reproduce it.

### Likelihood and Bayesian Methods in the Cladistic Framework

Modern phylogenetics often replaces parsimony with explicit **probabilistic models of sequence evolution**, while keeping the cladistic requirement that groups be clades.

- **Maximum likelihood (ML)** finds the tree $T$ and parameters $\theta$ that maximize $P(D \mid T, \theta)$, the probability of the data $D$.
- **Bayesian inference** estimates the posterior distribution $P(T, \theta \mid D) \propto P(D \mid T, \theta)\,P(T, \theta)$, typically by Markov chain Monte Carlo (MCMC).

A simple substitution model is Jukes–Cantor (JC69), in which all substitutions are equally likely. Under JC69, the corrected distance between two sequences with proportion $p$ of differing sites is:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

valid for $p < 0.75$. More realistic models (HKY85, GTR, with among-site rate variation such as the gamma distribution) allow unequal base frequencies and substitution rates.

| Method | Strengths | Weaknesses |
| --- | --- | --- |
| Parsimony | Few assumptions, effective for morphology, simple interpretation | Can be inconsistent under long-branch conditions, ignores multiple substitutions at a site |
| Maximum likelihood | Explicit models, can account for multiple hits and rate variation | Depends on model adequacy, computationally intensive |
| Bayesian | Provides posterior probabilities and incorporates priors and dating | Computationally intensive, sensitive to priors and convergence |
| Distance methods (neighbor joining) | Fast | Loses character-level information |

Whether parsimony or model-based methods perform better depends on the data, and the question has been debated, especially for morphological data (Wright & Hillis, 2014, reported that Bayesian analyses performed well in simulations, though this does not settle the question for all data sets) [Inference on general superiority; results vary by data and conditions].

### Example: Parsimony Score with a Python Implementation

**Example**

The following code applies the Fitch algorithm to count the minimum number of steps for a character on a fixed rooted binary tree.

```python
def fitch(tree, states):
    """
    tree: nested tuples of leaf names, e.g. (("A","B"),("C","D"))
    states: dict mapping leaf name -> character state
    Returns (state_set_at_root, number_of_steps)
    """
    if isinstance(tree, str):
        return {states[tree]}, 0
    left, right = tree
    lset, lsteps = fitch(left, states)
    rset, rsteps = fitch(right, states)
    inter = lset & rset
    if inter:
        return inter, lsteps + rsteps
    return lset | rset, lsteps + rsteps + 1

def tree_length(tree, matrix):
    """Sum of Fitch steps across all characters."""
    taxa = next(iter(matrix.values())).keys()
    n_chars = len(next(iter(matrix.values())))
    total = 0
    for c in range(n_chars):
        states = {t: matrix[t][c] for t in matrix}
        _, steps = fitch(tree, states)
        total += steps
    return total

matrix = {
    "A": [0, 0, 1],
    "B": [0, 0, 1],
    "C": [1, 1, 0],
    "D": [1, 1, 0],
}

t1 = (("A", "B"), ("C", "D"))
t2 = (("A", "C"), ("B", "D"))
print("Tree ((A,B),(C,D)) length:", tree_length(t1, matrix))
print("Tree ((A,C),(B,D)) length:", tree_length(t2, matrix))
```

**Output**

- Tree `((A,B),(C,D))` has length 3: each of the three characters needs exactly one change.
- Tree `((A,C),(B,D))` has length 6: each character needs two changes.

The first tree is more parsimonious. The code assumes a rooted binary tree and unordered characters, and it does not handle missing data, polytomies, or ordered characters. Printed output is deterministic for this input.

### Classification Under Cladistics

#### Phylogenetic Classification

Cladists argue that formal taxa should be **monophyletic**, so classification reflects the branching sequence. Consequences:

- Traditional **"Reptilia"** (excluding birds) is paraphyletic. A cladistic classification includes birds within Reptilia (or within Sauropsida) or abandons the name for the paraphyletic assemblage.
- **"Fishes"** (excluding tetrapods) is paraphyletic. Tetrapods are nested within the lobe-finned fishes, so a clade-based name for all vertebrates with jaws (Gnathostomata) or specific sub-clades is used instead.
- **Birds are dinosaurs** in a cladistic sense: birds belong to Theropoda within Dinosauria, supported by many synapomorphies from fossils such as feathered theropods.

#### Naming Clades

| Approach | Description |
| --- | --- |
| Linnaean ranks | Retains ranks but requires that named groups be clades. The number of ranks may not suffice for all nodes |
| Rank-free (PhyloCode) | Names are defined by explicit reference to ancestors or specifiers rather than by rank |
| Informal clade names | Commonly used in the literature (for example, "Eutheria," "Neoaves") |

PhyloCode definition types:

- **Node-based**: the least inclusive clade containing specified taxa.
- **Branch-based (stem-based)**: the most inclusive clade containing one specified taxon but not another.
- **Apomorphy-based**: the clade originating with the first ancestor to possess a specified apomorphy.

The status and adoption of the PhyloCode alongside the traditional nomenclatural codes remain debated.

#### Crown, Total, and Stem Groups

Fossils complicate naming. The **crown group** includes the most recent common ancestor of living members and all its descendants. The **total group** includes the crown group and all extinct taxa more closely related to it than to any other living group. The **stem group** is the total group minus the crown group. Stem fossils show the order in which traits were acquired along the line leading to the crown group.

### Cladistics Across Data Types

| Data type | Examples | Notes |
| --- | --- | --- |
| Morphology | Skeletal features, floral structure | Standard for fossils, requires careful homology assessment |
| Molecular sequences | DNA, RNA, protein | Large character numbers, handled with explicit models |
| Genomic structural characters | Indels, inversions, retrotransposon insertions | Rare genomic changes with low homoplasy, retrotransposon insertions are valued as markers because independent insertion at the same site is unlikely |
| Developmental and behavioral | Embryonic patterns, song | Used in some groups, subject to plasticity |
| Biogeographic and ecological | Distributions | Used for downstream interpretation, usually not as primary characters for tree building |

Combined analyses use a **total evidence** approach (all data in a single analysis) or a **separate analysis with congruence testing** approach. Which is better depends on the degree of conflict and the assumptions made.

### Applications

1. **Reconstructing evolutionary history**: tracing the origin of major groups, such as the placement of whales within even-toed ungulates (Cetartiodactyla), supported by molecular and fossil data.
2. **Character evolution**: mapping traits on a tree to infer origins, losses, and convergence, for instance, the number of independent origins of eusociality or C4 photosynthesis.
3. **Classification and nomenclature**: revising taxa to eliminate paraphyly and polyphyly.
4. **Epidemiology and virology**: building phylogenies of pathogen sequences to trace outbreak origins and transmission lineages.
5. **Biogeography and dating**: combining trees with distributions and fossil calibrations to examine dispersal and vicariance.
6. **Conservation**: using phylogenetic diversity measures to prioritize lineages.
7. **Comparative methods**: correcting for shared ancestry when testing trait correlations, since related species are not statistically independent.

### Tools and Software

| Tool | Main use |
| --- | --- |
| TNT | Fast parsimony searches, implied weighting |
| PAUP* | Parsimony, likelihood, distance methods |
| PHYLIP | Collection of phylogeny programs |
| MEGA | User-friendly analysis suite |
| IQ-TREE, RAxML-NG | Maximum likelihood with model selection and bootstrap |
| MrBayes, BEAST, RevBayes | Bayesian inference and dating |
| MAFFT, MUSCLE | Sequence alignment |
| ASTRAL | Species-tree estimation from gene trees |
| Mesquite, Phylo.io, FigTree, iTOL | Character mapping and tree visualization |
| R packages: `ape`, `phangorn`, `phytools` | Tree manipulation, parsimony, comparative analyses |

Software behavior and defaults vary by version, so analysis settings and versions should be recorded.

### Common Misconceptions

1. **"A cladogram shows ancestors and descendants."** Tips are sister taxa, and no living tip is the ancestor of another. A cladogram depicts branching order, and a node represents a hypothetical common ancestor.
2. **"Branch lengths on a cladogram show time or amount of change."** In a simple cladogram they do not. A phylogram or chronogram is used for that.
3. **"More derived means better or more advanced."** *Derived* describes a change from the ancestral state, with no value judgment. Extant taxa have all had the same amount of time to evolve.
4. **"Shared ancestral traits group organisms."** Symplesiomorphies are not informative. Only synapomorphies support clades.
5. **"A taxon at the base of a tree is primitive."** Basal lineages can show many derived traits. Position in a tree reflects branching order, not overall primitiveness.
6. **"Parsimony assumes evolution is simple."** Parsimony is a criterion for selecting among hypotheses, which minimizes ad hoc assumptions of homoplasy. It does not assert that evolution always takes the shortest path.
7. **"Bootstrap values are probabilities that a clade is correct."** They measure the stability of a result under resampling.
8. **"Cladistics is only about morphology."** It applies to any heritable character, including molecular data.
9. **"The tree orientation implies progress."** The left-to-right or bottom-to-top order of tips can be rotated around any node without changing the relationships.

### Study Questions

1. Why can a symplesiomorphy not be used to support a clade, and how does outgroup comparison help identify one?
2. In the matrix above, which character is an autapomorphy of Mouse, and why does it not affect the topology of the tree?
3. For 8 taxa, how many unrooted binary trees exist, and why does this make exhaustive search impractical for large data sets?
4. Explain how long-branch attraction can produce a misleading parsimony result, and give two ways to reduce it.
5. A cladogram is rotated around a node so that two sister taxa swap positions. Has the hypothesis of relationship changed? Explain.
6. How do crown, stem, and total groups differ, and why do they matter for naming fossil taxa?

**Conclusion**

Cladistics provides a rigorous framework for inferring and expressing evolutionary relationships. By grouping taxa according to shared derived characters, it identifies clades, which are the only groups that correspond to a single branch of the tree of life. Parsimony offers a simple, transparent optimality criterion, while likelihood and Bayesian methods extend the logic with explicit models. Interpretation requires care: homology must be assessed carefully, conflicting signals and sampling problems can mislead, and support values describe the stability of results, not certainty. Cladistic thinking now shapes classification, comparative biology, paleontology, and molecular epidemiology.

**Related Topics**

- Phylogenetic tree construction and interpretation
- Homology, homoplasy, and convergent evolution
- Maximum likelihood and Bayesian phylogenetic inference
- Molecular clocks and divergence time estimation
- Monophyly, paraphyly, and polyphyly
- Gene trees, species trees, and incomplete lineage sorting
- Phylogenetic comparative methods
- Ancestral state reconstruction
- PhyloCode and phylogenetic nomenclature
- Total evidence analysis and supermatrix approaches
- Phylogenetic networks and reticulate evolution