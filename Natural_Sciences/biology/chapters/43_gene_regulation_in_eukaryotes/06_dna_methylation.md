## DNA Methylation

### Overview

DNA methylation is a covalent modification of DNA itself — predominantly the addition of a methyl group to the 5-position of cytosine in the context of CpG dinucleotides in vertebrates — that provides a stable, heritable layer of epigenetic gene regulation distinct from histone modification and chromatin remodeling. Unlike histone marks, which reset relatively rapidly, DNA methylation patterns can persist across cell divisions and, in specific contexts, across generations, making it a central mechanism for long-term gene silencing, genomic imprinting, and X-chromosome inactivation.

**Key Points**

- In vertebrates, DNA methylation occurs predominantly at cytosines within CpG dinucleotides, producing 5-methylcytosine (5mC)
- DNA methyltransferases (DNMTs) catalyze methylation, functionally divided into *de novo* methyltransferases (establishing new patterns) and maintenance methyltransferases (propagating existing patterns through DNA replication)
- CpG islands — CpG-dense regions frequently located at gene promoters — are typically unmethylated at actively transcribed genes and become methylated in association with stable gene silencing
- DNA methylation is essential for genomic imprinting, X-chromosome inactivation, transposable element silencing, and normal development; its dysregulation is strongly implicated in cancer

---

### Molecular Basis: 5-Methylcytosine and CpG Dinucleotides

- The methyl group is added enzymatically to the 5-carbon position of the cytosine pyrimidine ring, using S-adenosylmethionine (SAM) as the methyl donor
- In mammals, methylation occurs almost exclusively at cytosines immediately followed by a guanine (the CpG dinucleotide) — the "p" denotes the intervening phosphodiester bond, distinguishing this from a C-G base pair notation
- CpG dinucleotides are markedly underrepresented in the mammalian genome overall (a consequence of the mutagenic potential of 5mC, which can spontaneously deaminate to thymine, progressively depleting CpGs over evolutionary time) except within **CpG islands** — GC-rich, CpG-dense regions of typically 200-2000 bp that resist this depletion and are found at roughly 60-70% of human gene promoters

---

### DNA Methyltransferase (DNMT) Enzymes

| Enzyme | Function |
| --- | --- |
| **DNMT3A, DNMT3B** | *De novo* methyltransferases; establish new methylation patterns on previously unmethylated DNA, critical during early development and germline reprogramming |
| **DNMT1** | Maintenance methyltransferase; recognizes hemimethylated DNA (methylated on the parental strand, unmethylated on the newly synthesized daughter strand) immediately following DNA replication and restores full methylation on the new strand, propagating the existing pattern to daughter cells |
| **DNMT3L** | Catalytically inactive but stimulates DNMT3A/3B activity; particularly important in germline imprint establishment |

The distinction between *de novo* and maintenance activity is central to understanding methylation's heritability: maintenance methylation via DNMT1 is what allows an epigenetic mark established once (e.g., during early development) to be faithfully copied through subsequent rounds of mitotic cell division.

```mermaid
flowchart TD
    A[Unmethylated DNA] --> B[DNMT3A/3B - de novo methylation]
    B --> C[Fully methylated CpG on both strands]
    C --> D[DNA replication]
    D --> E[Hemimethylated DNA - new strand unmethylated]
    E --> F[DNMT1 recognizes hemimethylated state]
    F --> G[Methylation restored on new strand]
    G --> H[Pattern faithfully propagated to daughter cells]
```

---

### DNA Methylation and Gene Silencing Mechanisms

Methylated DNA represses transcription through at least two complementary mechanisms:

1. **Direct interference:** Methylation at a transcription factor binding site can directly block that TF from binding, physically preventing activator recruitment
2. **Methyl-CpG-binding protein recruitment:** Dedicated reader proteins (MeCP2, MBD family proteins) specifically recognize methylated CpGs and, in turn, recruit corepressor complexes including histone deacetylases (HDACs) and other chromatin-compacting factors — coupling DNA methylation to the histone modification machinery discussed previously, reinforcing a stable, compacted, transcriptionally silent chromatin state

