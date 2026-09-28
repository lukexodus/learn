## Next Generation Sequencing Platforms


### Overview and Rationale

Next-generation sequencing (NGS), also called high-throughput or massively parallel sequencing, encompasses a family of technologies that sequence millions to billions of DNA fragments simultaneously, dramatically increasing throughput and reducing per-base cost relative to Sanger sequencing. This shift from sequencing one fragment at a time to massively parallel sequencing of an entire fragmented genomic or transcriptomic library has enabled whole-genome sequencing, large-scale variant discovery, transcriptomics, and epigenomics at a scale and cost previously impossible.

**Key Points**

- NGS platforms generally follow a common conceptual pipeline: library preparation (fragmenting and tagging DNA/RNA with adapters), amplification or single-molecule immobilization, massively parallel sequencing reactions, and computational base-calling and alignment
- Platforms differ substantially in their underlying chemistry, read length, throughput, error profile, and cost structure, making platform choice application-dependent
- Broadly, platforms fall into **short-read sequencing by synthesis** (Illumina, the dominant platform), **ion semiconductor sequencing** (Ion Torrent), and **long-read single-molecule sequencing** (PacBio, Oxford Nanopore)

### General NGS Workflow

```mermaid
flowchart TD
    A[Extract DNA/RNA sample] --> B[Fragment nucleic acid - mechanical or enzymatic]
    B --> C[End repair and adapter ligation - library preparation]
    C --> D[PCR amplification of library - if required by platform]
    D --> E[Load library onto sequencing platform]
    E --> F[Massively parallel sequencing reaction]
    F --> G[Raw signal/image capture per cycle or per molecule]
    G --> H[Base-calling - convert raw signal to nucleotide sequence]
    H --> I[Quality filtering and adapter trimming]
    I --> J[Alignment to reference genome or de novo assembly]
    J --> K[Downstream analysis - variant calling, expression quantification, etc.]
```

**Key Points**

- Library preparation strategy varies by application: whole-genome sequencing uses randomly fragmented genomic DNA, RNA-seq requires reverse transcription of RNA to cDNA, and targeted sequencing (e.g., exome sequencing) incorporates a hybridization- or amplicon-based enrichment step for regions of interest
- Adapters ligated to library fragments serve multiple purposes: providing a priming site for sequencing, and (via unique index/barcode sequences) enabling multiple samples to be pooled and sequenced together in a single run (multiplexing)

### Illumina Sequencing by Synthesis (SBS)

The dominant NGS platform by market share and installed base, using reversible dye-terminator chemistry on a solid-phase flow cell.

#### Bridge Amplification and Cluster Generation

Library fragments are hybridized to complementary oligonucleotides covalently attached to the flow cell surface. Each fragment is then clonally amplified in place through repeated cycles of bridge amplification, forming a dense cluster of identical copies at each physical location on the flow cell.

```mermaid
flowchart TD
    A[Library fragment with adapters binds flow cell oligo] --> B[Fragment bends to bind adjacent complementary oligo - bridge]
    B --> C[Polymerase extends to form double-stranded bridge]
    C --> D[Denaturation - two single strands now attached to surface]
    D --> E[Repeat bridge amplification cycles]
    E --> F[Clonal cluster of ~1000+ identical fragment copies formed]
    F --> G[Linearize and remove reverse strands - single-stranded template cluster remains]
```

#### Sequencing Cycle Chemistry

Each sequencing cycle incorporates one fluorescently labeled, reversibly terminated nucleotide across all clusters simultaneously, followed by imaging and chemical cleavage of the terminator/label to allow the next cycle.

**Key Points**

