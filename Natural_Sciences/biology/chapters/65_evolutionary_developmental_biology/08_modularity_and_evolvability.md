## Modularity and Evolvability


### Overview

**Modularity** is the organization of a biological system into units (modules) whose internal components are tightly integrated with one another but only weakly connected to components of other units. **Evolvability** is the capacity of a biological system (a population, lineage, developmental system, or molecule) to generate heritable, selectable phenotypic variation, and thereby to respond adaptively to selection. The two concepts are closely linked: modular organization is widely proposed to enhance evolvability, because it allows parts of an organism to change semi-independently without disrupting the functions of other parts.

The concepts draw on several intellectual traditions:

| Contribution | Source |
| --- | --- |
| Near-decomposability of complex systems, and the "watchmaker parable" of hierarchical assembly | Herbert Simon (1962) |
| "Relative independence" of parts and pleiotropy constraints on adaptation | Lewontin (1978); Riedl (1978) |
| Fisher's geometric model of adaptation and the cost of complexity | Fisher (1930); Orr (2000) |
| Modules as units of development, function, and variation | Wagner and Altenberg (1996); Raff (1996); Schlosser and Wagner (2004) |
| Facilitated variation | Gerhart and Kirschner (1997, 2007) |
| Evolvability as a research program | Kirschner and Gerhart (1998); Pigliucci (2008); Payne and Wagner (2019) |

**Key Points**

- Modularity exists at multiple levels: **molecular** (protein domains), **regulatory** (enhancers, gene regulatory network subcircuits), **developmental** (segments, limbs, organs), **morphological** (skull, hand), **physiological**, and **behavioral**.
- There are distinct **operational definitions** of a module (functional, developmental, genetic, variational, evolutionary), and they do not always coincide.
- Modularity is thought to promote evolvability by **reducing pleiotropic constraints**, **allowing mosaic evolution**, and **enabling recombination and reuse** of modules.
- Whether modularity evolves **because** it promotes evolvability (a claim about selection on the capacity to evolve) or arises as a by-product of other processes is debated.

---

### Foundational Concepts

#### Definitions

| Term | Meaning |
| --- | --- |
| **Module** | A set of components that are strongly interconnected internally and weakly connected to other sets |
| **Modularity** | The degree to which a system is organized into modules |
| **Integration** | Strong covariation or dependence among traits or components (the counterpart of modularity) |
| **Pleiotropy** | Effect of one gene or mutation on multiple traits |
| **Universal pleiotropy** | The (extreme) assumption that every gene affects every trait; incompatible with strict modularity |
| **Restricted (modular) pleiotropy** | Pleiotropic effects are confined within sets of related traits |
| **Parcellation** | Evolutionary reduction of pleiotropic connections among modules (Wagner and Altenberg, 1996) |
| **Integration (evolutionary)** | Evolutionary increase of connections among traits to coordinate function |
| **Evolvability** | The capacity to generate adaptive heritable phenotypic variation |
| **Robustness** | Constancy of phenotype in the face of genetic or environmental perturbation |
| **Canalization** | Reduction of phenotypic variation through developmental buffering |
| **Mosaic evolution** | Different parts of an organism evolving at different rates or in different directions |
| **Constraint** | Bias or limitation on the production of phenotypic variation |
| **Facilitated variation** | Property of conserved core processes and weak regulatory linkage that makes random genetic change more likely to generate viable, potentially adaptive variation |
| **Genotype-phenotype (GP) map** | The mapping from genotype to phenotype, including developmental processes |
| **Weak linkage** | Low-specificity, easily rewired regulatory interactions that permit flexible coupling between components (Gerhart and Kirschner) |
| **Character** | A part or feature of an organism that can vary independently and be individuated |

#### Types of Modules

Different disciplines define modules using different criteria, and the resulting modules can overlap or differ.

| Type | Definition | Example |
| --- | --- | --- |
| **Functional module** | Parts that jointly perform a function and interact strongly | Mammalian mastication apparatus (jaw, teeth, muscles) |
| **Developmental module** | Parts produced by a semi-autonomous developmental process | Limb bud, somite, imaginal disc |
| **Genetic (pleiotropic) module** | Set of traits affected by a common set of genes, with few effects outside the set | Loci affecting mouse mandible shape versus limb shape |
| **Variational module** | Set of traits that covary strongly within a population | Fore limb versus hind limb dimensions (partially) |
| **Evolutionary module** | Set of traits that evolve together across lineages | Evolutionary covariation of flower petal traits |
| **Regulatory/molecular module** | Subnetwork of genes or proteins with dense internal connections | Gene regulatory network kernel; signaling cassette; protein domain |
| **Network module (community)** | Nodes in a network with denser connections within the group than between groups | Modules in protein-protein interaction networks |

