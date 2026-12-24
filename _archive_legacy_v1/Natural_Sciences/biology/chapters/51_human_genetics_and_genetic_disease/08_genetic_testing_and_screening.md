## Genetic Testing and Screening


### Overview

Genetic testing analyzes DNA, RNA, chromosomes, proteins, or metabolites to detect heritable or acquired changes associated with disease, disease risk, drug response, or carrier status. Genetic screening applies such tests to populations or subpopulations, usually asymptomatic, to identify individuals who would benefit from further evaluation or intervention.

The two activities differ in purpose and evidentiary standards:

| Feature | Genetic **testing** | Genetic **screening** |
| --- | --- | --- |
| Population | Individuals with a specific indication (symptoms, family history, exposure) | Defined groups, often without symptoms or known risk |
| Goal | Establish or exclude a diagnosis or risk | Identify people who need further testing |
| Pre-test probability | Elevated | Typically low |
| Result meaning | Ideally diagnostic or highly informative | Probabilistic; positive results require confirmation |
| Emphasis | Analytic and clinical validity, individual counselling | Sensitivity, specificity, PPV, cost-effectiveness, program-level benefit |
| Example | Exome sequencing for a child with developmental delay | Newborn bloodspot screening for phenylketonuria |

**Key Points**

- A test is useful only if it is **analytically valid, clinically valid, and clinically useful**, and its ethical, legal, and social implications are addressed (the ACCE framework).
- Screening performance depends on **prevalence**: even highly accurate tests produce many false positives when the condition is rare.
- Screening tests and diagnostic tests answer different questions; a positive screen is not a diagnosis.
- Variant interpretation, not sequencing, is now the principal bottleneck in genomic medicine.
- Results carry psychological, familial, and social consequences, so informed consent and counselling are integral to testing.

---

### Classification of Genetic Tests

#### By Clinical Purpose

| Category | Purpose | Example |
| --- | --- | --- |
| **Diagnostic testing** | Confirm or rule out a suspected genetic condition | *CFTR* analysis in an infant with meconium ileus |
| **Predictive / presymptomatic testing** | Identify variants that will cause disease with high certainty in an unaffected person | *HTT* CAG-repeat testing for Huntington disease |
| **Susceptibility (risk) testing** | Estimate increased risk for multifactorial disease | *BRCA1/2* pathogenic variants; polygenic risk scores |
| **Carrier testing** | Identify unaffected heterozygotes for recessive or X-linked conditions | Tay–Sachs, cystic fibrosis, spinal muscular atrophy, hemoglobinopathies |
| **Prenatal testing** | Detect fetal conditions during pregnancy | Amniocentesis, chorionic villus sampling, cell-free DNA screening |
| **Preimplantation genetic testing (PGT)** | Test embryos before transfer in IVF | PGT-M (monogenic), PGT-A (aneuploidy), PGT-SR (structural rearrangements) |
| **Newborn screening** | Detect treatable conditions shortly after birth | Phenylketonuria, congenital hypothyroidism, SCID |
| **Pharmacogenomic testing** | Predict drug metabolism or adverse reaction | *CYP2C19*, *TPMT*, *HLA-B*57:01*, *DPYD* |
| **Forensic / identity / relationship testing** | Identify individuals or kinship | STR profiling, paternity testing |
| **Somatic (tumor) testing** | Identify acquired variants guiding therapy or prognosis | *EGFR*, *BRAF*, *HER2*, MSI status |
| **Ancestry / direct-to-consumer (DTC)** | Recreational or health-associated reports | Ancestry inference, limited health panels |

#### By Analyte and Scope

- **Chromosomal (cytogenetic) tests**: karyotype, FISH, chromosomal microarray (CMA).
- **Molecular single-gene tests**: targeted variant assays, Sanger sequencing, repeat-expansion assays, MLPA.
- **Multigene panels**: curated sets of genes for a clinical phenotype.
- **Exome sequencing (ES)**: coding regions, roughly 1–2% of the genome.
- **Genome sequencing (GS)**: nearly the entire genome, including non-coding and structural variants.
- **Epigenetic tests**: methylation analysis for imprinting disorders (for example, Prader–Willi and Angelman syndromes) and fragile X.
- **Biochemical and enzymatic assays**: enzyme activity, metabolite profiles (for example, tandem mass spectrometry).
- **Transcriptomic and proteomic tests**: RNA-seq for splicing defects; increasingly used to reclassify variants of uncertain significance.

---

### Test Performance Metrics

#### Analytic, Clinical Validity, and Utility

The **ACCE** model (Analytic validity, Clinical validity, Clinical utility, Ethical/legal/social implications) organizes evaluation:

