## Eukaryotic Promoters and Core Elements


### Overview

**Key Points**

- Eukaryotic core promoters are the DNA sequences immediately surrounding the transcription start site (TSS) that direct assembly of the **pre-initiation complex (PIC)**, comprising RNA Pol II and the **general transcription factors (GTFs)**, distinct from the distal enhancers and promoter-proximal elements that regulate when and how strongly a gene is transcribed.
- Unlike the relatively uniform -35/-10 architecture of bacterial σ⁷⁰ promoters, eukaryotic (Pol II) core promoters are **combinatorially modular**: no single element is universal, and different genes use different, often overlapping subsets of core elements, reflecting the greater regulatory complexity and cell-type-specific gene expression programs of eukaryotes.
- Core promoter architecture directly influences **PIC assembly mechanics** (e.g., TSS selection precision, transcription directionality) and interacts with distal regulatory elements (enhancers) to determine overall transcriptional output.

### Core Promoter Elements

**Key Points**

- **TATA box**: consensus **TATAAA**, typically located ~25–30 bp upstream of the TSS; recognized by the **TATA-binding protein (TBP)** subunit of **TFIID**; present in a minority of promoters (historically overrepresented in early-studied genes, especially highly regulated, tissue-specific, or strongly inducible genes), and associated with more precise, single-nucleotide TSS selection.
- **Initiator element (Inr)**: a loosely conserved sequence (consensus in mammals approximately **YYANWYY**, where Y = pyrimidine, N = any base, W = A/T) directly overlapping the TSS itself; can function independently of a TATA box or synergistically with one; bound in part by TAF1/TAF2 subunits of TFIID.
- **Downstream promoter element (DPE)**: located ~28–32 bp downstream of the TSS, found predominantly in TATA-less promoters, functioning cooperatively with the Inr (fixed spacing between Inr and DPE is important) and recognized by TFIID (specific TAF subunits).
- **BRE (TFIIB recognition element)**: can occur upstream (BREu) or downstream (BREd) of the TATA box, contacted directly by **TFIIB**, modulating PIC assembly efficiency and, in the case of BREu, transcription directionality.
- **MTE (motif ten element)**: located slightly upstream of the DPE region, another TFIID-contacted downstream element found in some TATA-less promoters, can function with or independently of the DPE.
- **CpG islands**: many mammalian promoters (a majority of human genes, particularly housekeeping genes) lack a well-defined TATA box, Inr, or DPE altogether and instead reside within **CpG islands** — GC-rich, CpG-dinucleotide-enriched regions typically unmethylated in the germline and in most somatic tissues — which are associated with broader, more dispersed transcription start site usage rather than a single precise TSS.

```mermaid
graph LR
    A["BREu (upstream, optional)"] --- B["TATA box (~-25 to -30)"]
    B --- C["BREd (optional)"]
    C --- D["Inr (overlapping +1 TSS)"]
    D --- E["MTE (optional)"]
    E --- F["DPE (~+28 to +32, TATA-less promoters)"]
```

### Core Promoter Element Combinations and TSS Selection

| Promoter Type | Typical Elements | TSS Precision | Typical Gene Context |
| --- | --- | --- | --- |
| TATA + Inr | TATA box, Inr | Sharp, single-nucleotide | Strongly regulated, tissue-specific, highly inducible genes |
| Inr + DPE (TATA-less) | Inr, DPE (± MTE) | Sharp, defined by Inr-DPE spacing | Many developmental/Drosophila genes |
| CpG island promoters | No strong TATA/Inr/DPE; broad GC-rich region | Broad, dispersed, multiple start sites | Housekeeping genes, many mammalian genes |

- `[Inference]` The general association of TATA-containing promoters with sharper TSS selection and greater expression variability/inducibility, versus CpG-island/TATA-less promoters with broader TSS usage and more stable "housekeeping-like" expression, reflects a widely observed statistical trend across genome-wide studies rather than an absolute rule applicable to every individual gene.

### Pre-Initiation Complex (PIC) Assembly at the Core Promoter

