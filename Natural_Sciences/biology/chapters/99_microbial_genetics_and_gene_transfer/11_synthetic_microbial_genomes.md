## Synthetic Microbial Genomes


### Overview

Synthetic microbial genomes refer to bacterial or archaeal genomes that have been chemically synthesized de novo, extensively redesigned, or assembled from synthetic DNA fragments rather than propagated solely through natural replication of an existing organism's genome. This field, often termed synthetic genomics, sits at the intersection of microbial genetics, genome engineering, and synthetic biology, and has produced landmark demonstrations including fully synthetic bacterial chromosomes capable of supporting a living cell.

### Foundational Concepts

**Key Points**

- **Genome synthesis** involves chemically producing DNA oligonucleotides, assembling them hierarchically into progressively larger fragments, and ultimately into a complete chromosome-sized construct
- **Genome minimization** is a closely related goal: systematically removing non-essential genes to define and construct a "minimal genome" containing only genes required for viability under defined laboratory conditions
- **Genome recoding** involves large-scale, genome-wide alteration of codon usage (e.g., removing specific codons entirely and reassigning their function), enabling applications such as viral resistance or incorporation of non-standard amino acids
- These approaches are distinguished from routine genetic engineering primarily by scale: synthetic genomics operates at the level of whole chromosomes or substantial genome fractions, rather than individual gene edits

### Landmark Achievements

#### JCVI-syn1.0

**Key Points**

- Produced by the J. Craig Venter Institute, representing the first bacterial cell controlled entirely by a chemically synthesized genome
- The synthetic genome was designed based on the natural genome of *Mycoplasma mycoides*, chosen partly for its comparatively small genome size
- The synthesized genome was transplanted into a recipient *Mycoplasma capricolum* cell that had been enzymatically emptied of its native chromosome, after which the recipient cell began replicating and expressing exclusively the synthetic genome's genetic information
- Watermark sequences (encoded, non-biological identifying text, including an email address and quotations, translated into a DNA-compatible code) were embedded within non-coding regions of the synthetic genome to distinguish it unambiguously from any natural genome and to demonstrate the precision of the synthesis and assembly process

#### JCVI-syn3.0 (Minimal Genome)

**Key Points**

- Built upon the JCVI-syn1.0 platform with the specific goal of genome minimization
- Constructed via iterative rounds of design, synthesis, and viability testing, systematically removing genes and gene clusters judged non-essential based on transposon mutagenesis data and comparative genomic analysis
- Resulted in a genome of roughly 470-something genes (a considerably reduced count relative to the parental genome), representing an experimentally validated approximation of a minimal gene set sufficient for autonomous cellular life under rich laboratory growth conditions [Inference: exact gene counts and subsequent minor revisions (e.g., syn3A) have varied slightly across published iterations of this work, and figures should be checked against the specific publication referenced]
- Notably, a substantial fraction of retained essential genes had unknown or poorly characterized functions at the time of publication, highlighting significant gaps in fundamental understanding of core cellular biology even in an intensively studied minimal system

### Diagram: Synthetic Genome Construction and Transplantation Workflow

```mermaid
flowchart TD
    A[Design genome sequence in silico] --> B[Chemically synthesize short oligonucleotides]
    B --> C[Assemble oligonucleotides into intermediate fragments in vitro]
    C --> D[Assemble intermediate fragments into full chromosome in yeast]
    D --> E[Isolate assembled synthetic chromosome]
    E --> F[Transplant synthetic genome into enzymatically emptied recipient cell]
    F --> G{Recipient cell viable and replicating?}
    G -->|Yes| H[Cell now controlled entirely by synthetic genome]
    G -->|No| I[Redesign genome or troubleshoot assembly/transplant protocol]
```

### Genome Assembly Strategies

**Key Points**