| Component | Question | Typical metrics |
| --- | --- | --- |
| **Analytic validity** | Does the assay accurately measure the analyte? | Analytic sensitivity/specificity, accuracy, precision, reproducibility, limit of detection |
| **Clinical validity** | Does the result reliably predict the clinical condition? | Clinical sensitivity/specificity, PPV, NPV, penetrance |
| **Clinical utility** | Does testing improve outcomes or decisions? | Health outcomes, management changes, cost-effectiveness |
| **ELSI** | What are the ethical, legal, and social implications? | Privacy, discrimination, autonomy, equity |

#### Two-by-Two Table

|  | Disease present | Disease absent |
| --- | --- | --- |
| **Test positive** | TP | FP |
| **Test negative** | FN | TN |

$$\text{Sensitivity} = \frac{TP}{TP + FN}$$



$$\text{Specificity} = \frac{TN}{TN + FP}$$



$$\text{PPV} = \frac{TP}{TP + FP}$$



$$\text{NPV} = \frac{TN}{TN + FN}$$



$$LR^+ = \frac{\text{Sensitivity}}{1 - \text{Specificity}}, \qquad LR^- = \frac{1 - \text{Sensitivity}}{\text{Specificity}}$$

#### Bayes' Theorem and the Prevalence Effect

PPV depends on prevalence $\pi$:

$$PPV = \frac{\text{Sens} \cdot \pi}{\text{Sens} \cdot \pi + (1 - \text{Spec})(1 - \pi)}$$

**Worked Example**

A screening test has sensitivity 99% and specificity 99% for a condition with prevalence 1 in 1,000 ($\pi = 0.001$).

$$PPV = \frac{0.99 \times 0.001}{0.99 \times 0.001 + 0.01 \times 0.999} = \frac{0.00099}{0.00099 + 0.00999} \approx 0.0918$$

Only about **9%** of positive screens are true positives despite 99% sensitivity and specificity. In a cohort of 100,000 people: 100 affected, 99 detected (TP), 1 missed (FN), and roughly 999 false positives.

#### Wilson–Jungner Criteria for Screening Programs

Classic criteria (WHO, 1968) for justifying population screening:

1. The condition is an important health problem.
2. There is an accepted treatment for patients with recognized disease.
3. Facilities for diagnosis and treatment are available.
4. There is a recognizable latent or early symptomatic stage.
5. A suitable test or examination exists.
6. The test is acceptable to the population.
7. The natural history of the condition is adequately understood.
8. There is an agreed policy on whom to treat.
9. The cost of case-finding is economically balanced relative to overall medical expenditure.
10. Case-finding is a continuing process, not a "once and for all" project.

Modern genomic screening programs also weigh **equity, autonomy, incidental findings, and data governance**.

---

### Cytogenetic Methods

#### Karyotyping

Cells are cultured, arrested in metaphase (colchicine), stained (G-banding with Giemsa), and chromosomes are arranged by size and banding pattern.

- **Resolution**: about 5–10 Mb (400–850 bands).
- **Detects**: aneuploidy (for example, trisomy 21), large deletions and duplications, translocations, inversions, ring chromosomes, marker chromosomes, and mosaicism.
- **Limitations**: cannot detect submicroscopic copy-number variants; requires viable dividing cells.

**Nomenclature (ISCN)**: for example, `47,XX,+21` denotes a female with trisomy 21; `46,XY,t(9;22)(q34;q11.2)` denotes a male with the Philadelphia translocation.

#### Fluorescence In Situ Hybridization (FISH)

Fluorescently labelled DNA probes hybridize to specific loci on metaphase or interphase nuclei.

- **Applications**: rapid aneuploidy detection (13, 18, 21, X, Y), microdeletion syndromes (for example, 22q11.2 deletion using *TBX1/HIRA* region probes), gene rearrangements (for example, *BCR::ABL1*), gene amplification (*HER2*).
- **Advantage**: works on non-dividing (interphase) cells and yields rapid results.
- **Limitation**: targeted; only interrogates the probe regions.

#### Chromosomal Microarray (CMA)

Array comparative genomic hybridization (aCGH) or SNP arrays quantify copy number across the genome.

- **Resolution**: typically 50–200 kb, depending on probe density.
- **First-tier test** for unexplained developmental delay, intellectual disability, autism spectrum disorder, and multiple congenital anomalies.
- **Diagnostic yield**: about 15–20% in these populations, exceeding karyotype (about 3%) [Unverified: yields vary by cohort and platform].
- SNP arrays additionally detect **regions of homozygosity** (suggesting consanguinity or uniparental disomy) and triploidy.
- **Limitations**: cannot detect balanced rearrangements, low-level mosaicism, or point mutations.

---

### Molecular Genetic Methods

#### Polymerase Chain Reaction (PCR) and Derivatives

PCR exponentially amplifies a target region. Cycle number $n$ yields approximately $2^n$ copies under ideal efficiency:

$$N_n = N_0 (1 + E)^n$$

