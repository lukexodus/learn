## Endogenous Viral Elements

### Overview

Endogenous viral elements (EVEs) are sequences of viral origin that have become permanently integrated into the germline genome of a host organism, such that they are subsequently inherited in a strictly Mendelian fashion as a normal component of host chromosomal DNA rather than through infectious transmission. EVEs represent a molecular fossil record of ancient viral infections, providing direct genomic evidence of host-virus interactions extending back tens of millions of years, and constitute a substantial fraction of many eukaryotic genomes, including approximately 8% of the human genome when endogenous retroviral sequences are included.

### Formation Mechanism: Germline Integration

For a viral sequence to become a heritable EVE rather than a transient somatic infection, integration must occur specifically within a germline cell (or an early embryonic cell contributing to the germline) rather than a somatic cell, such that the integrated provirus is transmitted to offspring through gametes.

```mermaid
flowchart TD
    A[Exogenous virus infects<br/>germline cell or early embryo] --> B{Integration into<br/>host chromosomal DNA}
    B -->|Retroviruses: via<br/>integrase enzyme| C[Provirus integrated<br/>at random genomic site]
    B -->|Non-retroviral RNA viruses:<br/>via host LINE-1 reverse<br/>transcriptase machinery| C
    C --> D[Transmission through<br/>germ cells to offspring]
    D --> E[Fixation in population<br/>via genetic drift or selection]
    E --> F[Endogenous Viral Element<br/>inherited as host genomic locus]
    F -->|Ongoing mutation<br/>over evolutionary time| G[Degradation into<br/>non-functional remnant]
    F -->|Co-option event| H[Domestication as<br/>host gene/regulatory element]
```

### Endogenous Retroviruses (ERVs)

**Key Points**

- ERVs constitute the largest and best-characterized class of EVEs, reflecting the intrinsic biology of retroviruses, whose replication cycle inherently requires integration of a DNA provirus into the host genome via the virally encoded integrase enzyme as an obligate step of productive infection.
- Human endogenous retroviruses (HERVs) are classified into families based on sequence similarity to exogenous retroviral genera, though most HERV integration events substantially predate the divergence of modern retroviral lineages, and many families' closest known exogenous relatives remain uncharacterized.
- The majority of HERV sequences in the human genome are non-functional, having accumulated inactivating mutations, deletions, and recombination-mediated truncations (notably a process termed solo-LTR formation, in which homologous recombination between the two flanking long terminal repeats excises the internal coding sequence) over millions of years of neutral or near-neutral evolutionary drift.
- A small number of HERV loci retain intact or near-intact open reading frames and, in specific cases, demonstrable functional or physiological relevance to the host.

### Non-Retroviral Endogenous Viral Elements (NIRVs/EVEs)

Beyond retroviruses, endogenized sequences derived from non-retroviral RNA and DNA viruses have also been identified across diverse eukaryotic genomes, a finding that was initially unexpected given that non-retroviral RNA viruses lack an inherent reverse transcriptase-integrase system.

**Mechanism**: Endogenization of non-retroviral viral sequences is generally attributed to fortuitous reverse transcription and genomic integration mediated by host-encoded retrotransposon machinery, particularly the LINE-1 (L1) reverse transcriptase/endonuclease system, acting on viral mRNA in trans rather than reflecting any dedicated integration mechanism encoded by the originating virus.

**Example**: Endogenous bornavirus-like elements (EBLs), derived from ancestral *Bornaviridae* infections, have been identified in numerous vertebrate genomes including primates, and endogenous filovirus-like and endogenous hepadnavirus-like elements provide direct paleovirological evidence of ancient infections by virus families whose exogenous representatives (e.g., Ebola-related filoviruses) cause severe disease in extant hosts.

### Molecular Fossils and Paleovirology

**Example**

EVEs function as a form of molecular paleontology, enabling researchers to reconstruct minimum divergence dates for viral lineages and infer historical host-virus interactions that predate any possibility of direct viral isolation. Because an EVE integration event establishes a firm minimum date (the sequence must be at least as old as the host lineage split in which it is fixed), comparative genomic analysis of orthologous EVE insertions across related host species allows calibration of viral evolutionary timescales that would otherwise be inaccessible, given that RNA viruses in particular leave no direct fossil record of their own.

