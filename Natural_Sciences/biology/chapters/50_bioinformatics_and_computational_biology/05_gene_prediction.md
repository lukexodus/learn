## Gene Prediction


### Overview

Gene prediction is the computational process of identifying the locations and structures of genes within a genomic sequence — determining where protein-coding regions, exon-intron boundaries, regulatory elements, and non-coding RNA genes lie. It is a foundational step in genome annotation, converting raw assembled sequence into a biologically interpretable map of functional elements.

### The Gene Prediction Problem

A eukaryotic gene's coding sequence is typically discontinuous, interrupted by introns that are spliced out during mRNA processing, and flanked by regulatory sequences (promoters, untranslated regions) that are not themselves translated. Gene prediction must therefore identify not just "coding vs. non-coding" sequence but structural features:

- Transcription start/end sites
- 5' and 3' untranslated regions (UTRs)
- Start and stop codons
- Splice donor (5') and acceptor (3') sites at exon-intron boundaries
- Reading frame continuity across exons

### Two Principal Approaches

#### 1. Ab Initio (Intrinsic) Prediction

Predicts genes using only statistical patterns within the genomic sequence itself, without reference to external evidence, based on learned sequence signals.

**Key Points**

- **Coding statistics**: exons exhibit non-random codon usage bias and characteristic hexamer/k-mer frequency patterns distinct from non-coding sequence, exploited via Markov chain models.
- **Signal detection**: short, degenerate consensus motifs mark functional boundaries — e.g., splice donor sites typically begin with the dinucleotide GT and acceptor sites typically end with AG (the "GT-AG rule" for canonical splice sites).
- **Statistical models**: most ab initio predictors use Hidden Markov Models (HMMs) or Generalized HMMs (GHMMs) that model a gene as a sequence of states (exon, intron, intergenic, UTR) with learned transition and emission probabilities.
- **Requires species-specific training**: model parameters (codon usage tables, splice site weight matrices) must be trained on a set of known genes from the target organism or a closely related one; using a poorly matched training set degrades accuracy substantially.

#### 2. Evidence-Based (Extrinsic) Prediction

Incorporates external experimental evidence to guide or constrain predictions.

- **RNA-seq alignment**: spliced-read alignment against the genome directly reveals exon boundaries and splice junctions from observed transcription.
- **Protein/cDNA/EST alignment**: aligning known proteins or expressed sequence tags from the same or related species anchors predictions in observed homology.
- **Comparative genomics**: conserved sequence blocks across related species' genomes (synteny/conservation-based evidence) help distinguish functional exons from neutral sequence.

Most modern high-quality annotation pipelines combine both approaches, using evidence-based data where available and falling back on or supplementing with ab initio prediction in evidence-sparse regions.

### Gene Structure Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 220">
<text x="450" y="20" font-size="16" text-anchor="middle" font-weight="bold">Eukaryotic Gene Structure (svg_diagram)</text>
<line x1="30" y1="100" x2="870" y2="100" stroke="#333" stroke-width="1.5" />
<rect x="60" y="80" width="60" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="140" font-size="10" text-anchor="middle">5' UTR</text>
<rect x="120" y="80" width="90" height="40" fill="#166534" stroke="#0f3d1f" />
<text x="165" y="140" font-size="10" text-anchor="middle">Exon 1</text>
<path d="M 210 100 Q 260 60 310 100" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4,2" />
<text x="260" y="55" font-size="9" text-anchor="middle">Intron 1 (GT...AG)</text>
<rect x="310" y="80" width="90" height="40" fill="#166534" stroke="#0f3d1f" />
<text x="355" y="140" font-size="10" text-anchor="middle">Exon 2</text>
<path d="M 400 100 Q 450 60 500 100" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4,2" />
<text x="450" y="55" font-size="9" text-anchor="middle">Intron 2 (GT...AG)</text>
<rect x="500" y="80" width="90" height="40" fill="#166534" stroke="#0f3d1f" />
<text x="545" y="140" font-size="10" text-anchor="middle">Exon 3</text>
<rect x="590" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="625" y="140" font-size="10" text-anchor="middle">3' UTR</text>

<text x="90" y="165" font-size="9" text-anchor="middle" fill="#555">TSS</text>

<text x="120" y="165" font-size="9" text-anchor="middle" fill="#555">ATG</text>

<text x="590" y="165" font-size="9" text-anchor="middle" fill="#555">Stop</text>

<text x="660" y="165" font-size="9" text-anchor="middle" fill="#555">PolyA</text>

<text x="450" y="195" font-size="10" text-anchor="middle" fill="#555">Coding exons (green) interrupted by introns; UTRs (blue) flank the CDS</text>

</svg>

### Hidden Markov Model Formalism

Gene structure is modeled as a sequence of hidden states $q_1, q_2, \ldots, q_T$ (e.g., intergenic, exon, intron) generating the observed sequence, with parameters trained via maximum likelihood on annotated training genes:

$$P(Q, O) = P(q_1) \prod_{t=2}^{T} P(q_t \mid q_{t-1}) \prod_{t=1}^{T} P(o_t \mid q_t)$$

