## Incomplete Dominance and Codominance

### Overview

Incomplete dominance and codominance are two extensions of classical Mendelian inheritance that describe heterozygous phenotypes which do not follow the simple "one allele fully masks the other" pattern of complete dominance. Both patterns demonstrate that allele interactions can produce phenotypic outcomes more complex than the dominant/recessive relationships Mendel originally described, yet both still follow predictable, quantifiable inheritance ratios.

### Incomplete Dominance

**Definition:** In incomplete dominance, the heterozygous phenotype is an intermediate blend between the two homozygous phenotypes. Neither allele is fully dominant; each contributes partially to the resulting phenotype, typically due to a gene dosage effect at the molecular level.

**Molecular Basis:** [Inference] Incomplete dominance commonly arises when the heterozygote produces roughly half the normal amount of functional gene product compared to the homozygous dominant genotype, and this reduced quantity is insufficient to produce the full dominant phenotype, resulting in an intermediate expression level instead.

**Notation Convention:** Because neither allele is strictly dominant or recessive, incomplete dominance is often notated using superscript letters rather than uppercase/lowercase pairs, to avoid implying a dominance hierarchy (e.g., $C^R$ for red and $C^W$ for white, rather than $R$ and $r$).

**Example:** In four o'clock flowers (*Mirabilis jalapa*) and snapdragons (*Antirrhinum majus*), crossing a red-flowered plant ($C^RC^R$) with a white-flowered plant ($C^WC^W$) produces all pink-flowered offspring ($C^RC^W$) in the F1 generation.

**F1 × F1 Cross ($C^RC^W \times C^RC^W$):**

|  | $C^R$ | $C^W$ |
| --- | --- | --- |
| **$C^R$** | $C^RC^R$ (Red) | $C^RC^W$ (Pink) |
| **$C^W$** | $C^RC^W$ (Pink) | $C^WC^W$ (White) |

Resulting phenotypic ratio: **1 Red : 2 Pink : 1 White**

Notably, this ratio is numerically identical to the genotypic ratio ($1 C^RC^R : 2 C^RC^W : 1 C^WC^W$), because each genotype corresponds to a visually distinct phenotype — unlike complete dominance, where genotypic and phenotypic ratios diverge (1:2:1 genotypic becomes 3:1 phenotypic).

### Codominance

**Definition:** In codominance, both alleles in a heterozygote are fully and simultaneously expressed, with each producing its own distinct, detectable phenotypic product. Unlike incomplete dominance, the two traits do not blend — both appear separately and completely.

**Molecular Basis:** Codominance typically occurs when both alleles encode functional but structurally distinct gene products (e.g., different antigen proteins or pigment molecules) that are each independently detectable, rather than one product diluting or blending with the other.

**Example:** The human **ABO blood group system** is the most widely cited example of codominance. The $I^A$ allele produces the A antigen and the $I^B$ allele produces the B antigen on red blood cell surfaces. An individual with genotype $I^AI^B$ expresses **both** antigens simultaneously, resulting in blood type AB.

**Example:** **Roan coat color** in cattle and horses results from codominance between red-coat and white-coat alleles. The heterozygous roan phenotype consists of a coat with individual red hairs and individual white hairs interspersed, each hair following the instruction of one allele or the other, rather than each hair appearing pink.

**Example:** Certain human conditions, such as **sickle cell trait**, exhibit codominance at the cellular/molecular level: heterozygous individuals ($Hb^AHb^S$) produce both normal and sickle-shaped hemoglobin molecules, both detectable via electrophoresis, even though the whole-organism disease phenotype is often described as recessive.

### Comparing Complete Dominance, Incomplete Dominance, and Codominance

```mermaid
flowchart TD
    A["Cross: Homozygous Trait 1 x Homozygous Trait 2"] --> B{Heterozygote Phenotype?}
    B -->|Matches one parent exactly,<br/>other trait fully masked| C[Complete Dominance]
    B -->|Intermediate blend,<br/>new third phenotype| D[Incomplete Dominance]
    B -->|Both parental traits visible<br/>simultaneously, not blended| E[Codominance]
    C --> F["Example: Purple x White pea flowers<br/>-> All purple F1"]
    D --> G["Example: Red x White snapdragons<br/>-> All pink F1"]
    E --> H["Example: Type A x Type B blood alleles<br/>-> Type AB (both antigens present)"]
```

