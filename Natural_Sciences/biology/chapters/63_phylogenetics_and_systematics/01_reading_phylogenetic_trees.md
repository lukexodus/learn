## Reading Phylogenetic Trees


A phylogenetic tree is a branching diagram that represents hypothesized evolutionary relationships among taxa (species, populations, genes, or higher groups) based on shared ancestry. Reading a tree correctly means understanding what its topology, branch lengths, nodes, and support values do and do not communicate. The most common errors in interpreting trees come from treating them as ladders of progress, reading relatedness from the left-to-right order of tips, or confusing similarity with recency of common ancestry. This reference covers tree anatomy and terminology, tree types and formats, how to trace relationships, monophyly and related concepts, branch length interpretation, rooting and polarity, support measures, gene trees versus species trees, networks, and best practices, with worked examples and computational parsing.

---

### Foundations

#### What a Tree Represents

A phylogenetic tree is a **hypothesis** about the pattern of descent from common ancestors. It is inferred from data (morphology, DNA or protein sequences, genomic features) using an optimality criterion or statistical model, and it carries uncertainty.

- **Tips (leaves, terminal nodes, OTUs):** the taxa or sequences sampled (operational taxonomic units).
- **Internal nodes:** hypothetical ancestors at which lineages split (divergence points).
- **Branches (edges):** lineages connecting nodes through time.
- **Root:** the deepest node, representing the common ancestor of all taxa in the tree, present only in rooted trees.
- **Clade:** an ancestor and all of its descendants.

#### Core Terminology

| Term | Definition |
| --- | --- |
| Node | A point at which a lineage splits (internal) or ends (tip) |
| Branch / edge | A line connecting two nodes |
| Root | Node representing the most recent common ancestor (MRCA) of all taxa in the tree |
| Rooted tree | A tree with a designated root, giving direction of time from ancestor to descendants |
| Unrooted tree | A tree showing relationships without specifying the ancestor or direction of evolution |
| Bifurcation | An internal node with exactly two descendant branches |
| Polytomy | An internal node with three or more descendant branches (unresolved or a hard polytomy) |
| Basal node | A node near the root of a tree or clade |
| Sister taxa / sister groups | Two taxa or clades that share an immediate common ancestor not shared with any other taxon |
| Outgroup | A taxon (or taxa) outside the group of interest, used to root the tree |
| Ingroup | The group of primary interest |
| Topology | The branching pattern, independent of branch lengths |
| Most recent common ancestor (MRCA) | The most recent node from which a set of taxa descend |
| Crown group | The MRCA of all living members of a clade and all of that ancestor's descendants |
| Stem group | Extinct lineages (and the lineage) branching off before the crown group's MRCA but after divergence from the closest living relatives |
| Total group | Crown group plus stem group |
| Monophyletic group (clade) | An ancestor and all of its descendants |
| Paraphyletic group | An ancestor and some, but not all, of its descendants |
| Polyphyletic group | A group whose members do not include their MRCA (derived from multiple ancestors) |
| Synapomorphy | A shared derived character state that supports a clade |
| Symplesiomorphy | A shared ancestral character state (uninformative for grouping) |
| Autapomorphy | A derived character state unique to a single terminal taxon |
| Homoplasy | Similarity not due to common ancestry (convergence, parallelism, reversal) |
| Taxon (plural taxa) | Any named group of organisms |
| Cladogram | A tree showing branching pattern only; branch lengths carry no meaning |
| Phylogram | A tree with branch lengths proportional to the amount of character change |
| Chronogram (time tree, ultrametric tree) | A tree with branch lengths proportional to time |

**Key Points**

- A tree is read by **shared ancestry**, not by **similarity**, and not by position on the page.
- The tree describes relationships among the **tips**, and the internal nodes are inferred ancestors, not sampled taxa (unless fossils are treated as ancestors, which is rare and debated).
- Trees are **models**, and every tree has uncertainty even when drawn as a single line diagram.

---

### Anatomy of a Tree

```mermaid
flowchart LR
    R[Root<br/>MRCA of all taxa] --> N1[Internal node 1]
    R --> N2[Internal node 2]
    N1 --> A[Tip A]
    N1 --> B[Tip B]
    N2 --> N3[Internal node 3]
    N2 --> D[Tip D]
    N3 --> C[Tip C]
    N3 --> E[Tip E]
```

In the diagram above:

- **Root:** MRCA of A, B, C, D, E.
- **Node 1:** MRCA of A and B (A and B are sister taxa).
- **Node 3:** MRCA of C and E (C and E are sister taxa).
- **Node 2:** MRCA of C, D, and E; clade (C, E) is sister to D within this clade.
- **Clade (A, B):** sister to clade (C, D, E).

#### Orientations and Drawing Styles

Trees may be drawn in several equivalent formats:

| Style | Description |
| --- | --- |
| Rectangular (square) | Horizontal or vertical axis carries time or divergence; right angles at nodes |
| Slanted (diagonal) | Straight diagonal branches |
| Circular (radial or fan) | Root at center, tips on the circumference; efficient for large trees |
| Curved / cladogram-like | Smoothed branches |
| Bracket or nested-parentheses | Text formats (Newick) |

**All these drawings can represent the same topology.** The orientation (left-to-right, top-to-bottom, bottom-to-top, or circular) carries no evolutionary meaning.

#### Rotating Nodes: Trees Are Mobiles

