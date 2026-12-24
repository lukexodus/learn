## Multiple Alleles and Blood Groups

### Overview

Multiple alleles refers to the existence of more than two allelic variants for a single gene within a population, even though any individual diploid organism can carry only two of those alleles at once. This extension of Mendelian genetics expands the number of possible genotypes and phenotypes beyond the simple two-allele model Mendel originally studied. The human ABO blood group system is the classic and most widely taught example, combining multiple alleles with codominance.

### Basic Concept of Multiple Alleles

In a population, a single gene locus can have three, four, or more different allele variants, each arising through independent mutation events over evolutionary history. While a population may carry many alleles for a gene, each individual organism, being diploid, possesses only two of these alleles (one from each parent).

**Key Distinction:** Multiple alleles describes allelic diversity *within a population*, whereas an individual's genotype for that gene is still limited to two alleles, following standard Mendelian segregation.

### The ABO Blood Group System

The ABO blood group system in humans is controlled by a single gene (the *I* gene, for isohemagglutinin) located on chromosome 9, which has three common allelic variants:

- $I^A$: Produces the A antigen on red blood cell surfaces
- $I^B$: Produces the B antigen on red blood cell surfaces
- $i$: Produces no functional antigen (a loss-of-function/null allele)

**Dominance Relationships:**

- $I^A$ is dominant over $i$
- $I^B$ is dominant over $i$
- $I^A$ and $I^B$ are **codominant** with each other

### Genotype-Phenotype Correspondence Table

| Genotype | Blood Type (Phenotype) | Antigens Present on RBCs |
| --- | --- | --- |
| $I^AI^A$ | Type A | A antigen only |
| $I^Ai$ | Type A | A antigen only |
| $I^BI^B$ | Type B | B antigen only |
| $I^Bi$ | Type B | B antigen only |
| $I^AI^B$ | Type AB | Both A and B antigens |
| $ii$ | Type O | No antigens |

### Molecular Basis of ABO Alleles

[Inference] The $I^A$ and $I^B$ alleles encode glycosyltransferase enzyme variants that differ by a small number of amino acids, each catalyzing the addition of a different terminal sugar molecule (N-acetylgalactosamine for the A antigen, or galactose for the B antigen) onto a shared precursor molecule (the H antigen) on the red blood cell surface. The $i$ allele encodes a non-functional enzyme variant that cannot add either sugar, leaving the precursor H antigen unmodified, which is why type O blood is often described as lacking A/B antigens entirely.

### Number of Possible Genotypes with Multiple Alleles

With $n$ alleles for a gene, the number of possible genotypes (accounting for both homozygous and heterozygous combinations) is given by:

$$\text{Number of genotypes} = \frac{n(n+1)}{2}$$

For the ABO system with $n = 3$ alleles ($I^A$, $I^B$, $i$):

$$\frac{3(3+1)}{2} = \frac{3 \times 4}{2} = 6 \text{ genotypes}$$

This matches the six genotypes listed in the table above ($I^AI^A$, $I^Ai$, $I^BI^B$, $I^Bi$, $I^AI^B$, $ii$), which collectively produce only 4 distinguishable phenotypes (A, B, AB, O).

### Worked Example: ABO Cross

A father with blood type A, genotype $I^Ai$ (heterozygous), and a mother with blood type B, genotype $I^Bi$ (heterozygous), have children. Determine the possible offspring blood types and their probabilities.

**Punnett Square:**

|  | $I^A$ | $i$ |
| --- | --- | --- |
| **$I^B$** | $I^AI^B$ | $I^Bi$ |
| **$i$** | $I^Ai$ | $ii$ |

**Resulting offspring probabilities:**

$$P(\text{Type AB}, I^AI^B) = \frac{1}{4} \qquad P(\text{Type B}, I^Bi) = \frac{1}{4}$$



$$P(\text{Type A}, I^Ai) = \frac{1}{4} \qquad P(\text{Type O}, ii) = \frac{1}{4}$$

