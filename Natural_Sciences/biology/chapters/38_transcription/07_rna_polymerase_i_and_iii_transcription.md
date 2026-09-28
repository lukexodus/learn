## RNA Polymerase I and III Transcription


### Overview

**Key Points**

- **RNA Polymerase I (Pol I)** and **RNA Polymerase III (Pol III)** are dedicated eukaryotic nuclear polymerases that transcribe non-coding structural and catalytic RNAs essential for translation: Pol I produces the major pre-ribosomal RNA precursor, while Pol III produces tRNAs, 5S rRNA, and several other small structural/regulatory RNAs.
- Both enzymes use promoter architectures and initiation mechanisms distinct from Pol II, employing dedicated sets of basal factors rather than the TFIID/TFIIB/TFIIH-centered Pol II system, though several factors (e.g., TBP) are shared across all three nuclear polymerases.
- Because their products (rRNA and tRNA) are required in enormous stoichiometric excess relative to mRNAs to support cellular translation capacity, Pol I and Pol III transcription rates are exceptionally high and are tightly coupled to cell growth and proliferation signaling.

### RNA Polymerase I: rRNA Transcription

- **Product**: a single long precursor transcript, the **47S (mammalian) or 35S (yeast) pre-rRNA**, subsequently processed by nucleolar machinery into the mature **28S, 18S, and 5.8S rRNAs** — three of the four rRNA species incorporated into ribosomes (the fourth, 5S rRNA, is made separately by Pol III).
- **Gene organization**: rDNA genes exist as **large tandem repeat arrays** (hundreds of copies in mammals), clustered at **nucleolar organizer regions (NORs)** on specific chromosomes; this repetition, combined with extremely high per-gene transcription rates, allows cells to produce the vast quantities of rRNA required for ribosome biogenesis.
- **Promoter elements**: the **core promoter** spans the transcription start site, and an **upstream control element (UCE)** lies further upstream; both are recognized through dedicated Pol I-specific factors rather than the general Pol II GTF set.
- **Key initiation factors**:
  - **UBF (Upstream Binding Factor)**: binds the UCE and core promoter, bending DNA and helping recruit **SL1/TIF-IB** (the mammalian equivalent of yeast Core Factor); UBF is itself considered a nucleolar structural/architectural factor as well as a transcription factor.
  - **SL1 (Selectivity Factor 1)** (mammalian) / **Core Factor** (yeast): contains **TBP** plus Pol I-specific **TBP-associated factors (TAFIs)**, analogous in general logic (though not sequence) to TFIID's TBP+TAF architecture in the Pol II system, and directly recruits Pol I to the promoter.
  - **Rrn3 (yeast) / TIF-IA (mammalian)**: bridges Pol I to the SL1/UBF-DNA promoter complex, and its association/dissociation with Pol I is a key regulatory node responsive to growth signaling (e.g., mTOR pathway activity).
- **Location**: Pol I transcription, along with the initial steps of ribosome subunit assembly, occurs within the **nucleolus**, the specialized nuclear subcompartment organized around the actively transcribed rDNA repeats.

```mermaid
graph LR
    A[UCE] --- B["Core promoter (+1 TSS)"]
    C[UBF] -.binds.-> A
    C -.binds.-> B
    D["SL1/Core Factor (TBP+TAFI)"] -.recruited by UBF.-> B
    E["Rrn3/TIF-IA"] -.bridges.-> F["Pol I"]
    D --- F
```

### RNA Polymerase III: tRNA, 5S rRNA, and Small RNA Transcription

- **Products**: **tRNAs**, **5S rRNA**, **U6 snRNA** (the one spliceosomal snRNA transcribed by Pol III rather than Pol II), **7SL RNA** (signal recognition particle component, and evolutionary source of Alu SINE elements), **7SK RNA** (regulator of P-TEFb), and other short structural/regulatory RNAs.
- **Distinctive feature — internal promoters**: unlike Pol I and Pol II, many Pol III genes (**Type 1 and Type 2** promoters) use control elements located **within the transcribed gene sequence itself**, downstream of the transcription start site, rather than exclusively upstream.

#### Type 1 Promoter (5S rRNA genes)

- Contains an internal **Box A**, **Intermediate Element (IE)**, and **Box C**, all located within the transcribed 5S rRNA gene sequence.
- Recognized by **TFIIIA**, which binds first and recruits **TFIIIC**, which in turn recruits **TFIIIB** positioned upstream of the TSS to direct Pol III recruitment.

#### Type 2 Promoter (tRNA genes and similar)

- Contains internal **Box A** and **Box B** elements within the transcribed sequence.
- **TFIIIC** binds Box A and Box B directly (no TFIIIA required for this promoter class), then recruits **TFIIIB**, which assembles upstream of the TSS.

