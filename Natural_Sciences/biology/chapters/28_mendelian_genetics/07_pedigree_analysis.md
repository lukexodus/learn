## Pedigree Analysis


### Overview

Pedigree analysis is the study of family trees (pedigrees) to trace the inheritance pattern of a particular genetic trait or disorder across generations. Since controlled breeding experiments cannot ethically be performed on humans, pedigrees serve as the primary tool geneticists use to determine whether a trait is dominant or recessive, and whether the gene responsible is located on an autosome or a sex chromosome (X-linked or Y-linked).

### Standard Pedigree Symbols

Pedigrees follow standardized conventions established for clarity and consistency across genetics and clinical contexts.

| Symbol | Meaning |
| --- | --- |
| Square | Male individual |
| Circle | Female individual |
| Diamond | Individual of unspecified/unknown sex |
| Filled (shaded) shape | Affected individual (expresses the trait) |
| Unfilled (open) shape | Unaffected individual |
| Half-filled shape | Carrier (heterozygous, typically for recessive disorders) |
| Horizontal line connecting shapes | Mating/union between two individuals |
| Vertical line descending | Line of descent to offspring |
| Horizontal line connecting siblings | Sibship line (joins children of the same parents) |
| Double horizontal line | Consanguineous mating (related individuals, e.g., cousins) |
| Roman numerals (I, II, III...) | Generation number |
| Arabic numerals (1, 2, 3...) | Individual number within a generation |
| Circle/square with a small dot inside | Carrier symbol used in some notations, particularly for X-linked recessive traits |
| Diagonal line through a symbol | Deceased individual |

