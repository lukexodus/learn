## Transcription Coupled Repair

### Overview

**Key Points**

- Transcription-coupled repair (TCR), also termed transcription-coupled nucleotide excision repair (TC-NER), is a specialized sub-pathway of nucleotide excision repair that preferentially and rapidly removes DNA lesions from the **transcribed strand of actively transcribed genes**, using stalled RNA polymerase itself as the lesion-detection signal.
- TCR is distinguished from **global genome nucleotide excision repair (GG-NER)**, which surveys the entire genome (both strands, transcribed and non-transcribed regions) independent of transcriptional status, by its damage-recognition mechanism: TCR does not require the dedicated lesion-scanning factors of GG-NER because a stalled elongating RNA polymerase itself serves as the damage sensor.
- Downstream of initial damage recognition, TCR converges with GG-NER on the same core excision, resynthesis, and ligation machinery, making the two pathways mechanistically distinct only at the recognition step but otherwise sharing most of the NER enzymology.

### Rationale for a Transcription-Coupled Pathway

- Actively transcribed genes, particularly the transcribed strand, are preferentially repaired compared to the non-transcribed strand and to non-transcribed genomic regions — a phenomenon termed **transcription-coupled repair bias**, first identified through strand-specific repair rate measurements.
- `[Inference]` This bias is generally understood to reflect the biological priority of maintaining the integrity and expression of actively used genetic information, since an unrepaired lesion blocking RNA polymerase directly and immediately impairs gene expression (and, if persistent, can trigger cell-cycle arrest or apoptosis), whereas a lesion in non-transcribed DNA has comparatively delayed functional consequences until DNA replication.
- Because RNA polymerase, especially Pol II, stalls efficiently and stably at many types of bulky, helix-distorting DNA lesions (such as UV-induced cyclobutane pyrimidine dimers or bulky chemical adducts), the stalled polymerase itself provides a highly effective, transcription-restricted damage sensor requiring no separate genome-wide lesion-scanning apparatus.

### Mechanism: Damage Recognition and Recruitment

