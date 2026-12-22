## Pangenomes


### Definition and Core Concepts

A **pangenome** is the complete set of genomic sequences found across a defined collection of individuals, such as strains, accessions, or haplotypes from a species or clade. The term was introduced by Tettelin and colleagues in 2005 in a study of *Streptococcus agalactiae*. They found that no single genome captured the species' gene repertoire. The idea has since been extended from bacterial gene content to base-level, graph-structured representations of eukaryotic genomes, including humans.

The concept exists to correct two limitations of a **single linear reference genome**:

- **Reference bias:** reads and variants that differ from the reference are mapped, called, or genotyped less accurately.
- **Missing sequence:** sequence present in other individuals but absent from the reference (novel insertions, structural variants, lineage-specific genes) is invisible to reference-based analyses.

**Key Points**

- A pangenome describes variation across a *population or clade*, not a single individual.
- It can be represented at the level of genes (presence/absence), k-mers, or full sequence graphs.
- Its size depends on sampling, genome quality, annotation, and the clustering method, not only on biology.
- Different taxa (bacteria, plants, animals) show very different pangenome structure and evolutionary drivers.

### Historical Development

| Period | Milestone |
| --- | --- |
| 2005 | Tettelin et al. define the bacterial pangenome (core vs. dispensable genome) and model its growth. |
| 2005–2010 | Open vs. closed pangenome models; comparative genomics of *E. coli*, *Streptococcus*, *Prochlorococcus*. |
| 2010–2015 | Plant "pan-genomes" and PAV (presence/absence variation) studies in maize and other crops; genomic fluidity metrics. |
| 2015–2020 | Long-read sequencing enables multiple high-quality assemblies; super-pangenomes (cross-species); sequence-graph tools (vg, Minigraph). |
| 2020–2023 | Graph pangenome builders (Minigraph-Cactus, PGGB); the Human Pangenome Reference Consortium (HPRC) first release; telomere-to-telomere (T2T) assemblies. |
| 2023–present | Larger haplotype-resolved collections, pangenome-aware variant calling, graph-based GWAS, pangenome-based annotation and indexing. Check current consortium releases for up-to-date sample counts. |

### Pangenome Composition

#### Frequency Classes

Genes (or gene families, or sequence segments) are classified by the fraction of genomes that carry them:

| Class | Typical definition (Roary/Panaroo-style convention) | Typical function |
| --- | --- | --- |
| **Core** | Present in ≥99% of genomes | Housekeeping, replication, translation, central metabolism |
| **Soft-core** | 95–99% | Near-universal genes affected by assembly or annotation gaps |
| **Shell** (intermediate) | 15–95% | Niche adaptation, regulation, secondary metabolism |
| **Cloud** (rare) | <15% | Mobile elements, phage, strain-specific genes |
| **Unique / singleton** | Exactly one genome | Recent acquisitions, annotation artifacts, contamination |

These thresholds are conventions. Other tools and studies use different cutoffs, so reported "core" sizes are not directly comparable across studies.

The **gene frequency spectrum** (the count of gene families versus the number of genomes carrying them) typically has a characteristic **U shape**. Many families are rare, many are universal, and few are intermediate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Gene frequency spectrum of a pangenome</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">(svg_diagram) Gene frequency spectrum with cloud, shell, and core classes</text>
<line x1="60" y1="300" x2="595" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="70" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<rect x="70" y="150" width="39" height="150" fill="#e08a2c" />
<rect x="113" y="230" width="39" height="70" fill="#e08a2c" />
<rect x="156" y="255" width="39" height="45" fill="#4a7fd0" />
<rect x="199" y="268" width="39" height="32" fill="#4a7fd0" />
<rect x="242" y="275" width="39" height="25" fill="#4a7fd0" />
<rect x="285" y="280" width="39" height="20" fill="#4a7fd0" />
<rect x="328" y="282" width="39" height="18" fill="#4a7fd0" />
<rect x="371" y="280" width="39" height="20" fill="#4a7fd0" />
<rect x="414" y="274" width="39" height="26" fill="#4a7fd0" />
<rect x="457" y="262" width="39" height="38" fill="#4a7fd0" />
<rect x="500" y="240" width="39" height="60" fill="#3a9a5b" />
<rect x="543" y="100" width="39" height="200" fill="#3a9a5b" />
<text x="111" y="138" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Cloud</text>
<text x="326" y="245" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Shell</text>
<text x="541" y="88" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Core</text>
<text x="327" y="335" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Number of genomes containing the gene family (1 to N)</text>
<text x="20" y="185" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor" transform="rotate(-90 20 185)">Number of gene families</text>
<text x="90" y="318" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">1</text>
<text x="562" y="318" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">N</text>
</svg>

