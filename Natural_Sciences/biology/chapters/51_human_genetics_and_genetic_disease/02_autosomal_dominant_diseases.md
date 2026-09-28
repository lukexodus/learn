## Autosomal Dominant Diseases


### Overview

Autosomal dominant diseases are a category of single gene disorders in which a mutation in just one copy (allele) of a gene located on a non-sex (autosomal) chromosome is sufficient to produce disease, even in the presence of a normal second copy. This contrasts with autosomal recessive conditions, which require both copies to be mutated. Autosomal dominant inheritance produces distinctive pedigree patterns and carries specific implications for risk prediction, penetrance, and molecular mechanism.

### Core Genetic Principles

**Key Points**

- Humans carry two alleles for most autosomal genes (one maternal, one paternal)
- In autosomal dominant disease, one mutant allele (heterozygous genotype) produces the disease phenotype
- Each child of an affected heterozygous parent has a 50% probability of inheriting the mutant allele, regardless of the child's sex
- The condition typically appears in every generation of an affected family (vertical transmission pattern), unless due to a new (de novo) mutation, incomplete penetrance, or germline mosaicism in a parent

### Pedigree Pattern

```mermaid
flowchart TD
    A[Affected Grandparent] --> B[Affected Parent - 50% risk]
    A --> C[Unaffected Parent]
    B --> D[Affected Child - 50% risk]
    B --> E[Unaffected Child - 50% risk]
    C --> F[Unaffected Child]
```

Classic hallmarks distinguishing autosomal dominant pedigrees:

- Affected individuals appear in multiple consecutive generations
- Male-to-male transmission is possible (distinguishing it from X-linked patterns)
- Unaffected individuals generally do not transmit the condition to offspring (except in cases of incomplete penetrance)
- Roughly equal proportion of affected males and females

### Molecular Mechanisms Underlying Dominance

A single mutant allele can cause disease through several distinct molecular mechanisms:

#### 1. Haploinsufficiency

One functional copy of the gene produces insufficient protein product for normal function, even though the second allele is entirely normal.

- **Example**: some cases of Marfan syndrome-related conditions, certain transcription factor haploinsufficiencies

#### 2. Dominant-Negative Effect

The mutant protein product actively interferes with the function of the normal protein produced by the healthy allele (e.g., by forming non-functional complexes).

- **Example**: many collagen gene mutations in osteogenesis imperfecta, where abnormal collagen chains disrupt assembly of otherwise normal collagen fibrils

#### 3. Gain-of-Function

The mutant allele produces a protein with a new, abnormal, or toxic function not present in the wild-type protein.

- **Example**: Huntington's disease, where the expanded polyglutamine tract in huntingtin protein confers toxic aggregation properties

$$\text{Dominant phenotype} = f(\text{one mutant allele}) \neq f(\text{no mutant alleles})$$

### Representative Autosomal Dominant Disorders

| Disease | Gene | Mechanism | Key Features |
| --- | --- | --- | --- |
| Huntington's disease | *HTT* | Gain-of-function (CAG repeat expansion) | Progressive neurodegeneration, chorea, typically adult-onset |
| Marfan syndrome | *FBN1* | Haploinsufficiency/dominant-negative | Skeletal, cardiovascular (aortic aneurysm risk), ocular abnormalities |
| Neurofibromatosis type 1 | *NF1* | Haploinsufficiency (tumor suppressor) | Café-au-lait spots, neurofibromas, Lisch nodules |
| Familial hypercholesterolemia | *LDLR* (common form) | Dominant-negative/loss of receptor function | Elevated LDL cholesterol, early cardiovascular disease |
| Achondroplasia | *FGFR3* | Gain-of-function | Most common form of short-limbed dwarfism |
| Hereditary breast/ovarian cancer syndrome | *BRCA1/BRCA2* | Haploinsufficiency (tumor suppressor, "two-hit" at cellular level) | Elevated lifetime risk of breast, ovarian, and other cancers |
| Osteogenesis imperfecta (most forms) | *COL1A1/COL1A2* | Dominant-negative | Bone fragility, blue sclerae, variable severity |

[Inference: mechanism classification (haploinsufficiency vs. dominant-negative vs. gain-of-function) can be more nuanced or debated for some conditions depending on the specific variant and functional studies; the table reflects generally accepted primary mechanisms.]

### Important Modifying Concepts

#### Incomplete Penetrance

Not all individuals carrying a pathogenic dominant allele will develop the phenotype.

- Complicates pedigree interpretation, since an "unaffected" individual may still carry and transmit the mutation
- **Example**: BRCA1/BRCA2 mutations confer elevated cancer risk but not certainty of developing cancer

#### Variable Expressivity