1. **RNA Pol II stalling**: elongating Pol II encounters a bulky lesion on the transcribed strand that distorts the DNA helix sufficiently to block continued translocation, causing the elongation complex to stall (a form of persistent, unresolvable transcriptional arrest, distinct from the transient regulatory pausing/backtracking discussed under Elongation and Pausing).
2. **CSB (Cockayne Syndrome protein B) recruitment**: the stalled Pol II is recognized and bound by **CSB**, an ATP-dependent chromatin-remodeling protein of the SWI/SNF family, which associates with the stalled elongation complex and helps recruit downstream TCR factors; CSB also has roles in stabilizing Pol II at the lesion and in chromatin remodeling to permit repair factor access.
3. **CSA (Cockayne Syndrome protein A) and the CSA-containing ubiquitin ligase complex**: CSA, part of a **Cullin4A-based E3 ubiquitin ligase complex** (with **DDB1** and **ROC1**, among other subunits), is recruited to the stalled, CSB-bound complex and contributes to the ubiquitination of specific proteins at the lesion site (including regulated ubiquitination of Pol II's largest subunit under conditions of persistent, unresolvable stalling, which can target Pol II for degradation as a pathway of last resort).
4. **UVSSA (UV-Stimulated Scaffold protein A) recruitment**: UVSSA is recruited to the stalled complex, where it in turn recruits and helps stabilize **TFIIH** at the lesion, coupling the transcription-coupled recognition step to the shared downstream excision machinery; UVSSA also protects Pol II from excessive/premature ubiquitin-mediated degradation, helping balance repair versus polymerase clearance.
5. **Convergence with core NER machinery**: once TFIIH is recruited (via UVSSA, in the TCR-specific route, as opposed to via XPC-RAD23B in GG-NER), the same core excision machinery is engaged in both pathways (see below).

```mermaid
sequenceDiagram
    participant PolII as Stalled Pol II (at lesion)
    participant CSB as CSB
    participant CSA as CSA (Cullin4A-DDB1-ROC1)
    participant UVSSA as UVSSA
    participant TFIIH as TFIIH
    PolII->>CSB: Recruits CSB (chromatin remodeling)
    CSB->>CSA: Recruits CSA-ubiquitin ligase complex
    CSA->>UVSSA: Recruits UVSSA
    UVSSA->>TFIIH: Recruits and stabilizes TFIIH at lesion
    Note over PolII,TFIIH: Converges with shared core NER machinery
```

### Convergence with Core Nucleotide Excision Repair Machinery

- **TFIIH** (the same complex central to Pol II PIC assembly, see General Transcription Factors and Preinitiation Complex) unwinds DNA around the lesion using its **XPB and XPD helicase subunits**, forming an open, bubble-like repair intermediate.
- **XPA** verifies and stabilizes the damage-containing open complex, while **RPA (Replication Protein A)** coats and protects the displaced, undamaged single strand.
- **Dual incision**: two structure-specific endonucleases excise the lesion-containing strand on either side of the damage — **XPF-ERCC1** cuts on the 5′ side of the lesion, and **XPG** cuts on the 3′ side — releasing a short (~24–32 nucleotide) single-stranded oligonucleotide containing the lesion.
- **Gap-filling synthesis and ligation**: DNA polymerases (**Pol δ, Pol ε**, or **Pol κ**, depending on context) fill the resulting single-stranded gap using the intact complementary strand as template, and **DNA ligase I** or the **XRCC1-Ligase III** complex seals the remaining nick, restoring an intact, repaired duplex.
- This shared excision-resynthesis-ligation core is identical in both TCR and GG-NER; the pathways differ **only** in the upstream damage-recognition and TFIIH-recruitment steps (Pol II/CSB/CSA/UVSSA in TCR versus XPC-RAD23B-mediated genome-wide scanning in GG-NER).

### Fate of the Stalled RNA Polymerase

- Successful, timely TCR is generally thought to allow Pol II to resume elongation past the repaired site once the lesion is removed and the gap filled, though the mechanistic details of Pol II's precise repositioning/reloading following repair completion continue to be refined.
- If repair is not completed sufficiently promptly, or in cases of particularly persistent or unrepairable lesions, sustained Pol II stalling can trigger **ubiquitin-mediated degradation of the largest Pol II subunit (RPB1)** as an alternative outcome, clearing the stalled polymerase to allow access by other repair or damage-tolerance pathways, or, if damage and stalling are extensive and unresolved, contributing to activation of **apoptotic or cell-cycle checkpoint responses**.

### Clinical Significance: TCR-Deficiency Disorders

**Key Points**

- **Cockayne syndrome (CS)**: caused by mutations in **CSA** or **CSB**, resulting in a severe, TCR-specific deficiency (GG-NER remains largely intact); clinically characterized by growth failure, progressive neurological degeneration, and premature aging features, but **notably without the markedly elevated skin cancer risk** seen in GG-NER-deficient conditions — a phenotypic distinction that has historically been informative in delineating the separate contributions of TCR versus GG-NER to different aspects of UV/genotoxic stress protection.
- **UV-sensitive syndrome (UV^SS)**: caused by mutations in **UVSSA** (or, in some cases, CSA/CSB with milder consequences), producing cutaneous UV sensitivity similar to Cockayne syndrome but generally **without the severe neurodevelopmental and progeroid features**, illustrating that UVSSA's specific role (TFIIH recruitment/Pol II protection) can be functionally separated to some degree from CSA/CSB's broader cellular functions.
- **Xeroderma pigmentosum (XP)**: caused by mutations in genes required for the shared core excision machinery common to both TCR and GG-NER (e.g., *XPA*, *XPB*, *XPD*, *XPF*, *XPG*) or in the GG-NER-specific recognition factor *XPC*; because these mutations generally disrupt both pathways (or GG-NER specifically, in the case of XPC), XP is associated with dramatically elevated skin cancer risk, in contrast to the cancer-sparing phenotype of Cockayne syndrome.

`[Inference]` The precise molecular explanation for why Cockayne syndrome causes severe neurodegeneration and progeroid features without elevated cancer risk, while XP causes dramatic cancer predisposition, remains an active area of research; a widely discussed but not fully settled model proposes that unrepaired lesions in Cockayne syndrome primarily cause cell death/dysfunction in critical non-dividing tissue (contributing to degeneration) rather than the mutagenic replication-associated outcomes that drive cancer in GG-NER-deficient XP cells, but this should be treated as an area of ongoing investigation rather than a fully established mechanism.

### Comparative Summary: TCR vs. GG-NER

| Feature | Transcription-Coupled Repair (TCR) | Global Genome NER (GG-NER) |
| --- | --- | --- |
| Damage sensor | Stalled RNA Pol II | XPC-RAD23B (genome-wide scanning) |
| Strand repaired | Transcribed strand (actively transcribed genes) | Both strands, genome-wide |
| Key recognition factors | CSB, CSA, UVSSA | XPC, RAD23B, DDB2/XPE |
| Shared downstream machinery | TFIIH, XPA, RPA, XPF-ERCC1, XPG, Pol δ/ε/κ, ligase | Same |
| Associated deficiency disorder | Cockayne syndrome, UV-sensitive syndrome | Xeroderma pigmentosum (XPC-specific: GG-NER only) |
| Cancer predisposition | Not markedly elevated | Markedly elevated (XP) |

### Example: UV Damage and CPD Repair Kinetics

**Example**

- Following UV irradiation, **cyclobutane pyrimidine dimers (CPDs)** are repaired substantially faster on the transcribed strand of active genes than on the non-transcribed strand or in bulk genomic DNA — a classic, extensively replicated experimental observation (using strand-specific repair assays) that provided some of the earliest direct evidence for the existence of a transcription-coupled repair pathway distinct from general genome-wide NER, predating the later molecular identification of CSA, CSB, and UVSSA as the specific factors responsible.

### Related Topics

- Nucleotide excision repair (NER) core mechanism and dual incision
- TFIIH structure and its dual role in transcription initiation and repair
- Cockayne syndrome, UV-sensitive syndrome, and xeroderma pigmentosum genetics
- RNA Pol II elongation, backtracking, and transcriptional arrest
- Ubiquitin-mediated protein degradation pathways in genome maintenance
- DNA damage checkpoint and apoptotic response pathways
- UV-induced DNA photoproducts and their genomic distribution