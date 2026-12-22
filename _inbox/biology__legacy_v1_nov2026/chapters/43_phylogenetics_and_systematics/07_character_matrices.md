## Character Matrices


### Overview and Scope

A **character matrix** (also called a **data matrix** or **taxon-by-character matrix**) is a table that records the observed state of each of a set of **characters** for each of a set of **taxa** (operational taxonomic units, OTUs). Rows usually represent taxa and columns represent characters. Each cell holds the **character state** of one taxon for one character. The matrix is the primary input to most phylogenetic inference methods, including parsimony, maximum likelihood, and Bayesian analysis.

A matrix is not raw observation. Every column embodies a **primary homology hypothesis**: the claim that the states scored across taxa in that column are alternative versions of the same ancestral feature. Building a matrix therefore involves interpretation, and the quality of the resulting tree depends heavily on how characters are defined, delimited, and scored.

**Key Points**

- Rows are taxa, columns are characters, and cells are character states. The convention can be transposed, as in some molecular software.
- A column is a hypothesis of homology. Errors in character definition or alignment are errors of homology.
- Matrices can hold morphological, molecular, behavioral, biochemical, or combined (total evidence) data.
- Coding decisions (state delimitation, ordering, polymorphism, missing data) influence the tree and should be documented.
- A matrix is reusable and shareable, and public repositories such as MorphoBank and TreeBASE store matrices with their trees.

### Basic Terminology

| Term | Definition |
| --- | --- |
| **Taxon (OTU)** | A terminal unit in the analysis: a species, population, individual, or sequence |
| **Character** | A heritable, variable attribute that can be compared among taxa (for example, "number of wings" or "nucleotide at aligned site 247") |
| **Character state** | One of the alternative conditions of a character (for example, absent or present) |
| **Primary homology** | The initial hypothesis, made during coding, that states in a column are transformational alternatives of one feature |
| **Secondary homology** | The test of that hypothesis by congruence on the resulting tree |
| **Polarity** | The direction of change (which state is ancestral and which derived) |
| **Informative character** | A character that helps discriminate among trees. Its usefulness depends on the optimality criterion |
| **Missing data (?)** | A state that is unknown or unobservable for a taxon |
| **Inapplicable (–)** | A state that cannot logically be scored because a prerequisite feature is absent |
| **Polymorphism** | More than one state observed within a terminal |
| **Partition** | A subset of columns analyzed under a distinct model (for example, codon positions or separate genes) |

### Structure of a Character Matrix

#### Layout

| Taxon | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| Outgroup | 0 | 0 | 0 | 0 | 0 |
| Taxon A | 1 | 0 | 1 | 0 | 0 |
| Taxon B | 1 | 1 | 1 | 0 | 1 |
| Taxon C | 1 | 1 | 0 | 1 | 1 |
| Taxon D | 0 | 1 | 0 | 1 | ? |

Each row is a character vector for one taxon, and each column is the distribution of one character across taxa. Here the states 0 and 1 are arbitrary labels unless a coding rule says otherwise, and `?` marks a missing entry.

#### Common File Formats

| Format | Typical content | Features |
| --- | --- | --- |
| **NEXUS** (.nex) | Morphological or molecular matrices, trees, assumptions, and analysis blocks | Block-structured, supports character labels, state labels, ordered types, and partitions. Widely used by PAUP*, MrBayes, Mesquite, and others |
| **TNT / Hennig86** (.tnt) | Morphological matrices for parsimony | Compact, with commands for ordering and weights |
| **PHYLIP** (.phy) | Sequence alignments | Strict (or relaxed) format with name and sequence lines. Taxon name length limits depend on the variant |
| **FASTA** (.fas) | Sequences or alignments | Header plus sequence. No built-in partition information |
| **CSV / TSV** | Generic tables | Easy to edit, and requires conversion for most phylogenetic programs |
| **NeXML** | XML-based phylogenetic data | Rich metadata and standards-based |

**Example**

A minimal NEXUS data block for a discrete morphological matrix:



```
#NEXUS
BEGIN DATA;
  DIMENSIONS NTAX=5 NCHAR=5;
  FORMAT DATATYPE=STANDARD MISSING=? GAP=- SYMBOLS="01";
  MATRIX
    Outgroup  00000
    TaxonA    10100
    TaxonB    11101
    TaxonC    11011
    TaxonD    0101?
  ;
END;
```

The header lines state the number of taxa and characters, the data type, the missing-data symbol, and the allowed state symbols. Syntax details and defaults vary among programs and versions.

### Types of Characters and Data

#### Discrete Morphological and Other Qualitative Characters

Characters are scored as discrete states.

- **Binary characters**: two states (0 or 1), such as presence or absence of a feature.
- **Multistate characters**: three or more states (0, 1, 2, ...), such as "tail: absent (0), short (1), long (2)."
- **Neomorphic versus transformational coding** (see below): different ways to treat absence.

#### Continuous and Meristic Characters

- **Continuous characters** (body length, ratios) can be analyzed as continuous traits in some programs (TNT, TreeAnalyzer-like approaches, and Bayesian methods with continuous models), or **discretized** into states.
- **Meristic characters** are counts (such as number of vertebrae or stamens). They are often treated as ordered multistate characters.

Discretizing continuous data requires choosing break points, and different methods (gap coding, segment coding, and others) can yield different states, so the method used should be reported.

#### Molecular Characters

- **DNA or RNA alignments**: each column is a nucleotide position, with four states (A, C, G, T/U) plus ambiguity codes and gaps.
- **Protein alignments**: each column is an amino-acid position, with 20 states.
- **Codon-based matrices**: columns grouped by codon position, or models using 61 sense-codon states.
- **Structural genomic characters**: presence or absence of indels, transposable-element insertions, gene order, or chromosomal rearrangements, usually coded as binary characters.
- **Binary markers** such as restriction fragments or AFLP bands, which require careful homology assessment.

#### Other Data Types

| Type | Examples | Notes |
| --- | --- | --- |
| Behavioral | Song type, courtship display | Subject to plasticity and learning, and requires careful scoring |
| Ecological | Host plant, habitat | Often better used for downstream trait mapping than for tree building |
| Biochemical | Secondary metabolites, enzyme profiles | Used in chemotaxonomy |
| Anatomical and developmental | Muscle attachments, embryonic origin | Informative about homology |
| Cytological | Chromosome number, karyotype | Used in plants and some animals |

### Constructing a Character Matrix

#### Workflow

