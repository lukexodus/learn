## BLAST Searches


### Overview

**BLAST** (Basic Local Alignment Search Tool) is a family of heuristic programs that compare a query nucleotide or protein sequence against a database of sequences. It reports local alignments whose scores are statistically unlikely to occur by chance. Exact local alignment by dynamic programming (the Smith–Waterman algorithm) costs time proportional to the product of query and subject lengths for every pair. BLAST avoids this cost by finding short high-scoring seeds first and running costly alignment only around them. This gives large speedups with a small, controlled loss of sensitivity.

BLAST is the most widely used tool in sequence bioinformatics. Typical uses are:

- Identifying an unknown sequence
- Inferring protein function from homologs
- Annotating genes and transcripts
- Finding orthologs and paralogs
- Screening for contamination and vectors
- Checking primer specificity
- Mapping a sequence to a genome

**Key Points**

- BLAST uses a seed-and-extend strategy: query words, database scan, ungapped extension, gapped extension, and statistical scoring.
- Program choice (BLASTN, BLASTP, BLASTX, TBLASTN, TBLASTX, and variants) depends on the query type, the database type, and the divergence expected.
- Significance is expressed as a bit score and an E-value from Karlin–Altschul extreme-value statistics. The E-value is the expected number of chance hits with at least that score in a database of the searched size.
- E-value, query coverage, percent identity, and visual inspection of the alignment should be read together. No single number establishes homology.
- Iterative and profile-based variants (PSI-BLAST, DELTA-BLAST, RPS-BLAST) detect remote homologs that single-sequence BLAST misses.
- Defaults differ between programs, tasks, software releases, and the web and command-line interfaces. Record the exact version, database release, and parameters for reproducibility.

### Core Terminology

| Term | Definition |
| --- | --- |
| Query | The sequence (or set of sequences) submitted to the search. |
| Subject | A database sequence compared with the query. |
| Database | The indexed collection of subject sequences (for example, a protein or nucleotide database built with `makeblastdb`). |
| Word ($w$-mer) | A short fixed-length substring used as a seed. |
| Neighbourhood words | Words whose alignment score against a query word is at least the threshold $T$, even if they are not identical to it. |
| Two-hit method | A rule that triggers extension only when two non-overlapping word hits lie on the same diagonal within a window. |
| Diagonal | The offset between query and subject positions of a word hit. Hits on one diagonal are consistent with an ungapped alignment. |
| X-drop | A termination criterion: extension stops when the running score falls more than $X$ below the best score seen so far. |
| HSP | High-scoring segment pair, a locally optimal alignment between query and subject. |
| Raw score $S$ | Sum of substitution scores and gap penalties over the alignment. |
| Bit score $S'$ | Raw score rescaled by the statistical parameters of the scoring system so that scores are comparable across matrices. |
| E-value | Expected number of HSPs with score at least $S$ expected by chance in a search of that size. |
| P-value | Probability of at least one chance HSP with score at least $S$. |
| Substitution matrix | A table giving a score for aligning each pair of residues. Positive scores mean the pair is more common in related sequences than by chance. |
| Gap existence / extension | Penalties for opening a gap and for each additional gapped position. |
| Query coverage | Fraction of the query length included in alignments to a given subject. |
| Percent identity | Identical aligned positions divided by alignment length (gaps included in the denominator in BLAST tabular output). |
| Low-complexity region | A compositionally biased segment (poly-Q tracts, microsatellites) that produces spurious hits unless masked. |
| Soft masking | Masking applied only to the seeding stage, so masked regions can still be included when alignments are extended. |
| Profile / PSSM | Position-specific scoring matrix derived from a multiple alignment, with a score for each residue at each position. |
| Homology | Shared ancestry. It is inferred from significant similarity and is not measured as a percentage. |

### Historical Development

| Period | Development |
| --- | --- |
| 1970s–1980s | Dynamic-programming local alignment (Smith–Waterman) establishes exact but slow search. FASTP/FASTA (Pearson and Lipman) introduces word-based heuristics. |
| 1990 | Original BLAST (Altschul, Gish, Miller, Myers, Lipman) with the Karlin–Altschul statistical framework. It reported ungapped alignments and used a single-hit trigger. |
| 1993 | Sum statistics for combining multiple consistent HSPs on one subject. |
| 1997 | Gapped BLAST (two-hit method, gapped extension) and PSI-BLAST. |
| Around 1998–2000 | PHI-BLAST (pattern-seeded search). MegaBLAST (greedy algorithm for long, near-identical nucleotide alignments). |
| 2001–2005 | Composition-based score adjustments reduce false positives from compositionally biased proteins. |
| 2000s | Discontiguous (spaced-seed) MegaBLAST for cross-species coding sequence. |
| 2009 | BLAST+ replaces the C-toolkit command-line programs, with new tasks, multithreading, and improved options. |
| 2012 | DELTA-BLAST, which seeds a PSI-BLAST search with a domain-derived profile. |
| Late 2010s | BLAST database version 5 (taxonomy-aware databases and richer metadata). Magic-BLAST for mapping RNA-seq and genomic reads. |
| 2020s | Clustered protein database for faster web searches, a reduced "core" nucleotide database, and cloud-scaled ElasticBLAST. Exact dates and defaults change, so consult current NCBI release notes. |

### How BLAST Works

#### Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" width="100%" role="img" aria-label="BLAST seed-and-extend search pipeline">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">BLAST Search Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="160" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">1. Query preparation</text>
<text x="160" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">low-complexity masking, translation</text>
<rect x="370" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="500" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">2. Word list</text>
<text x="500" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">w-mers plus neighbourhood (score ≥ T)</text>
<rect x="710" y="50" width="260" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="840" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">3. Database scan</text>
<text x="840" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">exact word hits, two-hit rule</text>
<line x1="290" y1="85" x2="368" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrD)" />
<line x1="630" y1="85" x2="708" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrD)" />
<polyline points="840,120 840,145 160,145 160,168" fill="none" stroke="#555555" stroke-width="2" marker-end="url(#arrD)" />
<rect x="30" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="160" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">4. Ungapped extension</text>
<text x="160" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">along the diagonal until X-drop</text>
<rect x="370" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="500" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">5. Gapped extension</text>
<text x="500" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">banded dynamic programming</text>
<rect x="710" y="170" width="260" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="840" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">6. Statistics and report</text>
<text x="840" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">bit score, E-value, output format</text>
<line x1="290" y1="205" x2="368" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrD)" />
<line x1="630" y1="205" x2="708" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrD)" />
<text x="500" y="275" text-anchor="middle" font-size="11" fill="currentColor">Blue: seeding and scanning (stages 1 to 3). Orange: extension and scoring (stages 4 to 6).</text>
</svg>

