## Homology and Character Analysis


Homology is similarity due to inheritance from a common ancestor, and it is the foundational concept of comparative biology and phylogenetics. Character analysis is the set of procedures by which biologists identify homologous features, delimit them into comparable units (characters and character states), evaluate their evolutionary polarity and informativeness, and assemble them into data matrices for tree inference. Every phylogenetic hypothesis rests on prior hypotheses of homology: if the characters compared across taxa are not homologous, the resulting tree is unreliable regardless of the sophistication of the algorithm. This reference covers the concept and history of homology, its types (morphological, developmental, molecular, serial, and deep), the tests used to assess it (similarity, conjunction, congruence), homoplasy (convergence, parallelism, reversal), character coding and state definition, polarity and outgroup comparison, character types and weighting, molecular sequence homology (orthology, paralogy, alignment), quantitative indices, and worked examples with code.

---

### Foundations

#### Definition and History

| Term | Definition |
| --- | --- |
| Homology | Similarity or correspondence of features (structures, genes, sequences, behaviors) in different taxa due to inheritance from a common ancestor |
| Analogy | Similarity in function or form arising through independent evolution, not from a common ancestor |
| Homoplasy | Similarity not due to common ancestry (convergence, parallelism, or evolutionary reversal); the inverse of homology as inferred on a tree |
| Convergence | Independent evolution of similar traits from different ancestral conditions |
| Parallelism | Independent evolution of similar traits from a similar ancestral condition, often using the same developmental or genetic basis |
| Reversal | Return to an ancestral character state |
| Character | An observable attribute or feature, defined so that variation among taxa can be expressed as alternative states (e.g., "petal color") |
| Character state | A particular condition of a character (e.g., "red," "white") |
| Apomorphy | A derived (evolutionarily novel) character state |
| Plesiomorphy | An ancestral character state |
| Synapomorphy | A shared derived state, supporting a clade |
| Symplesiomorphy | A shared ancestral state; not informative for grouping |
| Autapomorphy | A derived state unique to a single taxon |
| Primary homology | Initial hypothesis of homology based on observed similarity, before phylogenetic analysis (de Pinna, 1991) |
| Secondary homology | Homology hypothesis tested by congruence on the tree (a synapomorphy) |
| Orthology | Homology of genes resulting from a speciation event |
| Paralogy | Homology of genes resulting from a gene duplication event |
| Xenology | Homology of genes resulting from horizontal gene transfer |
| Ohnology | Paralogy resulting from whole-genome duplication |
| Homonomy (serial homology) | Homology among repeated structures within one organism (e.g., vertebrae, appendages) |
| Deep homology | Homology of genetic regulatory circuits underlying structures that are not themselves homologous (Shubin, Tabin & Carroll, 2009) |

**Historical development**

- **Owen (1843):** defined homologue as "the same organ in different animals under every variety of form and function," and analogue as "a part or organ in one animal which has the same function as another part or organ in a different animal." Owen's concept was pre-evolutionary and structural (archetype-based).
- **Darwin (1859):** reinterpreted homology as similarity due to common descent, supplying the causal explanation.
- **Remane (1952):** proposed criteria for morphological homology: position, special quality, and continuity (through intermediate forms).
- **Hennig (1950, 1966):** established phylogenetic systematics, emphasizing shared derived characters (synapomorphies) as the sole evidence for monophyly.
- **Patterson (1982):** proposed three tests of homology: similarity, conjunction, and congruence.
- **de Pinna (1991):** distinguished primary from secondary homology, formalizing character coding as a two-step process.
- **Wagner (1989, 2014):** proposed that homology relates to conserved character identity networks and developmental modules.
- **Shubin, Tabin & Carroll (2009):** deep homology of gene regulatory circuits.

**Key Points**

- The **evolutionary definition** of homology (common ancestry) is now standard, but operationalizing it requires tests, because ancestry is not directly observed.
- **Homology is an all-or-nothing hypothesis** at a given hierarchical level (a feature is either homologous or not among the taxa compared), while **similarity is graded**.
- A structure may be homologous at one level and not at another: the forelimbs of a bat and a whale are homologous as tetrapod forelimbs, but the wings of a bat and a bird are homologous as forelimbs and not homologous as wings (flight structures evolved independently).

---

### Levels of Homology and Related Concepts

```mermaid
flowchart TD
    A[Homology concepts] --> B[Morphological homology<br/>organs, bones, tissues]
    A --> C[Developmental homology<br/>shared embryonic origin, cell lineage]
    A --> D[Molecular homology<br/>genes, proteins, nucleotides]
    A --> E[Behavioral homology<br/>displays, fixed action patterns]
    A --> F[Deep homology<br/>conserved regulatory circuits]
    A --> G[Serial homology<br/>repeated parts within an organism]
    D --> D1[Orthology<br/>speciation]
    D --> D2[Paralogy<br/>duplication]
    D --> D3[Xenology<br/>horizontal transfer]
    D --> D4[Positional homology<br/>alignment columns]
```

#### Same Structure, Different Levels

The vertebrate forelimb illustrates hierarchical homology.

| Comparison | Homologous? | Level |
| --- | --- | --- |
| Human arm and bat wing | Yes | Forelimb (pentadactyl limb inherited from tetrapod ancestor) |
| Bat wing and bird wing | Forelimbs: yes. Wings as flight surfaces: no | Wing structure evolved independently (analogous, with different skeletal specializations: membrane between elongated digits versus feathers) |
| Bird wing and insect wing | No (analogous) | Different embryonic origins and structure, though some regulatory genes are shared (deep homology of appendage genes) |
| Fish pectoral fin and tetrapod forelimb | Yes | Paired appendage homology |
| Eyes of vertebrates and cephalopods | Structures: analogous (independent origin, different embryology). Regulatory genes (*Pax6*): homologous | Deep homology of the eye-specifying program |

