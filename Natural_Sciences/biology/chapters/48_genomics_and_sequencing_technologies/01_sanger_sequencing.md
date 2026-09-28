## Sanger Sequencing

### Overview and Rationale

Sanger sequencing, also known as the chain-termination method, is a DNA sequencing technique developed by Frederick Sanger and colleagues that determines the nucleotide sequence of a DNA fragment by selectively incorporating chain-terminating dideoxynucleotides during in vitro DNA replication. Despite the rise of high-throughput next-generation sequencing platforms, Sanger sequencing remains the gold standard for validating specific sequences, confirming clones, and sequencing individual PCR products due to its high per-base accuracy and read length reliability.

**Key Points**

- Sanger sequencing generates reads typically 500–1000 bp in length with very high accuracy (often cited around 99.99% per base)
- The technique relies on the selective incorporation and subsequent chain termination caused by dideoxynucleotides (ddNTPs) lacking the 3'-hydroxyl group required for phosphodiester bond formation
- Modern Sanger sequencing is almost universally performed using the automated, fluorescent dye-terminator variant of the original method

### Chemical Basis: Chain Termination

DNA polymerase extends a growing DNA strand by adding nucleotides via a phosphodiester bond formed between the 3'-hydroxyl (3'-OH) group of the last incorporated nucleotide and the 5'-phosphate of the incoming nucleotide. Dideoxynucleotides (ddNTPs) lack this 3'-OH group entirely, so once one is incorporated, no further nucleotides can be added, permanently terminating that particular strand's extension.

$$\text{Growing strand-3'-OH} + \text{dNTP} \rightarrow \text{Extended strand-3'-OH (continues)}$$



$$\text{Growing strand-3'-OH} + \text{ddNTP} \rightarrow \text{Terminated strand-3'-H (no further extension)}$$

**Key Points**

- A sequencing reaction includes a mixture of normal deoxynucleotides (dNTPs) at high concentration and a small proportion of chain-terminating dideoxynucleotides (ddNTPs), so that termination occurs randomly and probabilistically at every possible position along the template as many copies are synthesized in parallel
- The result is a population of DNA fragments of every possible length, each terminating at the position where a ddNTP happened to be incorporated instead of the corresponding dNTP

### Original (Radiolabeled, Four-Reaction) Method

The original Sanger method used four separate sequencing reactions, each containing all four normal dNTPs plus a small amount of only one specific ddNTP (ddATP, ddCTP, ddGTP, or ddTTP), along with a radiolabeled primer or nucleotide for later detection.

```mermaid
flowchart TD
    A[Template DNA + primer + DNA polymerase] --> B[Reaction 1: dNTPs + ddATP]
    A --> C[Reaction 2: dNTPs + ddCTP]
    A --> D[Reaction 3: dNTPs + ddGTP]
    A --> E[Reaction 4: dNTPs + ddTTP]
    B --> F[Fragments of varying length, all ending in A]
    C --> G[Fragments of varying length, all ending in C]
    D --> H[Fragments of varying length, all ending in G]
    E --> I[Fragments of varying length, all ending in T]
    F --> J[Load all four reactions in separate lanes of polyacrylamide gel]
    G --> J
    H --> J
    I --> J
    J --> K[Electrophoretic separation by size]
    K --> L[Autoradiography detects radiolabeled bands]
    L --> M[Read sequence from bottom to top - smallest to largest fragment]
```

**Key Points**

- Each of the four reactions produces a nested set of fragments all sharing the same 5' end but terminating at every occurrence of that reaction's specific base
- The four reaction products are run in four adjacent lanes of a high-resolution polyacrylamide gel; fragment size is inversely related to migration distance, with smaller fragments migrating further
- The sequence is read directly from the gel autoradiograph, from the smallest fragment (bottom of the gel, closest to the primer) to the largest (top), by noting which lane contains a band at each successive size position

### Modern Automated (Dye-Terminator) Method

Contemporary Sanger sequencing uses fluorescently labeled ddNTPs, each of the four bases tagged with a spectrally distinct fluorescent dye, allowing all four termination reactions to be combined into a single tube and analyzed in a single capillary electrophoresis run.

```mermaid
flowchart TD
    A[Template DNA + primer + DNA polymerase] --> B[Single reaction: dNTPs + all four fluorescently labeled ddNTPs]
    B --> C[Thermal cycling - linear amplification, not exponential]
    C --> D[Population of fragments of all lengths, each labeled by terminating base]
    D --> E[Capillary electrophoresis - separation by size]
    E --> F[Laser excitation of fluorescent dye as fragments pass detector]
    F --> G[Fluorescence detector records color/wavelength per fragment]
    G --> H[Software generates chromatogram - peak color indicates base]
    H --> I[Base-calling software assigns sequence from peak order]
```