#### Open vs. Closed Pangenomes

A pangenome is **open** if sampling additional genomes keeps adding new gene families without bound, and **closed** if the total saturates.

Following Heaps' law, the number of *new* gene families discovered when the $N$-th genome is added is modeled as:

$$n(N) = \kappa N^{-\alpha}$$

- $\alpha \le 1$: open pangenome (new genes keep accumulating).
- $\alpha > 1$: closed pangenome (new gene discovery converges to zero).

An equivalent formulation models the cumulative pangenome size as a power law:

$$P(N) = \kappa N^{\gamma}, \quad \gamma = 1 - \alpha, \quad 0 < \gamma < 1 \Rightarrow \text{open}$$

The **core genome size** typically decays toward an asymptote as genomes are added, commonly fit with an exponential:

$$C(N) = a\,e^{-N/\tau} + \Omega$$

where $\Omega$ estimates the asymptotic core size.

**Genomic fluidity** (Kislyuk et al., 2011) quantifies gene-content dissimilarity between genome pairs. For genomes $i$ and $j$, with $U_i$ and $U_j$ the numbers of gene families unique to each genome of the pair and $M_i$ and $M_j$ the total family counts:

$$\phi_{ij} = \frac{U_i + U_j}{M_i + M_j}, \qquad \phi = \frac{2}{N(N-1)} \sum_{i<j} \phi_{ij}$$

For the accessory genome, a presence/absence **Jaccard distance** between genomes $A$ and $B$ is also common:

$$d_J(A,B) = 1 - \frac{|A \cap B|}{|A \cup B|}$$

Fitted $\alpha$ values depend strongly on which genomes are sampled, how orthologs are clustered, and how annotation errors are handled. Treat them as descriptive, not as fixed species constants.

### Evolutionary Drivers of Pangenome Structure

Several processes shape what ends up in the core, shell, and cloud:

- **Horizontal gene transfer (HGT):** movement of DNA between organisms by mechanisms other than vertical inheritance (conjugation, transformation, transduction). It is the dominant driver of accessory gene content in many bacteria and archaea.
- **Mobile genetic elements (MGEs):** plasmids, prophages, integrative conjugative elements, insertion sequences, and transposons carry and shuffle accessory genes.
- **Gene gain and loss:** deletions, pseudogenization, and de novo gene birth.
- **Gene duplication:** produces paralogs and copy-number variation (CNV). Orthology clustering must separate recent paralogs from true orthologs.
- **Structural variation (SV):** insertions, deletions, inversions, translocations, and duplications ≥50 bp. In eukaryotes, transposable elements are major SV generators.
- **Population-level processes:** effective population size, recombination rate, selection, and lifestyle (free-living vs. host-restricted) strongly influence pangenome size.
- **Polyploidy and hybridization (plants):** subgenome structure (e.g., in wheat) and introgression produce PAV across accessions.
- **Domestication and breeding bottlenecks:** can remove adaptive variation present in wild relatives, motivating **super-pangenomes** that include wild species.

Two broad hypotheses are debated for why prokaryotic pangenomes are large:

1. **Adaptive models:** accessory genes are maintained because they provide niche-specific advantages.
2. **Neutral or nearly neutral models:** accessory genes largely turn over through gain and loss with weak selection, so many are transient. For example, the "infinitely many genes" model of Collins and Higgs.

[Inference] Real pangenomes likely reflect a mixture of both regimes, varying by gene, lineage, and ecology.

### Representations

#### Gene-Centric Representations

