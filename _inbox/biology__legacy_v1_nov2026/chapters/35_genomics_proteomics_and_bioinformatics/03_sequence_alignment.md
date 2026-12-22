## Sequence Alignment


### Overview

**Sequence alignment** arranges two or more biological sequences (DNA, RNA, or protein) so that positions presumed to descend from a common ancestral position, or to play equivalent structural or functional roles, line up in columns. Gaps (`-`) represent insertions or deletions (indels). An alignment is both a hypothesis about evolutionary history and a computational object scored by a mathematical model.

Alignment underlies most sequence-based biology: database homology searches, read mapping, variant calling, genome comparison, phylogenetics, protein family modelling, primer design, and structure prediction.

**Key Points**

- Alignment is formulated as an optimisation problem. A scoring scheme (substitution scores plus gap penalties) assigns a number to every candidate alignment, and dynamic programming finds the optimum.
- **Global** alignment (Needleman–Wunsch) aligns full lengths. **Local** alignment (Smith–Waterman) finds the best-scoring sub-regions. **Semi-global** alignment allows free end gaps, as in read mapping and overlap detection.
- Exact pairwise dynamic programming costs $O(mn)$ time. This is too slow for database-scale searches, so heuristics (BLAST, DIAMOND, MMseqs2, minimizer chaining, FM-index seeding) trade a small loss of sensitivity for large speed gains.
- Statistical significance is assessed with extreme-value theory (Karlin–Altschul statistics). The E-value, not the percent identity alone, indicates whether a hit is likely to arise by chance.
- Multiple sequence alignment (MSA) is NP-hard under standard objectives, so practical tools use progressive, iterative, and consistency-based heuristics.
- Homology is a binary evolutionary statement (sequences either share an ancestor or do not). Similarity is a measurable quantity. Significant similarity is evidence for homology, and "percent homology" is not a valid term.

### Core Terminology

| Term | Definition |
| --- | --- |
| Homology | Shared evolutionary ancestry. It is inferred from similarity, not measured directly. |
| Orthologs | Homologs separated by a speciation event. |
| Paralogs | Homologs separated by a gene duplication event. |
| Identity | Fraction of aligned positions with the same residue. The denominator (alignment length, aligned columns, or shorter sequence length) varies between tools. |
| Similarity (positives) | Fraction of aligned positions with a non-negative substitution score, such as conservative amino acid changes. |
| Indel | An insertion or deletion event, shown as a gap. |
| Substitution matrix | A table of scores $s(a,b)$ for aligning residue $a$ with residue $b$. |
| Gap penalty | Cost for introducing or extending a gap. |
| Raw score $S$ | Sum of substitution scores and gap penalties across an alignment. |
| Bit score $S'$ | Raw score normalised by scoring-system parameters so scores from different matrices are comparable. |
| E-value | Expected number of alignments with score at least $S$ in a database of the given size by chance. |
| HSP | High-scoring segment pair: a locally optimal alignment reported by BLAST. |
| Seed | A short exact or near-exact match used to nominate candidate alignment regions. |
| Anchor | A seed match used as a fixed point for chaining or extension. |
| Profile / PSSM | Position-specific scoring matrix built from an MSA. |
| Profile HMM | A probabilistic model of a sequence family with match, insert, and delete states. |
| Synteny | Conserved order of homologous loci across genomes. |
| Soft clipping | Read ends present in the SAM record but not part of the alignment (CIGAR `S`). |
| MAPQ | Phred-scaled confidence that a read's reported genomic position is correct. |

### Historical Milestones

| Period | Milestone |
| --- | --- |
| 1970 | Needleman–Wunsch global alignment by dynamic programming |
| 1978 | Dayhoff PAM substitution matrices |
| 1981–1982 | Smith–Waterman local alignment. Gotoh's affine-gap algorithm |
| 1985–1988 | FASTP and FASTA heuristic searches. CLUSTAL, an early widely used progressive MSA program |
| 1990 | BLAST and Karlin–Altschul statistics |
| 1992 | BLOSUM matrices |
| 1994 | CLUSTAL W. Burrows–Wheeler transform introduced for compression, later basis of read aligners |
| 1997 | Gapped BLAST and PSI-BLAST |
| 2000–2004 | FM-index. T-Coffee. MAFFT (2002). MUSCLE (2004) |
| 2009–2013 | BWA and Bowtie. STAR. BWA-MEM |
| 2015–2018 | DIAMOND (2015). MMseqs2 (2017). minimap2 (2018) |
| 2020–2023 | Wavefront alignment (WFA). MUSCLE v5. Foldseek (3D-structure-aware search) |

### Types of Alignment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 340" width="100%" role="img" aria-label="Global, local and semi-global alignment modes">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Alignment Modes (svg_diagram)</text>

<text x="20" y="72" font-size="13" font-weight="bold" fill="currentColor">Global</text>

<text x="20" y="90" font-size="11" fill="currentColor">Needleman–Wunsch</text>

<rect x="200" y="50" width="450" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<rect x="200" y="78" width="450" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<text x="680" y="78" font-size="11" fill="currentColor">end-to-end alignment;</text>

<text x="680" y="94" font-size="11" fill="currentColor">all end gaps are penalised</text>

<text x="20" y="162" font-size="13" font-weight="bold" fill="currentColor">Local</text>

<text x="20" y="180" font-size="11" fill="currentColor">Smith–Waterman</text>

<rect x="200" y="140" width="450" height="20" fill="`#e6e6e6`" stroke="`#888888`" stroke-width="1" />

<rect x="200" y="168" width="450" height="20" fill="`#e6e6e6`" stroke="`#888888`" stroke-width="1" />

<rect x="350" y="140" width="150" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<rect x="350" y="168" width="150" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<text x="680" y="168" font-size="11" fill="currentColor">best-scoring sub-region only;</text>

<text x="680" y="184" font-size="11" fill="currentColor">scores never drop below 0</text>

<text x="20" y="252" font-size="13" font-weight="bold" fill="currentColor">Semi-global</text>

<text x="20" y="270" font-size="11" fill="currentColor">overlap / end-gap-free</text>

<rect x="200" y="230" width="350" height="20" fill="`#e6e6e6`" stroke="`#888888`" stroke-width="1" />

<rect x="350" y="258" width="350" height="20" fill="`#e6e6e6`" stroke="`#888888`" stroke-width="1" />

<rect x="350" y="230" width="200" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<rect x="350" y="258" width="200" height="20" fill="`#cfe5f5`" stroke="`#2a7ab0`" stroke-width="2" />

<text x="730" y="258" font-size="11" fill="currentColor">suffix of A overlaps prefix of B;</text>

<text x="730" y="274" font-size="11" fill="currentColor">leading and trailing gaps are free</text>

<text x="500" y="320" text-anchor="middle" font-size="11" fill="currentColor">Blue: aligned region. Grey: sequence outside the alignment.</text>

</svg>