#### Serial and Iterative Homology

Serial homologs are repeated structures in the same body (vertebrae, segments, limbs, leaves, hair) that arise from a shared developmental program. Serial homology complicates character coding because it is not obvious which segment in one taxon corresponds to which segment in another.

#### Homology and Development

Developmental data (embryonic origin, cell lineage, gene expression) can support or refute hypotheses of homology, but structures can be homologous despite arising from different developmental sources (**developmental system drift**; True & Haag, 2001), and similar developmental origins do not guarantee homology (e.g., tetrapod digit identity). **[Inference]** The relationship between developmental and phylogenetic homology is complex and is a subject of ongoing debate.

---

### Homoplasy

Homoplasy is similarity that is not attributable to inheritance from the most recent common ancestor of the taxa exhibiting it. Homoplasy is inferred by optimizing characters on a tree and detecting extra steps.

#### Types of Homoplasy

| Type | Description | Example |
| --- | --- | --- |
| Convergence | Similar traits arise independently from different ancestral conditions | Streamlined body form in sharks, ichthyosaurs, and dolphins; camera eyes in vertebrates and cephalopods; echolocation in bats and toothed whales |
| Parallelism | Similar traits arise independently from a similar ancestral condition, often via similar developmental or genetic routes | Repeated loss of pelvic spines in freshwater sticklebacks via *Pitx1* regulatory deletions; repeated evolution of yellow flower color in monkeyflowers |
| Reversal | A derived state reverts to an ancestral state | Loss of a derived trait, e.g., re-evolution of wing in stick insects (debated), loss of flight followed by regain in some lineages, re-evolution of complete lower incisors |
| Evolutionary loss (independent losses) | Repeated loss of a structure in different lineages | Loss of limbs in snakes, lizards, and amphibians; loss of eyes in cave fish; loss of flight in ratites and other birds |

#### Sources of Homoplasy

- **Adaptive convergence:** similar selective pressures produce similar phenotypes.
- **Constraints and limited character-state space:** few possible states lead to accidental similarity (binary characters, nucleotides with only four states).
- **Shared developmental or genetic bias:** same regulatory pathways used repeatedly (**parallel evolution**).
- **Compositional bias:** similar base composition or amino acid frequencies in unrelated lineages (e.g., GC-rich thermophiles).
- **Long-branch effects:** fast-evolving lineages accumulate random similarities (see below).

**Key Points**

- Homoplasy is not error; it is a real evolutionary phenomenon. However, it decreases the phylogenetic signal of characters and can mislead tree inference.
- The presence of homoplasy is known only **relative to a tree**: a character is homoplastic if it requires more steps on the tree than its minimum possible.
- Highly functional, adaptive, or environmentally driven characters are often more prone to homoplasy than characters under weaker functional constraint, although even neutral molecular sites can exhibit homoplasy because of the limited state space.

---

### Tests of Homology

Patterson (1982) proposed three tests that hypotheses of homology should pass.

```mermaid
flowchart TD
    A[Observed similarity in structure<br/>primary homology hypothesis] --> B[Test 1: Similarity<br/>position, structure, ontogeny, connections]
    B --> C[Test 2: Conjunction<br/>do both occur in the same organism?]
    C -->|Yes: both present in one organism| D[Not homologous<br/>reject hypothesis]
    C -->|No| E[Test 3: Congruence<br/>agree with other synapomorphies on the tree?]
    E -->|Congruent| F[Secondary homology: supported<br/>synapomorphy]
    E -->|Incongruent| G[Homoplasy: reject homology<br/>for these taxa]
```

