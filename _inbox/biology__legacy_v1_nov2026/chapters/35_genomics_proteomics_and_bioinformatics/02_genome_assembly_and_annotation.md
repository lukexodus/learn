## Genome Assembly and Annotation


### Overview

**Genome assembly** reconstructs the linear nucleotide sequence of chromosomes from millions to billions of short or long sequencing reads. **Genome annotation** attaches biological meaning to the assembled sequence by locating repeats, genes, non-coding RNAs, and regulatory features and assigning functions to them. Together they turn raw instrument output into a reference genome that can be browsed, compared, and mined.

The two stages are tightly coupled. Assembly errors such as collapsed repeats, frameshifts from uncorrected indels, and misjoins directly cause annotation errors such as truncated, fused, or missing gene models.

**Key Points**

- Assembly is a graph problem. Reads become nodes or edges in an overlap, string, de Bruijn, or repeat graph, and contigs are unambiguous paths through that graph.
- Read length relative to repeat length largely determines contiguity. Long accurate reads (PacBio HiFi, Oxford Nanopore ultra-long) resolve repeats that short reads cannot.
- Scaffolding with Hi-C proximity ligation, optical maps, or genetic maps orders contigs into chromosome-scale sequences.
- Assembly quality is judged on contiguity (N50), completeness (BUSCO, k-mer completeness), and correctness (QV, misassembly checks), not on one metric.
- Annotation integrates repeat masking, ab initio prediction, transcript and protein evidence, and comparative or deep-learning methods, followed by functional assignment.
- Annotation quality depends on the assembly and on the evidence available. Reproducible pipelines, open formats, and versioned releases are essential.

### Core Terminology

| Term | Definition |
| --- | --- |
| Read | A sequence output by an instrument, usually with per-base quality scores (FASTQ). |
| $k$-mer | A substring of length $k$ extracted from a read or sequence. A sequence of length $L$ contains $L-k+1$ $k$-mers. |
| Overlap | A shared suffix–prefix region between two reads, indicating they may be adjacent in the genome. |
| Unitig | A maximal unambiguous path in an assembly graph. It is the most conservative contig. |
| Contig | A gapless contiguous assembled sequence. |
| Scaffold | An ordered and oriented set of contigs separated by gaps (runs of `N`). |
| Haplotig | A contig representing an alternate haplotype of a heterozygous region. |
| Primary and alternate assembly | A haploid-representative assembly plus a set of alternate-allele contigs. |
| Haplotype-resolved assembly | Separate assemblies for each parental haplotype, phased over long distances. |
| Bubble | A graph structure where two paths diverge and rejoin, caused by heterozygous variants or sequencing errors. |
| Tip | A short dead-end branch in the graph, typically from errors near read ends. |
| AGP | "A Golden Path" file describing how contigs compose scaffolds and chromosomes. |
| GFA | Graphical Fragment Assembly format for assembly graphs. |
| Soft-masking | Lowercase representation of repeats in FASTA, preserving the underlying bases. |
| Hard-masking | Replacement of repeats by `N`. |
| ORF | Open reading frame, a stretch between a start codon and an in-frame stop codon. |
| CDS | Coding sequence, the exon portions that are translated. |
| UTR | Untranslated region of a transcript (5′ and 3′). |
| Gene model | A structured representation of a gene: transcripts, exons, introns, CDS, and UTRs. |
| Locus tag | A systematic unique identifier for a gene in a submitted genome. |
| Pseudogene | A gene-like sequence that has lost coding capacity through frameshifts, premature stops, or truncation. |

### End-to-End Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" width="100%" role="img" aria-label="Genome assembly and annotation workflow">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Assembly and Annotation Workflow (svg_diagram)</text>
<rect x="30" y="50" width="200" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="130" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">1. Reads and QC</text>
<text x="130" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">HiFi / ONT / Hi-C / RNA-seq</text>
<rect x="270" y="50" width="200" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="370" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">2. Contig assembly</text>
<text x="370" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">graph build, haplotype phasing</text>
<rect x="510" y="50" width="200" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="610" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">3. Scaffolding</text>
<text x="610" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">Hi-C, optical maps, gap filling</text>
<rect x="750" y="50" width="200" height="70" rx="8" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="850" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">4. Polish and curate</text>
<text x="850" y="100" text-anchor="middle" font-size="11" fill="#1a1a1a">QV, BUSCO, misjoin repair</text>
<line x1="230" y1="85" x2="268" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<line x1="470" y1="85" x2="508" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<line x1="710" y1="85" x2="748" y2="85" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<polyline points="850,120 850,145 130,145 130,168" fill="none" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<rect x="30" y="170" width="200" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="130" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">5. Repeat masking</text>
<text x="130" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">de novo library, soft-masking</text>
<rect x="270" y="170" width="200" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="370" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">6. Gene prediction</text>
<text x="370" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">ab initio + RNA + protein</text>
<rect x="510" y="170" width="200" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="610" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">7. Functional annotation</text>
<text x="610" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">domains, GO, pathways</text>
<rect x="750" y="170" width="200" height="70" rx="8" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="850" y="200" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">8. Release</text>
<text x="850" y="220" text-anchor="middle" font-size="11" fill="#1a1a1a">validation, INSDC submission</text>
<line x1="230" y1="205" x2="268" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<line x1="470" y1="205" x2="508" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<line x1="710" y1="205" x2="748" y2="205" stroke="#555555" stroke-width="2" marker-end="url(#arrA)" />
<text x="500" y="275" text-anchor="middle" font-size="11" fill="currentColor">Blue: assembly stages. Orange: annotation stages. Iteration between stages is common.</text>
</svg>

### Project Planning and Input Data

#### Sample and DNA Quality

- **High-molecular-weight (HMW) DNA** is critical for long reads. Fragment-size distributions are checked by pulsed-field or capillary electrophoresis.
- Contamination (symbionts, gut content, microbiome, reagent DNA) must be minimised during sampling because it propagates into the assembly.
- Inbred or haploid individuals (inbred lines, doubled haploids, haploid male insects) simplify assembly by reducing heterozygosity.
- Trio sequencing (offspring plus both parents) enables **trio binning**, which partitions offspring reads by parental origin using parent-specific $k$-mers.