### Side-by-Side Comparison Table

| Feature | Complete Dominance | Incomplete Dominance | Codominance |
| --- | --- | --- | --- |
| Heterozygote phenotype | Identical to homozygous dominant | Intermediate/blended | Both traits fully expressed |
| F1 phenotype (from pure-breeding parents) | Matches one parent | New, third phenotype | Combination of both parental phenotypes |
| F2 phenotypic ratio | 3:1 | 1:2:1 | 1:2:1 |
| F2 genotypic ratio | 1:2:1 | 1:2:1 | 1:2:1 |
| Genotype distinguishable from phenotype alone? | No (requires test cross) | Yes | Yes |
| Classic example | Mendel's pea flower color | Snapdragon/four o'clock flower color | ABO blood type, roan cattle coat |

**Key Point:** In both incomplete dominance and codominance, the genotypic ratio and phenotypic ratio are identical (1:2:1), because every genotype produces a visually distinguishable phenotype. This contrasts with complete dominance, where phenotype cannot distinguish $AA$ from $Aa$ without a test cross.

### Worked Example: Incomplete Dominance Probability Calculation

In *Mirabilis jalapa*, a pink-flowered plant ($C^RC^W$) is crossed with another pink-flowered plant ($C^RC^W$). Using probability rules (product rule and sum rule) rather than a Punnett square:

$$P(\text{Red}, C^RC^R) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$



$$P(\text{Pink}, C^RC^W \text{ or } C^WC^R) = \left(\frac{1}{2} \times \frac{1}{2}\right) + \left(\frac{1}{2} \times \frac{1}{2}\right) = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$$



$$P(\text{White}, C^WC^W) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

### Worked Example: Codominance with Multiple Alleles (ABO Blood Type)

A father with blood type AB ($I^AI^B$) and a mother with blood type O ($ii$) have children. Determine the possible offspring blood types.

**Punnett Square:**

|  | $I^A$ | $I^B$ |
| --- | --- | --- |
| **$i$** | $I^Ai$ | $I^Bi$ |
| **$i$** | $I^Ai$ | $I^Bi$ |

Resulting offspring: 50% Type A ($I^Ai$), 50% Type B ($I^Bi$). Notably, **no** AB or O offspring are possible from this particular cross, since the AB parent cannot contribute an $i$ allele, and the mother cannot contribute an $I^A$ or $I^B$ allele.

### Distinguishing Incomplete Dominance from Codominance in Practice

A common point of confusion is differentiating these two patterns when observing an unfamiliar heterozygous phenotype. The key diagnostic question is:

**"Does the heterozygote show a NEW, blended intermediate trait, or does it show BOTH original traits simultaneously and distinctly?"**

| Observation | Classification |
| --- | --- |
| Uniform pink color (blend of red and white) | Incomplete Dominance |
| Red and white patches/speckles both visible (not blended) | Codominance |
| Both A and B antigens detected on the same cell surface | Codominance |
| A color partway between two parental colors, with no trace of either original color | Incomplete Dominance |

### Common Misconceptions

- **Incomplete dominance and codominance are not the same as blending inheritance:** Pre-Mendelian "blending inheritance" theory assumed permanent, irreversible mixing of hereditary material, such that traits could never be recovered in later generations. Incomplete dominance produces a blended *phenotype*, but the underlying alleles remain discrete and unblended — as demonstrated by the F2 generation's reappearance of both original parental phenotypes (red and white) in the 1:2:1 ratio, following Mendelian segregation.
- **Codominance does not mean "two dominant alleles":** The term describes the relationship and simultaneous expression pattern between two alleles at a single locus, not an inherent property of the alleles being independently "dominant" in the traditional sense.
- **Neither pattern violates Mendel's laws:** Both incomplete dominance and codominance still follow the Law of Segregation and Law of Independent Assortment; they simply reflect different dominance relationships at the phenotypic expression level, layered on top of standard Mendelian allele transmission.

### Related Topics

- Dominance and Recessiveness
- Multiple Alleles and the ABO Blood Group System
- Genotype and Phenotype
- Probability Rules in Genetics
- Epistasis and Gene Interaction
- Polygenic Inheritance
- Statistical Analysis of Crosses