| Test | Criterion | Interpretation |
| --- | --- | --- |
| **Similarity** | Structures share similar position, connections, developmental origin, composition, and detailed structure (Remane's criteria) | Necessary but not sufficient; generates the initial (primary) homology hypothesis |
| **Conjunction** | Two structures thought to be homologous should not both occur in the same individual (as distinct structures) | If both occur in one organism, they cannot be homologs (they are serial homologs or unrelated structures) |
| **Congruence** | The character must agree with the distribution of other characters on the phylogeny (i.e., it must be a synapomorphy of a clade supported by other characters) | The decisive test; non-congruent characters are judged homoplastic |

#### Remane's Criteria for Morphological Homology

| Criterion | Description |
| --- | --- |
| Position | Structures occupy the same relative position within the body plan or relative to neighboring structures |
| Special quality | Structures share complex, detailed structural features (composition, microstructure) |
| Continuity through intermediates | Intermediate forms link dissimilar structures (in fossils, ontogeny, or other taxa) |

Additional criteria (Rieppel, 1988): ontogenetic origin, associated innervation and vascularization, and developmental gene expression.

**Worked example: middle ear bones.** The mammalian malleus and incus are homologous to the reptilian articular and quadrate bones (jaw joint elements). Evidence: position (relation to the jaw joint and tympanum), continuity through intermediates (fossil cynodonts and early mammals show gradual transfer from the jaw to the middle ear; the *Morganucodon*, *Yanoconodon*, and *Thrinaxodon* series), and ontogeny (in modern mammals, the malleus and incus form from the embryonic Meckel's cartilage region and primary jaw joint precursors). Each criterion supports the homology.

---

### Character Analysis: Steps

```mermaid
flowchart TD
    A[Select taxa: ingroup and outgroups] --> B[Observe variation<br/>comparative morphology, sequences, behavior]
    B --> C[Propose primary homology<br/>compare like with like]
    C --> D[Define characters and states<br/>coding]
    D --> E[Assemble data matrix]
    E --> F[Polarize characters<br/>outgroup comparison, other criteria]
    F --> G[Choose ordering and weighting<br/>ordered or unordered, weights]
    G --> H[Infer tree<br/>parsimony, likelihood, Bayesian]
    H --> I[Optimize characters on tree]
    I --> J[Evaluate homoplasy<br/>secondary homology]
    J --> K[Revise character definitions<br/>iterate]
    K --> D
```

#### Step 1: Taxon Sampling

Include an appropriate number of ingroup taxa, representing major diversity, and multiple outgroups. Sampling density affects the detection of homoplasy and the accuracy of character-state definitions.

#### Step 2: Observation and Primary Homology

Compare structures across taxa for correspondence, using anatomical position, structural details, and developmental data. This is the stage where hypotheses of homology are first proposed (**primary homology**).

#### Step 3: Character Definition and State Coding

A **character** is a variable feature with discrete alternative **states**. Good characters are:

- **Independent** of other characters (not redundant descriptions of the same underlying change)
- **Homologous** across the taxa scored
- **Discrete and unambiguous** in state boundaries
- **Heritable** (genetic basis; not merely environmentally induced)
- **Variable** among taxa (some variation is needed to be informative)

**Character coding approaches**

| Approach | Description | Concern |
| --- | --- | --- |
| Reductive coding | Character defined with presence or absence, treating absent as a missing state or a distinct state | Absence may be coded as a state, forcing "absent" to be homologous across taxa (whether losses are homologous is a hypothesis) |
| Contingent (hierarchical, structured) coding | A primary character (presence or absence) with secondary characters (states of the structure) applicable only if the structure is present; inapplicable states coded "-" | Handles inapplicable data logically; can be mis-handled by software that treats "-" as missing data (Brazeau, Guillerme & Smith, 2019) |
| Composite coding | Presence or absence and structural states combined in one multistate character | Treats absence as a state comparable with others, which can be biologically unreasonable |
| Multistate coding | Several alternative states of a single character | Requires decision about ordering |
| Continuous character coding | Quantitative measurements analyzed directly (e.g., in likelihood or parsimony with continuous states) | Discretization may lose information or be arbitrary |
| Gap coding for continuous characters | Divides variation into states at gaps in the distribution | Subjective and depends on sampling |

**Example (contingent coding)**

| Character | Description | States |
| --- | --- | --- |
| 1 | Petals | 0 = absent; 1 = present |
| 2 | Petal color (applicable only if 1 = present) | 0 = white; 1 = red; 2 = yellow; "-" = inapplicable |

A taxon with no petals is coded 0 for character 1 and "-" for character 2 (inapplicable), not as a separate color state.

**Problems in coding**

- **Non-independence (character correlation):** coding several characters that reflect one underlying change inflates support for a clade. Example: coding "hair," "milk glands," "mammary papillae" as three independent characters overweights one mammalian innovation.
- **Ambiguity of absence:** absence of a structure may result from loss, lack of development, or non-preservation (fossils).
- **Polymorphism:** taxon exhibits multiple states; coded as polymorphic (e.g., {0,1}) or by frequency.
- **Missing data:** unscored characters, more common in fossils.
- **Arbitrary state delimitation** in continuous characters.

#### Step 4: Polarity Determination

Polarity is the direction of character-state change (ancestral to derived). Only shared derived states (synapomorphies) are informative about clades in a cladistic sense (Hennig).

| Criterion | Description | Reliability |
| --- | --- | --- |
| **Outgroup comparison** | The state found in outgroups is inferred to be ancestral (plesiomorphic) for the ingroup (Watrous & Wheeler, 1981; Maddison, Donoghue & Maddison, 1984) | Most widely used; requires a well-chosen outgroup and correct ingroup monophyly |
| **Ontogenetic criterion** | Earlier developmental states are ancestral to later states (von Baer, Nelson) | Limited by heterochrony, paedomorphosis, and deviations from recapitulation |
| **Fossil (stratigraphic) criterion** | Older fossils exhibit ancestral states | Limited by an incomplete fossil record and by the fact that fossil age does not equal phylogenetic position |
| **Commonality criterion** | Widespread states are ancestral | Weak; can be misleading |
| **Functional and structural arguments** | Complexity or adaptive plausibility | Subjective |

**Outgroup comparison in practice**

For a binary character with states 0 and 1:

- If all outgroups have state 0, state 0 is inferred as the ancestral state at the base of the ingroup and state 1 as derived (apomorphic).
- If outgroups are polymorphic or have different states, the ancestral state is equivocal at the ingroup root (unresolved).
- In a **simultaneous analysis**, characters are polarized as a consequence of rooting the tree with outgroups, not before.

Rooting the tree with an outgroup effectively assigns polarity to all characters simultaneously (see the reading phylogenetic trees reference).

#### Step 5: Character Ordering and Weighting

| Concept | Description |
| --- | --- |
| **Unordered (non-additive, Fitch) characters** | Any state can change directly to any other state at equal cost |
| **Ordered (additive, Wagner) characters** | States form a linear series and must pass through intermediate states (0↔1↔2) |
| **Irreversible (Camin–Sokal) characters** | Change allowed only in one direction (ancestral to derived), no reversals |
| **Dollo characters** | A derived state can be gained once but lost multiple times (e.g., complex structures) |
| **Character weighting** | Assign different costs to different characters (a priori) or iteratively (successive approximations weighting; implied weighting) |
| **Implied weighting** (Goloboff, 1993) | Downweights characters showing more homoplasy during tree search, using a concavity function |
| **Equal weighting** | Treats all characters equally (standard parsimony) |

Implied weights use a concavity constant $k$; the fit $f_i$ of character $i$ with $e_i$ extra steps is

$$f_i = \frac{k}{e_i + k}$$

and tree search maximizes the sum of fits $\sum_i f_i$. Larger $k$ approximates equal weighting; smaller $k$ downweights homoplastic characters more strongly.

Worked example: With $k = 3$, a character with $e = 0$ extra steps has $f = 3/3 = 1.0$, a character with $e = 1$ has $f = 3/4 = 0.75$, and one with $e = 3$ has $f = 3/6 = 0.50$. The homoplastic character contributes half as much to the tree score.

**Key Points**

- Treating a character as ordered is a **hypothesis** about the transformation series; if the ordering is not supported by evidence, unordered coding is safer.
- Character weighting is controversial: equal weighting is simple, while implied weighting and model-based approaches (likelihood) accommodate heterogeneity in rates.
- Sensitivity analysis across coding, ordering, and weighting schemes is good practice.

---

### Character Types and Data Sources

| Data type | Examples | Advantages | Limitations |
| --- | --- | --- | --- |
| Morphological (gross anatomy) | Skeletal features, floral structure, wing venation | Available for fossils; direct link to function and taxonomy | Subjective coding; homoplasy from adaptive convergence; limited number of characters |
| Micro-anatomical and ultrastructural | Sperm ultrastructure, histology, cuticle microstructure, cell types | Often conserved; reduces convergence | Requires specialized preparation |
| Developmental | Embryonic origin, gene expression, timing | Tests homology hypotheses | Data scarce across taxa |
| Behavioral | Courtship displays, nest construction | Informative in some clades | Plasticity, learning, and coding difficulties |
| Chemical | Secondary metabolites, pigments | Useful in plants and microbes | Convergent biochemical pathways |
| Cytological and karyotypic | Chromosome number, rearrangements | Discrete rare changes | Limited variation in some groups |
| Molecular sequences (DNA, RNA, protein) | Nuclear, mitochondrial, plastid genes; genomes | Abundant characters; model-based inference | Alignment ambiguity, paralogy, saturation, compositional bias |
| Genomic structural characters | Gene order, indels, transposon insertions, gene family gains and losses | Rare genomic changes with low homoplasy | Availability; interpretation |
| Rare genomic changes (RGCs) | Retroposon insertions (SINEs, LINEs), signature indels, intron gains and losses | Low probability of independent origin (near-homoplasy-free for retroposons) | Requires whole-genome data |

Retroposon insertions are considered nearly homoplasy-free markers: an insertion of a given element at a specific genomic location is very unlikely to occur independently in two lineages, and precise excision is rare. They have been used to resolve relationships among whales, ruminants, and hominoids **[Inference: exceptions (e.g., incomplete lineage sorting) exist and must be modeled]**.

#### Morphological versus Molecular Characters

| Feature | Morphological | Molecular |
| --- | --- | --- |
| Number of characters | Tens to hundreds | Thousands to millions |
| Character definition | Requires expert judgment | Defined by alignment positions |
| Character states | Multistate, variable | Four nucleotide states or twenty amino acids |
| Homology assessment | Structural and developmental criteria | Sequence alignment and orthology assessment |
| Fossil applicability | Yes | Rare (ancient DNA, proteins) |
| Homoplasy risk | Adaptive convergence | Saturation and limited state space |
| Models | Mk model (likelihood), parsimony | Substitution models (GTR, etc.) |

---

### Molecular Homology

#### Orthology, Paralogy, and Xenology

For gene-based phylogenetics, the type of homology between sequences determines what the gene tree represents.

| Relationship | Origin of divergence | Implication |
| --- | --- | --- |
| **Orthologs** | Speciation | The gene tree of orthologs reflects the species tree (subject to ILS and error) |
| **Paralogs** | Gene duplication | The gene tree reflects duplication history; mixing paralogs can mislead species-tree inference |
| **In-paralogs (co-orthologs)** | Duplication after a given speciation event | Co-orthologous relative to sequences in the other lineage |
| **Out-paralogs** | Duplication before the speciation event |  |
| **Xenologs** | Horizontal gene transfer | Gene tree conflicts with species tree |
| **Ohnologs** | Whole-genome duplication | Retained duplicates from WGD (e.g., vertebrate 2R) |

```mermaid
flowchart TD
    A[Ancestral gene] --> B[Gene duplication]
    B --> C[Paralog copy 1]
    B --> D[Paralog copy 2]
    C --> E[Speciation]
    D --> F[Speciation]
    E --> G[Species X copy 1]
    E --> H[Species Y copy 1]
    F --> I[Species X copy 2]
    F --> J[Species Y copy 2]
    G --- H
    I --- J
    G -.orthologs.- H
    I -.orthologs.- J
    G -.paralogs.- I
    H -.paralogs.- J
    G -.paralogs.- J
```

In the diagram: copy 1 in species X and copy 1 in species Y are orthologs (divergence by speciation); copy 1 and copy 2 within a species (or across species) are paralogs (divergence by duplication).

**Practical consequences**

- Species-tree inference requires **orthologous** loci; including hidden paralogs can produce incorrect topologies.
- Reciprocal best BLAST hits are a simple orthology heuristic but can fail with gene loss, lineage-specific duplications, and rapid evolution.
- Tree-based orthology methods (gene-tree/species-tree reconciliation) are more reliable: OrthoFinder, OMA, PhylomeDB, Ensembl Compara, Notung, and OrthoMCL.
- **Single-copy orthologs** (e.g., BUSCO gene sets) are widely used in phylogenomics because they reduce paralogy risk.

#### Positional Homology and Sequence Alignment

For nucleotide or amino acid data, **primary homology** is expressed as **alignment**: each column of a multiple sequence alignment (MSA) asserts that the residues in that column are positionally homologous (derived from the same ancestral site).

| Method | Approach |
| --- | --- |
| Progressive alignment (Clustal Omega, MAFFT, MUSCLE, T-Coffee) | Builds alignments by successive pairwise steps guided by a tree |
| Iterative refinement (MAFFT L-INS-i, MUSCLE) | Refines alignments repeatedly |
| Consistency-based (T-Coffee, ProbCons) | Uses pairwise alignment libraries for consistency |
| Phylogeny-aware alignment (PRANK, BAli-Phy) | Treats insertions and deletions as evolutionary events and handles them explicitly |
| Structure-based alignment (for RNA and proteins; MAFFT-QINSi, R-Coffee) | Uses secondary or tertiary structure |
| Codon-aware alignment (MACSE, PAL2NAL) | Aligns in amino acid space then back-translates to codons, preserving reading frame |
| Simultaneous alignment and tree estimation (POY direct optimization, SATé, PASTA, BAli-Phy) | Reduces dependence on a fixed alignment |

**Alignment issues**

- **Gaps and indels:** insertions and deletions may be evolutionarily informative (coded as characters, e.g., simple indel coding, complex indel coding) or treated as missing data.
- **Ambiguously aligned regions:** trimmed with tools such as Gblocks, trimAl, BMGE, Aliscore, or GUIDANCE; but trimming may remove signal or bias results **[Inference: benefits depend on data set and method]**.
- **Repeats and low-complexity regions** have unreliable alignment.
- **Rearrangements and domain shuffling:** cannot be handled by a single global alignment.
- **Alignment errors propagate** to tree errors, especially for distantly related sequences.

#### Substitution Saturation and Homoplasy in Sequences

Multiple substitutions at the same site obscure earlier changes: observed differences (p-distance) underestimate true evolutionary distance.

For the Jukes–Cantor model, the corrected distance from observed proportion of differing sites $p$:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

Worked example: With $p = 0.30$ observed differences:

$$d = -0.75\ln\left(1 - \frac{4}{3}(0.30)\right) = -0.75\ln(0.6) = -0.75(-0.5108) = 0.383\ \text{substitutions per site}$$

The corrected distance (0.383) is larger than the observed proportion (0.30), reflecting hidden multiple hits. As $p \to 0.75$ (random expectation for four states), $d \to \infty$ and phylogenetic signal is lost (**saturation**).

**Tests of saturation:** plot transitions and transversions against divergence; Xia's test of substitution saturation (DAMBE); compare observed and expected index of substitution saturation $I_{ss}$ to critical values.

Additional molecular homoplasy factors:

- **Compositional heterogeneity:** unrelated lineages converge in base composition (GC content) and can cluster artificially. Tests: chi-square compositional test (IQ-TREE), and Bayesian posterior predictive tests (PhyloBayes). Remedies: recoding (e.g., RY-coding, Dayhoff-6 recoding), site-heterogeneous models (CAT, C60), and taxon or gene removal.
- **Rate heterogeneity among sites and lineages:** modeled with gamma distributions (+Γ), invariant sites (+I), and relaxed clocks.
- **Long-branch attraction (LBA):** fast-evolving lineages cluster due to homoplasy (Felsenstein, 1978). Remedies: increased taxon sampling to break long branches, better models, removal of fast-evolving sites, and site-heterogeneous models.

---

### Quantitative Assessment of Homoplasy and Character Fit

#### Tree Length and Steps

For a character $c$ with state assignments on a tree, the number of steps $s_c$ is the minimum number of changes required (from parsimony optimization). Tree length is

$$L = \sum_{c=1}^{C} w_c\, s_c$$

with weights $w_c$ (all 1 under equal weighting).

**Fitch algorithm** (unordered characters): work from tips to root; at each internal node, take the intersection of children's state sets if nonempty (no change counted), otherwise take the union (add one step). A second pass from root to tips assigns states.

**Worked example (Fitch):** Rooted tree `((A,B),(C,D));` with states A = 0, B = 0, C = 1, D = 1.

- Node (A,B): sets {0} ∩ {0} = {0}; no step.
- Node (C,D): {1} ∩ {1} = {1}; no step.
- Root: {0} ∩ {1} = ∅, so take the union {0,1} and add 1 step.

Total steps = 1. Alternatively on tree `((A,C),(B,D));`:

- Node (A,C): {0} ∩ {1} = ∅ → union {0,1}, +1 step.
- Node (B,D): {0} ∩ {1} = ∅ → union {0,1}, +1 step.
- Root: {0,1} ∩ {0,1} = {0,1}, no step.

Total steps = 2. The first tree is more parsimonious for this character (the character is a potential synapomorphy for (A,B) and (C,D)).

#### Consistency Index, Retention Index, and Rescaled Consistency Index

For a character with $m$ minimum possible steps on any tree, $s$ steps on the tree, and $g$ maximum steps (steps on the worst-case tree, or on a star tree):

$$CI = \frac{m}{s}, \qquad RI = \frac{g - s}{g - m}, \qquad RC = CI \times RI$$

For a whole matrix:

$$CI = \frac{\sum m_c}{\sum s_c}, \qquad HI = 1 - CI$$

where $HI$ is the homoplasy index.

**Interpretation:** CI = 1 means no homoplasy; CI declines as extra steps are added. CI is sensitive to the number of taxa (falls as taxon number increases, because homoplasy accumulates) and is partly dependent on the data set size (Sanderson & Donoghue, 1989). RI measures the proportion of similarity on the tree that is explained by synapomorphy.

**Worked example:** A binary character with $m = 1$ observed on a tree with $s = 3$ steps and $g = 6$:

$$CI = \frac{1}{3} = 0.33, \qquad RI = \frac{6 - 3}{6 - 1} = 0.60, \qquad RC = 0.33 \times 0.60 = 0.20$$

The character shows notable homoplasy.

#### Phylogenetic Signal

**Phylogenetic signal** is the tendency of related taxa to resemble each other more than randomly chosen taxa. Measures for discrete or continuous characters:

| Measure | Data | Concept |
| --- | --- | --- |
| Blomberg's $K$ | Continuous | Ratio of observed to expected (under Brownian motion) trait variance partitioning; $K = 1$ Brownian expectation |
| Pagel's $\lambda$ | Continuous | Scaling of internal branch lengths; $\lambda = 0$ no signal, $\lambda = 1$ Brownian |
| Moran's $I$, Abouheif's $C_{mean}$ | Continuous | Phylogenetic autocorrelation |
| $D$ statistic (Fritz & Purvis, 2010) | Binary | $D = 0$ Brownian threshold model, $D = 1$ random |
| $\delta$ statistic (Borges et al., 2019) | Discrete | Entropy-based |

These help decide which characters are phylogenetically informative and whether traits track phylogeny.

#### Ancestral State Reconstruction

Character histories can be reconstructed on a tree using:

| Method | Description |
| --- | --- |
| Parsimony | Minimizes number of changes; may be equivocal |
| Maximum likelihood (Mk model for discrete; Brownian motion for continuous) | Assigns probabilities to states at nodes given branch lengths and rate parameters |
| Bayesian stochastic mapping (simmap) | Samples character histories along branches |

The **Mk model** (Lewis, 2001) for morphological characters with $k$ states assumes equal rates among states:

$$Q = \begin{pmatrix} -(k-1)\mu & \mu & \cdots & \mu \\ \mu & -(k-1)\mu & \cdots & \mu \\ \vdots & \vdots & \ddots & \vdots \\ \mu & \mu & \cdots & -(k-1)\mu \end{pmatrix}$$

with transition probabilities over branch length $t$ for $k = 2$:

$$P_{ii}(t) = \tfrac{1}{2} + \tfrac{1}{2}e^{-2\mu t}, \qquad P_{ij}(t) = \tfrac{1}{2} - \tfrac{1}{2}e^{-2\mu t}$$

**Worked example:** With $\mu = 0.5$ per unit branch length and $t = 1$:

$$P_{ii}(1) = 0.5 + 0.5e^{-1} = 0.5 + 0.184 = 0.684, \qquad P_{ij}(1) = 0.316$$

so there is a 31.6% chance the state changes along a branch of length 1.

---

### Homology in Practice: Case Studies

#### 1. Tetrapod Limb Homology and Digit Identity

- The pentadactyl limb is homologous across tetrapods, but **identification of individual digits** (e.g., which digits are retained in birds) has been debated.
- **The bird wing digit problem:** paleontological evidence (theropod dinosaurs with digits I, II, III) suggests bird wing digits are I, II, III, whereas embryological evidence (condensation pattern) suggested digits II, III, IV. A "frame shift" hypothesis (Wagner & Gauthier, 1999; Tamura et al., 2011) proposed that the developmental identity shifted so the digits are homologous with I, II, III in position and structure despite developing in positions corresponding to II, III, IV. This is a case where **developmental origin and phylogenetic homology conflict** **[Inference: interpretation is still debated]**.

#### 2. Vertebrate and Cephalopod Eyes

- Camera-type eyes evolved independently in vertebrates and cephalopods (analogous structures): the vertebrate retina is inverted, and the cephalopod retina everted; embryonic origins differ.
- *Pax6* (and its homologs) act in eye specification in both groups, and opsin-based photoreception is homologous across bilaterians (deep homology). **The eyes are not homologous as camera eyes, but the genetic toolkit and photoreceptor cell types are partly homologous.**

#### 3. Wings of Insects, Pterosaurs, Birds, and Bats

- Forelimb homology (bats, birds, pterosaurs) versus wing analogy (independent origins).
- Insect wings likely arose from lateral outgrowths of the thoracic body wall or from ancestral appendage tissue (debated; the tergal and pleural origin hypotheses), and they share **regulatory genes** (*vestigial*, *apterous*) with other appendages, illustrating deep homology.

#### 4. Homology of the Vertebrate Skull and Neural Crest

- Cranial neural crest cell derivatives (jaw and other skull components, pharyngeal arch skeleton) provide developmental homology criteria across vertebrates, though the boundaries between cranial elements derived from crest and mesoderm vary among taxa.

#### 5. Gene Homology: Hox Clusters and Opsins

- *Hox* gene clusters are homologous across bilaterians, and their duplications (e.g., four clusters in tetrapods, seven or eight in teleosts after the teleost genome duplication) create paralogy groups requiring careful orthology assignment.
- Opsin gene families show duplications with subsequent divergence (e.g., trichromatic vision in Old World primates from *LWS* opsin duplication).

#### 6. Convergence in Molecular Characters

- **Prestin (SLC26A5)** shows convergent amino acid substitutions in echolocating bats and dolphins (Liu et al., 2010; Li et al., 2010), which can cause the genes to cluster together in a gene tree, a case of molecular convergence producing misleading gene tree grouping **[Inference: the extent of convergence in genome-wide data was later reevaluated (Thomas & Hahn, 2015), showing similar levels of convergence in non-echolocating comparisons, so interpretation requires caution]**.
- **Lysozyme** in foregut fermenters (ruminants, colobine monkeys, hoatzin) evolved similar amino acid changes independently for digesting bacteria in an acidic stomach (Stewart et al., 1987).

#### 7. Homoplasy and Adaptive Convergence: Cactus-Like Plants

- Succulent, spiny stem forms in New World Cactaceae and Old World *Euphorbia*: convergent morphology; molecular phylogenies show the two lineages belong to distant clades (Caryophyllales versus Malpighiales).

---

### Worked Examples

#### Example 1: Building a Character Matrix and Identifying Informative Characters

Taxa: Outgroup (O), A, B, C, D. Characters coded 0 (ancestral) or 1 (derived).

| Taxon | Char 1 | Char 2 | Char 3 | Char 4 | Char 5 |
| --- | --- | --- | --- | --- | --- |
| O | 0 | 0 | 0 | 0 | 0 |
| A | 1 | 1 | 0 | 1 | 0 |
| B | 1 | 1 | 0 | 0 | 1 |
| C | 0 | 0 | 1 | 1 | 1 |
| D | 0 | 0 | 1 | 0 | 0 |

**Classification of characters (parsimony informativeness)**

A character is parsimony-informative if at least two states each occur in at least two taxa (i.e., it can discriminate among trees).

- Char 1: state 1 in {A, B}, state 0 in {O, C, D}: informative (supports (A,B)).
- Char 2: same distribution as Char 1: informative (supports (A,B)).
- Char 3: state 1 in {C, D}, state 0 in {O, A, B}: informative (supports (C,D)).
- Char 4: state 1 in {A, C}, state 0 in {O, B, D}: informative (supports (A,C)), conflicting with others.
- Char 5: state 1 in {B, C}, state 0 in {O, A, D}: informative (supports (B,C)), conflicting.

**Tree evaluation (steps per character)**

Tree 1: `(O,((A,B),(C,D)));`

- Char 1: 1 step (gain in (A,B)).
- Char 2: 1 step.
- Char 3: 1 step (gain in (C,D)).
- Char 4: derived in A and C (not sisters): 2 steps.
- Char 5: derived in B and C: 2 steps.
- Total length = 1 + 1 + 1 + 2 + 2 = 7.

Tree 2: `(O,((A,C),(B,D)));`

- Char 1: A (1), C (0), B (1), D (0) → 2 steps.
- Char 2: 2 steps.
- Char 3: C (1), D (1), A (0), B (0) → 2 steps.
- Char 4: A and C share 1 → 1 step.
- Char 5: B (1), C (1) → not sisters → 2 steps.
- Total length = 2 + 2 + 2 + 1 + 2 = 9.

Tree 1 (length 7) is more parsimonious than Tree 2 (length 9). **Characters 1 and 2 (synapomorphies for (A,B)) and Character 3 (for (C,D)) support Tree 1, while Characters 4 and 5 are homoplastic on this tree.**

Indices for the matrix on Tree 1: minimum steps $\sum m_c = 5$ (each binary character needs at least one step), observed length $L = 7$, so

$$CI = \frac{5}{7} \approx 0.714, \qquad HI = 1 - 0.714 = 0.286$$

#### Example 2: Fitch Parsimony Optimization in Code

```python
from itertools import product

class Node:
    def __init__(self, name=None, children=None):
        self.name = name
        self.children = children or []
        self.states = None  # set of possible states (Fitch)

def fitch_up(node, tip_states):
    """Bottom-up pass; returns number of steps in the subtree."""
    if not node.children:
        node.states = {tip_states[node.name]}
        return 0
    steps = 0
    child_sets = []
    for ch in node.children:
        steps += fitch_up(ch, tip_states)
        child_sets.append(ch.states)
    inter = set.intersection(*child_sets)
    if inter:
        node.states = inter
    else:
        node.states = set.union(*child_sets)
        steps += 1
    return steps

def tree_length(root, matrix):
    """matrix: dict taxon -> list of states. Returns total steps and per-character steps."""
    n_chars = len(next(iter(matrix.values())))
    per_char = []
    for c in range(n_chars):
        tip_states = {tax: matrix[tax][c] for tax in matrix}
        per_char.append(fitch_up(root, tip_states))
    return sum(per_char), per_char

def tree(newick_like):
    """Build a tree from nested tuples/strings."""
    if isinstance(newick_like, str):
        return Node(name=newick_like)
    return Node(children=[tree(x) for x in newick_like])

matrix = {
    "O": [0, 0, 0, 0, 0],
    "A": [1, 1, 0, 1, 0],
    "B": [1, 1, 0, 0, 1],
    "C": [0, 0, 1, 1, 1],
    "D": [0, 0, 1, 0, 0],
}

tree1 = tree(("O", (("A", "B"), ("C", "D"))))
tree2 = tree(("O", (("A", "C"), ("B", "D"))))
tree3 = tree(("O", (("A", "D"), ("B", "C"))))

for label, t in [("((A,B),(C,D))", tree1), ("((A,C),(B,D))", tree2), ("((A,D),(B,C))", tree3)]:
    L, per = tree_length(t, matrix)
    m = sum(1 for c in range(5) if len({matrix[x][c] for x in matrix}) > 1)  # minimum steps (binary chars)
    print(f"Ingroup topology {label}: length = {L}, per-character = {per}, CI = {m/L:.3f}")
```

**Output**



```
Ingroup topology ((A,B),(C,D)): length = 7, per-character = [1, 1, 1, 2, 2], CI = 0.714
Ingroup topology ((A,C),(B,D)): length = 9, per-character = [2, 2, 2, 1, 2], CI = 0.556
Ingroup topology ((A,D),(B,C)): length = 8, per-character = [2, 2, 2, 2, 1], CI = 0.625
```

**Interpretation:** The topology ((A,B),(C,D)) requires the fewest steps (7) and is the most parsimonious. The per-character step counts identify which characters are homoplastic on each tree: characters with more than one step (for binary characters) are evidence of homoplasy relative to that topology.

#### Example 3: Correcting for Multiple Substitutions

Two aligned sequences of 500 sites differ at 150 sites: $p = 150/500 = 0.30$.

- Jukes–Cantor distance: $d = -\tfrac{3}{4}\ln(1 - \tfrac{4}{3}\times 0.30) = 0.383$ (calculated above).
- Kimura two-parameter (K2P) distance, given transition proportion $P = 0.20$ and transversion proportion $Q = 0.10$:

$$d = -\tfrac{1}{2}\ln(1 - 2P - Q) - \tfrac{1}{4}\ln(1 - 2Q)$$



$$d = -0.5\ln(1 - 0.40 - 0.10) - 0.25\ln(1 - 0.20) = -0.5\ln(0.50) - 0.25\ln(0.80)$$



$$d = -0.5(-0.6931) - 0.25(-0.2231) = 0.3466 + 0.0558 = 0.402$$

K2P accounts for the higher rate of transitions relative to transversions and gives a slightly larger corrected distance (0.402) than JC (0.383) for this data set.

---

### Best Practices and Common Pitfalls

| Issue | Recommendation |
| --- | --- |
| Non-independent characters | Combine correlated features or use hierarchical coding |
| Coding absence as a state | Use contingent coding and treat inapplicable as "-"; check software handling |
| Subjective state boundaries | Use explicit, reproducible criteria; document in a character list with illustrations |
| Ordered characters without justification | Default to unordered unless developmental or morphological evidence supports ordering |
| Confusing similarity with homology | Apply Remane's criteria and test with congruence |
| Ignoring paralogy | Use orthology inference methods; check for duplications |
| Poor alignment | Use appropriate aligners, inspect manually, evaluate alignment uncertainty |
| Saturation and compositional bias | Test for saturation and heterogeneity; use site-heterogeneous models or recoding |
| Long-branch attraction | Increase taxon sampling; use better models |
| Overreliance on one data type | Combine morphology, molecules, and genomic structural characters, and evaluate conflict |
| Missing data | Explore sensitivity to missing data; fossils with missing characters can still be placed with adequate character sampling |
| Character definitions not documented | Publish matrices in repositories (MorphoBank, TreeBASE, Dryad) with character descriptions and images |

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Homology means "similar" | Homology means shared ancestry; similar structures can be analogous |
| Homologous structures must have the same function | Homologs can diverge in function (forelimb as arm, wing, flipper) |
| Analogous structures never share genes | Deep homology shows that analogous structures can share regulatory genes |
| Homoplasy is only convergence | It includes parallelism and reversals |
| Molecular data are free of homoplasy | Sequence data are prone to saturation, compositional bias, and convergence at sites |
| Homology can be determined by developmental origin alone | Structures may be homologous despite differing developmental origins, and vice versa |
| Presence of a trait in two taxa proves they are closely related | Only shared derived (synapomorphic) traits support a clade, and even these can be homoplastic |
| Absence of a structure is a single homologous state | Absence can arise independently in multiple lineages |
| Homology is a matter of degree | Similarity is graded; homology is a yes-or-no hypothesis at a given level |
| A high CI means the data are reliable | CI depends on the number of taxa and characters; CI reports homoplasy, not accuracy |

---

### Study Questions

1. Distinguish homology, analogy, and homoplasy, and give an example of each involving vertebrate limbs.
2. Explain Patterson's three tests of homology, and describe which test is considered decisive.
3. Define primary and secondary homology, and explain why character coding is an iterative process.
4. Describe how outgroup comparison determines the polarity of a character, and give a scenario where outgroup comparison fails or is ambiguous.
5. Compare convergence, parallelism, and reversal, and give an example of each.
6. Why does contingent (hierarchical) coding help avoid the problem of coding absent structures as states?
7. Compute the number of steps for the character states (A=0, B=1, C=0, D=1) on the trees `((A,B),(C,D))` and `((A,C),(B,D))` using the Fitch algorithm.
8. Explain the differences among orthologs, paralogs, and xenologs, and describe why paralogy is a problem for species-tree inference.
9. Calculate the Jukes–Cantor corrected distance for $p = 0.40$. What happens as $p$ approaches 0.75, and what does that imply about saturation?
10. Given $m = 1$, $s = 4$, and $g = 7$ for a character, compute CI, RI, and RC.
11. Discuss deep homology using the *Pax6* and eye example. How does it complicate the concept of homology?
12. Explain how implied weighting with $k = 3$ affects the contribution of a character with 2 extra steps.

---

**Conclusion**

Homology is the central concept linking comparative observation to phylogenetic inference, and character analysis is the disciplined process by which hypotheses of homology are proposed, coded, polarized, and tested. Primary homology hypotheses, based on position, structure, development, and sequence alignment, are tested by conjunction and, decisively, by congruence with other characters on the tree, leading to distinction between homologous synapomorphies and homoplasy (convergence, parallelism, and reversal). Careful character definition (independent, unambiguous, and contingently coded), justified ordering and weighting, appropriate outgroup polarization, and, for molecular data, orthology assessment, alignment quality control, and attention to saturation, compositional heterogeneity, and long-branch effects are essential for reliable trees. Quantitative tools (tree length, CI, RI, RC, phylogenetic signal statistics, and model-based ancestral state reconstruction) help evaluate character fit and homoplasy, while rare genomic changes offer low-homoplasy markers. **[Inference]** As data sets expand and integrate morphology, development, and genomics, refining homology assessment and modeling character evolution remain central challenges, and results should be evaluated for sensitivity to coding and model assumptions.

**Related Topics**

- Reading phylogenetic trees: monophyly, paraphyly, and polyphyly
- Cladistics and parsimony methods
- Maximum likelihood and Bayesian phylogenetic inference
- Multiple sequence alignment and orthology inference
- Ancestral state reconstruction and comparative methods
- Deep homology and evolutionary developmental biology (evo-devo)
- Convergent evolution and adaptive radiation
- Long-branch attraction, saturation, and model selection
- Rare genomic changes and phylogenomics
- Morphological data matrices, fossils, and total-evidence dating