### Co-option and Exaptation: Functional Domestication of EVEs

**Key Points**

While most EVEs degrade into non-functional genomic debris, a subset have been co-opted (exapted) by the host genome to serve novel physiological functions, representing a striking example of evolutionary tinkering repurposing viral genetic material for host benefit.

- **Syncytin genes**: Perhaps the most well-characterized example of EVE domestication. The human genes *syncytin-1* and *syncytin-2*, derived from HERV envelope glycoprotein genes, have been co-opted to mediate trophoblast cell fusion during placental syncytiotrophoblast formation, exploiting the intrinsic cell-cell membrane fusogenic property of the ancestral retroviral envelope protein for a repurposed host developmental function. Remarkably, independent syncytin co-option events have occurred convergently in multiple mammalian lineages using different, independently endogenized ERV envelope genes, representing a notable case of convergent molecular evolution.
- **Fv1 restriction factor**: In mice, the *Fv1* gene, derived from an endogenized retroviral *gag* gene, functions as a dominant restriction factor conferring resistance to exogenous murine leukemia virus infection by interfering with the incoming viral capsid uncoating process.
- **Regulatory element co-option**: Numerous HERV long terminal repeats (LTRs), which contain intrinsic promoter and enhancer sequences required for retroviral transcription, have been co-opted as host gene regulatory elements, in some cases contributing tissue-specific or context-specific expression patterns to nearby host genes, particularly documented in placental and early embryonic gene regulatory networks.

### EVEs and Host Antiviral Defense

**Example**

In some documented cases, EVE-derived sequences or their transcribed RNA/protein products contribute to host defense against related exogenous viruses, a phenomenon sometimes framed as a form of heritable innate immunity distinct from adaptive immune memory. The Fv1 restriction factor described above exemplifies this category, and analogous restriction phenomena involving other endogenized retroviral *gag*-derived sequences have been documented across additional mammalian systems [Unverified: the generality of this defensive function across all identified EVE loci remains an active area of characterization, and most EVEs show no demonstrated defensive role].

### Distinguishing EVEs from Active Retrotransposition

It is important to distinguish EVEs of exogenous viral origin from endogenous retrotransposons (such as LINE and SINE elements), which, while mechanistically related through shared reliance on reverse transcription, represent host-intrinsic mobile genetic elements rather than remnants of infection by a formerly exogenous, independently infectious virus. However, the mechanistic overlap is significant: LINE-1 machinery is itself implicated in mediating the endogenization of non-retroviral EVEs, as noted above, illustrating a direct molecular relationship between these otherwise distinct genomic element categories.

### Detection Methods

- **Comparative genomics**: Identification of viral-like sequences within host genome assemblies via sequence similarity searches (e.g., BLAST-based approaches) against viral reference databases.
- **Orthology mapping**: Confirming shared integration sites across related host species (identical genomic insertion position relative to flanking host sequence) to distinguish a single ancient integration event, inherited by common descent, from independent, more recent integration events.
- **Molecular clock dating**: Estimating integration age using flanking sequence divergence or, for retroviruses, comparing the sequence divergence between the two initially identical flanking LTRs, which diverge from one another at a roughly estimable rate following integration.

### Conclusion

Endogenous viral elements constitute a substantial and evolutionarily significant component of eukaryotic genomes, arising through germline integration events that convert transient viral infections into permanently inherited genomic sequences. While the majority of EVEs represent non-functional molecular fossils informative primarily for paleovirological reconstruction of ancient host-virus interactions, a subset have been functionally co-opted by host genomes for physiologically essential roles, with syncytin-mediated placental development representing the most striking and well-documented example of viral sequence repurposed for host evolutionary innovation.

**Related Topics**

- Retroviral integration mechanism and integrase enzymology
- LINE-1 retrotransposon biology and non-LTR retrotransposition
- Syncytin genes and the evolution of mammalian placentation
- Paleovirology and viral divergence dating methods
- Restriction factors and intrinsic host antiviral immunity
- HERV reactivation in disease contexts (autoimmunity, oncology research)