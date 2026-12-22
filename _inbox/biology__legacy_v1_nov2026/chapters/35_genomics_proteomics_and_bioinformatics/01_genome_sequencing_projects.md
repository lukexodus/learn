## Genome Sequencing Projects


### Introduction and Scope

A **genome sequencing project** is a coordinated effort to determine, assemble, and interpret the complete nucleotide sequence of the genome of an organism, a population, or a community of organisms. Such projects combine molecular biology (DNA extraction and library construction), engineering (sequencing instruments), computer science (assembly and annotation algorithms), and statistics (coverage and error modelling). Their outputs are reference genomes, annotated gene catalogues, variant catalogues, and open data resources.

**Key Points**

- Genome projects range from a 5.4 kb bacteriophage to a roughly 160 Gb fern genome, and from a single reference individual to millions of human participants.
- Project types include de novo assembly, resequencing, population sequencing, metagenomics, comparative genomics, and functional or epigenomic annotation.
- Technology progressed from Sanger capillary sequencing to short-read massively parallel sequencing, then to long-read sequencing. This progression drove cost reductions of several orders of magnitude.
- Open data release, community standards, and ethical frameworks are as important to project success as sequencing technology.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Genome | The complete set of genetic material of an organism (nuclear, organellar, and plasmid or viral DNA/RNA as applicable). |
| Reference genome | A curated, representative assembled sequence used as a coordinate system for alignment and annotation. |
| De novo assembly | Reconstruction of a genome from reads without using a prior reference. |
| Resequencing | Sequencing individuals and aligning reads to an existing reference to find variants. |
| Read | A single sequence output from an instrument, typically with per-base quality scores. |
| Contig | A contiguous assembled sequence with no gaps. |
| Scaffold | Ordered, oriented contigs separated by gaps of estimated size (stretches of `N`). |
| Coverage (depth) | Average number of reads covering each base position. |
| Draft vs. finished | Draft assemblies contain gaps and residual errors. Finished sequence is high-accuracy (for example, at most about 1 error per 10,000 bases) with gaps closed or defined. |
| Telomere-to-telomere (T2T) | An assembly where each chromosome is a single gapless sequence from one telomere to the other. |
| Pangenome | A collection of genomes from many individuals, represented as a graph or set of haplotypes. For bacteria, it is the union of all genes found across strains of a species. |
| Annotation | Assigning biological features (genes, exons, repeats, regulatory elements, function) to genome coordinates. |
| Synteny | Conserved gene order across species or strains. |
| C-value | The haploid DNA content of a nucleus. Its poor correlation with organismal complexity is called the C-value paradox (or enigma). |

Phred quality scores express base-call confidence:

$$Q = -10\log_{10}(P_e)$$

where $P_e$ is the estimated probability that the base call is wrong. $Q20$ corresponds to $P_e = 0.01$ and $Q30$ to $P_e = 0.001$. $Q40$ corresponds to $P_e = 0.0001$, meaning one error per 10,000 bases.

