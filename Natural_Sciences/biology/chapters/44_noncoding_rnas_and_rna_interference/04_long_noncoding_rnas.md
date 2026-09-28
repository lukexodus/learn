## Long Noncoding RNAs


### Overview

Long noncoding RNAs (lncRNAs) are transcripts longer than 200 nucleotides that do not encode functional proteins, yet participate extensively in gene regulation across nearly every level of cellular control: transcription, chromatin organization, mRNA processing, translation, and protein stability. lncRNAs represent one of the most structurally and mechanistically diverse classes of regulatory RNA, encompassing thousands of loci in mammalian genomes with roles ranging from housekeeping chromosome-scale regulation to highly specific, condition-dependent gene control.

### Classification by Genomic Context

- **Key Points**
  - **Long intergenic noncoding RNAs (lincRNAs)**: transcribed from regions between protein-coding genes, independent of neighboring gene transcription units
  - **Antisense lncRNAs**: transcribed from the strand opposite a protein-coding gene, often overlapping its exons/introns and capable of regulating the sense transcript in cis
  - **Intronic lncRNAs**: derived entirely from intronic sequence of a host gene
  - **Sense-overlapping lncRNAs**: overlap one or more exons of a protein-coding gene on the same strand
  - **Bidirectional lncRNAs**: transcribed from a shared promoter region in the opposite direction to a nearby protein-coding gene
  - **Enhancer RNAs (eRNAs)**: transcribed from active enhancer elements, typically short-lived and bidirectional, distinguished from stable lncRNAs primarily by lower stability and different chromatin signatures
  - **Circular RNAs (circRNAs)**: covalently closed loop structures formed by back-splicing, technically a distinct topological category but mechanistically related in function

### Biogenesis

- lncRNAs are predominantly transcribed by **RNA Polymerase II**, and many are capped, spliced, and polyadenylated similarly to mRNAs, though a substantial fraction lack poly(A) tails or use alternative 3′-end processing (e.g., triple-helix-forming ENE elements that stabilize the 3′ end in place of polyadenylation, as seen in MALAT1 and NEAT1)
- Compared to mRNAs, lncRNAs generally show lower sequence conservation across species, lower and more tissue-restricted expression levels, fewer exons on average, and greater nuclear retention [Inference: these are well-documented general trends from genome-wide surveys, but individual lncRNA loci vary considerably and some are highly conserved and broadly expressed]
- Splicing efficiency of lncRNA introns tends to be lower than that of protein-coding transcripts, and intron retention is more common, which may contribute to their frequent nuclear localization

### Mechanistic Modes of Action

lncRNAs regulate gene expression through several broadly recognized mechanistic archetypes, often acting through multiple modes simultaneously depending on cellular context.

**1. Scaffold Function**

lncRNAs can serve as molecular scaffolds that bring together multiple protein complexes, organizing them in space and time. A well-characterized example is **HOTAIR**, which binds and bridges the **PRC2 (Polycomb Repressive Complex 2)** and **LSD1/CoREST/REST** complexes, coordinating H3K27 methylation and H3K4 demethylation at target loci in trans to establish repressive chromatin.

**2. Guide/Recruitment Function**

lncRNAs can direct chromatin-modifying complexes to specific genomic loci, either in *cis* (acting at or near their own transcription site) or in *trans* (acting at distal loci). **Xist**, transcribed from the X-inactivation center, coats one X chromosome in cis and recruits PRC2 and other silencing factors to establish X-chromosome inactivation across the entire chromosome in female mammalian cells.

**3. Decoy/Sponge Function**

lncRNAs can sequester regulatory proteins or miRNAs away from their normal targets. **PANDA** sequesters the transcription factor NF-YA away from pro-apoptotic target genes. Many lncRNAs and circRNAs function as **competing endogenous RNAs (ceRNAs)**, harboring multiple miRNA binding sites that titrate miRNAs away from their mRNA targets (e.g., the circRNA **ciRS-7/CDR1as**, which contains numerous miR-7 binding sites).

**4. Enhancer-like (cis-regulatory) Function**

Some lncRNAs, and eRNAs specifically, promote expression of neighboring genes by facilitating chromatin looping, recruiting Mediator complex, or stabilizing enhancer-promoter interactions — a function sometimes independent of the lncRNA transcript itself and instead attributable to the act of transcription across the locus [Inference: distinguishing RNA-product-dependent function from transcription-act-dependent function remains experimentally challenging and is resolved differently across individual loci]

**5. Structural/Architectural Function**

**NEAT1** is the essential structural scaffold for **paraspeckles**, nuclear bodies that sequester specific RNAs and proteins, illustrating a lncRNA acting as an architectural organizer of a membraneless nuclear compartment.

**6. Post-transcriptional Regulation**

Some lncRNAs regulate mRNA stability, splicing, or translation by base-pairing with target transcripts or modulating RNA-binding protein activity (e.g., forming RNA duplexes that alter splice site selection or recruit STAU1-mediated decay).

### Mermaid Diagram: lncRNA Mechanistic Archetypes

