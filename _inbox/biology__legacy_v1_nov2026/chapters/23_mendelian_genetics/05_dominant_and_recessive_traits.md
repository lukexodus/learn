## Dominant and Recessive Traits

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Gene** | A DNA segment that encodes a functional product, usually a protein or a functional RNA. |
| **Allele** | One specific version of a gene (for example, purple-flower vs. white-flower). |
| **Locus** | The physical position of a gene on a chromosome. |
| **Diploid ($2n$)** | A cell or organism with two sets of chromosomes, so two alleles per autosomal gene. |
| **Homologous chromosomes** | The two chromosomes of a pair, one maternal and one paternal, carrying the same genes at the same loci. |
| **Genotype** | The combination of alleles an individual carries (for example, $Pp$). |
| **Phenotype** | The observable trait that results from genotype and environment. |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Gamete** | A haploid reproductive cell carrying one allele per gene. |
| **Monohybrid cross** | A cross that follows the inheritance of a single gene. |
| **True-breeding line** | A line that produces offspring identical in phenotype to the parents, usually because it is homozygous. |
| **P, F₁, F₂ generations** | Parental generation, first filial (offspring of the P cross), and second filial (offspring of F₁ × F₁). |

We need these first because "dominant" and "recessive" describe how two alleles of one gene combine to produce a phenotype in a heterozygote, so the terms depend on alleles, genotype, and phenotype.

---

### Concrete Starting Point: A Dimmer Switch and a Light

Imagine a room lit by one lamp that is wired to two switches, one from each parent.

- Switch 1 is **on** (a functional allele that makes light).
- Switch 2 is **broken** (a nonfunctional allele that makes no light).

With one working switch the lamp still lights the room. An observer who sees only the lit room cannot tell whether one switch or both are working.

In this analogy:

- The **working switch** corresponds to a **dominant allele** (its effect is visible in the heterozygote).
- The **broken switch** corresponds to a **recessive allele** (its effect is hidden when a working switch is present).
- The **room is dark** only when **both** switches are broken, which corresponds to the **homozygous recessive** genotype.

The analogy has a limit. Dominance does not always mean "working versus broken." Some dominant alleles produce a harmful product, and the dominance relationship can change depending on which phenotype is measured. These complications appear later.

---

### Core Definitions

#### Dominant Allele

A **dominant allele** is an allele whose phenotype appears in the heterozygote. In a cross of two true-breeding lines that differ in one trait, the trait that appears in all F₁ offspring is the **dominant trait**.

#### Recessive Allele

A **recessive allele** is an allele whose phenotype is masked in the heterozygote and appears only in the homozygous recessive genotype. The **recessive trait** disappears in the F₁ and reappears in about one quarter of the F₂.

#### Notation

| Convention | Example | Meaning |
| --- | --- | --- |
| Upper-case letter | $P$ | Dominant allele |
| Lower-case letter (same letter) | $p$ | Recessive allele |
| Letter based on the recessive trait (common in human genetics) | $a$ for albinism | The upper-case form is the normal allele, $A$ |
| Wild-type symbol (+) | $w^+$ vs. $w$ | Common in *Drosophila*; capitalization of the symbol indicates dominance of the mutant allele |

Notation conventions differ among textbooks and organisms, so always check the legend of a problem before assigning dominance.

#### Dominance Is a Relationship, Not a Property of the Allele Alone

Dominance describes how a **pair** of alleles behaves in a heterozygote for a **specific phenotype**. It does not mean that an allele is stronger, more common, or more beneficial.

| Statement | Accurate? |
| --- | --- |
| "Allele $P$ is dominant to allele $p$ for flower color." | Yes: it names the pair and the phenotype. |
| "Allele $P$ is a stronger allele." | No: dominance is not strength. |
| "Dominant alleles are more common in populations." | No: allele frequency is a separate property (see misconceptions). |

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" role="img" aria-label="Genotypes and resulting phenotypes under complete dominance">
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Complete Dominance: Three Genotypes, Two Phenotypes (svg_diagram)</text>

<text x="130" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">PP</text>

<text x="130" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">homozygous dominant</text>