### Historical Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 300" width="100%" role="img" aria-label="Timeline of landmark genome sequencing milestones">
<text x="500" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Milestones in Genome Sequencing (svg_diagram)</text>
<line x1="40" y1="150" x2="960" y2="150" stroke="#888888" stroke-width="3" />
<line x1="60" y1="150" x2="60" y2="115" stroke="#888888" />
<circle cx="60" cy="150" r="6" fill="#2a7ab0" />
<text x="60" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">1977</text>
<text x="60" y="92" text-anchor="middle" font-size="11" fill="currentColor">phiX174</text>
<text x="60" y="78" text-anchor="middle" font-size="11" fill="currentColor">(5.4 kb)</text>
<line x1="148" y1="150" x2="148" y2="185" stroke="#888888" />
<circle cx="148" cy="150" r="6" fill="#2a7ab0" />
<text x="148" y="202" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">1995</text>
<text x="148" y="218" text-anchor="middle" font-size="11" fill="currentColor">H. influenzae</text>
<text x="148" y="232" text-anchor="middle" font-size="11" fill="currentColor">(first free-living)</text>
<line x1="236" y1="150" x2="236" y2="115" stroke="#888888" />
<circle cx="236" cy="150" r="6" fill="#2a7ab0" />
<text x="236" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">1996</text>
<text x="236" y="92" text-anchor="middle" font-size="11" fill="currentColor">S. cerevisiae</text>
<text x="236" y="78" text-anchor="middle" font-size="11" fill="currentColor">(first eukaryote)</text>
<line x1="324" y1="150" x2="324" y2="185" stroke="#888888" />
<circle cx="324" cy="150" r="6" fill="#2a7ab0" />
<text x="324" y="202" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">1998</text>
<text x="324" y="218" text-anchor="middle" font-size="11" fill="currentColor">C. elegans</text>
<text x="324" y="232" text-anchor="middle" font-size="11" fill="currentColor">(first animal)</text>
<line x1="412" y1="150" x2="412" y2="115" stroke="#888888" />
<circle cx="412" cy="150" r="6" fill="#2a7ab0" />
<text x="412" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2000</text>
<text x="412" y="92" text-anchor="middle" font-size="11" fill="currentColor">Drosophila,</text>
<text x="412" y="78" text-anchor="middle" font-size="11" fill="currentColor">Arabidopsis</text>
<line x1="500" y1="150" x2="500" y2="185" stroke="#888888" />
<circle cx="500" cy="150" r="6" fill="#c0504d" />
<text x="500" y="202" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2001</text>
<text x="500" y="218" text-anchor="middle" font-size="11" fill="currentColor">Human draft</text>
<text x="500" y="232" text-anchor="middle" font-size="11" fill="currentColor">(IHGSC, Celera)</text>
<line x1="588" y1="150" x2="588" y2="115" stroke="#888888" />
<circle cx="588" cy="150" r="6" fill="#c0504d" />
<text x="588" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2003</text>
<text x="588" y="92" text-anchor="middle" font-size="11" fill="currentColor">HGP declared</text>
<text x="588" y="78" text-anchor="middle" font-size="11" fill="currentColor">complete</text>
<line x1="676" y1="150" x2="676" y2="185" stroke="#888888" />
<circle cx="676" cy="150" r="6" fill="#2a7ab0" />
<text x="676" y="202" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2008</text>
<text x="676" y="218" text-anchor="middle" font-size="11" fill="currentColor">1000 Genomes</text>
<text x="676" y="232" text-anchor="middle" font-size="11" fill="currentColor">launched</text>
<line x1="764" y1="150" x2="764" y2="115" stroke="#888888" />
<circle cx="764" cy="150" r="6" fill="#2a7ab0" />
<text x="764" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2018</text>
<text x="764" y="92" text-anchor="middle" font-size="11" fill="currentColor">Earth BioGenome</text>
<text x="764" y="78" text-anchor="middle" font-size="11" fill="currentColor">Project launched</text>
<line x1="852" y1="150" x2="852" y2="185" stroke="#888888" />
<circle cx="852" cy="150" r="6" fill="#c0504d" />
<text x="852" y="202" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2022</text>
<text x="852" y="218" text-anchor="middle" font-size="11" fill="currentColor">T2T-CHM13</text>
<text x="852" y="232" text-anchor="middle" font-size="11" fill="currentColor">gapless human</text>
<line x1="940" y1="150" x2="940" y2="115" stroke="#888888" />
<circle cx="940" cy="150" r="6" fill="#c0504d" />
<text x="940" y="108" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">2023</text>
<text x="940" y="92" text-anchor="middle" font-size="11" fill="currentColor">HPRC pangenome</text>
<text x="940" y="78" text-anchor="middle" font-size="11" fill="currentColor">draft release</text>

<text x="500" y="280" text-anchor="middle" font-size="11" fill="currentColor">Events are evenly spaced for readability; the time axis is not to scale. Red markers denote human genome milestones.</text>

</svg>

### The Human Genome Project

#### Organisation and Goals

The Human Genome Project (HGP) was formally launched in 1990 under the US Department of Energy and the National Institutes of Health. It grew into an international consortium (the International Human Genome Sequencing Consortium, IHGSC) with major centres in the United States, the United Kingdom, Japan, France, Germany, and China. The stated goals were to:

1. Determine the sequence of the roughly 3 billion base pairs of the human haploid genome.
2. Identify all human genes.
3. Develop genetic and physical maps, and store data in public databases.
4. Develop sequencing and computational technology.
5. Address ethical, legal, and social implications (ELSI), which received a dedicated share of the budget.

The cost was approximately $2.7 billion in fiscal-year 1991 dollars, over about 13 years.

#### Public vs. Private Efforts

| Feature | Public consortium (IHGSC) | Celera Genomics (private, founded 1998) |
| --- | --- | --- |
| Strategy | Hierarchical clone-by-clone (BAC-based) with a physical map | Whole-genome shotgun (WGS), supported by public map data |
| Data release | Daily, pre-publication release under the 1996 Bermuda Principles | Controlled access under licensing terms |
| Draft publication | *Nature*, February 2001 | *Science*, February 2001 |
| Instrumentation | Capillary Sanger sequencers across many centres | Large capillary-sequencer facility |

A joint announcement of working drafts was made in June 2000. The "finished" euchromatic sequence was declared in April 2003, coinciding with the 50th anniversary of the DNA double-helix model, and the finished-sequence paper appeared in 2004.

#### Principal Findings