```mermaid
flowchart TD
    A[lncRNA locus] -->|RNA Pol II transcription| B[Mature lncRNA transcript]
    B --> C{Mechanistic Mode}
    C -->|Scaffold| D[Bridges multiple complexes<br/>e.g., HOTAIR: PRC2 + LSD1]
    C -->|Guide/Recruitment| E[Directs complex to locus<br/>e.g., Xist: PRC2 to X chromosome]
    C -->|Decoy/Sponge| F[Sequesters protein or miRNA<br/>e.g., PANDA: NF-YA; ciRS-7: miR-7]
    C -->|Enhancer-like| G[Facilitates looping,<br/>Mediator recruitment]
    C -->|Structural| H[Organizes nuclear body<br/>e.g., NEAT1: paraspeckles]
    C -->|Post-transcriptional| I[Base-pairs with mRNA,<br/>alters splicing/stability]
    D --> J[Altered chromatin state<br/>at target locus]
    E --> J
    F --> K[Altered target<br/>protein/RNA availability]
    G --> L[Altered neighboring<br/>gene transcription]
    H --> M[Compartmentalized<br/>nuclear function]
    I --> N[Altered mRNA fate]
```

### Key Examples

| lncRNA | Mechanism | Biological Role |
| --- | --- | --- |
| **Xist** | Guide/coating in cis | X-chromosome inactivation |
| **HOTAIR** | Trans-acting scaffold | Recruits PRC2/LSD1 to HOXD locus |
| **NEAT1** | Structural scaffold | Paraspeckle assembly |
| **MALAT1** | Nuclear speckle association | Splicing factor regulation, highly abundant/conserved |
| **H19** | Imprinted, miRNA precursor | Genomic imprinting, produces miR-675 |
| **Airn** | Cis-silencing via transcriptional interference | Silences Igf2r locus in imprinting |
| **PANDA** | Decoy | Sequesters NF-YA, modulates apoptosis |
| **ciRS-7/CDR1as** (circRNA) | miRNA sponge | Sequesters miR-7 |

### Genomic Imprinting and lncRNAs

A subset of lncRNAs play central roles in genomic imprinting, where expression of a gene depends on its parent of origin. **Airn** and **Kcnq1ot1** are paradigmatic examples: transcribed from the paternal allele at imprinted loci, these lncRNAs silence neighboring protein-coding genes in cis, frequently through mechanisms involving transcriptional interference and/or recruitment of repressive chromatin machinery, contributing to monoallelic expression patterns essential for normal development.

### Functional Validation Approaches

- **Key Points**
  - **Knockdown (siRNA, ASOs)**: reduces lncRNA transcript levels but cannot distinguish RNA-dependent function from DNA-locus-dependent (e.g., enhancer) function
  - **CRISPR-Cas9 deletion or CRISPRi**: removes or transcriptionally silences the locus, testing DNA-element-dependent functions including cis-regulatory roles
  - **CRISPR-Cas13 (RNA-targeting)**: directly degrades the RNA transcript while leaving the DNA locus intact, helping isolate RNA-product-specific function
  - **Rescue experiments**: re-expressing the lncRNA from an ectopic locus (trans) after locus deletion helps determine whether function requires cis proximity or can act in trans
  - Because many lncRNA loci overlap enhancers, promoters, or other cis-regulatory elements, disentangling "the RNA transcript does X" from "transcription through this DNA region does X" remains a persistent methodological challenge in the field [Inference: this ambiguity is widely acknowledged as one of the central interpretive difficulties in lncRNA functional studies]

### Disease Relevance

- **Key Points**
  - Dysregulated lncRNA expression is associated with numerous cancers (e.g., HOTAIR overexpression correlates with metastatic potential in several tumor types)
  - Imprinted lncRNA dysregulation underlies specific developmental disorders (e.g., disruptions at the *SNRPN*/Prader-Willi/Angelman locus involving lncRNA and snoRNA processing)
  - lncRNAs are increasingly investigated as diagnostic/prognostic biomarkers and therapeutic targets (e.g., antisense oligonucleotide-based lncRNA knockdown strategies), though clinical translation remains largely in early stages [Unverified: specific clinical development statuses should be checked against current literature given the pace of change in this area]

### Example

**Xist-mediated X-inactivation**: Early in female mammalian development, *Xist* is upregulated from the future inactive X chromosome and, through its A-repeat and other functional domains, spreads in cis to coat the chromosome. This recruits PRC2 (depositing H3K27me3), SPEN (recruiting HDAC3 for histone deacetylation), and other silencing factors, progressively converting the chromosome to facultative heterochromatin and achieving dosage compensation between XX and XY individuals — a textbook illustration of guide-function lncRNA action operating at chromosome scale.

### Conclusion

Long noncoding RNAs constitute a mechanistically heterogeneous regulatory layer that operates through scaffolding, guiding, decoy, enhancer-like, structural, and post-transcriptional modes, often in combination. Their generally lower conservation and more restricted expression compared to protein-coding genes historically complicated functional characterization, but genome-scale perturbation approaches (CRISPRi, CRISPR-Cas13, ASOs) have substantially advanced mechanistic understanding, revealing lncRNAs as integral components of chromatin regulation, genomic imprinting, nuclear architecture, and disease biology.

**Related Topics**

- X-chromosome inactivation and dosage compensation mechanisms
- Polycomb Repressive Complex 2 (PRC2) recruitment and H3K27 methylation
- Circular RNA biogenesis via back-splicing
- Genomic imprinting and parent-of-origin gene expression
- Nuclear body biology (paraspeckles, nuclear speckles, Cajal bodies)
- CRISPR-Cas13-based RNA perturbation techniques