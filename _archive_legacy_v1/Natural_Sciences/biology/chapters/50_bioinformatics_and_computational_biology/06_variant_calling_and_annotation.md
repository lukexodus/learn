## Variant Calling and Annotation


### Overview

Variant calling is the computational process of identifying positions where an individual's sequenced genome differs from a reference genome, producing a catalog of genetic variants (SNPs, insertions/deletions, structural variants). Variant annotation then assigns biological and clinical meaning to these variants — their genomic context, predicted functional consequence, and known disease associations.

### Variant Calling Pipeline Overview

#### Key Points

- **Input**: aligned sequencing reads (BAM/CRAM format) against a reference genome.
- **Output**: a list of variant positions and genotypes (VCF format).
- **Core principle**: at each genomic position, compare the bases observed in aligned reads against the reference base, applying statistical models to distinguish true variants from sequencing errors and alignment artifacts.

### Standard Pipeline Stages

```mermaid
flowchart TD
    A[Raw Sequencing Reads - FASTQ] --> B[Quality Control - FastQC]
    B --> C[Read Alignment - BWA-MEM]
    C --> D[Mark Duplicates - Picard/samtools]
    D --> E[Base Quality Score Recalibration - BQSR]
    E --> F[Variant Calling - GATK HaplotypeCaller/DeepVariant]
    F --> G[Joint Genotyping across samples]
    G --> H[Variant Filtering - VQSR/hard filters]
    H --> I[Variant Annotation - VEP/ANNOVAR/SnpEff]
    I --> J[Clinical/Research Interpretation]
```

### 1. Preprocessing

- **Quality control**: raw reads are assessed for base quality, adapter contamination, and GC bias (e.g., via FastQC) prior to alignment.
- **Alignment**: reads are mapped to the reference genome using an aligner such as BWA-MEM, producing a SAM/BAM file.
- **Duplicate marking**: PCR and optical duplicates arising from library preparation are flagged (not removed) so downstream tools can exclude them from variant evidence, preventing artificial inflation of variant confidence from duplicated reads.
- **Base Quality Score Recalibration (BQSR)**: empirically adjusts reported base quality scores using a model of known covariates (e.g., machine cycle, sequence context), correcting systematic errors in the sequencer's own quality estimates.

### 2. Variant Calling Algorithms

#### Statistical/Probabilistic Callers

- **GATK HaplotypeCaller**: performs local de novo assembly of active regions (regions showing evidence of variation) into candidate haplotypes, then uses a pair-HMM to compute per-read likelihoods for each haplotype and a Bayesian genotype likelihood model to call genotypes. This local reassembly approach improves accuracy around indels compared to simple pileup-based calling.
- **bcftools mpileup/call**: pileup-based approach that summarizes aligned bases per position directly and applies a Bayesian model for genotype likelihood; computationally lighter than haplotype-based assembly approaches.
- **FreeBayes**: haplotype-based Bayesian caller similar in philosophy to HaplotypeCaller, commonly used in non-GATK pipelines.

#### Deep Learning-Based Callers

- **DeepVariant** (Google): converts the pileup of aligned reads at each candidate site into an image-like tensor representation and applies a convolutional neural network trained to classify genotypes, achieving competitive or superior accuracy to traditional statistical callers on benchmark datasets. [Inference: relative accuracy rankings between specific callers shift with sequencing platform, depth, and benchmark version, so this should not be read as a fixed universal ranking]

### The Bayesian Genotype Likelihood Model

Statistical variant callers estimate the posterior probability of each possible genotype $G$ given the observed read data $D$:

$$P(G \mid D) = \frac{P(D \mid G) \, P(G)}{P(D)}$$

where $P(D \mid G)$ is the genotype likelihood (probability of observing the read data given a true genotype, incorporating base error rates), and $P(G)$ is the prior probability of the genotype (often derived from population allele frequency assumptions under Hardy-Weinberg equilibrium).

### Genotype Likelihood Visualization (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" font-size="15" text-anchor="middle" font-weight="bold">Pileup at a Candidate SNP Site (svg_diagram)</text>

<text x="60" y="55" font-size="11">Reference:</text>

<text x="200" y="55" font-size="13" font-family="monospace">...ACGTAGCTA...</text>

<text x="60" y="90" font-size="11">Read 1:</text>

<text x="200" y="90" font-size="13" font-family="monospace">...ACGT<tspan fill="`#b91c1c`" font-weight="bold">G</tspan>GCTA...</text>

<text x="60" y="115" font-size="11">Read 2:</text>

<text x="200" y="115" font-size="13" font-family="monospace">...ACGT<tspan fill="`#b91c1c`" font-weight="bold">G</tspan>GCTA...</text>

<text x="60" y="140" font-size="11">Read 3:</text>

<text x="200" y="140" font-size="13" font-family="monospace">...ACGTAGCTA...</text>

<text x="60" y="165" font-size="11">Read 4:</text>

<text x="200" y="165" font-size="13" font-family="monospace">...ACGT<tspan fill="`#b91c1c`" font-weight="bold">G</tspan>GCTA...</text>

<rect x="30" y="195" width="620" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="340" y="215" font-size="11" text-anchor="middle">3/4 reads support alt allele G; reference base is A</text>
<text x="340" y="232" font-size="11" text-anchor="middle">Genotype likelihood model estimates P(0/1 het) vs P(1/1 hom-alt) vs P(0/0 hom-ref)</text>
</svg>

### 3. Joint Genotyping and Filtering

