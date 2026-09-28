## Single Gene Disorders


### Overview

Single gene disorders (also called Mendelian or monogenic disorders) are conditions caused by mutations in a single gene, following predictable patterns of inheritance first described by Gregor Mendel. Unlike complex/polygenic diseases influenced by many genes and environmental factors, single gene disorders typically show clear, traceable inheritance patterns across generations, making them foundational to classical human genetics and clinical genetic counseling.

### Fundamental Concepts

**Key Points**

- A **gene** occupies a specific locus on a chromosome; humans carry two copies (alleles) of most autosomal genes, one from each parent
- A **mutation** is a change in DNA sequence that may alter gene product function
- **Genotype** refers to the specific allele combination an individual carries; **phenotype** refers to the observable trait/disease outcome
- **Penetrance**: the proportion of individuals with a disease-causing genotype who actually express the phenotype (complete vs. incomplete/reduced penetrance)
- **Expressivity**: the degree/severity to which a phenotype is expressed among affected individuals, which can vary even with the same genotype

### Modes of Inheritance

#### 1. Autosomal Dominant

A single mutant allele on a non-sex chromosome is sufficient to cause disease.

- Affected individuals typically have an affected parent (except in cases of new/de novo mutations)
- Each child of an affected parent has a 50% chance of inheriting the condition
- **Examples**: Huntington's disease, Marfan syndrome, familial hypercholesterolemia (some forms)

```mermaid
flowchart TD
    A[Affected Parent - Aa] --> B[Child 1 - Aa Affected 50%]
    A --> C[Child 2 - aa Unaffected 50%]
    D[Unaffected Parent - aa] --> B
    D --> C
```

#### 2. Autosomal Recessive

Disease requires two copies of the mutant allele (one from each parent); heterozygous carriers are typically unaffected.

- Often appears in siblings without a family history in prior generations (both parents are unaffected carriers)
- Risk increases with parental consanguinity, since related individuals are more likely to share the same rare recessive alleles
- Each child of two carrier parents has a 25% chance of being affected, 50% chance of being a carrier, 25% chance of inheriting neither mutant allele
- **Examples**: cystic fibrosis, sickle cell disease, Tay-Sachs disease, phenylketonuria (PKU)

$$P(\text{affected child}) = P(\text{allele from parent 1}) \times P(\text{allele from parent 2}) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

#### 3. X-linked Recessive

The gene resides on the X chromosome; since males have only one X, a single mutant allele causes disease in males, while females typically require two copies (or show milder/variable expression due to X-inactivation).

- Affected males cannot pass the condition to sons (who receive the Y chromosome) but all daughters become carriers
- **Examples**: hemophilia A/B, Duchenne muscular dystrophy, red-green color blindness

#### 4. X-linked Dominant

A single mutant allele on the X chromosome causes disease in both sexes, though presentation may differ.

- **Examples**: X-linked hypophosphatemic rickets, Rett syndrome (predominantly affects females; often lethal in males)

#### 5. Mitochondrial (Maternal) Inheritance

Genes encoded in mitochondrial DNA (mtDNA) are inherited exclusively from the mother, since sperm mitochondria are typically eliminated after fertilization.

- **Examples**: Leber hereditary optic neuropathy (LHON), MELAS syndrome
- **Heteroplasmy**: cells contain a mixture of normal and mutant mtDNA copies, and phenotype severity often correlates with the proportion of mutant mtDNA

### Types of Mutations Underlying Single Gene Disorders

- **Point mutations**: single nucleotide substitutions
  - Missense: changes one amino acid (may or may not affect function)
  - Nonsense: creates a premature stop codon, typically truncating and inactivating the protein
  - Silent: no amino acid change (due to codon degeneracy), typically no phenotypic effect
