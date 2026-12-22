## Gene Trees and Species Trees


### Overview

A **gene tree** is a phylogeny describing the evolutionary history of a single genomic region (a gene, locus, or non-recombining segment) sampled from one or more individuals per species. A **species tree** describes the branching history of the populations or species themselves. The two are not the same object. Each gene tree is a genealogy embedded within the species tree, and its branching pattern and divergence times can differ from the species tree for biological and methodological reasons.

The relationship between them is the foundation of modern phylogenomics. Concatenating loci and treating the result as a single history is justified only if discordance is low or well behaved. Otherwise, methods that model how gene trees arise within a species tree are needed.

The major biological processes that make gene trees differ from the species tree are:

- **Incomplete lineage sorting (ILS):** ancestral genetic polymorphism persists through successive speciation events, so lineages do not necessarily coalesce in the order of speciation.
- **Gene duplication and loss (DL):** paralogous copies create gene tree branches that do not correspond to speciation events.
- **Horizontal gene transfer (HGT):** genes move between lineages by non-vertical inheritance.
- **Hybridization and introgression:** gene flow between lineages introduces genealogies that cross species boundaries.

**Key Points**

- The divergence of two gene copies always predates (or equals) the divergence of the species carrying them, because gene lineages must trace back into the ancestral population.
- Under the **multispecies coalescent (MSC)** model, the probability of each gene tree topology is a function of the species tree topology and its internal branch lengths in coalescent units.
- Short internal branches in large ancestral populations produce high ILS. In the **anomaly zone**, the most probable gene tree topology can differ from the species tree topology.
- Species tree inference methods fall into four families: concatenation, summary methods (gene trees as input), co-estimation (Bayesian), and site-pattern or SNP-based methods.
- Gene tree estimation error (GTEE) is a major practical limitation for summary methods. Discordance caused by ILS must be distinguished from discordance caused by estimation error, gene flow, and paralogy.
- Concordance factors, quartet frequencies, and the ABBA-BABA test help diagnose which processes cause discordance.

### Historical Context

| Contributor | Year | Contribution |
| --- | --- | --- |
| Fitch | 1970 | Distinguished orthologous from paralogous gene relationships. |
| Kingman | 1982 | Formalized the coalescent process for genealogies. |
| Hudson; Tajima | 1983 | Probabilities of gene tree topologies relative to species history for few taxa. |
| Goodman, Czelusniak, Moore, Romero-Herrera, and Matsuda | 1979 | Gene tree parsimony: reconcile gene trees with a species tree by minimizing duplications and losses. |
| Pamilo and Nei | 1988 | Probabilities of gene tree concordance with the species tree. |
| Maddison | 1997 | Synthesized the concept of gene trees embedded in species trees. |
| Degnan and Rosenberg | 2006 | Described anomalous gene trees and the anomaly zone. |
| Kubatko and Degnan | 2007 | Showed concatenation can be statistically inconsistent in the anomaly zone. |
| Liu and Pearl | 2007 | BEST, Bayesian species tree estimation from gene trees. |
| Liu, Yu, and Edwards | 2010 | MP-EST, pseudolikelihood species tree estimation from rooted triplets. |
| Heled and Drummond | 2010 | *BEAST, Bayesian co-estimation of gene trees and species trees. |
| Mirarab et al. | 2014 | ASTRAL, quartet-based species tree estimation. |
| Chifman and Kubatko | 2014 | SVDquartets, site-pattern based species tree inference. |
| Solís-Lemus and Ané | 2016 | SNaQ, pseudolikelihood inference of species networks. |
| Zhang et al. | 2020 | ASTRAL-Pro, species tree inference from multi-copy gene family trees. |
| Minh et al. | 2020 | Gene and site concordance factors. |

### Core Definitions

| Term | Definition |
| --- | --- |
| **Gene tree** | A tree of the sequences (alleles or gene copies) from one locus. |
| **Species tree** | A tree of species or populations, with branch lengths in time or coalescent units. |
| **Coalescence** | The merging of two lineages into their common ancestor, looking backward in time. |
| **Effective population size ($N_e$)** | The size of an idealized population with the same genetic drift as the real one. |
| **Coalescent unit** | Time scaled by population size: $2N_e$ generations for diploids and $N_e$ generations for haploids. |
| **$\theta$** | The population mutation parameter, $\theta = 4N_e\mu$ for diploids ($\mu$ is the per-site, per-generation mutation rate). |
| **Deep coalescence** | A coalescence that occurs earlier than the speciation event (older than the species divergence) it should follow. |
| **ILS** | Incomplete lineage sorting: failure of lineages to coalesce within a species before the next speciation. |
| **Orthologs** | Genes whose most recent common ancestor was a speciation event. |
| **Paralogs** | Genes whose most recent common ancestor was a duplication event. |
| **Xenologs** | Genes related by horizontal transfer. |
| **Hemiplasy** | Apparent homoplasy of a trait that actually arose once on a gene tree that conflicts with the species tree. |
| **Concordant / discordant** | A gene tree is concordant if its topology equals the species tree topology, and discordant otherwise. |
| **Anomalous gene tree (AGT)** | A discordant topology that has higher probability than at least one concordant-matching topology under the MSC. |
| **Anomaly zone** | The set of species tree branch lengths for which an anomalous gene tree exists. |

### Why Gene Trees Differ from Species Trees

#### Gene Divergence Predates Species Divergence

Suppose two species diverged at time $\tau$ (in generations) from an ancestral population of diploid effective size $N$. The two gene copies sampled from the species cannot coalesce more recently than $\tau$. Once their lineages enter the common ancestral population, coalescence takes an additional random time $T_c$, which has an exponential distribution with mean $2N$ generations. The total time back to the common ancestor is $\tau + T_c$, and the expected pairwise sequence divergence is:

$$E[d] = 2\mu(\tau + 2N) = 2\mu\tau + \theta_{\text{anc}}$$

where $\theta_{\text{anc}} = 4N\mu$ is the ancestral population mutation parameter. The term $\theta_{\text{anc}}$ is the excess divergence due to ancestral polymorphism. Treating gene divergence as species divergence therefore overestimates species divergence times, with the largest relative bias for recent divergences and large ancestral populations.

#### Gene Lineages Inside Species Branches

A gene tree can be visualized as lines drawn inside the "tubes" of a species tree. Lineages move through each ancestral population backward in time and may coalesce there. If two lineages do not coalesce before reaching the next ancestral population, they become available to coalesce with lineages from other species.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" font-family="sans-serif" font-size="13">
<title>Gene tree contained within a species tree showing incomplete lineage sorting (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Gene Tree Inside a Species Tree: Incomplete Lineage Sorting (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-opacity="0.45" stroke-width="2">
<path d="M90,300 L90,40 L470,40 L470,300" />
<path d="M150,300 L150,150 L210,150 L210,300" />
<path d="M270,300 L270,90 L410,90 L410,300" />
</g>
<g stroke="currentColor" stroke-opacity="0.35" stroke-dasharray="4 4" stroke-width="1">
<line x1="90" y1="150" x2="478" y2="150" />
<line x1="90" y1="90" x2="478" y2="90" />
</g>
<g fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
<path d="M120,300 L120,50" />
<path d="M240,300 L240,70 L440,70 L440,300" />
<path d="M340,70 L340,50" />
<path d="M120,50 L340,50" />
<path d="M230,50 L230,44" />
</g>
<g fill="currentColor">
<circle cx="340" cy="70" r="4" />
<circle cx="230" cy="50" r="4" />
<text x="120" y="322" text-anchor="middle" font-weight="bold">A</text>
<text x="240" y="322" text-anchor="middle" font-weight="bold">B</text>
<text x="440" y="322" text-anchor="middle" font-weight="bold">C</text>
<text x="484" y="154" text-anchor="start">A-B speciation</text>
<text x="484" y="94" text-anchor="start">AB-C speciation</text>
<text x="484" y="74" text-anchor="start">B-C coalescence</text>
<text x="240" y="34" text-anchor="start">gene tree root</text>
<text x="490" y="240" text-anchor="start">Outline: species tree</text>
<text x="490" y="260" text-anchor="start">Bold lines: gene tree</text>
<text x="350" y="350" text-anchor="middle">A and B fail to coalesce in the AB ancestral population, then B and C coalesce first.</text>
<text x="350" y="368" text-anchor="middle">Gene tree ((B,C),A) conflicts with species tree ((A,B),C).</text>
<text x="28" y="175" text-anchor="middle" transform="rotate(-90 28 175)">Time (present at bottom)</text>
</g>
<line x1="50" y1="300" x2="50" y2="52" stroke="currentColor" stroke-width="1.5" />
<polygon points="50,44 45,56 55,56" fill="currentColor" />
</svg>

```mermaid
flowchart TD
    A["Observed gene tree differs from species tree"] --> B["Biological causes"]
    A --> C["Methodological causes"]
    B --> B1["Incomplete lineage sorting"]
    B --> B2["Gene duplication and loss"]
    B --> B3["Horizontal gene transfer"]
    B --> B4["Hybridization and introgression"]
    B --> B5["Selection: balancing or linked"]
    C --> C1["Gene tree estimation error"]
    C --> C2["Alignment error or paralog mix-up"]
    C --> C3["Intra-locus recombination"]
    C --> C4["Contamination or misidentified samples"]
    C --> C5["Model misspecification"]
```

### Coalescent Theory Basics

#### Pairwise Coalescence

In a diploid population of constant size $N_e$, any two lineages coalesce at rate $1/(2N_e)$ per generation (looking backward). In coalescent units (time divided by $2N_e$), the rate is 1, so the waiting time is exponentially distributed with mean 1 unit. With $k$ lineages, any of the $\binom{k}{2}$ pairs may coalesce, so the total rate is $\binom{k}{2}$.

A branch length converts between units as follows. If $t$ is the length in generations, the length in coalescent units is:

$$T = \frac{t}{2N_e}$$

If a branch length $b$ is measured in expected substitutions per site, and $\theta = 4N_e\mu$, then:

$$T = \frac{2b}{\theta}$$

#### Three-Taxon Probabilities

Consider the rooted species tree $((A,B),C)$ with internal branch length $T$ (coalescent units). Lineages from $A$ and $B$ enter their shared ancestral population. They coalesce there with probability $1 - e^{-T}$, which gives gene tree $((A,B),C)$. With probability $e^{-T}$ they do not, and all three lineages enter the root population. There, each of the three pairs is equally likely to coalesce first. The gene tree probabilities are therefore:

$$P\big(((A,B),C)\big) = 1 - \tfrac{2}{3}e^{-T}$$



$$P\big(((A,C),B)\big) = P\big(((B,C),A)\big) = \tfrac{1}{3}e^{-T}$$

Two properties follow:

- The topology that matches the species tree is always the most probable one, for any $T > 0$.
- The two discordant topologies are equally probable under ILS alone. A strong imbalance between them is evidence for a process other than ILS (for example, gene flow).

**Example**

| Internal branch $T$ (coalescent units) | $P$(concordant) | $P$ (each discordant) |
| --- | --- | --- |
| 0.1 | 0.397 | 0.302 |
| 0.5 | 0.596 | 0.202 |
| 1.0 | 0.755 | 0.123 |
| 2.0 | 0.910 | 0.045 |
| 3.0 | 0.967 | 0.017 |
| $\to 0$ | 0.333 | 0.333 |

A concrete case: an internal branch lasts 100,000 generations and the ancestral diploid population has $N_e = 50{,}000$. Then $T = 100000/(2 \times 50000) = 1$. The concordant gene tree probability is $1 - \tfrac{2}{3}e^{-1} \approx 0.755$, so about 24.5% of unlinked loci are expected to be discordant even if every gene tree is estimated perfectly.

#### Estimating Branch Lengths from Gene Tree Frequencies

If $f$ is the observed frequency of the concordant topology (for a quartet or triplet), then solving $f = 1 - \tfrac{2}{3}e^{-T}$ gives:

$$\hat{T} = -\ln\left[\tfrac{3}{2}(1 - f)\right], \qquad \tfrac{1}{3} < f < 1$$

For example, $f = 0.70$ gives $\hat{T} = -\ln(0.45) \approx 0.80$ coalescent units. This is the principle used to assign internal branch lengths in coalescent units to species trees inferred from gene trees. Terminal branches cannot be estimated this way, because they carry no information about topology.

#### Anomalous Gene Trees and the Anomaly Zone

For three taxa, the concordant topology is always the most probable. With four or more taxa, this can break down. Consider a rooted four-taxon species tree with an asymmetric (caterpillar) shape and two successive short internal branches. For sufficiently short branches, some discordant gene tree topologies each have higher probability than the topology matching the species tree. These are **anomalous gene trees (AGTs)**, and the combinations of internal branch lengths where they occur form the **anomaly zone** (Degnan and Rosenberg, 2006).

Several facts are established:

- For rooted trees, the anomaly zone exists for asymmetric four-taxon species trees (not for symmetric four-taxon trees).
- For unrooted trees with four taxa, no anomalous gene trees exist, so the most probable unrooted quartet topology always matches the species tree. This is why quartet-based methods are statistically consistent under the MSC.
- For five or more taxa, unrooted anomalous gene trees exist (Rosenberg and Tao, 2008).

In the anomaly zone, "majority-rule" approaches (such as picking the most common gene tree topology, or simple concatenation) can converge on the wrong species tree as the number of loci increases.

### The Multispecies Coalescent Model

The **multispecies coalescent (MSC)** is the standard probabilistic model linking gene trees and species trees. It combines a species tree with the coalescent process within each branch.

#### Parameters

| Parameter | Meaning |
| --- | --- |
| Species tree topology $S$ | The branching order of species or populations. |
| Divergence times $\tau$ | Speciation times for each internal node, often in expected substitutions per site. |
| Population sizes $\theta$ | One value per branch of the species tree, controlling the coalescence rate in that branch. |
| Gene trees $G_i$ | A genealogy for each locus, usually integrated out. |
| Per-locus parameters | Substitution rates and models, per locus. |

#### Likelihood

For loci $i = 1,\dots,L$ with alignments $D_i$, assuming loci are independent given the species tree (free recombination between loci, no recombination within):

$$P(D \mid S, \tau, \theta) = \prod_{i=1}^{L} \int_{G_i} P(D_i \mid G_i, \mu_i)\, P(G_i \mid S, \tau, \theta)\, dG_i$$

where $P(G_i \mid S, \tau, \theta)$ is the MSC density of the gene tree (including its coalescence times) and $P(D_i \mid G_i, \mu_i)$ is the usual phylogenetic likelihood of a sequence alignment on that gene tree. Bayesian methods integrate over gene trees with MCMC. Summary methods bypass the integral by treating estimated gene trees as data.

#### Standard Assumptions

- Free recombination between loci and no recombination within a locus (an assumption that is often violated for long loci).
- No gene flow after speciation (the basic MSC has no migration).
- Neutral evolution and a constant substitution rate along a locus (or a modeled relaxed clock).
- Orthology: all sequences at a locus are orthologous, with no paralogs or HGT.
- Correctly identified and correctly aligned sequences.

Extensions include the multispecies network coalescent (MSNC, adding hybridization nodes), the isolation-with-migration model, and models with multiple alleles per species.

### Sources of Gene Tree Discordance

| Source | Mechanism | Signature | Typical remedy |
| --- | --- | --- | --- |
| **ILS** | Ancestral polymorphism persists through short internode intervals | Discordant topologies roughly equal in frequency (for three taxa) | Use MSC-based methods |
| **Gene duplication and loss** | Paralogous copies sampled as if orthologous, or random loss | Multi-copy gene families, species with more than one copy | Orthology inference, reconciliation, ASTRAL-Pro-type methods |
| **HGT** | Gene moves across lineages | Strong, localized conflict, often in microbes | Reconciliation (DTL), network methods |
| **Hybridization and introgression** | Gene flow between lineages | Asymmetric discordance (one discordant topology dominates) | D-statistics, network inference |
| **Selection** | Balancing selection or linked selection shapes local genealogies | Region-specific topologies, often tied to genomic features | Genome-position-aware analysis |
| **Gene tree estimation error** | Short loci, saturation, model misspecification | Low branch support, random discordance | Longer loci, filtering, collapse low-support branches, SNP-based methods |
| **Intra-locus recombination** | Different parts of a locus have different histories | Poor fit to a single tree | Use shorter loci, recombination-aware partitioning |
| **Alignment or contamination error** | Misaligned regions, mislabeled or contaminated samples | Anomalous long branches | Careful curation and masking |

#### Hemiplasy

When a trait changes on a gene tree branch that is absent from the species tree (because of ILS or introgression), the trait appears **homoplasious** on the species tree, even though it arose only once. This is **hemiplasy** (Avise and Robinson, 2008). It can mislead inferences of convergent evolution, and the expected number of hemiplasious character changes rises with the amount of discordance.

### Orthology, Paralogy, and Xenology

Because duplications create gene tree nodes that are not speciation events, the relationship between genes must be classified before using a gene tree to represent species history.

| Relationship | Origin of the divergence | Use for species tree inference |
| --- | --- | --- |
| **Orthologs** | Speciation | Appropriate. |
| **Paralogs (in-paralogs, out-paralogs)** | Duplication | Not directly appropriate, unless handled by a reconciliation-aware method. |
| **Ohnologs** | Whole-genome duplication | A subtype of paralogs. |
| **Xenologs** | Horizontal gene transfer | Not appropriate for the species tree, informative for HGT. |
| **Homeologs** | Allopolyploid hybridization (subgenomes in a polyploid) | Informative for reticulate history. |

A gene tree node is a **speciation node** or a **duplication node** (or a transfer node in models with HGT), and this labeling is the output of reconciliation.

### Gene Tree and Species Tree Reconciliation

**Reconciliation** maps a gene tree onto a species tree and infers the evolutionary events (duplications, losses, transfers, or deep coalescences) needed to explain the differences. Parsimony reconciliation assigns a cost to each event type and finds the mapping with minimum total cost.

#### Least-Common-Ancestor (LCA) Mapping

For a gene tree $G$ and species tree $S$, each gene leaf is mapped to the species it was sampled from. Each internal gene tree node $g$ is mapped to:

$$M(g) = \text{LCA}_S\big(\text{species of all leaves below } g\big)$$

An internal node $g$ with children $g_l$ and $g_r$ is a **duplication** if $M(g) = M(g_l)$ or $M(g) = M(g_r)$, and a **speciation** otherwise.

**Losses** on the edge from a parent $p$ to a child $c$ are counted from the number of species tree edges between $M(p)$ and $M(c)$, denoted $d$:

- If $p$ is a speciation node: $d - 1$ losses.
- If $p$ is a duplication node: $d$ losses (both child copies start at $M(p)$).

#### Worked Example

Species tree: $S = ((A, B), C)$. Gene tree: $G = (((A_1, B_1), C_1), A_2)$, where $A_1$ and $A_2$ are two gene copies from species $A$.

| Gene node | Children's mapping | $M(g)$ | Type |
| --- | --- | --- | --- |
| $g_1 = (A_1, B_1)$ | $A$, $B$ | $AB$ | Speciation |
| $g_2 = (g_1, C_1)$ | $AB$, $C$ | root | Speciation |
| $g_3 = (g_2, A_2)$ | root, $A$ | root | **Duplication** (matches $g_2$) |

Loss counting:

- Edges below $g_1$ and $g_2$: $d - 1 = 0$ each, so no losses.
- Edge $g_3 \to g_2$: both map to the root, $d = 0$, so no losses.
- Edge $g_3 \to A_2$: $g_3$ is a duplication, and the path from the root to $A$ crosses two species tree edges, so $d = 2$ losses. These are the loss of this copy in lineage $C$ and the loss in lineage $B$.

The reconciliation cost is **1 duplication and 2 losses**.

#### Reconciliation Models

| Model | Events | Notes |
| --- | --- | --- |
| **DL** | Duplication, loss | Standard model for gene families in eukaryotes. |
| **DTL** | Duplication, transfer, loss | Adds HGT, widely used for prokaryotes. |
| **DLCoal and DLCpar** | Duplication, loss, and coalescence | Models ILS and DL jointly. |
| **Minimizing deep coalescences (MDC)** | Extra lineages at speciation | Parsimony approach to ILS. |

Reconciliation can be run in two directions: given a species tree and gene trees, infer events and rearrange gene trees to lower cost (gene tree correction), or use many gene family trees to infer the species tree (gene tree parsimony). Tools include NOTUNG, GeneRax, ecceTERA, DLCpar, DupTree, and PhyloNet. Features and option names vary by version.

### Species Tree Inference Methods

```mermaid
flowchart TD
    A["Genomic data: loci, SNPs, gene families"] --> B["Orthology assessment and alignment"]
    B --> C["Choose inference strategy"]
    C --> D["Concatenation: one supermatrix, one ML or Bayesian tree"]
    C --> E["Summary methods: estimate gene trees first"]
    C --> F["Co-estimation: gene trees and species tree jointly"]
    C --> G["Site-based methods: SNPs or site patterns"]
    E --> E1["Quartet-based: ASTRAL"]
    E --> E2["Distance-based: NJst, ASTRID"]
    E --> E3["Pseudolikelihood: MP-EST"]
    F --> F1["StarBEAST2, BPP, *BEAST"]
    G --> G1["SVDquartets, SNAPP"]
    D --> H["Species tree"]
    E1 --> H
    E2 --> H
    E3 --> H
    F1 --> H
    G1 --> H
    H --> I["Assess support and discordance: gCF, sCF, local posterior probability"]
    I --> J["Test for introgression and reticulation"]
```

#### Overview of Approaches

| Family | Examples | Input | Handles ILS | Main limitation |
| --- | --- | --- | --- | --- |
| **Concatenation (supermatrix)** | RAxML-NG, IQ-TREE, MrBayes on a combined alignment | Concatenated alignment | No (can be inconsistent in the anomaly zone) | Assumes one shared history; can give high support to wrong trees |
| **Summary (two-step) methods** | ASTRAL, NJst, ASTRID, MP-EST, STAR, STEAC | Estimated gene trees | Yes (under MSC) | Sensitive to gene tree estimation error |
| **Co-estimation** | *BEAST, StarBEAST2, BPP | Alignments for many loci | Yes | Very computationally intensive; limited scale |
| **Site-based methods** | SVDquartets, SNAPP | SNPs or site patterns | Yes | Needs unlinked sites; SNAPP is heavy |
| **Parsimony reconciliation** | DupTree, PhyloNet MDC | Gene trees | Models DL or deep coalescence | Not statistically consistent in general |

#### Concatenation

Loci are joined into one long alignment and analyzed with ML or Bayesian phylogenetics (partitioned or not). It is fast, uses all data, and tends to work well when ILS is low or branches are long. In the anomaly zone, however, concatenation can be statistically inconsistent, and theoretical results show ML on concatenated data can converge on an incorrect tree as sites accumulate (Kubatko and Degnan, 2007; Roch and Steel, 2015). Concatenation can also give very high bootstrap support to a topology that is wrong under the MSC.

#### Summary Methods

These methods use two steps: estimate a gene tree for each locus, then combine the gene trees into a species tree.

**ASTRAL (quartet-based).** ASTRAL finds the species tree that maximizes the total number of quartet trees it shares with the input gene trees. If $Q(S)$ is the set of quartet topologies induced by species tree $S$ and $Q(g_i)$ the set induced by gene tree $g_i$, the score is:

$$\text{score}(S) = \sum_{i=1}^{L} \left|Q(S) \cap Q(g_i)\right|$$

Because the most probable unrooted quartet under the MSC always matches the species tree quartet, maximizing this score is a statistically consistent estimator of the species tree topology (given error-free gene trees). ASTRAL does not require rooted gene trees. It reports internal branch lengths in coalescent units and branch support as **local posterior probability** (localPP) computed from quartet frequencies around each branch, and also reports quartet frequencies for the three resolutions of each branch (typically named $q_1$ for the displayed topology, with $q_2$ and $q_3$ for the alternatives). Related programs include ASTRAL-Pro (multi-copy gene trees, so paralogs can be included) and the ASTER software suite, which provides faster successors and weighted variants. Program names and options change between releases.

**NJst and ASTRID (distance-based).** These methods compute, for every pair of species, the average number of nodes (internode distance) between them across gene trees, then build a tree with neighbor-joining (NJst) or a variant that handles missing data (ASTRID). They do not require gene trees to be rooted, and they are fast.

**STAR and STEAC (rooted-tree summary).** STAR uses the average ranks of coalescence times in rooted gene trees. STEAC uses average coalescence times (in substitution units). Both need rooted gene trees, and STEAC additionally requires a molecular clock.

**MP-EST (pseudolikelihood).** MP-EST maximizes a pseudolikelihood built from the probabilities of rooted triplets and requires rooted gene trees. It estimates branch lengths in coalescent units.

**Minimizing deep coalescences (MDC).** MDC selects the species tree that requires the fewest extra lineages at speciation across all gene trees. It does not use branch length information and is not statistically consistent in all cases.

#### Co-estimation Methods

*BEAST, StarBEAST2, and BPP jointly sample the species tree, gene trees, divergence times, and population sizes with MCMC. They use sequence data directly, which avoids dependence on point estimates of gene trees and propagates gene tree uncertainty. StarBEAST2 additionally supports relaxed clocks and per-species population-size models. BPP also provides modes for species delimitation: analysis types commonly labeled A00 (parameter estimation on a fixed species tree), A01 (species tree inference), A10 (species delimitation on a fixed guide tree), and A11 (joint delimitation and species tree inference). Co-estimation is usually the most accurate approach for small to moderate datasets, but cost grows steeply with the number of taxa and loci, and convergence must be diagnosed.

#### Site-Based Methods

**SVDquartets** infers each quartet's topology from singular value decomposition of the flattened site-pattern frequency matrix, then assembles the quartets into a species tree. It uses sites directly without estimating gene trees and assumes sites are unlinked, so one random SNP per locus is a common input.

**SNAPP** integrates over gene trees analytically for bi-allelic markers and supports Bayesian inference of species trees and population sizes. It is computationally heavy.

### Quantifying and Interpreting Discordance

#### Concordance Factors

| Measure | Definition |
| --- | --- |
| **Gene concordance factor (gCF)** | The percentage of decisive gene trees that contain a given species tree branch. |
| **Gene discordance factors (gDF1, gDF2)** | The percentages supporting each of the two alternative resolutions around the branch (via NNI), and gDFP for the rest. |
| **Site concordance factor (sCF)** | The percentage of decisive alignment sites that support a branch, estimated by sampling quartets of taxa around the branch. |
| **Local posterior probability (localPP)** | A quartet-frequency-based support for a branch in ASTRAL. |
| **Normalized quartet score** | The fraction of input gene tree quartets satisfied by the species tree. A low score signals high overall discordance. |

**Example**

Suppose 1,000 decisive gene trees give a branch gCF = 64% (640 trees), gDF1 = 19% (190 trees), and gDF2 = 17% (170 trees).

- Under ILS alone, the two discordant topologies should be roughly equally frequent. A chi-square test on 190 versus 170 (expected 180 each) gives $\chi^2 = \tfrac{10^2}{180} + \tfrac{10^2}{180} \approx 1.11$ with 1 degree of freedom, $p \approx 0.29$. The data are consistent with ILS and show no significant asymmetry.
- The coalescent branch length estimate from the gCF is $\hat{T} = -\ln[1.5 \times (1 - 0.64)] = -\ln(0.54) \approx 0.62$ coalescent units. This is a rough estimate that ignores gene tree estimation error.

If instead gDF1 were much larger than gDF2, introgression (or systematic error) would be a stronger explanation than ILS.

Low gCF can also arise from estimation error, since uninformative loci produce random topologies. The sCF helps separate these cases, because a branch with low gCF but high sCF is more likely a real discordance.

#### Robinson-Foulds Distance

The Robinson-Foulds (RF) distance counts the splits present in one tree but not the other. The normalized RF distance between each gene tree and the species tree (after pruning to shared taxa) is a coarse summary of discordance. It does not distinguish biological from estimation causes.

#### Testing the Polytomy Hypothesis

If all three resolutions of a branch have equal quartet frequencies, the branch may effectively be a polytomy (a very short internode in the true history). ASTRAL includes a quartet-based polytomy test that uses this expectation.

### Detecting Introgression and Reticulation

#### The ABBA-BABA Test (D-Statistic)

Take four taxa with the relationship $(((P_1, P_2), P_3), O)$ where $O$ is an outgroup, and look at biallelic sites where the outgroup has the ancestral allele A and $P_3$ has the derived allele B.

- **ABBA** sites: $P_2$ and $P_3$ share the derived allele.
- **BABA** sites: $P_1$ and $P_3$ share the derived allele.

Under ILS without gene flow, ABBA and BABA are equally frequent. The D-statistic is:

$$D = \frac{n_{ABBA} - n_{BABA}}{n_{ABBA} + n_{BABA}}$$

A value significantly different from 0 suggests gene flow between $P_3$ and one of $P_1$ or $P_2$. Significance is usually assessed with a weighted block jackknife over genomic windows, because nearby sites are not independent.

**Example**

With $n_{ABBA} = 1200$ and $n_{BABA} = 900$:

$$D = \frac{1200 - 900}{1200 + 900} = \frac{300}{2100} \approx 0.143$$

A positive D indicates an excess of shared derived alleles between $P_2$ and $P_3$. Whether this is significant requires the jackknife standard error. D can also be inflated by ancestral population structure and other factors, so it is evidence of a deviation from the strict tree, not definitive proof of introgression.

Related statistics include $f_4$ and the $f_4$-ratio (admixture proportion estimates), $f_d$, and the $f$-branch statistic. Related software includes Dsuite, ADMIXTOOLS, and HyDe (which tests hybrid speciation using site-pattern frequencies). Details vary by tool.

#### Phylogenetic Networks

When gene flow is substantial, a tree is an inadequate model. A **phylogenetic network** adds reticulation edges to the species tree. Under the multispecies network coalescent (MSNC), gene trees evolve inside the network, with some proportion $\gamma$ of the gene tree lineages following each parent of a hybrid node. Inference tools include:

- **SNaQ** (in PhyloNetworks, Julia): pseudolikelihood from quartet concordance factors.
- **PhyloNet**: parsimony, pseudolikelihood, and full Bayesian methods for networks.
- **SpeciesNetwork** (BEAST 2 package): Bayesian inference of species networks.

Network inference is computationally demanding, the number of reticulations is usually limited to a small number, and distinguishing among networks with similar fit can be difficult.

### Gene Tree Estimation Error and Data Considerations

Summary methods are only as good as the input gene trees. Common problems and mitigation strategies are:

| Problem | Effect | Mitigation |
| --- | --- | --- |
| Short or low-information loci | Random gene tree topologies inflate apparent discordance | Use longer loci, filter by informativeness |
| Poorly supported gene tree branches | Noisy quartets mislead ASTRAL-type scoring | Collapse branches below a support threshold, or use support-weighted variants |
| Intra-locus recombination | Mixed histories violate the one-tree assumption | Use shorter loci, recombination-free blocks (sometimes called "c-genes" in the literature) |
| Substitution saturation | Systematic error at deep nodes | Use appropriate models, protein or codon-aware analyses, remove saturated sites |
| Missing taxa across loci | Reduces quartet information | Use methods that tolerate missing data (ASTRAL, ASTRID) |
| Paralogs or contamination | Wrong topologies | Orthology inference, paralog filtering, multi-copy-aware methods |
| Model misspecification | Systematic bias, such as long-branch attraction | Model selection, mixture models, excluding fast-evolving sites |

Common data sources are ultraconserved elements (UCEs), anchored hybrid enrichment loci, transcriptome-derived orthologs, whole-genome alignments, and SNP panels from sequencing. The number of loci needed depends on the amount of ILS, and difficult nodes (short internodes) typically need many informative loci.

### Complete Workflow

1. Define taxa and sampling (including multiple individuals per species if estimating population sizes or testing species boundaries).
2. Assemble loci and assess orthology, and mask or remove paralogs and contaminants.
3. Align each locus and trim uninformative or error-prone regions.
4. Select substitution models and estimate an ML gene tree for each locus with bootstrap or ultrafast bootstrap support.
5. Infer a species tree with at least one summary method (for example ASTRAL), and compare with a concatenated ML tree and, where feasible, a co-estimation or site-based result.
6. Compute branch support and discordance measures (localPP, gCF, sCF, quartet frequencies).
7. Test discordance patterns for asymmetry (ABBA-BABA, equal quartet frequency tests) and fit networks if warranted.
8. If dating or population size estimates are needed, run a Bayesian MSC analysis with calibrations on a reduced locus set.
9. Report all method choices, versions, filtering criteria, and conflicts between methods.

### Implementation Examples

#### Python: Simulating Gene Tree Probabilities Under the MSC

This script simulates gene tree topologies for the species tree $((A,B),C)$ with an internal branch of length $T$ coalescent units and compares them with the theoretical probabilities.

```python
import math
import random

def simulate(T, n=200000, seed=1):
    rng = random.Random(seed)
    topologies = ["((A,B),C)", "((A,C),B)", "((B,C),A)"]
    counts = {t: 0 for t in topologies}
    for _ in range(n):
        # Two lineages in the AB population coalesce at rate 1 (coalescent units)
        if rng.expovariate(1.0) < T:
            counts["((A,B),C)"] += 1
        else:
            # Three lineages in the root population: each pair is equally likely to coalesce first
            counts[rng.choice(topologies)] += 1
    return {t: c / n for t, c in counts.items()}

T = 1.0
sim = simulate(T)
theory_concordant = 1 - (2 / 3) * math.exp(-T)
theory_discordant = (1 / 3) * math.exp(-T)

for t, p in sim.items():
    print(f"{t}: simulated = {p:.4f}")
print(f"Theory: concordant = {theory_concordant:.4f}, each discordant = {theory_discordant:.4f}")
```

**Output**



```
((A,B),C): simulated = 0.7549
((A,C),B): simulated = 0.1226
((B,C),A): simulated = 0.1225
Theory: concordant = 0.7547, each discordant = 0.1226
```

The simulated values will vary slightly with the random seed and the number of replicates.

#### Python: Internal Branch Length from Quartet Frequency

```python
import math

def coalescent_branch_length(f_concordant):
    """Estimate an internal branch length (coalescent units) from the
    frequency of the concordant topology among gene trees."""
    if not (1.0 / 3.0 < f_concordant < 1.0):
        raise ValueError("Frequency must be strictly between 1/3 and 1")
    return -math.log(1.5 * (1.0 - f_concordant))

for f in (0.40, 0.55, 0.70, 0.90):
    print(f"f = {f:.2f} -> T = {coalescent_branch_length(f):.3f}")
```

**Output**



```
f = 0.40 -> T = 0.105
f = 0.55 -> T = 0.393
f = 0.70 -> T = 0.799
f = 0.90 -> T = 1.897
```

At $f \le 1/3$ the estimate is undefined (the internal branch is indistinguishable from zero), and $f = 1$ would imply an infinite branch length. Real estimates also carry noise from gene tree estimation error.

#### Python: LCA Reconciliation (Duplications and Losses)

```python
def leaves(t):
    return frozenset([t]) if isinstance(t, str) else leaves(t[0]) | leaves(t[1])

def clade_depths(t, depth=0, out=None):
    if out is None:
        out = {}
    out[leaves(t)] = depth
    if not isinstance(t, str):
        clade_depths(t[0], depth + 1, out)
        clade_depths(t[1], depth + 1, out)
    return out

def lca_clade(species_set, depths):
    # All species-tree clades containing the set are nested, so the smallest one is the LCA
    return min((c for c in depths if species_set <= c), key=len)

def reconcile(gene_tree, species_tree):
    depths = clade_depths(species_tree)
    result = {"duplications": 0, "losses": 0}

    def rec(node):
        if isinstance(node, str):
            return frozenset([node.split("_")[0]])   # leaf label "A_1" -> species "A"
        ml, mr = rec(node[0]), rec(node[1])
        m = lca_clade(ml | mr, depths)
        is_dup = (m == ml) or (m == mr)
        if is_dup:
            result["duplications"] += 1
        for child_map in (ml, mr):
            d = depths[child_map] - depths[m]
            result["losses"] += d if is_dup else d - 1
        return m

    rec(gene_tree)
    return result

species = (("A", "B"), "C")
gene = ((("A_1", "B_1"), "C_1"), "A_2")
print(reconcile(gene, species))
```

**Output**



```
{'duplications': 1, 'losses': 2}
```

This matches the manual calculation. It assumes binary trees and unit event costs, and real software uses richer models (transfers, ILS, weighted costs).

#### Python: D-Statistic

```python
def d_statistic(n_abba, n_baba):
    return (n_abba - n_baba) / (n_abba + n_baba)

print(f"D = {d_statistic(1200, 900):.3f}")
```

**Output**



```
D = 0.143
```

Significance needs a block jackknife over genomic windows, which is not shown here.

#### R: Comparing Gene Trees with a Species Tree

```r
library(ape)
library(phangorn)

sp    <- read.tree("species_tree.nwk")
genes <- read.tree("gene_trees.nwk")      # a multiPhylo object

rf <- sapply(genes, function(g) {
  common <- intersect(g$tip.label, sp$tip.label)
  RF.dist(keep.tip(g, common), keep.tip(sp, common), normalize = TRUE)
})

summary(rf)
hist(rf, main = "Normalized RF distance: gene trees vs species tree",
     xlab = "Normalized RF distance")
```

Function behavior and argument names may differ between package versions. `RF.dist` treats the trees as unrooted.

#### Command Line: A Typical Pipeline

```bash
# 1. ML gene tree for each locus (one alignment file per locus in loci/)
iqtree2 -S loci/ --prefix loci_trees -m MFP -T AUTO

# 2. Species tree with ASTRAL, with full quartet annotation
java -jar astral.5.7.8.jar -i loci_trees.treefile -t 2 -o astral_species.tre 2> astral.log

# 3. Gene and site concordance factors on the species tree
iqtree2 -t astral_species.tre --gcf loci_trees.treefile -s concat.phy --scf 100 --prefix cf

# 4. Concatenation for comparison
iqtree2 -s concat.phy -m MFP -B 1000 -T AUTO --prefix concat
```

For multi-copy gene family trees, use ASTRAL-Pro (or the corresponding program in the ASTER suite). Program names, jar file names, and options depend on the installed version, so check each program's help output.

#### SVDquartets in PAUP*



```
begin paup;
    svdq evalQuartets=all bootstrap nreps=100;
end;
```

SVDquartets assumes unlinked sites. Option names vary between PAUP* versions.

#### Julia: SNaQ Network Inference

```julia
using PhyloNetworks

astral_tree = readTopology("astral_species.tre")
cf_table    = readTableCF("quartet_CFs.csv")   # quartet concordance factors

net0 = snaq!(astral_tree, cf_table, hmax=0, filename="net0", seed=1234)
net1 = snaq!(net0, cf_table, hmax=1, filename="net1", seed=2345)
```

The `hmax` argument sets the maximum number of hybridization events. The pseudolikelihood scores of `net0` and `net1` are compared to decide whether a reticulation is supported. API details may change between package versions.

### Choosing a Method

| Situation | Reasonable choice |
| --- | --- |
| Many loci, genome-scale data, many taxa | ASTRAL (or related) on ML gene trees, compared with concatenation |
| Small number of loci, need divergence times and population sizes | StarBEAST2 or BPP |
| SNP data with no reliable gene trees | SVDquartets or SNAPP |
| Gene families with duplications | ASTRAL-Pro or reconciliation-based methods |
| Microbial genes with HGT | DTL reconciliation or network methods |
| Suspected hybridization | D-statistics, then network inference |
| Very high ILS and short internodes | MSC-based methods, many informative loci |
| Low ILS, long internal branches | Concatenation and summary methods typically agree |

### Best Practices

- Report both concatenation and MSC-based results when they differ, and examine why they differ rather than choosing the more convenient one.
- Estimate gene trees with appropriate models and long enough loci. Collapse or filter very poorly supported gene tree branches before summary analysis.
- Always report discordance measures (gCF, sCF, quartet frequencies, localPP), not only bootstrap support, because high support for a branch in the species tree can coexist with extensive gene tree conflict.
- Test whether the two minor topologies around key branches are equally frequent, and test for introgression when asymmetry is found.
- Keep orthology explicit: use multi-copy-aware methods or filter paralogs.
- State the number of loci, the missing data per locus, the filtering thresholds, and software versions and commands.
- Treat estimated coalescent-unit branch lengths and population sizes as approximate, since they depend on gene tree quality and model assumptions.
- When dating, use calibrations on well-justified nodes and be aware that gene divergence times overestimate species divergence times.

### Common Pitfalls

- Treating a concatenated tree as the species tree without checking for substantial discordance or the anomaly zone.
- Interpreting all discordance as ILS, when gene tree estimation error, gene flow, paralogy, or selection may contribute.
- Interpreting all asymmetric discordance as introgression, when ancestral population structure, rate variation, or systematic error can produce similar signals.
- Feeding poorly resolved gene trees to a summary method and treating the result as reliable.
- Mixing paralogs and orthologs in one analysis without a multi-copy-aware method.
- Reading ASTRAL localPP or bootstrap values as direct measures of the amount of gene tree agreement. Support and concordance measure different things.
- Assuming loci are independent when they are physically linked, or assuming no recombination within long loci.
- Using the equations for three-taxon probabilities for larger trees without accounting for the anomaly zone.
- Reporting terminal branch lengths in coalescent units from summary methods, which do not estimate them.
- Using the D-statistic with one genome per taxon in a poorly defined outgroup configuration, or applying it to individual small windows where it is unreliable.

### Applications in Biology

- **Resolving rapid radiations:** short internodes with extensive ILS, as in early neoavian bird diversification or in cichlid fish radiations, where gene trees disagree widely and MSC-based methods are needed.
- **Human, chimpanzee, and gorilla relationships:** a classic case of ILS, in which a substantial fraction of the genome (roughly 30%, with estimates varying by study) supports a topology other than human-chimpanzee sisterhood.
- **Hybridization and introgression:** in the *Anopheles gambiae* complex, autosomal regions show introgression while regions in inverted segments of the X chromosome retain the species branching order. Wild tomato and other plant clades show a mixture of ILS and introgression.
- **Species delimitation:** BPP-style analyses test whether populations are distinct species using MSC-based likelihoods.
- **Population size and divergence time estimation:** MSC methods estimate ancestral effective population sizes alongside divergence times.
- **Gene family evolution:** reconciliation infers duplications and losses, orthology, and the timing of whole-genome duplications.
- **Microbial evolution:** DTL reconciliation quantifies horizontal transfer among lineages.
- **Conservation genetics:** species trees and discordance patterns inform taxonomic boundaries and conservation units.
- **Comparative trait analysis:** accounting for hemiplasy avoids spurious inferences of convergent evolution.

**Conclusion**

A gene tree records the history of one locus, and a species tree records the history of the lineages that carry it. They differ because gene lineages must pass through ancestral populations (making gene divergences older than species divergences) and because ILS, duplication and loss, horizontal transfer, and introgression all create real conflict, while estimation error adds apparent conflict. The multispecies coalescent provides a probabilistic framework in which the gene tree distribution is determined by the species tree, with probabilities such as $1 - \tfrac{2}{3}e^{-T}$ for the concordant three-taxon topology. Summary, co-estimation, and site-based methods use this framework to estimate species trees that remain accurate when concatenation fails, particularly in the anomaly zone. Careful use combines high-quality, orthology-checked loci, comparison of methods, quantification of discordance with concordance factors, and explicit tests for gene flow.

**Related Topics**

- Multispecies Coalescent Model
- Coalescent Theory and Effective Population Size
- Incomplete Lineage Sorting and the Anomaly Zone
- ASTRAL and Quartet-Based Species Tree Inference
- Concordance Factors (gCF and sCF)
- Gene Tree Estimation Error
- Orthology and Paralogy Inference
- Gene Tree Reconciliation (DL and DTL Models)
- Horizontal Gene Transfer in Phylogenetics
- ABBA-BABA Test and Introgression Detection
- Phylogenetic Networks and Hybridization
- Bayesian Co-estimation (StarBEAST2 and BPP)
- SNP-Based Species Tree Methods (SVDquartets and SNAPP)
- Species Delimitation
- Hemiplasy and Trait Evolution on Gene Trees
- Maximum Likelihood Phylogenetics
- Bayesian Phylogenetics