where $E$ is the amplification efficiency (ideally 1).

| Variant | Use |
| --- | --- |
| Allele-specific PCR (ARMS) | Known point variants (for example, *CFTR* F508del) |
| Multiplex PCR | Simultaneous amplification of several regions |
| Quantitative real-time PCR (qPCR) | Copy-number estimation, expression |
| Digital PCR (dPCR/ddPCR) | Absolute quantification, low-frequency variants, cell-free DNA |
| Repeat-primed PCR (RP-PCR) | Large repeat expansions (for example, *C9orf72*, *FMR1*) |
| Long-range PCR | Amplifying large fragments, phasing |

#### Sanger Sequencing

Chain-termination sequencing with fluorescent dideoxynucleotides read by capillary electrophoresis.

- **Read length**: about 700–1000 bp; accurate (Phred score above 30 in good regions).
- **Uses**: confirming variants found by NGS, single-exon or small-gene testing, familial variant testing (cascade screening).
- **Limitations**: low throughput; limited sensitivity for mosaicism (about 15–20% variant allele fraction).

#### Multiplex Ligation-Dependent Probe Amplification (MLPA)

Probes hybridize to adjacent target sequences and are ligated, then amplified with universal primers; peak heights reflect relative copy number.

- **Detects** exon-level deletions/duplications (for example, *DMD*, *BRCA1*, *SMN1/SMN2* copy number).
- Complementary to sequencing, which often misses such changes.

#### Southern Blotting and Repeat-Expansion Assays

Southern blot remains useful for very large repeat expansions (for example, fragile X *FMR1* full mutation above 200 CGG repeats). Modern workflows increasingly use triplet-primed PCR, long-read sequencing, or optical mapping.

#### Methylation Analysis

- **Methylation-specific PCR (MS-PCR)** or **MS-MLPA** for imprinting disorders (Prader–Willi, Angelman, Beckwith–Wiedemann).
- **Bisulfite sequencing** converts unmethylated cytosine to uracil, distinguishing methylation state.
- Genome-wide methylation "episignature" arrays are emerging as tools to classify neurodevelopmental disorders and reclassify variants [Inference: clinical adoption is still expanding].

#### Next-Generation Sequencing (NGS)

Massively parallel sequencing of millions of DNA fragments.

| Platform type | Read length | Strength | Weakness |
| --- | --- | --- | --- |
| Short-read (Illumina, Element, MGI) | 100–300 bp | High accuracy, low cost per base | Difficulty with repeats, structural variants, and phasing |
| Long-read (PacBio HiFi, Oxford Nanopore) | 10 kb to more than 100 kb (ONT ultra-long) | Structural variants, repeat expansions, phasing, methylation | Higher cost, historically higher error rates (improved for HiFi) |

**Testing scopes**

| Scope | Content | Typical diagnostic yield (genetically heterogeneous pediatric disease) | Notes |
| --- | --- | --- | --- |
| **Targeted panel** | 5–500 curated genes | Variable; high for well-defined phenotypes | Deep coverage, fewer incidental findings |
| **Exome sequencing** | About 20,000 protein-coding genes | About 25–40% | Cost-effective; misses non-coding and many structural variants |
| **Genome sequencing** | Whole genome | Slightly higher than exome, often 30–45%+ | Detects structural variants, deep intronic, and regulatory variants |
| **Trio analysis** | Proband plus both parents | Increases yield and enables de novo detection | Standard for neurodevelopmental disorders |
| **Rapid/ultra-rapid GS** | Results in days | Used in critically ill infants | Changes NICU management in a proportion of cases |

[Unverified: yield percentages vary substantially by cohort, phenotype, and study design.]

**Coverage and quality metrics**

- **Depth of coverage** $\approx \dfrac{L \times N}{G}$, where $L$ is read length, $N$ the number of reads, and $G$ the target size.
- **Uniformity**, **mean target coverage** (for example, 100× for panels, about 100× for exome, 30–40× for genome).
- **Variant allele fraction (VAF)**: expected around 0.5 for heterozygous germline variants and around 1.0 for homozygous variants; deviations suggest mosaicism, contamination, or artifacts.

#### NGS Analytical Pipeline

```mermaid
flowchart TD
    A[Sample collection: blood, saliva, tissue, cfDNA] --> B[DNA/RNA extraction and QC]
    B --> C[Library preparation: fragmentation, adapters, capture or PCR enrichment]
    C --> D[Sequencing: short or long read]
    D --> E[Base calling and demultiplexing: FASTQ]
    E --> F[Alignment to reference genome: BAM/CRAM]
    F --> G[Post-processing: duplicate marking, base recalibration]
    G --> H[Variant calling: SNVs, indels, CNVs, SVs, repeats]
    H --> I[Annotation: population frequency, gene, consequence, in-silico predictors]
    I --> J[Filtering and prioritization by phenotype and inheritance]
    J --> K[Classification using ACMG/AMP framework]
    K --> L[Orthogonal confirmation if required]
    L --> M[Clinical report and counselling]
```

