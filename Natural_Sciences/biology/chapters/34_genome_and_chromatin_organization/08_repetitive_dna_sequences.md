## Repetitive DNA Sequences


### Overview

Repetitive DNA sequences are stretches of DNA that occur in multiple copies throughout a genome, ranging from short tandem repeats a few nucleotides long to large transposable elements spanning thousands of base pairs. In many eukaryotic genomes, repetitive elements constitute a substantial fraction of total genomic DNA (in humans, roughly half), playing structural roles at centromeres and telomeres, contributing to genome evolution, and, in some cases, causing disease when repeat number becomes unstable.

### Key Points

- Repetitive DNA is broadly classified into **tandem repeats** (contiguous, head-to-tail copies) and **interspersed repeats** (copies scattered throughout the genome, largely derived from transposable elements).
- Tandem repeats are subdivided by repeat unit size and array length into **satellite DNA**, **minisatellites**, and **microsatellites (STRs)**.
- Interspersed repeats are dominated by **transposable elements (TEs)**, classified into **DNA transposons** and **retrotransposons** (LTR and non-LTR types).
- Repetitive sequences constitute structural components of **centromeres** and **telomeres**.
- Expansion of certain microsatellite repeats underlies numerous **trinucleotide repeat expansion diseases**.
- Repetitive elements are a major driver of **genome evolution**, contributing to genomic instability, gene regulatory innovation, and speciation.

### Classification of Repetitive DNA

```mermaid
flowchart TD
    A["Repetitive DNA"] --> B["Tandem Repeats"]
    A --> C["Interspersed Repeats"]
    B --> B1["Satellite DNA (large arrays, centromeric/heterochromatic)"]
    B --> B2["Minisatellites (VNTRs, 10-60 bp units)"]
    B --> B3["Microsatellites (STRs, 1-6 bp units)"]
    C --> C1["DNA Transposons (Class II)"]
    C --> C2["Retrotransposons (Class I)"]
    C2 --> C2a["LTR retrotransposons (e.g., endogenous retroviruses)"]
    C2 --> C2b["Non-LTR retrotransposons (LINEs, SINEs)"]
```

### Tandem Repeats

Tandem repeats consist of a short DNA sequence motif repeated consecutively, in a head-to-tail arrangement, at a specific genomic locus.

**Satellite DNA:**

- Repeat units ranging from a few to several hundred base pairs, organized into large arrays spanning hundreds of kilobases to megabases.
- Concentrated at **centromeres** (e.g., human alpha-satellite DNA, ~171 bp repeat unit) and other heterochromatic regions.
- Named "satellite" because such repetitive sequences often separate as a distinct band ("satellite band") during density-gradient (CsCl) centrifugation, owing to their distinct base composition relative to bulk genomic DNA.
- Largely transcriptionally silent and packaged as constitutive heterochromatin.

**Minisatellites (Variable Number Tandem Repeats, VNTRs):**

- Repeat unit size: ~10–60 bp.
- Array lengths: typically hundreds of base pairs to a few kilobases.
- Show high variability in repeat copy number between individuals, forming the molecular basis of classical **DNA fingerprinting** techniques (developed by Alec Jeffreys).
- Often located near telomeres and other genomic regions prone to recombination.

**Microsatellites (Short Tandem Repeats, STRs):**

- Repeat unit size: 1–6 bp (e.g., mono-, di-, tri-, tetra-nucleotide repeats).
- Extremely abundant and highly polymorphic in repeat number across individuals.
- Widely used in **forensic DNA profiling** (e.g., CODIS STR loci), paternity testing, and population genetics studies.
- Prone to **replication slippage**, a mechanism generating length polymorphism (see below).

### Replication Slippage Mechanism

Microsatellites are inherently unstable due to their repetitive structure, which predisposes them to strand slippage during DNA replication.

```mermaid
flowchart TD
    A["DNA polymerase replicates repetitive tract"] --> B["Transient dissociation of polymerase/template"]
    B --> C["Nascent strand re-anneals out of register"]
    C --> D["Loop-out of unpaired repeat unit(s)"]
    D --> E["Loop on template strand -> deletion in daughter strand"]
    D --> F["Loop on nascent strand -> insertion/expansion in daughter strand"]
```

[Inference] The precise slippage rate at any given microsatellite locus depends on repeat unit size, purity of the repeat tract, existing repeat number, and local chromatin/sequence context, so mutation rates vary considerably across loci rather than following a single universal rate.

### Trinucleotide Repeat Expansion Diseases

A specific and clinically significant category of microsatellite instability involves pathological expansion of trinucleotide (and in some cases longer) repeats beyond a normal threshold, causing disease.

| Disease | Repeat | Gene | Typical Location |
| --- | --- | --- | --- |
| Huntington's disease | CAG | *HTT* | Coding region (polyglutamine expansion) |
| Fragile X syndrome | CGG | *FMR1* | 5' UTR |
| Myotonic dystrophy type 1 | CTG | *DMPK* | 3' UTR |
| Friedreich's ataxia | GAA | *FXN* | Intron |
| Spinocerebellar ataxias (several types) | CAG (typically) | Various | Coding region (polyglutamine) |