| Mode | Use when | Boundary conditions |
| --- | --- | --- |
| Global | Sequences are homologous over their full length (orthologous genes of similar size, closely related proteins) | Penalise leading and trailing gaps |
| Local | Sequences share a domain, motif, or exon but differ elsewhere; database searching | Scores floor at 0; alignment may start and end anywhere |
| Semi-global (glocal, overlap) | Mapping a read inside a reference, aligning a short query to a long target, assembling overlapping reads | Free end gaps on one or both sequences |
| Pairwise | Two sequences | Exact DP is feasible |
| Multiple | Three or more sequences, typically a family | Heuristics required |

### Dot Plots

A **dot plot** is a matrix with one sequence on each axis, where a dot marks a position pair that matches (often filtered by a sliding window of length $w$ requiring at least $t$ matches). It gives a visual, assumption-light comparison.

- A **diagonal line** indicates a similar region.
- **Breaks and offsets** along a diagonal indicate indels.
- A **line running from top-right to bottom-left** (anti-diagonal) in a DNA plot against the reverse complement indicates an inversion.
- **Parallel off-diagonals** indicate internal repeats or duplications. A self-comparison plot is symmetric about the main diagonal.
- **Blocks and squares** indicate low-complexity regions or tandem repeats.

Tools include EMBOSS `dotmatcher` and `dottup`, Dotter, Gepard, and D-GENIES (for genome-scale plots, typically built from minimap2 output).

### Scoring Systems

#### Log-Odds Substitution Scores

A substitution matrix assigns each residue pair the log of the ratio of its observed frequency in true alignments to its expected frequency by chance:

$$s(a,b)=\frac{1}{\lambda}\ln\frac{q_{ab}}{p_a p_b}$$

Here $q_{ab}$ is the target frequency of the pair $(a,b)$ in related sequences, $p_a$ and $p_b$ are background frequencies, and $\lambda$ is a scaling constant (the matrix is rounded to integers, for example in half-bit units for BLOSUM62). A positive score means the pair occurs more often in homologs than by chance. Summing these scores over an alignment gives a log-likelihood ratio of "related" versus "unrelated".

Two conditions must hold for local alignment statistics: the expected score of a random pair must be negative, $\sum_{a,b}p_ap_bs(a,b)<0$, and at least one score must be positive.

#### Protein Matrices

| Family | Basis | Notes |
| --- | --- | --- |
| PAM (Dayhoff) | Accepted point mutations in closely related proteins, extrapolated by matrix powers. 1 PAM is 1 accepted mutation per 100 residues. | Higher PAM number means more divergent sequences. PAM250 corresponds to roughly 20% identity. |
| BLOSUM | Conserved ungapped blocks, with sequences clustered at a chosen identity threshold. BLOSUM62 clusters at 62% identity. | Higher number means more closely related sequences. BLOSUM62 is the default in BLAST. BLOSUM45 suits distant sequences and BLOSUM80 close ones. |
| Specialised | Transmembrane proteins, structure-derived (e.g., 3Di), mitochondrial, disordered regions | Use when the standard background is a poor fit. |

Selected BLOSUM62 values (half-bit units): $s(\text{W},\text{W})=11$, $s(\text{C},\text{C})=9$, $s(\text{A},\text{A})=4$, $s(\text{I},\text{V})=3$, $s(\text{F},\text{Y})=3$, $s(\text{K},\text{R})=2$, $s(\text{D},\text{E})=2$, $s(\text{W},\text{D})=-4$. Rare residues such as W and C score highly for matches because matching them is more informative than matching abundant residues. For short queries, BLAST's `blastp-short` task uses PAM30.

#### Nucleotide Scoring

- Simple schemes use one match reward and one mismatch penalty (for example +2/−3 for BLASTN, +1/−2 for MegaBLAST defaults in current NCBI releases). Defaults vary by program version.
- Matrices that distinguish **transitions** (A↔G, C↔T) from **transversions** reflect biology, because transitions occur more often. Examples are HOXD70 (used by LASTZ) and EDNAFULL/NUC.4.4 (EMBOSS, with IUPAC ambiguity codes).
- For protein-coding DNA, aligning at the protein or codon level is more sensitive for divergent sequences, because synonymous third-position changes saturate quickly.

#### Gap Penalties

| Model | Cost of a gap of length $k$ | Comment |
| --- | --- | --- |
| Linear | $g\cdot k$ | Simple, but treats a long indel as many independent events |
| Affine | $d+(k-1)e$ (or $d+ke$, depending on convention) | One opening cost $d$ and a smaller extension cost $e$; matches the biological observation that indels often span several residues |
| Convex / concave, piecewise | Sub-linear in $k$ | Used in some long-read and genome aligners (e.g., two-piece affine in minimap2) |

NCBI BLASTP defaults for BLOSUM62 are gap existence 11 and extension 1, where a gap of length $k$ costs $11+k$. Other programs define "open" to include or exclude the first position, so numeric values are not interchangeable between tools without checking the convention.

### Dynamic Programming Algorithms

#### Needleman–Wunsch (Global)

For sequences $a$ (length $m$) and $b$ (length $n$) with linear gap penalty $g<0$:

$$F(i,j)=\max\begin{cases}F(i-1,j-1)+s(a_i,b_j)\\F(i-1,j)+g\\F(i,j-1)+g\end{cases}$$

with boundary conditions $F(i,0)=ig$ and $F(0,j)=jg$. The optimal score is $F(m,n)$. A **traceback** from $(m,n)$ to $(0,0)$ along the choices that produced each cell recovers the alignment. When several moves tie, the optimal alignment is not unique, and tools break ties by a fixed priority.

#### Smith–Waterman (Local)

$$H(i,j)=\max\begin{cases}0\\H(i-1,j-1)+s(a_i,b_j)\\H(i-1,j)+g\\H(i,j-1)+g\end{cases}$$

with $H(i,0)=H(0,j)=0$. The optimal local score is the maximum cell anywhere in the matrix, and traceback stops when a cell equals 0.

#### Semi-Global Variants

- Set the first row and column to 0 (no penalty for leading gaps).
- Take the maximum over the last row or column instead of the corner (no penalty for trailing gaps).
- Choose which sequence(s) get free end gaps according to the task, for example a read fully contained in a reference.

#### Affine Gaps: Gotoh's Algorithm

Three matrices track the state of the last alignment column. $M$ ends with a residue pair, $X$ ends with $a_i$ aligned to a gap, and $Y$ ends with $b_j$ aligned to a gap. With opening cost $d$ for the first gap position and extension cost $e$ for each further position:

$$M(i,j)=s(a_i,b_j)+\max\{M(i-1,j-1),\,X(i-1,j-1),\,Y(i-1,j-1)\}$$



$$X(i,j)=\max\{M(i-1,j)-d,\;X(i-1,j)-e\}$$



$$Y(i,j)=\max\{M(i,j-1)-d,\;Y(i,j-1)-e\}$$

The optimum is the maximum of the three matrices at $(m,n)$ for global alignment. Many implementations also allow direct $X\leftrightarrow Y$ transitions. The time stays $O(mn)$, with a constant of about three times that of the linear model.

#### Relationship to Pair HMMs