- The euchromatic genome is about 2.9 Gb, and the haploid genome about 3.1–3.2 Gb.
- Pre-HGP estimates of around 100,000 genes proved too high. Current curated catalogues contain roughly 19,000–20,000 protein-coding genes.
- Protein-coding exons make up only about 1–2% of the genome. At least half of the genome is repetitive or derived from transposable elements (Alu elements alone about 10%; LINE-1 about 17%).
- Two unrelated individuals differ at roughly 0.1% of nucleotide positions through single-nucleotide variants, with additional structural variation.
- About 8% of the genome (centromeres, telomeres, ribosomal DNA arrays, segmental duplications, and other heterochromatin) remained unresolved until long-read technology matured.

#### Reference Releases

| Release | Year | Notes |
| --- | --- | --- |
| NCBI Build 36 / hg18 | 2006 | Finished HGP-era reference |
| GRCh37 / hg19 | 2009 | Genome Reference Consortium (GRC) release |
| GRCh38 / hg38 | 2013 | Added alternate haplotype contigs, many gap fills |
| T2T-CHM13 v2.0 | 2022 | First complete human genome, about 3.055 Gb; derived from a haploid hydatidiform mole cell line; used PacBio HiFi and Oxford Nanopore ultra-long reads; added about 200 Mb of new sequence including all centromeric satellite arrays |
| HPRC pangenome (release 1) | 2023 | Draft pangenome of 47 individuals (94 haplotypes); later releases have expanded the panel |

### Sequencing Strategies

#### Hierarchical (Clone-by-Clone) Shotgun

1. Fragment genomic DNA into large pieces (100–200 kb) and clone them into bacterial artificial chromosomes (BACs).
2. Build a physical map (for example, by restriction-fingerprint overlap) to order clones.
3. Select a minimal tiling path of clones that spans the genome.
4. Shotgun-sequence each BAC and assemble it separately.
5. Merge BAC assemblies into chromosomes.

*Advantages:* simpler assembly of repeats within a BAC, locally contained errors. *Disadvantages:* labour-intensive mapping and cloning bias.

#### Whole-Genome Shotgun (WGS)

1. Randomly shear total genomic DNA and sequence reads from both ends of fragments of known size (paired ends or mate pairs).
2. Assemble all reads computationally together.
3. Use read-pair distances to order and orient contigs into scaffolds.

*Advantages:* fast and scalable, no mapping step. *Disadvantages:* repeats longer than the read or insert size can mis-assemble. Modern long-read WGS mitigates this.

```mermaid
flowchart TD
    subgraph H["Hierarchical clone-by-clone"]
        H1["Genomic DNA"] --> H2["Large-insert BAC library"]
        H2 --> H3["Physical map and fingerprint contigs"]
        H3 --> H4["Minimal tiling path"]
        H4 --> H5["Shotgun sequence each BAC"]
        H5 --> H6["Merge BAC assemblies"]
    end
    subgraph W["Whole-genome shotgun"]
        W1["Genomic DNA"] --> W2["Random shearing and size selection"]
        W2 --> W3["Sequence reads, paired ends"]
        W3 --> W4["Genome-wide assembly"]
        W4 --> W5["Scaffolding with read pairs, Hi-C, maps"]
    end
    H6 --> R["Reference genome"]
    W5 --> R
```

#### Coverage Mathematics (Lander–Waterman Model)

Let $N$ be the number of reads, $L$ the read length, and $G$ the genome size. Mean coverage is:

$$C = \frac{N \cdot L}{G}$$

Assuming reads are placed at random (Poisson sampling), the probability that a given base is covered by exactly $k$ reads is:

$$P(k) = \frac{C^{k}e^{-C}}{k!}$$

so the fraction of the genome with zero coverage is:

$$P(0) = e^{-C}$$

For a 3.1 Gb genome, 8× coverage leaves $e^{-8} \approx 3.4 \times 10^{-4}$ of bases uncovered, which is about 1 Mb in total. Real genomes deviate from the Poisson model because of GC-content bias, repeats, and cloning bias, so practical coverage targets are higher.

**Example**

```python
import math

def n50(lengths):
    """Return (N50, L50) for a list of contig lengths."""
    lengths = sorted(lengths, reverse=True)
    half = sum(lengths) / 2
    running = 0
    for i, length in enumerate(lengths, start=1):
        running += length
        if running >= half:
            return length, i

contigs = [80_000, 70_000, 50_000, 40_000, 30_000, 20_000, 10_000]
print("N50, L50:", n50(contigs))

for c in (1, 5, 8, 30):
    print(f"coverage {c:>2}x -> uncovered fraction {math.exp(-c):.3e}")
```

**Output**



```
N50, L50: (70000, 2)
coverage  1x -> uncovered fraction 3.679e-01
coverage  5x -> uncovered fraction 6.738e-03
coverage  8x -> uncovered fraction 3.355e-04
coverage 30x -> uncovered fraction 9.358e-14
```

The total assembly is 300 kb, so half is 150 kb. The two longest contigs (80 + 70 kb) reach 150 kb, hence N50 = 70 kb and L50 = 2.

