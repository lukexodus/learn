## Monohybrid and Dihybrid Crosses

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Gene** | A DNA segment that encodes a functional product, usually a protein or a functional RNA. |
| **Allele** | One specific version of a gene (for example, yellow-seed vs. green-seed). |
| **Locus** | The physical position of a gene on a chromosome. |
| **Diploid ($2n$) / Haploid ($n$)** | Two sets of chromosomes per cell / one set per cell. |
| **Homologous chromosomes** | The two chromosomes of a pair, one maternal and one paternal, carrying the same genes at the same loci. |
| **Gamete** | A haploid reproductive cell carrying one allele per gene. |
| **Genotype** | The combination of alleles an individual carries (for example, $Pp$). |
| **Phenotype** | The observable trait resulting from genotype and environment. |
| **Homozygous / Heterozygous** | Two identical alleles at a locus / two different alleles at a locus. |
| **Dominant / Recessive** | A dominant allele determines the phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **True-breeding line** | A line that produces offspring identical in phenotype to the parents, usually because it is homozygous. |
| **P, F₁, F₂ generations** | Parental generation, first filial generation (offspring of the P cross), and second filial generation (offspring of F₁ × F₁). |
| **Probability** | The chance of an event, expressed from 0 to 1. Independent events multiply; mutually exclusive alternatives add. |
| **Law of Segregation** | The two alleles of a gene separate during gamete formation, so each gamete receives only one. |

We need these first because a **cross** is a prediction of which alleles combine at fertilization, and every prediction depends on gamete composition (alleles), the genotype that results, and the phenotype that dominance relationships produce.

---

### Concrete Starting Point: Coin Flips

A fair coin shows heads or tails with probability $\frac{1}{2}$ each.

- Flip **one** coin: outcomes are H or T, each $\frac{1}{2}$.
- Flip **two** coins at once: four outcomes (HH, HT, TH, TT), each $\frac{1}{4}$, because the coins do not influence each other.

A heterozygote ($Pp$) behaves like a coin: each gamete carries $P$ or $p$, each with probability $\frac{1}{2}$. Fertilization combines one gamete from each parent, like flipping two coins and pairing the results.

In this analogy:

- **One coin per parent** corresponds to a **monohybrid cross** (one gene tracked).
- **Two coins per parent** (one for each of two genes) corresponds to a **dihybrid cross** (two genes tracked), assuming the genes do not influence each other's inheritance.

The analogy has a limit. Coins are always independent. Two genes are independent only if they lie on different chromosomes or far apart on the same chromosome. Genes that are close together on one chromosome are linked and break this assumption (covered later).

---

### Definitions and Terminology

| Term | Definition |
| --- | --- |
| **Monohybrid** | An individual heterozygous for one gene being tracked (for example, $Pp$). |
| **Monohybrid cross** | A cross that follows inheritance of a single gene, typically between two monohybrids ($Pp \times Pp$) or between true-breeding parents differing in one trait. |
| **Dihybrid** | An individual heterozygous for two genes being tracked (for example, $RrYy$). |
| **Dihybrid cross** | A cross that follows inheritance of two genes simultaneously, typically $RrYy \times RrYy$. |
| **Reciprocal cross** | A pair of crosses in which the sexes of the parental phenotypes are swapped (for example, purple female × white male and white female × purple male). Identical results indicate the gene is autosomal and not influenced by parent of origin. |
| **Testcross** | A cross of an individual of unknown genotype (dominant phenotype) with a homozygous recessive individual. |
| **Backcross** | A cross of an offspring with one of its parents or a genetically equivalent individual. |
| **Punnett square** | A grid that lists all gamete combinations from two parents and the genotypes they produce. |
| **Genotypic ratio** | The ratio of offspring genotypes. |
| **Phenotypic ratio** | The ratio of offspring phenotypes. |

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" role="img" aria-label="Monohybrid cross gametes and a dihybrid cross gamete grid">
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Monohybrid vs. Dihybrid Gamete Grids (svg_diagram)</text>

<text x="170" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Monohybrid: Pp x Pp (2 x 2 = 4 boxes)</text>

