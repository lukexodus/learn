## Gene Conversion


### Overview

**Key Points**

- Gene conversion is a non-reciprocal transfer of genetic information from one DNA sequence (the "donor") to a homologous or highly similar sequence (the "recipient"/"acceptor"), such that the recipient sequence is altered to resemble the donor while the donor itself remains unchanged.
- It arises as a mechanistic byproduct of **homologous recombination**, specifically during the resolution of heteroduplex DNA intermediates (mismatch repair of heteroduplex DNA, and/or DSB-repair synthesis using a homologous template), rather than being a distinct standalone enzymatic pathway.
- Gene conversion is distinguished from **crossing over** (reciprocal exchange of flanking markers) by its non-reciprocal outcome, though the two frequently occur together as part of the same recombination event (crossover-associated gene conversion) or independently (non-crossover gene conversion).

### Mechanistic Basis

Gene conversion emerges from the double-strand break repair (DSBR) and synthesis-dependent strand annealing (SDSA) pathways of homologous recombination.

1. **Initiation**: a double-strand break (or, in meiosis, a programmed **Spo11**-induced DSB) is resected to generate 3′ single-stranded DNA overhangs.
2. **Strand invasion**: a resected 3′ end, coated by **RecA/RAD51**-family recombinases, invades a homologous duplex (the donor), displacing one strand and forming a **displacement loop (D-loop)**.
3. **Heteroduplex formation**: within the region of strand invasion, base-pairing occurs between DNA strands originating from two different (non-identical, if the sequences carry allelic differences) parental molecules, creating **heteroduplex DNA** containing mismatched base pairs at any position where the donor and recipient sequences originally differed.
4. **Resolution — two convergent routes to gene conversion**:
   - **Heteroduplex mismatch repair**: cellular **mismatch repair (MMR)** machinery recognizes and corrects mismatches within the heteroduplex region, using one strand as the template to "correct" the other; whichever strand is used as the repair template determines the direction of information transfer (donor-to-recipient), producing gene conversion at that position.
   - **New DNA synthesis (repair synthesis)**: in DSB repair, the invading 3′ end is extended by DNA polymerase using the donor as template, synthesizing new DNA sequence copied from the donor; when this synthesized tract is later incorporated into the repaired recipient molecule, it converts the recipient sequence to match the donor over that stretch, independent of any pre-existing mismatch.
5. **Outcome resolution**: depending on how the resulting Holliday junction(s) or D-loop intermediate are resolved/dissolved, the event can result in a **crossover** (flanking markers exchanged) or **non-crossover** (flanking markers unchanged) product; gene conversion — a locally converted tract — can accompany either outcome.

$$\text{Heteroduplex (donor/recipient mismatch)} \xrightarrow{\text{MMR or repair synthesis}} \text{Both strands match donor sequence at converted tract}$$

```mermaid
sequenceDiagram
    participant D as Donor duplex
    participant R as Recipient (resected, invading strand)
    R->>D: 3' strand invasion, D-loop formation
    D->>R: Heteroduplex DNA formed (donor/recipient strands paired)
    Note over D,R: Mismatch repair or repair synthesis copies donor info
    R->>R: Recipient sequence converted to match donor
    Note over D: Donor sequence unchanged
```

### Gene Conversion Tract Properties

- **Tract length**: typically ranges from tens of base pairs to a few kilobases, reflecting the length of heteroduplex DNA formed or the extent of repair synthesis; tract length distributions are characteristic of a given organism and recombination pathway.
- **Polarity**: conversion frequency often correlates with proximity to the initiating DSB or recombination hotspot, decreasing with distance — a pattern used experimentally to map recombination initiation sites.
- **Directionality bias**: in some systems, gene conversion is not perfectly symmetric; biased mismatch repair (favoring correction toward one strand, e.g., due to GC-biased mismatch repair in some organisms) can skew conversion outcomes at the sequence level, contributing to phenomena such as **GC-biased gene conversion (gBGC)** observed in genome-wide sequence composition analyses in many eukaryotes.

