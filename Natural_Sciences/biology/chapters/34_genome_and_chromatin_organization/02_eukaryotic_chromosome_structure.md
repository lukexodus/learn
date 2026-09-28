## Eukaryotic Chromosome Structure


### Overview

Eukaryotic chromosomes are highly organized, hierarchically compacted structures of DNA and protein that reside within the membrane-bound nucleus. Unlike prokaryotic genomes, eukaryotic DNA is packaged with histone proteins into **chromatin**, achieving compaction on the order of thousands-fold to allow meter-scale genomic DNA to fit inside a micrometer-scale nucleus while remaining accessible for replication, transcription, and repair.

### Key Points

- The fundamental repeating unit of chromatin is the **nucleosome**: ~146–147 bp of DNA wrapped around a histone octamer.
- Chromatin exists in two broad functional states: **euchromatin** (loosely packed, transcriptionally active) and **heterochromatin** (densely packed, transcriptionally silent).
- Chromosomes achieve their final mitotic/meiotic form through successive levels of folding: nucleosome → 30 nm fiber (debated) → chromatin loops → topologically associating domains (TADs) → chromosome territories.
- Each chromosome has three essential structural elements: **centromere**, **telomeres**, and **origins of replication**.
- Chromosome number, shape, and ploidy are species-specific and defined by the **karyotype**.

### Levels of Chromatin Packaging

Chromatin compaction proceeds through a well-defined hierarchy, though the intermediate structures above the nucleosome remain an active area of research.

```mermaid
flowchart TD
    A["Naked DNA double helix (2 nm)"] --> B["Nucleosome 'beads on a string' (~11 nm)"]
    B --> C["30 nm chromatin fiber (solenoid/zigzag model - debated in vivo)"]
    C --> D["Chromatin loops (~300 nm, anchored by scaffold proteins/cohesin)"]
    D --> E["Topologically Associating Domains (TADs)"]
    E --> F["Condensed chromatin fiber (~700 nm)"]
    F --> G["Metaphase chromosome (~1400 nm)"]
```

[Inference] The classical 30 nm fiber model, long taught as a discrete structural intermediate, is now considered by many chromatin biologists to be a simplification; in vivo chromatin may instead exist as a more heterogeneous, irregularly folded polymer, based on cryo-EM and super-resolution imaging studies.

### The Nucleosome

The nucleosome core particle is the fundamental building block of chromatin.

- Composed of **146–147 bp of DNA** wrapped approximately 1.65 times around a **histone octamer**.
- The octamer consists of two copies each of the core histones: **H2A, H2B, H3, and H4**.
- Adjacent nucleosomes are connected by **linker DNA** (~20–80 bp, variable by species and cell type).
- **Histone H1** (the linker histone) binds at the nucleosome entry/exit site and the linker DNA, stabilizing higher-order folding into more compact structures.
- Core histones are rich in **lysine and arginine** residues, giving them a strong positive charge that neutralizes the negatively charged phosphate backbone of DNA.

**Nucleosome core particle schematic:**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 300">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold">Nucleosome Core Particle (svg_diagram)</text>
<circle cx="200" cy="160" r="70" fill="#f6ad55" stroke="#c05621" stroke-width="2" />
<text x="200" y="165" text-anchor="middle" font-size="11">Histone Octamer</text>
<text x="200" y="180" text-anchor="middle" font-size="9">(H2A-H2B-H3-H4)x2</text>
<path d="M 130 100 A 90 90 0 1 1 129 220" fill="none" stroke="#2b6cb0" stroke-width="5" />
<path d="M 128 100 A 88 88 0 0 0 128 222" fill="none" stroke="#3182ce" stroke-width="5" stroke-dasharray="2,2" />
<line x1="60" y1="95" x2="130" y2="100" stroke="#2b6cb0" stroke-width="5" />
<line x1="60" y1="225" x2="129" y2="220" stroke="#2b6cb0" stroke-width="5" />
<text x="40" y="90" font-size="10">Linker DNA</text>
<text x="40" y="240" font-size="10">Linker DNA</text>
<circle cx="60" cy="95" r="5" fill="#2d3748" />
<text x="30" y="80" font-size="9">H1</text>
</svg>

### Histone Variants and Modifications

Beyond the canonical core histones, cells use specialized variants and post-translational modifications (PTMs) to regulate chromatin function.

