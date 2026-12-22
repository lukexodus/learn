## Reading Phylogenetic Trees


### Overview and Scope

A **phylogenetic tree** is a branching diagram that represents a hypothesis about the evolutionary relationships among a set of taxa, genes, or individuals. **Reading** a tree means extracting the correct information from it: who shares a more recent common ancestor with whom, which groups are clades, what (if anything) the branch lengths mean, and how much confidence the data support for each part of the hypothesis.

Trees are widely misread. The most common errors are treating the tips as a ladder of "advancement," reading relatedness from the left-to-right order of tips, and assuming that branch lengths always represent time. A tree is read through its **topology** (branching pattern), and only secondarily through branch lengths, support values, and annotations.

**Key Points**

- Relationships are read from **nodes** (common ancestors), not from the proximity of tips on the page.
- Rotating the branches around any node does not change the hypothesis.
- Branch lengths carry meaning only in certain tree types (phylograms and chronograms).
- A tree is a hypothesis with uncertainty. Support values describe the stability or probability of clades, not their truth.
- A tree of species, a tree of genes, and a tree of individuals answer different questions and should not be read interchangeably.

### Anatomy of a Phylogenetic Tree

| Component | Definition | How to read it |
| --- | --- | --- |
| **Tip (terminal node, leaf)** | An observed unit: species, population, individual, or gene sequence | The things being compared |
| **Branch (edge)** | A line segment connecting two nodes, or a node and a tip | Represents a lineage through evolutionary history |
| **Internal node** | A branching point | Represents the most recent common ancestor of all tips descending from it (a hypothetical ancestor) |
| **Root** | The deepest node of a rooted tree | Represents the common ancestor of all taxa in the tree. It sets the direction of time |
| **Clade** | A node plus all of its descendants | A monophyletic group |
| **Sister taxa (sister clades)** | Two lineages that descend directly from the same node | Each is the other's closest relative within the tree |
| **Outgroup** | A taxon or clade outside the group of primary interest | Used to place the root and polarize characters |
| **Ingroup** | The set of taxa of primary interest |  |
| **Polytomy** | A node with three or more descendant branches | Unresolved (soft) or simultaneous (hard) divergence |
| **Stem and crown** | Stem lineages lead to a crown group, which begins at the most recent common ancestor of its living members | Important for fossils and for naming clades |