### Meiotic Gene Conversion and Genetic Mapping

- Gene conversion was **first identified genetically** in fungi (e.g., *Neurospora*, *Saccharomyces cerevisiae*) through analysis of **tetrads** (the four haploid meiotic products from a single meiosis, retained together in an ascus), where a cross between two alleles (e.g., A and a) is expected to segregate 2:2, but occasionally yields anomalous ratios such as 3:1 or 1:3 — direct genetic evidence that one allele's sequence information was locally copied onto the other chromatid rather than segregating independently.
- **Post-meiotic segregation (PMS)**, observed as a further anomaly (e.g., a sectored colony from a single spore), reflects heteroduplex DNA that persisted unrepaired through the first post-meiotic mitotic division, with the two daughter cells then inheriting different (unconverted vs. converted) strands.
- These classical tetrad analyses were historically foundational in establishing the **heteroduplex/mismatch-repair model** of recombination well before the DSBR model was formalized biochemically.

`[Inference]` The relative contribction of heteroduplex mismatch repair versus repair synthesis to gene conversion tract formation likely varies by organism, locus, and recombination pathway (meiotic vs. mitotic, DSBR vs. SDSA), so the balance should not be generalized as fixed across all systems without checking the specific experimental context.

### Concerted Evolution of Multigene Families

- Recurrent gene conversion between paralogous (duplicated) gene copies within a genome — often arrayed in tandem, which favors unequal but homologous pairing — homogenizes sequence variation between the copies over evolutionary time, a phenomenon termed **concerted evolution**.
- This explains why members of certain multigene families (e.g., **rRNA gene clusters**, **histone gene clusters**, and portions of the **major histocompatibility complex (MHC)/HLA** region) can show greater sequence similarity to each other *within* a species than corresponding orthologous copies show *between* related species — a pattern gene conversion accounts for more parsimoniously than would independent, copy-specific mutation and selection alone.
- Gene conversion between paralogs also plays a role in **antigenic variation** in certain pathogens (e.g., *Trypanosoma brucei* variant surface glycoprotein gene switching, *Neisseria* pilin antigenic variation), where sequence segments are copied from a repertoire of silent donor cassettes into an actively expressed locus, generating surface-antigen diversity to evade host immunity — mechanistically a specialized, biologically programmed application of gene conversion.

### Distinguishing Gene Conversion from Related Processes

| Feature | Gene Conversion | Reciprocal Crossing Over | Site-Specific Recombination |
| --- | --- | --- | --- |
| Information transfer | Non-reciprocal (donor unchanged) | Reciprocal (exchange of flanking markers) | Non-reciprocal or reciprocal depending on system |
| Sequence requirement | Extensive homology | Extensive homology | Short specific recognition sequences |
| Enzymology | RecA/RAD51, MMR machinery, DNA polymerases | Same homologous recombination machinery | Dedicated tyrosine/serine recombinases |
| Typical outcome | Local sequence homogenization | Reassortment of linked alleles | Integration, excision, inversion, resolution |

### Detection and Genomic Evidence

**Example**

- In population and comparative genomics, gene conversion tracts are inferred from patterns of **sequence identity interruptions**: a short stretch where a paralog or allele unexpectedly matches a different reference sequence more closely than its immediate flanking regions match, producing a locally discordant phylogenetic signal ("phylogenetic incongruence") indicative of a converted tract rather than descent by simple vertical inheritance and point mutation.
- Genome-wide association and comparative genomic studies use such signatures to estimate gene conversion rates and identify **conversion hotspots**, often overlapping with recombination hotspots identified independently through crossover mapping.

### Related Topics

- Homologous recombination and the double-strand break repair (DSBR) model
- Synthesis-dependent strand annealing (SDSA) pathway
- Mismatch repair (MMR) machinery and heteroduplex correction
- Meiotic recombination, Spo11, and crossover/non-crossover pathway choice
- Concerted evolution and multigene family homogenization
- Antigenic variation via gene conversion in pathogens (trypanosomes, Neisseria)
- GC-biased gene conversion and its effect on genome base composition