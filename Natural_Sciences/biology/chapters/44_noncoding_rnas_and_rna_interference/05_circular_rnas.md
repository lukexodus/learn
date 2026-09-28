## Circular RNAs

### Overview

Circular RNAs (circRNAs) are covalently closed, single-stranded RNA loops lacking free 5′ and 3′ ends, generated primarily through a noncanonical splicing event called **back-splicing**. Once considered rare splicing byproducts or artifacts, high-throughput RNA sequencing combined with computational back-splice junction detection revealed that circRNAs are abundant, evolutionarily conserved, and functionally significant across eukaryotes, with roles spanning miRNA sponging, protein scaffolding, transcriptional regulation, and in some cases translation.

### Biogenesis: Back-Splicing

**Canonical vs. Back-Splicing**

In canonical (linear) splicing, spliceosomal machinery joins a 5′ splice site to a downstream 3′ splice site in sequential order, producing a linear mRNA. In **back-splicing**, a downstream 5′ splice site (donor) is instead joined to an upstream 3′ splice site (acceptor), covalently linking the end of a downstream exon back to the beginning of an upstream exon. This creates a closed loop incorporating one or more exons, with the covalent junction called the **back-splice junction (BSJ)**.

**Mechanisms Promoting Back-Splicing**

- **Key Points**
  - **Intron pairing-driven circularization**: complementary sequences (often Alu repeat elements in humans) within the flanking introns base-pair with each other, bringing the downstream donor and upstream acceptor sites into physical proximity and favoring back-splicing over linear splicing
  - **RNA-binding protein-mediated circularization**: dimerizing RNA-binding proteins (e.g., **MBL/MBNL1**, **QKI**) bind sites in the flanking introns and bridge them together, promoting circularization; QKI-binding-site insertion is sufficient to induce circularization of normally linear transcripts in some experimental systems
  - Back-splicing uses the same core spliceosomal catalytic machinery as canonical splicing but requires the noncanonical spatial juxtaposition of splice sites described above [Inference: the relative quantitative contribution of intron-pairing versus protein-mediated mechanisms varies by locus and is still being refined across different circRNA loci]
  - Back-splicing and canonical linear splicing compete for the same flanking splice sites, meaning circRNA output and host linear mRNA output can be inversely related at a given locus

### Classes of circRNAs

- **Exonic circRNAs (ecircRNA)**: composed entirely of exonic sequence, the most abundant and best-characterized class, typically localized to the cytoplasm
- **Circular intronic RNAs (ciRNA)**: derived from intron lariats that escape debranching due to a resistant internal motif (a 7-nt GU-rich element near the 5′ splice site and an 11-nt C-rich element near the branchpoint), retained as stable circles predominantly in the nucleus
- **Exon-intron circRNAs (EIciRNA)**: retain intronic sequence between circularized exons, localized to the nucleus and implicated in promoting transcription of their parental gene through interaction with U1 snRNP
- **Read-through circRNAs**: formed from back-splicing events spanning two neighboring genes, incorporating exons from both loci [Inference: this class is less extensively characterized than exonic circRNAs and its functional prevalence is still being established]

### Mermaid Diagram: Back-Splicing and circRNA Classes

```mermaid
flowchart TD
    A[Pre-mRNA transcript] --> B{Splicing Mode}
    B -->|Canonical splicing<br/>sequential 5' to 3' joining| C[Linear mRNA]
    B -->|Back-splicing<br/>downstream 5' joins<br/>upstream 3' site| D[Circular RNA]

    E[Intron-pairing<br/>Alu repeat complementarity] -.promotes.-> B
    F[RBP-mediated bridging<br/>MBL/QKI dimerization] -.promotes.-> B

    D --> G{circRNA Class}
    G -->|Exonic only| H[ecircRNA<br/>cytoplasmic, most abundant]
    G -->|Intron lariat,<br/>debranching-resistant| I[ciRNA<br/>nuclear]
    G -->|Exons + retained intron| J[EIciRNA<br/>nuclear, promotes<br/>parental transcription]
    G -->|Spans two gene loci| K[Read-through circRNA]
```

### Structural Properties and Stability

- circRNAs lack free ends, rendering them **resistant to exonucleolytic degradation** (e.g., by RNase R, which is used experimentally to enrich circRNAs by digesting linear RNA in a sample)
- This structural stability confers substantially longer half-lives than corresponding linear mRNAs in many cases, contributing to circRNA accumulation in long-lived, post-mitotic cells such as neurons [Inference: half-life differences are well documented for many circRNAs but the magnitude varies by transcript and cell type, and accumulation is also influenced by dilution through cell division rather than degradation alone]
- circRNAs are generally not polyadenylated and are typically excluded from standard poly(A)-selection-based RNA-seq library preparations, requiring rRNA-depletion-based protocols for detection

### Functional Roles

**1. MicroRNA Sponging (ceRNA Function)**