### Sequencing Technology Generations

| Technology | Chemistry / principle | Typical read length | Per-base accuracy (raw) | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| Sanger (first generation) | Dideoxy chain termination, fluorescent labels, capillary electrophoresis | 500–1,000 bp | About 99.99% | Gold standard for validation and finishing | Low throughput, high cost per base |
| Illumina (second generation) | Sequencing by synthesis with reversible terminators on a flow cell | 50–300 bp (paired-end) | Above 99.9% | Very high throughput, low cost, mature tooling | Short reads, repeat resolution, GC bias |
| 454 pyrosequencing, Ion Torrent | Light or pH detection of nucleotide incorporation | 100–700 bp | Variable | Early massively parallel platforms | Homopolymer errors (454 instruments are discontinued) |
| PacBio HiFi (third generation) | Single-molecule real-time (SMRT) sequencing, circular consensus | 10–25 kb | Above 99.9% after consensus | Long and accurate reads, phasing, structural variants | Higher DNA input and cost than short reads |
| Oxford Nanopore | Ionic current changes as DNA passes through a protein nanopore | Hundreds of bp to over 1 Mb | Roughly 95–99.5%+ depending on chemistry and basecaller | Ultra-long reads, direct methylation detection, portable devices | Error profile depends on chemistry and software version |
| Scaffolding technologies | Hi-C proximity ligation, optical mapping, Strand-seq | n/a | n/a | Chromosome-scale scaffolding, phasing | Require additional library preparation |

Performance figures depend on chemistry versions, software releases, and sample quality, and these values change as platforms are updated. Several newer platforms (for example, from Element Biosciences, MGI/BGI, and Ultima Genomics) compete on cost per genome. Vendor-reported figures of a few hundred US dollars per human genome should be regarded as [Unverified] for any specific lab or workflow.

**Cost trajectory (approximate):** sequencing a human genome fell from roughly $100 million around 2001 to about $1 million by 2008, and below $1,000 by the early 2020s. This decline outpaced Moore's law from about 2007 onward, when massively parallel sequencing arrived.

### Assembly, Finishing, and Quality Assessment

#### Assembly Paradigms

| Paradigm | Idea | Typical tools | Best suited to |
| --- | --- | --- | --- |
| Overlap–Layout–Consensus (OLC) | Compute read overlaps, lay them out as a graph, derive consensus | Celera Assembler, Canu, hifiasm (string-graph variant) | Long reads |
| de Bruijn graph | Break reads into $k$-mers, find an Eulerian-like path through the $k$-mer graph | Velvet, SOAPdenovo, SPAdes, ABySS | Short reads |
| Repeat-graph assembly | Build and resolve a graph of repeats from long, noisy reads | Flye | Nanopore reads |
| Reference-guided alignment | Map reads to a reference and call differences | BWA-MEM2, minimap2, GATK, DeepVariant | Resequencing |

After contig assembly, scaffolding with paired-end, Hi-C, or optical-map data (for example, YaHS or 3D-DNA) orders contigs into chromosome-scale sequences. Polishing (for example, Racon or Medaka) corrects residual base errors, and manual curation resolves misjoins.

#### Assembly Quality Metrics

- **Contiguity:** N50 and L50 (see the worked example above), and NG50, which uses the expected genome size instead of the assembly total as the denominator.
- **Completeness:** BUSCO scores the fraction of expected single-copy orthologs found. $k$-mer completeness compares assembly $k$-mers to read $k$-mers.
- **Correctness:** QV (consensus quality value, for example from Merqury), mapped-read concordance, and inspection of misassemblies using Hi-C contact maps.
- **Phasing:** Haplotype-resolved assemblies separate maternal and paternal alleles, using long reads, parental data, or Hi-C.

Biodiversity consortia publish minimum standards for reference-quality genomes. A commonly cited target for the Earth BioGenome Project is a contig N50 of at least 1 Mb, a scaffold N50 of at least 10 Mb with the large majority of sequence assigned to chromosomes, and a base-level quality of at least $Q40$. Exact thresholds differ between consortia and are revised over time.

### Annotation

#### Structural Annotation

1. **Repeat identification and masking:** RepeatModeler and RepeatMasker identify transposable elements and low-complexity sequence.
2. **Gene prediction:**
   - *Ab initio:* statistical models such as hidden Markov models (AUGUSTUS, GeneMark, GENSCAN) use signals like start and stop codons, splice sites, and codon bias.
   - *Evidence-based:* aligned RNA-seq, ESTs, and homologous proteins support exon–intron structure (used in MAKER, BRAKER, and the Ensembl and NCBI pipelines).
   - *Prokaryotes:* gene density is high (about 85–90% coding) and genes lack introns, so open-reading-frame finders such as Prodigal, combined with Prokka, Bakta, or the NCBI PGAP, are used.