#### Estimating Genome Size, Heterozygosity, and Ploidy

**Flow cytometry** estimates nuclear DNA content in picograms (pg). The conversion to base pairs is:

$$G\,(\text{bp}) \approx 0.978 \times 10^{9} \times m\,(\text{pg})$$

where $m$ is the haploid DNA mass.

**$k$-mer spectrum analysis** counts every $k$-mer in the reads. For a diploid, heterozygous genome the histogram shows peaks at $C_k/2$ (heterozygous $k$-mers) and $C_k$ (homozygous $k$-mers), with a sharp low-coverage peak from sequencing errors. The genome size estimate is:

$$G \approx \frac{N_{k}}{M}$$

where $N_k$ is the total number of non-error $k$-mers and $M$ is the modal (homozygous) $k$-mer depth. Base coverage $C$ relates to $k$-mer coverage $C_k$ by:

$$C_k = C\cdot\frac{L-k+1}{L}$$

**Example**

A library has 63 billion non-error 21-mers and a homozygous peak at depth 21, so $G \approx 63\times10^{9}/21 = 3.0$ Gb. For 150 bp reads at 30× base coverage and $k=31$, the expected $k$-mer coverage is $30\times 120/150 = 24$.

Tools such as Jellyfish, KMC, or Meryl count $k$-mers, and GenomeScope models the histogram to estimate genome size, heterozygosity, repeat fraction, and error rate.

#### Sequencing Data Types

| Data type | Role in assembly or annotation | Typical specification (varies by project and platform) |
| --- | --- | --- |
| Illumina short reads | Error correction, polishing, $k$-mer analysis, resequencing | 150 bp paired-end, 30–100× |
| PacBio HiFi (circular consensus) | Backbone for contigs, phasing, accurate repeats | 10–25 kb reads, high per-read accuracy, often about 20–40× |
| Oxford Nanopore | Contigs, bridging repeats, direct methylation detection | Variable length. Ultra-long reads (over 100 kb) resolve large repeats |
| Hi-C or Omni-C | Chromosome-scale scaffolding, phasing, misjoin detection | Hundreds of millions of read pairs for large genomes |
| Optical maps (e.g., Bionano) | Orthogonal scaffold validation | Labelled ultra-long molecules |
| Linked reads, Strand-seq | Phasing and scaffolding | Specialised libraries |
| RNA-seq (short reads) | Splice-site and exon evidence for annotation | Multiple tissues and conditions |
| Iso-Seq or ONT cDNA | Full-length isoform evidence | Long-read transcriptome |
| Protein databases | Homology evidence (e.g., Swiss-Prot, OrthoDB, related species) | Curated protein sets |

Coverage targets depend on genome size, heterozygosity, repeat content, and the contiguity goal. The figures above are rules of thumb, not guarantees.

### Assembly Theory

#### Coverage and the Lander–Waterman Model

For $N$ reads of length $L$ from a genome of size $G$:

$$C = \frac{N\cdot L}{G}$$

Under random (Poisson) sampling, the probability that a base is covered by exactly $k$ reads is:

$$P(k)=\frac{C^{k}e^{-C}}{k!}$$

and the expected fraction of the genome with zero coverage is $e^{-C}$. In the Lander–Waterman model, a minimum detectable overlap of $T$ bases defines $\sigma = 1 - T/L$, and the expected number of contigs is approximately:

$$E[\text{contigs}] \approx N e^{-C\sigma}$$

This idealised model ignores repeats, GC bias, and non-random fragmentation. Real assemblies fragment more than it predicts, primarily because of repeats.

#### Repeats Define Assembly Difficulty

A repeat of length $r$ can be resolved only if some read (or read pair) spans the entire repeat together with unique flanking sequence on both sides. Reads shorter than $r$ cannot place the repeat copies unambiguously, so the assembler breaks contigs at the repeat boundaries or collapses the copies into one.

Typical repeat classes include:

- **Transposable elements** (LTR retrotransposons, LINEs, SINEs, DNA transposons)
- **Segmental duplications** (large, high-identity duplicated regions)
- **Tandem repeats** (microsatellites and large satellite arrays at centromeres)
- **Ribosomal DNA arrays and multi-copy gene families**

#### Greedy Assembly

Greedy assemblers repeatedly merge the pair of sequences with the best overlap until no merges remain. They are simple and fast but make irreversible local decisions, so they mis-assemble repeats. They were used in early projects (e.g., TIGR Assembler, phrap) and survive today mainly in small-genome or teaching contexts.

#### Overlap–Layout–Consensus (OLC) and String Graphs

1. **Overlap:** compute all pairwise read overlaps.
2. **Layout:** build a graph with reads as nodes and overlaps as edges. Remove contained reads and transitive edges (the string-graph simplification of Myers). Find paths.
3. **Consensus:** align reads along each path and call the consensus base by multiple sequence alignment or partial-order alignment.

Formally, finding a layout that visits every read once is a Hamiltonian path problem, which is NP-hard. Practical assemblers use graph simplification heuristics instead. OLC suits long reads with high error rates, because overlaps tolerate mismatches. Examples include Celera Assembler, Canu and HiCanu, miniasm, hifiasm (a string-graph assembler with error correction), and NextDenovo.

#### de Bruijn Graph Assembly

