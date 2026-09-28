## Elongation and Pausing


### Overview

**Key Points**

- Transcription elongation is the processive phase in which RNA Polymerase II synthesizes RNA complementary to the template strand while translocating through chromatin, coordinating nucleotide addition with nucleosome passage, RNA processing, and quality-control surveillance.
- Elongation is far from a uniform, continuous process: Pol II frequently pauses at multiple distinct stages, most prominently in a highly regulated **promoter-proximal pausing** checkpoint shortly after initiation, but also throughout gene bodies in response to sequence, chromatin, and RNA structural features.
- Release from promoter-proximal pausing into productive elongation is an actively regulated, rate-limiting step of gene expression at a large fraction of metazoan genes, placing pause release alongside initiation itself as a major control point of transcriptional output.

### The Nucleotide Addition Cycle

- Pol II elongation proceeds through the same fundamental **nucleotide addition cycle** conserved across cellular RNA polymerases (see RNA Polymerases): NTP binding, trigger-loop-mediated substrate selection, phosphodiester bond formation via the two-metal-ion mechanism, pyrophosphate release, and single-nucleotide translocation.
- The elongation complex maintains a **transcription bubble** and an **RNA:DNA hybrid** of a few base pairs within the active site, with the nascent RNA threading through an exit channel where it becomes immediately available for co-transcriptional binding by RNA-processing and packaging factors.
- **Elongation factors** modulate the intrinsic cycle: **TFIIS** stimulates transcript cleavage to rescue backtracked/arrested complexes (analogous to bacterial GreA/GreB), while positive elongation factors (discussed below) suppress pausing and promote processivity.

### Promoter-Proximal Pausing

- At a large fraction of metazoan genes (particularly prominent in *Drosophila* and vertebrates), Pol II initiates transcription, synthesizes a short RNA (typically 20–60 nucleotides), and then **pauses** just downstream of the transcription start site rather than proceeding immediately into productive elongation.
- **Stabilizing factors**:
  - **NELF (Negative Elongation Factor)**: a four-subunit complex that binds the paused Pol II elongation complex and stabilizes the paused state, directly restraining forward translocation.
  - **DSIF (DRB Sensitivity-Inducing Factor, Spt4/Spt5)**: associates with Pol II near the promoter and cooperates with NELF to stabilize pausing; Spt5 also has independent roles later in elongation (see below).
