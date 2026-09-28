## Enhancer RNAs and Regulatory Transcripts


### Overview

Enhancer RNAs (eRNAs) are noncoding transcripts produced from active enhancer elements, representing a broader phenomenon of pervasive regulatory transcription that extends beyond the canonical mRNA and lncRNA categories already covered. This item addresses eRNAs specifically alongside related classes of regulatory transcripts — including promoter upstream transcripts (PROMPTs), transcribed enhancer regions with dual coding/noncoding output, and the general concept of pervasive transcription as a genome-wide regulatory phenomenon.

### Discovery and Genomic Context

Enhancers are cis-regulatory DNA elements, often located distally from their target gene promoters, that increase transcriptional output when bound by appropriate combinations of transcription factors. Genome-wide chromatin and transcriptomic profiling (ChIP-seq for RNA Pol II and active histone marks, combined with nascent RNA sequencing methods such as GRO-seq and PRO-seq) revealed that active enhancers are frequently themselves sites of RNA Polymerase II transcription, producing eRNAs — a finding that repositioned enhancers from purely DNA-based regulatory elements to loci with their own transcriptional output.

### Transcriptional Characteristics

- **Key Points**
  - **Bidirectionality**: eRNA transcription is frequently bidirectional, initiating from both strands of the enhancer and extending outward in both directions, in contrast to the predominantly unidirectional transcription typical of protein-coding promoters
  - **Low stability**: eRNAs are generally short-lived, non-polyadenylated (or poorly polyadenylated), and rapidly degraded by the nuclear exosome, resulting in low steady-state abundance despite readily detectable nascent transcription
  - **Low splicing frequency**: eRNAs are typically unspliced or minimally spliced, distinguishing their processing from most mRNAs and many lncRNAs
  - **Chromatin signature**: active enhancers, and by extension eRNA-producing loci, are marked by **H3K4me1** (distinguishing them from promoters, which are enriched for H3K4me3) together with **H3K27ac**, which specifically marks active (versus poised) enhancers
  - These properties collectively distinguish eRNAs from stable lincRNAs, even though both arise from Pol II transcription of noncoding genomic regions [Inference: the eRNA/lincRNA distinction is a useful operational classification based on stability and directionality, but the boundary is not absolute, and some transcripts show intermediate or ambiguous characteristics]

### Mermaid Diagram: eRNA Production and Enhancer Activity

```mermaid
flowchart TD
    A[Transcription factors bind<br/>enhancer element] --> B[Recruitment of<br/>coactivators, Mediator,<br/>RNA Pol II]
    B --> C[Bidirectional Pol II<br/>transcription initiation]
    C --> D[eRNA transcripts<br/>unspliced, non-polyadenylated,<br/>short half-life]
    D -->|Rapid degradation| E[Nuclear exosome]

    B --> F[Chromatin marks:<br/>H3K4me1 + H3K27ac]
    F --> G[Active enhancer state]

    B --> H[Enhancer-promoter looping<br/>CTCF/cohesin-mediated]
    H --> I[Target gene promoter]
    D -.correlates with.-> J[Enhancer activity level]
    J --> I
```

### Proposed Functional Roles

**1. Correlative Marker of Enhancer Activity**

eRNA transcription levels correlate strongly with enhancer activity state and with expression of nearby target genes across many genome-wide studies, making eRNA detection (via GRO-seq/PRO-seq or CAGE) a useful experimental proxy for identifying active enhancers, independent of whether the eRNA transcript itself has direct mechanistic function.

**2. Functional Contribution to Enhancer-Promoter Looping**

Some studies report that eRNA transcripts, or the act of transcribing them, contribute functionally to stabilizing enhancer-promoter chromatin loops, potentially by interacting with architectural proteins (e.g., **cohesin**) or components of the **Mediator complex**, thereby reinforcing the three-dimensional chromatin contacts that bring enhancers into proximity with target promoters [Inference: the degree to which the eRNA transcript itself, versus the act of RNA Pol II transcription across the locus, versus the underlying DNA element, drives looping is difficult to fully separate experimentally, and different studies report varying relative contributions].

**3. Coactivator/Complex Recruitment**

Certain eRNAs have been reported to bind and modulate the activity of transcriptional coactivators, including interactions with **p300** (a histone acetyltransferase) and components of Mediator, potentially promoting further chromatin activation in a positive-feedback arrangement.

**4. Release of Paused Pol II**

Some eRNAs have been proposed to facilitate release of promoter-proximally paused RNA Pol II at target genes, potentially through interactions with **NELF (negative elongation factor)**, promoting the transition from transcriptional pausing to productive elongation [Speculation: this specific mechanism has more limited experimental support compared to the correlative and looping-related roles, and its generality across enhancer loci is not firmly established].

### Distinguishing eRNAs from Related Regulatory Transcript Classes