```mermaid
flowchart LR
    Root["Root: ancestor of all taxa"] --> N1["Node 1: ancestor of A, B, C"]
    Root --> D["Tip D (outgroup)"]
    N1 --> N2["Node 2: ancestor of A and B"]
    N1 --> C["Tip C"]
    N2 --> A["Tip A"]
    N2 --> B["Tip B"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-labelledby="anat-title">
<title id="anat-title">Anatomy of a Rooted Tree (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Rooted Tree (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="3" fill="none" stroke-linecap="round">
<line x1="40" y1="170" x2="90" y2="170" />
<line x1="90" y1="95" x2="90" y2="255" />
<line x1="90" y1="255" x2="400" y2="255" />
<line x1="90" y1="95" x2="190" y2="95" />
<line x1="190" y1="65" x2="190" y2="125" />
<line x1="190" y1="125" x2="400" y2="125" />
<line x1="190" y1="65" x2="290" y2="65" />
<line x1="290" y1="50" x2="290" y2="80" />
<line x1="290" y1="50" x2="400" y2="50" />
<line x1="290" y1="80" x2="400" y2="80" />
</g>
<g fill="#c0392b">
<circle cx="90" cy="170" r="5" />
<circle cx="90" cy="95" r="5" />
<circle cx="190" cy="65" r="5" />
<circle cx="290" cy="65" r="5" />
</g>
<g fill="#1f4e79">
<circle cx="400" cy="50" r="5" />
<circle cx="400" cy="80" r="5" />
<circle cx="400" cy="125" r="5" />
<circle cx="400" cy="255" r="5" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="412" y="55">Tip A</text>
<text x="412" y="85">Tip B</text>
<text x="412" y="130">Tip C</text>
<text x="412" y="260">Tip D (outgroup)</text>
<text x="30" y="198" font-size="12">Root</text>
<text x="100" y="88" font-size="12">Node 1</text>
<text x="200" y="58" font-size="12">Node 2</text>
<text x="300" y="68" font-size="12" dx="-14" dy="14">Node 3</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333">
<text x="480" y="105" font-weight="bold" fill="#1e8449">Clade: A + B + C</text>
<text x="480" y="122">(Node 2 and all descendants)</text>
<text x="480" y="150" font-weight="bold" fill="#b9770e">Sister taxa: A and B</text>
<text x="480" y="168">(share Node 3 only)</text>
</g>
<text x="320" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Red dots: internal nodes (hypothetical ancestors). Blue dots: tips.</text>
</svg>

### Tree Types and What Their Axes Mean

| Tree type | Branch lengths | What the horizontal axis (or radius) represents | Typical use |
| --- | --- | --- | --- |
| **Cladogram** | Not meaningful | Nothing. Only topology is informative | Showing relationships, summarizing character evidence |
| **Phylogram (additive tree)** | Proportional to the amount of inferred change | Genetic or character change, such as substitutions per site | Showing divergence and rate differences |
| **Chronogram (time tree, ultrametric tree)** | Proportional to time | Time, with all living tips usually aligned at the present | Dating divergences |
| **Unrooted tree** | Meaningful if drawn as a phylogram | No direction of time | Showing relationships without choosing a root |
| **Species tree** | Varies | Species branching history | Evolutionary history of lineages |
| **Gene tree** | Varies | History of a single locus | Can differ from the species tree |
| **Network** | Varies | Reticulation events such as hybridization or lateral gene transfer | Showing non-tree-like evolution |

#### Reading Scale Bars

A **scale bar** on a phylogram gives the length corresponding to a stated quantity, such as 0.05 substitutions per site. To estimate the change along a path, measure the **sum of the branch lengths** along that path, not the straight-line distance on the page.

For a phylogram, the patristic distance between two tips is the sum of the branch lengths on the path connecting them:

$$d_{\text{patristic}}(i,j) = \sum_{e \in P(i,j)} \ell_e$$

where $P(i,j)$ is the set of branches on the path from tip $i$ to tip $j$ and $\ell_e$ is the length of branch $e$.

For a chronogram with a root-to-tip time $T$ and a node at time $t_a$ before the present, the divergence time between two tips whose most recent common ancestor is that node is $t_a$, and the patristic distance in time units is $2t_a$.

### Rooting and Direction

#### Rooted vs Unrooted Trees

A **rooted tree** has a single node designated as the common ancestor of all tips, so it has a direction (from the root toward the tips). An **unrooted tree** shows only relationships without direction. An unrooted tree for $n$ tips can be rooted on any of its $2n-3$ branches, producing a different rooted hypothesis for each choice.

Number of binary trees for $n$ tips:

$$N_{\text{unrooted}}(n) = (2n-5)!!, \qquad N_{\text{rooted}}(n) = (2n-3)!!$$

For $n = 4$, there are 3 unrooted and 15 rooted binary trees.

#### Methods of Rooting

| Method | Principle | Caveat |
| --- | --- | --- |
| **Outgroup rooting** | Place the root on the branch connecting the outgroup to the ingroup | Requires an outgroup that is truly outside the ingroup. A distant outgroup can be misplaced by long-branch attraction |
| **Midpoint rooting** | Place the root at the midpoint of the longest tip-to-tip path | Assumes similar evolutionary rates among lineages |
| **Molecular-clock rooting** | Choose the root that makes the tree most clock-like | Depends on the clock model |
| **Non-reversible models** | Models that allow the data to imply the root direction | Computationally demanding and model dependent |
| **Rooting by gene duplication** | Use duplicated genes as reciprocal outgroups | Requires suitable duplication history |

The position of the root changes which groups are clades. A hypothesis that groups A and B as sisters in an unrooted tree may become a paraphyletic arrangement when the root falls within the group.

### Reading Relationships Correctly

#### Rule 1: Read from Nodes, Not Tips

Two tips are closely related if they share a **recent common ancestor**, which means the node connecting them is close to the tips. Tips that sit next to each other on the page are not necessarily closely related.

**Example**

In the tree ((A,(B,C)),D):

- B and C are sister taxa, because they share a node that no other taxon descends from.
- A is more closely related to B and C (as a group) than D is.
- A is **not** more closely related to B than C is to B, even if A is drawn next to B on the page.

To compare relatedness, trace back from each tip to the first node at which the paths meet. The more recent the shared node, the closer the relationship.

#### Rule 2: Rotation Does Not Change Relationships

Branches can be swapped (rotated) at any node without changing the tree's topology, as a mobile can be spun about each joint. The three drawings below depict the **same** hypothesis:



```
(A,(B,C))      ((B,C),A)      (A,(C,B))
```

To check whether two trees are the same, compare the **sets of clades** (or bipartitions), not the left-to-right order of tips.

For a rooted tree, the clade set of ((A,(B,C)),D) is {B,C}, {A,B,C}, and the full set {A,B,C,D}. Two rooted trees have the same topology when their clade sets are identical.

#### Rule 3: Tree Order Does Not Mean Progress

The tip at the top or at the right is not more advanced, evolved, or complex. All tips in a tree are living (or sampled) lineages with the same amount of time since the root. A lineage at the "bottom" or branching off first (a **basal** lineage) is not primitive. It can have many derived traits, and "basal" refers only to branching position.

#### Rule 4: Tips Are Not Ancestors

Living taxa are not ancestors of other taxa in the tree. Every tip is the end of an independent lineage. Ancestors are represented by **nodes**. It is therefore incorrect to say that one living species "evolved from" another that appears elsewhere in the same tree.

#### Rule 5: Identify Monophyly, Paraphyly, and Polyphyly

| Group type | Definition | How to recognize it on a tree |
| --- | --- | --- |
| **Monophyletic (clade)** | Includes a common ancestor and all its descendants | The group can be enclosed by cutting a single branch |
| **Paraphyletic** | Includes a common ancestor and only some of its descendants | The group is a clade with one or more sub-clades removed |
| **Polyphyletic** | Includes taxa from separate lineages, but not their common ancestor | The members' last common ancestor is also an ancestor of non-members |

**Test for monophyly (the "cut" test)**: for a group of tips, find the node of their most recent common ancestor. If every tip descending from that node belongs to the group, it is monophyletic. If some descendants are outside the group, it is paraphyletic (when the group includes the ancestor) or polyphyletic (when its members come from separate lineages).

**Example**

In the tree (((Lizard, Crocodile), Bird), Mammal): "Reptiles" defined as {Lizard, Crocodile} is **not** a clade, because the common ancestor of Lizard and Crocodile also gives rise to Bird. If Bird is excluded, the group "reptiles" is paraphyletic. The clade {Lizard, Crocodile, Bird} is monophyletic. (The simplified tree here is illustrative. The true relationships among crocodilians, birds, and squamates place crocodilians and birds together as archosaurs, with lizards in a separate lineage within the same larger clade, and any specific placement should be checked against current literature.)

#### Rule 6: Distinguish Relatedness from Similarity

A tree represents **ancestry**, not overall similarity. Two taxa can look alike because of convergence, such as dolphins and sharks, but be distantly related, and sister taxa can differ greatly because one has changed a lot after divergence. Branch lengths on a phylogram help to show how much change occurred along each lineage.

### Reading Branch Lengths and Time

#### On a Phylogram

- Longer branches indicate more inferred change (more substitutions per site) along that lineage.
- Different lengths for sister lineages mean that **rates** (or amounts of change) differed. It does not tell directly which lineage is older, because sister lineages have the same age since their divergence.

For a branch of length $\ell$ (substitutions per site), a clock rate $r$ (substitutions per site per unit time), and time $t$:

$$\ell = r \cdot t$$

This relation holds only when $r$ is constant and known for that branch. In general, branch length reflects the product of rate and time, and the two cannot be separated without additional information such as fossil calibrations.

#### On a Chronogram

- Node positions estimate divergence times, often with **confidence bars** (for example, 95% highest posterior density intervals in Bayesian dating) shown at nodes.
- Wide bars indicate greater uncertainty in the age.
- A **time axis** (millions of years ago, Ma) accompanies the tree, and the root age and any fossil calibration points should be reported.

**Example**

If two tips diverge at a node dated to 20 Ma, and the substitution distance between them is $d = 0.08$ substitutions per site, a simple clock estimate of the rate is:

$$r = \frac{d}{2t} = \frac{0.08}{2 \times 20} = 0.002 \text{ substitutions per site per Ma}$$

because the divergence accumulates along both lineages. The estimate assumes a strict clock and no saturation, and relaxed-clock models are typically used for real data.

### Reading Support Values

Support values show how well the data support a given node. Different methods have different meanings.

| Measure | How it is computed | Typical display | Reading it |
| --- | --- | --- | --- |
| **Bootstrap proportion** | Percentage of resampled data sets (characters sampled with replacement) in which the clade is recovered | 0–100 at nodes | Reflects stability of the result under resampling. It is not the probability that the clade is correct. Cutoffs such as 70% or 95% are conventions |
| **Jackknife** | Resampling by deleting a fraction of characters | 0–100 | Similar interpretation |
| **Posterior probability (PP)** | Bayesian probability of the clade given the data, model, and prior | 0–1 | Conditional on the model and priors being adequate. Often higher than bootstrap values for the same clade |
| **aLRT, SH-aLRT, ultrafast bootstrap** | Approximate likelihood-ratio tests or accelerated bootstraps | Often reported as SH-aLRT / UFBoot | Interpretation thresholds differ from standard bootstrap. For IQ-TREE, UFBoot of 95 or above and SH-aLRT of 80 or above are commonly cited guidelines |
| **Bremer support (decay index)** | Number of extra steps needed to lose a clade in parsimony analysis | Integer values | Larger values indicate stronger support |
| **Gene and site concordance factors** | Fraction of gene trees (gCF) or informative sites (sCF) that support the branch | 0–100 | Describe genuine conflict among loci, which a high bootstrap value can hide in large data sets |
| **Quartet support (for example, local posterior probability in ASTRAL)** | Support based on quartet frequencies among gene trees | 0–1 | Used in species-tree estimation |

**Key Points**

- High support does not guarantee that the clade is correct. Systematic error such as long-branch attraction or model misspecification can produce high support for a wrong clade.
- Low support does not mean the clade is wrong. It means that the data do not strongly distinguish it from alternatives.
- With very large genomic data sets, bootstrap values tend to saturate near 100, so concordance factors provide a more informative view of conflict.

#### Collapsed Nodes

When support for a node is below a chosen threshold, authors may collapse it to a polytomy to show that the resolution is not supported. A polytomy in a consensus tree often reflects either conflicting trees or a lack of resolving data, so both explanations should be considered.

### Consensus Trees

When analyses produce multiple equally good trees, a **consensus tree** summarizes them.

| Type | Clades included | Reading it |
| --- | --- | --- |
| **Strict consensus** | Clades present in all trees | Conservative. Conflicting regions appear as polytomies |
| **Majority-rule consensus** | Clades present in more than 50% of trees | Shows frequency of clades, often as node labels |
| **Adams consensus** | Based on nesting of taxa, not clades | Retains some structure from conflicting trees, but can show relationships that do not appear in any individual tree |

A consensus tree is a summary and may not be identical to any single tree in the set. Frequencies on majority-rule nodes are not the same as the probabilities of clades unless the trees are a posterior sample.

### Reading Trees of Genes versus Species

A **gene tree** shows the history of one locus. A **species tree** shows the branching history of lineages. They can differ because of:

1. **Incomplete lineage sorting (ILS)**: ancestral polymorphism persists through successive speciation events, so a gene lineage can coalesce deeper than the species split.
2. **Gene duplication and loss**: paralogous copies create gene-tree branches that predate speciation.
3. **Horizontal gene transfer**: genes move between distantly related lineages.
4. **Introgression and hybridization**: gene flow between species moves alleles between lineages.

| Gene family term | Meaning | Tree signature |
| --- | --- | --- |
| **Orthologs** | Genes diverged by speciation | Their common ancestor node corresponds to a speciation event |
| **Paralogs** | Genes diverged by duplication | Their common ancestor node corresponds to a duplication event |
| **Xenologs** | Genes related by horizontal transfer | Placement conflicts with the expected species tree |

When reading a gene tree, a node should be labeled as a **speciation** or **duplication** event before interpreting it as a species split. Two genes in the same genome that appear as sisters in a gene tree are likely paralogs from a recent duplication.

Under the multispecies coalescent, for three species with an internal branch of length $T$ (in coalescent units), the probability that a gene tree matches the species tree topology ((A,B),C) is:

$$P = 1 - \tfrac{2}{3}e^{-T}$$

and each of the two discordant topologies has probability $\tfrac{1}{3}e^{-T}$. Short internal branches (small $T$) therefore produce strong gene-tree discordance, even when the species tree is correct.

### Reading Trees with Fossils and Ancestors

- **Extinct tips** (fossil taxa) can appear on a tree with their position inferred from characters. On a time tree, their position relative to the time axis reflects their age.
- **Stem group**: extinct lineages branching below the crown group node. A stem fossil is closer to a crown group than to any other crown group, and it can reveal the order in which characters evolved.
- **Sampled ancestors**: in some analyses (such as fossilized birth–death models), a fossil can be a direct ancestor of other taxa in the tree. This is a modeling hypothesis, and in a standard cladogram fossils are treated as tips.
- **Ghost lineages**: inferred lineage durations without fossil record, implied by the age of a sister lineage's earliest fossil.

### Step-by-Step Procedure for Reading a Tree

1. **Identify the tree type**: cladogram, phylogram, or chronogram. Check for a scale bar or time axis.
2. **Identify the tips**: species, populations, individuals, or genes. If genes, note possible paralogs.
3. **Locate the root**: find the outgroup or the stated rooting method. If the tree is unrooted, avoid interpreting direction.
4. **Find the clades of interest**: for each group, find the node of its most recent common ancestor and test whether all descendants are in the group.
5. **Determine sister relationships**: identify which pairs share a direct node.
6. **Read the branch lengths** (only if the tree type permits): sum along paths and consider rate versus time.
7. **Check node support**: record the support measure and its thresholds. Consider which nodes are weakly supported.
8. **Look for annotations**: mapped traits, geographic ranges, divergence time intervals, and fossil calibrations.
9. **Consider the data and method behind the tree**: markers used, alignment, model, and software, since these affect reliability.
10. **State the conclusion with appropriate caution**: describe what the tree supports and what it leaves unresolved.

### Worked Examples

#### Example 1: Reading a Newick String

**Example**

The **Newick format** encodes a tree as nested parentheses, with optional branch lengths after colons and support values as internal node labels.



```
((Human:0.01,Chimp:0.01)95:0.02,(Gorilla:0.03)100:0.01,Orangutan:0.06);
```

The simplified string above includes a node with one child, which is syntactically valid in Newick but unusual. A cleaner version is:



```
(((Human:0.006,Chimp:0.006)99:0.002,Gorilla:0.008)98:0.009,Orangutan:0.017);
```

Reading it:

- Human and Chimp are sister taxa (the innermost parentheses), each on a branch of length 0.006, with 99 support at their common node.
- The Human + Chimp clade is sister to Gorilla, with 98 support at that node.
- The Human + Chimp + Gorilla clade is sister to Orangutan.
- Patristic distance between Human and Chimp is $0.006 + 0.006 = 0.012$. Between Human and Gorilla it is $0.006 + 0.002 + 0.008 = 0.016$. These branch lengths are illustrative values for demonstration, and they are not measured data.

#### Example 2: Extracting Clades and Distances with Python

**Example**

This script parses a tree (using the Biopython library) and reports clades and patristic distances. It requires `biopython` to be installed.

```python
from io import StringIO
from Bio import Phylo

