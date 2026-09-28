## Alternative Splicing


### Overview

Alternative splicing is the regulated process by which a single pre-mRNA is spliced in more than one way, producing multiple distinct mature mRNA isoforms — and often distinct protein products — from the same gene. It is a major mechanism for expanding proteomic and regulatory complexity beyond what is encoded by gene number alone, and is estimated to affect the large majority of human multi-exon genes.

### Major Patterns of Alternative Splicing

**Key Points**

1. **Exon skipping (cassette exon)**
   - An internal exon is included in some transcripts and excluded ("skipped") in others.
   - The most common alternative splicing event in mammalian genomes.
2. **Mutually exclusive exons**
   - Two (or more) exons are arranged such that exactly one is retained in the mature mRNA, never both together and never neither.
   - Classic example: the *Drosophila* Dscam gene, which can generate tens of thousands of mRNA isoforms through combinations of mutually exclusive exon clusters.
3. **Alternative 5' splice site (donor site) selection**
   - Two or more competing 5' splice sites are used within the same intron, changing the 3' boundary of the upstream exon.
4. **Alternative 3' splice site (acceptor site) selection**
   - Two or more competing 3' splice sites are used, changing the 5' boundary of the downstream exon.
5. **Intron retention**
   - An intron is retained in the mature mRNA rather than being spliced out.
   - More common in plants and fungi as a proportion of alternative splicing events, but also functionally important in mammals, where it can introduce premature termination codons or regulatory elements.
6. **Alternative promoters and alternative polyadenylation** (often considered alongside alternative splicing as part of overall transcript diversification, though mechanistically distinct)
   - Alternative transcription start sites or 3' end processing sites change the first or last exon, respectively.

### Diagram: Core Alternative Splicing Patterns

```mermaid
flowchart TD
    A[Pre-mRNA: Exon1 - Exon2 - Exon3] --> B["Exon Skipping:
Exon1-Exon3 (Exon2 excluded)"]
    A --> C["Exon Inclusion:
Exon1-Exon2-Exon3"]
    D[Pre-mRNA with alternative 5'SS] --> E["Shorter Exon1 - Exon2"]
    D --> F["Extended Exon1 - Exon2"]
    G[Pre-mRNA with retained intron] --> H["Exon1-Intron-Exon2 (retained)"]
    G --> I["Exon1-Exon2 (spliced normally)"]
```

### cis-Regulatory Elements Controlling Splice Site Choice

**Key Points**

- **Exonic Splicing Enhancers (ESEs)**: sequences within exons that promote inclusion of that exon, typically bound by **SR proteins** (serine/arginine-rich splicing factors).
- **Exonic Splicing Silencers (ESSs)**: sequences within exons that repress exon inclusion, often bound by **hnRNPs** (heterogeneous nuclear ribonucleoproteins).
- **Intronic Splicing Enhancers (ISEs)** and **Intronic Splicing Silencers (ISSs)**: analogous elements located in intronic sequence, similarly modulated by SR proteins, hnRNPs, and other RNA-binding proteins.
- Splice site strength itself (how closely a given 5'SS, 3'SS, or branch point matches the consensus sequence) also biases which sites are preferentially recognized by the spliceosome under competition.

### trans-Acting Regulatory Factors

**Key Points**

**SR proteins** (e.g., SRSF1, SRSF2)

- Generally promote exon inclusion/exon definition.
- Contain RNA-recognition motifs (RRMs) that bind ESEs, plus an RS domain (rich in arginine-serine dipeptides) that recruits core spliceosomal components (e.g., U1 snRNP to the 5' splice site, U2AF to the 3' splice site).

**hnRNPs** (e.g., hnRNP A1, PTB/hnRNP I)

- Generally promote exon exclusion, often by binding silencer elements and sterically blocking spliceosome assembly or by looping out the intervening exon.

**Tissue-specific and developmentally regulated splicing factors**

- **NOVA proteins**: regulate neuron-specific splicing events.
- **PTB/nPTB (PTBP1/PTBP2)**: PTBP1 represses neuronal exons in non-neuronal cells; its downregulation during neuronal differentiation (partly via PTBP2 and specific miRNAs, e.g., miR-124) permits a neuron-specific splicing program.
- **MBNL and CELF family proteins**: important in muscle and heart-specific splicing regulation; dysregulation of MBNL (through sequestration by expanded CUG repeats) is central to the pathology of myotonic dystrophy.
- Concentration gradients, combinatorial binding, and relative positioning of multiple regulatory factors (rather than any single factor acting alone) generally determine the final splicing outcome at a given exon. [Behavior may vary substantially by cell type, developmental stage, and specific gene/exon context]

### The "Splicing Code" Concept

**Key Points**

- The **splicing code** refers to the combinatorial set of rules by which cis-elements and trans-acting factor concentrations, together with additional inputs (Pol II elongation rate, RNA secondary structure, chromatin state), determine the splicing outcome for any given exon in any given cellular context.
- Computational/machine-learning models trained on large-scale RNA-seq and CLIP-seq (crosslinking immunoprecipitation) datasets attempt to predict splicing outcomes from sequence features; these models have improved substantially with deep learning approaches but prediction accuracy still varies by exon type and cellular context. [Inference/ongoing area of active research]

