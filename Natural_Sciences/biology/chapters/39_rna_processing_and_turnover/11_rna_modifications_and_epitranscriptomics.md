## RNA Modifications and Epitranscriptomics


### Overview

Epitranscriptomics is the study of post-transcriptional chemical modifications to RNA molecules that alter their structure, stability, localization, translation, or interactions without changing the underlying nucleotide sequence. Over 170 distinct chemical modifications have been catalogued across all RNA species (mRNA, tRNA, rRNA, snRNA, snoRNA, and non-coding RNAs). These marks are deposited, recognized, and removed by dedicated enzyme classes, giving rise to a "writer-reader-eraser" regulatory paradigm analogous to epigenetic histone and DNA modification systems.

### Writer-Reader-Eraser Framework

**Key Points**

- **Writers**: Enzymes that catalyze the addition of chemical modifications (methyltransferases, pseudouridine synthases, etc.)
- **Readers**: Proteins that recognize modified nucleotides and translate the mark into a functional outcome
- **Erasers**: Demethylases and related enzymes that remove modifications, conferring reversibility

This framework establishes epitranscriptomic marks as dynamic regulatory signals rather than static chemical decorations, allowing rapid modulation of RNA fate in response to cellular signals.

```mermaid
flowchart LR
    A[Unmodified RNA] -->|Writer enzyme| B[Modified RNA]
    B -->|Reader protein binds| C[Functional outcome:<br/>stability, splicing,<br/>translation, export]
    B -->|Eraser enzyme| A
    C --> D[Altered gene expression]
```

### N6-Methyladenosine (m6A)

The most abundant and best-studied internal mRNA modification, occurring predominantly within the DRACH consensus motif (D=A/G/U, R=A/G, H=A/C/U), enriched near stop codons and in 3' UTRs.

#### Writers (m6A Methyltransferase Complex)

- **METTL3**: Catalytically active subunit; transfers methyl group from S-adenosylmethionine (SAM) to adenosine N6 position
- **METTL14**: Catalytically inactive but structurally required; forms heterodimer with METTL3, stabilizing RNA binding
- **WTAP**: Regulatory subunit; localizes the complex to nuclear speckles
- **Additional components**: VIRMA (KIAA1429), RBM15/RBM15B, ZC3H13, CBLL1

#### Erasers (Demethylases)

- **FTO** (Fat mass and obesity-associated protein): Fe(II)/α-ketoglutarate-dependent dioxygenase; also acts on m6Am
- **ALKBH5**: Highly specific for m6A; enriched in nuclear speckles; important in spermatogenesis

#### Readers

| Reader | Location | Functional Effect |
| --- | --- | --- |
| YTHDF1 | Cytoplasm | Promotes translation initiation |
| YTHDF2 | Cytoplasm | Recruits CCR4-NOT complex; promotes mRNA decay |
| YTHDF3 | Cytoplasm | Cooperates with YTHDF1/2 |
| YTHDC1 | Nucleus | Regulates splicing, nuclear export |
| YTHDC2 | Cytoplasm | RNA helicase activity; germline development |
| IGF2BP1/2/3 | Cytoplasm | Stabilizes target mRNAs (decay-independent of YTHDF2) |

**Example**

A typical m6A-marked transcript undergoes the following lifecycle:

$$\text{Pre-mRNA} \xrightarrow{\text{METTL3/14 complex}} \text{m6A-mRNA} \xrightarrow{\text{YTHDF2 binding}} \text{Deadenylation} \rightarrow \text{Decay}$$

Detection of m6A sites experimentally is typically performed via MeRIP-seq (methylated RNA immunoprecipitation sequencing) or the higher-resolution miCLIP (m6A individual-nucleotide-resolution crosslinking and immunoprecipitation).

### Pseudouridine (Ψ)

The most abundant RNA modification overall (by total copy number across the transcriptome), formed by isomerization of uridine — rotation of the base relative to the ribose via a C-C glycosidic bond rather than the standard C-N bond.

#### Writers

- **Pseudouridine synthases (PUS family)**: PUS1, PUS7, PUS10, RPUSD2/4, TRUB1 — act via RNA-independent mechanisms
- **Dyskerin (DKC1) complex**: RNA-guided pseudouridylation using H/ACA box snoRNAs as guide RNAs; complex includes NOP10, NHP2, GAR1

#### Functional Consequences