#### Type 3 Promoter (U6 snRNA and certain other genes)

- Uses entirely **upstream** elements (a TATA box, together with a **proximal sequence element, PSE**, and a **distal sequence element, DSE**), more closely resembling Pol II promoter architecture in overall layout despite being transcribed by Pol III; TFIIIB is recruited via **SNAPc** (snRNA activating protein complex) binding the PSE, without requiring TFIIIC.

#### The Universal Role of TFIIIB

- Regardless of promoter type, **TFIIIB** (composed of **TBP** plus Pol III-specific factors **Brf1** or **Brf2**, and **Bdp1**) is the factor that ultimately positions and recruits Pol III itself and directs promoter melting; TFIIIB, once assembled, can support **multiple rounds of reinitiation** without needing to be reassembled at genes such as tRNA genes, contributing to very high Pol III transcriptional output.

```mermaid
graph TD
    subgraph "Type 1 (5S rRNA)"
    A1[TFIIIA] --> A2[TFIIIC] --> A3[TFIIIB] --> A4[Pol III]
    end
    subgraph "Type 2 (tRNA)"
    B1["TFIIIC (Box A/B, internal)"] --> B2[TFIIIB] --> B3[Pol III]
    end
    subgraph "Type 3 (U6 snRNA)"
    C1["SNAPc (PSE, upstream)"] --> C2[TFIIIB] --> C3[Pol III]
    end
```

### Comparative Summary: Pol I, Pol II, and Pol III Systems

| Feature | Pol I | Pol II | Pol III |
| --- | --- | --- | --- |
| Major products | 47S/35S pre-rRNA (→28S, 18S, 5.8S) | mRNA, many snRNA/miRNA precursors | tRNA, 5S rRNA, U6 snRNA, 7SL, 7SK |
| Promoter location | Upstream (UCE + core) | Surrounding TSS (TATA/Inr/DPE) | Internal (Types 1/2) or upstream (Type 3) |
| Shared factor | TBP (within SL1) | TBP (within TFIID) | TBP (within TFIIIB) |
| Dedicated recruitment factor | Rrn3/TIF-IA | — (Mediator/GTFs) | TFIIIC (Types 1/2), SNAPc (Type 3) |
| α-amanitin sensitivity | Insensitive | Highly sensitive | Sensitive (intermediate) |
| Subcellular site | Nucleolus | Nucleoplasm | Nucleoplasm |

### Regulation and Coupling to Cell Growth

- Because ribosome biogenesis (requiring Pol I rRNA and Pol III tRNA/5S rRNA output in coordinated stoichiometric amounts) is one of the most energetically expensive cellular processes, both Pol I and Pol III activity are tightly regulated by **growth and nutrient-sensing signaling pathways**, prominently including the **mTOR pathway**, which modulates Rrn3/TIF-IA availability and activity (Pol I) and influences TFIIIB/Pol III activity through multiple mechanisms.
- **Tumor suppressors and oncogenes intersect with Pol I/III regulation**: **Rb (retinoblastoma protein)** and **p53** can each inhibit Pol I and Pol III transcription through distinct mechanisms (e.g., Rb inhibiting UBF activity; p53 inhibiting TFIIIB), while **Myc** can promote both Pol I and Pol III transcription, linking core cell-cycle and growth-control regulatory networks directly to ribosome/translation-machinery biogenesis capacity.
- `[Inference]` The precise degree to which Pol I versus Pol III output is independently versus co-regulated under any specific physiological or pathological condition is an active area of investigation, and the relative contribution of each regulatory input (mTOR, Myc, Rb, p53) likely varies by cell type and context rather than following one universal hierarchy.

### Example: TFIIIC as a Chromatin Boundary Element

**Example**

- Beyond its canonical role in Pol III promoter recognition, **TFIIIC** bound at tRNA gene loci (and at dispersed genomic **TFIIIC-binding "ETC" sites** lacking associated Pol III transcription) has been documented in several organisms to contribute to **chromatin organization functions**, including acting as a boundary/insulator element that can influence local chromatin domain structure — illustrating that basal Pol III transcription factors can carry additional genome-architectural roles beyond their canonical function in transcription initiation.

### Related Topics

- RNA polymerase general catalytic mechanism (two-metal-ion chemistry)
- Ribosome biogenesis and rRNA processing in the nucleolus
- tRNA processing, modification, and quality control
- mTOR signaling and coordination of cellular growth with transcription
- Myc, Rb, and p53 regulatory intersections with ribosomal biogenesis
- 7SL RNA and its evolutionary relationship to Alu SINE retrotransposons
- Spliceosome assembly and the role of Pol III-transcribed U6 snRNA