## Gene Prediction


### Overview

**Gene prediction** (also called gene finding or genome annotation at the structural level) is the computational identification of the locations and structures of functional elements in genomic DNA. These elements are primarily protein-coding genes, but also include non-coding RNA genes, regulatory regions, and splice sites. The output is typically a set of coordinates describing each gene model: the start codon, exons, introns, splice junctions, untranslated regions (UTRs), and the stop codon.

Gene prediction is a core step in genome annotation. A sequenced genome is only a string of nucleotides until genes are located within it, so almost all downstream analyses (functional annotation, comparative genomics, proteomics, transcriptomics, variant interpretation) depend on the quality of the predicted gene set.

**Key Points**

- Prokaryotic gene prediction is comparatively easy because genes are dense, contiguous open reading frames (ORFs) with few or no introns.
- Eukaryotic gene prediction is harder because of introns, alternative splicing, low coding density, long intergenic regions, pseudogenes, and repeats.
- Methods fall into three families: **ab initio** (intrinsic signals), **evidence-based** (homology and transcript data), and **combiner/hybrid** approaches.
- Modern pipelines integrate RNA-seq, protein alignments, and ab initio models, and increasingly use deep learning.
- Predictions are hypotheses and should be validated against experimental evidence and benchmarks.

### Biological Basis

#### The Central Dogma as a Signal-Detection Problem

A protein-coding gene produces a transcript whose coding portion obeys the genetic code. Gene finders exploit two kinds of information:

- **Signal sensors** detect short, specific motifs that mark gene structure boundaries: promoters, transcription start sites, start codons (ATG), splice donor (GT) and acceptor (AG) sites, branch points, polypyrimidine tracts, stop codons (TAA, TAG, TGA), and polyadenylation signals.
- **Content sensors** detect statistical properties of longer regions, such as codon usage bias, hexamer frequencies, and periodicity that distinguish coding from non-coding DNA.

#### Open Reading Frames

An **ORF** is a stretch of codons beginning with a start codon and ending with a stop codon, with no in-frame stop between them. A DNA sequence has six reading frames (three per strand). The expected length of a random ORF is short, because three of the 64 codons are stops, so the probability that a given codon is a stop under uniform base composition is $3/64$. The expected number of codons before a stop is therefore about:

$$E[L]=\frac{64}{3}\approx 21$$

Long ORFs are therefore unlikely to arise by chance, which makes ORF length a strong first-pass coding signal in prokaryotes. The probability that a random sequence has no stop codon over $n$ consecutive codons is approximately:

$$P(\text{no stop in } n \text{ codons})=\left(\frac{61}{64}\right)^{n}$$

For example, a 300-codon ORF has probability $(61/64)^{300}\approx 6\times10^{-7}$ under a uniform composition model. Actual genomes with skewed GC content differ, so this is only an illustration.

#### Coding Statistics

Coding sequences show a three-base periodicity and compositional biases:

- **Codon usage bias**: synonymous codons are used at unequal frequencies, and the bias is species specific.
- **GC3 skew**: GC content at the third codon position often differs strongly from positions 1 and 2, especially in GC-rich or AT-rich genomes.
- **Hexamer (dicodon) frequencies**: the log-likelihood ratio of a hexamer in coding versus non-coding frames is a classic discriminator.
- **Periodicity-3 signal**: Fourier analysis of a coding region shows a peak at frequency $1/3$.

A typical coding potential score for a window uses a log-odds sum over hexamers:

$$S_{\text{cod}}=\sum_{i}\log\frac{P_{\text{coding}}(h_i)}{P_{\text{noncoding}}(h_i)}$$

Here $h_i$ is the hexamer at position $i$. Positive scores favor coding.

### Prokaryotic vs. Eukaryotic Gene Finding

