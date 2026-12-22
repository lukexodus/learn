## Protein Families and Homology


### Overview

Proteins are not unique, isolated inventions. Most proteins belong to **families** of evolutionarily related molecules that share a common ancestor. Identifying these relationships is one of the central tasks of computational and comparative biology, because homology allows function, structure, and mechanism to be transferred from characterized proteins to uncharacterized ones.

- **Homology**: similarity due to shared evolutionary ancestry. It is a qualitative, binary inference: two sequences either share a common ancestor or they do not.
- **Similarity and identity**: quantitative, measurable properties of an alignment. High similarity is *evidence for* homology but is not the same thing as homology.
- **Protein family**: a group of proteins related by common ancestry, usually recognized by significant sequence similarity, conserved structure, and often related function.
- **Superfamily**: a broader group of families whose relationship is supported mainly by structural and functional evidence, even where sequence similarity is low.

**Key Points**

- Homology is inferred, never directly observed. It is a statement about history.
- There is no such thing as "30% homologous." Sequences are 30% identical, or they are homologous.
- Structure is more conserved than sequence, so structural comparison detects more distant relationships than sequence comparison.
- Family membership supports functional prediction, but function can diverge, especially after duplication.

### Homology versus Similarity

| Term | Nature | Measured how | Example statement |
| --- | --- | --- | --- |
| Identity | Quantitative | Fraction of aligned positions with the same residue | "The two proteins are 42% identical over 210 aligned residues" |
| Similarity | Quantitative | Fraction of aligned positions with identical or chemically conservative residues (via a substitution matrix) | "They are 61% similar" |
| Homology | Qualitative, evolutionary | Inferred from statistically significant similarity, structure, and context | "They are homologous" |
| Analogy | Qualitative | Similar function or structure arising by independent (convergent) evolution | Subtilisin and chymotrypsin both use a Ser-His-Asp catalytic triad but have unrelated folds |

Percent identity for an alignment of length $L$ with $M$ identical matches is:

$$\text{Identity} = \frac{M}{L} \times 100\%$$

Conventions differ on whether $L$ includes gaps, whether it is the shorter sequence length, or the full alignment length. Always state which denominator was used.

### Types of Homologous Relationships

Homologs are subdivided according to the evolutionary event that separated them.

| Relationship | Origin | Typical functional expectation |
| --- | --- | --- |
| **Orthologs** | Separated by a **speciation** event | Often retain the same function in different species |
| **Paralogs** | Separated by a **gene duplication** event | Often diverge in function (neofunctionalization or subfunctionalization) |
| **In-paralogs** | Duplication occurred after the speciation event of interest | Lineage-specific paralogs |
| **Out-paralogs** | Duplication occurred before the speciation event of interest | Ancient paralogs present in both lineages |
| **Xenologs** | Related by **horizontal gene transfer** | Function depends on the new host context |
| **Ohnologs** | Paralogs arising from a whole-genome duplication | Seen in vertebrate and plant lineages |

The expectation that orthologs share function (the "ortholog conjecture") is widely used but is not universally true. Some studies suggest paralogs within a species can sometimes be as functionally similar as orthologs across species [Inference: the strength of this effect depends on the dataset and the definition of function].

```mermaid
flowchart TD
    A["Ancestral gene in ancestral species"] --> B["Gene duplication"]
    B --> C["Copy A1"]
    B --> D["Copy A2"]
    C --> E["Speciation"]
    D --> F["Speciation"]
    E --> G["Species 1: A1"]
    E --> H["Species 2: A1"]
    F --> I["Species 1: A2"]
    F --> J["Species 2: A2"]
```

In this scheme, the A1 genes in Species 1 and Species 2 are orthologs of each other (separated by speciation), as are the two A2 genes. A1 and A2 within the same species are paralogs (separated by duplication). A1 in Species 1 and A2 in Species 2 are also paralogs.

### Classification Levels

Families are organized into nested hierarchies. The exact thresholds are conventions, not laws, and different resources use different cutoffs.

| Level | Defining evidence | Typical sequence identity (rough guide) |
| --- | --- | --- |
| Family | Clear sequence-level homology | Often above about 30% identity |
| Superfamily | Structural and functional features suggest common ancestry | Often below 30% identity |
| Fold | Similar arrangement and connectivity of secondary structure elements, with no requirement of common ancestry | Variable |
| Class | Overall secondary structure content (all-α, all-β, α/β, α+β) | Not applicable |
| Clan (Pfam) | Groups of Pfam families inferred to share a common origin | Variable |