#### Stage 1: Query Preparation and Masking

- Low-complexity regions are identified by **SEG** (protein) or **DUST** (nucleotide). Repeats can additionally be masked with `windowmasker`, `dustmasker`, `segmasker`, or user-supplied lowercase or interval masks.
- With soft masking, masked regions are excluded from seeding but may be included during extension, so a real alignment is not truncated at a repeat boundary.
- For translated searches (BLASTX, TBLASTX), the query is translated in all six reading frames. The genetic code is set by `-query_gencode`.

#### Stage 2: Word List and Neighbourhood

The query is split into overlapping words of length $w$. A query of length $L$ contains $L-w+1$ words. For protein searches, a word hit does not have to be identical: all words of length $w$ that score at least $T$ against a query word under the substitution matrix are added to the lookup table. Raising $T$ shrinks the table and speeds the search but lowers sensitivity. For nucleotide searches, the lookup table contains exact words only, with a larger $w$ (default 11 for BLASTN, 28 for MegaBLAST).

#### Stage 3: Database Scan and Two-Hit Rule

Every subject sequence is scanned for hits against the lookup table. Early BLAST extended every hit, which meant most of the time was spent on random hits. Gapped BLAST introduced the **two-hit method**: extension is attempted only when two non-overlapping hits fall on the same diagonal within a window $A$ (about 40 residues for protein searches). This permits a lower $T$ (more sensitive neighbourhoods) while performing far fewer extensions.

#### Stage 4: Ungapped Extension with X-drop

Starting from the second hit, the alignment is extended in both directions along the diagonal. The running score is tracked, and extension stops when the score falls more than $X$ below the maximum seen so far.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 340" width="100%" role="img" aria-label="X-drop termination of an ungapped extension">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">X-drop Extension Rule (svg_diagram)</text>
<line x1="80" y1="290" x2="920" y2="290" stroke="#888888" stroke-width="2" />
<line x1="80" y1="60" x2="80" y2="290" stroke="#888888" stroke-width="2" />
<text x="90" y="56" font-size="12" fill="currentColor">running score</text>
<text x="500" y="318" text-anchor="middle" font-size="12" fill="currentColor">extension length along the diagonal</text>
<polyline points="100,260 150,240 200,215 250,225 300,185 350,160 400,135 450,110 500,140 550,155 600,190 650,215 700,235 750,250" fill="none" stroke="#2a7ab0" stroke-width="3" />
<line x1="450" y1="200" x2="780" y2="200" stroke="#c0504d" stroke-width="2" stroke-dasharray="8,5" />
<line x1="450" y1="110" x2="450" y2="200" stroke="#888888" stroke-width="1" stroke-dasharray="3,3" />
<circle cx="100" cy="260" r="6" fill="#2a7ab0" />
<text x="110" y="282" font-size="11" fill="currentColor">seed (second word hit)</text>
<circle cx="450" cy="110" r="7" fill="#2e8b57" />
<text x="462" y="102" font-size="12" font-weight="bold" fill="currentColor">best score S_max (alignment end kept)</text>
<circle cx="620" cy="200" r="7" fill="#c0504d" />
<text x="632" y="190" font-size="12" font-weight="bold" fill="currentColor">stop: score = S_max − X</text>
<text x="790" y="204" font-size="11" fill="currentColor">threshold</text>
<text x="520" y="160" font-size="12" fill="currentColor">drop of X</text>
<text x="500" y="52" text-anchor="middle" font-size="11" fill="currentColor">The reported alignment is trimmed back to the peak. Extension in the other direction follows the same rule.</text>
</svg>

Typical X-drop values for protein searches are about 7 bits for the ungapped stage, about 15 bits for gapped extension, and about 25 bits for the final traceback. Nucleotide searches use larger values. Actual defaults vary by program and release (`-xdrop_ungap`, `-xdrop_gap`, `-xdrop_gap_final`).

#### Stage 5: Gapped Extension

An ungapped HSP whose score exceeds a gap-trigger threshold (about 22 bits for protein searches) is extended by banded dynamic programming from a seed point chosen inside the HSP. The extension uses affine gap costs and the same X-drop rule, so only a narrow band around the diagonal is filled. A final traceback re-derives the alignment. Optionally, `-use_sw_tback` runs a full Smith–Waterman traceback on the final region, which is slower.

#### Stage 6: Statistics and Reporting

Each surviving gapped HSP receives a bit score and an E-value computed with parameters tabulated for the chosen matrix and gap costs. HSPs from the same subject may be combined using sum statistics, and hits are ranked by E-value.

#### Complexity

A pairwise Smith–Waterman comparison costs $O(mn)$ for query length $m$ and subject length $n$. Applied to a database of total length $N$, this costs $O(mN)$. BLAST's word scan is approximately linear in $N$, and the expensive dynamic programming runs on a small fraction of the database. The tradeoff is that BLAST is not guaranteed to return the true optimal local alignment for every subject, and distant homologs with few or no high-scoring seeds can be missed.

### Scoring and Statistics

#### Substitution Matrices

A log-odds substitution matrix assigns each residue pair a score proportional to the log of its frequency in true alignments divided by its frequency expected by chance:

$$s(a,b)=\frac{1}{\lambda}\ln\frac{q_{ab}}{p_a p_b}$$

Here $q_{ab}$ is the target frequency of the pair $(a,b)$ in related sequences, $p_a$ and $p_b$ are background frequencies, and $\lambda$ is a scaling constant. Summing scores over an alignment gives a log-likelihood ratio of "related" versus "unrelated".

