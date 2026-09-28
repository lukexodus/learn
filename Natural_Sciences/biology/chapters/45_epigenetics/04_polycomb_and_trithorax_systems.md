## Polycomb and Trithorax Systems

### Overview

The Polycomb and Trithorax systems are two antagonistic families of chromatin-modifying protein complexes that maintain, respectively, stable transcriptional repression and stable transcriptional activation of developmentally regulated genes across cell divisions. Originally identified through Drosophila homeotic gene regulation, these systems provide the primary mechanistic basis for the "cellular memory" that locks in gene expression decisions made during development, maintaining them through subsequent rounds of mitosis without requiring continuous re-signaling.

### Biological Discovery Context

Polycomb group (PcG) and Trithorax group (TrxG) genes were originally identified in *Drosophila melanogaster* through mutations affecting **Hox gene** expression patterns along the body axis. PcG mutations caused inappropriate derepression of Hox genes outside their normal expression domains, producing homeotic transformations, while TrxG mutations caused failure to maintain Hox gene activation, establishing the two systems as functionally opposing "cellular memory" modules: PcG maintaining repression, TrxG maintaining activation, both acting independent of the transient upstream signals (e.g., segmentation gene products) that initially established the expression pattern during early development.

### Polycomb Repressive Complex 2 (PRC2)

**Composition and Catalytic Activity**

PRC2 core composition includes **EZH2** (or its paralog EZH1), the catalytic SET-domain-containing histone methyltransferase subunit, together with **SUZ12, EED,** and **RBBP4/7** as essential structural and regulatory subunits. PRC2 catalyzes mono-, di-, and tri-methylation of **histone H3 lysine 27 (H3K27me1/2/3)**, with **H3K27me3** serving as the primary repressive mark associated with stable Polycomb-mediated silencing.

**Allosteric Activation and Spreading**

A key mechanistic feature of PRC2 is **positive feedback allosteric activation**: the EED subunit contains a binding pocket that recognizes existing H3K27me3 marks on neighboring nucleosomes, and this binding allosterically stimulates EZH2 catalytic activity, promoting further H3K27me3 deposition on adjacent nucleosomes. This read-write mechanism allows PRC2 to spread a repressive domain outward from an initial nucleation site and provides the molecular basis for the mitotic propagation of H3K27me3 domains described conceptually in epigenetic inheritance (the histone mark "read-write" model).

### Polycomb Repressive Complex 1 (PRC1)

**Composition and Catalytic Activity**

PRC1 core composition includes a catalytic **RING1A/RING1B** E3 ubiquitin ligase subunit, together with one of several **PCGF** proteins and variable accessory subunits that define distinct PRC1 sub-complexes (canonical PRC1, containing a chromodomain-bearing CBX subunit; and non-canonical/variant PRC1 complexes lacking CBX but containing alternative targeting subunits). PRC1 catalyzes **monoubiquitination of histone H2A at lysine 119 (H2AK119ub)**.

**Recruitment and Functional Cooperation with PRC2**

In the canonical model, **canonical PRC1** is recruited to chromatin via CBX-subunit chromodomain recognition of PRC2-deposited H3K27me3, positioning PRC1-mediated H2AK119ub deposition downstream of and dependent on prior PRC2 activity. However, **non-canonical/variant PRC1 complexes** can be recruited to unmethylated CpG islands independent of pre-existing H3K27me3 (via specific targeting subunits recognizing CpG island DNA sequence context), depositing H2AK119ub that can in turn help recruit and stimulate PRC2 activity at the same locus — establishing a bidirectional, mutually reinforcing recruitment relationship between the two complexes rather than a strictly linear PRC2-then-PRC1 hierarchy [Inference: the relative contribution and genomic prevalence of canonical versus non-canonical PRC1-initiated recruitment pathways continues to be refined by ongoing research, and the degree to which one pathway predominates likely varies by genomic locus and cell type].

### Mermaid Diagram: PRC1/PRC2 Cooperative Silencing

```mermaid
flowchart TD
    A[Target locus,<br/>e.g. unmethylated CpG island] -->|Non-canonical PRC1<br/>CpG-targeting subunit| B[H2AK119ub deposited]
    B -->|Stimulates/recruits| C[PRC2 complex<br/>EZH2, SUZ12, EED, RBBP4/7]
    C -->|EZH2 SET domain activity| D[H3K27me3 deposited]

    D -->|EED reads existing H3K27me3,<br/>allosterically activates EZH2| C
    D -->|Chromodomain of CBX subunit<br/>recognizes H3K27me3| E[Canonical PRC1 recruited]
    E -->|RING1A/B catalytic activity| B

    D --> F[Stable transcriptional<br/>repression]
    B --> F
    F -->|Mitotic propagation<br/>via read-write mechanism| F
```

### Trithorax Group (TrxG) Complexes

**Composition and Catalytic Activity**

The Trithorax group encompasses several mechanistically distinct complex families that oppose Polycomb-mediated repression and maintain active transcriptional states:

- **MLL/COMPASS family complexes**: contain SET-domain-containing catalytic subunits (MLL1-4 in mammals, homologous to Drosophila Trithorax) that deposit **H3K4me3** at active gene promoters, directly opposing the repressive chromatin landscape associated with PRC2/PRC1 activity
- **SWI/SNF (BAF) chromatin remodeling complexes**: ATP-dependent chromatin remodelers that use ATP hydrolysis to reposition, evict, or restructure nucleosomes, increasing DNA accessibility at target loci; functionally opposes Polycomb-mediated compaction through a distinct, non-catalytic-modification-based mechanism (physical nucleosome remodeling rather than a chemical mark)