[Inference: identity cutoffs are approximate rules of thumb and vary between databases and protein groups.]

#### Well-Studied Examples

| Family or Superfamily | Members | Conserved Feature |
| --- | --- | --- |
| Globins | Myoglobin, hemoglobin α and β, neuroglobin, cytoglobin, leghemoglobin | Globin fold with heme-binding pocket |
| Serine proteases (chymotrypsin family) | Trypsin, chymotrypsin, elastase, thrombin | Ser-His-Asp triad and double β-barrel |
| Protein kinases | Src, PKA, CDK2, EGFR kinase domain | Bilobal catalytic domain with HRD and DFG motifs |
| Immunoglobulin superfamily | Antibodies, T-cell receptors, MHC, CD4, cell adhesion molecules | Ig β-sandwich fold |
| Ras superfamily of small GTPases | Ras, Rho, Rab, Arf, Ran | P-loop, switch regions |
| Cytochrome P450 | CYP3A4 and hundreds of others | Heme-thiolate catalytic center |
| Homeodomain proteins | Hox, Pax, Antennapedia | Helix-turn-helix DNA-binding domain |

### Evolutionary Mechanisms Generating Families

1. **Gene duplication**: a gene is copied by unequal crossing over, retrotransposition, or whole-genome duplication. One copy is freed from selective constraint and may acquire new function.
2. **Divergence**: accumulated point mutations, insertions, and deletions change the sequence over time.
3. **Domain shuffling**: recombination, often at exon boundaries, joins domains into novel combinations.
4. **Gene fusion and fission**: genes merge into multi-domain genes or split.
5. **Horizontal gene transfer**: acquisition of genes from other organisms, especially in prokaryotes.
6. **Convergent evolution**: unrelated proteins arrive at similar function or active-site geometry; this does not produce homologs.

#### Fates of Duplicated Genes

| Fate | Description |
| --- | --- |
| Nonfunctionalization | One copy accumulates deleterious mutations and becomes a pseudogene (the most common outcome) |
| Neofunctionalization | One copy acquires a new, beneficial function |
| Subfunctionalization | The ancestral functions are partitioned between the two copies |
| Dosage amplification | Both copies are retained to increase expression of a needed product |

### Detecting Homology

#### Why Sequence Similarity Implies Homology

For two unrelated random sequences, the probability of obtaining a high-scoring alignment is very low. A statistically significant alignment is far more likely to reflect shared ancestry than chance. The inference is strongest for sequences that share similarity across their full lengths.

#### The Twilight Zone

Pairwise sequence identity can be interpreted in three broad regimes for alignments of moderate length (roughly 100 residues or more):

| Region | Approximate Identity | Interpretation |
| --- | --- | --- |
| Safe zone | Above about 30% | Homology is very likely if the alignment is long |
| Twilight zone | About 20–30% | Ambiguous; statistical and structural evidence needed |
| Midnight zone | Below about 20% | Sequence-based detection is unreliable; structure often needed |

The exact boundaries depend on alignment length: short alignments can reach high identity by chance, while long alignments can reveal significant relationships at lower identity [Inference: these thresholds are heuristics, such as those derived from Sander and Schneider and Rost, and should not be treated as strict cutoffs].

#### Pairwise Alignment

Two main algorithms are used:

- **Global alignment (Needleman-Wunsch)**: aligns sequences over their full lengths; suited to sequences of similar length and domain composition.
- **Local alignment (Smith-Waterman)**: finds the best-scoring subregion; suited to detecting shared domains within otherwise different proteins.

Both use dynamic programming. For local alignment, the recurrence for cell $H(i,j)$ is:

$$H(i,j) = \max \begin{cases} 0 \\ H(i-1,j-1) + s(a_i,b_j) \\ H(i-1,j) - d \\ H(i,j-1) - d \end{cases}$$

where $s(a_i,b_j)$ is the substitution score for residues $a_i$ and $b_j$ and $d$ is the gap penalty (a linear penalty is shown; affine penalties with separate opening and extension costs are more common in practice).

#### Substitution Matrices

Matrices assign scores to each residue pair. A positive score indicates that the substitution is observed more often among related proteins than expected by chance. Scores are log-odds ratios:

$$s(a,b) = \frac{1}{\lambda} \log \frac{q_{ab}}{p_a p_b}$$

where $q_{ab}$ is the observed frequency of the aligned pair $a,b$ in true alignments, $p_a$ and $p_b$ are background frequencies, and $\lambda$ is a scaling factor.