The most extensively characterized circRNA function: circRNAs harboring multiple binding sites for a specific miRNA can sequester that miRNA away from its normal mRNA targets, indirectly de-repressing those targets. The prototypical example is **ciRS-7 (CDR1as)**, which contains over 60 conserved binding sites for **miR-7** and functions as a potent miR-7 sponge, with knockout studies in mice linking its loss to altered neuronal miR-7 target regulation.

**2. Protein Scaffolding and Sequestration**

Some circRNAs bind and sequester specific proteins, modulating their activity or localization, analogous to lncRNA decoy function. For example, **circFoxo3** has been reported to interact with cell-cycle regulatory proteins, sequestering them into a complex that affects cell-cycle progression [Inference: specific protein-scaffold circRNA mechanisms are an active research area, and generalizability beyond individually characterized loci should be treated cautiously].

**3. Transcriptional and Splicing Regulation**

Nuclear-retained EIciRNAs and ciRNAs (e.g., **ci-ankrd52**) can promote transcription of their parental genes in cis, in some cases through interaction with **U1 snRNP** and RNA Pol II at the promoter, enhancing local transcriptional output.

**4. Translation (in Specific Contexts)**

While most circRNAs are considered noncoding, a subset have been shown to be translated into protein under specific conditions, typically via **cap-independent translation initiation** mechanisms such as internal ribosome entry sites (IRES) or, in some cases, N6-methyladenosine (m6A)-driven initiation. The resulting circRNA-encoded peptides represent a comparatively recently appreciated phenomenon [Inference: the physiological extent and functional importance of circRNA translation across the transcriptome remains an active area of investigation, with only a subset of circRNAs showing convincing evidence of translation].

### Detection and Bioinformatic Identification

- **Key Points**
  - circRNAs are identified computationally from RNA-seq data by detecting reads that span the **back-splice junction** — reads whose alignment order is reversed relative to the linear genome coordinate order, a signature distinct from any linear splicing event
  - Common detection tools/algorithms include **CIRCexplorer, find_circ, CIRI, DCC**, among others, which differ in junction-calling stringency and sensitivity [Inference: specific tool performance comparisons and current best practices evolve with the field and should be checked against current benchmarking literature]
  - **RNase R treatment** prior to sequencing library preparation enriches for circRNAs by degrading linear RNA species, increasing sensitivity for lowly expressed circRNAs
  - Validation typically involves **divergent primer RT-PCR** (primers oriented outward from the expected linear direction, which only amplify a product across a genuine circular junction) followed by Sanger sequencing of the junction

### Disease Relevance

- **Key Points**
  - Dysregulated circRNA expression has been associated with multiple cancers, where altered miRNA-sponging activity may contribute to oncogenic or tumor-suppressive gene expression programs, depending on the specific circRNA-miRNA-target axis involved
  - circRNAs are enriched in the nervous system and have been implicated in neurological and neurodegenerative disease contexts, consistent with their high stability in post-mitotic neurons
  - Because circRNAs are highly stable and can be detected in body fluids (blood, saliva), they are being investigated as potential biomarkers, though clinical validation remains at an early stage [Unverified: specific biomarker or therapeutic development statuses change over time and should be checked against current sources]

### Example

**ciRS-7/CDR1as and miR-7 sponging**: The *CDR1as* locus produces a circRNA containing more than 60 near-perfect binding sites for miR-7, an unusually high density that makes it an efficient miRNA sponge. By sequestering miR-7, ciRS-7 indirectly increases expression of miR-7 target genes. Genetic deletion of the ciRS-7 locus in mice was associated with altered miR-7 target gene expression and behavioral/neuronal phenotypes, providing in vivo evidence for a functional ceRNA role for this particular circRNA — though the broader generalizability of strong ceRNA activity across the full circRNA repertoire remains debated, since most circRNAs contain far fewer miRNA binding sites than ciRS-7 [Inference: the field has moved toward viewing robust ceRNA/sponge activity as characteristic of a subset of highly-binding-site-dense circRNAs rather than a universal circRNA property].

### Conclusion

Circular RNAs arise through back-splicing, a noncanonical spliceosomal event favored by intronic complementarity or RNA-binding protein bridging, producing covalently closed transcripts with enhanced nuclease resistance and often extended half-lives relative to linear mRNAs. Their functional repertoire spans miRNA sponging, protein scaffolding, cis-transcriptional enhancement, and, in select cases, translation — establishing circRNAs as a structurally distinct and mechanistically versatile addition to the noncoding RNA regulatory landscape, with growing relevance to disease biology and biomarker development.

**Related Topics**

- Alu repeat elements and their role in RNA secondary structure formation
- Competing endogenous RNA (ceRNA) hypothesis and its experimental scrutiny
- IRES-mediated and m6A-driven cap-independent translation
- RNase R enrichment and circRNA-specific sequencing library protocols
- MBNL and QKI splicing factor biology
- circRNA biomarker development in liquid biopsy approaches