Reads are decomposed into $k$-mers. In a de Bruijn graph, each node is a $(k-1)$-mer and each distinct $k$-mer becomes a directed edge from its $(k-1)$-prefix to its $(k-1)$-suffix. A genome corresponds to a path that traverses every edge, an Eulerian path, which can be found in linear time. In practice, errors and repeats create a tangled graph that must be simplified.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" width="100%" role="img" aria-label="de Bruijn graph with a bubble and a tip">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">de Bruijn Graph Features (svg_diagram)</text>
<circle cx="80" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="80" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v1</text>
<circle cx="220" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="220" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v2</text>
<circle cx="360" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="360" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v3</text>
<circle cx="500" cy="100" r="22" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="500" y="105" text-anchor="middle" font-size="12" fill="#1a1a1a">v4</text>
<circle cx="500" cy="220" r="22" fill="#f5dcc4" stroke="#c0762d" stroke-width="2" />
<text x="500" y="225" text-anchor="middle" font-size="12" fill="#1a1a1a">v5</text>
<circle cx="640" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="640" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v6</text>
<circle cx="780" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="780" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v7</text>
<circle cx="920" cy="160" r="22" fill="#cfe5f5" stroke="#2a7ab0" stroke-width="2" />
<text x="920" y="165" text-anchor="middle" font-size="12" fill="#1a1a1a">v8</text>
<circle cx="220" cy="260" r="22" fill="#e8c4c4" stroke="#c0504d" stroke-width="2" />
<text x="220" y="265" text-anchor="middle" font-size="12" fill="#1a1a1a">t</text>
<line x1="102" y1="160" x2="198" y2="160" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="242" y1="160" x2="338" y2="160" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="380" y1="151" x2="480" y2="109" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="380" y1="169" x2="480" y2="211" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="520" y1="109" x2="620" y2="151" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="520" y1="211" x2="620" y2="169" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="662" y1="160" x2="758" y2="160" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="802" y1="160" x2="898" y2="160" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<line x1="220" y1="182" x2="220" y2="236" stroke="#555555" stroke-width="2" marker-end="url(#arrB)" />
<text x="500" y="62" text-anchor="middle" font-size="12" fill="currentColor">bubble: heterozygous site or error</text>
<text x="220" y="305" text-anchor="middle" font-size="12" fill="currentColor">tip: dead-end branch</text>
<text x="850" y="215" text-anchor="middle" font-size="12" fill="currentColor">unambiguous path = unitig</text>
<text x="500" y="312" text-anchor="middle" font-size="11" fill="currentColor">Nodes are (k-1)-mers. Edges are k-mers. Simplification pops bubbles and clips tips.</text>
</svg>

**Example**

A toy de Bruijn graph from overlapping reads with $k=4$:

```python
from collections import defaultdict

def debruijn(reads, k):
    graph = defaultdict(set)
    for r in reads:
        for i in range(len(r) - k + 1):
            kmer = r[i:i + k]
            graph[kmer[:-1]].add(kmer[1:])
    return graph

reads = ["ATGGCG", "GGCGTG", "GCGTGC"]
g = debruijn(reads, 4)
for node in sorted(g):
    print(node, "->", sorted(g[node]))
```

**Output**



```
ATG -> ['TGG']
CGT -> ['GTG']
GCG -> ['CGT']
GGC -> ['GCG']
GTG -> ['TGC']
TGG -> ['GGC']
```

The path ATG → TGG → GGC → GCG → CGT → GTG → TGC spells `ATGGCGTGC`, the sequence supported by all three reads.

**Choosing $k$**

- A larger $k$ separates repeats better, but fewer $k$-mers survive errors and low coverage.
- A smaller $k$ connects the graph in low-coverage regions but increases tangles.
- The probability that a $k$-mer is error-free is about $(1-e)^{k}$, where $e$ is the per-base error rate. For $e=0.01$ and $k=31$, that is about $0.73$.
- Multi-$k$ assemblers (SPAdes, IDBA-UD, MEGAHIT) iterate across several values of $k$.

**Graph simplification operations**

- **Tip clipping:** remove short dead-end branches below a length or coverage threshold.
- **Bubble popping:** collapse parallel paths with similar sequence into one, keeping the better-supported branch.
- **Low-coverage edge removal:** discard $k$-mers with abnormally low abundance (likely errors).
- **Repeat resolution:** use read paths or paired-end links to thread through multi-in/multi-out nodes.

Compacted de Bruijn graphs, in which unitigs are single nodes, are standard in modern tools. Examples include SPAdes, MEGAHIT, ABySS, SOAPdenovo2, and the multiplex de Bruijn graph of LJA for long accurate reads.

#### Repeat Graph and Long-Read Hybrid Approaches

- **Flye** builds a repeat graph from noisy long reads by assembling approximate "disjointigs" and resolving repeats using read paths.
- **Verkko** combines HiFi and Nanopore ultra-long reads, building a HiFi-derived graph and untangling it with ultra-long reads. It was developed for telomere-to-telomere assemblies.
- **Hybrid short–long approaches** (MaSuRCA, Unicycler) use short reads for accuracy and long reads for structure. They are most common in bacterial projects.

#### Haplotype-Aware Assembly

Diploid genomes produce bubbles at every heterozygous site, and collapsing them yields a mosaic of the two haplotypes. Approaches include:

- **Primary/alternate assembly:** the assembler outputs one pseudo-haplotype plus alternates. Duplicated haplotigs in the primary are removed with tools such as purge_dups or purge_haplotigs.
- **Haplotype-resolved assembly:** hifiasm uses phased variants plus either Hi-C contacts or parental $k$-mers (trio) to produce two phased assemblies. Verkko supports similar options.
- **Pseudo-haplotypes** can still switch phase between regions unless long phase blocks are established.

#### Assembler Comparison

| Tool | Paradigm | Read type | Notes |
| --- | --- | --- | --- |
| Canu / HiCanu | OLC with correction | ONT, PacBio CLR, HiFi | Robust but compute-intensive |
| hifiasm | String graph with phasing | HiFi, plus ultra-long and Hi-C/trio | Haplotype-resolved output |
| Flye | Repeat graph | ONT, PacBio | Good for bacteria and eukaryotes |
| Verkko | Graph untangling | HiFi + ONT ultra-long | T2T-oriented |
| NextDenovo, Shasta, wtdbg2, Raven | Fast long-read assemblers | ONT (some also PacBio) | Speed-oriented |
| SPAdes | Multi-$k$ de Bruijn | Illumina (also hybrid) | Bacteria, viruses, small genomes |
| MEGAHIT, metaSPAdes | de Bruijn | Illumina metagenomes | Memory-efficient or metagenome-aware |
| Unicycler | Hybrid | Illumina + long | Bacterial genomes, circularisation |
| LJA | Multiplex de Bruijn | HiFi | Accurate long reads |

Tool names, defaults, and capabilities change between releases. Consult current documentation before use.