<text x="380" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Pp</text>

<text x="380" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">heterozygous</text>

<text x="630" y="64" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">pp</text>

<text x="630" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">homozygous recessive</text>

<rect x="85" y="100" width="22" height="120" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.5" />
<rect x="153" y="100" width="22" height="120" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.5" />
<rect x="85" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<rect x="153" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<text x="72" y="148" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<text x="188" y="148" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<rect x="335" y="100" width="22" height="120" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.5" />
<rect x="403" y="100" width="22" height="120" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.5" />
<rect x="335" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<rect x="403" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<text x="322" y="148" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<text x="438" y="148" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<rect x="585" y="100" width="22" height="120" rx="11" fill="#e57373" stroke="#7f1d1d" stroke-width="1.5" />
<rect x="653" y="100" width="22" height="120" rx="11" fill="#64b5f6" stroke="#0d3c73" stroke-width="1.5" />
<rect x="585" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<rect x="653" y="140" width="22" height="8" fill="#fff59d" stroke="#555555" stroke-width="0.8" />
<text x="572" y="148" text-anchor="end" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<text x="688" y="148" text-anchor="start" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<line x1="130" y1="240" x2="130" y2="272" stroke="#555555" stroke-width="2" />
<polygon points="124,272 130,284 136,272" fill="#555555" />
<line x1="380" y1="240" x2="380" y2="272" stroke="#555555" stroke-width="2" />
<polygon points="374,272 380,284 386,272" fill="#555555" />
<line x1="630" y1="240" x2="630" y2="272" stroke="#555555" stroke-width="2" />
<polygon points="624,272 630,284 636,272" fill="#555555" />
<circle cx="130" cy="330" r="34" fill="#b39ddb" stroke="#4a148c" stroke-width="1.5" />
<text x="130" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Purple</text>
<circle cx="380" cy="330" r="34" fill="#b39ddb" stroke="#4a148c" stroke-width="1.5" />
<text x="380" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Purple</text>
<circle cx="630" cy="330" r="34" fill="#ffffff" stroke="#555555" stroke-width="1.5" />
<text x="630" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">White</text>

<text x="380" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">The dominant phenotype appears in both PP and Pp; the recessive phenotype appears only in pp.</text>

<text x="380" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Red = maternal chromosome, blue = paternal chromosome, yellow band = same locus.</text>

</svg>

**Key Points**

- Three genotypes ($PP$, $Pp$, $pp$) produce only two phenotypes under complete dominance.
- The dominant phenotype can come from two genotypes, so it does not reveal the genotype uniquely.
- The recessive phenotype reveals the genotype, which must be $pp$.

---

### Mendel's Monohybrid Experiments

#### Experimental Design

Gregor Mendel studied garden peas (*Pisum sativum*) and tracked seven traits, each with two clearly distinct forms. Peas were a practical choice because they have many distinct varieties, short generation times, and can be either self-fertilized or cross-pollinated by hand.

| Trait | Dominant form | Recessive form |
| --- | --- | --- |
| Seed shape | Round | Wrinkled |
| Seed color | Yellow | Green |
| Flower color | Purple | White |
| Pod shape | Inflated | Constricted |
| Pod color | Green | Yellow |
| Flower position | Axial | Terminal |
| Stem length | Tall | Dwarf |

#### The Cross, Step by Step

1. **P generation:** cross a true-breeding purple-flowered plant ($PP$) with a true-breeding white-flowered plant ($pp$).
2. **F₁ generation:** all offspring are $Pp$ and **all are purple**. The white trait seems to vanish.
3. **F₂ generation:** self-fertilize the F₁ ($Pp \times Pp$). The white trait **reappears**.

| F₂ phenotype | Mendel's count (flower color) | Fraction |
| --- | --- | --- |
| Purple | 705 | about $\frac{3}{4}$ |
| White | 224 | about $\frac{1}{4}$ |
| **Total** | **929** | ratio about 3.15 : 1 |

The reappearance of white in the F₂ showed Mendel that the "hidden" factor was not destroyed in the F₁; it was **masked and then separated again** when gametes formed. This observation supports the Law of Segregation: the two alleles of a gene separate into different gametes.