| Feature | Prokaryotes (bacteria, archaea) | Eukaryotes |
| --- | --- | --- |
| Coding density | High, often 85–90% of the genome | Low and variable; about 1–2% in humans |
| Introns | Rare or absent | Common in most lineages; multiple per gene |
| Gene structure | Contiguous ORF, often in operons | Multi-exon, with UTRs and alternative isoforms |
| Start signals | Shine-Dalgarno (ribosome binding site) | Kozak consensus context |
| Terminators | Rho-independent hairpins, Rho-dependent | Polyadenylation signals, cleavage sites |
| Main difficulty | Start-site choice, overlapping genes, short genes | Splice-site recognition, exon/intron boundaries, alternative splicing, pseudogenes, repeats |
| Typical tools | Prodigal, GeneMarkS-2, Glimmer, Prokka, PGAP | AUGUSTUS, BRAKER, MAKER, GeneMark-ES/ET, Funannotate, GeMoMa |

### Approaches to Gene Prediction

#### 1. Ab Initio (Intrinsic) Prediction

Ab initio methods use only the genomic sequence plus a species-specific statistical model trained on known genes. They need no external evidence.

**Hidden Markov Models (HMMs).** The genome is modeled as a sequence generated by a hidden state path through states such as intergenic, start codon, exon, intron, and stop codon. The prediction is the most probable state path given the sequence, found by the **Viterbi algorithm**:

$$\hat{\pi}=\arg\max_{\pi}P(\pi,x\mid\theta)$$

Here $x$ is the observed DNA sequence, $\pi$ is a state path, and $\theta$ the model parameters.

The Viterbi recursion is:

$$V_k(i)=e_k(x_i)\max_{j}\bigl[V_j(i-1)\,a_{jk}\bigr]$$

Here $e_k(x_i)$ is the emission probability of symbol $x_i$ in state $k$, and $a_{jk}$ is the transition probability from state $j$ to state $k$. The posterior probability that a given position belongs to a state is obtained by the **forward-backward algorithm**.

**Generalized HMMs (GHMMs).** A standard HMM emits one symbol per state visit, which forces geometric length distributions. A GHMM lets each state emit a variable-length segment with an explicit duration distribution $P(d)$. This is better suited to exons and introns, whose length distributions are not geometric. GENSCAN, GeneMark.hmm, and AUGUSTUS use this idea.

**Interpolated Markov Models (IMMs).** Glimmer uses IMMs, which combine Markov models of different orders (up to about order 8) and weight them by the amount of training data available for each context. This lets the model use long contexts when data are sufficient and fall back to shorter contexts otherwise.

**Other statistical and machine-learning models.** Conditional random fields (CRFs), as used in CONTRAST and Conrad, relax the generative assumptions of HMMs and allow overlapping, correlated features. Support vector machines and neural networks have been used for signal sensors such as splice sites. Deep-learning gene finders such as Helixer use neural networks trained across many genomes to predict gene structure directly from sequence.

#### 2. Evidence-Based (Extrinsic) Prediction

These methods align external evidence to the genome and infer gene structure from alignments.

- **Transcript evidence**: ESTs, full-length cDNAs, long-read isoform sequencing (PacBio Iso-Seq, Oxford Nanopore), and short-read RNA-seq. RNA-seq reads aligned across introns (spliced alignments) directly show exon–intron structure.
- **Protein homology**: known proteins from related species are aligned to the genome with spliced aligners.
- **Comparative genomics**: conservation between related genomes (for example, phyloCSF, a codon substitution-based score) distinguishes coding from non-coding regions.

| Evidence type | Typical tools | Strengths | Limitations |
| --- | --- | --- | --- |
| Short-read RNA-seq | HISAT2, STAR, StringTie, Trinity (genome-guided) | Tissue and condition specific, quantifiable | Only genes expressed in the sampled conditions; isoform assembly is ambiguous |
| Long-read RNA | minimap2, TAMA, IsoSeq, FLAIR | Full-length isoforms | Cost, error rate (platform dependent) |
| Protein alignment | miniprot, GenomeThreader, Exonerate, GeMoMa | Detects conserved genes without expression data | Biased toward conserved genes; fails for lineage-specific genes |
| Cross-species conservation | phyloCSF, TOGA, Comparative Annotation Toolkit | Powerful for conserved genes | Needs multiple aligned genomes |

#### 3. Hybrid and Combiner Approaches

