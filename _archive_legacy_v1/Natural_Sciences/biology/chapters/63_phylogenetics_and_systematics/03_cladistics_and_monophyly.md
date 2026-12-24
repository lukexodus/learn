## Cladistics and Monophyly


### Overview

**Cladistics** (phylogenetic systematics) is a method of classifying organisms based strictly on **recency of common ancestry**, inferred from shared, derived character states. Developed by the German entomologist Willi Hennig (*Grundzüge einer Theorie der phylogenetischen Systematik*, 1950; English edition 1966), it is the dominant framework in modern systematics. Its central principle is that biological classifications should reflect evolutionary history, and that the only valid taxa are **clades**: an ancestor together with all of its descendants.

**Monophyly** is the property that defines a valid group in cladistics. A monophyletic group (a clade) includes a single common ancestor and all of that ancestor's descendants. The contrast with **paraphyletic** and **polyphyletic** groups is the foundation of modern taxonomic practice.

**Key Points**

- Cladistics groups organisms by **shared derived characters (synapomorphies)**, not by overall similarity.
- The output of a cladistic analysis is a **cladogram**, a branching hypothesis of relationships.
- Only **monophyletic** groups are considered natural taxa in Hennigian systematics.
- Cladistic classification is independent of the amount of morphological change; it tracks only branching order (topology).

---

### Foundational Terminology

| Term | Definition |
| --- | --- |
| **Clade** | A monophyletic group: an ancestor and all its descendants |
| **Taxon (pl. taxa)** | Any named group of organisms (e.g., Mammalia) |
| **Node** | A branch point on a tree representing a speciation event / hypothetical common ancestor |
| **Branch (edge)** | A line representing a lineage through time |
| **Root** | The most basal node, representing the common ancestor of all taxa in the tree |
| **Tip (terminal, leaf)** | An end of a branch representing a sampled taxon |
| **Ingroup** | The set of taxa whose relationships are being studied |
| **Outgroup** | A taxon (or taxa) outside the ingroup, used to polarize characters and root the tree |
| **Sister taxa** | Two taxa that share an immediate common ancestor not shared with any other taxon |
| **Polytomy** | A node with more than two descendant branches (unresolved or rapid radiation) |
| **Topology** | The branching pattern of the tree, independent of branch lengths |
| **Crown group** | The clade comprising the last common ancestor of all *living* members and all its descendants |
| **Stem group** | Extinct lineages more closely related to a crown group than to any other living clade |

---

### Character Concepts

A **character** is any heritable, comparable feature (morphological, molecular, behavioral, developmental). A **character state** is a particular variant of that character.

Characters must be **polarized** (the ancestral vs. derived state determined) to identify informative groupings.

#### Homology and Analogy

- **Homology**: similarity due to inheritance from a common ancestor (e.g., the tetrapod forelimb skeleton in humans, bats, and whales).
- **Analogy**: similarity in function without shared ancestry.
- **Homoplasy**: the umbrella term for similarity not due to common ancestry, including **convergence**, **parallelism**, and **reversal**.

#### Character State Categories

| Term | Meaning | Grouping Value |
| --- | --- | --- |
| **Plesiomorphy** | Ancestral character state | Not informative for grouping at that level |
| **Apomorphy** | Derived character state | Informative |
| **Synapomorphy** | Shared derived state among two or more taxa | Diagnoses a clade |
| **Autapomorphy** | Derived state unique to a single taxon | Not informative for grouping (terminal-specific) |
| **Symplesiomorphy** | Shared ancestral state | Not valid evidence for a clade |

**Key Points**

- The same character state can be a synapomorphy at one hierarchical level and a symplesiomorphy at another. For example, "possession of a vertebral column" is a synapomorphy of Vertebrata but a symplesiomorphy when grouping mammals within Vertebrata.
- **Only synapomorphies** provide evidence for monophyly.

**Example**

Consider vertebrate characters:

| Character | Lamprey | Shark | Lizard | Human |
| --- | --- | --- | --- | --- |
| Vertebral column | 1* | 1 | 1 | 1 |
| Jaws | 0 | 1 | 1 | 1 |
| Four limbs (tetrapody) | 0 | 0 | 1 | 1 |
| Amnion | 0 | 0 | 1 | 1 |
| Hair / mammary glands | 0 | 0 | 0 | 1 |

