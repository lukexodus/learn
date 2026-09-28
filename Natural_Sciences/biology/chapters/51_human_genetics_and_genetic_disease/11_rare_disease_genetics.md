## Rare Disease Genetics


### Overview

Rare disease genetics is the study of the genetic basis, diagnostic strategies, and management frameworks for conditions individually affecting a small fraction of the population but collectively representing a major disease burden. A disease is generally classified as "rare" using region-specific prevalence thresholds (e.g., fewer than 1 in 2,000 people in the EU, fewer than 200,000 individuals total in the US). An estimated 80% of rare diseases have an identifiable genetic origin.

### Epidemiological and Genetic Landscape

**Key Points**

- Approximately 7,000–10,000 distinct rare diseases have been described.
- Collectively, rare diseases affect an estimated 3.5–5.9% of the global population, despite each condition's individual rarity.
- Roughly 70% of genetic rare diseases have pediatric onset.
- Many remain undiagnosed for years — the "diagnostic odyssey" — due to nonspecific symptoms, clinical heterogeneity, and limited physician familiarity.

### Modes of Genetic Causation

**1. Single-Gene (Mendelian) Disorders**

- Autosomal dominant, autosomal recessive, X-linked dominant/recessive, and Y-linked patterns.
- Majority of characterized rare diseases fall into this category.
- Example: cystic fibrosis (*CFTR*, autosomal recessive).

**2. Chromosomal Abnormalities**

- Aneuploidies, microdeletions/microduplications, translocations.
- Example: 22q11.2 deletion syndrome (DiGeorge syndrome).

**3. Mitochondrial Disorders**

- Maternally inherited mtDNA mutations or nuclear genes affecting mitochondrial function (see related mitochondrial disease topic for detail).

**4. Multifactorial/Oligogenic Rare Disease**

- Contribution from a small number of interacting genes plus environmental modifiers.
- Complicates simple Mendelian risk prediction.

**5. Somatic Mosaicism**

- Post-zygotic mutations producing tissue-limited or mosaic phenotypes (e.g., segmental overgrowth syndromes).

**6. De Novo Variants**

- Mutations arising spontaneously in the germline, absent in either parent — a major cause of severe pediatric-onset rare disease with no family history.

### Diagnostic Strategy: The Genetic Testing Pipeline

**Diagram: Rare Disease Diagnostic Workflow (svg_diagram)**

```mermaid
flowchart TD
    A[Clinical suspicion / phenotyping] --> B[Detailed pedigree + HPO term annotation]
    B --> C{Suspected etiology type}
    C -->|Single gene suspected| D[Targeted gene sequencing / gene panel]
    C -->|Chromosomal suspected| E[Karyotype / Chromosomal microarray]
    C -->|Unclear or multi-system| F[Whole Exome Sequencing WES]
    F --> G{Diagnostic yield achieved?}
    G -->|No| H[Whole Genome Sequencing WGS]
    H --> I{Still unresolved?}
    I -->|No| J[RNA sequencing / functional studies]
    J --> K[Variant reclassification + reanalysis]
    D --> L[Variant interpretation ACMG/AMP criteria]
    E --> L
    G -->|Yes| L
    I -->|Yes| L
    K --> L
    L --> M[Molecular diagnosis + genetic counseling]
```

### Variant Interpretation Framework

- Uses the **ACMG/AMP guidelines** to classify variants: Pathogenic, Likely Pathogenic, Variant of Uncertain Significance (VUS), Likely Benign, Benign.
- Evidence categories include population frequency (e.g., gnomAD), computational predictions, functional data, segregation within families, and de novo status.
- **Human Phenotype Ontology (HPO)** terms standardize phenotype description to support computational matching against known gene-phenotype databases (e.g., OMIM, Orphanet).
- Reanalysis of unsolved exomes/genomes over time increases diagnostic yield as gene-disease knowledge and databases expand.

### Key Databases and Resources

| Resource | Purpose |
| --- | --- |
| OMIM (Online Mendelian Inheritance in Man) | Catalog of genes and genetic phenotypes |
| Orphanet | Rare disease and orphan drug reference database |
| ClinVar | Public archive of variant-phenotype relationships |
| gnomAD | Population allele frequency reference |
| DECIPHER | Genomic variation and phenotype data for developmental disorders |
| Matchmaker Exchange | Cross-institution matching of patients with candidate genes |

### Challenges Specific to Rare Disease Genetics

**Key Points**

- **Small cohort sizes** limit statistical power for gene-disease association and clinical trial design.
- **Variants of Uncertain Significance (VUS)** are common, especially for genes with limited functional characterization.
- **Locus and allelic heterogeneity**: the same phenotype can result from different genes (locus heterogeneity), or different variants in the same gene can cause different phenotypes (allelic heterogeneity).
- **Phenotypic variability**: identical genotypes can present with a wide range of severity (variable expressivity) or fail to manifest at all (incomplete penetrance).
- **Diagnostic and therapeutic access disparities** across healthcare systems and geographic regions.

### Therapeutic Approaches

- **Enzyme replacement therapy (ERT)**: e.g., for lysosomal storage disorders such as Gaucher disease.
- **Small molecule/chaperone therapy**: stabilizes misfolded proteins (e.g., migalastat for Fabry disease).
- **Antisense oligonucleotides (ASOs)**: e.g., nusinersen for spinal muscular atrophy.
- **Gene therapy**: viral vector-delivered gene replacement (e.g., onasemnogene abeparvovec for SMA) or gene editing approaches.
- **Repurposed drugs**: existing approved compounds applied to rare indications based on shared pathway mechanisms.
- Many rare diseases still lack any disease-modifying treatment, relying on symptomatic and multidisciplinary supportive care.

### Genetic Counseling Considerations

- Establishing accurate inheritance pattern is essential for recurrence risk calculation.
- Cascade testing of at-risk relatives once a proband's causative variant is identified.
- Reproductive options include prenatal diagnosis, preimplantation genetic testing (PGT), and carrier screening for at-risk couples.
- Psychosocial support addresses the emotional impact of diagnostic uncertainty and the "diagnostic odyssey."

**Next Steps / Related Topics**

- ACMG/AMP Variant Classification Criteria in Detail
- Whole Exome vs. Whole Genome Sequencing: Technical Comparison
- Human Phenotype Ontology (HPO) and Phenotype-Driven Diagnostics
- Gene Therapy Vectors: AAV, Lentivirus, and Delivery Mechanisms
- Newborn Screening Programs and Genetic Disease
- Penetrance and Variable Expressivity in Mendelian Disease
- Mitochondrial Diseases (cross-reference)