The most common bacterial representation is a **presence/absence matrix** $X \in \{0,1\}^{G \times N}$ of $G$ gene families by $N$ genomes, where $X_{gi}=1$ if genome $i$ contains family $g$. Gene families are obtained by clustering predicted proteins or genes by sequence similarity, often combined with gene-neighborhood (synteny) information.

#### Sequence-Centric Representations

```mermaid
flowchart LR
    P["Pangenome representations"] --> G1["Gene-centric"]
    P --> S1["Sequence-centric"]
    G1 --> G2["Presence-absence matrix"]
    G1 --> G3["Gene family clusters"]
    S1 --> L1["Linear: reference plus novel sequence"]
    S1 --> K1["k-mer: de Bruijn graph"]
    S1 --> V1["Variation graph: nodes, edges, paths"]
    V1 --> V2["Reference-guided: Minigraph-Cactus"]
    V1 --> V3["Reference-free: PGGB"]
```

| Representation | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Linear (reference + novel contigs)** | A reference genome supplemented by sequences absent from it | Simple; works with standard aligners | Loses context of where novel sequence sits; poor representation of nested or complex variation |
| **Colored/compacted de Bruijn graph** | Nodes are unitigs of $k$-mers; colors indicate genomes | Fast, assembly-agnostic, scalable to many bacterial genomes | Loses long-range structure; $k$ affects resolution |
| **Variation graph (sequence graph)** | Nodes hold sequences, edges connect adjacent segments, paths encode each haplotype | Encodes SNPs, indels, and SVs in one structure; reduces reference bias | Complex indexing, repeats and cycles complicate alignment and coordinates |

#### Variation Graph Terminology

A **variation graph** is a bidirected graph $G = (V, E)$ where each node $v \in V$ is labeled with a non-empty DNA string $\ell(v)$, and edges join node *sides* (so nodes can be traversed in either orientation). A **path** (or **walk**) is a sequence of oriented nodes that spells out a haplotype sequence. Key terms:

- **Bubble / snarl:** a subgraph where paths diverge and then reconverge, representing a variant site (a SNP, an indel, or a nested complex locus).
- **Chain:** a series of snarls arranged along the graph backbone.
- **Reference path:** a designated path (e.g., GRCh38 or CHM13) used for coordinate systems and for projecting results back to linear space.
- **PanSN naming:** sequences named `sample#haplotype#contig` so that tools can group contigs by sample and haplotype.

#### Graph File Formats

| Format | Purpose |
| --- | --- |
| **GFA** (1.0, 1.1, 2.0) | Text format for sequence graphs (segments `S`, links `L`, paths `P`, walks `W`) |
| **rGFA** | Reference-anchored GFA variant used by Minigraph (adds stable coordinates to segments) |
| **GBZ / GBWT** | Compressed graph and haplotype index used by vg |
| **GAM / GAF** | Alignments to graphs (GAF is the text, PAF-like format) |
| **VCF** | Variants projected against a reference path; can include allele traversal annotations |
| **OG** | ODGI's in-memory-optimized graph format |

**Example**

A minimal GFA 1.1 graph with one SNP-like bubble (real files are tab-separated; columns are shown here with spaces for readability):



```
H  VN:Z:1.1
S  1  ACGT
S  2  A
S  3  G
S  4  TTCA
L  1  +  2  +  0M
L  1  +  3  +  0M
L  2  +  4  +  0M
L  3  +  4  +  0M
W  sampleA  1  chr1  0  9  >1>2>4
W  sampleB  1  chr1  0  9  >1>3>4
```

**Output**

Two haplotype walks spell `ACGTATTCA` (sampleA) and `ACGTGTTCA` (sampleB). Nodes 1 and 4 are shared; nodes 2 and 3 form the bubble encoding the A/G difference.

### Construction Methods

```mermaid
flowchart TD
    A["Collect genomes: isolates, assemblies, haplotype-resolved long-read assemblies"] --> B["Quality control: completeness, contamination, contiguity"]
    B --> C{"Genome scale and goal"}
    C -->|"Prokaryote gene content"| D["Annotate genes: Bakta or Prokka"]
    D --> E["Cluster orthologs: Panaroo, Roary, PPanGGOLiN"]
    E --> F["Presence-absence matrix"]
    C -->|"Eukaryote sequence variation"| G["Whole-genome alignment or all-vs-all mapping"]
    G --> H["Graph induction: Minigraph-Cactus or PGGB"]
    H --> I["Graph indexing: GBZ, GBWT, ODGI"]
    F --> J["Downstream: openness, phylogeny, pan-GWAS"]
    I --> K["Downstream: read mapping, genotyping, annotation projection"]
```