(0 = ancestral state, 1 = derived state; *lampreys are treated as having vertebral elements in this simplified teaching matrix.)

- Jaws are a synapomorphy of Shark + Lizard + Human (Gnathostomata).
- Amnion is a synapomorphy of Lizard + Human (Amniota).
- Hair is an autapomorphy of Human in this matrix (uninformative for grouping within this sample).

---

### The Three Types of Groups

Cladistics classifies any proposed taxon into one of three categories based on its relationship to common ancestry.

#### 1. Monophyletic Group (Clade)

Includes the **most recent common ancestor (MRCA)** and **all** of its descendants.

- Example: **Mammalia**, **Aves** (birds), **Tetrapoda**.
- Diagnosed by synapomorphies.
- Can be "cut off" from the tree by a single branch cut.

#### 2. Paraphyletic Group

Includes the MRCA but **excludes one or more descendant lineages**.

- Example: **"Reptilia"** in the traditional sense (lizards, snakes, turtles, crocodilians), which excludes birds even though birds descend from within the same lineage. Traditional "Pisces" (fishes, excluding tetrapods) and "Invertebrates" are also paraphyletic.
- Often defined by **symplesiomorphies** or by the *absence* of a derived trait (e.g., "fish" = vertebrates without limbs).
- Requires **two cuts** on the tree to isolate.

#### 3. Polyphyletic Group

Includes taxa whose MRCA is **not included** in the group; the members are united by convergent (homoplastic) traits, not shared ancestry.

- Example: **"Warm-blooded animals"** (birds + mammals), since their common ancestor was not endothermic in the same way. "Flying vertebrates" (birds + bats + pterosaurs) is also polyphyletic. Historically, "Pachyderms" (elephants, rhinos, hippos) were a polyphyletic assemblage.
- Arises from mistaking homoplasy for homology.

#### Comparison

| Feature | Monophyletic | Paraphyletic | Polyphyletic |
| --- | --- | --- | --- |
| Contains MRCA? | Yes | Yes | No |
| Contains all descendants? | Yes | No | Not applicable |
| Supported by | Synapomorphies | Symplesiomorphies / absence of traits | Homoplasy (convergence) |
| Accepted in cladistics? | **Yes** | No | No |

```mermaid
flowchart TD
    A[Ancestral vertebrate] --> B[Lamprey]
    A --> C[Gnathostome ancestor]
    C --> D[Shark]
    C --> E[Tetrapod ancestor]
    E --> F[Lizard]
    E --> G[Bird]
    E --> H[Mammal]
    classDef note fill:#fff,stroke:#333
    N1[Monophyletic: Tetrapoda = E + F + G + H]:::note
    N2[Paraphyletic: Reptilia without birds = F only, excludes G]:::note
    N3[Polyphyletic: Endotherms = G + H, excludes MRCA E]:::note
```

---

### Cladogram Construction

#### Workflow

1. **Select taxa** (ingroup and one or more outgroups).
2. **Choose characters** (morphological, molecular, or combined) and code states.
3. **Polarize characters** using outgroup comparison.
4. **Build a data matrix** (taxa × characters).
5. **Search for the optimal tree(s)** under an optimality criterion.
6. **Assess support** (bootstrap, jackknife, Bremer support, posterior probabilities).
7. **Interpret** clades, map characters, and revise classification.

#### Outgroup Comparison

The outgroup is used to determine which state is **ancestral**. If a state occurs in both the ingroup and the outgroup, it is inferred to be plesiomorphic; a state restricted to part of the ingroup is inferred to be derived.

#### Optimality Criteria

| Method | Principle | Notes |
| --- | --- | --- |
| **Maximum Parsimony (MP)** | Select the tree requiring the fewest character-state changes | Classical Hennigian/cladistic approach |
| **Maximum Likelihood (ML)** | Select the tree maximizing the probability of the data under an explicit substitution model | Model-based; commonly used for molecular data |
| **Bayesian Inference (BI)** | Estimate the posterior probability distribution of trees given data, model, and priors | Yields clade posterior probabilities |

**Key Points**

- Strictly, "cladistics" refers to the *grouping principle* (synapomorphy and monophyly). Parsimony is one *method* often associated with it; ML and Bayesian methods also produce trees interpreted in a cladistic (monophyly-based) framework.
- Parsimony treats all character changes equally unless weights are applied, and it does not require an explicit evolutionary model.

