## Cancer Genomics


### Definition and Scope

Cancer genomics is the study of the genomic alterations that drive malignant transformation and tumor progression, encompassing the identification of somatic mutations, structural variants, copy number alterations, and epigenetic modifications within tumor genomes. The field integrates high-throughput sequencing technologies with computational analysis to characterize the mutational landscape of cancer and translate genomic findings into diagnostic, prognostic, and therapeutic applications.

**Key Points**

- Cancer genomics distinguishes somatic (tumor-acquired) mutations from germline (inherited) variants, a distinction fundamental to both mechanistic interpretation and clinical application
- Large-scale collaborative efforts (The Cancer Genome Atlas/TCGA, International Cancer Genome Consortium/ICGC) have systematically catalogued genomic alterations across essentially all major cancer types
- Genomic data increasingly informs precision oncology through biomarker-driven treatment selection

### Categories of Genomic Alteration

#### Point Mutations and Small Indels

Single-nucleotide variants (SNVs) and small insertions/deletions arising from replication errors, unrepaired DNA damage, or defective repair processes.

- **Missense mutations**: alter a single amino acid, potentially affecting protein function (e.g., KRAS G12D)
- **Nonsense mutations**: introduce premature stop codons, typically truncating and inactivating the protein (common mechanism for tumor suppressor inactivation, e.g., TP53)
- **Frameshift indels**: insertions/deletions not in multiples of three nucleotides, shifting the reading frame downstream

#### Copy Number Alterations (CNAs)

Gains or losses of chromosomal segments ranging from focal (single gene) to whole-chromosome (aneuploidy) scale.

- **Amplifications**: focal high-level copy number gain, frequently involving oncogenes (e.g., ERBB2/HER2 amplification in breast cancer, MYCN amplification in neuroblastoma)
- **Deletions**: loss of chromosomal segments, frequently involving tumor suppressor genes (e.g., CDKN2A deletion)

#### Structural Variants

Larger-scale genomic rearrangements including translocations, inversions, and complex rearrangements.

- **Chromosomal translocations**: can create novel fusion oncogenes (e.g., BCR-ABL1 in chronic myeloid leukemia) or juxtapose an oncogene next to a highly active promoter/enhancer (e.g., MYC-IGH in Burkitt lymphoma)
- **Chromothripsis**: catastrophic single-event shattering and haphazard reassembly of one or a few chromosomes, generating complex localized rearrangement clusters
- **Kataegis**: localized hypermutation clusters, often associated with APOBEC enzyme activity near structural variant breakpoints

#### Epigenetic Alterations

Heritable changes in gene expression not involving DNA sequence changes:

- DNA methylation abnormalities (global hypomethylation with focal promoter hypermethylation silencing tumor suppressors, e.g., MLH1 promoter hypermethylation)
- Histone modification changes affecting chromatin accessibility and transcriptional regulation
- Alterations in chromatin remodeling complex components (e.g., SWI/SNF complex mutations, common across multiple cancer types)

```mermaid
flowchart TD
    A[Normal Genome] --> B{Genomic Alteration Type}
    B --> C[Point Mutations/Indels]
    B --> D[Copy Number Alterations]
    B --> E[Structural Variants]
    B --> F[Epigenetic Alterations]
    C --> G[Missense/Nonsense/Frameshift]
    D --> H[Amplification of Oncogenes]
    D --> I[Deletion of Tumor Suppressors]
    E --> J[Fusion Oncogenes]
    E --> K[Enhancer Hijacking]
    F --> L[Promoter Hypermethylation Silencing]
    G --> M[Altered Protein Function]
    H --> M
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N[Malignant Phenotype]
```

### Driver vs. Passenger Mutations

A central analytical challenge in cancer genomics is distinguishing functionally significant "driver" mutations from incidental "passenger" mutations that accumulate without conferring selective advantage.

**Key Points**

- **Driver mutations**: confer a selective growth or survival advantage and are causally implicated in tumorigenesis; typically recur across multiple independent tumors at statistically significant frequency above background mutation rate
- **Passenger mutations**: arise incidentally during clonal expansion but do not themselves contribute to malignant phenotype; substantially outnumber driver mutations in most tumor genomes
- Statistical methods (e.g., MutSigCV and related algorithms) identify candidate driver genes by detecting mutation recurrence significantly exceeding that expected from background mutation rates, accounting for gene length, replication timing, and expression level

The distinction is not always straightforward: a mutation may be a driver in one tumor context but a passenger in another, depending on cooperating genetic background and tissue type.

### Tumor Mutational Burden and Mutational Signatures

#### Tumor Mutational Burden (TMB)

The total number of somatic mutations per megabase of interrogated genome, varying substantially across cancer types (highest in UV-associated melanoma and smoking-associated lung cancer; lowest in pediatric cancers and hematologic malignancies with fewer cell divisions).

- Elevated TMB is associated with increased neoantigen burden, and has emerged as a predictive biomarker for response to immune checkpoint inhibitor therapy across multiple tumor types
- Extremely high TMB ("hypermutated" or "ultra-hypermutated" phenotypes) is characteristic of mismatch repair-deficient tumors and polymerase proofreading-deficient tumors (POLE/POLD1 mutations)

