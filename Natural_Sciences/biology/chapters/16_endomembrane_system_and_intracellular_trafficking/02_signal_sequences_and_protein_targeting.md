## Signal Sequences and Protein Targeting


### Overview

Every protein synthesized in a eukaryotic cell must reach its correct subcellular destination — the nucleus, mitochondrion, chloroplast, peroxisome, ER/secretory pathway, or remain in the cytosol — despite all being translated by chemically identical ribosomes drawing from a shared cytosolic amino acid pool. This sorting problem is solved by **signal sequences**: short, discrete stretches of amino acids embedded within a protein's sequence that are read by dedicated receptor/import machinery as a molecular "address label." Protein targeting logic differs fundamentally depending on whether the destination organelle permits post-translational import of a fully or partially folded protein, or requires co-translational, unfolded-chain threading through a channel.

### General Principles of Protein Targeting

**Key Points**

- A signal sequence is typically a **short, linear amino acid motif** (ranging from ~5 to ~50+ residues depending on the pathway) that is necessary and often sufficient to direct a protein to its correct compartment — experimentally demonstrated by fusing a signal sequence onto a normally cytosolic reporter protein (e.g., GFP) and observing its relocalization
- Signal sequences are recognized by dedicated cytosolic or membrane-bound **receptor proteins**, which deliver the cargo to the appropriate translocon (protein-conducting channel) at the target membrane
- Two broad temporal modes of targeting exist:
  - **Co-translational targeting**: targeting begins while the protein is still being synthesized on the ribosome (used exclusively by the ER pathway)
  - **Post-translational targeting**: the protein is fully synthesized in the cytosol before being recognized and imported (used by mitochondria, chloroplasts, peroxisomes, and the nucleus)
- Many signal sequences are **cleaved** by a dedicated peptidase after import (e.g., signal peptidase in the ER, mitochondrial processing peptidase, stromal processing peptidase in chloroplasts, PEX-associated cleavage is notably absent for peroxisomal PTS1), while others remain permanently part of the mature protein (e.g., most nuclear localization signals, some membrane signal-anchor sequences)

```mermaid
flowchart TD
    A[mRNA translated on cytosolic ribosome] --> B{Signal sequence present?}
    B -->|ER signal sequence,<br/>recognized as chain emerges| C[Co-translational targeting:<br/>SRP pathway to Sec61]
    B -->|No ER signal| D[Translation completes in cytosol]
    D --> E{Post-translational targeting signal?}
    E -->|Mitochondrial presequence| F[TOM/TIM import]
    E -->|Chloroplast transit peptide| G[TOC/TIC import]
    E -->|PTS1/PTS2| H[PEX5/PEX7-mediated peroxisomal import]
    E -->|NLS| I[Importin-mediated nuclear import]
    E -->|None| J[Remains in cytosol]
```

### ER Signal Sequences (Co-Translational)

**Key Points**

- The ER-targeting **signal peptide** is typically an N-terminal sequence of ~5–30 residues with a hydrophobic core, flanked by a short positively charged N-region and a polar C-region ending near a signal peptidase cleavage site
- Recognized co-translationally by the **signal recognition particle (SRP)**, a ribonucleoprotein complex that binds the emerging signal sequence and the ribosome, pausing elongation (translational arrest) until the complex docks at the **SRP receptor** on the ER membrane
- After GTP-hydrolysis-coupled handoff to the **Sec61 translocon**, translation resumes and the chain threads into or across the ER membrane; **signal peptidase** cleaves the signal sequence from soluble/secretory proteins once it has crossed into the lumen
- Internal, uncleaved **signal-anchor sequences** (rather than N-terminal cleavable signal peptides) direct membrane protein insertion and establish transmembrane topology directly, as covered under Rough and Smooth ER
- [Inference] The obligate co-translational nature of ER targeting (unlike other pathways) is generally attributed to the need to prevent misfolded or aggregation-prone secretory/membrane protein domains from accumulating in the cytosol before translocation, though the degree to which this represents an absolute biophysical requirement versus an evolved kinetic optimization is not fully settled for every substrate

### Mitochondrial Targeting Sequences (Post-Translational)

**Key Points**

