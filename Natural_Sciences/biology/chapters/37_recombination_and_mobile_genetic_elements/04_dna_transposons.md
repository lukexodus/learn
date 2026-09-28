## DNA Transposons


### Overview

**Key Points**

- DNA transposons are mobile genetic elements that move within a genome as DNA, in contrast to retrotransposons, which move via an RNA intermediate.
- Movement is catalyzed by a self-encoded (or trans-supplied) **transposase** enzyme that recognizes specific terminal sequences on the element.
- DNA transposons are classified by mechanism into **cut-and-paste (non-replicative)** and **replicative** transposons, and further by structure into autonomous elements (encoding functional transposase) and non-autonomous elements (defective, mobilized in trans by an autonomous partner's transposase).

### General Structural Features

- **Terminal Inverted Repeats (TIRs)**: short (often 9–40 bp) inverted repeat sequences at each end of the element, required for transposase binding and excision.
- **Transposase gene**: encodes the catalytic enzyme; in autonomous elements this is flanked by the TIRs.
- **Target Site Duplication (TSD)**: a short direct repeat of host sequence flanking the inserted element, generated because transposase makes staggered cuts at the target site; TSD length is characteristic of a given transposon family (e.g., 5 bp for Tn5, 9 bp for Tc1/mariner elements) and is strong diagnostic evidence of a past or present insertion.
- **Non-autonomous derivatives** (e.g., MITEs — Miniature Inverted-repeat Transposable Elements) retain TIRs but lack a functional transposase gene; they are mobilized only when an autonomous relative's transposase acts in trans.

```mermaid
graph LR
    A[5' TSD] --- B[TIR-left]
    B --- C[Transposase ORF]
    C --- D[TIR-right]
    D --- E[3' TSD]
    style B fill:#f9d,stroke:#333
    style D fill:#f9d,stroke:#333
```

### Mechanistic Classes

#### Cut-and-Paste (Conservative) Transposition

The element is physically excised from the donor site and reinserted at a new target site, most commonly via a **DDE transposase**.

1. **Synapsis**: transposase monomers bind each TIR and pair to form a synaptic complex bringing both transposon ends together.
2. **Excision**: transposase catalyzes hydrolysis of the phosphodiester backbone at both ends, using a coordinated pair (or triad) of **Asp/Asp/Glu (DDE)** acidic residues that chelate divalent metal ions (Mg²⁺) to activate a water nucleophile — mechanistically related to RNase H-fold catalysis. Some families produce blunt ends (e.g., Tn5), others staggered/hairpin ends (e.g., Tc1/mariner "hairpin" intermediates on the flanking donor DNA).
3. **Target capture**: the transposase-DNA complex (transpososome) binds a new target site.
4. **Strand transfer**: the 3′-OH ends of the transposon attack the target DNA backbone in a direct **transesterification** reaction, staggered by a fixed number of base pairs characteristic of the element, covalently joining transposon ends to target DNA.
5. **Gap repair**: host DNA polymerase and ligase fill in the single-stranded gaps left by the staggered cut, generating the **target site duplication (TSD)** flanking the new insertion.
6. The donor site is left with a double-strand break, which is repaired by host **non-homologous end joining (NHEJ)** or homologous recombination (using a sister chromatid), often leaving a characteristic "footprint" (a few bp of transposon sequence) or, if unrepaired, a deletion.

$$\text{Donor site (with element)} \xrightarrow{\text{excision}} \text{Donor site (DSB)} + \text{Transposon-transposase complex} \xrightarrow{\text{strand transfer}} \text{New insertion site (with TSD)}$$

Examples: **Tn5**, **Tn10**, **Tc1/mariner superfamily** (highly conserved across eukaryotes, basis of engineered *Sleeping Beauty* and *piggyBac*-adjacent systems — note piggyBac itself uses a distinct TTAA-specific mechanism), bacterial insertion sequences (**IS elements**, e.g., IS10, IS50).

#### Replicative Transposition

The element is **copied** during transposition, so a new copy appears at the target site while the original remains at the donor site, producing a **cointegrate** intermediate (fusion of donor and target replicons, each with one copy of the transposon flanking the fusion junction).

1. Transposase nicks only one strand at each end of the transposon (rather than fully excising it).
2. The free 3′-OH ends attack the target DNA, but the donor backbone remains attached, generating a branched intermediate.
3. Host replication machinery replicates through the element, using the transposon ends as primers, duplicating the transposon and fusing donor and target molecules into a single **cointegrate**.
4. A site-specific **resolvase** (encoded by the transposon, e.g., **TnpR** in Tn3) acts at an internal **res** site to resolve the cointegrate via site-specific recombination, yielding two separate replicons, each carrying one copy of the transposon.

Example: **Tn3 family** (bacterial); this mechanism directly couples transposition to the site-specific recombination machinery discussed for resolvases.

```mermaid
flowchart TD
    A[Donor replicon with transposon] -->|single-strand nicks at ends| B[Strand transfer to target]
    B --> C[Cointegrate: donor+target fused, 2 transposon copies]
    C -->|resolvase acts at res site| D[Donor replicon + 1 copy]
    C -->|resolvase acts at res site| E[Target replicon + 1 copy]
```

#### Other Notable Mechanisms

- **Rolling-circle (Helitron) transposons**: use a **Rep/Helicase (HUH)** protein rather than a DDE transposase, replicate via a rolling-circle mechanism without generating TSDs, and often capture host gene fragments; found widely in plant and some animal genomes.
- **piggyBac elements**: cut-and-paste but excise precisely (leaving no footprint) at **TTAA** target sites, a property exploited heavily in genome engineering because excision restores the exact pre-insertion sequence.

### Regulation and Host Control

`[Inference]` Because unrestrained transposition is mutagenic, both transposon-encoded and host mechanisms typically limit transposition frequency; the specific regulatory balance varies considerably by element and host and should not be generalized without checking the specific system.

- **Transposase autoregulation**: many elements (e.g., Tn5) produce transposase inefficiently (weak promoters, overlapping reading frames, suboptimal codon usage) and are subject to **overproduction inhibition**, where high transposase concentrations promote non-productive multimerization.
- **Target immunity**: some transposons (e.g., Tn7, Mu) prevent reinsertion into a molecule that already carries a copy, mediated by transposase interactions with proteins bound near existing insertions.
- **Host silencing**: eukaryotic hosts commonly silence DNA transposons via **DNA methylation**, **heterochromatin formation**, and small RNA pathways (piRNAs in animal germlines), restricting their activity primarily to certain developmental windows or cell types.
- **Dosage/copy-number control**: non-autonomous elements can competitively titrate transposase away from autonomous copies, indirectly suppressing transposition.

### Biological and Evolutionary Significance

- **Insertional mutagenesis**: insertion into or near a gene can disrupt coding sequence, alter splicing, or introduce/remove regulatory elements; this is the classical basis for **transposon mutagenesis** screens.
- **Genome rearrangements**: recombination between multiple copies of the same transposon family (via homologous recombination, since related elements share sequence) can cause deletions, inversions, duplications, and translocations.
- **Horizontal gene transfer of antibiotic resistance**: bacterial transposons (e.g., Tn5, Tn10, Tn3 family) frequently carry antibiotic resistance genes and mobilize them between plasmids and chromosomes, a major driver of resistance gene dissemination; **composite transposons** consist of a resistance gene flanked by two IS elements that together mobilize the intervening DNA as a unit.
- **Genome evolution/exaptation**: transposon-derived sequences have been repeatedly co-opted ("domesticated") for host function — the **RAG1/RAG2 V(D)J recombinase** of the vertebrate adaptive immune system is derived from an ancient DNA transposase (Transib superfamily), and the **piggyBac-derived (PGBD5)** gene persists in vertebrate genomes.

### Comparative Summary

| Feature | Cut-and-Paste | Replicative | Rolling-Circle (Helitron) |
| --- | --- | --- | --- |
| Catalytic enzyme | DDE transposase | DDE transposase + resolvase | Rep/HUH protein |
| Donor copy after event | Lost (unless repaired from sister) | Retained | Retained |
| Net copy number change | None (per event) | +1 | +1 |
| Intermediate | Excised transposon-transposase complex | Cointegrate | Single-stranded rolling-circle intermediate |
| TSD generated | Yes (element-specific length) | Yes | No |
| Examples | Tn5, Tn10, Tc1/mariner, piggyBac | Tn3 family | Helitrons |

### Example: Tn5 Insertion Cycle

**Example**

1. Tn5 transposase binds the 19 bp outside end (OE) sequences at each terminus.
2. Two transposase monomers synapse, forming a stable **synaptic complex** with both transposon ends.
3. Blunt-end double-strand cleavage releases the transposon from flanking donor DNA.
4. The transpososome captures a target DNA site with minimal sequence specificity (near-random targeting, a property exploited in **Tn5-based sequencing library preparation, "tagmentation"**, where a hyperactive Tn5 mutant loaded with sequencing adapters fragments and tags DNA simultaneously).
5. Staggered strand transfer (9 bp stagger for Tn5) into the target generates single-stranded gaps.
6. Host repair machinery fills the gaps, producing a **9 bp target site duplication** flanking the new Tn5 insertion.

### Related Topics

- DDE transposase superfamily structure and catalytic mechanism (RNase H fold)
- Retrotransposons (LTR and non-LTR) and reverse-transcription-based mobility
- Tn5 tagmentation and its use in next-generation sequencing library prep (ATAC-seq)
- piggyBac and Sleeping Beauty transposon systems in genome engineering
- Composite transposons and antibiotic resistance gene spread
- V(D)J recombination and RAG1/RAG2 as domesticated transposases
- Host defense against transposons: piRNA pathway and transposon silencing