| Matrix family | Basis | Selection guidance |
| --- | --- | --- |
| BLOSUM (for example BLOSUM45, 62, 80) | Conserved ungapped blocks clustered at an identity threshold. The number is the clustering threshold. | BLOSUM62 is the standard default. Lower numbers (BLOSUM45) suit more divergent sequences. Higher numbers (BLOSUM80) suit closer ones. |
| PAM (for example PAM30, PAM70, PAM250) | Extrapolated accepted point mutations. Higher numbers mean more divergence. | PAM30 and PAM70 are recommended for short, closely related queries such as peptides. |

Compatible gap costs are defined only for certain matrix–gap combinations, because the statistical parameters must be precomputed. Common NCBI combinations (gap existence/extension) include BLOSUM62 with 11/1 (the default), BLOSUM45 with 15/2, BLOSUM80 with 10/1, PAM30 with 9/1, and PAM70 with 10/1. Under NCBI's convention, a gap of length $k$ costs the existence value plus $k$ times the extension value (for 11/1, $11+k$). Other programs define "open" differently, so numeric values are not directly interchangeable.

#### Nucleotide Scoring

Nucleotide BLAST uses a fixed reward for a match and a penalty for a mismatch. Local-alignment statistics require a negative expected score for random pairs and at least one positive score. With equal base frequencies and reward $r$ and penalty magnitude $q$, the expected score is $0.25r-0.75q$, which is negative whenever $q>r/3$. The reward-to-penalty ratio determines the percent identity the system is tuned to detect: a ratio of $+1/-3$ favours near-identical sequences, and $+1/-1$ detects more divergent ones. Typical values are:

| Program or task | Typical reward / penalty | Gap costs (existence / extension) |
| --- | --- | --- |
| blastn | +2 / −3 | 5 / 2 |
| megablast | +1 / −2 | Linear gap model |
| blastn-short | +1 / −3 | 5 / 2 |

The supported gap costs depend on the reward and penalty pair, and defaults may vary by release.

#### Karlin–Altschul Statistics

For local alignments of random sequences with a negative expected score, the optimal score follows an extreme-value (Gumbel) distribution. The expected number of distinct alignments with score at least $S$ is:

$$E=K\,m\,n\,e^{-\lambda S}$$

where $m$ is the query length, $n$ is the database length, $K$ is a scale constant, and $\lambda$ is the unique positive root of $\sum_{a,b}p_ap_be^{\lambda s(a,b)}=1$. For gapped alignments there is no closed form, so $\lambda$ and $K$ are estimated empirically by simulation and tabulated per scoring system. For BLOSUM62 with gap costs 11/1, typical values are $\lambda\approx0.267$ and $K\approx0.041$. For the ungapped BLOSUM62 system, they are approximately $\lambda\approx0.318$ and $K\approx0.134$.

The **bit score** removes the dependence on the scoring system:

$$S'=\frac{\lambda S-\ln K}{\ln 2},\qquad E=m\,n\,2^{-S'}$$

The **P-value** is the probability of at least one chance HSP with that score:

$$P=1-e^{-E}$$

For small $E$, $P\approx E$. Because $E$ is proportional to $n$, the same alignment becomes less significant as the database grows.

#### Effective Lengths

Alignments cannot begin near the ends of sequences, so BLAST replaces $m$ and $n$ with effective lengths. A length adjustment $\ell$ is computed iteratively:

$$\ell\approx\frac{\ln\!\left(K\,m'\,n'\right)}{H}$$

where $H$ is the relative entropy (information per aligned pair, in nats) of the scoring system, $m'=m-\ell$ is the effective query length, and $n'=n-N\ell$ is the effective database length for a database of $N$ sequences. The E-value is then computed as $K\,m'\,n'\,e^{-\lambda S}$. The options `-dbsize` and `-searchsp` override the search-space size, which is useful for comparing E-values across databases of different sizes.

#### Sum Statistics for Multiple HSPs

A subject may contain several HSPs consistent with one underlying relationship, for example a multi-domain protein or a gene with several exons aligned to a genome. When the HSPs are in compatible order and position, BLAST can combine them with sum statistics, which assess the group's total score. The result is a lower combined E-value than any single HSP achieves. The web interface labels this as **Total score** versus **Max score** (the best single HSP).

#### Compositional Adjustment

Proteins with extreme or unusual amino acid composition (for example, rich in one or a few residue types) produce inflated scores against each other even when unrelated. Composition-based statistics adjust the scoring matrix or the score for each subject according to the amino acid compositions of the query and subject. The `-comp_based_stats` option selects the mode: 0 disables it, 1 applies composition-based statistics, 2 applies a conditional compositional score matrix adjustment (the BLASTP default), and 3 applies an unconditional adjustment. Support varies by program (BLASTP, PSI-BLAST, TBLASTN, and others), so verify against the installed release.

**Example**

The following computes the bit score, E-value, and P-value for a raw score of 120 with BLOSUM62 (gap 11/1) parameters, then shows how E scales with database size. Edge-effect corrections are omitted.

```python
import math

lam, K = 0.267, 0.041      # BLOSUM62, gap 11/1 (typical NCBI values)
S, m = 120, 250            # raw score, query length

bits = (lam * S - math.log(K)) / math.log(2)
print(f"bit score = {bits:.1f}")

for n in (1e8, 1e9, 1e10): # database residues
    E = K * m * n * math.exp(-lam * S)
    P = 1 - math.exp(-E)
    print(f"database = {n:.0e} residues: E = {E:.2e}, P = {P:.2e}")
```

**Output**



```
bit score = 50.8
database = 1e+08 residues: E = 1.25e-05, P = 1.25e-05
database = 1e+09 residues: E = 1.25e-04, P = 1.25e-04
database = 1e+10 residues: E = 1.25e-03, P = 1.25e-03
```

The same alignment is ten times less significant each time the database grows tenfold. A real BLAST run uses effective lengths and the exact parameters for the chosen system.

**Example**

The parameter $\lambda$ for a nucleotide scoring system can be found numerically. With equal base frequencies, it is the positive root of $0.25e^{\lambda r}+0.75e^{-\lambda q}=1$ for reward $r$ and penalty magnitude $q$.