#### Example: Minimal Variant-Calling Command Sketch

```bash
# Align paired-end reads to reference (GRCh38)
bwa mem -t 16 -R "@RG\tID:S1\tSM:proband\tPL:ILLUMINA" \
    GRCh38.fa proband_R1.fastq.gz proband_R2.fastq.gz \
| samtools sort -@ 8 -o proband.sorted.bam -
samtools index proband.sorted.bam

# Mark duplicates
gatk MarkDuplicates -I proband.sorted.bam -O proband.dedup.bam -M dup_metrics.txt

# Call germline variants (gVCF mode for cohort joint calling)
gatk HaplotypeCaller -R GRCh38.fa -I proband.dedup.bam \
    -O proband.g.vcf.gz -ERC GVCF

# Joint genotyping (trio: proband, mother, father)
gatk GenotypeGVCFs -R GRCh38.fa -V combined.g.vcf.gz -O trio.vcf.gz

# Annotate consequences and population frequencies
vep -i trio.vcf.gz --cache --assembly GRCh38 --everything -o trio.annotated.vcf
```

**Output (representative structure)**



```
#CHROM  POS     ID  REF ALT QUAL  FILTER  INFO
7       117559590  .  ATCT A  1250  PASS   ANN=A|inframe_deletion|MODERATE|CFTR|...
```

[Unverified: exact tool flags and versions vary; pipelines should follow validated laboratory SOPs and current tool documentation.]

---

### Variant Classification and Interpretation

#### ACMG/AMP Five-Tier System

Variants are classified using the 2015 American College of Medical Genetics and Genomics / Association for Molecular Pathology guidelines:

| Class | Meaning | Clinical use |
| --- | --- | --- |
| **Pathogenic (P)** | Disease-causing | Actionable |
| **Likely pathogenic (LP)** | At least ~90% probability of being pathogenic | Generally actionable |
| **Variant of uncertain significance (VUS)** | Insufficient or conflicting evidence | Not used for clinical decisions |
| **Likely benign (LB)** | At least ~90% probability of being benign | Not reported typically |
| **Benign (B)** | Not disease-causing | Not reported |

#### Evidence Categories

| Evidence type | Examples (codes) |
| --- | --- |
| **Population data** | Absent from controls (PM2), frequency too high for disorder (BA1, BS1) |
| **Computational/predictive** | Multiple in silico tools agree (PP3/BP4); splicing predictors (SpliceAI) |
| **Functional** | Well-established functional study shows damaging effect (PS3) or no effect (BS3) |
| **Segregation** | Co-segregation with disease in multiple affected family members (PP1), lack of segregation (BS4) |
| **De novo** | De novo with confirmed maternity/paternity (PS2/PM6) |
| **Allelic** | In trans with a pathogenic variant for a recessive disease (PM3) |
| **Variant type** | Null variant in gene where loss of function is a known mechanism (PVS1) |
| **Case data** | Same amino-acid change previously established as pathogenic (PS1, PM5) |

Combining rules assign a final class; for example, one very strong (PVS1) plus at least one strong criterion yields Pathogenic.

A **Bayesian reformulation** (Tavtigian et al., 2018) treats the criteria as points on a log-odds scale, providing a quantitative framework.

#### Challenges

- **VUS burden**: VUS rates are higher in under-represented ancestries due to reference-database bias, exacerbating health disparities.
- **Reclassification**: variants move between classes as evidence accumulates; laboratories must have policies for recontact.
- **Penetrance and expressivity** are incompletely characterized for many genes; population-based data (for example, biobanks) are revising older penetrance estimates downward for several conditions.
- **Structural variants, repeats, mosaicism, and deep-intronic variants** are systematically harder to interpret.
- **Databases**: ClinVar, gnomAD, HGMD, ClinGen, and DECIPHER support interpretation but contain errors and conflicts.

#### Secondary (Incidental) Findings

ACMG maintains a list of genes (the "ACMG SF" list, updated periodically) for which medically actionable pathogenic variants should be reported when found during exome or genome sequencing, often with patient opt-in or opt-out policies. Typical categories include hereditary cancer syndromes (*BRCA1/2*, Lynch genes), cardiovascular disorders (familial hypercholesterolemia, cardiomyopathy, arrhythmia genes), and malignant hyperthermia risk (*RYR1*, *CACNA1S*).

---

### Screening Programs

#### Newborn Screening (NBS)

Population-wide screening of neonates, typically by dried blood spot collected 24–72 hours after birth.

**Core technologies**