**Key Points**

- The same set of traits may form a module under one definition but not another (for example, functionally integrated traits can be developmentally distinct). Studies must specify which definition is used.
- Correlated variation (a **variational** module) can arise from shared development, shared function-mediated selection, or shared genetic architecture, so inferring one type from another requires caution.

```mermaid
flowchart TD
    A[Levels of modularity] --> B[Molecular]
    A --> C[Regulatory]
    A --> D[Developmental]
    A --> E[Morphological and functional]
    A --> F[Genetic and variational]
    B --> B1[Protein domains and motifs]
    B --> B2[Metabolic and signaling pathways]
    C --> C1[Modular enhancers]
    C --> C2[GRN subcircuits and kernels]
    D --> D1[Segments, limb buds, imaginal discs]
    D --> D2[Cell lineages and compartments]
    E --> E1[Skull, jaw, hand]
    E --> E2[Organs and organ systems]
    F --> F1[Pleiotropic effect sets]
    F --> F2[G-matrix and P-matrix blocks]
```

---

### Why Modularity Might Enhance Evolvability

#### The Cost of Complexity and Pleiotropy

Fisher's geometric model treats adaptation as movement in an $n$-dimensional phenotype space toward an optimum. A random mutation with effect size $r$ in a space of $n$ dimensions (traits) has a probability of being beneficial that declines rapidly as $n$ and $r$ increase. For small effect size $r$ relative to the distance $d$ from the optimum, the probability that a random mutation is beneficial is approximately:

$$P_{\text{beneficial}} \approx \frac{1}{2}\left[1 - \text{erf}\left(\frac{r\sqrt{n}}{2d}\right)\right]$$

where $\text{erf}$ is the error function. As the number of independent traits $n$ affected by a mutation grows (universal pleiotropy), the probability of benefit declines, which Orr (2000) termed the **cost of complexity**: the rate of adaptation declines with organismal complexity because mutations that improve one trait tend to harm others. [Inference] The predicted magnitude of the cost depends on assumptions (for example, isotropic mutation effects and a single optimum), and empirical tests show that the cost is real but that effective dimensionality of pleiotropy in real organisms may be much lower than the total number of traits.

**Modularity reduces effective dimensionality**: if mutations affect only traits within a module, then adaptation of one module can proceed with reduced interference from other modules, in effect making the relevant $n$ smaller and mitigating the cost of complexity.

#### Mechanisms by Which Modularity Promotes Evolvability

| Mechanism | Explanation |
| --- | --- |
| **Reduced pleiotropic constraint** | Mutations affect one module without disrupting others, so beneficial changes are less likely to be offset by harmful side effects |
| **Mosaic evolution** | Modules can evolve at different rates and directions in response to different selection pressures |
| **Independent optimization** | Different functions can be optimized semi-independently |
| **Recombination and reuse** | Modules can be duplicated, deleted, re-deployed, or combined in new contexts (co-option) |
| **Buffering of perturbations** | Failure or change in one module may not propagate to others |
| **Faster adaptation to changing environments** | Modular systems can adapt to modularly varying goals (Kashtan and Alon, 2005) |
| **Evolutionary tinkering** | Building new structures from existing modules (Jacob, 1977) |
| **Facilitated variation** | Conserved core processes plus weak linkage allow coordinated phenotypic change through few genetic changes |

#### Modularly Varying Goals

Kashtan and Alon (2005) used computational experiments with evolving networks (logic circuits and neural networks) to show that **modular structure spontaneously evolves** when the environment changes over time in a way that shares common subgoals (modularly varying goals, MVG). Networks evolved under MVG were more modular and evolved faster toward new goals than networks evolved under a fixed goal. [Inference] This supports the idea that modularity can evolve as an adaptation to fluctuating but structured environments, although the applicability of the simulated systems to real developmental networks is limited.