3. **Non-coding genes:** tRNAscan-SE for tRNAs, and Infernal with Rfam for structured RNAs such as rRNA and microRNAs.

#### Functional Annotation

Predicted proteins are assigned function by sequence similarity (BLAST, DIAMOND), domain databases (Pfam, InterPro), Gene Ontology (GO) terms, and pathway databases (KEGG). For the human genome, GENCODE provides a manually curated and computationally extended annotation, and Ensembl and RefSeq maintain widely used gene sets.

#### Functional Genomics Projects

Projects that annotate function rather than sequence include:

- **ENCODE:** a catalogue of functional elements such as transcription-factor binding sites, histone modifications, and open chromatin.
- **Roadmap Epigenomics:** reference epigenomes across tissues and cell types.
- **GTEx:** genotype and tissue-specific expression, enabling expression quantitative trait loci (eQTL) discovery.
- **FANTOM:** promoter and enhancer activity using cap analysis of gene expression.

Estimates of the fraction of the human genome that is "functional" depend on the definition used. Biochemical activity covers a large share of the genome, whereas evolutionary constraint (conserved sequence under purifying selection) covers roughly 5–10%.

### Landmark Genomes

| Organism | Genome size (approx.) | Predicted genes (approx.) | Year | Significance |
| --- | --- | --- | --- | --- |
| Bacteriophage phiX174 | 5.4 kb | 11 | 1977 | First DNA genome sequenced (Sanger) |
| *Haemophilus influenzae* Rd | 1.83 Mb | About 1,700 | 1995 | First free-living organism; whole-genome shotgun |
| *Mycoplasma genitalium* | 0.58 Mb | About 470 | 1995 | Near-minimal bacterial genome |
| *Saccharomyces cerevisiae* | 12 Mb | About 6,000 | 1996 | First eukaryote; 16 chromosomes |
| *Escherichia coli* K-12 | 4.6 Mb | About 4,300 | 1997 | Central bacterial model organism |
| *Mycobacterium tuberculosis* H37Rv | 4.4 Mb | About 4,000 | 1998 | Pathogen genomics; lipid-metabolism gene expansion |
| *Caenorhabditis elegans* | About 100 Mb | About 19,000 | 1998 | First multicellular animal |
| *Drosophila melanogaster* | About 180 Mb (120 Mb euchromatic) | About 14,000 | 2000 | Validated WGS for a complex eukaryote |
| *Arabidopsis thaliana* | About 135 Mb | About 25,000 | 2000 | First plant genome |
| *Homo sapiens* | About 3.1–3.2 Gb | About 20,000 | 2001–2003; 2022 (T2T) | Reference human genome |
| *Mus musculus* | About 2.5–2.7 Gb | About 22,000 | 2002 | Mammalian comparative genomics, about 90% conserved-synteny blocks with human |
| *Plasmodium falciparum* | About 23 Mb | About 5,300 | 2002 | Malaria parasite; extremely AT-rich |
| *Oryza sativa* (rice) | About 389 Mb assembled | About 37,000 | 2005 | Cereal reference genome |
| *Zea mays* B73 | About 2.3 Gb | About 32,000 | 2009 | Large, transposon-rich crop genome |
| SARS-CoV-2 (Wuhan-Hu-1) | 29.9 kb | 10+ open reading frames | 2020 | Rapid pathogen genomics for outbreak response |

Extremes of genome size illustrate the C-value paradox. The reported smallest bacterial endosymbiont genomes are around 112 kb (for example, *Nasuia deltocephalinicola*), whereas the fork fern *Tmesipteris oblanceolata* has the largest reported genome at about 160 Gb. Genome size is not a reliable predictor of gene number or organismal complexity.

### Major Project Families

#### Human Reference and Functional Programmes

| Project | Period | Scope and outcome |
| --- | --- | --- |
| International HapMap | 2002–2010 | Haplotype map and common-variant linkage disequilibrium in about 11 populations; foundation for genome-wide association studies (GWAS) |
| ENCODE | 2003–present | Functional element catalogue |
| T2T Consortium | 2019–present | Gapless human assemblies, including a complete Y chromosome and complete ape genomes |
| Human Pangenome Reference Consortium (HPRC) | 2019–present | Diverse, haplotype-resolved reference panel represented as a pangenome graph |

#### Population and Biobank-Scale Sequencing

| Project | Notes |
| --- | --- |
| 1000 Genomes Project (2008–2015) | 2,504 individuals from 26 populations; over 88 million variants; a typical genome differs from the reference at roughly 4–5 million sites |
| gnomAD | Aggregated exome and genome data from many cohorts; widely used for allele frequencies and constraint metrics |
| TOPMed | NHLBI programme with deep WGS of over 100,000 participants for heart, lung, blood, and sleep disorders |
| UK Biobank | About 500,000 participants with extensive phenotype data; whole-genome sequencing released for the full cohort |
| 100,000 Genomes Project (UK) | Rare disease and cancer genomes within the NHS; reported diagnostic yield for rare disease on the order of a quarter of cases |
| All of Us Research Program (US) | Aims to enrol over one million diverse participants; first large release of clinical-grade genomes published in 2024 |