- The classical **mitochondrial presequence** (matrix-targeting sequence) is an N-terminal, uncleaved-until-import extension of ~15–70 residues, characterized not by a strict consensus motif but by its capacity to fold into an **amphipathic α-helix**, with positively charged residues clustering on one face and hydrophobic residues on the other
- Recognized post-translationally (after full synthesis and release from the cytosolic ribosome) by the **TOM complex** (Translocase of the Outer Membrane), particularly the receptor subunits Tom20 and Tom22, which bind the amphipathic helix
- Passage through the outer membrane channel (Tom40) is followed by handoff to the **TIM23 complex** at the inner membrane for matrix-destined proteins, or the **TIM22 complex** for many polytopic inner-membrane carrier proteins recognized by internal, non-cleaved targeting information rather than an N-terminal presequence
- Import across the inner membrane is driven by the **mitochondrial membrane potential** (electrophoretic pulling of the positively charged presequence) and by **mtHsp70**, which uses ATP hydrolysis to ratchet the unfolded chain into the matrix (the "import motor")
- The presequence is cleaved in the matrix by the **mitochondrial processing peptidase (MPP)**
- Proteins destined for the intermembrane space or outer membrane use distinct, shorter targeting/sorting signals and dedicated pathways (e.g., the MIA pathway for intermembrane space proteins, involving disulfide-bond-trapping oxidative folding)

### Chloroplast Transit Peptides (Post-Translational)

**Key Points**

- Nuclear-encoded chloroplast stromal proteins carry an N-terminal **transit peptide**, generally longer and less hydrophobic than mitochondrial presequences, and — unlike the amphipathic-helix logic of mitochondrial presequences — thought to remain largely unstructured until contact with the import machinery
- Recognized by the **TOC complex** (Toc34, Toc159 GTPase receptors; Toc75 outer membrane channel), then handed to the **TIC complex** at the inner membrane, with import driven by stromal chaperones (Hsp93/ClpC, Hsp70) rather than a membrane potential-based electrophoretic mechanism (since the stroma, unlike the mitochondrial matrix, is not maintained at a comparable transmembrane electrical potential)
- Cleaved by the **stromal processing peptidase (SPP)** after import
- Proteins destined further for the thylakoid carry an additional, second targeting sequence exposed after transit peptide cleavage, sorting them via the Sec, Tat, SRP, or spontaneous insertion pathways within the stroma — a two-step, hierarchical targeting logic distinguishing chloroplasts from the single-step mitochondrial matrix import process

### Peroxisomal Targeting Signals (Post-Translational, Folded-Protein Import)

**Key Points**

- **PTS1**: a C-terminal tripeptide, canonically -Ser-Lys-Leu (SKL) or close variants, the most common peroxisomal targeting signal, recognized by the cytosolic receptor **PEX5**
- **PTS2**: a less common N-terminal nonapeptide targeting signal, recognized by the receptor **PEX7**
- The defining mechanistic distinction from mitochondrial/chloroplast import: peroxisomal import can accommodate **fully folded, and even oligomeric/multimeric**, proteins — the PTS1/PTS2 signal does not need to be N-terminal-unfolded to thread through a channel, reflecting a fundamentally different translocon architecture (thought to involve a large, dynamically assembling pore rather than a fixed-diameter channel)
- Neither PTS1 nor PTS2 is cleaved after import in most cases (unlike mitochondrial and chloroplast targeting sequences), and PEX5 is recycled back to the cytosol after cargo delivery via a ubiquitination-dependent extraction cycle rather than being degraded with each import round

### Nuclear Localization and Export Signals

**Key Points**