```mermaid
flowchart TD
    A["P: PP (purple) x pp (white)"] --> B["Gametes: all P  |  all p"]
    B --> C["F1: all Pp (purple)<br/>white trait masked"]
    C --> D["F1 self-cross: Pp x Pp<br/>Gametes: 1/2 P, 1/2 p from each parent"]
    D --> E["F2 genotypes:<br/>1 PP : 2 Pp : 1 pp"]
    E --> F["F2 phenotypes:<br/>3 purple : 1 white"]
```

#### Punnett Square for the F₂

|  | $P$ | $p$ |
| --- | --- | --- |
| **$P$** | $PP$ (purple) | $Pp$ (purple) |
| **$p$** | $Pp$ (purple) | $pp$ (white) |

| Ratio type | Result |
| --- | --- |
| Genotypic | 1 $PP$ : 2 $Pp$ : 1 $pp$ |
| Phenotypic | 3 dominant : 1 recessive |

#### Statistical Check with Chi-Square

The goodness-of-fit statistic is:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

For Mendel's flower-color data, the expected counts under 3:1 with 929 plants are $E_{\text{purple}} = 696.75$ and $E_{\text{white}} = 232.25$.

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Purple | 705 | 696.75 | $\frac{(8.25)^2}{696.75} = 0.0977$ |
| White | 224 | 232.25 | $\frac{(-8.25)^2}{232.25} = 0.2931$ |
| **Sum** |  |  | **0.391** |

- Degrees of freedom: $2 - 1 = 1$.
- Critical value at $p = 0.05$ with $df = 1$: $3.841$.
- Since $0.391 < 3.841$, the data are consistent with a 3:1 ratio.

---

### Why Does One Allele Mask Another?

Dominance has a molecular explanation that depends on the gene. The explanations below are well established as general models, but they do not apply to every gene, so verify the mechanism for any specific trait.

#### Model 1: Haplosufficiency (Loss-of-Function Recessive)

Many recessive alleles are **loss-of-function** alleles that make little or no working product. If one functional copy produces enough product for a normal phenotype, the gene is **haplosufficient**, and the heterozygote looks normal.

| Genotype | Functional enzyme (relative) | Phenotype |
| --- | --- | --- |
| $EE$ | 100% | Normal |
| $Ee$ | about 50% | Normal (50% suffices) |
| $ee$ | 0% | Mutant |

**Worked example: Mendel's wrinkled peas.** The recessive wrinkled allele ($r$) is associated with loss of a starch-branching enzyme (SBEI). Seeds with no functional enzyme accumulate less starch and more sugar, absorb more water, and then shrivel on drying. Heterozygous seeds ($Rr$) make enough enzyme to appear round. The characterization of this gene in peas is documented in the literature, but the details of seed physiology are beyond the scope of this topic.

#### Model 2: Haploinsufficiency (Dominant by Loss of One Copy)

If half the normal amount of product is **not** enough, the heterozygote shows an abnormal phenotype, and the loss-of-function allele appears dominant.

- *Example:* Certain disorders of connective tissue and developmental genes show effects with one defective copy.

#### Model 3: Gain-of-Function Dominant Alleles

A dominant allele can produce a product with a **new or increased activity**, so its effect appears even with a normal allele present.

- *Example:* Huntington's disease is caused by an expanded CAG repeat in the *HTT* gene, producing a protein with a toxic effect. A single copy is enough to cause disease.

#### Model 4: Dominant-Negative Alleles

A mutant product can **interfere** with the product of the normal allele, particularly in proteins that form multi-part complexes.

- *Example:* In some forms of osteogenesis imperfecta, a defective collagen chain is incorporated into the collagen triple helix and disrupts the whole molecule, so the mutant allele acts dominantly. This is a standard illustrative example; the proportion of affected collagen varies by mutation.

| Model | Type of allele | Heterozygote | Appears as |
| --- | --- | --- | --- |
| Haplosufficiency | Loss of function | Normal | Recessive |
| Haploinsufficiency | Loss of function | Abnormal | Dominant |
| Gain of function | New or excessive activity | Abnormal | Dominant |
| Dominant negative | Interfering product | Abnormal | Dominant |