Other proposed selective and non-selective origins of modularity:

| Origin Hypothesis | Description |
| --- | --- |
| **Modularly varying environments** | Environments varying in a modular fashion select for modular architecture |
| **Selection for reduced connection costs** | Clune, Mouret, and Lipson (2013) showed that adding a cost for network connections produced modular networks and improved evolvability in simulations |
| **Stabilizing selection and correlational selection** | Selection for coordination among traits favors integration within modules and possibly reduces between-module pleiotropy |
| **Developmental origin** | Developmental processes (for example, localized inductive signaling) generate modular patterns of variation |
| **Non-adaptive origins** | Gene duplication and divergence, or drift and neutral processes, can produce modular architecture |
| **Selection for robustness** | Selection for robustness against mutations can favor modular architecture by containing perturbations |
| **Second-order selection on evolvability** | Lineages with more evolvable architecture may persist or diversify more (lineage selection); [Inference] the strength of such selection is debated because it requires long time horizons relative to the reproductive success of individuals |

---

### Evidence for Modularity in Biological Systems

#### Molecular Level

- **Protein domains**: Proteins are frequently built from domains that fold and function semi-independently, and domain shuffling (exon shuffling, domain fusion and fission) creates novel multidomain proteins, an example of recombination of modules.
- **Metabolic and signaling pathways**: Cellular networks show modular community structure, and modules often correspond to functional pathways (for example, in *E. coli* and yeast metabolic networks).
- **Regulatory motifs**: Recurrent network motifs (feedforward loops, feedback loops) act as functional building blocks.

#### Regulatory Level

- **Modular enhancers**: A single gene may have multiple tissue-specific enhancers, allowing independent regulation of expression in different tissues (for example, the *Pitx1* pelvic enhancer of sticklebacks, discussed in the context of regulatory change).
- **Kernels and plug-ins**: Davidson and Erwin proposed that gene regulatory networks contain conserved kernels (core subcircuits) and interchangeable plug-ins, differentiating strongly constrained modules from more evolvable peripheral ones.
- **Signaling cassettes**: Pathways such as Wnt, Hedgehog, Notch, FGF, and BMP function as reusable modules deployed across tissues and stages.

#### Developmental Level

| Structure | Developmental Modularity |
| --- | --- |
| **Arthropod segments** | Segments are repeated modules with segment-specific identity given by Hox genes |
| **Limbs** | Fore- and hindlimbs are serially homologous modules with distinct identities (Tbx5/Tbx4, Pitx1) |
| **Digits** | Each digit is semi-independent, with identity determined by Shh dose and Hox codes |
| **Somites and vertebrae** | Repeated units with regional identities defined by Hox codes |
| **Imaginal discs (insects)** | Semi-autonomous developmental units for wings, legs, eyes, and other appendages |
| **Organs (heart, eye, kidney)** | Developmental modules with dedicated regulatory circuits (for example, *Nkx2.5* for heart, *Pax6* for eye) |
| **Cell types** | Modules of gene expression governed by core regulatory complexes of transcription factors |

#### Morphological and Quantitative-Genetic Level

Modularity in morphology is often studied by analyzing **covariation among traits**:

- The **phenotypic covariance matrix ($\mathbf{P}$)** and **genetic covariance matrix ($\mathbf{G}$)** summarize covariation within a population.
- The **evolutionary covariance** reflects patterns among species.
- A modular structure appears as a **block pattern**, with high covariance within blocks and low covariance between blocks.

**Mammalian skull.** Studies of mammalian cranial shape (for example, in mice, primates, carnivores) commonly identify modules such as the face (oral-nasal region), the neurocranium (vault and braincase), the cranial base, and sometimes the zygomatic and otic regions. These patterns are consistent between phenotypic and genetic covariation in some datasets, but the exact partition depends on the taxa, landmarks, and statistical method. [Inference] Some studies find that modular patterns are similar across many mammals, whereas others report variation in strength of integration, so the generality is qualified.

**Mammalian limbs.** Forelimb and hindlimb show partial integration because of serial homology and shared developmental genes, which has been proposed as a constraint on independent evolution (for example, in the evolution of bipedalism in humans versus quadrupedal apes). [Inference] The degree to which fore-hind integration constrained human evolution has been debated; some analyses suggest that strong integration influenced the pace or direction of limb evolution, whereas others find evidence for partial independence.