Each internal node can be **rotated** around its axis without changing the relationships, like a mobile hanging from a ceiling. The order of tips along the page therefore does not indicate relatedness.

```mermaid
flowchart TD
    subgraph T1[Tree drawing 1]
        A1[Root] --> B1[A]
        A1 --> C1[Node X]
        C1 --> D1[B]
        C1 --> E1[C]
    end
    subgraph T2[Tree drawing 2: same topology, node X rotated]
        A2[Root] --> B2[A]
        A2 --> C2[Node X]
        C2 --> E2[C]
        C2 --> D2[B]
    end
```

Both drawings show that B and C are sister taxa and that A is the sister of the (B, C) clade. Swapping B and C does not change anything.

**Key Points**

- **Do not read tips left to right or top to bottom as a sequence** of evolutionary advancement.
- Adjacent tips may be distant relatives if they are separated by a deep node in the tree, and distant tips on the page may be close relatives if the layout places them far apart by rotation.
- Always trace relationships through **nodes** and count shared ancestors, not distance across the page.

---

### Tracing Relationships

#### Rule: Relatedness Is Determined by Recency of Common Ancestry

To determine which of two taxa is more closely related to a third, find the MRCA of each pair. The pair whose MRCA is **more recent** (closer to the tips) is more closely related.

Example tree in Newick format: `((A,B),(C,D));`

- A and B share a recent common ancestor (node 1).
- C and D share a recent common ancestor (node 2).
- All four share a deeper common ancestor (the root).
- A is more closely related to B than to C or D.

For a tree `(A,(B,C));` (three taxa, rooted):

- B and C are sister taxa.
- A is equally related to B and C (both are more distantly related to A than to each other).

#### Worked Example: Reading a Five-Taxon Tree

Newick: `(((Human,Chimp),Gorilla),Orangutan),Gibbon);` (simplified great ape and gibbon relationships, not a claim about all branch lengths)

Steps:

1. Identify the root (outermost parentheses): the MRCA of all five taxa.
2. Innermost pair: (Human, Chimp) share the most recent common ancestor among all pairs, so they are sister taxa.
3. Next: Gorilla joins (Human, Chimp), forming the clade (Human, Chimp, Gorilla).
4. Then Orangutan joins that clade.
5. Gibbon is the sister of the whole (Orangutan, Gorilla, Chimp, Human) clade in this simplified arrangement.

Conclusions:

- Humans are more closely related to chimpanzees than to gorillas (their MRCA is more recent).
- Chimpanzees are not "ancestors" of humans; both are tips and share a common ancestor.
- "Great apes" without humans would be a **paraphyletic** grouping if it excluded humans but included chimps, gorillas, and orangutans (in this tree it excludes a descendant of an ancestor within the group).

#### Sister Groups and Relative Position

The **sister group** of a clade is the clade that arose from the immediately preceding split. Sister groups are **equally old** (they diverged from a common ancestor at the same time), regardless of how many species they contain or how different they look. This means:

- No extant taxon is "primitive" or "advanced" relative to its sister.
- A lineage with few species and old-looking traits (e.g., *Ginkgo*, coelacanth) is not "ancestral" to its species-rich sister group.

**Key Points**

- Two taxa are **sister taxa** only if they share a most recent common ancestor that is not shared with any other taxon in the tree.
- A **node** is a claim that its descendants share an ancestor; a tip sitting next to another on the page is not necessarily a sister.

---

### Monophyly, Paraphyly, and Polyphyly

```mermaid
flowchart TD
    A[Grouping types] --> B[Monophyletic<br/>ancestor plus ALL descendants]
    A --> C[Paraphyletic<br/>ancestor plus SOME descendants]
    A --> D[Polyphyletic<br/>members from different ancestors<br/>MRCA excluded]
    B --> B1[Example: Mammalia, Aves]
    C --> C1[Example: traditional Reptilia excluding birds,<br/>Pisces excluding tetrapods]
    D --> D1[Example: warm-blooded animals grouping birds and mammals,<br/>flying vertebrates grouping birds, bats, pterosaurs]
```

| Group type | Definition | Contains MRCA? | Contains all descendants? | Example |
| --- | --- | --- | --- | --- |
| Monophyletic (clade) | Ancestor and all descendants | Yes | Yes | Mammals; birds; angiosperms |
| Paraphyletic | Ancestor and some (not all) descendants | Yes | No | "Reptiles" excluding birds; "fish" excluding tetrapods; "dicots" as traditionally defined |
| Polyphyletic | Members derived from different ancestors, excluding the MRCA of the group | No | Not applicable | "Warm-blooded animals" (birds + mammals); "flying vertebrates" (birds + bats + pterosaurs); "trees" (woody plants) |

**How to test a group on a tree:** Select the tips in the group and find their MRCA node. If **all** descendants of that node are in the group, it is monophyletic. If the MRCA node has descendants outside the group, the group is paraphyletic or polyphyletic depending on whether the group members trace back to one lineage or multiple lineages **[Inference: this simple test works for a single defined tip set; formal definitions can depend on the taxon sampling in the tree]**.

Worked example: Tree `(((Frog,(Lizard,(Crocodile,Bird))),Mouse),Fish);` (illustrative arrangement).

