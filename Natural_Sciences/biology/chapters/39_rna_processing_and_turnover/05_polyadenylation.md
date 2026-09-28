## Polyadenylation

### Overview

Polyadenylation is the process by which the 3' end of a pre-mRNA is cleaved and a poly(A) tail is added, generating the mature 3' end of most eukaryotic mRNAs. It occurs co-transcriptionally, coupled to Pol II transcription termination, and is essential for mRNA stability, nuclear export, and translation efficiency. Most genes also undergo **alternative polyadenylation (APA)**, using different 3' end processing sites to generate transcript isoforms with different 3' UTR lengths or coding potential.

### cis-Acting Sequence Elements

**Key Points**

- **Poly(A) signal (PAS)**: the canonical hexamer **AAUAAA** (or a close variant, most commonly AUUAAA), located approximately 10–30 nucleotides upstream of the cleavage site.
- **Cleavage site**: the actual site of endonucleolytic cleavage, often at a CA dinucleotide, marking the boundary where the poly(A) tail is added.
- **Downstream sequence element (DSE)**: a U-rich or GU-rich element located roughly 20–40 nucleotides downstream of the cleavage site.
- **Upstream sequence elements (USEs)**: additional U-rich auxiliary elements upstream of the PAS that can enhance processing efficiency in some transcripts.

### Core Cleavage and Polyadenylation Machinery

**Key Points**

The 3' end processing reaction is carried out by a large multi-subunit protein complex, with each subcomplex recognizing distinct sequence elements:

| Complex | Key Subunits | Function |
| --- | --- | --- |
| **CPSF** (Cleavage and Polyadenylation Specificity Factor) | CPSF1/CPSF160, CPSF2/CPSF100 (endonuclease), CPSF3/CPSF73, CPSF4/CPSF30, WDR33, FIP1 | Recognizes the AAUAAA hexamer (via WDR33/CPSF4); CPSF73 performs the endonucleolytic cleavage |
| **CstF** (Cleavage Stimulation Factor) | CSTF1/CSTF50, CSTF2/CSTF64, CSTF3/CSTF77 | Recognizes the downstream U/GU-rich element (via CSTF2/CSTF64) |
| **CFIm** (Cleavage Factor I mammalian) | CFIm25 (NUDT21/CPSF5), CFIm68/CFIm59 | Binds UGUA elements upstream of the PAS; influences poly(A) site choice, especially for distal/proximal site selection |
| **CFIIm** (Cleavage Factor II mammalian) | CLP1, PCF11 | Involved in cleavage reaction and coupling to transcription termination |
| **Poly(A) polymerase (PAP)** | PAPOLA and related isoforms | Catalyzes template-independent addition of adenosine residues to the newly cleaved 3' end |
| **PABPN1** (nuclear poly(A)-binding protein 1) | — | Binds the growing poly(A) tail in the nucleus, stimulates processivity of PAP, and helps control tail length (typically ~200–250 adenosines in mammals during initial synthesis) |

### Stepwise Mechanism

**Key Points**

1. **Recognition**: CPSF (via WDR33/CPSF4) recognizes the AAUAAA hexamer; CstF (via CSTF2) recognizes the downstream U/GU-rich element; CFIm binds upstream UGUA elements. These interactions cooperatively assemble the 3' end processing complex across the cleavage site.
2. **Endonucleolytic cleavage**: CPSF73 (a metal-dependent endonuclease of the metallo-β-lactamase fold family) cleaves the pre-mRNA, generating a free 3'-OH on the upstream RNA fragment (which becomes the mature mRNA 3' end) and a 5'-phosphate on the downstream fragment (which remains attached to Pol II and is degraded, contributing to transcription termination — see below).
3. **Polyadenylation**: Poly(A) polymerase adds adenosine residues (using ATP as substrate, releasing pyrophosphate) processively to the free 3'-OH, initially slowly, then more rapidly once PABPN1 binds the nascent tail and stimulates processive synthesis.
4. **Tail length control**: PABPN1 (and in the cytoplasm, PABPC1) helps establish and later maintain poly(A) tail length; nuclear tail length is limited to a relatively defined range before export.