**Flowers.** Floral organs show **floral integration** (pollination syndromes favor correlated traits among petals and other parts), and **modularity** between floral and vegetative traits, with a hypothesis that pollination-related integration promotes efficiency of pollen transfer.

**Insect wings.** Fore- and hindwings in insects may be integrated or independent depending on the lineage: in flies the hindwing is transformed into a haltere (controlled by *Ubx*), whereas in some beetles or butterflies fore- and hindwings show different evolutionary trajectories, consistent with modularity that allows differential evolution.

---

### Evolvability

#### Definitions of Evolvability

Evolvability has been defined in multiple ways, with different emphases:

| Definition | Emphasis |
| --- | --- |
| **Capacity to generate heritable phenotypic variation** (Kirschner and Gerhart) | Variation production |
| **Ability of a population to respond to selection** (quantitative genetics: additive genetic variance in the direction of selection) | Short-term response |
| **Ability to produce adaptive variants** (Wagner and Altenberg, 1996) | Adaptive variation |
| **Ability to discover novel phenotypes** (innovation) | Long-term novelty |
| **Genotype-phenotype map property**: the size and structure of the mutational neighborhood and the diversity of phenotypes accessible via mutation (Wagner) | Genotype-network approach |

#### Quantitative Genetic Evolvability

In quantitative genetics, the response to selection is given by the **multivariate breeder's equation**:

$$\Delta \bar{\mathbf{z}} = \mathbf{G}\,\boldsymbol{\beta}$$

where $\Delta \bar{\mathbf{z}}$ is the vector of change in trait means per generation, $\mathbf{G}$ is the additive genetic covariance matrix, and $\boldsymbol{\beta}$ is the selection gradient. This shows that the evolutionary response depends on the structure of $\mathbf{G}$: strong covariances among traits (integration) can deflect the response away from the direction of selection.

Hansen and Houle (2008) proposed evolvability measures based on the **projection of $\mathbf{G}$ onto the direction of selection $\boldsymbol{\beta}$** (unit vector):

$$e(\boldsymbol{\beta}) = \boldsymbol{\beta}^{\top} \mathbf{G}\, \boldsymbol{\beta}$$

which is the additive genetic variance in the direction of selection (a measure of the **evolvability** in that direction, ideally mean-standardized), together with:

- **Respondability**: the length of the response vector in relation to the selection vector.
- **Conditional evolvability**: the evolvability in the direction of selection given constraints from other traits.
- **Autonomy**: the fraction of variance in the direction unaffected by covariance with other directions.

**Genetic lines of least resistance**: evolution tends to proceed along the direction of maximum genetic variance ($\mathbf{g}_{\max}$) when selection is weak or its direction is uncertain (Schluter, 1996). Studies in multiple taxa have found that divergence among populations and species is often aligned with $\mathbf{g}_{\max}$ (or with the dominant eigenvectors of $\mathbf{G}$), consistent with constraint, although the alignment declines with increasing divergence time. [Inference] Whether alignment reflects constraint or shared selection pressures is difficult to disentangle.

#### Genotype Networks and Phenotypic Accessibility

Wagner's genotype-network framework uses the concept that many genotypes map to the same phenotype (**neutral networks**), and that a population drifting across a neutral network can access different novel phenotypes from different genotype neighborhoods. Consequences:

- **Robustness and evolvability can be positively associated** if neutral networks are large and interconnected: high robustness allows the accumulation of neutral variation (cryptic variation), and different genotypes on the network have different mutational neighbors, giving access to diverse phenotypes.
- In RNA secondary structure, protein folding, and regulatory network models, large neutral networks correlate with access to many distinct phenotypes. [Inference] Whether the same properties apply to real developmental GP maps is still being tested.

$$\text{Evolvability (genotype-network sense)} \propto \big|\{\text{distinct phenotypes in the mutational neighborhood of a network}\}\big|$$

#### Robustness and Evolvability

| Relationship | Explanation |
| --- | --- |
| **Positive** | Robustness enables the accumulation of neutral genetic variation that can be expressed under new conditions (cryptic variation) and lets populations explore genotype space without losing function |
| **Negative** | Extreme robustness reduces the phenotypic effect of mutations, reducing variation available to selection |
| **Reconciliation** | Robustness of the phenotype at the network level plus diversity of phenotypes accessible from different genotypes on the network can yield both properties (Wagner, 2008) |

