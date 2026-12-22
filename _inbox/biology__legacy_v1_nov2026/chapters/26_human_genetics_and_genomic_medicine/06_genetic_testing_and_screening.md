## Genetic Testing and Screening


Genetic testing and screening comprise the laboratory and clinical methods used to detect inherited or acquired variation in chromosomes, genes, transcripts, proteins, and metabolites. The goals are to diagnose disease, predict risk, identify carriers, guide therapy, and inform reproductive decisions. This reference covers the conceptual framework, laboratory technologies, statistical foundations, major clinical applications, variant interpretation, quality systems, and ethical considerations.

### Overview and Definitions

**Key Points**

- **Genetic test**: an analysis of DNA, RNA, chromosomes, proteins, or metabolites to detect heritable or somatic alterations associated with a phenotype or disease risk.
- **Genetic screening**: testing offered to a defined population or group without necessarily suspecting disease in any individual, to identify those at increased risk who then need further evaluation.
- **Germline variant**: present in essentially all cells and heritable (inherited or arising in a gamete or early zygote).
- **Somatic variant**: acquired in a subset of cells during life and not passed to offspring. It is central to oncology testing.
- **Penetrance**: the proportion of individuals carrying a genotype who show the associated phenotype.
- **Expressivity**: the range or severity of phenotype among individuals with the same genotype.
- **Genotype-phenotype correlation**: the degree to which a specific variant predicts clinical features.
- **Mendelian (monogenic) versus multifactorial conditions**: monogenic disorders are driven largely by variants at a single locus. Multifactorial conditions arise from many common variants plus environment, so tests give probabilistic rather than deterministic results.

### Testing Versus Screening

| Feature | Diagnostic Testing | Screening |
| --- | --- | --- |
| Population | Symptomatic or high-suspicion individuals | Asymptomatic, defined population |
| Goal | Confirm or exclude a specific condition | Stratify risk; identify who needs further testing |
| Typical metric emphasis | High specificity and analytic accuracy | High sensitivity and acceptable false-positive rate |
| Result nature | Definitive (within test limits) | Probabilistic ("screen positive" or "screen negative") |
| Follow-up | Management and counseling | Confirmatory diagnostic testing if screen-positive |
| Examples | Karyotype, exome sequencing in a child with developmental delay | Newborn bloodspot screening, cell-free DNA aneuploidy screening, carrier panels |

A negative screen reduces but never eliminates risk. The remaining probability is called **residual risk**.

### Taxonomy of Genetic Tests by Clinical Purpose

| Category | Purpose | Example |
| --- | --- | --- |
| Diagnostic | Confirm or establish a diagnosis in a symptomatic person | Exome sequencing for unexplained epilepsy |
| Predictive / presymptomatic | Identify future disease risk in an unaffected person | *HTT* CAG repeat testing for Huntington disease; *BRCA1/2* testing |
| Carrier | Identify unaffected heterozygotes for recessive or X-linked conditions | Cystic fibrosis (*CFTR*), spinal muscular atrophy (*SMN1*) panels |
| Prenatal | Assess fetal chromosomal or genetic status | Cell-free DNA screening; amniocentesis with microarray |
| Preimplantation (PGT) | Test embryos before transfer in IVF | PGT-M for a familial pathogenic variant |
| Newborn screening | Detect treatable conditions early | Phenylketonuria, severe combined immunodeficiency |
| Pharmacogenomic | Predict drug response or adverse reactions | *HLA-B*57:01* before abacavir |
| Somatic / tumor | Guide cancer therapy and prognosis | *EGFR* variants in lung adenocarcinoma |
| Susceptibility / risk | Estimate risk for common complex disease | Polygenic risk scores |
| Forensic / identity / relationship | Identification and kinship | STR profiling; paternity testing |
| Population genomic screening | Identify actionable genotypes in unselected individuals | Screening for *BRCA1/2*, Lynch syndrome, and familial hypercholesterolemia genes |

### Test Performance and Interpretation Metrics

**Evaluation framework (ACCE model)**

- **Analytic validity**: how accurately the test measures the intended analyte or variant (accuracy, precision, reproducibility, limit of detection).
- **Clinical validity**: how well the test result associates with the phenotype or disease (clinical sensitivity, clinical specificity, predictive values, penetrance).
- **Clinical utility**: whether using the test improves health outcomes or clinical decisions.
- **Ethical, legal, and social implications**: privacy, discrimination, autonomy, and equity.

**Core statistical definitions**

Let $TP$, $FP$, $TN$, $FN$ denote true positives, false positives, true negatives, and false negatives.

$$Se=\frac{TP}{TP+FN}\qquad Sp=\frac{TN}{TN+FP}$$



$$PPV=\frac{TP}{TP+FP}\qquad NPV=\frac{TN}{TN+FN}$$

Likelihood ratios link pre-test and post-test probability through Bayes' theorem in odds form:

$$LR^{+}=\frac{Se}{1-Sp}\qquad LR^{-}=\frac{1-Se}{Sp}$$



