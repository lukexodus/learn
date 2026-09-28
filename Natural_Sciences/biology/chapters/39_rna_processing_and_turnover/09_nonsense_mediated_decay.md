## Nonsense Mediated Decay

### Overview

Nonsense-mediated decay (NMD) is a eukaryotic mRNA surveillance pathway that selectively identifies and degrades transcripts containing premature termination codons (PTCs), preventing translation of potentially truncated, non-functional, or dominant-negative proteins. Beyond quality control of erroneous transcripts, NMD also serves a broader gene-regulatory role, targeting a substantial subset of normal cellular mRNAs bearing NMD-eliciting features as part of routine post-transcriptional regulation.

### The Exon Junction Complex and the "Faux 3' UTR" Model

**Key Points**

- In mammals, the canonical mechanism for distinguishing a premature stop codon from a normal (final) stop codon relies on the position of the terminating ribosome relative to downstream **Exon Junction Complexes (EJCs)**.
- EJCs are deposited approximately 20–24 nucleotides upstream of each exon-exon junction during splicing and normally remain associated with the mRNA until displaced by the first ("pioneer") round of translation.
- **Rule of thumb**: if a stop codon is located more than roughly 50–55 nucleotides upstream of the last exon-exon junction, at least one EJC will remain downstream of the terminating ribosome, marking the mRNA as an NMD substrate.
- If the stop codon is in the last exon, or within ~50–55 nucleotides of the final exon-exon junction, no EJC remains downstream after normal termination, and the transcript is not targeted by the EJC-dependent branch of NMD.
- An additional, EJC-independent branch of NMD exists, in which unusually long 3' UTRs (a "faux 3' UTR," lacking the normal proximity of poly(A)-binding protein PABPC1 to the terminating ribosome) can also trigger NMD, though this pathway is generally considered less efficient/robust than EJC-dependent NMD. [Established distinction; relative contribution of EJC-independent NMD varies by transcript and species]

### Core NMD Factors and Complex Assembly

**Key Points**

| Factor | Role |
| --- | --- |
| **UPF1** | Central NMD effector; an RNA helicase and ATPase; becomes hyperphosphorylated during NMD activation, which is required for downstream decay signaling |
| **UPF2** | Bridging factor; binds both UPF1 and UPF3B, forming the core "SURF"-to-"DECID" transition complex |
| **UPF3B** (and UPF3A) | Binds the EJC directly, providing the physical link between the EJC and the UPF1/UPF2 complex |
| **SMG1** | A PI3K-related protein kinase; phosphorylates UPF1 on multiple sites, a key activating step |
| **eRF1/eRF3** | Canonical translation termination release factors; interact with UPF1 at the terminating ribosome, forming the initial **SURF complex** (SMG1-UPF1-eRF1-eRF3) |
| **SMG5, SMG6, SMG7** | Phosphorylated-UPF1-binding effectors; SMG6 has intrinsic endonuclease activity; SMG5-SMG7 heterodimer recruits general deadenylation/decapping machinery |
| **SMG8, SMG9** | Regulatory subunits of the SMG1 kinase complex |

### Stepwise NMD Mechanism

**Key Points**

1. **Ribosome termination at a PTC**: the ribosome reaches a premature stop codon and recruits release factors eRF1 and eRF3, along with UPF1, forming the **SURF complex** (SMG1-UPF1-eRF1-eRF3).
2. **EJC recognition and DECID complex formation**: if an EJC remains downstream of the terminating ribosome, UPF2 and UPF3B (already bound to the EJC) interact with UPF1 within the SURF complex, forming the **DECID (DECay-Inducing) complex** and triggering a conformational change in UPF1.
3. **UPF1 phosphorylation**: SMG1 kinase phosphorylates UPF1 at multiple serine/threonine residues (particularly within SQ motifs), converting UPF1 into its active, phosphorylated state.
4. **Effector recruitment and decay initiation**: phosphorylated UPF1 recruits SMG6 (which can directly endonucleolytically cleave the mRNA near the PTC, generating unprotected ends subsequently degraded by XRN1 and the exosome) and/or the SMG5-SMG7 heterodimer (which recruits the CCR4-NOT deadenylase complex and DCP1-DCP2 decapping machinery, initiating conventional deadenylation-dependent decay).
5. **UPF1 dephosphorylation and recycling**: phosphatase activity (involving PP2A, recruited via SMG5/SMG7) dephosphorylates UPF1, allowing recycling of NMD factors for further rounds.

$$\text{Ribosome at PTC + eRF1/eRF3 + UPF1} \rightarrow \text{SURF complex} \xrightarrow{\text{EJC-bound UPF2/UPF3B}} \text{DECID complex} \xrightarrow{\text{SMG1}} \text{P-UPF1} \rightarrow \text{mRNA decay}$$

### Diagram: NMD Pathway from PTC Recognition to Decay

