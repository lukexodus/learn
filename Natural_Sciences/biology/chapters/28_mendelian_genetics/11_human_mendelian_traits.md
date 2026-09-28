## Human Mendelian Traits


### Overview

Human Mendelian traits are characteristics controlled by a single gene locus that follow the classical inheritance patterns described by Gregor Mendel: dominant, recessive, and sex-linked transmission. While many human traits are polygenic or influenced by complex gene-environment interactions, a subset of traits and disorders are controlled by single genes with clear, predictable inheritance patterns, making them valuable teaching examples and clinically significant for genetic counseling.

### Categories of Human Mendelian Traits

Human single-gene traits are generally classified into four major inheritance categories, based on chromosome location (autosomal vs. sex-linked) and dominance relationship (dominant vs. recessive):

1. Autosomal Dominant
2. Autosomal Recessive
3. X-linked Dominant
4. X-linked Recessive

(Y-linked and mitochondrial inheritance, while technically single-gene patterns, are far rarer and are addressed separately under Pedigree Analysis.)

### Autosomal Dominant Traits

Autosomal dominant traits are expressed when only one copy of the dominant allele is present, located on one of the 22 non-sex chromosome pairs (autosomes).

**Common Examples (Non-Disease Traits):**

| Trait | Dominant Phenotype | Recessive Phenotype |
| --- | --- | --- |
| Widow's peak | Pointed hairline | Straight hairline |
| Free earlobes | Detached earlobe | Attached earlobe |
| Dimples | Presence of dimples | Absence of dimples |
| Cleft chin | Presence of chin cleft | Smooth chin |
| Tongue rolling | Ability to roll tongue | Inability to roll tongue |
| Hitchhiker's thumb (distal hyperextensibility) | Straight thumb | Curved/hyperextensible thumb |

[Unverified] Note: Several traits historically presented in introductory biology courses as simple single-gene dominant/recessive traits — including tongue rolling, earlobe attachment, and widow's peak — have been questioned or revised in later genetic research suggesting polygenic or more complex inheritance for at least some of them; they remain widely used as illustrative teaching examples despite this ongoing scientific debate.

**Common Examples (Genetic Disorders):**

| Disorder | Description |
| --- | --- |
| Huntington's disease | Progressive neurodegenerative disorder; typically adult-onset |
| Achondroplasia | Most common form of dwarfism, caused by an FGFR3 gene mutation |
| Marfan syndrome | Connective tissue disorder affecting skeletal, cardiovascular, and ocular systems |
| Neurofibromatosis type 1 | Tumors form along nerve tissue |
| Familial hypercholesterolemia | Elevated LDL cholesterol, increased cardiovascular disease risk |

### Autosomal Recessive Traits

Autosomal recessive traits require two copies of the recessive allele to be expressed; heterozygous individuals are unaffected carriers.

**Common Examples (Non-Disease Traits):**

| Trait | Recessive Phenotype |
| --- | --- |
| Attached earlobes | Earlobe attached directly to head |
| Straight hairline | Absence of widow's peak |
| Red hair (in many populations) | Associated with variants in the MC1R gene |

**Common Examples (Genetic Disorders):**

| Disorder | Description |
| --- | --- |
| Cystic fibrosis | Mutation in the CFTR gene affecting chloride ion transport, leading to thick mucus buildup |
| Sickle cell anemia | Mutation in the HBB gene causing abnormal hemoglobin (HbS); red blood cells become sickle-shaped |
| Tay-Sachs disease | Deficiency of hexosaminidase A enzyme, leading to progressive neurodegeneration |
| Phenylketonuria (PKU) | Inability to metabolize the amino acid phenylalanine due to PAH gene mutation |
| Albinism | Deficiency in melanin production |

**Note on Sickle Cell Trait:** [Inference] Sickle cell anemia is frequently classified as autosomal recessive in introductory contexts because two copies of the HbS allele are required for full-blown disease symptoms; however, heterozygous carriers (sickle cell trait) exhibit some detectable cellular-level effects (partial sickling under low oxygen conditions), illustrating that a trait can display recessive inheritance at the whole-organism phenotype level while showing codominant characteristics at the molecular/cellular level.

### X-Linked Recessive Traits

X-linked recessive traits are caused by recessive alleles on the X chromosome. Because males are hemizygous (only one X chromosome), a single copy of the recessive allele is sufficient to produce the phenotype in males, making affected males substantially more common than affected females.

**Common Examples:**