<rect x="90" y="85" width="60" height="30" fill="#eeeeee" stroke="#555555" />
<rect x="150" y="85" width="60" height="30" fill="#e8e8e8" stroke="#555555" />
<rect x="210" y="85" width="60" height="30" fill="#e8e8e8" stroke="#555555" />
<text x="180" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<text x="240" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<rect x="90" y="115" width="60" height="50" fill="#e8e8e8" stroke="#555555" />
<rect x="90" y="165" width="60" height="50" fill="#e8e8e8" stroke="#555555" />
<text x="120" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">P</text>
<text x="120" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">p</text>
<rect x="150" y="115" width="60" height="50" fill="#b39ddb" stroke="#555555" />
<rect x="210" y="115" width="60" height="50" fill="#b39ddb" stroke="#555555" />
<rect x="150" y="165" width="60" height="50" fill="#b39ddb" stroke="#555555" />
<rect x="210" y="165" width="60" height="50" fill="#ffffff" stroke="#555555" />
<text x="180" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">PP</text>
<text x="240" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Pp</text>
<text x="180" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Pp</text>
<text x="240" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">pp</text>

<text x="170" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Genotypes 1 : 2 : 1</text>

<text x="170" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Phenotypes 3 purple : 1 white</text>

<text x="545" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Dihybrid: RrYy x RrYy (4 x 4 = 16 boxes)</text>

<rect x="420" y="85" width="50" height="26" fill="#eeeeee" stroke="#555555" />
<rect x="470" y="85" width="50" height="26" fill="#e8e8e8" stroke="#555555" />
<rect x="520" y="85" width="50" height="26" fill="#e8e8e8" stroke="#555555" />
<rect x="570" y="85" width="50" height="26" fill="#e8e8e8" stroke="#555555" />
<rect x="620" y="85" width="50" height="26" fill="#e8e8e8" stroke="#555555" />
<text x="495" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">RY</text>
<text x="545" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Ry</text>
<text x="595" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">rY</text>
<text x="645" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ry</text>
<rect x="420" y="111" width="50" height="40" fill="#e8e8e8" stroke="#555555" />
<rect x="420" y="151" width="50" height="40" fill="#e8e8e8" stroke="#555555" />
<rect x="420" y="191" width="50" height="40" fill="#e8e8e8" stroke="#555555" />
<rect x="420" y="231" width="50" height="40" fill="#e8e8e8" stroke="#555555" />
<text x="445" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">RY</text>
<text x="445" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Ry</text>
<text x="445" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">rY</text>
<text x="445" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ry</text>
<rect x="470" y="111" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="520" y="111" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="570" y="111" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="620" y="111" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="470" y="151" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="520" y="151" width="50" height="40" fill="#c5e1a5" stroke="#555555" />
<rect x="570" y="151" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="620" y="151" width="50" height="40" fill="#c5e1a5" stroke="#555555" />
<rect x="470" y="191" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="520" y="191" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="570" y="191" width="50" height="40" fill="#ffcc80" stroke="#555555" />
<rect x="620" y="191" width="50" height="40" fill="#ffcc80" stroke="#555555" />
<rect x="470" y="231" width="50" height="40" fill="#fff59d" stroke="#555555" />
<rect x="520" y="231" width="50" height="40" fill="#c5e1a5" stroke="#555555" />
<rect x="570" y="231" width="50" height="40" fill="#ffcc80" stroke="#555555" />
<rect x="620" y="231" width="50" height="40" fill="#ef9a9a" stroke="#555555" />

<text x="495" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RRYY</text>

<text x="545" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RRYy</text>

<text x="595" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYY</text>

<text x="645" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYy</text>

<text x="495" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RRYy</text>

<text x="545" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RRyy</text>

<text x="595" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYy</text>

<text x="645" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Rryy</text>

<text x="495" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYY</text>

<text x="545" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYy</text>

<text x="595" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">rrYY</text>

<text x="645" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">rrYy</text>

<text x="495" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">RrYy</text>

<text x="545" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">Rryy</text>

<text x="595" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">rrYy</text>

<text x="645" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="`#222222`">rryy</text>

<text x="545" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Phenotypes: 9 round yellow : 3 round green : 3 wrinkled yellow : 1 wrinkled green</text>

<rect x="150" y="330" width="14" height="14" fill="#fff59d" stroke="#555555" />
<text x="170" y="342" font-family="Arial, sans-serif" font-size="11" fill="#222222">Round yellow (9)</text>
<rect x="300" y="330" width="14" height="14" fill="#c5e1a5" stroke="#555555" />
<text x="320" y="342" font-family="Arial, sans-serif" font-size="11" fill="#222222">Round green (3)</text>
<rect x="450" y="330" width="14" height="14" fill="#ffcc80" stroke="#555555" />
<text x="470" y="342" font-family="Arial, sans-serif" font-size="11" fill="#222222">Wrinkled yellow (3)</text>
<rect x="610" y="330" width="14" height="14" fill="#ef9a9a" stroke="#555555" />
<text x="630" y="342" font-family="Arial, sans-serif" font-size="11" fill="#222222">Wrinkled green (1)</text>