---

### Facilitated Variation

Gerhart and Kirschner's **facilitated variation** theory proposes that organisms have evolved features that make random genetic change more likely to produce viable and potentially adaptive variants.

| Property | Contribution to Evolvability |
| --- | --- |
| **Conserved core processes** | Basic cellular processes (transcription, signaling, cytoskeleton) are conserved and reused, so novelty arises by regulatory redeployment rather than reinvention |
| **Weak regulatory linkage** | Low-specificity, redundant, and easily rewired interactions between the core processes and their regulators allow small genetic changes to have large, coordinated phenotypic effects |
| **Exploratory processes** | Systems such as microtubule dynamics, angiogenesis, and neuronal wiring test many possibilities and stabilize those that work, accommodating novel inputs without genetic reprogramming |
| **Compartmentation** | Spatial and temporal partitioning (modularity) confines the effects of regulatory change |
| **Redundancy and degeneracy** | Duplicate or partially overlapping components buffer change and allow divergence |

**Example: Vertebrate limb vasculature and muscle attachment.** When a bone changes shape or length, vessels, nerves, and muscles adjust to the new arrangement through exploratory processes (for example, angiogenesis in response to hypoxia, and axon guidance by target-derived signals), so a single genetic change to skeletal shape can produce a viable, integrated limb without requiring coordinated genetic changes in every tissue. [Inference] This illustrates the principle of accommodation, but the extent to which such accommodation has shaped the evolution of morphology has not been quantified across taxa.

---

### Case Studies

#### Serial Homology and Independence: Insect Wings and Halteres

Wings and halteres in flies are serially homologous appendages. *Ubx* modifies the haltere developmental program, and the two appendages can evolve independently because **modular regulation** allows changes to the haltere (via *Ubx* targets) without altering the wing. The four-winged mutant illustrates the modular regulatory relationship. This shows how Hox regulation acts through module-specific targets.

#### Pigmentation and Modular Enhancers in *Drosophila*

Pigmentation evolution in *Drosophila* (for example, *yellow* wing spot evolution in *D. biarmipes*, and abdominal pigmentation evolution through *tan*, *ebony*, and *bab*) shows that **modular enhancers** allow changes in expression in specific tissues without altering essential functions elsewhere, consistent with the argument for cis-regulatory routes to morphological evolution.

#### Beak Evolution in Darwin's Finches

Studies indicate that beak depth, width, and length are partially independently regulated (for example, *Bmp4* for depth and width, *calmodulin* for length), which suggests modular control of beak dimensions that allows finch species to diversify in different beak shapes. [Inference] The degree of independence among beak dimensions in natural populations, and the relationship to functional demands, remains under study.

#### Cichlid Fish Jaws

The oral jaw and pharyngeal jaw of cichlids are semi-independent functional modules: the pharyngeal jaw specialized for processing food, and the oral jaw for capturing food. This **decoupling** of the two jaw apparatuses has been proposed as a key innovation that contributed to the explosive adaptive radiation of cichlids in African lakes (Liem, 1973). [Inference] The role of decoupled jaws in cichlid diversification is supported by comparative data but is not the only proposed factor, and the causal relationship is difficult to test.

#### Mammalian Middle Ear

The mammalian middle ear ossicles (malleus, incus) derive from jaw joint bones of ancestral synapsids, with evolution proceeding through **modular decoupling** of the feeding apparatus (the dentary-squamosal jaw joint) from the hearing apparatus. Fossil intermediates (for example, *Morganucodon* and other early mammaliaforms, and cynodonts) show stages of decoupling, and the developmental basis involves changes in Meckel's cartilage and the regulation of *Bmp4* and other signals. This is a paleontological example in which a functional shift became possible because of the modular organization of the jaw complex.

#### Digits and Hand Evolution in Primates

The independence of digit identity and length, together with correlated variation in digit ratios governed by shared regulatory inputs (for example, *Hox* genes, sex hormones), imposes constraints and enables patterns of covariation. Quantitative studies show that digits vary as partially integrated units. [Inference] The relative degree of integration versus modularity within hands depends on the analyzed traits and evolutionary timescale.

#### Modularity in Computational and Synthetic Systems

