## Microarrays


### Overview

Microarrays are solid-support platforms (typically glass slides or silicon chips) containing thousands to millions of immobilized nucleic acid probes arranged in a defined grid, used to simultaneously measure the abundance of many nucleic acid targets — most commonly mRNA transcripts, but also DNA copy number, SNPs, and protein analytes in specialized formats. Detection relies on sequence-specific hybridization between labeled sample-derived nucleic acids and complementary immobilized probes, quantified via fluorescence.

### Core Principle: Hybridization-Based Detection

**Key Points**

- **Probe design**: Short (25–60 nt) or longer cDNA-derived oligonucleotide sequences complementary to target transcripts are synthesized or spotted at fixed, known positions on the array surface.
- **Sample labeling**: Sample RNA/DNA is reverse-transcribed and/or amplified, incorporating fluorescent dyes (e.g., Cy3, Cy5) or biotin (detected via streptavidin-conjugated fluorophore) during synthesis.
- **Hybridization**: Labeled sample is applied to the array under controlled temperature and stringency conditions, allowing complementary sequences to anneal to their matching probes according to Watson-Crick base pairing.
- **Signal detection**: A laser scanner excites the fluorophores at each probe position, and emitted fluorescence intensity is captured as a quantitative proxy for target abundance.

$$I_{probe} \propto [\text{target}] \times \text{hybridization efficiency}$$

Signal intensity at a given probe spot is approximately proportional to target concentration within the array's dynamic range, though hybridization efficiency varies by probe sequence, GC content, and secondary structure — meaning cross-array and cross-probe comparisons require normalization rather than direct intensity comparison.

### Microarray Platform Types

**Key Points**

- **Spotted cDNA arrays**: Long double-stranded cDNA fragments robotically spotted onto glass slides; largely a legacy technology, historically used with two-color (Cy3/Cy5) competitive hybridization for direct sample-vs-reference comparison.
- **Oligonucleotide arrays (in situ synthesized)**: Short oligo probes synthesized directly on the chip surface using photolithography (e.g., Affymetrix GeneChip) or inkjet deposition (e.g., Agilent), typically using single-channel (one-color) detection with multiple probes per gene.
- **SNP genotyping arrays**: Probes designed to distinguish single-nucleotide allelic variants, used for genome-wide association studies (GWAS) and genotyping panels.
- **Comparative Genomic Hybridization (CGH) arrays**: Detect DNA copy-number variation by comparing test and reference genomic DNA hybridization ratios across probes tiled along the genome.
- **Tiling arrays**: Densely spaced probes covering entire genomic regions or chromosomes without regard to known gene annotation, historically used for novel transcript discovery and ChIP-chip experiments.
- **Protein/antibody microarrays**: Immobilized antibodies or antigens for multiplexed protein-level detection (distinct hybridization chemistry, included here for platform-family completeness).

### Experimental Workflow

**Example**

1. **RNA extraction and quality control**: Total RNA isolated from samples; integrity typically assessed via RNA Integrity Number (RIN) prior to labeling.
2. **cDNA synthesis and amplification**: Reverse transcription (often with T7 promoter-tagged primers for linear amplification protocols).
3. **Labeling**: In vitro transcription or direct incorporation of fluorescent/biotinylated nucleotides into amplified cRNA or cDNA.
4. **Fragmentation**: Labeled target is fragmented to optimal size for efficient hybridization kinetics.
5. **Hybridization**: Overnight incubation of labeled target with the array under controlled temperature/salt/formamide conditions.
6. **Washing and staining**: Removal of non-specifically bound material; secondary staining (e.g., streptavidin-phycoerythrin) for biotin-labeled platforms.
7. **Scanning**: Confocal laser scanning captures per-probe fluorescence intensity as a raw image (.DAT/.CEL file).
8. **Image processing and quantification**: Grid alignment, background subtraction, and intensity extraction per probe feature.
9. **Normalization**: Cross-array normalization (e.g., quantile normalization, RMA — Robust Multi-array Average) to remove technical variation and enable sample comparison.
10. **Statistical analysis**: Differential expression testing (e.g., moderated t-statistics via limma), clustering, and downstream pathway analysis.