Needleman–Wunsch and Gotoh are equivalent to finding the Viterbi path of a **pair hidden Markov model** whose states emit aligned pairs (match) or a residue against a gap (insert and delete). The same model supports the forward–backward algorithm, which yields posterior probabilities for each aligned pair. Probabilistic MSA tools (ProbCons) and alignment-reliability scores (GUIDANCE2) use these posteriors.

#### Complexity and Optimisation

| Technique | Time | Space | Notes |
| --- | --- | --- | --- |
| Full DP with traceback | $O(mn)$ | $O(mn)$ | Simple, memory-limited for long sequences |
| Score-only DP | $O(mn)$ | $O(\min(m,n))$ | Keep two rows only |
| Hirschberg / Myers–Miller | About $2\times O(mn)$ | $O(m+n)$ | Divide-and-conquer traceback, with an affine extension |
| Banded DP | $O(w\cdot\max(m,n))$ | $O(w\cdot\max(m,n))$ | Assumes the optimal path stays within $w$ of the diagonal |
| Bit-parallel edit distance (Myers; Edlib) | $O(\lceil m/W\rceil n)$ for machine word size $W$ | Small | Unit-cost edit distance, not general scoring |
| Wavefront (WFA, WFA2) | $O(ns)$ for optimal score $s$ | Grows with $s$ | Very fast for similar sequences; BiWFA reduces memory |
| SIMD (Farrar striped; parasail, SSW, KSW2) | $O(mn)$ with large constant-factor speedups | $O(m)$ | Standard in production aligners |
| GPU implementations (e.g., CUDASW++) | $O(mn)$ |  | Speedups depend on hardware and workload |

**Example**

The following computes a global alignment of `GATTACA` and `GCATGCA` with match +1, mismatch −1, and linear gap −1. Traceback priority is diagonal, then up, then left.

Filled matrix $F$ (rows: `GATTACA`, columns: `GCATGCA`):

|  |  | G | C | A | T | G | C | A |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  | 0 | -1 | -2 | -3 | -4 | -5 | -6 | -7 |
| G | -1 | 1 | 0 | -1 | -2 | -3 | -4 | -5 |
| A | -2 | 0 | 0 | 1 | 0 | -1 | -2 | -3 |
| T | -3 | -1 | -1 | 0 | 2 | 1 | 0 | -1 |
| T | -4 | -2 | -2 | -1 | 1 | 1 | 0 | -1 |
| A | -5 | -3 | -3 | -1 | 0 | 0 | 0 | 1 |
| C | -6 | -4 | -2 | -2 | -1 | -1 | 1 | 0 |
| A | -7 | -5 | -3 | -1 | -2 | -2 | 0 | 2 |

```python
def needleman_wunsch(a, b, match=1, mismatch=-1, gap=-1):
    n, m = len(a), len(b)
    F = [[0] * (m + 1) for _ in range(n + 1)]
    for i in range(1, n + 1):
        F[i][0] = i * gap
    for j in range(1, m + 1):
        F[0][j] = j * gap
    for i in range(1, n + 1):
        for j in range(1, m + 1):
            s = match if a[i - 1] == b[j - 1] else mismatch
            F[i][j] = max(F[i - 1][j - 1] + s,
                          F[i - 1][j] + gap,
                          F[i][j - 1] + gap)
    # Traceback with priority: diagonal, up, left
    i, j = n, m
    top, bottom = [], []
    while i > 0 or j > 0:
        if i > 0 and j > 0:
            s = match if a[i - 1] == b[j - 1] else mismatch
            if F[i][j] == F[i - 1][j - 1] + s:
                top.append(a[i - 1]); bottom.append(b[j - 1])
                i -= 1; j -= 1
                continue
        if i > 0 and F[i][j] == F[i - 1][j] + gap:
            top.append(a[i - 1]); bottom.append("-")
            i -= 1
        else:
            top.append("-"); bottom.append(b[j - 1])
            j -= 1
    return F[n][m], "".join(reversed(top)), "".join(reversed(bottom))

score, top, bottom = needleman_wunsch("GATTACA", "GCATGCA")
mid = "".join("|" if x == y else ("." if "-" not in (x, y) else " ")
              for x, y in zip(top, bottom))
print("score:", score)
print(top)
print(mid)
print(bottom)
```

**Output**



```
score: 2
G-ATTACA
| | |.||
GCA-TGCA
```

The alignment has 5 matches (+5), 1 mismatch (−1), and 2 gap columns (−2), giving a total of 2. Other alignments with the same score may exist, and the traceback priority determines which is reported.

**Example**

A Smith–Waterman local alignment with match +3, mismatch −3, and gap −2:

```python
def smith_waterman(a, b, match=3, mismatch=-3, gap=-2):
    n, m = len(a), len(b)
    H = [[0] * (m + 1) for _ in range(n + 1)]
    best, bi, bj = 0, 0, 0
    for i in range(1, n + 1):
        for j in range(1, m + 1):
            s = match if a[i - 1] == b[j - 1] else mismatch
            H[i][j] = max(0,
                          H[i - 1][j - 1] + s,
                          H[i - 1][j] + gap,
                          H[i][j - 1] + gap)
            if H[i][j] > best:
                best, bi, bj = H[i][j], i, j
    i, j = bi, bj
    top, bottom = [], []
    while i > 0 and j > 0 and H[i][j] > 0:
        s = match if a[i - 1] == b[j - 1] else mismatch
        if H[i][j] == H[i - 1][j - 1] + s:
            top.append(a[i - 1]); bottom.append(b[j - 1])
            i -= 1; j -= 1
        elif H[i][j] == H[i - 1][j] + gap:
            top.append(a[i - 1]); bottom.append("-")
            i -= 1
        else:
            top.append("-"); bottom.append(b[j - 1])
            j -= 1
    return best, "".join(reversed(top)), "".join(reversed(bottom)), i, bi, j, bj

score, top, bottom, i0, i1, j0, j1 = smith_waterman("TGTTACGG", "GGTTGACTA")
print("score:", score)
print(top)
print(bottom)
print(f"a[{i0}:{i1}] b[{j0}:{j1}]")
```

**Output**



```
score: 13
GTT-AC
GTTGAC
a[1:6] b[1:7]
```

The score is $3+3+3-2+3+3=13$. Slice indices are 0-based and half-open, so the local region covers `GTTAC` in the first sequence and `GTTGAC` in the second.

### Statistical Significance

#### Extreme-Value Theory

For local alignment of random sequences with a negative expected score, the optimal score follows an extreme-value (Gumbel) distribution. Karlin and Altschul showed that for ungapped local alignment the expected number of distinct alignments with score at least $S$ is:

$$E=Kmn\,e^{-\lambda S}$$

where $m$ and $n$ are the query and database lengths, $\lambda$ is the unique positive solution of $\sum_{a,b}p_ap_be^{\lambda s(a,b)}=1$, and $K$ is a constant depending on the scoring system. For gapped alignment there is no closed form, so $\lambda$ and $K$ are fitted empirically by simulation and tabulated for each matrix and gap setting. For BLOSUM62 with gap costs 11/1, typical NCBI values are $\lambda\approx0.267$ and $K\approx0.041$. Programs also apply finite-size ("edge effect") corrections to $m$ and $n$.

