## Self-Incompatibility

### Overview

Self-incompatibility (SI) is a genetically controlled physiological mechanism by which hermaphroditic flowering plants recognize and reject self pollen (or pollen from genetically similar individuals), preventing self-fertilization while permitting cross-fertilization with genetically distinct pollen. SI systems operate independently of the mechanical and temporal outcrossing-promotion mechanisms (herkogamy, dichogamy, dioecy) discussed under pollination mechanisms; instead, SI acts as a biochemical recognition checkpoint at the pollen-pistil interface, arresting pollen germination or pollen tube growth when incompatible pollen is detected.

**Key Points**

- SI is controlled predominantly by a single multi-allelic locus, the S-locus, though the molecular basis of recognition differs fundamentally between the two major SI systems
- The two principal classes are gametophytic self-incompatibility (GSI), in which pollen rejection is determined by the pollen's own haploid genotype, and sporophytic self-incompatibility (SSI), in which rejection is determined by the diploid genotype of the pollen-producing parent plant, expressed in the pollen coat
- SI is estimated to occur in a substantial proportion of angiosperm species and represents one of the most important mechanisms maintaining outcrossing and genetic diversity in flowering plant populations [Inference: precise incidence estimates vary by survey methodology and taxonomic sampling]

### The S-Locus Concept

The S-locus is a genomic region containing tightly linked genes encoding both a pistil-expressed recognition/rejection determinant and a pollen-expressed recognition determinant. Critically, recombination between these linked genes is strongly suppressed, ensuring that each S-haplotype is inherited as a single functional unit encoding matched pistil and pollen specificities.

$$\text{S-locus} = \{\text{pistil determinant}_i, \text{pollen determinant}_i\}$$

Compatibility or incompatibility is determined by comparing the S-haplotype(s) carried by the pollen against the S-haplotypes expressed in the pistil:

- If the pollen S-haplotype matches (is identical to) an S-haplotype expressed in the pistil → incompatible reaction (pollen rejected)
- If the pollen S-haplotype does not match any pistil-expressed S-haplotype → compatible reaction (pollen accepted, fertilization can proceed)

### Gametophytic Self-Incompatibility (GSI)

In GSI, the compatibility phenotype of an individual pollen grain is determined solely by its own haploid S-genotype (the single S-allele it carries), independent of the diploid genotype of the plant that produced it.

**Molecular system: S-RNase-based GSI (Solanaceae, Rosaceae, Plantaginaceae)**

This is the best-characterized GSI mechanism, involving two counterparts:

1. Pistil determinant — S-RNase: a ribonuclease enzyme secreted into the extracellular matrix of the stylar transmitting tissue, encoded by the S-locus and expressed specifically in pistil tissue
2. Pollen determinant — SLF/SFB (S-locus F-box proteins): F-box proteins expressed in pollen that function as part of an SCF (Skp1-Cullin-F-box) E3 ubiquitin ligase complex

Mechanism: S-RNases enter the growing pollen tube non-specifically (regardless of pollen genotype). In compatible (non-self) pollinations, SLF proteins recognize and ubiquitinate non-self S-RNases, targeting them for proteasomal degradation, allowing normal pollen tube growth. In incompatible (self) pollinations, the pollen's own SLF proteins cannot recognize and degrade the self S-RNase (a "non-self recognition, collaborative" model in which multiple SLF paralogs collectively detoxify all non-self S-RNase variants but not the self variant), so undegraded S-RNase enters the pollen tube cytoplasm, degrades ribosomal and other RNAs, and arrests pollen tube growth partway down the style.

**Molecular system: S-locus receptor-like kinase-independent GSI (Papaveraceae, e.g., poppy)**

A mechanistically distinct GSI system found in *Papaver*:

- Pistil determinant: a small, secreted protein (PrsS) presented on the stigma surface
- Pollen determinant: a plasma membrane receptor (PrpS) on the pollen tube surface
- Mechanism: self-recognition (matching S-haplotype) triggers a rapid signaling cascade in the pollen tube, including a sharp increase in cytosolic $\text{Ca}^{2+}$, actin cytoskeleton depolymerization, and activation of a form of programmed cell death, arresting pollen tube growth within minutes of contact — this system operates via an active self-triggered death signal rather than passive cytotoxin accumulation

### Sporophytic Self-Incompatibility (SSI)

In SSI, the compatibility phenotype of a pollen grain is determined by the diploid S-genotype of its parent sporophyte (both S-alleles the parent carries), not by the pollen's own haploid genotype. This is because the relevant pollen-side recognition protein is synthesized by the diploid tapetum (a nutritive anther tissue) during pollen development and deposited onto the pollen coat/exine surface, rather than being synthesized by the haploid pollen grain itself.

**Molecular system: SRK/SCR (Brassicaceae, e.g., *Brassica*, *Arabidopsis* relatives)**

- Pistil determinant — SRK (S-locus Receptor Kinase): a transmembrane receptor kinase expressed in stigmatic papilla cells
- Pollen determinant — SCR/SP11 (S-locus Cysteine-Rich protein): a small, cysteine-rich peptide deposited on the pollen coat by the tapetum