### Coupling to Transcription

**Key Points**

- Splicing occurs co-transcriptionally in most cases, and the **rate of Pol II elongation** influences splice site choice.
- Slower Pol II elongation (e.g., due to a Pol II mutant with reduced elongation rate, or DNA sequence/chromatin features that cause pausing) generally favors inclusion of weak upstream exons by giving the spliceosome more time to engage that exon's splice sites before competing downstream sites are transcribed — the **"kinetic coupling"** model.
- Chromatin marks (e.g., certain histone modifications) and nucleosome positioning over exons have also been implicated in modulating local Pol II elongation rate and splicing outcomes, linking chromatin structure to alternative splicing decisions.

### Functional Consequences of Alternative Splicing

**Key Points**

- **Protein diversification**: alternative splicing can change protein domains, localization signals, catalytic activity, or protein-protein interaction surfaces, effectively multiplying the number of distinct protein products from one gene locus.
- **Introduction of premature termination codons (PTCs)**: some alternative splicing events (e.g., certain intron retention or exon inclusion events) introduce a PTC, targeting the resulting transcript for **nonsense-mediated decay (NMD)** — a regulatory strategy sometimes called "regulated unproductive splicing and translation" (RUST), used by some genes (e.g., certain SR protein genes autoregulate their own levels this way).
- **Tissue-specific and developmental regulation**: many genes generate different isoforms in different tissues or developmental stages, supporting specialized functions (e.g., different troponin T isoforms in different muscle types).

### Alternative Splicing in Disease

**Key Points**

- Mutations disrupting splice sites, branch points, or splicing regulatory elements can cause exon skipping, intron retention, or activation of cryptic splice sites, contributing to genetic disorders.
- **Spinal muscular atrophy (SMA)**: caused by loss of SMN1; the paralogous gene SMN2 has a single nucleotide difference that weakens inclusion of exon 7, producing mostly a truncated, unstable protein — the basis for ASO therapeutics (e.g., nusinersen) that promote SMN2 exon 7 inclusion.
- **Myotonic dystrophy**: expanded CUG/CCUG repeats sequester MBNL proteins and elevate CELF1 activity, causing widespread mis-splicing of MBNL/CELF target transcripts.
- **Cancer-associated splicing dysregulation**: mutations in core spliceosomal genes (e.g., SF3B1, U2AF1, SRSF2) recur in certain cancers (notably myelodysplastic syndromes and some leukemias), and dysregulated expression of splicing factors is broadly observed across many tumor types. [Established association; precise causal mechanisms can vary by specific mutation/gene]

### Experimental and Computational Methods for Studying Alternative Splicing

**Key Points**

| Method | Application |
| --- | --- |
| RT-PCR with isoform-specific primers | Validates and quantifies specific splicing events at single-gene resolution |
| RNA-seq (short-read) with splice-aware alignment (e.g., junction-spanning reads) | Genome-wide detection and quantification of alternative splicing events |
| Long-read sequencing (e.g., PacBio, Oxford Nanopore) | Full-length isoform identification without inference from short-read junction data |
| CLIP-seq (e.g., HITS-CLIP, eCLIP) | Maps genome-wide binding sites of specific splicing regulatory proteins |
| Minigene reporter assays | Tests the effect of specific sequence elements/mutations on splicing of an isolated exon in a simplified construct |
| Splicing-sensitive microarrays (exon arrays) | Earlier-generation, lower-resolution approach to detect isoform-level expression changes |

### Example: Interpreting an Alternative Splicing RNA-seq Result

**Example**

RNA-seq data from two cell types show that Exon 5 of Gene X is included in 90% of transcripts in Cell Type A but only 10% in Cell Type B, based on quantification of exon-junction spanning reads (commonly summarized as "percent spliced in," or PSI).

**Interpretation:**

- This is consistent with a cell-type-specific alternative exon-skipping event, where trans-acting factors differentially expressed between the two cell types (e.g., an activator present in Cell Type A, or a repressor enriched in Cell Type B) drive the differential inclusion.
- Follow-up experiments could include: identifying candidate RNA-binding proteins differentially expressed between the two cell types, testing their binding to the flanking intronic/exonic sequences (e.g., via CLIP-seq or RNA pulldown), and validating causality with knockdown/overexpression minigene assays.
- [Inference] Differential expression of a candidate regulator alone is correlative; direct binding and functional splicing assays are needed to establish a causal regulatory relationship.

### Next Steps

- **Related Topics**:
  - Spliceosome assembly and catalytic mechanism
  - Nonsense-mediated decay (NMD) and regulated unproductive splicing/translation (RUST)
  - SR proteins and hnRNPs in splicing regulation
  - Kinetic coupling between Pol II elongation and co-transcriptional splicing
  - Splicing factor mutations in cancer (SF3B1, U2AF1, SRSF2)
  - Antisense oligonucleotide (ASO) splice-switching therapeutics
  - Long-read RNA sequencing for isoform-resolved transcriptomics