<text x="380" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Each box has equal probability: 1/4 for the monohybrid grid and 1/16 for the dihybrid grid.</text>

<text x="380" y="408" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Seed shape: R = round (dominant), r = wrinkled. Seed color: Y = yellow (dominant), y = green.</text>

</svg>

**Key Points**

- A monohybrid grid has $2 \times 2 = 4$ boxes; a dihybrid grid has $4 \times 4 = 16$ boxes.
- Every box has equal probability, so counting boxes gives the ratio.
- The monohybrid phenotypic ratio is 3:1 and the dihybrid phenotypic ratio is 9:3:3:1, both under complete dominance and independent assortment.

---

### Monohybrid Crosses

#### Gamete Formation

A diploid individual produces gametes carrying one allele per gene (Law of Segregation).

| Genotype | Gametes produced | Frequencies |
| --- | --- | --- |
| $PP$ | $P$ only | 1 |
| $Pp$ | $P$ and $p$ | $\frac{1}{2}$ each |
| $pp$ | $p$ only | 1 |

#### Procedure for Solving a Monohybrid Cross

1. Assign allele symbols and state which is dominant.
2. Write the genotype of each parent.
3. List the gametes each parent can produce.
4. Combine gametes in a Punnett square (or by probability).
5. Count genotypes and phenotypes and express as ratios or probabilities.

#### The Classic Experiment (Mendel's Flower Color)

- **P:** $PP$ (purple) × $pp$ (white)
- **F₁:** all $Pp$ (purple)
- **F₂:** $Pp \times Pp$ gives 1 $PP$ : 2 $Pp$ : 1 $pp$, or 3 purple : 1 white

| F₂ phenotype | Mendel's count | Expected under 3:1 (of 929) |
| --- | --- | --- |
| Purple | 705 | 696.75 |
| White | 224 | 232.25 |

```mermaid
flowchart TD
    A["P: PP (purple) x pp (white)"] --> B["F1: all Pp (purple)"]
    B --> C["F1 x F1: Pp x Pp"]
    C --> D["F2 genotypes: 1 PP : 2 Pp : 1 pp"]
    D --> E["F2 phenotypes: 3 purple : 1 white"]
```

#### All Six Mating Types for One Gene (Complete Dominance)

| Cross | Offspring genotypes | Offspring phenotypes |
| --- | --- | --- |
| $PP \times PP$ | all $PP$ | all dominant |
| $PP \times pp$ | all $Pp$ | all dominant |
| $PP \times Pp$ | $\frac{1}{2}PP$, $\frac{1}{2}Pp$ | all dominant |
| $Pp \times Pp$ | $\frac{1}{4}PP$, $\frac{1}{2}Pp$, $\frac{1}{4}pp$ | $\frac{3}{4}$ dominant, $\frac{1}{4}$ recessive |
| $Pp \times pp$ | $\frac{1}{2}Pp$, $\frac{1}{2}pp$ | $\frac{1}{2}$ dominant, $\frac{1}{2}$ recessive |
| $pp \times pp$ | all $pp$ | all recessive |

#### Predicting by Probability (No Grid)

For $Pp \times Pp$, the probability that an offspring is $pp$ is the product of the probabilities that each parent passes $p$:

$$P(pp) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

The probability of $Pp$ uses the sum rule over two mutually exclusive routes:

$$P(Pp) = P(P\text{ from mother}, p\text{ from father}) + P(p\text{ from mother}, P\text{ from father}) = \frac{1}{4} + \frac{1}{4} = \frac{1}{2}$$

#### Inferring Parental Genotypes from Offspring Ratios

| Offspring phenotypic ratio (dominant : recessive) | Most likely parental cross |
| --- | --- |
| All dominant | At least one parent is homozygous dominant |
| 3 : 1 | $Aa \times Aa$ |
| 1 : 1 | $Aa \times aa$ |
| All recessive | $aa \times aa$ |

Small families can deviate widely from these ratios by chance, so the ratio is a probabilistic inference.

---

### The Testcross

A **testcross** determines whether a dominant-phenotype individual is homozygous or heterozygous. The homozygous recessive tester contributes only recessive alleles, so each offspring phenotype directly reflects one gamete from the unknown parent.

#### Monohybrid Testcross

| Unknown genotype | Gametes | Expected offspring from $\times\ pp$ |
| --- | --- | --- |
| $PP$ | all $P$ | 100% purple |
| $Pp$ | $\frac{1}{2}P$, $\frac{1}{2}p$ | 50% purple, 50% white |