```python
import math

def solve_lambda(r, q, iters=200):
    g = lambda x: 0.25 * math.exp(r * x) + 0.75 * math.exp(-q * x) - 1
    lo, hi = 1e-3, 10.0          # g(lo) < 0 because the expected score is negative
    for _ in range(iters):
        mid = (lo + hi) / 2
        if g(mid) < 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

for r, q in ((1, 2), (1, 3), (2, 3)):
    expected = 0.25 * r - 0.75 * q
    print(f"+{r}/-{q}: expected score {expected:.2f}, lambda {solve_lambda(r, q):.2f}")
```

**Output**



```
+1/-2: expected score -1.25, lambda 1.33
+1/-3: expected score -2.00, lambda 1.37
+2/-3: expected score -1.75, lambda 0.63
```

These ungapped values assume equal base frequencies. Gapped systems use empirically fitted parameters instead.

### BLAST Programs and Tasks

#### Program Selection

| Program | Query → database | Typical use |
| --- | --- | --- |
| BLASTN | nucleotide → nucleotide | Moderately divergent DNA or RNA similarity, same-species or related-species sequences |
| BLASTP | protein → protein | Standard protein homology search |
| BLASTX | nucleotide translated in 6 frames → protein | Annotating transcripts or contigs of unknown function, finding coding regions |
| TBLASTN | protein → nucleotide translated in 6 frames | Locating unannotated genes in genomes, transcriptomes, and EST collections |
| TBLASTX | nucleotide translated → nucleotide translated | Highly divergent coding sequences. Computationally heavy and rarely the first choice |
| PSI-BLAST | protein profile → protein | Iterative detection of remote homologs |
| DELTA-BLAST | protein → protein, with a domain-based profile | Remote homolog detection with a conserved-domain-derived starting profile |
| RPS-BLAST / RPSTBLASTN | query → pre-computed profile database such as CDD | Conserved-domain annotation |

```mermaid
flowchart TD
    A["Query type and goal"] --> B{"Query molecule"}
    B -->|"Nucleotide"| C{"Target database"}
    B -->|"Protein"| D{"Target database"}
    C -->|"Nucleotide, near-identical"| E["megablast"]
    C -->|"Nucleotide, divergent"| F["blastn or dc-megablast"]
    C -->|"Protein"| G["blastx"]
    C -->|"Translated nucleotide"| H["tblastx, slow, last resort"]
    D -->|"Translated nucleotide"| I["tblastn"]
    D -->|"Protein"| J{"Goal"}
    J -->|"Close homologs"| K["blastp or blastp-fast"]
    J -->|"Remote homologs"| L["psiblast or deltablast"]
    J -->|"Domain annotation"| M["rpsblast against CDD"]
    J -->|"Short peptide"| N["blastp-short"]
```

#### Task Presets and Typical Seed Parameters

Within each program, the `-task` option selects a preset of word size, threshold, scoring, and gap costs. The values below are typical defaults. Confirm with `-help` for the installed release.

| Program | Task | Typical word size | Notes |
| --- | --- | --- | --- |
| blastn | `megablast` (default) | 28 | Very similar sequences, long alignments, fastest |
| blastn | `dc-megablast` | 11 (discontiguous template) | Spaced seeds suited to cross-species coding sequence |
| blastn | `blastn` | 11 | More sensitive than megablast for divergent DNA |
| blastn | `blastn-short` | 7 | Queries under about 50 nt such as primers and miRNAs |
| blastp | `blastp` | 3 (threshold about 11) | Standard sensitivity |
| blastp | `blastp-fast` | 6 (threshold about 21) | Faster, slightly less sensitive |
| blastp | `blastp-short` | 2 (threshold about 16) | Peptides shorter than about 30 residues, uses PAM30 |
| blastx, tblastn | standard and `-fast` variants | 3 or 6 | Translated searches with their own thresholds |

#### How to Choose

- **Protein-level comparison is more sensitive than DNA-level comparison for divergent coding sequences.** Synonymous third-codon changes saturate quickly, whereas amino acid sequence changes slowly. A DNA query that is a coding sequence is often better searched with BLASTX or TBLASTN than with BLASTN.
- **MegaBLAST** is the right choice for identifying a sequence that is expected to match closely (same species, assembled contigs, vector screening). Use BLASTN or discontiguous MegaBLAST for cross-species comparison.
- **TBLASTX** compares six-frame translations on both sides and is rarely practical for large databases.
- **Short queries** (primers, peptides, motifs) need the `-short` tasks, a high E-value threshold, and often no filtering, because the default statistics assume longer alignments.

### Databases

#### Common NCBI Databases

Availability, names, and default contents change over time (NCBI has revised its default web databases more than once). The list below is illustrative.

| Database | Type | Content |
| --- | --- | --- |
| `nr` | Protein | Non-redundant protein sequences from several sources (translations of GenBank and RefSeq records, UniProtKB/Swiss-Prot, PDB, and others) |
| ClusteredNR | Protein | Clusters of `nr` sequences (grouped by high identity and coverage) represented by one sequence each, for faster and less repetitive results |
| `refseq_protein` | Protein | Curated, non-redundant RefSeq proteins |
| `swissprot` | Protein | Manually curated UniProtKB/Swiss-Prot entries |
| `pdbaa` | Protein | Sequences of proteins with experimentally determined 3D structures |
| `nt` / `core_nt` | Nucleotide | Large collection of GenBank, EMBL, and DDBJ nucleotide records. `core_nt` is a reduced version that excludes some large sets, and it is the web default in recent releases |
| `refseq_rna` | Nucleotide | RefSeq transcripts |
| RefSeq representative genomes | Nucleotide | Prokaryotic or eukaryotic reference genomes, useful for focused genome searches |
| rRNA and ITS targeted-loci sets | Nucleotide | Curated 16S, 18S, 28S, and ITS sequences for taxonomic identification |
| `env_nt`, `env_nr` | Both | Environmental and metagenomic sequences |
| `tsa_nt`, `wgs`, `est`, SRA | Nucleotide | Transcriptome assemblies, whole-genome shotgun assemblies, expressed sequence tags, and raw read archives |
| CDD | Profile | Conserved Domain Database of domain profiles for RPS-BLAST |

