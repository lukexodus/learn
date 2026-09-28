## Chromatin Immunoprecipitation

### Overview and Rationale

Chromatin immunoprecipitation (ChIP) is a technique used to determine whether and where a specific protein — typically a transcription factor, histone variant, or histone post-translational modification — associates with DNA in vivo. By combining crosslinking, chromatin fragmentation, and antibody-based enrichment, ChIP maps protein-DNA interaction sites across the genome in their native chromatin context.

**Key Points**

- Answers the question "where on the genome does this protein bind?" rather than simply "does this protein bind DNA?"
- Applicable to transcription factors, RNA polymerase, chromatin remodelers, and histone modifications (e.g., H3K4me3, H3K27ac, H3K27me3)
- Downstream analysis can target a specific locus (ChIP-qPCR) or the entire genome (ChIP-seq, ChIP-chip)

### Core Principle

The technique relies on chemically crosslinking proteins to DNA in living cells, shearing the resulting chromatin into small fragments, and using an antibody specific to the protein of interest to selectively enrich (immunoprecipitate) the DNA fragments bound by that protein. After reversing the crosslinks, the enriched DNA is purified and identified.

```mermaid
flowchart TD
    A[Live cells or tissue] --> B[Crosslink protein-DNA with formaldehyde]
    B --> C[Lyse cells and isolate chromatin]
    C --> D[Fragment chromatin - sonication or enzymatic digestion]
    D --> E[Incubate with antibody specific to protein of interest]
    E --> F[Capture antibody-protein-DNA complex - Protein A/G beads]
    F --> G[Wash away nonspecific chromatin]
    G --> H[Reverse crosslinks - heat and Proteinase K]
    H --> I[Purify enriched DNA]
    I --> J[Analyze by qPCR, microarray - ChIP-chip, or sequencing - ChIP-seq]
```

### Step-by-Step Protocol Overview

#### 1. Crosslinking

Cells or tissue are treated with formaldehyde (typically 1%), which forms reversible covalent methylene bridges between proteins and DNA (and between adjacent proteins) that are in close physical proximity. The reaction is quenched with glycine to stop further crosslinking.

**Key Points**

- Formaldehyde crosslinking is efficient for capturing direct protein-DNA contacts and stable protein complexes but has a limited crosslinking radius (~2 Å), meaning indirect interactions further from the DNA may be under-captured
- Over-crosslinking can reduce chromatin solubility and epitope accessibility; crosslinking time is typically optimized (often 10 minutes at room temperature)
- Dual crosslinking (e.g., adding a protein-protein crosslinker like DSG before formaldehyde) is sometimes used to improve capture of factors that bind DNA indirectly via a bridging protein

#### 2. Cell Lysis and Chromatin Fragmentation

Cells are lysed and chromatin is fragmented to a size range suitable for downstream analysis (commonly 200–500 bp for standard ChIP-seq).

- **Sonication**: Mechanical shearing using focused ultrasonic energy; fragment size is controlled by sonication time, amplitude, and cycle number
- **Micrococcal nuclease (MNase) digestion**: An enzymatic alternative that preferentially cleaves DNA in nucleosome linker regions, often used for native ChIP (N-ChIP) of histone modifications where crosslinking is not required

**[Inference]** Sonication tends to be preferred for transcription factor ChIP because it generates more randomly distributed fragment ends, whereas MNase digestion is often favored for histone modification studies because it naturally respects nucleosome positioning.

#### 3. Immunoprecipitation

The sheared chromatin is incubated with an antibody specific to the protein or histone modification of interest. The antibody-protein-DNA complex is then captured using Protein A or Protein G conjugated to magnetic beads or agarose resin, exploiting the affinity of these bacterial proteins for the Fc region of antibodies.

**Key Points**

- Antibody specificity and validation are critical; antibodies should be validated for ChIP application specifically (Western blot specificity does not guarantee ChIP-grade performance) via knockout/knockdown controls or peptide competition
- A small aliquot of chromatin set aside before immunoprecipitation serves as the **input control**, representing total chromatin abundance and used to normalize enrichment signal
- An **IgG (isotype) control** using non-specific antibody of the same species/isotype is included to estimate background/nonspecific pulldown

#### 4. Washing

Stringent washing steps (using buffers of varying salt and detergent concentration) remove nonspecifically bound chromatin while preserving the specific antibody-antigen-DNA complex.

#### 5. Elution and Crosslink Reversal

Bound complexes are eluted from the beads, and crosslinks are reversed—typically by incubation at 65°C for several hours (or overnight) in the presence of high salt, which hydrolyzes the methylene bridges formed during crosslinking.

#### 6. DNA Purification and Analysis

RNase A and Proteinase K treatments remove contaminating RNA and protein, respectively, followed by DNA purification (phenol-chloroform extraction or column-based kits).