- **Tandem mass spectrometry (MS/MS)**: quantifies amino acids and acylcarnitines; detects phenylketonuria, MCAD deficiency, and many organic acidemias in a single run.
- **Immunoassays and fluorometric enzyme assays**: congenital hypothyroidism (TSH/T4), congenital adrenal hyperplasia (17-OHP), galactosemia, biotinidase deficiency.
- **Molecular assays**: TREC quantification for severe combined immunodeficiency (SCID), *SMN1* deletion testing for spinal muscular atrophy, second-tier *CFTR* variant testing after elevated immunoreactive trypsinogen.
- **Genomic newborn sequencing**: pilot research programs (for example, GUARDIAN, BabySeq, Generation Study in the UK) evaluate sequencing as an adjunct to biochemical screening [Inference: the clinical and ethical evidence base is still developing].

**Example: Phenylketonuria (PKU)**

- Cause: biallelic *PAH* variants reduce phenylalanine hydroxylase activity, causing hyperphenylalaninemia.
- Screening: elevated phenylalanine, or an elevated Phe/Tyr ratio, on MS/MS.
- Confirmation: quantitative plasma amino acids; molecular *PAH* testing; assessment of BH4 cofactor defects.
- Intervention: phenylalanine-restricted diet (and, in some patients, sapropterin or pegvaliase), which prevents intellectual disability when started early.

**Two-tier strategy**: a first-tier test with high sensitivity is followed by a second-tier test with high specificity to lower false positives without missing cases.

**Uniform Panel**: in the United States, the Recommended Uniform Screening Panel (RUSP) defines core conditions; individual states adopt them variably. Other countries maintain their own panels.

#### Prenatal Screening

| Method | Timing | Target | Type |
| --- | --- | --- | --- |
| **First-trimester combined screen** | 11–14 weeks | Nuchal translucency, PAPP-A, free β-hCG → trisomy 21, 18, 13 risk | Screening |
| **Quad screen** | 15–22 weeks | AFP, hCG, unconjugated estriol, inhibin A | Screening |
| **Cell-free DNA (cfDNA) screening (NIPT/NIPS)** | From about 10 weeks | Trisomy 21, 18, 13; sex chromosome aneuploidy; optional microdeletions | Screening |
| **Maternal serum AFP** | 15–20 weeks | Neural tube defects | Screening |
| **Detailed ultrasound** | 18–22 weeks | Structural anomalies | Screening/diagnostic imaging |

**cfDNA screening principles**

Placental-derived cell-free DNA (the "fetal fraction," typically 4–20% of maternal plasma cfDNA) is sequenced. Aneuploidy is inferred from a statistically significant excess or deficit of reads mapping to a specific chromosome.

For a chromosome of interest, a z-score compares its read fraction to a euploid reference distribution:

$$z = \frac{p_{sample} - \bar{p}_{ref}}{SD_{ref}}$$

with thresholds such as $z > 3$ suggesting trisomy.

**Performance**: detection of trisomy 21 sensitivity is above 99% with false-positive rates well below 1% in high-risk populations, but PPV is lower in low-risk populations (see the Bayesian example). cfDNA is a **screening** test; **positive results require confirmation by invasive diagnostic testing** (CVS or amniocentesis).

**Causes of discordant results**: confined placental mosaicism, vanishing twin, maternal copy-number variants, maternal malignancy, low fetal fraction.

**Prenatal diagnostic procedures**

| Procedure | Timing | Sample | Miscarriage risk |
| --- | --- | --- | --- |
| **Chorionic villus sampling (CVS)** | 10–13 weeks | Placental tissue | Low; recent estimates suggest procedure-related loss is very small [Unverified: exact rates vary by operator and study] |
| **Amniocentesis** | 15 weeks onward | Amniotic fluid (fetal cells) | Low; procedure-related loss likely well below 1% in experienced centers [Unverified] |
| **Cordocentesis (PUBS)** | After 18 weeks | Fetal blood | Higher, reserved for specific indications |

Diagnostic samples can undergo karyotype, CMA, targeted sequencing, or exome sequencing.

#### Carrier Screening

Identifies couples at risk of having a child with an autosomal recessive or X-linked condition.

| Approach | Description |
| --- | --- |
| **Ethnicity-based** | Historically, conditions selected by ancestry (Tay–Sachs in Ashkenazi Jewish populations; β-thalassemia in Mediterranean, South Asian, and Southeast Asian populations; sickle cell disease in people of African ancestry) |
| **Pan-ethnic (universal)** | Same panel offered to all individuals (for example, cystic fibrosis, spinal muscular atrophy) |
| **Expanded carrier screening (ECS)** | Panels of tens to hundreds of genes, offered regardless of ancestry |

**Residual risk calculation**

After a negative carrier screen, the probability of still being a carrier is reduced but not zero because panels do not detect all variants. Using Bayes' theorem:

$$\text{Residual risk} = \frac{p(1 - s)}{p(1 - s) + (1 - p)}$$

where $p$ is the prior carrier frequency and $s$ the detection rate (sensitivity) of the panel.

**Worked Example**

Cystic fibrosis carrier frequency in Northern European-ancestry individuals is about 1/25 ($p = 0.04$); a panel detects about 90% of carriers ($s = 0.90$).

$$\text{Residual} = \frac{0.04 \times 0.10}{0.04 \times 0.10 + 0.96} = \frac{0.004}{0.964} \approx 0.00415 \approx \frac{1}{241}$$

**Reproductive options** for couples identified as carriers: prenatal diagnosis, PGT-M, donor gametes, adoption, or acceptance of risk.

#### Cascade Screening

After a proband is diagnosed with a heritable condition (for example, familial hypercholesterolemia, hereditary breast and ovarian cancer, Lynch syndrome), biological relatives are systematically offered targeted testing for the familial variant. Each relative has a 50% prior probability for an autosomal dominant variant in first-degree relatives; cascade testing is cost-effective because the yield of at-risk carriers is high.

#### Population Genomic Screening

Large-scale programs (for example, the CDC Tier 1 conditions: hereditary breast/ovarian cancer, Lynch syndrome, familial hypercholesterolemia) screen unselected adults using sequencing or genotyping. Considerations include penetrance in unselected populations, ancestry-related equity, downstream care capacity, and cost.

#### Preimplantation Genetic Testing (PGT)

```mermaid
flowchart LR
    A[IVF: oocyte retrieval and fertilization] --> B[Embryo culture to blastocyst, day 5-6]
    B --> C[Trophectoderm biopsy: 5-10 cells]
    C --> D{Test type}
    D --> E[PGT-A: aneuploidy screening]
    D --> F[PGT-M: monogenic variant testing]
    D --> G[PGT-SR: structural rearrangement testing]
    E --> H[Select unaffected or euploid embryo]
    F --> H
    G --> H
    H --> I[Embryo transfer]
    I --> J[Confirmatory prenatal diagnosis recommended]
```

Considerations: whole-genome amplification artifacts, mosaic embryos, allele dropout, and uncertain predictive value of PGT-A in some populations [Inference: professional societies differ regarding routine PGT-A use].

---

### Pharmacogenomic Testing

Pharmacogenomics links germline variation to drug response, guiding drug choice and dose.

| Gene | Drug(s) | Effect of variant | Clinical action |
| --- | --- | --- | --- |
| ***CYP2C19*** | Clopidogrel | Loss-of-function alleles (*2, *3) reduce activation | Consider alternative antiplatelet in poor metabolizers |
| ***CYP2D6*** | Codeine, tamoxifen, tricyclics | Ultrarapid metabolizers overproduce morphine from codeine; poor metabolizers lack efficacy | Avoid codeine in ultrarapid/poor metabolizers |
| ***TPMT / NUDT15*** | Thiopurines | Reduced activity causes myelosuppression | Dose reduction |
| ***DPYD*** | Fluoropyrimidines | Deficiency causes severe toxicity | Dose reduction or avoidance |
| ***HLA-B*57:01*** | Abacavir | Hypersensitivity reaction | Do not prescribe if positive |
| ***HLA-B*15:02*** | Carbamazepine | Stevens–Johnson syndrome (higher risk in some Asian ancestries) | Avoid or use alternatives |
| ***SLCO1B1*** | Simvastatin | Reduced hepatic uptake raises myopathy risk | Lower dose or alternative statin |
| ***VKORC1 / CYP2C9*** | Warfarin | Alter dose requirement | Dose algorithms |

Guidance sources: **CPIC** (Clinical Pharmacogenetics Implementation Consortium), **DPWG** (Dutch Pharmacogenetics Working Group), and FDA labeling.

