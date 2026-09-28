## Monohybrid and Dihybrid Crosses


### Overview

A **monohybrid cross** tracks the inheritance of a **single gene** (one pair of contrasting alleles) through successive generations, whereas a **dihybrid cross** tracks **two genes** simultaneously. Both crosses were devised by Gregor Mendel in his garden pea (*Pisum sativum*) experiments and remain the foundational tools for deducing dominance relationships, parental genotypes, gamete types, and the mode of inheritance of a trait. The monohybrid cross reveals the **Law of Segregation** (3 : 1 phenotypic and 1 : 2 : 1 genotypic F₂ ratios); the dihybrid cross reveals the **Law of Independent Assortment** (9 : 3 : 3 : 1 F₂ ratio for unlinked genes).

**Key Points**

- A monohybrid cross starts from two **pure-breeding (homozygous)** parents differing in one trait; the F₁ is uniformly heterozygous and shows the dominant phenotype (complete dominance); the F₂ shows **3 : 1** phenotypes and **1 : 2 : 1** genotypes.
- A dihybrid cross starts from parents differing in two traits; the F₁ is a **dihybrid** (heterozygous at both genes); the F₂ shows **9 : 3 : 3 : 1** (four phenotypes, nine genotypes) when genes are unlinked and show complete dominance.
- Test crosses give **1 : 1** (monohybrid) and **1 : 1 : 1 : 1** (dihybrid), directly revealing gamete ratios.
- A dihybrid ratio is the **product of two monohybrid ratios**, and the **product rule**, **sum rule**, and **forked-line method** make multi-gene predictions efficient.
- Deviations from the expected ratios signal **incomplete dominance, codominance, epistasis, lethality, linkage, or sex linkage**, and are tested statistically with **chi-square**.

---

### Foundational Terminology

| Term | Definition |
| --- | --- |
| **Gene** | A heritable DNA sequence at a chromosomal locus that influences a trait |
| **Allele** | An alternative form of a gene |
| **Locus** | The physical position of a gene on a chromosome |
| **Genotype** | The allelic makeup of an individual (for example, *Tt*) |
| **Phenotype** | The observable trait (for example, tall) |
| **Homozygous** | Two identical alleles at a locus (*TT* or *tt*) |
| **Heterozygous** | Two different alleles at a locus (*Tt*) |
| **Dominant allele** | Determines the phenotype in the heterozygote, masking the recessive allele (complete dominance) |
| **Recessive allele** | Phenotype expressed only in the homozygote |
| **True-breeding (pure-line)** | Homozygous strain that produces offspring identical for the trait when self- or sib-mated |
| **P, F₁, F₂** | Parental, first filial, and second filial generations |
| **Monohybrid / dihybrid** | Individual heterozygous at one gene / at two genes |
| **Test cross** | Cross of an individual of unknown genotype with a homozygous recessive |
| **Backcross** | Cross of an F₁ (or any hybrid) with one of its parents or a parental genotype |
| **Reciprocal cross** | The same cross with the sex of each parent reversed |
| **Punnett square** | Grid enumerating all gamete combinations and offspring genotypes |

**Notation conventions**

- A capital letter denotes the dominant allele and the lowercase form of the same letter the recessive allele (*T*, *t*).
- The italic font is used for gene symbols; an underscore denotes "either allele" (*T_* covers *TT* and *Tt*).
- The gamete notation lists one allele per gene (for example, *TR*).

---

### Monohybrid Cross

#### Design and Procedure

```mermaid
flowchart TD
    A[P: two pure-breeding parents differing in one trait] --> B[Cross parents: emasculate one, pollinate with the other]
    B --> C[F1: uniform heterozygotes, dominant phenotype]
    C --> D[F1 self-pollination or F1 x F1 intercross]
    D --> E[F2: phenotypes 3 dominant : 1 recessive]
    E --> F[Optional: self F2 plants to obtain F3 and reveal genotypes]
```

#### Standard Example: Tall × Dwarf Peas

Using *T* (tall, dominant) and *t* (dwarf, recessive):

| Generation | Cross | Genotype(s) | Phenotype(s) |
| --- | --- | --- | --- |
| P | *TT* × *tt* | Gametes: all *T* and all *t* | Tall × dwarf |
| F₁ | *Tt* (all) | All heterozygous | All tall |
| F₂ | *Tt* × *Tt* | 1 *TT* : 2 *Tt* : 1 *tt* | 3 tall : 1 dwarf |