### Downstream Analysis Methods

#### ChIP-qPCR

Quantitative PCR using primers targeting specific candidate genomic regions (e.g., a suspected transcription factor binding site in a promoter). Enrichment is typically expressed relative to input DNA.

$$\% \text{Input} = 2^{-(C_t^{\text{ChIP}} - C_t^{\text{Input,adjusted}})} \times 100$$

**Key Points**

- Best suited for hypothesis-driven testing of a small number of known or candidate loci
- Requires appropriate negative control regions (genomic loci not expected to be bound) for interpretation

#### ChIP-chip

An older genome-wide method in which purified ChIP DNA is labeled and hybridized to a microarray representing genomic tiling probes. Largely superseded by ChIP-seq due to limited resolution and dynamic range.

#### ChIP-seq

Purified ChIP DNA is prepared into a sequencing library and subjected to high-throughput sequencing. Reads are aligned to a reference genome, and computational peak-calling algorithms identify regions of significant read enrichment relative to the input control, corresponding to protein binding sites.

```mermaid
flowchart LR
    A[ChIP-enriched DNA] --> B[Library preparation - end repair, adapter ligation]
    B --> C[High-throughput sequencing]
    C --> D[Align reads to reference genome]
    D --> E[Peak calling - compare ChIP vs input signal]
    E --> F[Identify binding sites / genomic annotation]
    F --> G[Motif analysis and downstream functional interpretation]
```

**Key Points**

- Peak-calling tools (e.g., MACS2) statistically identify regions where ChIP read density significantly exceeds background/input signal
- Sequencing depth requirements scale with genome size and the expected number/sharpness of binding sites (sharp transcription factor peaks vs. broad histone modification domains)
- Motif enrichment analysis of peak sequences can validate that identified regions match known DNA-binding motifs for the protein of interest

### Controls and Quality Metrics

**Key Points**

- **Input control**: Chromatin sample without immunoprecipitation, representing total DNA abundance; used for normalization
- **IgG/mock control**: Nonspecific antibody pulldown, representing background noise
- **Positive control locus**: A genomic region with well-established binding for the protein of interest, used to validate assay performance
- **Fraction of reads in peaks (FRiP)** and cross-correlation metrics are used in ChIP-seq quality assessment to judge signal-to-noise ratio
- ENCODE guidelines recommend performing ChIP in biological duplicate and assessing reproducibility (e.g., via the Irreproducible Discovery Rate, IDR)

### Variants and Related Techniques

- **Native ChIP (N-ChIP)**: Omits formaldehyde crosslinking, relying on the inherently stable nucleosome-DNA interaction; commonly used for histone modification studies
- **ChIP-exo / ChIP-nexus**: Adds a exonuclease digestion step after immunoprecipitation to trim unbound DNA down to the precise protein-DNA crosslink point, yielding near base-pair resolution of binding sites
- **CUT&RUN (Cleavage Under Targets and Release Using Nuclease)**: An antibody-guided, in situ alternative that tethers a Protein A/G-MNase fusion to the antibody-bound target in permeabilized cells/nuclei, cleaving DNA immediately flanking the binding site without crosslinking or sonication; generally offers lower background and requires fewer cells than traditional ChIP
- **CUT&Tag (Cleavage Under Targets and Tagmentation)**: Similar in principle to CUT&RUN but uses a Protein A/G-Tn5 transposase fusion to simultaneously cleave and tag DNA with sequencing adapters, streamlining library preparation
- **ChIP-loop / 3C-based hybrids**: Combine chromatin conformation capture with ChIP to study long-range chromatin interactions mediated by a specific protein

**[Inference]** CUT&RUN and CUT&Tag have become increasingly favored over traditional ChIP-seq in many labs when cell numbers are limiting or higher resolution/lower background is required, though traditional ChIP remains a well-validated standard, particularly for less accessible or fixed tissue samples.

### Common Pitfalls

- Insufficient or excessive crosslinking, affecting epitope accessibility or fragmentation efficiency
- Poor antibody specificity leading to high background or failure to enrich true binding sites
- Inadequate chromatin fragmentation (too large or too small fragment sizes) reducing resolution or DNA yield
- Insufficient input material, particularly problematic for rare cell populations or limited tissue samples
- Overinterpretation of ChIP-chip/ChIP-seq peaks without validation by an orthogonal method (e.g., ChIP-qPCR at candidate loci, reporter assays)

### Related Topics

- Reporter genes and protein tagging systems
- Yeast two-hybrid and protein-protein interaction assays
- Next-generation sequencing library preparation
- Chromatin structure and epigenetic modification
- Chromosome conformation capture (3C, Hi-C) techniques
- Bioinformatics peak-calling and motif discovery algorithms
- CRISPR-based epigenome editing (dCas9 fusion approaches)