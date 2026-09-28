## Physical Mapping

### Definition and Conceptual Overview

Physical mapping is the process of determining the actual physical locations and distances between genes or genetic markers on a chromosome, measured in molecular units such as base pairs (bp), kilobases (kb), or megabases (Mb). Unlike genetic (linkage) mapping, which infers distances based on recombination frequency and expresses them in centimorgans (cM), physical mapping provides a direct, physically verifiable representation of DNA sequence organization.

**Key Points**

- Physical maps are anchored in actual molecular distance, not recombination-derived estimates
- Physical and genetic maps are usually collinear (same gene order) but not linearly proportional in distance
- Recombination frequency is not uniform across a chromosome, so 1 cM can correspond to vastly different physical distances depending on chromosomal region
- Physical mapping is essential for genome sequencing projects, positional cloning, and validating linkage maps

### Physical vs. Genetic Maps: Key Distinctions

| Feature | Genetic (Linkage) Map | Physical Map |
| --- | --- | --- |
| Unit of measurement | Centimorgans (cM) | Base pairs (bp, kb, Mb) |
| Basis | Recombination frequency | Direct molecular measurement |
| Resolution | Limited by number of meioses studied | Can approach single-nucleotide resolution |
| Sensitive to recombination hotspots/coldspots | Yes | No |
| Typical tools | Crosses, pedigree analysis, LOD scores | Restriction mapping, FISH, sequencing |

[Inference] The relationship between genetic and physical distance is not constant; regions near centromeres typically show suppressed recombination (physical distance >> genetic distance), while some regions, particularly near telomeres, show recombination hotspots (genetic distance >> physical distance for the same physical span).

### Major Physical Mapping Approaches

#### 1. Restriction Mapping

Restriction mapping uses restriction endonucleases to cut DNA at specific recognition sequences, generating fragments whose sizes are determined by gel electrophoresis. By comparing fragment patterns from single and double digests, the relative positions of restriction sites can be deduced.

**Example**

Given a DNA fragment digested separately with EcoRI, BamHI, and both enzymes together:

- EcoRI alone: fragments of 4 kb and 6 kb
- BamHI alone: fragments of 3 kb and 7 kb
- Double digest: fragments of 2 kb, 3 kb, and 5 kb

From this data, a map can be constructed placing the BamHI site 2 kb from one end and the EcoRI site 4 kb from that same end, since $2 + 3 = 5$ and the fragment sizes must sum consistently across all digests.

**Limitations**

- Restriction mapping is only practical for small DNA fragments (plasmids, small viral genomes, cloned inserts)
- Resolution is limited to the distribution of restriction sites present in the sequence
- Not scalable to whole eukaryotic genomes without fragmentation into clone libraries

#### 2. Fluorescence In Situ Hybridization (FISH)

FISH uses fluorescently labeled DNA probes that hybridize to complementary sequences on denatured chromosomes, allowing direct visualization of a gene or marker's location under a fluorescence microscope.

**Key Points**

- Provides cytogenetic-resolution mapping (locating a sequence to a chromosome band or region)
- Multi-color FISH (M-FISH) allows simultaneous visualization of multiple loci
- Fiber-FISH (using extended, decondensed chromatin fibers) improves resolution to the 1–500 kb range
- Useful for confirming chromosomal assignment, detecting translocations, deletions, and duplications

[Unverified] Exact resolution figures for fiber-FISH vary by protocol and chromatin preparation quality, and different laboratories report a range of practical resolution limits.

#### 3. Sequence-Tagged Site (STS) Mapping

An STS is a short (200–500 bp), unique sequence in the genome whose location is known and that can be detected by PCR using a specific primer pair. STS mapping involves screening a panel of genomic clones (e.g., a BAC library) for the presence of specific STSs; clones sharing STSs are inferred to overlap.

**Key Points**

- STSs serve as sequence-based landmarks that unify different mapping approaches (an STS can originate from an expressed sequence tag (EST), a microsatellite, or a random unique sequence)
- Because STSs are defined by sequence rather than a physical reagent, any laboratory with the primer sequences can independently regenerate the same map, making STS maps highly reproducible and shareable
- Radiation hybrid (RH) mapping and clone-based mapping both frequently use STS content as their organizing framework

#### 4. Radiation Hybrid (RH) Mapping

RH mapping estimates physical distance between markers by using X-ray irradiation to fragment chromosomes, which are then fused with recipient (typically rodent) cells to create hybrid cell lines retaining random fragments of the irradiated genome.

**Methodology**

1. Human (or other donor) cells are lethally irradiated, fragmenting the genome into pieces of variable size depending on radiation dose
2. Irradiated cells are fused with non-irradiated hamster or mouse cells
3. Hybrid cells are selected and screened via PCR for the presence/absence of specific STS markers
4. Two markers retained together in the same hybrid fragments more frequently than expected by chance are inferred to be physically close
5. Breakage frequency between markers is converted to a distance unit called the **centiRay (cR)**

**Key Points**

- Higher radiation doses produce smaller fragments and finer mapping resolution but require more hybrid clones for statistical power
- RH maps do not depend on polymorphism or fertility, unlike genetic linkage maps, so they can map any species regardless of breeding constraints
- RH mapping bridges the resolution gap between cytogenetic maps (FISH) and full sequence maps

#### 5. Clone-Based (Contig) Mapping