$$\text{Pre-mRNA} \xrightarrow{\text{CPSF73 cleavage}} \text{mRNA-3'OH} + \text{downstream fragment (degraded)}$$



$$\text{mRNA-3'OH} \xrightarrow{\text{PAP + ATP, PABPN1}} \text{mRNA-AAAA...A(n)}$$

### Diagram: 3' End Processing Reaction

```mermaid
flowchart LR
    A["Pre-mRNA: ...AAUAAA---cleavage site---GU-rich DSE..."] -->|"CPSF binds AAUAAA; CstF binds DSE"| B[Assembled 3' processing complex]
    B -->|"CPSF73 endonuclease cleavage"| C["Upstream fragment (3'-OH)"]
    B -->|cleavage| D["Downstream fragment (degraded, linked to termination)"]
    C -->|"Poly(A) polymerase + ATP"| E["mRNA + poly(A) tail"]
    E -->|PABPN1 binding| F["Mature mRNA 3' end, controlled tail length"]
```

### Coupling to Pol II Transcription Termination

**Key Points**

- 3' end cleavage is mechanistically linked to Pol II termination through the **"torpedo" model**: after cleavage, the downstream RNA fragment (still attached to elongating Pol II) has a free, unprotected 5' end, which is recognized and degraded by the 5'→3' exonuclease **XRN2**.
- XRN2 is proposed to "chase down" and physically or functionally dislodge Pol II from the DNA template as it degrades the nascent downstream RNA, promoting transcriptional termination.
- CPSF and CstF subunits, along with other termination factors (e.g., the Rat1/Xrn2 ortholog pathway components), interact with the phosphorylated Pol II CTD, coupling 3' processing spatially and temporally to the transcription cycle.

### Alternative Polyadenylation (APA)

**Key Points**

- Most human genes contain multiple potential poly(A) sites, and **alternative polyadenylation (APA)** generates transcript isoforms differing in:
  - **3' UTR length**: use of a proximal versus distal poly(A) site changes how much 3' UTR sequence is retained, affecting the inclusion of regulatory elements such as microRNA binding sites and RNA-binding protein sites.
  - **Coding sequence**: in some genes, intronic poly(A) sites truncate the coding sequence itself, producing a distinct protein isoform (particularly relevant in some immune genes, e.g., immunoglobulin heavy chain processing between membrane-bound and secreted forms).
- **CFIm25 (NUDT21)** levels influence proximal versus distal poly(A) site usage; reduced CFIm25 is associated with a global shift toward proximal poly(A) site usage (shorter 3' UTRs), a pattern also observed broadly in proliferating and cancer cells. [Established correlation; the precise causal contribution of CFIm25 levels alone to global 3' UTR shortening in cancer remains an active research question — Inference regarding full causal mechanism]
- Shortened 3' UTRs can lead to loss of microRNA-mediated repression or loss of binding sites for destabilizing RNA-binding proteins, generally increasing mRNA stability and/or translation efficiency for the affected transcript. [Behavior may vary by specific transcript and regulatory context]

### Functional Roles of the Poly(A) Tail

**Key Points**

- **mRNA stability**: the poly(A) tail, bound by poly(A)-binding proteins (PABPC1 in the cytoplasm), protects the 3' end from exonucleolytic decay; tail shortening (deadenylation, by complexes such as CCR4-NOT and PAN2-PAN3) is typically the first, rate-limiting step of cytoplasmic mRNA decay.
- **Translation efficiency**: cytoplasmic PABPC1 interacts with eIF4G (part of the eIF4F cap-binding complex), promoting a **closed-loop mRNA structure** that connects the 5' cap and 3' poly(A) tail, enhancing translation initiation and ribosome recycling.
- **Nuclear export**: proper 3' end processing (along with capping and splicing) is a quality-control checkpoint contributing to licensing of mRNA for nuclear export.

### Histone mRNA: An Exception to Canonical Polyadenylation

**Key Points**

- Replication-dependent histone mRNAs (in metazoans) are a notable exception: rather than being polyadenylated, they are processed by a specialized mechanism ending in a conserved **stem-loop structure**, cleaved by a distinct pathway involving the U7 snRNP (via base-pairing with the histone downstream element) and the endonuclease **CPSF73** (shared with canonical polyadenylation, indicating a mechanistic connection between the two pathways).
- Stem-loop binding protein (SLBP) binds the 3' stem-loop structure in place of a poly(A) tail/PABP, and this distinct 3' end structure is linked to tight cell-cycle-restricted regulation of histone mRNA stability and translation during S phase.

### Example: Predicting the Effect of a PAS Mutation

**Example**

A point mutation converts the canonical AAUAAA hexamer of a gene's proximal poly(A) site to AAGAAA, a non-functional variant.

**Expected outcomes:**

- CPSF (via WDR33/CPSF4) recognition of the proximal site would be substantially weakened, reducing cleavage/polyadenylation efficiency at that site.
- Transcription and processing would likely shift toward the next functional (typically distal) poly(A) site, producing a transcript isoform with a longer 3' UTR than the wild-type proximal-site product.
- [Inference] The functional consequence (e.g., altered stability due to newly included microRNA target sites in the longer 3' UTR) would depend on the specific regulatory elements present in the intervening 3' UTR sequence, and would need experimental confirmation (e.g., 3' RACE or 3'-seq analysis).

### Next Steps

- **Related Topics**:
  - Pol II transcription termination and the torpedo/allosteric termination models
  - Cytoplasmic deadenylation and mRNA decay (CCR4-NOT, PAN2-PAN3)
  - Closed-loop mRNA model and cap-poly(A) tail synergy in translation
  - Alternative polyadenylation in cancer and cell proliferation (CFIm25/NUDT21)
  - Histone mRNA 3' end processing and the U7 snRNP
  - 3'-seq and PAS-seq methods for genome-wide poly(A) site mapping