Database size and content determine the E-value scale, the runtime, and the likelihood of finding the best match. A search against a small, curated database (for example Swiss-Prot) is faster and yields well-annotated hits, but it will miss homologs absent from that database.

#### Building a Custom Database

```bash
# Protein database from a FASTA file
makeblastdb -in proteins.fa -dbtype prot -parse_seqids \
            -title "my_proteins" -out db/my_proteins

# Nucleotide database with taxonomy mapping (accession and taxid per line)
makeblastdb -in genomes.fa -dbtype nucl -parse_seqids \
            -taxid_map seq2taxid.txt -blastdb_version 5 -out db/my_genomes

# Inspect and retrieve
blastdbcmd -db db/my_proteins -info
blastdbcmd -db db/my_proteins -entry seq1 -outfmt %f
```

- Protein indexes are written as files with extensions such as `.phr`, `.pin`, and `.psq`, and nucleotide indexes use `.nhr`, `.nin`, and `.nsq`. Version 5 databases add taxonomy and metadata files.
- The `-parse_seqids` option is needed to retrieve sequences by ID or to use ID lists with `-seqidlist`.
- The `BLASTDB` environment variable (or a `.ncbirc` file) tells BLAST where to find databases. NCBI's `update_blastdb.pl` script downloads and updates prebuilt databases.
- Record the database name and release date, because results change as sequences are added or revised.

### Running Searches

#### Essential Command-Line Options

| Option | Purpose | Notes |
| --- | --- | --- |
| `-query`, `-db` | Input query file and database | Alternatively use `-subject` to search against a single FASTA file without building a database |
| `-evalue` | Report only hits with E at most this value | The command-line default is 10, and the web interface may use a lower value |
| `-outfmt` | Output format | See the next section |
| `-num_threads` | CPU threads | Speeds the database scan and parts of the search |
| `-max_target_seqs` | Limit the number of subjects reported | Its behaviour has been shown to select the first sequences passing thresholds, not always the top N by score. Use a generous value and sort or filter afterwards |
| `-max_hsps` | Limit HSPs per query–subject pair | Useful for reducing output to one HSP per subject |
| `-matrix`, `-gapopen`, `-gapextend` | Scoring | Use only compatible combinations |
| `-word_size`, `-threshold`, `-window_size` | Seeding | Lower values increase sensitivity and runtime |
| `-comp_based_stats` | Compositional adjustment | See the statistics section |
| `-seg`, `-dust`, `-soft_masking`, `-lcase_masking` | Filtering and masking | Defaults differ among programs and between web and command line, so set explicitly when it matters |
| `-qcov_hsp_perc`, `-perc_identity` | Post-filters | `-perc_identity` applies to nucleotide searches |
| `-taxids`, `-negative_taxids`, `-seqidlist` | Restrict or exclude subjects | Needs a taxonomy-aware (version 5) database for taxon filters |
| `-query_loc`, `-strand` | Search a query subrange or one strand | `-strand` applies to nucleotide queries |
| `-query_gencode`, `-db_gencode` | Genetic code for translated searches | Select the correct code for mitochondrial or non-standard organisms |
| `-dbsize`, `-searchsp` | Override the search-space size | Compare E-values across databases consistently |
| `-remote` | Run on NCBI servers | Limited to NCBI-hosted databases and subject to rate limits |

#### Example Commands

```bash
# Standard protein search with a custom tabular output
blastp -query query.fa -db swissprot -evalue 1e-5 -num_threads 8 \
       -outfmt "6 qseqid sseqid pident length qlen slen qcovs evalue bitscore stitle" \
       -out hits.tsv

# Fast identification of a near-identical nucleotide sequence
blastn -task megablast -query contig.fa -db core_nt -evalue 1e-10 \
       -max_target_seqs 50 -outfmt 6 -out megablast.tsv

# Annotating transcripts by translated search against a protein database
blastx -query transcripts.fa -db swissprot -evalue 1e-5 -query_gencode 1 \
       -max_hsps 1 -outfmt 6 -out blastx.tsv

# Finding an unannotated gene in a genome with a protein query
tblastn -query protein.fa -db db/my_genomes -evalue 1e-10 -outfmt 6 -out tblastn.tsv

# Short sequences such as primers (increase E-value, disable filtering)
blastn -task blastn-short -query primer.fa -db core_nt -evalue 1000 -dust no -outfmt 6

# Pairwise comparison of two sequences without building a database
blastp -query a.fa -subject b.fa -outfmt 0

# Restrict to a taxon (requires a version 5 database with taxonomy)
blastp -query q.fa -db nr -taxids 9606 -evalue 1e-5 -outfmt 6
```

#### Output Formats

| `-outfmt` | Format | Use |
| --- | --- | --- |
| 0 | Pairwise text | Human reading |
| 1–4 | Query-anchored and flat alignment layouts | Compact visual comparison |
| 5 | XML | Legacy parsers |
| 6 | Tabular | Scripting and pipelines |
| 7 | Tabular with comment lines | Tabular output with headers and query metadata |
| 10 | CSV | Spreadsheet import |
| 11 | BLAST archive (ASN.1) | Re-formatting later with `blast_formatter` without rerunning the search |
| 15 | JSON (single file) | Programmatic parsing |
| 17 | SAM | Alignment-style output for some uses |

The default tabular (format 6) columns are `qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore`. Additional columns include `qlen`, `slen`, `qcovs`, `qcovhsp`, `staxids`, `sscinames`, `stitle`, `sseq`, and `btop`. The `qcovs` field is query coverage per subject (all HSPs combined), whereas `qcovhsp` is coverage per HSP.

**Example**

An illustrative pairwise (format 0) alignment of two made-up peptides. The scores are computed from BLOSUM62 for this alignment (raw score 81, bit score about 35.8) and are shown for illustration only.



```
Query= query_peptide
Length=20

> subject_peptide
Length=20

 Score = 35.8 bits (81)
 Identities = 14/20 (70%), Positives = 19/20 (95%), Gaps = 0/20 (0%)

Query  1   MKTAYIAKQRQISFVKSHFS  20
           MK+AY+AKQR +SFV+SH+S
Sbjct  1   MKSAYLAKQRHVSFVRSHYS  20
```

