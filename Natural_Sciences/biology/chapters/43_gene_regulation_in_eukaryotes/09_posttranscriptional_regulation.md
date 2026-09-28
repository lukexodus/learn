## Posttranscriptional Regulation


### Overview

Posttranscriptional regulation encompasses the control mechanisms acting on RNA after transcription but before or during translation — including pre-mRNA splicing, alternative splicing, mRNA stability, RNA editing, nuclear export, and microRNA-mediated silencing. These mechanisms allow eukaryotic cells to regulate gene expression at a level distinct from the transcription factor, chromatin, and signaling systems covered previously, generating substantial additional regulatory and proteomic complexity from a fixed set of transcribed genes.

**Key Points**

- Pre-mRNA processing (5′ capping, splicing, 3′ cleavage/polyadenylation) is obligatory for most eukaryotic mRNAs and is itself a regulatable, not merely mechanical, process
- Alternative splicing allows a single gene to produce multiple distinct mRNA and protein isoforms, dramatically expanding proteomic diversity beyond gene number
- mRNA stability is actively regulated through *cis*-acting elements (notably AU-rich elements) and *trans*-acting factors (RNA-binding proteins, microRNAs), determining how long a given transcript persists and how much protein it can produce
- microRNAs (miRNAs) provide a broadly conserved, sequence-specific mechanism for translational repression and/or mRNA degradation, functioning as a major, genome-wide layer of posttranscriptional control

---

### Pre-mRNA Processing: The Three Core Steps

| Step | Description |
| --- | --- |
| **5′ capping** | Addition of a 7-methylguanosine cap to the nascent transcript's 5′ end, co-transcriptionally, protecting the mRNA from degradation and serving as a recognition signal for translation initiation and nuclear export |
| **Splicing** | Removal of introns and ligation of exons, catalyzed by the **spliceosome** (a large ribonucleoprotein complex of five small nuclear RNAs, snRNAs U1, U2, U4, U5, U6, and associated proteins), which recognizes conserved splice site sequences at intron-exon boundaries |
| **3′ cleavage and polyadenylation** | Cleavage of the transcript at a specific site (guided by a polyadenylation signal sequence) followed by addition of a poly(A) tail, which influences mRNA stability, export, and translation efficiency |

All three processes occur substantially co-transcriptionally (while RNA polymerase II is still actively transcribing), physically coupled to the elongating polymerase via its phosphorylated C-terminal domain (CTD), which serves as a docking platform for processing factors.

---

### Alternative Splicing

**Example**

Alternative splicing allows differential inclusion or exclusion of specific exons (or use of alternative splice sites), generating multiple distinct mature mRNAs — and correspondingly distinct protein isoforms — from a single gene and pre-mRNA.

| Alternative Splicing Pattern | Description |
| --- | --- |
| Exon skipping (cassette exon) | A particular exon is either included or excluded from the mature mRNA |
| Mutually exclusive exons | One of two (or more) alternative exons is included, never both together |
| Alternative 5′ or 3′ splice site | The precise boundary of an intron/exon junction shifts, altering the included sequence at that junction |
| Intron retention | A normally spliced-out intron is retained in the mature mRNA |
| Alternative polyadenylation | Use of different 3′ cleavage/poly(A) sites, producing mRNAs with different 3′ UTR lengths (affecting stability/localization) or, in coding-region cases, different C-terminal protein sequences |

Alternative splicing is regulated by **splicing regulatory proteins** — SR proteins (generally promoting exon inclusion by enhancing spliceosome recruitment at nearby splice sites) and hnRNP proteins (generally promoting exon exclusion) — that bind *cis*-acting exonic/intronic splicing enhancer or silencer sequences, with the balance of bound factors at a given exon determining the splicing outcome in a given cell type or condition.