#### Parsimony Tree Length

Tree length is the total number of character-state changes across all characters:

$$L = \sum_{i=1}^{n} l_i$$

where $l_i$ is the minimum number of steps required by character $i$ on the given tree, and $n$ is the number of characters. The most parsimonious tree minimizes $L$.

**Consistency index (CI)** and **retention index (RI)** quantify homoplasy:

$$CI = \frac{m}{s}$$

where $m$ is the minimum possible number of steps for a character (or matrix) and $s$ is the observed number of steps on the tree. A CI of 1 indicates no homoplasy.

$$RI = \frac{g - s}{g - m}$$

where $g$ is the maximum possible number of steps on any tree.

#### Worked Parsimony Example

Four taxa (A, B, C, D) and a binary character matrix, with outgroup O coded 0 for all characters:

| Taxon | Char 1 | Char 2 | Char 3 |
| --- | --- | --- | --- |
| O (outgroup) | 0 | 0 | 0 |
| A | 1 | 1 | 0 |
| B | 1 | 1 | 0 |
| C | 0 | 0 | 1 |
| D | 0 | 0 | 1 |

Candidate tree 1: ((A, B), (C, D)), rooted by O.

- Char 1: one change (gain on the A+B branch) = 1 step.
- Char 2: one change = 1 step.
- Char 3: one change (gain on the C+D branch) = 1 step.
- Total $L = 3$.

Candidate tree 2: ((A, C), (B, D)).

- Char 1 (A and B share state 1): requires 2 independent gains = 2 steps.
- Char 2: 2 steps.
- Char 3 (C and D share state 1): 2 steps.
- Total $L = 6$.

Tree 1 is the most parsimonious and supports the clades (A, B) and (C, D), diagnosed by synapomorphies (chars 1 and 2, and char 3 respectively).

---

### Reading and Interpreting Cladograms

#### Cladogram vs. Phylogram vs. Chronogram

| Tree Type | Branch Length Represents |
| --- | --- |
| **Cladogram** | Nothing (topology only) |
| **Phylogram** | Amount of character change (e.g., substitutions per site) |
| **Chronogram (time tree)** | Time |

#### Common Interpretation Rules

- Relationships are read from **nodes**, not tip order. Branches can rotate around a node without changing the topology.
- **Sister taxa** are defined by shared recent ancestry, not by their position next to each other in a drawn figure.
- Tips do not represent "more advanced" or "more primitive" organisms. Living taxa are all equally the products of the same elapsed time since their divergence.
- A cladogram is a **hypothesis** of relationships, not a fact, and is testable with new data.

**Key Points**

- Three ways to test whether a group is monophyletic on a tree: (1) identify the MRCA of the group; (2) check that every descendant of that node is in the group; (3) if any descendant is excluded, the group is paraphyletic.
- Nested clades form a **hierarchy**, which is why cladistic classification is compatible with Linnaean ranks only when ranks are applied to clades.

---

### Monophyly in Practice: Case Studies

#### Case 1: Birds and "Reptiles"

Molecular and morphological evidence place birds (Aves) within Archosauria as descendants of theropod dinosaurs, closely related to crocodilians. The traditional class "Reptilia" (excluding birds) is therefore **paraphyletic**. Cladistically valid alternatives are:

- Redefine Reptilia (or Sauropsida) to include Aves.
- Use clade names such as **Archosauria**, **Lepidosauria**, **Testudines**, and **Aves**.

#### Case 2: Fishes

"Fish" (Pisces) excludes tetrapods, yet tetrapods descend from within the lobe-finned fishes (Sarcopterygii). Thus "fish" is **paraphyletic**. The lungfish (*Dipnoi*) are more closely related to tetrapods than to ray-finned fishes, such as salmon.

#### Case 3: Prokaryotes

"Prokaryotes" is a grade-based, largely **paraphyletic** grouping. In the three-domain view, Eukarya arose from within or as a sister lineage to Archaea-related lineages (the exact placement is an active research area, with models such as the two-domain "eocyte" tree placing eukaryotes within Archaea). [Inference] Consequently, "prokaryote" is best treated as a descriptive grade rather than a formal clade.

#### Case 4: Convergent Groups

