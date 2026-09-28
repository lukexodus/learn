## Bacterial Promoters and Sigma Factors


### Overview

**Key Points**

- Bacterial promoters are DNA sequence elements upstream of a transcription start site that direct RNA polymerase where and how efficiently to initiate transcription; they are recognized not by core RNAP itself but by an associated dissociable subunit, the **sigma (σ) factor**.
- Different sigma factors redirect the same core RNA polymerase to recognize structurally distinct promoter sequences, providing a principal mechanism by which bacteria reprogram global gene expression in response to environmental, developmental, or stress signals without needing distinct RNAP enzymes for each condition.
- Promoter strength (transcriptional efficiency) is determined by the degree of match to consensus sequence elements, spacing between elements, and additional regulatory DNA elements and protein factors that modulate holoenzyme binding and open complex formation.

### The Sigma-70 (Primary) Promoter and Housekeeping Transcription

- The principal "housekeeping" sigma factor in *E. coli* and most bacteria is **σ⁷⁰** (or its orthologs, generally the **σ⁷⁰ family**), responsible for transcribing the majority of genes under normal growth conditions.
- **Core promoter elements recognized by σ⁷⁰ holoenzyme**:
  - **-35 element** (consensus **TTGACA**), centered approximately 35 bp upstream of the transcription start site (+1), recognized primarily by **region 4** of σ⁷⁰.
  - **-10 element** ("Pribnow box," consensus **TATAAT**), centered approximately 10 bp upstream of +1, recognized by **region 2** of σ⁷⁰; this AT-rich sequence also facilitates local DNA strand separation (melting) during open complex formation because A-T base pairs require less energy to disrupt than G-C pairs.
  - **Spacer length**: the optimal spacing between -35 and -10 elements is **16–19 bp** (17 bp optimal); deviations reduce promoter strength because the spacing must correctly position both elements on the same face of the DNA helix relative to the holoenzyme's two recognition surfaces.
  - **Extended -10 element** (optional **TG** motif immediately upstream of the -10 hexamer): can partially compensate for a weak or absent -35 element by providing an additional, distinct σ⁷⁰ (region 3) contact.
  - **UP element**: an AT-rich sequence further upstream (around -40 to -60) in some strong promoters (e.g., rRNA promoters), contacted directly by the **alpha-subunit C-terminal domains (α-CTDs)** of RNAP, independent of sigma, substantially boosting transcription initiation efficiency.

```mermaid
graph LR
    A["UP element (~-40 to -60)"] --- B["-35 element (TTGACA)"]
    B --- C["Spacer (16-19 bp)"]
    C --- D["-10 element (TATAAT)"]
    D --- E["+1 Transcription start site"]
```

### Mechanism of Promoter Recognition and Open Complex Formation

1. **Holoenzyme formation**: core RNAP (α₂ββ′ω) associates with a sigma factor to form the holoenzyme, competent for promoter-specific binding.
2. **Closed complex formation**: the holoenzyme binds double-stranded promoter DNA, with σ region 4 contacting the -35 element and σ region 2 contacting the -10 element, forming a stable but still fully duplex "closed complex."
3. **Open complex formation (isomerization)**: the DNA duplex is locally melted (unwound) over roughly 13 bp spanning the -10 element and transcription start site, forming the **transcription bubble**; σ region 2 residues stabilize the non-template strand of the melted -10 element in a flipped-out conformation, and this isomerization step is frequently the **rate-limiting and most highly regulated step** of initiation.
4. **Abortive initiation**: RNAP synthesizes and releases several short (2–9 nucleotide) RNA transcripts before achieving a stable elongation complex, a normal and generally unavoidable feature of the initiation process attributed to residual sigma-factor contacts with promoter DNA constraining the growing RNA/DNA scrunching within the bubble.
5. **Promoter escape and sigma release**: once the nascent transcript reaches a sufficient length (typically ~10 nucleotides), RNAP breaks its remaining contacts with the promoter, sigma factor is released (or, per some models, remains loosely and transiently associated somewhat longer than once assumed), and the core enzyme transitions into a stable, highly processive elongation complex.

```mermaid
sequenceDiagram
    participant Holo as Sigma-Core Holoenzyme
    participant DNA as Promoter DNA
    Holo->>DNA: Closed complex (duplex DNA, -35/-10 contacts)
    DNA->>DNA: Isomerization: local melting (transcription bubble)
    Note over DNA: Open complex formed
    Holo->>Holo: Abortive initiation (short RNAs released)
    Holo->>Holo: Promoter escape, sigma release
    Holo->>DNA: Stable elongation complex
```

### Alternative Sigma Factors and Regulon Switching

Bacteria encode multiple sigma factors, each recognizing distinct promoter consensus sequences, enabling coordinated, genome-wide reprogramming of transcription in response to specific signals — a regulatory strategy distinct from (and often layered atop) gene-specific transcription factor regulation.