```mermaid
flowchart TD
    A["Define taxa: ingroup and outgroups"] --> B["Collect specimens and data sources"]
    B --> C["Identify variable features among taxa"]
    C --> D["Define characters and states: primary homology"]
    D --> E["Choose coding strategy: binary, multistate, ordering, inapplicables"]
    E --> F["Score each taxon for each character"]
    F --> G["Handle polymorphism and missing data"]
    G --> H["Check, document, and archive the matrix"]
    H --> I["Run analysis: parsimony, likelihood, Bayesian"]
    I --> J["Test homology by congruence and revise characters"]
    J --> D
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 330" width="660" height="330" role="img" aria-labelledby="cm-title">
<title id="cm-title">Anatomy of a Character Matrix (svg_diagram)</title>
<rect x="0" y="0" width="660" height="330" fill="#ffffff" />
<text x="330" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Character Matrix (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="150" y="60" width="60" height="30" fill="#eaf2f8" stroke="#1f4e79" />
<rect x="210" y="60" width="60" height="30" fill="#eaf2f8" stroke="#1f4e79" />
<rect x="270" y="60" width="60" height="30" fill="#eaf2f8" stroke="#1f4e79" />
<rect x="330" y="60" width="60" height="30" fill="#eaf2f8" stroke="#1f4e79" />
<text x="180" y="80">C1</text>
<text x="240" y="80">C2</text>
<text x="300" y="80">C3</text>
<text x="360" y="80">C4</text>
<rect x="50" y="90" width="100" height="30" fill="#eafaf1" stroke="#1e8449" />
<rect x="50" y="120" width="100" height="30" fill="#eafaf1" stroke="#1e8449" />
<rect x="50" y="150" width="100" height="30" fill="#eafaf1" stroke="#1e8449" />
<rect x="50" y="180" width="100" height="30" fill="#eafaf1" stroke="#1e8449" />
<text x="100" y="110">Outgroup</text>
<text x="100" y="140">Taxon A</text>
<text x="100" y="170">Taxon B</text>
<text x="100" y="200">Taxon C</text>
</g>
<g font-family="Arial, sans-serif" font-size="14" fill="#111111" text-anchor="middle" stroke="#555555">
<rect x="150" y="90" width="60" height="30" fill="#ffffff" />
<rect x="210" y="90" width="60" height="30" fill="#ffffff" />
<rect x="270" y="90" width="60" height="30" fill="#ffffff" />
<rect x="330" y="90" width="60" height="30" fill="#ffffff" />
<rect x="150" y="120" width="60" height="30" fill="#ffffff" />
<rect x="210" y="120" width="60" height="30" fill="#ffffff" />
<rect x="270" y="120" width="60" height="30" fill="#ffffff" />
<rect x="330" y="120" width="60" height="30" fill="#ffffff" />
<rect x="150" y="150" width="60" height="30" fill="#ffffff" />
<rect x="210" y="150" width="60" height="30" fill="#ffffff" />
<rect x="270" y="150" width="60" height="30" fill="#ffffff" />
<rect x="330" y="150" width="60" height="30" fill="#ffffff" />
<rect x="150" y="180" width="60" height="30" fill="#ffffff" />
<rect x="210" y="180" width="60" height="30" fill="#ffffff" />
<rect x="270" y="180" width="60" height="30" fill="#ffffff" />
<rect x="330" y="180" width="60" height="30" fill="#fdedec" />
</g>
<g font-family="Arial, sans-serif" font-size="14" fill="#111111" text-anchor="middle">
<text x="180" y="110">0</text><text x="240" y="110">0</text><text x="300" y="110">0</text><text x="360" y="110">0</text>
<text x="180" y="140">1</text><text x="240" y="140">0</text><text x="300" y="140">1</text><text x="360" y="140">0</text>
<text x="180" y="170">1</text><text x="240" y="170">1</text><text x="300" y="170">1</text><text x="360" y="170">0</text>
<text x="180" y="200">1</text><text x="240" y="200">1</text><text x="300" y="200">0</text><text x="360" y="200">?</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333">
<text x="410" y="80">Columns: characters (each a homology hypothesis)</text>
<text x="410" y="140">Rows: taxa (OTUs)</text>
<text x="410" y="170">Cells: character states</text>
<text x="410" y="200" fill="#c0392b">? = missing or unknown state</text>
<text x="410" y="230">Row 1 (Outgroup) sets the ancestral state 0</text>
</g>
<text x="330" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Schematic, with arbitrary example values</text>
</svg>

#### Step 1: Choose Taxa

Select ingroup taxa that represent the diversity of the group and include outgroups outside the ingroup to root the tree and polarize characters. Denser taxon sampling generally improves accuracy and breaks up long branches, though practical limits apply. When possible, score **species-level or population-level terminals from specimens**, not from composite or higher-level groupings, because coding higher taxa as single terminals assumes their monophyly and can introduce error ("exemplar" versus "compound terminal" approaches).

#### Step 2: Define Characters and States

A good character has several features:

1. **Heritable and independent**: it reflects genetic variation, not only environmental effect, and it is not merely a restatement of another character.
2. **Discrete and unambiguous states**: states are defined clearly and do not overlap.
3. **Hypothesized homology**: the states are plausibly transformational alternatives of the same feature.
4. **Variable and informative**: it varies among taxa in a way that can discriminate among groupings.
5. **Documented**: written descriptions, figures, and observation notes make the scoring repeatable.

A character should be written as a **character statement** with a defined set of states, for example:

> Character 12. Premaxilla, ascending process: absent (0); short, less than half the height of the nasal (1); long, more than half the height of the nasal (2).

Avoid compound characters that mix unrelated features, vague wording such as "large" or "small" without criteria, and characters correlated by definition.

#### Step 3: Neomorphic Versus Transformational Coding and Inapplicables

A major issue in morphological matrices is how to handle a feature that exists in some taxa and is absent in others, together with sub-features that exist only when the main feature is present.

| Approach | Description | Advantage | Limitation |
| --- | --- | --- | --- |
| **Reductive (neomorphic/transformational) coding** | A feature is scored as absent (0) or present (1), and a separate character describes variation within those taxa that have it, with the others scored as inapplicable (–) | Avoids mixing absence with a variable state | Many programs treat inapplicable entries like missing data, which can distort the analysis |
| **Composite (absence-as-state) coding** | A single multistate character with absence as one of the states | Simple, and avoids inapplicable entries | Treats absence as a state on a par with the others, so it can imply implausible transformations (for example, a direct change from "absent" to "long" and from "short" to "long" are given the same cost) |
| **Structured / hierarchical coding** | Explicitly model dependence between characters | More consistent with biology | Requires software that supports it, such as some Bayesian and parsimony implementations |

Methods for handling inapplicables continue to develop (for example, Brazeau et al., 2019, in the context of parsimony; and Hopkins and St. John, 2018). The choice of approach can affect results, and the policy used should be stated.

#### Step 4: Score the Taxa

Score from direct observation of specimens where possible, supplemented by literature and images. Record the **source** for each entry (specimen number, reference, or figure) and the observer. Score each taxon independently of the tree.

#### Step 5: Handle Polymorphism, Uncertainty, and Missing Data

| Situation | Symbol or approach | Meaning |
| --- | --- | --- |
| **Truly unknown** (not preserved, not examined) | `?` | Could be any state |
| **Inapplicable** | `–` | The character cannot apply, for example "tail color" when no tail exists |
| **Polymorphism** | `{01}` or `(01)` | The terminal exhibits both states. Handled as a polymorphism, with software-specific rules |
| **Uncertainty** | `{01}` or `[01]` | The state is one or the other, but unknown which. Software may treat polymorphism and uncertainty identically |
| **Ambiguity codes in sequences** | IUPAC codes (R = A/G, Y = C/T, N = any) | Used for unresolved base calls, mixed bases, or heterozygous sites |

Polymorphic and uncertain codings are often treated by software in the same way, though they mean different things, so documentation matters.

**Missing data** are common, especially in fossil and incompletely sequenced taxa. Missing entries on their own do not necessarily damage an analysis, because the quantity and distribution of informative data matter more than the percentage of missing cells. However, a taxon with too few scored characters can have an unstable position and produce many equally good trees, and wildcard taxa can collapse parts of a consensus tree (Wiens, 2003; Simmons, 2012). The effect depends on the method and data.

#### Step 6: Order and Weight Characters

| Option | Description | Typical use |
| --- | --- | --- |
| **Unordered (non-additive)** | Any state can change directly into any other at the same cost | Default for many qualitative multistate characters |
| **Ordered (additive)** | Changes must pass through intermediate states, such as 0 ↔ 1 ↔ 2 | Meristic or clearly graded characters, where intermediates are expected |
| **Irreversible (Dollo, Camin–Sokal)** | Gains or losses are restricted in direction | Rare, for characters thought to be effectively irreversible |
| **Equal weights** | All characters count the same | Default |
| **Implied weights, successive approximations** | Downweight characters that show more homoplasy | Used in parsimony to reduce the influence of unreliable characters |
| **Model-based** | Rates and state frequencies estimated (for example, the Mk model) | Bayesian and likelihood analyses |

Ordering is a hypothesis about how a character evolves, so it affects tree length and topology. Many authors recommend ordering only when there is a clear justification, and some test both options.

### Molecular Matrices and Alignment

#### Sequence Alignment as Homology Assessment

A molecular matrix is built by aligning sequences so that each column contains positions hypothesized to be **positionally homologous**. Gaps represent insertion or deletion events. Alignment programs include MAFFT, MUSCLE, Clustal Omega, and PRANK (the latter models insertions and deletions in an evolutionary framework). Alignments of protein-coding genes are often done at the amino-acid or codon level to preserve the reading frame.

**Key Points**

- Alignment is the primary-homology step for sequence data. Misaligned regions yield spurious signal.
- Highly variable regions that cannot be aligned reliably may be removed or masked (for example, with trimAl, Gblocks, or ClipKIT), though the effect of trimming on accuracy varies by data set and method.
- Alignment and tree inference can be done together in some approaches (such as BAli-Phy), and this reduces dependence on a single fixed alignment but is computationally heavy.

#### Treatment of Gaps

| Approach | Description |
| --- | --- |
| Gaps as missing data | The default in many likelihood programs. Insertion–deletion information is ignored |
| Gaps as a fifth state | Used in some parsimony analyses |
| Simple indel coding | Gaps are recoded as binary characters (present or absent) and appended to the matrix (Simmons & Ochoterena, 2000) |
| Modified complex indel coding | An extended scheme for overlapping gaps |

#### Partitioning and Concatenation

Data from several genes or regions can be joined into a **supermatrix** (concatenated alignment), with a **partition scheme** defining sets of columns (by gene, codon position, or rate class) that evolve under different models. Software such as PartitionFinder and ModelFinder (within IQ-TREE) can compare partitioning schemes.

| Strategy | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Concatenation (supermatrix)** | All loci combined into one matrix | Simple and powerful with many characters | Can be misleading when gene trees conflict because of incomplete lineage sorting |
| **Gene-tree summary methods** | Separate trees per locus, combined into a species tree (for example, ASTRAL) | Accounts for gene-tree discordance | Depends on the quality of individual gene trees |
| **Coalescent-based site methods** | Species tree inferred directly from site patterns (for example, SVDquartets) | Models the coalescent without gene-tree estimation | Computationally and statistically demanding at large scale |
| **Total evidence** | Molecular and morphological data in one analysis | Uses all available evidence, and places fossils with living taxa | Requires models for each data type |

### Informativeness and Matrix Properties

#### Parsimony-Informative Characters

For parsimony, a character is **informative** if it has at least two states that each occur in at least two taxa. Characters that are constant (all taxa share one state), or in which a state is found only in a single taxon (autapomorphy), do not distinguish among trees and do not affect the choice of the best tree under parsimony.

**Example**

Consider a five-taxon matrix of five binary characters:

| Taxon | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| Outgroup | 0 | 0 | 0 | 0 | 0 |
| A | 1 | 0 | 1 | 0 | 0 |
| B | 1 | 1 | 1 | 0 | 1 |
| C | 1 | 1 | 0 | 1 | 1 |
| D | 0 | 1 | 0 | 1 | 1 |

Counts of each state per character:

| Character | State 0 (taxa) | State 1 (taxa) | Informative? |
| --- | --- | --- | --- |
| C1 | Outgroup, D (2) | A, B, C (3) | Yes: each state in at least two taxa |
| C2 | Outgroup, A (2) | B, C, D (3) | Yes |
| C3 | Outgroup, C, D (3) | A, B (2) | Yes |
| C4 | Outgroup, A, B (3) | C, D (2) | Yes |
| C5 | Outgroup, A (2) | B, C, D (3) | Yes |

All five characters are informative in this contrived matrix. A character scored 1 for only one taxon would be an autapomorphy and would not be counted as informative.

#### Information Content and Signal

- **Number of characters versus taxa**: more characters generally provide more evidence, but a large matrix does not guarantee accuracy if the data have systematic bias.
- **Phylogenetic signal**: the tendency for characters to support one tree over others. It is evaluated through measures such as the consistency index (CI), retention index (RI), and the permutation tail probability (PTP) test or the likelihood-mapping approach.
- **Saturation**: at fast-evolving sites, multiple substitutions erase signal, so observed differences understate true change. Plots of observed against corrected distance can reveal saturation.
- **Compositional heterogeneity**: shifts in base or amino-acid frequencies among lineages can produce misleading groupings.

#### Matrix Descriptive Statistics

For a matrix of $n$ taxa and $c$ characters, the proportion of missing data is:

$$P_{\text{missing}} = \frac{\text{number of cells scored as ?}}{n \times c}$$

For a tree $T$ and character $k$ with $s_k$ observed steps and $m_k$ minimum possible steps:

$$CI = \frac{\sum_k m_k}{\sum_k s_k}$$

and the retention index uses $g_k$, the maximum possible steps for character $k$:

$$RI = \frac{\sum_k g_k - \sum_k s_k}{\sum_k g_k - \sum_k m_k}$$

The CI generally decreases as more taxa are added, so it should not be used to compare data sets of different size. Values of CI and RI describe fit and are not statistical tests of tree correctness.

### Worked Examples

#### Example 1: Building and Scoring a Small Morphological Matrix

**Example**

Suppose the goal is to relate four vertebrates (shark, salamander, lizard, mouse) using a lamprey as outgroup. Define five characters and states:

| No. | Character | States |
| --- | --- | --- |
| 1 | Jaws | absent (0); present (1) |
| 2 | Lungs or lung-derived organs | absent (0); present (1) |
| 3 | Paired limbs with digits | absent (0); present (1) |
| 4 | Amniotic egg | absent (0); present (1) |
| 5 | Hair | absent (0); present (1) |

Scoring:

| Taxon | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Lamprey (outgroup) | 0 | 0 | 0 | 0 | 0 |
| Shark | 1 | 0 | 0 | 0 | 0 |
| Salamander | 1 | 1 | 1 | 0 | 0 |
| Lizard | 1 | 1 | 1 | 1 | 0 |
| Mouse | 1 | 1 | 1 | 1 | 1 |

Interpretation:

- Character 1 is shared by all ingroup taxa: it separates the ingroup from the outgroup.
- Characters 2 and 3 unite salamander, lizard, and mouse.
- Character 4 unites lizard and mouse.
- Character 5 is an autapomorphy of mouse and is uninformative for grouping.

The nested pattern gives the topology (Lamprey,(Shark,(Salamander,(Lizard,Mouse)))). In this simplified example, shark lacks lungs, and the simplification ignores that lungs or their derivatives are found more widely in jawed fishes, so a real analysis would define and score lung and swim-bladder homologies more carefully.

#### Example 2: Parsing and Summarizing a Matrix in Python

**Example**

This script reads a small matrix, counts parsimony-informative characters, and reports the proportion of missing data.

```python
import pandas as pd