- **Release mechanism**: pause release requires **P-TEFb (Positive Transcription Elongation Factor b)**, a complex of **CDK9** and a cyclin (Cyclin T1 or T2), which phosphorylates three substrates: the **Pol II CTD at Ser2**, the **Spt5 subunit of DSIF** (converting DSIF from a pausing-promoting to an elongation-promoting factor), and the **NELF-E subunit of NELF** (triggering NELF's dissociation from the elongation complex).
- Following P-TEFb-mediated phosphorylation, NELF is released, DSIF remains associated but now functions as a positive elongation factor, and Pol II transitions into **productive, processive elongation**.

```mermaid
sequenceDiagram
    participant PolII as Pol II (post-initiation)
    participant NELF as NELF
    participant DSIF as DSIF (Spt4/Spt5)
    participant PTEFb as P-TEFb (CDK9-Cyclin T)
    PolII->>PolII: Synthesizes short RNA (~20-60 nt)
    NELF->>PolII: Binds, stabilizes pause
    DSIF->>PolII: Cooperates with NELF
    PTEFb->>PolII: Phosphorylates CTD Ser2
    PTEFb->>DSIF: Phosphorylates Spt5 (becomes pro-elongation)
    PTEFb->>NELF: Phosphorylates NELF-E, triggers release
    Note over PolII: Productive elongation begins
```

### Regulation of P-TEFb Availability

- P-TEFb itself is subject to sequestration and release regulation: a substantial cellular pool of P-TEFb is held in an inactive state bound to **7SK snRNA** and associated proteins (**HEXIM1/2**), forming the **7SK snRNP**; release of active P-TEFb from this inhibitory complex, in response to various signals, makes it available to act at paused genes.
- **Super Elongation Complex (SEC)**, containing P-TEFb along with additional elongation factors (e.g., **AFF4**, **ELL** family proteins), represents an alternative, highly active assembly that delivers P-TEFb activity to specific genes, and is notably hijacked in certain **MLL-rearranged leukemias**, where fusion proteins recruit SEC components inappropriately to drive aberrant, constitutively high transcriptional elongation at oncogenic target genes.
- This layered regulation (7SK sequestration, SEC-mediated delivery) positions pause release as a signal-integrating checkpoint responsive to diverse developmental and stress-related cues, comparable in regulatory importance to promoter/enhancer-level control of initiation itself.

### Pausing and Elongation Through Chromatin: The Nucleosome Barrier

- Because Pol II elongation proceeds through **chromatinized DNA**, nucleosomes present a significant physical barrier; passage through a nucleosome is assisted by **elongation-coupled histone chaperones** (notably **FACT**, Facilitates Chromatin Transcription, composed of Spt16 and SSRP1), which transiently destabilize/reassemble nucleosomes ahead of and behind the elongating polymerase, and by **histone modifications** deposited co-transcriptionally (e.g., **H2B ubiquitination** and **H3K36 methylation** by Set2, the latter recruiting factors that suppress cryptic intragenic transcription initiation and help maintain proper chromatin structure over transcribed gene bodies).
- **Spt5** (part of DSIF) continues to play roles throughout elongation beyond pause release, contributing to elongation processivity and coordination with chromatin factors and RNA processing machinery.
- `[Inference]` The relative kinetic contribution of nucleosome-barrier pausing versus sequence-intrinsic elemental pausing versus backtracked pausing to overall elongation rate genome-wide is an area of ongoing genome-wide kinetic study (e.g., via nascent RNA sequencing methods), and general figures should be treated as context-dependent rather than universal constants.

### Backtracking and Transcript Cleavage During Elongation

- As in bacterial systems, Pol II can **backtrack**, reverse-translocating and extruding the RNA 3′ end into a secondary channel, typically in response to misincorporation, weak RNA:DNA hybrid stability, sequence-intrinsic pause signals, or collision with obstacles (nucleosomes, DNA-bound proteins, DNA damage).
- **TFIIS** stimulates Pol II's intrinsic endonucleolytic cleavage activity, removing the backtracked/extruded RNA segment and generating a new, properly positioned 3′ end, allowing resumption of elongation — directly analogous to bacterial GreA/GreB function, reflecting deep mechanistic conservation of this fidelity/rescue mechanism.
- Extensive or prolonged backtracking that is not resolved can lead to **transcriptional arrest**, which, if unresolved, can trigger pathways including **transcription-coupled nucleotide excision repair (TC-NER)** when the block is due to DNA damage, or ubiquitin-mediated Pol II degradation pathways when arrest is prolonged and unproductive.

### Coupling Elongation to Co-Transcriptional RNA Processing

- The CTD phosphorylation state established during pause release and maintained through elongation (Ser2-P predominant during productive elongation, alongside residual/dynamic Ser5-P) continues to recruit **splicing factors** to nascent pre-mRNA and, near the gene end, **3′-end cleavage and polyadenylation factors**, coupling the kinetics of elongation directly to the efficiency and accuracy of co-transcriptional splicing and 3′-end formation.
- **Elongation rate variation** across a gene (influenced by pausing, chromatin state, and sequence) has been shown in various studies to influence **alternative splicing outcomes**, since the time available for a spliceosome to act on a given intron before downstream sequence is synthesized can affect splice site selection — an example of direct mechanistic crosstalk between the elongation and RNA-processing "arms" of the transcription cycle.

### Comparative Note: Elongation Control in Bacteria vs. Eukaryotes

| Feature | Bacterial Elongation | Eukaryotic (Pol II) Elongation |
| --- | --- | --- |
| Major regulated pause | Attenuation-associated and intrinsic terminator-proximal pausing | Promoter-proximal pausing (NELF/DSIF) |
| Key release factor | GreA/GreB (fidelity), Rho (termination-linked) | P-TEFb (CDK9-Cyclin T) |
| Chromatin barrier | Absent (no nucleosomes) | Nucleosome barrier, requires FACT and related chaperones |
| Coupling to translation | Direct, physical (no nuclear envelope) | Indirect (spatially separated; coupling via RNA processing instead) |

### Example: Heat Shock Genes and Rapid Pause Release

**Example**

- *Drosophila* heat shock genes (e.g., *Hsp70*) are classic, extensively studied examples of promoter-proximal pausing: under non-heat-shock conditions, Pol II is paused just downstream of the TSS, poised for extremely rapid activation; upon heat shock, **HSF1** activator binding recruits P-TEFb (partly via Mediator, see Mediator Complex) to trigger near-synchronous, rapid pause release across the gene population — allowing a much faster transcriptional response than would be achievable if each round of transcription required de novo PIC assembly and initiation from scratch.

### Related Topics

- RNA polymerase general catalytic mechanism and backtracking/cleavage fidelity
- P-TEFb, 7SK snRNP, and Super Elongation Complex regulation
- FACT complex and histone chaperone function during transcription
- Co-transcriptional splicing and CTD-mediated RNA processing coupling
- Transcription-coupled nucleotide excision repair (TC-NER)
- MLL-rearranged leukemia and aberrant Super Elongation Complex recruitment
- Termination of Pol II transcription (torpedo and allosteric models)