Mechanism: Upon pollen contact with the stigma surface, SCR peptide (if matching an SRK allele expressed in the stigma) binds and activates the corresponding SRK receptor, triggering a phosphorylation-based signaling cascade that inhibits pollen hydration and germination at the stigma surface itself, before pollen tube penetration occurs. Because both S-alleles of the diploid pollen parent are represented on the surface of every pollen grain it produces (due to tapetal, sporophytic gene expression), any pollen grain from a plant sharing either S-allele with the stigma-bearing plant is rejected — including pollen carrying an S-allele the individual pollen grain itself did not inherit.

**Dominance interactions in SSI**

Because SSI operates on diploid genotypes, dominance relationships between S-alleles determine phenotypic outcomes in heterozygotes:

- Codominant expression: both S-alleles are expressed and functional in both pollen and stigma
- Dominant/recessive relationships: certain S-alleles are transcriptionally or epigenetically dominant over others (documented mechanisms include small RNA-mediated silencing of recessive SCR alleles in *Brassica*), altering the effective pollen phenotype independent of strict genotype

### Comparative Summary

| Feature | Gametophytic SI (GSI) | Sporophytic SI (SSI) |
| --- | --- | --- |
| Determining genotype | Haploid pollen genotype | Diploid parent (sporophyte) genotype |
| Site of pollen rejection | Within the style (pollen tube growth arrest) | At the stigma surface (germination/hydration inhibition) |
| Representative families | Solanaceae, Rosaceae, Plantaginaceae (S-RNase); Papaveraceae (PrsS/PrpS) | Brassicaceae |
| Key pollen determinant | SLF/SFB (F-box) or PrpS (receptor) | SCR/SP11 (tapetum-derived peptide) |
| Key pistil determinant | S-RNase or PrsS | SRK (receptor kinase) |
| Dominance relationships | Generally absent (each haploid allele acts independently) | Common (allelic dominance hierarchies documented) |

```mermaid
flowchart TD
    A[Pollen lands on stigma - svg_diagram] --> B{SI System Type}
    B -->|GSI: S-RNase system| C[Pollen tube grows into style]
    C --> D{Pollen S-allele matches pistil S-RNase?}
    D -->|Yes: self| E[S-RNase degrades pollen RNA - tube arrest]
    D -->|No: non-self| F[SLF degrades S-RNase - tube grows normally]
    B -->|SSI: SRK/SCR system| G{Pollen coat SCR matches stigma SRK?}
    G -->|Yes: self| H[Signaling cascade - germination blocked at stigma]
    G -->|No: non-self| I[No signaling - normal germination]
```

### Breakdown of Self-Incompatibility

SI systems are evolutionarily labile and have transitioned to self-compatibility (SC) repeatedly across angiosperm lineages, a pattern often summarized by "Stebbins' rule" (the observation that self-compatible lineages tend to be evolutionarily derived from self-incompatible ancestors far more often than the reverse).

Common molecular routes to SC breakdown include:

- Loss-of-function mutations or deletions in S-RNase or SLF genes
- Loss-of-function mutations in SRK or SCR genes
- Whole-genome or S-locus-specific duplication events that disrupt the tightly linked pistil/pollen determinant pairing
- Polyploidization, which can mask GSI recognition in some systems, since a pollen grain in an autotetraploid may carry two different S-alleles simultaneously, sufficient to trigger the "non-self" detoxification response even in an otherwise self genotype [Inference: this polyploidy-mediated SC breakdown mechanism is well documented in several S-RNase systems, though its generality across all GSI-bearing polyploid taxa is not universally established]

The transition to selfing is frequently associated with a suite of correlated floral trait changes — the "selfing syndrome" — including reduced flower size, reduced pigmentation, reduced scent, and reduced pollen:ovule ratio, reflecting relaxed selection on pollinator-attraction traits once reproductive assurance via selfing is available.

### Agricultural and Breeding Relevance

- SI systems are of direct practical importance in crop breeding, since SI in a target crop enables efficient production of hybrid seed (by intercrossing two SI lines) without requiring labor-intensive manual emasculation, but simultaneously complicates the maintenance of pure inbred parental lines
- In self-compatible crops bred for high uniformity, engineered or naturally occurring self-incompatibility loci have been exploited (e.g., in some *Brassica* vegetable crop hybrid seed production systems) to enforce cross-pollination during commercial hybrid seed production
- Conversely, breeding for self-compatibility is a deliberate objective in some tree fruit and nut crops (e.g., certain almond and sweet cherry cultivars) to reduce dependency on cross-pollinizer trees and managed pollinator services

**Related Topics**

- Pollination Mechanisms and Outcrossing Promotion (Dichogamy, Herkogamy, Heterostyly)
- Pollen Tube Growth and Guidance
- Double Fertilization
- Inbreeding Depression and Genetic Load
- Hybrid Seed Production Systems in Plant Breeding
- Molecular Evolution of Multi-Allelic Recognition Loci