## Epigenetic Reprogramming in Development


### Overview

Epigenetic reprogramming refers to the large-scale, genome-wide erasure and re-establishment of epigenetic marks — primarily DNA methylation, but also histone modifications and chromatin accessibility states — that occurs at defined windows during mammalian development. The two major reprogramming waves occur during **primordial germ cell (PGC) development** and during **preimplantation (early embryonic) development**, resetting epigenetic information between generations and establishing totipotency/pluripotency.

### Why Reprogramming Is Necessary

**Key Points**

- Gametes (sperm and egg) carry differentiated, lineage-specific epigenetic marks accumulated during their own development.
- For the resulting zygote to generate a totipotent embryo capable of forming all cell lineages, most of these parental epigenetic marks must be erased and appropriately reset.
- Reprogramming also resets aberrant epigenetic marks that may have accumulated due to environmental exposures or age in the parental germline, though this erasure is not entirely complete (see "Escapees" below), providing one proposed route for limited transgenerational epigenetic inheritance. [Established phenomenon in mammals; extent and mechanisms of incomplete erasure remain an active research area]

### Wave 1: Reprogramming in Primordial Germ Cells (PGCs)

**Key Points**

- PGCs are specified early in embryonic development (around gastrulation in mice) and subsequently migrate to the developing gonads.
- During and after migration, PGCs undergo the most extensive DNA demethylation observed in the mammalian life cycle, reducing genome-wide methylation to very low levels, among the lowest of any known cell state.

**Mechanism:**

- Demethylation proceeds through both **passive** (replication-dependent dilution, due to loss/exclusion of the maintenance methyltransferase **DNMT1** and its cofactor **UHRF1** from chromatin) and **active** mechanisms.
- Active demethylation involves the **TET (Ten-Eleven Translocation) enzyme family** (TET1, TET2), which oxidize 5-methylcytosine (5mC) stepwise to **5-hydroxymethylcytosine (5hmC)**, **5-formylcytosine (5fC)**, and **5-carboxylcytosine (5caC)**; 5fC and 5caC can subsequently be excised by **thymine DNA glycosylase (TDG)** and repaired via the base excision repair (BER) pathway, ultimately restoring unmethylated cytosine.

**Genomic imprint erasure:**

- Critically, this wave erases **genomic imprints** — parent-of-origin-specific DNA methylation marks established in the previous generation — allowing new, sex-specific imprints to be established later during gametogenesis (paternal imprints in developing sperm, maternal imprints during oocyte growth), appropriate to the sex of the individual carrying the PGCs.

$$5mC \xrightarrow{\text{TET1/TET2}} 5hmC \rightarrow 5fC \rightarrow 5caC \xrightarrow{\text{TDG + BER}} \text{unmethylated C}$$

### Wave 2: Reprogramming in the Preimplantation Embryo

**Key Points**

- Following fertilization, the zygote undergoes a second, distinct wave of genome-wide DNA demethylation, occurring over the first several cell divisions leading up to blastocyst formation.
- This wave is notable for its **asymmetry** between parental genomes:
  - The **paternal genome** (contributed by sperm, which is highly methylated and packaged largely with protamines rather than histones) undergoes rapid, active TET3-mediated oxidation of 5mC shortly after fertilization, occurring within the zygote before the first cell division.
  - The **maternal genome** (contributed by the oocyte) undergoes predominantly **passive demethylation**, diluted out over successive replication cycles due to exclusion of DNMT1 from the nucleus during most preimplantation cleavage divisions (DNMT1 is retained largely in the cytoplasm, with only a specific oocyte-derived isoform, DNMT1o, active at a limited stage).
- This differential timing and mechanism reflects distinct chromatin packaging and maternal/paternal epigenetic asymmetry established during gametogenesis.

**Protection of imprinted loci:**

- **Genomic imprints** established during gametogenesis (in the previous PGC-to-gamete transition) must be specifically protected from this global preimplantation demethylation wave, since erasure at this stage (rather than only in PGCs) would disrupt parent-of-origin-specific gene expression.
- Protection is mediated by factors including **DPPA3 (Stella/PGC7)**, which binds methylated histone H3K9me2 at imprinted loci and other protected regions, shielding them from TET3-mediated oxidation.
- **ZFP57**, together with its cofactor **KAP1/TRIM28**, maintains DNA methylation specifically at imprinting control regions by recruiting DNA methyltransferase and heterochromatin-associated machinery, reinforcing protection through the reprogramming window.

### Diagram: Two Waves of Epigenetic Reprogramming

```mermaid
flowchart TD
    A[Fertilized zygote:
highly methylated parental genomes] -->|"Paternal: rapid TET3-mediated active demethylation"| B[Paternal pronucleus demethylated]
    A -->|"Maternal: passive, replication-dependent dilution"| C[Maternal genome gradually demethylated]
    B --> D[Preimplantation embryo: genome-wide low methylation]
    C --> D
    D -->|De novo methylation by DNMT3A/DNMT3B post-implantation| E[Lineage-specific methylation re-established]
    E --> F[Primordial germ cells specified]
    F -->|"TET1/TET2-mediated demethylation, imprint erasure"| G[PGCs: most extensive demethylation, imprints erased]
    G -->|"Sex-specific de novo methylation during gametogenesis"| H[New sperm-specific or egg-specific imprints established]
    H --> A2[Next generation zygote]
```