The midline shows the residue itself for identities, a plus sign for positive-scoring (conservative) substitutions, and a space for other mismatches. Here 14 positions are identical, five are conservative (T/S, I/L, I/V, K/R, F/Y), and one (Q/H, score 0) is neither. Positives therefore number 19.

**Example**

Filtering tabular output by E-value and query coverage in Python (embedded data for illustration):

```python
import csv, io

raw = (
    "q1\tsp|P1\t92.5\t200\t15\t0\t1\t200\t5\t204\t1e-90\t310\n"
    "q1\tsp|P2\t38.0\t150\t90\t4\t30\t175\t10\t158\t2e-12\t60.1\n"
    "q1\tsp|P3\t28.5\t60\t40\t1\t100\t158\t3\t62\t0.8\t24.6\n"
    "q2\tsp|P4\t55.0\t120\t50\t2\t1\t120\t20\t139\t3e-35\t130\n"
)
qlen = {"q1": 250, "q2": 130}

for row in csv.reader(io.StringIO(raw), delimiter="\t"):
    q, s, pid, aln, mm, go, qs, qe, ss, se, ev, bits = row
    cov = (int(qe) - int(qs) + 1) / qlen[q]
    if float(ev) <= 1e-5 and cov >= 0.5:
        print(f"{q} {s} pident={float(pid):.1f} qcov={cov*100:.1f}% "
              f"evalue={float(ev):g} bits={float(bits):.1f}")
```

**Output**



```
q1 sp|P1 pident=92.5 qcov=80.0% evalue=1e-90 bits=310.0
q1 sp|P2 pident=38.0 qcov=58.4% evalue=2e-12 bits=60.1
q2 sp|P4 pident=55.0 qcov=92.3% evalue=3e-35 bits=130.0
```

The hit `sp|P3` is excluded because its E-value of 0.8 is far above the cutoff.

### The NCBI Web Interface

The web interface covers the same programs with a guided form.

1. Choose the program (Nucleotide BLAST, Protein BLAST, BLASTX, TBLASTN, or TBLASTX).
2. Enter a query as pasted FASTA, an accession, or an uploaded file. A query subrange can be selected.
3. Choose a database and optionally restrict by organism, exclude taxa, or limit to specific record types.
4. Choose the algorithm (for example megablast, discontiguous megablast, or blastn for nucleotide; blastp, PSI-BLAST, PHI-BLAST, or DELTA-BLAST for protein). Expand algorithm parameters to change the E-value threshold, maximum target sequences, word size, matrix, gap costs, filters, and compositional adjustment.
5. Submit. The server returns a request ID (RID), and results are held for a limited time.

Results are presented in several tabs:

- **Descriptions** gives a ranked table with *Max score* (the best HSP bit score), *Total score* (the sum of bit scores of HSPs on that subject), *Query cover*, *E value*, *Per. ident*, *Acc. Len*, and accession.
- **Graphic Summary** draws each hit as a bar along the query, coloured by bit score. The usual bins are under 40, 40–50, 50–80, 80–200, and 200 or more.
- **Alignments** shows each HSP in pairwise format with identities, positives, and gaps.
- **Taxonomy** and **Distance tree of results** summarize the organisms in the hit list and give a quick similarity tree. The tree is a convenience for exploring hits and is not a rigorous phylogenetic analysis.

For automated access, NCBI provides a URL-based API with submit, poll, and retrieve steps. NCBI asks users to respect rate limits (a modest request frequency and polling interval) and not to submit large batch jobs through the web service. Large or repeated searches should use a local installation or a cloud-based workflow such as ElasticBLAST.

### Interpreting Results

#### Reading the Evidence Together

| Quantity | What it tells you | Caveats |
| --- | --- | --- |
| E-value | Expected number of chance hits of that score or higher in a search of that size | Depends on database size and on the validity of the random model. Very small values (below about 1e-180) may be displayed as 0.0, so compare bit scores instead |
| Bit score | Scoring-system-independent measure of alignment quality | Compare only within one search, or between searches with the same database size convention |
| Query coverage | Fraction of the query covered by alignments to this subject | A high-scoring hit that covers only a small domain may not mean full-length homology |
| Percent identity | Fraction of identical aligned positions | Meaningful only together with alignment length. A 100% identical alignment of 12 residues is weak |
| Positives | Fraction of positions with a positive substitution score | Protein searches only |
| Gaps | Number of gap positions | Many gaps in a short alignment suggest a spurious or low-complexity hit |
| Alignment inspection | Whether the aligned region is biologically plausible | Check domain boundaries, repeats, and compositional bias |

#### Evidence for Homology

Significant similarity is strong evidence of shared ancestry, but percent identity alone is not. As rough heuristics for proteins, pairwise identity above about 30–35% over alignments of 100 or more residues usually indicates homology. The range of about 20–30% (the "twilight zone") may still contain real homologs but needs supporting evidence from profile searches, structure, or conserved motifs. These thresholds are length-dependent and vary with composition. Percent homology is not a valid measure, because sequences either are or are not homologous.

```mermaid
flowchart TD
    A["BLAST hit list"] --> B{"E-value small and bit score high?"}
    B -->|"No"| C["Weak or chance hit: try PSI-BLAST, HMM or structure-based search"]
    B -->|"Yes"| D{"Adequate query coverage?"}
    D -->|"No"| E["Partial or domain-level match: inspect domain architecture"]
    D -->|"Yes"| F{"Low complexity or compositional bias?"}
    F -->|"Yes"| G["Rerun with masking and compositional adjustment"]
    F -->|"No"| H["Inspect the alignment visually"]
    H --> I{"Consistent with biology?"}
    I -->|"Yes"| J["Accept as homolog and test orthology with reciprocal search or phylogeny"]
    I -->|"No"| K["Investigate repeats, contamination, or misannotation"]
```

#### Orthology and Reciprocal Best Hits

A reciprocal best hit (RBH) approach calls a pair of sequences orthologs candidates when each is the other's best hit in a reverse search. It is a heuristic. Gene duplication, gene loss, and incomplete assemblies can produce false pairs, and tree-based methods give stronger evidence.

**Example**