- Group {Lizard, Crocodile, Bird}: MRCA node includes exactly these three tips, so monophyletic (a reptile-including-birds clade).
- Group {Lizard, Crocodile}: MRCA node also contains Bird, which is outside the group, so the group is **paraphyletic** (a "traditional reptile" style grouping).
- Group {Bird, Mouse}: MRCA is deep and includes Frog, Lizard, and Crocodile, which are not in the group, and the two members are derived from different lineages, so the group is **polyphyletic** ("warm-blooded" grouping).

**Key Points**

- Modern systematics aims for **monophyletic** taxa, though paraphyletic groups persist in common language ("fish," "reptiles") and in some taxonomic conventions.
- Paraphyly is often a signal of retained ancestral traits: paraphyletic groups are typically defined by shared **symplesiomorphies** (ancestral traits).
- Polyphyletic groups are typically defined by **convergent** traits.

---

### Characters and Character Support

#### Types of Shared Characters

| Character type | Meaning | Informative for grouping? |
| --- | --- | --- |
| Synapomorphy | Shared derived state (evolved in a common ancestor) | Yes |
| Symplesiomorphy | Shared ancestral state | No |
| Autapomorphy | Unique derived state in one taxon | No (for grouping), useful for diagnosing the taxon |
| Homoplasy | Similar state through independent evolution or reversal | Misleading if mistaken for synapomorphy |

**Example:** Presence of hair is a synapomorphy of mammals; the vertebral column is a symplesiomorphy shared by mammals with fish (informative for vertebrates as a whole but not for grouping mammals to the exclusion of fish); wings in bats and birds are a homoplasy (convergent), not evidence of a bat–bird clade.

#### Mapping Characters on a Tree

Characters can be optimized onto a tree to infer where a state likely changed.

- **Parsimony reconstruction** assigns states to internal nodes to minimize the number of changes (steps).
- **Likelihood and Bayesian reconstruction** compute probabilities of states at nodes under an evolutionary model.

The tree length (parsimony score) counts the number of changes along the tree:

$$L = \sum_{c=1}^{C}\ \sum_{\text{branches } b}\ \delta_{c,b}$$

where $\delta_{c,b} = 1$ if character $c$ changes state along branch $b$ (as inferred), and $C$ is the number of characters.

The **consistency index** (CI) and **retention index** (RI) summarize homoplasy:

$$CI = \frac{m}{s}, \qquad RI = \frac{g - s}{g - m}$$

where $m$ is the minimum possible number of steps for the character on any tree, $s$ is the observed number of steps on the tree, and $g$ is the maximum possible number of steps. CI = 1 indicates no homoplasy.

Worked example: A binary character has minimum $m = 1$ step. On the tree, it requires $s = 3$ steps (two extra steps due to convergence). Then $CI = 1/3 \approx 0.33$, indicating substantial homoplasy.

---

### Branch Lengths

The meaning of branch length depends on the tree type.

| Tree type | Branch length represents | Scale bar units | Tips align? |
| --- | --- | --- | --- |
| Cladogram | Nothing (topology only) | None | Often yes (for aesthetics) |
| Phylogram (additive tree) | Amount of character change (e.g., substitutions per site) | Substitutions per site or steps | No |
| Chronogram (time tree, ultrametric) | Elapsed time (e.g., millions of years) | Myr | Yes (all extant tips equidistant from the root) |
| Tree with fossils (tip-dated) | Time, with extinct tips ending at their ages | Myr | No (fossil tips end earlier) |

#### Reading Phylogram Branch Lengths

Path length between two tips is the sum of the branch lengths along the path through their MRCA. For substitutions per site, patristic distance between tips $i$ and $j$:

$$d_{ij} = \sum_{b \in \text{path}(i,j)} \ell_b$$

Worked example: Tips A and B share a node; branch lengths from the node to A and B are 0.05 and 0.03 substitutions per site. Patristic distance $d_{AB} = 0.05 + 0.03 = 0.08$ substitutions per site.

**Interpretation cautions:**

- Long branches indicate **more change**, not necessarily more time: different lineages evolve at different rates (rate heterogeneity).
- In a phylogram, extant sister taxa can have different branch lengths even though they diverged at the same time (they have had equal time but different amounts of change).
- **Long-branch attraction (LBA):** rapidly evolving lineages may be erroneously grouped together because of convergent (homoplastic) changes, especially in parsimony analyses (Felsenstein, 1978). **[Inference: model-based methods reduce but do not eliminate LBA.]**

#### Reading Chronograms

In an ultrametric time tree:

- The **horizontal axis (or radial distance)** represents time.
- Node position gives a **divergence-time estimate**, usually with an uncertainty interval (e.g., 95% highest posterior density, HPD, bars at nodes).
- Sister lineages have the same age at their shared node, but lineages after the split can accumulate different numbers of speciation events.

Time to MRCA of taxa $i$ and $j$ from divergence:

$$T_{ij} = \text{height of the MRCA node above the tips}$$

Two extant taxa's divergence time equals the node age; the **total branch length** between them is $2T_{ij}$ (the path up to the MRCA and back down).

Worked example: The MRCA node of humans and chimpanzees is dated at 6.5 Myr (illustrative value). The path length between them is $2 \times 6.5 = 13$ Myr, but the divergence time is 6.5 Myr, not 13.

**Key Points**

- Always check the **scale bar** and the legend: it tells whether branch lengths represent time, substitutions, or nothing.
- In a cladogram, do not interpret branch lengths.
- Divergence times are **estimates**, dependent on calibrations (fossils, geological events), clock models, and priors.