Hybrid pipelines run ab initio predictors with evidence "hints" and then reconcile the results.

- **AUGUSTUS with hints**: evidence is converted into constraints or bonus scores for exon, intron, and gene features in the GHMM.
- **BRAKER**: automates training of GeneMark-ES/ET/EP and AUGUSTUS with RNA-seq and/or protein evidence. BRAKER3 combines both evidence types.
- **MAKER**: runs multiple ab initio predictors and evidence alignments and reconciles them into annotation edit distance (AED)-scored models.
- **EVidenceModeler (EVM)**: combines weighted evidence from several sources into consensus gene models.
- **PASA**: refines models using transcript alignment, adds UTRs, and models alternative splicing.
- **Funannotate**: a fungal-oriented pipeline integrating training, prediction, and functional annotation.
- **GeMoMa**: homology-based prediction using reference annotations and optionally RNA-seq.
- **Comparative Annotation Toolkit (CAT)**: projects annotation across whole-genome alignments.

```mermaid
flowchart TD
    A["Assembled genome"] --> B["Repeat identification and masking (RepeatModeler, RepeatMasker)"]
    B --> C["Masked genome"]
    C --> D["Ab initio prediction (AUGUSTUS, GeneMark)"]
    C --> E["Transcript evidence: RNA-seq alignment (STAR, HISAT2) and assembly"]
    C --> F["Protein evidence: homology alignment (miniprot, GeMoMa)"]
    E --> G["Evidence hints"]
    F --> G
    G --> D
    D --> H["Consensus integration (EVM, MAKER, BRAKER)"]
    E --> H
    F --> H
    H --> I["UTR addition and isoform refinement (PASA)"]
    I --> J["Quality assessment (BUSCO, AED, OMArk)"]
    J --> K["Functional annotation (InterProScan, eggNOG-mapper, BLAST)"]
    K --> L["Final annotation (GFF3 and protein FASTA)"]
```

### Prokaryotic Gene Prediction in Detail

Prokaryotic genomes are dense, and genes lack introns, so the problem reduces to selecting the correct ORFs and start codons.

**Prodigal** (Prokaryotic Dynamic Programming Gene-finding Algorithm) works as follows:

1. Scans all six frames for ORFs.
2. Builds a training profile of the genome in an unsupervised way, learning GC frame plot bias, start-codon usage, and ribosome binding site (RBS) motifs.
3. Scores each potential gene using coding potential, start-site signals, and gene length.
4. Uses dynamic programming to select the highest-scoring consistent set of genes, allowing limited overlaps.

Prodigal has a metagenomic mode (`-p meta`) that uses pre-trained models for short or mixed sequences.

**GeneMarkS-2** self-trains a heuristic or HMM-based model and handles atypical genes, such as horizontally transferred or highly expressed genes, with a separate "atypical" model. **Glimmer3** uses IMMs and a separate start-site model.

**Key difficulties in prokaryotes**

- **Start-codon ambiguity**: alternative start codons (GTG, TTG) and multiple in-frame ATGs make the true N-terminus uncertain.
- **Short genes**: small ORFs (below roughly 100 codons) are hard to distinguish from random ORFs.
- **Overlapping genes** and operon structure.
- **Pseudogenes and frameshifts**: sequencing errors or degraded genes disrupt ORFs.
- **Atypical genes**: horizontally acquired genes may have unusual composition.
- **Non-standard genetic codes**: for example, *Mycoplasma* uses UGA as tryptophan (genetic code 4).

### Eukaryotic Gene Structure Modeling

A eukaryotic gene model includes:

- 5′ UTR
- Initial exon (containing the start codon)
- Internal exons
- Introns, with canonical boundaries GT…AG (about 99% of introns), and rarer GC–AG and AT–AC (U12-type) introns
- Terminal exon (containing the stop codon)
- 3′ UTR with a polyadenylation signal

Exons carry a **phase** (0, 1, or 2) that records how many bases of an incomplete codon sit at the exon boundary. The phase of consecutive exons must be consistent so that the spliced ORF remains in frame. GHMMs enforce this explicitly with separate intron states for each phase.

**Example**