- **Marsupial "moles" and placental moles** share fossorial traits through **convergence**; grouping them would be polyphyletic.
- **Wings** in insects, birds, bats, and pterosaurs are analogous structures that arose independently.

---

### Grades vs. Clades

A **grade** is a group of organisms sharing a similar level of organization or adaptive zone, frequently paraphyletic (e.g., "reptiles," "fishes," "apes" excluding humans). Grades are useful descriptive terms but should not be used as formal taxa in a strict cladistic classification.

| Concept | Basis | Formal Status in Cladistics |
| --- | --- | --- |
| **Clade** | Common ancestry (synapomorphy) | Valid |
| **Grade** | Similar organization or adaptive level | Informal, descriptive only |

---

### Phylogenetic Nomenclature (PhyloCode) vs. Linnaean Classification

| Feature | Linnaean System | PhyloCode |
| --- | --- | --- |
| Basis | Ranks (kingdom, phylum, class, ...) | Clade definitions (node-, branch-, apomorphy-based) |
| Ranks | Required | Not used |
| Definition of names | Type specimens, diagnoses | Explicit reference to ancestors/specifiers on a phylogeny |
| Monophyly | Recommended but not enforced by code | Required |

#### Types of Phylogenetic Definitions

- **Node-based**: "The clade originating with the MRCA of X and Y."
- **Branch-based (stem-based)**: "The clade consisting of X and all organisms sharing a more recent common ancestor with X than with Y."
- **Apomorphy-based**: "The clade originating with the first organism to possess apomorphy Z, inherited by X."

[Inference] Adoption of the PhyloCode remains partial; many researchers use clade-based naming informally within the Linnaean framework.

---

### Common Sources of Error and Limitation

- **Homoplasy**: convergence and reversal can mimic synapomorphy and mislead grouping.
- **Long-branch attraction (LBA)**: rapidly evolving lineages can be spuriously grouped together in parsimony (and sometimes in poorly modeled likelihood) analyses.
- **Incomplete lineage sorting (ILS)**: gene trees may differ from the species tree when speciation events are rapid.
- **Horizontal gene transfer (HGT)** and **hybridization**: violate strictly bifurcating tree assumptions, especially in prokaryotes and many plants.
- **Missing data / fossil incompleteness**: can produce unstable placement of taxa.
- **Character coding subjectivity**: decisions about homology and state boundaries influence the results.
- **Taxon sampling**: sparse sampling can bias tree inference.

**Note**: Behavior and performance of tree-search methods and support values may vary with dataset size, model choice, and software implementation.

---

### Practical Tools and Software

| Task | Common Tools |
| --- | --- |
| Parsimony analysis | PAUP*, TNT, PHYLIP (`dnapars`) |
| Maximum likelihood | RAxML / RAxML-NG, IQ-TREE, PhyML |
| Bayesian inference | MrBayes, BEAST, RevBayes |
| Tree visualization | FigTree, iTOL, ggtree (R), ETE Toolkit (Python) |
| Character mapping | Mesquite, phytools (R) |
| Multiple sequence alignment | MAFFT, MUSCLE, Clustal Omega |

#### Checking Monophyly Programmatically (R, `ape`)

```r
library(ape)

# Read a Newick tree
tree <- read.tree(text = "((Human,Chimp),(Gorilla,(Orangutan,Gibbon)));")

# Test whether a set of tips forms a monophyletic group
is.monophyletic(tree, c("Human", "Chimp"))
# [1] TRUE

is.monophyletic(tree, c("Human", "Gorilla"))
# [1] FALSE
```

**Output**



```
[1] TRUE
[1] FALSE
```

The first test returns `TRUE` because Human and Chimp share an MRCA that has no other descendants. The second returns `FALSE` because the MRCA of Human and Gorilla also includes Chimp (and, in this example, the whole tree), so the group is not closed under descent.

#### Checking Monophyly Programmatically (Python, `ete3`)

```python
from ete3 import Tree

t = Tree("((Human,Chimp),(Gorilla,(Orangutan,Gibbon)));")

is_mono, clade_type, _ = t.check_monophyly(
    values=["Human", "Chimp"], target_attr="name"
)
print(is_mono, clade_type)
```

**Output**



```
True monophyletic
```

`check_monophyly` returns a Boolean plus a classification string (`monophyletic`, `paraphyletic`, or `polyphyletic`). Exact return values may vary by library version.