**Star (*) allele nomenclature** defines haplotypes; a diplotype (for example, *1/*2) is translated into a phenotype (for example, intermediate metabolizer) using an **activity score**:

$$\text{Activity score} = \sum \text{allele activity values}$$

Panel-based **pre-emptive testing** stores results in the health record for lifetime reuse.

---

### Somatic (Tumor) and Liquid Biopsy Testing

Somatic testing differs from germline testing in sample, analytic requirements, and interpretation.

| Feature | Germline | Somatic |
| --- | --- | --- |
| Sample | Blood, saliva | Tumor tissue, cfDNA, bone marrow |
| Expected VAF | About 0.5 or 1.0 | Varies with tumor purity, clonality |
| Purpose | Inherited risk | Diagnosis, prognosis, therapy selection |
| Classification | ACMG/AMP | AMP/ASCO/CAP tiers (I–IV) for clinical significance |
| Family implications | Yes | Only if incidental germline variant identified |

**Examples**: *EGFR* activating variants (tyrosine kinase inhibitors in lung cancer), *BRAF* V600E (melanoma, colorectal cancer), *BRCA1/2* (PARP inhibitors), microsatellite instability and tumor mutational burden (immunotherapy eligibility), *BCR::ABL1* (chronic myeloid leukemia monitoring).

**Liquid biopsy** analyses circulating tumor DNA (ctDNA) for therapy selection, minimal residual disease monitoring, and resistance-variant detection. Sensitivity depends on ctDNA fraction and assay design; clonal hematopoiesis of indeterminate potential (CHIP) can produce false-positive somatic calls.

---

### Direct-to-Consumer (DTC) and Population Polygenic Testing

- **DTC tests** provide ancestry and selected health reports (some FDA-authorized), typically using genotyping arrays covering a small subset of known pathogenic variants (for example, three *BRCA1/2* founder variants), yielding **low clinical sensitivity**; a negative result does not exclude risk.
- Array-based results for rare variants have **low PPV** in low-prior populations and should be confirmed in a clinical laboratory.
- **Polygenic risk scores (PRS)** aggregate small-effect variants; their clinical utility is under evaluation. PRS performance is generally best in the ancestry of the discovery GWAS and lower in under-represented ancestries.
- Ethical concerns include misinterpretation, privacy, secondary data use, and relatives' implied information.

---

### Genetic Counselling and Consent

#### Core Elements

**Pre-test counselling**

1. Clarify indication and test purpose.
2. Explain test scope, limitations (sensitivity, VUS, incidental findings).
3. Discuss possible outcomes (positive, negative, uncertain) and their implications for the individual and relatives.
4. Address psychosocial impact, insurance and employment considerations, and reproductive implications.
5. Ensure voluntariness and obtain informed consent.

**Post-test counselling**

1. Communicate results clearly, avoiding jargon.
2. Explain implications for management, surveillance, and reproductive decisions.
3. Provide psychological support and referrals.
4. Facilitate family communication and cascade testing.
5. Arrange follow-up and recontact policies for reclassification.

#### Special Situations

| Situation | Considerations |
| --- | --- |
| **Testing minors** | Generally restricted to conditions with childhood-onset interventions; adult-onset conditions (for example, Huntington disease) are usually deferred until the child can consent |
| **Predictive testing for Huntington disease** | Structured protocol: multiple counselling sessions, psychological assessment, support person, and post-test follow-up |
| **Reproductive autonomy** | Non-directive counselling emphasizes patient values |
| **Duty to warn / family disclosure** | Tension between patient confidentiality and relatives' interests; approach varies by jurisdiction |
| **Incidental and secondary findings** | Opt-in/out choices documented before testing |
| **Consanguinity** | Increases prevalence of recessive disease; carrier testing and homozygosity mapping are informative |
| **Uncertain paternity / non-paternity** | Trio or relative testing may reveal unexpected relationships; counselling should anticipate this |

#### Ethical, Legal, and Social Implications

- **Privacy and data protection**: genomic data are uniquely identifying and familial; frameworks include HIPAA and GINA (US), GDPR (EU), and national legislation elsewhere.
- **Genetic discrimination**: GINA prohibits discrimination in health insurance and employment in the United States but does not cover life, disability, or long-term care insurance [Unverified: legal specifics vary by jurisdiction and change over time].
- **Equity**: reference-data bias, cost, access to testing and follow-up care.
- **Autonomy versus public health**: mandatory newborn screening is justified by clear benefit but raises consent and residual-sample-use questions.
- **Eugenic history**: modern programs emphasize voluntary participation and non-coercion.
- **Disability rights perspectives**: prenatal screening and selective termination raise debates about societal attitudes toward disability.
- **Return of results in research**: policies on individual-level findings differ across studies and institutions.

---

### Choosing a Test: Decision Framework

```mermaid
flowchart TD
    A[Clinical question] --> B{Known familial variant?}
    B -- Yes --> C[Targeted single-variant test, Sanger or PCR]
    B -- No --> D{Recognizable syndrome with a single gene or known mechanism?}
    D -- Yes --> E[Single-gene test or focused panel, plus del/dup analysis]
    D -- No --> F{Chromosomal or copy-number suspicion?}
    F -- Yes --> G[Chromosomal microarray or karyotype]
    F -- No --> H{Genetically heterogeneous or unexplained phenotype?}
    H -- Yes --> I[Exome or genome sequencing, ideally trio]
    H -- No --> J[Consider non-genetic causes and biochemical tests]
    C --> K[Interpret and counsel]
    E --> K
    G --> K
    I --> K
    K --> L{Result}
    L -- Negative or VUS --> M[Reanalysis, functional or RNA studies, family segregation]
    L -- Pathogenic --> N[Management, cascade testing, reproductive counselling]
```

#### Method Comparison

| Method | Detects | Misses | Turnaround | Relative cost |
| --- | --- | --- | --- | --- |
| Karyotype | Aneuploidy, large rearrangements, balanced translocations | Submicroscopic CNVs, SNVs | Days to 2 weeks | Low |
| FISH | Targeted deletions, rearrangements, rapid aneuploidy | Anything outside probes | 1–3 days | Low–moderate |
| Chromosomal microarray | CNVs of tens of kb and above, UPD/ROH (SNP arrays) | Balanced rearrangements, SNVs, low mosaicism | 1–3 weeks | Moderate |
| Sanger | Known or suspected SNVs and small indels | Large deletions, mosaicism at low VAF | Days | Low per target |
| MLPA | Exon-level deletions/duplications | Point variants | Days | Low–moderate |
| Gene panel | SNVs, indels, sometimes CNVs in listed genes | Genes not on panel | 2–4 weeks | Moderate |
| Exome | Coding SNVs, indels, some CNVs | Deep intronic, repeats, many SVs | 3–8 weeks | Moderate–high |
| Genome | SNVs, indels, SVs, repeats, non-coding | Interpretation of non-coding remains difficult | 2–8 weeks (rapid in days) | High but falling |
| Long-read sequencing | SVs, repeat expansions, phasing, methylation | Cost and throughput limits | Weeks | High |

---

### Quality Assurance and Regulation

- **Laboratory standards**: CLIA (US), CAP accreditation, ISO 15189, and national equivalents govern analytical validity and proficiency testing.
- **Regulatory frameworks**: laboratory-developed tests (LDTs) and in vitro diagnostics follow jurisdiction-specific rules (for example, EU IVDR, FDA oversight of kits and DTC tests) [Unverified: regulatory status of LDTs has been in flux and varies by region].
- **Reference materials and benchmarks**: Genome in a Bottle (GIAB) truth sets and external quality assessment schemes (for example, EMQN, GenQA) evaluate accuracy.
- **Validation practices**: orthogonal confirmation of clinically actionable variants, documentation of limits of detection, and controls for contamination and sample swaps (for example, sex and relatedness checks).
- **Reporting standards**: HGVS nomenclature (for example, `NM_000492.4(CFTR):c.1521_1523del (p.Phe508del)`), transcript specification, and clear statements on limitations.

---

### Emerging Directions

- **Rapid whole-genome sequencing** in neonatal and pediatric intensive care to shorten the diagnostic odyssey.
- **Long-read and optical-mapping** integration to resolve structural variants and repeat expansions.
- **RNA sequencing and functional genomics** (splicing assays, saturation genome editing, multiplexed assays of variant effect) to reduce VUS.
- **Population-scale genomic screening** integrated with electronic health records.
- **Newborn genome sequencing** pilots evaluating benefits, harms, and follow-up burden.
- **Pan-ancestry reference resources** to reduce diagnostic disparities.
- **AI-assisted variant interpretation** (for example, missense pathogenicity predictors such as AlphaMissense, and splicing predictors) as supporting evidence within ACMG/AMP frameworks [Inference: predictors add evidence but are not standalone diagnostic tools].
- **Point-of-care and portable sequencing** for rapid diagnostics.
- **Integration of polygenic and monogenic risk** with conventional risk factors in clinical risk models.

---

### Conclusion

Genetic testing and screening span cytogenetic, biochemical, and molecular technologies applied across the lifespan: preimplantation, prenatal, newborn, childhood diagnostic, adult predictive, and pharmacogenomic contexts. Sound use requires understanding each test's analytical and clinical validity, the influence of prevalence on predictive values, the ACMG/AMP framework for variant interpretation, and the limits of what current knowledge can say about penetrance and risk. Genetic counselling, informed consent, privacy protection, and equitable access are integral parts of responsible practice, not add-ons. As sequencing costs fall and interpretive resources grow, genomic approaches are moving from selected diagnostic use toward broader screening, increasing the importance of rigorous evidence standards and ethical oversight.

**Related Topics**

- Variant interpretation frameworks (ACMG/AMP, ClinGen sequence variant interpretation refinements)
- Non-invasive prenatal testing and cell-free DNA methodology
- Newborn screening program design and genomic newborn sequencing
- Pharmacogenomics implementation (CPIC guidelines, pre-emptive testing)
- Hereditary cancer syndromes and cascade testing (Lynch syndrome, *BRCA1/2*, familial hypercholesterolemia)
- Preimplantation genetic testing and reproductive genetics
- Polygenic risk scores and their clinical validation
- Multiplexed assays of variant effect and functional genomics for VUS resolution
- Long-read sequencing for structural variants and repeat expansions
- Genetic counselling models, communication, and psychosocial outcomes
- Genetic privacy, data sharing, and anti-discrimination law
- Health economics of screening (QALYs, cost-effectiveness thresholds)