### Data Analysis Considerations

**Key Points**

- **Background correction**: Non-specific binding and optical background must be subtracted before meaningful signal quantification.
- **Normalization methods**: RMA and MAS5 (for Affymetrix platforms), and loess/quantile normalization (for two-color arrays), correct for systematic technical variation across arrays and dye bias.
- **Probe-level vs. summary-level analysis**: Multiple probes per gene are typically summarized into a single expression value per gene per sample after background correction and normalization.
- **Batch effects**: Non-biological variation introduced by processing date, reagent lot, or operator; addressed via methods such as ComBat.
- **Multiple testing correction**: Given the large number of simultaneous statistical tests (one per gene/probe), false discovery rate control (e.g., Benjamini-Hochberg) is standard practice.

[Inference] Cross-hybridization — where probes bind partially complementary, non-target sequences — is a known source of noise whose magnitude depends on probe design stringency and is generally mitigated but not fully eliminated by modern probe design algorithms.

### Microarrays vs. RNA-Sequencing

**Key Points**

- **Dynamic range**: Microarrays have a comparatively limited dynamic range constrained by probe saturation and background fluorescence, whereas RNA-seq's digital read-count basis affords a substantially wider dynamic range.
- **Prior sequence knowledge**: Microarrays require pre-designed probes targeting known/annotated sequences, limiting discovery of novel transcripts, splice variants, or fusion events, which RNA-seq can detect de novo.
- **Cost and throughput**: Microarrays generally remain cheaper per sample for large, well-characterized organisms and are still used in clinical diagnostic contexts (e.g., FDA-cleared expression panels) due to established validation and lower per-sample cost at scale.
- **Absolute vs. relative quantification**: Microarray signal is inherently relative/comparative (particularly in two-color designs), while RNA-seq read counts more directly reflect absolute transcript abundance.

### Applications

**Key Points**

- **Differential gene expression profiling**: Comparing transcriptomes between conditions (disease vs. healthy, treated vs. untreated).
- **Clinical diagnostics**: FDA-cleared expression-based assays for cancer subtyping and prognosis (e.g., breast cancer recurrence-risk panels).
- **Genotyping and GWAS**: SNP arrays remain widely used for large-cohort genome-wide association studies due to cost-effectiveness at scale relative to whole-genome sequencing.
- **Copy number variation detection**: Array-CGH in clinical cytogenetics for detecting chromosomal deletions/duplications.
- **Pharmacogenomics**: Profiling expression signatures associated with drug response.

### Diagram: Two-Color Microarray Hybridization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Two-Color Microarray Hybridization (svg_diagram)</text>

<rect x="30" y="55" width="150" height="40" rx="6" fill="#e74c3c" opacity="0.85" />
<text x="105" y="80" text-anchor="middle" font-size="13" fill="#fff">Sample (Cy5-red)</text>
<rect x="30" y="110" width="150" height="40" rx="6" fill="#27ae60" opacity="0.85" />
<text x="105" y="135" text-anchor="middle" font-size="13" fill="#fff">Reference (Cy3-green)</text>

<line x1="180" y1="95" x2="260" y2="105" stroke="#333" stroke-width="2" />
<line x1="180" y1="130" x2="260" y2="115" stroke="#333" stroke-width="2" />
<polygon points="260,105 270,110 258,115" fill="#333" />
<rect x="270" y="90" width="110" height="40" rx="6" fill="#8e44ad" opacity="0.85" />
<text x="325" y="115" text-anchor="middle" font-size="12" fill="#fff">Combined + Hyb</text>
<line x1="380" y1="110" x2="440" y2="110" stroke="#333" stroke-width="2" />
<polygon points="440,110 450,115 440,120" fill="#333" />