where $Q$ is the hidden state path, $O$ is the observed sequence, $P(q_t \mid q_{t-1})$ is the state transition probability, and $P(o_t \mid q_t)$ is the emission probability. The Viterbi algorithm finds the most probable state path, corresponding to the predicted gene structure, in $O(T \cdot N^2)$ time for $N$ states and sequence length $T$.

### Common Ab Initio Gene Predictors

- **GENSCAN**: one of the earliest widely used GHMM-based predictors for vertebrate genomes.
- **AUGUSTUS**: GHMM-based predictor supporting both ab initio and evidence-integrated (hints-based) modes; widely used across eukaryotic genome projects.
- **GeneMark**: uses inhomogeneous Markov chain models; GeneMark-ES/ET support self-training without a curated training set, useful for newly sequenced, poorly characterized genomes.
- **SNAP**: lightweight HMM-based gene predictor commonly used within annotation pipelines like MAKER.
- **Glimmer**: widely used for prokaryotic gene prediction, exploiting interpolated Markov models suited to the simpler intron-free gene structure of bacteria/archaea.

### Prokaryotic vs. Eukaryotic Gene Prediction

| Feature | Prokaryotic | Eukaryotic |
| --- | --- | --- |
| Introns | Rare/absent | Common |
| Gene density | High (~85-90% coding) | Lower (often <5% coding in mammals) |
| Splice site detection needed | No | Yes |
| Operons | Common (multi-gene transcripts) | Rare |
| Typical tools | Glimmer, Prodigal, GeneMark | AUGUSTUS, GENSCAN, BRAKER |
| Relative difficulty | Lower | Substantially higher |

### Evidence-Integrated Annotation Pipelines

Modern genome annotation typically combines ab initio prediction with RNA-seq and protein evidence in an integrated pipeline rather than relying on either alone.

```mermaid
flowchart TD
    A[Genome Assembly] --> B[RNA-seq Alignment - e.g. STAR/HISAT2]
    A --> C[Protein/cDNA Alignment - e.g. exonerate/spaln]
    A --> D[Repeat Masking - e.g. RepeatMasker]
    B --> E[Splice Junction Evidence]
    C --> F[Homology Evidence]
    D --> G[Masked Genome]
    E --> H[AUGUSTUS/BRAKER Evidence-Guided Prediction]
    F --> H
    G --> H
    H --> I[Consensus Gene Models]
    I --> J[Functional Annotation - BLAST/InterProScan]
```

### BRAKER: A Modern Automated Pipeline

BRAKER combines GeneMark-ET/ES (self-training ab initio prediction) with AUGUSTUS (trained using RNA-seq-derived hints), enabling largely automated, high-quality annotation of newly sequenced eukaryotic genomes without requiring a pre-existing curated training gene set — a substantial practical advantage for non-model organisms.

### Repeat Masking as a Prerequisite

**Key Points**

- Transposable elements and other repetitive DNA can closely mimic coding sequence statistics or introduce spurious signal, so genomes are typically repeat-masked (e.g., with RepeatMasker using a repeat library) prior to gene prediction.
- "Soft-masking" (lowercasing repeats) rather than "hard-masking" (replacing with N) is generally preferred for modern pipelines, since it retains sequence information that can still contribute to alignment evidence while flagging low-confidence regions to the predictor.

### Non-Coding RNA Gene Prediction

Distinct tools and models are used for genes that do not encode protein:

- **tRNAscan-SE**: predicts transfer RNA genes using covariance models capturing secondary structure.
- **Infernal/Rfam**: covariance-model-based search against curated non-coding RNA family models (rRNA, snoRNA, miRNA precursors, riboswitches).
- **miRDeep2**: predicts microRNA genes from small RNA sequencing data.

### Evaluating Gene Prediction Accuracy

**Key Points**

- **Sensitivity**: proportion of true exons/genes correctly predicted.
- **Specificity**: proportion of predicted exons/genes that are correct.
- Accuracy is commonly assessed at multiple levels — nucleotide, exon, and full transcript/gene structure — since a prediction can be correct at the nucleotide level while still misassigning exon boundaries or missing an isoform entirely.
- Prediction accuracy is generally lower for genomes with sparse training data, unusual codon usage, or high intron density/complexity relative to well-studied model organisms. [Inference: the specific magnitude of accuracy loss is organism- and pipeline-dependent]

### Practical Workflow Considerations

**Key Points**

- Newly sequenced, non-model organism with no training set available → GeneMark-ES/ET (self-training) or BRAKER pipeline
- Well-studied model organism with abundant RNA-seq data → Evidence-guided AUGUSTUS or a full pipeline like MAKER integrating multiple evidence sources
- Prokaryotic genome → Prodigal or Glimmer (introns not a concern)
- Non-coding RNA annotation → Infernal against Rfam, supplemented by tRNAscan-SE

**Related Topics**

- Hidden Markov Models and the Viterbi algorithm
- RNA-seq spliced alignment (STAR, HISAT2)
- Genome annotation pipelines (MAKER, BRAKER)
- Repeat identification and masking (RepeatMasker, RepeatModeler)
- Non-coding RNA prediction and Rfam covariance models
- Comparative genomics and synteny-based annotation transfer