A simplified GHMM state graph for a forward-strand gene (reverse-strand states mirror it):

```mermaid
stateDiagram-v2
    [*] --> Intergenic
    Intergenic --> Promoter_5UTR
    Promoter_5UTR --> StartCodon
    StartCodon --> InitialExon
    InitialExon --> Intron_phase0
    InitialExon --> Intron_phase1
    InitialExon --> Intron_phase2
    Intron_phase0 --> InternalExon
    Intron_phase1 --> InternalExon
    Intron_phase2 --> InternalExon
    InternalExon --> Intron_phase0
    InternalExon --> Intron_phase1
    InternalExon --> Intron_phase2
    InternalExon --> TerminalExon
    InitialExon --> TerminalExon
    TerminalExon --> StopCodon
    StopCodon --> UTR3_PolyA
    UTR3_PolyA --> Intergenic
    Intergenic --> [*]
```

**Challenges specific to eukaryotes**

- **Weak splice signals**: GT and AG are extremely common in non-functional contexts. Flanking motifs and exon enhancers/silencers contribute to specificity.
- **Alternative splicing**: a single locus can generate many isoforms, and ab initio predictors usually emit one best model unless extended or guided by evidence.
- **Small exons and long introns**: short exons are easily missed.
- **Gene structure variation across clades**: intron density, GC content, and gene length vary widely, so species-specific training matters.
- **Repeats and transposable elements**: unmasked repeats generate false gene predictions and fragmented models. Soft-masking the genome is standard practice.
- **Pseudogenes and gene families**: duplicates complicate homology evidence.
- **Assembly quality**: fragmented assemblies break genes across contigs, and misassemblies introduce frameshifts.
- **Overlapping and nested genes**, and bidirectional promoters.
- **UTR prediction**: poorly constrained by sequence, so it depends heavily on RNA evidence.

### Non-Coding Gene Prediction

Non-protein-coding genes lack ORFs and require different strategies.

| Class | Methods | Tools |
| --- | --- | --- |
| tRNA | Cloverleaf secondary structure and conserved motifs, covariance models | tRNAscan-SE |
| rRNA | Sequence conservation, HMMs | Barrnap, RNAmmer |
| Other structured ncRNAs (snRNA, snoRNA, riboswitches, miRNA precursors) | Covariance models (profile stochastic context-free grammars) built from Rfam alignments | Infernal (`cmscan`, `cmsearch`) |
| miRNA | Hairpin folding energy, conservation, small RNA-seq evidence | miRDeep2, miRBase annotation |
| lncRNA | Transcript assembly, low coding potential, conservation | StringTie plus CPC2, CPAT, PLEK |
| CRISPR arrays | Repeat-spacer pattern detection | CRISPRCasFinder, MinCED |

Covariance models extend profile HMMs by modeling base-pair covariation, which captures conserved RNA secondary structure rather than just sequence.

### Key Algorithms in Detail

#### Viterbi Decoding (Python)

**Example**

A minimal toy gene finder with three states (Intergenic, Coding, Stop-free simplification) illustrates the Viterbi algorithm. The emission and transition values below are illustrative and not trained on real data.

```python
import math

states = ["Intergenic", "Coding"]
start_p = {"Intergenic": 0.9, "Coding": 0.1}
trans_p = {
    "Intergenic": {"Intergenic": 0.95, "Coding": 0.05},
    "Coding":     {"Intergenic": 0.10, "Coding": 0.90},
}
# Illustrative emission probabilities (GC-rich coding vs AT-rich intergenic)
emit_p = {
    "Intergenic": {"A": 0.30, "C": 0.20, "G": 0.20, "T": 0.30},
    "Coding":     {"A": 0.20, "C": 0.30, "G": 0.30, "T": 0.20},
}

def viterbi(seq):
    V = [{}]
    back = [{}]
    for s in states:
        V[0][s] = math.log(start_p[s]) + math.log(emit_p[s][seq[0]])
        back[0][s] = None
    for i in range(1, len(seq)):
        V.append({})
        back.append({})
        for s in states:
            best_prev, best_score = None, -math.inf
            for p in states:
                score = V[i - 1][p] + math.log(trans_p[p][s])
                if score > best_score:
                    best_prev, best_score = p, score
            V[i][s] = best_score + math.log(emit_p[s][seq[i]])
            back[i][s] = best_prev
    last = max(states, key=lambda s: V[-1][s])
    path = [last]
    for i in range(len(seq) - 1, 0, -1):
        last = back[i][last]
        path.append(last)
    return path[::-1]

seq = "ATATATGCGCGCGGCCGCGCATATAT"
path = viterbi(seq)
print("".join("C" if s == "Coding" else "." for s in path))
print(seq)
```