1. **TFIID binding**: the multi-subunit **TFIID** complex (TBP + 13–14 TBP-associated factors, TAFs) recognizes core promoter elements (TATA via TBP; Inr/DPE/MTE via specific TAFs), bending the DNA sharply (~80–90°) at the TATA box and nucleating PIC assembly — generally considered the first, rate-limiting commitment step at many promoters.
2. **TFIIA and TFIIB recruitment**: TFIIA stabilizes the TBP-DNA interaction; **TFIIB** binds both TBP and DNA (including BRE elements when present), bridging TFIID to RNA Pol II and helping establish start-site position and transcription directionality.
3. **Pol II–TFIIF recruitment**: RNA Pol II, pre-associated with **TFIIF**, is recruited to the TFIID-TFIIB-DNA scaffold; TFIIF stabilizes Pol II binding and assists later promoter escape.
4. **TFIIE and TFIIH recruitment**: TFIIE recruits and regulates **TFIIH**, a multi-subunit factor with both **helicase (XPB)** activity (unwinding promoter DNA to form the open complex, analogous in outcome, though distinct in mechanism, to bacterial open complex formation) and **kinase (CDK7, as part of the CAK module)** activity (phosphorylating the Pol II CTD, principally at Ser5, marking the transition toward promoter escape and early elongation).
5. **Open complex formation and initiation**: TFIIH-mediated DNA unwinding around the TSS allows Pol II to begin RNA synthesis; as with bacterial initiation, early **abortive-like synthesis and promoter-proximal pausing** are common before productive elongation is achieved.

```mermaid
sequenceDiagram
    participant TFIID as TFIID (TBP+TAFs)
    participant TFIIAB as TFIIA/TFIIB
    participant PolIIF as Pol II-TFIIF
    participant TFIIEH as TFIIE/TFIIH
    TFIID->>TFIID: Binds core promoter (TATA/Inr/DPE), bends DNA
    TFIIAB->>TFIID: Stabilizes TBP-DNA, bridges to Pol II
    PolIIF->>TFIIAB: Recruited to scaffold
    TFIIEH->>PolIIF: TFIIH unwinds DNA (open complex)
    TFIIEH->>PolIIF: CDK7 phosphorylates CTD Ser5
    Note over PolIIF: Promoter escape, early elongation
```

### Promoter-Proximal Regulatory Elements

- Distinct from the core promoter itself, many Pol II genes contain **promoter-proximal elements** within roughly 100–200 bp upstream, bound by sequence-specific activator or repressor transcription factors (e.g., **GC boxes** bound by Sp1, **CCAAT boxes** bound by NF-Y) that help recruit or stabilize PIC components (often via **Mediator complex** bridging) independent of, but cooperatively with, distal enhancers.
- **Promoter-proximal pausing**: at many metazoan genes, Pol II pauses 30–60 bp downstream of the TSS shortly after initiation, stabilized by **NELF** and **DSIF**, and is released into productive elongation only upon **P-TEFb (CDK9)**-mediated phosphorylation of Ser2 (and of NELF/DSIF) — a widespread, actively regulated checkpoint distinct from core promoter recognition itself, but mechanistically downstream of and dependent on it.

### Distinguishing Core Promoters from Enhancers

| Feature | Core Promoter | Enhancer |
| --- | --- | --- |
| Location relative to TSS | Immediately surrounding (±40 bp) | Can be kilobases away, upstream, downstream, or intronic |
| Function | Nucleates PIC assembly, sets TSS position | Increases transcriptional output, often cell-type/signal-specific |
| Orientation dependence | Generally orientation-dependent | Generally orientation- and position-independent |
| Bound factors | GTFs (TFIID, TFIIB, etc.) | Sequence-specific activators, often with Mediator/cofactor recruitment |

### Example: The Human β-Globin Promoter

**Example**

- The adult human **β-globin gene promoter** contains a TATA box (~-30), a CCAAT box, and duplicated GC boxes, illustrating a composite core-plus-proximal-element architecture; combinatorial binding of ubiquitous factors (e.g., Sp1 at GC boxes) together with erythroid-lineage-specific factors (e.g., **GATA1**) acting through this promoter and the associated **locus control region (LCR)** enhancer achieves the high, tissue-restricted expression characteristic of globin genes — a widely used teaching example connecting core promoter architecture to combinatorial, cell-type-specific gene regulation.

### Related Topics

- RNA Pol II structure and the C-terminal domain (CTD) phosphorylation code
- General transcription factors (TFIID, TFIIB, TFIIH) and pre-initiation complex assembly
- Enhancers, Mediator complex, and long-range chromatin looping
- Promoter-proximal pausing and P-TEFb-mediated pause release
- CpG islands, DNA methylation, and epigenetic promoter regulation
- Transcription factor DNA-binding domains and combinatorial gene regulation
- Locus control regions and tissue-specific globin gene expression