data = {
    "Outgroup": [0, 0, 0, 0, 0],
    "A":        [1, 0, 1, 0, 0],
    "B":        [1, 1, 1, 0, 1],
    "C":        [1, 1, 0, 1, 1],
    "D":        [0, 1, 0, 1, None],   # None = missing (?)
}
matrix = pd.DataFrame(data, index=[f"C{i}" for i in range(1, 6)]).T

def is_informative(col):
    counts = col.dropna().value_counts()
    return (counts >= 2).sum() >= 2

informative = matrix.apply(is_informative, axis=0)
missing_prop = matrix.isna().sum().sum() / matrix.size

print(matrix)
print("\nInformative characters:", list(informative[informative].index))
print("Proportion missing:", round(missing_prop, 3))
```

**Output**

The matrix prints with taxa as rows and characters C1 to C5 as columns. Characters C1 to C4 are informative, because each has two states that each occur in at least two taxa among the scored entries. C5 has state 0 in two taxa (Outgroup, A) and state 1 in two taxa (B, C), since taxon D is missing, so it is also informative. The reported proportion of missing data is $1/25 = 0.04$. Values are deterministic for this input, and display formatting may vary with the pandas version.

#### Example 3: Counting Parsimony Steps Across a Matrix

**Example**

This script applies the Fitch algorithm to a fixed tree and reports total tree length, CI, and RI for a binary matrix (missing data are not handled).

```python
def fitch(tree, states):
    if isinstance(tree, str):
        return {states[tree]}, 0
    left, right = tree
    ls, a = fitch(left, states)
    rs, b = fitch(right, states)
    inter = ls & rs
    if inter:
        return inter, a + b
    return ls | rs, a + b + 1