**Punnett square (F₁ × F₁)**

|  | **T** | **t** |
| --- | --- | --- |
| **T** | TT | Tt |
| **t** | Tt | tt |

**Genotypic vs. phenotypic ratio**

$$\text{Genotypic ratio} = 1\,TT : 2\,Tt : 1\,tt, \qquad \text{Phenotypic ratio} = 3\ \text{dominant} : 1\ \text{recessive}$$

#### Mendel's F₂ Data for the Seven Pea Characters

| Character | Dominant : recessive | Observed ratio |
| --- | --- | --- |
| Seed shape (round : wrinkled) | 5474 : 1850 | 2.96 : 1 |
| Seed color (yellow : green) | 6022 : 2001 | 3.01 : 1 |
| Flower color (purple : white) | 705 : 224 | 3.15 : 1 |
| Pod shape (inflated : constricted) | 882 : 299 | 2.95 : 1 |
| Pod color (green : yellow) | 428 : 152 | 2.82 : 1 |
| Flower position (axial : terminal) | 651 : 207 | 3.14 : 1 |
| Stem length (tall : dwarf) | 787 : 277 | 2.84 : 1 |

Reciprocal crosses gave the same results, showing that the inheritance of these nuclear traits does not depend on which parent contributed the pollen.

#### All Possible Monohybrid Parental Combinations (Complete Dominance)

| Cross | Offspring genotypes | Offspring phenotypes |
| --- | --- | --- |
| *AA* × *AA* | All *AA* | All dominant |
| *AA* × *Aa* | 1/2 *AA* : 1/2 *Aa* | All dominant |
| *AA* × *aa* | All *Aa* | All dominant |
| *Aa* × *Aa* | 1/4 *AA* : 1/2 *Aa* : 1/4 *aa* | 3 dominant : 1 recessive |
| *Aa* × *aa* | 1/2 *Aa* : 1/2 *aa* | 1 dominant : 1 recessive |
| *aa* × *aa* | All *aa* | All recessive |

#### The F₃ Progeny Test

Selfing individual F₂ plants reveals which genotypes underlie a phenotype:

| F₂ phenotype | Result of selfing | Genotype |
| --- | --- | --- |
| Recessive | All offspring recessive | *tt* |
| Dominant (about 1/3 of the dominant class) | All offspring dominant | *TT* |
| Dominant (about 2/3 of the dominant class) | 3 : 1 segregation | *Tt* |

This shows that the 3 : 1 phenotypic class contains genotypes in a 1 : 2 ratio, confirming the underlying 1 : 2 : 1 genotypic ratio.

#### The Test Cross (Monohybrid)

| Unknown genotype | Cross | Expected progeny |
| --- | --- | --- |
| *AA* | *AA* × *aa* | All dominant (all *Aa*) |
| *Aa* | *Aa* × *aa* | 1 dominant : 1 recessive |

**Example**

A tall pea plant is test crossed to a dwarf. Progeny: 37 tall and 39 dwarf.

$$\chi^{2} = \frac{(37 - 38)^{2}}{38} + \frac{(39 - 38)^{2}}{38} = 0.053$$

**Output**

With 1 degree of freedom (critical value 3.84 at $p = 0.05$), $\chi^2 = 0.053$ is well below the threshold ($p \approx 0.82$), so the data fit the 1 : 1 ratio and the tall parent is inferred to be heterozygous (*Tt*).

#### Deducing Genotypes from Progeny Ratios

| Progeny phenotypic ratio | Parental cross |
| --- | --- |
| 3 : 1 | Heterozygote × heterozygote (*Aa* × *Aa*) |
| 1 : 1 | Heterozygote × homozygous recessive (*Aa* × *aa*) |
| All dominant | At least one parent *AA* (other parent any genotype) |
| All recessive | *aa* × *aa* |
| 1 : 2 : 1 (three phenotypes) | Incomplete dominance or codominance, heterozygote × heterozygote |

---

### Dihybrid Cross

#### Design and Procedure

```mermaid
flowchart TD
    A[P: pure-breeding parents differing in two traits, RRYY x rryy] --> B[Gametes: all RY and all ry]
    B --> C[F1: all RrYy dihybrids, both dominant phenotypes]
    C --> D[F1 x F1: each parent produces RY, Ry, rY, ry in equal proportions]
    D --> E[16 equally likely combinations in the Punnett square]
    E --> F[F2: 9 R_Y_ : 3 R_yy : 3 rrY_ : 1 rryy]
```