Among those who do express the phenotype, severity can range widely, even within the same family sharing the identical mutation.

- **Example**: neurofibromatosis type 1 can range from mild cutaneous findings to severe skeletal and neurological complications

#### Anticipation

Some autosomal dominant disorders caused by trinucleotide repeat expansions show increasing severity and/or earlier age of onset in successive generations, due to further repeat expansion during meiosis.

- **Example**: Huntington's disease, myotonic dystrophy

#### Genetic (Locus) Heterogeneity

Multiple different genes can independently cause the same or similar dominant phenotype (e.g., different genes implicated in Charcot-Marie-Tooth disease subtypes)

#### New (De Novo) Mutations

A mutation can arise spontaneously in a germ cell, producing an affected child from two unaffected parents, without prior family history.

- Recurrence risk for future children of the same parents is generally low but not zero, due to the possibility of germline mosaicism (a parent carrying the mutation in a subset of germ cells without somatic manifestation)

### Risk Calculation Example

For an affected parent (heterozygous, Aa) and unaffected partner (aa):

```python
from itertools import product
from collections import Counter

alleles_affected_parent = ['A', 'a']  # A = dominant mutant allele
alleles_unaffected_parent = ['a', 'a']

offspring_genotypes = [''.join(sorted(pair)) for pair in product(alleles_affected_parent, alleles_unaffected_parent)]
genotype_counts = Counter(offspring_genotypes)

total = len(offspring_genotypes)
for genotype, count in genotype_counts.items():
    phenotype = "Affected (carries dominant allele)" if 'A' in genotype else "Unaffected"
    print(f"{genotype}: {count}/{total} — {phenotype}")
```

**Output**



```
Aa: 2/4 — Affected (carries dominant allele)
aa: 2/4 — Unaffected
```

This confirms the expected 50% recurrence risk per pregnancy, independent of the number or outcome of prior pregnancies.

### Diagnostic and Clinical Workflow

```mermaid
flowchart TD
    A[Family History Suggests Dominant Pattern] --> B[Detailed Pedigree Construction]
    B --> C[Targeted Gene Testing if Known Familial Mutation]
    B --> D[Gene Panel or Exome Sequencing if Unknown]
    C --> E[Variant Confirmed]
    D --> E
    E --> F[Predictive Testing Offered to At-Risk Relatives]
    F --> G[Genetic Counseling - Penetrance, Expressivity Discussed]
```

**Key Points**

- **Predictive/presymptomatic testing**: testing unaffected at-risk relatives (e.g., children of an affected Huntington's disease parent) to determine carrier status before symptom onset; typically accompanied by structured genetic counseling given the significant psychological implications, especially for adult-onset, currently untreatable conditions
- **Prenatal and preimplantation genetic testing**: available for many autosomal dominant conditions with known familial mutations, allowing reproductive risk reduction

### Management Approaches

- **Surveillance-based management**: for conditions like hereditary cancer syndromes (BRCA1/2), enhanced screening protocols (earlier/more frequent imaging) rather than direct correction of the mutation
- **Risk-reducing interventions**: prophylactic procedures in select high-penetrance cancer syndromes
- **Symptom-targeted pharmacotherapy**: e.g., managing chorea in Huntington's disease, cardiovascular monitoring/beta-blockers in Marfan syndrome to reduce aortic complication risk
- **Emerging targeted therapies**: gene-silencing approaches (e.g., antisense oligonucleotides) designed to reduce expression of a toxic gain-of-function allele are in active clinical development for some conditions [Unverified: specific approval status and therapeutic availability change over time; current regulatory sources should be consulted for up-to-date status]

### Limitations and Open Challenges

- **Penetrance estimates vary by population and ascertainment method**: penetrance figures derived from clinically ascertained (symptomatic) families may overestimate risk compared to population-based studies, complicating individual risk counseling
- **Distinguishing de novo mutations from non-paternity or misattributed parentage**: requires careful clinical and sometimes additional genetic confirmation
- **Ethical complexity of predictive testing**: particularly for adult-onset, currently untreatable conditions, raising questions about testing minors, insurance/employment discrimination protections, and psychological impact
- **Variable expressivity complicates genotype-phenotype correlation**: makes it difficult to give precise individualized prognoses even when the exact mutation is known

### Applications

- Clinical genetic counseling and reproductive risk assessment
- Cascade/predictive testing of at-risk family members
- Development of targeted and gene-silencing therapeutics
- Population and family-based penetrance research

**Related Topics**

- Autosomal Recessive Diseases
- X-Linked Inheritance Patterns
- Trinucleotide Repeat Expansion Disorders
- Variant Classification (ACMG/AMP Guidelines)
- Hereditary Cancer Syndromes
- Genetic Counseling Principles