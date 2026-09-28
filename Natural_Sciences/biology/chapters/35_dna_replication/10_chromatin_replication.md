## Chromatin Replication


### Overview

Chromatin replication encompasses not only the duplication of the DNA sequence itself but also the faithful reconstruction of chromatin structure — nucleosome positioning, histone composition, and epigenetic marks — on both daughter duplexes. This process must occur concurrently with fork progression so that chromatin-based information (in addition to genetic sequence) is transmitted to daughter cells.

### Nucleosome Disassembly Ahead of the Fork

**Key Points**

- As the replisome approaches a nucleosome, histone-DNA contacts must be disrupted to allow fork passage.
- Chromatin remodelers (e.g., ISWI- and CHD1-family complexes) and histone chaperones assist in transiently displacing nucleosomes ahead of the fork.
- Parental histones are not simply degraded; they are largely retained as intact H3-H4 tetramers (and, more loosely, H2A-H2B dimers) for redeposition onto daughter strands, preserving pre-existing histone modifications.
- FACT (FAcilitates Chromatin Transcription) complex is among the chaperones implicated in destabilizing nucleosomes during both transcription and replication.

### Parental Histone Recycling

**Function**

To preserve epigenetic information carried by histone post-translational modifications, cells recycle parental histones onto newly synthesized DNA rather than relying solely on new histone synthesis.

**Key Points**

- Parental H3-H4 tetramers are transferred to daughter strands largely without splitting, preserving pre-existing H3-H4 modification patterns as a unit.
- Recycling is roughly symmetric between leading and lagging strands, though the precise mechanisms and factors differ slightly between the two.
- Key recycling factors include:
  - **MCM2** (a subunit of the CMG helicase) which has a histone-binding domain that captures parental H3-H4 during unwinding.
  - **POLE3-POLE4** (subunits associated with Pol ε) implicated in histone transfer on the leading strand.
  - **DNA Polymerase α–primase** and its associated factors on the lagging strand.
- [Inference] The exact quantitative split of parental histone deposition between leading and lagging strands, and the degree of strand bias, remains an active area of research with some differing results across studies.

### New Histone Deposition

**Key Points**

- Because each daughter duplex needs a full nucleosome complement (roughly half from recycled parental histones, half from newly synthesized histones), new H3-H4 must be synthesized and deposited during S phase to fill the gap.
- **CAF-1 (Chromatin Assembly Factor 1)** is the primary chaperone depositing new H3-H4 tetramers onto nascent DNA, working in association with PCNA at the replication fork.
- Newly synthesized histones typically carry distinct modification patterns compared to parental histones (e.g., new H4 is often acetylated at K5/K12 prior to deposition, marks later removed after deposition), providing a transient molecular signature of newly assembled chromatin.
- H2A-H2B dimers are deposited by separate chaperones (e.g., Nap1, FACT) following H3-H4 tetramer placement, completing the nucleosome core.

### Coordination of Replication and Chromatin Assembly

```mermaid
flowchart TD
    A[Replisome approaches nucleosome] --> B[Chromatin remodelers displace nucleosome]
    B --> C[Parental H3-H4 tetramer captured by MCM2/chaperones]
    C --> D[DNA unwound and replicated]
    D --> E[Parental H3-H4 redeposited on daughter strand]
    D --> F[New H3-H4 synthesized]
    F --> G[CAF-1 deposits new H3-H4 via PCNA]
    E --> H[H2A-H2B dimers added by Nap1/FACT]
    G --> H
    H --> I[Mature nucleosome on daughter strand]
```

### Maintenance of Epigenetic Marks

**Key Points**