If the unknown parent is $Pp$, the probability that $n$ offspring are all dominant by chance is $\left(\frac{1}{2}\right)^n$. For $n = 8$ this is $\frac{1}{256} \approx 0.4\%$, so larger samples reduce the chance of misclassifying a heterozygote as a homozygote.

#### Dihybrid Testcross

For $RrYy \times rryy$, the tester gives only $ry$ gametes, so offspring phenotypes mirror the gametes of the dihybrid.

| Dihybrid gamete | Offspring genotype | Phenotype |
| --- | --- | --- |
| $RY$ | $RrYy$ | Round yellow |
| $Ry$ | $Rryy$ | Round green |
| $rY$ | $rrYy$ | Wrinkled yellow |
| $ry$ | $rryy$ | Wrinkled green |

Expected ratio for independently assorting genes: **1:1:1:1**. A strong departure with excess parental types suggests linkage.

---

### Dihybrid Crosses

#### Why a Dihybrid Needs Independent Assortment

A dihybrid cross extends the monohybrid analysis to two genes. To predict outcomes, we need to know whether the two genes are inherited independently. The **Law of Independent Assortment** states that alleles of different genes are distributed to gametes independently of each other. This holds for genes on different chromosomes or far apart on the same chromosome. Its cellular basis is the random orientation of each homologous pair at metaphase I of meiosis.

#### Gamete Formation in a Dihybrid

For $RrYy$ with independent assortment:

$$P(RY) = P(R) \times P(Y) = \frac{1}{2} \times \frac{1}{2} = \frac{1}{4}$$

| Gamete | Frequency |
| --- | --- |
| $RY$ | $\frac{1}{4}$ |
| $Ry$ | $\frac{1}{4}$ |
| $rY$ | $\frac{1}{4}$ |
| $ry$ | $\frac{1}{4}$ |

**Shortcut: the FOIL-style method.** For each parent, pair each allele of the first gene with each allele of the second gene (first-with-first, outer, inner, last), which yields the four gamete types.

#### Mendel's Dihybrid Experiment

| Trait | Dominant | Recessive |
| --- | --- | --- |
| Seed shape | $R$ (round) | $r$ (wrinkled) |
| Seed color | $Y$ (yellow) | $y$ (green) |

- **P:** $RRYY$ (round yellow) × $rryy$ (wrinkled green)
- **F₁:** all $RrYy$ (round yellow)
- **F₂:** $RrYy \times RrYy$

Mendel considered two competing hypotheses for the F₁ gametes:

| Hypothesis | F₁ gametes | Predicted F₂ phenotypes |
| --- | --- | --- |
| Dependent assortment (alleles stay in parental combinations) | Only $RY$ and $ry$ | 3 round yellow : 1 wrinkled green |
| Independent assortment | $RY$, $Ry$, $rY$, $ry$ in equal numbers | 9 : 3 : 3 : 1 |

#### The 16-Box Punnett Square

|  | $RY$ | $Ry$ | $rY$ | $ry$ |
| --- | --- | --- | --- | --- |
| **$RY$** | $RRYY$ | $RRYy$ | $RrYY$ | $RrYy$ |
| **$Ry$** | $RRYy$ | $RRyy$ | $RrYy$ | $Rryy$ |
| **$rY$** | $RrYY$ | $RrYy$ | $rrYY$ | $rrYy$ |
| **$ry$** | $RrYy$ | $Rryy$ | $rrYy$ | $rryy$ |

| Phenotype | Genotype class | Boxes out of 16 |
| --- | --- | --- |
| Round yellow | $R\_Y\_$ | 9 |
| Round green | $R\_yy$ | 3 |
| Wrinkled yellow | $rrY\_$ | 3 |
| Wrinkled green | $rryy$ | 1 |

The underscore means either allele may be present with no change in phenotype.

#### The Nine Genotypes of the F₂

| Genotype | Boxes out of 16 | Phenotype |
| --- | --- | --- |
| $RRYY$ | 1 | Round yellow |
| $RRYy$ | 2 | Round yellow |
| $RrYY$ | 2 | Round yellow |
| $RrYy$ | 4 | Round yellow |
| $RRyy$ | 1 | Round green |
| $Rryy$ | 2 | Round green |
| $rrYY$ | 1 | Wrinkled yellow |
| $rrYy$ | 2 | Wrinkled yellow |
| $rryy$ | 1 | Wrinkled green |

The genotypic ratio is 1:2:2:4:1:2:1:2:1. Summing the first four rows confirms that 9 of 16 are round yellow.