newick = "(((Human:0.006,Chimp:0.006)99:0.002,Gorilla:0.008)98:0.009,Orangutan:0.017);"
tree = Phylo.read(StringIO(newick), "newick")

# List the terminal names
tips = [t.name for t in tree.get_terminals()]
print("Tips:", tips)

# Patristic distances
for a, b in [("Human", "Chimp"), ("Human", "Gorilla"), ("Human", "Orangutan")]:
    print(f"{a}-{b}: {tree.distance(a, b):.3f}")

# Test monophyly of a group
group = ["Human", "Chimp", "Gorilla"]
print("Monophyletic:", tree.is_monophyletic([t for t in tree.get_terminals() if t.name in group]) is not False)
```

**Output**

- Tips: `['Human', 'Chimp', 'Gorilla', 'Orangutan']`.
- Distances: Human–Chimp 0.012, Human–Gorilla 0.016, Human–Orangutan 0.034.
- The monophyly line prints `True`, because the group {Human, Chimp, Gorilla} corresponds to one clade.

Note that `is_monophyletic` returns the common ancestor clade if the group is monophyletic and `False` otherwise, so the final line in this script treats any non-`False` return as `True`. Behavior of library functions can vary by version, and the reader should check the installed documentation.

#### Example 3: Comparing Two Tree Topologies

**Example**

Compare ((A,B),(C,D)) and ((A,C),(B,D)) as unrooted trees. Each unrooted four-taxon tree has one internal branch splitting the taxa into two pairs (a bipartition).

| Tree | Informative bipartition |
| --- | --- |
| ((A,B),(C,D)) | AB | CD |
| ((A,C),(B,D)) | AC | BD |
| ((A,D),(B,C)) | AD | BC |

The trees differ because their bipartitions differ. The **Robinson–Foulds distance** counts bipartitions found in one tree but not in the other, and for two different binary four-taxon trees it equals 2 (one bipartition unique to each tree). The measure is a simple metric, and it can be sensitive to the movement of a single taxon.

#### Example 4: Reading Discordance Between Gene Trees

**Example**

Three gene trees for species A, B, C and an outgroup O produce these topologies: 60 of 100 genes give ((A,B),C), 20 give ((A,C),B), and 20 give ((B,C),A).

- The most frequent topology is ((A,B),C), which is the best-supported species-tree hypothesis.
- The two alternative topologies are about equally frequent (20 and 20). Under ILS alone this symmetric pattern is expected. A significant asymmetry in favor of one alternative would suggest introgression and would be tested with a statistic such as the ABBA–BABA test.
- Using the multispecies coalescent formula $P = 1 - \tfrac{2}{3}e^{-T}$ with $P = 0.6$, we solve $e^{-T} = 0.6$, so $T = -\ln 0.6 \approx 0.51$ coalescent units for the internal branch (simple estimate that ignores gene-tree estimation error).

### Visual Conventions and Display Variations

| Layout | Description | Reading notes |
| --- | --- | --- |
| **Rectangular (square) phylogram or cladogram** | Right-angled branches, with the root at the left | The most common. The vertical lines carry no information, and only horizontal lengths matter in a phylogram |
| **Slanted (diagonal) cladogram** | Branches drawn at an angle | Same topology information, and the angles carry no meaning |
| **Circular (radial) tree** | Root at the center, tips on a circle | Convenient for large trees. Tips adjacent on the circle are not necessarily close relatives |
| **Unrooted radial layout** | Branches radiate from a central region | No direction of time |
| **Tanglegram** | Two trees facing each other with lines linking matching tips | Used to compare trees, such as host and parasite. Tip order is rearranged to minimize crossing lines |
| **Tree with trait panels** | Heatmaps, bars, or symbols aligned with tips | Shows trait values alongside phylogeny |
| **Densitree or cloudogram** | Many trees superimposed | Shows uncertainty and discordance |

**Color and symbols**: colored branches, shaded clades, and symbols are annotations, and their meaning is explained by the legend. Clade shading marks a group chosen by the author and does not itself prove monophyly.

### Common Pitfalls and Misreadings

| Misreading | Correction |
| --- | --- |
| "Humans evolved from chimpanzees, since they are close on the tree." | Humans and chimpanzees are sister lineages that share a common ancestor, and neither is the ancestor of the other |
| "The species at the bottom is the most primitive." | Position is an artifact of drawing. Any node can be rotated |
| "The longest branch has existed for the longest time." | On a phylogram, a long branch means more change. Sister branches have the same duration since divergence |
| "Taxa that are adjacent on the page are the closest relatives." | Relatedness is determined by shared nodes |
| "A bootstrap of 100 means the clade is certainly correct." | It indicates stability under resampling, and systematic bias can inflate support |
| "A polytomy means that the taxa all diverged at once." | It most often means the data are insufficient to resolve the order (soft polytomy) |
| "The gene tree is the species tree." | Gene trees can conflict with the species tree because of ILS, duplication, transfer, and introgression |
| "A cladogram with equal branch lengths means equal time." | Branch lengths on cladograms are drawn only for convenience |
| "Basal means ancestral or simple." | Basal lineages branch early but may be highly derived |
| "A tree shows the exact path of evolution." | A tree is a simplified hypothesis. In groups with extensive hybridization or lateral gene transfer, a network can fit better |

### Practical Tools for Viewing and Reading Trees

| Tool | Use |
| --- | --- |
| FigTree, iTOL, ggtree (R) | Visualization, annotation, and publication figures |
| Dendroscope | Large trees and networks |
| `ape`, `phytools` (R), Biopython `Phylo`, ETE Toolkit (Python), DendroPy | Programmatic tree manipulation, distance calculation, and monophyly tests |
| TreeViewer, Archaeopteryx | Interactive viewing |
| Open Tree of Life | Synthesized trees for exploring relationships |
| TimeTree | Published divergence time estimates |

Tools differ in how they treat support labels and branch lengths, and a tree file's node labels (support values versus names) should be interpreted according to the software that produced it.

### Study Questions

1. Draw the tree (((A,B),C),D) in three different ways by rotating nodes. Why do all three drawings represent the same hypothesis?
2. In the Newick string (((W:0.1,X:0.1):0.2,Y:0.3):0.1,Z:0.4);, which taxa are sister taxa, and what is the patristic distance between W and Y?
3. A group of three tips has a most recent common ancestor node with four descendant tips. Is the three-tip group monophyletic? What type of group is it?
4. Why can a clade with 100% bootstrap support still be incorrect?
5. Explain why two paralogous genes appearing as sisters in a gene tree should not be used to infer a speciation event.
6. A chronogram shows a 95% interval of 40–60 Ma on a node. How should this affect statements about the age of the divergence?

**Conclusion**

Reading a phylogenetic tree is a matter of interpreting branching order, not visual proximity or tip order. Relationships come from nodes and their descendants, monophyly is tested by checking that a node's descendants are all in the group, and branch lengths carry meaning only in phylograms and chronograms. Rooting determines direction, support values quantify the stability or probability of clades under specific assumptions, and gene trees can differ from species trees for several biological reasons. A careful reader identifies the type of tree, the root, the clades of interest, the support, and the method behind the tree before drawing conclusions, and states those conclusions as hypotheses with stated uncertainty.

**Related Topics**

- Cladistics and shared derived characters
- Phylogenetic tree construction (parsimony, likelihood, Bayesian methods)
- Molecular clocks and divergence time estimation
- Monophyly, paraphyly, and polyphyly
- Gene trees, species trees, and incomplete lineage sorting
- Orthology, paralogy, and gene family evolution
- Phylogenetic networks and reticulate evolution
- Bootstrap, posterior probability, and concordance factors
- Ancestral state reconstruction and character mapping
- Phylogenetic comparative methods
- Tree file formats (Newick, Nexus) and visualization tools