### Scaffolding, Gap Closing, Polishing, and Curation

#### Scaffolding Methods

| Method | Principle | Typical tools | Notes |
| --- | --- | --- | --- |
| Paired-end or mate-pair links | Read pairs with known insert size link contigs | SSPACE, SOAPdenovo scaffolder | Mostly historical for large genomes |
| Hi-C proximity ligation | Contact frequency decays with linear distance, so contacts cluster contigs by chromosome and order | YaHS, SALSA2, 3D-DNA, ALLHiC | Standard for chromosome-scale assemblies |
| Optical mapping | Compare restriction-site patterns to the contigs | Bionano Solve | Orthogonal validation |
| Genetic or linkage maps | Recombination-based marker order | LepMap, JoinMap | Useful for crops and breeding populations |
| Reference-guided | Align contigs to a related genome | RagTag, Ragout | Can import reference-specific rearrangement bias |

After automated scaffolding, curators inspect Hi-C contact maps in PretextView or Juicebox to fix inversions, misjoins, and unplaced contigs. Chromosome-scale assemblies are often named by synteny to a reference or by size.

**AGP example** (tab-delimited in real files):



```
chr1   1        500000   1  W  ctg001  1  500000  +
chr1   500001   500100   2  U  100     scaffold  yes  proximity_ligation
chr1   500101   900100   3  W  ctg002  1  400000  -
```

Line type `W` is a contig component and `U` is a gap of unknown size (conventionally written as 100 `N`).

#### Gap Filling and Telomere-to-Telomere Finishing

- Gaps are closed by aligning long reads that span them (TGS-GapCloser, DENTIST) or by local reassembly.
- **T2T assemblies** require resolving centromeric satellite arrays, rDNA arrays, and segmental duplications using ultra-long reads plus HiFi reads, and often manual validation.
- Telomeres are recognised by terminal tandem repeats (vertebrates: TTAGGG, plants: typically TTTAGGG). A scaffold with telomeric repeats at both ends is a good indicator of chromosome completeness.

#### Polishing and Error Correction

| Approach | Tools | Purpose |
| --- | --- | --- |
| Read-level correction | DeepConsensus (PacBio subreads to consensus), Canu correction | Reduce errors before assembly |
| Long-read polishing | Racon, Medaka (ONT) | Fix residual errors using the raw reads |
| Short-read polishing | Pilon, NextPolish | Fix substitutions and small indels using accurate short reads |
| Haplotype-aware polishing | DeepPolisher, DeepVariant-based workflows | Reduce errors without collapsing haplotypes |

Polishing is best performed on a per-haplotype assembly. Polishing a collapsed assembly with reads from both haplotypes can introduce haplotype switching.

#### Contamination Screening

Screen for adapters, vectors, and foreign sequence before release. Common tools are NCBI FCS-GX, BlobToolKit (GC–coverage–taxonomy plots), and Kraken2. Organelle contigs are annotated separately, and nuclear mitochondrial segments (NUMTs) must be distinguished from true mitochondrial genomes.

### Special Cases

#### Bacterial and Archaeal Genomes

- Genomes are small (about 0.5–10 Mb) and usually have a single circular chromosome plus plasmids. A complete genome is a realistic goal using long reads.
- Circularisation is verified by overlapping contig ends and by long reads spanning the junction. Tools include Circlator and Trycycler. The chromosome is often rotated so it starts at *dnaA*.
- Hybrid assembly (Unicycler) or long-read-only assembly followed by polishing is typical.
- Plasmids can be missed if they are removed by size selection or share sequence with the chromosome.

#### Organelle Genomes

Mitochondrial and plastid genomes are present in many copies, so they appear as high-coverage contigs. Specialised assemblers (GetOrganelle, MitoHiFi, Oatk) extract them. Plant mitochondrial genomes can be large, recombinogenic, and multipartite.

#### Metagenomes

Metagenome assembly handles mixed communities with uneven abundance. After assembly, contigs are grouped into **metagenome-assembled genomes (MAGs)** by composition and coverage binning (MetaBAT2, CONCOCT). Completeness and contamination are checked with CheckM2, and taxonomy is assigned with GTDB-Tk. The MIMAG standard defines a high-quality MAG as greater than 90% complete and less than 5% contaminated, with rRNA genes and at least 18 tRNAs present.

#### Polyploid and Highly Heterozygous Genomes

Hexaploid wheat and autopolyploid crops require subgenome-aware strategies, with separation of homeologs using Hi-C, parental data, or phased long reads. Collapsed duplicate regions show unexpectedly high coverage, and over-split regions show unexpectedly low coverage.

#### Pangenome and Graph References

Instead of a single linear reference, multiple haplotype-resolved assemblies can be combined into a **pangenome graph** (e.g., Minigraph-Cactus, PGGB) to represent variation across individuals. This reduces reference bias in read mapping and variant calling.

### Assembly Quality Assessment

#### Contiguity Metrics

**N50** is the length of the shortest contig such that contigs of that length or longer contain at least half of the total assembly length. **L50** is the number of contigs needed to reach that point. **NG50** uses the estimated genome size $G$ instead of the assembly total, which makes assemblies of different total length comparable. **auN** (area under the Nx curve) summarises the whole distribution:

$$\text{auN}=\frac{\sum_i L_i^{2}}{\sum_i L_i}$$

**Example**

```python
def nx(lengths, frac=0.5, total=None):
    """Return (Nx length, Lx count). If total is the genome size G, this is NGx."""
    lengths = sorted(lengths, reverse=True)
    target = frac * (total if total else sum(lengths))
    running = 0
    for i, length in enumerate(lengths, start=1):
        running += length
        if running >= target:
            return length, i
    return 0, len(lengths)  # assembly shorter than the target: NGx undefined

def aun(lengths):
    return sum(l * l for l in lengths) / sum(lengths)

contigs = [100, 80, 60, 40, 20]  # kb
print("N50, L50:", nx(contigs))
print("NG50, LG50 (G=400):", nx(contigs, total=400))
print(f"auN: {aun(contigs):.2f}")
```

**Output**