#### Mendel's Observed F₂ Data

| F₂ phenotype | Observed | Expected ratio | Expected count (of 556) |
| --- | --- | --- | --- |
| Round yellow | 315 | 9 | 312.75 |
| Round green | 108 | 3 | 104.25 |
| Wrinkled yellow | 101 | 3 | 104.25 |
| Wrinkled green | 32 | 1 | 34.75 |

```mermaid
flowchart TD
    A["P: RRYY x rryy"] --> B["F1: all RrYy (round yellow)"]
    B --> C["F1 gametes: RY, Ry, rY, ry<br/>(1/4 each)"]
    C --> D["F2 by random fertilization:<br/>16 equally likely combinations"]
    D --> E["9 round yellow"]
    D --> F["3 round green"]
    D --> G["3 wrinkled yellow"]
    D --> H["1 wrinkled green"]
```

---

### The Dihybrid Cross as Two Monohybrid Crosses

The dihybrid ratio 9:3:3:1 is the product of two independent 3:1 ratios:

$$(3 : 1) \times (3 : 1) = 9 : 3 : 3 : 1$$

|  | Yellow ($\frac{3}{4}$) | Green ($\frac{1}{4}$) |
| --- | --- | --- |
| **Round ($\frac{3}{4}$)** | $\frac{9}{16}$ | $\frac{3}{16}$ |
| **Wrinkled ($\frac{1}{4}$)** | $\frac{3}{16}$ | $\frac{1}{16}$ |

This is the **product rule** applied across genes, and it is the main reason that large crosses are solved without drawing large grids.

#### Forked-Line (Branch) Method

```mermaid
flowchart LR
    S["RrYy x RrYy"] --> R1["Round (3/4)"]
    S --> R2["Wrinkled (1/4)"]
    R1 --> A["Yellow (3/4): round yellow = 9/16"]
    R1 --> B["Green (1/4): round green = 3/16"]
    R2 --> C["Yellow (3/4): wrinkled yellow = 3/16"]
    R2 --> D["Green (1/4): wrinkled green = 1/16"]
```

---

### Method Comparison

| Method | Best for | Strength | Limitation |
| --- | --- | --- | --- |
| **Punnett square** | One or two genes | Visual, shows every genotype | Grows as $4^n$; impractical beyond two or three genes |
| **Product rule** | Any number of independent genes | Fast and scalable | Requires independence |
| **Forked-line (branch) diagram** | Two to four genes | Organized and visual | Becomes wide for many genes |
| **Sum rule with product rule** | Outcomes reached by multiple routes | Handles "either/or" outcomes | Requires care to ensure routes are mutually exclusive |

---

### Crosses Other Than the Classic Double Heterozygote

Not every dihybrid cross is $RrYy \times RrYy$. Use the product rule by treating each gene as its own monohybrid cross.

| Cross | Gene 1 result | Gene 2 result | Combined phenotypic ratio |
| --- | --- | --- | --- |
| $RrYy \times RrYy$ | $Rr \times Rr$: 3:1 | $Yy \times Yy$: 3:1 | 9:3:3:1 |
| $RrYy \times rryy$ | $Rr \times rr$: 1:1 | $Yy \times yy$: 1:1 | 1:1:1:1 |
| $RrYy \times Rryy$ | $Rr \times Rr$: 3:1 | $Yy \times yy$: 1:1 | 3:3:1:1 |
| $RrYy \times RrYY$ | $Rr \times Rr$: 3:1 | $Yy \times YY$: all dominant | 3:1 |
| $RRYy \times rrYy$ | $RR \times rr$: all dominant | $Yy \times Yy$: 3:1 | 3:1 |

**Worked Example: $RrYy \times Rryy$**

- Gene 1 ($Rr \times Rr$): $\frac{3}{4}$ round, $\frac{1}{4}$ wrinkled.
- Gene 2 ($Yy \times yy$): $\frac{1}{2}$ yellow, $\frac{1}{2}$ green.

| Phenotype | Calculation | Probability |
| --- | --- | --- |
| Round yellow | $\frac{3}{4} \times \frac{1}{2}$ | $\frac{3}{8}$ |
| Round green | $\frac{3}{4} \times \frac{1}{2}$ | $\frac{3}{8}$ |
| Wrinkled yellow | $\frac{1}{4} \times \frac{1}{2}$ | $\frac{1}{8}$ |
| Wrinkled green | $\frac{1}{4} \times \frac{1}{2}$ | $\frac{1}{8}$ |