**Common histone variants:**

- **H3.3**: associated with actively transcribed genes; deposited independently of DNA replication.
- **CENP-A**: an H3 variant that replaces canonical H3 specifically at centromeres, marking the site of kinetochore assembly.
- **H2A.Z**: associated with promoters and enhancers; influences nucleosome stability and gene regulation.
- **H2A.X**: phosphorylated (forming γH2AX) at sites of DNA double-strand breaks, marking regions for repair machinery recruitment.

**Common histone PTMs and their general associations:**

| Modification | Common Mark | Typical Association |
| --- | --- | --- |
| Acetylation | H3K9ac, H3K27ac | Active transcription (loosens chromatin) |
| Methylation | H3K4me3 | Active promoters |
| Methylation | H3K27me3 | Polycomb-mediated repression |
| Methylation | H3K9me3 | Constitutive heterochromatin |
| Phosphorylation | H3S10ph | Mitotic chromosome condensation |
| Ubiquitination | H2AK119ub | Polycomb repression |

These modifications constitute part of what is often termed the **"histone code"** — combinatorial PTM patterns that influence chromatin accessibility and recruit specific reader proteins. [Inference] While the histone code hypothesis is widely used as a conceptual framework, the degree to which modifications act combinatorially versus independently remains an active research question.

### Euchromatin vs Heterochromatin

| Feature | Euchromatin | Heterochromatin |
| --- | --- | --- |
| Packing density | Loose | Dense |
| Transcriptional activity | Active/accessible | Largely silent |
| Staining | Lightly stained | Darkly stained |
| Replication timing | Early S phase | Late S phase |
| Location in nucleus | Nuclear interior | Nuclear periphery/nucleolus |
| Histone marks | H3K4me3, H3K27ac | H3K9me3, H3K27me3 |

**Heterochromatin subtypes:**

- **Constitutive heterochromatin**: permanently condensed in all cell types (e.g., centromeric and telomeric repeats, largely repetitive DNA).
- **Facultative heterochromatin**: condensed in a cell-type- or developmental-stage-specific manner (e.g., the inactive X chromosome/Barr body in female mammals).

### Higher-Order Genome Organization

Modern genomics (particularly Hi-C and related chromosome conformation capture methods) has revealed additional layers of 3D genome organization:

- **Chromatin loops**: formed by architectural proteins, bringing distant regulatory elements (e.g., enhancers) into contact with promoters. Commonly stabilized by **CTCF** (CCCTC-binding factor) and the **cohesin** complex via a loop-extrusion mechanism.
- **Topologically Associating Domains (TADs)**: self-interacting genomic regions (typically hundreds of kb to a few Mb) within which sequences preferentially contact each other more than sequences in neighboring domains. TAD boundaries are often marked by CTCF binding sites.
- **A/B compartments**: genome-wide segregation into active (A, gene-rich, euchromatic) and inactive (B, gene-poor, heterochromatic) compartments, detectable as a checkerboard pattern in Hi-C contact maps.
- **Chromosome territories**: each chromosome occupies a distinct, largely non-overlapping nuclear region during interphase, rather than intermingling freely.

```mermaid
flowchart TD
    subgraph Nucleus["Interphase Nucleus (svg_diagram)"]
        CT1[Chromosome Territory 1]
        CT2[Chromosome Territory 2]
        CT3[Chromosome Territory 3]
    end
    CT1 --> COMP_A["Compartment A (Euchromatin, active)"]
    CT1 --> COMP_B["Compartment B (Heterochromatin, inactive)"]
    COMP_A --> TAD1["TAD 1 (CTCF/cohesin bounded)"]
    TAD1 --> LOOP["Enhancer-Promoter Loop"]
```

### Centromere Structure and Function

- The centromere is the constricted chromosomal region that mediates **kinetochore assembly** and attachment to spindle microtubules during mitosis/meiosis.
- Defined epigenetically in most eukaryotes by the presence of the histone variant **CENP-A**, rather than solely by DNA sequence.
- In humans, centromeres are embedded in large arrays of **alpha-satellite repetitive DNA** (~171 bp repeat units).
- Chromosomes are classified by centromere position:
  - **Metacentric**: centromere near the middle.
  - **Submetacentric**: centromere offset from center.
  - **Acrocentric**: centromere near one end.
  - **Telocentric**: centromere at the very end (rare in humans).