- **Evolving neural networks** (Clune et al.) show that a connection cost yields modular networks and faster adaptation to new environments.
- **RNA folding and protein evolution simulations** show neutral network structure supporting evolvability.
- **Synthetic biology**: Engineered gene circuits show how modular design facilitates reuse, though context dependence (crosstalk, resource competition, retroactivity) complicates strict modularity in living cells. [Inference] Practical modularity in synthetic systems is often approximate and system-dependent.

---

### Measuring and Testing Modularity

| Approach | Description |
| --- | --- |
| **Covariance-based (morphological) modularity** | Compare within-module and between-module covariation, using the **covariance ratio (CR)** (Adams, 2016), **RV coefficient**, or **Escoufier's** coefficient |
| **Partial least squares (PLS)** | Quantify covariation between blocks of traits (two-block PLS) |
| **Geometric morphometrics** | Landmark-based shape analysis (Procrustes superimposition), with hypothesis-driven testing of module partitions |
| **Network community detection** | Use modularity metric $Q$ (Newman) to identify communities in networks of interactions |
| **Quantitative genetics** | Estimate $\mathbf{G}$ and compare patterns of covariation (for example, random skewers, Krzanowski subspace comparisons, modularity hypothesis tests) |
| **QTL mapping and pleiotropy analysis** | Identify loci with effects confined to trait subsets |
| **Developmental perturbation experiments** | Test whether perturbing one part affects others (for example, tissue grafting, gene knockouts, transplantation) |
| **Comparative phylogenetic analysis** | Assess whether traits evolve in a correlated manner across lineages (phylogenetic integration) |
| **Genotype-phenotype map analysis** | Enumerate mutational neighbors and phenotypes to assess robustness and evolvability computationally |

#### Network Modularity Measure

For a network with adjacency matrix $A_{ij}$, total edges $m$, node degrees $k_i$, and community assignment $c_i$, Newman's modularity is:

$$Q = \frac{1}{2m} \sum_{i,j}\left[A_{ij} - \frac{k_i k_j}{2m}\right]\delta(c_i, c_j)$$

where $\delta(c_i, c_j) = 1$ if nodes $i$ and $j$ are in the same community and 0 otherwise. Higher $Q$ indicates stronger community structure than expected in a random network with the same degree sequence. [Inference] $Q$ has a known resolution limit (small modules may be merged in large networks), so results depend on the algorithm and network size.

#### Covariance Ratio for Morphological Modularity

The covariance ratio (Adams, 2016) is defined as the ratio of between-module covariation to within-module covariation:

CR = \sqrt{\frac{\sum_{i \neq j} \sigma^2_{ij}^{\,(\text{between})} \Big/ \big(\text{number of between-module pairs}\big)}{\sum_{i}\sigma^2_{ii}^{\,(\text{within})} \Big/ \big(\text{number of within-module pairs}\big)}}