**Key Points**

- The sequencing reaction itself is a linear (not exponential) amplification, since only a single primer is used, extending a defined amount of template linearly with each thermal cycle rather than doubling product each cycle as in standard PCR
- Because each of the four ddNTPs bears a distinct fluorescent label, fragment identity (which base terminated it) can be determined directly from its fluorescence color as it passes a laser detector during capillary electrophoresis, eliminating the need for four separate lanes/reactions
- The output is a **chromatogram**, a plot of fluorescence intensity over time (correlating with fragment size) in which each peak's color indicates the terminating base at that position

### Capillary Electrophoresis

**Key Points**

- Modern Sanger sequencing instruments use narrow glass capillaries filled with a polymer sieving matrix rather than slab polyacrylamide gels, allowing higher resolution, faster run times, and automated, high-throughput sample processing
- Fragments are electrophoretically separated by size as they migrate through the capillary toward a laser detection window near the capillary's end, where fluorescence is recorded in real time
- Capillary array instruments can process many samples (commonly 24, 96, or more) simultaneously, substantially increasing throughput compared to the original single-gel format

### Sample Preparation Requirements

**Key Points**

- A relatively pure, single template species (e.g., a purified plasmid, a single PCR product, or a specific genomic region flanked by known primer sites) is required, since Sanger sequencing of a mixed template population produces overlapping, uninterpretable chromatogram peaks
- A sequencing primer complementary to a known sequence flanking the region of interest is required to initiate the reaction; the primer defines the start point and directionality of the read
- Template quality (absence of contaminating salts, proteins, or secondary structure) significantly affects read length and quality; GC-rich or highly repetitive regions can cause polymerase stalling or compression artifacts

### Read Interpretation and Quality Considerations

**Key Points**

- The earliest bases in a read (closest to the primer) are typically of lower quality due to reaction and detection artifacts near the start, while a well-optimized reaction commonly yields high-quality data from roughly position 20–50 through 700–900
- Signal quality (peak height, resolution, and background noise) is quantified in automated base-calling using quality scores analogous in concept to those used in next-generation sequencing
- Heterozygous positions (in diploid organism sequencing) appear as overlapping double peaks of two different colors at the same position, allowing detection of heterozygous single nucleotide variants directly from the chromatogram
- Sequencing in both directions (forward and reverse primers) across a region of interest is standard practice to confirm base calls and resolve ambiguous regions, since a base of uncertain quality in one direction is often clearly resolved in the other

### Comparison: Sanger Sequencing vs. Next-Generation Sequencing

| Feature | Sanger Sequencing | Next-Generation Sequencing (NGS) |
| --- | --- | --- |
| Throughput | Low (one sequence/capillary per run) | Very high (millions of reads in parallel) |
| Read length | Long (500–1000 bp) | Historically shorter (varies by platform) |
| Per-base accuracy | Very high | High, but varies by platform/position |
| Cost per base | High | Low |
| Cost per sample (single target) | Low | High (unless heavily multiplexed) |
| Typical use case | Targeted validation, clone confirmation, clinical variant confirmation | Genome-wide, transcriptome-wide, large-scale variant discovery |

**[Inference]** Because of its combination of high per-base accuracy, long contiguous read length, and low cost for single, targeted sequences, Sanger sequencing remains the preferred confirmatory method even in laboratories that routinely use NGS for discovery-scale sequencing, particularly for clinical variant confirmation and plasmid/clone validation where a definitive, unambiguous readout for one specific region is required.

### Applications

- Confirming the sequence of cloned plasmid inserts, mutagenesis products, and other recombinant DNA constructs
- Validating specific variants or mutations identified by next-generation sequencing (orthogonal confirmation)
- Clinical diagnostic confirmation of specific, targeted genetic variants
- Sequencing of PCR amplicons for targeted genotyping or short-region resequencing
- Historically, the primary method used in early large-scale genome sequencing projects (including the original Human Genome Project draft sequence, later supplemented and largely supplanted by NGS approaches for large-scale work)

### Related Topics

- Next-generation sequencing platforms and technologies
- PCR fundamentals and primer design
- Site-directed mutagenesis and clone verification
- Molecular cloning and plasmid construction
- Genetic variant calling and interpretation
- Capillary electrophoresis principles
- Human Genome Project history and methodology