#### Standard Example: Seed Shape and Seed Color

*R* = round (dominant), *r* = wrinkled; *Y* = yellow (dominant), *y* = green.

| Generation | Genotype | Phenotype |
| --- | --- | --- |
| P | *RRYY* × *rryy* | Round yellow × wrinkled green |
| F₁ | All *RrYy* | All round yellow |
| F₂ | 9 *R_Y_* : 3 *R_yy* : 3 *rrY_* : 1 *rryy* | Round yellow : round green : wrinkled yellow : wrinkled green |

The F₂ includes two **parental phenotypes** (round yellow and wrinkled green) and two **recombinant phenotypes** (round green and wrinkled yellow).

**Punnett square (F₁ × F₁)**

|  | **RY** | **Ry** | **rY** | **ry** |
| --- | --- | --- | --- | --- |
| **RY** | RRYY | RRYy | RrYY | RrYy |
| **Ry** | RRYy | RRyy | RrYy | Rryy |
| **rY** | RrYY | RrYy | rrYY | rrYy |
| **ry** | RrYy | Rryy | rrYy | rryy |

**F₂ genotype frequencies (nine genotypes)**

| Genotype | Frequency | Phenotype |
| --- | --- | --- |
| *RRYY* | 1/16 | Round, yellow |
| *RRYy* | 2/16 | Round, yellow |
| *RrYY* | 2/16 | Round, yellow |
| *RrYy* | 4/16 | Round, yellow |
| *RRyy* | 1/16 | Round, green |
| *Rryy* | 2/16 | Round, green |
| *rrYY* | 1/16 | Wrinkled, yellow |
| *rrYy* | 2/16 | Wrinkled, yellow |
| *rryy* | 1/16 | Wrinkled, green |

#### Mendel's Observed Data

| F₂ phenotype | Observed | Expected (9 : 3 : 3 : 1 of 556) |
| --- | --- | --- |
| Round, yellow | 315 | 312.75 |
| Round, green | 108 | 104.25 |
| Wrinkled, yellow | 101 | 104.25 |
| Wrinkled, green | 32 | 34.75 |
| **Total** | **556** | **556** |

#### Why 9 : 3 : 3 : 1? The Product of Two Monohybrid Ratios

The dihybrid ratio decomposes into two independent 3 : 1 ratios:

$$(3\ \text{round} : 1\ \text{wrinkled}) \times (3\ \text{yellow} : 1\ \text{green}) = 9 : 3 : 3 : 1$$



$$P(\text{round, yellow}) = \tfrac{3}{4} \times \tfrac{3}{4} = \tfrac{9}{16}, \quad P(\text{round, green}) = \tfrac{3}{4} \times \tfrac{1}{4} = \tfrac{3}{16}$$



$$P(\text{wrinkled, yellow}) = \tfrac{1}{4} \times \tfrac{3}{4} = \tfrac{3}{16}, \quad P(\text{wrinkled, green}) = \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{16}$$

Marginal totals also confirm the 3 : 1 result for each gene alone: round : wrinkled = (9 + 3) : (3 + 1), and yellow : green = (9 + 3) : (3 + 1).

#### The Dihybrid Test Cross

Cross the dihybrid *RrYy* with the double recessive *rryy*:

| Gamete from *RrYy* | Offspring | Phenotype | Frequency |
| --- | --- | --- | --- |
| *RY* | *RrYy* | Round, yellow | 1/4 |
| *Ry* | *Rryy* | Round, green | 1/4 |
| *rY* | *rrYy* | Wrinkled, yellow | 1/4 |
| *ry* | *rryy* | Wrinkled, green | 1/4 |

The **1 : 1 : 1 : 1** ratio reveals the four gamete types of the dihybrid in equal proportions.

#### Dihybrid Crosses Between Other Genotypes

| Cross | Phenotypic ratio (complete dominance, unlinked) |
| --- | --- |
| *AaBb* × *AaBb* | 9 : 3 : 3 : 1 |
| *AaBb* × *aabb* | 1 : 1 : 1 : 1 |
| *AaBb* × *Aabb* | 3 : 3 : 1 : 1 |
| *AaBb* × *aaBb* | 3 : 1 : 3 : 1 (same as 3 : 3 : 1 : 1) |
| *AaBb* × *AABb* | 3 : 1 (all *A_*; *B* segregates 3 : 1) |
| *AaBb* × *AaBB* | 3 : 1 (all *B_*; *A* segregates 3 : 1) |
| *AaBB* × *AaBB* | 3 : 1 |
| *AABb* × *aaBb* | 3 : 1 (all *Aa*) |
| *AABB* × *aabb* | All *AaBb* |
| *AAbb* × *aaBB* | All *AaBb* (recombinant parents give the same F₁) |