The ratio is 3:3:1:1.

---

### Generalizing to $n$ Genes

For a cross in which both parents are heterozygous at $n$ independently assorting genes, each with complete dominance:

| Quantity | Formula | $n = 1$ | $n = 2$ | $n = 3$ | $n = 4$ |
| --- | --- | --- | --- | --- | --- |
| Gamete types per parent | $2^n$ | 2 | 4 | 8 | 16 |
| Punnett square boxes | $4^n$ | 4 | 16 | 64 | 256 |
| Distinct genotypes | $3^n$ | 3 | 9 | 27 | 81 |
| Distinct phenotypes | $2^n$ | 2 | 4 | 8 | 16 |
| $P(\text{all dominant})$ | $\left(\frac{3}{4}\right)^n$ | 0.75 | 0.563 | 0.422 | 0.316 |
| $P(\text{all recessive})$ | $\left(\frac{1}{4}\right)^n$ | 0.25 | 0.0625 | 0.0156 | 0.0039 |

**Trihybrid phenotypic ratio ($n = 3$):** 27:9:9:9:3:3:3:1.

**Worked Example: Specific Genotype in a Trihybrid.** In $AaBbCc \times AaBbCc$, the probability of $aaBbCC$ is:

$$P = P(aa) \times P(Bb) \times P(CC) = \frac{1}{4} \times \frac{1}{2} \times \frac{1}{4} = \frac{1}{32}$$

**Counting rule for number of gamete types.** For an individual heterozygous at $k$ genes and homozygous at the rest, the number of gamete types is $2^k$. Homozygous genes contribute only one allele and so do not add types.

---

### Statistical Evaluation: Chi-Square Test

Observed counts rarely match expectations exactly. The **chi-square goodness-of-fit test** assesses whether deviations are plausibly due to chance:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

#### Procedure

1. State the null hypothesis (for example, the F₂ follows 9:3:3:1).
2. Compute expected counts: $E = \text{total} \times \text{expected fraction}$.
3. Calculate $\chi^2$.
4. Determine degrees of freedom: $df = (\text{number of phenotype classes}) - 1$.
5. Compare with the critical value (commonly at $p = 0.05$).

| $df$ | Critical value ($p = 0.05$) |
| --- | --- |
| 1 | 3.841 |
| 2 | 5.991 |
| 3 | 7.815 |
| 4 | 9.488 |

If $\chi^2$ is **below** the critical value, the null hypothesis is not rejected. If it is **above**, the null hypothesis is rejected.