```python
def best_hits(rows):
    best = {}
    for q, s, bits in rows:
        if q not in best or bits > best[q][1]:
            best[q] = (s, bits)
    return {q: s for q, (s, _) in best.items()}

a_vs_b = [("a1", "b1", 300), ("a1", "b2", 120), ("a2", "b3", 210), ("a3", "b2", 90)]
b_vs_a = [("b1", "a1", 295), ("b2", "a3", 95), ("b2", "a1", 110),
          ("b3", "a4", 220), ("b3", "a2", 200)]

ab, ba = best_hits(a_vs_b), best_hits(b_vs_a)
rbh = sorted((q, s) for q, s in ab.items() if ba.get(s) == q)
print("A->B best:", ab)
print("B->A best:", ba)
print("RBH pairs:", rbh)
```

**Output**



```
A->B best: {'a1': 'b1', 'a2': 'b3', 'a3': 'b2'}
B->A best: {'b1': 'a1', 'b2': 'a1', 'b3': 'a4'}
RBH pairs: [('a1', 'b1')]
```

Only `a1` and `b1` choose each other. The pairs `a2`→`b3` and `a3`→`b2` fail the reciprocal test because the reverse search prefers another sequence, which suggests a duplication, a missing gene, or an annotation issue worth examining.

### Iterative, Profile-Based, and Specialised Searches

#### PSI-BLAST

Position-specific iterated BLAST builds a profile from the significant hits of one round and uses it as the query for the next. The profile replaces the fixed substitution matrix with column-specific scores:

$$M_{a,c}=\log_2\frac{q_{a,c}}{p_a}$$

where $q_{a,c}$ is the estimated frequency of residue $a$ in alignment column $c$ (after weighting and pseudocounts) and $p_a$ is its background frequency. Hits below an inclusion E-value threshold (default 0.002) enter the profile, and the search is repeated for a set number of rounds or until convergence. PSI-BLAST detects relationships invisible to a single BLASTP search, but a non-homologous sequence admitted in an early round can corrupt the profile and cause drift to unrelated families. Using a stricter inclusion threshold and inspecting the hits between rounds reduces this risk.

```bash
psiblast -query q.fa -db nr -num_iterations 3 -inclusion_ethresh 0.002 \
         -out_ascii_pssm q.pssm -out psi.out -outfmt 6
```

#### DELTA-BLAST, RPS-BLAST, and PHI-BLAST

- **DELTA-BLAST** first searches a database of conserved-domain profiles, builds a PSSM from the domain hits, and uses it to search a protein database. It is generally more sensitive than BLASTP for distant relationships.
- **RPS-BLAST** compares a query against a database of precomputed profiles such as the Conserved Domain Database. It reports domains, not close relatives. Custom profile databases are built with `makeprofiledb`.
- **PHI-BLAST** restricts hits to those containing a user-specified pattern (for example a motif) and then scores the alignment.

```bash
deltablast -query q.fa -db nr -rpsdb cdd_delta -evalue 1e-5 -outfmt 6
rpsblast   -query q.fa -db Cdd -evalue 0.01 -outfmt 6
```

#### Other NCBI-Associated Tools

| Tool | Purpose |
| --- | --- |
| Primer-BLAST | Designs primers with Primer3 and checks specificity against a database using BLAST |
| Magic-BLAST | Maps RNA-seq or genomic reads (including spliced alignments) using BLAST-style seeding and statistics |
| `bl2seq` / Align Two Sequences | Pairwise comparison of two sequences with BLAST statistics |
| VecScreen | Detects vector and adapter contamination in submitted sequences |
| SRA BLAST | Searches within sequencing read archives |
| ElasticBLAST | Distributes large BLAST jobs across cloud computing resources |
| `blast_formatter` | Reformats a saved BLAST archive (format 11) into any output format |

#### Alternatives for Specific Needs

BLAST is not always the best tool. Other options include:

- **DIAMOND** and **MMseqs2** for protein searches of very large query sets (metagenomes, whole proteomes), at a modest sensitivity cost.
- **HMMER** and **HH-suite** for profile HMM searches and very remote homology.
- **minimap2**, BWA-MEM2, and similar mappers for aligning sequencing reads to a reference genome.
- **Foldseek** and other structure-based tools when sequence similarity is undetectable but 3D structures are available.

### Performance and Scaling

| Technique | Effect | Trade-off |
| --- | --- | --- |
| `-num_threads N` | Parallelises the scan | Gains plateau, and memory use grows with threads |
| Use `blastp-fast` or higher word size | Fewer seeds, faster | Lower sensitivity for distant hits |
| Restrict by taxonomy or ID list | Searches a smaller subset | Needs taxonomy-aware databases or lists |
| Use smaller, curated databases (Swiss-Prot, RefSeq, clustered `nr`) | Faster, less redundant output | May miss homologs absent from the database |
| Split large query files | Run chunks in parallel on a cluster | Merge outputs, and E-values stay valid when `-dbsize` is fixed |
| Database in memory (file cache or memory mapping) | Avoids repeated disk reads | Needs enough RAM for the database |
| Set `-max_hsps 1` and a tight `-evalue` | Smaller output, faster post-processing | Loses secondary HSPs |
| Use DIAMOND or MMseqs2 | Much faster for millions of queries | Sensitivity and output details differ |
| ElasticBLAST on cloud | Scales to very large jobs | Requires cloud setup and cost management |

Multi-threading modes and exact options vary by version (see `-mt_mode` in the installed help). Benchmark on representative data before committing a large job.

### Applications