#### Prokaryotic Gene-Based Pipelines

1. **Assembly QC:** assess completeness and contamination (CheckM/CheckM2, BUSCO, QUAST). Contaminated or fragmented assemblies inflate the cloud genome.
2. **Annotation:** Bakta or Prokka produce GFF3 files. Using a *consistent* annotation pipeline across all genomes is critical, because inconsistent gene calling creates spurious presence/absence differences.
3. **Clustering:** group genes into families. Tools include Roary, Panaroo, PPanGGOLiN, OrthoFinder, MMseqs2 or CD-HIT-based workflows, PEPPAN, and Anvi'o.
   - **Roary** clusters with BLASTP or similar and uses gene neighborhood information.
   - **Panaroo** builds a pangenome graph and applies graph-based error correction for fragmented genes, contamination, and annotation errors.
   - **PPanGGOLiN** partitions the pangenome into persistent, shell, and cloud using a statistical model that also uses gene-neighborhood information.
4. **Analysis:** core-genome alignment and phylogeny, pangenome curves, accessory genome clustering, and pan-GWAS.

**Example**

```bash
# 1. Annotate each assembly consistently
for f in assemblies/*.fna; do
  id=$(basename ''$f" .fna)
  bakta --db bakta_db --output bakta/"$id'' --prefix ''$id" --threads 8 "$f"
done

# 2. Build the pangenome (strict cleaning removes likely artifacts)
panaroo -i bakta/*/*.gff3 -o panaroo_out \
        --clean-mode strict --remove-invalid-genes \
        -a core --aligner mafft --core_threshold 0.98 -t 16

# 3. Phylogeny from the core-gene alignment
iqtree2 -s panaroo_out/core_gene_alignment.aln -m GTR+G -B 1000 -T AUTO

# 4. Pan-GWAS: associate gene presence/absence with a phenotype
scoary -g panaroo_out/gene_presence_absence.csv -t traits.csv -o scoary_out
```

**Output**

Panaroo writes, among other files, a gene presence/absence table (`gene_presence_absence.csv` and `.Rtab`), a representative `pan_genome_reference.fa`, a core gene alignment, a pangenome graph (`final_graph.gml`), and `summary_statistics.txt` with counts of core, soft-core, shell, and cloud genes. Output file names and options can vary between tool versions.

#### Eukaryotic and Graph-Based Pipelines

Eukaryotic pangenomes are usually built from several high-quality, ideally haplotype-resolved assemblies. Common strategies:

- **Iterative assembly and mapping ("map-to-pan"):** map reads from many accessions to a reference, assemble unmapped reads, and add the novel sequence to a growing supplement. This approach is inexpensive but loses positional context.
- **Multiple whole-genome assemblies + gene-family clustering:** produces PAV and CNV catalogs of genes, widely used in crop plants.
- **Graph construction from assemblies:** the current approach for base-level pangenomes.

| Tool | Approach | Notes |
| --- | --- | --- |
| **Minigraph** | Iteratively adds SVs (generally ≥50 bp) to a reference-anchored graph using long-read-style mapping | Output is rGFA; fast; does not represent small variants |
| **Minigraph-Cactus** | Uses Minigraph for SV structure, then the Cactus aligner for base-level alignment; clips and filters | Reference-guided; outputs GFA, VCF, GBZ, and indexes for vg Giraffe; used for the HPRC release |
| **PGGB** (PanGenome Graph Builder) | All-vs-all alignment with wfmash, graph induction with seqwish, normalization with smoothxg and GFAffix | Reference-free; unbiased graph; more computationally demanding and sensitive to parameters |
| **vg construct / autoindex** | Builds graphs from a reference and VCF | Useful when variants already exist; limited by the input variant set |
| **Bifrost / GGCAT** | Compacted (colored) de Bruijn graphs from assemblies or reads | Scales to thousands of bacterial genomes |