**Output**

The exact output depends on the numeric parameters. With these values, the central GC-rich stretch is expected to be labeled `C` (coding) and the flanking AT-rich stretches `.` (intergenic), though the precise boundaries may vary.

#### ORF Finder (Python)

```python
import re

CODON_STOPS = {"TAA", "TAG", "TGA"}

def reverse_complement(s):
    comp = str.maketrans("ACGTacgt", "TGCAtgca")
    return s.translate(comp)[::-1]

def find_orfs(seq, min_codons=30):
    seq = seq.upper()
    orfs = []
    for strand, s in (("+", seq), ("-", reverse_complement(seq))):
        for frame in range(3):
            i = frame
            while i + 3 <= len(s):
                if s[i:i + 3] == "ATG":
                    j = i
                    while j + 3 <= len(s) and s[j:j + 3] not in CODON_STOPS:
                        j += 3
                    if j + 3 <= len(s) and (j - i) // 3 >= min_codons:
                        orfs.append((strand, frame, i, j + 3, (j - i) // 3))
                    i = j + 3
                else:
                    i += 3
    return orfs

# Coordinates for the '-' strand refer to the reverse-complemented sequence.
for orf in find_orfs("ATG" + "GCT" * 40 + "TAA", min_codons=30):
    print(orf)
```

**Output**



```
('+', 0, 0, 126, 41)
```

The single ORF starts at position 0 on the forward strand in frame 0, ends at 126 (exclusive, covering the stop codon), and contains 41 codons before the stop (1 start plus 40 alanine codons).

### Practical Command-Line Workflows

Command-line options may vary across tool versions. Consult each tool's documentation for the installed version.

#### Prokaryotes (Prodigal)

```bash
# Standard single-genome mode
prodigal -i genome.fna -a proteins.faa -d genes.fna -f gff -o genes.gff

# Metagenomic or short contigs
prodigal -i contigs.fna -a proteins.faa -p meta -f gff -o genes.gff

# Complete annotation pipeline
prokka --outdir prokka_out --prefix sample genome.fna
```

#### Eukaryotes

```bash
# 1. Mask repeats
BuildDatabase -name mydb genome.fa
RepeatModeler -database mydb -threads 8
RepeatMasker -lib mydb-families.fa -xsmall -pa 8 genome.fa

# 2. Align RNA-seq
hisat2-build genome.fa.masked genome_idx
hisat2 -x genome_idx -1 R1.fq.gz -2 R2.fq.gz --dta -p 8 | samtools sort -o rnaseq.bam

# 3. Run BRAKER with RNA-seq evidence (options may vary by version)
braker.pl --genome=genome.fa.masked --bam=rnaseq.bam --species=my_species --threads=8

# 4. Ab initio only with a pretrained species model
augustus --species=human genome.fa.masked --gff3=on > augustus.gff3
```

#### Non-Coding Genes

```bash
tRNAscan-SE -o trna.out -f trna.ss -m trna.stats genome.fa
cmscan --cut_ga --rfam --nohmmonly --tblout rfam.tbl --fmt 2 Rfam.cm genome.fa > rfam.out
```

### Genome Annotation Formats

| Format | Purpose | Notes |
| --- | --- | --- |
| GFF3 | Standard feature annotation | Nine tab-separated columns with hierarchical `ID` and `Parent` attributes (gene, mRNA, exon, CDS) |
| GTF (GFF2) | Gene models, widely used for RNA-seq tools | Uses `gene_id` and `transcript_id` attributes |
| BED / BED12 | Simple intervals and block structures | BED12 encodes exon blocks |
| GenBank / EMBL | Annotated flat files | Includes sequence plus feature table |
| FASTA | Predicted protein and CDS sequences | Output of most predictors |