```mermaid
flowchart TD
    A["Ribosome terminates at PTC (EJC remains downstream)"] -->|"eRF1, eRF3, UPF1 assemble"| B["SURF complex (SMG1-UPF1-eRF1-eRF3)"]
    B -->|"UPF2/UPF3B bound to downstream EJC engage UPF1"| C[DECID complex]
    C -->|"SMG1 kinase phosphorylates UPF1"| D[Phosphorylated UPF1]
    D -->|"SMG6 endonuclease"| E["Direct endonucleolytic cleavage near PTC"]
    D -->|"SMG5-SMG7 heterodimer"| F["Recruit CCR4-NOT deadenylase and DCP1-DCP2"]
    E --> G[XRN1/exosome complete degradation]
    F --> G
```

### Natural (Non-Erroneous) Targets of NMD

**Key Points**

Beyond eliminating transcripts with genuine premature stop codons from mutation or splicing errors, NMD also degrades a substantial subset of otherwise "normal" cellular mRNAs bearing NMD-eliciting features, contributing to routine gene expression regulation.

**Common NMD-eliciting features in normal transcripts:**

- **Upstream open reading frames (uORFs)**: translation and termination at a uORF upstream of the main coding sequence can leave downstream EJCs unremoved, triggering NMD of the whole transcript.
- **Alternative splicing producing a PTC-containing isoform**: some genes (including many encoding SR proteins and other splicing regulators) autoregulate their own expression by alternatively splicing in a manner that introduces a PTC, coupling alternative splicing to NMD-mediated degradation — sometimes termed "regulated unproductive splicing and translation" (RUST).
- **Long 3' UTRs**: transcripts with unusually extended 3' UTRs can be recognized via the EJC-independent, "faux 3' UTR" branch of NMD.
- **Selenocysteine (Sec)-containing transcripts**: UGA codons that are normally recoded as selenocysteine (via a SECIS element and specialized machinery) can sometimes be misrecognized as premature stops, requiring specific mechanisms to protect these transcripts from inappropriate NMD.

### NMD and Disease

**Key Points**

- Many genetic diseases caused by nonsense or frameshift mutations rely on NMD to eliminate the resulting PTC-containing mRNA; in some cases, this is protective (preventing production of a dominant-negative truncated protein), while in others it exacerbates disease by eliminating a transcript that might otherwise have produced a partially functional protein.
- **NMD-modulating therapeutics**: small molecules that promote **stop codon readthrough** (e.g., ataluren, investigated for certain nonsense-mutation-associated genetic diseases such as some forms of Duchenne muscular dystrophy) aim to allow translation to proceed through a PTC, which can also indirectly reduce NMD targeting of the transcript (since a nonsense mutation is no longer efficiently recognized as a stop signal). [Clinical efficacy and mechanism have been subjects of ongoing investigation and some controversy in the literature — Unverified regarding universal clinical benefit across conditions]
- Mutations affecting core NMD factors themselves (e.g., UPF3B) have been associated with certain neurodevelopmental disorders and intellectual disability, reflecting the broader importance of NMD-mediated regulation of natural target transcripts (including many neuronally expressed genes) beyond simple mutant-transcript elimination.

### Experimental Approaches to Studying NMD

**Key Points**

| Method | Application |
| --- | --- |
| UPF1/SMG1 knockdown (siRNA/shRNA) or knockout, followed by RNA-seq | Identifies transcripts stabilized upon NMD pathway disruption (candidate NMD targets) |
| Cycloheximide treatment (translation elongation inhibitor) | Blocks NMD (since NMD requires active translation/ribosome termination), used to test whether a transcript's instability is translation/NMD-dependent |
| Minigene reporter assays (e.g., PTC-containing vs. PTC-free constructs) | Directly tests NMD-eliciting potential of a specific genetic context (e.g., testing intron position relative to a stop codon) |
| Tethering assays (e.g., forcing UPF1 or EJC component binding via MS2 or lambdaN-boxB systems) | Tests sufficiency of a given factor's recruitment to trigger decay, independent of natural PTC context |

### Example: Predicting NMD Sensitivity from Exon Structure

**Example**

A gene has 6 exons. A nonsense mutation introduces a premature stop codon in exon 4, roughly 200 nucleotides upstream of the exon4-exon5 junction.

**Expected outcome:**

- Since the stop codon is located well upstream (>50–55 nucleotides) of the exon4-exon5 junction, and additional EJCs would also remain at the exon5-exon6 junction, multiple EJCs would remain downstream of the terminating ribosome after normal translation termination.
- This transcript is predicted to be an efficient EJC-dependent NMD substrate, and would be expected to show reduced steady-state abundance relative to the wild-type transcript.
- [Inference] Confirming this prediction experimentally would typically involve comparing transcript levels with and without NMD pathway inhibition (e.g., UPF1 knockdown or cycloheximide treatment) to demonstrate NMD-dependence of the observed instability.

### Next Steps

- **Related Topics**:
  - Exon Junction Complex deposition and downstream functions (export, translation, NMD)
  - Pre-mRNA splicing and alternative splicing coupling to NMD (RUST)
  - Translation termination mechanism (eRF1/eRF3) and ribosome recycling
  - Stop codon readthrough therapeutics (e.g., ataluren) for nonsense-mutation diseases
  - UPF3B mutations and neurodevelopmental disorders
  - General cytoplasmic mRNA decay pathways (deadenylation, decapping, exosome)