#### Cancer Genomics

- **The Cancer Genome Atlas (TCGA):** multi-omic profiling of about 33 tumour types and over 10,000 patients.
- **International Cancer Genome Consortium (ICGC):** international data coordination, including the ICGC ARGO successor.
- **Pan-Cancer Analysis of Whole Genomes (PCAWG):** 2,658 whole cancer genomes across tumour types, characterising drivers, mutational signatures, and non-coding mutations.

Cancer projects sequence tumour and matched normal tissue to separate somatic mutations (acquired) from germline variants (inherited).

#### Biodiversity and Evolution

- **Genome 10K, Vertebrate Genomes Project (VGP), Bat1K, B10K (birds), i5K (insects), 10KP (plants):** taxon-focused reference genome efforts.
- **Earth BioGenome Project (EBP):** launched in 2018 with the aim of sequencing the roughly 1.8 million named eukaryotic species, originally estimated at several billion US dollars over about a decade. Affiliated projects include the Darwin Tree of Life (species of Britain and Ireland), the European Reference Genome Atlas (ERGA), and the Africa BioGenome Project.
- **Ancient DNA:** Neanderthal and Denisovan genomes revealed archaic admixture in modern human ancestry. Ancient-DNA analysis must account for fragmentation and cytosine deamination damage.

#### Microbial, Metagenomic, and Pathogen Genomics

- **Human Microbiome Project (HMP):** about 240 healthy adults sampled at multiple body sites, with reference isolate genomes and metagenomes.
- **Earth Microbiome Project, Tara Oceans, Genomic Encyclopedia of Bacteria and Archaea (GEBA):** environmental and phylogenetic coverage.
- **Metagenomics:** two main approaches are 16S rRNA amplicon sequencing (taxonomic profiling) and shotgun metagenomics (functional potential, and metagenome-assembled genomes via binning with tools such as MetaBAT).
- **Pathogen surveillance:** real-time genomic epidemiology with platforms such as GISAID and Nextstrain, applied extensively to SARS-CoV-2 (more than 15 million sequences shared).

#### Agriculture

- **Reference genomes:** rice, maize, wheat (a hexaploid of about 15 Gb, with a reference assembly released by the IWGSC in 2018), soybean, tomato, potato, and livestock species (chicken, cattle, pig).
- **Diversity panels:** the 3,000 Rice Genomes Project and the 1001 Genomes Project for *Arabidopsis*.
- **Applications:** marker-assisted and genomic selection, pangenomes capturing presence–absence variation, and gene discovery for yield and stress tolerance.

#### Synthetic Genomics

- **JCVI-syn1.0 (2010):** a chemically synthesised *Mycoplasma mycoides* genome of about 1.08 Mb, transplanted into a recipient cell.
- **JCVI-syn3.0 (2016):** a minimal genome of about 531 kb with 473 genes.
- **Sc2.0:** a synthetic yeast genome project to rebuild all 16 chromosomes with design changes. Chromosome-by-chromosome synthesis has been reported, with consolidation into a single strain ongoing, so the project status should be checked in current literature.

### Data Standards, Repositories, and Formats

#### Repositories

- **INSDC** (International Nucleotide Sequence Database Collaboration): GenBank (NCBI), ENA (EMBL-EBI), and DDBJ (Japan) exchange nucleotide records daily.
- **SRA/ENA read archives:** raw sequencing reads. **BioProject** and **BioSample** records describe the study and the biological material.
- **Variant and phenotype resources:** dbSNP, ClinVar, gnomAD.
- **Controlled-access archives:** dbGaP and EGA for human data with participant consent restrictions.
- **Genome browsers:** UCSC Genome Browser, Ensembl, and NCBI Genome Data Viewer.

#### Common File Formats

| Format | Content |
| --- | --- |
| FASTA | Sequence records (assemblies, proteins) |
| FASTQ | Reads with per-base Phred quality strings |
| SAM/BAM/CRAM | Alignments (text, binary, and reference-compressed) |
| VCF/gVCF | Variant calls (and per-site confidence in gVCF) |
| GFF3/GTF | Feature annotation |
| BED | Genomic intervals |

**Example**

A FASTQ record (illustrative):



```
@read_001 length=20
GATTTGGGGTTCAAAGCAGT
+
IIIIIIIIIIIIIIIIIII9
```

The quality line uses ASCII-encoded Phred scores. With Phred+33 encoding, `I` corresponds to $Q40$ and `9` to $Q24$.