The **bit score** removes the dependence on $\lambda$ and $K$:

$$S'=\frac{\lambda S-\ln K}{\ln 2},\qquad E=mn\,2^{-S'}$$

The P-value (probability of at least one such alignment by chance) is:

$$P=1-e^{-E}$$

For small $E$, $P\approx E$. The E-value scales linearly with database size, so the same hit becomes less significant when the database grows.

**Example**

```python
import math

lam, K = 0.267, 0.041
S = 100                 # raw score
m, n = 300, 3e8         # query length, database residues (no edge correction)

bits = (lam * S - math.log(K)) / math.log(2)
E = K * m * n * math.exp(-lam * S)
P = 1 - math.exp(-E)
print(f"bit score = {bits:.1f}, E = {E:.2e}, P = {P:.2e}")
```

**Output**



```
bit score = 43.1, E = 9.36e-03, P = 9.32e-03
```

The values are illustrative. A real BLAST run uses effective lengths and the exact parameters for the chosen matrix and gap costs.

#### Other Significance Approaches

- **Randomisation (Monte Carlo):** shuffle one sequence many times, realign, and compute $Z=(S-\mu)/\sigma$ or an empirical P-value. This approach is used by FASTA `prss` and EMBOSS `prss`. Shuffling preserves composition but not local structure such as low-complexity regions.
- **Composition-based statistics:** BLASTP can adjust the scoring matrix to the query and subject amino acid compositions, which reduces false positives from compositionally biased proteins.
- **Low-complexity filtering:** SEG (protein) and DUST (nucleotide) mask low-complexity segments in BLAST by default. Without masking, poly-Q tracts, collagen repeats, and microsatellites produce spurious hits.

#### Interpreting Percent Identity

Percent identity depends on the alignment length and the denominator used, so it should be reported together with query coverage. As a rule of thumb for proteins, pairwise identity above about 30–35% over a few hundred residues usually implies homology and often shared fold. Between roughly 20% and 30% (the "twilight zone") homology can still be real but needs profile-based or structure-based evidence. These thresholds are heuristic and vary with length and composition.

### Heuristic Database Searching

Running Smith–Waterman between a query and every database sequence costs $O(mN)$ for total database length $N$, which becomes prohibitive for databases with billions of residues. Heuristics first find promising regions cheaply and apply expensive alignment only there.

#### FASTA

1. Index the query by short words of length `ktup` (typically 1–2 for proteins, 4–6 for DNA).
2. Find word matches in each database sequence and group them by diagonal.
3. Score the best diagonal regions using the substitution matrix, and join compatible regions into an initial score (`initn`).
4. Run a banded Smith–Waterman around the best region to obtain the optimised score (`opt`), and convert to a Z-score and E-value.

#### BLAST

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" width="100%" role="img" aria-label="BLAST seed, extend and score pipeline">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">BLAST Seed-and-Extend Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="160" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">1. Seed words</text>
<text x="160" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">split query into w-mers (w=3 protein)</text>
<rect x="370" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="500" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">2. Neighbourhood</text>
<text x="500" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">keep similar words scoring at least T</text>
<rect x="710" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="840" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">3. Database scan</text>
<text x="840" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">find exact word hits, two-hit rule</text>
<line x1="290" y1="85" x2="368" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrC)" />
<line x1="630" y1="85" x2="708" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrC)" />
<polyline points="840,120 840,145 160,145 160,168" fill="none" stroke="#555555" stroke-width="2" marker-end="url(#arrC)" />
<rect x="30" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="160" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">4. Ungapped extension</text>
<text x="160" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">extend along diagonal until X-drop</text>
<rect x="370" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="500" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">5. Gapped extension</text>
<text x="500" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">banded dynamic programming</text>
<rect x="710" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="840" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">6. Statistics</text>
<text x="840" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">bit score, E-value, ranking</text>
<line x1="290" y1="205" x2="368" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrC)" />
<line x1="630" y1="205" x2="708" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrC)" />
<text x="500" y="275" text-anchor="middle" font-size="11" fill="currentColor">Blue: seeding and scanning (stages 1 to 3). Orange: extension and scoring (stages 4 to 6).</text>
</svg>

Key design points of BLAST (protein version, with NCBI defaults that vary by program and release):

- **Word size** $w=3$ for BLASTP, with a **neighbourhood threshold** $T$ (default 11 for BLOSUM62). Words that score at least $T$ against a query word are searched, not only exact copies, which increases sensitivity.
- **Two-hit method:** two non-overlapping word hits on the same diagonal within a window (about 40 residues) trigger extension, which sharply reduces the number of extensions.
- **Ungapped extension** continues in both directions until the running score falls more than $X$ below the best score (**X-drop**). Surviving extensions form HSPs.
- **Gapped extension** runs a banded dynamic programming alignment from the best-scoring region of promising HSPs.
- Nucleotide searches use longer words (default 11 for BLASTN, 28 for MegaBLAST) and exact word matches only.

#### BLAST Programs

| Program | Query → Database | Typical use |
| --- | --- | --- |
| BLASTN | nucleotide → nucleotide | Moderately divergent DNA. Use `-task blastn-short` for short queries (primers, miRNAs) |
| MegaBLAST | nucleotide → nucleotide | Near-identical sequences, long queries, fast |
| Discontiguous MegaBLAST | nucleotide → nucleotide | Cross-species coding sequence with spaced seeds |
| BLASTP | protein → protein | Standard protein homology search |
| BLASTX | translated nucleotide (6 frames) → protein | Annotating unknown transcripts or contigs |
| TBLASTN | protein → translated nucleotide (6 frames) | Finding unannotated genes in genomes |
| TBLASTX | translated nucleotide → translated nucleotide | Divergent coding sequence, very slow |
| PSI-BLAST | protein profile → protein | Iterative search for remote homologs |
| RPS-BLAST / DELTA-BLAST | query → conserved-domain profiles | Domain annotation |

#### Large-Scale Protein Search Tools

| Tool | Approach | Notes |
| --- | --- | --- |
| DIAMOND | Double indexing, spaced seeds, reduced amino acid alphabets, SIMD extension | Orders-of-magnitude faster than BLASTP on large query sets at modest sensitivity cost. Sensitivity modes from `--fast` to `--ultra-sensitive` |
| MMseqs2 | $k$-mer similarity prefilter with ungapped and gapped alignment stages, optional profile search | Scales to metagenomic-size datasets and supports clustering. The sensitivity parameter `-s` trades speed for sensitivity |

Speed and sensitivity depend on settings, dataset, and hardware, so benchmark on representative data before choosing a tool.

#### Tabular Output

BLAST `-outfmt 6` writes tab-separated fields. The default columns are query ID, subject ID, percent identity, alignment length, mismatches, gap opens, query start and end, subject start and end, E-value, and bit score. Additional fields (such as `qcovs` for query coverage or `staxids`) are requested with a custom `-outfmt "6 ..."` string.