---

### Rooting and Polarity

#### Unrooted Trees

An unrooted tree shows the relationships among taxa but not the direction of evolutionary change or the ancestor. The number of possible **unrooted binary trees** for $n$ taxa is

$$U(n) = (2n - 5)!! = 3 \times 5 \times 7 \times \cdots \times (2n - 5), \quad n \ge 3$$

and the number of **rooted binary trees** is

$$R(n) = (2n - 3)!! = 3 \times 5 \times \cdots \times (2n - 3)$$

| Number of taxa $n$ | Unrooted trees $U(n)$ | Rooted trees $R(n)$ |
| --- | --- | --- |
| 3 | 1 | 3 |
| 4 | 3 | 15 |
| 5 | 15 | 105 |
| 6 | 105 | 945 |
| 10 | 2,027,025 | 34,459,425 |
| 20 | $\approx 2.2 \times 10^{20}$ | $\approx 8.2 \times 10^{21}$ |

The rapidly growing tree space explains why heuristic search algorithms are needed.

Worked example: For $n = 5$: $U(5) = 3 \times 5 = 15$ (using $(2 \cdot 5 - 5)!! = 5!! = 15$) and $R(5) = 7!! = 7 \times 5 \times 3 \times 1 = 105$.

An unrooted tree with $n$ taxa has $n$ tips, $n - 2$ internal nodes (if fully bifurcating), and $2n - 3$ branches. A rooted binary tree has $n$ tips, $n - 1$ internal nodes (including the root), and $2n - 2$ branches.

#### Rooting Methods

| Method | Description | Caveats |
| --- | --- | --- |
| Outgroup rooting | Place the root on the branch leading to a taxon (outgroup) known to be outside the ingroup | Outgroup choice matters; distant outgroups can cause LBA; ingroup monophyly assumed |
| Midpoint rooting | Place the root at the midpoint of the longest path between any two tips | Assumes a roughly constant rate (clock-like) |
| Molecular clock rooting | Use a relaxed or strict clock to find the root position that best fits clock-like evolution | Sensitive to rate variation |
| Non-reversible substitution models | Root placed by model asymmetries (e.g., non-reversible models in IQ-TREE, or the `rootstrap`) | Requires sufficient signal |
| Duplication-based rooting | For gene families, root by using gene duplication and known species relationships | Requires known species tree |
| Ancestral-state and stratigraphic methods | Use fossil ages or morphology | Depends on fossil record quality |
| Paralog rooting | Root using an ancient duplicate (e.g., root the tree of life using paralogous elongation factors) | Complex and contested |

**Effect of the root:** moving the root changes which groups are monophyletic (in the rooted sense) and the polarity of character change, but not the unrooted topology.

```mermaid
flowchart TD
    A[Unrooted tree: taxa A B C D E] --> B{Where to place the root?}
    B --> C[Branch to outgroup E]
    B --> D[Midpoint of longest path]
    B --> E[Other branch]
    C --> F[Rooted tree 1:<br/>ingroup = A B C D]
    D --> G[Rooted tree 2]
    E --> H[Rooted tree 3]
    F --> I[Different monophyletic groups<br/>and character polarity]
    G --> I
    H --> I
```

**Key Points**

- An unrooted tree cannot tell you which taxa are "basal" or "ancestral."
- A **basal** lineage (sister to the rest of the clade) is not "primitive"; it simply diverged earliest from the remaining lineages and has had as much time to evolve as any other extant lineage.
- Root uncertainty is common and should be reported.

---

### Support Values

Nodes in an inferred tree carry a measure of confidence. Different methods produce values with different meanings.

| Support metric | Method | Interpretation | Common thresholds |
| --- | --- | --- | --- |
| Bootstrap proportion (BP) | Resample characters with replacement, re-infer the tree, and count how often the clade appears | Robustness of the clade to resampling of the data (not the probability that the clade is true) | ≥70% moderate; ≥90% strong (conventional; disputed) |
| Ultrafast bootstrap (UFBoot) | Approximate bootstrap in IQ-TREE | Less conservative than the standard bootstrap | ≥95% considered reliable by the IQ-TREE authors |
| Posterior probability (PP) | Bayesian analysis (MrBayes, BEAST, RevBayes) | Probability of the clade given the data, model, and priors | ≥0.95 often reported as strong |
| SH-aLRT | Approximate likelihood ratio test with Shimodaira–Hasegawa correction | Support for a branch relative to alternatives | ≥80% |
| aBayes | Approximate Bayes branch test | Bayesian-like branch support | ≥0.95 |
| Jackknife | Delete characters or taxa and re-infer | Similar to bootstrap |  |
| Bremer support (decay index) | Number of extra steps needed to lose a clade in parsimony | Higher = stronger |  |
| Gene concordance factor (gCF) | Fraction of gene trees supporting a branch | Measures gene-tree agreement |  |
| Site concordance factor (sCF) | Fraction of informative sites supporting a branch | Complements bootstrap |  |
| Quartet support (e.g., ASTRAL local posterior probability, quartet score) | Fraction of quartets in gene trees agreeing with a branch | Used in species-tree inference under the multispecies coalescent |  |
| Internode certainty (IC) | Entropy-based measure of conflict |  |  |

Bootstrap support is estimated as