| Matrix family | Basis | Notes |
| --- | --- | --- |
| PAM (e.g., PAM250) | Extrapolated from closely related proteins using an explicit evolutionary model | Higher numbers are for more distant relationships |
| BLOSUM (e.g., BLOSUM62) | Observed substitutions in conserved ungapped blocks, clustered at a given identity threshold | Lower numbers are for more distant relationships; BLOSUM62 is a common default |

For example, BLOSUM80 is suited to closely related sequences and BLOSUM45 to more divergent ones.

#### Statistical Significance

Two quantities are routinely reported:

- **Bit score** $S'$: a normalized score that is independent of the matrix used.
- **E-value**: the number of alignments with a score at least as high expected purely by chance in a search of a database of a given size.

$$S' = \frac{\lambda S - \ln K}{\ln 2}$$



$$E = K m n e^{-\lambda S}= m' n' 2^{-S'}$$

Here $S$ is the raw score, $m$ is the query length, $n$ is the database size, and $K$ and $\lambda$ are statistical parameters that depend on the scoring system (in practice, effective lengths $m'$ and $n'$ are used after edge corrections). A smaller E-value indicates a more significant match. An E-value near 1 means a match of that quality would be expected by chance about once, so only much smaller values (for example below $10^{-5}$) are generally regarded as supporting homology; appropriate thresholds depend on the database size and the context.

#### Search Tools and Methods

| Tool | Approach | Sensitivity | Notes |
| --- | --- | --- | --- |
| BLAST (BLASTP) | Heuristic seed-and-extend with word hits | Moderate | Fast; standard first pass |
| PSI-BLAST | Iterative; builds a position-specific scoring matrix (PSSM) from hits | Higher | Detects more distant homologs but risks profile contamination by false positives |
| DIAMOND | Accelerated BLAST-like search | Moderate to high | Much faster for large datasets |
| MMseqs2 | Fast sensitive sequence search and clustering | High | Used in large-scale annotation pipelines |
| HMMER (phmmer, jackhmmer, hmmscan) | Profile hidden Markov models | High | Basis of Pfam searches |
| HHsearch / HHblits | Profile-profile HMM comparison | Very high | Detects remote homology down to the twilight zone and beyond |
| Foldseek | Structural alphabet search of 3D structures | Very high for fold-level similarity | Searches AlphaFold models and PDB structures |
| DALI, TM-align | 3D structural alignment | Very high | Compare backbone geometry directly |

#### Profiles and Hidden Markov Models

A **position-specific scoring matrix (PSSM)** encodes, for each alignment column, a score for each of the 20 amino acids:

$$M_{k,a} = \log \frac{f_{k,a}}{p_a}$$

where $f_{k,a}$ is the (pseudocount-adjusted) frequency of amino acid $a$ at column $k$ and $p_a$ is the background frequency. A **profile HMM** extends this with explicit insertion and deletion states at each position, so gaps are position-specific. Match states emit residues, insert states emit extra residues, and delete states skip columns.

```mermaid
flowchart LR
    S["Begin"] --> M1["Match 1"]
    M1 --> M2["Match 2"]
    M2 --> M3["Match 3"]
    M3 --> E["End"]
    M1 --> I1["Insert 1"]
    I1 --> M2
    M1 --> D2["Delete 2"]
    D2 --> M3
    M2 --> I2["Insert 2"]
    I2 --> M3
```

#### Structural Evidence

Because 3D structure evolves more slowly than sequence, structural alignment can confirm remote homology.

- **RMSD** (root-mean-square deviation) over $N$ equivalent atom pairs:

$$\text{RMSD} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} d_i^2}$$

where $d_i$ is the distance between the $i$-th pair of equivalent atoms after optimal superposition. RMSD depends on the number of residues aligned, so it can be misleading when compared across proteins of different lengths.

- **TM-score** is length-normalized and ranges from 0 to 1. Values above about 0.5 generally indicate that two structures share the same fold, whereas values below about 0.17 are comparable to random pairs.

Shared fold does not by itself prove homology, since some folds (for example the TIM barrel and the Rossmann fold) may have arisen more than once. Additional evidence such as conserved active-site residues or conserved functional chemistry strengthens the case.

#### Phylogenetic Evidence

Gene trees depict relationships among family members and help to distinguish orthologs from paralogs. A basic workflow is:

1. Collect homologous sequences.
2. Build a multiple sequence alignment (MSA).
3. Choose a substitution model (for example, LG or WAG for proteins).
4. Infer a tree (neighbor joining, maximum likelihood, or Bayesian inference).
5. Assess support (bootstrap or posterior probabilities).
6. Reconcile the gene tree with the species tree to label duplication and speciation nodes.

### Multiple Sequence Alignment

MSAs reveal conserved columns that mark functional or structural constraints.

| Tool | Method |
| --- | --- |
| Clustal Omega | Progressive alignment with guide trees and HMM-HMM profile alignment |
| MAFFT | Fast Fourier transform-based heuristics; iterative refinement options |
| MUSCLE | Progressive with iterative refinement |
| T-Coffee | Consistency-based scoring |
| PROMALS3D | Uses structural and database information |

**Conservation patterns** in an MSA carry meaning:

- **Invariant residues** are often catalytic or structurally critical (for example the DFG aspartate in protein kinases).
- **Family-specific conserved residues** distinguish subfamilies and may specify substrate selectivity.
- **Covarying positions** can indicate structural contacts, which is the basis of direct coupling analysis and some structure prediction methods.

The Shannon entropy of column $k$ is a common measure of variability:

$$H_k = -\sum_{a=1}^{20} f_{k,a} \log_2 f_{k,a}$$

A value of 0 means the column is perfectly conserved, while the maximum (about 4.32 bits) corresponds to a uniform distribution over 20 amino acids.

### Databases for Families and Homology

| Resource | Content |
| --- | --- |
| Pfam (hosted within InterPro) | Curated families, domains, repeats, and clans as profile HMMs |
| InterPro | Integrated signatures from many member databases, with entry types: Family, Domain, Homologous superfamily, Repeat, Site |
| PANTHER | Families and subfamilies with phylogenetic trees and functional annotation |
| SUPERFAMILY | SCOP-based superfamily assignments using HMM libraries |
| CATH and SCOP/SCOPe | Structural hierarchies, with homologous superfamily levels |
| ECOD | Evolutionary classification of domains |
| OrthoDB, eggNOG, OMA, OrthoFinder outputs | Orthology groups across species |
| UniRef (UniRef100, 90, 50) | Sequence clusters at given identity thresholds |
| TCDB | Transporter classification by function and phylogeny |
| MEROPS | Peptidase families and clans |
| CAZy | Carbohydrate-active enzyme families |
| PROSITE | Patterns and profiles for domains and sites |

Database sizes and release numbers change frequently, so consult the current release for exact counts.

### Practical Examples

#### Example: Computing Identity and Similarity with Biopython

```python
from Bio import Align
from Bio.Align import substitution_matrices

# Two short illustrative peptide sequences (not real proteins)
seq1 = "MKTAYIAKQRQISFVKSHFSRQ"
seq2 = "MKTAHIAKQRQLSFVKSHFARQ"

aligner = Align.PairwiseAligner()
aligner.substitution_matrix = substitution_matrices.load("BLOSUM62")
aligner.open_gap_score = -10
aligner.extend_gap_score = -0.5
aligner.mode = "global"

alignment = aligner.align(seq1, seq2)[0]
print(alignment)
print("Score:", alignment.score)

# Identity: count identical aligned positions (this example has no gaps)
matches = sum(a == b for a, b in zip(seq1, seq2))
identity = 100 * matches / len(seq1)
print(f"Identity: {identity:.1f}%")
```

**Output**



```
MKTAYIAKQRQISFVKSHFSRQ
|||| ||||||| ||||||| ||
MKTAHIAKQRQLSFVKSHFARQ

Score: 105.0
Identity: 86.4%
```

The score depends on the Biopython version and the scoring parameters. Output formatting may vary between versions.

#### Example: Running a Remote Homology Search

```bash
# 1. Standard BLASTP against a local database
blastp -query query.fasta -db nr -evalue 1e-5 -outfmt 6 -out blast_hits.tsv

# 2. Iterative profile search with PSI-BLAST
psiblast -query query.fasta -db nr -num_iterations 3 \
         -evalue 1e-3 -inclusion_ethresh 1e-4 \
         -out_pssm query.pssm -out psi_hits.txt

# 3. Even more sensitive: jackhmmer iterating a profile HMM
jackhmmer -N 4 --tblout jack_hits.tbl query.fasta uniprot.fasta

# 4. Annotate domains in the query with Pfam
hmmscan --cut_ga --domtblout domains.tbl Pfam-A.hmm query.fasta
```