| Sigma Factor (*E. coli*) | Alternate Name | Regulon / Function | Approx. -35/-10 Consensus |
| --- | --- | --- | --- |
| **σ⁷⁰** | RpoD | Housekeeping/general growth genes | TTGACA / TATAAT |
| **σ³²** | RpoH | Heat shock response (chaperones, proteases) | Distinct heat-shock consensus |
| **σ⁵⁴** | RpoN | Nitrogen metabolism, some stress responses | Distinct -24/-12 architecture (see below) |
| **σ³⁸** | RpoS | Stationary phase, general stress response | σ⁷⁰-like, overlapping specificity |
| **σ²⁸** | FliA | Flagellar biosynthesis/motility genes | Distinct flagellar consensus |
| **σ²⁴** | RpoE | Extracytoplasmic/envelope stress response | Distinct consensus |

- **Competition for limiting core enzyme**: because all sigma factors compete for a shared, limited pool of core RNAP, relative sigma factor abundance, activity, and affinity for core enzyme collectively determine which regulon predominates at a given time — a key node of bacterial global gene regulation.
- **Anti-sigma factors**: many alternative sigma factors are held inactive under non-inducing conditions by dedicated **anti-sigma factor** proteins that sequester them, released only upon an appropriate signal (e.g., **RseA** sequesters σ²⁴/RpoE until envelope stress triggers RseA's regulated proteolysis), providing rapid, post-translational regulatory switches independent of new sigma factor synthesis.

### The σ⁵⁴ (RpoN) System: A Structurally Distinct Paradigm

- σ⁵⁴ recognizes a structurally different promoter architecture, with conserved elements at **-24 (GG)** and **-12 (GC)** relative to the start site, rather than the -35/-10 architecture of σ⁷⁰-family promoters.
- σ⁵⁴ holoenzyme forms a stable **closed complex** but, distinctively, **cannot spontaneously isomerize to the open complex**; open complex formation absolutely requires ATP hydrolysis by a specialized class of activator proteins, **bacterial enhancer-binding proteins (bEBPs)**, which are AAA+ ATPases that bind distal enhancer-like sequences and contact the holoenzyme via DNA looping (often facilitated by the DNA-bending protein **IHF**), mechanistically resembling eukaryotic Pol II enhancer-activator interactions more closely than the typical σ⁷⁰ paradigm.

### Promoter Strength Determinants and Regulatory Modulation

**Key Points**

- **Consensus match**: closer sequence identity to the -35/-10 consensus generally correlates with stronger, more constitutive-like transcription; "weak" promoters (poor consensus match) rely more heavily on activator proteins or accessory elements (e.g., UP elements) for efficient expression.
- **Activator and repressor proteins**: sequence-specific DNA-binding regulatory proteins bound near the promoter can enhance (activators, e.g., **CAP/CRP** at catabolite-repressed promoters) or block (repressors, e.g., **LacI** at the *lac* operon) holoenzyme recruitment or isomerization, layering gene-specific control atop the general sigma-factor-mediated promoter recognition system.
- **DNA supercoiling and topology**: negative supercoiling generally facilitates DNA melting during open complex formation, so global changes in supercoiling (influenced by growth conditions, gyrase/topoisomerase activity) can modulate promoter activity genome-wide.
- **UP elements and α-CTD contacts**: as noted above, particularly important for very strong promoters (e.g., ribosomal RNA operons), which must sustain extremely high transcription initiation rates during rapid growth.

`[Inference]` The quantitative contribution of any single strength determinant (consensus match, spacer length, UP element presence, supercoiling state) to overall promoter output is generally context-dependent and interacts with the others, so predicting absolute promoter strength from sequence features alone typically requires experimental validation rather than sequence inspection alone.

### Example: The *E. coli lac* Promoter Region

**Example**

- The *lac* operon promoter is a σ⁷⁰-recognized promoter with a moderately weak match to the -35/-10 consensus, rendering basal expression low in the absence of activation.
- The **CAP-cAMP complex** binds an activator site upstream of the -35 element under low-glucose conditions (high cAMP), directly contacting the α-CTD of RNAP to recruit and stabilize holoenzyme binding — a textbook example of positive control layered on core sigma-factor promoter recognition, working in the opposite regulatory direction from the **LacI repressor**, which binds an operator site overlapping the transcription start site and sterically blocks RNAP progression when lactose is absent.

### Related Topics

- RNA polymerase structure and core enzyme catalytic mechanism
- Transcription factor-mediated activation and repression (*lac* operon, CAP/CRP)
- Anti-sigma factors and regulated proteolysis in stress response signaling
- Bacterial enhancer-binding proteins (bEBPs) and σ⁵⁴-dependent transcription
- DNA supercoiling and topoisomerase regulation of gene expression
- Abortive initiation and promoter escape kinetics
- Two-component signal transduction systems feeding into sigma factor/regulon control