**Example**

Building a graph with Minigraph-Cactus (command-line flags may differ between Cactus versions):

```bash
# seqfile.txt: tab-separated "name<TAB>path"; haplotypes of diploid samples
# are commonly given as name.1 and name.2 entries
cactus-pangenome ./jobstore ./seqfile.txt \
    --outDir ./pangenome_out --outName mypan \
    --reference GRCh38 \
    --gbz --gfa --giraffe --vcf \
    --maxCores 32
```

Building a reference-free graph with PGGB (inputs use PanSN naming, are bgzip-compressed, and are indexed with `samtools faidx`):

```bash
# all_haplotypes.fa.gz contains headers like  HG002#1#chr20
pggb -i all_haplotypes.fa.gz -o pggb_out \
     -n 10 -p 95 -s 10000 -t 32 -V 'HG002:#' -m
```

Here `-n` is the number of haplotypes, `-p` the minimum percent identity for mapping, `-s` the segment length, and `-V` requests a VCF relative to the named reference sample. Choose `-p` and `-s` according to expected divergence; poor choices can fragment or over-collapse the graph.

**Output**

Typical outputs include a smoothed GFA graph, a VCF of variants projected onto the reference paths, and diagnostic plots or a MultiQC report. Inspect the graph with ODGI:

```bash
odgi build -g pggb_out/graph.gfa -o graph.og
odgi stats -i graph.og -S      # nodes, edges, total length, path count
odgi viz -i graph.og -o graph.png
```

### Mapping, Genotyping, and Variant Calling on Graphs

Aligning reads to a graph generalizes standard alignment: a read is aligned to a *path* through the graph rather than to a single linear string. Exact sequence-to-graph alignment has quadratic-style complexity. Equi et al. showed that, unless the Strong Exponential Time Hypothesis fails, no $O((m|E|)^{1-\epsilon})$ algorithm exists for a read of length $m$ and a graph with $|E|$ edges. Practical tools therefore use seeds (minimizers), chaining, and heuristics.

| Tool | Use |
| --- | --- |
| **vg Giraffe** | Fast short-read mapping to variation graphs; uses a GBZ graph plus haplotype information (GBWT) to restrict alignments to plausible haplotype combinations |
| **vg map / GraphAligner / Minigraph** | Long-read and general sequence-to-graph alignment |
| **vg call, vg deconstruct** | Genotyping known snarls; extracting variants from graph paths |
| **PanGenie, Paragraph, GraphTyper2** | k-mer- or graph-based genotyping of known SVs and small variants |
| **Pandora** | Pan-genome-based variant discovery in bacteria |

**Example**

```bash
# Map paired-end short reads with Giraffe (index files are commonly auto-detected
# when they share a basename; exact behavior depends on the vg version)
vg giraffe -Z mypan.gbz -f sample_1.fq.gz -f sample_2.fq.gz -t 16 > sample.gam

# Compute read support and genotype variants
vg pack -x mypan.gbz -g sample.gam -Q 5 -o sample.pack
vg call mypan.gbz -k sample.pack -s SAMPLE -t 8 > sample.vcf

# Extract variants from the graph itself relative to a reference path
vg deconstruct -p GRCh38#0#chr20 mypan.gbz > pangenome_variants.vcf
```

**Output**

`sample.vcf` contains genotypes of variants represented in the graph, including SVs that a linear-reference pipeline could not represent. Coordinates are expressed on a reference path, so downstream tools that expect linear coordinates can still be used.

### Statistical and Computational Analysis

Typical analyses:

1. **Gene frequency classification** (core, soft-core, shell, cloud).
2. **Rarefaction curves** for pangenome and core size, with random genome orderings.
3. **Fitting Heaps' law** to estimate openness.
4. **Clustering** of genomes by accessory gene content.
5. **Core-genome phylogeny** (IQ-TREE, RAxML-NG, FastTree); recombination-aware methods such as Gubbins or ClonalFrameML for bacteria.
6. **Gene gain/loss reconstruction** with birth-death or ancestral-state models (e.g., Count, GLOOME, Pagel-style models).
7. **Pan-GWAS:** associate gene presence/absence, k-mers, or graph variants with phenotypes while controlling for population structure (Scoary, treeWAS, pyseer).
8. **Pangenome size estimation** with richness estimators (e.g., Chao lower bound, available in R's `micropan`).

**Example**

```python
import numpy as np
import pandas as pd
from scipy.optimize import curve_fit

# genes x genomes binary matrix (Roary/Panaroo .Rtab: first column = gene, then 1/0)
pa = pd.read_csv("gene_presence_absence.Rtab", sep="\t", index_col=0)
X = pa.to_numpy(dtype=np.int32)
n_genes, n_genomes = X.shape
ks = np.arange(1, n_genomes + 1)

# 1. Frequency classes (thresholds follow the common Roary-style convention)
freq = X.sum(axis=1) / n_genomes
classes = pd.cut(freq, bins=[0, 0.15, 0.95, 0.99, 1.0],
                 labels=["cloud", "shell", "soft-core", "core"])
print(classes.value_counts().reindex(["core", "soft-core", "shell", "cloud"]))

# 2. Rarefaction by random genome orderings
rng = np.random.default_rng(42)
n_perm = 200
pan = np.empty((n_perm, n_genomes))
core = np.empty((n_perm, n_genomes))
for p in range(n_perm):
    order = rng.permutation(n_genomes)
    cum = np.cumsum(X[:, order], axis=1)   # genomes (among first k) carrying each gene
    pan[p] = (cum > 0).sum(axis=0)         # families seen in at least one genome
    core[p] = (cum == ks).sum(axis=0)      # families seen in all k genomes

pan_mean, core_mean = pan.mean(axis=0), core.mean(axis=0)

# 3. Heaps' law fit: P(N) = kappa * N^gamma   (open pangenome if 0 < gamma < 1)
def heaps(N, kappa, gamma):
    return kappa * np.power(N, gamma)

(kappa, gamma), _ = curve_fit(heaps, ks, pan_mean,
                              p0=(pan_mean[0], 0.3), maxfev=10000)
alpha = 1.0 - gamma
print(f"kappa={kappa:.1f}  gamma={gamma:.3f}  alpha={alpha:.3f}")
print("Open pangenome" if alpha <= 1 else "Closed pangenome")

# 4. Exponential decay of core genome size: C(N) = a*exp(-N/tau) + omega
def core_decay(N, a, tau, omega):
    return a * np.exp(-N / tau) + omega

(a, tau, omega), _ = curve_fit(core_decay, ks, core_mean,
                               p0=(core_mean[0], 5.0, core_mean[-1]), maxfev=10000)
print(f"Estimated asymptotic core size: {omega:.0f}")
```

**Output**

Illustrative output only (values depend entirely on the dataset):



```
core         2850
soft-core     310
shell        1900
cloud        6200
kappa=3100.0  gamma=0.320  alpha=0.680
Open pangenome
Estimated asymptotic core size: 2790
```

Because $P(N)$ is the cumulative sum of $n(N)$, the exponents are related ($\gamma = 1-\alpha$), but fits made directly to $n(N)$ versus $P(N)$ can give slightly different estimates of $\alpha$. Always state which curve was fit and with how many permutations.

### Pangenomes Across the Tree of Life

| Group | Examples | Typical findings |
| --- | --- | --- |
| **Bacteria and archaea** | *E. coli*, *Streptococcus*, *Salmonella*, *Prochlorococcus* | Often open pangenomes; the core is a small fraction of the pangenome and the accessory genome is dominated by MGEs. Reported core sizes of roughly a few thousand genes against pangenomes of tens of thousands of families, depending on sampling and clustering. Some host-restricted pathogens (e.g., *Mycobacterium tuberculosis*) show much more closed pangenomes. |
| **Fungi and yeast** | *Saccharomyces cerevisiae* (1,011-isolate collection), *Zymoseptoria tritici* | Accessory genes and accessory chromosomes, subtelomeric variation, introgressions |
| **Plants** | Maize, rice, soybean, tomato, barley, wheat, *Arabidopsis*, *Brassica* | Extensive PAV and CNV; transposable-element-driven SVs; super-pangenomes with wild relatives recover lost alleles; graph pangenomes reveal SVs linked to traits and "missing heritability" |
| **Animals** | Human, cattle, pig, chicken, dog | Fewer gene-level PAVs than plants; most added sequence is structural variation in repeats, segmental duplications, and complex loci |
| **Viruses and phages** | Phage and viral pangenomes | Highly mosaic genomes with extensive recombination and gene exchange |
| **Metagenomes** | Metapangenomes | Combine pangenomes with environmental abundance and recruitment data to study population structure in situ |

#### The Human Pangenome

The **Human Pangenome Reference Consortium (HPRC)** released a first draft pangenome in 2023 based on haplotype-resolved assemblies from 47 individuals (94 haplotypes) of diverse ancestry, using Minigraph-Cactus, PGGB, and Minigraph. Reported highlights include roughly 119 million base pairs of additional euchromatic polymorphic sequence relative to GRCh38, over a thousand additional gene duplications, and improved short-read variant discovery and SV genotyping when reads are mapped to the graph rather than to a linear reference. Exact figures vary by analysis, so consult the original publication for precise values. Larger releases adding more individuals have been described since, so check the consortium for current sample counts. The complete CHM13 telomere-to-telomere assembly supplies previously unresolved regions (centromeres, segmental duplications, acrocentric short arms) that make pangenome construction more complete.

### Challenges and Limitations

- **Annotation inconsistency:** different annotation pipelines or gene-calling thresholds create artificial gene differences and inflate the pangenome.
- **Assembly quality:** fragmented genes, misassemblies, and contamination masquerade as accessory content. Use strict QC.
- **Clustering thresholds:** sequence identity and coverage cutoffs, paralog splitting, and synteny use change family definitions and every downstream statistic.
- **Sampling bias:** pangenome size and openness estimates depend on how representative and phylogenetically diverse the sampled genomes are. Clonal outbreak samples understate diversity.
- **Complex regions:** centromeres, segmental duplications, and highly repetitive loci produce tangled graphs and ambiguous alignment.
- **Coordinate systems:** graph pangenomes have no single universal coordinate system. Reference paths, snarl-based coordinates, and projection ("surjection") are required to relate results to linear annotations.
- **Computational cost and tool maturity:** graph construction, indexing, and alignment need substantial memory and time. Many tools and formats are still evolving, so pipeline behavior can change across versions.
- **Ethical and equity considerations:** pangenome resources should reflect global genetic diversity and respect data-governance and consent norms, including those of Indigenous and other communities that contribute samples.

**Key Points**

- Pangenome size, openness ($\alpha$ or $\gamma$), and class boundaries are *methodology-dependent* quantities.
- Gene-centric pangenomes suit prokaryotic and comparative gene-content work. Graph pangenomes suit base-level variation, SVs, mapping, and genotyping.
- Reference-guided graphs (Minigraph-Cactus) are practical for annotation and downstream compatibility. Reference-free graphs (PGGB) reduce reference-induced bias but are costlier and need careful parameter choice.
- Consistent annotation, strict QC, and explicit documentation of clustering parameters are essential for reproducible results.
- Pangenome-aware mapping and genotyping reduce reference bias and recover variants invisible to a single reference.

**Conclusion**

A pangenome replaces the idea of "the" genome of a species with a structured description of all sequence variation observed across a sampled population. Its core, shell, and cloud components, its open or closed growth behavior, and its graph topology together describe how genomes gain, lose, and rearrange sequence over evolutionary time. As long-read, haplotype-resolved assemblies become routine, graph pangenomes are increasingly serving as the reference framework for mapping, variant calling, association studies, and evolutionary analysis across bacteria, plants, and animals.

**Related Topics**

- Orthology inference and gene family clustering
- Horizontal gene transfer and mobile genetic elements
- Structural variation and transposable elements
- Whole-genome alignment and synteny
- Telomere-to-telomere assemblies and haplotype phasing
- Graph genome data structures (GBWT, GBZ, ODGI, de Bruijn graphs)
- Pan-GWAS and graph-based association studies
- Super-pangenomes and crop genetic resources
- Metapangenomics and microbiome population genomics
- Gene gain/loss models and ancestral state reconstruction
- Pan-transcriptome, pan-proteome, and pan-epigenome