Contig mapping constructs a physical map by identifying overlaps among a set of cloned DNA fragments (e.g., in BAC, YAC, or cosmid libraries), assembling them into a continuous, ordered series called a **contig** (contiguous set of overlapping clones).

**Overlap Detection Methods**

- **Restriction fingerprinting**: comparing restriction digest band patterns between clones; shared bands suggest overlap
- **STS content mapping**: screening clones for shared STS markers
- **Chromosome walking**: using the end sequence of one clone to screen a library for a new overlapping clone, then repeating iteratively to extend the contig
- **Hybridization fingerprinting**: probing clone libraries with sets of oligonucleotides to generate overlap signatures

**Chromosome Walking Illustration (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220">

<text x="10" y="20" font-size="14" font-weight="bold">Chromosome Walking (svg_diagram)</text>

<line x1="20" y1="60" x2="620" y2="60" stroke="black" stroke-width="2" />

<text x="10" y="55" font-size="11">Genomic DNA</text>

<rect x="40" y="80" width="120" height="20" fill="#a3c9f7" stroke="black" />
<text x="55" y="94" font-size="11">Clone 1</text>
<rect x="140" y="110" width="120" height="20" fill="#f7d9a3" stroke="black" />
<text x="155" y="124" font-size="11">Clone 2</text>
<rect x="240" y="80" width="120" height="20" fill="#a3f7b0" stroke="black" />
<text x="255" y="94" font-size="11">Clone 3</text>
<rect x="340" y="110" width="120" height="20" fill="#f7a3a3" stroke="black" />
<text x="355" y="124" font-size="11">Clone 4</text>
<line x1="160" y1="90" x2="140" y2="110" stroke="black" stroke-dasharray="4" />
<line x1="260" y1="120" x2="240" y2="90" stroke="black" stroke-dasharray="4" />
<line x1="360" y1="90" x2="340" y2="120" stroke="black" stroke-dasharray="4" />

<text x="10" y="160" font-size="11">Overlapping ends (probed by end-sequence hybridization)</text>

<text x="10" y="180" font-size="11">are used iteratively to identify the next adjacent clone,</text>

<text x="10" y="200" font-size="11">extending the contig across the genomic region.</text>

</svg>

**Key Points**

- Contig maps provide the physical scaffold onto which sequencing reads are ultimately anchored (used extensively in the Human Genome Project's clone-by-clone sequencing strategy)
- YACs (yeast artificial chromosomes) can carry inserts up to ~1–2 Mb but suffer from higher rates of chimerism (artifactual joining of non-contiguous sequences)
- BACs (bacterial artificial chromosomes) carry smaller inserts (~100–200 kb) but are more stable and easier to manipulate, making them the preferred vector for most genome projects

#### 6. Optical Mapping

Optical mapping constructs high-resolution physical maps by stretching individual DNA molecules on a surface, digesting them in situ with restriction enzymes, and measuring fragment sizes via fluorescence microscopy without requiring cloning or PCR amplification.

**Key Points**

- Preserves long-range structural information (hundreds of kb to Mb), making it valuable for detecting large structural variants (insertions, deletions, inversions, translocations)
- Modern optical mapping platforms (e.g., Bionano Genomics systems) use fluorescent labeling of specific short sequence motifs rather than full restriction digestion
- Frequently used as a scaffolding and validation tool alongside next-generation sequencing assemblies

### Sequence-Based Physical Mapping

With the advent of whole-genome sequencing, the ultimate physical map is the complete, assembled nucleotide sequence itself, in which every base pair position is known relative to every other. Modern genome assembly pipelines combine:

- Short-read sequencing (high accuracy, short contigs)
- Long-read sequencing (Oxford Nanopore, PacBio) for spanning repetitive regions
- Optical maps and Hi-C (chromosome conformation capture) data for scaffolding contigs into full chromosome-scale assemblies

[Inference] Hi-C-based scaffolding has become a dominant method for achieving chromosome-level assembly because it captures long-range spatial contact frequencies that correlate with linear genomic distance, though this relationship is probabilistic rather than deterministic and can be affected by chromatin structure.

### Integration of Genetic and Physical Maps

**Workflow Comparison**

```mermaid
flowchart LR
    A[Genetic Linkage Map] -->|anchored by shared markers| C[Integrated Genome Map]
    B[Physical Map: RH, contig, or sequence-based] -->|anchored by shared markers| C
    C --> D[Whole-Genome Sequence Assembly]
    D --> E[Gene Annotation and Functional Mapping]
```

Shared markers (typically STSs, SNPs, or microsatellites genotyped in both mapping panels) allow genetic and physical maps to be cross-referenced, validating marker order and resolving discrepancies caused by recombination rate variation.

**Conclusion**

Physical mapping complements genetic mapping by providing molecularly grounded distances that are immune to the biases of recombination frequency. The progression from restriction mapping and FISH, through STS and radiation hybrid mapping, to clone-based contigs and ultimately full genome sequencing represents an increase in both resolution and throughput, culminating in the base-pair-level physical maps that constitute modern reference genomes.

**Related Topics**

- Genetic (Linkage) Mapping and LOD Score Analysis
- Recombination Frequency and Map Function (Haldane, Kosambi)
- Genome Sequencing Strategies (Clone-by-Clone vs. Whole-Genome Shotgun)
- Chromosome Conformation Capture (Hi-C) and 3D Genome Architecture
- Structural Variant Detection (CNVs, Inversions, Translocations)
- Comparative Genomics and Synteny Mapping