### Telomere Structure and Function

- Telomeres are repetitive nucleoprotein structures capping the ends of linear chromosomes.
- In humans, the telomeric repeat sequence is **TTAGGG**, repeated thousands of times.
- Function: protect chromosome ends from degradation, prevent end-to-end fusion, and prevent the DNA damage response from recognizing natural ends as double-strand breaks.
- Maintained by the enzyme **telomerase** (a ribonucleoprotein reverse transcriptase), which is active in germline, stem, and many cancer cells but largely silenced in most somatic cells, contributing to replicative senescence (the "end-replication problem").
- Telomeres associate with the **shelterin complex** (including TRF1, TRF2, POT1, and others), which protects chromosome ends and regulates telomerase access.

### Mitotic Chromosome Structure

At metaphase, chromosomes reach their most condensed state, visible as the classic X-shaped structure (in replicated form).

**Key components:**

- **Sister chromatids**: two identical copies of a chromosome produced by DNA replication, joined at the centromere.
- **Cohesin complex**: holds sister chromatids together from S phase until anaphase.
- **Condensin complex**: drives large-scale chromosome condensation during mitosis, distinct from cohesin.
- **Kinetochore**: protein complex assembled at the centromere that attaches chromosomes to spindle microtubules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 300 320">
<text x="150" y="20" text-anchor="middle" font-size="14" font-weight="bold">Metaphase Chromosome (svg_diagram)</text>
<path d="M 100 50 Q 80 100 100 150 Q 80 200 100 260" fill="none" stroke="#2b6cb0" stroke-width="14" stroke-linecap="round" />
<path d="M 200 50 Q 220 100 200 150 Q 220 200 200 260" fill="none" stroke="#c53030" stroke-width="14" stroke-linecap="round" />
<ellipse cx="150" cy="150" rx="15" ry="20" fill="#4a5568" />
<text x="150" y="290" text-anchor="middle" font-size="11">Centromere</text>
<text x="70" y="40" font-size="10">Sister</text>
<text x="70" y="52" font-size="10">chromatid 1</text>
<text x="205" y="40" font-size="10">Sister</text>
<text x="205" y="52" font-size="10">chromatid 2</text>
<line x1="150" y1="150" x2="150" y2="170" stroke="black" stroke-width="1" />
</svg>

### Karyotype and Chromosome Number

- The **karyotype** is the complete set of chromosomes characteristic of a species, describable by number, size, and banding pattern.
- Humans are **diploid** ($2n = 46$): 22 pairs of autosomes plus one pair of sex chromosomes (XX or XY).
- **Karyotyping** techniques (e.g., G-banding) allow visualization of chromosome number and gross structural abnormalities (translocations, deletions, duplications, aneuploidies such as trisomy 21).

### Techniques for Studying Chromosome Structure

- **Chromosome Conformation Capture (3C, 4C, Hi-C)**: quantifies spatial proximity of genomic loci to map loops, TADs, and compartments.
- **ChIP-seq**: maps genome-wide distribution of histone modifications and architectural proteins (e.g., CTCF, cohesin).
- **FISH (Fluorescence In Situ Hybridization)**: visualizes specific chromosomal regions or whole chromosome territories.
- **Super-resolution microscopy (STORM, PALM)**: resolves nanoscale chromatin fiber organization beyond the diffraction limit.
- **ATAC-seq**: measures chromatin accessibility genome-wide, distinguishing open (euchromatic) from closed (heterochromatic) regions.

[Unverified] Precise quantitative parameters (e.g., average TAD size, loop extrusion rate) vary across cell types, species, and experimental methodologies, and figures cited in literature should be interpreted as approximate/context-dependent.

### Related Topics

- Nucleosome positioning and chromatin remodeling complexes (SWI/SNF, ISWI, CHD, INO80)
- Epigenetic inheritance and the histone code hypothesis
- CTCF/cohesin-mediated loop extrusion mechanism
- X-chromosome inactivation and Barr body formation
- Telomerase structure, function, and role in aging/cancer
- Centromere identity and CENP-A epigenetic inheritance
- Karyotyping and cytogenetic techniques (G-banding, spectral karyotyping)
- Chromosomal aberrations: translocations, deletions, duplications, aneuploidy
- Comparison with prokaryotic genome organization