---

### Cytological Basis

| Cross | Meiotic explanation |
| --- | --- |
| **Monohybrid (segregation)** | Homologous chromosomes carrying the two alleles separate at **anaphase I**; each gamete receives one allele; a heterozygote gives 1/2 *A* and 1/2 *a* gametes |
| **Dihybrid (independent assortment)** | Bivalents of **different chromosome pairs** orient randomly at **metaphase I**, so alleles of different genes are distributed independently; a dihybrid gives 1/4 each of *AB*, *Ab*, *aB*, *ab* |

```mermaid
flowchart TD
    A[RrYy cell: R/r on chromosome pair 1, Y/y on chromosome pair 2] --> B[Metaphase I: random orientation of each bivalent]
    B --> C[Orientation A: R and Y to the same pole]
    B --> D[Orientation B: R and y to the same pole]
    C --> E[Gametes RY and ry]
    D --> F[Gametes Ry and rY]
    E --> G[Two orientations equally likely]
    F --> G
    G --> H[Four gamete types, each 25 percent]
```

The independence holds for genes on different chromosomes and for genes sufficiently far apart on the same chromosome that crossing over separates them about half the time.

---

### Probability Methods

#### Core Rules

| Rule | Statement | Application |
| --- | --- | --- |
| **Product rule** | $P(A \text{ and } B) = P(A) \times P(B)$ for independent events | Combining independent genes or independent offspring |
| **Sum rule** | $P(A \text{ or } B) = P(A) + P(B)$ for mutually exclusive events | Adding probabilities of alternative genotypes for the same phenotype |
| **Conditional probability** | $P(A \mid B) = \dfrac{P(A \text{ and } B)}{P(B)}$ | Carrier risk given an unaffected phenotype |
| **Binomial** | $P(k) = \dbinom{n}{k} p^{k} q^{n-k}$ | Probability of $k$ offspring of one type among $n$ |

#### The Forked-Line (Branch) Method

Analyze each gene separately and multiply, which is much faster than a Punnett square when three or more genes are involved.

**Example**

Cross *AaBbCc* × *AaBbCc* (three unlinked genes, complete dominance). Find the probability of an offspring with phenotype dominant *A*, recessive *b*, dominant *C*:

$$P = \tfrac{3}{4} \times \tfrac{1}{4} \times \tfrac{3}{4} = \tfrac{9}{64} \approx 0.14$$

**Output**

About 14% of offspring (9 of every 64) show this phenotype.

#### Counting Formulas for *n* Independently Assorting Genes (Heterozygous Parents)

| Quantity | Formula | *n* = 1 | *n* = 2 | *n* = 3 |
| --- | --- | --- | --- | --- |
| Gamete types per parent | $2^{n}$ | 2 | 4 | 8 |
| Punnett square cells | $4^{n}$ | 4 | 16 | 64 |
| F₂ genotypes | $3^{n}$ | 3 | 9 | 27 |
| F₂ phenotypes (complete dominance) | $2^{n}$ | 2 | 4 | 8 |
| Fraction of F₂ with all dominant phenotypes | $(3/4)^{n}$ | 0.75 | 0.5625 | 0.4219 |
| Fraction of F₂ that is homozygous recessive at all genes | $(1/4)^{n}$ | 0.25 | 0.0625 | 0.0156 |

**Example: Probability of a specific genotype in a dihybrid cross**

In *RrYy* × *RrYy*, the probability of *RrYY*:

$$P(Rr) \times P(YY) = \tfrac{1}{2} \times \tfrac{1}{4} = \tfrac{1}{8}$$

**Output**

*RrYY* offspring appear at frequency 1/8 = 2/16, matching the Punnett square.

#### Binomial Example (Family Problems)

Two carriers of a recessive allele (*Aa* × *Aa*) have 4 children. Probability of exactly 1 affected child ($p = 0.25$):

$$P = \binom{4}{1}(0.25)^{1}(0.75)^{3} = 4 \times 0.25 \times 0.4219 = 0.4219$$

**Output**

The probability is about 42%. Because outcomes for different children are independent, having an affected first child does not change the 25% risk for the next.

---

