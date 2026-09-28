## BLAST and Homology Searching


### Overview

BLAST (Basic Local Alignment Search Tool) is the most widely used heuristic algorithm for finding regions of local similarity between a query sequence and a database of sequences. Homology searching — inferring shared ancestry between sequences based on similarity — underlies functional annotation, evolutionary analysis, and comparative genomics across bioinformatics.

### Homology vs. Similarity

**Key Points**

- **Homology** is a binary, qualitative claim: two sequences either share a common evolutionary ancestor or they do not.
- **Similarity** is a quantitative, measurable property (percent identity, alignment score) that serves as *evidence* for homology but is not itself homology.
- High similarity over a sufficient alignment length is strong evidence of homology; short or weak matches can arise by chance and do not establish it.
- **Orthologs**: homologous sequences separated by a speciation event (typically conserve function across species).
- **Paralogs**: homologous sequences separated by a gene duplication event (may diverge in function within a species).

### BLAST Algorithm Stages

#### 1. Seeding

The query sequence is decomposed into overlapping words of fixed length $w$ (default $w=11$ for BLASTN, $w=3$ for BLASTP). Each word, along with high-scoring neighboring words (for protein searches, determined via the substitution matrix), is used to scan the database index for exact matches ("hits").

#### 2. Ungapped Extension

Each seed hit is extended in both directions without allowing gaps, accumulating a running score. Extension halts when the score drops more than a threshold (X) below the best score observed so far along that extension (the "X-drop" heuristic), avoiding wasted computation on non-promising extensions.

#### 3. Gapped Extension

Hits surviving ungapped extension above a threshold trigger a full gapped dynamic-programming alignment (Smith-Waterman-like, restricted to a band around the seed) to refine the alignment and allow insertions/deletions.

#### 4. Statistical Evaluation

Each resulting High-scoring Segment Pair (HSP) is assigned a raw score $S$, converted to a normalized bit score, and an E-value.

$$E = K m n \, e^{-\lambda S}$$

- $m$, $n$: effective lengths of the query and database
- $\lambda$, $K$: Karlin-Altschul statistical parameters dependent on the scoring matrix and gap penalties
- Lower E-value indicates a match less likely to have arisen by chance; E-values near or above 1 suggest the hit may be spurious. [Inference: appropriate E-value thresholds are search- and database-size-dependent, with common conventions such as E < 0.001 or E < 1e-5 used for confident homology calls in many practical workflows]

### BLAST Search Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
<text x="450" y="20" font-size="16" text-anchor="middle" font-weight="bold">BLAST Search Stages (svg_diagram)</text>
<rect x="20" y="60" width="140" height="55" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="90" font-size="11" text-anchor="middle">Query Sequence</text>
<rect x="200" y="60" width="140" height="55" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="270" y="82" font-size="11" text-anchor="middle">Word Seeding</text>
<text x="270" y="98" font-size="10" text-anchor="middle">(w=11 or w=3)</text>
<rect x="380" y="60" width="150" height="55" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="455" y="82" font-size="11" text-anchor="middle">Ungapped</text>
<text x="455" y="98" font-size="10" text-anchor="middle">Extension (X-drop)</text>
<rect x="570" y="60" width="150" height="55" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="645" y="82" font-size="11" text-anchor="middle">Gapped</text>
<text x="645" y="98" font-size="10" text-anchor="middle">Extension</text>
<rect x="760" y="60" width="120" height="55" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="820" y="82" font-size="11" text-anchor="middle">E-value</text>
<text x="820" y="98" font-size="10" text-anchor="middle">Statistics</text>
<line x1="160" y1="87" x2="198" y2="87" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="340" y1="87" x2="378" y2="87" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="530" y1="87" x2="568" y2="87" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="720" y1="87" x2="758" y2="87" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<rect x="200" y="180" width="480" height="90" rx="6" fill="#f9fafb" stroke="#999" />
<text x="440" y="200" font-size="11" text-anchor="middle" font-weight="bold">Database Index (pre-built hash table of k-mers)</text>
<text x="440" y="220" font-size="10" text-anchor="middle">Exact seed matches looked up in O(1) via hashing</text>
<text x="440" y="238" font-size="10" text-anchor="middle">rather than scanning every database sequence linearly</text>
<line x1="270" y1="115" x2="300" y2="180" stroke="#888" stroke-width="1.5" stroke-dasharray="3,2" marker-end="url(#arrow3)" />
</svg>

### BLAST Program Variants