### Re-establishment of Methylation Post-Implantation

**Key Points**

- Following the preimplantation demethylation trough (reaching a minimum around the blastocyst stage), **de novo DNA methylation**, primarily by **DNMT3A and DNMT3B** (aided by the catalytically inactive cofactor **DNMT3L**, particularly important during gametogenesis), re-establishes methylation patterns beginning around implantation.
- This re-methylation is lineage-specific, contributing to establishment of distinct epigenetic identities as cells differentiate into the three germ layers and subsequent specialized lineages.
- **DNMT1**, together with **UHRF1**, subsequently maintains these newly established methylation patterns through DNA replication in all somatic lineages via its preference for hemimethylated CpG dinucleotides.

### "Escapee" Loci: Incomplete Reprogramming

**Key Points**

- Not all genomic regions undergo complete demethylation during either reprogramming wave; certain sequences, notably some classes of **transposable elements** (e.g., certain LINE-1 and endogenous retrovirus subfamilies) and a subset of other loci, retain partial methylation through the reprogramming windows.
- Retained methylation at transposable elements is thought to contribute to ongoing genome defense, limiting potentially deleterious transposon reactivation during the otherwise globally hypomethylated reprogramming window. [Established functional rationale; comprehensive cataloguing of all escapee loci and their individual functional significance remains incomplete — Inference regarding full generality]
- Incomplete erasure at a small number of loci has also been proposed as a potential (though still debated and likely limited in extent, in mammals) mechanism for transgenerational epigenetic inheritance of certain environmentally induced or metabolically influenced phenotypes. [Speculation/actively debated regarding extent and mechanisms in mammals; better established in some non-mammalian model systems]

### Relationship to Pluripotency and Reprogramming Technologies

**Key Points**

- The natural epigenetic reprogramming that occurs in early embryos is mechanistically and conceptually related to (though not identical to) artificial reprogramming used to generate **induced pluripotent stem cells (iPSCs)**, in which somatic cells are reprogrammed to a pluripotent state via forced expression of transcription factors (the "Yamanaka factors": OCT4, SOX2, KLF4, MYC).
- iPSC reprogramming also involves substantial DNA demethylation and chromatin remodeling, and TET enzymes have been implicated in efficient somatic cell reprogramming, though the process is generally considered less complete/efficient at fully erasing somatic epigenetic memory compared to natural germline/embryonic reprogramming, sometimes leaving residual "epigenetic memory" of the donor cell type. [Established general finding; degree of residual memory varies by reprogramming protocol and assay used]

### Comparison Table: PGC vs. Preimplantation Reprogramming

| Feature | PGC Reprogramming | Preimplantation Reprogramming |
| --- | --- | --- |
| Timing | During/after PGC migration to gonads | Fertilization through blastocyst stage |
| Extent of demethylation | Most extensive in the life cycle | Substantial, but generally less extreme than PGCs |
| Parental symmetry | Both genomes reprogrammed together (single genome, post-specification) | Asymmetric: paternal (active/TET3) vs. maternal (passive) |
| Imprints | Erased | Protected (must be preserved) |
| Key protective/active factors | TET1/TET2, TDG/BER | TET3 (paternal), DPPA3/Stella, ZFP57-KAP1 (imprint protection) |

### Example: Predicting the Consequence of DPPA3/Stella Loss

**Example**

A Dppa3 (Stella)-null mouse zygote is generated, and methylation status of the paternal genome and of maternally imprinted loci is assessed shortly after fertilization.

**Expected outcomes:**

- Loss of DPPA3 would be expected to reduce protection of normally shielded loci (including certain imprinted regions and maternal genome regions that DPPA3 also helps protect) from TET3-mediated active demethylation.
- This would likely result in aberrant, excessive demethylation at loci that should have remained protected, including potential erosion of maternal genomic imprints.
- [Inference] The functional consequence would likely include developmental abnormalities or embryonic lethality, consistent with reported phenotypes of Dppa3-null embryos, though exact severity and specific affected loci would need direct experimental confirmation via genome-wide methylation profiling (e.g., whole-genome bisulfite sequencing) of mutant versus wild-type embryos.

### Next Steps

- **Related Topics**:
  - TET enzyme family and the oxidative DNA demethylation pathway
  - Genomic imprinting and imprinting control regions
  - DNMT3A/DNMT3B/DNMT3L de novo methylation machinery
  - Transposable element silencing and genome defense mechanisms
  - Induced pluripotent stem cell (iPSC) reprogramming and epigenetic memory
  - Transgenerational epigenetic inheritance: evidence and mechanisms across species