```mermaid
flowchart TD
    A[CpG island methylated] --> B{Silencing mechanism}
    B --> C[Direct block of TF binding at methylated site]
    B --> D[MeCP2/MBD proteins bind methylated CpGs]
    D --> E[HDAC and corepressor complex recruited]
    E --> F[Histone deacetylation - chromatin compaction]
    C & F --> G[Stable transcriptional silencing]
```

---

### CpG Island Methylation States (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">CpG Island Methylation and Gene Activity (svg_diagram)</text>


<text x="200" y="55" text-anchor="middle" font-size="13" font-weight="bold">Active Gene</text>

<line x1="60" y1="90" x2="340" y2="90" stroke="#333" stroke-width="2" />

<rect x="90" y="80" width="120" height="20" fill="`#d7f0d7`" stroke="`#2f8a3e`" stroke-width="1.5" />

<text x="150" y="94" text-anchor="middle" font-size="9">CpG island</text>

<circle cx="105" cy="70" r="5" fill="#fff" stroke="#2f8a3e" />
<circle cx="125" cy="70" r="5" fill="#fff" stroke="#2f8a3e" />
<circle cx="145" cy="70" r="5" fill="#fff" stroke="#2f8a3e" />
<circle cx="165" cy="70" r="5" fill="#fff" stroke="#2f8a3e" />
<circle cx="185" cy="70" r="5" fill="#fff" stroke="#2f8a3e" />
<text x="150" y="60" text-anchor="middle" font-size="8">Unmethylated CpGs</text>
<rect x="220" y="80" width="90" height="20" fill="#cde3f7" stroke="#2b6ca3" stroke-width="1.5" />
<text x="265" y="94" text-anchor="middle" font-size="9">Gene body</text>
<rect x="130" y="130" width="140" height="26" fill="#eaf7ea" stroke="#2f8a3e" stroke-width="1.5" />
<text x="200" y="148" text-anchor="middle" font-size="10">Open chromatin - transcribed</text>


<text x="600" y="55" text-anchor="middle" font-size="13" font-weight="bold">Silenced Gene</text>

<line x1="460" y1="90" x2="740" y2="90" stroke="#333" stroke-width="2" />

<rect x="490" y="80" width="120" height="20" fill="`#fbe4e4`" stroke="`#b53030`" stroke-width="1.5" />

<text x="550" y="94" text-anchor="middle" font-size="9">CpG island</text>

<circle cx="505" cy="70" r="5" fill="#b53030" stroke="#7a1f1f" />
<text x="505" y="73" text-anchor="middle" font-size="6" fill="#fff">Me</text>
<circle cx="525" cy="70" r="5" fill="#b53030" stroke="#7a1f1f" />
<text x="525" y="73" text-anchor="middle" font-size="6" fill="#fff">Me</text>
<circle cx="545" cy="70" r="5" fill="#b53030" stroke="#7a1f1f" />
<text x="545" y="73" text-anchor="middle" font-size="6" fill="#fff">Me</text>
<circle cx="565" cy="70" r="5" fill="#b53030" stroke="#7a1f1f" />
<text x="565" y="73" text-anchor="middle" font-size="6" fill="#fff">Me</text>
<circle cx="585" cy="70" r="5" fill="#b53030" stroke="#7a1f1f" />
<text x="585" y="73" text-anchor="middle" font-size="6" fill="#fff">Me</text>
<text x="550" y="60" text-anchor="middle" font-size="8">Methylated CpGs</text>
<rect x="620" y="80" width="90" height="20" fill="#e8d5d5" stroke="#a33" stroke-width="1.5" />
<text x="665" y="94" text-anchor="middle" font-size="9">Gene body</text>
<rect x="530" y="130" width="140" height="26" fill="#fbe4e4" stroke="#b53030" stroke-width="1.5" />
<text x="600" y="148" text-anchor="middle" font-size="10">Compact chromatin - silenced</text>
</svg>

---