```mermaid
flowchart TD
    A[Pre-mRNA with alternative exon] --> B{Splicing regulatory proteins bound}
    B -->|SR proteins favor inclusion| C[Exon included - Isoform 1]
    B -->|hnRNP proteins favor exclusion| D[Exon skipped - Isoform 2]
    C --> E[Distinct protein product 1]
    D --> F[Distinct protein product 2]
```

[Inference] The specific balance of SR versus hnRNP protein binding as the dominant determinant of splicing outcome is a well-supported general model, though the full combinatorial code governing any individual alternative splicing event in vivo frequently involves additional context-specific factors and is not fully predictable from SR/hnRNP levels alone in every case.

---

### mRNA Splicing and Alternative Splicing (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Alternative Splicing Outcomes (svg_diagram)</text>


<text x="400" y="55" text-anchor="middle" font-size="11" font-weight="bold">Pre-mRNA</text>

<line x1="80" y1="80" x2="720" y2="80" stroke="#999" stroke-width="2" />

<rect x="80" y="70" width="80" height="20" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<text x="120" y="84" text-anchor="middle" font-size="8">Exon 1</text>

<rect x="260" y="70" width="80" height="20" fill="`#f7d9a8`" stroke="`#b5731a`" />

<text x="300" y="84" text-anchor="middle" font-size="8">Exon 2</text>

<rect x="440" y="70" width="80" height="20" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<text x="480" y="84" text-anchor="middle" font-size="8">Exon 3</text>

<line x1="200" y1="120" x2="200" y2="140" stroke="#333" stroke-width="1.2" marker-end="url(#a12)" />
<line x1="600" y1="120" x2="600" y2="140" stroke="#333" stroke-width="1.2" marker-end="url(#a12)" />


<text x="200" y="160" text-anchor="middle" font-size="10" font-weight="bold">Isoform 1 (exon 2 included)</text>

<rect x="130" y="170" width="60" height="18" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<rect x="195" y="170" width="60" height="18" fill="`#f7d9a8`" stroke="`#b5731a`" />

<rect x="260" y="170" width="60" height="18" fill="`#cde3f7`" stroke="`#2b6ca3`" />



<text x="600" y="160" text-anchor="middle" font-size="10" font-weight="bold">Isoform 2 (exon 2 skipped)</text>

<rect x="540" y="170" width="60" height="18" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<rect x="600" y="170" width="60" height="18" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<text x="400" y="230" text-anchor="middle" font-size="9" fill="#555">Cell-type-specific SR/hnRNP protein balance determines which isoform predominates</text>

</svg>

---

### mRNA Stability Regulation

Not all mRNAs have equal half-lives; regulated degradation is a major determinant of steady-state protein output independent of transcription rate.

- **AU-rich elements (AREs):** Sequences within 3′ UTRs, commonly found in mRNAs encoding cytokines, growth factors, and other rapidly regulated proteins, that are recognized by ARE-binding proteins — some of which (e.g., tristetraprolin/TTP) recruit degradation machinery to promote rapid mRNA turnover, while others stabilize the transcript, again illustrating that the same *cis*-element can produce opposite outcomes depending on which *trans*-factor is bound, an organizing principle echoed from the enhancer/silencer and DNA methylation topics
- **Deadenylation-dependent decay:** The general pathway for most eukaryotic mRNA turnover — progressive shortening of the poly(A) tail (deadenylation) triggers subsequent decapping and 5′→3′ exonucleolytic decay, or 3′→5′ exosome-mediated decay
- **Nonsense-mediated decay (NMD):** A surveillance pathway that detects and degrades mRNAs containing a premature termination codon, preventing translation of truncated, potentially harmful protein products

---

### MicroRNA-Mediated Regulation

**MicroRNAs (miRNAs)** are short (~22 nucleotide) non-coding RNAs that provide sequence-specific posttranscriptional repression, broadly analogous in logic (though not mechanism) to bacterial *trans*-encoded sRNAs discussed in the prokaryotic chapter, but operating through a distinct, dedicated eukaryotic protein machinery.