**Example**

A minimal GFF3 gene model for a two-exon gene on the forward strand (columns are tab-separated):



```
##gff-version 3
chr1	AUGUSTUS	gene	1000	2500	.	+	.	ID=g1
chr1	AUGUSTUS	mRNA	1000	2500	.	+	.	ID=g1.t1;Parent=g1
chr1	AUGUSTUS	exon	1000	1400	.	+	.	ID=g1.t1.exon1;Parent=g1.t1
chr1	AUGUSTUS	CDS	1000	1400	.	+	0	ID=g1.t1.cds1;Parent=g1.t1
chr1	AUGUSTUS	exon	2000	2500	.	+	.	ID=g1.t1.exon2;Parent=g1.t1
chr1	AUGUSTUS	CDS	2000	2500	.	+	1	ID=g1.t1.cds2;Parent=g1.t1
```

Here the CDS phase column records the number of bases to remove from the start of a CDS feature to reach the first complete codon. For the first CDS (1,401 − 1000 = 401 bases) the phase is 0 by convention for the first coding feature. For the second CDS, the previous CDS contributes 401 bases, and $401 \bmod 3 = 2$, so one base is needed to complete a codon, and the next codon begins after skipping $(3-2)\bmod 3=1$ base, giving phase 1.

### Accuracy Measures

Gene prediction accuracy is evaluated at several levels (nucleotide, exon, gene) against a trusted reference annotation.

- **TP** (true positive): predicted feature matches a reference feature.
- **FP** (false positive): predicted feature has no match.
- **FN** (false negative): reference feature is missed.

$$\text{Sensitivity}=\frac{TP}{TP+FN}\qquad \text{Specificity}=\frac{TP}{TP+FP}$$

In gene-finding literature, "specificity" is commonly defined as TP/(TP+FP), which is equivalent to what is called precision or positive predictive value elsewhere. This differs from the classical statistical definition, so the convention should be stated explicitly when reporting results.

$$F_1=\frac{2\cdot \text{Precision}\cdot \text{Sensitivity}}{\text{Precision}+\text{Sensitivity}}$$

The **Matthews correlation coefficient** gives a balanced nucleotide-level summary:

$$MCC=\frac{TP\cdot TN-FP\cdot FN}{\sqrt{(TP+FP)(TP+FN)(TN+FP)(TN+FN)}}$$

| Level | What is compared | Strictness |
| --- | --- | --- |
| Nucleotide | Each base labeled coding or non-coding | Least strict |
| Exon | Both exon boundaries must match exactly | Moderate |
| Transcript or gene | Entire gene structure (all exons) matches | Most strict |

Exon-level and gene-level accuracy are much lower than nucleotide-level accuracy for typical eukaryotic ab initio predictions, because one incorrect boundary invalidates the whole feature.

**Annotation Edit Distance (AED)**, used by MAKER, is a per-model measure of disagreement with evidence:

$$AED=1-\frac{SN+SP}{2}$$

An AED of 0 indicates perfect agreement with the supplied evidence, and 1 indicates no agreement. A common heuristic for a well-supported annotation is that most models have $AED<0.5$.

### Quality Assessment of Gene Sets

#### Completeness: BUSCO

**BUSCO** (Benchmarking Universal Single-Copy Orthologs) checks how many conserved, lineage-specific single-copy orthologs are present in the predicted proteome. Results are reported as Complete (single-copy), Complete (duplicated), Fragmented, and Missing.

```bash
busco -i proteins.faa -l eukaryota_odb10 -m proteins -o busco_out
```

#### Other Checks

- **OMArk** evaluates proteome completeness and contamination using orthology.
- **Mapping RNA-seq reads** to the annotation and checking the fraction of reads assigned to genes.
- **Homology support**: the fraction of predicted proteins with a BLAST, DIAMOND, or InterPro hit.
- **Structural statistics**: gene count, mean exon and intron length, exons per gene, single-exon gene fraction, and comparison with closely related species.
- **Manual curation** in a genome browser (Apollo, JBrowse, IGV, WebApollo).