Tabular BLAST output (`-outfmt 6`) lists, in order: query ID, subject ID, percent identity, alignment length, mismatches, gap openings, query start and end, subject start and end, E-value, and bit score. Command options and database names may vary by installation.

When running iterative methods, inspect the hits included at each iteration. A single false positive incorporated into the profile can pull in unrelated proteins in later rounds (profile corruption).

#### Example: Building a Quick Gene Tree

```bash
# Align sequences
mafft --auto family_members.fasta > family_aln.fasta

# Infer a maximum-likelihood tree with model selection and bootstrap support
iqtree2 -s family_aln.fasta -m MFP -B 1000 -T AUTO
```

The `-m MFP` option performs model selection followed by tree inference, and `-B 1000` requests ultrafast bootstrap replicates. Resulting trees must be rooted (for example, with an outgroup) before ortholog and paralog relationships are interpreted.

### Reading an Alignment

Consider a short, illustrative fragment of three aligned sequences (schematic, not real protein data):



```
Seq_A   G-x-G-x-x-G-K-S
Seq_B   G-x-G-x-x-G-K-T
Seq_C   G-x-G-x-x-G-K-S
          *   *   * *
```

Columns marked with `*` are fully conserved. Such conservation of glycines and the lysine in a P-loop-like pattern would suggest a functionally constrained nucleotide-binding site. Conserved glycine residues often provide backbone flexibility or tight turns, while the conserved lysine contacts phosphate groups.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="tree-title">
<title id="tree-title">Orthologs and Paralogs Gene Tree (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Orthologs and Paralogs Gene Tree (svg_diagram)</text>
<line x1="40" y1="150" x2="120" y2="150" stroke="#374151" stroke-width="2" />
<line x1="120" y1="90" x2="120" y2="210" stroke="#374151" stroke-width="2" />
<circle cx="120" cy="150" r="7" fill="#dc2626" />
<text x="40" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">Duplication</text>
<line x1="120" y1="90" x2="280" y2="90" stroke="#374151" stroke-width="2" />
<line x1="280" y1="60" x2="280" y2="120" stroke="#374151" stroke-width="2" />
<circle cx="280" cy="90" r="7" fill="#2563eb" />
<line x1="280" y1="60" x2="480" y2="60" stroke="#374151" stroke-width="2" />
<line x1="280" y1="120" x2="480" y2="120" stroke="#374151" stroke-width="2" />
<text x="490" y="64" font-family="Arial, sans-serif" font-size="13" fill="#111111">Human A1</text>
<text x="490" y="124" font-family="Arial, sans-serif" font-size="13" fill="#111111">Mouse A1</text>
<line x1="120" y1="210" x2="280" y2="210" stroke="#374151" stroke-width="2" />
<line x1="280" y1="180" x2="280" y2="240" stroke="#374151" stroke-width="2" />
<circle cx="280" cy="210" r="7" fill="#2563eb" />
<line x1="280" y1="180" x2="480" y2="180" stroke="#374151" stroke-width="2" />
<line x1="280" y1="240" x2="480" y2="240" stroke="#374151" stroke-width="2" />
<text x="490" y="184" font-family="Arial, sans-serif" font-size="13" fill="#111111">Human A2</text>
<text x="490" y="244" font-family="Arial, sans-serif" font-size="13" fill="#111111">Mouse A2</text>
<circle cx="590" cy="278" r="6" fill="#dc2626" />
<text x="602" y="282" font-family="Arial, sans-serif" font-size="11" fill="#111111">duplication node</text>
<circle cx="440" cy="278" r="6" fill="#2563eb" />
<text x="452" y="282" font-family="Arial, sans-serif" font-size="11" fill="#111111">speciation node</text>
</svg>

### Case Studies

#### Globins: A Highly Divergent Family

Vertebrate globins illustrate how structure is conserved across extreme sequence divergence. Myoglobin and the hemoglobin α and β chains share the same eight-helix globin fold even though pairwise sequence identity can be as low as about 15–25% [Inference: the exact value depends on the species pair]. The proximal histidine that ligates the heme iron and the phenylalanine near the heme (CD1) are strongly conserved. Duplication of an ancestral globin gene gave rise to the myoglobin and hemoglobin lineages, and a later duplication separated the α and β hemoglobin chains. Distant members include plant leghemoglobin, which is considered homologous to animal globins despite low sequence identity.

#### Protein Kinases: A Superfamily Defined by Motifs

The eukaryotic protein kinase superfamily is among the largest in the human genome, with several hundred members (commonly cited as about 500). Conserved subdomain motifs include the glycine-rich loop (GxGxxG), the catalytic lysine (VAIK), the HRD catalytic loop, and the DFG motif, which binds Mg²⁺. Subfamilies (for example, tyrosine kinases versus serine/threonine kinases) are distinguished by specific residues in the substrate-binding region. Pseudokinases retain the fold but lack one or more catalytic residues, showing that family membership does not guarantee catalytic function.

#### Convergent Evolution: Serine Proteases

Chymotrypsin and subtilisin both use a Ser-His-Asp catalytic triad and a similar mechanism, but their folds, chain topologies, and sequences are unrelated. This pair is a classic example of analogy rather than homology. Superimposing the active-site residues yields a close match, while the rest of the structure does not align.

### Applications of Homology

| Application | How homology is used |
| --- | --- |
| Functional annotation | Transfer Gene Ontology terms or enzyme (EC) classes from characterized homologs |
| Structure prediction | Homology (comparative) modeling uses a related solved structure as a template; MSAs feed deep learning predictors such as AlphaFold |
| Model organism research | Orthologs justify extrapolating mouse, zebrafish, or yeast findings to human genes |
| Drug discovery | Selectivity profiling across a family (for example, kinase panels) and target-class strategies |
| Variant interpretation | Conservation across homologs helps predict whether a missense variant is damaging (tools such as SIFT, PolyPhen-2, and EVE use this idea) |
| Phylogenetics and ancestral reconstruction | Ancestral sequences inferred from family trees can be synthesized and studied |
| Protein engineering | Consensus design and family alignments guide stabilizing mutations |
| Metagenomics | Assigning function to environmental sequences using family models |

### Pitfalls and Misconceptions

- **Percent homology**: homology is not a percentage. Use "percent identity" or "percent similarity."
- **Equating function with homology**: highly similar paralogs may have different substrates, and distant homologs may share only a fold. Misannotation propagates when function is transferred without checking conserved catalytic residues.
- **Annotation transitivity errors**: transferring annotations from a hit that was itself annotated by homology can compound errors across generations of database entries.
- **Domain-only matches**: a local match to a single shared domain does not make two multi-domain proteins functionally equivalent. Compare domain architectures.
- **Low-complexity regions and compositional bias**: repetitive or biased segments can produce spurious matches; use masking (for example, SEG or compositional score adjustment).
- **Short alignments**: high identity over very short stretches can occur by chance.
- **Convergence versus divergence**: similar active sites or folds do not always imply common ancestry.
- **Ortholog assignment**: best reciprocal BLAST hit is a common heuristic but can fail in the presence of lineage-specific duplication or gene loss. Phylogenetic reconciliation is more reliable.
- **Database bias**: well-studied organisms and families are overrepresented, so absence of a detectable homolog does not prove absence of an ancestor.

### Review Questions

1. Why is "40% homologous" not a meaningful statement, and how should the relationship be described instead?
2. Distinguish orthologs, paralogs, and xenologs, and give the evolutionary event associated with each.
3. What are the advantages of PSI-BLAST and profile HMM methods over a single-sequence BLAST search?
4. Why can structural comparison detect homology when sequence identity falls in the midnight zone?
5. Chymotrypsin and subtilisin share a catalytic triad. Are they homologous? Justify your answer.
6. How does a very small E-value differ from a high percent identity as evidence for homology?
7. Describe three possible fates of a duplicated gene.

**Conclusion**

Protein families arise through duplication, divergence, recombination, and gene transfer, and homology is the evolutionary inference that links their members. Detection relies on a layered toolkit: pairwise alignment and substitution matrices, statistical scoring, profile and profile-HMM methods, structural comparison, and phylogenetic analysis. Used carefully, family and homology information underlies functional annotation, structure prediction, comparative genomics, variant interpretation, and drug target selection, while careful attention to orthology, paralogy, domain architecture, and conserved functional residues prevents over-interpretation.

**Related Topics**

- Multiple sequence alignment algorithms and scoring
- Phylogenetic tree inference and molecular clocks
- Gene duplication, whole-genome duplication, and gene family evolution
- Orthology inference and reciprocal best hits
- Remote homology detection and protein language models
- Homology (comparative) modeling and AlphaFold
- Structural classification (CATH, SCOP, ECOD)
- Domain architecture and domain shuffling
- Ancestral sequence reconstruction
- Functional annotation, Gene Ontology, and enzyme classification
- Conservation-based variant effect prediction
- Pseudogenes and pseudoenzymes