### Profile-Based and Remote Homology Detection

Single-sequence searches lose sensitivity at low identity. Using the pattern of conservation across a family improves detection.

#### Position-Specific Scoring Matrices

A **PSSM** replaces the fixed matrix $s(a,b)$ by column-specific scores:

$$M_{a,c}=\log_2\frac{q_{a,c}}{p_a}$$

where $q_{a,c}$ is the estimated frequency of residue $a$ in alignment column $c$ after sequence weighting and pseudocounts, and $p_a$ is the background frequency. Pseudocounts, often derived from a substitution matrix, prevent zero frequencies for unobserved residues.

**PSI-BLAST** iterates: search, collect hits below an inclusion threshold (default E = 0.002), build a PSSM from the alignment of those hits, and search again. It detects many relationships invisible to BLASTP but can suffer **profile corruption** if a non-homologous sequence is included in an early round, because the error is reinforced in later rounds.

#### Profile Hidden Markov Models

A **profile HMM** models a family with one **match** state per consensus column, plus **insert** and **delete** states. Match states carry residue emission probabilities, and transition probabilities encode how likely indels are at each position. A sequence is scored by the log-odds of the model versus a null model, using the Forward algorithm (summing over all alignments) or Viterbi (best single alignment).

- **HMMER** (`hmmbuild`, `hmmsearch`, `hmmscan`, `jackhmmer`, `hmmalign`) is the standard implementation. HMMER3 calibrates E-values using a Gumbel fit for its filter stages and an exponential tail for Forward scores.
- **Pfam** and many InterPro member databases are collections of profile HMMs. Domain annotation by `hmmscan` or InterProScan relies on them.
- **HHsearch / HHblits** compare profile HMMs with profile HMMs, which is more sensitive than sequence-to-profile comparison for very remote relationships. Large MSAs used for protein structure prediction are typically built with `jackhmmer` and HHblits over large sequence databases.

#### Structure-Aware Comparison

When sequence similarity is undetectable, 3D structure comparison can still reveal homology. TM-align and DALI align experimental or predicted structures. Foldseek converts structures into a sequence of local-environment states (the 3Di alphabet) so structural search can reuse fast sequence-search machinery. Structural similarity is often reported as TM-score or RMSD after superposition.

### Read Alignment (Mapping)

High-throughput sequencing generates millions to billions of short or long reads that must be placed on a reference genome. The problem is semi-global (the read lies inside the reference) with additional constraints: many reads, large references, sequencing errors, true variation, and repeats that produce multiple equally good locations.

#### Seed-and-Extend and Indexing

Mappers index the reference once (suffix array, FM-index, hash table, or minimizer index), find exact or near-exact seeds for each read, and extend them with banded dynamic programming.

**Burrows–Wheeler transform (BWT) and FM-index.** For a text $T$ ending with a unique, lexicographically smallest sentinel character, the BWT lists the character preceding each suffix when suffixes are sorted. The FM-index stores the BWT plus two structures: $C[c]$, the number of characters in $T$ that are lexicographically smaller than $c$, and $\text{Occ}(c,i)$, the number of occurrences of $c$ in $\text{BWT}[0:i]$. **Backward search** matches a pattern right-to-left, maintaining a half-open interval $[l,r)$ of suffix-array rows that begin with the matched suffix of the pattern:

$$l'=C[c]+\text{Occ}(c,l),\qquad r'=C[c]+\text{Occ}(c,r)$$

The interval size equals the number of exact occurrences, and the search takes time proportional to the pattern length, independent of the reference size.

**Example**

```python
def bwt_index(text):
    text += "$"                       # sentinel, smaller than all letters
    sa = sorted(range(len(text)), key=lambda i: text[i:])
    bwt = "".join(text[i - 1] for i in sa)
    return sa, bwt

def backward_search(pattern, bwt, sa):
    C, total = {}, 0
    for c in sorted(set(bwt)):
        C[c] = total
        total += bwt.count(c)
    occ = lambda c, i: bwt[:i].count(c)
    l, r = 0, len(bwt)
    for c in reversed(pattern):
        if c not in C:
            return []
        l = C[c] + occ(c, l)
        r = C[c] + occ(c, r)
        if l >= r:
            return []
    return sorted(sa[l:r])

sa, bwt = bwt_index("BANANA")
print("BWT:", bwt)
print("SA:", sa)
print("ANA at:", backward_search("ANA", bwt, sa))
```

**Output**



```
BWT: ANNB$AA
SA: [6, 5, 3, 1, 0, 4, 2]
ANA at: [1, 3]
```

The pattern occurs at 0-based positions 1 and 3 (overlapping occurrences). Production indexes sample the suffix array and Occ table to save memory, and handle both strands.

**Minimizers and chaining.** A **minimizer** is the smallest $k$-mer (under a fixed ordering, usually a hash) in each window of $w$ consecutive $k$-mers. Indexing only minimizers shrinks the index while guaranteeing that two sequences sharing a long enough exact match share a minimizer. For a random ordering the expected density of minimizers is about $2/(w+1)$. **Chaining** finds a colinear subset of seed matches (anchors) by dynamic programming. With $f(i)$ the best chain score ending at anchor $i$ of length $\ell_i$:

$$f(i)=\max\Big\{\ell_i,\;\max_{j<i}\big[f(j)+\alpha(j,i)-\beta(j,i)\big]\Big\}$$

where $\alpha$ rewards the new matched bases and $\beta$ penalises gap and diagonal-shift differences between anchors. The best chain is then filled in with base-level alignment between anchors.

#### Common Aligners

| Tool | Index / seeding | Read type | Notes |
| --- | --- | --- | --- |
| BWA-MEM / BWA-MEM2 | FM-index, supermaximal exact matches (SMEMs), SIMD extension | Short reads (and some longer reads) | Standard for whole-genome and exome resequencing. BWA-MEM2 is an accelerated reimplementation |
| Bowtie2 | FM-index, seed extension, end-to-end and local modes | Short reads | Widely used in ChIP-seq, ATAC-seq, and metagenomic workflows |
| minimap2 | Minimizers, chaining, KSW2 base-level alignment | Long reads (ONT, PacBio CLR, HiFi), assemblies, spliced cDNA | Presets: `map-ont`, `map-hifi`, `map-pb`, `sr`, `splice`, `splice:hq`, `asm5/asm10/asm20` |
| STAR | Suffix array, maximal mappable prefix | Short RNA-seq | Splice-aware, fast, memory-intensive |
| HISAT2 | Hierarchical graph FM-index | Short RNA-seq | Lower memory use than STAR; can incorporate known variants |
| vg giraffe, GraphAligner | Graph indexes | Short or long reads against pangenome graphs | Reduces reference bias |

Pseudoalignment tools (Kallisto, Salmon) determine which transcripts a read is compatible with, without producing a base-level alignment. They are fast for expression quantification, but they do not output genomic alignments.

#### SAM, CIGAR, and Mapping Quality

The SAM format records each alignment with 1-based coordinates. The **CIGAR** string encodes the alignment as run-length operations:

| Op | Meaning | Consumes query | Consumes reference |
| --- | --- | --- | --- |
| `M` | Alignment match (match or mismatch) | Yes | Yes |
| `=` / `X` | Sequence match / mismatch | Yes | Yes |
| `I` | Insertion to the reference | Yes | No |
| `D` | Deletion from the reference | No | Yes |
| `N` | Skipped region (intron in spliced alignment) | No | Yes |
| `S` | Soft clip (bases kept in SEQ) | Yes | No |
| `H` | Hard clip (bases removed from SEQ) | No | No |
| `P` | Padding | No | No |

Selected FLAG bits: `0x1` paired, `0x2` proper pair, `0x4` read unmapped, `0x8` mate unmapped, `0x10` reverse strand, `0x20` mate reverse strand, `0x40` first in pair, `0x80` second in pair, `0x100` secondary alignment, `0x200` fails QC, `0x400` duplicate, `0x800` supplementary alignment.

**Mapping quality:**

$$\text{MAPQ}=-10\log_{10}P(\text{reported position is wrong})$$

Interpretation is aligner-specific. For example, BWA-MEM and minimap2 cap at 60, Bowtie2 caps at 42, and STAR uses 255 for uniquely mapped reads. MAPQ 0 usually means ambiguous placement (multi-mapping). Always consult the aligner's documentation before applying a MAPQ filter.

**Example**

```python
import re

def cigar_lengths(cigar):
    ops = re.findall(r"(\d+)([MIDNSHP=X])", cigar)
    query = sum(int(n) for n, op in ops if op in "MIS=X")
    ref = sum(int(n) for n, op in ops if op in "MDN=X")
    return query, ref

print(cigar_lengths("10S50M2I30M5D20M"))
```

**Output**



```
(112, 105)
```

The read has 112 bases in its SEQ field (including 10 soft-clipped bases), and the alignment spans 105 reference bases.

### Genome-Scale and Graph Alignment

#### Whole-Genome Alignment

| Tool | Principle | Typical use |
| --- | --- | --- |
| MUMmer (`nucmer`, `promer`) | Suffix-tree or suffix-array maximal unique matches, then cluster and extend | Bacterial genomes, closely related assemblies |
| minimap2 `-x asm5/asm10/asm20` | Minimizer chaining tuned for assembly divergence | Assembly-to-reference comparison, structural variant discovery |
| LASTZ, LAST | Seed-and-extend with sensitive spaced or adaptive seeds | Divergent vertebrate genomes, chain and net pipelines |
| Cactus | Progressive, reference-free multi-genome aligner producing HAL files | Large multi-species alignments |
| SyRI and related tools | Classify syntenic, inverted, translocated, and duplicated regions from pairwise alignments | Structural rearrangement analysis |

Typical outputs are PAF (0-based, half-open coordinates; the 12 mandatory columns are query name, length, start, end, strand, target name, length, start, end, number of matching bases, alignment block length, and mapping quality), MAF (multiple alignment blocks), and UCSC chain/net files used by liftOver to convert coordinates between assemblies.

#### Graph and Pangenome Alignment

A single linear reference favours the alleles it contains (**reference bias**). Pangenome graphs encode variation as alternative paths through a sequence graph. Alignment to a graph generalises dynamic programming to a directed acyclic or cyclic graph. Tools include vg giraffe (short reads), GraphAligner (long reads), and minigraph/minichain (assembly-to-graph). **Partial-order alignment (POA)** aligns a sequence to a DAG built from previously aligned sequences. It underlies consensus and polishing tools such as spoa, abPOA, and Racon.

### Multiple Sequence Alignment

#### Objective and Complexity

An MSA places $N$ homologous sequences into a rectangular matrix of $L$ columns. A common objective is the **sum-of-pairs (SP) score**:

$$SP=\sum_{c=1}^{L}\ \sum_{1\le i<j\le N}s(x_{ic},x_{jc})$$

with gap-aware rules for gap–residue and gap–gap pairs. Exact optimisation by $N$-dimensional dynamic programming takes $O(L^{N})$ time (times a factor exponential in $N$), and SP optimisation is NP-hard. The Carrillo–Lipman bounds prune the search enough only for a handful of short sequences. Practical programs use heuristics.

#### Algorithmic Strategies

| Strategy | Idea | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Progressive | Compute pairwise distances, build a guide tree (UPGMA or neighbour-joining), align sequences or profiles in tree order | Fast, scalable | Early errors are frozen ("once a gap, always a gap"). Depends on guide tree |
| Iterative refinement | Repeatedly split the alignment, realign sub-profiles, keep changes that improve the objective | Corrects progressive errors | Slower, can converge to local optima |
| Consistency-based | Use pairwise alignment libraries so that a pair is favoured if supported by third sequences | Higher accuracy on divergent sets | Memory and time grow quickly with $N$ |
| Probabilistic / HMM-based | Profile HMMs or pair-HMM posteriors | Principled uncertainty estimates | Compute-intensive |
| Phylogeny-aware | Treat insertions and deletions as evolutionary events on a tree (PRANK) | Avoids inflated gap-placement artefacts | Slower, needs a good tree |

```mermaid
flowchart LR
    A["Unaligned sequences"] --> B["Pairwise distances: k-mer or alignment based"]
    B --> C["Guide tree: UPGMA or neighbour-joining"]
    C --> D["Progressive profile alignment along the tree"]
    D --> E["Draft MSA"]
    E --> F["Iterative refinement: split, realign, keep if score improves"]
    F --> G["Final MSA"]
    G --> H["Trim and quality control: trimAl, GUIDANCE2"]
    H --> I["Downstream: phylogeny, profile HMM, conservation, structure prediction"]
```

#### Major MSA Tools

| Tool | Method | Notes |
| --- | --- | --- |
| Clustal Omega | Progressive, HMM–HMM profile alignment, fast guide tree (mBed) | Scales to very large protein sets |
| MAFFT | Fast Fourier transform for homologous segment detection, progressive and iterative strategies | `--auto` selects a strategy. Accurate presets include L-INS-i (local, iterative), G-INS-i (global), and E-INS-i (long unalignable regions) |
| MUSCLE (v3, v5) | Progressive plus iterative refinement. v5 provides ensemble alignments and the Super5 mode for very large sets | Reports alignment uncertainty via ensembles |
| T-Coffee | Consistency-based, combining multiple alignment libraries | Accurate but slow on large sets |
| Kalign | Fast approximate string matching and progressive alignment | Very fast |
| PRANK | Phylogeny-aware insertion handling | Preferred in some evolutionary analyses |
| MACSE, PAL2NAL | Codon-aware alignment or protein-guided back-translation | Retains reading frame for selection analysis |
| Infernal (`cmalign`), LocARNA | Covariance models or structure-aware alignment | RNA alignment using secondary structure |
| PASTA, UPP | Divide-and-conquer with tree-based merging | Ultra-large nucleotide datasets |