- **Hierarchical in vitro assembly**: short synthetic oligonucleotides are joined into progressively larger fragments (often via overlap-based methods such as Gibson assembly, which uses a combination of exonuclease, polymerase, and ligase activities to join overlapping DNA fragments in a single isothermal reaction)
- **Yeast-based assembly**: large DNA fragments are introduced into *Saccharomyces cerevisiae*, where the yeast's highly efficient native homologous recombination machinery assembles overlapping fragments into a complete, large circular chromosome maintained as a yeast artificial chromosome (YAC) or similar construct
- **Whole-genome transplantation**: the assembled synthetic chromosome is purified and introduced into a recipient cell whose native chromosome has been removed or otherwise inactivated, such that cellular machinery in the recipient cytoplasm "boots up" the new genome
- Design considerations at each assembly stage include avoiding sequences toxic to the yeast or bacterial intermediate hosts, managing repetitive sequences that can cause unwanted recombination during assembly, and incorporating unique sequence tags at fragment junctions to facilitate troubleshooting of assembly errors

### Genome Recoding Projects

**Key Points**

- Large-scale genome recoding efforts have targeted recoding of the *Escherichia coli* genome to reassign specific codons, most notably efforts to eliminate one or more of the redundant sense codons or the standard stop codons across the entire genome and reassign the freed codon
- Applications of recoded genomes include engineering resistance to natural bacteriophages and horizontally transferred mobile genetic elements (since these elements typically depend on the standard genetic code and unmodified codon usage of the host), and enabling stable, genome-wide incorporation of non-standard amino acids at reassigned codon positions for novel protein engineering applications
- Recoding at genome scale requires editing hundreds to thousands of individual codon instances across the chromosome, historically necessitating iterative, multiplexed genome engineering approaches performed over many rounds [Inference: the specific engineering methodology and scale of multiplexing employed have evolved across different recoding projects and continue to be refined]

### Practical and Methodological Considerations

**Example: General Workflow for Designing a Reduced Synthetic Genome (Conceptual Outline)**

1. Begin with a well-characterized reference genome as the design template.
2. Perform comprehensive transposon insertion mutagenesis (or equivalent functional genomics screening) across the reference genome to identify genes tolerant of disruption under the intended growth condition.
3. Computationally design a reduced genome sequence, removing candidate non-essential genes while preserving genes identified as essential or as having unclear but potentially critical function.
4. Synthesize the redesigned genome in segments and assemble using hierarchical in vitro and/or yeast-based assembly methods.
5. Transplant the assembled synthetic genome into a compatible recipient cell and assess viability.
6. If the transplanted genome fails to produce a viable cell, iteratively identify and restore genes that were incorrectly classified as non-essential, then repeat synthesis and transplantation.

[Behavior in step 6 may vary significantly depending on genetic background, growth conditions, and unanticipated genetic interactions (epistasis) between genes classified individually as non-essential but jointly required.]

### Applications and Significance

- Synthetic minimal genomes provide a foundational chassis for **bottom-up synthetic biology**, offering a simplified, well-characterized genetic background onto which engineered pathways or functions can be added with reduced risk of unpredictable interactions from non-essential native genes.
- Genome-scale synthesis and recoding techniques have direct biotechnological applications, including engineering production strains with enhanced genetic stability, biocontainment (e.g., strains dependent on non-standard amino acids not present outside the laboratory), and resistance to phage contamination in industrial fermentation processes.
- These projects have substantially advanced practical DNA synthesis and assembly technology more broadly, with methodological improvements benefiting genetic engineering workflows across microbiology, even outside dedicated whole-genome synthesis efforts.
- The persistence of numerous genes of unknown function within even minimized genomes underscores ongoing gaps in the fundamental understanding of core cellular processes, framing genome minimization partly as a basic-science tool for identifying and characterizing essential but poorly understood genes, in addition to its engineering applications.

**Related Topics**

- Gibson assembly and other DNA assembly methods
- Genome minimization and essential gene identification via transposon mutagenesis
- Whole-genome transplantation techniques
- Genetic code expansion and non-standard amino acid incorporation
- Biocontainment strategies for engineered microorganisms
- CRISPR-based multiplexed genome editing
- Bottom-up versus top-down approaches in synthetic biology