$$\text{Post-test odds}=\text{Pre-test odds}\times LR$$

Predictive values depend strongly on **prevalence**. A highly specific test can still have a modest PPV when the condition is rare.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img">
<title>Screening Test Outcome Matrix (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Screening Test Outcome Matrix (svg_diagram)</text>
<text x="280" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Condition present</text>
<text x="510" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Condition absent</text>
<text x="160" y="130" text-anchor="end" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Test positive</text>
<text x="160" y="230" text-anchor="end" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Test negative</text>
<rect x="170" y="80" width="220" height="90" fill="#d4edda" stroke="#333333" />
<rect x="400" y="80" width="220" height="90" fill="#f8d7da" stroke="#333333" />
<rect x="170" y="180" width="220" height="90" fill="#f8d7da" stroke="#333333" />
<rect x="400" y="180" width="220" height="90" fill="#d4edda" stroke="#333333" />
<text x="280" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">True Positive (TP)</text>
<text x="280" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Affected, detected</text>
<text x="510" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">False Positive (FP)</text>
<text x="510" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unaffected, flagged</text>
<text x="280" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">False Negative (FN)</text>
<text x="280" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Affected, missed</text>
<text x="510" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">True Negative (TN)</text>
<text x="510" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unaffected, cleared</text>
<text x="320" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensitivity = TP/(TP+FN) | Specificity = TN/(TN+FP)</text>
<text x="320" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PPV = TP/(TP+FP) | NPV = TN/(TN+FN)</text>
</svg>

**Example**

A cell-free DNA screen for trisomy 21 has a sensitivity of 99% and a specificity of 99.9%. The prevalence in the screened pregnancies is 1 in 500 (0.2%). Applied to 100,000 pregnancies:

```python
def screening_metrics(prevalence, sensitivity, specificity, n=100_000):
    affected = n * prevalence
    unaffected = n - affected
    tp = affected * sensitivity
    fn = affected - tp
    fp = unaffected * (1 - specificity)
    tn = unaffected - fp
    return {
        "TP": tp, "FN": fn, "FP": fp, "TN": tn,
        "PPV": tp / (tp + fp),
        "NPV": tn / (tn + fn),
    }

for k, v in screening_metrics(0.002, 0.99, 0.999).items():
    print(f"{k}: {v:.5f}")
```

**Output**

```text
TP: 198.00000
FN: 2.00000
FP: 99.80000
TN: 99700.20000
PPV: 0.66487
NPV: 0.99998
```

**Interpretation**: even with 99.9% specificity, only about 66% of positive screens are true positives at this prevalence. This is why a positive screening result requires confirmatory diagnostic testing (for example, amniocentesis) before irreversible decisions. Exact values depend on the assay, the population, and the condition. The numbers above are illustrative.

### Laboratory Technologies

| Technology | What It Detects | Typical Resolution | Key Limitations |
| --- | --- | --- | --- |
| G-banded karyotype | Aneuploidy, large structural rearrangements, balanced translocations | ~5–10 Mb | Requires dividing cells; misses small CNVs |
| FISH | Targeted deletions, duplications, translocations, aneuploidy (including interphase) | Probe-dependent (~kb–Mb) | Only tests targeted loci |
| Chromosomal microarray (CMA; array CGH / SNP array) | Copy-number variants genome-wide; SNP arrays also reveal regions of homozygosity and some uniparental disomy | ~25–100 kb (design-dependent) | Does not detect balanced rearrangements or point variants; variants of uncertain significance are common |
| PCR and allele-specific assays | Known point variants, small indels | Single nucleotide | Detects only variants it targets |
| Repeat-primed PCR / Southern blot / long-read sequencing | Repeat expansions (*FMR1*, *HTT*, *DMPK*) | Repeat-count dependent | Large expansions and mosaicism can be hard to size |
| Sanger sequencing | Small variants in targeted regions; confirmation | Single nucleotide | Low throughput; limited for mosaicism below ~15–20% |
| MLPA / qPCR / ddPCR | Exon-level deletions and duplications; copy number | Exon or locus | Targeted; probe-binding variants can cause artifacts |
| Methylation-specific assays (MS-MLPA, bisulfite methods) | Imprinting disorders (Prader-Willi, Angelman, Beckwith-Wiedemann) | CpG-site level | Requires disease-specific design |
| Targeted gene panels (NGS) | SNVs, indels, sometimes CNVs in curated genes | Single nucleotide | Gene content fixed at design time |
| Exome sequencing (ES) | Coding regions and splice sites (~1–2% of genome) | Single nucleotide | Uneven coverage; limited for structural, repeat, deep-intronic, and mitochondrial variation |
| Genome sequencing (GS) | Coding and noncoding SNVs, indels, structural variants, some repeats, mitochondrial DNA | Single nucleotide | Higher data volume; large number of variants to interpret |
| Long-read sequencing / optical genome mapping | Structural variants, repeat expansions, phasing, methylation (platform-dependent) | Platform-dependent | Higher cost per sample and evolving clinical validation (varies by laboratory) |
| RNA sequencing | Aberrant splicing, expression outliers, fusion transcripts | Transcript level | Tissue-specific expression; sample quality requirements |
| Tandem mass spectrometry and enzyme assays | Metabolites and enzyme activity (biochemical genetics) | Analyte-specific | Indirect; needs confirmatory molecular testing |

**Key Points**

- **Sequencing depth** (coverage) is the average number of reads covering each base. Higher depth improves detection of heterozygous and low-fraction (mosaic or somatic) variants.
- **Phred quality score** expresses base-call error probability: $Q=-10\log_{10}(P_{error})$. For example, $Q30$ corresponds to an error probability of 0.001.
- **Allelic dropout** (failure to amplify one allele because of a polymorphism under a primer) can cause false negatives or false homozygosity calls in PCR-based assays.
- **Homologous regions** (pseudogenes such as *SMN1/SMN2*, *CYP2D6/CYP2D7*, *PMS2/PMS2CL*, *GBA1/GBAP1*) complicate short-read alignment and often require specialized assays.

### Sequencing Workflow and Bioinformatics

```mermaid
flowchart TD
    A["Clinical question or indication"] --> B{"Purpose?"}
    B -->|"Population-level risk stratification"| C["Screening test"]
    B -->|"Confirm or exclude a specific condition"| D["Diagnostic test"]
    C --> E{"Screen result"}
    E -->|"Screen negative"| F["Routine care; residual risk remains"]
    E -->|"Screen positive"| G["Genetic counseling and confirmatory testing"]
    G --> D
    D --> H["Sample collection and informed consent"]
    H --> I["Laboratory analysis"]
    I --> J["Variant interpretation using ACMG/AMP criteria"]
    J --> K["Report: P, LP, VUS, LB, or B"]
    K --> L["Post-test counseling, management, and cascade testing"]
```

**Typical germline NGS analysis steps**

1. **Library preparation and sequencing**: fragment DNA, ligate adapters, optionally capture target regions, sequence.
2. **Read alignment** to a reference genome (for example, GRCh38).
3. **Duplicate marking** and quality control (coverage uniformity, contamination, sex check, relatedness).
4. **Variant calling** for SNVs and indels, plus separate callers for copy-number and structural variants.
5. **Annotation** with gene consequence, population allele frequency, in silico predictors, and database evidence.
6. **Filtering and prioritization** by frequency, inheritance model, and phenotype match.
7. **Classification, review, and reporting** by a qualified laboratory professional.

**Example**

```bash
# Illustrative germline short-variant workflow. Tools, versions, and flags vary by laboratory.
bwa mem -t 16 -R "@RG\tID:S1\tSM:S1\tPL:ILLUMINA" GRCh38.fa S1_R1.fastq.gz S1_R2.fastq.gz \
| samtools sort -@ 8 -o S1.sorted.bam -
gatk MarkDuplicates -I S1.sorted.bam -O S1.md.bam -M S1.dup_metrics.txt
samtools index S1.md.bam
gatk HaplotypeCaller -R GRCh38.fa -I S1.md.bam -O S1.g.vcf.gz -ERC GVCF
gatk GenotypeGVCFs -R GRCh38.fa -V S1.g.vcf.gz -O S1.vcf.gz
vep -i S1.vcf.gz --cache --offline --assembly GRCh38 --everything --vcf -o S1.vep.vcf
```

**Output** (a simplified, illustrative VCF record; coordinates and values are examples only):

```text
#CHROM  POS        ID  REF   ALT  QUAL  FILTER  INFO
chr7    117559590  .   ATCT  A    812   PASS    DP=64;AF=0.50;CSQ=frameshift_variant|CFTR
```

**Variant nomenclature** follows the Human Genome Variation Society (HGVS) standard. A transcript version must be specified, and the version number may differ between laboratories:

- `NM_000492.4(CFTR):c.1521_1523del` with protein consequence `p.(Phe508del)` is the common cystic fibrosis variant.
- `NM_000518.5(HBB):c.20A>T` with protein consequence `p.(Glu7Val)` is the sickle cell variant. Legacy literature calls it Glu6Val because the initiator methionine is not counted.

### Variant Interpretation and Classification

The **ACMG/AMP 2015 guideline** (American College of Medical Genetics and Genomics with the Association for Molecular Pathology) defines a five-tier system for germline sequence variants:

| Class | Meaning |
| --- | --- |
| Pathogenic (P) | Causes disease with high confidence |
| Likely pathogenic (LP) | Roughly ≥90% certainty of pathogenicity (as commonly operationalized) |
| Variant of uncertain significance (VUS) | Insufficient or conflicting evidence |
| Likely benign (LB) | Roughly ≥90% certainty of being benign |
| Benign (B) | Does not cause disease |

**Evidence categories**

| Strength | Pathogenic Codes | Examples of Evidence Type |
| --- | --- | --- |
| Very strong | PVS1 | Null variant (nonsense, frameshift, canonical splice, start-loss, exon deletion) in a gene where loss of function causes disease |
| Strong | PS1–PS4 | Same amino-acid change as a known pathogenic variant; confirmed de novo; functional studies; enrichment in affected cases |
| Moderate | PM1–PM6 | Mutational hotspot or functional domain; absent from population databases; in trans with a pathogenic variant (recessive); protein length change |
| Supporting | PP1–PP5 | Cosegregation with disease; missense in a gene with low benign missense rate; computational evidence; phenotype specificity |

| Strength | Benign Codes | Examples of Evidence Type |
| --- | --- | --- |
| Stand-alone | BA1 | Allele frequency too high for the disorder |
| Strong | BS1–BS4 | Frequency greater than expected; observed in healthy adults; functional studies show no effect; lack of segregation |
| Supporting | BP1–BP7 | Missense in a gene where truncating variants cause disease; synonymous variant with no predicted splice impact; computational evidence |

**Combining rules (summary)**

- **Pathogenic**: for example, 1 very strong plus at least 1 strong; or at least 2 strong.
- **Likely pathogenic**: for example, 1 very strong plus 1 moderate; or 1 strong plus 1–2 moderate; or at least 3 moderate.
- **Benign**: BA1 alone, or at least 2 strong benign criteria.
- **Likely benign**: 1 strong plus 1 supporting benign criterion, or at least 2 supporting.
- **VUS**: criteria not met, or pathogenic and benign evidence conflict.

Refinements from the ClinGen Sequence Variant Interpretation working group, gene-specific specifications, and a Bayesian point-based framework have been developed. Laboratories should follow their current validated versions.

**Key Points**

- A VUS is **not** an actionable result. Clinical decisions should not be based on a VUS alone. Reclassification occurs over time as evidence accumulates.
- Population databases (for example, gnomAD) and clinical databases (for example, ClinVar) are core resources. Underrepresentation of non-European ancestries in reference data can inflate VUS rates and cause misclassification in underrepresented groups.
- **Secondary (incidental) findings**: ACMG maintains a list of genes (roughly 80 or more, updated periodically) for which pathogenic variants found during exome or genome sequencing are recommended for return because they are medically actionable. Patient preferences and local policy vary.

### Prenatal Screening and Diagnosis

**Prenatal screening options**

| Test | Timing | Principle | Notes |
| --- | --- | --- | --- |
| First-trimester combined screen | ~10–14 weeks | Nuchal translucency ultrasound plus maternal serum markers (PAPP-A, free or total hCG) | Estimates risk of trisomy 21, 18, 13 |
| Quad screen | ~15–22 weeks | Serum AFP, hCG, unconjugated estriol, inhibin A | Also screens for neural tube defects (via AFP) |
| Cell-free DNA (cfDNA) screening, often called NIPT | From ~9–10 weeks | Sequencing of placenta-derived cell-free DNA fragments in maternal plasma | High sensitivity for trisomy 21; lower PPV for rare conditions; screening, not diagnosis |
| Detailed anatomy ultrasound | ~18–22 weeks | Structural assessment | Identifies anomalies that prompt diagnostic testing |

**cfDNA principles**

- Circulating cell-free DNA in maternal plasma is a mixture of maternal and placental (trophoblast-derived) fragments. The **fetal fraction** is the proportion of fragments of placental origin. A fraction below a laboratory-defined threshold (commonly around 4%) can produce a "no result" outcome.
- For counting-based methods, a chromosome-specific Z-score compares the sample's read proportion for a chromosome to a euploid reference distribution:

$$Z=\frac{x_{sample}-\mu_{ref}}{\sigma_{ref}}$$

A threshold such as $Z>3$ is often used to call aneuploidy (laboratory-specific).

- Reasons for discordant results include **confined placental mosaicism**, vanishing twin, maternal copy-number variants, maternal mosaicism, and rarely maternal malignancy.

**Prenatal diagnostic procedures**

| Procedure | Timing | Sample | Notes |
| --- | --- | --- | --- |
| Chorionic villus sampling (CVS) | ~10–13 weeks | Placental villi | Allows earlier diagnosis; confined placental mosaicism can complicate interpretation |
| Amniocentesis | Typically ≥15 weeks | Amniotic fluid (fetal cells) | Procedure-related loss risk is low; published estimates vary by period and setting |

Diagnostic samples can be analyzed by karyotype, chromosomal microarray, targeted molecular testing, or exome sequencing (for fetal anomalies). Professional guidelines (for example, from ACOG) recommend that all pregnant individuals be offered both screening and diagnostic options regardless of age, and that a positive screening result be followed by counseling and an offer of diagnostic testing.

### Preimplantation Genetic Testing

PGT is performed on a trophectoderm biopsy (several cells from the blastocyst's outer layer) after in vitro fertilization.

| Type | Abbreviation | Target |
| --- | --- | --- |
| For aneuploidy | PGT-A | Chromosome number |
| For monogenic disorders | PGT-M | A known familial pathogenic variant (often with linked-marker haplotyping) |
| For structural rearrangements | PGT-SR | Unbalanced chromosomal products of parental translocations or inversions |

**Key Points**

- Trophectoderm biopsy samples placental lineage cells, so results may not fully represent the inner cell mass. Embryo mosaicism complicates interpretation.
- Whole-genome amplification from a few cells introduces allelic dropout and amplification artifacts. Laboratories typically confirm with prenatal diagnosis.
- The clinical benefit of PGT-A for general IVF populations is debated. Evidence varies by maternal age and clinical setting.

### Carrier Screening

Carrier screening identifies unaffected heterozygotes for autosomal recessive and X-linked conditions so that couples can learn their reproductive risk. For an autosomal recessive condition, if both parents are carriers, each pregnancy has a 25% risk of an affected child.

**Population genetics foundation**

The **Hardy-Weinberg principle** states that, in an idealized randomly mating population, genotype frequencies follow $p^2+2pq+q^2=1$, where $p$ and $q$ are allele frequencies. For a rare autosomal recessive disease:

$$q\approx\sqrt{\text{incidence}}\qquad\text{carrier frequency}=2pq\approx 2q$$

**Example**

If a recessive disease has an incidence of 1 in 2,500, then $q=\sqrt{1/2500}=0.02$. The carrier frequency is approximately $2\times0.02\times0.98\approx0.039$ (about 1 in 25). The chance that a random couple are both carriers is about $(1/25)^2$, and the chance of an affected child is $(1/25)^2\times\tfrac{1}{4}=1/2500$, matching the incidence.

**Residual risk after a negative carrier test**

Because panels do not detect every pathogenic variant, a negative result leaves a small residual carrier risk, calculated with Bayes' theorem. With prior carrier probability $\pi$ and detection rate $d$:

$$\text{Residual risk}=\frac{\pi(1-d)}{\pi(1-d)+(1-\pi)}$$

```python
def residual_risk(prior, detection_rate):
    num = prior * (1 - detection_rate)
    return num / (num + (1 - prior))

r = residual_risk(prior=1/25, detection_rate=0.90)
print(f"Residual carrier risk: {r:.5f} (about 1 in {1/r:.0f})")
```

**Output**

```text
Residual carrier risk: 0.00415 (about 1 in 241)
```

**Common carrier screening targets**

| Condition | Gene / Mechanism | Technical Considerations |
| --- | --- | --- |
| Cystic fibrosis | *CFTR* variants | Panel detection rate varies by ancestry; sequencing improves yield |
| Spinal muscular atrophy | *SMN1* exon 7 copy number | Copy-number assay; "silent carriers" (2 copies on one chromosome, 0 on the other) are missed by copy count alone |
| Hemoglobinopathies | *HBB*, *HBA1/HBA2* | Hemoglobin electrophoresis or HPLC and CBC (MCV) guide testing; α-thalassemia deletions need dedicated assays |
| Fragile X syndrome | *FMR1* CGG repeat | Premutation roughly 55–200 repeats; full mutation >200; premutation carriers have risks of expansion in offspring |
| Tay-Sachs disease | *HEXA* | Enzyme assay and/or molecular testing; pseudodeficiency alleles confound |
| Duchenne muscular dystrophy | *DMD* (X-linked) | Large deletions/duplications are common, so CNV analysis is needed |

Professional societies have issued tiered or expanded panel recommendations (for example, an ACMG tiered approach for genes with higher carrier frequencies). Panel design, ethnicity-neutral versus ancestry-based approaches, and consanguinity considerations are determined by current guidance and the laboratory.

### Newborn Screening

Newborn screening (NBS) is a public-health program that tests essentially all newborns, typically from a heel-prick **dried blood spot** collected at about 24–48 hours of life, for conditions in which early treatment improves outcomes.

**Wilson and Jungner screening criteria (1968, widely adapted)** include that the condition is an important health problem, that a recognizable latent or early stage exists, that an accepted treatment is available, that a suitable test exists and is acceptable, and that case-finding is cost-effective and sustainable.

| Method | Conditions (Examples) |
| --- | --- |
| Tandem mass spectrometry (MS/MS) | Amino acid disorders (phenylketonuria), fatty acid oxidation disorders (MCAD deficiency), organic acidemias (measured via acylcarnitines and amino acids) |
| Enzyme assays | Galactosemia (GALT activity), biotinidase deficiency, some lysosomal storage disorders |
| Immunoassay | Congenital hypothyroidism (TSH/T4), congenital adrenal hyperplasia (17-OHP), cystic fibrosis (immunoreactive trypsinogen) |
| Molecular assays | Severe combined immunodeficiency (T-cell receptor excision circles, TRECs), spinal muscular atrophy (*SMN1* deletion), cystic fibrosis (second-tier *CFTR* panel) |
| Point-of-care physiology | Critical congenital heart disease (pulse oximetry), hearing loss (otoacoustic emissions or ABR) |

In the United States, the federal Recommended Uniform Screening Panel (RUSP) lists core and secondary conditions, and each state decides what to implement. The panel changes over time. Verify current listings. Other countries operate different national programs.

**Key Points**

- NBS is a screening process, so false positives occur. Second-tier testing (for example, DNA-based analysis after an elevated IRT) improves PPV.
- Genomic sequencing as an adjunct or alternative to biochemical NBS is under research evaluation in several pilot programs. Its harms, benefits, scalability, and optimal gene lists remain active areas of study.

### Diagnostic Testing in Pediatric and Adult Medicine

**Choosing a test**

| Clinical Presentation | Common First-Line Approach |
| --- | --- |
| Suspected aneuploidy (for example, Down syndrome features) | Karyotype or microarray |
| Developmental delay, intellectual disability, autism, or multiple congenital anomalies | Chromosomal microarray; exome or genome sequencing as first or second tier per guideline |
| Suspected single-gene disorder with distinctive phenotype | Targeted gene or small panel |
| Genetically heterogeneous phenotype (epilepsy, cardiomyopathy, hearing loss, inherited retinal disease) | Multigene panel or exome-based analysis |
| Suspected repeat expansion disorder | Repeat-specific assay |
| Suspected imprinting disorder | Methylation analysis |
| Suspected mitochondrial disease | Combined nuclear and mitochondrial DNA sequencing and biochemical studies |
| Critically ill infant with suspected genetic condition | Rapid exome or genome sequencing (turnaround of days) |

Diagnostic yield varies widely by indication, age, and laboratory. Published yields for exome or genome sequencing in pediatric neurodevelopmental and multiple-anomaly cohorts commonly fall in roughly the 25–40% range, with CMA yielding a lower fraction in similar populations. Individual results will differ.

**Trio analysis** (proband plus both parents) improves interpretation by identifying **de novo variants**, confirming **inheritance phase** (compound heterozygosity), and assessing segregation.

### Predictive and Presymptomatic Testing

Predictive testing identifies the genotype that confers risk of a later-onset condition in unaffected people.

**Example: Huntington disease (HD)**

HD results from a CAG trinucleotide repeat expansion in *HTT* (autosomal dominant).

| CAG Repeat Count | Interpretation |
| --- | --- |
| ≤26 | Normal |
| 27–35 | Intermediate (typically unaffected; may expand on transmission) |
| 36–39 | Reduced penetrance |
| ≥40 | Full penetrance |

**Key Points**

- HD predictive testing traditionally follows a structured protocol with multiple counseling sessions, psychological evaluation, and support persons, because there is no cure and the psychological impact can be significant.
- Testing of minors for adult-onset conditions with no childhood intervention is generally discouraged by professional guidelines, preserving the child's future autonomy.
- A positive predictive result for a dominantly inherited condition has implications for relatives (**cascade testing**). Each first-degree relative has a 50% prior chance of carrying the variant.

### Hereditary Cancer Genetics and Somatic Tumor Testing

**Germline (hereditary) testing**

| Syndrome | Genes (Examples) | Clinical Relevance |
| --- | --- | --- |
| Hereditary breast and ovarian cancer | *BRCA1*, *BRCA2*, *PALB2* and others | Elevated risk of breast, ovarian, pancreatic, and prostate cancer; risk-reducing surgery and PARP inhibitor eligibility |
| Lynch syndrome | *MLH1*, *MSH2*, *MSH6*, *PMS2*, *EPCAM* deletions | Colorectal, endometrial, and other cancers; colonoscopy surveillance |
| Familial adenomatous polyposis | *APC* | Many colorectal adenomas; early colectomy considerations |
| Li-Fraumeni syndrome | *TP53* | Broad early-onset cancer spectrum |

Published lifetime breast cancer risk estimates for *BRCA1/2* pathogenic variant carriers are substantially elevated, commonly cited in the ~55–72% range, and vary by study, family history, and population.

**Somatic (tumor) testing**

- Detects acquired variants, fusions, copy-number changes, and signatures that guide targeted therapy and immunotherapy (for example, *EGFR*, *ALK*, *BRAF*, *KRAS* alterations; microsatellite instability; tumor mutational burden; homologous recombination deficiency).
- **Liquid biopsy** analyzes circulating tumor DNA (ctDNA) from plasma for genotyping, minimal residual disease, and monitoring. Sensitivity depends on tumor shedding and variant allele fraction.
- Tumor sequencing can reveal incidental **germline** findings, so laboratories may use paired normal tissue or offer germline confirmation.
- Multi-cancer early detection blood tests are an evolving area. Their clinical utility, optimal populations, and screening performance are under active investigation [Unverified for any specific product].

### Pharmacogenomic Testing

Pharmacogenomics (PGx) uses germline variation in drug-metabolizing enzymes, transporters, and immune genes to predict response or adverse reactions. Evidence-based guidance is curated by consortia such as the Clinical Pharmacogenetics Implementation Consortium (CPIC) and in databases such as PharmGKB.

| Gene | Drug (Example) | Effect |
| --- | --- | --- |
| *CYP2C19* | Clopidogrel | Loss-of-function alleles reduce activation, increasing risk of cardiovascular events |
| *CYP2D6* | Codeine, tramadol | Ultrarapid metabolizers risk toxicity from excess active metabolite; poor metabolizers get little analgesia |
| *TPMT*, *NUDT15* | Thiopurines (azathioprine, mercaptopurine) | Reduced activity increases myelosuppression risk; dose reduction needed |
| *DPYD* | Fluoropyrimidines (5-FU, capecitabine) | Deficiency increases severe toxicity risk |
| *HLA-B*57:01* | Abacavir | Hypersensitivity reaction risk |
| *HLA-B*15:02* | Carbamazepine | Stevens-Johnson syndrome risk (strongest in some Asian ancestries) |
| *HLA-B*58:01* | Allopurinol | Severe cutaneous adverse reaction risk |
| *SLCO1B1* | Simvastatin | Reduced transporter function raises myopathy risk |
| *CYP2C9*, *VKORC1* | Warfarin | Influence dose requirements |

**Key Points**

- PGx star-allele calling relies on defined haplotype-to-function tables. Complex loci such as *CYP2D6* involve copy-number variation, hybrid genes, and pseudogene homology, so accurate genotyping requires specialized methods.
- Pre-emptive PGx panels can be reused across a patient's lifetime, but integration with electronic health records and clinical decision support determines real-world benefit.

### Population Genomic Screening and Polygenic Risk Scores

**Population genomic screening** offers testing for medically actionable genes to unselected adults. Targets often include *BRCA1/2*, Lynch syndrome genes, and familial hypercholesterolemia genes (*LDLR*, *APOB*, *PCSK9*). Many carriers have no family history, which supports the case for broader testing. Penetrance estimates from unselected populations can be lower than those from clinically ascertained families, and cost-effectiveness and implementation models remain active research topics.

**Polygenic risk scores (PRS)** estimate genetic predisposition to common diseases by summing weighted contributions of many variants:

$$PRS_j=\sum_{i=1}^{M}\beta_i G_{ij}$$

Here $\beta_i$ is the effect size of variant $i$ (often from a genome-wide association study) and $G_{ij}$ is the allele dosage (0, 1, or 2) in individual $j$.

**Key Points**

- PRS are probabilistic and usually shown as percentiles or relative risk, not deterministic.
- Performance is typically best in the ancestry of the discovery cohort and often lower in other ancestries, raising equity concerns.
- Absolute risk depends on age, sex, family history, and environment. Integration with clinical risk models is an active development area.
- Clinical utility of PRS for most conditions is still being evaluated.

### Direct-to-Consumer Testing

Direct-to-consumer (DTC) genetic tests are sold without a clinician order. Most use **SNP array genotyping** (several hundred thousand markers) with imputation to infer additional variants, typically for ancestry, traits, carrier status, and select health risks.

**Key Points**

- Arrays genotype only selected positions. A negative result for a gene does not exclude other pathogenic variants in that gene. For example, a limited *BRCA1/2* variant set does not represent complete gene sequencing.
- Studies have reported substantial false-positive rates for rare variants in raw array data. Clinically actionable DTC findings should be **confirmed** in a clinical-grade laboratory.
- Privacy depends on company policy, data-sharing agreements, and jurisdiction. Genetic data are inherently familial, so one person's decision can reveal information about relatives.
- Regulatory authorization differs by test, claim, and country. Verify current status.

### Quality Assurance, Regulation, and Reporting

| Element | Description |
| --- | --- |
| Laboratory certification | In the US, CLIA certification governs clinical laboratories. CAP accreditation is a common additional standard. Other jurisdictions use their own frameworks (for example, ISO 15189 and the EU In Vitro Diagnostic Regulation). |
| Test validation | Accuracy, precision, analytic sensitivity and specificity, reportable range, and reference range are established per laboratory protocols. |
| Reference materials | Benchmark datasets such as Genome in a Bottle (GIAB) are used to evaluate variant callers and workflows. |
| Proficiency testing | External quality assessment confirms ongoing performance. |
| Confirmation testing | Orthogonal confirmation (for example, Sanger) may be used for certain variants or assay types, depending on validation. |
| Reporting | Reports include indication, method, gene coverage, limitations, variant nomenclature, classification, evidence summary, and recommendations. |
| Regulation of laboratory-developed tests | Regulatory oversight has been evolving. Verify the current status in each jurisdiction. |

### Genetic Counseling and Informed Consent

**Pre-test counseling** typically covers the purpose and limits of the test, possible results (positive, negative, VUS, secondary findings), implications for relatives, psychosocial and insurance considerations, alternatives to testing, privacy and data-sharing, and the right to decline.

**Post-test counseling** covers result interpretation in clinical context, recurrence and inheritance risk, management and surveillance, cascade testing for relatives, support resources, and plans for reclassification and recontact.

Genetic counselors and clinical geneticists work with other specialists to deliver these services. Telehealth models and non-directive counseling principles are widely used.

### Ethical, Legal, and Social Implications

- **Autonomy and consent**: voluntary, informed decisions, especially for predictive or reproductive testing. Special considerations apply to minors, persons lacking capacity, and research participants.
- **Privacy and confidentiality**: genetic data are identifiable and familial. De-identification of genomic data is inherently challenging.
- **Duty to warn / family communication**: balancing patient confidentiality with relatives' potential interest in actionable risk. Approaches and legal frameworks differ by jurisdiction.
- **Discrimination**: in the US, the Genetic Information Nondiscrimination Act (GINA, 2008) prohibits discrimination by health insurers and most employers on the basis of genetic information. It does not cover life, disability, or long-term care insurance. Protections vary internationally.
- **Equity**: disparities in access, in reference-data diversity, and in variant interpretation accuracy across ancestries.
- **Reproductive decision-making**: tension between expanded screening capability and the principles of informed choice, disability-rights perspectives, and avoiding directive practice.
- **Secondary findings and the right not to know**: policies on opt-in or opt-out for incidental findings.
- **Genetic exceptionalism debate**: whether genetic information warrants special protections beyond other health information.

### Limitations and Failure Modes

| Stage | Failure Mode | Mitigation |
| --- | --- | --- |
| Pre-analytic | Sample mix-up, contamination, inadequate DNA, maternal cell contamination (prenatal) | Barcoding, identity checks, maternal cell contamination testing |
| Analytic | Allelic dropout, pseudogene misalignment, low coverage regions, undetected structural variants or repeats, low-level mosaicism | Assay design, orthogonal methods, long-read or dedicated assays |
| Post-analytic | Variant misclassification, outdated database evidence, ancestry bias | Periodic reanalysis, gene-specific criteria, expert review |
| Clinical | Overinterpretation of risk, false reassurance after a negative screen, misunderstood VUS | Counseling, clear reporting of residual risk and test limits |

**Key Points**

- A negative genetic test result means no variant was found **by that method in those regions**. It does not rule out all genetic causes.
- Reanalysis of unsolved exome or genome data after months to years can yield new diagnoses as knowledge grows. Yield varies by cohort.
- Test performance values quoted in the literature depend on population, assay version, and study design, and may not transfer to a particular laboratory or patient.

### Worked Clinical Scenario

**Example**

A 29-year-old woman of European ancestry and her partner request expanded carrier screening before conception.

1. **Pre-test**: counseling about conditions screened, detection rates, and residual risk. Consent is obtained.
2. **Result**: she is a *CFTR* pathogenic variant carrier. Her partner's panel is negative.
3. **Residual risk calculation** for the partner, using a prior carrier frequency of about 1 in 25 and an assumed 90% detection rate, gives about 1 in 241 (see the Bayesian formula above).
4. **Couple's risk of an affected child**: $\tfrac{1}{4}\times\tfrac{1}{2}\ldots$ is not applicable here. Instead: she is a carrier (probability 1 for transmitting the variant with probability $\tfrac{1}{2}$), and the partner has residual carrier probability $\approx\tfrac{1}{241}$, so the risk of an affected child is approximately $\tfrac{1}{241}\times\tfrac{1}{4}\approx\tfrac{1}{964}$.
5. **Options and follow-up**: discuss extended sequencing of the partner's *CFTR*, prenatal diagnosis if pregnancy occurs, and cascade offers to her relatives. The decisions rest with the couple.

**Output** (summary): carrier status of the woman is established. Couple's estimated risk of an affected child is approximately 1 in 960 under the stated assumptions, with the estimate depending on the detection rate and prior frequency used.

### Conclusion

Genetic testing and screening span a continuum from population-level risk stratification to definitive molecular diagnosis. Their value depends on three factors:

- **Technical**: choosing a technology whose resolution matches the variant class (CNVs, repeats, SNVs, methylation) and understanding its coverage limits.
- **Statistical**: interpreting results with prevalence-aware measures (PPV, NPV, likelihood ratios, residual risk) rather than sensitivity and specificity alone.
- **Clinical and ethical**: rigorous variant classification, structured counseling, informed consent, protections against misuse, and attention to equity.

As sequencing, long-read technologies, and polygenic approaches mature, continued evaluation of analytic validity, clinical utility, and societal impact will determine how broadly and responsibly these tools are applied.

### Related Topics

**Related Topics**

- Mendelian inheritance patterns, penetrance, and expressivity
- Chromosomal abnormalities and cytogenetics
- Next-generation sequencing platforms and bioinformatics pipelines
- ACMG/AMP variant classification and ClinGen curation
- Cancer genomics and precision oncology
- Pharmacogenomics and clinical decision support
- Genome-wide association studies and polygenic risk modeling
- Newborn screening programs and genomic newborn sequencing research
- Reproductive genetics, IVF, and preimplantation testing
- Genetic counseling practice and ethics of genomic medicine
- Health equity, data diversity, and responsible sharing of genomic data