$$BP = \frac{\text{number of bootstrap trees containing the clade}}{\text{total number of bootstrap replicates}} \times 100\%$$

**Worked example:** In 1,000 bootstrap replicates, a clade (A, B) appears in 940 trees, giving $BP = 94\%$.

**Interpretation notes:**

- Bootstrap and posterior probability are **not equivalent**: posterior probabilities tend to be higher than bootstrap values for the same clade, and can be overconfident under model misspecification.
- **High support does not mean the clade is correct** in the presence of systematic error (e.g., LBA, compositional bias, model misspecification, or incomplete lineage sorting). Support reflects statistical stability given the data and model, not truth.
- **Low support** may reflect a real biological signal (rapid radiation with short internodes, incomplete lineage sorting, hybridization) or a lack of informative data.
- Support values are often displayed at nodes (e.g., "94/1.00" for BP/PP), or by color or symbol; check the legend.

```mermaid
flowchart TD
    A[Low support at a node] --> B{Possible causes}
    B --> C[Insufficient data<br/>few informative sites]
    B --> D[Rapid radiation<br/>short internode]
    B --> E[Incomplete lineage sorting<br/>gene tree conflict]
    B --> F[Hybridization and introgression]
    B --> G[Conflicting signal<br/>homoplasy, model misfit]
    C --> H[Collect more data]
    D --> I[Use coalescent-aware methods]
    E --> I
    F --> J[Use network methods]
    G --> K[Better models, site filtering]
```

---

### Gene Trees, Species Trees, and Networks

#### Gene Tree versus Species Tree

A **gene tree** shows the history of a particular gene or locus, whereas a **species tree** shows the history of species divergence. They can differ.

Causes of gene tree–species tree discordance:

| Cause | Description |
| --- | --- |
| Incomplete lineage sorting (ILS) | Ancestral polymorphism persists through successive speciation events, so gene lineages coalesce before (deeper than) speciation events |
| Gene duplication and loss | Paralogs mistaken for orthologs produce misleading trees |
| Horizontal gene transfer (HGT) | Transfer of genes between distant lineages (especially in prokaryotes) |
| Hybridization and introgression | Gene flow between species after divergence |
| Estimation error | Homoplasy, model misspecification, or insufficient data |

The **multispecies coalescent** predicts the probability of gene tree topologies given a species tree. For three species with an internal branch of length $T$ (in coalescent units, where one coalescent unit is $2N_e$ generations for diploids), the probability that a gene tree matches the species tree is

$$P(\text{concordant}) = 1 - \tfrac{2}{3}\,e^{-T}$$

and each of the two discordant topologies has probability $\tfrac{1}{3}e^{-T}$.

Worked example: If $T = 0.5$ coalescent units, then $e^{-0.5} = 0.6065$, so $P(\text{concordant}) = 1 - \tfrac{2}{3}(0.6065) = 0.596$, and each discordant topology has probability $0.202$. So even with **no error**, about 40% of gene trees are expected to disagree with the species tree when the internode is short. With $T = 2$: $e^{-2} = 0.1353$, $P(\text{concordant}) = 0.910$, so ILS matters much less.

**Anomaly zone:** for four or more taxa, there are species-tree conditions where the most common gene-tree topology differs from the species-tree topology (Degnan & Rosenberg, 2006), so simple majority-rule of gene trees (concatenation or "democratic vote") can be misleading.

**Key Points**

- A gene tree is not the species tree; the species tree is inferred by methods that model discordance (ASTRAL, SVDquartets, StarBEAST, BPP, and others).
- **Concatenation** (combining genes into one supermatrix) can be misleading under high ILS (positively misleading), although it often performs well in practice; both concatenation and coalescent methods are commonly reported.
- In multigene families, the tree of **orthologs** reflects speciation, and **paralogs** reflect duplication; nodes in gene family trees can be labeled as speciation or duplication events.

```mermaid
flowchart TD
    A[Species tree:<br/>ancestral population with polymorphism] --> B[Speciation 1]
    B --> C[Speciation 2]
    D[Gene lineages coalesce in ancestral populations] --> E{Coalescence before<br/>previous speciation?}
    E -->|Yes, deep coalescence| F[Discordant gene tree<br/>incomplete lineage sorting]
    E -->|No| G[Concordant gene tree]
```

#### Networks and Reticulation

Not all evolutionary history is tree-like. **Phylogenetic networks** allow reticulation events such as hybridization, introgression, HGT, and recombination.

| Network type | Description | Use |
| --- | --- | --- |
| Split network (e.g., NeighborNet) | Displays conflicting signals as boxes (data-display networks) | Exploratory visualization of conflict |
| Explicit (evolutionary) network | Nodes with two parents represent hybridization or HGT | Inferring reticulate evolution (PhyloNet, SNaQ, PhyloNetworks) |
| Admixture graph | Population tree with admixture edges | Population genomics (TreeMix, AdmixTools) |
| Ancestral recombination graph (ARG) | Records genealogies of each locus along the genome, including recombination | Population genetics |

Reading a network: a node with two incoming edges marks a hybrid or reticulation node; edge labels give inheritance probabilities ($\gamma$) indicating the proportion of the genome derived from each parent.

---

### Trees of Populations, Genes, and Species: Contexts