### Statistical Testing: Chi-Square Goodness-of-Fit

$$\chi^{2} = \sum \frac{(O - E)^{2}}{E}, \qquad df = (\text{number of phenotypic classes}) - 1$$

| df | Critical value at $p = 0.05$ | Critical value at $p = 0.01$ |
| --- | --- | --- |
| 1 | 3.841 | 6.635 |
| 2 | 5.991 | 9.210 |
| 3 | 7.815 | 11.345 |
| 4 | 9.488 | 13.277 |

**Procedure**

1. State the null hypothesis (for example, the F₂ fits 9 : 3 : 3 : 1).
2. Compute expected counts by multiplying the total by the expected proportions.
3. Calculate $\chi^2$ and determine the degrees of freedom.
4. Compare with the critical value: if $\chi^2$ is smaller, the deviation is consistent with chance and the hypothesis is **not rejected**; if larger, the hypothesis is rejected.

**Example: Monohybrid F₂**

An F₂ contains 705 purple-flowered and 224 white-flowered plants (N = 929). Expected 3 : 1 gives 696.75 : 232.25.

$$\chi^{2} = \frac{(705 - 696.75)^{2}}{696.75} + \frac{(224 - 232.25)^{2}}{232.25} = 0.0977 + 0.2930 = 0.391$$

**Output**

With 1 degree of freedom, $\chi^2 = 0.39$ ($p \approx 0.53$) is below 3.84, so the data are consistent with a 3 : 1 ratio.

**Example: Dihybrid F₂**

Mendel's data (315 : 108 : 101 : 32 among 556 seeds), expected 312.75 : 104.25 : 104.25 : 34.75:

$$\chi^{2} = 0.0162 + 0.1349 + 0.1013 + 0.2176 = 0.470$$

**Output**

With 3 degrees of freedom, $\chi^2 = 0.47$ ($p \approx 0.93$) is far below 7.815, consistent with 9 : 3 : 3 : 1.

**Cautions**

- A failure to reject does not prove the hypothesis; small samples lack power.
- Expected counts should generally be at least 5 per class for the chi-square approximation to be reliable.
- The test uses **counts**, not percentages or ratios.
- Yates' continuity correction is sometimes applied for 1 degree of freedom with small samples.

---

### Modified Monohybrid Ratios (Beyond Complete Dominance)

| Pattern | F₁ phenotype | F₂ phenotypic ratio | Example |
| --- | --- | --- | --- |
| **Complete dominance** | Dominant | 3 : 1 | Mendel's peas |
| **Incomplete dominance** | Intermediate | 1 : 2 : 1 | Snapdragon flower color (red × white → pink) |
| **Codominance** | Both alleles expressed | 1 : 2 : 1 | Human MN blood groups |
| **Recessive lethal** | Dominant (survivors) | 2 : 1 (among living) | Manx cats (taillessness), agouti/yellow (*A^Y*) mice |
| **Multiple alleles** | Depends on allele pair | Depends on the cross | ABO blood group (*I^A*, *I^B*, *i*) |
| **Sex-linked** | Differs by sex | Differs by sex | *Drosophila* white eye |

In all of these the **genotypic ratio** among zygotes remains 1 : 2 : 1, showing that allele segregation itself is unchanged.

**Example: Incomplete dominance**

Cross two pink snapdragons (*C^R C^W* × *C^R C^W*): offspring 1 red (*C^R C^R*) : 2 pink (*C^R C^W*) : 1 white (*C^W C^W*).

**Output**

The phenotypic ratio equals the genotypic ratio (1 : 2 : 1), so each genotype can be identified directly from the phenotype.

**Example: Recessive lethal**

Manx cats (*M^L m*, tailless) crossed with each other give 1 *M^L M^L* (dies in utero) : 2 *M^L m* (Manx) : 1 *mm* (normal tail), so live births show 2 Manx : 1 normal.

**Output**

The 2 : 1 ratio among live births indicates a homozygous-lethal class with normal segregation.

---

### Modified Dihybrid Ratios

Gene interactions change how genotypes map to phenotypes, but the sixteenths still arise from independent assortment of the underlying alleles.