This example illustrates a commonly tested paternity/genetics concept: two parents who are neither type AB nor type O can still produce a child of any of the four blood types, including type O (if both parents carry a hidden recessive $i$ allele) and type AB (if each parent contributes their dominant allele).

### The Rh Factor: A Second Multiple-Allele/Simple System

Human blood typing also incorporates the Rh factor, commonly simplified to a single gene with two alleles ($Rh^+$ dominant, $Rh^-$ recessive), though the actual RHD/RHCE gene complex is more molecularly complex. [Inference] For introductory Mendelian genetics purposes, the Rh factor is typically modeled as simple complete dominance, independent of the ABO gene locus, combining with it to produce the familiar eight blood type classifications (A+, A−, B+, B−, AB+, AB−, O+, O−).

### Combined ABO and Rh Inheritance (Independent Assortment)

Since the ABO gene (chromosome 9) and the Rh gene (chromosome 1) are located on different chromosomes, they assort independently, and the product rule applies when calculating combined probabilities.

**Example:** A cross between $I^Ai \, Rh^+Rh^-$ and $I^Bi \, Rh^+Rh^-$ parents. To find the probability of a Type AB, Rh-negative child:

$$P(I^AI^B) \times P(Rh^-Rh^-) = \frac{1}{4} \times \frac{1}{4} = \frac{1}{16}$$

### Blood Type Inheritance Flow Diagram

```mermaid
flowchart TD
    A["I gene (chromosome 9)<br/>3 alleles: I^A, I^B, i"] --> B{Genotype combination}
    B -->|"I^A I^A or I^A i"| C[Type A phenotype]
    B -->|"I^B I^B or I^B i"| D[Type B phenotype]
    B -->|"I^A I^B"| E["Type AB phenotype<br/>(codominance: both antigens present)"]
    B -->|"i i"| F["Type O phenotype<br/>(no functional antigen produced)"]
```

### Other Examples of Multiple Alleles in Genetics

- **Rabbit coat color:** Controlled by a series of four alleles at the C locus, forming a dominance hierarchy: full color ($C$) > chinchilla ($c^{ch}$) > Himalayan ($c^h$) > albino ($c$), where each allele is dominant over all alleles listed after it.
- **Human HLA (Human Leukocyte Antigen) genes:** [Inference] The HLA gene complex, involved in immune system antigen recognition, is among the most polymorphic gene regions known in humans, with dozens to hundreds of allelic variants at certain loci, which is clinically significant for organ transplant compatibility matching.
- **Drosophila eye color:** The *white* gene locus in fruit flies has multiple allelic variants producing a range of eye colors (white, eosin, cherry, apricot, among others), illustrating multiple alleles with varying degrees of dominance.

### Forensic and Paternity Applications

Blood type inheritance rules have historically been used (though largely superseded by DNA fingerprinting/STR analysis in modern practice) to exclude potential fathers in paternity questions, based on the principle that a child cannot possess an antigen/allele not present in either biological parent.

**Example:** A child with Type AB blood cannot have a Type O parent, since a Type O parent (genotype $ii$) can only contribute an $i$ allele, which cannot combine with another $i$ allele to produce the $I^AI^B$ genotype required for Type AB.

### Common Misconceptions

- **Multiple alleles does not mean an individual has more than two alleles:** Each diploid individual still carries exactly two alleles for the gene; "multiple alleles" refers to the total variation present across the population's gene pool.
- **Type O is not "the absence of blood type":** Type O results from a specific genotype ($ii$) at the ABO locus and is itself a distinct, common phenotype — it does not indicate an unknown or undetermined blood type.
- **Codominance in the ABO system is locus-specific:** The codominant relationship applies specifically between the $I^A$ and $I^B$ alleles; both are independently dominant over the $i$ allele, illustrating that dominance relationships can differ depending on which two alleles from a multi-allele series are being compared.

### Related Topics

- Incomplete Dominance and Codominance
- Dominance and Recessiveness
- Probability Rules in Genetics
- Pedigree Analysis
- Gene Linkage and Independent Assortment
- Polygenic Inheritance
- Rh Factor and Hemolytic Disease of the Newborn