- All four nucleotides (each labeled with a distinct fluorescent dye and bearing a removable 3' blocking group) are present in each cycle; only the correctly complementary base is incorporated at each cluster, and imaging captures the color signal from every cluster simultaneously across the flow cell
- After imaging, the fluorescent label and the 3' blocking group are chemically cleaved, regenerating a free 3'-OH and allowing the next base to be added in the subsequent cycle
- This cycle-by-cycle, image-per-cycle process is repeated for the desired read length (commonly 50–300 bp per end), with paired-end sequencing (reading from both ends of each fragment) commonly used to improve alignment accuracy and enable detection of structural variants

**Key Points**

- Illumina platforms offer very high throughput and low per-base cost, with read lengths that are comparatively short relative to long-read platforms, making them well suited to applications where short, highly accurate reads are sufficient (variant calling against a reference genome, RNA-seq quantification, ChIP-seq)
- Per-base accuracy is generally very high, though accuracy can decline somewhat toward the end of longer reads as fluorescent signal and phasing artifacts accumulate across cycles

### Ion Semiconductor Sequencing (Ion Torrent)

Detects nucleotide incorporation directly through a change in pH rather than optical fluorescence detection.

**Key Points**

- Each nucleotide incorporation event releases a hydrogen ion (proton) as a natural byproduct of phosphodiester bond formation; Ion Torrent technology detects the resulting small pH change using a semiconductor-based ion sensor beneath each sequencing well
- Because detection relies on sequential addition of one unlabeled nucleotide type at a time (rather than all four simultaneously as in Illumina chemistry), the absence of fluorescent labeling and imaging steps allows comparatively fast run times
- **[Inference]** A recognized limitation of this chemistry is reduced accuracy in homopolymer regions (runs of the same base), since the magnitude of the pH signal (proportional to the number of consecutively incorporated identical bases) becomes harder to precisely quantify as the homopolymer length increases, increasing the risk of insertion/deletion errors at these positions

### Long-Read Single-Molecule Sequencing

#### Pacific Biosciences (PacBio) — Single-Molecule Real-Time (SMRT) Sequencing

Uses a single DNA polymerase molecule immobilized at the bottom of a nanophotonic well (a zero-mode waveguide), sequencing a single DNA molecule in real time as fluorescently labeled nucleotides are incorporated.

**Key Points**

- The zero-mode waveguide restricts the observable detection volume to a tiny region surrounding the immobilized polymerase, allowing individual fluorescent nucleotide incorporation events to be distinguished from the vastly larger pool of free-floating labeled nucleotides in solution
- The fluorescent label is attached to the phosphate group (rather than the base itself) and is cleaved off as a natural byproduct of the polymerization reaction, allowing continuous, unmodified strand synthesis and enabling very long, continuous reads
- PacBio's **HiFi (High-Fidelity) sequencing** mode uses a circular consensus sequencing approach, in which the polymerase repeatedly sequences a circularized template multiple times, and the resulting multiple passes are computationally combined to generate a single highly accurate consensus read, combining long read length with high per-base accuracy

#### Oxford Nanopore Sequencing

Passes a single DNA (or RNA) strand through a protein nanopore embedded in a membrane, measuring characteristic disruptions in an ionic current as different nucleotide sequences pass through the pore's narrowest constriction point.

```mermaid
flowchart TD
    A[Single DNA/RNA strand threaded through nanopore] --> B[Motor protein controls translocation speed]
    B --> C[Nucleotide sequence passes through pore constriction]
    C --> D[Characteristic disruption in ionic current measured]
    D --> E[Real-time electrical signal recorded per pore]
    E --> F[Base-calling software - typically deep learning-based - converts current signal to sequence]
```

**Key Points**

- Because sequencing is based on direct electrical signal detection as a native or minimally modified molecule passes through the pore, no optical imaging, fluorescent labeling, or DNA synthesis is required during the sequencing reaction itself
- Read length is determined largely by the length of the input DNA/RNA molecule itself rather than a fixed cycle-based limit, allowing extremely long reads (potentially hundreds of kilobases or longer) when high-molecular-weight input material is used
- Device formats range from small, portable USB-powered sequencers to higher-throughput benchtop and production-scale instruments, offering a notably different form factor and deployment flexibility (including field-based sequencing applications) compared to other major platforms
- Native RNA sequencing (without a reverse transcription step) and direct detection of certain base modifications (e.g., DNA methylation) from the native electrical signal are noted capabilities distinguishing this chemistry from synthesis-based approaches

### Comparison of Major NGS Platform Categories

| Feature | Illumina (SBS) | Ion Torrent | PacBio (SMRT/HiFi) | Oxford Nanopore |
| --- | --- | --- | --- | --- |
| Detection method | Fluorescence imaging | pH/proton detection | Real-time fluorescence | Ionic current disruption |
| Typical read length | Short (50–300 bp) | Short-moderate | Long (avg. kb-scale); HiFi highly accurate | Very long (kb to Mb-scale) |
| Raw per-base accuracy | Very high | Moderate-high | High (continuous long reads); very high (HiFi consensus) | Historically lower; improved substantially with newer chemistry/base-calling |
| Throughput | Very high | Moderate | Moderate | Variable (portable to high-throughput) |
| Homopolymer handling | Generally good | Weaker | Generally good | Improved but historically a challenge |
| Notable strength | Cost-effective, high-accuracy short reads | Fast run times | Long reads with high accuracy (HiFi) | Ultra-long reads, portability, direct RNA/modification detection |

**[Inference]** Because short-read and long-read platforms have complementary strengths — short reads offering high per-base accuracy and low cost, long reads offering superior performance across repetitive regions and structural variant detection — many large-scale genome projects now use a hybrid approach, combining both read types for a more complete and accurate assembly than either technology alone would provide.

### Key Applications Enabled by NGS

- **Whole-genome sequencing (WGS)**: Comprehensive sequencing of an organism's entire genome
- **Whole-exome sequencing (WES)**: Targeted sequencing of protein-coding regions only, reducing cost while capturing the majority of known disease-relevant variants
- **RNA sequencing (RNA-seq)**: Quantifying gene expression and detecting novel transcripts, splice variants, and fusion transcripts
- **ChIP-seq**: Genome-wide mapping of protein-DNA interactions (see Chromatin Immunoprecipitation)
- **Metagenomics**: Sequencing of mixed microbial communities directly from environmental or clinical samples without prior culturing
- **Single-cell sequencing**: Applying NGS chemistry to individually barcoded single cells, enabling resolution of cell-to-cell heterogeneity
- **Long-read structural variant and haplotype phasing**: Particularly enabled by PacBio and Oxford Nanopore's ability to span repetitive or structurally complex genomic regions that short reads cannot uniquely resolve

### Data Analysis Considerations

**Key Points**

- Base-calling converts raw platform-specific signal (fluorescence intensity, pH change, ionic current) into a nucleotide sequence, typically accompanied by a per-base quality score reflecting the software's confidence in that call
- Reads are subsequently aligned to a reference genome (or assembled de novo in the absence of a reference) using specialized alignment algorithms adapted to each platform's characteristic read length and error profile
- Sequencing depth (coverage) — the average number of independent reads covering a given genomic position — is a key experimental design parameter, with required depth varying by application (e.g., low coverage sufficient for large-scale genotyping, higher coverage required for confident low-frequency variant detection)

### Related Topics

- Sanger sequencing and its continued role in sequence validation
- Sequencing library preparation strategies
- RNA sequencing and transcriptomic analysis
- Single-cell sequencing methodologies
- Genome assembly algorithms (reference-based vs. de novo)
- Variant calling and bioinformatics pipelines
- Chromatin immunoprecipitation and ChIP-seq