**Output**

A typical BUSCO summary line looks like the following. The values are illustrative only:



```
C:96.5%[S:94.0%,D:2.5%],F:1.8%,M:1.7%,n:255
```

This means 96.5% of benchmark genes are complete (94.0% single-copy, 2.5% duplicated), 1.8% are fragmented, and 1.7% are missing from the set of 255 benchmark genes.

### Tool Comparison

| Tool | Organism scope | Approach | Evidence input | Notes |
| --- | --- | --- | --- | --- |
| Prodigal | Bacteria, archaea | Dynamic programming, self-training | None | Fast, widely used, metagenomic mode |
| GeneMarkS-2 | Bacteria, archaea | Self-trained HMM, atypical-gene model | None | Good for atypical genes |
| Glimmer3 | Bacteria, archaea | Interpolated Markov models | None | Older, still used |
| Prokka / Bakta | Bacteria, archaea | Pipeline wrapper plus functional annotation | Databases | Standardized annotation, Bakta uses a larger database |
| PGAP (NCBI) | Prokaryotes | Hybrid pipeline | Protein families, HMMs | Used for GenBank submissions |
| GENSCAN | Vertebrates, mostly | GHMM | None | Historical landmark |
| GeneMark-ES/ET/EP | Eukaryotes | Self-training HMM | Optional RNA-seq or proteins | Used inside BRAKER |
| AUGUSTUS | Eukaryotes | GHMM | Optional hints | Pretrained models for many species |
| BRAKER | Eukaryotes | Automated GeneMark plus AUGUSTUS training | RNA-seq and/or proteins | Reduces manual training |
| MAKER | Eukaryotes | Evidence integration, AED | ESTs, proteins, ab initio | Popular for non-model organisms |
| Funannotate | Fungi (and others) | Pipeline | RNA-seq, proteins | Includes functional annotation |
| Helixer | Eukaryotes | Deep learning | None | Pretrained lineage models |
| GeMoMa | Eukaryotes | Homology-based projection | Reference annotations, optional RNA-seq | No training needed |
| Ensembl and NCBI RefSeq pipelines | Many | Large-scale evidence integration | Transcripts, proteins | Reference annotations for model genomes |

Relative performance rankings vary with clade, genome quality, evidence availability, and benchmark design, so they should not be treated as universal.

### Special Topics

#### Metagenomic Gene Prediction

Metagenomic assemblies contain fragmented contigs from many organisms, which prevents training a genome-specific model. Strategies include pre-trained models spanning a range of GC contents (Prodigal meta mode, MetaGeneMark, FragGeneScan) and handling of partial genes truncated at contig ends.

#### Alternative Splicing and Isoform Prediction

Ab initio tools can output alternative transcripts (for example, AUGUSTUS `--alternatives-from-evidence=true`), but isoform accuracy depends on transcript evidence. Long-read sequencing provides full-length isoforms and substantially improves isoform annotation.

#### Pseudogenes and Gene Fragments

Pseudogenes show homology to functional genes but carry disabling mutations such as premature stops or frameshifts. Specialized tools (for example, Pseudopipe, PseudoFinder) classify them. Distinguishing pseudogenes from real genes affects gene counts.

#### Selenocysteine, Pyrrolysine, and Recoding

Recoding events (stop-codon readthrough, selenocysteine insertion at UGA, programmed ribosomal frameshifting) can cause predictors to truncate genes. Dedicated tools (for example, SECISearch) or manual curation address this.

#### Gene Prediction in Organellar and Viral Genomes

Mitochondrial and chloroplast genomes use specialized annotation tools (MITOS, MFannot, GeSeq) and may use altered genetic codes. Viral genomes are dense and may contain overlapping genes, spliced genes, and ribosomal frameshifting (Prodigal-GV, VGAS, and similar tools handle viral cases).

#### Deep Learning Approaches