<rect x="450" y="55" width="150" height="150" fill="#111" stroke="#333" />
<g font-size="0">

<circle cx="470" cy="75" r="6" fill="#e74c3c" />
<circle cx="495" cy="75" r="6" fill="#27ae60" />
<circle cx="520" cy="75" r="6" fill="#f1c40f" />
<circle cx="545" cy="75" r="6" fill="#e74c3c" />
<circle cx="570" cy="75" r="6" fill="#27ae60" />



```
<circle cx="470" cy="100" r="6" fill="#27ae60" />
<circle cx="495" cy="100" r="6" fill="#f1c40f" />
<circle cx="520" cy="100" r="6" fill="#e74c3c" />
<circle cx="545" cy="100" r="6" fill="#f1c40f" />
<circle cx="570" cy="100" r="6" fill="#27ae60" />

<circle cx="470" cy="125" r="6" fill="#f1c40f" />
<circle cx="495" cy="125" r="6" fill="#e74c3c" />
<circle cx="520" cy="125" r="6" fill="#27ae60" />
<circle cx="545" cy="125" r="6" fill="#e74c3c" />
<circle cx="570" cy="125" r="6" fill="#f1c40f" />

<circle cx="470" cy="150" r="6" fill="#e74c3c" />
<circle cx="495" cy="150" r="6" fill="#27ae60" />
<circle cx="520" cy="150" r="6" fill="#f1c40f" />
<circle cx="545" cy="150" r="6" fill="#27ae60" />
<circle cx="570" cy="150" r="6" fill="#e74c3c" />

<circle cx="470" cy="175" r="6" fill="#27ae60" />
<circle cx="495" cy="175" r="6" fill="#f1c40f" />
<circle cx="520" cy="175" r="6" fill="#e74c3c" />
<circle cx="545" cy="175" r="6" fill="#f1c40f" />
<circle cx="570" cy="175" r="6" fill="#27ae60" />
```

</g>

<text x="525" y="225" text-anchor="middle" font-size="12" fill="#333">Laser scan: relative intensity</text>

<text x="525" y="242" text-anchor="middle" font-size="11" fill="`#e74c3c`">Red = sample-enriched</text>

<text x="525" y="257" text-anchor="middle" font-size="11" fill="`#27ae60`">Green = reference-enriched</text>

<text x="525" y="272" text-anchor="middle" font-size="11" fill="`#f1c40f`">Yellow = equal expression</text>

</svg>

### Diagram: Microarray Data Processing Pipeline (svg_diagram)

```mermaid
flowchart TD
    A[RNA extraction and QC] --> B[Labeling: cDNA/cRNA synthesis]
    B --> C[Hybridization to array]
    C --> D[Wash and stain]
    D --> E[Laser scan: raw image .CEL/.DAT]
    E --> F[Probe intensity extraction]
    F --> G[Background correction]
    G --> H[Normalization: RMA/quantile/loess]
    H --> I[Probe-to-gene summarization]
    I --> J[Differential expression: limma/moderated t-test]
    J --> K[Multiple testing correction: FDR/Benjamini-Hochberg]
```

### Conclusion

Microarrays established the technological foundation for high-throughput, genome-scale expression profiling and remain in active use where cost, established clinical validation, and moderate dynamic range are sufficient. While RNA-sequencing has largely supplanted microarrays for discovery-oriented transcriptomic research due to its superior dynamic range and ability to detect novel transcripts, microarray platforms persist in clinical diagnostics, large-cohort genotyping, and settings where their lower cost and mature analytical pipelines remain advantageous.

### Related Topics

- RNA sequencing (RNA-seq) and differential expression analysis
- SNP arrays and genome-wide association studies (GWAS)
- Array comparative genomic hybridization (aCGH)
- ChIP-chip vs. ChIP-seq
- Probe design and cross-hybridization mitigation strategies
- limma and RMA normalization methodology
- Clinical gene expression diagnostic panels (e.g., prognostic cancer signatures)