---

### Identifying Dominance and Recessiveness

#### From Crosses

| Observation | Inference |
| --- | --- |
| Two true-breeding lines are crossed and all F₁ show one parental phenotype | That phenotype is dominant; the other is recessive |
| F₂ shows about 3:1 | A single gene with complete dominance is a likely explanation |
| Two parents with the same phenotype produce an offspring with a different phenotype | The parents are heterozygous and the new phenotype is recessive |
| Two parents showing a trait have a child without it | The trait is dominant (parents are heterozygous) |
| Two parents without a trait have a child with it | The trait is recessive (parents are carriers) |

The last two rows are the standard pedigree rules used to decide dominance.

#### The Testcross

A **testcross** crosses an individual of dominant phenotype and unknown genotype with a homozygous recessive. The recessive parent can contribute only $p$, so the offspring reveal the unknown parent's gametes.

```mermaid
flowchart TD
    A["Purple plant, genotype unknown<br/>PP or Pp"] --> B["Cross with white plant (pp)"]
    B --> C{"Offspring phenotypes"}
    C -->|"All purple"| D["Unknown parent is PP"]
    C -->|"About 1 purple : 1 white"| E["Unknown parent is Pp"]
```

| Unknown genotype | Expected offspring of $\times\ pp$ |
| --- | --- |
| $PP$ | 100% purple |
| $Pp$ | 50% purple, 50% white |

If the unknown parent is $Pp$, the chance that $n$ offspring are all purple by chance is $\left(\frac{1}{2}\right)^n$. For $n = 6$ this is $\frac{1}{64} \approx 1.6\%$, so larger sample sizes give more reliable conclusions.

---

### Pedigree Analysis

A **pedigree** is a family-tree diagram that records the phenotype of each person across generations. Squares represent males, circles represent females, filled symbols represent affected individuals, and horizontal lines connect mates.

#### Autosomal Recessive Pattern

| Feature | Description |
| --- | --- |
| Affected individuals | Often appear in one generation but not in their parents (skipping generations) |
| Parents of an affected child | Usually both unaffected carriers ($Aa \times Aa$) |
| Sex ratio | Males and females affected about equally |
| Consanguinity | Rare recessive conditions are more frequent among children of related parents |
| Risk to a child of two carriers | $\frac{1}{4}$ affected, $\frac{1}{2}$ carrier, $\frac{1}{4}$ unaffected non-carrier |

#### Autosomal Dominant Pattern

| Feature | Description |
| --- | --- |
| Affected individuals | Appear in every generation (vertical transmission) |
| Parents of an affected child | At least one parent is affected (unless a new mutation occurred or penetrance is incomplete) |
| Sex ratio | Males and females affected about equally |
| Risk to a child of an affected heterozygote and an unaffected parent | $\frac{1}{2}$ |

#### Example Pedigree (Text Form)

```plaintext
Generation I:    [I-1 carrier] ----- (I-2 carrier)
|
        ------------------------------------
|            |            |         |
Generation II:   (II-1)       [II-2]      (II-3)      [II-4 AFFECTED]
                 normal       normal      carrier?         aa
```

In this pedigree, the two unaffected parents ($Aa \times Aa$) have an affected child ($aa$), which indicates a recessive trait. The unaffected siblings each have a $\frac{2}{3}$ probability of being carriers, as shown below.

**Worked Example: Carrier Probability of an Unaffected Sibling**

An unaffected child of two carriers is either $AA$ (probability $\frac{1}{4}$) or $Aa$ (probability $\frac{2}{4}$) before conditioning on the phenotype.