**Antagonistic Relationship with Polycomb**

TrxG and PcG systems display mutual antagonism at multiple levels: H3K4me3 (TrxG-deposited) and H3K27me3 (PcG-deposited) are generally mutually exclusive at the same nucleosome, and TrxG-associated chromatin remodeling can actively evict Polycomb complexes from target loci, while conversely PRC2 catalytic activity is allosterically inhibited by the presence of H3K4me3 or H3K36me2/3 on the same histone tail, providing a direct molecular mechanism preventing PRC2 from silencing actively transcribed genes.

### Bivalent Chromatin Domains

- **Key Points**
  - A distinctive chromatin state, particularly prominent in **embryonic stem cells** and other pluripotent/multipotent progenitor populations, in which a gene promoter simultaneously carries both the TrxG-associated **H3K4me3** mark and the PcG-associated **H3K27me3** mark — termed **bivalent chromatin**
  - Bivalent domains are typically found at developmentally regulated genes (particularly transcription factors controlling lineage specification) that are held in a poised, low-expression state, primed for rapid activation (via loss of H3K27me3, resolving to an active H3K4me3-only state) or stable silencing (via loss of H3K4me3, resolving to a repressed H3K27me3-only state) upon receipt of appropriate differentiation signals
  - This poised bivalent state is thought to provide a mechanism for maintaining developmental plasticity — keeping lineage-specifying genes transcriptionally responsive without either committing to stable activation or risking irreversible silencing — before cell-fate decisions are finalized [Inference: while bivalency is well-documented as a chromatin state correlating with developmental poise, the precise causal contribution of bivalency itself (versus other concurrent regulatory inputs) to maintaining pluripotency and enabling rapid lineage-appropriate resolution remains an area of continued mechanistic investigation]

### Mermaid Diagram: Bivalent Domain Resolution

```mermaid
flowchart TD
    A[Bivalent promoter<br/>H3K4me3 + H3K27me3<br/>in pluripotent/progenitor cell] --> B{Differentiation signal}
    B -->|Lineage-appropriate<br/>activation signal| C[PRC2/PRC1 activity lost<br/>H3K27me3 removed]
    C --> D[H3K4me3-only:<br/>Active gene expression]

    B -->|Lineage-inappropriate<br/>repression signal| E[TrxG/COMPASS activity lost<br/>H3K4me3 removed]
    E --> F[H3K27me3-only:<br/>Stable silencing]
```

### Example

**Hox gene regulation in vertebrate development**: Vertebrate Hox gene clusters, which specify positional identity along the anterior-posterior body axis, are regulated by both PRC2/PRC1 (maintaining silencing of Hox genes outside their appropriate spatial expression domain) and MLL/COMPASS complexes (maintaining active H3K4me3 marks and transcription within the correct domain) — directly paralleling the original Drosophila PcG/TrxG discovery context. Loss of Polycomb function in mouse models leads to posterior-to-anterior homeotic transformations reflecting inappropriate Hox gene derepression, while loss of MLL function leads to failure to maintain appropriate Hox gene activation, together demonstrating that both systems are required not to initially establish the Hox expression pattern (which depends on earlier transient signals) but to stably maintain it through subsequent development and cell division — the defining "cellular memory" function of both complex families.

### Disease Relevance

- **Key Points**
  - **EZH2** gain-of-function mutations and overexpression are documented in multiple cancers, associated with inappropriate silencing of tumor suppressor genes, making EZH2 an actively pursued therapeutic target with small-molecule EZH2 inhibitors in clinical development/use for specific cancer indications [Unverified: specific approval status and indications for EZH2 inhibitors should be checked against current sources given the pace of oncology drug development]
  - **MLL (KMT2A) gene rearrangements**, producing MLL fusion proteins, are well-characterized drivers of specific aggressive leukemia subtypes, reflecting the developmental consequences of dysregulated TrxG-family activity
  - Loss-of-function mutations in Polycomb or Trithorax pathway components are associated with several developmental disorders, consistent with the essential role of both systems in maintaining correct developmental gene expression programs

### Conclusion

The Polycomb and Trithorax systems constitute a mechanistically opposed pair of chromatin-modifying complex families — PRC2 (H3K27me3) and PRC1 (H2AK119ub) cooperating to establish and mitotically propagate stable repression, versus MLL/COMPASS (H3K4me3) and SWI/SNF remodeling complexes maintaining active, accessible chromatin — that together provide the primary molecular basis for stable, heritable maintenance of developmental gene expression decisions. The bivalent chromatin state, in which both systems' marks coexist at a single locus in pluripotent and progenitor cells, illustrates how this antagonistic relationship can be exploited to maintain a poised, developmentally flexible regulatory state prior to lineage commitment.

**Related Topics**

- H3K27me3 and H2AK119ub as combinatorial repressive marks
- SWI/SNF (BAF) complex composition and ATP-dependent chromatin remodeling mechanism
- Bivalent chromatin domains and pluripotency maintenance
- EZH2 as a therapeutic target in oncology
- MLL/KMT2A rearrangements in leukemia
- Hox gene cluster regulation and positional identity specification