- Increases base-pairing stability and RNA rigidity (additional hydrogen bond donor at N1)
- In tRNA: stabilizes anticodon loop structure, affects wobble decoding
- In mRNA: pseudouridylation of stop codons can induce **stop-codon readthrough** — a property exploited in mRNA vaccine and therapeutic design
- Mutations in DKC1 cause **X-linked dyskeratosis congenita**, linked to telomere maintenance defects

**Detection method**: CMC (N-cyclohexyl-N'-(2-morpholinoethyl)carbodiimide) derivatization followed by RT-stop sequencing (Pseudo-seq, PSI-seq, CeU-seq)

### 5-Methylcytosine (m5C)

#### Writers

- **NSUN family** (NSUN1–7): NSUN2 is the primary mRNA/tRNA methyltransferase
- **DNMT2 (TRDMT1)**: Despite its name, methylates tRNA (specifically tRNA-Asp) rather than DNA

#### Readers

- **ALYREF**: Nuclear export adaptor; recognizes m5C to promote mRNA nuclear export
- **YBX1**: Stabilizes m5C-marked transcripts

#### Function

- tRNA m5C modifications near the anticodon loop protect against endonucleolytic cleavage under stress
- Implicated in mRNA export efficiency and stability

### N1-Methyladenosine (m1A)

Introduces a positive charge on the Watson-Crick face of adenosine, directly disrupting standard base pairing — a structurally more disruptive modification than m6A.

- **Writers**: TRMT6/TRMT61A complex (mRNA and tRNA); TRMT10C (mitochondrial tRNA)
- **Erasers**: ALKBH1, ALKBH3
- Concentrated at the 5' UTR and near the start codon in mRNA; can promote translation by altering secondary structure
- Highly abundant in tRNA at position 58 (T-loop), critical for proper tRNA folding and stability at high temperatures in thermophiles

### 2'-O-Methylation (Nm/Cm/Gm/Um)

Methylation of the ribose 2'-hydroxyl group rather than the base — confers resistance to nuclease degradation.

- **Writers**: Fibrillarin (FBL), guided by C/D box snoRNAs in rRNA and snRNA; TARBP1, FTSJ1 for tRNA
- Abundant in rRNA at functionally critical sites within the peptidyl transferase center and decoding center
- 2'-O-methylation at viral RNA termini is a **self/non-self discrimination signal** recognized by the innate immune sensor RIG-I; viral RNA lacking this mark triggers interferon responses

### N4-Acetylcytidine (ac4C)

- **Writer**: NAT10 (N-acetyltransferase 10), the only known ac4C writer, requires SNORD13 and THUMPD1 as cofactors for mRNA targeting
- Enhances mRNA stability and translation efficiency by stabilizing codon-anticodon interactions
- Detected via RNA acetylation sequencing (ac4C-seq) using chemical reduction with sodium borohydride

### tRNA-Specific Hypermodifications

tRNAs carry the highest density and diversity of modifications per molecule (up to ~13% of nucleotides in some tRNAs), concentrated at the anticodon loop (positions 34, 37) and structural core.

- **Wobble position 34 modifications**: 5-methoxycarbonylmethyluridine (mcm5U), queuosine (Q) — expand or restrict codon-anticodon pairing rules, directly influencing translational fidelity and speed
- **Position 37 modifications**: N6-threonylcarbamoyladenosine (t6A), wybutosine (yW) — adjacent to the anticodon, prevent frameshifting by stabilizing the reading frame
- **Queuosine (Q)**: A hypermodified 7-deazaguanosine derivative; synthesized only by bacteria, salvaged by eukaryotes from gut microbiota, illustrating a microbiome-host epitranscriptomic axis

### Detection Methodologies

| Method | Modification(s) | Principle |
| --- | --- | --- |
| MeRIP-seq / m6A-seq | m6A | Antibody immunoprecipitation + sequencing |
| miCLIP | m6A | UV crosslinking, antibody, single-nucleotide resolution |
| Pseudo-seq / CeU-seq | Ψ | CMC adduct causes RT truncation/misincorporation |
| Bisulfite sequencing (RNA) | m5C | Bisulfite converts unmodified C to U; m5C resists |
| Direct RNA Nanopore sequencing | Multiple (m6A, Ψ, m5C) | Current/signal deviations at modified bases, ML-based basecalling |
| Mass spectrometry (LC-MS/MS) | All | Direct quantification of modified nucleosides after digestion |

**[Inference]** Nanopore-based direct RNA sequencing is increasingly favored for de novo, antibody-independent modification mapping, though base-calling accuracy for co-occurring modifications on the same molecule remains an active area of algorithm development, and reported specificity can vary by basecaller model and training dataset.

### Biological and Disease Relevance

- **Cancer**: METTL3 overexpression drives leukemogenesis in AML by stabilizing oncogenic transcripts (e.g., MYC, BCL2); FTO dysregulation implicated in AML and glioblastoma
- **Neurodevelopment**: m6A gradients regulate neural stem cell differentiation timing; YTHDF-family disruption linked to cortical development defects
- **Viral infection**: Many RNA viruses (HIV, SARS-CoV-2, HCV) carry m6A modifications on their genomes that modulate replication and immune evasion
- **Circadian rhythm**: m6A methylation of clock gene transcripts (e.g., *Per2*) affects RNA decay rates and oscillation period
- **Therapeutics**: Pseudouridine and N1-methylpseudouridine (m1Ψ) substitution in synthetic mRNA (used in mRNA vaccines) reduces innate immune activation (via RIG-I/TLR evasion) and increases translational output and half-life

### Epitranscriptomic Regulatory Landscape (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420">
<text x="400" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Epitranscriptomic Regulatory Landscape (svg_diagram)</text>
<rect x="40" y="70" width="200" height="60" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="140" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Writers</text>
<text x="140" y="115" text-anchor="middle" font-size="11" fill="#1e3a8a">METTL3/14, NSUN2,</text>
<text x="140" y="128" text-anchor="middle" font-size="11" fill="#1e3a8a">PUS7, NAT10</text>
<rect x="300" y="70" width="200" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="400" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#14532d">Modified RNA</text>
<text x="400" y="115" text-anchor="middle" font-size="11" fill="#14532d">m6A, Ψ, m5C, m1A,</text>
<text x="400" y="128" text-anchor="middle" font-size="11" fill="#14532d">Nm, ac4C</text>
<rect x="560" y="70" width="200" height="60" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="660" y="95" text-anchor="middle" font-size="13" font-weight="bold" fill="#78350f">Erasers</text>
<text x="660" y="115" text-anchor="middle" font-size="11" fill="#78350f">FTO, ALKBH5,</text>
<text x="660" y="128" text-anchor="middle" font-size="11" fill="#78350f">ALKBH1/3</text>
<line x1="240" y1="100" x2="300" y2="100" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<line x1="560" y1="100" x2="500" y2="100" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="130" x2="400" y2="180" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<rect x="120" y="190" width="160" height="55" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="200" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#831843">YTHDF1/3</text>
<text x="200" y="228" text-anchor="middle" font-size="10" fill="#831843">Translation ↑</text>
<rect x="320" y="190" width="160" height="55" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="400" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#831843">YTHDF2</text>
<text x="400" y="228" text-anchor="middle" font-size="10" fill="#831843">mRNA Decay ↑</text>
<rect x="520" y="190" width="160" height="55" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="600" y="212" text-anchor="middle" font-size="12" font-weight="bold" fill="#831843">YTHDC1</text>
<text x="600" y="228" text-anchor="middle" font-size="10" fill="#831843">Splicing/Export</text>
<line x1="200" y1="245" x2="200" y2="290" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<line x1="400" y1="245" x2="400" y2="290" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<line x1="600" y1="245" x2="600" y2="290" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow)" />
<rect x="100" y="300" width="600" height="70" rx="8" fill="#e0e7ff" stroke="#3730a3" stroke-width="2" />
<text x="400" y="325" text-anchor="middle" font-size="14" font-weight="bold" fill="#312e81">Phenotypic Outcome</text>
<text x="400" y="345" text-anchor="middle" font-size="11" fill="#312e81">Altered protein output, cell fate decisions, stress response,</text>
<text x="400" y="360" text-anchor="middle" font-size="11" fill="#312e81">disease susceptibility (cancer, neurodevelopmental disorders)</text>
</svg>

### Related Topics

- mRNA decay pathways (deadenylation, decapping, exonucleolytic degradation)
- tRNA biogenesis and quality control surveillance
- rRNA processing and ribosome biogenesis
- RNA editing (A-to-I editing by ADAR enzymes)
- Long non-coding RNA modification and function
- Innate immune sensing of RNA (RIG-I, MDA5, TLR3/7/8)
- mRNA vaccine design and nucleoside modification chemistry
- CRISPR-based epitranscriptomic editing tools (e.g., dCas13-fused writers/erasers)