```
N50, L50: (80, 2)
NG50, LG50 (G=400): (60, 3)
auN: 73.33
```

The assembly totals 300 kb, so half is 150 kb. The two longest contigs (100 + 80) reach 180 kb, so N50 = 80 kb. For a 400 kb genome, half is 200 kb, which requires three contigs (100 + 80 + 60), giving NG50 = 60 kb.

#### Completeness and Correctness Metrics

| Metric | Measures | Tools |
| --- | --- | --- |
| BUSCO | Fraction of expected single-copy orthologs found (complete single-copy, duplicated, fragmented, missing) | BUSCO with an OrthoDB lineage dataset |
| $k$-mer completeness | Fraction of read-derived solid $k$-mers present in the assembly | Merqury, Meryl |
| QV (consensus quality) | Estimated per-base error rate on a Phred scale | Merqury |
| Read mapping rate and coverage uniformity | Whether reads map back with expected depth | minimap2, BWA-MEM2, samtools |
| Hi-C contact map | Misjoins, inversions, missing chromosomes | PretextView, Juicebox |
| LTR Assembly Index (LAI) | Completeness of repetitive LTR-retrotransposon space | LTR_retriever |
| Contamination | Foreign sequence | FCS-GX, BlobToolKit |
| Structural checks | Misassemblies versus a reference or sequence data | QUAST, Inspector |

Merqury estimates base-level accuracy from $k$-mers present in the assembly but absent from the reads. With $K_{\text{shared}}$ the count of assembly $k$-mers also found in the reads and $K_{\text{asm}}$ the total assembly $k$-mers:

$$E = 1-\left(\frac{K_{\text{shared}}}{K_{\text{asm}}}\right)^{1/k},\qquad QV=-10\log_{10}(E)$$

For $k=21$ and a shared fraction of $0.99999$, $E\approx 4.8\times10^{-7}$ and $QV\approx 63$.

For LAI, values below about 10 indicate a draft-quality repeat space, 10–20 reference quality, and above 20 gold quality.

#### Community Standards

The Earth BioGenome Project and Vertebrate Genomes Project use a compact notation for reference-quality targets. For example, `6.7.P5.Q40.C90` encodes contig N50 of at least $10^{6}$, scaffold N50 of at least $10^{7}$, phase block N50 of at least $10^{5}$, $QV\ge 40$ (about 1 error per 10 kb), and at least 90% of the assembly assigned to chromosomes. Exact thresholds differ between consortia and are periodically revised.

### Practical Assembly Workflows

Command-line options and defaults vary between tool versions, so confirm against the installed release.

#### Haplotype-Resolved Eukaryotic Assembly (HiFi + Hi-C)

```bash
# 1. k-mer profile and genome characteristics
meryl count k=21 output hifi.meryl hifi.fastq.gz
meryl histogram hifi.meryl > hifi.hist
# Upload hifi.hist to GenomeScope or run its CLI to estimate size and heterozygosity

# 2. Phased assembly using Hi-C
hifiasm -o asm -t 32 --h1 hic_R1.fastq.gz --h2 hic_R2.fastq.gz hifi.fastq.gz

# 3. Convert the haplotype-1 contig graph (GFA) to FASTA
awk '/^S/{print ">"$2; print $3}' asm.hic.hap1.p_ctg.gfa > hap1.fa

# 4. Hi-C scaffolding
bwa-mem2 index hap1.fa
bwa-mem2 mem -5SP -t 32 hap1.fa hic_R1.fastq.gz hic_R2.fastq.gz \
| samtools view -@ 8 -F 0x904 -b - > hic.bam
yahs hap1.fa hic.bam

# 5. Quality assessment
quast.py -t 16 --large yahs.out_scaffolds_final.fa -o quast_out
busco -i yahs.out_scaffolds_final.fa -l vertebrata_odb10 -m genome -o busco_out
merqury.sh hifi.meryl yahs.out_scaffolds_final.fa merqury_out
```

Manual curation in PretextView or Juicebox follows automated scaffolding. Contact maps for scaffolding often need name-sorted or specifically filtered BAM input, so check the scaffolder's documentation.

#### Bacterial Genome (Nanopore) Assembly and Polishing

```bash
flye --nano-hq reads.fastq.gz --out-dir flye_out --genome-size 5m --threads 16
medaka_consensus -i reads.fastq.gz -d flye_out/assembly.fasta -o medaka_out -t 8 -m <model>
quast.py medaka_out/consensus.fasta -o quast_out
```

The Medaka model must match the Nanopore chemistry and basecaller version used.

#### Assembly Graph and Coordinate Formats

| Format | Content | Coordinate convention |
| --- | --- | --- |
| FASTA | Sequences | n/a |
| GFA | Assembly graph: segments (`S`), links (`L`), paths (`P`) | n/a |
| AGP | Scaffold composition | 1-based, inclusive |
| PAF | Pairwise alignments (minimap2) | 0-based, half-open |
| SAM/BAM/CRAM | Read alignments | SAM 1-based. BAM stores 0-based internally |
| BED | Intervals | 0-based, half-open |
| GFF3/GTF | Annotation features | 1-based, inclusive |

Mixing 0-based and 1-based conventions is a frequent source of off-by-one errors in coordinate conversions.

### Genome Annotation

#### Layers of Annotation

1. **Repeat annotation:** transposable elements, satellites, low-complexity regions.
2. **Structural annotation:** gene models, including exons, introns, CDS, UTRs, alternative isoforms, and ncRNA genes.
3. **Functional annotation:** assigning names, domains, Gene Ontology terms, pathways, and orthology to predicted products.
4. **Regulatory and epigenomic annotation:** promoters, enhancers, and chromatin states, derived from ChIP-seq, ATAC-seq, and related assays (for model genomes and reference projects).

#### Repeat Annotation and Masking

Repeats must be masked before gene prediction, because transposon-encoded genes and repetitive sequence cause false-positive gene models and misleading alignments.