A VCF data line (illustrative values):



```
#CHROM  POS     ID  REF  ALT  QUAL    FILTER  INFO         FORMAT        SAMPLE1
chr1    925952  .   G    A    612.77  PASS    DP=34;AF=0.5 GT:AD:DP:GQ   0/1:17,17:34:99
```

The genotype `0/1` indicates a heterozygous call, with 17 reads supporting each allele.

### Practical Workflows

#### Short-Read Resequencing and Variant Calling

```bash
# 1. Read quality control
fastqc sample_R1.fastq.gz sample_R2.fastq.gz

# 2. Align to the reference and sort
bwa-mem2 mem -t 16 -R '@RG\tID:s1\tSM:s1\tPL:ILLUMINA' ref.fa \
    sample_R1.fastq.gz sample_R2.fastq.gz \
| samtools sort -@ 8 -o s1.sorted.bam
samtools index s1.sorted.bam

# 3. Mark PCR/optical duplicates
gatk MarkDuplicates -I s1.sorted.bam -O s1.dedup.bam -M s1.dup_metrics.txt

# 4. Base quality score recalibration
gatk BaseRecalibrator -R ref.fa -I s1.dedup.bam \
    --known-sites known_variants.vcf.gz -O s1.recal.table
gatk ApplyBQSR -R ref.fa -I s1.dedup.bam \
    --bqsr-recal-file s1.recal.table -O s1.recal.bam

# 5. Per-sample variant calling in gVCF mode
gatk HaplotypeCaller -R ref.fa -I s1.recal.bam -O s1.g.vcf.gz -ERC GVCF
```

A 30× human WGS dataset is on the order of 90–100 Gb of sequence. Compressed FASTQ is typically tens of gigabytes per sample, and CRAM alignments are smaller. Common quality-control checks on resulting calls include the transition/transversion (Ti/Tv) ratio (about 2.0–2.1 genome-wide for human), heterozygous-to-homozygous ratio, sex concordance, and contamination estimates. Command-line options and defaults vary between tool versions, so consult the documentation for the installed release.

#### De Novo Assembly of a Eukaryotic Genome (HiFi plus Hi-C)

```bash
# Haplotype-resolved assembly with hifiasm (Hi-C phasing)
hifiasm -o asm -t 32 --h1 hic_R1.fastq.gz --h2 hic_R2.fastq.gz hifi_reads.fastq.gz

# Convert primary contig graph (GFA) to FASTA
awk '/^S/{print ">"$2; print $3}' asm.hic.hap1.p_ctg.gfa > asm.hap1.fa

# Contiguity and completeness assessment
quast.py asm.hap1.fa -o quast_out
busco -i asm.hap1.fa -l vertebrata_odb10 -m genome -o busco_out
```

#### Bacterial Genome Assembly and Annotation

```bash
flye --nano-hq reads.fastq.gz --out-dir flye_out --genome-size 5m --threads 16
bakta --db bakta_db --output bakta_out flye_out/assembly.fasta
```

```mermaid
flowchart LR
    A["Sample selection and permissions"] --> B["High-molecular-weight DNA extraction"]
    B --> C["Library preparation"]
    C --> D["Sequencing: short, long, and Hi-C reads"]
    D --> E["Read QC and filtering"]
    E --> F["Assembly into contigs"]
    F --> G["Scaffolding to chromosomes"]
    G --> H["Polishing and manual curation"]
    H --> I["Repeat masking and gene annotation"]
    I --> J["Quality metrics: N50, BUSCO, QV"]
    J --> K["Data submission to INSDC and release"]
```

### Biological Insights from Genome Projects

- **Gene number and complexity:** Humans have only about 20,000 protein-coding genes, similar in number to many simpler animals. Complexity arises from alternative splicing, regulatory non-coding DNA, and combinatorial gene regulation.
- **Repeats and genome evolution:** Transposable elements shape genome size, structure, and regulatory landscapes. Roughly half or more of the human genome is repeat-derived, and plant genomes such as maize and wheat are even more transposon-rich.
- **Conservation:** Comparative alignments (human, mouse, and more distant vertebrates) show that only about 5–10% of the human genome is under purifying selection, with much of that conserved sequence being non-coding.
- **Human–primate comparison:** Single-nucleotide divergence between human and chimpanzee is about 1.2% in aligned sequence, with larger structural and lineage-specific differences.
- **Bacterial genomes:** Strains of one species share a core genome and differ in an accessory genome shaped by horizontal gene transfer. The pan-genome of a species like *E. coli* is open, meaning it keeps growing as more strains are sequenced.
- **Minimal genomes:** Synthetic-biology work shows a few hundred genes can support cellular life in a defined environment, though many essential genes have unknown function.
- **Human variation:** Most variants are rare, and variant discovery scales with sample size. Structural variants affect more total bases than single-nucleotide variants.

### Challenges and Limitations