| Tree type | Tips are | Internal nodes represent | Special notes |
| --- | --- | --- | --- |
| Species tree | Species | Speciation events | Assumes a bifurcating history |
| Gene tree | Alleles or sequences | Coalescent events (within species) or speciation or duplication (between species) | May differ from the species tree |
| Population tree | Populations | Population splits, with gene flow possible | Often displays admixture edges |
| Pedigree or genealogy | Individuals | Reproduction events | Very fine scale |
| Viral phylodynamic tree | Sampled viral sequences | Transmission or coalescent events | Branch lengths in calendar time; tips are heterochronous (sampled at different times) |
| Cell lineage tree | Cells | Cell divisions | Used in development and cancer |
| Tree of life | Major lineages | Ancient divergences | Roots contested; HGT prominent in prokaryotes |
| Language tree | Languages | Language splits | Analogy with biological phylogeny |

**Key Points**

- Ensure you know what the tips represent.
- In gene trees, a node may represent a **duplication** rather than a speciation event.
- In viral trees, tips are **time-stamped**, and the axis may be in calendar years (tip dates vary).

---

### Common Misreadings of Trees

```mermaid
flowchart TD
    A[Common misreadings] --> B[Ladder or march of progress<br/>left-to-right order means advancement]
    A --> C[Adjacent tips are closest relatives]
    A --> D[Similarity equals relatedness]
    A --> E[Taxa on tree are ancestors of each other]
    A --> F[Long branch means old or primitive]
    A --> G[Basal means primitive]
    A --> H[Tree depicts a single true history with certainty]
    A --> I[Node count equals evolutionary distance in time]
```

| Misreading | Why it is wrong | Correct reading |
| --- | --- | --- |
| "The taxon on the right is the most advanced" | Tip order is arbitrary because nodes can rotate | All extant tips are equally evolved (equal time since the root) |
| "Adjacent tips are closest relatives" | Adjacency depends on layout | Trace to the MRCA |
| "Chimps evolved into humans" | Both are tips; they share a common ancestor | They are sister lineages |
| "Basal taxa are primitive or ancestral" | Basal lineages have evolved as long as any other | Basal only refers to branching order relative to the root |
| "Most similar taxa are most closely related" | Similarity may arise from ancestral retention or convergence | Use shared derived characters (synapomorphies) |
| "Number of nodes between two tips equals evolutionary time" | Node counts depend on sampling and speciation rates | Use branch lengths in a chronogram for time |
| "Long branches mean old lineages" | Branch length in a phylogram reflects change, not necessarily time | Check scale bar and tree type |
| "A species-poor sister group is 'living fossil' ancestral form" | Sister groups have equal age | Species richness does not indicate primitiveness |
| "Node support is the probability that a clade is real" | Bootstrap is not the probability of truth | Support measures stability under resampling or posterior probability under a model |
| "The tree shows which taxon gave rise to which" | Unless fossils are treated as ancestors, tips are terminal | Trees show branching order |
| "Missing taxa do not matter" | Taxon sampling affects topology, branch lengths, and dates | Consider sampling density |

---

### Practical Guide to Reading a Tree

A stepwise approach:

1. **Identify the tree type:** cladogram, phylogram, or chronogram; rooted or unrooted; species, gene, or population tree.
2. **Read the scale bar and axis labels:** determine what branch lengths mean.
3. **Locate the root** (or note that it is unrooted) and the outgroup.
4. **Identify clades:** pick a node and list all descendants.
5. **Find sister groups:** determine which groups share an immediate common ancestor.
6. **Check support values:** identify well-supported and poorly supported nodes.
7. **Trace relationships between focal taxa** by finding their MRCA.
8. **Test named groups** for monophyly, paraphyly, or polyphyly.
9. **Map characters** if provided, and identify synapomorphies.
10. **Consider caveats:** taxon sampling, gene versus species tree, model and data limitations, possible reticulation.

#### Checklist Table

| Question | Where to look |
| --- | --- |
| What does branch length mean? | Scale bar, figure legend, methods |
| Which are the closest relatives of taxon X? | Find the MRCA of X and each candidate; choose the most recent |
| Is group G a clade? | Check that all descendants of the MRCA of G's members are in G |
| How old is the split between A and B? | Node height in a chronogram (with confidence interval) |
| How reliable is a node? | Support values (bootstrap, posterior probability, concordance factors) |
| What is the outgroup? | Usually the first branch off the root, or labeled |
| Are there polytomies? | Nodes with more than two descendants (soft: unresolved; hard: simultaneous divergence) |

---

### Text Representations of Trees: Newick and Others

#### Newick Format

The **Newick** (New Hampshire) format encodes trees using nested parentheses.

- Each internal node is enclosed in parentheses, with descendants separated by commas.
- Branch lengths follow a colon (`:`).
- The tree ends with a semicolon.
- Support values are typically placed after the closing parenthesis (as an internal node label).

Examples:

| Newick | Meaning |
| --- | --- |
| `(A,B,C);` | Unrooted (or rooted with a trifurcation) tree of three taxa |
| `((A,B),C);` | Rooted tree; A and B are sisters; C is the outgroup |
| `((A:0.1,B:0.2):0.05,C:0.3);` | Same topology with branch lengths |
| `((A:0.1,B:0.2)95:0.05,C:0.3);` | Internal node labeled with support 95 |
| `((A,B)Clade1,C)Root;` | Internal nodes with names |
| `(A,(B,(C,D)));` | Pectinate (ladder-like) rooted tree |