- Because parental histones retain their modifications and are redistributed to both daughter strands, existing histone marks (e.g., H3K9me3, H3K27me3) provide a template-like signal that can guide "reader-writer" enzyme complexes to restore the full modification pattern on nearby newly deposited histones.
- For example, HP1 proteins bind H3K9me3 on recycled parental histones and can recruit the methyltransferase SUV39H1, propagating the same mark onto adjacent new histones — a proposed mechanism for epigenetic inheritance of heterochromatin states.
- DNA methylation is maintained through a related but distinct pathway: **DNMT1**, guided by **UHRF1**, recognizes hemimethylated CpG sites on newly replicated DNA (methylated on the parental strand, unmethylated on the new strand) and restores full methylation.
- [Inference] The relative contribution of histone-mark-templated propagation versus other mechanisms (e.g., transcription factor binding, RNA-based signals) to long-term epigenetic stability varies by locus and is not fully resolved.

### DNA Methylation Maintenance

**Mechanism (Step-by-Step)**

1. Semiconservative replication produces daughter duplexes with the parental strand carrying 5-methylcytosine at CpG sites and the newly synthesized strand unmethylated (hemimethylated state).
2. UHRF1 recognizes hemimethylated CpG sites and recruits DNMT1.
3. DNMT1 (a maintenance methyltransferase) adds methyl groups to the newly synthesized strand at positions mirroring the parental pattern.
4. This restores full (symmetric) methylation, propagating the original epigenetic state to both daughter duplexes.

### Nucleosome Spacing and Maturation

**Key Points**

- Immediately after deposition, nucleosomes on newly replicated chromatin are often irregularly spaced.
- ATP-dependent chromatin remodelers (e.g., ISWI/CHD1 family, SMARCAD1) act post-replication to space nucleosomes evenly and restore normal chromatin periodicity.
- Maturation of chromatin structure, including full restoration of higher-order compaction, generally lags slightly behind the passage of the fork itself, occurring within a window of time after replication.

### Replication Timing and Chromatin State

**Key Points**

- Chromatin state influences replication timing: euchromatin (transcriptionally active, less compact) tends to replicate early in S phase, while heterochromatin (condensed, transcriptionally silent) tends to replicate late.
- Replication timing itself correlates with, and may help reinforce, broader nuclear organization (e.g., association with nuclear lamina for late-replicating regions).
- [Inference] Whether replication timing is primarily a cause or a consequence of chromatin state (or a bidirectional relationship) remains debated in the literature.

### Example

During S phase in a mammalian cell, as a replication fork passes through a region marked by H3K27me3 (a repressive mark associated with facultative heterochromatin):

1. The fork's chromatin remodelers displace and the MCM2 subunit helps capture the modified parental H3-H4 tetramers.
2. These tetramers are redistributed to both daughter strands.
3. CAF-1 deposits new, unmodified H3-H4 to fill remaining nucleosome positions.
4. Polycomb repressive complex 2 (PRC2), recruited partly via recognition of the retained H3K27me3 mark, methylates nearby new histones, restoring the repressive mark across the region on both daughter chromatids.
5. Meanwhile, DNMT1/UHRF1 restores DNA methylation at nearby hemimethylated CpG sites, reinforcing the silenced state.

### Conclusion

Chromatin replication is a tightly coordinated extension of DNA replication that ensures both genetic and epigenetic information are duplicated together. Nucleosomes are disassembled ahead of the fork, parental histones are recycled and redeposited alongside newly synthesized histones (via CAF-1 and related chaperones), and mark-restoring enzyme systems (histone methyltransferases, DNMT1/UHRF1) propagate epigenetic states to daughter chromatin. This process is essential for maintaining cell identity and genome regulation across cell divisions.

**Related Topics**

- Histone Chaperones (CAF-1, FACT, Nap1) and Their Distinct Roles
- DNA Methylation Maintenance via DNMT1/UHRF1
- Heterochromatin Propagation and the HP1-SUV39H1 Pathway
- Replication Timing and Nuclear Organization
- Polycomb Repressive Complexes and Epigenetic Inheritance
- Post-Replicative Chromatin Maturation and Nucleosome Spacing