1. **De novo repeat library construction** with RepeatModeler2 (or EDTA, which is specialised for plant transposable elements).
2. **Library curation** by classification and manual review, plus removal of library members that are actually host protein-coding genes.
3. **Genome-wide masking** with RepeatMasker using the combined custom library and known families (Dfam; Repbase where licensed).
4. **Tandem repeats** with Tandem Repeats Finder (TRF).
5. **Soft-masking** is the preferred output. Gene finders such as AUGUSTUS and GeneMark treat lowercase regions as lower-probability for coding sequence, but they do not forbid genes there.

```bash
BuildDatabase -name asm_db asm.fa
RepeatModeler -database asm_db -threads 32 -LTRStruct
RepeatMasker -pa 16 -xsmall -lib asm_db-families.fa -gff asm.fa
```

#### Non-Coding RNA Annotation

| Class | Tool | Resource |
| --- | --- | --- |
| tRNA | tRNAscan-SE | Covariance models |
| rRNA | barrnap, RNAmmer, Infernal | SILVA, Rfam |
| snRNA, snoRNA, miRNA precursors, riboswitches | Infernal (`cmscan`) | Rfam |
| miRNA | miRDeep2, miRBase | Small-RNA-seq |
| lncRNA | Transcript assembly plus coding-potential filters | RNA-seq or Iso-Seq |

Rfam uses covariance models (CMs), which score both sequence and conserved secondary structure.

#### Gene Prediction: Signals and Statistical Models

Gene finders exploit several kinds of evidence:

- **Content signals:** codon usage, GC3 (GC at third codon positions), and hexamer or higher-order Markov statistics distinguishing coding from non-coding DNA.
- **Signal sensors:** start codons (ATG, with a Kozak consensus in eukaryotes), stop codons (TAA, TAG, TGA in the standard code), splice donors (typically `GT`) and acceptors (typically `AG`), branch points, polypyrimidine tracts, polyadenylation signals, and in prokaryotes the Shine–Dalgarno ribosome-binding site.
- **Genetic code:** some organisms and organelles use variant codes (e.g., TGA = tryptophan in *Mycoplasma* and in vertebrate mitochondria), and a wrong code produces truncated gene models.

A common coding-potential score uses a log-likelihood ratio from fifth-order Markov chains:

$$S(x)=\sum_{i}\log\frac{P_{\text{coding}}(x_i\mid x_{i-5},\dots,x_{i-1})}{P_{\text{noncoding}}(x_i\mid x_{i-5},\dots,x_{i-1})}$$

Splice-site models are often position weight matrices (PWMs) or more complex models, scored by:

$$S=\sum_{j}\log_2\frac{p_j(b_j)}{q(b_j)}$$

where $p_j(b_j)$ is the frequency of base $b_j$ at site position $j$ and $q(b_j)$ is the background frequency.

**Generalised hidden Markov models (GHMMs)**, used by GENSCAN, AUGUSTUS, and GeneMark-ES, combine these sensors in a state machine with explicit length distributions. The most probable gene structure $\hat{\pi}$ for sequence $x$ is found with the Viterbi algorithm:

$$\hat{\pi}=\underset{\pi}{\arg\max}\;P(x,\pi)$$

```mermaid
stateDiagram-v2
    [*] --> Intergenic
    Intergenic --> UTR5 : transcription start
    UTR5 --> Exon : start codon ATG
    Exon --> Intron : donor GT
    Intron --> Exon : acceptor AG
    Exon --> UTR3 : stop codon
    UTR3 --> Intergenic : polyadenylation
    Intergenic --> [*]
```

#### Prokaryotic Versus Eukaryotic Gene Finding

| Feature | Prokaryotes | Eukaryotes |
| --- | --- | --- |
| Gene density | High (often about 85–90% coding) | Low to moderate, varies widely with genome size |
| Introns | Rare | Common (most genes in vertebrates, few in budding yeast) |
| Gene structure | Continuous ORFs, often in operons | Multi-exon, alternative splicing |
| Start signal | ATG, GTG, TTG, plus Shine–Dalgarno | ATG within Kozak context |
| Principal tools | Prodigal, Glimmer, GeneMarkS-2, Bakta, Prokka, NCBI PGAP | AUGUSTUS, GeneMark-ES/ET/EP/ETP, BRAKER, MAKER, funannotate, EGAPx |
| Key difficulty | Overlapping genes, short ORFs, start-site choice | Exon–intron boundaries, UTRs, isoforms, repeat-derived false positives |

#### Evidence-Driven and Comparative Annotation

| Strategy | Principle | Tools | Strength / limitation |
| --- | --- | --- | --- |
| Ab initio | Statistical models only | AUGUSTUS, GeneMark-ES, SNAP, GENSCAN | No external evidence needed. Accuracy is lower for complex gene structures |
| Transcript evidence | Align RNA-seq or Iso-Seq to the genome and assemble transcripts | HISAT2, STAR, minimap2, StringTie2, PASA | Directly supports expressed genes. Misses genes not expressed in sampled conditions |
| Protein homology | Align proteins from related species | miniprot, GeneWise, Exonerate, GeMoMa, ProtHint | Finds conserved genes. Weak for lineage-specific genes |
| Annotation transfer (lift-over) | Map a high-quality annotation from a related assembly | Liftoff, TOGA, CAT | Fast and consistent for closely related genomes. Inherits reference gene-model errors |
| Deep-learning ab initio | Neural networks trained on annotated genomes | Helixer, Tiberius | Can work without extrinsic data. Performance depends on training-clade similarity |
| Integrated | Combine all evidence | BRAKER3, MAKER, EVidenceModeler (EVM), funannotate, TSEBRA | Best accuracy when evidence is rich |

In a typical integrated workflow, AUGUSTUS and GeneMark are trained or retrained on the target genome using high-confidence gene models from evidence, and the resulting predictions are reconciled against transcript and protein alignments, for example by weighted consensus in EVM or by TSEBRA's filtering of competing gene sets.

#### Annotation Workflow

```mermaid
flowchart TD
    A["Curated assembly"] --> B["Repeat library and soft-masking"]
    B --> C["RNA-seq alignment and transcript assembly"]
    B --> D["Protein homology alignment"]
    B --> E["Ab initio prediction, trained"]
    C --> F["Evidence integration: BRAKER, MAKER, EVM"]
    D --> F
    E --> F
    F --> G["Filter: repeat-derived genes, short ORFs, low evidence"]
    G --> H["UTR and isoform refinement"]
    H --> I["Non-coding RNA annotation"]
    I --> J["Functional annotation"]
    J --> K["Quality assessment: BUSCO, AED, OMArk"]
    K --> L["GFF3 release and database submission"]
```