$$P(Aa \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$



---

### Human Examples of Dominant and Recessive Traits

Dominance relationships in humans are documented in medical genetics databases such as OMIM. The examples below are standard textbook cases.

| Condition or trait | Inheritance pattern | Notes |
| --- | --- | --- |
| **Cystic fibrosis** | Autosomal recessive | Caused by mutations in the *CFTR* gene; carriers are typically healthy |
| **Phenylketonuria (PKU)** | Autosomal recessive | Deficiency of phenylalanine hydroxylase; manageable by dietary restriction |
| **Tay-Sachs disease** | Autosomal recessive | Deficiency of the enzyme hexosaminidase A |
| **Sickle-cell disease** | Autosomal recessive (clinically) | Heterozygotes are typically healthy and have malaria resistance |
| **Albinism (oculocutaneous)** | Autosomal recessive (most forms) | Reduced or absent melanin production |
| **Huntington's disease** | Autosomal dominant | Late onset; expanded CAG repeat in *HTT* |
| **Achondroplasia** | Autosomal dominant | Mutations in *FGFR3*; most cases arise from new mutations |
| **Marfan syndrome** | Autosomal dominant | Mutations in *FBN1*; variable expressivity |
| **Familial hypercholesterolemia** | Autosomal dominant (incompletely) | Mutations in *LDLR*; homozygotes are more severely affected |

> **Caution on common-trait examples.** Textbooks have historically listed traits such as tongue rolling, earlobe attachment, widow's peak, and dimples as simple dominant or recessive traits. [Unverified] Evidence for simple single-gene inheritance of these traits is weak, and several are now considered to be influenced by multiple genes, environment, or both. They are best treated as historical teaching examples rather than established Mendelian traits.

---

### Dominance Is Not the Same as Frequency or Fitness

#### Allele Frequency

A dominant allele is not necessarily common, and a recessive allele is not necessarily rare.

| Case | Dominance | Frequency |
| --- | --- | --- |
| Huntington's disease allele | Dominant | Rare in populations |
| Polydactyly (extra digits) in humans | Dominant (in many families) | Rare |
| Blood group O allele ($i$) | Recessive | Common worldwide |
| Cystic fibrosis allele in people of European ancestry | Recessive | Carrier frequency of roughly 1 in 25 to 1 in 30 |

#### Hardy–Weinberg Connection

For a gene with two alleles at frequencies $p$ and $q$ (where $p + q = 1$), the Hardy–Weinberg model predicts genotype frequencies at equilibrium:

$$p^2 + 2pq + q^2 = 1$$

| Genotype | Frequency |
| --- | --- |
| Homozygous dominant | $p^2$ |
| Heterozygous | $2pq$ |
| Homozygous recessive | $q^2$ |

Because heterozygotes look like homozygous dominants, only $q^2$ (the recessive phenotype frequency) can be observed directly.

**Worked example: Estimating the carrier frequency.** A recessive condition affects 1 in 2,500 individuals ($q^2 = 0.0004$).

- $q = \sqrt{0.0004} = 0.02$
- $p = 1 - 0.02 = 0.98$
- Carrier frequency: $2pq = 2 \times 0.98 \times 0.02 = 0.0392$, about 1 in 25.5

This calculation assumes the Hardy–Weinberg conditions (random mating, no selection, no migration, no mutation, and a large population), so the result is an approximation.

---

### Exceptions: When Dominance Is Not Complete

Complete dominance is only one of several possible relationships between two alleles.

| Relationship | Heterozygote phenotype | Example |
| --- | --- | --- |
| **Complete dominance** | Matches the homozygous dominant | Pea flower color |
| **Incomplete dominance** | Intermediate | Snapdragon: red ($C^RC^R$) × white ($C^WC^W$) gives pink ($C^RC^W$); F₂ phenotypic ratio 1:2:1 |
| **Codominance** | Both alleles fully expressed | Human ABO: $I^AI^B$ shows both A and B antigens |
| **Overdominance** | Heterozygote is fitter than either homozygote | Sickle-cell allele in malaria-endemic regions |

#### Dominance Depends on the Phenotype Examined

The same pair of alleles can appear to show different dominance relationships at different biological levels.

| Level | $Hb^AHb^S$ (sickle-cell heterozygote) |
| --- | --- |
| Hemoglobin protein | Both A and S forms present (codominant) |
| Anemia in normal oxygen conditions | Usually absent (the $Hb^A$ allele appears dominant) |
| Sickling in low-oxygen conditions | Can occur (the $Hb^S$ allele shows some effect) |

#### Other Complications

| Complication | Effect on interpreting dominance |
| --- | --- |
| **Incomplete penetrance** | Some individuals with a dominant genotype do not show the trait |
| **Variable expressivity** | The trait varies in severity among individuals with the same genotype |
| **Epistasis** | Another gene masks or modifies the phenotype, which can obscure a 3:1 ratio |
| **Environmental effects** | Phenotype changes without a genotype change (for example, PKU with and without dietary control) |
| **Lethal alleles** | Some genotypes do not survive, which alters ratios (for example, an F₂ ratio of 2:1 when homozygous dominant is lethal) |
| **X-linked genes** | Males are hemizygous, so a single recessive allele is expressed |

**Worked example: Lethal allele ratio.** In certain mice, the yellow coat allele ($A^Y$) is dominant for coat color but homozygous lethal in the embryo. Crossing two yellow mice ($A^YA \times A^YA$) gives:

| Genotype | Expected fraction at fertilization | Outcome |
| --- | --- | --- |
| $A^YA^Y$ | $\frac{1}{4}$ | Dies as an embryo |
| $A^YA$ | $\frac{2}{4}$ | Yellow |
| $AA$ | $\frac{1}{4}$ | Non-yellow (agouti) |

The observed live-birth ratio is 2 yellow : 1 non-yellow rather than 3:1.

---

### Worked Practice Problems

**Problem 1: Assigning dominance.** A true-breeding long-winged fly is crossed with a true-breeding short-winged fly. All F₁ flies have long wings. Which allele is dominant, and what F₂ ratio is expected?

*Solution:* Long wings are dominant because the trait appears in all F₁. Expected F₂ phenotypic ratio is 3 long : 1 short; genotypic ratio is 1 : 2 : 1.

**Problem 2: Genotype from phenotype.** In pea plants, tall ($T$) is dominant to dwarf ($t$). List all possible genotypes of a tall plant and of a dwarf plant.

*Solution:* Tall: $TT$ or $Tt$. Dwarf: $tt$ only.

**Problem 3: Parents to offspring.** A heterozygous tall plant is crossed with a dwarf plant. What are the expected genotypic and phenotypic ratios?

*Solution:* $Tt \times tt$ gives $\frac{1}{2}Tt$ (tall) and $\frac{1}{2}tt$ (dwarf). Genotypic and phenotypic ratios are both 1:1.

**Problem 4: Probability of a specific outcome.** Two $Pp$ plants are crossed. What is the probability that exactly two of three offspring are purple?

*Solution:* Each offspring is purple with probability $\frac{3}{4}$ and white with probability $\frac{1}{4}$. The number of ways to choose which 2 of 3 are purple is $\binom{3}{2} = 3$.

$$P = 3 \times \left(\frac{3}{4}\right)^2 \times \frac{1}{4} = 3 \times \frac{9}{16} \times \frac{1}{4} = \frac{27}{64} \approx 0.42$$

**Problem 5: Pedigree reasoning.** Two unaffected parents have an affected daughter. Is the trait dominant or recessive? What is the probability that their next child is affected?

*Solution:* The trait is recessive, because two unaffected parents had an affected child. Both parents are carriers ($Aa$). The probability that the next child is affected is $\frac{1}{4}$. Because the affected child is a daughter, this also suggests the gene is autosomal rather than X-linked recessive, because an affected daughter of an X-linked recessive trait would require an affected father. This reasoning assumes complete penetrance and no new mutation.

**Problem 6: Carrier probability.** A woman's brother has cystic fibrosis (autosomal recessive). The woman and her parents are unaffected. What is the probability that she is a carrier?

*Solution:* Her parents must both be carriers ($Aa \times Aa$). Since she is unaffected, $P(Aa \mid \text{unaffected}) = \frac{2}{3}$.

**Problem 7: Hardy–Weinberg.** A recessive trait affects 1 in 10,000 people. Estimate the carrier frequency.

*Solution:* $q^2 = 0.0001$, so $q = 0.01$ and $p = 0.99$. Carrier frequency $= 2pq = 2 \times 0.99 \times 0.01 = 0.0198$, about 1 in 50 (assuming Hardy–Weinberg conditions hold).

**Problem 8: Lethal allele.** Two yellow mice ($A^YA$) are crossed and produce 24 live offspring. How many are expected to be yellow?

*Solution:* Live offspring ratio is 2 yellow : 1 non-yellow, so expected yellow $= 24 \times \frac{2}{3} = 16$.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Dominant alleles are stronger or better." | Dominance describes the phenotype of a heterozygote; it says nothing about strength or benefit. |
| "Dominant traits are more common." | Frequency is a population property; some dominant alleles (Huntington's) are rare and some recessive alleles (blood group O) are common. |
| "Recessive alleles are defective or harmful." | A recessive allele is simply one that is masked in the heterozygote; many are neutral or advantageous in some environments. |
| "A recessive trait disappears and then is lost." | The allele persists in heterozygotes and can reappear in later generations. |
| "A 3:1 ratio means exactly 3 dominant for every 1 recessive in each family." | The ratio is a probability applied to many offspring; a family of four children may show any combination. |
| "If a trait is dominant, it appears in 75% of every family." | Only crosses of two heterozygotes give $\frac{3}{4}$; other parental genotypes give other proportions. |
| "Dominance is a fixed property of an allele." | It depends on the allele pair and the phenotype measured (see sickle-cell example). |
| "A dominant phenotype means a homozygous genotype." | Dominant phenotype can come from $PP$ or $Pp$. |
| "Heterozygotes always show a blend." | Blending occurs only under incomplete dominance; complete dominance gives no blend. |
| "Every human trait is simply dominant or recessive." | Most human traits are polygenic or influenced by the environment; classical simple examples are limited. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. How does Mendel's F₁ result identify which trait is dominant?
2. Why can a recessive phenotype reveal the genotype while a dominant phenotype cannot?
3. Why can a recessive allele be common in a population while a dominant allele is rare?
4. What does it mean for a gene to be haplosufficient, and how does that relate to recessiveness?
5. Two unaffected parents have an affected child. What can you conclude about the mode of inheritance and the parents' genotypes?

**Answers:**

1. The trait that appears in all F₁ offspring of two true-breeding parents is dominant.
2. A recessive phenotype requires the homozygous recessive genotype, whereas the dominant phenotype can come from the homozygous dominant or heterozygous genotype.
3. Dominance describes allele interaction in heterozygotes, not allele frequency, which depends on population processes such as selection, drift, and mutation.
4. A haplosufficient gene produces enough product from one functional copy for a normal phenotype, so a loss-of-function allele is masked in the heterozygote and appears recessive.
5. The trait is recessive and the parents are both carriers (heterozygous); the risk for each further child is $\frac{1}{4}$.

---

### Conclusion

A dominant allele is one whose phenotype appears in the heterozygote, and a recessive allele is one whose phenotype appears only in the homozygous recessive genotype. Mendel's monohybrid crosses revealed this pattern through the disappearance of the recessive trait in the F₁ and its reappearance in the F₂ at about one quarter. Molecular explanations such as haplosufficiency, haploinsufficiency, gain of function, and dominant-negative effects account for why particular alleles behave as dominant or recessive. Dominance is a property of an allele pair for a given phenotype and is distinct from allele frequency, strength, or fitness. Testcrosses, pedigrees, and the Hardy–Weinberg model are the main tools for inferring genotypes and risks, while incomplete dominance, codominance, overdominance, incomplete penetrance, lethal alleles, and epistasis explain departures from simple 3:1 ratios.

---

**Next Steps**

- Law of Segregation and monohybrid crosses
- Incomplete dominance and codominance
- Multiple alleles and the ABO blood group system
- Pedigree analysis for autosomal and X-linked traits
- Sex-linked inheritance
- Penetrance, expressivity, and gene-environment interaction
- Epistasis and other gene interactions
- Hardy–Weinberg equilibrium and population genetics
- Molecular basis of dominance, mutation, and gene dosage