- **Insertions/deletions (indels)**: can cause frameshift mutations if not a multiple of three nucleotides, drastically altering the downstream protein sequence
- **Trinucleotide repeat expansions**: expansion of repetitive sequences beyond a normal threshold (e.g., CAG repeats in Huntington's disease), often showing **anticipation** — increasing severity/earlier onset in successive generations
- **Large structural variants**: deletions, duplications, or rearrangements spanning part or all of a gene

### Example: Cystic Fibrosis — A Detailed Case Study

**Key Points**

- Caused by mutations in the **CFTR** gene (cystic fibrosis transmembrane conductance regulator), encoding a chloride ion channel
- Most common mutation: **ΔF508**, a three-nucleotide deletion removing a phenylalanine residue, causing protein misfolding and degradation
- Autosomal recessive inheritance
- Loss of CFTR function disrupts chloride/fluid transport across epithelial membranes, leading to thick mucus accumulation in lungs, pancreas, and other organs
- Illustrates **allelic heterogeneity**: over 2,000 different CFTR mutations have been identified, with varying severity depending on the specific mutation class (some preserve partial protein function, correlating with milder disease)

### Genetic Heterogeneity Concepts

- **Allelic heterogeneity**: different mutations within the same gene cause the same or similar disease (as in CFTR/cystic fibrosis)
- **Locus heterogeneity**: mutations in different genes produce the same or a very similar clinical phenotype (e.g., retinitis pigmentosa can result from mutations in over 80 different genes)
- **Pleiotropy**: a single gene mutation affects multiple, seemingly unrelated organ systems or traits (e.g., Marfan syndrome affecting skeletal, cardiovascular, and ocular systems due to FBN1 mutations affecting connective tissue broadly)

### Diagnostic Approaches

```mermaid
flowchart TD
    A[Clinical Suspicion / Family History] --> B[Pedigree Analysis]
    B --> C[Targeted Genetic Testing]
    B --> D[Gene Panel Testing]
    B --> E[Whole Exome/Genome Sequencing]
    C --> F[Variant Identified]
    D --> F
    E --> F
    F --> G[Variant Classification - Pathogenic/VUS/Benign]
    G --> H[Genetic Counseling]
```

- **Pedigree analysis**: constructing a family tree annotated with affected/unaffected status across generations to infer inheritance pattern
- **Single-gene/targeted testing**: sequencing a specific gene when clinical suspicion is high (e.g., known familial mutation)
- **Gene panels**: simultaneously testing a curated set of genes associated with a phenotype category (e.g., a cardiomyopathy panel)
- **Whole exome sequencing (WES) / whole genome sequencing (WGS)**: broader, unbiased approaches used when the causal gene is unknown or panels are uninformative
- **Variant classification**: following standardized frameworks (e.g., ACMG/AMP guidelines) to classify variants as pathogenic, likely pathogenic, variant of uncertain significance (VUS), likely benign, or benign, based on population frequency, functional data, segregation with disease, and computational predictions

### Practical Example: Pedigree Risk Calculation

For an autosomal recessive condition where both parents are known carriers (Aa × Aa):

```python
from itertools import product

alleles_parent1 = ['A', 'a']
alleles_parent2 = ['A', 'a']

offspring_genotypes = [''.join(sorted(pair)) for pair in product(alleles_parent1, alleles_parent2)]

from collections import Counter
genotype_counts = Counter(offspring_genotypes)

total = len(offspring_genotypes)
for genotype, count in genotype_counts.items():
    phenotype = "Affected" if genotype == 'aa' else "Carrier" if genotype == 'Aa' else "Unaffected"
    print(f"{genotype}: {count}/{total} ({phenotype})")
```

**Output**



```
AA: 1/4 (Unaffected)
Aa: 2/4 (Carrier)
aa: 1/4 (Affected)
```

### Treatment Approaches

- **Symptomatic/supportive management**: addressing disease manifestations without correcting the underlying genetic cause (historically the most common approach)
- **Enzyme replacement therapy**: supplying a missing enzyme product (e.g., for certain lysosomal storage disorders)
- **Small-molecule targeted therapy**: drugs that correct specific protein defects (e.g., CFTR modulators like ivacaftor/lumacaftor, which improve function of specific mutant CFTR proteins)
- **Gene therapy**: introducing a functional gene copy (e.g., AAV-vector-based therapies approved for certain conditions) or gene-editing approaches (e.g., CRISPR-based therapies), representing an evolving area of clinical application [Unverified: the specific set of approved gene therapies and editing techniques changes over time as regulatory approvals evolve; consult current regulatory sources for up-to-date status]

### Genetic Counseling Considerations

**Key Points**

- Provides information on recurrence risk, inheritance pattern, and reproductive options (e.g., prenatal testing, preimplantation genetic testing)
- Addresses psychosocial impact of diagnosis on individuals and families
- Must account for reduced penetrance and variable expressivity when communicating risk, since a positive genetic result does not always guarantee disease manifestation or a specific severity

### Limitations and Open Challenges

- **Variants of uncertain significance (VUS)**: a substantial fraction of identified variants cannot be confidently classified as pathogenic or benign with current evidence, complicating clinical interpretation
- **Incomplete penetrance and variable expressivity**: complicate risk prediction even for well-characterized pathogenic variants
- **Modifier genes and gene-environment interactions**: even "single gene" disorders can show phenotypic variation influenced by other genes or environmental factors, blurring the line with complex traits [Inference: this is a widely recognized nuance rather than a strict counterexample to Mendelian inheritance]
- **Access and equity**: genetic testing and emerging gene therapies are not uniformly accessible across populations and healthcare systems

### Applications

- Prenatal and carrier screening programs
- Newborn screening panels (e.g., PKU, sickle cell disease)
- Personalized/precision medicine treatment selection
- Family planning and reproductive genetic counseling
- Drug development targeting specific molecular defects

**Related Topics**

- Pedigree Analysis and Inheritance Patterns
- Variant Classification (ACMG/AMP Guidelines)
- Complex/Polygenic Disease Genetics
- Gene Therapy and CRISPR Applications
- Newborn and Carrier Screening Programs
- Genetic Counseling Principles