Other formats include **NEXUS** (with tree blocks and translation tables), **PhyloXML**, **NeXML**, and **Nexml**, and **extended Newick** for networks (with `#H1` hybrid node labels).

#### Parsing a Newick Tree: Worked Example

Given `(((A:0.1,B:0.1):0.2,C:0.3):0.1,D:0.4);`:

- A and B: sister taxa, each with branch length 0.1; their MRCA node is joined to C via a branch of length 0.2 (from the (A,B) node to the (A,B,C) node).
- C: branch length 0.3 from the (A,B,C) node.
- D: branch length 0.4 from the root.
- Total patristic distance A–B: $0.1 + 0.1 = 0.2$.
- Total patristic distance A–C: $0.1 + 0.2 + 0.3 = 0.6$.
- Total patristic distance A–D: $0.1 + 0.2 + 0.1 + 0.4 = 0.8$.

**Check ultrametricity:** distances from the root to each tip: A: $0.1 + 0.2 + 0.1 = 0.4$; B: $0.4$; C: $0.3 + 0.1 = 0.4$; D: $0.4$. All tip-to-root distances equal 0.4, so this is an ultrametric (clock-like) tree.

#### Computational Example: Parsing and Querying a Tree

```python
import re
from collections import defaultdict

class Node:
    def __init__(self, name=None, length=0.0):
        self.name = name
        self.length = length
        self.children = []
        self.parent = None

def parse_newick(s):
    """Minimal Newick parser (supports names, branch lengths, and internal labels)."""
    s = s.strip().rstrip(";")
    pos = 0

    def parse_subtree(i):
        node = Node()
        if s[i] == "(":
            i += 1
            while True:
                child, i = parse_subtree(i)
                child.parent = node
                node.children.append(child)
                if s[i] == ",":
                    i += 1
                    continue
                elif s[i] == ")":
                    i += 1
                    break
        m = re.match(r"([^:,()]*)", s[i:])
        label = m.group(1)
        i += len(label)
        node.name = label if label else None
        if i < len(s) and s[i] == ":":
            m = re.match(r":([0-9eE+.\-]+)", s[i:])
            node.length = float(m.group(1))
            i += len(m.group(0))
        return node, i

    root, _ = parse_subtree(0)
    return root

def tips(node):
    if not node.children:
        return [node]
    out = []
    for c in node.children:
        out.extend(tips(c))
    return out

def path_to_root(node):
    path = []
    while node is not None:
        path.append(node)
        node = node.parent
    return path

def mrca(a, b):
    ancestors_a = set(id(n) for n in path_to_root(a))
    for n in path_to_root(b):
        if id(n) in ancestors_a:
            return n
    return None

def patristic(a, b):
    m = mrca(a, b)
    dist = 0.0
    for start in (a, b):
        n = start
        while n is not m:
            dist += n.length
            n = n.parent
    return dist

def is_monophyletic(root, group_names):
    tip_nodes = {t.name: t for t in tips(root)}
    members = [tip_nodes[n] for n in group_names]
    anc = members[0]
    for t in members[1:]:
        anc = mrca(anc, t)
    descendant_names = {t.name for t in tips(anc)}
    return descendant_names == set(group_names), descendant_names

newick = "(((A:0.1,B:0.1):0.2,C:0.3):0.1,D:0.4);"
root = parse_newick(newick)
tip_by_name = {t.name: t for t in tips(root)}

print("Patristic A-B:", round(patristic(tip_by_name["A"], tip_by_name["B"]), 3))
print("Patristic A-C:", round(patristic(tip_by_name["A"], tip_by_name["C"]), 3))
print("Patristic A-D:", round(patristic(tip_by_name["A"], tip_by_name["D"]), 3))
print("Monophyly of {A,B}:", is_monophyletic(root, ["A", "B"]))
print("Monophyly of {A,C}:", is_monophyletic(root, ["A", "C"]))
```

**Output**



```
Patristic A-B: 0.2
Patristic A-C: 0.6
Patristic A-D: 0.8
Monophyly of {A,B}: (True, {'A', 'B'})
Monophyly of {A,C}: (False, {'A', 'B', 'C'})
```

**Interpretation:** {A, B} is monophyletic because its MRCA node has only A and B as descendants. {A, C} is not monophyletic because its MRCA node also contains B, so {A, C} would be paraphyletic relative to the clade (A, B, C) (or polyphyletic, depending on how the group is defined relative to a wider taxonomy). The patristic distances match the manual calculation above. Established libraries (Biopython `Bio.Phylo`, `ete3`/`ete4`, `dendropy`, R packages `ape`, `phytools`, `ggtree`) implement these operations robustly and support large trees.

---

### Software for Visualizing and Reading Trees

| Tool | Platform | Notes |
| --- | --- | --- |
| FigTree | Desktop | Simple viewer, supports node labels and time axes |
| iTOL (Interactive Tree of Life) | Web | Annotation, circular layouts, large trees |
| ggtree (R) | R | Publication-quality tree plots with annotations |
| ape / phytools (R) | R | Analysis and plotting |
| ETE Toolkit (Python) | Python | Programmatic tree analysis and visualization |
| Biopython `Bio.Phylo` | Python | Parsing and basic manipulation |
| DendroPy | Python | Tree manipulation, simulation |
| Dendroscope | Desktop | Large trees and networks |
| Archaeopteryx | Java | Tree viewer with annotation |
| TreeViewer, MEGA | Desktop | Multiple functions |
| Icytree | Web | Fast, interactive |

