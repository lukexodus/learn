## Dominance and Recessiveness

### Overview

Dominance and recessiveness describe the relationship between two alleles of a gene and how that relationship determines an organism's observable phenotype. When an organism is heterozygous (carrying two different alleles for a gene), the dominance relationship between those alleles dictates which trait is expressed, which is masked, or whether a blended or combined phenotype results. This concept, first described by Gregor Mendel, underlies the predictability of inheritance patterns in classical genetics.

### Basic Definitions

- **Dominant allele:** An allele that is expressed in the phenotype whenever it is present, whether in the homozygous ($AA$) or heterozygous ($Aa$) state. Conventionally represented with an uppercase letter (e.g., $A$).
- **Recessive allele:** An allele whose phenotypic effect is masked in the presence of a dominant allele, and is only expressed in the homozygous state ($aa$). Conventionally represented with a lowercase letter (e.g., $a$).
- **Homozygous dominant:** Genotype with two copies of the dominant allele ($AA$).
- **Homozygous recessive:** Genotype with two copies of the recessive allele ($aa$).
- **Heterozygous:** Genotype with one dominant and one recessive allele ($Aa$); also called a "carrier" for recessive traits.
- **Phenotype:** The observable physical or biochemical characteristic resulting from the genotype.
- **Genotype:** The specific allelic combination an individual carries for a given gene.

### Molecular Basis of Dominance

Dominance is fundamentally a functional, not a physical, relationship between alleles — it emerges from how gene products (usually proteins) interact at the biochemical level, not from one allele "overpowering" another.

**Common molecular explanations for recessive alleles:**

1. **Loss-of-function mutations:** Many recessive alleles result in a non-functional or reduced-function protein. In a heterozygote, the single functional (dominant) allele often produces enough functional protein to achieve a normal phenotype, a phenomenon called **haplosufficiency**.
2. **Enzyme threshold effects:** For many metabolic pathways, 50% of normal enzyme activity (as produced by one functional allele) is sufficient to maintain a normal phenotype, masking the presence of the non-functional allele.

**Example:** In humans, the allele for Tay-Sachs disease results in a non-functional hexosaminidase A enzyme. Heterozygous carriers produce roughly half the normal enzyme levels but remain phenotypically unaffected because this amount is sufficient for normal lipid metabolism.

### Complete Dominance

In **complete dominance**, the heterozygous phenotype is indistinguishable from the homozygous dominant phenotype. This is the classical dominance pattern studied by Mendel.

**Example:** In Mendel's pea plants, the allele for purple flowers ($P$) is completely dominant over the allele for white flowers ($p$). Both $PP$ and $Pp$ genotypes produce purple flowers; only $pp$ produces white flowers.

**Punnett Square: $Pp \times Pp$**

|  | $P$ | $p$ |
| --- | --- | --- |
| **$P$** | $PP$ | $Pp$ |
| **$p$** | $Pp$ | $pp$ |

Resulting phenotypic ratio: 3 purple : 1 white

Resulting genotypic ratio: 1 $PP$ : 2 $Pp$ : 1 $pp$

### Incomplete Dominance

In **incomplete dominance**, the heterozygote displays a phenotype that is intermediate (a blend) between the two homozygous phenotypes. Neither allele is fully dominant over the other.

**Example:** In snapdragons (*Antirrhinum majus*), crossing a red-flowered plant ($C^RC^R$) with a white-flowered plant ($C^WC^W$) produces pink-flowered offspring ($C^RC^W$) — a visible blend rather than one color masking the other.

**Punnett Square: $C^RC^W \times C^RC^W$**

|  | $C^R$ | $C^W$ |
| --- | --- | --- |
| **$C^R$** | $C^RC^R$ (red) | $C^RC^W$ (pink) |
| **$C^W$** | $C^RC^W$ (pink) | $C^WC^W$ (white) |

Resulting phenotypic ratio: 1 red : 2 pink : 1 white (identical to the genotypic ratio, since each genotype has a distinct phenotype)

### Codominance