matrix = {
    "Out": [0, 0, 0, 0, 0],
    "A":   [1, 0, 1, 0, 0],
    "B":   [1, 1, 1, 0, 1],
    "C":   [1, 1, 0, 1, 1],
    "D":   [0, 1, 0, 1, 1],
}

tree = ("Out", (("A", "B"), ("C", "D")))   # outgroup-rooted tree

total_s = total_m = total_g = 0
for k in range(5):
    states = {t: matrix[t][k] for t in matrix}
    _, s = fitch(tree, states)
    n1 = sum(states.values())
    n0 = len(states) - n1
    m = 1                      # minimum steps for a binary character with both states
    g = min(n0, n1)            # maximum steps for a binary character on any tree
    total_s += s; total_m += m; total_g += g
    print(f"Character {k+1}: steps = {s}")

ci = total_m / total_s
ri = (total_g - total_s) / (total_g - total_m)
print("Tree length:", total_s)
print("CI:", round(ci, 3), " RI:", round(ri, 3))
```

**Output**

Character-by-character Fitch counts on this tree are: character 1 = 2, character 2 = 1, character 3 = 1, character 4 = 1, and character 5 = 1, giving a tree length of 6. The consistency index is $5/6 \approx 0.833$. For binary characters the maximum number of steps on any tree is $g = \min(n_0, n_1)$, which is 2 for characters 1 to 5 here (for example, character 1 has two taxa in state 0 and three in state 1). So $\sum g = 10$, and $RI = (10 - 6)/(10 - 5) = 0.8$. The numbers are deterministic for this input. The script is a teaching example that assumes a fixed rooted binary tree, unordered binary characters, and no missing data, and the formula for $g$ applies only to binary characters.

### Quality Control and Documentation

#### Checking a Matrix

1. **Verify dimensions**: the number of taxa and characters match the file header.
2. **Check for coding errors**: undefined symbols, wrongly entered states, or shifted columns.
3. **Check character logic**: look for dependent or duplicated characters, and inapplicable entries scored incorrectly.
4. **Inspect taxa**: look for rows with very high proportions of missing data.
5. **Identify suspect characters**: use homoplasy (CI, RI per character) to flag characters that conflict strongly with the rest, and re-examine them for scoring or homology errors.
6. **Re-score a subset** independently, or have a second observer score, to estimate repeatability.
7. **Run alignments through quality filters**, and inspect them visually.
8. **Contamination and paralogy checks** for molecular data: confirm that sequences are orthologous and not contaminant or paralogous copies, since paralog mixing creates false homology.

#### Documentation and Archiving

A well-documented matrix includes:

- A **character list** with full descriptions and state definitions.
- **Specimen and source information** (collection numbers, repository, GenBank accession numbers, and literature citations).
- **Coding decisions** for inapplicable, polymorphic, ordered, and weighted characters.
- **Software versions** and analysis settings.
- Deposition in repositories such as **MorphoBank**, **MorphoSource**, **TreeBASE**, **Dryad**, or **Zenodo**, so that others can reproduce and reuse the data.

### Sources of Error and Bias

| Problem | Description | Mitigation |
| --- | --- | --- |
| **Incorrect primary homology** | Non-homologous features scored as the same character | Careful anatomy and developmental study, and congruence tests |
| **Non-independence of characters** | Correlated characters (such as those tied to one function) give excess weight to one signal | Merge or remove redundant characters, and examine correlations |
| **Subjective state delimitation** | Boundaries between states are arbitrary | Define states with measurable criteria and report them |
| **Observer bias** | Scoring influenced by expected relationships | Score without reference to the tree, and use independent scorers |
| **Convergent characters** | Ecologically driven characters group unrelated taxa | Use many independent characters and congruence tests |
| **Missing data and wildcard taxa** | Incompletely scored taxa destabilize parts of the tree | Add data, use a posteriori pruning of unstable taxa to examine effects, or accept lower resolution |
| **Alignment error** | Positional homology misassigned | Use multiple alignment methods, and filter uncertain regions |
| **Paralogy and contamination** | Wrong gene copy or foreign sequence included | Orthology assessment, BLAST checks, and gene-tree inspection |
| **Model misspecification** | Evolutionary model does not fit the data | Model testing, site-heterogeneous models, and posterior predictive checks |
| **Taxon sampling bias** | Sparse sampling lengthens branches and promotes long-branch attraction | Increase sampling, especially of lineages that break up long branches |

### Matrices for Fossil and Total Evidence Analyses

Fossil taxa can be scored only for the characters that are preserved, so they often have a high proportion of missing data. Fossils can still be informative, since they often show character combinations absent in living taxa and so can change inferred polarity and relationships. In a **total evidence** matrix, living taxa have molecular and morphological data, and fossils have morphological data only. Analyses with the **fossilized birth–death model** or **tip dating** use the matrix together with stratigraphic ages to infer a time-calibrated tree (Ronquist et al., 2012; Heath et al., 2014). Results depend on the quality of the morphological matrix and on the clock and sampling models used.

### Common Misconceptions

1. **"A character matrix is a record of raw observation."** It already contains homology hypotheses, since the grouping of states into characters is interpretive.
2. **"A column with more variation is always more informative."** Variable but highly homoplastic or saturated characters can mislead, and informativeness depends on the method.
3. **"Missing data always ruin a phylogeny."** The effect depends on the amount and distribution of informative data, and many incomplete taxa can still be placed, though with lower resolution in some cases.
4. **"The 0 state always means ancestral."** State labels are arbitrary unless the coding rule states otherwise. Polarity is inferred from the outgroup.
5. **"Gaps are the same as missing data."** They can reflect real insertion or deletion events, and some analyses treat them as informative.
6. **"Autapomorphies are useless."** They do not affect the topology in parsimony, but they are valuable for diagnosing taxa and for models that use branch lengths.
7. **"More characters always mean a better tree."** Systematic error, such as compositional bias or long-branch attraction, can increase with data and can produce high support for the wrong tree.
8. **"Inapplicable and missing mean the same thing."** Missing means unknown, while inapplicable means the question does not logically apply.

### Practical Tools

| Tool | Use |
| --- | --- |
| Mesquite | Building, editing, and analyzing character matrices (NEXUS), and mapping characters on trees |
| MorphoBank | Web-based construction, annotation, and archiving of morphological matrices with images |
| TNT, PAUP* | Parsimony analysis of matrices, including implied weights and ordering |
| IQ-TREE, RAxML-NG | Maximum likelihood analysis of molecular matrices |
| MrBayes, BEAST 2, RevBayes | Bayesian analysis, including the Mk model for morphology and total evidence |
| MAFFT, MUSCLE, PRANK | Sequence alignment |
| trimAl, Gblocks, ClipKIT | Alignment trimming |
| PartitionFinder, ModelFinder | Partition scheme and model selection |
| R packages `ape`, `phangorn`, `phytools`, `Claddis`, `TreeTools` | Matrix handling, parsimony, and comparative analysis |
| Python libraries `Biopython`, `DendroPy`, `pandas` | Matrix parsing, conversion, and summary |

Software behavior and default settings vary by version, and versions and options should be recorded with each analysis.

### Study Questions

1. Why is each column of a character matrix described as a primary homology hypothesis, and how is that hypothesis tested after tree building?
2. In a matrix with 6 taxa, a binary character is scored 1 in exactly one taxon. Is it parsimony-informative? What kind of character is it?
3. Explain the difference between a missing entry (`?`) and an inapplicable entry (`–`), with an example for each.
4. Why can composite coding (absence as a state) produce implausible transformation costs? How does reductive coding address this?
5. A matrix of 10 taxa and 200 characters has 340 cells scored as `?`. Calculate the proportion of missing data.
6. Describe two advantages and two limitations of concatenating multiple genes into a supermatrix.

**Conclusion**

A character matrix is the structured dataset that links biological observation to phylogenetic inference. Its columns are homology hypotheses, its rows are the taxa being compared, and its cells are carefully defined character states. Constructing a good matrix requires clear character definitions, thoughtful decisions about coding, ordering, polymorphism, inapplicable and missing data, and careful alignment for molecular characters. Matrix properties such as informativeness, homoplasy, saturation, and missing data affect the reliability of the resulting tree, and thorough documentation and archiving make the work reproducible. Because the matrix is the foundation of the analysis, errors in character construction or scoring carry through every later step.

**Related Topics**

- Homology, analogy, and homoplasy
- Cladistics and character polarization
- Maximum parsimony and tree-length calculation
- Maximum likelihood and Bayesian models for discrete characters (Mk model)
- Multiple sequence alignment and homology of sequence data
- Supermatrix, partitioning, and species-tree methods
- Total evidence and tip-dating analysis
- Missing data, wildcard taxa, and phylogenetic stability
- Ancestral state reconstruction and character mapping
- Data archiving and standards (NEXUS, MorphoBank, TreeBASE)