- **Joint genotyping**: when calling variants across a cohort, calling all samples together (rather than independently) improves sensitivity at low-coverage sites and enables consistent genotype calls across the cohort, since evidence from all samples informs the site-level model.
- **Variant Quality Score Recalibration (VQSR)**: a machine learning-based filtering approach (used in GATK) that models the distribution of known-good (e.g., in dbSNP/HapMap) versus novel variants across multiple quality annotations, assigning a calibrated confidence score rather than relying on fixed hard thresholds.
- **Hard filtering**: applies fixed thresholds on annotations such as read depth (DP), quality by depth (QD), strand bias (FS), and mapping quality (MQ); simpler but less adaptive than VQSR, often used when cohort size is too small for VQSR's model training.

### VCF Format Structure



```
##fileformat=VCFv4.2
#CHROM  POS      ID    REF  ALT  QUAL  FILTER  INFO              FORMAT      SAMPLE1
chr17   43094692 .     G    A    99    PASS    DP=45;AF=0.5      GT:DP:GQ    0/1:45:99
```

- **CHROM/POS**: genomic location of the variant.
- **REF/ALT**: reference and alternate allele(s).
- **QUAL**: Phred-scaled probability that the site is not variant (higher is more confident).
- **FILTER**: PASS or a code indicating which filter criterion failed.
- **GT**: genotype (e.g., 0/1 = heterozygous, 1/1 = homozygous alternate, relative to listed alleles).

### Variant Types

| Type | Description | Typical Caller Approach |
| --- | --- | --- |
| SNP | Single nucleotide substitution | Pileup or haplotype-based |
| Indel | Small insertion/deletion (typically <50 bp) | Haplotype-based (assembly benefits accuracy) |
| Structural Variant (SV) | Large deletions, duplications, inversions, translocations (>50 bp) | Read-pair/split-read/depth-based (e.g., Manta, DELLY) |
| Copy Number Variant (CNV) | Gain/loss of genomic segments | Read-depth-based (e.g., CNVnator, GATK gCNV) |

### 4. Variant Annotation

Once variants are called, annotation tools assign biological context:

**Key Points**

- **Genomic context**: whether a variant falls in a coding exon, intron, UTR, splice site, or intergenic region.
- **Functional consequence prediction**: for coding variants, classification as synonymous, missense, nonsense, or frameshift, based on the effect on the encoded protein.
- **Population frequency**: allele frequency in reference population databases (e.g., gnomAD), used to help distinguish common benign variation from rare, potentially pathogenic variants.
- **Pathogenicity prediction**: computational scores (e.g., CADD, SIFT, PolyPhen-2) estimating the likely deleteriousness of a variant based on sequence conservation and biochemical properties.
- **Clinical significance**: cross-referencing against curated clinical databases (e.g., ClinVar) for prior evidence of disease association.

### Common Annotation Tools

- **VEP (Variant Effect Predictor)**: Ensembl's widely used annotation tool, providing consequence prediction, population frequencies, and clinical annotation integration.
- **ANNOVAR**: command-line annotation tool supporting a wide range of gene-based, region-based, and filter-based annotation databases.
- **SnpEff**: fast variant annotation and effect prediction tool, commonly used in RNA-seq and cancer genomics pipelines.

### Annotation Workflow

```mermaid
flowchart LR
    A[Filtered VCF] --> B[Gene/Transcript Overlap - VEP/ANNOVAR]
    B --> C[Coding Consequence Classification]
    A --> D[Population Frequency Lookup - gnomAD]
    A --> E[Pathogenicity Scores - CADD/SIFT/PolyPhen-2]
    A --> F[Clinical Database Lookup - ClinVar]
    C --> G[Annotated VCF]
    D --> G
    E --> G
    F --> G
    G --> H[Prioritized Variant List]
```

### Variant Prioritization Considerations

**Key Points**

- Rare variants (low or absent population frequency) with predicted high functional impact (e.g., loss-of-function, nonsense, frameshift) are typically prioritized in disease-gene discovery over common variants.
- Concordance across multiple in silico pathogenicity predictors is generally treated as stronger evidence than a single tool's score, though no computational predictor alone is considered sufficient for definitive clinical classification. [Inference: standards for combining evidence vary by clinical guideline framework, such as ACMG/AMP criteria]
- Variant calling accuracy is reduced in regions of low sequence complexity, high GC content, or segmental duplication, where alignment ambiguity increases false positive/negative rates.

### Command-Line Example: GATK Variant Calling

```bash
# Call variants per sample
gatk HaplotypeCaller \
  -R reference.fasta \
  -I sample.bam \
  -O sample.g.vcf.gz \
  -ERC GVCF

# Joint genotype across a cohort
gatk CombineGVCFs -R reference.fasta \
  -V sample1.g.vcf.gz -V sample2.g.vcf.gz \
  -O combined.g.vcf.gz

gatk GenotypeGVCFs -R reference.fasta \
  -V combined.g.vcf.gz \
  -O joint_genotyped.vcf.gz
```

### Structural Variant and CNV Calling

Distinct algorithmic strategies are needed for variants too large to be captured by standard local alignment/assembly:

- **Read-pair evidence**: discordant insert size or orientation between paired reads flags potential deletions, duplications, or inversions.
- **Split-read evidence**: reads spanning a breakpoint align in two separate segments, precisely localizing the breakpoint.
- **Read-depth evidence**: local deviations in sequencing coverage indicate copy number gains or losses.
- **Assembly-based evidence**: local or genome-wide de novo assembly can resolve complex SVs beyond the resolution of read-pair/split-read signals alone.

**Related Topics**

- Sequence alignment algorithms and BWA/Bowtie2 mechanics
- Hardy-Weinberg equilibrium and population genetics
- ACMG/AMP variant classification guidelines
- Structural variant callers (Manta, DELLY, LUMPY)
- Pharmacogenomics and clinical variant interpretation
- Whole-exome vs. whole-genome sequencing design trade-offs