### Basic Pedigree Structure (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="Arial, sans-serif">
<title>Basic Pedigree Symbol Key (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />


<text x="20" y="30" font-size="14" font-weight="bold" fill="#222">I</text>

<rect x="120" y="15" width="30" height="30" fill="none" stroke="#000" stroke-width="2" />

<text x="135" y="65" font-size="12" text-anchor="middle">1 (Male, unaffected)</text>

<circle cx="255" cy="30" r="15" fill="#333" stroke="#000" stroke-width="2" />

<text x="255" y="65" font-size="12" text-anchor="middle">2 (Female, affected)</text>

<line x1="150" y1="30" x2="240" y2="30" stroke="#000" stroke-width="2" />


<line x1="195" y1="30" x2="195" y2="110" stroke="#000" stroke-width="2" />


<text x="20" y="150" font-size="14" font-weight="bold" fill="#222">II</text>

<line x1="80" y1="150" x2="310" y2="150" stroke="#000" stroke-width="2" />

<line x1="195" y1="110" x2="195" y2="150" stroke="#000" stroke-width="2" />

<rect x="65" y="150" width="30" height="30" fill="none" stroke="#000" stroke-width="2" />
<text x="80" y="200" font-size="12" text-anchor="middle">1</text>
<line x1="80" y1="150" x2="80" y2="150" />
<circle cx="195" cy="165" r="15" fill="none" stroke="#000" stroke-width="2" />
<line x1="195" y1="150" x2="195" y2="150" />
<text x="195" y="200" font-size="12" text-anchor="middle">2 (unaffected carrier)</text>
<line x1="180" y1="165" x2="210" y2="165" stroke="#000" stroke-width="1" opacity="0" />
<rect x="295" y="150" width="30" height="30" fill="#333" stroke="#000" stroke-width="2" />
<text x="310" y="200" font-size="12" text-anchor="middle">3 (affected, married in)</text>
<line x1="195" y1="165" x2="310" y2="165" stroke="#000" stroke-width="2" />

<line x1="252" y1="165" x2="252" y2="250" stroke="#000" stroke-width="2" />
<line x1="150" y1="250" x2="380" y2="250" stroke="#000" stroke-width="2" />


<text x="20" y="290" font-size="14" font-weight="bold" fill="#222">III</text>

<line x1="150" y1="250" x2="150" y2="270" stroke="#000" stroke-width="2" />

<rect x="135" y="270" width="30" height="30" fill="none" stroke="#000" stroke-width="2" />

<text x="150" y="320" font-size="12" text-anchor="middle">1</text>

<line x1="252" y1="250" x2="252" y2="270" stroke="#000" stroke-width="2" />
<circle cx="252" cy="285" r="15" fill="#333" stroke="#000" stroke-width="2" />
<text x="252" y="320" font-size="12" text-anchor="middle">2 (affected)</text>
<line x1="380" y1="250" x2="380" y2="270" stroke="#000" stroke-width="2" />
<rect x="365" y="270" width="30" height="30" fill="none" stroke="#000" stroke-width="2" />
<line x1="365" y1="270" x2="395" y2="300" stroke="#000" stroke-width="2" />
<text x="380" y="320" font-size="12" text-anchor="middle">3 (deceased)</text>

<rect x="450" y="20" width="230" height="180" fill="#f7f7f7" stroke="#ccc" />
<text x="460" y="40" font-size="13" font-weight="bold">Legend</text>
<rect x="460" y="55" width="18" height="18" fill="none" stroke="#000" stroke-width="2" />
<text x="490" y="69" font-size="11">Unaffected male</text>
<circle cx="469" cy="90" r="9" fill="none" stroke="#000" stroke-width="2" />
<text x="490" y="94" font-size="11">Unaffected female</text>
<rect x="460" y="105" width="18" height="18" fill="#333" stroke="#000" stroke-width="2" />
<text x="490" y="119" font-size="11">Affected male</text>
<circle cx="469" cy="140" r="9" fill="#333" stroke="#000" stroke-width="2" />
<text x="490" y="144" font-size="11">Affected female</text>
<line x1="460" y1="165" x2="478" y2="183" stroke="#000" stroke-width="2" />
<rect x="460" y="165" width="18" height="18" fill="none" stroke="#000" stroke-width="2" />
<text x="490" y="179" font-size="11">Deceased</text>
</svg>

### Autosomal Recessive Inheritance Pattern

**Key Points:**

- Affected individuals are typically born to two unaffected (carrier) parents
- The trait often "skips generations"
- Affected offspring can result from two unaffected heterozygous ($Aa \times Aa$) parents
- Males and females are affected in roughly equal proportions
- Consanguineous matings (related parents) increase the likelihood of the disorder appearing, since related individuals are more likely to share the same recessive allele

**Identification criteria on a pedigree:**

1. Two unaffected parents produce an affected child → both parents must be carriers ($Aa$)
2. The affected phenotype does not appear in every generation
3. Ratio among offspring of carrier × carrier crosses approximates $1:2:1$ genotypically ($AA:Aa:aa$) and $3:1$ phenotypically

**Example:** Cystic fibrosis, sickle cell anemia (in the classic autosomal recessive model), Tay-Sachs disease, and albinism follow this pattern.

### Autosomal Dominant Inheritance Pattern

**Key Points:**

- Affected individuals usually have at least one affected parent (the trait does not skip generations, except in cases of incomplete penetrance or new mutation)
- Every affected individual typically has an affected parent
- Unaffected parents do not produce affected offspring (barring new mutation)
- Males and females are affected in roughly equal proportions
- Heterozygous affected individuals ($Aa$) transmit the trait to approximately 50% of offspring

**Identification criteria on a pedigree:**

1. Affected individuals appear in every generation (vertical transmission)
2. Two affected parents can produce unaffected offspring if both are heterozygous ($Aa \times Aa$ yields $\frac{1}{4}$ unaffected $aa$ offspring)
3. Unaffected × unaffected matings do not produce affected offspring

**Example:** Huntington's disease, achondroplasia, and Marfan syndrome follow this pattern.

### X-Linked Recessive Inheritance Pattern

**Key Points:**

- The gene is located on the X chromosome; males ($X^aY$) require only one copy of the recessive allele to be affected, while females ($X^aX^a$) require two copies
- Affected males are far more common than affected females
- An affected male cannot pass the trait to his sons (since sons receive his Y chromosome), but all his daughters become carriers ($X^AX^a$)
- The trait often appears to "skip" a generation by passing through unaffected carrier females
- Sons of carrier mothers have a $\frac{1}{2}$ probability of being affected

**Identification criteria on a pedigree:**

1. Significantly more affected males than affected females
2. No male-to-male transmission of the trait (since fathers pass Y, not X, to sons)
3. Daughters of affected fathers are obligate carriers

**Example:** Hemophilia A/B, Duchenne muscular dystrophy, and red-green color blindness follow this pattern.

### X-Linked Dominant Inheritance Pattern

**Key Points:**

- Only one copy of the dominant allele on the X chromosome is needed for an individual (male or female) to be affected
- Affected males pass the trait to **all** their daughters and **none** of their sons
- Affected heterozygous females pass the trait to approximately 50% of both sons and daughters
- Affected females are typically more common than affected males in a population (since females have two X chromosomes, providing two opportunities to inherit the allele)

**Identification criteria on a pedigree:**

1. Affected fathers have all affected daughters and no affected sons
2. No skipped generations (similar to autosomal dominant, but distinguished by the affected-father pattern above)

**Example:** X-linked hypophosphatemic rickets, and some forms of Rett syndrome (though the latter is often lethal in males, complicating the classic pattern).

### Y-Linked (Holandric) Inheritance Pattern

**Key Points:**

- The gene is located on the Y chromosome and therefore only affects males
- Transmission occurs directly from father to all sons (strict patrilineal inheritance)
- No female is ever affected or a carrier, since females lack a Y chromosome
- Every affected male has an affected father, and every son of an affected male is affected

**Example:** Certain forms of non-syndromic male infertility and specific Y-chromosome-linked traits.

### Mitochondrial (Cytoplasmic) Inheritance Pattern

**Key Points:**

- Mitochondrial DNA is inherited almost exclusively from the mother, since sperm mitochondria are typically degraded after fertilization
- An affected mother passes the trait to **all** her children (both sons and daughters)
- An affected father passes the trait to **none** of his children
- Produces a distinctive pattern where every offspring of an affected female is affected, but the lineage from affected males terminates

**Example:** Leber's Hereditary Optic Neuropathy (LHON) and other mitochondrial disorders.

### Comparative Diagram of Inheritance Patterns

```mermaid
flowchart TD
    A[Trait appears on pedigree] --> B{Does trait skip generations?}
    B -->|Yes, often| C{More males affected than females?}
    B -->|No, appears every generation| D{Male-to-male transmission observed?}
    C -->|Yes| E[X-linked Recessive]
    C -->|No, equal sexes| F[Autosomal Recessive]
    D -->|Yes| G[Autosomal Dominant]
    D -->|No male-to-male, affected father -> all daughters only| H[X-linked Dominant]
    D -->|Only males affected, father to all sons| I[Y-linked / Holandric]
    D -->|Affected mother -> all children affected| J[Mitochondrial]
```

### Calculating Probabilities from a Pedigree

Once the mode of inheritance is determined from pedigree structure, probability rules (sum rule, product rule, conditional probability) are applied to predict outcomes for future offspring.

**Example:**

A pedigree shows two unaffected parents with one affected child, indicating an autosomal recessive trait and confirming both parents are carriers ($Aa \times Aa$). For their next child:

$$P(\text{affected}) = P(aa) = \frac{1}{4}$$



$$P(\text{unaffected carrier}) = P(Aa) = \frac{1}{2}$$



$$P(\text{unaffected, non-carrier}) = P(AA) = \frac{1}{4}$$

If it is already known the next child is unaffected, conditional probability is used to recalculate the carrier probability:

$$P(Aa \mid \text{unaffected}) = \frac{P(Aa)}{P(AA) + P(Aa)} = \frac{1/2}{1/4 + 1/2} = \frac{2}{3}$$

This $\frac{2}{3}$ carrier probability (given an unaffected phenotype) is a classic and frequently tested result in pedigree-based genetic counseling problems.

### Complicating Factors in Pedigree Interpretation

- **Incomplete penetrance:** Not all individuals carrying a dominant disease allele express the phenotype, which can make a dominant trait appear to "skip" a generation, mimicking a recessive pattern.
- **Variable expressivity:** The severity of the phenotype differs among affected individuals carrying the same genotype, complicating classification of "affected" status.
- **Genetic heterogeneity:** The same phenotype can be produced by mutations in different genes (locus heterogeneity), which can confound inheritance pattern predictions if pedigrees from unrelated families are compared.
- **New (de novo) mutations:** An affected individual may arise from a spontaneous mutation rather than inheritance, producing an affected child from two unaffected, non-carrier parents — this can be mistaken for other inheritance patterns if not identified.
- **Small family/pedigree size:** [Inference] With small numbers of offspring, observed ratios in a single pedigree often deviate substantially from theoretical Mendelian ratios due to sampling variation, so definitive pattern calls typically require pooling data across multiple related pedigrees.
- **Consanguinity:** Related parents (e.g., first cousins) increase the probability that both partners carry the same rare recessive allele inherited from a common ancestor, elevating recessive disorder risk in offspring.

### Worked Example: Full Pedigree Interpretation

Given a pedigree where:

- Generation I: An unaffected male (I-1) and an affected female (I-2) have three children
- Generation II: Two of the three children (II-1, II-3) are affected; one (II-2) is unaffected
- All affected individuals are female; no males in the pedigree are affected across two generations

**Analysis:**

1. Since affected individuals appear in Generation I and Generation II (no skipping), the trait is likely dominant, not recessive.
2. Since only females are affected and the trait appears to pass without exception from affected mother-figures, mitochondrial inheritance should be considered — but this requires checking whether affected males exist in extended family data, since mitochondrial inheritance never produces affected males, whereas X-linked dominant CAN produce affected males (just typically fewer, or the pattern could be coincidental with small sample size).
3. If a male in a later generation is confirmed unaffected despite being the son of an affected female with 100% transmission historically, this argues against strict mitochondrial inheritance and toward X-linked dominant with reduced penetrance, or the pattern requires more data. [Inference] Small pedigrees frequently present ambiguous cases between mitochondrial and X-linked dominant inheritance, and larger extended pedigrees or molecular testing are typically needed for definitive classification.

### Related Topics

- Probability Rules in Genetics (Sum Rule, Product Rule, Binomial Probability)
- Sex-Linked Inheritance and the Chromosomal Basis of Heredity
- Incomplete Penetrance and Variable Expressivity
- Genetic Counseling and Carrier Screening
- Punnett Squares for Sex-Linked Traits
- Human Genetic Disorders (Single-Gene Disorders)
- Consanguinity and Recessive Disorder Risk