1. miRNA genes are transcribed (often by RNA Pol II) as long primary transcripts (**pri-miRNA**)
2. The nuclear enzyme **Drosha** (with cofactor DGCR8) cleaves pri-miRNA into a shorter hairpin, **pre-miRNA**
3. Pre-miRNA is exported to the cytoplasm and further processed by **Dicer** into a mature ~22-nt miRNA duplex
4. One strand of the mature miRNA is loaded into the **RNA-induced silencing complex (RISC)**, containing an Argonaute protein as the catalytic/effector core
5. The miRNA-RISC complex base-pairs with complementary sequences, typically in the 3′ UTR of target mRNAs — in animals, base-pairing is frequently only partial (centered on a critical "seed" region of ~6-8 nucleotides), allowing a single miRNA to target many different mRNAs
6. Target engagement leads to translational repression and/or mRNA destabilization (via deadenylation and subsequent decay pathways), depending on the degree of complementarity and cellular context

```mermaid
flowchart TD
    A[Pri-miRNA transcribed] --> B[Drosha/DGCR8 processing - nucleus]
    B --> C[Pre-miRNA exported to cytoplasm]
    C --> D[Dicer processing]
    D --> E[Mature miRNA duplex]
    E --> F[Loaded into RISC - Argonaute core]
    F --> G[Seed-region base-pairing with target mRNA 3-prime UTR]
    G --> H[Translational repression and/or mRNA decay]
```

---

### Comparison of Posttranscriptional Layers

| Mechanism | Level of Action | Key Machinery | Typical Outcome |
| --- | --- | --- | --- |
| Alternative splicing | Pre-mRNA processing | Spliceosome, SR/hnRNP proteins | Protein isoform diversity |
| ARE-mediated decay | mRNA stability | ARE-binding proteins (TTP and others), deadenylation/decay machinery | Regulated mRNA half-life |
| Nonsense-mediated decay | mRNA quality control | UPF proteins, exon junction complex | Elimination of aberrant transcripts |
| miRNA-mediated silencing | Translation/stability | Drosha, Dicer, Argonaute/RISC | Broad, sequence-specific translational repression/decay |

---

### Common Pitfalls / Clarifications

- Posttranscriptional regulation is not a lesser or redundant layer relative to transcriptional control — it operates on an already-transcribed pool of mRNA and can independently determine final protein output, meaning transcription rate alone does not reliably predict protein abundance without accounting for these downstream layers
- miRNA target recognition in animals typically relies on partial, seed-region complementarity rather than near-perfect base-pairing (the latter is more characteristic of plant miRNAs, which frequently trigger direct mRNA cleavage) — this distinction has significant biological consequences, since partial complementarity allows one animal miRNA to regulate many distinct target transcripts simultaneously
- Alternative splicing regulatory proteins (SR, hnRNP) do not have a strictly fixed inclusion/exclusion function at every exon — the general tendencies described (SR promoting inclusion, hnRNP promoting exclusion) reflect common patterns rather than an absolute, universal rule applicable to every splicing event without exception
- Nonsense-mediated decay is a surveillance/quality-control mechanism distinct from regulated mRNA stability control (e.g., ARE-mediated decay) — NMD specifically detects aberrant transcripts bearing premature stop codons rather than modulating the normal expression level of correctly processed mRNAs, and conflating the two mechanisms obscures their distinct biological purposes

**Related Topics**

- Spliceosome structure and splice site recognition mechanisms
- MicroRNA biogenesis and RISC-mediated gene silencing in detail
- Nonsense-mediated decay and mRNA surveillance pathways
- RNA-binding proteins and 3′ UTR regulatory element function
- Signal-regulated transcription as the preceding regulatory layer
- Translational regulation and ribosome-level control mechanisms
- Long non-coding RNAs in posttranscriptional and chromatin regulation