For coding sequences, a robust pipeline translates to protein, aligns the proteins, and back-translates onto the CDS (PAL2NAL). This keeps codons intact and avoids frameshift-breaking gaps.

#### Conservation Measures

For alignment column $c$ with residue frequencies $f_{a,c}$, **Shannon entropy** measures variability:

$$H_c=-\sum_{a}f_{a,c}\log_2 f_{a,c}$$

The maximum is $\log_2 4=2$ bits for DNA and $\log_2 20\approx4.32$ bits for proteins. Sequence logos plot information content $R_c=\log_2 K-(H_c+e_n)$, where $K$ is the alphabet size and $e_n$ a small-sample correction for $n$ sequences. Other measures include relative entropy against background frequencies, BLOSUM-weighted scores, and phylogeny-aware rates (for example, Rate4Site).

**Example**

```python
import math
from collections import Counter

def column_entropy(column):
    counts = Counter(column)
    n = len(column)
    return sum(-(c / n) * math.log2(c / n) for c in counts.values())

alignment = ["AAA", "AAC", "AAG", "AAT", "AGA"]
for j in range(len(alignment[0])):
    col = [seq[j] for seq in alignment]
    print(j + 1, "".join(col), round(column_entropy(col), 3))
```

**Output**



```
1 AAAAA 0.0
2 AAAAG 0.722
3 ACGTA 1.922
```

Column 1 is perfectly conserved, column 2 is nearly conserved, and column 3 is highly variable (close to the 2-bit maximum for DNA).

#### Trimming and Quality Assessment

- **Trimming tools** (trimAl, ClipKIT, Gblocks) remove poorly aligned or gap-rich columns. Aggressive trimming can discard real signal, so effects on downstream analysis should be tested.
- **Reliability scores:** GUIDANCE2 (bootstrap guide trees and posterior probabilities), TCS (consistency across libraries), and column-wise posterior probabilities from MUSCLE5 or ProbCons.
- **Benchmarks:** BAliBASE, HOMSTRAD, PREFAB, and SABmark for protein references derived from structures. Accuracy is typically reported as the sum-of-pairs score (fraction of reference aligned pairs recovered) and the column score (fraction of reference columns recovered completely).
- **Why it matters:** alignment errors propagate into phylogenies, positive selection tests, conservation maps, and coevolution analysis. Misaligned regions are a known source of false-positive inferences of positive selection in codon-model analyses.

#### MSA File Formats

| Format | Content |
| --- | --- |
| Aligned FASTA | Sequences with `-` for gaps. Simple and widely supported |
| Clustal (`.aln`) | Blocks with conservation line (`*`, `:`, `.`) |
| Stockholm | Annotated MSA with consensus secondary structure (`#=GC SS_cons`). Used by Pfam and Rfam |
| PHYLIP / NEXUS | Phylogenetics software input |
| A3M | Compact MSA format where insert columns are lowercase and omitted from fixed-width views, used by HH-suite |
| MAF | Multiple alignment blocks from whole-genome alignments |

### Alignment-Free Comparison

When alignment is too slow or sequences are too divergent or rearranged, comparison can be based on $k$-mer content. **MinHash sketches** (Mash, sourmash) estimate the Jaccard index $j$ between $k$-mer sets from small samples of hashed $k$-mers. The Mash distance approximates the per-base mutation rate:

$$D=-\frac{1}{k}\ln\frac{2j}{1+j}$$

These methods suit large-scale clustering, contamination screening, species identification, and quick similarity screens. They do not provide base-level alignment, indel placement, or position-specific information.

### Substitution and Distance Estimation from Alignments

The observed proportion of differing sites $p$ underestimates true evolutionary distance because of multiple substitutions at the same site. Common corrections:

- **Jukes–Cantor (DNA):** $d=-\tfrac{3}{4}\ln\!\left(1-\tfrac{4}{3}p\right)$. For $p=0.30$, $d\approx0.383$ substitutions per site.
- **Poisson correction (protein):** $d=-\ln(1-p)$.
- Richer models (Kimura two-parameter, HKY85, GTR; JTT, WAG, LG for proteins) account for unequal base frequencies, transition/transversion bias, and rate heterogeneity.

### Practical Workflows

Command-line options and defaults vary between tool versions, so confirm against the installed release.

#### Pairwise Alignment

```bash
# EMBOSS: global (needle) and local (water) alignment
needle -asequence a.fa -bsequence b.fa -gapopen 10 -gapextend 0.5 -outfile global.needle
water  -asequence a.fa -bsequence b.fa -gapopen 10 -gapextend 0.5 -outfile local.water
```

```python
from Bio import Align
from Bio.Align import substitution_matrices

aligner = Align.PairwiseAligner()
aligner.substitution_matrix = substitution_matrices.load("BLOSUM62")
aligner.mode = "local"            # or "global"
aligner.open_gap_score = -12      # in Biopython, a gap of length k scores
aligner.extend_gap_score = -1     # open + (k-1)*extend; this matches NCBI 11/1 (cost 11 + k)

alignments = aligner.align("HEAGAWGHEE", "PAWHEAE")
print(alignments.score)
print(alignments[0])
```

The Biopython gap convention differs from the NCBI one, as the comments note. The exact printed output depends on the library version.

#### Database Search

```bash
# BLAST+
makeblastdb -in proteins.fa -dbtype prot -out db/proteins
blastp -query q.fa -db db/proteins -evalue 1e-5 -num_threads 8 \
       -outfmt "6 qseqid sseqid pident length qcovs evalue bitscore" -out hits.tsv

# Remote homologs: iterative profile search
psiblast -query q.fa -db db/proteins -num_iterations 3 \
         -inclusion_ethresh 0.002 -out_ascii_pssm q.pssm -out psi.out

# Large protein sets
diamond makedb --in proteins.fa -d proteins
diamond blastp -d proteins -q query.fa -o hits.tsv --sensitive --evalue 1e-5
mmseqs easy-search query.fa proteins.fa result.m8 tmp --threads 8

# Profile HMMs
hmmbuild family.hmm family.sto
hmmsearch --tblout hits.tbl family.hmm proteome.fa
hmmscan --domtblout domains.tbl Pfam-A.hmm query.fa
```

#### Read Mapping

```bash
# Short reads
bwa-mem2 index ref.fa
bwa-mem2 mem -t 16 -R '@RG\tID:s1\tSM:s1' ref.fa r1.fq.gz r2.fq.gz \
| samtools sort -@ 8 -o s1.bam
samtools index s1.bam

# Long reads and spliced RNA
minimap2 -ax map-hifi -t 16 ref.fa hifi.fq.gz | samtools sort -o hifi.bam
minimap2 -ax splice:hq -t 16 genome.fa isoseq.fq.gz | samtools sort -o isoseq.bam

# Inspect and filter
samtools flagstat s1.bam
samtools view -q 30 -F 0x904 -b s1.bam > s1.primary.q30.bam
```

#### Genome Comparison

```bash
minimap2 -x asm5 -t 16 --cs ref.fa assembly.fa > asm.paf

nucmer -p aln ref.fa query.fa
delta-filter -1 aln.delta > aln.1delta
show-coords -rcl aln.1delta > aln.coords
```