---

### Illustration of Group Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" aria-label="Monophyly, paraphyly, and polyphyly on a cladogram">
<title>Cladogram Group Types (svg_diagram)</title>
<rect width="640" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="24" text-anchor="middle" font-family="Arial" font-size="15" font-weight="bold">Group Types on a Cladogram (svg_diagram)</text>

<line x1="60" y1="190" x2="120" y2="190" stroke="#333" stroke-width="2" />
<line x1="120" y1="110" x2="120" y2="270" stroke="#333" stroke-width="2" />
<line x1="120" y1="110" x2="200" y2="110" stroke="#333" stroke-width="2" />
<line x1="120" y1="270" x2="200" y2="270" stroke="#333" stroke-width="2" />
<line x1="200" y1="70" x2="200" y2="150" stroke="#333" stroke-width="2" />
<line x1="200" y1="70" x2="300" y2="70" stroke="#333" stroke-width="2" />
<line x1="200" y1="150" x2="260" y2="150" stroke="#333" stroke-width="2" />
<line x1="260" y1="130" x2="260" y2="170" stroke="#333" stroke-width="2" />
<line x1="260" y1="130" x2="300" y2="130" stroke="#333" stroke-width="2" />
<line x1="260" y1="170" x2="300" y2="170" stroke="#333" stroke-width="2" />
<line x1="200" y1="270" x2="300" y2="270" stroke="#333" stroke-width="2" />


<text x="308" y="74" font-family="Arial" font-size="13">A (lamprey)</text>

<text x="308" y="134" font-family="Arial" font-size="13">B (lizard)</text>

<text x="308" y="174" font-family="Arial" font-size="13">C (bird)</text>

<text x="308" y="114" font-family="Arial" font-size="13" fill="#666">(node 2 branch)</text>

<text x="308" y="274" font-family="Arial" font-size="13">D (mammal)</text>


<rect x="440" y="60" width="180" height="150" fill="#f7f7f7" stroke="#999" />
<text x="450" y="80" font-family="Arial" font-size="12" font-weight="bold">Legend</text>
<text x="450" y="102" font-family="Arial" font-size="12">Monophyletic: B + C</text>
<text x="450" y="122" font-family="Arial" font-size="12">(shared MRCA, all descendants)</text>
<text x="450" y="148" font-family="Arial" font-size="12">Paraphyletic: A + B</text>
<text x="450" y="168" font-family="Arial" font-size="12">(excludes descendant C)</text>
<text x="450" y="194" font-family="Arial" font-size="12">Polyphyletic: C + D</text>
<text x="450" y="212" font-family="Arial" font-size="12">(MRCA not included)</text>
</svg>

---

### Best Practices

- Use **explicit outgroups** and justify their selection.
- Code characters transparently and document homology hypotheses.
- Combine **multiple lines of evidence** (morphology, molecular data, fossils) where possible.
- Report **support values** and acknowledge conflicting signals.
- Avoid using **paraphyletic or polyphyletic groups** as formal taxa; when using them descriptively, mark them clearly (e.g., quotation marks: "reptiles," "fishes").
- Distinguish **gene trees** from **species trees**, and consider methods that model ILS (e.g., coalescent-based approaches such as ASTRAL).

---

**Conclusion**

Cladistics provides a rigorous, testable framework for reconstructing evolutionary relationships using shared derived characters (synapomorphies) rather than overall similarity. Monophyly, the inclusion of a common ancestor and all of its descendants, is the criterion that separates valid natural groups (clades) from paraphyletic and polyphyletic assemblages. Understanding character polarity, homology versus homoplasy, and how to read and evaluate cladograms is essential for modern systematics and comparative biology.

**Related Topics**

- Parsimony, Maximum Likelihood, and Bayesian Phylogenetic Inference
- Molecular Phylogenetics and Sequence Alignment
- Molecular Clocks and Divergence Time Estimation
- Homology, Homoplasy, and Convergent Evolution
- Long-Branch Attraction and Model Misspecification
- Species Tree vs. Gene Tree Reconciliation and Incomplete Lineage Sorting
- Phylogenetic Nomenclature and the PhyloCode
- Ancestral State Reconstruction and Character Mapping
- Tree Support Metrics (Bootstrap, Jackknife, Bremer Support, Posterior Probability)
- Phylogenetic Comparative Methods