**Worked Example (Mendel's Dihybrid Data)**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round yellow | 315 | 312.75 | 0.0162 |
| Round green | 108 | 104.25 | 0.1349 |
| Wrinkled yellow | 101 | 104.25 | 0.1013 |
| Wrinkled green | 32 | 34.75 | 0.2176 |
| **Sum** |  |  | **0.470** |

With $df = 3$ and a critical value of $7.815$, the result is not significant, so the data are consistent with a 9:3:3:1 ratio.

**Limits of the test.** A chi-square test cannot prove a hypothesis; it only shows whether the data are consistent with it. It uses counts (not percentages) and assumes expected counts of roughly 5 or more per class.

---

### When the Expected Ratios Fail

#### Linkage

Genes on the same chromosome that lie close together tend to be inherited together. In a testcross, linked genes produce parental classes more often than recombinant classes, and recombination frequency is below 50%.

$$RF = \frac{\text{number of recombinant offspring}}{\text{total offspring}} \times 100\%$$

**Worked Example.** A testcross $AaBb \times aabb$ of 1000 offspring gives $AB = 420$, $ab = 410$, $Ab = 90$, $aB = 80$.

$$RF = \frac{90 + 80}{1000} \times 100\% = 17\%$$

Since $RF < 50\%$, the genes are linked, about 17 map units (centimorgans) apart.

#### Modified Dihybrid Ratios (Gene Interactions)

When two independently assorting genes interact, the F₂ ratio is still a combination of sixteenths, but phenotypic classes merge.

| Interaction | F₂ ratio | Idea |
| --- | --- | --- |
| None | 9:3:3:1 | Each gene controls its own trait |
| Recessive epistasis | 9:3:4 | $ee$ at one gene masks the other gene |
| Dominant epistasis | 12:3:1 | A dominant allele at one gene masks the other |
| Complementary genes | 9:7 | Both genes need a dominant allele |
| Duplicate dominant genes | 15:1 | A dominant allele at either gene is sufficient |

**Example (Labrador coat color).** $B/b$ determines black vs. brown pigment, and $E/e$ determines whether pigment is deposited. A dog that is $ee$ is yellow regardless of $B/b$. The F₂ ratio is 9 black : 3 brown : 4 yellow.

#### Other Causes of Deviation

| Cause | Effect |
| --- | --- |
| **Incomplete dominance** | Ratios of 1:2:1 per gene (dihybrid: 1:2:1:2:4:2:1:2:1) |
| **Codominance** | Heterozygote shows both phenotypes |
| **Lethal alleles** | Ratios altered (for example, 2:1 when the homozygous dominant is lethal) |
| **Incomplete penetrance** | Some genotypes do not show the phenotype |
| **Sex-linked genes** | Different ratios in males and females |
| **Small sample size** | Random deviation from expected ratios |
| **Environmental effects** | Phenotype varies with conditions |

---

### Worked Practice Problems

**Problem 1: Monohybrid cross.** In pea plants, tall ($T$) is dominant to dwarf ($t$). A heterozygous tall plant is self-fertilized and produces 200 offspring. How many are expected to be dwarf?

*Solution:* $Tt \times Tt$ gives $\frac{1}{4}tt$. Expected dwarf $= 200 \times \frac{1}{4} = 50$.

**Problem 2: Unknown genotype.** A tall plant is testcrossed with a dwarf plant. Of 30 offspring, 16 are tall and 14 are dwarf. What is the genotype of the tall parent?

*Solution:* The approximately 1:1 ratio means two gamete types, so the tall parent is $Tt$.

**Problem 3: Dihybrid cross.** Two $RrYy$ plants are crossed. What fraction of offspring is wrinkled and yellow?

*Solution:* $P(rr) = \frac{1}{4}$ and $P(Y\_) = \frac{3}{4}$.

$$P = \frac{1}{4} \times \frac{3}{4} = \frac{3}{16}$$

**Problem 4: Gamete types.** How many gamete types can $AaBbCCDdEe$ produce?

*Solution:* Heterozygous genes: $A$, $B$, $D$, $E$ ($k = 4$). Gamete types $= 2^4 = 16$.

**Problem 5: Mixed cross.** What is the probability that an offspring of $AaBbCc \times AabbCc$ has the dominant phenotype for $A$, the recessive for $b$, and the dominant for $C$?

*Solution:*

- $P(A\_)$ from $Aa \times Aa = \frac{3}{4}$
- $P(bb)$ from $Bb \times bb = \frac{1}{2}$
- $P(C\_)$ from $Cc \times Cc = \frac{3}{4}$

$$P = \frac{3}{4} \times \frac{1}{2} \times \frac{3}{4} = \frac{9}{32}$$

**Problem 6: Inferring parental genotypes.** Round yellow plants are crossed with wrinkled yellow plants. The offspring are 3/8 round yellow, 3/8 wrinkled yellow, 1/8 round green, 1/8 wrinkled green. What are the parental genotypes?

*Solution:* Consider each gene separately.

- Shape: round and wrinkled in a 1:1 ratio ($\frac{4}{8}$ each), so $Rr \times rr$.
- Color: yellow : green is $\frac{6}{8} : \frac{2}{8} = 3:1$, so $Yy \times Yy$.

The parents are $RrYy$ (round yellow) and $rrYy$ (wrinkled yellow).

**Problem 7: Chi-square.** A dihybrid self-cross yields 160 offspring: 86, 33, 31, 10. Expected counts for 9:3:3:1 are 90, 30, 30, 10. Is the deviation significant at $p = 0.05$?

*Solution:*

$$\chi^2 = \frac{(86-90)^2}{90} + \frac{(33-30)^2}{30} + \frac{(31-30)^2}{30} + \frac{(10-10)^2}{10} = 0.178 + 0.300 + 0.033 + 0 = 0.511$$

With $df = 3$ and critical value $7.815$, the result is not significant; the data are consistent with 9:3:3:1.

**Problem 8: Probability across several children.** Two $Pp$ parents have 3 children. What is the probability that exactly one is white ($pp$)?

*Solution:* Each child is white with probability $\frac{1}{4}$. The number of ways to choose which one of three is white is $\binom{3}{1} = 3$.

$$P = 3 \times \frac{1}{4} \times \left(\frac{3}{4}\right)^2 = 3 \times \frac{1}{4} \times \frac{9}{16} = \frac{27}{64} \approx 0.42$$

**Problem 9: Detecting linkage.** A testcross $AaBb \times aabb$ gives 1000 offspring: $AB = 460$, $ab = 440$, $Ab = 50$, $aB = 50$. Are the genes assorting independently?

*Solution:* Under independence each class would be 250.

$$\chi^2 = \frac{(460-250)^2}{250} + \frac{(440-250)^2}{250} + \frac{(50-250)^2}{250} + \frac{(50-250)^2}{250} = 176.4 + 144.4 + 160 + 160 = 640.8$$

This far exceeds $7.815$ ($df = 3$), so independent assortment is rejected. $RF = \frac{100}{1000} \times 100\% = 10\%$, so the genes are linked about 10 map units apart.

**Problem 10: Lethal allele.** Two yellow mice ($A^YA$, where $A^YA^Y$ is lethal) produce 30 live offspring. How many are expected to be yellow?

*Solution:* The live ratio is 2 yellow : 1 non-yellow, so expected yellow $= 30 \times \frac{2}{3} = 20$.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A 3:1 ratio will appear in every family." | Ratios are probabilities for many offspring; a small family can show any combination. |
| "A Punnett square shows the actual offspring." | It shows the probability of each outcome; each fertilization is an independent chance event. |
| "If three offspring in a row show the dominant phenotype, the next one must be recessive." | Each offspring is independent; probabilities do not "catch up." |
| "9:3:3:1 is the only dihybrid ratio." | It applies to $RrYy \times RrYy$ with independent assortment and complete dominance; other crosses and interactions give different ratios. |
| "A dihybrid is a plant with two traits." | A dihybrid is heterozygous at two genes; a true-breeding individual with two traits is a double homozygote. |
| "The F₁ of a dihybrid cross always shows a mix of traits." | With complete dominance the F₁ shows only the dominant phenotype for both genes. |
| "Independent assortment applies to all pairs of genes." | It does not apply to closely linked genes on the same chromosome. |
| "Dominant phenotypes are more common because dominant alleles are more common." | Phenotype ratios come from the cross, not from allele frequency in the population. |
| "A testcross can use any individual as the tester." | A testcross requires a homozygous recessive tester so that offspring phenotypes reveal the unknown parent's gametes. |
| "The 16 boxes of a dihybrid square are 16 different phenotypes." | They are 16 equally likely combinations that collapse into 4 phenotypes and 9 genotypes. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. Why does a monohybrid cross of two heterozygotes give a 3:1 phenotypic ratio but a 1:2:1 genotypic ratio?
2. How does the product rule turn the dihybrid ratio into two monohybrid ratios?
3. What does a 1:1:1:1 ratio in a dihybrid testcross tell you about the dihybrid parent's gametes?
4. How many gamete types does an individual heterozygous at five independently assorting genes produce, and how many Punnett square boxes would a cross between two such individuals need?
5. A dihybrid testcross gives mostly parental types. What does this suggest?

**Answers:**

1. Three genotypes ($PP$, $Pp$, $pp$) occur in a 1:2:1 ratio, but $PP$ and $Pp$ look the same under complete dominance, so they combine into one phenotypic class (3), leaving $pp$ as the other (1).
2. If genes assort independently, the probability of a combined phenotype is the product of the single-gene probabilities: $(\frac{3}{4} : \frac{1}{4}) \times (\frac{3}{4} : \frac{1}{4}) = 9:3:3:1$ out of 16.
3. The dihybrid made four gamete types in equal numbers, which indicates independent assortment.
4. $2^5 = 32$ gamete types; $4^5 = 1024$ boxes.
5. The two genes are probably linked on the same chromosome, with a recombination frequency below 50%.

---

### Conclusion

A monohybrid cross follows one gene and, for two heterozygotes under complete dominance, yields a 1:2:1 genotypic ratio and a 3:1 phenotypic ratio. A dihybrid cross follows two genes and, when the genes assort independently, yields a 9:3:3:1 phenotypic ratio that equals the product of two independent 3:1 ratios. The Punnett square, the product and sum rules, and the forked-line method are the main prediction tools, with the product rule scaling best to many genes. Testcrosses reveal unknown genotypes and gamete frequencies, and the chi-square test evaluates whether observed counts are consistent with expected ratios. Departures from the expected ratios point to linkage, gene interaction, incomplete dominance, lethal alleles, sex linkage, or chance.

---

**Next Steps**

- Law of Segregation and Law of Independent Assortment
- Testcrosses and backcrosses in depth
- Linkage, recombination frequency, and genetic mapping
- Epistasis and other gene interactions
- Incomplete dominance, codominance, and multiple alleles
- Sex-linked inheritance
- Pedigree analysis and probability in human genetics
- Chi-square analysis in genetics
- Hardy–Weinberg equilibrium and population genetics