| Program | Query Type | Database Type | Use Case |
| --- | --- | --- | --- |
| BLASTN | Nucleotide | Nucleotide | DNA vs. DNA search |
| BLASTP | Protein | Protein | Protein vs. protein search |
| BLASTX | Nucleotide (translated, 6 frames) | Protein | Find protein-coding regions in unannotated DNA |
| TBLASTN | Protein | Nucleotide (translated, 6 frames) | Find a protein homolog in a genome/EST database |
| TBLASTX | Nucleotide (translated) | Nucleotide (translated) | Compare unannotated genomic regions across species |
| PSI-BLAST | Protein (iterative, profile-based) | Protein | Detect distant homologs via position-specific scoring matrix |

#### PSI-BLAST (Position-Specific Iterated BLAST)

PSI-BLAST performs an initial BLASTP search, then constructs a position-specific scoring matrix (PSSM) from the resulting hits, which is used to re-search the database. This process iterates, progressively sensitizing the search to detect increasingly divergent homologs that a single-pass BLASTP would miss, at the cost of increased runtime and risk of profile corruption from false-positive hits included in early iterations.

### Interpreting BLAST Output

**Key Points**

- **Percent identity**: proportion of exactly matching residues within the aligned region; a coarse measure that must be interpreted alongside alignment length and coverage.
- **Query coverage**: proportion of the query sequence included in the alignment; low coverage with high identity may indicate only a shared domain rather than full-length homology.
- **Bit score**: normalized score independent of the specific scoring matrix and database size, allowing comparison of hits across different searches.
- **E-value**: dependent on both alignment score and database size; the same alignment will yield a lower (more significant) E-value against a smaller database.
- The "twilight zone" of sequence identity (roughly 20-35% for proteins) is where similarity is not necessarily reliable evidence of homology on its own, and structural or functional corroboration is often needed. [Inference: threshold boundaries for the twilight zone vary across the literature and depend on alignment length]

### Command-Line BLAST+ Usage

```bash
# Build a local BLAST database from a FASTA file
makeblastdb -in proteins.fasta -dbtype prot -out my_protein_db

# Run a protein BLAST search
blastp -query query.fasta -db my_protein_db \
       -evalue 1e-5 -outfmt 6 -out results.tsv \
       -num_threads 4

# Tabular output format 6 columns:
# qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore
```

### Programmatic BLAST via NCBI Web Service (Biopython)

```python
from Bio.Blast import NCBIWWW, NCBIXML

result_handle = NCBIWWW.qblast("blastn", "nt", sequence="ATGGCTAGCTAGCATCG...")
blast_records = NCBIXML.parse(result_handle)

for record in blast_records:
    for alignment in record.alignments:
        for hsp in alignment.hsps:
            if hsp.expect < 1e-10:
                print(f"{alignment.title[:60]} | E={hsp.expect} | identity={hsp.identities}/{hsp.align_length}")
```

### Homology-Based Functional Annotation Workflow

```mermaid
flowchart TD
    A[Unannotated Query Sequence] --> B[BLAST vs. curated database]
    B --> C{Significant hit found?}
    C -->|Yes, high identity/coverage| D[Transfer annotation from homolog]
    C -->|Yes, low identity 20-35%| E[Corroborate with structure/domain search]
    C -->|No significant hit| F[Flag as novel/orphan sequence]
    E --> G[HMMER/Pfam domain scan]
    G --> H{Conserved domain found?}
    H -->|Yes| D
    H -->|No| F
```

### Complementary and Alternative Homology Tools

- **HMMER/Pfam**: profile Hidden Markov Model-based search, generally more sensitive than BLAST for detecting remote homology via conserved domain families.
- **DIAMOND**: BLAST-compatible protein aligner optimized for large-scale metagenomic/proteomic datasets, offering substantially faster throughput than BLASTP on large databases.
- **HHblits/HHsearch**: profile-profile comparison methods for very remote homology detection, used heavily in protein structure prediction pipelines.
- **Foldseek**: structure-based homology search, useful when sequence similarity has degraded below detectable levels but structural fold is conserved.

### Practical Considerations

**Key Points**

- Increasing word size speeds up search but reduces sensitivity to divergent sequences.
- Filtering low-complexity regions (e.g., with DUST or SEG filters) prevents spurious hits driven by repetitive, non-informative sequence.
- For genome-scale or metagenomic searches, DIAMOND or MMseqs2 are typically preferred over classic BLAST+ due to substantially lower runtime.
- E-value thresholds should be adjusted relative to database size; a fixed threshold appropriate for a small custom database may be too permissive against a database as large as the full NR (non-redundant) protein database.

**Related Topics**

- Hidden Markov Models and profile-based domain search (HMMER, Pfam, InterPro)
- Multiple sequence alignment for profile/PSSM construction
- Orthology inference tools (OrthoFinder, OrthoDB)
- Protein structure prediction and structural homology (AlphaFold, Foldseek)
- Karlin-Altschul statistics for local alignment significance
- Metagenomic sequence classification pipelines