- Proteins destined for the nucleus (transcription factors, histones, DNA/RNA-processing enzymes) carry a **nuclear localization signal (NLS)**, most commonly a short stretch of basic residues (classical example: the SV40 large T-antigen monopartite NLS, Pro-Lys-Lys-Lys-Arg-Lys-Val) or a bipartite signal (two clusters of basic residues separated by a spacer)
- Recognized by **importin-α**, which binds the NLS and in turn binds **importin-β**, forming a cargo-importin complex that translocates through the **nuclear pore complex (NPC)** via direct interaction with FG-repeat nucleoporins
- Import directionality is established by a **RanGTP/RanGDP gradient**: RanGTP is concentrated in the nucleus (maintained by the chromatin-associated GEF RCC1) and RanGDP predominates in the cytosol; nuclear RanGTP binding to importin-β triggers cargo release inside the nucleus, while cytosolic RanGDP allows cargo loading
- **Nuclear export signals (NES)**, often leucine-rich, are recognized by **exportin-1 (CRM1)**, which — in a mirror-image logic — binds cargo only when complexed with RanGTP in the nucleus, and releases cargo in the cytosol after RanGTP hydrolysis (stimulated by cytosolic RanGAP)
- Unlike other organellar targeting signals, nuclear import/export does not require unfolding: since the NPC is a large aqueous channel (rather than a narrow protein-threading pore), fully folded proteins and even large ribonucleoprotein complexes (ribosomal subunits, mRNPs) can pass through

```mermaid
flowchart LR
    A[NLS-bearing protein in cytosol] --> B[Importin-alpha binds NLS]
    B --> C[Importin-beta joins complex]
    C --> D[Translocation through NPC<br/>via FG-repeat nucleoporins]
    D --> E[Nuclear RanGTP binds importin-beta]
    E --> F[Cargo released in nucleus]
    F --> G[Importin-beta-RanGTP recycled to cytosol]
```

### Comparative Summary of Targeting Systems

| Pathway | Signal type | Timing | Folding state permitted | Cleaved? |
| --- | --- | --- | --- | --- |
| ER (secretory) | N-terminal signal peptide | Co-translational | Unfolded (threaded) | Usually yes (signal peptidase) |
| Mitochondrial matrix | N-terminal amphipathic presequence | Post-translational | Unfolded | Yes (MPP) |
| Chloroplast stroma | N-terminal transit peptide | Post-translational | Unfolded | Yes (SPP) |
| Peroxisome | C-terminal PTS1 / N-terminal PTS2 | Post-translational | Folded, even oligomeric | Generally no |
| Nucleus | NLS (basic residue clusters) | Post-translational | Folded, complexes permitted | No |

### Dual and Ambiguous Targeting

**Key Points**

- Many nuclear genomes encode a single gene product that must be dual-targeted to two compartments (e.g., certain aminoacyl-tRNA synthetases needed in both mitochondria and cytosol, or the same enzyme needed in both mitochondria and chloroplasts in plants), achieved through mechanisms such as alternative transcription/translation start sites generating two protein isoforms differing only in presence/absence of the targeting sequence, or "ambiguous" targeting sequences with dual recognition capacity
- [Inference] Dual targeting is generally interpreted as an evolutionarily economical solution avoiding gene duplication when the same enzymatic activity is required in two distinct organellar contexts, though the specific molecular basis (differential signal ambiguity vs. isoform generation) is characterized on a gene-by-gene basis rather than following one universal mechanism

### Techniques for Studying Protein Targeting

**Key Points**

- **Signal sequence fusion/reporter assays**: fusing a candidate targeting sequence to GFP or another reporter and observing subcellular relocalization by fluorescence microscopy, the standard functional validation approach
- **In vitro import assays**: purified or isolated organelles (mitochondria, chloroplasts, peroxisomes) incubated with in vitro-translated radiolabeled precursor protein, followed by protease protection assays to confirm successful translocation into a membrane-protected compartment
- **Cryo-EM structural studies**: have resolved near-atomic structures of the Sec61 translocon, TOM complex, and nuclear pore complex in recent years, clarifying the physical architecture underlying signal recognition and channel gating
- [Unverified] Given the pace of structural biology in this area, the most current translocon structural models should be verified against recent primary literature, as resolved structures and mechanistic models continue to be refined

### Related Topics

- Rough and smooth ER structure and co-translational translocation
- TOM/TIM mitochondrial import machinery
- TOC/TIC chloroplast import machinery
- Nuclear pore complex structure and nucleocytoplasmic transport
- Peroxisomal biogenesis and PEX gene function
- ER-associated degradation and cytosolic protein quality control
- Ran GTPase cycle and gradient-based transport directionality
- Endosymbiotic gene transfer and dual organellar targeting evolution