---

### Worked Example: Interpreting a Published-Style Tree

Suppose a phylogram (rooted with outgroup O) is given in Newick:

`(O:0.30,((A:0.05,B:0.06)98:0.02,(C:0.04,D:0.10)72:0.03)100:0.04);`

Reading:

1. **Rooted with outgroup O** (branching first with a branch length of 0.30).
2. The ingroup clade (A, B, C, D) has support 100 (well supported).
3. Within the ingroup, (A, B) is a clade (support 98) and (C, D) is a clade (support 72; moderate support).
4. A and B are sister taxa; C and D are sister taxa; (A, B) is sister to (C, D).
5. Branch lengths (a phylogram, in substitutions per site): D has a longer terminal branch (0.10) than C (0.04), so D has experienced more change since the split from C, despite the two having diverged at the same time.
6. Patristic distance C–D: $0.04 + 0.10 = 0.14$; A–B: $0.05 + 0.06 = 0.11$; A–C: $0.05 + 0.02 + 0.03 + 0.04 = 0.14$.
7. Because the tree is a phylogram (not ultrametric), branch lengths do not show time; different rates across lineages are implied.

Conclusion: the tree supports the hypothesis that A and B are sister taxa within an ingroup clade, with moderate support for (C, D). **[Inference]** The lower support for (C, D) could reflect the long branch of D (possible long-branch effects), which should be evaluated with additional data or alternative models.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Phylogenetic trees show which species evolved from which living species | Tips are contemporary lineages sharing common ancestors, and internal nodes are hypothetical ancestors |
| A tree is a fact | It is a hypothesis with uncertainty |
| Higher bootstrap means truth | Higher bootstrap means stability under resampling; systematic errors can still yield high support |
| Trees with different layouts differ in relationships | They are identical if topology is identical |
| Time increases from left to right in all trees | Direction depends on the figure; check the axis (root-to-tip) |
| An extant species can be ancestral to another extant species | Both are terminal lineages of the same age since their common ancestor |
| Cladograms and phylograms convey the same information | Only phylograms and chronograms convey branch-length information |
| Species trees always match gene trees | Discordance is common because of ILS, duplication, HGT, and introgression |
| All groupings in a tree should be given taxonomic names | Only well-supported monophyletic groups are typically named |

---

### Study Questions

1. Draw two different layouts of the tree `((A,B),(C,D));` and explain why they represent the same relationships.
2. Given the tree `(((A,B),C),D);`, list all clades (monophyletic groups) and identify the sister group of A.
3. Explain why "fish" (excluding tetrapods) is a paraphyletic group, using a simple tree of a shark, a tuna, a lungfish, and a mouse.
4. What is the difference between a cladogram, a phylogram, and a chronogram? Which would you use to estimate divergence time?
5. Calculate the number of possible rooted and unrooted binary trees for 7 taxa.
6. A tree shows two extant sister taxa: one with a long branch and one with a short branch (phylogram). Interpret what this means about time and rate.
7. Explain why a bootstrap value of 100% does not guarantee that a clade is real. Give two possible causes of a highly supported but incorrect clade.
8. For three species with an internal branch length of 0.3 coalescent units, calculate the probability that a gene tree matches the species tree under the multispecies coalescent.
9. Describe three methods for rooting a phylogenetic tree and give one limitation of each.
10. From the Newick tree `((A:0.2,B:0.2):0.3,(C:0.1,D:0.1):0.4);`, compute the patristic distance between A and C, and determine whether the tree is ultrametric.
11. Explain what a hybrid node in a phylogenetic network represents and how inheritance probabilities are interpreted.
12. Why might a well-supported gene tree disagree with the species tree? Provide at least three biological explanations.

---

**Conclusion**

Reading a phylogenetic tree correctly depends on understanding that relationships are defined by shared ancestry at nodes, not by proximity of tips or the order in which they are drawn. Key skills include identifying the tree type and what branch lengths represent, locating the root, tracing the most recent common ancestor of taxa of interest, recognizing sister groups and testing for monophyly, paraphyly, and polyphyly, and interpreting support values as measures of statistical stability rather than truth. Trees inferred from a single gene may differ from the species tree because of incomplete lineage sorting, duplication, horizontal transfer, and introgression, and networks or coalescent-based methods help represent these complexities. Avoiding common misreadings (ladders of progress, primitive versus advanced taxa, tip adjacency as relatedness) is essential to sound evolutionary inference. **[Inference]** As genomic datasets grow, the interpretation of trees increasingly requires attention to model adequacy, gene-tree conflict, and reticulation, and conclusions should be presented alongside measures of uncertainty.

**Related Topics**

- Tree-building methods: distance, parsimony, maximum likelihood, and Bayesian inference
- Molecular clocks and divergence-time estimation
- Cladistics: synapomorphy, homoplasy, and character polarity
- Multispecies coalescent and species tree inference
- Phylogenetic networks and reticulate evolution
- Ancestral state reconstruction and comparative methods
- Taxonomy and phylogenetic nomenclature (PhyloCode)
- Phylogenomics: supermatrix versus supertree approaches
- Tree visualization and annotation tools
- Phylodynamics and viral phylogenetics