| Transcript Class | Origin | Directionality | Stability | Key Distinguishing Feature |
| --- | --- | --- | --- | --- |
| **eRNA** | Active enhancer elements | Bidirectional | Low (exosome-degraded) | Marked by H3K4me1/H3K27ac at origin site |
| **PROMPT** (promoter upstream transcript) | Upstream, antisense to active gene promoters | Divergent from sense mRNA | Low (exosome-degraded) | Arises from promoter-proximal divergent transcription, not a distal enhancer |
| **lincRNA** | Independent intergenic transcription units | Predominantly unidirectional | Higher (often spliced, sometimes polyadenylated) | Functions as a discrete, relatively stable transcript |
| **ciRNA/circRNA-associated transcription** | Back-spliced or lariat-retained loci | N/A (circular product) | High (nuclease-resistant) | Covalently closed structure |

**PROMPTs**, produced from divergent transcription initiation just upstream of many active gene promoters, share several features with eRNAs (bidirectionality-adjacent origin, exosome sensitivity, low stability) but arise specifically at promoter-proximal divergent transcription start sites rather than at distal enhancer elements — reflecting a broader phenomenon of pervasive, largely unstable transcription initiating wherever Pol II-permissive chromatin and initiation factors are present, rather than being restricted to conventional gene bodies.

### Pervasive Transcription as a Broader Phenomenon

Genome-wide transcriptomic studies (ENCODE and related consortium efforts) revealed that a substantial fraction of the genome is transcribed at some detectable level, far exceeding the fraction occupied by annotated protein-coding and stable noncoding genes. This pervasive transcription includes eRNAs, PROMPTs, and additional unstable transcript classes, and has prompted ongoing discussion about how much of this transcriptional output reflects functionally important regulatory RNA production versus transcriptional noise arising from generally permissive, Pol II-accessible chromatin at active regulatory regions [Inference: the proportion of pervasive transcription that is functionally significant versus incidental remains genuinely debated in the field, and this item presents the range of scientific perspectives rather than asserting a settled resolution].

### Detection and Experimental Methods

- **Key Points**
  - **GRO-seq (Global Run-On sequencing)** and **PRO-seq (Precision Run-On sequencing)**: capture actively engaged Pol II transcription genome-wide, including unstable transcripts like eRNAs that are degraded too quickly for standard steady-state RNA-seq to reliably detect
  - **CAGE (Cap Analysis of Gene Expression)**: maps transcription start sites genome-wide by sequencing capped 5′ ends, useful for identifying bidirectional initiation characteristic of eRNA/PROMPT loci (used extensively in the FANTOM consortium enhancer atlas efforts)
  - **ChIP-seq for H3K27ac and H3K4me1**: used to computationally predict active enhancer locations, often cross-referenced with eRNA transcriptional signal to define high-confidence active enhancer sets
  - Standard poly(A)-selected RNA-seq substantially undersamples eRNAs due to their low stability and lack of efficient polyadenylation, making method choice critical for accurate eRNA characterization

### Example

**Estrogen receptor-responsive enhancers**: In estrogen-responsive breast cancer cell models, estrogen receptor alpha (ERα) binding to distal enhancers upon hormone stimulation is accompanied by rapid induction of bidirectional eRNA transcription at those sites, with eRNA induction kinetics correlating with subsequent target gene induction and with increased enhancer-promoter looping frequency, illustrating the tight temporal coupling often observed between enhancer activation, eRNA production, and target gene transcriptional output — though as noted above, whether the eRNA transcript itself is mechanistically required versus a correlated byproduct of enhancer activation is not uniformly resolved across all such systems [Inference: the ERα enhancer system is a well-studied example of eRNA-associated dynamics, but causal necessity of the eRNA transcript specifically has been demonstrated at only a subset of characterized loci].

### Conclusion

Enhancer RNAs represent a distinct, typically unstable and bidirectionally transcribed class of regulatory RNA arising directly from active enhancer elements, situated within a broader landscape of pervasive Pol II transcription that also includes PROMPTs and other short-lived transcripts. While eRNA production serves reliably as a correlative marker of enhancer activation state, and growing evidence supports functional contributions to enhancer-promoter looping and coactivator recruitment at specific loci, the field continues to actively investigate the extent to which eRNA transcripts themselves are mechanistically necessary versus reflective of the broader transcriptionally permissive state accompanying enhancer activation.

**Related Topics**

- H3K4me1/H3K27ac chromatin signatures and enhancer state classification
- GRO-seq, PRO-seq, and CAGE methodologies for nascent transcription profiling
- Nuclear exosome-mediated RNA surveillance and degradation
- Enhancer-promoter looping and Mediator complex function
- ENCODE and FANTOM consortium regulatory element atlases
- Super-enhancers and their transcriptional output characteristics