#### Multiple Alignment

```bash
mafft --auto seqs.fa > aln.fa                                  # automatic strategy
mafft --localpair --maxiterate 1000 seqs.fa > aln.linsi.fa     # accurate, smaller sets
muscle -align seqs.fa -output aln.afa                          # MUSCLE v5
clustalo -i seqs.fa -o aln.clustalo.fa --outfmt=fa --threads=8
trimal -in aln.fa -out aln.trim.fa -automated1

# Codon-aware alignment: align protein, then back-translate onto the CDS
pal2nal.pl protein.aln cds.fa -output fasta > codon.aln
```

### Choosing a Method

```mermaid
flowchart TD
    A["What is the task?"] --> B{"Query type"}
    B -->|"Two sequences, exact optimum"| C["Needleman-Wunsch or Smith-Waterman: EMBOSS needle, water, parasail"]
    B -->|"Database homology search"| D{"Sensitivity needed"}
    D -->|"Close homologs"| E["BLASTN, MegaBLAST, BLASTP"]
    D -->|"Remote homologs"| F["PSI-BLAST, HMMER, HHblits"]
    D -->|"Very large protein sets"| G["DIAMOND, MMseqs2"]
    B -->|"Sequencing reads to genome"| H{"Read type"}
    H -->|"Short reads"| I["BWA-MEM2, Bowtie2"]
    H -->|"Long reads"| J["minimap2"]
    H -->|"Spliced RNA-seq"| K["STAR, HISAT2, minimap2 splice mode"]
    B -->|"Genome versus genome"| L["MUMmer, minimap2 asm presets, Cactus"]
    B -->|"Three or more homologs"| M["MAFFT, MUSCLE5, Clustal Omega, T-Coffee"]
```

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Many "significant" hits dominated by repeats or low-complexity regions | Masking disabled, compositional bias | Enable SEG/DUST masking and composition-based statistics. Inspect alignments visually |
| A convincing alignment with a high E-value | Short query, small effective search space mismatch, or an unsuitable matrix | Use `blastn-short` or `blastp-short` for short queries. Check scoring parameters |
| A homologous protein is missed | Divergence beyond single-sequence sensitivity | Use PSI-BLAST, HMMER, HHblits, or structure-based search |
| PSI-BLAST results drift to unrelated families | Profile corruption from a false positive in an early round | Tighten the inclusion threshold, inspect hits between iterations |
| Reads map to the wrong paralog or repeat copy | Multi-mapping and low MAPQ | Inspect MAPQ distribution, use paired-end information, consider long reads or graph references |
| Spurious variants near indels | Different but equivalent indel placements | Left-align and normalise indels (for example, `bcftools norm`). Use local realignment or haplotype-aware callers |
| Off-by-one errors converting between tools | Mixed 0-based half-open (BED, PAF, BAM internal) and 1-based inclusive (SAM, GFF, VCF) coordinates | Convert explicitly and test on a known feature |
| MSA with obviously misaligned blocks | Non-homologous or fragmentary sequences, domain shuffling, wrong guide tree | Remove outliers, align domains separately, try an iterative or consistency-based preset, inspect with a viewer |
| False signal of positive selection | Alignment errors in codon analysis | Align at the codon level, filter unreliable columns (GUIDANCE2), compare aligners |
| Inflated identity | Short alignments or a convenient denominator | Report identity with alignment length and query coverage |
| "X% homologous" language | Conflating similarity with homology | Report percent identity or similarity. State homology as inferred or not |
| Reverse-strand matches missed | Query orientation | Search both strands (BLASTN and read mappers do by default). Check whether a tool restricts to one strand |

Reciprocal best hits are often used to call orthologs, but they are a heuristic. Gene loss, duplication, and incomplete assemblies can produce false pairs, and tree-based methods give stronger evidence.

### Emerging Directions

- **Pangenome-aware alignment:** replacing a single linear reference with graph references to reduce reference bias and improve variant calling in diverse populations.
- **Faster exact and near-exact alignment:** wavefront-style algorithms, SIMD and GPU acceleration, and learned or approximate filters, aimed at long reads and large-scale comparisons.
- **Structure-aware search at proteome scale:** combining predicted structures with fast structural alphabets to detect homology invisible to sequence comparison.
- **Embedding-based similarity:** protein language model embeddings can be used for homology detection and alignment-like residue correspondence. [Inference] These may complement rather than replace profile-based methods, and their reliability for borderline homologs and across all protein families is still being benchmarked.
- **Uncertainty-aware alignment:** ensembles and posterior probabilities are increasingly used instead of a single optimal MSA, particularly for phylogenetics and ancestral reconstruction.

**Key Points**

- Choose the alignment mode (global, local, semi-global) from the biological question, and choose the scoring system (matrix, gap model) from the divergence between the sequences.
- Dynamic programming (Needleman–Wunsch, Smith–Waterman, Gotoh) gives optimal alignments in $O(mn)$ time. Large-scale tools use seeding, indexing, banding, SIMD, and chaining to avoid computing the full matrix.
- Local alignment significance follows an extreme-value distribution: $E=Kmn\,e^{-\lambda S}$, and the bit score $S'=(\lambda S-\ln K)/\ln 2$ makes scores comparable across scoring systems.
- Profile methods (PSSM, profile HMMs, HMM–HMM comparison) and structure-based search detect homologs that pairwise sequence searches miss.
- Read mappers rely on FM-indexes or minimizers with chaining, report alignments as SAM/CIGAR or PAF, and express uncertainty with MAPQ.
- MSA is computationally hard, so tools combine guide trees, progressive alignment, iterative refinement, and consistency scores. Alignment quality should be checked and errors can propagate to phylogenies and selection tests.
- Homology is inferred from significant similarity and is never a percentage. Always report coverage and E-values with identity.

**Conclusion**

Sequence alignment converts raw sequences into testable statements about shared ancestry and function. Its core is a compact optimisation framework (a scoring model plus dynamic programming), extended by statistical theory for significance and by indexing and heuristics for scale. Modern practice spans exact pairwise alignment, database search, read mapping, genome and graph alignment, profile and structure-aware homology detection, and multiple alignment. Reliable results depend on matching the method to the data, validating the alignment, and reporting scores, coverage, and parameters transparently.

**Related Topics**

- Dynamic programming and edit distance
- Substitution matrix construction (PAM, BLOSUM) and scoring theory
- BLAST algorithm and Karlin–Altschul statistics
- Hidden Markov models and profile HMMs
- Suffix arrays, Burrows–Wheeler transform, and FM-index
- Short-read and long-read mapping algorithms
- Variant calling and indel normalisation
- Phylogenetic inference from multiple sequence alignments
- Protein structure alignment and structure prediction
- Pangenome graphs and graph genome alignment
- Whole-genome alignment, synteny, and comparative genomics
- Metagenomics and $k$-mer based sequence comparison
- Genome assembly and annotation
- Biological sequence databases and file formats (FASTA, SAM/BAM, PAF, Stockholm)