#### Annotation Pipeline Commands

```bash
# RNA-seq alignment (soft-masked genome)
hisat2-build asm.softmasked.fa asm_idx
hisat2 -p 16 --dta -x asm_idx -1 rna_R1.fq.gz -2 rna_R2.fq.gz \
| samtools sort -@ 8 -o rna.bam

# Integrated gene prediction with RNA-seq and protein evidence
braker.pl --genome=asm.softmasked.fa \
          --prot_seq=orthodb_proteins.fa \
          --bam=rna.bam \
          --species=my_species \
          --threads=32

# Prokaryotic alternative
prodigal -i asm.fna -a proteins.faa -d genes.fna -f gff -o genes.gff -p single
bakta --db bakta_db --output bakta_out --threads 8 asm.fna
```

#### Functional Annotation

Predicted proteins are annotated by several complementary approaches:

| Approach | Tool or resource | Output |
| --- | --- | --- |
| Sequence similarity | DIAMOND or BLASTP against Swiss-Prot, UniRef, NR | Best-hit gene names and descriptions |
| Domain and family signatures | InterProScan (Pfam, SMART, PANTHER, CDD, and others) | Domains, InterPro IDs, GO terms |
| Orthology-based transfer | eggNOG-mapper, OrthoFinder, OMA | Orthologous groups, gene names, GO and KEGG terms |
| Pathway mapping | KofamScan, KEGG, MetaCyc | KO numbers, pathway membership |
| Subcellular localisation and signal peptides | SignalP, DeepLoc, TargetP | Targeting predictions |
| Transmembrane topology | DeepTMHMM | Membrane protein features |
| Specialised annotations | AMRFinderPlus (resistance), antiSMASH (biosynthetic clusters), dbCAN (CAZymes), CRISPRCasFinder | Taxon- or function-specific features |
| Structure-based search | Foldseek over predicted-structure databases | Remote homology for unannotated proteins |

```bash
diamond blastp -d swissprot -q proteins.faa -o hits.tsv \
  --evalue 1e-5 --max-target-seqs 5 --outfmt 6
interproscan.sh -i proteins.faa -f gff3,tsv -goterms -pa -cpu 16
emapper.py -i proteins.faa -o eggnog --cpu 16 -m diamond
```

Functional transfer by homology can propagate errors. Assigning a name or role from a weak hit, or from an already mis-annotated entry, yields misleading labels. Thresholds on identity, coverage, and E-value, plus preference for curated databases, reduce this risk.

#### Structural Annotation Format: GFF3

GFF3 has nine tab-delimited columns: `seqid`, `source`, `type`, `start`, `end`, `score`, `strand`, `phase`, and `attributes` (with `ID` and `Parent` linking features). Coordinates are 1-based and inclusive.

**Example**

A three-exon gene on the forward strand (displayed with spaces for readability):



```
##gff-version 3
chr1  braker  gene  1000  3000  .  +  .  ID=gene1;Name=geneX
chr1  braker  mRNA  1000  3000  .  +  .  ID=gene1.t1;Parent=gene1
chr1  braker  exon  1000  1200  .  +  .  ID=gene1.t1.exon1;Parent=gene1.t1
chr1  braker  exon  1800  2100  .  +  .  ID=gene1.t1.exon2;Parent=gene1.t1
chr1  braker  exon  2600  3000  .  +  .  ID=gene1.t1.exon3;Parent=gene1.t1
chr1  braker  CDS   1050  1200  .  +  0  ID=gene1.t1.cds1;Parent=gene1.t1
chr1  braker  CDS   1800  2100  .  +  2  ID=gene1.t1.cds2;Parent=gene1.t1
chr1  braker  CDS   2600  2900  .  +  1  ID=gene1.t1.cds3;Parent=gene1.t1
```

The three CDS segments are 151, 301, and 301 bases long, totalling 753 bases, which is $251$ codons including the stop. The 5′ UTR is 1000–1049 and the 3′ UTR is 2901–3000. The `phase` column gives the number of bases to trim from the start of a CDS segment to reach the first complete codon. The second segment has phase 2 because the first segment ends one base into a codon, and the third has phase 1 because 452 cumulative bases leave two bases of a codon.

GTF (used by many RNA-seq tools) is similar but has a different attribute syntax (`gene_id "x"; transcript_id "y";`), and tools such as AGAT, gffread, and GenomeTools (`gt gff3validator`) convert and validate between formats.

### Annotation Quality Assessment

| Metric | Description | Notes |
| --- | --- | --- |
| BUSCO (proteins mode) | Completeness of the predicted proteome using conserved orthologs | Compare with the BUSCO score of the genome itself. Large gaps indicate missed gene models |
| OMArk | Proteome completeness and consistency relative to taxonomic neighbours, plus contamination checks | Flags possible chimeric or spurious models |
| Annotation Edit Distance (AED) | Agreement between a gene model and its supporting evidence | See formula below |
| Gene count and statistics | Genes, mean exons per gene, mean exon and intron length, fraction of single-exon genes | Compare with related species. Excess single-exon genes may indicate fragmentation or repeat-derived calls |
| Domain support | Fraction of predicted proteins with Pfam or InterPro hits | A low fraction suggests over-prediction |
| RNA-seq support | Fraction of introns and exons supported by transcript reads | Evidence-based sanity check |
| Manual review | Visual inspection of selected loci | Apollo, JBrowse, IGV |

The Annotation Edit Distance used by MAKER is:

$$AED = 1-\frac{SN+SP}{2},\qquad SN=\frac{TP}{TP+FN},\quad SP=\frac{TP}{TP+FP}$$

where $SN$ and $SP$ are the sensitivity and specificity of the gene model against aligned evidence. $AED=0$ indicates perfect agreement and $AED=1$ indicates none. A frequently quoted benchmark is that a well-annotated genome has at least 90% of gene models with $AED\le 0.5$.