| Interaction | Dihybrid F₂ ratio | Example (typical) |
| --- | --- | --- |
| None (independent traits, complete dominance) | 9 : 3 : 3 : 1 | Seed shape and color in peas |
| **Recessive epistasis** | 9 : 3 : 4 | Labrador retriever coat color (*E* locus masks *B* locus) |
| **Dominant epistasis** | 12 : 3 : 1 | Summer squash fruit color |
| **Complementary gene action** (duplicate recessive epistasis) | 9 : 7 | Sweet pea flower color |
| **Duplicate genes with cumulative effect** | 9 : 6 : 1 | Squash fruit shape |
| **Duplicate dominant genes** | 15 : 1 | Shepherd's purse seed capsule shape |
| **Dominant and recessive interaction** | 13 : 3 | Chicken feather color |
| **Incomplete dominance at one gene** | 3 : 6 : 3 : 1 : 2 : 1 | Two traits, one with intermediate heterozygote |
| **Incomplete dominance at both genes** | 1 : 2 : 1 : 2 : 4 : 2 : 1 : 2 : 1 | Each gene shows an intermediate |
| **Homozygous-lethal at one gene** | 6 : 3 : 2 : 1 | Dominant lethal in the homozygote at one locus |

**Example: Recessive epistasis (Labrador coat color)**

*B* (black) is dominant to *b* (brown) for pigment type; *ee* prevents pigment deposition (yellow), regardless of *B/b*.

| F₂ genotypes | Phenotype | Fraction |
| --- | --- | --- |
| *B_E_* | Black | 9/16 |
| *bbE_* | Brown | 3/16 |
| *B_ee* and *bbee* | Yellow | 4/16 |

**Output**

The 9 : 3 : 4 ratio results from combining the 3/16 (*B_ee*) and 1/16 (*bbee*) classes.

**Example: Complementary gene action (9 : 7)**

In sweet pea, purple flowers require both *C_* and *P_*; any genotype that is *cc* or *pp* produces white flowers.

**Output**

$P(\text{purple}) = \tfrac{3}{4} \times \tfrac{3}{4} = \tfrac{9}{16}$ and $P(\text{white}) = 1 - \tfrac{9}{16} = \tfrac{7}{16}$, yielding 9 purple : 7 white.

---

### Deviations Caused by Linkage

The 9 : 3 : 3 : 1 and 1 : 1 : 1 : 1 ratios hold only when the two genes are **unlinked**. For genes close together on the same chromosome, **parental combinations** appear more often than **recombinant** ones.

$$RF = \frac{\text{recombinant offspring}}{\text{total offspring}} \times 100\%$$

| Gene relationship | Recombination frequency | Dihybrid test cross result |
| --- | --- | --- |
| Unlinked (different chromosomes or far apart) | 50% | 1 : 1 : 1 : 1 |
| Linked | < 50% | Parental classes exceed recombinant classes |

**Example**

A dihybrid test cross yields 420 *AaBb*, 410 *aabb*, 85 *Aabb*, and 85 *aaBb* (N = 1,000). Recombinants = 170.

$$RF = \frac{170}{1000} \times 100\% = 17\%$$

**Output**

An RF of 17% (well below 50%) indicates that the genes are linked, at roughly 17 map units (cM) apart, and do not assort independently.

---

### Worked Problems

#### Problem 1: Determining Genotypes from a Monohybrid Cross

In guinea pigs, black coat (*B*) is dominant to white (*b*). A black female mated with a white male produces a litter of 3 black and 2 white offspring. What is the female's genotype?

1. The white male is *bb* and gives only *b* gametes.
2. White offspring (*bb*) require a *b* allele from the mother, so the female must be *Bb*.

**Output**

The female's genotype is *Bb*. The expected ratio from *Bb* × *bb* is 1 black : 1 white, and the observed 3 : 2 is compatible with this in a small sample.

#### Problem 2: Dihybrid Cross with Unknown Parents

In peas, a round, yellow plant is crossed with a wrinkled, yellow plant. The offspring are 3/8 round yellow, 3/8 wrinkled yellow, 1/8 round green, 1/8 wrinkled green. Determine the parental genotypes.

1. Yellow : green = (3 + 3) : (1 + 1) = 3 : 1, so both parents are *Yy*.
2. Round : wrinkled = (3 + 1) : (3 + 1) = 1 : 1, so the cross is *Rr* × *rr*.

**Output**

The parents are *RrYy* (round yellow) and *rrYy* (wrinkled yellow).

#### Problem 3: Probability of a Specific Phenotype Combination

In a cross of *RrYy* × *Rryy*, what fraction of offspring are wrinkled and yellow?

- $P(rr) = \tfrac{1}{4}$ (from *Rr* × *Rr*).
- $P(Yy \times yy \to Y\_) = \tfrac{1}{2}$.