#### Mutational Signatures

Characteristic patterns of somatic mutation (typically analyzed as trinucleotide context substitution patterns) that reflect the underlying mutagenic process responsible for their generation.

$$\text{Signature}_k = \sum_{i} \text{Exposure}_{i,k} \times \text{Process}_i$$

Catalogued extensively in the COSMIC mutational signatures database, with signatures attributed to processes including UV exposure, tobacco carcinogens, APOBEC cytidine deaminase activity, mismatch repair deficiency, homologous recombination deficiency, and clock-like processes associated with normal aging.

### Sequencing Technologies and Approaches

#### Whole-Genome Sequencing (WGS)

Comprehensive sequencing of the entire genome, capturing coding and non-coding regions, structural variants, and copy number alterations with the broadest analytical scope, at correspondingly higher cost and data complexity.

#### Whole-Exome Sequencing (WES)

Targeted sequencing restricted to protein-coding regions (~1-2% of the genome), offering a cost-effective approach for identifying coding mutations, though missing regulatory and structural variant information outside exonic regions.

#### Targeted Gene Panels

Sequencing restricted to a curated set of clinically actionable genes, offering high depth of coverage (enabling detection of low-frequency subclonal variants) at lower cost, widely used in clinical diagnostic settings.

#### RNA Sequencing (RNA-seq)

Captures the transcriptome, enabling detection of gene expression levels, fusion transcripts, and splicing alterations, complementary to DNA-level sequencing data.

#### Single-Cell Sequencing

Resolves genomic and transcriptomic profiles at individual-cell resolution, avoiding the averaging effect inherent to bulk sequencing and directly capturing intratumor heterogeneity and clonal architecture.

#### Liquid Biopsy / Circulating Tumor DNA (ctDNA)

Analysis of cell-free tumor DNA shed into peripheral blood, enabling minimally invasive genomic profiling, longitudinal disease monitoring, and detection of emerging resistance mutations without repeat tissue biopsy.

### Clinically Actionable Genomic Alterations

**Example**

A patient with metastatic non-small cell lung cancer undergoes targeted panel sequencing revealing an EGFR exon 19 deletion. This finding directly informs first-line treatment selection with an EGFR tyrosine kinase inhibitor (e.g., osimertinib) rather than standard cytotoxic chemotherapy, illustrating the direct translation of genomic findings into personalized treatment selection.

**Representative actionable alterations by tumor type:**

| Alteration | Tumor Type | Therapeutic Implication |
| --- | --- | --- |
| EGFR mutations | Lung adenocarcinoma | EGFR TKIs (osimertinib, erlotinib) |
| BRAF V600E | Melanoma, colorectal | BRAF/MEK inhibitors |
| BRCA1/2 mutations | Breast, ovarian, pancreatic | PARP inhibitors |
| HER2 amplification | Breast, gastric | Anti-HER2 therapy (trastuzumab) |
| Microsatellite instability-high | Multiple types | Immune checkpoint inhibitors |
| NTRK fusions | Multiple types | TRK inhibitors (larotrectinib) |

### Computational Analysis Pipeline

Cancer genomic data undergoes a standardized general analytical workflow:

1. **Sequencing read alignment**: mapping raw sequencing reads to a reference genome
2. **Variant calling**: identifying somatic variants, typically by comparison against matched normal tissue sequencing to subtract germline variants
3. **Variant annotation**: predicting functional consequence and cross-referencing known cancer gene databases
4. **Driver identification**: statistical prioritization of likely functionally significant alterations
5. **Clonal architecture reconstruction**: inferring subclonal structure from variant allele frequencies
6. **Clinical interpretation**: matching identified alterations against curated knowledgebases of therapeutic and prognostic significance (e.g., OncoKB, CIViC)

### Challenges and Limitations

**Key Points**

- Tumor purity and ploidy variation complicate accurate variant allele frequency interpretation and subclonal reconstruction
- Intratumor heterogeneity means single-biopsy sequencing may inadequately represent the full genomic landscape of a tumor
- Functional validation lags substantially behind the rate of variant discovery, leaving many recurrently mutated genes of uncertain functional significance ("variants of uncertain significance")
- Clinical actionability databases require continuous updating as new therapeutic associations are established [Inference — the pace and completeness of functional annotation efforts vary considerably across genes and are not fully standardized across institutions]

### Conclusion

Cancer genomics has transformed understanding of malignancy from a primarily histopathological classification system to a molecularly defined disease process, revealing the driver mutations, structural rearrangements, and mutational processes underlying tumorigenesis across cancer types. The integration of high-throughput sequencing technologies with computational analysis has enabled both mechanistic insight into carcinogenesis and direct clinical translation through biomarker-driven precision oncology, though challenges in distinguishing functional significance and capturing full tumor heterogeneity remain active areas of methodological development.

**Related Topics**

- Tumor Heterogeneity and Clonal Evolution
- Viral and Environmental Carcinogens
- DNA Damage Repair Pathways and Genomic Instability
- Precision Oncology and Targeted Therapy
- Circulating Tumor DNA and Liquid Biopsy
- Tumor Suppressor Genes and Oncogenes