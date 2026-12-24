## DNA Methylation and Demethylation

### Overview

DNA methylation is the covalent addition of a methyl group to a cytosine base, predominantly at CpG dinucleotides in mammals, representing one of the most extensively characterized and directly heritable epigenetic marks. This item details the enzymatic machinery establishing and maintaining methylation, the distinction between passive and active demethylation, and the genomic distribution patterns that determine methylation's regulatory consequences.

### Chemistry and Genomic Distribution

- **Key Points**
  - DNA methylation in mammals occurs almost exclusively at the C5 position of cytosine within **CpG dinucleotides**, producing **5-methylcytosine (5mC)**; non-CpG methylation (CpA, CpT, CpC contexts) occurs at appreciable levels in specific cell types, most notably neurons and pluripotent stem cells, but is quantitatively minor genome-wide compared to CpG methylation [Inference: the functional significance of non-CpG methylation in neurons is an active area of investigation and its regulatory role is less completely characterized than CpG methylation]
  - CpG dinucleotides are globally underrepresented in the mammalian genome relative to expected frequency from base composition alone, a consequence of the mutagenic tendency of methylated cytosine to deaminate to thymine over evolutionary time, gradually depleting CpGs outside of protected regions
  - **CpG islands** — GC-rich regions with CpG frequency close to statistically expected levels — are concentrated at gene promoters (as covered under housekeeping gene promoter architecture) and are typically maintained in an unmethylated state in most cell types and conditions, correlating with transcriptional accessibility
  - Methylation outside CpG islands, including at gene bodies and intergenic/repetitive regions, is generally more prevalent and plays roles distinct from promoter silencing, including suppression of transposable element mobility and, at gene bodies, a complex and still-incompletely-resolved relationship with active transcription [Inference: gene body methylation shows positive correlation with expression level in many contexts, but the mechanistic basis and functional necessity of this correlation is less firmly established than promoter methylation's silencing role]

### Establishment (De Novo) Methylation

**De novo DNA methyltransferases**, **DNMT3A** and **DNMT3B**, establish new methylation patterns at previously unmethylated CpG sites, most extensively during early development (post-implantation epiblast) and during germline development (as covered under epigenetic inheritance and germline reprogramming). **DNMT3L**, a catalytically inactive DNMT3 family member, lacks independent methyltransferase activity but stimulates DNMT3A/3B activity through direct protein-protein interaction, playing a particularly important role in establishing maternal and paternal imprints during gametogenesis.

De novo methylation is guided in part by chromatin context: histone H3 lysine 36 methylation (H3K36me2/3) recruits DNMT3A/3B activity, while unmethylated H3K4 (recognized by the DNMT3L ADD domain) further directs de novo methylation activity, helping explain why CpG islands marked by active H3K4me3 tend to be protected from de novo methylation.

### Maintenance Methylation

**DNMT1** is the primary **maintenance methyltransferase**, responsible for propagating existing methylation patterns through DNA replication. Following semi-conservative DNA replication, the newly synthesized daughter strand is initially unmethylated while the parental (template) strand retains its original methylation pattern, producing transiently **hemimethylated DNA**. DNMT1, recruited to replication foci via interaction with **PCNA** and guided to hemimethylated sites by the reader protein **UHRF1** (which specifically recognizes hemimethylated CpG dinucleotides via its SRA domain), methylates the corresponding cytosine on the new strand, restoring full (symmetric) methylation and faithfully copying the parental methylation state into both daughter DNA molecules — mechanistically analogous to semi-conservative replication of the genetic sequence itself, but acting on the epigenetic layer.

### Mermaid Diagram: Methylation Establishment vs. Maintenance

```mermaid
flowchart TD
    A[Unmethylated CpG] -->|DNMT3A/DNMT3B<br/>de novo methylation,<br/>stimulated by DNMT3L| B[Fully methylated CpG<br/>both strands]

    B -->|DNA replication| C[Hemimethylated CpG<br/>parental strand methylated,<br/>daughter strand unmethylated]
    C -->|UHRF1 recognizes<br/>hemimethylated site| D[DNMT1 recruited<br/>via PCNA + UHRF1]
    D -->|Methylates daughter strand| E[Fully methylated CpG<br/>restored, both daughter DNAs]

    E -->|Next replication cycle| C
```

### Passive Demethylation

**Passive demethylation** occurs through the simple absence or inhibition of maintenance methylation activity during successive rounds of DNA replication: if DNMT1 fails to methylate the newly synthesized strand at a hemimethylated site (due to reduced DNMT1 activity, UHRF1 dysfunction, or active exclusion of the maintenance machinery from specific loci), the methylation mark is progressively diluted by roughly half with each cell division, eventually resulting in a fully unmethylated locus after several replication cycles. This is a comparatively slow, replication-dependent process and does not require any dedicated demethylation enzyme.

### Active Demethylation: The TET/TDG Pathway

Active demethylation removes 5-methylcytosine through an enzymatic oxidation and base-excision repair pathway, proceeding independent of DNA replication and capable of acting on non-dividing cells.

**Step 1 — Oxidation by TET Enzymes**

The **TET (Ten-Eleven Translocation) family** of dioxygenases — **TET1, TET2, TET3** — use Fe(II) and α-ketoglutarate as cofactors to sequentially oxidize 5mC:

- 5-methylcytosine (5mC) → **5-hydroxymethylcytosine (5hmC)**
- 5hmC → **5-formylcytosine (5fC)**
- 5fC → **5-carboxylcytosine (5caC)**

**Step 2 — Base Excision Repair**

5fC and 5caC, but not 5hmC, are efficiently recognized and excised by **Thymine DNA Glycosylase (TDG)**, which cleaves the glycosidic bond to generate an abasic site. The standard **base excision repair (BER)** pathway then replaces the abasic site with an unmodified cytosine, completing the demethylation cycle. 5hmC itself can also be passively diluted through replication (since DNMT1 does not efficiently maintain 5hmC-hemimethylated sites), providing a secondary, replication-coupled route to demethylation downstream of initial TET oxidation.

### Mermaid Diagram: Active (TET/TDG) Demethylation Pathway

```mermaid
flowchart TD
    A[5-methylcytosine, 5mC] -->|TET1/2/3<br/>Fe(II), alpha-KG dependent| B[5-hydroxymethylcytosine, 5hmC]
    B -->|TET oxidation| C[5-formylcytosine, 5fC]
    C -->|TET oxidation| D[5-carboxylcytosine, 5caC]

    C -->|TDG excision| E[Abasic site]
    D -->|TDG excision| E
    E -->|Base excision repair| F[Unmodified cytosine]

    B -->|Replication, DNMT1 does not<br/>maintain 5hmC efficiently| G[Passive dilution<br/>over cell divisions]
    G --> F
```

### Passive vs. Active Demethylation: Comparative Summary

| Feature | Passive Demethylation | Active (TET/TDG) Demethylation |
| --- | --- | --- |
| Requires DNA replication | Yes | No (though can be coupled to it) |
| Speed | Gradual, over multiple cell cycles | Can occur rapidly, within a single cell cycle or in non-dividing cells |
| Key enzymes involved | None directly (absence of DNMT1 maintenance) | TET1/2/3, TDG, base excision repair machinery |
| Applicable to non-dividing cells | No (requires replication to dilute mark) | Yes |
| Intermediate products | None (methylation simply not copied) | 5hmC, 5fC, 5caC |

### Biological Contexts Requiring Active Demethylation

- **Key Points**
  - **Post-fertilization paternal genome demethylation**: the paternal pronucleus undergoes rapid, largely TET3-dependent active demethylation shortly after fertilization, occurring before the first DNA replication and therefore necessarily active rather than passive
  - **Primordial germ cell reprogramming**: the extensive demethylation wave erasing most somatic methylation marks during germline development (as covered under epigenetic inheritance) involves both active TET-mediated and passive replication-coupled mechanisms operating in combination [Inference: the relative quantitative contribution of active versus passive mechanisms during germline reprogramming varies by genomic region and developmental stage, and continues to be refined by ongoing research]
  - **Locus-specific demethylation during cellular differentiation**: activation of tissue-specific gene programs during differentiation can involve active TET-mediated demethylation at specific regulatory elements, contributing to establishment of the tissue-specific chromatin accessibility patterns
  - 5hmC itself is not merely a transient intermediate in all contexts — it accumulates to substantial, stable levels in certain cell types, particularly neurons, where it may serve additional functional roles beyond serving as a demethylation intermediate [Inference: the extent to which stable 5hmC accumulation represents a distinct functional epigenetic mark versus simply a slowly-processed demethylation intermediate remains an active area of investigation]

### Example

**Paternal pronucleus demethylation after fertilization**: Immediately following fertilization, while the maternal genome retains much of its methylation pattern, the paternal genome undergoes rapid, genome-wide conversion of 5mC to 5hmC via TET3 activity, occurring within hours and prior to the first mitotic division of the zygote. Because this conversion occurs before DNA replication, it cannot be explained by passive dilution and instead demonstrates active, TET-dependent demethylation operating on a genome-wide scale at a specific developmental window — illustrating the necessity of active demethylation mechanisms for achieving the rapid, replication-independent epigenetic reprogramming required to reset the paternal genome toward a totipotent state.

### Technical/Experimental Notes

- **Bisulfite sequencing**: the standard method for mapping 5mC genome-wide, exploiting the differential susceptibility of unmethylated versus methylated cytosine to sodium bisulfite-mediated deamination (unmethylated C converts to U/read as T; methylated 5mC is protected and reads as C); standard bisulfite sequencing cannot distinguish 5mC from 5hmC, since both resist bisulfite conversion, requiring specialized methods (e.g., oxidative bisulfite sequencing, TAB-seq) to separately map 5hmC
- **TET enzyme dependence on metabolic cofactors**: because TET enzymes require α-ketoglutarate and are inhibited by the oncometabolite 2-hydroxyglutarate (produced by mutant IDH1/IDH2 in certain cancers), TET activity is mechanistically linked to cellular metabolic state, providing a documented connection between metabolism and epigenetic regulation in specific disease contexts
- **DNMT/TET dysregulation in cancer**: both hypermethylation of tumor suppressor gene promoters (often DNMT-mediated) and global hypomethylation (often reflecting reduced maintenance fidelity or altered TET activity) are well-documented features of many cancers, though the causal versus consequential role of these changes varies by context [Inference: the field distinguishes driver methylation changes from passenger changes accompanying general genomic instability, and assigning a specific methylation change to either category typically requires locus-specific functional validation]

### Conclusion

DNA methylation is established de novo by DNMT3A/DNMT3B (stimulated by DNMT3L) and faithfully propagated across cell divisions by DNMT1 acting on hemimethylated replication intermediates recognized via UHRF1 — a mechanism providing the direct, semi-conservative molecular basis for mitotic epigenetic heritability introduced conceptually in the prior item. Removal of methylation proceeds either passively, through replication-coupled dilution in the absence of maintenance activity, or actively, through TET-mediated oxidation of 5mC to 5hmC/5fC/5caC followed by TDG-initiated base excision repair — a pathway essential for rapid, replication-independent reprogramming events such as paternal genome demethylation after fertilization.

**Related Topics**

- CpG islands and promoter methylation in gene silencing
- Primordial germ cell reprogramming and imprint erasure/re-establishment
- IDH mutations, 2-hydroxyglutarate, and TET enzyme inhibition in cancer
- Bisulfite sequencing and genome-wide methylation mapping methods
- 5-hydroxymethylcytosine as a potential distinct epigenetic mark in neurons
- DNMT/TET dysregulation in cancer epigenetics