$$P = \tfrac{1}{4} \times \tfrac{1}{2} = \tfrac{1}{8}$$

**Output**

One eighth (12.5%) of the offspring are wrinkled yellow.

#### Problem 4: Human Autosomal Recessive Disorders

Two parents are both carriers for cystic fibrosis (*Cc*, gene 1) and for phenylketonuria (*Pp*, gene 2), assuming the genes are on different chromosomes. Find the probability that their child (a) is affected by both, (b) is affected by neither, and (c) is a carrier of both conditions.

- (a) $P(cc) \times P(pp) = \tfrac{1}{4} \times \tfrac{1}{4} = \tfrac{1}{16}$.
- (b) $P(\text{not } cc) \times P(\text{not } pp) = \tfrac{3}{4} \times \tfrac{3}{4} = \tfrac{9}{16}$.
- (c) $P(Cc) \times P(Pp) = \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{4}$.

**Output**

The probabilities are 1/16 (6.25%), 9/16 (56.25%), and 1/4 (25%), respectively.

#### Problem 5: Carrier Probability for an Unaffected Sibling

The parents are carriers of an autosomal recessive disease. An unaffected child wants to know the chance of being a carrier:

$$P(Aa \mid \text{unaffected}) = \frac{2/4}{3/4} = \frac{2}{3}$$

**Output**

The unaffected sibling of an affected child has a 2/3 probability of being a carrier.

#### Problem 6: Trihybrid Using the Forked-Line Method

Cross *AaBbCc* × *aaBbcc* (three unlinked genes). Find the probability of offspring *aaBbCc*.

| Gene | Cross | Required outcome | Probability |
| --- | --- | --- | --- |
| *A* | *Aa* × *aa* | *aa* | 1/2 |
| *B* | *Bb* × *Bb* | *Bb* | 1/2 |
| *C* | *Cc* × *cc* | *Cc* | 1/2 |

$$P = \tfrac{1}{2} \times \tfrac{1}{2} \times \tfrac{1}{2} = \tfrac{1}{8}$$

**Output**

The probability is 1/8 (12.5%).

---

### Strategy for Solving Cross Problems

```mermaid
flowchart TD
    A[Read problem: list traits, phenotypes, cross, and any counts] --> B[Assign allele symbols and decide dominance from F1 or ratios]
    B --> C[Deduce parental genotypes from phenotype and progeny ratios]
    C --> D[Write gametes each parent produces for each gene]
    D --> E{One gene or several?}
    E -->|one gene| F[Punnett square or direct ratios]
    E -->|several genes| G[Forked-line method: solve each gene separately, then multiply]
    F --> H[Convert genotypes to phenotypes]
    G --> H
    H --> I[Compare with observed counts using chi-square]
    I --> J{Fits expected ratio?}
    J -->|yes| K[Accept model]
    J -->|no| L[Consider linkage, epistasis, incomplete dominance, lethality, or sex linkage]
```

**Practical tips**

1. Work out each gene **separately** before combining.
2. A 3 : 1 ratio implies both parents heterozygous; 1 : 1 implies heterozygote × homozygous recessive.
3. A recessive phenotype in offspring of two dominant parents means both parents carry the recessive allele.
4. Use the **recessive phenotype** (whose genotype is known) as an entry point for deducing parents.
5. In a dihybrid problem, check the marginal totals for each gene to test independence.
6. Use $\chi^2$ to decide whether deviations from expectation are meaningful.

---

### Common Errors and Misconceptions

| Misconception | Correction |
| --- | --- |
| "A 3 : 1 ratio will occur in each family of four." | Ratios describe expectations across many offspring; each birth is an independent event |
| "The dominant trait is the most common in a population." | Dominance describes heterozygote phenotype, not allele frequency |
| "The 9 : 3 : 3 : 1 ratio proves independent assortment in every case." | It applies to two unlinked genes with complete dominance and no interaction; modified ratios can still reflect independent assortment |
| "The F₁ is a blend of the parents." | The recessive allele remains intact and reappears in the F₂ |
| "Recombinant phenotypes prove linkage." | Recombinants also arise from unlinked genes; linkage is shown by **fewer than 50%** recombinants in a test cross |
| "Dihybrid crosses need a 16-box Punnett square." | The forked-line and product-rule methods are faster and less error-prone |
| "Genotypic and phenotypic ratios are the same." | They coincide only with incomplete dominance or codominance |
| "Each gamete contains one allele of each gene, so a dihybrid produces only two gamete types." | A dihybrid produces four gamete types (if unlinked): *AB*, *Ab*, *aB*, *ab* |
| "Mendelian ratios apply to all traits." | Apply to nuclear, single-gene, autosomal traits with the stated conditions; polygenic, sex-linked, and organelle-inherited traits require additional rules |