| Disorder/Trait | Description |
| --- | --- |
| Red-green color blindness | Inability to distinguish certain red and green hues; affects a notable percentage of males in many populations |
| Hemophilia A/B | Deficiency in blood clotting factors (Factor VIII or IX) |
| Duchenne muscular dystrophy | Progressive muscle degeneration due to dystrophin gene mutation |
| Glucose-6-phosphate dehydrogenase (G6PD) deficiency | Red blood cell enzyme deficiency affecting oxidative stress response |

### X-Linked Dominant Traits

X-linked dominant traits are rarer than the other three categories. A single copy of the dominant allele on the X chromosome is sufficient for expression in both males and females.

**Examples:**

| Disorder | Description |
| --- | --- |
| X-linked hypophosphatemic rickets | Impaired phosphate reabsorption in kidneys, leading to bone mineralization defects |
| Rett syndrome | Neurodevelopmental disorder; typically more commonly observed in females, as it is often lethal in hemizygous males prenatally |

### Genotype-Phenotype Summary Diagram

```mermaid
flowchart TD
    A[Human Mendelian Trait] --> B{Chromosome location?}
    B -->|Autosome| C{Dominance?}
    B -->|X chromosome| D{Dominance?}
    C -->|Dominant| E["e.g., Huntington's disease,<br/>Widow's peak, Achondroplasia"]
    C -->|Recessive| F["e.g., Cystic fibrosis,<br/>Attached earlobes, Tay-Sachs"]
    D -->|Dominant| G["e.g., X-linked hypophosphatemic rickets<br/>(rare category)"]
    D -->|Recessive| H["e.g., Hemophilia, Color blindness,<br/>Duchenne muscular dystrophy"]
```

### Applying Probability Rules to Human Traits

Human trait inheritance follows the same probability principles established in general Mendelian genetics (sum rule, product rule, and conditional probability).

**Example:** Two individuals, both heterozygous carriers of the cystic fibrosis allele ($Cc \times Cc$), want to know the probability their child will be affected.

$$P(\text{affected, } cc) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

**Example:** A color-blind father ($X^bY$) and a homozygous unaffected mother ($X^BX^B$) have children. Applying a Punnett square:

|  | $X^B$ | $X^B$ |
| --- | --- | --- |
| **$X^b$** | $X^BX^b$ | $X^BX^b$ |
| **$Y$** | $X^BY$ | $X^BY$ |

All daughters are carriers ($X^BX^b$, unaffected), and all sons are unaffected ($X^BY$), since the father's Y chromosome (not his X) is passed to sons — a hallmark pattern of X-linked recessive inheritance used to distinguish it on pedigrees.

### Limitations of the Simple Mendelian Model for Human Traits

- **Many classic "textbook" traits are more complex than originally taught:** [Unverified] Traits such as tongue rolling, earlobe attachment, and handedness have been reassessed by subsequent research and may involve multiple genes, incomplete penetrance, or significant environmental influence, rather than being controlled by a single simple dominant/recessive gene pair as traditionally presented in introductory coursework.
- **Most human traits are polygenic:** Height, skin color, eye color (beyond simplified brown/blue models), and intelligence involve multiple genes and environmental factors, and do not follow simple Mendelian ratios.
- **Incomplete penetrance and variable expressivity:** Many dominant disorders (e.g., certain neurofibromatosis presentations) show variability in whether and how severely the phenotype manifests, even among individuals with identical genotypes.
- **Ethical and experimental constraints:** Unlike model organisms (pea plants, fruit flies), controlled breeding experiments are not conducted in humans; inheritance patterns must be inferred entirely from observational pedigree data and molecular genetic testing.

### Human Mendelian Disorders: Quick Reference Table

| Disorder | Inheritance Pattern | Affected Gene/Chromosome |
| --- | --- | --- |
| Huntington's disease | Autosomal Dominant | HTT gene, chromosome 4 |
| Cystic fibrosis | Autosomal Recessive | CFTR gene, chromosome 7 |
| Sickle cell anemia | Autosomal Recessive | HBB gene, chromosome 11 |
| Tay-Sachs disease | Autosomal Recessive | HEXA gene, chromosome 15 |
| Hemophilia A | X-linked Recessive | F8 gene, X chromosome |
| Duchenne muscular dystrophy | X-linked Recessive | DMD gene, X chromosome |
| Achondroplasia | Autosomal Dominant | FGFR3 gene, chromosome 4 |
| Marfan syndrome | Autosomal Dominant | FBN1 gene, chromosome 15 |

### Related Topics

- Pedigree Analysis
- Dominance and Recessiveness
- Genotype and Phenotype
- Probability Rules in Genetics
- Statistical Analysis of Crosses
- Sex-Linked Inheritance and the Chromosomal Basis of Heredity
- Genetic Counseling and Carrier Screening
- Polygenic Inheritance and Complex Traits