```bash
busco -i proteins.faa -l eukaryota_odb10 -m proteins -o busco_prot
agat_sp_statistics.pl --gff annotation.gff3 -o annotation_stats
```

Accuracy is measured at several levels (nucleotide, exon, transcript, and gene), and gene-level accuracy is much lower than nucleotide-level accuracy because a single wrong exon boundary makes the gene incorrect.

### Release, Submission, and Versioning

- **Archiving:** raw reads go to SRA, ENA, or DDBJ. The assembly goes to GenBank, ENA, or DDBJ under a BioProject and BioSample, and the annotation can be submitted with the assembly using tools such as table2asn.
- **Identifiers:** locus tags use a registered prefix, and gene and transcript IDs are stable across versions.
- **Assembly accessions:** versioned (e.g., `GCA_` for GenBank and `GCF_` for RefSeq), and each assembly update has a new version.
- **Reference annotation releases:** NCBI RefSeq annotation releases, Ensembl releases, and GENCODE (for human and mouse) are versioned. For human transcripts, MANE Select identifies one matched RefSeq–Ensembl transcript per protein-coding gene.
- **Validation before submission:** screen for contamination, check gap and N-run formatting, confirm no internal stop codons in CDS, verify start and stop codons, and validate the GFF3.
- **Reproducibility:** record tool versions, parameters, and container images. Workflow managers (Snakemake, Nextflow) make pipelines portable.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Assembly much larger than the estimated size with duplicate-like regions | Uncollapsed haplotypes in a heterozygous genome | Purge haplotigs, use phased assembly options, confirm with $k$-mer plots |
| Assembly smaller than expected, with unusually high-coverage contigs | Collapsed repeats | Use longer reads, check coverage depth, inspect repeat families |
| Many small contigs | Low coverage, low read length, high error, or contamination | Add data, tune parameters, filter contaminants |
| Chromosome-scale scaffolds with off-diagonal Hi-C signal | Misjoins or inversions | Manual curation in Hi-C map viewers |
| Many frameshifted gene models and missing BUSCOs despite high N50 | Residual indel errors, especially in homopolymers (ONT) | Polish with accurate reads, re-evaluate QV |
| Gene models overlapping repeats or encoding transposase domains | Insufficient repeat masking | Rebuild the repeat library and re-mask, filter models with TE domains |
| Fused or split gene models | Poor UTR or splice evidence, assembly breaks | Add RNA evidence including long reads, check assembly continuity |
| Bacterial genome with unrealistic gene count | Wrong genetic code or short-ORF overprediction | Select the correct translation table, set minimum gene length |
| Foreign genes in an annotation | Contamination | Screen with taxonomy-aware tools, remove contaminant contigs |
| Mitochondrial genes annotated on nuclear scaffolds | NUMTs | Annotate as NUMTs or pseudogenes, check coverage |
| Annotation differs sharply from a related species | Missed lineage-specific genes, or assembly problems | Add species-specific RNA-seq, compare synteny |

### Emerging Directions

- **Telomere-to-telomere and haplotype-resolved assemblies at scale:** population-scale pangenome projects and biodiversity programmes increasingly target chromosome-level, phased reference genomes.
- **Pangenome-aware annotation:** annotating each haplotype and representing gene presence–absence variation across individuals, rather than one linear reference.
- **Deep-learning annotation:** neural gene finders (e.g., Helixer, Tiberius) and protein language and structure models for function prediction. [Inference] These methods will likely become standard components of annotation pipelines, though their accuracy across divergent clades and for non-model organisms is still being benchmarked.
- **Improved long-read accuracy and methylation-aware assembly:** direct detection of base modifications supports epigenome annotation without separate assays.
- **Automated, containerised pipelines:** standardised workflows reduce inconsistency between laboratories, and public annotation services (such as NCBI and Ensembl pipelines) provide uniform gene sets across many species.

**Key Points**

- Estimate genome size, heterozygosity, and repeat content with $k$-mer analysis before choosing a strategy.
- Select data types by goal: HiFi for accurate contigs, ultra-long ONT for repeats, Hi-C for chromosome-scale scaffolds, RNA-seq and protein data for annotation.
- de Bruijn graphs suit short, accurate reads, while OLC, string-graph, and repeat-graph methods suit long reads. Modern haplotype-aware assemblers combine long reads with Hi-C or parental data.
- Evaluate assemblies with N50/NG50, BUSCO, QV, $k$-mer completeness, and Hi-C maps together, and curate manually before release.
- Mask repeats before gene prediction, integrate multiple lines of evidence, and filter repeat-derived and weakly supported models.
- Assess annotation using BUSCO, OMArk, AED, and manual inspection, and document tool versions for reproducibility.
- Submit data to INSDC databases with consistent identifiers and versioned releases.

**Conclusion**

Genome assembly converts sequencing reads into contiguous chromosome-scale sequence by resolving graph structure, repeats, and haplotypes, and annotation converts that sequence into a catalogue of repeats, genes, and functions. The quality of each stage limits the next: contiguous, accurate assemblies yield complete gene models, and rich transcript and protein evidence yields reliable annotation. As long-read technologies, Hi-C scaffolding, pangenome methods, and deep-learning annotation mature, the field is moving from single draft references toward complete, phased, consistently annotated genomes for many individuals and species.

**Related Topics**

- Genome sequencing projects and reference genome standards
- Next-generation and long-read sequencing technologies
- de Bruijn graph and string graph algorithms
- Hi-C, chromosome conformation capture, and 3D genome organisation
- Haplotype phasing and trio binning
- Pangenomes and graph genome references
- Transposable elements and repeat biology
- Gene prediction algorithms and hidden Markov models
- RNA-seq alignment, transcript assembly, and isoform analysis
- Gene Ontology, KEGG, and functional enrichment analysis
- Comparative genomics, synteny, and orthology inference
- Metagenomics and metagenome-assembled genomes
- Biological sequence databases and file formats (FASTA, FASTQ, SAM/BAM, GFF3, VCF)
- Genome browsers and manual curation tools (JBrowse, IGV, Apollo)