**General features:**

- Disease severity and age of onset often correlate with repeat length, and repeats can further expand across generations, a phenomenon termed **anticipation**.
- Expansions occurring within coding sequence (e.g., CAG encoding polyglutamine) produce toxic protein products; expansions in non-coding regions (UTRs, introns) typically cause disease through RNA-mediated toxicity or transcriptional silencing.

### Interspersed Repeats: Transposable Elements

Transposable elements (TEs) are mobile DNA sequences capable of relocating within the genome, and constitute the largest fraction of repetitive DNA in many eukaryotic genomes (approximately 45% of the human genome).

**Class II: DNA Transposons**

- Move via a **"cut-and-paste" mechanism**, excised from one genomic location and reinserted elsewhere, mediated by a self-encoded **transposase** enzyme.
- Flanked by **terminal inverted repeats (TIRs)** recognized by transposase.
- Largely inactive (non-autonomous, fixed as fossil remnants) in the modern human genome.

**Class I: Retrotransposons ("copy-and-paste" via an RNA intermediate)**

*LTR retrotransposons:*

- Flanked by **long terminal repeats (LTRs)**, structurally resembling integrated retroviruses.
- Encode **reverse transcriptase** and **integrase** to convert RNA intermediate back to DNA and insert it elsewhere in the genome.
- Include **endogenous retroviruses (ERVs)**, remnants of ancient retroviral infections fixed in the germline.

*Non-LTR retrotransposons:*

- **LINEs (Long Interspersed Nuclear Elements)**: e.g., **LINE-1 (L1)**, ~6 kb, autonomous (self-encodes reverse transcriptase and endonuclease); one of the few TE families still actively mobile in the modern human genome.
- **SINEs (Short Interspersed Nuclear Elements)**: e.g., **Alu elements** in humans (~300 bp, derived from the 7SL RNA gene), non-autonomous, relying on LINE-1 machinery for mobilization; Alu elements alone constitute roughly 10% of the human genome by copy number.

**Retrotransposition mechanism ("copy-and-paste"):**

```mermaid
flowchart LR
    A["TE transcribed into RNA intermediate"] --> B["Reverse transcriptase converts RNA to cDNA"]
    B --> C["Integrase/endonuclease inserts new DNA copy at target site"]
    C --> D["Original copy remains; new copy added elsewhere in genome"]
```

### Biological and Evolutionary Significance of Repetitive DNA

- **Structural roles**: satellite DNA at centromeres provides the chromatin substrate for kinetochore assembly; telomeric repeats protect chromosome ends.
- **Genomic instability**: unequal crossing over between repeat arrays (especially minisatellites and segmental duplications) can cause deletions, duplications, and structural rearrangements.
- **Gene regulatory innovation**: transposable element insertions have been co-opted throughout evolution as promoters, enhancers, and alternative exons, contributing to regulatory network evolution. [Inference] While numerous specific examples of TE-derived regulatory elements are well documented, the overall genome-wide proportion of functionally co-opted (versus neutral or deleterious) TE insertions remains actively studied and likely differs across species and TE families.
- **Genome size variation ("C-value paradox")**: differences in repetitive DNA content, rather than gene number, account for much of the dramatic variation in genome size across eukaryotic species.
- **Insertional mutagenesis**: de novo TE insertions (notably LINE-1) can disrupt gene function and have been documented as causes of specific human genetic diseases in rare cases.

### Techniques for Studying Repetitive DNA

| Technique | Application |
| --- | --- |
| PCR with repeat-flanking primers / capillary electrophoresis | Sizing microsatellite/STR alleles (forensics, diagnostics) |
| Southern blotting | Measuring large tandem repeat array sizes (e.g., trinucleotide expansions) |
| Long-read sequencing (PacBio, Oxford Nanopore) | Resolving repeat-rich, structurally complex regions poorly captured by short-read sequencing |
| RepeatMasker / bioinformatic repeat annotation | Genome-wide identification and classification of repeat families |
| Fluorescence In Situ Hybridization (FISH) | Cytogenetic visualization of satellite DNA and repeat-rich chromosomal regions |

[Unverified] Precise genome-wide percentage estimates for specific repeat classes (e.g., "~45% TE-derived") are dependent on the reference genome version, annotation pipeline, and detection thresholds used, and figures reported across sources can vary.

### Related Topics

- Centromeric alpha-satellite DNA and kinetochore assembly
- Telomeric repeat structure and telomerase biology
- Trinucleotide repeat expansion diseases and anticipation
- Transposable element regulation and genome defense (piRNA pathway, DNA methylation silencing)
- Forensic STR profiling and DNA fingerprinting methodology
- Segmental duplications and genomic structural variation
- Long-read sequencing technologies for repeat-resolved genome assembly
- Endogenous retroviruses and their role in genome evolution