### Genomic Imprinting

**Example**

Genomic imprinting is a parent-of-origin-specific gene expression pattern established through differential DNA methylation of the maternal and paternal alleles, such that only one parental copy of an imprinted gene is expressed while the other is silenced.

- Imprints are established in the germline (sperm or egg) via *de novo* methylation at specific **differentially methylated regions (DMRs)**, then maintained through the fertilized embryo's subsequent development via maintenance methylation
- Example: *Igf2* (insulin-like growth factor 2) is expressed only from the paternal allele in most tissues, while *H19* (a non-coding RNA gene at the same locus) is expressed only from the maternal allele — regulated by a shared, differentially methylated insulator element that controls CTCF binding in a parent-of-origin-specific manner
- Disruption of normal imprinting patterns is implicated in several human developmental disorders (e.g., Prader-Willi and Angelman syndromes, both associated with the same chromosomal region but arising from loss of paternal versus maternal gene function respectively)

---

### X-Chromosome Inactivation

In female mammals, one of the two X chromosomes is transcriptionally silenced to achieve dosage compensation relative to males (XY). DNA methylation contributes to the stable, long-term maintenance phase of this silencing:

1. The long non-coding RNA **Xist** is upregulated from the future-inactive X chromosome and coats that chromosome in *cis*
2. Xist coating recruits Polycomb repressive complexes and other silencing factors, initiating chromosome-wide transcriptional repression
3. DNA methylation is subsequently established at promoter CpG islands across the inactive X, providing long-term, mitotically stable maintenance of silencing that persists through subsequent cell divisions, independent of continued Xist expression at every individual locus

---

### DNA Methylation in Cancer

Cancer genomes frequently exhibit two seemingly opposite methylation abnormalities simultaneously:

- **Promoter hypermethylation** of specific tumor suppressor gene CpG islands, silencing genes that would otherwise restrain proliferation (e.g., hypermethylation of the *MLH1* mismatch repair gene promoter in some colorectal cancers)
- **Global genomic hypomethylation**, particularly at repetitive elements and transposons, associated with genomic instability and inappropriate activation of normally silenced repetitive sequences

[Inference] The relative causal contribution of these methylation changes versus other co-occurring genetic and epigenetic alterations in tumor initiation and progression varies substantially by cancer type and is generally established through integrated genomic studies rather than methylation status considered in isolation.

---

### Common Pitfalls / Clarifications

- DNA methylation is not the only mechanism silencing a gene — it typically acts in concert with repressive histone modifications (H3K9me3, H3K27me3) and chromatin compaction, and promoter methylation status alone does not universally predict expression state without considering these coordinated layers
- Gene body methylation and promoter methylation have different, sometimes opposite, functional associations — while promoter CpG island methylation is strongly associated with silencing, methylation within the gene body of actively transcribed genes is a well-documented phenomenon with a distinct, less straightforwardly repressive functional relationship, an important nuance often omitted in simplified treatments
- Maintenance methylation (DNMT1) and *de novo* methylation (DNMT3A/3B) are mechanistically and functionally distinct — DNMT1 alone cannot establish a new methylation pattern on previously unmethylated DNA; it requires an existing hemimethylated template, meaning new methylation marks require *de novo* enzyme activity at some point in the cell lineage's history
- 5-methylcytosine is not a permanent, irreversible mark — active DNA demethylation pathways exist (notably via TET enzyme-mediated oxidation of 5mC to 5-hydroxymethylcytosine and further oxidized intermediates, followed by base excision repair), and passive dilution of methylation also occurs across replication cycles when maintenance methylation is incomplete or absent

**Related Topics**

- Histone modifications and their functional interplay with DNA methylation
- Genomic imprinting and differentially methylated regions
- X-chromosome inactivation and Xist-mediated silencing
- TET enzymes and active DNA demethylation pathways
- CpG islands and promoter architecture in gene regulation
- Epigenetic dysregulation in cancer (hypermethylation and hypomethylation)
- Transgenerational epigenetic inheritance and germline reprogramming