In **codominance**, both alleles are fully and simultaneously expressed in the heterozygote, with neither masking nor blending with the other. Both phenotypic traits appear distinctly and separately.

**Example:** The human ABO blood group system exhibits codominance between the $I^A$ and $I^B$ alleles. An individual with genotype $I^AI^B$ expresses **both** A and B antigens on their red blood cells simultaneously (blood type AB), rather than a blended "intermediate" antigen.

**Example:** Roan coat color in cattle, where a heterozygous individual displays a coat with distinct patches or an interspersed mixture of both red and white hairs, each following its own genetic instruction, rather than producing a uniform pink coat as incomplete dominance would.

### Distinguishing Incomplete Dominance from Codominance

| Feature | Incomplete Dominance | Codominance |
| --- | --- | --- |
| Heterozygote phenotype | Blended/intermediate | Both traits fully and separately expressed |
| Example | Pink flowers from red × white | AB blood type from $I^A$ × $I^B$ |
| Visual result | A new, third phenotype (blend) | Both original phenotypes visible together |
| Molecular basis | Partial gene product (dosage effect) | Both alleles produce distinct, independently detectable products |

```mermaid
flowchart LR
    A["Homozygous Red (RR)"] --- X((Cross))
    B["Homozygous White (WW)"] --- X
    X --> C{Dominance Type}
    C -->|Complete Dominance| D["All offspring RED<br/>(R fully masks W)"]
    C -->|Incomplete Dominance| E["All offspring PINK<br/>(blended phenotype)"]
    C -->|Codominance| F["All offspring RED-AND-WHITE<br/>(both traits visible, e.g. spotted)"]
```

### Multiple Alleles

While a single individual carries only two alleles for a given gene, more than two allele variants can exist within a population. Dominance relationships among multiple alleles can form a hierarchy.

**Example:** The ABO blood group system has three alleles: $I^A$, $I^B$, and $i$.

- $I^A$ and $I^B$ are each dominant over $i$
- $I^A$ and $I^B$ are codominant with each other

**Genotype-Phenotype relationships:**

| Genotype | Phenotype (Blood Type) |
| --- | --- |
| $I^AI^A$ or $I^Ai$ | Type A |
| $I^BI^B$ or $I^Bi$ | Type B |
| $I^AI^B$ | Type AB |
| $ii$ | Type O |

### Dominant vs. Recessive Pedigree Clues

| Observation in Pedigree | Suggests |
| --- | --- |
| Trait skips generations | Recessive |
| Two unaffected parents have an affected child | Recessive |
| Trait appears in every generation | Dominant |
| Affected individual always has an affected parent | Dominant |
| Unaffected × unaffected never produces affected offspring | Dominant |

### Common Misconceptions

- **"Dominant" does not mean "more common" or "better":** Dominance describes an expression relationship between alleles, not the frequency or evolutionary fitness of an allele within a population. Many genetic disorders (e.g., Huntington's disease) are caused by dominant alleles, while beneficial or common traits can be recessive.
- **"Recessive" does not mean "weaker" biochemically:** The recessive allele is not physically weaker; it is simply masked when a functional dominant allele's gene product is sufficient to produce the normal phenotype.
- **Dominance is trait-specific, not allele-universal:** An allele is not inherently "dominant" in some absolute sense — dominance is defined only in relation to a specific alternate allele for the same gene and a specific phenotype being observed.
- **Complete dominance is not universal:** Historically many textbooks emphasized only complete dominance from Mendel's pea experiments, but incomplete dominance and codominance are common and well-documented across many species, including humans (e.g., sickle cell trait shows codominant expression at the molecular/cellular level, even though it is sometimes described as recessive at the whole-organism disease-phenotype level).

### Related Topics

- Probability Rules in Genetics
- Punnett Squares and Predicting Genetic Crosses
- Multiple Alleles and the ABO Blood Group System
- Pedigree Analysis
- Molecular Basis of Gene Expression (Enzyme Function and Haplosufficiency)
- Epistasis and Gene Interaction
- Polygenic Inheritance