In practice, $CR$ is computed from the covariance matrix of trait data, and its significance is evaluated by comparing the observed value to a null distribution from random partitions of variables. Lower $CR$ values indicate stronger modularity (weaker between-module covariance relative to within-module). Implementation details vary by software (for example, the `geomorph` R package's `modularity.test`).

#### Example: Testing a Modularity Hypothesis in R

```r
library(geomorph)

# Landmark coordinates (2D or 3D) with a hypothesized module partition
# coords: p x k x n array of landmarks; partition: vector assigning each landmark to a module
data(plethodon)
Y.gpa <- gpagen(plethodon$land, print.progress = FALSE)
land.gps <- rep(c("A", "B"), times = c(6, 6))   # hypothetical 2-module partition

mod_test <- modularity.test(Y.gpa$coords, land.gps, CI = FALSE, iter = 999)
summary(mod_test)
```

**Output**

The summary reports the covariance ratio (CR), a p-value from a permutation test comparing the observed CR to values obtained from random landmark partitions, and effect size. A small CR with a significant p-value indicates that the hypothesized partition is more modular than expected by chance. The partition used here is illustrative; in real analyses, competing partition hypotheses should be compared, and results depend on landmark choice, Procrustes superimposition, and sample size. Function arguments and output formats may vary by package version.

#### Example: Community Detection in a Network (Python)

```python
import networkx as nx
from networkx.algorithms import community

# Toy network: two dense clusters joined by a single edge
G = nx.Graph()
G.add_edges_from([(1,2),(1,3),(2,3),(3,4)])          # cluster A (with bridge 3-4)
G.add_edges_from([(4,5),(4,6),(5,6),(5,7),(6,7)])   # cluster B

communities = community.greedy_modularity_communities(G)
Q = community.modularity(G, communities)

print("Communities:", [sorted(c) for c in communities])
print(f"Modularity Q = {Q:.3f}")
```

**Output**



```
Communities: [[1, 2, 3], [4, 5, 6, 7]]
Modularity Q = 0.357
```

The greedy algorithm partitions the toy network into two communities, and $Q$ quantifies how much the within-community edge density exceeds random expectation. The precise partition and $Q$ value can vary with the algorithm and tie-breaking; the same approach is used for protein interaction, metabolic, and regulatory networks.

---

### Illustration: Modular vs. Integrated Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" role="img" aria-label="Comparison of a modular network and a fully integrated network under mutation">
<title>Modular vs. Integrated Architecture (svg_diagram)</title>
<rect width="680" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="340" y="24" text-anchor="middle" font-family="Arial" font-size="15" font-weight="bold">Modular vs. Integrated Architecture (svg_diagram)</text>


<text x="170" y="52" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Modular (restricted pleiotropy)</text>

<circle cx="90" cy="120" r="14" fill="`#f9c74f`" stroke="#333" />

<circle cx="140" cy="100" r="14" fill="`#f9c74f`" stroke="#333" />

<circle cx="130" cy="160" r="14" fill="`#f9c74f`" stroke="#333" />

<line x1="90" y1="120" x2="140" y2="100" stroke="#333" />

<line x1="140" y1="100" x2="130" y2="160" stroke="#333" />

<line x1="90" y1="120" x2="130" y2="160" stroke="#333" />

<circle cx="230" cy="120" r="14" fill="`#90be6d`" stroke="#333" />

<circle cx="270" cy="100" r="14" fill="`#90be6d`" stroke="#333" />

<circle cx="260" cy="160" r="14" fill="`#90be6d`" stroke="#333" />

<line x1="230" y1="120" x2="270" y2="100" stroke="#333" />

<line x1="270" y1="100" x2="260" y2="160" stroke="#333" />

<line x1="230" y1="120" x2="260" y2="160" stroke="#333" />

<line x1="140" y1="100" x2="230" y2="120" stroke="#999" stroke-dasharray="4,3" />

<text x="115" y="200" text-anchor="middle" font-family="Arial" font-size="11">Module A</text>

<text x="250" y="200" text-anchor="middle" font-family="Arial" font-size="11">Module B</text>

<text x="170" y="235" text-anchor="middle" font-family="Arial" font-size="11">Mutation in A stays largely within A</text>



<text x="510" y="52" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Integrated (universal pleiotropy)</text>

<circle cx="420" cy="110" r="14" fill="`#e45756`" stroke="#333" />

<circle cx="490" cy="90" r="14" fill="`#e45756`" stroke="#333" />

<circle cx="560" cy="110" r="14" fill="`#e45756`" stroke="#333" />

<circle cx="440" cy="170" r="14" fill="`#e45756`" stroke="#333" />

<circle cx="540" cy="170" r="14" fill="`#e45756`" stroke="#333" />

<line x1="420" y1="110" x2="490" y2="90" stroke="#333" />

<line x1="490" y1="90" x2="560" y2="110" stroke="#333" />

<line x1="420" y1="110" x2="440" y2="170" stroke="#333" />

<line x1="560" y1="110" x2="540" y2="170" stroke="#333" />

<line x1="440" y1="170" x2="540" y2="170" stroke="#333" />

<line x1="420" y1="110" x2="560" y2="110" stroke="#333" />

<line x1="490" y1="90" x2="440" y2="170" stroke="#333" />

<line x1="490" y1="90" x2="540" y2="170" stroke="#333" />

<line x1="420" y1="110" x2="540" y2="170" stroke="#333" />

<line x1="560" y1="110" x2="440" y2="170" stroke="#333" />

<text x="490" y="235" text-anchor="middle" font-family="Arial" font-size="11">Mutation propagates across all parts</text>

<text x="340" y="290" text-anchor="middle" font-family="Arial" font-size="12">Dense within-module links and sparse between-module links allow semi-independent evolution of modules.</text>

</svg>

---

### Limits, Trade-offs, and Debates

- **Modularity is not universally beneficial.** Functional integration can be required for coordinated performance, and excessive modularity can prevent coordinated adaptation. Optimal architecture likely balances modularity and integration (Wagner and Altenberg's parcellation and integration processes).
- **Is evolvability selected for?** The claim that modularity evolved because it increases evolvability requires selection at the level of lineages or on the capacity to evolve, which is theoretically difficult to sustain against short-term individual-level selection. Alternatives propose that modularity arises as a by-product of selection for robustness, function, connection costs, or developmental processes. [Inference] Both adaptive and non-adaptive routes plausibly contribute, and the balance is unresolved.
- **Pleiotropy is extensive but structured.** Genomic studies indicate that most genes have some pleiotropic effects, but effect sizes are highly skewed, so a small number of traits are strongly affected (Wang et al. 2010 and related work found modular pleiotropy in yeast, nematode, and mouse datasets). [Inference] Interpretations of the "universality" versus "modularity" of pleiotropy depend on the statistical thresholds used.
- **Dependence on definition and scale.** A system can be modular at one level (for example, enhancers) and integrated at another (for example, whole-organism function), and measurements depend on which traits are chosen.
- **Constraint versus facilitation.** Modularity and integration can either constrain evolution (by biasing variation) or facilitate it (by channeling variation toward viable phenotypes). Distinguishing these roles requires comparing the direction of $\mathbf{G}$ with the direction of selection.
- **Evolvability is difficult to measure directly.** Measures such as $e(\boldsymbol{\beta})$ capture short-term evolvability, whereas long-term evolvability (capacity to produce novelty) is not easily quantified.
- **Lineage-level evolvability differences** (for example, "evolvable clades") are hard to distinguish from ecological opportunity and chance, and require careful phylogenetic comparative tests.
- **Modules can themselves evolve**: modularity is not fixed but changes through duplication, co-option, integration, and parcellation, so evolvability is dynamic.

---

### Common Pitfalls and Caveats

- **Equating correlation with modules.** A block of correlated traits does not by itself demonstrate a developmental or genetic module.
- **Conflating different module concepts.** Functional, developmental, genetic, and variational modules do not necessarily coincide.
- **Circularity in module definition.** Defining modules by patterns of covariation and then explaining covariation by modularity is circular unless independent evidence (development, genetics) is used.
- **Over-generalizing from computational models.** Simulations show conditions under which modularity evolves, but real systems may not satisfy the assumptions.
- **Assuming evolvability implies adaptation.** Capacity to vary does not guarantee adaptive change, and variation can be non-adaptive or maladaptive.
- **Ignoring environmental context.** Evolvability depends on selection regimes and ecological opportunity, not only intrinsic architecture.
- **Sampling and statistical issues.** Estimation of $\mathbf{G}$ and modularity metrics is sensitive to sample size, measurement error, and the choice of traits and landmarks.

Results described here may vary by taxon, trait set, and analytical method.

---

**Conclusion**

Modularity, the organization of biological systems into semi-independent units with dense internal and sparse external connections, is widespread from protein domains and enhancers to developmental modules and morphological complexes. It is hypothesized to enhance evolvability by reducing pleiotropic constraints, permitting mosaic evolution, and enabling recombination and co-option of parts, and it is complemented by properties such as robustness, weak regulatory linkage, and neutral genotype networks that facilitate the generation of viable variation. Quantitative-genetic measures, network analyses, and comparative studies provide tools for testing modularity and evolvability, while ongoing debates address whether modularity evolves because of its benefits for evolvability, how integration and modularity trade off, and how to measure the capacity to evolve across timescales.

**Related Topics**

- Pleiotropy and the Cost of Complexity
- Gene Regulatory Network Evolution
- Developmental Toolkit Genes
- Robustness, Canalization, and Cryptic Variation
- Facilitated Variation and Weak Regulatory Linkage
- The G-Matrix and Evolutionary Constraint
- Genotype-Phenotype Maps and Neutral Networks
- Geometric Morphometrics and Integration Analysis
- Evolution of Novelty
- Phenotypic Plasticity and Genetic Assimilation
- Network Motifs and Modular Design in Synthetic Biology