Deep neural networks (convolutional, recurrent, and transformer-based architectures) are trained to label each position with gene-structure classes from sequence alone. Examples include Helixer and Tiberius. Reported accuracy is often competitive with or better than classical ab initio methods for certain clades. However, performance can drop for lineages distant from training data, and published comparisons depend on the benchmark [Inference].

### Common Pitfalls

1. **Not masking repeats.** Unmasked transposable elements yield many spurious gene models. Use soft-masking so ab initio tools can still read the sequence but down-weight repeats.
2. **Using a poorly matched species model.** An AUGUSTUS model from a distant species may give poor results, so retrain or use self-training (BRAKER, GeneMark-ES).
3. **Insufficient or biased evidence.** RNA-seq from one tissue misses genes expressed elsewhere, and protein homology misses orphan genes.
4. **Poor assembly quality.** Frameshifts from uncorrected errors in long reads break ORFs. Polish assemblies before annotation.
5. **Wrong genetic code.** Predicting with the standard code in organisms using a variant code produces truncated or missing genes.
6. **Over-reliance on a single metric.** High BUSCO completeness does not guarantee accurate gene structures or isoforms.
7. **Mistaking contamination for genes.** Contaminant sequences can be annotated as native genes. Screen assemblies for contamination (for example, with FCS-GX, BlobToolKit).
8. **Overprediction or underprediction of short genes.** Short ORFs are statistically ambiguous. Apply minimum length or evidence filters consistently.
9. **Ignoring strand and phase errors.** Phase inconsistencies can yield non-translatable CDS. Validate the translation of predicted proteins.
10. **Reporting accuracy on training data.** Evaluate on held-out genes not used for training.

### Best Practices

- Start from a high-quality, contamination-screened assembly.
- Identify and soft-mask repeats before prediction in eukaryotes.
- For eukaryotes, integrate multiple lines of evidence: RNA-seq (ideally multiple tissues or conditions), long-read transcripts where available, and protein sequences from related species.
- Train or select species-appropriate models rather than relying on default parameters.
- Evaluate with several complementary metrics: BUSCO completeness, mapping rates of RNA-seq reads, proportion of genes with functional annotation, and comparison of gene structure statistics with related species.
- Inspect representative and problematic loci in a genome browser.
- Distinguish confidence levels in the final annotation (for example, evidence-supported versus ab initio only).
- Document software versions, parameters, evidence sources, and training sets for reproducibility.
- Follow community standards (GFF3 specification, gene and transcript naming conventions) when sharing annotations.

**Key Points**

- Gene prediction combines signal detection (splice sites, start and stop codons) with content statistics (codon usage, hexamer frequencies) to find gene structures in DNA.
- Prokaryotic prediction centers on selecting correct ORFs and start sites, while eukaryotic prediction must model exons, introns, phases, UTRs, and alternative splicing.
- Ab initio methods (HMMs, GHMMs, IMMs, CRFs, deep learning) rely on sequence alone, evidence-based methods use RNA-seq and protein alignments, and hybrid pipelines integrate both.
- Non-coding genes require structure-aware methods such as covariance models.
- Accuracy is measured at nucleotide, exon, and gene levels, and annotations are assessed using BUSCO, AED, and evidence mapping.
- Repeat masking, assembly quality, species-specific training, and diverse evidence are the main determinants of annotation quality.

**Related Topics**

- Genome assembly and polishing (short-read, long-read, hybrid)
- Repeat annotation and transposable element masking
- Hidden Markov Models and the Viterbi, forward, and backward algorithms
- RNA-seq alignment, transcript assembly, and isoform quantification
- Splicing mechanisms, splice-site recognition, and alternative splicing analysis
- Functional annotation (InterProScan, Gene Ontology, KEGG, eggNOG-mapper)
- Comparative genomics, synteny, and orthology inference
- Non-coding RNA annotation, Rfam, and covariance models
- Ribosome profiling and proteogenomics for validating predicted proteins
- Genome browsers and manual curation (JBrowse, IGV, Apollo)
- Deep learning for genomics (Helixer, Tiberius, DNA language models)
- Metagenomic binning and annotation
- Pseudogene identification and gene family evolution