- **Repeats and segmental duplications:** Sequences longer than the read length can be mis-assembled or collapsed. Long reads (and ultra-long reads, for centromeric satellite arrays) address this.
- **Heterozygosity and polyploidy:** Differences between haplotypes can fragment assemblies, and polyploid genomes such as wheat (hexaploid) require subgenome-aware strategies.
- **Sample quality:** Obtaining high-molecular-weight DNA from small, preserved, or rare organisms is a major bottleneck. Contamination (symbionts, microbiome) must be filtered.
- **Reference bias:** A single linear reference favours alleles that match it. Pangenome graphs aim to reduce this bias. [Inference] As pangenome tooling matures, clinical and population pipelines are likely to adopt graph references more widely, though the pace is uncertain.
- **Annotation transfer errors:** Function assigned by homology can propagate incorrect annotations through databases.
- **Computation and storage:** Large-scale projects require substantial compute, storage, and data-management infrastructure.
- **Representation:** Historically, genomic studies have heavily over-represented individuals of European ancestry, limiting the generalisability of association and risk-prediction results. Initiatives such as H3Africa, GenomeAsia 100K, and All of Us aim to address this.

### Ethical, Legal, and Social Considerations

- **Data sharing:** The Bermuda Principles (1996) established rapid, pre-publication release of assembled sequence. The Fort Lauderdale Agreement (2003) and Toronto Statement (2009) extended community expectations for data release and credit.
- **Privacy and consent:** Genomic data are inherently identifying and shared among relatives. Re-identification risk requires controlled-access tiers, governance, and informed consent.
- **Discrimination:** The US Genetic Information Nondiscrimination Act (GINA, 2008) protects against some forms of genetic discrimination in health insurance and employment, with notable gaps (for example, life and long-term-care insurance).
- **Benefit sharing and sovereignty:** The Nagoya Protocol governs access to genetic resources and fair sharing of benefits. Indigenous data sovereignty frameworks, such as the CARE principles, call for community authority over data about their peoples and territories.
- **Historical cases:** The 2013 publication of a HeLa cell-line genome without family consent prompted revised data-access arrangements and wider discussion of consent for donor-derived cell lines.

### Applications

- **Medicine:** Diagnosis of rare Mendelian disease, cancer genomics and tumour profiling, pharmacogenomics, newborn screening pilots, and polygenic risk research.
- **Public health:** Pathogen outbreak tracing, antimicrobial-resistance surveillance, and vaccine-target selection.
- **Agriculture and breeding:** Trait mapping, genomic selection, pest and pathogen resistance, and conservation of crop wild relatives.
- **Conservation biology:** Measuring inbreeding, effective population size, and adaptive potential in threatened species.
- **Evolutionary biology:** Phylogenomics, adaptation and speciation, and ancient-DNA studies of past populations.
- **Biotechnology:** Enzyme and pathway discovery from metagenomes, and genome-scale design in synthetic biology.

**Key Points**

- Genome projects progress from de novo reference generation to population-scale variation catalogues, functional annotation, and pangenomes.
- Sequencing strategy (hierarchical vs. whole-genome shotgun) and read technology (short vs. long) determine assembly feasibility and quality.
- Coverage follows Poisson statistics, so $e^{-C}$ gives the expected uncovered fraction, but real-world bias requires higher depth.
- Assembly quality is judged by contiguity (N50), completeness (BUSCO), and base accuracy (QV), not by any single metric.
- Annotation converts a raw sequence into biological knowledge and depends on evidence such as transcriptomes and homology.
- Open data standards, community consortia, and ethical frameworks (consent, privacy, benefit sharing) are integral parts of every major project.

**Conclusion**

Genome sequencing projects evolved from the 5.4 kb phiX174 genome to complete, gapless human chromosomes, haplotype-resolved pangenomes, and biodiversity-wide initiatives. Gains in throughput, read length, and algorithms transformed what a single laboratory can accomplish. Remaining frontiers include sequencing the bulk of eukaryotic diversity at reference quality, representing global human variation equitably, and turning sequence into mechanistic understanding of function.

**Related Topics**

- Next-generation and long-read sequencing technologies (Illumina, PacBio, Oxford Nanopore)
- Genome assembly algorithms (de Bruijn graphs, string graphs, overlap–layout–consensus)
- Genome annotation and gene-prediction methods
- Comparative genomics and phylogenomics
- Pangenomes and graph genome references
- Functional genomics (ENCODE, RNA-seq, ChIP-seq, ATAC-seq)
- Population genetics and genome-wide association studies
- Cancer genomics and somatic variant calling
- Metagenomics and microbiome analysis
- Epigenomics and DNA methylation profiling
- Proteomics and the relationship between genes and proteins
- Biological databases and sequence-alignment tools (BLAST, genome browsers)
- Ethics, privacy, and governance of genomic data