| Application | Recommended approach |
| --- | --- |
| Identify an unknown nucleotide sequence | MegaBLAST against `core_nt` or a curated reference set. Then BLASTN if no close match |
| Annotate a novel protein | BLASTP against Swiss-Prot or RefSeq, plus RPS-BLAST for domains. Escalate to PSI-BLAST or DELTA-BLAST for weak hits |
| Annotate transcripts or contigs | BLASTX against Swiss-Prot or `nr`. Keep one HSP per subject for summaries |
| Find a gene in an unannotated genome | TBLASTN with a protein from a related species, then refine boundaries with a spliced aligner or gene finder |
| Taxonomic identification of an amplicon | BLASTN against curated rRNA or ITS databases. Check coverage and identity, and use a phylogeny for species-level calls |
| Contamination screening | BLASTN with MegaBLAST against vector, adapter, and taxonomic databases (VecScreen, taxonomy-aware tools) |
| Primer or probe specificity | `blastn-short` or Primer-BLAST with a permissive E-value and no low-complexity filter |
| Candidate orthologs | Reciprocal BLAST, followed by orthology inference methods |
| Resistance, virulence, or toxin gene detection | BLASTN or BLASTP against curated databases with strict identity and coverage thresholds |
| Structural or functional inference | BLASTP against PDB (`pdbaa`) to find templates for modelling |

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| No hits for a sequence known to be related | Divergence beyond single-sequence sensitivity, too strict E-value, or masking | Use PSI-BLAST, DELTA-BLAST, or HMM search. Lower the word size or raise the E-value |
| Many hits dominated by repeats or low-complexity regions | Filtering disabled or compositional bias | Enable SEG or DUST, soft masking, and composition-based statistics |
| A convincing short match with a high E-value | Short queries have little statistical power under default parameters | Use `blastn-short` or `blastp-short`, and a high E-value cutoff with manual inspection |
| Top hit is a "hypothetical protein" or unrelated annotation | Annotation propagation or poorly characterised database entries | Prefer hits with experimental evidence or curated entries, and check several top hits |
| Top hit is the query itself or a near-copy | Self or sibling records in the database | Exclude the query accession or taxon with `-negative_taxids` or `-negative_seqidlist` |
| Different results between runs | Different database releases, versions, or parameters | Record the version, database date, and options. Pin them in pipelines |
| `-max_target_seqs 1` does not return the best hit | The option limits sequences before final sorting | Use a larger value and take the top hit by E-value or bit score after sorting |
| Only part of the query aligns | Domain-level similarity, or a chimeric or frameshifted sequence | Inspect coverage, run RPS-BLAST, and check assembly quality |
| Coverage appears to exceed 100% in custom scripts | Overlapping HSPs counted twice | Use `qcovs` or merge overlapping query intervals |
| Off-by-one errors when using coordinates | Tabular output is 1-based and inclusive, and other formats use different conventions | Convert explicitly and test with a known feature |
| Reverse-strand matches missing | Strand restriction set | Search both strands unless `-strand` was specified |
| Translated search gives odd results | Wrong genetic code | Set `-query_gencode` or `-db_gencode` for the organism or organelle |
| Search is very slow | Large database, low threshold, many threads competing, or disk-bound | Use a smaller database or taxonomy filter, increase word size, and cache the database |

Several conceptual limits also apply:

- BLAST is heuristic, so it may miss true homologs and does not guarantee the optimal alignment.
- The E-value is computed for one query against the database. Running many queries increases the chance of at least one chance hit overall.
- Statistical significance does not establish biological significance. Similarity can arise from low complexity, shared domains in unrelated multidomain proteins, or contamination.
- Database errors (contaminated or misannotated records) propagate to BLAST-based annotation.
- Percent identity depends on alignment length and the denominator used, so always report it with query coverage.

### Emerging Directions

- **Cloud and clustered databases:** reduced-redundancy databases (clustered `nr`, `core_nt`) and cloud-scaled execution (ElasticBLAST) aim to keep searches fast as sequence archives grow.
- **Taxonomy-aware searching:** version 5 databases make taxon-restricted and taxon-excluded searches routine.
- **Structure-aware and embedding-based search:** predicted protein structures and protein language model embeddings are being combined with sequence search to detect homology invisible to BLAST. [Inference] These methods are more likely to complement BLAST than replace it for routine annotation, and their reliability for borderline homologs across all protein families is still being benchmarked.
- **Faster alternatives for very large datasets:** DIAMOND and MMseqs2 handle metagenome-scale protein searches, while BLAST remains the reference for statistics, annotation, and web-based use.

**Key Points**

- BLAST's speed comes from seeds (word hits, two-hit trigger) and bounded extension (X-drop, banded gapped alignment), not from computing the full dynamic-programming matrix.
- Select the program, task, database, and scoring to match the query type and expected divergence. Use `-short` tasks for peptides and primers and MegaBLAST for near-identical nucleotide matches.
- The E-value $E=K\,m\,n\,e^{-\lambda S}$ scales linearly with database size, and the bit score $S'=(\lambda S-\ln K)/\ln 2$ is comparable across scoring systems.
- Judge hits by E-value, bit score, query coverage, percent identity, and alignment inspection together. Homology is inferred and is never a percentage.
- Use masking and compositional adjustment to suppress false positives from low-complexity and biased sequences.
- Use PSI-BLAST, DELTA-BLAST, RPS-BLAST, or HMM-based tools for remote homologs and domain annotation.
- Record BLAST version, database release, and all non-default parameters, and prefer tabular or JSON output for scripting.

**Conclusion**

BLAST turns a sequence into a ranked, statistically assessed list of related sequences by combining word-based seeding, X-drop extension, gapped alignment, and extreme-value statistics. Reliable use depends on matching the program and parameters to the question, choosing an appropriate and well-documented database, reading E-values together with coverage and identity, and inspecting alignments for low-complexity, domain-level, or contamination artefacts. Profile-based variants and complementary tools extend the reach of BLAST to remote homologs and to very large datasets, while reproducibility practices keep results comparable across time.

**Related Topics**

- Sequence alignment algorithms (Needleman–Wunsch, Smith–Waterman, affine gaps)
- Substitution matrices (PAM, BLOSUM) and scoring theory
- Karlin–Altschul statistics and extreme-value distributions
- Profile hidden Markov models and HMMER
- PSI-BLAST, DELTA-BLAST, and conserved domain databases
- Multiple sequence alignment and phylogenetic inference
- Orthology inference and comparative genomics
- Read mapping and spliced alignment of RNA-seq data
- Large-scale sequence search with DIAMOND and MMseqs2
- Biological sequence databases (GenBank, RefSeq, UniProt, PDB)
- Sequence file formats (FASTA, tabular BLAST, XML, JSON, SAM)
- Gene prediction and genome annotation
- Metagenomics and taxonomic classification
- Protein structure prediction and structure-based homology search