---

### Applications

| Area | Use |
| --- | --- |
| **Plant and animal breeding** | Planning crosses to combine traits; estimating the population size needed to recover a rare genotype |
| **Genetic counseling** | Calculating recurrence risks for one or more conditions using segregation and the product rule |
| **Model organism genetics** | Determining dominance, testing allelism, and assessing whether two mutations are unlinked |
| **Gene mapping** | Detecting linkage as departures from 1 : 1 : 1 : 1 or 9 : 3 : 3 : 1 |
| **Teaching and problem solving** | Building intuition for probability and inheritance |
| **Forensics and paternity** | Combining independent marker probabilities via the product rule |

**Example: Population size for recovery of a rare genotype**

To obtain at least one *aabb* offspring from *AaBb* × *AaBb* (probability 1/16) with 95% confidence:

$$1 - \left(\tfrac{15}{16}\right)^{N} \geq 0.95 \;\Rightarrow\; N \geq \frac{\ln 0.05}{\ln (15/16)} \approx 46.4$$

**Output**

At least 47 offspring are needed to be 95% confident of recovering one *aabb* individual.

---

### Comparison Summary

| Feature | Monohybrid cross | Dihybrid cross |
| --- | --- | --- |
| Genes tracked | One | Two |
| P parents | Homozygous, differ in one trait (*AA* × *aa*) | Homozygous, differ in two traits (*AABB* × *aabb*) |
| F₁ | All *Aa* (heterozygous) | All *AaBb* (dihybrid) |
| F₁ gamete types | 2 (*A*, *a*) | 4 (*AB*, *Ab*, *aB*, *ab*) |
| F₂ phenotypic ratio (complete dominance) | 3 : 1 | 9 : 3 : 3 : 1 |
| F₂ genotypic ratio | 1 : 2 : 1 | 1 : 2 : 2 : 4 : 1 : 2 : 1 : 2 : 1 (nine genotypes) |
| Number of F₂ phenotypes | 2 | 4 |
| Number of F₂ genotypes | 3 | 9 |
| Punnett square size | 2 × 2 (4 cells) | 4 × 4 (16 cells) |
| Test cross ratio | 1 : 1 | 1 : 1 : 1 : 1 |
| Mendelian law revealed | Segregation | Independent assortment |
| Chi-square degrees of freedom | 1 | 3 |
| Modified ratios | 1 : 2 : 1 (incomplete dominance, codominance), 2 : 1 (lethal) | 9 : 3 : 4, 12 : 3 : 1, 9 : 7, 15 : 1, 13 : 3, 9 : 6 : 1, and others |

---

**Conclusion**

Monohybrid and dihybrid crosses are the analytical backbone of Mendelian genetics. The monohybrid cross demonstrates that alleles are discrete, that recessive alleles persist unchanged in heterozygotes, and that alleles separate into gametes in equal proportions, yielding the 3 : 1 phenotypic and 1 : 2 : 1 genotypic F₂ ratios and the 1 : 1 test cross. The dihybrid cross extends this to two genes, showing that alleles of unlinked genes assort independently, yielding four gamete types in equal proportions, the 9 : 3 : 3 : 1 F₂ ratio, and the 1 : 1 : 1 : 1 test cross. Efficient solution methods (product and sum rules, forked-line method, chi-square testing) allow these principles to be applied to any number of genes, while departures from the expected ratios provide diagnostic evidence for incomplete dominance, epistasis, lethality, linkage, and other complications that define the boundaries and extensions of Mendel's laws.

---

### Related Topics

- Law of segregation and law of independent assortment
- Test crosses, backcrosses, and reciprocal crosses
- Incomplete dominance, codominance, and multiple alleles
- Epistasis and modified dihybrid ratios
- Trihybrid crosses and the forked-line method
- Chi-square analysis and probability in genetics
- Linkage, recombination frequency, and genetic mapping
- Pedigree analysis and genetic counseling
- Sex-linked inheritance
- Lethal alleles and viability
- Meiosis and the chromosomal basis of inheritance
- Hardy-Weinberg equilibrium and population genetics